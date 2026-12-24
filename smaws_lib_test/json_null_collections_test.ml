(* Null entries of JSON lists and maps: discarded from dense collections, kept in [@sparse] ones. *)

open Smaws_Lib.Json.DeserializeHelpers

let parse converter json = deserialize_res converter (Yojson.Safe.from_string json)
let ok = function Ok value -> value | Error error -> Alcotest.fail (jsonParseErrorToString error)
let entry (key, value) = key ^ "=" ^ value

let nullable = function
  | Smaws_Lib.CoreTypes.Nullable.Null -> "<null>"
  | Smaws_Lib.CoreTypes.Nullable.Value value -> value

let check_strings = Alcotest.(check (list string))

let dense_list () =
  let strings = parse (list_of_yojson string_of_yojson) in
  check_strings "nulls discarded" [ "a"; "b" ] (ok (strings {|["a", null, "b"]|}));
  check_strings "only nulls" [] (ok (strings "[null]"));
  check_strings "no nulls" [ "a"; "b" ] (ok (strings {|["a", "b"]|}))

let dense_map () =
  let strings = parse (map_of_yojson string_of_yojson string_of_yojson) in
  check_strings "nulls discarded" [ "a=1"; "c=3" ]
    (ok (strings {|{"a": "1", "b": null, "c": "3"}|}) |> List.map entry);
  check_strings "only nulls" [] (ok (strings {|{"a": null}|}) |> List.map entry)

let sparse_list () =
  let strings = parse (sparse_list_of_yojson (nullable_of_yojson string_of_yojson)) in
  check_strings "nulls kept" [ "a"; "<null>" ] (ok (strings {|["a", null]|}) |> List.map nullable)

let sparse_map () =
  let strings =
    parse (sparse_map_of_yojson string_of_yojson (nullable_of_yojson string_of_yojson))
  in
  check_strings "nulls kept" [ "a=1"; "b=<null>" ]
    (ok (strings {|{"a": "1", "b": null}|})
    |> List.map (fun (key, value) -> entry (key, nullable value)))

(* Discarding entries must not shift the index reported for a later one, nor hide a wrong type. *)
let errors () =
  let check_error message expected result =
    match result with
    | Ok _ -> Alcotest.fail (message ^ ": expected an error")
    | Error error -> Alcotest.(check bool) message true (equal_jsonParseError expected error)
  in
  check_error "list index"
    (WrongTypeError ("$.2", "string"))
    (parse (list_of_yojson string_of_yojson) {|["a", null, 1]|});
  check_error "map key"
    (WrongTypeError ("$.b", "string"))
    (parse (map_of_yojson string_of_yojson string_of_yojson) {|{"a": null, "b": 1}|});
  check_error "null list"
    (WrongTypeError ("$", "list"))
    (parse (list_of_yojson string_of_yojson) "null");
  check_error "null map"
    (WrongTypeError ("$", "map"))
    (parse (map_of_yojson string_of_yojson string_of_yojson) "null")

let () =
  Alcotest.run "json_null_collections"
    [
      ( "null entries",
        [
          ("dense list", `Quick, dense_list);
          ("dense map", `Quick, dense_map);
          ("sparse list", `Quick, sparse_list);
          ("sparse map", `Quick, sparse_map);
          ("errors", `Quick, errors);
        ] );
    ]
