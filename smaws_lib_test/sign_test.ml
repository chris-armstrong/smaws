open Smaws_Lib

(* Vectors from the AWS SigV4 test suite as shipped with aws-c-auth
   (https://github.com/awslabs/aws-c-auth/tree/main/tests/aws-signing-test-suite/v4): service
   "service", region us-east-1, 2015-08-30T12:36:00Z, the AKIDEXAMPLE credentials. Vectors whose
   request line holds raw spaces or UTF-8 in the path are left out: a [Uri.t] always carries an
   encoded path, so they are covered by the double-encoding cases below instead. *)

let now = 1440938160.
let access_key_id = "AKIDEXAMPLE"
let secret_access_key = "wJalrXUtnFEMI/K7MDENG+bPxRfiCYEXAMPLEKEY"

let config ?session_token () =
  Config.make
    ~resolveRegion:(fun () -> "us-east-1")
    ~resolveAuth:(fun () : Auth.t ->
      { access_key_id; secret_access_key; session_token; account_id = None })
    ()

let service =
  Service.
    {
      namespace = "service";
      endpointPrefix = "example";
      version = "2015-08-30";
      protocol = AwsJson_1_0;
      endpoint_resolver = None;
      query_compatible = false;
    }

let signature headers =
  let authorization = List.assoc "Authorization" headers in
  let marker = "Signature=" in
  let index = Str.search_forward (Str.regexp_string marker) authorization 0 in
  String.sub authorization
    (index + String.length marker)
    (String.length authorization - index - String.length marker)

let vector ?session_token ?(method_ = `GET) ?(headers = []) ?(body = "") ~path ~query name expected
    =
  Alcotest.test_case name `Quick (fun () ->
      let uri = Uri.make ~scheme:"https" ~host:"example.amazonaws.com" ~path ~query () in
      let signed =
        Sign.sign_request_v4 ~now ~config:(config ?session_token ()) ~service ~uri ~method_ ~headers
          ~body ()
      in
      Alcotest.(check string) "signature" expected (signature signed))

let vectors =
  [
    vector "get-vanilla" ~path:"/" ~query:[]
      "5fa00fa31553b73ebf1942676e86291e8372ff2a2260956d9b8aae1d763fbf31";
    vector "get-vanilla-query-order-key-case" ~path:"/"
      ~query:[ ("Param2", [ "value2" ]); ("Param1", [ "value1" ]) ]
      "b97d918cfa904a5beff61c982a1b6f458b799221646efd99d3219ec94cdf2500";
    vector "get-vanilla-query-order-encoded" ~path:"/"
      ~query:[ ("Param-3", [ "Value3" ]); ("Param", [ "Value2" ]); ("\xe1\x88\xb4", [ "Value1" ]) ]
      "371d3713e185cc334048618a97f809c9ffe339c62934c032af5a0e595648fcac";
    (let unreserved = "-._~0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz" in
     vector "get-vanilla-query-unreserved" ~path:"/"
       ~query:[ (unreserved, [ unreserved ]) ]
       "9c3e54bfcdf0b19771a7f523ee5669cdf59bc7cc0884027167c21bb143a40197");
    vector "get-vanilla-utf8-query" ~path:"/"
      ~query:[ ("\xe1\x88\xb4", [ "bar" ]) ]
      "2cdec8eed098649ff3a119c94853b13c643bcf08f8b0a1d91e12c9027818dd04";
    vector "get-header-value-trim" ~path:"/" ~query:[]
      ~headers:[ ("My-Header1", " value1"); ("My-Header2", " \"a   b   c\"") ]
      "acc3ed3afb60bb290fc8d2dd0098b9911fcaa05412b367055dee359757a9c736";
    vector "get-vanilla-with-session-token" ~path:"/" ~query:[]
      ~session_token:"6e86291e8372ff2a2260956d9b8aae1d763fbf315fa00fa31553b73ebf194267"
      "07ec1639c89043aa0e3e2de82b96708f198cceab042d4a97044c66dd9f74e7f8";
    vector "post-vanilla-query" ~method_:`POST ~path:"/"
      ~query:[ ("Param1", [ "value1" ]) ]
      "28038455d6de14eafc1f9222cf5aa6f1a96197d7deb8263271d420d138af7f11";
    vector "post-x-www-form-urlencoded" ~method_:`POST ~path:"/" ~query:[]
      ~headers:
        [
          ("Content-Type", "application/x-www-form-urlencoded");
          ("Content-Length", "13");
          ( "X-Amz-Content-Sha256",
            "9095672bbd1f56dfc5b65f3e153adc8731a4a654192329106275f4c7b24d0b6e" );
        ]
      ~body:"Param1=value1" "d3875051da38690788ef43de4db0d8f280229d82040bfac253562e56c3f20e0b";
  ]

let canonical_uri path expected =
  Alcotest.test_case path `Quick (fun () ->
      let uri = Uri.make ~scheme:"https" ~host:"example.amazonaws.com" ~path () in
      Alcotest.(check string) "canonical uri" expected (Sign.canonical_uri uri))

(* Non-S3 services sign the encoded wire path encoded once more (as botocore does), after
   removing dot segments and empty segments. *)
let canonical_uris =
  [
    canonical_uri "" "/";
    canonical_uri "/" "/";
    canonical_uri "/foo" "/foo";
    canonical_uri "/foo/" "/foo/";
    canonical_uri "/example space/" "/example%2520space/";
    canonical_uri "/\xe1\x88\xb4" "/%25E1%2588%25B4";
    canonical_uri "/a/./b/../c" "/a/c";
    canonical_uri "//a//b/" "/a/b/";
    canonical_uri "/2015-03-31/functions/my-function:1/invocations"
      "/2015-03-31/functions/my-function%3A1/invocations";
  ]

let canonical_query query expected =
  Alcotest.test_case expected `Quick (fun () ->
      let uri = Uri.make ~scheme:"https" ~host:"example.amazonaws.com" ~path:"/" ~query () in
      Alcotest.(check string) "canonical query" expected (Sign.canonical_query uri))

let canonical_queries =
  [
    canonical_query [ ("b", [ "2" ]); ("a", [ "2"; "1" ]) ] "a=1&a=2&b=2";
    canonical_query [ ("key", []) ] "key=";
    canonical_query [ ("sp ace", [ "a+b=c/d" ]) ] "sp%20ace=a%2Bb%3Dc%2Fd";
  ]

let ipv6_and_resign =
  [
    Alcotest.test_case "IPv6 host bracketed" `Quick (fun () ->
        let uri = Uri.of_string "https://[::1]:8443/" in
        let signed =
          Sign.sign_request_v4 ~now ~config:(config ()) ~service ~uri ~method_:`GET ~headers:[]
            ~body:"" ()
        in
        Alcotest.(check (option string)) "Host" (Some "[::1]:8443") (List.assoc_opt "Host" signed));
    Alcotest.test_case "strips prior Authorization before signing" `Quick (fun () ->
        let uri = Uri.make ~scheme:"https" ~host:"example.amazonaws.com" ~path:"/" () in
        let signed =
          Sign.sign_request_v4 ~now ~config:(config ()) ~service ~uri ~method_:`GET
            ~headers:[ ("Authorization", "old"); ("X-Amz-Date", "old") ]
            ~body:"" ()
        in
        Alcotest.(check string)
          "matches vanilla vector"
          "5fa00fa31553b73ebf1942676e86291e8372ff2a2260956d9b8aae1d763fbf31" (signature signed));
  ]

let () =
  Alcotest.run "SigV4"
    [
      ("test suite vectors", vectors);
      ("canonical uri", canonical_uris);
      ("canonical query", canonical_queries);
      ("IPv6 host and re-signing", ipv6_and_resign);
    ]
