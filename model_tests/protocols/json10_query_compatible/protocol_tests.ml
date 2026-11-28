open Alcotest
open Smaws_Test_Support_Lib
open Json10_query_compatible

let query_compatible_aws_json10_cbor_sends_query_mode_header_request () =
  Eio.Switch.run ~name:"QueryCompatibleAwsJson10CborSendsQueryModeHeader" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  let input : Smaws_Lib.Smithy_api.Types.unit_ = () in
  Mock.mock_response ?body:(Some "{}") ~status:200
    ~headers:[ ("Content-Type", "application/json") ]
    ();
  let response = QueryCompatibleOperation.request ctx input in
  match response with
  | Ok resp ->
      let request = Mock.last_request () in
      let () =
        check Alcotest_http.input_body_json_testable "expected request body value"
          (Some (Smaws_Lib.Json.of_string "{}"))
          (request.body
          |> Option.map (function
            | `Form _ -> failwith "not expecting form"
            | `String x -> x
            | `Compressed (x, _) -> x
            | `None -> "{}")
          |> Option.map Yojson.Basic.from_string)
      in
      let () =
        check Alcotest_http.method_testable "expected request method" `POST request.method_
      in
      let () =
        check Alcotest_http.uri_testable "expected request uri" (Uri.of_string "/") request.uri
      in
      let () =
        check Alcotest_http.headers_testable "expected request headers"
          [
            ("X-Amz-Target", "QueryCompatibleJsonRpc10.QueryCompatibleOperation");
            ("x-amzn-query-mode", "true");
            ("Content-Type", "application/x-amz-json-1.0");
          ]
          request.headers
      in
      ()
  | Error error -> failwith (QueryCompatibleOperation.error_to_string error)

let query_compatible_aws_json10_custom_code_error_error_response () =
  Eio.Switch.run ~name:"QueryCompatibleAwsJson10CustomCodeError" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  Mock.mock_response
    ?body:
      (Some
         "{\n\
         \    \"__type\": \"aws.protocoltests.json10#CustomCodeError\",\n\
         \    \"message\": \"Hi\"\n\
          }")
    ~status:400
    ~headers:
      [
        ("x-amzn-query-error", "Customized;Sender"); ("Content-Type", "application/x-amz-json-1.0");
      ]
    ();
  let response = QueryCompatibleOperation.request ctx () in
  match response with
  | Error (`CustomCodeError e) ->
      let expected = ({ message = Some "Hi" } : Types.custom_code_error) in
      check
        (Alcotest_http.testable_nan_aware Types.pp_custom_code_error Types.equal_custom_code_error)
        "expected error" expected e
  | Error other -> failwith (QueryCompatibleOperation.error_to_string other)
  | Ok _ -> failwith "expected an error response, got Ok"

let query_compatible_aws_json10_no_custom_code_error_error_response () =
  Eio.Switch.run ~name:"QueryCompatibleAwsJson10NoCustomCodeError" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  Mock.mock_response
    ?body:
      (Some
         "{\n\
         \    \"__type\": \"aws.protocoltests.json10#NoCustomCodeError\",\n\
         \    \"message\": \"Hi\"\n\
          }")
    ~status:400
    ~headers:[ ("Content-Type", "application/x-amz-json-1.0") ]
    ();
  let response = QueryCompatibleOperation.request ctx () in
  match response with
  | Error (`NoCustomCodeError e) ->
      let expected = ({ message = Some "Hi" } : Types.no_custom_code_error) in
      check
        (Alcotest_http.testable_nan_aware Types.pp_no_custom_code_error
           Types.equal_no_custom_code_error)
        "expected error" expected e
  | Error other -> failwith (QueryCompatibleOperation.error_to_string other)
  | Ok _ -> failwith "expected an error response, got Ok"

let query_compatible_operation_test_suite : unit Alcotest.test =
  ( "aws.protocoltests.json10#QueryCompatibleOperation",
    [
      ( "QueryCompatibleAwsJson10CborSendsQueryModeHeader",
        `Quick,
        query_compatible_aws_json10_cbor_sends_query_mode_header_request );
      ( "QueryCompatibleAwsJson10CustomCodeError",
        `Quick,
        query_compatible_aws_json10_custom_code_error_error_response );
      ( "QueryCompatibleAwsJson10NoCustomCodeError",
        `Quick,
        query_compatible_aws_json10_no_custom_code_error_error_response );
    ] )

let () =
  Eio_main.run @@ fun env ->
  Alcotest.run "aws.protocoltests.json10" [ query_compatible_operation_test_suite ]
