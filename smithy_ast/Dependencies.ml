open Base
open Shape

type shapeWithTarget = {
  name : string;
  descriptor : shapeDescriptor;
  targets : string list;
  recursWith : shapeWithTarget list option;
}
[@@deriving show, equal]

(** Builtin Smithy shapes which are implied to be present in every context *)
let smithyImplicitShapes =
  [
    { name = "smithy.api#Unit"; descriptor = UnitShape; targets = []; recursWith = None };
    {
      name = "smithy.api#String";
      descriptor = StringShape { traits = None };
      targets = [];
      recursWith = None;
    };
    {
      name = "smithy.api#Boolean";
      descriptor = BooleanShape { traits = None };
      targets = [];
      recursWith = None;
    };
    {
      name = "smithy.api#PrimitiveBoolean";
      descriptor = BooleanShape { traits = None };
      targets = [];
      recursWith = None;
    };
    {
      name = "smithy.api#Integer";
      descriptor = IntegerShape { traits = None };
      targets = [];
      recursWith = None;
    };
    {
      name = "smithy.api#Timestamp";
      descriptor = TimestampShape { traits = None };
      targets = [];
      recursWith = None;
    };
    {
      name = "smithy.api#Long";
      descriptor = LongShape { traits = None };
      targets = [];
      recursWith = None;
    };
    {
      name = "smithy.api#PrimitiveLong";
      descriptor = LongShape { traits = None };
      targets = [];
      recursWith = None;
    };
    { name = "smithy.api#Document"; descriptor = DocumentShape; targets = []; recursWith = None };
    {
      name = "smithy.api#Float";
      descriptor = FloatShape { traits = None };
      targets = [];
      recursWith = None;
    };
    {
      name = "smithy.api#Double";
      descriptor = DoubleShape { traits = None };
      targets = [];
      recursWith = None;
    };
    {
      name = "smithy.api#Short";
      descriptor = ShortShape { traits = None };
      targets = [];
      recursWith = None;
    };
    {
      name = "smithy.api#Blob";
      descriptor = BlobShape { traits = None };
      targets = [];
      recursWith = None;
    };
    {
      name = "smithy.api#Byte";
      descriptor = ByteShape { traits = None };
      targets = [];
      recursWith = None;
    };
    {
      name = "smithy.api#PrimitiveByte";
      descriptor = ByteShape { traits = None };
      targets = [];
      recursWith = None;
    };
    {
      name = "smithy.api#PrimitiveShort";
      descriptor = ShortShape { traits = None };
      targets = [];
      recursWith = None;
    };
    {
      name = "smithy.api#PrimitiveInteger";
      descriptor = IntegerShape { traits = None };
      targets = [];
      recursWith = None;
    };
    {
      name = "smithy.api#PrimitiveFloat";
      descriptor = FloatShape { traits = None };
      targets = [];
      recursWith = None;
    };
    {
      name = "smithy.api#PrimitiveDouble";
      descriptor = DoubleShape { traits = None };
      targets = [];
      recursWith = None;
    };
    {
      name = "smithy.api#BigInteger";
      descriptor = BigIntegerShape { traits = None };
      targets = [];
      recursWith = None;
    };
    {
      name = "smithy.api#BigDecimal";
      descriptor = BigDecimalShape { traits = None };
      targets = [];
      recursWith = None;
    };
  ]

(** is a shape recursive with itself as a target (shapes with mutually dependent targets are
    {b mutually} recursive, but this function will not detect them)*)
let is_recursive_shape_with_target s =
  match s.descriptor with
  | StructureShape { members; _ } ->
      List.exists members ~f:(fun member -> String.equal member.target s.name)
  | UnionShape { members; _ } ->
      List.exists members ~f:(fun member -> String.equal member.target s.name)
  | _ -> false

(** resolve the target shape names referenced by the specified shape descriptor *)
let getTargets descriptor =
  match descriptor with
  | ListShape listShapeDetails -> [ listShapeDetails.target ]
  | OperationShape details ->
      List.concat
        [
          Option.value (Option.map details.input ~f:(fun extracted -> [ extracted ])) ~default:[];
          Option.value (Option.map details.output ~f:(fun extracted -> [ extracted ])) ~default:[];
          Option.value (Option.map details.errors ~f:(fun extracted -> extracted)) ~default:[];
        ]
  | StructureShape { members; _ } -> List.map members ~f:(fun member -> member.target)
  | ServiceShape { operations; _ } -> Option.value operations ~default:[]
  | MapShape { mapKey; mapValue; _ } -> [ mapKey.target; mapValue.target ]
  | BlobShape _ | BooleanShape _ | IntegerShape _ | StringShape _ | ResourceShape | TimestampShape _
  | ByteShape _ | BigIntegerShape _ | BigDecimalShape _ | ShortShape _ | FloatShape _ | UnitShape
  | LongShape _ | DoubleShape _ ->
      []
  | UnionShape { members; _ } -> List.map members ~f:(fun member -> member.target)
  | SetShape { target; _ } -> [ target ]
  | EnumShape { members; _ } -> List.map members ~f:(fun member -> member.target)
  | DocumentShape -> []
[@@ocaml.doc "\n * Get the targets for each shape type\n "]

let getTraits shape =
  shape
  |> ( function
  | StructureShape { traits; _ } -> traits
  | ServiceShape { traits; _ } -> traits
  | OperationShape { traits; _ } -> traits
  | MapShape { traits; _ } -> traits
  | ListShape { traits; _ } -> traits
  | SetShape { traits; _ } -> traits
  | UnionShape { traits; _ } -> traits
  | EnumShape { traits; _ } -> traits
  | ByteShape { traits; _ } -> traits
  | ShortShape { traits; _ } -> traits
  | IntegerShape { traits; _ } -> traits
  | LongShape { traits; _ } -> traits
  | FloatShape { traits; _ } -> traits
  | DoubleShape { traits; _ } -> traits
  | BigIntegerShape { traits; _ } -> traits
  | BigDecimalShape { traits; _ } -> traits
  | TimestampShape { traits; _ } -> traits
  | BlobShape { traits; _ } -> traits
  | StringShape { traits; _ } -> traits
  | BooleanShape { traits; _ } -> traits
  | DocumentShape -> None
  | UnitShape -> None
  | ResourceShape -> None )
  |> Option.value ~default:[]

let getShapeTargets shapes =
  List.map shapes ~f:(fun (shape : Shape.t) -> (shape, getTargets shape.descriptor))

module ShapeWithTargetGraph = struct
  type t = { vertices : shapeWithTarget list; by_name : (string, shapeWithTarget) Hashtbl.t }

  let create vertices =
    let by_name = Hashtbl.create (module String) ~size:(List.length vertices) in
    List.iter vertices ~f:(fun shape -> ignore (Hashtbl.add by_name ~key:shape.name ~data:shape));
    { vertices; by_name }

  module V = struct
    type t = shapeWithTarget

    let compare x y = String.compare x.name y.name
    let hash x = String.hash x.name
    let equal x y = String.equal x.name y.name
  end

  let iter_vertex (iterator : V.t -> unit) (g : t) = List.iter g.vertices ~f:iterator

  let iter_succ iterator g y =
    let { targets; _ } = y in
    List.iter targets ~f:(fun target_name ->
        match Hashtbl.find g.by_name target_name with
        | Some target -> iterator target
        | None -> Fmt.pr "Could not find dependency target %s for %s\n" target_name y.name)
end

module ShapeWithTargetComponents = Graph.Components.Make (ShapeWithTargetGraph)

let order shapesWithTargets =
  let graph = ShapeWithTargetGraph.create (shapesWithTargets @ smithyImplicitShapes) in
  let partitions = ShapeWithTargetComponents.scc_list graph in
  List.filter_map partitions ~f:(fun partition ->
      match partition with
      | [] -> None
      | a :: [] -> Some a
      | a :: x -> Some { a with recursWith = Some x })
