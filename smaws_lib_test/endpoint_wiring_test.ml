(* Generated operations resolve their endpoint from the model's rule set, binding built-ins from
   the configuration and context parameters from the operation, and sign with the resolved
   signing name and region. *)

open Smaws_Test_Support_Lib

let config ?endpoint ?(use_fips = false) ?(use_dual_stack = false) region =
  Smaws_Lib.Config.make ?endpoint ~use_fips ~use_dual_stack
    ~resolveRegion:(fun () -> region)
    ~resolveAuth:(fun () ->
      { access_key_id = "AKID"; secret_access_key = "secret"; session_token = None })
    ()

module Mock = (val Http_mock.create_http_mock ())

let http_type = (module Mock : Smaws_Lib.Http.Client with type t = Mock.t)

(* Run [call] against a mock HTTP client and return the request it sent. *)
let last_request ~config call =
  let context = Smaws_Lib.Context.make ~config ~http_type () in
  Mock.mock_response ~status:400 ~body:"{}" ();
  let _ : (_, _) result = call context in
  Mock.last_request ()

let check_uri expected (request : Mock.request) =
  Alcotest.(check string) "uri" expected (Uri.to_string request.uri)

let credential_scope (request : Mock.request) =
  let authorization = List.assoc "Authorization" request.headers in
  let credential = Str.regexp "Credential=[^/]*/[0-9]*/\\([^,]*\\)/aws4_request" in
  ignore (Str.search_forward credential authorization 0);
  Str.matched_group 1 authorization

let list_tables context =
  Smaws_Client_DynamoDB.ListTables.request context (Smaws_Client_DynamoDB.make_list_tables_input ())

let tests =
  [
    Alcotest.test_case "regional endpoint" `Quick (fun () ->
        let request = last_request ~config:(config "eu-west-3") list_tables in
        check_uri "https://dynamodb.eu-west-3.amazonaws.com/" request;
        Alcotest.(check string) "scope" "eu-west-3/dynamodb" (credential_scope request));
    Alcotest.test_case "FIPS in another partition" `Quick (fun () ->
        let request = last_request ~config:(config ~use_fips:true "cn-north-1") list_tables in
        check_uri "https://dynamodb-fips.cn-north-1.amazonaws.com.cn/" request);
    Alcotest.test_case "dual-stack" `Quick (fun () ->
        let request = last_request ~config:(config ~use_dual_stack:true "us-west-2") list_tables in
        check_uri "https://dynamodb.us-west-2.api.aws/" request);
    Alcotest.test_case "custom endpoint" `Quick (fun () ->
        let endpoint =
          { Smaws_Lib.Config.uri = Some (Uri.of_string "http://localhost:8000"); headers = None }
        in
        let request = last_request ~config:(config ~endpoint "us-east-1") list_tables in
        check_uri "http://localhost:8000/" request);
    Alcotest.test_case "invalid configuration" `Quick (fun () ->
        let endpoint =
          { Smaws_Lib.Config.uri = Some (Uri.of_string "https://example.com"); headers = None }
        in
        let config = config ~endpoint ~use_fips:true "us-east-1" in
        let context = Smaws_Lib.Context.make ~config ~http_type () in
        match list_tables context with
        | Error (`HttpError (HttpException (Smaws_Lib.Endpoints.Endpoint_error message))) ->
            Alcotest.(check string)
              "message" "Invalid Configuration: FIPS and custom endpoint are not supported" message
        | _ -> Alcotest.fail "expected an endpoint resolution error");
    Alcotest.test_case "static context parameter" `Quick (fun () ->
        let request =
          last_request ~config:(config "us-east-1") (fun context ->
              Smaws_Client_ACM.ListAcmeEndpoints.request context
                (Smaws_Client_ACM.make_list_acme_endpoints_request ()))
        in
        check_uri "https://acm-acme.us-east-1.api.aws/" request);
    Alcotest.test_case "Kinesis stream id cannot change the host" `Quick (fun () ->
        let describe stream_id context =
          Smaws_Client_Kinesis.DescribeStreamSummary.request context
            (Smaws_Client_Kinesis.make_describe_stream_summary_input ~stream_id ())
        in
        let config = config "us-east-1" in
        let request = last_request ~config (describe "abcdefghijklmnopqrst-abc") in
        check_uri "https://abcdefghijklmnopqrst.abc.control-kinesis.us-east-1.amazonaws.com/"
          request;
        let context = Smaws_Lib.Context.make ~config ~http_type () in
        match describe "evil.example/aaaaaaa-abc" context with
        | Error (`HttpError (HttpException (Smaws_Lib.Endpoints.Endpoint_error _))) -> ()
        | _ -> Alcotest.fail "expected an endpoint resolution error");
    Alcotest.test_case "signing name from the sigv4 trait" `Quick (fun () ->
        let request =
          last_request ~config:(config "us-east-1") (fun context ->
              Smaws_Client_Proton.ListRepositories.request context
                (Smaws_Client_Proton.make_list_repositories_input ()))
        in
        Alcotest.(check string) "scope" "us-east-1/proton" (credential_scope request));
    Alcotest.test_case "signing region from auth scheme (AwsQuery)" `Quick (fun () ->
        let request =
          last_request ~config:(config "aws-global") (fun context ->
              Smaws_Client_STS.GetCallerIdentity.request context ())
        in
        check_uri "https://sts.amazonaws.com/" request;
        Alcotest.(check string) "scope" "us-east-1/sts" (credential_scope request));
  ]

let () = Alcotest.run "Endpoint wiring" [ ("operations", tests) ]
