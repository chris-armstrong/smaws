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

(** Signs a request with AWS Signature Version 4, returning [headers] extended with the
    [Authorization], [X-Amz-Date], [Host] and (when there is a session token) [X-Amz-Security-Token]
    headers.

    [signing_name] and [signing_region] override the service's signing name and the configured
    region, as endpoint resolution can require. [now] (seconds since the epoch) defaults to the
    current time. *)
let sign_request_v4 ?signing_name ?signing_region ?now ~(config : Config.t)
    ~(service : Service.descriptor) ~(uri : Uri.t) ~(method_ : Http.method_)
    ~(headers : (string * string) list) ~(body : string) () =
  let region =
    match signing_region with Some region -> region | None -> Config.(config.resolveRegion ())
  in
  let signing_name = Option.value signing_name ~default:service.namespace in
  let auth = Config.(config.resolveAuth ()) in
  let now = match now with Some now -> now | None -> Unix.time () in
  let httpRequestMethod = Http.string_of_method method_ |> String.uppercase_ascii in
  let xAmzDate = DateTime.amzDateTime now in
  let strip_auth_headers headers =
    List.filter
      (fun (k, _) ->
        let k = String.lowercase_ascii k in
        not
          (String.equal k "authorization" || String.equal k "x-amz-date"
          || String.equal k "x-amz-security-token"))
      headers
  in
  let extendedHeaders =
    List.concat
      [
        [ ("X-Amz-Date", xAmzDate); ("Host", host_header uri) ];
        auth.session_token
        |> Option.map (fun token -> [ ("X-Amz-Security-Token", token) ])
        |> Option.value ~default:[];
        strip_auth_headers headers;
      ]
  in
  let canonicalHeaders = canonical_headers extendedHeaders in
  let signedHeaders = canonicalHeaders |> List.map fst |> String.concat ";" in
  let hash = SHA256.digest_string body |> SHA256.to_hex |> String.lowercase_ascii in
  let canonicalRequest =
    String.concat "\n"
      [
        httpRequestMethod;
        canonical_uri uri;
        canonical_query uri;
        String.concat "" (List.map (fun (key, value) -> key ^ ":" ^ value ^ "\n") canonicalHeaders);
        signedHeaders;
        hash;
      ]
  in
  Log.debug (fun m -> m "signed_request: signed_headers=%s" signedHeaders);
  let canonicalRequestHash =
    canonicalRequest |> SHA256.digest_string |> SHA256.to_hex |> String.lowercase_ascii
  in
  let algorithm = "AWS4-HMAC-SHA256" in
  let date = DateTime.amzDate now in
  let credentialScope = date ^ "/" ^ region ^ "/" ^ signing_name ^ "/aws4_request" in
  let stringToSign =
    algorithm ^ "\n" ^ xAmzDate ^ "\n" ^ credentialScope ^ "\n" ^ canonicalRequestHash
  in
  Log.debug (fun s ->
      s "signed_request: access_key_id='%s' secret_access_key='<suppressed>' session_token='%s'"
        auth.access_key_id
        (if Option.is_some auth.session_token then "<suppressed>" else "<none>"));
  let kSecret = auth.secret_access_key in
  let kDate = SHA256.hmac_string ~key:("AWS4" ^ kSecret) date in
  let kRegion = SHA256.hmac_string ~key:(SHA256.to_raw_string kDate) region in
  let kService = SHA256.hmac_string ~key:(SHA256.to_raw_string kRegion) signing_name in
  let kSigning = SHA256.hmac_string ~key:(SHA256.to_raw_string kService) "aws4_request" in
  let signature =
    SHA256.hmac_string ~key:(SHA256.to_raw_string kSigning) stringToSign
    |> SHA256.to_hex |> String.lowercase_ascii
  in
  let authorization =
    Printf.sprintf "%s Credential=%s/%s, SignedHeaders=%s, Signature=%s" algorithm
      auth.access_key_id credentialScope signedHeaders signature
  in
  ("Authorization", authorization) :: extendedHeaders
