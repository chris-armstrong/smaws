let () = Ssl.init ()
let host = "smaws.test"

let client_context ~trusted =
  let ctx = Ssl.create_context Ssl.TLSv1_2 Ssl.Client_context in
  Ssl.set_max_protocol_version ctx Ssl.TLSv1_3;
  Ssl.set_context_alpn_protos ctx [ "http/1.1" ];
  Ssl.set_verify ctx [ Ssl.Verify_peer ] None;
  if trusted then Ssl.load_verify_locations ctx "test_cert.pem" "";
  ctx

let server_context version =
  let ctx = Ssl.create_context Ssl.TLSv1_2 Ssl.Server_context in
  Ssl.set_min_protocol_version ctx version;
  Ssl.set_max_protocol_version ctx version;
  Ssl.use_certificate ctx "test_cert.pem" "test_key.pem";
  Ssl.set_context_alpn_select_callback ctx (fun protocols ->
      List.find_opt (String.equal "http/1.1") protocols);
  ctx

(* Runs [server] on a blocking socket in its own thread, and [client] on the other end. The timeout
   turns a hang into a failure. *)
let with_peer ~server ~client =
  Eio_main.run @@ fun env ->
  Eio.Time.with_timeout_exn env#clock 20.0 @@ fun () ->
  Eio.Switch.run @@ fun sw ->
  let client_fd, server_fd = Unix.socketpair ~cloexec:true PF_UNIX SOCK_STREAM 0 in
  let result, set_result = Eio.Promise.create () in
  let run () =
    let outcome = try Ok (server server_fd) with ex -> Error ex in
    Unix.close server_fd;
    Eio.Promise.resolve set_result outcome
  in
  let (_ : Thread.t) = Thread.create run () in
  client (Eio_unix.Net.import_socket_stream ~sw ~close_unix:true client_fd);
  Eio.Promise.await result

let accept ?(version = Ssl.TLSv1_3) fd =
  let ssl = Ssl.embed_socket fd (server_context version) in
  Ssl.accept ssl;
  ssl

let connect ?(trusted = true) ?(host = host) socket =
  Tls_socket.connect ~ctx:(client_context ~trusted) ~host socket

let check_server = function
  | Ok () -> ()
  | Error ex -> Alcotest.failf "server failed: %s" (Printexc.to_string ex)

let expect_tls_error reason f =
  match f () with
  | _ -> Alcotest.fail "expected the handshake to fail"
  | exception Tls_socket.Tls_error actual -> Alcotest.(check string) "reason" reason actual

let read_eof flow =
  match Eio.Flow.single_read flow (Cstruct.create 16) with
  | n -> Alcotest.failf "expected the end of the data, read %d bytes" n
  | exception End_of_file -> ()

let output ssl s = Ssl.output_string ssl s

let input ssl length =
  let buf = Bytes.create length in
  let rec go off = if off < length then go (off + Ssl.read ssl buf off (length - off)) in
  go 0;
  Bytes.to_string buf

(* Much larger than the socket buffers. The server waits before reading and again before replying,
   so the client has to retry both its writes and its reads. *)
let test_large_transfer version () =
  let data = String.init 4_000_000 (fun i -> Char.chr (i * 7 mod 251)) in
  let server fd =
    let ssl = accept ~version fd in
    Thread.delay 0.1;
    let received = input ssl (String.length data) in
    Thread.delay 0.1;
    output ssl received;
    ignore (Ssl.close_notify ssl : bool)
  in
  let client socket =
    let flow, alpn = connect socket in
    Alcotest.(check (option string)) "ALPN" (Some "http/1.1") alpn;
    Eio.Flow.copy_string data flow;
    let echoed = Eio.Flow.read_all flow in
    Alcotest.(check bool) "same data" true (String.equal data echoed)
  in
  check_server (with_peer ~server ~client)

(* As httpun-eio does: a read is already waiting when the writes start *)
let test_simultaneous_read_and_write () =
  let data = String.make 2_000_000 'x' in
  let server fd =
    let ssl = accept fd in
    Thread.delay 0.1;
    let received = input ssl (String.length data) in
    output ssl received;
    ignore (Ssl.close_notify ssl : bool)
  in
  let client socket =
    let flow, _ = connect socket in
    let echoed = ref "" in
    Eio.Fiber.both
      (fun () -> echoed := Eio.Flow.read_all flow)
      (fun () -> Eio.Flow.copy_string data flow);
    Alcotest.(check bool) "same data" true (String.equal data !echoed)
  in
  check_server (with_peer ~server ~client)

let reject ?trusted ?host () =
  let client socket =
    expect_tls_error "certificate verify failed" (fun () -> connect ?trusted ?host socket)
  in
  match with_peer ~server:(fun fd -> ignore (accept fd : Ssl.socket)) ~client with
  | Ok () | Error _ -> ()

let test_closed_during_handshake () =
  let client socket =
    expect_tls_error "connection closed during the handshake" (fun () -> connect socket)
  in
  check_server (with_peer ~server:ignore ~client)

let test_not_tls () =
  let server fd = ignore (Unix.write_substring fd "HTTP/1.1 400 Bad Request\r\n\r\n" 0 28 : int) in
  let client socket =
    match connect socket with
    | _ -> Alcotest.fail "expected the handshake to fail"
    | exception Tls_socket.Tls_error _ -> ()
  in
  check_server (with_peer ~server ~client)

let test_peer_closes ~notify () =
  let server fd =
    let ssl = accept fd in
    output ssl "bye";
    if notify then ignore (Ssl.close_notify ssl : bool)
  in
  let client socket =
    let flow, _ = connect socket in
    let buf = Cstruct.create 3 in
    Eio.Flow.read_exact flow buf;
    Alcotest.(check string) "data" "bye" (Cstruct.to_string buf);
    read_eof flow;
    read_eof flow;
    Eio.Flow.shutdown flow `Send;
    Eio.Flow.close flow
  in
  check_server (with_peer ~server ~client)

(* After ending its side, the client can still receive the rest of the response *)
let test_client_shutdown () =
  let server fd =
    let ssl = accept fd in
    Alcotest.(check string) "request" "hi" (input ssl 2);
    (match Ssl.read ssl (Bytes.create 1) 0 1 with
    | _ -> failwith "expected the client to end the session"
    | exception Ssl.Read_error Error_zero_return -> ());
    output ssl "late";
    ignore (Ssl.close_notify ssl : bool)
  in
  let client socket =
    let flow, _ = connect socket in
    Eio.Flow.copy_string "hi" flow;
    Eio.Flow.shutdown flow `Send;
    Eio.Flow.shutdown flow `Send;
    Alcotest.(check string) "response" "late" (Eio.Flow.read_all flow)
  in
  check_server (with_peer ~server ~client)

let test_cancelled_read () =
  let stop, set_stop = Eio.Promise.create () in
  let server fd =
    let ssl = accept fd in
    Alcotest.(check string) "request" "x" (input ssl 1);
    output ssl "y"
  in
  let client socket =
    let flow, _ = connect socket in
    Eio.Fiber.both
      (fun () -> Eio.Fiber.first (fun () -> read_eof flow) (fun () -> Eio.Promise.await stop))
      (fun () ->
        Eio.Fiber.yield ();
        Eio.Promise.resolve set_stop ());
    Eio.Flow.copy_string "x" flow;
    let buf = Cstruct.create 1 in
    Eio.Flow.read_exact flow buf;
    Alcotest.(check string) "response" "y" (Cstruct.to_string buf)
  in
  check_server (with_peer ~server ~client)

let () =
  let case name f = Alcotest.test_case name `Quick f in
  Alcotest.run "TLS socket"
    [
      ( "transfer",
        [
          case "large, TLS 1.2" (test_large_transfer Ssl.TLSv1_2);
          case "large, TLS 1.3" (test_large_transfer Ssl.TLSv1_3);
          case "simultaneous read and write" test_simultaneous_read_and_write;
          case "usable after a cancelled read" test_cancelled_read;
        ] );
      ( "handshake",
        [
          case "untrusted certificate" (reject ~trusted:false);
          case "wrong host" (reject ~host:"other.test");
          case "peer closes" test_closed_during_handshake;
          case "peer isn't using TLS" test_not_tls;
        ] );
      ( "shutdown",
        [
          case "peer ends the session" (test_peer_closes ~notify:true);
          case "peer drops the connection" (test_peer_closes ~notify:false);
          case "client ends the session" test_client_shutdown;
        ] );
    ]
