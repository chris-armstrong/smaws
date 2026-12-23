(** Values a client fills in for structure members left unset: [@default] values and the zero values
    of client error correction
    (https://smithy.io/2.0/spec/aggregate-types.html#client-error-correction).

    Generated fields keep their types (members without [@required] stay [option]), so defaults only
    change what an absent member deserialises to. Serialisers deliberately never send a default for
    an unset member: [None] means "not sent", since sending defaults the caller did not choose can
    overwrite server state in update-style requests. Every expression built here is a constant of
    the member's OCaml type. *)

open Base
open Ppx_util
module Ast = Smithy_ast
open Ast

module B = Ppxlib.Ast_builder.Make (struct
  let loc = Location.none
end)

let loc = Location.none

let core_types names =
  B.pexp_ident (Location.mknoloc (make_lident ~names:([ "Smaws_Lib"; "CoreTypes" ] @ names)))

let apply f args = B.pexp_apply f (List.map args ~f:(fun arg -> (Ppxlib.Nolabel, arg)))
let construct ?arg name = B.pexp_construct (lident_noloc name) arg
let int_const i = B.pexp_constant (Pconst_integer (Int.to_string i, None))
let float_const f = B.pexp_constant (Pconst_float (Float.to_string f, None))
let empty_list = construct "[]"

let type_constraint ~namespace_resolver name expr =
  B.pexp_constraint expr (Types.type_ident () ~name ~namespace_resolver ())

let timestamp_of_seconds seconds =
  [%expr
    Stdlib.Option.get [%e apply (core_types [ "Timestamp"; "of_float_s" ]) [ float_const seconds ]]]

let rec document (json : Yojson.Safe.t) =
  match json with
  | `Null -> Some (B.pexp_variant "Null" None)
  | `Bool b -> Some (B.pexp_variant "Bool" (Some (construct (Bool.to_string b))))
  | `Int i -> Some (B.pexp_variant "Int" (Some (int_const i)))
  | `Float f -> Some (B.pexp_variant "Float" (Some (float_const f)))
  | `String s -> Some (B.pexp_variant "String" (Some (const_str s)))
  | `List items ->
      List.map items ~f:document |> Option.all
      |> Option.map ~f:(fun items -> B.pexp_variant "List" (Some (B.elist items)))
  | `Assoc fields ->
      List.map fields ~f:(fun (key, value) ->
          document value |> Option.map ~f:(fun value -> B.pexp_tuple [ const_str key; value ]))
      |> Option.all
      |> Option.map ~f:(fun fields -> B.pexp_variant "Assoc" (Some (B.elist fields)))
  | `Intlit _ -> None

let enum_constructor ~namespace_resolver name (s : Shape.enumShapeDetails) (json : Yojson.Safe.t) =
  let matches (m : Shape.member) =
    Option.value ~default:[] m.traits
    |> List.exists ~f:(function
      | Trait.EnumValueTrait (`String v) -> Poly.equal json (`String v)
      | Trait.EnumValueTrait (`Int v) -> Poly.equal json (`Int v)
      | _ -> false)
  in
  List.find s.members ~f:matches
  |> Option.map ~f:(fun (m : Shape.member) ->
      construct (SafeNames.safeConstructorName m.name) |> type_constraint ~namespace_resolver name)

(** The OCaml constant for the default value [json] of a member targeting [target], or [None] when
    it cannot be expressed (the member is then treated as having no default). *)
let literal ~shape_resolver ~namespace_resolver target (json : Yojson.Safe.t) =
  let open Shape in
  Shape_resolver.find_shape_by_name ~name:target shape_resolver
  |> Option.bind ~f:(fun shape ->
      match (shape, json) with
      | StringShape _, `String s -> Some (const_str s)
      | BooleanShape _, `Bool b -> Some (construct (Bool.to_string b))
      | (ByteShape _ | ShortShape _ | IntegerShape _), `Int i -> Some (int_const i)
      | LongShape _, `Int i -> Some (B.pexp_constant (Pconst_integer (Int.to_string i, Some 'L')))
      | (FloatShape _ | DoubleShape _), `Int i -> Some (float_const (Float.of_int i))
      | (FloatShape _ | DoubleShape _), `Float f -> Some (float_const f)
      | BigIntegerShape _, (`Int _ | `Intlit _) ->
          Some
            (apply
               (core_types [ "BigInt"; "of_string" ])
               [ const_str (Yojson.Safe.to_string json) ])
      | BigDecimalShape _, (`Int _ | `Intlit _ | `Float _) ->
          Some
            (apply
               (core_types [ "BigDecimal"; "of_string" ])
               [ const_str (Yojson.Safe.to_string json) ])
      | TimestampShape _, `Int i -> Some (timestamp_of_seconds (Float.of_int i))
      | TimestampShape _, `Float f -> Some (timestamp_of_seconds f)
      | TimestampShape _, `String s ->
          Some
            [%expr
              (fun (t, _, _) -> t)
                (Stdlib.Result.get_ok
                   [%e apply (core_types [ "Timestamp"; "of_rfc3339" ]) [ const_str s ]])]
      | BlobShape _, `String s ->
          Base64.decode s |> Result.ok
          |> Option.map ~f:(fun bytes -> [%expr Stdlib.Bytes.of_string [%e const_str bytes]])
      | DocumentShape, json -> document json
      | (ListShape _ | SetShape _), `List [] | MapShape _, `Assoc [] -> Some empty_list
      | EnumShape s, json -> enum_constructor ~namespace_resolver target s json
      | _ -> None)

let default_value (traits : Trait.t list option) =
  Option.value ~default:[] traits
  |> List.find_map ~f:(function Trait.DefaultTrait v -> Some v | _ -> None)
  |> Option.bind ~f:(function `Null -> None | v -> Some v)

(** The default a client fills in for an optional member absent from a response. Clients ignore
    [@default] on [@clientOptional] members and on top-level members of [@input] structures, which
    they treat as nullable. Members whose default was added after publication ([@addedDefault]) are
    also treated as nullable, as Smithy's [NullableIndex.CheckMode.CLIENT_ZERO_VALUE_V1] does: their
    wire form and deserialised value stay what they were before the default existed. *)
let effective_default ~(structure : Shape.structureShapeDetails) (member : Shape.member) =
  let ignored =
    Trait.hasTrait structure.traits Trait.isInputTrait
    || Trait.hasTrait member.traits Trait.isClientOptionalTrait
    || Trait.hasTrait member.traits Trait.isAddedDefaultTrait
  in
  if ignored then None else default_value member.traits

let rec zero_value ~shape_resolver ~namespace_resolver ~visiting target =
  let open Shape in
  Shape_resolver.find_shape_by_name ~name:target shape_resolver
  |> Option.bind ~f:(fun shape ->
      match shape with
      | StringShape _ -> Some (const_str "")
      | BooleanShape _ -> Some (construct "false")
      | ByteShape _ | ShortShape _ | IntegerShape _ -> Some (int_const 0)
      | LongShape _ -> Some (B.pexp_constant (Pconst_integer ("0", Some 'L')))
      | FloatShape _ | DoubleShape _ -> Some (float_const 0.)
      | BigIntegerShape _ -> Some (apply (core_types [ "BigInt"; "of_int" ]) [ int_const 0 ])
      | BigDecimalShape _ ->
          Some (apply (core_types [ "BigDecimal"; "of_string" ]) [ const_str "0" ])
      | TimestampShape _ -> Some (timestamp_of_seconds 0.)
      | BlobShape _ -> Some [%expr Stdlib.Bytes.empty]
      | DocumentShape -> Some (B.pexp_variant "Null" None)
      | ListShape _ | SetShape _ | MapShape _ -> Some empty_list
      | UnitShape | StructureShape { members = []; _ } -> Some (construct "()")
      | StructureShape structure when not (Set.mem visiting target) ->
          structure_value ~shape_resolver ~namespace_resolver ~visiting:(Set.add visiting target)
            target structure
      (* Generated enums and unions have no unknown variant to fall back on. *)
      | _ -> None)

(** The value [member] takes when absent from a response: its effective default, or for a required
    member (only reachable when a response omits it) its default or zero value. [None] means there
    is nothing to fill in: an optional member stays [None], a required member without a zero value
    is a deserialisation error. *)
and absent_value ?(visiting = Set.empty (module String)) ~shape_resolver ~namespace_resolver
    ~(structure : Shape.structureShapeDetails) (member : Shape.member) =
  let member_literal json = literal ~shape_resolver ~namespace_resolver member.target json in
  if not (Trait.hasTrait member.traits Trait.isRequiredTrait) then
    effective_default ~structure member |> Option.bind ~f:member_literal
  else if Trait.hasTrait member.traits Trait.isClientOptionalTrait then
    zero_value ~shape_resolver ~namespace_resolver ~visiting member.target
  else (
    match Option.bind (default_value member.traits) ~f:member_literal with
    | Some default -> Some default
    | None -> zero_value ~shape_resolver ~namespace_resolver ~visiting member.target)

(* A structure deserialised from an empty object, if every required member can be filled. *)
and structure_value ~shape_resolver ~namespace_resolver ~visiting target
    (structure : Shape.structureShapeDetails) =
  List.map structure.members ~f:(fun member ->
      let value = absent_value ~visiting ~shape_resolver ~namespace_resolver ~structure member in
      let field =
        if Trait.hasTrait member.traits Trait.isRequiredTrait then value
        else
          Some
            (Option.value_map value ~default:(construct "None") ~f:(fun v ->
                 construct "Some" ~arg:v))
      in
      Option.map field ~f:(fun field ->
          (lident_noloc (SafeNames.safeMemberName member.name), field)))
  |> Option.all
  |> Option.map ~f:(fun fields ->
      B.pexp_record fields None |> type_constraint ~namespace_resolver target)
