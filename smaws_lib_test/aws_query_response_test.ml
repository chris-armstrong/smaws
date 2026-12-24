(** Regression tests for the awsQuery response parsers.

    These lock in two runtime fixes independently of the smithy compliance fixtures, whose
    ok-response fixtures omit <ResponseMetadata> entirely (so the suite never exercised the
    trailing-sibling path that real AWS responses always have):

    - [parse_xml_ok_response] must parse <Result> and skip the trailing <ResponseMetadata> sibling
      before the response end tag (previously raised "unexpected XML construct").
    - [parse_xml_error_response] must tolerate extra <Error> members and skip the trailing
      <RequestId> sibling, and recover the <Message> (previously raised Unparseable; message was
      always None). *)

let ok_body_with_response_metadata =
  {|<GetXResponse xmlns="https://example.com/">
    <GetXResult>
        <Foo>bar</Foo>
    </GetXResult>
    <ResponseMetadata>
        <RequestId>req-1</RequestId>
    </ResponseMetadata>
</GetXResponse>
|}

let error_body_with_message_and_request_id =
  {|<ErrorResponse>
    <Error>
        <Type>Sender</Type>
        <Code>SomeError</Code>
        <Message>boom</Message>
    </Error>
    <RequestId>req-2</RequestId>
</ErrorResponse>
|}

let complex_error_body =
  {|<ErrorResponse>
    <Error>
        <Type>Sender</Type>
        <Code>ComplexError</Code>
        <TopLevel>Top level</TopLevel>
        <Nested>
            <Foo>bar</Foo>
        </Nested>
    </Error>
    <RequestId>foo-id</RequestId>
</ErrorResponse>
|}

module AwsQuery = Smaws_Lib.Protocols.AwsQuery
module Xml = Smaws_Lib.Xml

let ok_response_skips_response_metadata () =
  (* Without the skip_to_end fix this raises XmlUnexpectedConstruct on the
     <ResponseMetadata> sibling. *)
  let result, request_id =
    AwsQuery.Response.parse_xml_ok_response ~action:"GetX" ~xmlNamespace:"https://example.com/"
      ~body:ok_body_with_response_metadata ~resultParser:(fun i ->
        Xml.Parse.Read.element i "Foo" ())
    |> Result.get_ok
  in
  Alcotest.(check string) "result parsed from <Result>" "bar" result;
  Alcotest.(check (option string))
    "request_id parsed from <ResponseMetadata>" (Some "req-1") request_id

let error_response_recovers_message_and_skips_request_id () =
  (* Without the scanSequence + skip_to_end fix this raises Unparseable
     (on the <Message> after <Code>, and/or the trailing <RequestId>), and
     message was always None. *)
  let error, request_id =
    Result.get_ok
      (AwsQuery.Response.parse_xml_error_response ~body:error_body_with_message_and_request_id)
  in
  let module E = AwsQuery.Error in
  Alcotest.(check bool) "errorType is Sender" true (error.E.errorType = E.Sender);
  Alcotest.(check string) "code" "SomeError" error.E.code;
  Alcotest.(check (option string)) "message recovered" (Some "boom") error.E.message;
  Alcotest.(check (option string)) "request_id recovered" (Some "req-2") request_id

let parse_error_struct_recovers_members_and_skips_metadata () =
  (* A generated error-shape _of_xml uses Structure.scanSequence over <Error>'s
     children, reading its own members and skipping the protocol metadata tags
     (Type/Code). [parse_error_struct] positions the cursor inside <Error> and
     skips the trailing <RequestId> sibling. *)
  let open Xml.Parse in
  let r_top = ref None in
  let r_foo = ref None in
  let struct_parser i =
    Structure.scanSequence i [ "TopLevel"; "Nested" ] (fun tag _ ->
        match tag with
        | "TopLevel" -> r_top := Some (Read.element i "TopLevel" ())
        | "Nested" ->
            r_foo := Some (Read.sequence i "Nested" (fun i _ -> Read.element i "Foo" ()) ())
        | _ -> Read.skip_element i);
    (!r_top, !r_foo)
  in
  let top, foo =
    Result.get_ok
      (AwsQuery.Response.parse_error_struct ~body:complex_error_body ~structParser:struct_parser)
  in
  Alcotest.(check (option string)) "TopLevel recovered" (Some "Top level") top;
  Alcotest.(check (option string)) "Nested/Foo recovered" (Some "bar") foo

let ok_response_with_extra_metadata_siblings () =
  let body =
    {|<GetXResponse xmlns="https://example.com/">
      <GetXResult><Foo>bar</Foo></GetXResult>
      <ResponseMetadata>
        <ExtraBefore>1</ExtraBefore>
        <RequestId>req-extra</RequestId>
        <ExtraAfter>2</ExtraAfter>
      </ResponseMetadata>
    </GetXResponse>|}
  in
  let result, request_id =
    AwsQuery.Response.parse_xml_ok_response ~action:"GetX" ~xmlNamespace:"https://example.com/"
      ~body ~resultParser:(fun i -> Xml.Parse.Read.element i "Foo" ())
    |> Result.get_ok
  in
  Alcotest.(check string) "result" "bar" result;
  Alcotest.(check (option string)) "request_id with extra siblings" (Some "req-extra") request_id

let error_response_reordered_and_without_type () =
  let body =
    {|<ErrorResponse>
      <RequestId>req-first</RequestId>
      <Error>
        <Code>Throttling</Code>
        <Message>slow down</Message>
      </Error>
    </ErrorResponse>|}
  in
  let error, request_id = Result.get_ok (AwsQuery.Response.parse_xml_error_response ~body) in
  Alcotest.(check string) "code" "Throttling" error.code;
  Alcotest.(check (option string)) "message" (Some "slow down") error.message;
  Alcotest.(check (option string)) "leading request_id" (Some "req-first") request_id

let empty_element_read_data () =
  let open Xml.Parse in
  let parse body =
    run (fun () ->
        let i = source_with_encoding ~src:body ~encoding:None in
        Read.dtd i;
        Read.sequence i "Root" (fun i _ -> Read.sequence i "Val" (fun i _ -> Read.data i) ()) ())
    |> Result.get_ok
  in
  Alcotest.(check string) "self-closing element" "" (parse "<Root><Val/></Root>");
  Alcotest.(check string) "empty element" "" (parse "<Root><Val></Val></Root>")

let () =
  Alcotest.run "AwsQuery response parsing"
    [
      ( "ok_response",
        [
          ("skips <ResponseMetadata> sibling", `Quick, ok_response_skips_response_metadata);
          ( "extra siblings inside <ResponseMetadata>",
            `Quick,
            ok_response_with_extra_metadata_siblings );
          ("empty element via Read.data", `Quick, empty_element_read_data);
        ] );
      ( "error_response",
        [
          ( "recovers <Message> and skips <RequestId>",
            `Quick,
            error_response_recovers_message_and_skips_request_id );
          ( "parse_error_struct recovers members and skips metadata",
            `Quick,
            parse_error_struct_recovers_members_and_skips_metadata );
          ( "reordered <RequestId> and absent <Type>",
            `Quick,
            error_response_reordered_and_without_type );
        ] );
    ]
