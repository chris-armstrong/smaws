(** Client TLS connections over Eio sockets, using OpenSSL. *)

exception Tls_error of string
(** The handshake or the TLS session failed, for example because the certificate was rejected. *)

type t = [ `Generic ] Eio.Net.stream_socket_ty Eio.Resource.t
(** Reading, writing, shutting down and closing are supported. Socket options are not.

    [Eio.Flow.shutdown] tells the peer that no more data will be sent, but leaves the underlying
    socket open. Losing the connection raises [End_of_file], whether or not the peer ended the TLS
    session first, so callers must use the HTTP framing to detect truncated messages. *)

val connect :
  ctx:Ssl.context ->
  host:string ->
  [> [> `Generic ] Eio.Net.stream_socket_ty ] Eio.Resource.t ->
  t * string option
(** [connect ~ctx ~host socket] performs the handshake and returns the encrypted connection with the
    negotiated ALPN protocol. If [ctx] verifies certificates, the certificate must match [host].

    @raise Tls_error if the handshake fails. *)
