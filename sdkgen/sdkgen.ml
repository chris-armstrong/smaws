open Base
module Ast = Smithy_ast

type t = {
  namespace : string;
  shape_resolver : Codegen.Shape_resolver.t;
  operation_shapes : (string * Ast.Shape.operationShapeDetails * string list) list;
  structure_shapes : Ast.Dependencies.shapeWithTarget list;
  service_details : (string * Ast.Shape.serviceShapeDetails * Ast.Trait.serviceDetails) option;
  alias_context : Codegen.Types.t;
  shapes : Ast.Shape.t list;
  namespace_module_mapping : (string, string) Map.Poly.t;
}

let shape_with_target Ast.Shape.{ name; descriptor } =
  let open Ast.Dependencies in
  { name; descriptor; targets = getTargets descriptor; recursWith = None }

let rec partition_by_namespace (ordered_shapes : Ast.Dependencies.shapeWithTarget list)
    (namespace_module_mapping : (string, string) Map.Poly.t) : (string * t) list =
  let namespace_map =
    List.fold ordered_shapes
      ~init:(Map.Poly.empty : (string, Ast.Dependencies.shapeWithTarget list) Map.Poly.t)
      ~f:(fun acc shape ->
        let namespace = Codegen.Util.symbolNamespace shape.name in
        Map.update acc namespace ~f:(function
          | None -> [ shape ]
          | Some existing -> shape :: existing))
  in
  let shape_resolver =
    Codegen.Shape_resolver.make (ordered_shapes @ Ast.Dependencies.smithyImplicitShapes)
  in
  Map.to_alist namespace_map
  |> List.filter_map ~f:(fun (namespace, namespace_shapes) ->
      (* Only create contexts for namespaces that have services *)
      (* let has_service = *)
      (*   List.exists namespace_shapes ~f:(fun Ast.Dependencies.{ descriptor; _ } -> *)
      (*       match descriptor with ServiceShape _ -> true | _ -> false) *)
      (* in *)
      (* if has_service then ( *)
      let context =
        make_namespace_context ~shape_resolver ~namespace ~shapes:(List.rev namespace_shapes)
          ~namespace_module_mapping ()
      in
      Some (namespace, context))
(* else None) *)

and make_namespace_context ?(should_alias : bool = false) ~shape_resolver ~namespace ~shapes
    ~namespace_module_mapping () =
  let namespace_module_mapping =
    Map.Poly.add_exn namespace_module_mapping ~key:"smithy.api" ~data:"Smaws_Lib.Smithy_api"
  in
  let service_opt, operation_shapes, structure_shapes =
    Ast.Organize.partitionOperationShapes shapes
  in
  let service_details =
    service_opt
    |> Option.map ~f:(fun ((name, service) : string * Ast.Shape.serviceShapeDetails) ->
        (name, service, Ast.Trait.extractServiceTrait service.traits))
  in
  let namespace_resolver =
    Codegen.Namespace_resolver.Namespace_resolver.create ~current_namespace:namespace
      ~namespace_module_mapping
  in
  let flattened_shapes =
    structure_shapes
    |> List.concat_map ~f:(fun Ast.Dependencies.{ name; descriptor; recursWith; _ } ->
        Ast.Shape.{ name; descriptor }
        :: Option.value_map recursWith ~default:[] ~f:(fun recurs ->
            List.map recurs ~f:(fun Ast.Dependencies.{ name; descriptor; _ } ->
                Ast.Shape.{ name; descriptor })))
  in
  let alias_context =
    Gen_types.create_alias_context ~namespace ~namespace_resolver ~should_alias flattened_shapes
  in
  {
    shape_resolver;
    namespace;
    service_details;
    operation_shapes;
    structure_shapes;
    alias_context;
    shapes = flattened_shapes;
    namespace_module_mapping;
  }

type error = [ `ParseError of Smaws_parse.Json.Decode.jsonParseError | `OutputError of string ]

let pp_error ppf = function
  | `ParseError error ->
      Fmt.pf ppf "Parse error: %s" (Smaws_parse.Json.Decode.jsonParseErrorToString error)
  | `OutputError error -> Fmt.pf ppf "Output error: %s" error

let ( let+ ) r func = Result.map ~f:func r
let ( and+ ) r1 r2 = Result.all [ r1; r2 ]

(** Drop the shapes of [service]'s namespace that [service] does not reach, so that a namespace
    holding several services (as in the protocol-test model) can be generated for any one of them.
*)
let restrict_to_service ~service (shapes : Ast.Shape.t list) =
  let descriptors =
    List.map shapes ~f:(fun { name; descriptor } -> (name, descriptor))
    |> Map.of_alist_reduce (module String) ~f:(fun first _ -> first)
  in
  let rec visit reachable name =
    if Set.mem reachable name then reachable
    else
      Map.find descriptors name
      |> Option.value_map ~default:reachable ~f:(fun descriptor ->
          List.fold (Ast.Dependencies.getTargets descriptor) ~init:(Set.add reachable name) ~f:visit)
  in
  let namespace = Codegen.Util.symbolNamespace service in
  match Map.find descriptors service with
  | Some (ServiceShape _) ->
      let reachable = visit (Set.empty (module String)) service in
      Ok
        (List.filter shapes ~f:(fun { name; _ } ->
             Set.mem reachable name
             || not (String.equal (Codegen.Util.symbolNamespace name) namespace)))
  | _ -> Error (`OutputError ("no service shape named " ^ service))

(** Create a mapping of namespaces to contexts from a Smithy model file.

    [~namespace_module_mapping] is a map of namespace names to module names. The module names are
    used to generate the output files when they refer to types or functions across namespaces.

    [?service] restricts its namespace to the shapes reachable from that service shape.

    NOTE: If you don't specify a namespace mapping then it will not be included in the result. *)
let create_from_model_file_with_namespaces ?service ~namespace_module_mapping input_filename =
  match Smaws_parse.Json.Decode.parseJsonFile input_filename Smaws_parse.Smithy.parseModel with
  | Error error -> Error (`ParseError error)
  | Ok shapes ->
      let+ shapes =
        Option.value_map service ~default:(Ok shapes) ~f:(fun service ->
            restrict_to_service ~service shapes)
      in
      let ordered = shapes |> List.map ~f:shape_with_target |> Ast.Dependencies.order in
      let all_namespace_contexts = partition_by_namespace ordered namespace_module_mapping in
      (* Filter to only return namespaces that are in the mapping *)
      let filtered_contexts =
        List.filter all_namespace_contexts ~f:(fun (namespace, _context) ->
            Map.mem namespace_module_mapping namespace)
      in
      filtered_contexts

let write_output ~output_dir ~filename generate =
  try
    let output = Stdlib.Filename.concat output_dir filename in
    let output_channel = Out_channel.open_text output in
    let output_fmt = output_channel |> Stdlib.Format.formatter_of_out_channel in
    generate output_fmt;
    Stdlib.Format.pp_print_flush output_fmt ();
    Out_channel.flush output_channel;
    Ok ()
  with Sys_error txt -> Error (`OutputError txt)

let write_types ~output_dir ?(with_derivings = false) t =
  let { namespace; service_details; structure_shapes; alias_context; namespace_module_mapping; _ } =
    t
  in
  let namespace_resolver =
    Codegen.Namespace_resolver.Namespace_resolver.create ~current_namespace:namespace
      ~namespace_module_mapping
  in
  let filename = "types" in
  let r1 =
    write_output ~output_dir ~filename:(filename ^ ".ml") (fun output_fmt ->
        Gen_types.generate_ml ~structure_shapes ~alias_context ~with_derivings ~namespace_resolver
          output_fmt)
  and r2 =
    write_output ~output_dir ~filename:(filename ^ ".mli") (fun output_fmt ->
        Gen_types.generate_mli ~structure_shapes ~alias_context ~with_derivings ~namespace_resolver
          output_fmt)
  in
  Result.all_unit [ r1; r2 ]

let write_service_metadata ~output_dir t =
  let { service_details; structure_shapes; alias_context; _ } = t in
  let name, service, service_details =
    service_details |> Option.value_exn ~message:"no service shape present"
  in
  let filename = "service_metadata" in
  let r1 =
    write_output ~output_dir ~filename:(filename ^ ".ml") (fun output_fmt ->
        Gen_service_metadata.generate_ml ~name ~service ~structure_shapes ~alias_context output_fmt)
  and r2 =
    write_output ~output_dir ~filename:(filename ^ ".mli") (fun output_fmt ->
        Gen_service_metadata.generate_mli ~name ~service ~structure_shapes ~alias_context output_fmt)
  in
  Result.all_unit [ r1; r2 ]

let write_builders ~output_dir t =
  let {
    namespace;
    service_details;
    structure_shapes;
    alias_context;
    operation_shapes;
    namespace_module_mapping;
    _;
  } =
    t
  in
  let namespace_resolver =
    Codegen.Namespace_resolver.Namespace_resolver.create ~current_namespace:namespace
      ~namespace_module_mapping
  in
  let filename = "builders" in
  let r1 =
    write_output ~output_dir ~filename:(filename ^ ".ml") (fun output_fmt ->
        Gen_builders.generate ~operation_shapes ~structure_shapes ~alias_context ~namespace_resolver
          output_fmt)
  in
  let r2 =
    write_output ~output_dir ~filename:(filename ^ ".mli") (fun output_fmt ->
        Gen_builders.generate_mli ~operation_shapes ~structure_shapes ~alias_context
          ~namespace_resolver output_fmt)
  in
  Result.all_unit [ r1; r2 ]

let write_operations ~output_dir t =
  let {
    service_details;
    operation_shapes;
    structure_shapes;
    alias_context;
    namespace_module_mapping;
    shape_resolver;
    _;
  } =
    t
  in
  let filename = "operations" in
  let name, service, service_details =
    service_details |> Option.value_exn ~message:"no service shape present"
  in
  let namespace_resolver =
    (* if Map.is_empty namespace_module_mapping then None *)
    (* else ( *)
    let current_namespace = Codegen.Util.symbolNamespace name in
    (* Some *)
    Codegen.Namespace_resolver.Namespace_resolver.create ~current_namespace
      ~namespace_module_mapping
  in
  let r1 =
    write_output ~output_dir ~filename:(filename ^ ".ml") (fun output_fmt ->
        Gen_operations.generate ~name ~service ~operation_shapes ~structure_shapes ~alias_context
          ~namespace_resolver ~shape_resolver output_fmt)
  and r2 =
    write_output ~output_dir ~filename:(filename ^ ".mli") (fun output_fmt ->
        Gen_operations.generate_mli ~name ~service ~operation_shapes ~structure_shapes
          ~alias_context ~namespace_resolver output_fmt)
  in
  Result.all_unit [ r1; r2 ]

let write_service ~output_dir t =
  let filename = "service" in
  let { shapes; _ } = t in
  write_output ~output_dir ~filename:(filename ^ ".ml") (fun output_fmt ->
      SmithyHelpers.printServiceDetails shapes)

let empty_service : Ast.Shape.serviceShapeDetails =
  { version = ""; operations = None; traits = None }

let write_serialisers ~output_dir t =
  let {
    namespace;
    service_details;
    operation_shapes;
    structure_shapes;
    namespace_module_mapping;
    shape_resolver;
    _;
  } =
    t
  in
  let namespace_resolver =
    Codegen.Namespace_resolver.Namespace_resolver.create ~current_namespace:namespace
      ~namespace_module_mapping
  in
  let service = Option.value_map service_details ~default:empty_service ~f:(fun (_n, s, _t) -> s) in
  let filename =
    match SmithyHelpers.protocol_of_traits service.traits with
    | Query -> "query_serializers"
    | Json -> "json_serializers"
  in
  write_output ~output_dir ~filename:(filename ^ ".ml") (fun output_fmt ->
      Gen_serialisers.generate ~service ~operation_shapes ~structure_shapes ~shape_resolver
        ~namespace_resolver output_fmt)

let write_query_serialisers ~output_dir t =
  let { namespace; structure_shapes; namespace_module_mapping; shape_resolver; _ } = t in
  let namespace_resolver =
    Codegen.Namespace_resolver.Namespace_resolver.create ~current_namespace:namespace
      ~namespace_module_mapping
  in
  write_output ~output_dir ~filename:"query_serializers.ml" (fun output_fmt ->
      Gen_serialisers.generate ~protocol_override:SmithyHelpers.Query ~service:empty_service
        ~operation_shapes:[] ~structure_shapes ~shape_resolver ~namespace_resolver output_fmt)

let write_query_deserialisers ~output_dir t =
  let { namespace; structure_shapes; namespace_module_mapping; shape_resolver; _ } = t in
  let namespace_resolver =
    Codegen.Namespace_resolver.Namespace_resolver.create ~current_namespace:namespace
      ~namespace_module_mapping
  in
  write_output ~output_dir ~filename:"query_deserializers.ml" (fun output_fmt ->
      Gen_deserialisers.generate ~protocol_override:SmithyHelpers.Query ~service:empty_service
        ~operation_shapes:[] ~structure_shapes ~shape_resolver ~namespace_resolver output_fmt)

let write_deserialisers ~output_dir t =
  let {
    namespace;
    service_details;
    operation_shapes;
    structure_shapes;
    namespace_module_mapping;
    shape_resolver;
    _;
  } =
    t
  in
  let namespace_resolver =
    Codegen.Namespace_resolver.Namespace_resolver.create ~current_namespace:namespace
      ~namespace_module_mapping
  in
  let service = Option.value_map service_details ~default:empty_service ~f:(fun (_n, s, _t) -> s) in
  let filename =
    match SmithyHelpers.protocol_of_traits service.traits with
    | Query -> "query_deserializers"
    | Json -> "json_deserializers"
  in
  write_output ~output_dir ~filename:(filename ^ ".ml") (fun output_fmt ->
      Gen_deserialisers.generate ~service ~operation_shapes ~structure_shapes ~shape_resolver
        ~namespace_resolver output_fmt)

let write_protocol_tests ~output_dir t =
  let {
    namespace;
    service_details;
    operation_shapes;
    structure_shapes;
    alias_context;
    namespace_module_mapping;
    shape_resolver;
    _;
  } =
    t
  in
  let namespace_resolver =
    Codegen.Namespace_resolver.Namespace_resolver.create ~current_namespace:namespace
      ~namespace_module_mapping
  in
  let service = Option.map service_details ~f:(fun (_name, svc, _trait) -> svc) in
  let filename = "protocol_tests" in
  write_output ~output_dir ~filename:(filename ^ ".ml") (fun output_fmt ->
      Gen_protocol_tests.generate_ml ~shape_resolver ~structure_shapes ~operation_shapes
        ~alias_context ~service ~namespace_resolver output_fmt)

let write_module ~output_dir ~filename t =
  let {
    namespace;
    service_details;
    operation_shapes;
    structure_shapes;
    alias_context;
    namespace_module_mapping;
    _;
  } =
    t
  in
  let namespace_resolver =
    Codegen.Namespace_resolver.Namespace_resolver.create ~current_namespace:namespace
      ~namespace_module_mapping
  in
  let service = Option.value_map service_details ~default:empty_service ~f:(fun (_n, s, _t) -> s) in
  let protocol = SmithyHelpers.protocol_of_traits service.traits in
  let r1 =
    write_output ~output_dir ~filename:(filename ^ ".ml") (fun output_fmt ->
        Gen_module.generate ~service_details ~protocol output_fmt)
  in
  let r2 =
    write_output ~output_dir ~filename:(filename ^ ".mli") (fun output_fmt ->
        Gen_module.generate_mli ~service_details ~namespace_resolver ~operation_shapes
          ~structure_shapes ~alias_context ~protocol output_fmt)
  in
  Result.all_unit [ r1; r2 ]

(** Accesors **)

(** Get the list of operations as (name, operationShapeDetails, targets list *)
let operations t = t.operation_shapes

let service_details t = t.service_details
