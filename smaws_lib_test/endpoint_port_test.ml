module Http = Smaws_Lib.Http
module Client = Http.Http_Client_Eio

(* The client trusts OpenSSL's default certificates, which these variables replace. Nix's OpenSSL
   prefers the second. *)
let () =
  Unix.putenv "SSL_CERT_FILE" "localhost_cert.pem";
  Unix.putenv "NIX_SSL_CERT_FILE" "localhost_cert.pem";
  Ssl.init ()

let server_context () =
  let ctx = Ssl.create_context Ssl.TLSv1_2 Ssl.Server_context in
  Ssl.use_certificate ctx "localhost_cert.pem" "localhost_key.pem";
  Ssl.set_context_alpn_select_callback ctx (List.find_opt (String.equal "http/1.1"));
  ctx

let response = "HTTP/1.1 200 OK\r\nContent-Length: 0\r\n\r\n"

(* Answers every request on a connection, which may be plaintext or TLS, and reports which it was *)
let serve ~on_request fd =
  let buf = Bytes.create 4096 in
  if Unix.recv fd buf 0 1 [ MSG_PEEK ] = 1 then (
    let is_tls = Bytes.get buf 0 = '\x16' in
    let read, write =
      if is_tls then (
        let ssl = Ssl.embed_socket fd (server_context ()) in
        Ssl.accept ssl;
        (Ssl.read ssl, Ssl.output_string ssl))
      else (Unix.read fd, fun s -> ignore (Unix.write_substring fd s 0 (String.length s) : int))
    in
    let rec loop received =
      if String.ends_with ~suffix:"\r\n\r\n" received then (
        on_request (if is_tls then "https" else "http");
        write response;
        loop "")
      else (
        match read buf 0 (Bytes.length buf) with
        | 0 -> ()
        | n -> loop (received ^ Bytes.sub_string buf 0 n))
    in
    loop "")

(* Runs [f] with the port of a server on localhost, and returns the schemes of the requests that the
   server received. The timeout turns a hang into a failure. *)
let with_server f =
  let listener = Unix.socket ~cloexec:true PF_INET SOCK_STREAM 0 in
  Unix.bind listener (ADDR_INET (Unix.inet_addr_loopback, 0));
  Unix.listen listener 5;
  let port =
    match Unix.getsockname listener with ADDR_INET (_, port) -> port | ADDR_UNIX _ -> assert false
  in
  let requests = Atomic.make [] in
  let on_request scheme = Atomic.set requests (scheme :: Atomic.get requests) in
  let handle fd = try serve ~on_request fd with Ssl.Accept_error _ | Ssl.Read_error _ -> () in
  let rec accept () =
    let fd, _ = Unix.accept ~cloexec:true listener in
    ignore (Thread.create handle fd : Thread.t);
    accept ()
  in
  ignore (Thread.create accept () : Thread.t);
  ( Eio_main.run @@ fun env ->
    Eio.Time.with_timeout_exn env#clock 20.0 @@ fun () ->
    try
      Eio.Switch.run @@ fun sw ->
      f (Client.make_eio_client ~sw env) port;
      (* Idle pooled connections would keep the switch open *)
      Eio.Switch.fail sw Exit
    with Exit -> () );
  List.rev (Atomic.get requests)

let get http uri = Client.request ~method_:`GET ~uri:(Uri.of_string uri) http

let expect_ok http uri =
  match get http uri with
  | Ok (response, body) ->
      Alcotest.(check int) uri 200 (Client.Response.status response);
      ignore (Client.Body.to_string body : string option)
  | Error e -> Alcotest.failf "%s: %a" uri Http.pp_http_failure e

let test_scheme scheme () =
  let requests =
    with_server (fun http port -> expect_ok http (Printf.sprintf "%s://localhost:%d/" scheme port))
  in
  Alcotest.(check (list string)) "requests" [ scheme ] requests

(* A pooled plaintext connection must not carry a later https request *)
let test_schemes_not_mixed () =
  let requests =
    with_server (fun http port ->
        expect_ok http (Printf.sprintf "http://localhost:%d/" port);
        expect_ok http (Printf.sprintf "https://localhost:%d/" port))
  in
  Alcotest.(check (list string)) "requests" [ "http"; "https" ] requests

(* The certificate is for localhost only *)
let test_certificate_checked () =
  let requests =
    with_server (fun http port ->
        match get http (Printf.sprintf "https://127.0.0.1:%d/" port) with
        | Error (Http.HttpException _) -> ()
        | Error e -> Alcotest.failf "unexpected failure: %a" Http.pp_http_failure e
        | Ok _ -> Alcotest.fail "expected the certificate to be rejected")
  in
  Alcotest.(check (list string)) "requests" [] requests

(* A bound socket that isn't listening refuses connections, and keeps its port from being reused *)
let test_refused scheme () =
  let socket = Unix.socket ~cloexec:true PF_INET SOCK_STREAM 0 in
  Fun.protect ~finally:(fun () -> Unix.close socket) @@ fun () ->
  Unix.bind socket (ADDR_INET (Unix.inet_addr_loopback, 0));
  let port =
    match Unix.getsockname socket with ADDR_INET (_, port) -> port | ADDR_UNIX _ -> assert false
  in
  Eio_main.run @@ fun env ->
  Eio.Time.with_timeout_exn env#clock 20.0 @@ fun () ->
  Eio.Switch.run @@ fun sw ->
  let http = Client.make_eio_client ~sw env in
  let expect_refused () =
    match get http (Printf.sprintf "%s://127.0.0.1:%d/" scheme port) with
    | Error (Http.HttpException (Eio.Io (Eio.Net.E (Connection_failure (Refused _)), _))) -> ()
    | Error e -> Alcotest.failf "unexpected failure: %a" Http.pp_http_failure e
    | Ok _ -> Alcotest.fail "expected the connection to be refused"
  in
  (* The client stays usable after a failure *)
  expect_refused ();
  expect_refused ()

let test_invalid uri () =
  Eio_main.run @@ fun env ->
  Eio.Switch.run @@ fun sw ->
  match get (Client.make_eio_client ~sw env) uri with
  | Error (Http.InvalidUri _) -> ()
  | Error e -> Alcotest.failf "unexpected failure: %a" Http.pp_http_failure e
  | Ok _ -> Alcotest.fail "expected the URI to be rejected"

let () =
  let case name f = Alcotest.test_case name `Quick f in
  Alcotest.run "endpoint port"
    [
      ( "connection",
        [
          case "http" (test_scheme "http");
          case "https" (test_scheme "https");
          case "http then https on one port" test_schemes_not_mixed;
          case "https certificate is checked" test_certificate_checked;
          case "http refused" (test_refused "http");
          case "https refused" (test_refused "https");
        ] );
      ( "invalid",
        List.map
          (fun uri -> case uri (test_invalid uri))
          [ "ftp://localhost/"; "https:///"; "https://localhost:0/"; "https://localhost:65979/" ] );
    ]
