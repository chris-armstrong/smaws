(* Mixin flattening. Unless noted otherwise, the models are the examples of
   https://smithy.io/2.0/spec/mixins.html, translated to the JSON AST. *)

let json = Alcotest.testable Yojson.Safe.pretty_print Yojson.Safe.equal

let flatten shapes =
  Smaws_parse.Mixins.flatten (Yojson.Safe.from_string shapes)
  |> Result.map_error Smaws_parse.Json.Decode.jsonParseErrorToString

(* The order of members matters, so objects are compared with their keys in order. *)
let check_flattens message ~expected shapes =
  Alcotest.(check (result json string))
    message
    (Ok (Yojson.Safe.from_string expected))
    (flatten shapes)

(* The order of traits does not matter. *)
let check_traits message ~expected ~shape shapes =
  match flatten shapes with
  | Error error -> Alcotest.fail error
  | Ok flat ->
      let traits = Yojson.Safe.Util.(flat |> member shape |> member "traits") in
      Alcotest.check json message
        (Yojson.Safe.sort (Yojson.Safe.from_string expected))
        (Yojson.Safe.sort traits)

let check_error message ~expected shapes =
  Alcotest.(check (result json string))
    message
    (Error ("Other parse error: " ^ expected))
    (flatten shapes)

let without_mixins () =
  let shapes = {|{ "a#S": { "type": "structure", "members": { "m": { "target": "a#T" } } } }|} in
  check_flattens "unchanged" ~expected:shapes shapes

let nested_mixins () =
  check_flattens "members of nested mixins come first"
    ~expected:
      {|{ "a#C": { "type": "structure",
                   "members": { "a": { "target": "S" }, "b": { "target": "S" }, "c": { "target": "S" } },
                   "traits": {} } }|}
    {|{ "a#C": { "type": "structure", "mixins": [{ "target": "a#MixinB" }],
                 "members": { "c": { "target": "S" } } },
        "a#MixinB": { "type": "structure", "mixins": [{ "target": "a#MixinA" }],
                      "members": { "b": { "target": "S" } }, "traits": { "smithy.api#mixin": {} } },
        "a#MixinA": { "type": "structure", "members": { "a": { "target": "S" } },
                      "traits": { "smithy.api#mixin": {} } } }|}

let member_order () =
  check_flattens "mixins from left to right, then local members"
    ~expected:
      {|{ "a#Input": { "type": "structure",
                       "members": { "nextToken": { "target": "S" }, "pageSize": { "target": "I" },
                                    "nameFilter": { "target": "S" }, "sizeFilter": { "target": "I" } },
                       "traits": {} } }|}
    {|{ "a#ByName": { "type": "structure", "members": { "nameFilter": { "target": "S" } },
                      "traits": { "smithy.api#mixin": {} } },
        "a#Paginated": { "type": "structure",
                         "members": { "nextToken": { "target": "S" }, "pageSize": { "target": "I" } },
                         "traits": { "smithy.api#mixin": {} } },
        "a#Input": { "type": "structure",
                     "mixins": [{ "target": "a#Paginated" }, { "target": "a#ByName" }],
                     "members": { "sizeFilter": { "target": "I" } } } }|}

let trait_precedence () =
  check_traits "later mixins win over earlier ones, local traits over both" ~shape:"a#StructD"
    ~expected:
      {|{ "doc": "D", "a#fourTrait": {}, "a#threeTrait": {}, "a#foo": 2, "a#twoTrait": {}, "a#oneTrait": {} }|}
    {|{ "a#StructA": { "type": "structure", "members": {},
                       "traits": { "doc": "A", "a#foo": 1, "a#oneTrait": {}, "smithy.api#mixin": {} } },
        "a#StructB": { "type": "structure", "members": {},
                       "traits": { "doc": "B", "a#foo": 2, "a#twoTrait": {}, "smithy.api#mixin": {} } },
        "a#StructC": { "type": "structure", "members": {},
                       "mixins": [{ "target": "a#StructA" }, { "target": "a#StructB" }],
                       "traits": { "doc": "C", "a#threeTrait": {}, "smithy.api#mixin": {} } },
        "a#StructD": { "type": "structure", "members": {}, "mixins": [{ "target": "a#StructC" }],
                       "traits": { "doc": "D", "a#fourTrait": {} } } }|}

let local_traits () =
  check_traits "local traits are not inherited" ~shape:"a#Public" ~expected:{|{ "a#kept": {} }|}
    {|{ "a#PrivateMixin": { "type": "structure", "members": { "foo": { "target": "S" } },
                            "traits": { "smithy.api#private": {}, "a#kept": {},
                                        "smithy.api#mixin": { "localTraits": ["smithy.api#private"] } } },
        "a#Public": { "type": "structure", "members": {}, "mixins": [{ "target": "a#PrivateMixin" }] } }|}

let redefined_members () =
  (* The [Valid] example of the specification, plus a trait set by the shape itself. *)
  check_flattens "traits of every definition of a member are combined"
    ~expected:
      {|{ "a#Valid": { "type": "structure",
                       "members": { "a": { "target": "S",
                                           "traits": { "doc": "local", "private": {}, "required": {} } } },
                       "traits": {} } }|}
    {|{ "a#A1": { "type": "structure",
                  "members": { "a": { "target": "S", "traits": { "doc": "A1", "private": {} } } },
                  "traits": { "smithy.api#mixin": {} } },
        "a#A2": { "type": "structure",
                  "members": { "a": { "target": "S", "traits": { "required": {} } } },
                  "traits": { "smithy.api#mixin": {} } },
        "a#Valid": { "type": "structure", "mixins": [{ "target": "a#A1" }, { "target": "a#A2" }],
                     "members": { "a": { "target": "S", "traits": { "doc": "local" } } } } }|}

let shapes_without_members () =
  check_traits "string shapes inherit traits" ~shape:"a#Username"
    ~expected:{|{ "smithy.api#pattern": "[a-z]*", "smithy.api#length": { "min": 8 } }|}
    {|{ "a#AlphaNumeric": { "type": "string",
                            "traits": { "smithy.api#pattern": "[a-z]*", "smithy.api#mixin": {} } },
        "a#Username": { "type": "string", "mixins": [{ "target": "a#AlphaNumeric" }],
                        "traits": { "smithy.api#length": { "min": 8 } } } }|}

let operation_errors () =
  check_flattens "errors are merged, input and output are kept"
    ~expected:
      {|{ "a#GetUsername": { "type": "operation", "input": { "target": "a#In" },
                             "output": { "target": "a#Out" },
                             "errors": [{ "target": "a#ValidationError" }, { "target": "a#NotFoundError" }],
                             "traits": {} } }|}
    {|{ "a#Validated": { "type": "operation", "input": { "target": "smithy.api#Unit" },
                         "output": { "target": "smithy.api#Unit" },
                         "errors": [{ "target": "a#ValidationError" }],
                         "traits": { "smithy.api#mixin": {} } },
        "a#GetUsername": { "type": "operation", "mixins": [{ "target": "a#Validated" }],
                           "input": { "target": "a#In" }, "output": { "target": "a#Out" },
                           "errors": [{ "target": "a#NotFoundError" }] } }|}

let service_properties () =
  check_flattens "operations and renames are merged, the version is replaced"
    ~expected:
      {|{ "a#C": { "type": "service", "version": "C",
                   "operations": [{ "target": "a#OpA" }, { "target": "a#OpB" }, { "target": "a#OpC" }],
                   "traits": {},
                   "rename": { "a#AIn": "ARequest", "a#AOut": "AResponse", "a#BIn": "BRequest" } } }|}
    {|{ "a#A": { "type": "service", "version": "A", "operations": [{ "target": "a#OpA" }],
                 "traits": { "smithy.api#mixin": {} } },
        "a#B": { "type": "service", "version": "B", "mixins": [{ "target": "a#A" }],
                 "operations": [{ "target": "a#OpB" }],
                 "rename": { "a#AIn": "ARequest", "a#AOut": "AResult" },
                 "traits": { "smithy.api#mixin": {} } },
        "a#C": { "type": "service", "version": "C", "mixins": [{ "target": "a#B" }],
                 "operations": [{ "target": "a#OpC" }],
                 "rename": { "a#AOut": "AResponse", "a#BIn": "BRequest" } } }|}

let unknown_mixin () =
  check_error "unknown mixin" ~expected:"a#S uses an unknown mixin: a#Missing"
    {|{ "a#S": { "type": "structure", "members": {}, "mixins": [{ "target": "a#Missing" }] } }|}

let circular_mixins () =
  check_error "cycle" ~expected:"circular mixins: a#CycleA -> a#CycleB -> a#CycleA"
    {|{ "a#CycleA": { "type": "structure", "members": {}, "mixins": [{ "target": "a#CycleB" }],
                      "traits": { "smithy.api#mixin": {} } },
        "a#CycleB": { "type": "structure", "members": {}, "mixins": [{ "target": "a#CycleA" }],
                      "traits": { "smithy.api#mixin": {} } } }|};
  check_error "self reference" ~expected:"circular mixins: a#S -> a#S"
    {|{ "a#S": { "type": "structure", "members": {}, "mixins": [{ "target": "a#S" }] } }|}

(* Not from the specification: sharing a mixin is not a cycle. *)
let shared_mixin () =
  check_flattens "a mixin reached twice"
    ~expected:
      {|{ "a#S": { "type": "structure", "members": { "m": { "target": "S" } }, "traits": {} } }|}
    {|{ "a#Base": { "type": "structure", "members": { "m": { "target": "S" } },
                    "traits": { "smithy.api#mixin": {} } },
        "a#L": { "type": "structure", "members": {}, "mixins": [{ "target": "a#Base" }],
                 "traits": { "smithy.api#mixin": {} } },
        "a#R": { "type": "structure", "members": {}, "mixins": [{ "target": "a#Base" }],
                 "traits": { "smithy.api#mixin": {} } },
        "a#S": { "type": "structure", "members": {},
                 "mixins": [{ "target": "a#L" }, { "target": "a#R" }] } }|}

(* Not from the specification: errors reach the caller of the parser. *)
let parse_model () =
  let parse shapes =
    Smaws_parse.Json.Decode.parseJsonString
      (Printf.sprintf {|{ "smithy": "2.0", "shapes": %s }|} shapes)
      Smaws_parse.Smithy.parseModel
  in
  (match
     parse
       {|{ "a#M": { "type": "structure", "members": { "m": { "target": "a#T" } },
                    "traits": { "smithy.api#mixin": {} } },
           "a#S": { "type": "structure", "members": {}, "mixins": [{ "target": "a#M" }] } }|}
   with
  | Ok [ { name = "a#S"; descriptor = StructureShape { members = [ { name = "m"; _ } ]; _ } } ] ->
      ()
  | Ok _ -> Alcotest.fail "unexpected shapes"
  | Error error -> Alcotest.fail (Smaws_parse.Json.Decode.jsonParseErrorToString error));
  match
    parse {|{ "a#S": { "type": "structure", "members": {}, "mixins": [{ "target": "a#M" }] } }|}
  with
  | Ok _ -> Alcotest.fail "expected an error"
  | Error error ->
      Alcotest.(check string)
        "error" "Other parse error: a#S uses an unknown mixin: a#M"
        (Smaws_parse.Json.Decode.jsonParseErrorToString error)

let () =
  Alcotest.run "Mixins"
    [
      ( "flatten",
        [
          ("without mixins", `Quick, without_mixins);
          ("nested mixins", `Quick, nested_mixins);
          ("member order", `Quick, member_order);
          ("trait precedence", `Quick, trait_precedence);
          ("local traits", `Quick, local_traits);
          ("redefined members", `Quick, redefined_members);
          ("shapes without members", `Quick, shapes_without_members);
          ("operation errors", `Quick, operation_errors);
          ("service properties", `Quick, service_properties);
          ("shared mixin", `Quick, shared_mixin);
        ] );
      ( "errors",
        [ ("unknown mixin", `Quick, unknown_mixin); ("circular mixins", `Quick, circular_mixins) ]
      );
      ("parser", [ ("parseModel", `Quick, parse_model) ]);
    ]
