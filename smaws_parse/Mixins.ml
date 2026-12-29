open Base

(** Flattens the mixins of a Smithy JSON AST (https://smithy.io/2.0/spec/mixins.html).

    Published AWS service models are already flattened, but the protocol-test model is not. This
    works on the JSON rather than on the parsed shapes because traits are keyed by shape ID there,
    which is what inheritance is defined on, and because nothing after parsing needs to know about
    mixins. *)

type json = Yojson.Safe.t

let mixin_trait = "smithy.api#mixin"
let ( let* ) result f = Result.bind result ~f
let fields : json -> (string * json) list = function `Assoc fields -> fields | _ -> []
let find name json = List.Assoc.find (fields json) ~equal:String.equal name
let section name json = find name json |> Option.value_map ~default:[] ~f:fields

(* [inherited] followed by the new keys of [local]. Keys present in both keep their inherited
   position, with their values combined by [merge]. *)
let merge_fields ~merge inherited local =
  List.map inherited ~f:(fun (key, value) ->
      ( key,
        List.Assoc.find local ~equal:String.equal key
        |> Option.value_map ~default:value ~f:(merge value) ))
  @ List.filter local ~f:(fun (key, _) -> not (List.Assoc.mem inherited ~equal:String.equal key))

let override inherited local = merge_fields ~merge:(fun _ local -> local) inherited local

(* A redefined member keeps the traits it inherits, unless it sets them itself. *)
let merge_member inherited local : json =
  let merge_key (key, value) =
    if String.equal key "traits" then
      (key, `Assoc (override (section "traits" inherited) (fields value)))
    else (key, value)
  in
  `Assoc (override (fields inherited) (List.map (fields local) ~f:merge_key))

let merge_members inherited local : json =
  `Assoc (merge_fields ~merge:merge_member (fields inherited) (fields local))

(* Properties other than members and traits: lists (such as the errors of an operation) and maps
   (such as the renames of a service) are merged, anything else is replaced by the local value. *)
let merge_property (inherited : json) (local : json) : json =
  match (inherited, local) with
  | `List inherited, `List local ->
      `List
        (inherited
        @ List.filter local ~f:(fun item -> not (List.mem inherited item ~equal:Yojson.Safe.equal))
        )
  | `Assoc inherited, `Assoc local -> `Assoc (override inherited local)
  | _ -> local

(* Combine two shapes, the properties of [local] taking precedence over those of [inherited]. *)
let merge_shape inherited local =
  let merge_key (key, value) =
    match find key inherited with
    | None -> (key, value)
    | Some inherited ->
        let merge =
          match key with
          | "traits" -> fun inherited local -> `Assoc (override (fields inherited) (fields local))
          | "members" -> merge_members
          | "member" | "key" | "value" -> merge_member
          | _ -> merge_property
        in
        (key, merge inherited value)
  in
  `Assoc (override (fields inherited) (List.map (fields local) ~f:merge_key))

let is_mixin shape = List.Assoc.mem (section "traits" shape) ~equal:String.equal mixin_trait

(* What a flattened mixin passes on to the shapes using it: everything but the mixin trait itself
   and the traits it declares as local. *)
let inheritable mixin : json =
  let traits = section "traits" mixin in
  let local_traits =
    match
      List.Assoc.find traits ~equal:String.equal mixin_trait |> Option.bind ~f:(find "localTraits")
    with
    | Some (`List names) ->
        List.filter_map names ~f:(function `String name -> Some name | _ -> None)
    | _ -> []
  in
  let is_local name = List.mem (mixin_trait :: local_traits) name ~equal:String.equal in
  `Assoc
    (List.map (fields mixin) ~f:(function
      | "traits", _ ->
          ("traits", `Assoc (List.filter traits ~f:(fun (name, _) -> not (is_local name))))
      | field -> field))

(** Copy the members, traits and other properties inherited from mixins into each of [shapes] (the
    [shapes] object of a model), and drop the mixins themselves. Fails if a mixin does not exist or
    if mixins form a cycle. *)
let flatten (shapes : json) : (json, Json.Decode.jsonParseError) Result.t =
  let error message = Error (Json.Decode.CustomError message) in
  let shapes_by_name =
    Map.of_alist_reduce (module String) (fields shapes) ~f:(fun first _ -> first)
  in
  let flattened = Hashtbl.create (module String) in
  (* [users] is the chain of shapes being flattened, innermost first. *)
  let rec flatten_shape ~users name shape =
    match Hashtbl.find flattened name with
    | Some shape -> Ok shape
    | None ->
        let* shape =
          match find "mixins" shape with
          | Some (`List mixins) ->
              let* inherited =
                List.fold_result mixins ~init:(`Assoc []) ~f:(fun inherited mixin ->
                    let* mixin = flatten_mixin ~users:(name :: users) mixin in
                    Ok (merge_shape inherited (inheritable mixin)))
              in
              let local =
                List.filter (fields shape) ~f:(fun (key, _) -> not (String.equal key "mixins"))
              in
              Ok (merge_shape inherited (`Assoc local))
          | _ -> Ok shape
        in
        Hashtbl.set flattened ~key:name ~data:shape;
        Ok shape
  and flatten_mixin ~users mixin =
    let user = List.hd_exn users in
    match find "target" mixin with
    | Some (`String name) when List.mem users name ~equal:String.equal ->
        error ("circular mixins: " ^ String.concat ~sep:" -> " (List.rev (name :: users)))
    | Some (`String name) -> (
        match Map.find shapes_by_name name with
        | Some shape -> flatten_shape ~users name shape
        | None -> error (user ^ " uses an unknown mixin: " ^ name))
    | _ -> error (user ^ " has a mixin without a target")
  in
  match shapes with
  | `Assoc shapes ->
      let* shapes =
        List.map shapes ~f:(fun (name, shape) ->
            let* flat = flatten_shape ~users:[] name shape in
            Ok (name, flat))
        |> Result.all
      in
      Ok (`Assoc (List.filter shapes ~f:(fun (_, shape) -> not (is_mixin shape))))
  | _ -> Ok shapes
