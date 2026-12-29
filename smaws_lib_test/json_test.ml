(** Tests for the JSON (de)serialisation helpers used by the generated AWS JSON clients. *)

open Smaws_Lib
open Json.DeserializeHelpers

let error = Alcotest.testable pp_jsonParseError equal_jsonParseError
let parse = Protocols.AwsJson.json_of_string
let print = Protocols.AwsJson.json_to_string

(* These follow the shape of the generated deserialisers. *)
let item_of_yojson tree path = value_for_key string_of_yojson "Id" (assoc_of_yojson tree path) path

let optional converter key tree path =
  option_of_yojson (value_for_key converter key) (assoc_of_yojson tree path) path

let required converter key tree path = value_for_key converter key (assoc_of_yojson tree path) path

let check expected_type converter name json expected =
  Alcotest.(check (result expected_type error))
    name expected
    (deserialize_res converter (parse json))

let optional_member () =
  let check = check Alcotest.(option string) (optional item_of_yojson "Item") in
  check "absent" "{}" (Ok None);
  check "null" {|{"Item":null}|} (Ok None);
  check "present" {|{"Item":{"Id":"a"}}|} (Ok (Some "a"));
  let missing_id = Error (InvalidMemberError (NoValueError "$.Item.Id")) in
  check "present without its required member" {|{"Item":{}}|} missing_id;
  check "present with a null required member" {|{"Item":{"Id":null}}|} missing_id;
  check "present with a mistyped member" {|{"Item":{"Id":1}}|}
    (Error (WrongTypeError ("$.Item.Id", "string")))

let required_member () =
  let check = check Alcotest.string (required item_of_yojson "Item") in
  check "absent" "{}" (Error (NoValueError "$.Item"));
  check "present without its required member" {|{"Item":{}}|}
    (Error (InvalidMemberError (NoValueError "$.Item.Id")))

let nested_member () =
  check
    Alcotest.(option (list string))
    (optional (list_of_yojson item_of_yojson) "Items")
    "inside a list" {|{"Items":[{"Id":"a"},{}]}|}
    (Error (InvalidMemberError (NoValueError "$.Items.1.Id")));
  check
    Alcotest.(option (option string))
    (optional (optional item_of_yojson "Item") "Outer")
    "wrapped once however deep" {|{"Outer":{"Item":{}}}|}
    (Error (InvalidMemberError (NoValueError "$.Outer.Item.Id")))

let long_limits () =
  List.iter
    (fun (value, digits) ->
      Alcotest.(check string)
        ("written as a number: " ^ digits)
        digits
        (print (Json.SerializeHelpers.long_to_yojson value));
      check Alcotest.int64 (required long_of_yojson "Long") ("read: " ^ digits)
        (Printf.sprintf {|{"Long":%s}|} digits)
        (Ok value))
    [
      (Int64.max_int, "9223372036854775807");
      (Int64.min_int, "-9223372036854775808");
      (Int64.succ (Int64.of_int max_int), "4611686018427387904");
      (Int64.of_int max_int, "4611686018427387903");
    ];
  check Alcotest.int64 (required long_of_yojson "Long") "beyond 64 bits"
    {|{"Long":9223372036854775808}|}
    (Error (WrongTypeError ("$.Long", "long")))

let () =
  Alcotest.run "Json"
    [
      ( "missing members",
        [
          ("optional", `Quick, optional_member);
          ("required", `Quick, required_member);
          ("nested", `Quick, nested_member);
        ] );
      ("numbers", [ ("long limits", `Quick, long_limits) ]);
    ]
