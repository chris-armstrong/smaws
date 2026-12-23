open Base
open Shape
open Dependencies

type operationTriple = string * operationShapeDetails * string list

let shapesWithTargets shapes =
  List.map shapes ~f:(fun Shape.{ name; descriptor } ->
      let open Dependencies in
      { name; descriptor; targets = Dependencies.getTargets descriptor; recursWith = None })

(** Partition a list of shapes in into the service shape, the operation shapes and the remaining
    shapes.

    The operations shape is provided with its name, the operation details and the list of its
    targets *)
let partitionOperationShapes shapesWithTargets =
  let service, _remaining =
    List.partition_map shapesWithTargets ~f:(fun { descriptor; name; targets; recursWith } ->
        match descriptor with
        | ServiceShape x -> Base.Either.First (name, x)
        | _ -> Base.Either.Second { name; descriptor; targets; recursWith })
  in
  let operations, structured =
    List.partition_map shapesWithTargets ~f:(fun { descriptor; name; targets; recursWith } ->
        match descriptor with
        | OperationShape x -> Base.Either.First (name, x, targets)
        | _ -> Base.Either.Second { name; descriptor; targets; recursWith })
  in
  (* AWS service models have one service per namespace, but the protocol-test
     model sometimes adds a small auxiliary service next to the main one. *)
  let main_service =
    List.max_elt service ~compare:(fun (_, a) (_, b) ->
        let count (s : serviceShapeDetails) =
          Option.value_map s.operations ~default:0 ~f:List.length
        in
        Int.compare (count a) (count b))
  in
  (main_service, operations |> List.rev, structured)

let operationDependencies (operationDetailsList : operationTriple list) =
  operationDetailsList |> List.map ~f:(fun (_, _, targets) -> targets) |> List.concat

let partitionDependentStructures allStructures allDependencies =
  allStructures
  |> List.partition_tf ~f:(function
    | Shape.{ name; descriptor = StructureShape _ } ->
        List.exists allDependencies ~f:(fun dependency -> String.equal name dependency)
    | _ -> false)
