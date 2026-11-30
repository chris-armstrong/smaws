open Xmlm

module Parse = struct
  let source_with_encoding ~src ~encoding =
    let enc =
      Option.bind encoding (fun encoding ->
          match String.lowercase_ascii encoding with "utf-8" -> Some `UTF_8 | _ -> None)
    in
    make_input ~enc ~strip:true (`String (0, src))

  type expected =
    | XmlStartSequence of string * string option
    | XmlEndSequence of string * string option
    | XmlStartElement of string * string option
    | XmlElementData of string * string option
    | XmlEndElement of string * string option
    | XmlDtd
    | XmlOneOfElement of string list
  [@@deriving show, eq]

  type pos = int * int

  exception XmlParse of Xmlm.error
  exception XmlUnexpectedConstruct of expected * signal * pos
  exception XmlMissingElement of string * pos

  (* Unified error for the public, result-returning interface. The internal
     [Read]/[Structure] functions raise [XmlParse]/[XmlUnexpectedConstruct]/
     [XmlMissingElement] (and primitive parsers raise [Failure]/
     [Invalid_argument]); [run] catches them into this type so nothing escapes
     the [request] boundary. Mirrors [Json.DeserializeHelpers.jsonParseError] /
     [deserialize_res]. *)
  type error = XmlParseError of string

  let error_to_string = function XmlParseError s -> s
  let pos_to_string (line, col) = Fmt.str "line %d, col %d" line col

  let signal_to_string = function
    | `El_start _ -> "El_start"
    | `El_end -> "El_end"
    | `Data _ -> "Data"
    | `Dtd _ -> "Dtd"

  module Accept = struct
    let startTag i tag ~ns ~expected =
      let next = input i in
      match next with
      | `El_start ((nns, nname), attributes)
        when (Option.is_none ns || String.equal nns ""
             || String.equal nns (Option.value ns ~default:""))
             && String.equal nname tag ->
          (nns, nname, attributes)
      | _ -> raise (XmlUnexpectedConstruct (expected, next, Xmlm.pos i))

    let endTag i ~expected =
      let next = input i in
      match next with
      | `El_end -> ()
      | _ -> raise (XmlUnexpectedConstruct (expected, next, Xmlm.pos i))

    let data i ~expected =
      let next = input i in
      match next with
      | `Data data -> data
      | _ -> raise (XmlUnexpectedConstruct (expected, next, Xmlm.pos i))

    let dtd i =
      match Xmlm.input i with
      | `Dtd _ -> ()
      | _ as va -> raise (XmlUnexpectedConstruct (XmlDtd, va, Xmlm.pos i))
  end

  let tag_equal name ns ((nns, nname), _) =
    String.equal name nname
    && (Option.is_none ns || String.equal nns "" || String.equal nns (Option.value ns ~default:""))

  module Read = struct
    type 'a reader = input -> attribute list -> 'a

    let sequence i tag (reader : 'a reader) ?ns () =
      let _, _, attributes = Accept.startTag i tag ~ns ~expected:(XmlStartSequence (tag, ns)) in
      let res = reader i attributes in
      let _ = Accept.endTag i ~expected:(XmlEndSequence (tag, ns)) in
      res

    let element i tag ?ns () =
      let _, _, _ = Accept.startTag i tag ~ns ~expected:(XmlStartElement (tag, ns)) in
      (* Xmlm emits no `Data signal for empty/self-closing elements (<x/>), so
         accept an immediate `El_end as an empty string value. *)
      let data =
        match Xmlm.peek i with
        | `El_end -> ""
        | _ -> Accept.data i ~expected:(XmlElementData (tag, ns))
      in
      let _ = Accept.endTag i ~expected:(XmlEndElement (tag, ns)) in
      data

    let elements i tag ?ns () =
      let rec readList ~items =
        match Xmlm.peek i with
        | `El_start el when tag_equal tag ns el ->
            let next = element i tag ?ns () in
            readList ~items:(next :: items)
        | _ -> items
      in
      readList ~items:[] |> List.rev

    let sequences i tag reader ?ns () =
      let rec readList ~items =
        match Xmlm.peek i with
        | `El_start el when tag_equal tag ns el ->
            let next = sequence i tag reader ?ns () in
            readList ~items:(next :: items)
        | _ -> items
      in
      readList ~items:[] |> List.rev

    let optionalElements i tag ?ns () =
      let elements = elements i tag ?ns () in
      match List.is_empty elements with true -> None | false -> Some elements

    let optionalElement i tag ?ns () =
      match Xmlm.peek i with
      | `El_start el when tag_equal tag ns el -> Some (element i tag ?ns ())
      | _ -> None

    let dtd i = Accept.dtd i

    let skip_element i =
      ignore (Xmlm.input i);
      let depth = ref 1 in
      while !depth > 0 do
        match Xmlm.input i with `El_start _ -> incr depth | `El_end -> decr depth | _ -> ()
      done

    (** Consume remaining sibling elements and whitespace until the enclosing element's end tag is
        reached. The end tag itself is left unconsumed so the caller's [Accept.endTag] can read it.
        Used to skip protocol envelope siblings such as awsQuery's <ResponseMetadata>. *)
    let skip_to_end i =
      let rec loop () =
        match Xmlm.peek i with
        | `El_end -> ()
        | `El_start _ ->
            skip_element i;
            loop ()
        | _ ->
            ignore (Xmlm.input i);
            loop ()
      in
      loop ()

    let data i =
      (* Xmlm emits no `Data signal for empty/self-closing elements (<x/>), so
         accept an immediate `El_end as an empty string value. *)
      match Xmlm.peek i with
      | `El_end -> ""
      | _ -> Accept.data i ~expected:(XmlElementData ("", None))
  end

  module Structure = struct
    type 'returnType inputType =
      | InputStringElement : string inputType
      | InputStringElements : string list inputType
      | InputStructureElement : 'returnType Read.reader -> 'returnType inputType
      | InputStructuresElement : 'returnType Read.reader -> 'returnType list inputType

    type 'a inputItem = { tag : string; type_ : 'a inputType }

    exception InputUnordered of string
    exception MissingElement of string * Xmlm.pos

    let item1 : type a. input -> a inputItem -> a option =
     fun i t1 ->
      match t1.type_ with
      | InputStringElement -> Read.optionalElement i t1.tag ()
      | InputStringElements -> Some (Read.elements i t1.tag ())
      | InputStructureElement reader -> Some (Read.sequence i t1.tag reader ())
      | InputStructuresElement reader -> Some (Read.sequences i t1.tag reader ())

    let scanSequence i expectedTags reader =
      let break = ref false in
      while not break.contents do
        let next = Xmlm.peek i in
        match next with
        | `El_start ((_, tag), _) -> reader tag next
        | `El_end -> break := true
        | `Dtd _ | `Data _ ->
            raise (XmlUnexpectedConstruct (XmlOneOfElement expectedTags, next, Xmlm.pos i))
      done
  end

  let required tag value i =
    match value with Some value -> value | None -> raise (XmlMissingElement (tag, Xmlm.pos i))

  (* Run a direct-style parser [f] (which may raise any of the internal XML
     exceptions or a primitive-parser [Failure]/[Invalid_argument]) and catch
     every failure into [error]. This is the result-returning boundary that
     keeps exceptions internal - mirrors [Json.DeserializeHelpers.deserialize_res]. *)
  let run f =
    try Ok (f ()) with
    | Xmlm.Error (pos, e) ->
        Error (XmlParseError (Fmt.str "%s at %s" (Xmlm.error_message e) (pos_to_string pos)))
    | XmlParse e -> Error (XmlParseError (Xmlm.error_message e))
    | XmlUnexpectedConstruct (_, signal, pos) ->
        Error
          (XmlParseError
             (Fmt.str "unexpected XML construct (%s) at %s" (signal_to_string signal)
                (pos_to_string pos)))
    | XmlMissingElement (tag, pos) ->
        Error (XmlParseError (Fmt.str "missing element %S at %s" tag (pos_to_string pos)))
    | Structure.MissingElement (tag, pos) ->
        Error (XmlParseError (Fmt.str "missing element %S at %s" tag (pos_to_string pos)))
    | Structure.InputUnordered msg -> Error (XmlParseError msg)
    | Failure msg | Invalid_argument msg -> Error (XmlParseError msg)
    | Scanf.Scan_failure msg -> Error (XmlParseError msg)
    | End_of_file -> Error (XmlParseError "unexpected end of XML input")
end
