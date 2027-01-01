open Smaws_Lib
module R = Endpoints.Rules

let partition_tests =
  let check_partition region expected_name expected_suffix =
    Alcotest.test_case region `Quick (fun () ->
        let p = R.partition region |> Option.get in
        Alcotest.(check string) "name" expected_name p.name;
        Alcotest.(check string) "dnsSuffix" expected_suffix p.dns_suffix)
  in
  [
    check_partition "us-east-1" "aws" "amazonaws.com";
    check_partition "aws-global" "aws" "amazonaws.com";
    check_partition "cn-north-1" "aws-cn" "amazonaws.com.cn";
    check_partition "aws-cn-global" "aws-cn" "amazonaws.com.cn";
    check_partition "us-gov-west-1" "aws-us-gov" "amazonaws.com";
    check_partition "us-iso-east-1" "aws-iso" "c2s.ic.gov";
    check_partition "us-isob-east-1" "aws-iso-b" "sc2s.sgov.gov";
    check_partition "eu-isoe-west-1" "aws-iso-e" "cloud.adc-e.uk";
    check_partition "us-isof-south-1" "aws-iso-f" "csp.hci.ic.gov";
    check_partition "eusc-de-east-1" "aws-eusc" "amazonaws.eu";
    (* Unknown regions that match a pattern use that partition, others fall back to aws *)
    check_partition "cn-unknown-9" "aws-cn" "amazonaws.com.cn";
    check_partition "mars-east-1" "aws" "amazonaws.com";
    Alcotest.test_case "attributes" `Quick (fun () ->
        let p = R.partition "us-gov-east-1" |> Option.get in
        Alcotest.(check string) "dualStackDnsSuffix" "api.aws" p.dual_stack_dns_suffix;
        Alcotest.(check bool) "supportsFIPS" true p.supports_fips;
        Alcotest.(check bool) "supportsDualStack" true p.supports_dual_stack;
        Alcotest.(check string) "implicitGlobalRegion" "us-gov-west-1" p.implicit_global_region);
  ]

let arn_tests =
  let parse = Alcotest.test_case in
  [
    parse "resource with delimiters" `Quick (fun () ->
        let arn = R.parse_arn "arn:aws:s3:us-east-1:123456789012:bucket/key:part" |> Option.get in
        Alcotest.(check string) "partition" "aws" arn.partition;
        Alcotest.(check string) "service" "s3" arn.service;
        Alcotest.(check string) "region" "us-east-1" arn.region;
        Alcotest.(check string) "accountId" "123456789012" arn.account_id;
        Alcotest.(check (list string)) "resourceId" [ "bucket"; "key"; "part" ] arn.resource_id);
    parse "empty region and account" `Quick (fun () ->
        let arn = R.parse_arn "arn:aws:iam:::role/name" |> Option.get in
        Alcotest.(check string) "region" "" arn.region;
        Alcotest.(check (list string)) "resourceId" [ "role"; "name" ] arn.resource_id);
    parse "invalid" `Quick (fun () ->
        List.iter
          (fun s -> Alcotest.(check bool) s true (Option.is_none (R.parse_arn s)))
          [
            "arn:aws:s3";
            "arn:aws::us-east-1:1:res";
            "arn::s3:us-east-1:1:res";
            "xrn:aws:s3:r:1:res";
            "arn:aws:s3:r:1:";
            "";
          ]);
  ]

let host_label_tests =
  [
    Alcotest.test_case "isValidHostLabel" `Quick (fun () ->
        let check expected value allow =
          Alcotest.(check bool)
            (Printf.sprintf "%S %b" value allow)
            expected
            (R.is_valid_host_label value allow)
        in
        check true "abc" false;
        check true "a-b-1" false;
        check true "1abc" false;
        check false "-abc" false;
        check false "" false;
        check false "a_b" false;
        check true (String.make 63 'a') false;
        check false (String.make 64 'a') false;
        check false "a.b" false;
        check true "a.b" true;
        check false "a..b" true;
        check false "a.-b" true);
    Alcotest.test_case "isVirtualHostableS3Bucket" `Quick (fun () ->
        let check expected value allow =
          Alcotest.(check bool)
            (Printf.sprintf "%S %b" value allow)
            expected
            (R.is_virtual_hostable_s3_bucket value allow)
        in
        check true "bucket-name" false;
        check false "Bucket" false;
        check false "ab" false;
        check false "bucket.name" false;
        check true "bucket.name" true;
        check false "192.168.1.1" true);
  ]

let string_tests =
  [
    Alcotest.test_case "substring" `Quick (fun () ->
        let check expected input start stop reverse =
          Alcotest.(check (option string))
            (Printf.sprintf "%S %d %d %b" input start stop reverse)
            expected
            (R.substring input start stop reverse)
        in
        check (Some "abc") "abcdef" 0 3 false;
        check (Some "def") "abcdef" 0 3 true;
        check (Some "cd") "abcdef" 2 4 false;
        check (Some "abcdef") "abcdef" 0 6 false;
        check None "abcdef" 3 3 false;
        check None "abcdef" 0 7 false;
        check None "ab\xc3\xa9" 0 1 false);
    Alcotest.test_case "uriEncode" `Quick (fun () ->
        Alcotest.(check string) "encoded" "a%20b%2Fc%3Fd~e_f.g-h" (R.uri_encode "a b/c?d~e_f.g-h"));
    Alcotest.test_case "parseURL" `Quick (fun () ->
        let url = R.parse_url "https://example.com:8443/a/b" |> Option.get in
        Alcotest.(check string) "scheme" "https" url.scheme;
        Alcotest.(check string) "authority" "example.com:8443" url.authority;
        Alcotest.(check string) "path" "/a/b" url.path;
        Alcotest.(check string) "normalizedPath" "/a/b/" url.normalized_path;
        Alcotest.(check bool) "isIp" false url.is_ip;
        let url = R.parse_url "http://127.0.0.1" |> Option.get in
        Alcotest.(check string) "normalizedPath" "/" url.normalized_path;
        Alcotest.(check bool) "isIp" true url.is_ip;
        Alcotest.(check bool) "query" true (Option.is_none (R.parse_url "https://example.com?x=1"));
        Alcotest.(check bool) "scheme" true (Option.is_none (R.parse_url "ftp://example.com")));
  ]

(* A hand-written resolver standing in for a compiled rule set *)
let resolver (params : Endpoints.params) =
  let region = R.string_param params ~name:"Region" ~built_in:(Some "AWS::Region") in
  let fips = R.bool_param params ~name:"UseFIPS" ~built_in:(Some "AWS::UseFIPS") in
  let endpoint = R.string_param params ~name:"Endpoint" ~built_in:(Some "SDK::Endpoint") in
  let service = R.string_param params ~name:"ServiceType" ~built_in:None in
  match (endpoint, region) with
  | Some url, _ -> Ok { Endpoints.url; headers = [ ("x-custom", [ "1" ]) ]; properties = [] }
  | None, None -> Error "Missing Region"
  | None, Some region ->
      let host = Option.value service ~default:"svc" ^ if fips = Some true then "-fips" else "" in
      Ok
        {
          url = Printf.sprintf "https://%s.%s.amazonaws.com" host region;
          headers = [];
          properties =
            [
              ( "authSchemes",
                `List
                  [
                    `Assoc [ ("name", `String "sigv4a"); ("signingName", `String "ignored") ];
                    `Assoc
                      [
                        ("name", `String "sigv4");
                        ("signingName", `String "signer");
                        ("signingRegion", `String "us-east-1");
                      ];
                  ] );
            ];
        }

let descriptor endpoint_resolver : Service.descriptor =
  {
    namespace = "svc";
    endpointPrefix = "svc";
    version = "1";
    protocol = AwsJson_1_0;
    endpoint_resolver;
  }

let config ?endpoint ?(use_fips = false) region =
  Config.make ?endpoint ~use_fips ~use_dual_stack:false
    ~resolveRegion:(fun () -> region)
    ~resolveAuth:(fun () -> { access_key_id = "a"; secret_access_key = "s"; session_token = None })
    ()

let request_endpoint ?(params = []) config service =
  Service.request_endpoint ~params ~config ~service () |> Result.get_ok

let service_tests =
  [
    Alcotest.test_case "built-ins and signing" `Quick (fun () ->
        let e = request_endpoint (config ~use_fips:true "eu-west-1") (descriptor (Some resolver)) in
        Alcotest.(check string)
          "uri" "https://svc-fips.eu-west-1.amazonaws.com/" (Uri.to_string e.uri);
        Alcotest.(check (option string)) "signing name" (Some "signer") e.signing_name;
        Alcotest.(check (option string)) "signing region" (Some "us-east-1") e.signing_region);
    Alcotest.test_case "operation params" `Quick (fun () ->
        let e =
          request_endpoint
            ~params:[ ("ServiceType", String "acme") ]
            (config "eu-west-1") (descriptor (Some resolver))
        in
        Alcotest.(check string) "uri" "https://acme.eu-west-1.amazonaws.com/" (Uri.to_string e.uri));
    Alcotest.test_case "custom endpoint wins" `Quick (fun () ->
        let endpoint = { Config.uri = Some (Uri.of_string "//localhost:4566"); headers = None } in
        let e = request_endpoint (config ~endpoint "eu-west-1") (descriptor (Some resolver)) in
        Alcotest.(check string) "uri" "https://localhost:4566/" (Uri.to_string e.uri);
        Alcotest.(check (list (pair string string))) "headers" [ ("x-custom", "1") ] e.headers;
        Alcotest.(check (option string)) "signing name" None e.signing_name);
    Alcotest.test_case "no rule set" `Quick (fun () ->
        let e = request_endpoint (config "eu-west-1") (descriptor None) in
        Alcotest.(check string) "uri" "https://svc.eu-west-1.amazonaws.com/" (Uri.to_string e.uri));
    Alcotest.test_case "invalid regions" `Quick (fun () ->
        let endpoint = { Config.uri = Some (Uri.of_string "//localhost:4566"); headers = None } in
        List.iter
          (fun region ->
            List.iter
              (fun (config, service) ->
                Alcotest.(check bool)
                  (Printf.sprintf "%S" region) true
                  (Service.request_endpoint ~params:[] ~config ~service ()
                  |> Result.map ignore
                  = Error (Printf.sprintf "invalid region: %S" region)))
              [
                (config region, descriptor (Some resolver));
                (config region, descriptor None);
                (config ~endpoint region, descriptor (Some resolver));
              ])
          [ ""; "evil.example/#"; "evil.example"; "user@evil"; "us-east-1\r\nX-Injected: 1" ]);
    Alcotest.test_case "operation params cannot change the host" `Quick (fun () ->
        List.iter
          (fun value ->
            Alcotest.(check bool)
              (Printf.sprintf "%S" value) true
              (Service.request_endpoint
                 ~params:[ ("ServiceType", String value) ]
                 ~config:(config "eu-west-1") ~service:(descriptor (Some resolver)) ()
              |> Result.is_error))
          [
            "evil.example/";
            "evil.example?";
            "evil.example#";
            "evil.example\\";
            "evil.example:443";
            "user@evil";
            "a b";
            "a\r\nb";
            "a%2fb";
            "";
          ]);
  ]

let () =
  Alcotest.run "Endpoints"
    [
      ("partition", partition_tests);
      ("parseArn", arn_tests);
      ("host labels", host_label_tests);
      ("strings and urls", string_tests);
      ("Service.request_endpoint", service_tests);
    ]
