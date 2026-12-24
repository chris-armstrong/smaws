open Base
open Smithy_ast.Shape
open Smithy_ast.Trait

let module_doc ~name ~(service : serviceShapeDetails) ~operation_shapes ~structure_shapes o =
  let serviceShapeDetails = extractServiceTrait service.traits in
  let env =
    Codegen.Docs.make_env ~scope:In_operations
      ~operation_names:(List.map operation_shapes ~f:(fun (name, _, _) -> name))
      structure_shapes
  in
  let overview = Codegen.Docs.convert_docs ~env service.traits in
  let client = serviceShapeDetails.sdkId ^ " client library built on EIO." in
  let text = if String.is_empty overview then client else overview ^ "\n\n" ^ client in
  (* Printed as an attribute rather than a comment so the text needs no escaping. *)
  Fmt.pf o "[@@@@@@ocaml.text %S]@\n@\n" text
