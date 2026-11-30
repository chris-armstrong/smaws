(* Run the [operationInputs] endpoint test cases of a few models through the generated operations
   and a mock HTTP client: the built-ins come from the configuration and credentials, the context
   parameters from the operation input, and the expected endpoint and auth scheme are checked
   against the request that was sent. *)

open Smaws_Test_Support_Lib
module Mock = (val Http_mock.create_http_mock ())

let http_type = (module Mock : Smaws_Lib.Http.Client with type t = Mock.t)

type built_ins = (string * Yojson.Basic.t) list

let config (built_ins : built_ins) =
  let string name = Option.map Yojson.Basic.Util.to_string (List.assoc_opt name built_ins) in
  let bool name =
    Option.map Yojson.Basic.Util.to_bool (List.assoc_opt name built_ins)
    |> Option.value ~default:false
  in
  let account_id_endpoint_mode =
    string "AWS::Auth::AccountIdEndpointMode"
    |> Option.map (function
      | "preferred" -> Smaws_Lib.Config.Preferred
      | "disabled" -> Disabled
      | "required" -> Required
      | mode -> failwith ("unknown account id endpoint mode " ^ mode))
    |> Option.value ~default:Smaws_Lib.Config.Preferred
  in
  let endpoint =
    string "SDK::Endpoint"
    |> Option.map (fun uri -> { Smaws_Lib.Config.uri = Some (Uri.of_string uri); headers = None })
  in
  let region = Option.get (string "AWS::Region") in
  Smaws_Lib.Config.make ?endpoint ~use_fips:(bool "AWS::UseFIPS")
    ~use_dual_stack:(bool "AWS::UseDualStack") ~account_id_endpoint_mode
    ~sts_use_global_endpoint:(bool "AWS::STS::UseGlobalEndpoint")
    ~resolveRegion:(fun () -> region)
    ~resolveAuth:(fun () ->
      Smaws_Lib.Auth.make ~access_key_id:"AKID" ~secret_access_key:"secret"
        ?account_id:(string "AWS::Auth::AccountId") ())
    ()

let endpoint_error = function
  | Error (`HttpError (Smaws_Lib.Http.HttpException (Smaws_Lib.Endpoints.Endpoint_error message)))
    ->
      Some message
  | _ -> None

(* An operation call from its JSON input; the endpoint resolution error, if any. *)
type operation = Mock.t Smaws_Lib.Context.t -> Yojson.Basic.t -> string option

let json_operation of_yojson request : operation =
 fun context input -> endpoint_error (request context (of_yojson input [ "$" ]))

module DynamoDB = struct
  module D = Smaws_Client_DynamoDB
  module J = D.Json_deserializers

  let operations =
    [
      ("ListTables", json_operation J.list_tables_input_of_yojson D.ListTables.request);
      ("BatchGetItem", json_operation J.batch_get_item_input_of_yojson D.BatchGetItem.request);
      ("DescribeTable", json_operation J.describe_table_input_of_yojson D.DescribeTable.request);
      ("BatchWriteItem", json_operation J.batch_write_item_input_of_yojson D.BatchWriteItem.request);
      ( "TransactGetItems",
        json_operation J.transact_get_items_input_of_yojson D.TransactGetItems.request );
      ( "TransactWriteItems",
        json_operation J.transact_write_items_input_of_yojson D.TransactWriteItems.request );
      ("ImportTable", json_operation J.import_table_input_of_yojson D.ImportTable.request);
    ]
end

module STS = struct
  let operations : (string * operation) list =
    [
      ( "GetCallerIdentity",
        fun context _ -> endpoint_error (Smaws_Client_STS.GetCallerIdentity.request context ()) );
    ]
end

module EventBridge = struct
  module E = Smaws_Client_EventBridge

  let operations =
    [
      ( "PutEvents",
        json_operation E.Json_deserializers.put_events_request_of_yojson E.PutEvents.request );
    ]
end

type expectation =
  | Endpoint of {
      url : string;
      headers : (string * string list) list;
      auth : Yojson.Basic.t option;
    }
  | Error of string

type case = {
  name : string;
  operation : string;
  built_ins : built_ins;
  input : Yojson.Basic.t;
  expect : expectation;
}

let model_cases model_file =
  let open Yojson.Basic.Util in
  let service =
    Yojson.Basic.from_file model_file |> member "shapes" |> to_assoc
    |> List.find (fun (_, shape) -> member "type" shape = `String "service")
    |> snd
  in
  service |> member "traits"
  |> member "smithy.rules#endpointTests"
  |> member "testCases" |> to_list
  |> List.concat_map (fun case ->
      let name = case |> member "documentation" |> to_string in
      let expect =
        let expect = member "expect" case in
        match member "error" expect with
        | `String message -> Error message
        | _ ->
            let endpoint = member "endpoint" expect in
            let headers =
              match member "headers" endpoint with
              | `Assoc headers ->
                  List.map (fun (name, values) -> (name, filter_string (to_list values))) headers
              | _ -> []
            in
            let auth =
              match endpoint |> path [ "properties"; "authSchemes" ] with
              | Some (`List (scheme :: _)) -> Some scheme
              | _ -> None
            in
            Endpoint { url = endpoint |> member "url" |> to_string; headers; auth }
      in
      (match member "operationInputs" case with `List inputs -> inputs | _ -> [])
      |> List.map (fun input ->
          {
            name;
            operation = input |> member "operationName" |> to_string;
            built_ins = (match member "builtInParams" input with `Assoc l -> l | _ -> []);
            input =
              (match member "operationParams" input with `Null -> `Assoc [] | params -> params);
            expect;
          }))

let header name (request : Mock.request) =
  List.find_map
    (fun (key, value) ->
      if String.lowercase_ascii key = String.lowercase_ascii name then Some value else None)
    request.headers

let credential_scope request =
  let authorization = Option.get (header "Authorization" request) in
  let credential = Str.regexp "Credential=[^/]*/[0-9]*/\\([^,]*\\)/aws4_request" in
  ignore (Str.search_forward credential authorization 0);
  Str.matched_group 1 authorization

let check_auth (auth : Yojson.Basic.t) request =
  let open Yojson.Basic.Util in
  match auth |> member "name" |> to_string with
  | "sigv4" ->
      let scope =
        (auth |> member "signingRegion" |> to_string)
        ^ "/"
        ^ (auth |> member "signingName" |> to_string)
      in
      Alcotest.(check string) "credential scope" scope (credential_scope request)
  | "sigv4a" ->
      let region_set =
        auth |> member "signingRegionSet" |> to_list |> List.map to_string |> String.concat ","
      in
      Alcotest.(check (option string))
        "region set" (Some region_set)
        (header "X-Amz-Region-Set" request);
      let authorization = Option.get (header "Authorization" request) in
      let prefix =
        Printf.sprintf "AWS4-ECDSA-P256-SHA256 Credential=AKID/%s/%s/aws4_request,"
          (String.sub (Option.get (header "X-Amz-Date" request)) 0 8)
          (auth |> member "signingName" |> to_string)
      in
      Alcotest.(check bool) "SigV4a authorization" true (String.starts_with ~prefix authorization)
  | name -> Alcotest.failf "unexpected auth scheme %s" name

let normalize_url url =
  let uri = Uri.of_string url in
  Uri.to_string (if Uri.path uri = "" then Uri.with_path uri "/" else uri)

let run_case operations case =
  Alcotest.test_case
    (case.operation ^ ": " ^ case.name)
    `Quick
    (fun () ->
      let operation =
        match List.assoc_opt case.operation operations with
        | Some operation -> operation
        | None -> Alcotest.failf "no driver for operation %s" case.operation
      in
      let context = Smaws_Lib.Context.make ~config:(config case.built_ins) ~http_type () in
      Mock.mock_response ~status:400 ~body:"{}" ();
      match (case.expect, operation context case.input) with
      | Error expected, Some message -> Alcotest.(check string) "error" expected message
      | Error expected, None -> Alcotest.failf "expected the error %S" expected
      | Endpoint _, Some message -> Alcotest.failf "unexpected endpoint error %S" message
      | Endpoint { url; headers; auth }, None ->
          let request = Mock.last_request () in
          Alcotest.(check string) "uri" (normalize_url url) (Uri.to_string request.uri);
          List.iter
            (fun (name, values) ->
              Alcotest.(check (option string))
                name
                (Some (String.concat "," values))
                (header name request))
            headers;
          Option.iter (fun auth -> check_auth auth request) auth)

(* operationContextParams of DynamoDB operations not covered by the model's test cases: the account
   id of the ARNs they bind selects the endpoint. *)
let dynamodb_context_params =
  let case operation input url =
    {
      name = "account from operationContextParams";
      operation;
      built_ins =
        [
          ("AWS::Region", `String "us-east-1");
          ("AWS::Auth::AccountIdEndpointMode", `String "required");
        ];
      input = Yojson.Basic.from_string input;
      expect = Endpoint { url; headers = []; auth = None };
    }
  in
  let table account = Printf.sprintf "arn:aws:dynamodb:us-east-1:%s:table/t" account in
  let key = {|"Key": {"pk": {"S": "v"}}|} in
  [
    case "TransactWriteItems"
      (Printf.sprintf
         {|{"TransactItems": [
             {"ConditionCheck": {"TableName": "%s", %s, "ConditionExpression": "c"}},
             {"Put": {"TableName": "%s", "Item": {}}}]}|}
         (table "111111111111") key (table "222222222222"))
      "https://111111111111.ddb.us-east-1.amazonaws.com";
    case "TransactWriteItems"
      (Printf.sprintf {|{"TransactItems": [{"Delete": {"TableName": "%s", %s}}]}|}
         (table "333333333333") key)
      "https://333333333333.ddb.us-east-1.amazonaws.com";
    case "TransactGetItems"
      (Printf.sprintf {|{"TransactItems": [{"Get": {"TableName": "%s", %s}}]}|}
         (table "444444444444") key)
      "https://444444444444.ddb.us-east-1.amazonaws.com";
    case "BatchWriteItem"
      (Printf.sprintf {|{"RequestItems": {"%s": [{"DeleteRequest": {%s}}]}}|} (table "555555555555")
         key)
      "https://555555555555.ddb.us-east-1.amazonaws.com";
    case "ImportTable"
      (Printf.sprintf
         {|{"S3BucketSource": {"S3Bucket": "b"}, "InputFormat": "CSV",
            "TableCreationParameters": {"TableName": "%s",
              "AttributeDefinitions": [], "KeySchema": []}}|}
         (table "666666666666"))
      "https://666666666666.ddb.us-east-1.amazonaws.com";
  ]

let configuration_tests =
  let with_env bindings f =
    let saved = List.map (fun (name, _) -> (name, Sys.getenv_opt name)) bindings in
    let set (name, value) = Unix.putenv name (Option.value value ~default:"") in
    List.iter (fun (name, value) -> set (name, Some value)) bindings;
    Fun.protect ~finally:(fun () -> List.iter set saved) f
  in
  let make () =
    Smaws_Lib.Config.make
      ~resolveRegion:(fun () -> "us-east-1")
      ~resolveAuth:Smaws_Lib.Auth.Dummy.resolve ()
  in
  [
    Alcotest.test_case "defaults" `Quick (fun () ->
        with_env
          [ ("AWS_ACCOUNT_ID_ENDPOINT_MODE", ""); ("AWS_STS_REGIONAL_ENDPOINTS", "") ]
          (fun () ->
            let config = make () in
            Alcotest.(check bool) "preferred" true (config.account_id_endpoint_mode = Preferred);
            Alcotest.(check bool) "regional STS" false config.sts_use_global_endpoint));
    Alcotest.test_case "environment" `Quick (fun () ->
        with_env
          [ ("AWS_ACCOUNT_ID_ENDPOINT_MODE", "Disabled"); ("AWS_STS_REGIONAL_ENDPOINTS", "legacy") ]
          (fun () ->
            let config = make () in
            Alcotest.(check bool) "disabled" true (config.account_id_endpoint_mode = Disabled);
            Alcotest.(check bool) "global STS" true config.sts_use_global_endpoint));
    Alcotest.test_case "invalid setting" `Quick (fun () ->
        with_env
          [ ("AWS_ACCOUNT_ID_ENDPOINT_MODE", "sometimes") ]
          (fun () ->
            match make () with
            | exception Invalid_argument _ -> ()
            | _ -> Alcotest.fail "expected Invalid_argument"));
    Alcotest.test_case "account id from the environment" `Quick (fun () ->
        with_env
          [
            ("AWS_ACCESS_KEY_ID", "AKID");
            ("AWS_SECRET_ACCESS_KEY", "secret");
            ("AWS_ACCOUNT_ID", "123456789012");
          ]
          (fun () ->
            Alcotest.(check (option string))
              "account id" (Some "123456789012") (Smaws_Lib.Auth.Environment.resolve ()).account_id));
    Alcotest.test_case "empty account id from the environment" `Quick (fun () ->
        with_env
          [
            ("AWS_ACCESS_KEY_ID", "AKID");
            ("AWS_SECRET_ACCESS_KEY", "secret");
            ("AWS_ACCOUNT_ID", "");
          ]
          (fun () ->
            Alcotest.(check (option string))
              "account id" None (Smaws_Lib.Auth.Environment.resolve ()).account_id));
  ]

let model name file operations =
  (name, List.map (run_case operations) (model_cases ("../api-models-aws/models/" ^ file)))

let () =
  Alcotest.run "Endpoint operation inputs"
    [
      model "DynamoDB" "dynamodb/service/2012-08-10/dynamodb-2012-08-10.json" DynamoDB.operations;
      ( "DynamoDB operationContextParams",
        List.map (run_case DynamoDB.operations) dynamodb_context_params );
      model "STS" "sts/service/2011-06-15/sts-2011-06-15.json" STS.operations;
      model "EventBridge" "eventbridge/service/2015-10-07/eventbridge-2015-10-07.json"
        EventBridge.operations;
      ("configuration", configuration_tests);
    ]
