open Alcotest
open Smaws_Test_Support_Lib
open Json10

let content_type_parameters_test_suite : unit Alcotest.test =
  ("aws.protocoltests.json10#ContentTypeParameters", [])

let aws_json10_empty_input_and_empty_output_request () =
  Eio.Switch.run ~name:"AwsJson10EmptyInputAndEmptyOutput" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  let input : Types.empty_input_and_empty_output_input = () in
  Mock.mock_response ?body:(Some "{}") ~status:200
    ~headers:[ ("Content-Type", "application/json") ]
    ();
  let response = EmptyInputAndEmptyOutput.request ctx input in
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
            ("X-Amz-Target", "JsonRpc10.EmptyInputAndEmptyOutput");
            ("Content-Type", "application/x-amz-json-1.0");
          ]
          request.headers
      in
      ()
  | Error error -> failwith (EmptyInputAndEmptyOutput.error_to_string error)

let aws_json10_empty_input_and_empty_output_send_json_object_response () =
  Eio.Switch.run ~name:"AwsJson10EmptyInputAndEmptyOutputSendJsonObject" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  Mock.mock_response ?body:(Some "{}") ~status:200
    ~headers:[ ("Content-Type", "application/x-amz-json-1.0") ]
    ();
  let response = EmptyInputAndEmptyOutput.request ctx () in
  match response with
  | Ok result ->
      let expected = (() : Types.empty_input_and_empty_output_output) in
      check
        (Alcotest_http.testable_nan_aware Types.pp_empty_input_and_empty_output_output
           Types.equal_empty_input_and_empty_output_output)
        "expected output" expected result
  | Error error -> failwith (EmptyInputAndEmptyOutput.error_to_string error)

let empty_input_and_empty_output_test_suite : unit Alcotest.test =
  ( "aws.protocoltests.json10#EmptyInputAndEmptyOutput",
    [
      ("AwsJson10EmptyInputAndEmptyOutput", `Quick, aws_json10_empty_input_and_empty_output_request);
      ( "AwsJson10EmptyInputAndEmptyOutputSendJsonObject",
        `Quick,
        aws_json10_empty_input_and_empty_output_send_json_object_response );
    ] )

let aws_json10_endpoint_trait_request () =
  Eio.Switch.run ~name:"AwsJson10EndpointTrait" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config =
    {
      Config.dummy with
      endpoint = Some { uri = Some ("//example.com" |> Uri.of_string); headers = None };
    }
  in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  let input : Smaws_Lib.Smithy_api.Types.unit_ = () in
  Mock.mock_response ?body:(Some "{}") ~status:200
    ~headers:[ ("Content-Type", "application/json") ]
    ();
  let response = EndpointOperation.request ctx input in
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
      let () = check Alcotest_http.headers_testable "expected request headers" [] request.headers in
      ()
  | Error error -> failwith (EndpointOperation.error_to_string error)

let endpoint_operation_test_suite : unit Alcotest.test =
  ( "aws.protocoltests.json10#EndpointOperation",
    [ ("AwsJson10EndpointTrait", `Quick, aws_json10_endpoint_trait_request) ] )

let aws_json10_endpoint_trait_with_host_label_request () =
  Eio.Switch.run ~name:"AwsJson10EndpointTraitWithHostLabel" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config =
    {
      Config.dummy with
      endpoint = Some { uri = Some ("//example.com" |> Uri.of_string); headers = None };
    }
  in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  let input : Types.endpoint_with_host_label_operation_input = { label = "bar" } in
  Mock.mock_response ?body:(Some "{\"label\": \"bar\"}") ~status:200
    ~headers:[ ("Content-Type", "application/json") ]
    ();
  let response = EndpointWithHostLabelOperation.request ctx input in
  match response with
  | Ok resp ->
      let request = Mock.last_request () in
      let () =
        check Alcotest_http.input_body_json_testable "expected request body value"
          (Some (Smaws_Lib.Json.of_string "{\"label\": \"bar\"}"))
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
      let () = check Alcotest_http.headers_testable "expected request headers" [] request.headers in
      ()
  | Error error -> failwith (EndpointWithHostLabelOperation.error_to_string error)

let endpoint_with_host_label_operation_test_suite : unit Alcotest.test =
  ( "aws.protocoltests.json10#EndpointWithHostLabelOperation",
    [
      ( "AwsJson10EndpointTraitWithHostLabel",
        `Quick,
        aws_json10_endpoint_trait_with_host_label_request );
    ] )

let aws_json10_complex_error_error_response () =
  Eio.Switch.run ~name:"AwsJson10ComplexError" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  Mock.mock_response
    ?body:
      (Some
         "{\n\
         \    \"__type\": \"aws.protocoltests.json10#ComplexError\",\n\
         \    \"TopLevel\": \"Top level\",\n\
         \    \"Nested\": {\n\
         \        \"Foo\": \"bar\"\n\
         \    }\n\
          }")
    ~status:400
    ~headers:[ ("Content-Type", "application/x-amz-json-1.0") ]
    ();
  let response = GreetingWithErrors.request ctx { greeting = None } in
  match response with
  | Error (`ComplexError e) ->
      let expected =
        ({ nested = Some { foo = Some "bar" }; top_level = Some "Top level" } : Types.complex_error)
      in
      check
        (Alcotest_http.testable_nan_aware Types.pp_complex_error Types.equal_complex_error)
        "expected error" expected e
  | Error other -> failwith (GreetingWithErrors.error_to_string other)
  | Ok _ -> failwith "expected an error response, got Ok"

let aws_json10_empty_complex_error_error_response () =
  Eio.Switch.run ~name:"AwsJson10EmptyComplexError" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  Mock.mock_response ?body:(Some "{\n    \"__type\": \"aws.protocoltests.json10#ComplexError\"\n}")
    ~status:400
    ~headers:[ ("Content-Type", "application/x-amz-json-1.0") ]
    ();
  let response = GreetingWithErrors.request ctx { greeting = None } in
  match response with
  | Error (`ComplexError e) ->
      let expected = ({ nested = None; top_level = None } : Types.complex_error) in
      check
        (Alcotest_http.testable_nan_aware Types.pp_complex_error Types.equal_complex_error)
        "expected error" expected e
  | Error other -> failwith (GreetingWithErrors.error_to_string other)
  | Ok _ -> failwith "expected an error response, got Ok"

let aws_json10_foo_error_using_x_amzn_error_type_error_response () =
  Eio.Switch.run ~name:"AwsJson10FooErrorUsingXAmznErrorType" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  Mock.mock_response ?body:None ~status:500 ~headers:[ ("X-Amzn-Errortype", "FooError") ] ();
  let response = GreetingWithErrors.request ctx { greeting = None } in
  match response with
  | Error (`FooError e) ->
      let expected = (() : Types.foo_error) in
      check
        (Alcotest_http.testable_nan_aware Types.pp_foo_error Types.equal_foo_error)
        "expected error" expected e
  | Error other -> failwith (GreetingWithErrors.error_to_string other)
  | Ok _ -> failwith "expected an error response, got Ok"

let aws_json10_foo_error_using_x_amzn_error_type_with_uri_error_response () =
  Eio.Switch.run ~name:"AwsJson10FooErrorUsingXAmznErrorTypeWithUri" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  Mock.mock_response ?body:None ~status:500
    ~headers:
      [
        ("X-Amzn-Errortype", "FooError:http://internal.amazon.com/coral/com.amazon.coral.validate/");
      ]
    ();
  let response = GreetingWithErrors.request ctx { greeting = None } in
  match response with
  | Error (`FooError e) ->
      let expected = (() : Types.foo_error) in
      check
        (Alcotest_http.testable_nan_aware Types.pp_foo_error Types.equal_foo_error)
        "expected error" expected e
  | Error other -> failwith (GreetingWithErrors.error_to_string other)
  | Ok _ -> failwith "expected an error response, got Ok"

let aws_json10_foo_error_using_x_amzn_error_type_with_uri_and_namespace_error_response () =
  Eio.Switch.run ~name:"AwsJson10FooErrorUsingXAmznErrorTypeWithUriAndNamespace" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  Mock.mock_response ?body:None ~status:500
    ~headers:
      [
        ( "X-Amzn-Errortype",
          "aws.protocoltests.json10#FooError:http://internal.amazon.com/coral/com.amazon.coral.validate/"
        );
      ]
    ();
  let response = GreetingWithErrors.request ctx { greeting = None } in
  match response with
  | Error (`FooError e) ->
      let expected = (() : Types.foo_error) in
      check
        (Alcotest_http.testable_nan_aware Types.pp_foo_error Types.equal_foo_error)
        "expected error" expected e
  | Error other -> failwith (GreetingWithErrors.error_to_string other)
  | Ok _ -> failwith "expected an error response, got Ok"

let aws_json10_foo_error_using_code_error_response () =
  Eio.Switch.run ~name:"AwsJson10FooErrorUsingCode" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  Mock.mock_response ?body:(Some "{\n    \"code\": \"FooError\"\n}") ~status:500
    ~headers:[ ("Content-Type", "application/x-amz-json-1.0") ]
    ();
  let response = GreetingWithErrors.request ctx { greeting = None } in
  match response with
  | Error (`FooError e) ->
      let expected = (() : Types.foo_error) in
      check
        (Alcotest_http.testable_nan_aware Types.pp_foo_error Types.equal_foo_error)
        "expected error" expected e
  | Error other -> failwith (GreetingWithErrors.error_to_string other)
  | Ok _ -> failwith "expected an error response, got Ok"

let aws_json10_foo_error_using_code_and_namespace_error_response () =
  Eio.Switch.run ~name:"AwsJson10FooErrorUsingCodeAndNamespace" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  Mock.mock_response ?body:(Some "{\n    \"code\": \"aws.protocoltests.json10#FooError\"\n}")
    ~status:500
    ~headers:[ ("Content-Type", "application/x-amz-json-1.0") ]
    ();
  let response = GreetingWithErrors.request ctx { greeting = None } in
  match response with
  | Error (`FooError e) ->
      let expected = (() : Types.foo_error) in
      check
        (Alcotest_http.testable_nan_aware Types.pp_foo_error Types.equal_foo_error)
        "expected error" expected e
  | Error other -> failwith (GreetingWithErrors.error_to_string other)
  | Ok _ -> failwith "expected an error response, got Ok"

let aws_json10_foo_error_using_code_uri_and_namespace_error_response () =
  Eio.Switch.run ~name:"AwsJson10FooErrorUsingCodeUriAndNamespace" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  Mock.mock_response
    ?body:
      (Some
         "{\n\
         \    \"code\": \
          \"aws.protocoltests.json10#FooError:http://internal.amazon.com/coral/com.amazon.coral.validate/\"\n\
          }")
    ~status:500
    ~headers:[ ("Content-Type", "application/x-amz-json-1.0") ]
    ();
  let response = GreetingWithErrors.request ctx { greeting = None } in
  match response with
  | Error (`FooError e) ->
      let expected = (() : Types.foo_error) in
      check
        (Alcotest_http.testable_nan_aware Types.pp_foo_error Types.equal_foo_error)
        "expected error" expected e
  | Error other -> failwith (GreetingWithErrors.error_to_string other)
  | Ok _ -> failwith "expected an error response, got Ok"

let aws_json10_foo_error_with_dunder_type_error_response () =
  Eio.Switch.run ~name:"AwsJson10FooErrorWithDunderType" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  Mock.mock_response ?body:(Some "{\n    \"__type\": \"FooError\"\n}") ~status:500
    ~headers:[ ("Content-Type", "application/x-amz-json-1.0") ]
    ();
  let response = GreetingWithErrors.request ctx { greeting = None } in
  match response with
  | Error (`FooError e) ->
      let expected = (() : Types.foo_error) in
      check
        (Alcotest_http.testable_nan_aware Types.pp_foo_error Types.equal_foo_error)
        "expected error" expected e
  | Error other -> failwith (GreetingWithErrors.error_to_string other)
  | Ok _ -> failwith "expected an error response, got Ok"

let aws_json10_foo_error_with_dunder_type_and_namespace_error_response () =
  Eio.Switch.run ~name:"AwsJson10FooErrorWithDunderTypeAndNamespace" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  Mock.mock_response ?body:(Some "{\n    \"__type\": \"aws.protocoltests.json10#FooError\"\n}")
    ~status:500
    ~headers:[ ("Content-Type", "application/x-amz-json-1.0") ]
    ();
  let response = GreetingWithErrors.request ctx { greeting = None } in
  match response with
  | Error (`FooError e) ->
      let expected = (() : Types.foo_error) in
      check
        (Alcotest_http.testable_nan_aware Types.pp_foo_error Types.equal_foo_error)
        "expected error" expected e
  | Error other -> failwith (GreetingWithErrors.error_to_string other)
  | Ok _ -> failwith "expected an error response, got Ok"

let aws_json10_foo_error_with_dunder_type_and_different_namespace_error_response () =
  Eio.Switch.run ~name:"AwsJson10FooErrorWithDunderTypeAndDifferentNamespace" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  Mock.mock_response ?body:(Some "{\n    \"__type\": \"aws.different.namespace#FooError\"\n}")
    ~status:500
    ~headers:[ ("Content-Type", "application/x-amz-json-1.0") ]
    ();
  let response = GreetingWithErrors.request ctx { greeting = None } in
  match response with
  | Error (`FooError e) ->
      let expected = (() : Types.foo_error) in
      check
        (Alcotest_http.testable_nan_aware Types.pp_foo_error Types.equal_foo_error)
        "expected error" expected e
  | Error other -> failwith (GreetingWithErrors.error_to_string other)
  | Ok _ -> failwith "expected an error response, got Ok"

let aws_json10_foo_error_with_dunder_type_uri_and_namespace_error_response () =
  Eio.Switch.run ~name:"AwsJson10FooErrorWithDunderTypeUriAndNamespace" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  Mock.mock_response
    ?body:
      (Some
         "{\n\
         \    \"__type\": \
          \"aws.protocoltests.json10#FooError:http://internal.amazon.com/coral/com.amazon.coral.validate/\"\n\
          }")
    ~status:500
    ~headers:[ ("Content-Type", "application/x-amz-json-1.0") ]
    ();
  let response = GreetingWithErrors.request ctx { greeting = None } in
  match response with
  | Error (`FooError e) ->
      let expected = (() : Types.foo_error) in
      check
        (Alcotest_http.testable_nan_aware Types.pp_foo_error Types.equal_foo_error)
        "expected error" expected e
  | Error other -> failwith (GreetingWithErrors.error_to_string other)
  | Ok _ -> failwith "expected an error response, got Ok"

let aws_json10_foo_error_with_nested_type_property_error_response () =
  Eio.Switch.run ~name:"AwsJson10FooErrorWithNestedTypeProperty" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  Mock.mock_response
    ?body:
      (Some
         "{\n\
         \    \"__type\": \"aws.protocoltests.json10#FooError\",\n\
         \    \"ErrorDetails\": [\n\
         \      {\n\
         \          \"__type\": \"com.amazon.internal#ErrorDetails\",\n\
         \          \"reason\": \"Some reason\"\n\
         \      }\n\
         \    ]\n\
          }")
    ~status:500
    ~headers:[ ("Content-Type", "application/x-amz-json-1.0") ]
    ();
  let response = GreetingWithErrors.request ctx { greeting = None } in
  match response with
  | Error (`FooError e) ->
      let expected = (() : Types.foo_error) in
      check
        (Alcotest_http.testable_nan_aware Types.pp_foo_error Types.equal_foo_error)
        "expected error" expected e
  | Error other -> failwith (GreetingWithErrors.error_to_string other)
  | Ok _ -> failwith "expected an error response, got Ok"

let aws_json10_invalid_greeting_error_error_response () =
  Eio.Switch.run ~name:"AwsJson10InvalidGreetingError" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  Mock.mock_response
    ?body:
      (Some
         "{\n\
         \    \"__type\": \"aws.protocoltests.json10#InvalidGreeting\",\n\
         \    \"Message\": \"Hi\"\n\
          }")
    ~status:400
    ~headers:[ ("Content-Type", "application/x-amz-json-1.0") ]
    ();
  let response = GreetingWithErrors.request ctx { greeting = None } in
  match response with
  | Error (`InvalidGreeting e) ->
      let expected = ({ message = Some "Hi" } : Types.invalid_greeting) in
      check
        (Alcotest_http.testable_nan_aware Types.pp_invalid_greeting Types.equal_invalid_greeting)
        "expected error" expected e
  | Error other -> failwith (GreetingWithErrors.error_to_string other)
  | Ok _ -> failwith "expected an error response, got Ok"

let greeting_with_errors_test_suite : unit Alcotest.test =
  ( "aws.protocoltests.json10#GreetingWithErrors",
    [
      ("AwsJson10ComplexError", `Quick, aws_json10_complex_error_error_response);
      ("AwsJson10EmptyComplexError", `Quick, aws_json10_empty_complex_error_error_response);
      ( "AwsJson10FooErrorUsingXAmznErrorType",
        `Quick,
        aws_json10_foo_error_using_x_amzn_error_type_error_response );
      ( "AwsJson10FooErrorUsingXAmznErrorTypeWithUri",
        `Quick,
        aws_json10_foo_error_using_x_amzn_error_type_with_uri_error_response );
      ( "AwsJson10FooErrorUsingXAmznErrorTypeWithUriAndNamespace",
        `Quick,
        aws_json10_foo_error_using_x_amzn_error_type_with_uri_and_namespace_error_response );
      ("AwsJson10FooErrorUsingCode", `Quick, aws_json10_foo_error_using_code_error_response);
      ( "AwsJson10FooErrorUsingCodeAndNamespace",
        `Quick,
        aws_json10_foo_error_using_code_and_namespace_error_response );
      ( "AwsJson10FooErrorUsingCodeUriAndNamespace",
        `Quick,
        aws_json10_foo_error_using_code_uri_and_namespace_error_response );
      ( "AwsJson10FooErrorWithDunderType",
        `Quick,
        aws_json10_foo_error_with_dunder_type_error_response );
      ( "AwsJson10FooErrorWithDunderTypeAndNamespace",
        `Quick,
        aws_json10_foo_error_with_dunder_type_and_namespace_error_response );
      ( "AwsJson10FooErrorWithDunderTypeAndDifferentNamespace",
        `Quick,
        aws_json10_foo_error_with_dunder_type_and_different_namespace_error_response );
      ( "AwsJson10FooErrorWithDunderTypeUriAndNamespace",
        `Quick,
        aws_json10_foo_error_with_dunder_type_uri_and_namespace_error_response );
      ( "AwsJson10FooErrorWithNestedTypeProperty",
        `Quick,
        aws_json10_foo_error_with_nested_type_property_error_response );
      ("AwsJson10InvalidGreetingError", `Quick, aws_json10_invalid_greeting_error_error_response);
    ] )

let aws_json10_host_with_path_request () =
  Eio.Switch.run ~name:"AwsJson10HostWithPath" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config =
    {
      Config.dummy with
      endpoint = Some { uri = Some ("//example.com/custom" |> Uri.of_string); headers = None };
    }
  in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  let input : Smaws_Lib.Smithy_api.Types.unit_ = () in
  Mock.mock_response ?body:(Some "{}") ~status:200
    ~headers:[ ("Content-Type", "application/json") ]
    ();
  let response = HostWithPathOperation.request ctx input in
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
        check Alcotest_http.uri_testable "expected request uri" (Uri.of_string "/custom/")
          request.uri
      in
      let () = check Alcotest_http.headers_testable "expected request headers" [] request.headers in
      ()
  | Error error -> failwith (HostWithPathOperation.error_to_string error)

let host_with_path_operation_test_suite : unit Alcotest.test =
  ( "aws.protocoltests.json10#HostWithPathOperation",
    [ ("AwsJson10HostWithPath", `Quick, aws_json10_host_with_path_request) ] )

let aws_json10_serialize_string_union_value_request () =
  Eio.Switch.run ~name:"AwsJson10SerializeStringUnionValue" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  let input : Types.json_unions_input = { contents = Some (StringValue "foo") } in
  Mock.mock_response
    ?body:(Some "{\n    \"contents\": {\n        \"stringValue\": \"foo\"\n    }\n}") ~status:200
    ~headers:[ ("Content-Type", "application/json") ]
    ();
  let response = JsonUnions.request ctx input in
  match response with
  | Ok resp ->
      let request = Mock.last_request () in
      let () =
        check Alcotest_http.input_body_json_testable "expected request body value"
          (Some
             (Smaws_Lib.Json.of_string
                "{\n    \"contents\": {\n        \"stringValue\": \"foo\"\n    }\n}"))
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
            ("X-Amz-Target", "JsonRpc10.JsonUnions"); ("Content-Type", "application/x-amz-json-1.0");
          ]
          request.headers
      in
      ()
  | Error error -> failwith (JsonUnions.error_to_string error)

let aws_json10_serialize_boolean_union_value_request () =
  Eio.Switch.run ~name:"AwsJson10SerializeBooleanUnionValue" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  let input : Types.json_unions_input = { contents = Some (BooleanValue true) } in
  Mock.mock_response ?body:(Some "{\n    \"contents\": {\n        \"booleanValue\": true\n    }\n}")
    ~status:200
    ~headers:[ ("Content-Type", "application/json") ]
    ();
  let response = JsonUnions.request ctx input in
  match response with
  | Ok resp ->
      let request = Mock.last_request () in
      let () =
        check Alcotest_http.input_body_json_testable "expected request body value"
          (Some
             (Smaws_Lib.Json.of_string
                "{\n    \"contents\": {\n        \"booleanValue\": true\n    }\n}"))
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
            ("X-Amz-Target", "JsonRpc10.JsonUnions"); ("Content-Type", "application/x-amz-json-1.0");
          ]
          request.headers
      in
      ()
  | Error error -> failwith (JsonUnions.error_to_string error)

let aws_json10_serialize_number_union_value_request () =
  Eio.Switch.run ~name:"AwsJson10SerializeNumberUnionValue" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  let input : Types.json_unions_input = { contents = Some (NumberValue 1) } in
  Mock.mock_response ?body:(Some "{\n    \"contents\": {\n        \"numberValue\": 1\n    }\n}")
    ~status:200
    ~headers:[ ("Content-Type", "application/json") ]
    ();
  let response = JsonUnions.request ctx input in
  match response with
  | Ok resp ->
      let request = Mock.last_request () in
      let () =
        check Alcotest_http.input_body_json_testable "expected request body value"
          (Some
             (Smaws_Lib.Json.of_string
                "{\n    \"contents\": {\n        \"numberValue\": 1\n    }\n}"))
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
            ("X-Amz-Target", "JsonRpc10.JsonUnions"); ("Content-Type", "application/x-amz-json-1.0");
          ]
          request.headers
      in
      ()
  | Error error -> failwith (JsonUnions.error_to_string error)

let aws_json10_serialize_blob_union_value_request () =
  Eio.Switch.run ~name:"AwsJson10SerializeBlobUnionValue" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  let input : Types.json_unions_input =
    { contents = Some (BlobValue (Smaws_Lib.CoreTypes.Blob.of_string "foo")) }
  in
  Mock.mock_response
    ?body:(Some "{\n    \"contents\": {\n        \"blobValue\": \"Zm9v\"\n    }\n}") ~status:200
    ~headers:[ ("Content-Type", "application/json") ]
    ();
  let response = JsonUnions.request ctx input in
  match response with
  | Ok resp ->
      let request = Mock.last_request () in
      let () =
        check Alcotest_http.input_body_json_testable "expected request body value"
          (Some
             (Smaws_Lib.Json.of_string
                "{\n    \"contents\": {\n        \"blobValue\": \"Zm9v\"\n    }\n}"))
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
            ("X-Amz-Target", "JsonRpc10.JsonUnions"); ("Content-Type", "application/x-amz-json-1.0");
          ]
          request.headers
      in
      ()
  | Error error -> failwith (JsonUnions.error_to_string error)

let aws_json10_serialize_timestamp_union_value_request () =
  Eio.Switch.run ~name:"AwsJson10SerializeTimestampUnionValue" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  let input : Types.json_unions_input =
    {
      contents =
        Some (TimestampValue (Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 1398796238.)));
    }
  in
  Mock.mock_response
    ?body:(Some "{\n    \"contents\": {\n        \"timestampValue\": 1398796238\n    }\n}")
    ~status:200
    ~headers:[ ("Content-Type", "application/json") ]
    ();
  let response = JsonUnions.request ctx input in
  match response with
  | Ok resp ->
      let request = Mock.last_request () in
      let () =
        check Alcotest_http.input_body_json_testable "expected request body value"
          (Some
             (Smaws_Lib.Json.of_string
                "{\n    \"contents\": {\n        \"timestampValue\": 1398796238\n    }\n}"))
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
            ("X-Amz-Target", "JsonRpc10.JsonUnions"); ("Content-Type", "application/x-amz-json-1.0");
          ]
          request.headers
      in
      ()
  | Error error -> failwith (JsonUnions.error_to_string error)

let aws_json10_serialize_enum_union_value_request () =
  Eio.Switch.run ~name:"AwsJson10SerializeEnumUnionValue" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  let input : Types.json_unions_input = { contents = Some (EnumValue FOO) } in
  Mock.mock_response ?body:(Some "{\n    \"contents\": {\n        \"enumValue\": \"Foo\"\n    }\n}")
    ~status:200
    ~headers:[ ("Content-Type", "application/json") ]
    ();
  let response = JsonUnions.request ctx input in
  match response with
  | Ok resp ->
      let request = Mock.last_request () in
      let () =
        check Alcotest_http.input_body_json_testable "expected request body value"
          (Some
             (Smaws_Lib.Json.of_string
                "{\n    \"contents\": {\n        \"enumValue\": \"Foo\"\n    }\n}"))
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
            ("X-Amz-Target", "JsonRpc10.JsonUnions"); ("Content-Type", "application/x-amz-json-1.0");
          ]
          request.headers
      in
      ()
  | Error error -> failwith (JsonUnions.error_to_string error)

let aws_json10_serialize_int_enum_union_value_request () =
  Eio.Switch.run ~name:"AwsJson10SerializeIntEnumUnionValue" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  let input : Types.json_unions_input = { contents = Some (IntEnumValue A) } in
  Mock.mock_response ?body:(Some "{\n    \"contents\": {\n        \"intEnumValue\": 1\n    }\n}")
    ~status:200
    ~headers:[ ("Content-Type", "application/json") ]
    ();
  let response = JsonUnions.request ctx input in
  match response with
  | Ok resp ->
      let request = Mock.last_request () in
      let () =
        check Alcotest_http.input_body_json_testable "expected request body value"
          (Some
             (Smaws_Lib.Json.of_string
                "{\n    \"contents\": {\n        \"intEnumValue\": 1\n    }\n}"))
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
            ("X-Amz-Target", "JsonRpc10.JsonUnions"); ("Content-Type", "application/x-amz-json-1.0");
          ]
          request.headers
      in
      ()
  | Error error -> failwith (JsonUnions.error_to_string error)

let aws_json10_serialize_list_union_value_request () =
  Eio.Switch.run ~name:"AwsJson10SerializeListUnionValue" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  let input : Types.json_unions_input = { contents = Some (ListValue [ "foo"; "bar" ]) } in
  Mock.mock_response
    ?body:(Some "{\n    \"contents\": {\n        \"listValue\": [\"foo\", \"bar\"]\n    }\n}")
    ~status:200
    ~headers:[ ("Content-Type", "application/json") ]
    ();
  let response = JsonUnions.request ctx input in
  match response with
  | Ok resp ->
      let request = Mock.last_request () in
      let () =
        check Alcotest_http.input_body_json_testable "expected request body value"
          (Some
             (Smaws_Lib.Json.of_string
                "{\n    \"contents\": {\n        \"listValue\": [\"foo\", \"bar\"]\n    }\n}"))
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
            ("X-Amz-Target", "JsonRpc10.JsonUnions"); ("Content-Type", "application/x-amz-json-1.0");
          ]
          request.headers
      in
      ()
  | Error error -> failwith (JsonUnions.error_to_string error)

let aws_json10_serialize_map_union_value_request () =
  Eio.Switch.run ~name:"AwsJson10SerializeMapUnionValue" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  let input : Types.json_unions_input =
    { contents = Some (MapValue [ ("foo", "bar"); ("spam", "eggs") ]) }
  in
  Mock.mock_response
    ?body:
      (Some
         "{\n\
         \    \"contents\": {\n\
         \        \"mapValue\": {\n\
         \            \"foo\": \"bar\",\n\
         \            \"spam\": \"eggs\"\n\
         \        }\n\
         \    }\n\
          }")
    ~status:200
    ~headers:[ ("Content-Type", "application/json") ]
    ();
  let response = JsonUnions.request ctx input in
  match response with
  | Ok resp ->
      let request = Mock.last_request () in
      let () =
        check Alcotest_http.input_body_json_testable "expected request body value"
          (Some
             (Smaws_Lib.Json.of_string
                "{\n\
                \    \"contents\": {\n\
                \        \"mapValue\": {\n\
                \            \"foo\": \"bar\",\n\
                \            \"spam\": \"eggs\"\n\
                \        }\n\
                \    }\n\
                 }"))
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
            ("X-Amz-Target", "JsonRpc10.JsonUnions"); ("Content-Type", "application/x-amz-json-1.0");
          ]
          request.headers
      in
      ()
  | Error error -> failwith (JsonUnions.error_to_string error)

let aws_json10_serialize_structure_union_value_request () =
  Eio.Switch.run ~name:"AwsJson10SerializeStructureUnionValue" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  let input : Types.json_unions_input =
    { contents = Some (StructureValue { hi = Some "hello" }) }
  in
  Mock.mock_response
    ?body:
      (Some
         "{\n\
         \    \"contents\": {\n\
         \        \"structureValue\": {\n\
         \            \"hi\": \"hello\"\n\
         \        }\n\
         \    }\n\
          }")
    ~status:200
    ~headers:[ ("Content-Type", "application/json") ]
    ();
  let response = JsonUnions.request ctx input in
  match response with
  | Ok resp ->
      let request = Mock.last_request () in
      let () =
        check Alcotest_http.input_body_json_testable "expected request body value"
          (Some
             (Smaws_Lib.Json.of_string
                "{\n\
                \    \"contents\": {\n\
                \        \"structureValue\": {\n\
                \            \"hi\": \"hello\"\n\
                \        }\n\
                \    }\n\
                 }"))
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
            ("X-Amz-Target", "JsonRpc10.JsonUnions"); ("Content-Type", "application/x-amz-json-1.0");
          ]
          request.headers
      in
      ()
  | Error error -> failwith (JsonUnions.error_to_string error)

let aws_json10_deserialize_string_union_value_response () =
  Eio.Switch.run ~name:"AwsJson10DeserializeStringUnionValue" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  Mock.mock_response
    ?body:(Some "{\n    \"contents\": {\n        \"stringValue\": \"foo\"\n    }\n}") ~status:200
    ~headers:[ ("Content-Type", "application/x-amz-json-1.0") ]
    ();
  let response = JsonUnions.request ctx { contents = None } in
  match response with
  | Ok result ->
      let expected = ({ contents = Some (StringValue "foo") } : Types.json_unions_output) in
      check
        (Alcotest_http.testable_nan_aware Types.pp_json_unions_output Types.equal_json_unions_output)
        "expected output" expected result
  | Error error -> failwith (JsonUnions.error_to_string error)

let aws_json10_deserialize_boolean_union_value_response () =
  Eio.Switch.run ~name:"AwsJson10DeserializeBooleanUnionValue" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  Mock.mock_response ?body:(Some "{\n    \"contents\": {\n        \"booleanValue\": true\n    }\n}")
    ~status:200
    ~headers:[ ("Content-Type", "application/x-amz-json-1.0") ]
    ();
  let response = JsonUnions.request ctx { contents = None } in
  match response with
  | Ok result ->
      let expected = ({ contents = Some (BooleanValue true) } : Types.json_unions_output) in
      check
        (Alcotest_http.testable_nan_aware Types.pp_json_unions_output Types.equal_json_unions_output)
        "expected output" expected result
  | Error error -> failwith (JsonUnions.error_to_string error)

let aws_json10_deserialize_number_union_value_response () =
  Eio.Switch.run ~name:"AwsJson10DeserializeNumberUnionValue" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  Mock.mock_response ?body:(Some "{\n    \"contents\": {\n        \"numberValue\": 1\n    }\n}")
    ~status:200
    ~headers:[ ("Content-Type", "application/x-amz-json-1.0") ]
    ();
  let response = JsonUnions.request ctx { contents = None } in
  match response with
  | Ok result ->
      let expected = ({ contents = Some (NumberValue 1) } : Types.json_unions_output) in
      check
        (Alcotest_http.testable_nan_aware Types.pp_json_unions_output Types.equal_json_unions_output)
        "expected output" expected result
  | Error error -> failwith (JsonUnions.error_to_string error)

let aws_json10_deserialize_blob_union_value_response () =
  Eio.Switch.run ~name:"AwsJson10DeserializeBlobUnionValue" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  Mock.mock_response
    ?body:(Some "{\n    \"contents\": {\n        \"blobValue\": \"Zm9v\"\n    }\n}") ~status:200
    ~headers:[ ("Content-Type", "application/x-amz-json-1.0") ]
    ();
  let response = JsonUnions.request ctx { contents = None } in
  match response with
  | Ok result ->
      let expected =
        ({ contents = Some (BlobValue (Smaws_Lib.CoreTypes.Blob.of_string "foo")) }
          : Types.json_unions_output)
      in
      check
        (Alcotest_http.testable_nan_aware Types.pp_json_unions_output Types.equal_json_unions_output)
        "expected output" expected result
  | Error error -> failwith (JsonUnions.error_to_string error)

let aws_json10_deserialize_timestamp_union_value_response () =
  Eio.Switch.run ~name:"AwsJson10DeserializeTimestampUnionValue" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  Mock.mock_response
    ?body:(Some "{\n    \"contents\": {\n        \"timestampValue\": 1398796238\n    }\n}")
    ~status:200
    ~headers:[ ("Content-Type", "application/x-amz-json-1.0") ]
    ();
  let response = JsonUnions.request ctx { contents = None } in
  match response with
  | Ok result ->
      let expected =
        ({
           contents =
             Some
               (TimestampValue (Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 1398796238.)));
         }
          : Types.json_unions_output)
      in
      check
        (Alcotest_http.testable_nan_aware Types.pp_json_unions_output Types.equal_json_unions_output)
        "expected output" expected result
  | Error error -> failwith (JsonUnions.error_to_string error)

let aws_json10_deserialize_enum_union_value_response () =
  Eio.Switch.run ~name:"AwsJson10DeserializeEnumUnionValue" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  Mock.mock_response ?body:(Some "{\n    \"contents\": {\n        \"enumValue\": \"Foo\"\n    }\n}")
    ~status:200
    ~headers:[ ("Content-Type", "application/x-amz-json-1.0") ]
    ();
  let response = JsonUnions.request ctx { contents = None } in
  match response with
  | Ok result ->
      let expected = ({ contents = Some (EnumValue FOO) } : Types.json_unions_output) in
      check
        (Alcotest_http.testable_nan_aware Types.pp_json_unions_output Types.equal_json_unions_output)
        "expected output" expected result
  | Error error -> failwith (JsonUnions.error_to_string error)

let aws_json10_deserialize_int_enum_union_value_response () =
  Eio.Switch.run ~name:"AwsJson10DeserializeIntEnumUnionValue" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  Mock.mock_response ?body:(Some "{\n    \"contents\": {\n        \"intEnumValue\": 1\n    }\n}")
    ~status:200
    ~headers:[ ("Content-Type", "application/x-amz-json-1.0") ]
    ();
  let response = JsonUnions.request ctx { contents = None } in
  match response with
  | Ok result ->
      let expected = ({ contents = Some (IntEnumValue A) } : Types.json_unions_output) in
      check
        (Alcotest_http.testable_nan_aware Types.pp_json_unions_output Types.equal_json_unions_output)
        "expected output" expected result
  | Error error -> failwith (JsonUnions.error_to_string error)

let aws_json10_deserialize_list_union_value_response () =
  Eio.Switch.run ~name:"AwsJson10DeserializeListUnionValue" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  Mock.mock_response
    ?body:(Some "{\n    \"contents\": {\n        \"listValue\": [\"foo\", \"bar\"]\n    }\n}")
    ~status:200
    ~headers:[ ("Content-Type", "application/x-amz-json-1.0") ]
    ();
  let response = JsonUnions.request ctx { contents = None } in
  match response with
  | Ok result ->
      let expected =
        ({ contents = Some (ListValue [ "foo"; "bar" ]) } : Types.json_unions_output)
      in
      check
        (Alcotest_http.testable_nan_aware Types.pp_json_unions_output Types.equal_json_unions_output)
        "expected output" expected result
  | Error error -> failwith (JsonUnions.error_to_string error)

let aws_json10_deserialize_map_union_value_response () =
  Eio.Switch.run ~name:"AwsJson10DeserializeMapUnionValue" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  Mock.mock_response
    ?body:
      (Some
         "{\n\
         \    \"contents\": {\n\
         \        \"mapValue\": {\n\
         \            \"foo\": \"bar\",\n\
         \            \"spam\": \"eggs\"\n\
         \        }\n\
         \    }\n\
          }")
    ~status:200
    ~headers:[ ("Content-Type", "application/x-amz-json-1.0") ]
    ();
  let response = JsonUnions.request ctx { contents = None } in
  match response with
  | Ok result ->
      let expected =
        ({ contents = Some (MapValue [ ("foo", "bar"); ("spam", "eggs") ]) }
          : Types.json_unions_output)
      in
      check
        (Alcotest_http.testable_nan_aware Types.pp_json_unions_output Types.equal_json_unions_output)
        "expected output" expected result
  | Error error -> failwith (JsonUnions.error_to_string error)

let aws_json10_deserialize_structure_union_value_response () =
  Eio.Switch.run ~name:"AwsJson10DeserializeStructureUnionValue" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  Mock.mock_response
    ?body:
      (Some
         "{\n\
         \    \"contents\": {\n\
         \        \"structureValue\": {\n\
         \            \"hi\": \"hello\"\n\
         \        }\n\
         \    }\n\
          }")
    ~status:200
    ~headers:[ ("Content-Type", "application/x-amz-json-1.0") ]
    ();
  let response = JsonUnions.request ctx { contents = None } in
  match response with
  | Ok result ->
      let expected =
        ({ contents = Some (StructureValue { hi = Some "hello" }) } : Types.json_unions_output)
      in
      check
        (Alcotest_http.testable_nan_aware Types.pp_json_unions_output Types.equal_json_unions_output)
        "expected output" expected result
  | Error error -> failwith (JsonUnions.error_to_string error)

let aws_json10_deserialize_ignore_type_response () =
  Eio.Switch.run ~name:"AwsJson10DeserializeIgnoreType" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  Mock.mock_response
    ?body:
      (Some
         "{\n\
         \    \"contents\": {\n\
         \        \"__type\": \"aws.protocoltests.json10#MyUnion\",\n\
         \        \"structureValue\": {\n\
         \            \"hi\": \"hello\"\n\
         \        }\n\
         \    }\n\
          }")
    ~status:200
    ~headers:[ ("Content-Type", "application/x-amz-json-1.0") ]
    ();
  let response = JsonUnions.request ctx { contents = None } in
  match response with
  | Ok result ->
      let expected =
        ({ contents = Some (StructureValue { hi = Some "hello" }) } : Types.json_unions_output)
      in
      check
        (Alcotest_http.testable_nan_aware Types.pp_json_unions_output Types.equal_json_unions_output)
        "expected output" expected result
  | Error error -> failwith (JsonUnions.error_to_string error)

let aws_json10_deserialize_allow_nulls_response () =
  Eio.Switch.run ~name:"AwsJson10DeserializeAllowNulls" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  Mock.mock_response
    ?body:
      (Some
         "{\n\
         \    \"contents\": {\n\
         \      \"stringValue\": null,\n\
         \      \"booleanValue\": null,\n\
         \      \"numberValue\": null,\n\
         \      \"blobValue\": null,\n\
         \      \"timestampValue\": null,\n\
         \      \"enumValue\": null,\n\
         \      \"intEnumValue\": null,\n\
         \      \"listValue\": null,\n\
         \      \"mapValue\": null,\n\
         \      \"structureValue\": {\n\
         \          \"hi\": \"hello\"\n\
         \      }\n\
         \    }\n\
          }")
    ~status:200
    ~headers:[ ("Content-Type", "application/x-amz-json-1.0") ]
    ();
  let response = JsonUnions.request ctx { contents = None } in
  match response with
  | Ok result ->
      let expected =
        ({ contents = Some (StructureValue { hi = Some "hello" }) } : Types.json_unions_output)
      in
      check
        (Alcotest_http.testable_nan_aware Types.pp_json_unions_output Types.equal_json_unions_output)
        "expected output" expected result
  | Error error -> failwith (JsonUnions.error_to_string error)

let json_unions_test_suite : unit Alcotest.test =
  ( "aws.protocoltests.json10#JsonUnions",
    [
      ("AwsJson10SerializeStringUnionValue", `Quick, aws_json10_serialize_string_union_value_request);
      ( "AwsJson10SerializeBooleanUnionValue",
        `Quick,
        aws_json10_serialize_boolean_union_value_request );
      ("AwsJson10SerializeNumberUnionValue", `Quick, aws_json10_serialize_number_union_value_request);
      ("AwsJson10SerializeBlobUnionValue", `Quick, aws_json10_serialize_blob_union_value_request);
      ( "AwsJson10SerializeTimestampUnionValue",
        `Quick,
        aws_json10_serialize_timestamp_union_value_request );
      ("AwsJson10SerializeEnumUnionValue", `Quick, aws_json10_serialize_enum_union_value_request);
      ( "AwsJson10SerializeIntEnumUnionValue",
        `Quick,
        aws_json10_serialize_int_enum_union_value_request );
      ("AwsJson10SerializeListUnionValue", `Quick, aws_json10_serialize_list_union_value_request);
      ("AwsJson10SerializeMapUnionValue", `Quick, aws_json10_serialize_map_union_value_request);
      ( "AwsJson10SerializeStructureUnionValue",
        `Quick,
        aws_json10_serialize_structure_union_value_request );
      ( "AwsJson10DeserializeStringUnionValue",
        `Quick,
        aws_json10_deserialize_string_union_value_response );
      ( "AwsJson10DeserializeBooleanUnionValue",
        `Quick,
        aws_json10_deserialize_boolean_union_value_response );
      ( "AwsJson10DeserializeNumberUnionValue",
        `Quick,
        aws_json10_deserialize_number_union_value_response );
      ( "AwsJson10DeserializeBlobUnionValue",
        `Quick,
        aws_json10_deserialize_blob_union_value_response );
      ( "AwsJson10DeserializeTimestampUnionValue",
        `Quick,
        aws_json10_deserialize_timestamp_union_value_response );
      ( "AwsJson10DeserializeEnumUnionValue",
        `Quick,
        aws_json10_deserialize_enum_union_value_response );
      ( "AwsJson10DeserializeIntEnumUnionValue",
        `Quick,
        aws_json10_deserialize_int_enum_union_value_response );
      ( "AwsJson10DeserializeListUnionValue",
        `Quick,
        aws_json10_deserialize_list_union_value_response );
      ("AwsJson10DeserializeMapUnionValue", `Quick, aws_json10_deserialize_map_union_value_response);
      ( "AwsJson10DeserializeStructureUnionValue",
        `Quick,
        aws_json10_deserialize_structure_union_value_response );
      ("AwsJson10DeserializeIgnoreType", `Quick, aws_json10_deserialize_ignore_type_response);
      ("AwsJson10DeserializeAllowNulls", `Quick, aws_json10_deserialize_allow_nulls_response);
    ] )

let aws_json10_must_always_send_empty_json_payload_request () =
  Eio.Switch.run ~name:"AwsJson10MustAlwaysSendEmptyJsonPayload" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  let input : Smaws_Lib.Smithy_api.Types.unit_ = () in
  Mock.mock_response ?body:(Some "{}") ~status:200
    ~headers:[ ("Content-Type", "application/json") ]
    ();
  let response = NoInputAndNoOutput.request ctx input in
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
            ("X-Amz-Target", "JsonRpc10.NoInputAndNoOutput");
            ("Content-Type", "application/x-amz-json-1.0");
          ]
          request.headers
      in
      ()
  | Error error -> failwith (NoInputAndNoOutput.error_to_string error)

let aws_json10_handles_empty_output_shape_response () =
  Eio.Switch.run ~name:"AwsJson10HandlesEmptyOutputShape" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  Mock.mock_response ?body:(Some "{}") ~status:200
    ~headers:[ ("Content-Type", "application/x-amz-json-1.0") ]
    ();
  let response = NoInputAndNoOutput.request ctx () in
  match response with
  | Ok result ->
      let expected = () in
      check Alcotest.unit "expected output" expected result
  | Error error -> failwith (NoInputAndNoOutput.error_to_string error)

let aws_json10_handles_unexpected_json_output_response () =
  Eio.Switch.run ~name:"AwsJson10HandlesUnexpectedJsonOutput" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  Mock.mock_response ?body:(Some "{\n    \"foo\": true\n}") ~status:200
    ~headers:[ ("Content-Type", "application/x-amz-json-1.0") ]
    ();
  let response = NoInputAndNoOutput.request ctx () in
  match response with
  | Ok result ->
      let expected = () in
      check Alcotest.unit "expected output" expected result
  | Error error -> failwith (NoInputAndNoOutput.error_to_string error)

let aws_json10_service_responds_with_no_payload_response () =
  Eio.Switch.run ~name:"AwsJson10ServiceRespondsWithNoPayload" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  Mock.mock_response ?body:(Some "") ~status:200
    ~headers:[ ("Content-Type", "application/x-amz-json-1.0") ]
    ();
  let response = NoInputAndNoOutput.request ctx () in
  match response with
  | Ok result ->
      let expected = () in
      check Alcotest.unit "expected output" expected result
  | Error error -> failwith (NoInputAndNoOutput.error_to_string error)

let no_input_and_no_output_test_suite : unit Alcotest.test =
  ( "aws.protocoltests.json10#NoInputAndNoOutput",
    [
      ( "AwsJson10MustAlwaysSendEmptyJsonPayload",
        `Quick,
        aws_json10_must_always_send_empty_json_payload_request );
      ("AwsJson10HandlesEmptyOutputShape", `Quick, aws_json10_handles_empty_output_shape_response);
      ( "AwsJson10HandlesUnexpectedJsonOutput",
        `Quick,
        aws_json10_handles_unexpected_json_output_response );
      ( "AwsJson10ServiceRespondsWithNoPayload",
        `Quick,
        aws_json10_service_responds_with_no_payload_response );
    ] )

let aws_json10_no_input_and_output_request () =
  Eio.Switch.run ~name:"AwsJson10NoInputAndOutput" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  let input : Smaws_Lib.Smithy_api.Types.unit_ = () in
  Mock.mock_response ?body:(Some "{}") ~status:200
    ~headers:[ ("Content-Type", "application/json") ]
    ();
  let response = NoInputAndOutput.request ctx input in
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
            ("X-Amz-Target", "JsonRpc10.NoInputAndOutput");
            ("Content-Type", "application/x-amz-json-1.0");
          ]
          request.headers
      in
      ()
  | Error error -> failwith (NoInputAndOutput.error_to_string error)

let aws_json10_no_input_and_output_response () =
  Eio.Switch.run ~name:"AwsJson10NoInputAndOutput" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  Mock.mock_response ?body:(Some "{}") ~status:200
    ~headers:[ ("Content-Type", "application/x-amz-json-1.0") ]
    ();
  let response = NoInputAndOutput.request ctx () in
  match response with
  | Ok result ->
      let expected = (() : Types.no_input_and_output_output) in
      check
        (Alcotest_http.testable_nan_aware Types.pp_no_input_and_output_output
           Types.equal_no_input_and_output_output)
        "expected output" expected result
  | Error error -> failwith (NoInputAndOutput.error_to_string error)

let no_input_and_output_test_suite : unit Alcotest.test =
  ( "aws.protocoltests.json10#NoInputAndOutput",
    [
      ("AwsJson10NoInputAndOutput", `Quick, aws_json10_no_input_and_output_request);
      ("AwsJson10NoInputAndOutput", `Quick, aws_json10_no_input_and_output_response);
    ] )

let aws_json10_client_populates_default_values_in_input_request () =
  Eio.Switch.run ~name:"AwsJson10ClientPopulatesDefaultValuesInInput" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  let input : Types.operation_with_defaults_input =
    {
      other_top_level_default = None;
      top_level_default = None;
      client_optional_defaults = None;
      defaults =
        Some
          {
            zero_double = None;
            zero_float = None;
            zero_long = None;
            zero_integer = None;
            zero_short = None;
            zero_byte = None;
            empty_blob = None;
            false_boolean = None;
            empty_string = None;
            default_int_enum = None;
            default_enum = None;
            default_map = None;
            default_double = None;
            default_float = None;
            default_long = None;
            default_integer = None;
            default_short = None;
            default_byte = None;
            default_blob = None;
            default_timestamp = None;
            default_null_document = None;
            default_document_list = None;
            default_document_boolean = None;
            default_document_string = None;
            default_document_map = None;
            default_list = None;
            default_boolean = None;
            default_string = None;
          };
    }
  in
  Mock.mock_response
    ?body:
      (Some
         "{\n\
         \    \"defaults\": {\n\
         \        \"defaultString\": \"hi\",\n\
         \        \"defaultBoolean\": true,\n\
         \        \"defaultList\": [],\n\
         \        \"defaultDocumentMap\": {},\n\
         \        \"defaultDocumentString\": \"hi\",\n\
         \        \"defaultDocumentBoolean\": true,\n\
         \        \"defaultDocumentList\": [],\n\
         \        \"defaultTimestamp\": 0,\n\
         \        \"defaultBlob\": \"YWJj\",\n\
         \        \"defaultByte\": 1,\n\
         \        \"defaultShort\": 1,\n\
         \        \"defaultInteger\": 10,\n\
         \        \"defaultLong\": 100,\n\
         \        \"defaultFloat\": 1.0,\n\
         \        \"defaultDouble\": 1.0,\n\
         \        \"defaultMap\": {},\n\
         \        \"defaultEnum\": \"FOO\",\n\
         \        \"defaultIntEnum\": 1,\n\
         \        \"emptyString\": \"\",\n\
         \        \"falseBoolean\": false,\n\
         \        \"emptyBlob\": \"\",\n\
         \        \"zeroByte\": 0,\n\
         \        \"zeroShort\": 0,\n\
         \        \"zeroInteger\": 0,\n\
         \        \"zeroLong\": 0,\n\
         \        \"zeroFloat\": 0.0,\n\
         \        \"zeroDouble\": 0.0\n\
         \    }\n\
          }")
    ~status:200
    ~headers:[ ("Content-Type", "application/json") ]
    ();
  let response = OperationWithDefaults.request ctx input in
  match response with
  | Ok resp ->
      let request = Mock.last_request () in
      let () =
        check Alcotest_http.input_body_json_testable "expected request body value"
          (Some
             (Smaws_Lib.Json.of_string
                "{\n\
                \    \"defaults\": {\n\
                \        \"defaultString\": \"hi\",\n\
                \        \"defaultBoolean\": true,\n\
                \        \"defaultList\": [],\n\
                \        \"defaultDocumentMap\": {},\n\
                \        \"defaultDocumentString\": \"hi\",\n\
                \        \"defaultDocumentBoolean\": true,\n\
                \        \"defaultDocumentList\": [],\n\
                \        \"defaultTimestamp\": 0,\n\
                \        \"defaultBlob\": \"YWJj\",\n\
                \        \"defaultByte\": 1,\n\
                \        \"defaultShort\": 1,\n\
                \        \"defaultInteger\": 10,\n\
                \        \"defaultLong\": 100,\n\
                \        \"defaultFloat\": 1.0,\n\
                \        \"defaultDouble\": 1.0,\n\
                \        \"defaultMap\": {},\n\
                \        \"defaultEnum\": \"FOO\",\n\
                \        \"defaultIntEnum\": 1,\n\
                \        \"emptyString\": \"\",\n\
                \        \"falseBoolean\": false,\n\
                \        \"emptyBlob\": \"\",\n\
                \        \"zeroByte\": 0,\n\
                \        \"zeroShort\": 0,\n\
                \        \"zeroInteger\": 0,\n\
                \        \"zeroLong\": 0,\n\
                \        \"zeroFloat\": 0.0,\n\
                \        \"zeroDouble\": 0.0\n\
                \    }\n\
                 }"))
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
          [ ("Content-Type", "application/x-amz-json-1.0") ]
          request.headers
      in
      ()
  | Error error -> failwith (OperationWithDefaults.error_to_string error)

let aws_json10_client_skips_top_level_default_values_in_input_request () =
  Eio.Switch.run ~name:"AwsJson10ClientSkipsTopLevelDefaultValuesInInput" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  let input : Types.operation_with_defaults_input =
    {
      other_top_level_default = None;
      top_level_default = None;
      client_optional_defaults = None;
      defaults = None;
    }
  in
  Mock.mock_response ?body:(Some "{\n}") ~status:200
    ~headers:[ ("Content-Type", "application/json") ]
    ();
  let response = OperationWithDefaults.request ctx input in
  match response with
  | Ok resp ->
      let request = Mock.last_request () in
      let () =
        check Alcotest_http.input_body_json_testable "expected request body value"
          (Some (Smaws_Lib.Json.of_string "{\n}"))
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
          [ ("Content-Type", "application/x-amz-json-1.0") ]
          request.headers
      in
      ()
  | Error error -> failwith (OperationWithDefaults.error_to_string error)

let aws_json10_client_uses_explicitly_provided_member_values_over_defaults_request () =
  Eio.Switch.run ~name:"AwsJson10ClientUsesExplicitlyProvidedMemberValuesOverDefaults" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  let input : Types.operation_with_defaults_input =
    {
      other_top_level_default = None;
      top_level_default = None;
      client_optional_defaults = None;
      defaults =
        Some
          {
            zero_double = Some 1.;
            zero_float = Some 1.;
            zero_long = Some (Smaws_Lib.CoreTypes.Int64.of_int 1);
            zero_integer = Some 1;
            zero_short = Some 1;
            zero_byte = Some 1;
            empty_blob = Some (Smaws_Lib.CoreTypes.Blob.of_string "hi");
            false_boolean = Some true;
            empty_string = Some "foo";
            default_int_enum = Some TWO;
            default_enum = Some BAR;
            default_map = Some [ ("name", "Jack") ];
            default_double = Some 2.;
            default_float = Some 2.;
            default_long = Some (Smaws_Lib.CoreTypes.Int64.of_int 200);
            default_integer = Some 20;
            default_short = Some 2;
            default_byte = Some 2;
            default_blob = Some (Smaws_Lib.CoreTypes.Blob.of_string "hi");
            default_timestamp = Some (Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 1.));
            default_null_document = Some (Smaws_Lib.CoreTypes.Document.from_string "\"notNull\"");
            default_document_list = Some (Smaws_Lib.CoreTypes.Document.from_string "[ \"b\" ]");
            default_document_boolean = Some (Smaws_Lib.CoreTypes.Document.from_string "true");
            default_document_string = Some (Smaws_Lib.CoreTypes.Document.from_string "\"bye\"");
            default_document_map =
              Some (Smaws_Lib.CoreTypes.Document.from_string "{ \"name\": \"Jack\" }");
            default_list = Some [ "a" ];
            default_boolean = Some true;
            default_string = Some "bye";
          };
    }
  in
  Mock.mock_response
    ?body:
      (Some
         "{\n\
         \    \"defaults\": {\n\
         \        \"defaultString\": \"bye\",\n\
         \        \"defaultBoolean\": true,\n\
         \        \"defaultList\": [\"a\"],\n\
         \        \"defaultDocumentMap\": {\"name\": \"Jack\"},\n\
         \        \"defaultDocumentString\": \"bye\",\n\
         \        \"defaultDocumentBoolean\": true,\n\
         \        \"defaultDocumentList\": [\"b\"],\n\
         \        \"defaultNullDocument\": \"notNull\",\n\
         \        \"defaultTimestamp\": 1,\n\
         \        \"defaultBlob\": \"aGk=\",\n\
         \        \"defaultByte\": 2,\n\
         \        \"defaultShort\": 2,\n\
         \        \"defaultInteger\": 20,\n\
         \        \"defaultLong\": 200,\n\
         \        \"defaultFloat\": 2.0,\n\
         \        \"defaultDouble\": 2.0,\n\
         \        \"defaultMap\": {\"name\": \"Jack\"},\n\
         \        \"defaultEnum\": \"BAR\",\n\
         \        \"defaultIntEnum\": 2,\n\
         \        \"emptyString\": \"foo\",\n\
         \        \"falseBoolean\": true,\n\
         \        \"emptyBlob\": \"aGk=\",\n\
         \        \"zeroByte\": 1,\n\
         \        \"zeroShort\": 1,\n\
         \        \"zeroInteger\": 1,\n\
         \        \"zeroLong\": 1,\n\
         \        \"zeroFloat\": 1.0,\n\
         \        \"zeroDouble\": 1.0\n\
         \    }\n\
          }")
    ~status:200
    ~headers:[ ("Content-Type", "application/json") ]
    ();
  let response = OperationWithDefaults.request ctx input in
  match response with
  | Ok resp ->
      let request = Mock.last_request () in
      let () =
        check Alcotest_http.input_body_json_testable "expected request body value"
          (Some
             (Smaws_Lib.Json.of_string
                "{\n\
                \    \"defaults\": {\n\
                \        \"defaultString\": \"bye\",\n\
                \        \"defaultBoolean\": true,\n\
                \        \"defaultList\": [\"a\"],\n\
                \        \"defaultDocumentMap\": {\"name\": \"Jack\"},\n\
                \        \"defaultDocumentString\": \"bye\",\n\
                \        \"defaultDocumentBoolean\": true,\n\
                \        \"defaultDocumentList\": [\"b\"],\n\
                \        \"defaultNullDocument\": \"notNull\",\n\
                \        \"defaultTimestamp\": 1,\n\
                \        \"defaultBlob\": \"aGk=\",\n\
                \        \"defaultByte\": 2,\n\
                \        \"defaultShort\": 2,\n\
                \        \"defaultInteger\": 20,\n\
                \        \"defaultLong\": 200,\n\
                \        \"defaultFloat\": 2.0,\n\
                \        \"defaultDouble\": 2.0,\n\
                \        \"defaultMap\": {\"name\": \"Jack\"},\n\
                \        \"defaultEnum\": \"BAR\",\n\
                \        \"defaultIntEnum\": 2,\n\
                \        \"emptyString\": \"foo\",\n\
                \        \"falseBoolean\": true,\n\
                \        \"emptyBlob\": \"aGk=\",\n\
                \        \"zeroByte\": 1,\n\
                \        \"zeroShort\": 1,\n\
                \        \"zeroInteger\": 1,\n\
                \        \"zeroLong\": 1,\n\
                \        \"zeroFloat\": 1.0,\n\
                \        \"zeroDouble\": 1.0\n\
                \    }\n\
                 }"))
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
          [ ("Content-Type", "application/x-amz-json-1.0") ]
          request.headers
      in
      ()
  | Error error -> failwith (OperationWithDefaults.error_to_string error)

let aws_json10_client_uses_explicitly_provided_values_in_top_level_request () =
  Eio.Switch.run ~name:"AwsJson10ClientUsesExplicitlyProvidedValuesInTopLevel" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  let input : Types.operation_with_defaults_input =
    {
      other_top_level_default = Some 0;
      top_level_default = Some "hi";
      client_optional_defaults = None;
      defaults = None;
    }
  in
  Mock.mock_response
    ?body:(Some "{\n    \"topLevelDefault\": \"hi\",\n    \"otherTopLevelDefault\": 0\n}")
    ~status:200
    ~headers:[ ("Content-Type", "application/json") ]
    ();
  let response = OperationWithDefaults.request ctx input in
  match response with
  | Ok resp ->
      let request = Mock.last_request () in
      let () =
        check Alcotest_http.input_body_json_testable "expected request body value"
          (Some
             (Smaws_Lib.Json.of_string
                "{\n    \"topLevelDefault\": \"hi\",\n    \"otherTopLevelDefault\": 0\n}"))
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
          [ ("Content-Type", "application/x-amz-json-1.0") ]
          request.headers
      in
      ()
  | Error error -> failwith (OperationWithDefaults.error_to_string error)

let aws_json10_client_ignores_non_top_level_defaults_on_members_with_client_optional_request () =
  Eio.Switch.run ~name:"AwsJson10ClientIgnoresNonTopLevelDefaultsOnMembersWithClientOptional"
  @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  let input : Types.operation_with_defaults_input =
    {
      other_top_level_default = None;
      top_level_default = None;
      client_optional_defaults = Some { member = None };
      defaults = None;
    }
  in
  Mock.mock_response ?body:(Some "{\n    \"clientOptionalDefaults\": {}\n}") ~status:200
    ~headers:[ ("Content-Type", "application/json") ]
    ();
  let response = OperationWithDefaults.request ctx input in
  match response with
  | Ok resp ->
      let request = Mock.last_request () in
      let () =
        check Alcotest_http.input_body_json_testable "expected request body value"
          (Some (Smaws_Lib.Json.of_string "{\n    \"clientOptionalDefaults\": {}\n}"))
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
          [ ("Content-Type", "application/x-amz-json-1.0") ]
          request.headers
      in
      ()
  | Error error -> failwith (OperationWithDefaults.error_to_string error)

let aws_json10_client_populates_defaults_values_when_missing_in_response_response () =
  Eio.Switch.run ~name:"AwsJson10ClientPopulatesDefaultsValuesWhenMissingInResponse" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  Mock.mock_response ?body:(Some "{}") ~status:200
    ~headers:[ ("Content-Type", "application/x-amz-json-1.0") ]
    ();
  let response =
    OperationWithDefaults.request ctx
      {
        other_top_level_default = None;
        top_level_default = None;
        client_optional_defaults = None;
        defaults = None;
      }
  in
  match response with
  | Ok result ->
      let expected =
        ({
           zero_double = Some 0.;
           zero_float = Some 0.;
           zero_long = Some (Smaws_Lib.CoreTypes.Int64.of_int 0);
           zero_integer = Some 0;
           zero_short = Some 0;
           zero_byte = Some 0;
           empty_blob = Some (Smaws_Lib.CoreTypes.Blob.of_string "");
           false_boolean = Some false;
           empty_string = Some "";
           default_int_enum = Some ONE;
           default_enum = Some FOO;
           default_map = Some [];
           default_double = Some 1.;
           default_float = Some 1.;
           default_long = Some (Smaws_Lib.CoreTypes.Int64.of_int 100);
           default_integer = Some 10;
           default_short = Some 1;
           default_byte = Some 1;
           default_blob = Some (Smaws_Lib.CoreTypes.Blob.of_string "abc");
           default_timestamp = Some (Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 0.));
           default_null_document = None;
           default_document_list = Some (Smaws_Lib.CoreTypes.Document.from_string "[]");
           default_document_boolean = Some (Smaws_Lib.CoreTypes.Document.from_string "true");
           default_document_string = Some (Smaws_Lib.CoreTypes.Document.from_string "\"hi\"");
           default_document_map = Some (Smaws_Lib.CoreTypes.Document.from_string "{}");
           default_list = Some [];
           default_boolean = Some true;
           default_string = Some "hi";
         }
          : Types.operation_with_defaults_output)
      in
      check
        (Alcotest_http.testable_nan_aware Types.pp_operation_with_defaults_output
           Types.equal_operation_with_defaults_output)
        "expected output" expected result
  | Error error -> failwith (OperationWithDefaults.error_to_string error)

let aws_json10_client_ignores_default_values_if_member_values_are_present_in_response_response () =
  Eio.Switch.run ~name:"AwsJson10ClientIgnoresDefaultValuesIfMemberValuesArePresentInResponse"
  @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  Mock.mock_response
    ?body:
      (Some
         "{\n\
         \    \"defaultString\": \"bye\",\n\
         \    \"defaultBoolean\": false,\n\
         \    \"defaultList\": [\"a\"],\n\
         \    \"defaultDocumentMap\": {\"name\": \"Jack\"},\n\
         \    \"defaultDocumentString\": \"bye\",\n\
         \    \"defaultDocumentBoolean\": false,\n\
         \    \"defaultDocumentList\": [\"b\"],\n\
         \    \"defaultNullDocument\": \"notNull\",\n\
         \    \"defaultTimestamp\": 2,\n\
         \    \"defaultBlob\": \"aGk=\",\n\
         \    \"defaultByte\": 2,\n\
         \    \"defaultShort\": 2,\n\
         \    \"defaultInteger\": 20,\n\
         \    \"defaultLong\": 200,\n\
         \    \"defaultFloat\": 2.0,\n\
         \    \"defaultDouble\": 2.0,\n\
         \    \"defaultMap\": {\"name\": \"Jack\"},\n\
         \    \"defaultEnum\": \"BAR\",\n\
         \    \"defaultIntEnum\": 2,\n\
         \    \"emptyString\": \"foo\",\n\
         \    \"falseBoolean\": true,\n\
         \    \"emptyBlob\": \"aGk=\",\n\
         \    \"zeroByte\": 1,\n\
         \    \"zeroShort\": 1,\n\
         \    \"zeroInteger\": 1,\n\
         \    \"zeroLong\": 1,\n\
         \    \"zeroFloat\": 1.0,\n\
         \    \"zeroDouble\": 1.0\n\
          }")
    ~status:200
    ~headers:[ ("Content-Type", "application/x-amz-json-1.0") ]
    ();
  let response =
    OperationWithDefaults.request ctx
      {
        other_top_level_default = None;
        top_level_default = None;
        client_optional_defaults = None;
        defaults = None;
      }
  in
  match response with
  | Ok result ->
      let expected =
        ({
           zero_double = Some 1.;
           zero_float = Some 1.;
           zero_long = Some (Smaws_Lib.CoreTypes.Int64.of_int 1);
           zero_integer = Some 1;
           zero_short = Some 1;
           zero_byte = Some 1;
           empty_blob = Some (Smaws_Lib.CoreTypes.Blob.of_string "hi");
           false_boolean = Some true;
           empty_string = Some "foo";
           default_int_enum = Some TWO;
           default_enum = Some BAR;
           default_map = Some [ ("name", "Jack") ];
           default_double = Some 2.;
           default_float = Some 2.;
           default_long = Some (Smaws_Lib.CoreTypes.Int64.of_int 200);
           default_integer = Some 20;
           default_short = Some 2;
           default_byte = Some 2;
           default_blob = Some (Smaws_Lib.CoreTypes.Blob.of_string "hi");
           default_timestamp = Some (Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 2.));
           default_null_document = Some (Smaws_Lib.CoreTypes.Document.from_string "\"notNull\"");
           default_document_list = Some (Smaws_Lib.CoreTypes.Document.from_string "[ \"b\" ]");
           default_document_boolean = Some (Smaws_Lib.CoreTypes.Document.from_string "false");
           default_document_string = Some (Smaws_Lib.CoreTypes.Document.from_string "\"bye\"");
           default_document_map =
             Some (Smaws_Lib.CoreTypes.Document.from_string "{ \"name\": \"Jack\" }");
           default_list = Some [ "a" ];
           default_boolean = Some false;
           default_string = Some "bye";
         }
          : Types.operation_with_defaults_output)
      in
      check
        (Alcotest_http.testable_nan_aware Types.pp_operation_with_defaults_output
           Types.equal_operation_with_defaults_output)
        "expected output" expected result
  | Error error -> failwith (OperationWithDefaults.error_to_string error)

let operation_with_defaults_test_suite : unit Alcotest.test =
  ( "aws.protocoltests.json10#OperationWithDefaults",
    [
      ( "AwsJson10ClientPopulatesDefaultValuesInInput",
        `Quick,
        fun () ->
          print_endline
            "skipped: @default values are not modelled: members with a default are generated as \
             options, unset members are not serialised and absent ones are not populated on \
             deserialisation";
          Alcotest.skip () );
      ( "AwsJson10ClientSkipsTopLevelDefaultValuesInInput",
        `Quick,
        aws_json10_client_skips_top_level_default_values_in_input_request );
      ( "AwsJson10ClientUsesExplicitlyProvidedMemberValuesOverDefaults",
        `Quick,
        aws_json10_client_uses_explicitly_provided_member_values_over_defaults_request );
      ( "AwsJson10ClientUsesExplicitlyProvidedValuesInTopLevel",
        `Quick,
        aws_json10_client_uses_explicitly_provided_values_in_top_level_request );
      ( "AwsJson10ClientIgnoresNonTopLevelDefaultsOnMembersWithClientOptional",
        `Quick,
        aws_json10_client_ignores_non_top_level_defaults_on_members_with_client_optional_request );
      ( "AwsJson10ClientPopulatesDefaultsValuesWhenMissingInResponse",
        `Quick,
        fun () ->
          print_endline
            "skipped: @default values are not modelled: members with a default are generated as \
             options, unset members are not serialised and absent ones are not populated on \
             deserialisation";
          Alcotest.skip () );
      ( "AwsJson10ClientIgnoresDefaultValuesIfMemberValuesArePresentInResponse",
        `Quick,
        aws_json10_client_ignores_default_values_if_member_values_are_present_in_response_response
      );
    ] )

let aws_json10_client_populates_nested_default_values_when_missing_request () =
  Eio.Switch.run ~name:"AwsJson10ClientPopulatesNestedDefaultValuesWhenMissing" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  let input : Types.operation_with_nested_structure_input =
    {
      top_level =
        {
          dialog_map =
            Some
              [
                ("emptyDialog", { farewell = None; greeting = None; language = None });
                ( "partialEmptyDialog",
                  { farewell = Some { phrase = None }; greeting = None; language = Some "en" } );
                ( "nonEmptyDialog",
                  {
                    farewell = Some { phrase = Some "sayonara" };
                    greeting = Some "konnichiwa";
                    language = None;
                  } );
              ];
          dialog_list =
            Some
              [
                { farewell = None; greeting = None; language = None };
                { farewell = Some { phrase = None }; greeting = None; language = None };
                {
                  farewell = Some { phrase = Some "arrivederci" };
                  greeting = Some "ciao";
                  language = Some "it";
                };
              ];
          dialog = { farewell = None; greeting = None; language = Some "en" };
        };
    }
  in
  Mock.mock_response
    ?body:
      (Some
         "{\n\
         \    \"topLevel\": {\n\
         \        \"dialog\": {\n\
         \            \"language\": \"en\",\n\
         \            \"greeting\": \"hi\"\n\
         \        },\n\
         \        \"dialogList\": [\n\
         \            {\n\
         \                \"greeting\": \"hi\"\n\
         \            },\n\
         \            {\n\
         \                \"greeting\": \"hi\",\n\
         \                \"farewell\": {\n\
         \                    \"phrase\": \"bye\"\n\
         \                }\n\
         \            },\n\
         \            {\n\
         \                \"language\": \"it\",\n\
         \                \"greeting\": \"ciao\",\n\
         \                \"farewell\": {\n\
         \                    \"phrase\": \"arrivederci\"\n\
         \                }\n\
         \            }\n\
         \        ],\n\
         \        \"dialogMap\": {\n\
         \            \"emptyDialog\": {\n\
         \                \"greeting\": \"hi\"\n\
         \            },\n\
         \            \"partialEmptyDialog\": {\n\
         \                \"language\": \"en\",\n\
         \                \"greeting\": \"hi\",\n\
         \                \"farewell\": {\n\
         \                    \"phrase\": \"bye\"\n\
         \                }\n\
         \            },\n\
         \            \"nonEmptyDialog\": {\n\
         \                \"greeting\": \"konnichiwa\",\n\
         \                \"farewell\": {\n\
         \                    \"phrase\": \"sayonara\"\n\
         \                }\n\
         \            }\n\
         \        }\n\
         \    }\n\
          }")
    ~status:200
    ~headers:[ ("Content-Type", "application/json") ]
    ();
  let response = OperationWithNestedStructure.request ctx input in
  match response with
  | Ok resp ->
      let request = Mock.last_request () in
      let () =
        check Alcotest_http.input_body_json_testable "expected request body value"
          (Some
             (Smaws_Lib.Json.of_string
                "{\n\
                \    \"topLevel\": {\n\
                \        \"dialog\": {\n\
                \            \"language\": \"en\",\n\
                \            \"greeting\": \"hi\"\n\
                \        },\n\
                \        \"dialogList\": [\n\
                \            {\n\
                \                \"greeting\": \"hi\"\n\
                \            },\n\
                \            {\n\
                \                \"greeting\": \"hi\",\n\
                \                \"farewell\": {\n\
                \                    \"phrase\": \"bye\"\n\
                \                }\n\
                \            },\n\
                \            {\n\
                \                \"language\": \"it\",\n\
                \                \"greeting\": \"ciao\",\n\
                \                \"farewell\": {\n\
                \                    \"phrase\": \"arrivederci\"\n\
                \                }\n\
                \            }\n\
                \        ],\n\
                \        \"dialogMap\": {\n\
                \            \"emptyDialog\": {\n\
                \                \"greeting\": \"hi\"\n\
                \            },\n\
                \            \"partialEmptyDialog\": {\n\
                \                \"language\": \"en\",\n\
                \                \"greeting\": \"hi\",\n\
                \                \"farewell\": {\n\
                \                    \"phrase\": \"bye\"\n\
                \                }\n\
                \            },\n\
                \            \"nonEmptyDialog\": {\n\
                \                \"greeting\": \"konnichiwa\",\n\
                \                \"farewell\": {\n\
                \                    \"phrase\": \"sayonara\"\n\
                \                }\n\
                \            }\n\
                \        }\n\
                \    }\n\
                 }"))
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
          [ ("Content-Type", "application/x-amz-json-1.0") ]
          request.headers
      in
      ()
  | Error error -> failwith (OperationWithNestedStructure.error_to_string error)

let aws_json10_client_populates_nested_defaults_when_missing_in_response_body_response () =
  Eio.Switch.run ~name:"AwsJson10ClientPopulatesNestedDefaultsWhenMissingInResponseBody"
  @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  Mock.mock_response
    ?body:
      (Some
         "{\n\
         \    \"dialog\": {\n\
         \        \"language\": \"en\"\n\
         \    },\n\
         \    \"dialogList\": [\n\
         \        {\n\
         \        },\n\
         \        {\n\
         \            \"farewell\": {}\n\
         \        },\n\
         \        {\n\
         \            \"language\": \"it\",\n\
         \            \"greeting\": \"ciao\",\n\
         \            \"farewell\": {\n\
         \                \"phrase\": \"arrivederci\"\n\
         \            }\n\
         \        }\n\
         \    ],\n\
         \    \"dialogMap\": {\n\
         \        \"emptyDialog\": {\n\
         \        },\n\
         \        \"partialEmptyDialog\": {\n\
         \            \"language\": \"en\",\n\
         \            \"farewell\": {}\n\
         \        },\n\
         \        \"nonEmptyDialog\": {\n\
         \            \"greeting\": \"konnichiwa\",\n\
         \            \"farewell\": {\n\
         \                \"phrase\": \"sayonara\"\n\
         \            }\n\
         \        }\n\
         \    }\n\
          }")
    ~status:200
    ~headers:[ ("Content-Type", "application/x-amz-json-1.0") ]
    ();
  let response =
    OperationWithNestedStructure.request ctx
      {
        top_level =
          {
            dialog_map = None;
            dialog_list = None;
            dialog = { farewell = None; greeting = None; language = None };
          };
      }
  in
  match response with
  | Ok result ->
      let expected =
        ({
           dialog_map =
             Some
               [
                 ("emptyDialog", { farewell = None; greeting = Some "hi"; language = None });
                 ( "partialEmptyDialog",
                   {
                     farewell = Some { phrase = Some "bye" };
                     greeting = Some "hi";
                     language = Some "en";
                   } );
                 ( "nonEmptyDialog",
                   {
                     farewell = Some { phrase = Some "sayonara" };
                     greeting = Some "konnichiwa";
                     language = None;
                   } );
               ];
           dialog_list =
             Some
               [
                 { farewell = None; greeting = Some "hi"; language = None };
                 { farewell = Some { phrase = Some "bye" }; greeting = Some "hi"; language = None };
                 {
                   farewell = Some { phrase = Some "arrivederci" };
                   greeting = Some "ciao";
                   language = Some "it";
                 };
               ];
           dialog = { farewell = None; greeting = Some "hi"; language = Some "en" };
         }
          : Types.operation_with_nested_structure_output)
      in
      check
        (Alcotest_http.testable_nan_aware Types.pp_operation_with_nested_structure_output
           Types.equal_operation_with_nested_structure_output)
        "expected output" expected result
  | Error error -> failwith (OperationWithNestedStructure.error_to_string error)

let operation_with_nested_structure_test_suite : unit Alcotest.test =
  ( "aws.protocoltests.json10#OperationWithNestedStructure",
    [
      ( "AwsJson10ClientPopulatesNestedDefaultValuesWhenMissing",
        `Quick,
        fun () ->
          print_endline
            "skipped: @default values are not modelled: members with a default are generated as \
             options, unset members are not serialised and absent ones are not populated on \
             deserialisation";
          Alcotest.skip () );
      ( "AwsJson10ClientPopulatesNestedDefaultsWhenMissingInResponseBody",
        `Quick,
        fun () ->
          print_endline
            "skipped: @default values are not modelled: members with a default are generated as \
             options, unset members are not serialised and absent ones are not populated on \
             deserialisation";
          Alcotest.skip () );
    ] )

let aws_json10_client_error_corrects_when_server_fails_to_serialize_required_values_response () =
  Eio.Switch.run ~name:"AwsJson10ClientErrorCorrectsWhenServerFailsToSerializeRequiredValues"
  @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  Mock.mock_response ?body:(Some "{}") ~status:200
    ~headers:[ ("Content-Type", "application/x-amz-json-1.0") ]
    ();
  let response = OperationWithRequiredMembers.request ctx () in
  match response with
  | Ok result ->
      let expected =
        ({
           required_map = [];
           required_double = 0.;
           required_float = 0.;
           required_long = Smaws_Lib.CoreTypes.Int64.of_int 0;
           required_integer = 0;
           required_short = 0;
           required_byte = 0;
           required_blob = Smaws_Lib.CoreTypes.Blob.of_string "";
           required_timestamp = Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 0.);
           required_list = [];
           required_boolean = false;
           required_string = "";
         }
          : Types.operation_with_required_members_output)
      in
      check
        (Alcotest_http.testable_nan_aware Types.pp_operation_with_required_members_output
           Types.equal_operation_with_required_members_output)
        "expected output" expected result
  | Error error -> failwith (OperationWithRequiredMembers.error_to_string error)

let operation_with_required_members_test_suite : unit Alcotest.test =
  ( "aws.protocoltests.json10#OperationWithRequiredMembers",
    [
      ( "AwsJson10ClientErrorCorrectsWhenServerFailsToSerializeRequiredValues",
        `Quick,
        fun () ->
          print_endline
            "skipped: client error correction of @required members missing from a response is not \
             implemented (the deserialiser fails instead of filling zero/default values)";
          Alcotest.skip () );
    ] )

let aws_json10_client_error_corrects_with_default_values_when_server_fails_to_serialize_required_values_response
    () =
  Eio.Switch.run
    ~name:"AwsJson10ClientErrorCorrectsWithDefaultValuesWhenServerFailsToSerializeRequiredValues"
  @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  Mock.mock_response ?body:(Some "{}") ~status:200
    ~headers:[ ("Content-Type", "application/x-amz-json-1.0") ]
    ();
  let response = OperationWithRequiredMembersWithDefaults.request ctx () in
  match response with
  | Ok result ->
      let expected =
        ({
           required_int_enum = ONE;
           required_enum = FOO;
           required_map = [];
           required_double = 1.;
           required_float = 1.;
           required_long = Smaws_Lib.CoreTypes.Int64.of_int 100;
           required_integer = 10;
           required_short = 1;
           required_byte = 1;
           required_blob = Smaws_Lib.CoreTypes.Blob.of_string "blob";
           required_timestamp = Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 1.);
           required_list = [];
           required_boolean = true;
           required_string = "hi";
         }
          : Types.operation_with_required_members_with_defaults_output)
      in
      check
        (Alcotest_http.testable_nan_aware
           Types.pp_operation_with_required_members_with_defaults_output
           Types.equal_operation_with_required_members_with_defaults_output)
        "expected output" expected result
  | Error error -> failwith (OperationWithRequiredMembersWithDefaults.error_to_string error)

let operation_with_required_members_with_defaults_test_suite : unit Alcotest.test =
  ( "aws.protocoltests.json10#OperationWithRequiredMembersWithDefaults",
    [
      ( "AwsJson10ClientErrorCorrectsWithDefaultValuesWhenServerFailsToSerializeRequiredValues",
        `Quick,
        fun () ->
          print_endline
            "skipped: client error correction of @required members missing from a response is not \
             implemented (the deserialiser fails instead of filling zero/default values)";
          Alcotest.skip () );
    ] )

let put_with_content_encoding_test_suite : unit Alcotest.test =
  ("aws.protocoltests.json10#PutWithContentEncoding", [])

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
        fun () ->
          print_endline
            "skipped: awsQueryCompatible (x-amzn-query-mode header) is not implemented, and the \
             operation belongs to a second service of the namespace while smaws generates one \
             service per namespace";
          Alcotest.skip () );
      ( "QueryCompatibleAwsJson10CustomCodeError",
        `Quick,
        query_compatible_aws_json10_custom_code_error_error_response );
      ( "QueryCompatibleAwsJson10NoCustomCodeError",
        `Quick,
        query_compatible_aws_json10_no_custom_code_error_error_response );
    ] )

let non_query_compatible_aws_json10_forbids_query_mode_header_request () =
  Eio.Switch.run ~name:"NonQueryCompatibleAwsJson10ForbidsQueryModeHeader" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  let input : Smaws_Lib.Smithy_api.Types.unit_ = () in
  Mock.mock_response ?body:(Some "{}") ~status:200
    ~headers:[ ("Content-Type", "application/json") ]
    ();
  let response = QueryIncompatibleOperation.request ctx input in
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
            ("X-Amz-Target", "JsonRpc10.QueryIncompatibleOperation");
            ("Content-Type", "application/x-amz-json-1.0");
          ]
          request.headers
      in
      ()
  | Error error -> failwith (QueryIncompatibleOperation.error_to_string error)

let query_incompatible_operation_test_suite : unit Alcotest.test =
  ( "aws.protocoltests.json10#QueryIncompatibleOperation",
    [
      ( "NonQueryCompatibleAwsJson10ForbidsQueryModeHeader",
        `Quick,
        non_query_compatible_aws_json10_forbids_query_mode_header_request );
    ] )

let aws_json10_supports_na_n_float_inputs_request () =
  Eio.Switch.run ~name:"AwsJson10SupportsNaNFloatInputs" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  let input : Types.simple_scalar_properties_input =
    { double_value = Some Float.nan; float_value = Some Float.nan }
  in
  Mock.mock_response ?body:(Some "{\n    \"floatValue\": \"NaN\",\n    \"doubleValue\": \"NaN\"\n}")
    ~status:200
    ~headers:[ ("Content-Type", "application/json") ]
    ();
  let response = SimpleScalarProperties.request ctx input in
  match response with
  | Ok resp ->
      let request = Mock.last_request () in
      let () =
        check Alcotest_http.input_body_json_testable "expected request body value"
          (Some
             (Smaws_Lib.Json.of_string
                "{\n    \"floatValue\": \"NaN\",\n    \"doubleValue\": \"NaN\"\n}"))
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
            ("X-Amz-Target", "JsonRpc10.SimpleScalarProperties");
            ("Content-Type", "application/x-amz-json-1.0");
          ]
          request.headers
      in
      ()
  | Error error -> failwith (SimpleScalarProperties.error_to_string error)

let aws_json10_supports_infinity_float_inputs_request () =
  Eio.Switch.run ~name:"AwsJson10SupportsInfinityFloatInputs" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  let input : Types.simple_scalar_properties_input =
    { double_value = Some Float.infinity; float_value = Some Float.infinity }
  in
  Mock.mock_response
    ?body:(Some "{\n    \"floatValue\": \"Infinity\",\n    \"doubleValue\": \"Infinity\"\n}")
    ~status:200
    ~headers:[ ("Content-Type", "application/json") ]
    ();
  let response = SimpleScalarProperties.request ctx input in
  match response with
  | Ok resp ->
      let request = Mock.last_request () in
      let () =
        check Alcotest_http.input_body_json_testable "expected request body value"
          (Some
             (Smaws_Lib.Json.of_string
                "{\n    \"floatValue\": \"Infinity\",\n    \"doubleValue\": \"Infinity\"\n}"))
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
            ("X-Amz-Target", "JsonRpc10.SimpleScalarProperties");
            ("Content-Type", "application/x-amz-json-1.0");
          ]
          request.headers
      in
      ()
  | Error error -> failwith (SimpleScalarProperties.error_to_string error)

let aws_json10_supports_negative_infinity_float_inputs_request () =
  Eio.Switch.run ~name:"AwsJson10SupportsNegativeInfinityFloatInputs" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  let input : Types.simple_scalar_properties_input =
    { double_value = Some Float.neg_infinity; float_value = Some Float.neg_infinity }
  in
  Mock.mock_response
    ?body:(Some "{\n    \"floatValue\": \"-Infinity\",\n    \"doubleValue\": \"-Infinity\"\n}")
    ~status:200
    ~headers:[ ("Content-Type", "application/json") ]
    ();
  let response = SimpleScalarProperties.request ctx input in
  match response with
  | Ok resp ->
      let request = Mock.last_request () in
      let () =
        check Alcotest_http.input_body_json_testable "expected request body value"
          (Some
             (Smaws_Lib.Json.of_string
                "{\n    \"floatValue\": \"-Infinity\",\n    \"doubleValue\": \"-Infinity\"\n}"))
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
            ("X-Amz-Target", "JsonRpc10.SimpleScalarProperties");
            ("Content-Type", "application/x-amz-json-1.0");
          ]
          request.headers
      in
      ()
  | Error error -> failwith (SimpleScalarProperties.error_to_string error)

let aws_json10_supports_na_n_float_inputs_response () =
  Eio.Switch.run ~name:"AwsJson10SupportsNaNFloatInputs" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  Mock.mock_response ?body:(Some "{\n    \"floatValue\": \"NaN\",\n    \"doubleValue\": \"NaN\"\n}")
    ~status:200
    ~headers:[ ("Content-Type", "application/x-amz-json-1.0") ]
    ();
  let response = SimpleScalarProperties.request ctx { double_value = None; float_value = None } in
  match response with
  | Ok result ->
      let expected =
        ({ double_value = Some Float.nan; float_value = Some Float.nan }
          : Types.simple_scalar_properties_output)
      in
      check
        (Alcotest_http.testable_nan_aware Types.pp_simple_scalar_properties_output
           Types.equal_simple_scalar_properties_output)
        "expected output" expected result
  | Error error -> failwith (SimpleScalarProperties.error_to_string error)

let aws_json10_supports_infinity_float_inputs_response () =
  Eio.Switch.run ~name:"AwsJson10SupportsInfinityFloatInputs" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  Mock.mock_response
    ?body:(Some "{\n    \"floatValue\": \"Infinity\",\n    \"doubleValue\": \"Infinity\"\n}")
    ~status:200
    ~headers:[ ("Content-Type", "application/x-amz-json-1.0") ]
    ();
  let response = SimpleScalarProperties.request ctx { double_value = None; float_value = None } in
  match response with
  | Ok result ->
      let expected =
        ({ double_value = Some Float.infinity; float_value = Some Float.infinity }
          : Types.simple_scalar_properties_output)
      in
      check
        (Alcotest_http.testable_nan_aware Types.pp_simple_scalar_properties_output
           Types.equal_simple_scalar_properties_output)
        "expected output" expected result
  | Error error -> failwith (SimpleScalarProperties.error_to_string error)

let aws_json10_supports_negative_infinity_float_inputs_response () =
  Eio.Switch.run ~name:"AwsJson10SupportsNegativeInfinityFloatInputs" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~http_type () in
  Mock.mock_response
    ?body:(Some "{\n    \"floatValue\": \"-Infinity\",\n    \"doubleValue\": \"-Infinity\"\n}")
    ~status:200
    ~headers:[ ("Content-Type", "application/x-amz-json-1.0") ]
    ();
  let response = SimpleScalarProperties.request ctx { double_value = None; float_value = None } in
  match response with
  | Ok result ->
      let expected =
        ({ double_value = Some Float.neg_infinity; float_value = Some Float.neg_infinity }
          : Types.simple_scalar_properties_output)
      in
      check
        (Alcotest_http.testable_nan_aware Types.pp_simple_scalar_properties_output
           Types.equal_simple_scalar_properties_output)
        "expected output" expected result
  | Error error -> failwith (SimpleScalarProperties.error_to_string error)

let simple_scalar_properties_test_suite : unit Alcotest.test =
  ( "aws.protocoltests.json10#SimpleScalarProperties",
    [
      ("AwsJson10SupportsNaNFloatInputs", `Quick, aws_json10_supports_na_n_float_inputs_request);
      ( "AwsJson10SupportsInfinityFloatInputs",
        `Quick,
        aws_json10_supports_infinity_float_inputs_request );
      ( "AwsJson10SupportsNegativeInfinityFloatInputs",
        `Quick,
        aws_json10_supports_negative_infinity_float_inputs_request );
      ("AwsJson10SupportsNaNFloatInputs", `Quick, aws_json10_supports_na_n_float_inputs_response);
      ( "AwsJson10SupportsInfinityFloatInputs",
        `Quick,
        aws_json10_supports_infinity_float_inputs_response );
      ( "AwsJson10SupportsNegativeInfinityFloatInputs",
        `Quick,
        aws_json10_supports_negative_infinity_float_inputs_response );
    ] )

let () =
  Eio_main.run @@ fun env ->
  Alcotest.run "aws.protocoltests.json10"
    [
      content_type_parameters_test_suite;
      empty_input_and_empty_output_test_suite;
      endpoint_operation_test_suite;
      endpoint_with_host_label_operation_test_suite;
      greeting_with_errors_test_suite;
      host_with_path_operation_test_suite;
      json_unions_test_suite;
      no_input_and_no_output_test_suite;
      no_input_and_output_test_suite;
      operation_with_defaults_test_suite;
      operation_with_nested_structure_test_suite;
      operation_with_required_members_test_suite;
      operation_with_required_members_with_defaults_test_suite;
      put_with_content_encoding_test_suite;
      query_compatible_operation_test_suite;
      query_incompatible_operation_test_suite;
      simple_scalar_properties_test_suite;
    ]
