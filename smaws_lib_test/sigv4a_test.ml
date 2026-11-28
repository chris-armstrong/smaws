open Smaws_Lib

(* The SigV4a vectors of the AWS signing test suite, as shipped with aws-c-auth: sigv4a_vectors/
   holds the header-signing files of
   https://github.com/awslabs/aws-c-auth/tree/f556deacd6e6d9dbf540ff00a9bf383688076874/tests/aws-signing-test-suite/v4a
   (last changed in 3281f8692e6fd10562c4585a4dded5c16b322698). SigV4a signatures are randomized,
   so the canonical request and string to sign are compared exactly, and the signature is verified
   with the vector's public key. *)

module P256 = Mirage_crypto_ec.P256.Dsa
module SHA256 = Digestif.SHA256

let vectors_dir = "sigv4a_vectors"

(* Vectors whose request smaws cannot express, with the reason. *)
let skipped =
  [
    ("get-space-normalized", "raw space in the path; smaws signs the encoded wire path");
    ("get-utf8", "raw UTF-8 in the path; smaws signs the encoded wire path");
    ("post-sts-header-after", "the session token is added after signing (omit_session_token)");
  ]

let read_file path = In_channel.with_open_bin path In_channel.input_all

type request = {
  method_ : Http.method_;
  target : string;
  headers : (string * string) list;
  body : string;
}

(* Folded header lines continue the previous header's value, as in HTTP/1.1 obs-fold. *)
let parse_request text =
  let header_part, body =
    match Str.bounded_split_delim (Str.regexp_string "\n\n") text 2 with
    | [ headers; body ] -> (headers, body)
    | _ -> (text, "")
  in
  match String.split_on_char '\n' header_part with
  | [] -> failwith "empty request"
  | request_line :: lines ->
      let method_, target =
        match String.split_on_char ' ' request_line with
        | method_ :: rest ->
            let target = String.concat " " rest in
            (method_, String.sub target 0 (String.rindex target ' '))
        | [] -> failwith "bad request line"
      in
      let headers =
        List.fold_left
          (fun headers line ->
            if line = "" then headers
            else if line.[0] = ' ' || line.[0] = '\t' then (
              match headers with
              | (name, value) :: rest -> (name, value ^ " " ^ String.trim line) :: rest
              | [] -> failwith "continuation line without a header")
            else (
              let colon = String.index line ':' in
              (String.sub line 0 colon, String.sub line (colon + 1) (String.length line - colon - 1))
              :: headers))
          [] lines
        |> List.rev
      in
      let method_ = match method_ with "GET" -> `GET | "POST" -> `POST | m -> `Other m in
      { method_; target; headers; body }

let hex_to_octets hex =
  String.init
    (String.length hex / 2)
    (fun i -> Char.chr (int_of_string ("0x" ^ String.sub hex (2 * i) 2)))

(* The (r, s) pair of a DER-encoded ECDSA signature, each padded to 32 bytes. *)
let parse_der_signature der =
  let integer pos =
    assert (der.[pos] = '\x02');
    let len = Char.code der.[pos + 1] in
    let value = String.sub der (pos + 2) len in
    let value =
      if String.length value > 32 then String.sub value (String.length value - 32) 32
      else String.make (32 - String.length value) '\x00' ^ value
    in
    (value, pos + 2 + len)
  in
  assert (der.[0] = '\x30');
  let r, pos = integer 2 in
  let s, _ = integer pos in
  (r, s)

let verify ~key ~string_to_sign signature_hex =
  P256.verify ~key
    (parse_der_signature (hex_to_octets signature_hex))
    (SHA256.digest_string string_to_sign |> SHA256.to_raw_string)

let signature_of_authorization authorization =
  let marker = "Signature=" in
  let index = Str.search_forward (Str.regexp_string marker) authorization 0 in
  String.sub authorization
    (index + String.length marker)
    (String.length authorization - index - String.length marker)

let now = 1440938160.

let vector name =
  let file f = Filename.concat (Filename.concat vectors_dir name) f in
  Alcotest.test_case name `Quick (fun () ->
      let open Yojson.Basic.Util in
      let context = Yojson.Basic.from_file (file "context.json") in
      let credentials =
        let c = member "credentials" context in
        Auth.make
          ~access_key_id:(c |> member "access_key_id" |> to_string)
          ~secret_access_key:(c |> member "secret_access_key" |> to_string)
          ?session_token:(c |> member "token" |> to_string_option)
          ()
      in
      let public_key =
        let key = Yojson.Basic.from_file (file "public-key.json") in
        let coordinate name = key |> member name |> to_string |> hex_to_octets in
        Result.get_ok (P256.pub_of_octets ("\x04" ^ coordinate "X" ^ coordinate "Y"))
      in
      let derived =
        Sign.Sigv4a.private_key ~access_key_id:credentials.access_key_id
          ~secret_access_key:credentials.secret_access_key
        |> P256.pub_of_priv
      in
      Alcotest.(check string)
        "derived public key"
        (Sign.Sigv4a.to_hex (P256.pub_to_octets public_key))
        (Sign.Sigv4a.to_hex (P256.pub_to_octets derived));
      let request = parse_request (read_file (file "request.txt")) in
      let headers =
        List.filter (fun (k, _) -> String.lowercase_ascii k <> "host") request.headers
        @
        if context |> member "sign_body" |> to_bool then
          [ ("X-Amz-Content-Sha256", SHA256.digest_string request.body |> SHA256.to_hex) ]
        else []
      in
      let uri = Uri.of_string ("https://example.amazonaws.com" ^ request.target) in
      let signed =
        Sign.Sigv4a.sign_request ~now
          ~signing_name:(context |> member "service" |> to_string)
          ~region_set:[ context |> member "region" |> to_string ]
          ~credentials ~uri ~method_:request.method_ ~headers ~body:request.body ()
      in
      let authorization = List.assoc "Authorization" signed in
      let canonical_request, signed_headers =
        Sign.canonical_request ~method_:request.method_ ~uri
          ~headers:(List.remove_assoc "Authorization" signed)
          ~body:request.body
      in
      Alcotest.(check string)
        "canonical request"
        (read_file (file "header-canonical-request.txt"))
        canonical_request;
      let expected_string_to_sign = read_file (file "header-string-to-sign.txt") in
      let scope =
        match String.split_on_char '\n' expected_string_to_sign with
        | _ :: _ :: scope :: _ -> scope
        | _ -> Alcotest.fail "malformed string to sign"
      in
      Alcotest.(check string)
        "string to sign" expected_string_to_sign
        (Sign.string_to_sign ~algorithm:Sign.Sigv4a.algorithm
           ~amz_date:(List.assoc "X-Amz-Date" signed) ~scope canonical_request);
      Alcotest.(check string)
        "authorization"
        (Printf.sprintf "AWS4-ECDSA-P256-SHA256 Credential=%s/%s, SignedHeaders=%s, Signature="
           credentials.access_key_id scope signed_headers)
        (Str.global_replace (Str.regexp "Signature=.*") "Signature=" authorization);
      Alcotest.(check bool)
        "signature verifies with the vector's public key" true
        (verify ~key:public_key ~string_to_sign:expected_string_to_sign
           (signature_of_authorization authorization));
      Alcotest.(check bool)
        "the vector's signature verifies with the derived key" true
        (verify ~key:derived ~string_to_sign:expected_string_to_sign
           (String.trim (read_file (file "header-signature.txt")))))

let skipped_vector (name, reason) =
  Alcotest.test_case (name ^ " (" ^ reason ^ ")") `Quick (fun () -> Alcotest.skip ())

let der_tests =
  let check name (r, s) expected =
    Alcotest.test_case name `Quick (fun () ->
        Alcotest.(check string) "DER" expected (Sign.Sigv4a.der_signature (r, s)))
  in
  let octets byte = String.make 32 byte in
  [
    check "high bit set"
      (octets '\x80', octets '\x01')
      ("3045022100"
      ^ String.concat "" (List.init 32 (fun _ -> "80"))
      ^ "0220"
      ^ String.concat "" (List.init 32 (fun _ -> "01")));
    check "leading zeros"
      ("\x00\x00\x01" ^ String.make 29 '\x00', String.make 31 '\x00' ^ "\x05")
      ("3023021e01" ^ String.concat "" (List.init 29 (fun _ -> "00")) ^ "020105");
  ]

let () =
  let names = Sys.readdir vectors_dir |> Array.to_list |> List.sort compare in
  (* smaws signs the normalized path, as every service but S3 expects. *)
  let unnormalized name =
    Yojson.Basic.(
      from_file (Filename.concat (Filename.concat vectors_dir name) "context.json")
      |> Util.member "normalize" = `Bool false)
  in
  let skipped =
    skipped
    @ List.filter_map
        (fun name -> if unnormalized name then Some (name, "unnormalized path") else None)
        names
  in
  let tests =
    List.map
      (fun name ->
        match List.assoc_opt name skipped with
        | Some reason -> skipped_vector (name, reason)
        | None -> vector name)
      names
  in
  Alcotest.run "SigV4a" [ ("test suite vectors", tests); ("DER signatures", der_tests) ]
