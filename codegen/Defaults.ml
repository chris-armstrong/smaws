(** This module generates code for initialising the default values of Smithy types based on the
    usage of the [@default] attribute.

    It covers:
    - turning a default from the model into an OCaml value of the right type ({!literal})
    - deciding which value, if any, to use when a response leaves a member out ({!absent_value})

    Defaults are only used when reading responses. They are never added to requests: a member the
    caller leaves as [None] is not sent. Sending its default could overwrite a setting on the server
    that the caller didn't mean to change.

    Defaults don't change the generated types. A member is an [option] unless it is [@required],
    even if it has a default. *)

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

(** Generates the OCaml value for [json], the default of a member whose type is the shape [target].
    Returns [None] if the default can't be written as an OCaml value of that type. The member is
    then treated as if it had no default. *)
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

(** The default to use when a response leaves out an optional member. The default is ignored, and
    the member is read as [None], when:
    - the member is marked [@clientOptional]
    - the member belongs to an [@input] structure
    - the member is marked [@addedDefault], meaning that its default was added after the API was
      first published. Ignoring it keeps the behaviour from before the default was added, as
      Smithy's own [CLIENT_ZERO_VALUE_V1] mode does. *)
let effective_default ~(structure : Shape.structureShapeDetails) (member : Shape.member) =
  let ignored =
    Trait.hasTrait structure.traits Trait.isInputTrait
    || Trait.hasTrait member.traits Trait.isClientOptionalTrait
    || Trait.hasTrait member.traits Trait.isAddedDefaultTrait
  in
  if ignored then None else default_value member.traits

(** Generates the value to use when a response leaves out [member]. Returns [None] if there is no
    default to use. In that case the generated code reads an optional member as [None], and raises
    an error for a required one.

    A required member always uses its default, even in the cases that {!effective_default} ignores,
    because its type has no [None] to fall back on.

    Smithy recommends using a zero value, such as [0] or [""], for a missing required member with no
    default. smaws doesn't, because the caller couldn't tell a made-up value from a real one. *)
let absent_value ~shape_resolver ~namespace_resolver ~(structure : Shape.structureShapeDetails)
    (member : Shape.member) =
  let default =
    if Trait.hasTrait member.traits Trait.isRequiredTrait then default_value member.traits
    else effective_default ~structure member
  in
  Option.bind default ~f:(literal ~shape_resolver ~namespace_resolver member.target)
