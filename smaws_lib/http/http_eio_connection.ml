open Import

module Log =
  (val Logs.src_log
         (Logs.Src.create "Smaws_Lib.http.http_connection" ~doc:"Smaws_Lib Http Connection wrapper")
      : Logs.LOG)

module type S = sig
  include Connection_pool.ConnectionType

  val make_connection_info : Uri.t -> connection_info
  val connection_info_host : connection_info -> string
  val connection_info_port : connection_info -> int
  val connection_info_scheme : connection_info -> string

  exception ConnectionFailure of Http_types.http_failure

  val request :
    connection:connection ->
    body:Http_types.input_body ->
    method_:Http_types.method_ ->
    headers:Http_types.headers ->
    sw:Eio.Switch.t ->
    on_ready:(unit -> unit) ->
    string ->
    string ->
    (Response.t * Body.t, Http_types.http_failure) result
end

module M : S = struct
  let ( let* ) = Result.bind

  type connection_info = { host : string; port : int; scheme : string }

  let default_timeout = 5.0

  exception ConnectionFailure of Http_types.http_failure

  type connection = {
    http_client : (module Protocol_intf.HttpClientImpl);
    last_error : Http_types.http_failure option ref;
  }

  let make_connection_info uri =
    let invalid () = raise (ConnectionFailure (Http_types.InvalidUri uri)) in
    let host =
      match Uri.host uri with
      | Some host when host <> "" -> String.lowercase_ascii host
      | _ -> invalid ()
    in
    let scheme = Uri.scheme uri |> Option.value ~default:"https" |> String.lowercase_ascii in
    let default_port = match scheme with "https" -> 443 | "http" -> 80 | _ -> invalid () in
    let port = Uri.port uri |> Option.value ~default:default_port in
    (* getaddrinfo may wrap a larger number round to another port *)
    if port < 1 || port > 65535 then invalid ();
    { host; port; scheme }

  (* This is the connection pool's key. The scheme keeps an https request from reusing a plaintext
     connection to the same host and port. *)
  let connection_info_to_string { host; port; scheme } =
    Printf.sprintf "%s://%s:%d" scheme host port

  let connection_info_host ci = ci.host
  let connection_info_port ci = ci.port
  let connection_info_scheme ci = ci.scheme

  let shutdown connection =
    let module ProtocolImpl = (val connection.http_client : Protocol_intf.HttpClientImpl) in
    ProtocolImpl.shutdown ()

  let is_valid connection = Option.is_none !(connection.last_error)

  (* When a lookup fails, eio < 1.4 returns [] and eio >= 1.4 raises [Address_lookup_failed]. That
     constructor can't be named here while both are supported, so catch any I/O error instead. *)
  let lookup_addresses ~host ~service net =
    try Eio.Net.getaddrinfo_stream ~service net host
    with Eio.Exn.Io _ as ex ->
      Log.err (fun m -> m "Unable to resolve %S: %a" host Eio.Exn.pp ex);
      raise (ConnectionFailure NameLookupFailure)

  let connect_within_timeout ?(timeout = Eio.Time.Timeout.none) ~host ~service sw t =
    let open Eio in
    match
      let rec aux = function
        | [] -> raise (ConnectionFailure NameLookupFailure)
        | addr :: addrs -> (
            try Time.Timeout.run_exn timeout (fun () -> Net.connect ~sw t addr) with
            | (Time.Timeout | Eio.Exn.Io _) when addrs <> [] -> aux addrs
            | Time.Timeout -> raise @@ Net.err (Net.Connection_failure Timeout))
      in
      lookup_addresses ~host ~service t
      |> List.filter_map (function `Tcp _ as x -> Some x | `Unix _ -> None)
      |> aux
    with
    | conn -> conn
    | exception (Eio.Exn.Io _ as ex) ->
        let ex = Eio.Exn.add_context ex "connecting to %S:%s" host service in
        raise (ConnectionFailure (HttpException ex))

  let connect_tls ~host socket =
    let ctx = Ssl_helpers.create_ssl_context () in
    let ssl_socket, alpn =
      try Tls_socket.connect ~ctx ~host socket
      with Tls_socket.Tls_error _ as ex -> raise (ConnectionFailure (HttpException ex))
    in
    Log.debug (fun m ->
        m "Established SSL Connection with protocol %s" (alpn |> Option.value ~default:"<none>"));
    match alpn with
    | Some "http/1.1" -> ssl_socket
    | _ -> raise (ConnectionFailure NoSupportedProtocol)

  let connect ~info:({ host; port; scheme } as info) ~sw env =
    let network = Eio.Stdenv.net env in
    let mono_clock = Eio.Stdenv.mono_clock env in
    Log.debug (fun m -> m "Creating new connection to %s" (connection_info_to_string info));
    let socket =
      connect_within_timeout
        ~timeout:(Eio.Time.Timeout.seconds mono_clock default_timeout)
        ~host ~service:(Int.to_string port) sw network
    in
    let client =
      match scheme with
      | "http" -> Http_eio_http1_1_protocol_impl.make_http_1_1_client ~sw ~scheme socket
      | _ ->
          Http_eio_http1_1_protocol_impl.make_http_1_1_client ~sw ~scheme (connect_tls ~host socket)
    in
    { http_client = client; last_error = ref None }

  let request ~connection ~body ~method_ ~headers ~sw ~on_ready host path =
    let body_reader_promise, body_reader_resolver =
      Eio.Promise.create ~label:"HTTP Response Body Read" ()
    in
    let module ProtocolImpl = (val connection.http_client : Protocol_intf.HttpClientImpl) in
    match ProtocolImpl.request ~body ~method_ ~headers host path with
    | Ok (response, body_reader) ->
        let body = Body.{ reader = body_reader; resolver = body_reader_resolver } in
        (* Return connection to the pool once the body is read *)
        Eio.Fiber.fork ~sw (fun () ->
            Eio.Promise.await body_reader_promise;
            Logs.debug (fun m -> m "[%d] Response body consumed" response.status);
            on_ready ());
        Ok (response, body)
    | Error http_failure ->
        connection.last_error := Some http_failure;
        Error http_failure
end
