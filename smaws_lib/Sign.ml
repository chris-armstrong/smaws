module SHA256 = Digestif.SHA256

module Log =
  (val Logs.src_log (Logs.Src.create "Smaws_Lib.Sign" ~doc:"AWS Signing Algorithm") : Logs.LOG)

let is_unreserved = function
  | 'A' .. 'Z' | 'a' .. 'z' | '0' .. '9' | '-' | '_' | '.' | '~' -> true
  | _ -> false

(* SigV4 requires RFC 3986 encoding of everything but the unreserved set, with upper-case hex
   digits; [Uri.pct_encode] leaves sub-delimiters such as '=' or '+' alone. *)
let uri_encode s =
  let buf = Buffer.create (String.length s) in
  String.iter
    (fun c ->
      if is_unreserved c then Buffer.add_char buf c
      else Buffer.add_string buf (Printf.sprintf "%%%02X" (Char.code c)))
    s;
  Buffer.contents buf

(* [Uri.path] is the percent-encoded wire path. Non-S3 services expect it to be normalized and
   then encoded a second time, as botocore and the other AWS SDKs do. *)
let canonical_uri uri =
  let segments = Uri.path uri |> String.split_on_char '/' in
  let normalized =
    List.fold_left
      (fun acc segment ->
        match segment with
        | "" | "." -> acc
        | ".." -> ( match acc with [] -> [] | _ :: rest -> rest)
        | segment -> segment :: acc)
      [] segments
    |> List.rev
  in
  let trailing_slash = match List.rev segments with "" :: _ :: _ -> true | _ -> false in
  match normalized with
  | [] -> "/"
  | _ ->
      "/" ^ String.concat "/" (List.map uri_encode normalized) ^ if trailing_slash then "/" else ""

let canonical_query uri =
  Uri.query uri
  |> List.concat_map (fun (key, values) ->
      let key = uri_encode key in
      match values with
      | [] -> [ (key, "") ]
      | values -> List.map (fun value -> (key, uri_encode value)) values)
  |> List.sort compare
  |> List.map (fun (key, value) -> key ^ "=" ^ value)
  |> String.concat "&"

let collapse_spaces value =
  String.split_on_char ' ' value |> List.filter (fun s -> s <> "") |> String.concat " "

(* Header names are case-insensitive: repeated headers are merged into a comma-separated list,
   in the order they were given. *)
let canonical_headers headers =
  let headers =
    List.map (fun (key, value) -> (String.lowercase_ascii key, collapse_spaces value)) headers
  in
  let names = List.map fst headers |> List.sort_uniq String.compare in
  List.map
    (fun name ->
      let values = List.filter_map (fun (k, v) -> if k = name then Some v else None) headers in
      (name, String.concat "," values))
    names

let host_header uri =
  let host = Option.get (Uri.host uri) in
  let host = if String.contains host ':' then "[" ^ host ^ "]" else host in
  match (Uri.scheme uri, Uri.port uri) with
  | Some "https", Some 443 | Some "http", Some 80 | _, None -> host
  | _, Some port -> host ^ ":" ^ string_of_int port

let hex_sha256 s = SHA256.digest_string s |> SHA256.to_hex |> String.lowercase_ascii

(** The canonical request of a request with [headers], which must include the [Host] and signing
    headers, together with its signed headers list. *)
let canonical_request ~(method_ : Http.method_) ~uri ~headers ~body =
  let canonicalHeaders = canonical_headers headers in
  let signedHeaders = canonicalHeaders |> List.map fst |> String.concat ";" in
  let canonicalRequest =
    String.concat "\n"
      [
        Http.string_of_method method_ |> String.uppercase_ascii;
        canonical_uri uri;
        canonical_query uri;
        String.concat "" (List.map (fun (key, value) -> key ^ ":" ^ value ^ "\n") canonicalHeaders);
        signedHeaders;
        hex_sha256 body;
      ]
  in
  Log.debug (fun m -> m "signed_request: signed_headers=%s" signedHeaders);
  (canonicalRequest, signedHeaders)

let string_to_sign ~algorithm ~amz_date ~scope canonical_request =
  String.concat "\n" [ algorithm; amz_date; scope; hex_sha256 canonical_request ]

(* [headers] extended with the headers both signature versions sign, plus [extra]. *)
let signing_headers ~amz_date ~uri ~(credentials : Auth.t) ~extra headers =
  let strip_auth_headers headers =
    List.filter
      (fun (k, _) ->
        let k = String.lowercase_ascii k in
        not
          (String.equal k "authorization" || String.equal k "x-amz-date"
          || String.equal k "x-amz-security-token"))
      headers
  in
  List.concat
    [
      [ ("X-Amz-Date", amz_date); ("Host", host_header uri) ];
      extra;
      credentials.session_token
      |> Option.map (fun token -> [ ("X-Amz-Security-Token", token) ])
      |> Option.value ~default:[];
      strip_auth_headers headers;
    ]

let authorization ~algorithm ~(credentials : Auth.t) ~scope ~signed_headers ~signature =
  Log.debug (fun s ->
      s "signed_request: access_key_id='%s' secret_access_key='<suppressed>' session_token='%s'"
        credentials.access_key_id
        (if Option.is_some credentials.session_token then "<suppressed>" else "<none>"));
  ( "Authorization",
    Printf.sprintf "%s Credential=%s/%s, SignedHeaders=%s, Signature=%s" algorithm
      credentials.access_key_id scope signed_headers signature )

(** Signs a request with AWS Signature Version 4, returning [headers] extended with the
    [Authorization], [X-Amz-Date], [Host] and (when there is a session token) [X-Amz-Security-Token]
    headers.

    [signing_name] and [signing_region] override the service's signing name and the configured
    region, as endpoint resolution can require; [credentials] replaces the credentials [config]
    resolves. [now] (seconds since the epoch) defaults to the current time. *)
let sign_request_v4 ?signing_name ?signing_region ?now ?credentials ~(config : Config.t)
    ~(service : Service.descriptor) ~(uri : Uri.t) ~(method_ : Http.method_)
    ~(headers : (string * string) list) ~(body : string) () =
  let region =
    match signing_region with Some region -> region | None -> Config.(config.resolveRegion ())
  in
  let signing_name = Option.value signing_name ~default:service.namespace in
  let credentials =
    match credentials with Some credentials -> credentials | None -> config.resolveAuth ()
  in
  let now = match now with Some now -> now | None -> Unix.time () in
  let amz_date = DateTime.amzDateTime now in
  let headers = signing_headers ~amz_date ~uri ~credentials ~extra:[] headers in
  let canonical_request, signed_headers = canonical_request ~method_ ~uri ~headers ~body in
  let algorithm = "AWS4-HMAC-SHA256" in
  let date = DateTime.amzDate now in
  let scope = date ^ "/" ^ region ^ "/" ^ signing_name ^ "/aws4_request" in
  let stringToSign = string_to_sign ~algorithm ~amz_date ~scope canonical_request in
  let kSecret = credentials.secret_access_key in
  let kDate = SHA256.hmac_string ~key:("AWS4" ^ kSecret) date in
  let kRegion = SHA256.hmac_string ~key:(SHA256.to_raw_string kDate) region in
  let kService = SHA256.hmac_string ~key:(SHA256.to_raw_string kRegion) signing_name in
  let kSigning = SHA256.hmac_string ~key:(SHA256.to_raw_string kService) "aws4_request" in
  let signature =
    SHA256.hmac_string ~key:(SHA256.to_raw_string kSigning) stringToSign
    |> SHA256.to_hex |> String.lowercase_ascii
  in
  authorization ~algorithm ~credentials ~scope ~signed_headers ~signature :: headers

(** AWS Signature Version 4a: an ECDSA P-256 signature, valid in a set of regions. *)
module Sigv4a = struct
  module P256 = Mirage_crypto_ec.P256.Dsa

  let algorithm = "AWS4-ECDSA-P256-SHA256"
  let order = Z.of_string_base 16 "FFFFFFFF00000000FFFFFFFFFFFFFFFFBCE6FAADA7179E84F3B9CAC2FC632551"

  let to_hex octets =
    String.concat ""
      (List.init (String.length octets) (fun i -> Printf.sprintf "%02x" (Char.code octets.[i])))

  let of_hex hex =
    String.init
      (String.length hex / 2)
      (fun i -> Char.chr (int_of_string ("0x" ^ String.sub hex (2 * i) 2)))

  (** The key pair AWS derives from the credentials, with the counter-mode HMAC-SHA256 KDF of NIST
      SP 800-108: candidates are drawn until one is below n - 1, n being the order of the curve. *)
  let private_key ~access_key_id ~secret_access_key =
    let rec derive counter =
      if counter > 254 then failwith "SigV4a: unable to derive a signing key";
      let input =
        String.concat ""
          [
            "\x00\x00\x00\x01";
            algorithm;
            "\x00";
            access_key_id;
            String.make 1 (Char.chr counter);
            (* the length of the derived key in bits: 256 *)
            "\x00\x00\x01\x00";
          ]
      in
      let candidate =
        SHA256.hmac_string ~key:("AWS4A" ^ secret_access_key) input
        |> SHA256.to_hex |> Z.of_string_base 16
      in
      if Z.gt candidate Z.(order - of_int 2) then derive (counter + 1)
      else (
        match P256.priv_of_octets (of_hex (Z.format "%064x" (Z.succ candidate))) with
        | Ok key -> key
        | Error _ -> failwith "SigV4a: invalid derived signing key")
    in
    derive 1

  (* A DER INTEGER, from big-endian unsigned octets. *)
  let der_integer octets =
    let rec first_significant i =
      if i < String.length octets - 1 && octets.[i] = '\x00' then first_significant (i + 1) else i
    in
    let start = first_significant 0 in
    let value = String.sub octets start (String.length octets - start) in
    let value = if Char.code value.[0] >= 0x80 then "\x00" ^ value else value in
    "\x02" ^ String.make 1 (Char.chr (String.length value)) ^ value

  (** An ECDSA signature [(r, s)] as the hexadecimal DER encoding AWS expects. *)
  let der_signature (r, s) =
    let body = der_integer r ^ der_integer s in
    to_hex ("\x30" ^ String.make 1 (Char.chr (String.length body)) ^ body)

  (** Signs a request with SigV4a, returning [headers] extended with the [Authorization],
      [X-Amz-Date], [X-Amz-Region-Set], [Host] and (when there is a session token)
      [X-Amz-Security-Token] headers. *)
  let sign_request ?now ~signing_name ~region_set ~(credentials : Auth.t) ~uri ~method_ ~headers
      ~body () =
    let now = match now with Some now -> now | None -> Unix.time () in
    let amz_date = DateTime.amzDateTime now in
    let headers =
      signing_headers ~amz_date ~uri ~credentials
        ~extra:[ ("X-Amz-Region-Set", String.concat "," region_set) ]
        headers
    in
    let canonical_request, signed_headers = canonical_request ~method_ ~uri ~headers ~body in
    let scope = DateTime.amzDate now ^ "/" ^ signing_name ^ "/aws4_request" in
    let digest =
      string_to_sign ~algorithm ~amz_date ~scope canonical_request
      |> SHA256.digest_string |> SHA256.to_raw_string
    in
    let key =
      private_key ~access_key_id:credentials.access_key_id
        ~secret_access_key:credentials.secret_access_key
    in
    (* No blinding, as it would draw from Mirage_crypto_rng, which applications would need to
       seed; the nonce is derived deterministically (RFC 6979). *)
    let signature = der_signature (P256.sign ~mask:`No ~key digest) in
    authorization ~algorithm ~credentials ~scope ~signed_headers ~signature :: headers
end

(** Signs a request to [endpoint] with the auth scheme its endpoint resolution selected, using the
    service's signing name and the configured region when the scheme does not set them. *)
let sign_request ?now ~(endpoint : Service.endpoint) ~(config : Config.t)
    ~(service : Service.descriptor) ~(method_ : Http.method_) ~(headers : (string * string) list)
    ~(body : string) () =
  let uri = endpoint.uri and credentials = endpoint.credentials in
  match endpoint.auth_scheme with
  | Sigv4 { signing_name; signing_region } ->
      sign_request_v4 ?signing_name ?signing_region ?now ~credentials ~config ~service ~uri ~method_
        ~headers ~body ()
  | Sigv4a { signing_name; signing_region_set } ->
      let signing_name = Option.value signing_name ~default:service.namespace in
      let region_set =
        match signing_region_set with
        | Some region_set -> region_set
        | None -> [ config.resolveRegion () ]
      in
      Sigv4a.sign_request ?now ~signing_name ~region_set ~credentials ~uri ~method_ ~headers ~body
        ()
