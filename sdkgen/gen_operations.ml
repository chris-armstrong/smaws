open Smithy_ast
open Exceptions

let generate ~name ~(service : Shape.serviceShapeDetails) ~operation_shapes ~structure_shapes
    ~alias_context ~(namespace_resolver : Codegen.Namespace_resolver.Namespace_resolver.t)
    ~(shape_resolver : Codegen.Shape_resolver.t) oc =
  if Trait.hasTrait service.traits (function Trait.AwsProtocolAwsQueryTrait -> true | _ -> false)
  then (
    let opens =
      [
        Codegen.Ppx_util.stri_open [ "Types" ];
        Codegen.Ppx_util.stri_open [ "Service_metadata" ];
        Codegen.Ppx_util.stri_open [ "Query_deserializers" ];
        Codegen.Ppx_util.stri_open [ "Query_serializers" ];
      ]
    in
    try
      let structure =
        Codegen.AwsProtocolQuery.Operations.generate ~name ~service ~operation_shapes ~alias_context
          ~namespace_resolver ~shape_resolver ()
      in
      Ppxlib.Pprintast.structure oc (opens @ structure)
    with _ as a ->
      Fmt.pf Fmt.stderr "Unable to generate operations for %s: %s" name (Printexc.to_string a);
      raise (Generate_failure (name, a)))
  else if
    Trait.hasTrait service.traits (function
      | Trait.AwsProtocolAwsJson1_1Trait -> true
      | Trait.AwsProtocolAwsJson1_0Trait -> true
      | _ -> false)
  then (
    let opens =
      [ Codegen.Ppx_util.stri_open [ "Types" ]; Codegen.Ppx_util.stri_open [ "Service_metadata" ] ]
    in
    try
      let structure =
        Codegen.AwsProtocolJson.Operations.generate ~name ~operation_shapes ~alias_context
          ~namespace_resolver ()
      in
      Ppxlib.Pprintast.structure oc (opens @ structure)
    with _ as a ->
      Fmt.pf Fmt.stderr "Unable to generate operations for %s: %s" name (Printexc.to_string a);
      raise (Generate_failure (name, a)))

(* Operations reached through the model's resources are listed after the service's own operations,
   in one section per resource (depth first), mirroring the resource hierarchy. Services without
   resources are left as they are. *)
let group_by_resource ~(service : Shape.serviceShapeDetails) ~structure_shapes
    (sign : Ppxlib.signature) =
  let open Base in
  let resource name =
    List.find_map structure_shapes ~f:(fun (shape : Dependencies.shapeWithTarget) ->
        match shape.descriptor with
        | ResourceShape details when String.equal shape.name name -> Some details
        | _ -> None)
  in
  let rec sections name =
    resource name
    |> Option.value_map ~default:[] ~f:(fun (details : Shape.resourceShapeDetails) ->
        (name, details.operations) :: List.concat_map details.resources ~f:sections)
  in
  let sections = List.concat_map (Option.value service.resources ~default:[]) ~f:sections in
  let module_name (item : Ppxlib.signature_item) =
    match item.psig_desc with Psig_module { pmd_name = { txt; _ }; _ } -> txt | _ -> None
  in
  let section_of = Hashtbl.create (module String) in
  List.iteri sections ~f:(fun index (_, operations) ->
      List.iter operations ~f:(fun operation ->
          ignore
            (Hashtbl.add section_of
               ~key:(Codegen.SafeNames.safeConstructorName operation)
               ~data:index)));
  let in_section index item =
    Option.bind (module_name item) ~f:(Hashtbl.find section_of)
    |> Option.value_map ~default:false ~f:(Int.equal index)
  in
  let heading resource_name =
    let title =
      let name = Codegen.Util.symbolName resource_name in
      String.chop_suffix name ~suffix:"Resource" |> Option.value ~default:name
    in
    let open Codegen.Ppx_util in
    B.psig_attribute
      (B.attribute ~name:(Location.mknoloc "ocaml.text")
         ~payload:
           (PStr
              [
                (* An explicit label: a resource named like another heading (e.g. "Service")
                   would otherwise get an ambiguous one. *)
                B.pstr_eval
                  (B.estring ("{2:resource-" ^ String.lowercase title ^ " " ^ title ^ "}"))
                  [];
              ]))
  in
  if List.is_empty sections then sign
  else
    List.filter sign ~f:(fun item ->
        Option.bind (module_name item) ~f:(Hashtbl.find section_of) |> Option.is_none)
    @ List.concat_mapi sections ~f:(fun index (resource_name, _) ->
        match List.filter sign ~f:(in_section index) with
        | [] -> []
        | items -> heading resource_name :: items)

let generate_mli ~name ~(service : Shape.serviceShapeDetails) ~operation_shapes ~structure_shapes
    ~alias_context ?(no_open = false)
    ~(namespace_resolver : Codegen.Namespace_resolver.Namespace_resolver.t) oc =
  let docs =
    Codegen.Docs.make_env ~scope:In_operations
      ~operation_names:(Base.List.map operation_shapes ~f:(fun (name, _, _) -> name))
      structure_shapes
  in
  if Trait.hasTrait service.traits (function Trait.AwsProtocolAwsQueryTrait -> true | _ -> false)
  then (
    let opens = if no_open then [] else [ Codegen.Ppx_util.sigi_open [ "Types" ] ] in
    try
      let sign =
        Codegen.AwsProtocolQuery.Operations.generate_mli ~docs ~name ~service ~operation_shapes
          ~alias_context ~namespace_resolver ()
      in
      Ppxlib.Pprintast.signature oc (opens @ group_by_resource ~service ~structure_shapes sign)
    with _ as a ->
      Fmt.pf Fmt.stderr "Unable to generate operations for %s: %s" name (Printexc.to_string a);
      raise (Generate_failure (name, a)))
  else if
    Trait.hasTrait service.traits (function
      | Trait.AwsProtocolAwsJson1_1Trait -> true
      | Trait.AwsProtocolAwsJson1_0Trait -> true
      | _ -> false)
  then (
    let opens = if no_open then [] else [ Codegen.Ppx_util.sigi_open [ "Types" ] ] in
    try
      let sign =
        Codegen.AwsProtocolJson.Operations.generate_mli ~docs ~name ~operation_shapes ~alias_context
          ~namespace_resolver ()
      in
      Ppxlib.Pprintast.signature oc (opens @ group_by_resource ~service ~structure_shapes sign)
    with _ as a ->
      Fmt.pf Fmt.stderr "Unable to generate operations for %s: %s" name (Printexc.to_string a);
      raise (Generate_failure (name, a)))
