(* Run the smithy.rules#endpointTests of every generated SDK against its compiled resolver. Each
   test case supplies the endpoint parameters directly ([params]); the [operationInputs] variant,
   which binds parameters from an operation call, is covered by unit tests of the generated
   operations instead. *)

module Rules = Smithy_ast.Endpoint_rules
module Endpoints = Smaws_Lib.Endpoints

let test_cases model_file =
  let model = Yojson.Safe.from_file model_file in
  let open Yojson.Safe.Util in
  let service =
    model |> member "shapes" |> to_assoc
    |> List.find (fun (_, shape) -> member "type" shape = `String "service")
    |> snd
  in
  let trait = service |> member "traits" |> member "smithy.rules#endpointTests" in
  match
    Smaws_parse.Smithy.parseTrait "smithy.rules#endpointTests"
      (Ok { Smaws_parse.Json.Decode.tree = trait; path = model_file })
  with
  | Ok (Smithy_ast.Trait.RulesEndpointTests tests) -> tests
  | Ok _ -> failwith "unexpected trait"
  | Error error -> failwith (Smaws_parse.Json.Decode.jsonParseErrorToString error)

let param_value : Rules.parameter_value -> Endpoints.value = function
  | Value_string s -> String s
  | Value_bool b -> Bool b
  | Value_string_array l -> String_array l

let rec normalize (json : Yojson.Safe.t) : Yojson.Safe.t =
  match json with
  | `Assoc fields ->
      `Assoc
        (fields
        |> List.map (fun (k, v) -> (k, normalize v))
        |> List.sort (fun (k1, _) (k2, _) -> String.compare k1 k2))
  | `List l -> `List (List.map normalize l)
  | json -> json

let show_headers headers =
  headers |> List.map (fun (k, vs) -> k ^ ": " ^ String.concat ", " vs) |> String.concat "; "

(** [None] when the resolver meets the expectation, otherwise a description of the mismatch. *)
let check (resolve : Endpoints.resolver) (test : Rules.test_case) =
  let result = resolve (List.map (fun (k, v) -> (k, param_value v)) test.params) in
  match (test.expect, result) with
  | Expect_error expected, Error actual when String.equal expected actual -> None
  | Expect_error expected, Error actual ->
      Some (Printf.sprintf "expected error %S, got error %S" expected actual)
  | Expect_error expected, Ok endpoint ->
      Some (Printf.sprintf "expected error %S, got endpoint %s" expected endpoint.url)
  | Expect_endpoint _, Error actual -> Some (Printf.sprintf "unexpected error %S" actual)
  | Expect_endpoint { url; headers; properties }, Ok endpoint ->
      let sort = List.sort compare in
      let actual_properties =
        normalize (`Assoc (endpoint.properties :> (string * Yojson.Safe.t) list))
      in
      if not (String.equal url endpoint.url) then
        Some (Printf.sprintf "expected url %s, got %s" url endpoint.url)
      else if sort headers <> sort endpoint.headers then
        Some
          (Printf.sprintf "expected headers [%s], got [%s]" (show_headers headers)
             (show_headers endpoint.headers))
      else if not (Yojson.Safe.equal (normalize properties) actual_properties) then
        Some
          (Printf.sprintf "expected properties %s, got %s"
             (Yojson.Safe.to_string (normalize properties))
             (Yojson.Safe.to_string actual_properties))
      else if List.mem_assoc "Endpoint" test.params then None
      else
        Endpoints.validate_url endpoint.url |> Result.fold ~ok:(fun () -> None) ~error:Option.some

let total = ref 0

let service_test (service, model_file, resolve) =
  Alcotest.test_case service `Quick (fun () ->
      let tests = test_cases model_file in
      if tests = [] then Alcotest.fail "no endpoint test cases";
      total := !total + List.length tests;
      let failures =
        List.filter_map
          (fun (test : Rules.test_case) ->
            check resolve test
            |> Option.map (fun failure ->
                Printf.sprintf "%s: %s"
                  (Option.value test.documentation ~default:"<undocumented>")
                  failure))
          tests
      in
      if failures <> [] then
        Alcotest.failf "%d/%d endpoint tests failed:\n%s" (List.length failures) (List.length tests)
          (String.concat "\n" failures))

let () =
  if Registry.services = [] then failwith "no SDK found in sdks/*/dune";
  at_exit (fun () ->
      Printf.printf "Ran %d endpoint test cases from %d services\n" !total
        (List.length Registry.services));
  Alcotest.run "endpoint rules" [ ("endpointTests", List.map service_test Registry.services) ]
