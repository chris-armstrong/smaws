(* Generated operations resolve their endpoint from the model's rule set, binding built-ins from
   the configuration and context parameters from the operation, and sign with the resolved
   signing name and region. *)

open Smaws_Test_Support_Lib

let config ?endpoint ?(use_fips = false) ?(use_dual_stack = false) region =
  Smaws_Lib.Config.make ?endpoint ~use_fips ~use_dual_stack ~account_id_endpoint_mode:Preferred
    ~sts_use_global_endpoint:false
    ~resolveRegion:(fun () -> region)
    ~resolveAuth:(fun () ->
      {
        access_key_id = "AKID";
        secret_access_key = "secret";
        session_token = None;
        account_id = None;
      })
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

(* A SigV4a signature is deterministic (RFC 6979 nonces), so it can be recomputed from the request
   that was sent. *)
let check_sigv4a ~signing_name ~region_set (request : Mock.request) =
  let header name = List.assoc name request.headers in
  Alcotest.(check string) "X-Amz-Region-Set" region_set (header "X-Amz-Region-Set");
  let amz_date = header "X-Amz-Date" in
  let scope = String.sub amz_date 0 8 ^ "/" ^ signing_name ^ "/aws4_request" in
  let body = match request.body with Some (`String body) -> body | _ -> "" in
  let canonical_request, signed_headers =
    Smaws_Lib.Sign.canonical_request ~method_:request.method_ ~uri:request.uri
      ~headers:(List.remove_assoc "Authorization" request.headers)
      ~body
  in
  let digest =
    Smaws_Lib.Sign.string_to_sign ~algorithm:"AWS4-ECDSA-P256-SHA256" ~amz_date ~scope
      canonical_request
    |> Digestif.SHA256.digest_string |> Digestif.SHA256.to_raw_string
  in
  let key = Smaws_Lib.Sign.Sigv4a.private_key ~access_key_id:"AKID" ~secret_access_key:"secret" in
  let signature =
    Smaws_Lib.Sign.Sigv4a.der_signature (Mirage_crypto_ec.P256.Dsa.sign ~mask:`No ~key digest)
  in
  Alcotest.(check string)
    "Authorization"
    (Printf.sprintf "AWS4-ECDSA-P256-SHA256 Credential=AKID/%s, SignedHeaders=%s, Signature=%s"
       scope signed_headers signature)
    (header "Authorization")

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
    Alcotest.test_case "signing region from auth scheme (AwsQuery)" `Quick (fun () ->
        let request =
          last_request ~config:(config "aws-global") (fun context ->
              Smaws_Client_STS.GetCallerIdentity.request context ())
        in
        check_uri "https://sts.amazonaws.com/" request;
        Alcotest.(check string) "scope" "us-east-1/sts" (credential_scope request));
    Alcotest.test_case "SigV4a for an EventBridge global endpoint" `Quick (fun () ->
        let request =
          last_request ~config:(config "eu-west-1") (fun context ->
              Smaws_Client_EventBridge.PutEvents.request context
                (Smaws_Client_EventBridge.make_put_events_request ~endpoint_id:"abc123.456def"
                   ~entries:
                     [
                       Smaws_Client_EventBridge.make_put_events_request_entry ~detail_type:"t"
                         ~detail:"{}" ~source:"s" ();
                     ]
                   ()))
        in
        check_uri "https://abc123.456def.endpoint.events.amazonaws.com/" request;
        check_sigv4a ~signing_name:"events" ~region_set:"*" request);
    Alcotest.test_case "SigV4 for a regional EventBridge endpoint" `Quick (fun () ->
        let request =
          last_request ~config:(config "eu-west-1") (fun context ->
              Smaws_Client_EventBridge.PutEvents.request context
                (Smaws_Client_EventBridge.make_put_events_request ~entries:[] ()))
        in
        check_uri "https://events.eu-west-1.amazonaws.com/" request;
        Alcotest.(check string) "scope" "eu-west-1/events" (credential_scope request));
    Alcotest.test_case "SigV4a preferred to SigV4 (partnercentral-channel)" `Quick (fun () ->
        let request =
          last_request ~config:(config "us-east-1") (fun context ->
              Smaws_Client_PartnerCentralChannel.ListTagsForResource.request context
                (Smaws_Client_PartnerCentralChannel.make_list_tags_for_resource_request
                   ~resource_arn:"arn" ()))
        in
        check_uri "https://partnercentral-channel.global.api.aws/" request;
        (* The scheme has no signing name: the service's is used. *)
        check_sigv4a
          ~signing_name:Smaws_Client_PartnerCentralChannel.Service_metadata.service.namespace
          ~region_set:"*" request);
  ]

let () = Alcotest.run "Endpoint wiring" [ ("operations", tests) ]
