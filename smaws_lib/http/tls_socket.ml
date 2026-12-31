exception Tls_error of string

let () =
  Printexc.register_printer (function
    | Tls_error reason -> Some ("TLS error: " ^ reason)
    | _ -> None)

type t = [ `Generic ] Eio.Net.stream_socket_ty Eio.Resource.t

type connection = {
  fd : Eio_unix.Fd.t;
  ssl : Ssl.socket;
  close_socket : unit -> unit;
  mutable failure : exn option;  (** Once set, OpenSSL must not be called again. *)
  mutable write_closed : bool;
}

(* SSL_R_UNEXPECTED_EOF_WHILE_READING: the peer closed the socket without ending the session *)
let unexpected_eof = 294

let fail t (error : Ssl.ssl_error) =
  let exn =
    match error with
    | Error_syscall -> End_of_file
    | _ -> (
        match Ssl.Error.get_error () with
        | { reason_code; _ } when reason_code = unexpected_eof -> End_of_file
        | { reason; _ } -> Tls_error (Option.value reason ~default:"unknown OpenSSL error"))
  in
  t.failure <- Some exn;
  raise exn

(* OpenSSL may need to read in order to write, and the reverse, so [f] is repeated until the socket
   is ready for whichever it asked for. Holding [fd] prevents its number being reused meanwhile. *)
let rec run t f =
  Option.iter raise t.failure;
  let wait_for await = Eio_unix.Fd.use_exn "tls_wait" t.fd await in
  match Eio_unix.Fd.use_exn "tls" t.fd (fun _ -> f t.ssl) with
  | result -> result
  | exception (Ssl.Connection_error error | Ssl.Read_error error | Ssl.Write_error error) -> (
      match error with
      | Error_want_read ->
          wait_for Eio_unix.await_readable;
          run t f
      | Error_want_write ->
          wait_for Eio_unix.await_writable;
          run t f
      | Error_zero_return -> raise End_of_file
      | error -> fail t error)

module Flow = struct
  type t = connection

  let read_methods = []

  let single_read t (buf : Cstruct.t) =
    run t (fun ssl -> Ssl.read_into_bigarray ssl buf.buffer buf.off buf.len)

  let single_write t bufs =
    match List.find_opt (fun buf -> Cstruct.length buf > 0) bufs with
    | None -> 0
    | Some buf -> run t (fun ssl -> Ssl.write_bigarray ssl buf.buffer buf.off buf.len)

  let copy t ~src = Eio.Flow.Pi.simple_copy ~single_write t ~src

  let shutdown t = function
    | `Receive -> ()
    | `Send | `All ->
        if not t.write_closed then (
          let () = t.write_closed <- true in
          (* [false] only means that the peer hasn't ended its side yet *)
          try ignore (run t Ssl.close_notify : bool) with End_of_file | Tls_error _ -> ())
end

(* Built from flow operations because [Eio.Net.Pi.stream_socket] needs different functions before
   and after eio 1.4. *)
let handler =
  Eio.Resource.handler
    (H (Eio.Resource.Close, fun t -> t.close_socket ())
    :: Eio.Resource.bindings (Eio.Flow.Pi.two_way (module Flow)))

let connect ~ctx ~host socket =
  let fd =
    match Eio_unix.Resource.fd_opt socket with
    | Some fd -> fd
    | None -> invalid_arg "Tls_socket.connect: not an operating system socket"
  in
  let ssl =
    Eio_unix.Fd.use_exn "tls_create" fd (fun fd ->
        Unix.set_nonblock fd;
        Ssl.embed_socket fd ctx)
  in
  Ssl.set_client_SNI_hostname ssl host;
  Ssl.set_hostflags ssl [ Ssl.No_partial_wildcards ];
  Ssl.set_host ssl host;
  let close_socket () = Eio.Resource.close socket in
  let t = { fd; ssl; close_socket; failure = None; write_closed = false } in
  (try run t Ssl.connect
   with End_of_file -> raise (Tls_error "connection closed during the handshake"));
  (Eio.Resource.T (t, handler), Ssl.get_negotiated_alpn_protocol ssl)
