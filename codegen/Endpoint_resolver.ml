(** Compile a [smithy.rules#endpointRuleSet] into an OCaml resolver function.

    The rule language is statically typed, so every expression is compiled to an OCaml expression of
    a known type. Unset optional values are [None]; a rule whose conditions fail evaluates to [None]
    so that {!Smaws_Lib.Endpoints.Rules.first} tries the next one. *)

open Base
open Ppx_util
module Rules = Smithy_ast.Endpoint_rules

exception Unsupported of string

let unsupported fmt = Printf.ksprintf (fun message -> raise (Unsupported message)) fmt

type ty = String | Bool | Int | String_list | Partition | Arn | Url [@@deriving show, equal]

type typed = { expr : Ppxlib.expression; ty : ty; optional : bool }
(** [optional] means the OCaml expression has type [ty option]. *)

type binding = { ident : string; ty : ty; optional : bool }

let rules_ident name = B.pexp_ident (Location.mknoloc (make_lident ~names:[ "R"; name ]))

(* Unlike [SafeNames.snakeCase], keep acronyms together: [UseFIPS] becomes [use_fips]. *)
let var_name name =
  let is_upper c = Char.is_uppercase c in
  let len = String.length name in
  let buffer = Buffer.create (len + 4) in
  String.iteri name ~f:(fun i c ->
      let starts_word =
        i > 0 && is_upper c
        && ((not (is_upper name.[i - 1])) || (i + 1 < len && Char.is_lowercase name.[i + 1]))
      in
      if starts_word then Buffer.add_char buffer '_';
      Buffer.add_char buffer (Char.lowercase c));
  SafeNames.translateReserved (Buffer.contents buffer)

let attributes = function
  | Partition ->
      [
        ("name", ("name", String));
        ("dnsSuffix", ("dns_suffix", String));
        ("dualStackDnsSuffix", ("dual_stack_dns_suffix", String));
        ("supportsFIPS", ("supports_fips", Bool));
        ("supportsDualStack", ("supports_dual_stack", Bool));
        ("implicitGlobalRegion", ("implicit_global_region", String));
      ]
  | Arn ->
      [
        ("partition", ("partition", String));
        ("service", ("service", String));
        ("region", ("region", String));
        ("accountId", ("account_id", String));
        ("resourceId", ("resource_id", String_list));
      ]
  | Url ->
      [
        ("scheme", ("scheme", String));
        ("authority", ("authority", String));
        ("path", ("path", String));
        ("normalizedPath", ("normalized_path", String));
        ("isIp", ("is_ip", Bool));
      ]
  | String | Bool | Int | String_list -> []

let record_module = function Partition -> "Partition" | Arn -> "Arn" | Url -> "Url" | _ -> ""

let fresh =
  let counter = ref 0 in
  fun () ->
    Int.incr counter;
    Printf.sprintf "v__%d" !counter

(** Apply [f] to the values of [args]; if any of them is optional, so is the result. *)
let lift (args : typed list) ~(f : Ppxlib.expression list -> typed) : typed =
  let names = List.map args ~f:(fun arg -> if arg.optional then Some (fresh ()) else None) in
  let values =
    List.map2_exn args names ~f:(fun arg name ->
        Option.value_map name ~default:arg.expr ~f:exp_ident)
  in
  let result = f values in
  let any_optional = List.exists args ~f:(fun (arg : typed) -> arg.optional) in
  let body =
    if any_optional && not result.optional then [%expr Some [%e result.expr]] else result.expr
  in
  let expr =
    List.fold_right (List.zip_exn args names) ~init:body ~f:(fun (arg, name) body ->
        match name with
        | None -> body
        | Some name ->
            [%expr Option.bind [%e arg.expr] (fun [%p B.ppat_var (lstr_noloc name)] -> [%e body])])
  in
  { result with expr; optional = any_optional || result.optional }

let rec get_attr (target : typed) path =
  match path with
  | [] -> target
  | segment :: rest ->
      let step =
        lift [ target ] ~f:(fun values ->
            let value = List.hd_exn values in
            match (segment, target.ty) with
            | Rules.Index index, String_list ->
                { expr = [%expr R.nth [%e value] [%e exp_int index]]; ty = String; optional = true }
            | Rules.Field field, ty -> (
                match List.Assoc.find (attributes ty) ~equal:String.equal field with
                | Some (ocaml_field, field_ty) ->
                    {
                      expr =
                        B.pexp_field value
                          (Location.mknoloc
                             (make_lident ~names:[ "R"; record_module ty; ocaml_field ]));
                      ty = field_ty;
                      optional = false;
                    }
                | None -> unsupported "unknown attribute %s of %s" field (show_ty ty))
            | Rules.Index _, ty -> unsupported "cannot index into %s" (show_ty ty))
      in
      get_attr step rest

let expect ty (arg : typed) =
  if not (equal_ty arg.ty ty) then
    unsupported "expected %s argument, found %s" (show_ty ty) (show_ty arg.ty)

let rec compile_expr env (expr : Rules.expr) : typed =
  match expr with
  | Bool b -> { expr = (if b then [%expr true] else [%expr false]); ty = Bool; optional = false }
  | Int i -> { expr = exp_int i; ty = Int; optional = false }
  | String template -> compile_template env template
  | Ref name -> (
      match Map.find env name with
      | Some { ident; ty; optional } -> { expr = exp_ident ident; ty; optional }
      | None -> unsupported "unknown reference %s" name)
  | Get_attr (target, path) -> get_attr (compile_expr env target) path
  | Call (fn, args) -> compile_call env fn (List.map args ~f:(compile_expr env))

and compile_template env template =
  let parts =
    List.map template ~f:(function
      | Rules.Literal s -> { expr = const_str s; ty = String; optional = false }
      | Rules.Var (name, path) ->
          let part =
            compile_expr env (if List.is_empty path then Ref name else Get_attr (Ref name, path))
          in
          expect String part;
          part)
  in
  match parts with
  | [] -> { expr = const_str ""; ty = String; optional = false }
  | [ part ] -> part
  | parts ->
      lift parts ~f:(fun values ->
          { expr = [%expr String.concat "" [%e B.elist values]]; ty = String; optional = false })

and compile_call env fn (args : typed list) : typed =
  let call ?(optional = false) ty name =
    lift args ~f:(fun values ->
        {
          expr = B.pexp_apply (rules_ident name) (List.map values ~f:(fun v -> (Ppxlib.Nolabel, v)));
          ty;
          optional;
        })
  in
  let signature types =
    if List.length types <> List.length args then unsupported "wrong arity for %s" fn;
    List.iter2_exn types args ~f:expect
  in
  match (fn, args) with
  | "isSet", [ arg ] ->
      let expr = if arg.optional then [%expr Option.is_some [%e arg.expr]] else [%expr true] in
      { expr; ty = Bool; optional = false }
  | "not", [ arg ] ->
      expect Bool arg;
      lift args ~f:(fun values ->
          { expr = [%expr not [%e List.hd_exn values]]; ty = Bool; optional = false })
  | "booleanEquals", [ a; b ] ->
      signature [ Bool; Bool ];
      lift args ~f:(fun values ->
          let expr =
            match values with
            | [ v; [%expr true] ] | [ [%expr true]; v ] -> v
            | [ v; [%expr false] ] | [ [%expr false]; v ] -> [%expr not [%e v]]
            | [ v; w ] -> [%expr Bool.equal [%e v] [%e w]]
            | _ -> assert false
          in
          { expr; ty = Bool; optional = false })
  | "stringEquals", _ ->
      signature [ String; String ];
      lift args ~f:(fun values ->
          {
            expr = [%expr String.equal [%e List.nth_exn values 0] [%e List.nth_exn values 1]];
            ty = Bool;
            optional = false;
          })
  | "aws.partition", _ ->
      signature [ String ];
      call ~optional:true Partition "partition"
  | "aws.parseArn", _ ->
      signature [ String ];
      call ~optional:true Arn "parse_arn"
  | "parseURL", _ ->
      signature [ String ];
      call ~optional:true Url "parse_url"
  | "isValidHostLabel", _ ->
      signature [ String; Bool ];
      call Bool "is_valid_host_label"
  | "aws.isVirtualHostableS3Bucket", _ ->
      signature [ String; Bool ];
      call Bool "is_virtual_hostable_s3_bucket"
  | "substring", _ ->
      signature [ String; Int; Int; Bool ];
      call ~optional:true String "substring"
  | "uriEncode", _ ->
      signature [ String ];
      call String "uri_encode"
  | _ -> unsupported "unsupported rule function %s" fn

let required_value what (typed : typed) =
  if typed.optional then unsupported "%s may be unset" what;
  typed.expr

let rec compile_property env (property : Rules.property) =
  match property with
  | Property_bool b -> [%expr `Bool [%e if b then [%expr true] else [%expr false]]]
  | Property_int i -> [%expr `Int [%e exp_int i]]
  | Property_string template ->
      let value = compile_template env template in
      [%expr `String [%e required_value "endpoint property" value]]
  | Property_list l -> [%expr `List [%e B.elist (List.map l ~f:(compile_property env))]]
  | Property_object fields -> [%expr `Assoc [%e compile_fields env fields]]

and compile_fields env fields =
  B.elist
    (List.map fields ~f:(fun (name, property) ->
         [%expr [%e const_str name], [%e compile_property env property]]))

let compile_endpoint env ({ url; headers; properties } : Rules.endpoint) =
  let url = required_value "endpoint url" (compile_expr env url) in
  let headers =
    B.elist
      (List.map headers ~f:(fun (name, values) ->
           let values =
             List.map values ~f:(fun value ->
                 let value = compile_expr env value in
                 expect String value;
                 required_value "endpoint header" value)
           in
           [%expr [%e const_str name], [%e B.elist values]]))
  in
  [%expr
    Some
      (Ok
         {
           Smaws_Lib.Endpoints.url = [%e url];
           headers = [%e headers];
           properties = [%e compile_fields env properties];
         })]

let pvar name = B.ppat_var (lstr_noloc name)

let rec compile_rule env ({ conditions; kind; _ } : Rules.rule) =
  let rec compile_conditions env = function
    | [] -> compile_kind env kind
    | ({ expr; assign } : Rules.condition) :: rest -> (
        match (expr, assign) with
        | Call ("isSet", [ Ref name ]), None
          when Map.find env name |> Option.value_map ~default:false ~f:(fun b -> b.optional) ->
            let binding = Map.find_exn env name in
            let env = Map.set env ~key:name ~data:{ binding with optional = false } in
            [%expr
              let* [%p pvar binding.ident] = [%e exp_ident binding.ident] in
              [%e compile_conditions env rest]]
        | _, Some name ->
            let value = compile_expr env expr in
            let ident = var_name name in
            let env = Map.set env ~key:name ~data:{ ident; ty = value.ty; optional = false } in
            let rest = compile_conditions env rest in
            let rest =
              if equal_ty value.ty Bool then
                [%expr
                  let* () = R.check [%e exp_ident ident] in
                  [%e rest]]
              else rest
            in
            if value.optional then
              [%expr
                let* [%p pvar ident] = [%e value.expr] in
                [%e rest]]
            else
              [%expr
                let [%p pvar ident] = [%e value.expr] in
                [%e rest]]
        | _, None -> (
            let value = compile_expr env expr in
            let rest = compile_conditions env rest in
            match (value.ty, value.optional) with
            | Bool, false ->
                [%expr
                  let* () = R.check [%e value.expr] in
                  [%e rest]]
            | Bool, true ->
                [%expr
                  let* () = R.check (Option.value ~default:false [%e value.expr]) in
                  [%e rest]]
            | _, true ->
                [%expr
                  let* _ = [%e value.expr] in
                  [%e rest]]
            | _, false -> rest))
  in
  compile_conditions env conditions

and compile_kind env (kind : Rules.rule_kind) =
  match kind with
  | Endpoint endpoint -> compile_endpoint env endpoint
  | Error message ->
      let message = compile_expr env message in
      expect String message;
      [%expr Some (Error [%e required_value "error message" message])]
  | Tree rules -> [%expr R.tree [%e compile_rule_list env rules]]

and compile_rule_list env rules =
  B.elist (List.map rules ~f:(fun rule -> [%expr fun () -> [%e compile_rule env rule]]))

let parameter_ty : Rules.parameter_type -> ty = function
  | String_param -> String
  | Boolean_param -> Bool
  | String_array_param -> String_list

let default_value : Rules.parameter_value -> Ppxlib.expression = function
  | Value_string s -> const_str s
  | Value_bool b -> if b then [%expr true] else [%expr false]
  | Value_string_array l -> B.elist (List.map l ~f:const_str)

(** Bind each parameter from the [params__] list, then evaluate the rules. *)
let compile_parameters (parameters : Rules.parameter list) body =
  List.fold_right parameters ~init:body ~f:(fun parameter body ->
      let ident = var_name parameter.name in
      let getter =
        match parameter.type_ with
        | String_param -> "string_param"
        | Boolean_param -> "bool_param"
        | String_array_param -> "string_array_param"
      in
      let built_in =
        match parameter.built_in with
        | Some built_in -> [%expr Some [%e const_str built_in]]
        | None -> [%expr None]
      in
      let value =
        [%expr
          [%e rules_ident getter] params__ ~name:[%e const_str parameter.name]
            ~built_in:[%e built_in]]
      in
      match (parameter.default, parameter.required) with
      | Some default, _ ->
          [%expr
            let [%p pvar ident] = Option.value [%e value] ~default:[%e default_value default] in
            [%e body]]
      | None, true ->
          [%expr
            match [%e value] with
            | None -> R.missing [%e const_str parameter.name]
            | Some [%p pvar ident] -> [%e body]]
      | None, false ->
          [%expr
            let [%p pvar ident] = [%e value] in
            [%e body]])

let initial_env (parameters : Rules.parameter list) =
  List.fold parameters
    ~init:(Map.empty (module String))
    ~f:(fun env parameter ->
      Map.set env ~key:parameter.name
        ~data:
          {
            ident = var_name parameter.name;
            ty = parameter_ty parameter.type_;
            optional = Option.is_none parameter.default && not parameter.required;
          })

(** The resolver as an expression of type [Smaws_Lib.Endpoints.resolver]. *)
let compile_rule_set ({ parameters; rules; _ } : Rules.rule_set) =
  let env = initial_env parameters in
  let body = [%expr R.resolve [%e compile_rule_list env rules]] in
  [%expr
    fun (params__ : Smaws_Lib.Endpoints.params) ->
      let module R = Smaws_Lib.Endpoints.Rules in
      let open R.Syntax in
      [%e compile_parameters parameters body]]
