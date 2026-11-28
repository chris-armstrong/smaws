(** Endpoint parameters bound by an operation: [smithy.rules#staticContextParams] on the operation,
    [smithy.rules#contextParam] on top-level members of its input and
    [smithy.rules#operationContextParams], whose JMESPath paths are compiled to code that walks the
    generated input records. *)

open Base
open Ppx_util
module Ast = Smithy_ast

exception Unsupported of string

let unsupported fmt = Printf.ksprintf (fun message -> raise (Unsupported message)) fmt

(** The subset of JMESPath allowed in [operationContextParams] paths: identifiers, sub-expressions,
    [[*]] wildcard projections, multi-select lists, the [[]] flatten operator and [keys]. *)
module Path = struct
  type segment =
    | Field of string
    | Wildcard
    | Flatten
    | Multi_select of t list
    | Keys of t  (** [keys(...)], evaluated against the current node *)

  and t = segment list [@@deriving show, equal]

  let parse path =
    let len = String.length path in
    let fail pos what = unsupported "operationContextParams path %S: %s at %d" path what pos in
    let rec skip pos = if pos < len && Char.is_whitespace path.[pos] then skip (pos + 1) else pos in
    let peek pos = if pos < len then Some path.[pos] else None in
    let next_is pos c = Option.equal Char.equal (peek (skip pos)) (Some c) in
    let expect pos c =
      let pos = skip pos in
      if next_is pos c then pos + 1 else fail pos (Printf.sprintf "expected '%c'" c)
    in
    let identifier pos =
      let is_char c = Char.is_alphanum c || Char.equal c '_' in
      match peek pos with
      | Some c when Char.is_alpha c || Char.equal c '_' ->
          let rec stop i = if i < len && is_char path.[i] then stop (i + 1) else i in
          let stop = stop pos in
          Some (String.sub path ~pos ~len:(stop - pos), stop)
      | _ -> None
    in
    (* After '[': "*]", "]" or the rest of a multi-select list. *)
    let rec bracket pos =
      let pos = skip pos in
      match peek pos with
      | Some '*' -> (Wildcard, expect (pos + 1) ']')
      | Some ']' -> (Flatten, pos + 1)
      | _ ->
          let rec elements pos acc =
            let element, pos = expression pos in
            let pos = skip pos in
            match peek pos with
            | Some ',' -> elements (pos + 1) (element :: acc)
            | Some ']' -> (Multi_select (List.rev (element :: acc)), pos + 1)
            | _ -> fail pos "expected ',' or ']'"
          in
          elements pos []
    and term pos =
      let pos = skip pos in
      match (peek pos, identifier pos) with
      | Some '[', _ -> bracket (pos + 1)
      | _, Some ("keys", next) when next_is next '(' ->
          let argument, pos = expression (expect next '(') in
          (Keys argument, expect pos ')')
      | _, Some (_, next) when next_is next '(' -> fail pos "only the keys function is supported"
      | _, Some (name, next) -> (Field name, next)
      | _, None -> fail pos "unsupported expression"
    and continuation pos acc =
      let pos = skip pos in
      match peek pos with
      | Some '.' -> (
          let pos = skip (pos + 1) in
          match (peek pos, identifier pos) with
          | Some '[', _ -> (
              match bracket (pos + 1) with
              | (Multi_select _ as segment), pos -> continuation pos (segment :: acc)
              | _ -> fail pos "expected a multi-select list")
          | _, Some (name, pos) -> continuation pos (Field name :: acc)
          | _ -> fail pos "expected an identifier")
      | Some '[' -> (
          match bracket (pos + 1) with
          | ((Wildcard | Flatten) as segment), pos -> continuation pos (segment :: acc)
          | _ -> fail pos "unsupported bracket expression")
      | _ -> (List.rev acc, pos)
    and expression pos =
      let first, pos = term pos in
      continuation pos [ first ]
    in
    let parsed, pos = expression 0 in
    if skip pos < len then fail pos "unexpected input";
    parsed
end

(** The shape of a value, as far as paths can look into it. *)
type ty =
  | Struct of string
  | Str
  | Bool
  | List of ty
  | Nullable_list of ty  (** [_ option list]: a sparse list, or the result of a multi-select *)
  | Map of ty
  | Other

type value = { expr : Ppxlib.expression; ty : ty; optional : bool }
(** [optional] means [expr] has type [_ option]. *)

(** The value of a path so far: a single value, or a projection evaluating [inner] for each element
    of [source], bound to [var]. *)
type state =
  | Value of value
  | Projection of { source : value; elem : ty; var : string; inner : state }

let fresh =
  let counter = ref 0 in
  fun () ->
    Int.incr counter;
    Printf.sprintf "p__%d" !counter

let ident_name (expr : Ppxlib.expression) =
  match expr.pexp_desc with Pexp_ident { txt = Lident name; _ } -> Some name | _ -> None

let rec ty_of_shape ~shape_resolver name =
  let ty_of = ty_of_shape ~shape_resolver in
  match Shape_resolver.find_shape_by_name ~name shape_resolver with
  | Some (StructureShape _) -> Struct name
  | Some (StringShape _) -> Str
  | Some (BooleanShape _) -> Bool
  | Some (ListShape { target; traits; _ }) ->
      if Ast.Trait.(hasTrait traits isSparseTrait) then Nullable_list (ty_of target)
      else List (ty_of target)
  | Some (SetShape { target; _ }) -> List (ty_of target)
  | Some (MapShape { mapKey; mapValue; _ }) -> (
      match ty_of mapKey.target with Str -> Map (ty_of mapValue.target) | _ -> Other)
  | _ -> Other

let type_of_struct ~namespace_resolver name =
  let names =
    Namespace_resolver.Namespace_resolver.resolve_reference
      ~symbol_transformer:(fun ~local x ->
        if local then [ SafeNames.safeTypeName x ] else [ "Types"; SafeNames.safeTypeName x ])
      namespace_resolver name
  in
  B.ptyp_constr (Location.mknoloc (make_lident ~names)) []

(* Record parameters are annotated: many input records share field names. *)
let lambda ~namespace_resolver var ty body =
  let pattern = B.ppat_var (lstr_noloc var) in
  let pattern =
    match ty with
    | Struct name -> B.ppat_constraint pattern (type_of_struct ~namespace_resolver name)
    | _ -> pattern
  in
  B.pexp_fun Nolabel None pattern body

(** Apply [f] to [v], unwrapping it first when it is optional. *)
let map_value ~namespace_resolver (v : value) ~(f : value -> value) =
  if not v.optional then f v
  else (
    let var = fresh () in
    let result = f { v with expr = exp_ident var; optional = false } in
    let fn = lambda ~namespace_resolver var v.ty result.expr in
    let expr =
      if result.optional then [%expr Option.bind [%e v.expr] [%e fn]]
      else [%expr Option.map [%e fn] [%e v.expr]]
    in
    { result with expr; optional = true })

(** Projections drop the elements for which [inner] is null, as in JMESPath. *)
let rec to_value ~namespace_resolver = function
  | Value v -> v
  | Projection { source; elem; var; inner } ->
      let inner = to_value ~namespace_resolver inner in
      map_value ~namespace_resolver source ~f:(fun source ->
          if Option.equal String.equal (ident_name inner.expr) (Some var) then
            { source with ty = List elem }
          else (
            let fn = lambda ~namespace_resolver var elem inner.expr in
            let expr =
              if inner.optional then [%expr List.filter_map [%e fn] [%e source.expr]]
              else [%expr List.map [%e fn] [%e source.expr]]
            in
            { expr; ty = List inner.ty; optional = false }))

(** [v] as a list without null elements, with the type of its elements. *)
let elements ~namespace_resolver (v : value) =
  let without_nulls elem =
    map_value ~namespace_resolver v ~f:(fun v ->
        { expr = [%expr List.filter_map Fun.id [%e v.expr]]; ty = List elem; optional = false })
  in
  match v.ty with
  | List elem -> Some (v, elem)
  | Nullable_list elem -> Some (without_nulls elem, elem)
  | _ -> None

let project (source, elem) =
  let var = fresh () in
  Projection
    { source; elem; var; inner = Value { expr = exp_ident var; ty = elem; optional = false } }

let rec apply ~shape_resolver ~namespace_resolver ~path state (segment : Path.segment) =
  let apply_path = List.fold ~f:(apply ~shape_resolver ~namespace_resolver ~path) in
  let map_value = map_value ~namespace_resolver in
  let fail what = unsupported "operationContextParams path %S: %s" path what in
  match (state, segment) with
  | Projection p, (Field _ | Wildcard | Multi_select _ | Keys _) ->
      Projection { p with inner = apply ~shape_resolver ~namespace_resolver ~path p.inner segment }
  | Projection _, Flatten ->
      let collapsed = to_value ~namespace_resolver state in
      let concat elem ~f =
        ( map_value collapsed ~f:(fun v -> { expr = f v.expr; ty = List elem; optional = false }),
          elem )
      in
      project
        (match collapsed.ty with
        | List (List elem) -> concat elem ~f:(fun e -> [%expr List.concat [%e e]])
        | List (Nullable_list elem) ->
            concat elem ~f:(fun e -> [%expr List.concat_map (List.filter_map Fun.id) [%e e]])
        | List elem -> (collapsed, elem)
        | _ -> fail "cannot flatten this projection")
  | Value v, (Wildcard | Flatten) -> (
      match elements ~namespace_resolver v with
      | Some source -> project source
      | None -> fail "projection over a value that is not a list")
  | Value v, Field name ->
      Value
        (map_value v ~f:(fun v ->
             let members =
               match v.ty with
               | Struct shape -> (
                   match Shape_resolver.find_shape_by_name ~name:shape shape_resolver with
                   | Some (StructureShape { members; _ }) -> members
                   | _ -> [])
               | _ -> fail ("member " ^ name ^ " of a value that is not a structure")
             in
             let member =
               List.find members ~f:(fun (m : Ast.Shape.member) -> String.equal m.name name)
               |> Option.value_or_thunk ~default:(fun () -> fail ("unknown member " ^ name))
             in
             {
               expr = B.pexp_field v.expr (lident_noloc (SafeNames.safeMemberName member.name));
               ty = ty_of_shape ~shape_resolver member.target;
               optional = not (Ast.Trait.hasTrait member.traits Ast.Trait.isRequiredTrait);
             }))
  | Value v, Multi_select paths ->
      Value
        (map_value v ~f:(fun v ->
             let var = Option.value_or_thunk (ident_name v.expr) ~default:fresh in
             let current = Value { v with expr = exp_ident var } in
             let results =
               List.map paths ~f:(fun p ->
                   apply_path p ~init:current |> to_value ~namespace_resolver)
             in
             if not (List.for_all results ~f:(fun r -> match r.ty with Str -> true | _ -> false))
             then fail "multi-select list elements must be strings";
             let items =
               List.map results ~f:(fun r ->
                   if r.optional then r.expr else [%expr Some [%e r.expr]])
             in
             {
               expr =
                 (if Option.is_some (ident_name v.expr) then B.elist items
                  else
                    B.pexp_apply
                      (lambda ~namespace_resolver var v.ty (B.elist items))
                      [ (Nolabel, v.expr) ]);
               ty = Nullable_list Str;
               optional = false;
             }))
  | Value v, Keys argument -> (
      match apply_path argument ~init:(Value v) with
      | Value ({ ty = Map _; _ } as map) ->
          Value
            (map_value map ~f:(fun map ->
                 { expr = [%expr List.map fst [%e map.expr]]; ty = List Str; optional = false }))
      | _ -> fail "keys of a value that is not a map")

let value_constructor name arg =
  B.pexp_construct
    (Location.mknoloc (make_lident ~names:[ "Smaws_Lib"; "Endpoints"; name ]))
    (Some arg)

let entry name constructor value =
  [%expr [%e const_str name], [%e value_constructor constructor value]]

let optional_entry name constructor (value : value) =
  if value.optional then
    `Optional [%expr Option.map (fun v -> [%e entry name constructor [%expr v]]) [%e value.expr]]
  else `Always (entry name constructor value.expr)

(** The parameter bound by [path]; its rule-set type follows from the type of the path. *)
let operation_context_param ~shape_resolver ~namespace_resolver ~input name path =
  let root = Value { expr = [%expr request]; ty = Struct input; optional = false } in
  let result =
    Path.parse path
    |> List.fold ~init:root ~f:(apply ~shape_resolver ~namespace_resolver ~path)
    |> to_value ~namespace_resolver
  in
  match (result.ty, elements ~namespace_resolver result) with
  | Str, _ -> optional_entry name "String" result
  | Bool, _ -> optional_entry name "Bool" result
  | (List Str | Nullable_list Str), Some (list, _) -> optional_entry name "String_array" list
  | _ ->
      unsupported
        "operationContextParams path %S: the result is not a string, boolean or string list" path

let static_value : Ast.Trait.staticContextParamValue -> Ppxlib.expression = function
  | StaticContextStringValue s -> value_constructor "String" (const_str s)
  | StaticContextBooleanValue b ->
      value_constructor "Bool" (if b then [%expr true] else [%expr false])
  | StaticContextStringListValue l ->
      value_constructor "String_array" (B.elist (List.map l ~f:const_str))

let member_constructor ~shape_resolver target =
  match Shape_resolver.find_shape_by_name ~name:target shape_resolver with
  | Some (StringShape _) -> "String"
  | Some (BooleanShape _) -> "Bool"
  | _ -> failwith ("unsupported type for a smithy.rules#contextParam member: " ^ target)

(** An expression of type [Smaws_Lib.Endpoints.params]; it refers to the operation input as
    [request]. Parameters are listed by precedence (static, member, then operation context
    parameters), as the first binding of a name wins. *)
let generate ~shape_resolver ~namespace_resolver
    ~(operation_shape : Ast.Shape.operationShapeDetails) =
  let operation_traits = Option.value operation_shape.traits ~default:[] in
  let static_params =
    operation_traits
    |> List.concat_map ~f:(function Ast.Trait.RulesStaticContextParams l -> l | _ -> [])
    |> List.map ~f:(fun (name, value) ->
        `Always [%expr [%e const_str name], [%e static_value value]])
  in
  let input_members =
    operation_shape.input
    |> Option.bind ~f:(fun name -> Shape_resolver.find_shape_by_name ~name shape_resolver)
    |> Option.value_map ~default:[] ~f:(function
      | Ast.Shape.StructureShape { members; _ } -> members
      | _ -> [])
  in
  let context_param ({ name; target; traits } : Ast.Shape.member) =
    Option.value traits ~default:[]
    |> List.find_map ~f:(function Ast.Trait.RulesContextParam p -> Some p | _ -> None)
    |> Option.map ~f:(fun param ->
        optional_entry param
          (member_constructor ~shape_resolver target)
          {
            expr = B.pexp_field [%expr request] (lident_noloc (SafeNames.safeMemberName name));
            ty = Other;
            optional = not (Ast.Trait.hasTrait traits Ast.Trait.isRequiredTrait);
          })
  in
  let operation_context_params =
    Option.value_map operation_shape.input ~default:[] ~f:(fun input ->
        operation_traits
        |> List.concat_map ~f:(function Ast.Trait.RulesOperationContextParams l -> l | _ -> [])
        |> List.map ~f:(fun (name, ({ path } : Ast.Trait.operationContextParam)) ->
            operation_context_param ~shape_resolver ~namespace_resolver ~input name path))
  in
  let params =
    static_params @ List.filter_map input_members ~f:context_param @ operation_context_params
  in
  if List.for_all params ~f:(function `Always _ -> true | `Optional _ -> false) then
    B.elist (List.map params ~f:(function `Always e | `Optional e -> e))
  else (
    let options =
      List.map params ~f:(function `Always e -> [%expr Some [%e e]] | `Optional e -> e)
    in
    [%expr List.filter_map Fun.id [%e B.elist options]])
