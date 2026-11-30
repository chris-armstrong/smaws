open Smithy_ast.Endpoint_rules
module Parse = Smaws_parse.Endpoint_rules_parse

let template = Alcotest.testable pp_template equal_template
let expr = Alcotest.testable pp_expr equal_expr

let parse_template s =
  match Parse.parse_template ~path:"test" s with
  | Ok t -> t
  | Error e -> Alcotest.fail (Smaws_parse.Json.Decode.jsonParseErrorToString e)

let template_tests =
  [
    Alcotest.test_case "variables and attributes" `Quick (fun () ->
        Alcotest.check template "parsed"
          [
            Literal "https://svc.";
            Var ("Region", []);
            Literal ".";
            Var ("PartitionResult", [ Field "dualStackDnsSuffix" ]);
            Literal "/";
            Var ("Arn", [ Field "resourceId"; Index 1 ]);
          ]
          (parse_template
             "https://svc.{Region}.{PartitionResult#dualStackDnsSuffix}/{Arn#resourceId[1]}"));
    Alcotest.test_case "escaped braces" `Quick (fun () ->
        Alcotest.check template "parsed"
          [ Literal "{literal}"; Var ("X", []) ]
          (parse_template "{{literal}}{X}"));
    Alcotest.test_case "plain string" `Quick (fun () ->
        Alcotest.check template "parsed" [ Literal "sigv4" ] (parse_template "sigv4"));
    Alcotest.test_case "unclosed" `Quick (fun () ->
        Alcotest.(check bool)
          "error" true
          (Result.is_error (Parse.parse_template ~path:"t" "{Region")));
  ]

let expr_tests =
  [
    Alcotest.test_case "getAttr" `Quick (fun () ->
        let json =
          Yojson.Safe.from_string
            {|{"fn": "getAttr", "argv": [{"ref": "bucketArn"}, "resourceId[2]"]}|}
        in
        Alcotest.(check (result expr reject))
          "parsed"
          (Ok (Get_attr (Ref "bucketArn", [ Field "resourceId"; Index 2 ])))
          (Parse.parse_expr ~path:"t" json));
    Alcotest.test_case "unsupported function" `Quick (fun () ->
        let rule_set =
          Yojson.Safe.from_string
            {|{"version": "1.0", "parameters": {},
               "rules": [{"type": "error", "conditions": [{"fn": "frobnicate", "argv": []}],
                          "error": "x"}]}|}
          |> Parse.parse_rule_set |> Result.get_ok
        in
        Alcotest.(check bool)
          "raises" true
          (match Codegen.Endpoint_resolver.compile_rule_set rule_set with
          | _ -> false
          | exception Codegen.Endpoint_resolver.Unsupported _ -> true));
    Alcotest.test_case "template expansion" `Quick (fun () ->
        let rule_set =
          Yojson.Safe.from_string
            {|{"version": "1.0",
               "parameters": {"Region": {"type": "string", "builtIn": "AWS::Region"}},
               "rules": [{"type": "endpoint",
                          "conditions": [{"fn": "isSet", "argv": [{"ref": "Region"}]},
                                         {"fn": "aws.partition", "argv": [{"ref": "Region"}],
                                          "assign": "PartitionResult"}],
                          "endpoint": {"url": "https://svc.{Region}.{PartitionResult#dnsSuffix}"}}]}|}
          |> Parse.parse_rule_set |> Result.get_ok
        in
        let code =
          Ppxlib.Pprintast.string_of_expression
            (Codegen.Endpoint_resolver.compile_rule_set rule_set)
          |> Str.global_replace (Str.regexp "[ \n]+") " "
        in
        let contains fragment =
          Alcotest.(check bool)
            (fragment ^ " in:\n" ^ code)
            true
            (Base.String.is_substring code ~substring:fragment)
        in
        (* isSet narrows the optional parameter for the following conditions *)
        contains "let* region in";
        contains "let* partition_result = R.partition region in";
        contains
          "String.concat \"\" [\"https://svc.\"; region; \".\"; \
           partition_result.R.Partition.dns_suffix]");
    Alcotest.test_case "variable names" `Quick (fun () ->
        List.iter
          (fun (name, expected) ->
            Alcotest.(check string) name expected (Codegen.Endpoint_resolver.var_name name))
          [
            ("UseFIPS", "use_fips");
            ("UseDualStack", "use_dual_stack");
            ("PartitionResult", "partition_result");
            ("AccountIdEndpointMode", "account_id_endpoint_mode");
            ("url", "url");
          ]);
  ]

module Path = Codegen.Endpoint_params.Path

let path = Alcotest.testable Path.pp Path.equal

let path_tests =
  let parses source expected =
    Alcotest.test_case source `Quick (fun () ->
        Alcotest.check path "parsed" expected (Path.parse source))
  in
  let rejects source =
    Alcotest.test_case source `Quick (fun () ->
        match Path.parse source with
        | exception Codegen.Endpoint_params.Unsupported _ -> ()
        | _ -> Alcotest.fail "expected the path to be rejected")
  in
  [
    parses "TableCreationParameters.TableName"
      [ Field "TableCreationParameters"; Field "TableName" ];
    parses "keys(RequestItems)" [ Keys [ Field "RequestItems" ] ];
    parses "TransactItems[*].Get.TableName"
      [ Field "TransactItems"; Wildcard; Field "Get"; Field "TableName" ];
    parses "TransactItems[*].[ConditionCheck.TableName, Put.TableName][]"
      [
        Field "TransactItems";
        Wildcard;
        Multi_select
          [ [ Field "ConditionCheck"; Field "TableName" ]; [ Field "Put"; Field "TableName" ] ];
        Flatten;
      ];
    rejects "Items[0]";
    rejects "Items[?Name == 'x']";
    rejects "length(Items)";
    rejects "Items.*";
    rejects "Items | [0]";
  ]

let () =
  Alcotest.run "Endpoint rules"
    [
      ("templates", template_tests);
      ("expressions", expr_tests);
      ("operationContextParams paths", path_tests);
    ]
