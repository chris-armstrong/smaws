(** awsQueryCompatible handling in the awsJson runtime: the [x-amzn-query-mode] request header and
    the error code of the [x-amzn-query-error] response header. *)

open Smaws_Lib
module Qc = Model_tests_protocols.Json10_query_compatible
module Json11 = Model_tests_protocols.Json

type 'r operation = { call : 'http. 'http Context.t -> 'r }

(** Run [operation] against a mock answering [status], [headers] and [body]; also return the headers
    of the request it sent. *)
let call ?(headers = []) ~status ~body operation =
  Eio_main.run @@ fun _env ->
  let module Mock = (val Smaws_Test_Support_Lib.Http_mock.create_http_mock ()) in
  let http_type = (module Mock : Http.Client with type t = Mock.t) in
  let ctx = Context.make ~config:Smaws_Test_Support_Lib.Config.dummy ~http_type () in
  Mock.mock_response ~status ~headers ~body ();
  let result = operation.call ctx in
  (result, (Mock.last_request ()).headers)

let query_mode_header headers =
  List.find_map
    (fun (k, v) ->
      if String.equal (String.lowercase_ascii k) "x-amzn-query-mode" then Some v else None)
    headers

let check_error_codes ~code ~error_type (metadata : Response.metadata) =
  Alcotest.(check (option string)) "error code" code metadata.error_code;
  Alcotest.(check (option string)) "error type" error_type metadata.error_type

let sends_query_mode_header () =
  let _, headers =
    call ~status:200 ~body:"{}" { call = (fun ctx -> Qc.QueryCompatibleOperation.request ctx ()) }
  in
  Alcotest.(check (option string)) "x-amzn-query-mode" (Some "true") (query_mode_header headers)

let other_services_omit_query_mode_header () =
  let _, headers =
    call ~status:200 ~body:"{}" { call = (fun ctx -> Json11.EmptyOperation.request ctx ()) }
  in
  Alcotest.(check (option string)) "x-amzn-query-mode" None (query_mode_header headers)

let query_error ?query_error ~type_ () =
  let result, _ =
    call ~status:400
      ~headers:(Option.to_list (Option.map (fun v -> ("x-amzn-query-error", v)) query_error))
      ~body:(Printf.sprintf {|{"__type": "aws.protocoltests.json10#%s", "message": "Hi"}|} type_)
      { call = (fun ctx -> Qc.QueryCompatibleOperation.request_with_metadata ctx ()) }
  in
  match result with
  | Ok _ -> Alcotest.fail "expected an error response"
  | Error (error, metadata) -> (error, metadata)

let query_error_code_and_type () =
  match query_error ~query_error:"Customized;Sender" ~type_:"CustomCodeError" () with
  | `CustomCodeError _, metadata ->
      check_error_codes ~code:(Some "Customized") ~error_type:(Some "Sender") metadata
  | error, _ -> Alcotest.fail (Qc.QueryCompatibleOperation.error_to_string error)

let query_error_without_fault () =
  match query_error ~query_error:"Customized" ~type_:"CustomCodeError" () with
  | `CustomCodeError _, metadata ->
      check_error_codes ~code:(Some "Customized") ~error_type:None metadata
  | error, _ -> Alcotest.fail (Qc.QueryCompatibleOperation.error_to_string error)

let no_query_error_falls_back_to_shape_name () =
  match query_error ~type_:"NoCustomCodeError" () with
  | `NoCustomCodeError _, metadata ->
      check_error_codes ~code:(Some "NoCustomCodeError") ~error_type:None metadata
  | error, _ -> Alcotest.fail (Qc.QueryCompatibleOperation.error_to_string error)

let unmodelled_error_keeps_query_code () =
  match
    query_error ~query_error:"AWS.SimpleQueueService.NonExistentQueue;Sender"
      ~type_:"QueueDoesNotExist" ()
  with
  | `AWSServiceError { AwsErrors._type = { name = "QueueDoesNotExist"; _ }; _ }, metadata ->
      check_error_codes ~code:(Some "AWS.SimpleQueueService.NonExistentQueue")
        ~error_type:(Some "Sender") metadata
  | error, _ -> Alcotest.fail (Qc.QueryCompatibleOperation.error_to_string error)

let other_services_ignore_query_error () =
  let result, _ =
    call ~status:400
      ~headers:[ ("x-amzn-query-error", "Customized;Sender") ]
      ~body:{|{"__type": "aws.protocoltests.json#InvalidGreeting", "Message": "Hi"}|}
      { call = (fun ctx -> Json11.GreetingWithErrors.request_with_metadata ctx ()) }
  in
  match result with
  | Error (`InvalidGreeting _, metadata) ->
      check_error_codes ~code:(Some "InvalidGreeting") ~error_type:None metadata
  | Error (error, _) -> Alcotest.fail (Json11.GreetingWithErrors.error_to_string error)
  | Ok _ -> Alcotest.fail "expected an error response"

(* awsQuery reports the same code and fault in its XML error body. *)
let aws_query_error_codes () =
  let result, _ =
    call ~status:400
      ~body:
        "<ErrorResponse><Error><Type>Sender</Type><Code>InvalidGreeting</Code><Message>Hi</Message></Error><RequestId>foo-id</RequestId></ErrorResponse>"
      {
        call =
          (fun ctx -> Model_tests_protocols.Query.GreetingWithErrors.request_with_metadata ctx ());
      }
  in
  match result with
  | Error (`InvalidGreeting _, metadata) ->
      check_error_codes ~code:(Some "InvalidGreeting") ~error_type:(Some "Sender") metadata
  | Error (error, _) ->
      Alcotest.fail (Model_tests_protocols.Query.GreetingWithErrors.error_to_string error)
  | Ok _ -> Alcotest.fail "expected an error response"

let () =
  Alcotest.run "aws_json_query_compatible"
    [
      ( "x-amzn-query-mode",
        [
          Alcotest.test_case "sent by query-compatible services" `Quick sends_query_mode_header;
          Alcotest.test_case "omitted by other services" `Quick
            other_services_omit_query_mode_header;
        ] );
      ( "x-amzn-query-error",
        [
          Alcotest.test_case "code and type exposed" `Quick query_error_code_and_type;
          Alcotest.test_case "code without fault" `Quick query_error_without_fault;
          Alcotest.test_case "absent: shape name" `Quick no_query_error_falls_back_to_shape_name;
          Alcotest.test_case "unmodelled error" `Quick unmodelled_error_keeps_query_code;
          Alcotest.test_case "ignored by other services" `Quick other_services_ignore_query_error;
        ] );
      ("awsQuery", [ Alcotest.test_case "error code and type" `Quick aws_query_error_codes ]);
    ]
