(** Endpoint parameters bound by an operation: [smithy.rules#staticContextParams] on the operation
    and [smithy.rules#contextParam] on top-level members of its input. The JMESPath-based
    [smithy.rules#operationContextParams] are not supported. *)

open Base
open Ppx_util
module Ast = Smithy_ast

let value_constructor name arg =
  B.pexp_construct
    (Location.mknoloc (make_lident ~names:[ "Smaws_Lib"; "Endpoints"; name ]))
    (Some arg)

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
    [request]. *)
let generate ~shape_resolver ~(operation_shape : Ast.Shape.operationShapeDetails) =
  let static_params =
    Option.value operation_shape.traits ~default:[]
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
    |> Option.bind ~f:(fun param ->
        let constructor = member_constructor ~shape_resolver target in
        Option.some
          (let field =
             B.pexp_field [%expr request] (lident_noloc (SafeNames.safeMemberName name))
           in
           let entry value =
             [%expr [%e const_str param], [%e value_constructor constructor value]]
           in
           if Ast.Trait.hasTrait traits Ast.Trait.isRequiredTrait then `Always (entry field)
           else `Optional [%expr Option.map (fun v -> [%e entry [%expr v]]) [%e field]]))
  in
  let params = static_params @ List.filter_map input_members ~f:context_param in
  if List.for_all params ~f:(function `Always _ -> true | `Optional _ -> false) then
    B.elist (List.map params ~f:(function `Always e | `Optional e -> e))
  else (
    let options =
      List.map params ~f:(function `Always e -> [%expr Some [%e e]] | `Optional e -> e)
    in
    [%expr List.filter_map Fun.id [%e B.elist options]])
