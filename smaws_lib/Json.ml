open CoreTypes

type t = Yojson.Basic.t

let of_string x = Yojson.Basic.from_string x

(* [Yojson.Safe] rather than [Yojson.Basic] because Smithy longs are 64-bit and OCaml's [int] is
   63-bit: [Basic] fails to parse a number outside the [int] range, whereas [Safe] keeps its digits
   as [`Intlit]. Its non-standard extensions aren't used. *)
module SerializeHelpers = struct
  type t = Yojson.Safe.t

  let unit_to_yojson () : t = `Assoc []
  let string_to_yojson (x : string) : t = `String x
  let int_to_yojson (x : int) : t = `Int x
  let byte_to_yojson (x : int) : t = `Int x (* TODO: check number range *)
  let short_to_yojson (x : int) : t = `Int x (* TODO: check number range *)

  (* The protocol requires a JSON number. [`Intlit] writes the digits unquoted, for values that
     don't fit in [`Int]. *)
  let long_to_yojson (x : CoreTypes.Int64.t) : t =
    if x >= CoreTypes.Int64.of_int min_int && x <= CoreTypes.Int64.of_int max_int then
      `Int (CoreTypes.Int64.to_int x)
    else `Intlit (CoreTypes.Int64.to_string x)

  let float_to_yojson (x : float) : t =
    match x with
    | x when Float.is_nan x -> `String "NaN"
    | x when Float.is_infinite x && x < 0. -> `String "-Infinity"
    | x when Float.is_infinite x && x > 0. -> `String "Infinity"
    | _ -> `Float x

  let double_to_yojson (x : float) : t =
    match x with
    | x when Float.is_nan x -> `String "NaN"
    | x when Float.is_infinite x && x < 0. -> `String "-Infinity"
    | x when Float.is_infinite x && x > 0. -> `String "Infinity"
    | _ -> `Float x

  let list_to_yojson (converter : 'a -> t) (x : 'a list) : t = `List (List.map converter x)
  let big_int_to_yojson (x : CoreTypes.BigInt.t) : t = `Intlit (CoreTypes.BigInt.to_string x)
  let bool_to_yojson (x : bool) : t = `Bool x
  let json_to_yojson (x : CoreTypes.Document.t) : t = (x :> Yojson.Safe.t)

  let assoc_to_yojson (x : (string * t option) list) : t =
    `Assoc
      (List.filter_map
         (fun (name, value) -> match value with Some value -> Some (name, value) | None -> None)
         x)

  let blob_to_yojson (x : Bytes.t) : t = `String (Base64.encode_exn (Bytes.to_string x))

  let big_decimal_to_yojson (x : CoreTypes.BigDecimal.t) : t =
    `String (CoreTypes.BigDecimal.to_string x)

  let map_to_yojson (key_converter : 'k -> t) (value_converter : 'v -> t) (x : ('k * 'v) list) : t =
    `Assoc
      (List.map
         (fun (name, value) ->
           ( ( key_converter name |> function
               | `String x -> x
               | _ -> failwith "expecting string compatible map name" ),
             value_converter value ))
         x)

  let timestamp_iso_8601_to_yojson (x : Timestamp.t) : t =
    let rfc3339_str = Timestamp.to_rfc3339 x in
    (* Convert -00:00 to Z for UTC timezone *)
    let len = String.length rfc3339_str in
    let z_format =
      if len >= 6 && String.sub rfc3339_str (len - 6) 6 = "-00:00" then
        String.sub rfc3339_str 0 (len - 6) ^ "Z"
      else rfc3339_str
    in
    `String z_format

  let timestamp_epoch_seconds_to_yojson (x : Timestamp.t) : t =
    let f = Timestamp.to_float_s x in
    match f |> Float.is_integer with true -> `Int (Float.to_int f) | false -> `Float f

  let timestamp_http_date_to_yojson (x : Timestamp.t) : t =
    let (year, month, day), ((hour, minute, second), _) = Timestamp.to_date_time x in
    let weekday =
      Timestamp.weekday x |> function
      | `Sun -> "Sun"
      | `Mon -> "Mon"
      | `Tue -> "Tue"
      | `Wed -> "Wed"
      | `Thu -> "Thu"
      | `Fri -> "Fri"
      | `Sat -> "Sat"
    in
    let month =
      month |> function
      | 1 -> "Jan"
      | 2 -> "Feb"
      | 3 -> "Mar"
      | 4 -> "Apr"
      | 5 -> "May"
      | 6 -> "Jun"
      | 7 -> "Jul"
      | 8 -> "Aug"
      | 9 -> "Sep"
      | 10 -> "Oct"
      | 11 -> "Nov"
      | 12 -> "Dec"
      | _ -> failwith "unexpected month"
    in
    `String
      (Fmt.str "%s, %02d %s %04d %02d:%02d:%02d GMT" weekday day month year hour minute second)

  let option_to_yojson (converter : 'a -> t) (x : 'a option) = Option.map converter x

  let nullable_to_yojson (converter : 'a -> t) (x : 'a Nullable.t) : t =
    match x with Null -> `Null | Value v -> converter v
end

module DeserializeHelpers = struct
  type t = Yojson.Safe.t

  open Yojson.Safe

  type jsonParseError =
    | SyntaxError of string
    | WrongTypeError of string * string
    | NoValueError of string
    | RecordParseError of string * string
    | BytesDecodeError of string
    | CustomError of string
    | UnknownEnumValueError of string * string * string
    | InvalidMemberError of jsonParseError
        (** A member is present, but its value can't be read because of the wrapped error. This
            keeps it distinct from [NoValueError], where the member itself is missing. *)
  [@@deriving show, eq]

  exception JsonDeserializeError of jsonParseError

  let rec jsonParseErrorToString error =
    match error with
    | SyntaxError error -> {js|Syntax Error: |js} ^ error
    | WrongTypeError (path, expected) ->
        (({js|Wrong Type Error: |js} ^ expected) ^ {js| was expected at path |js}) ^ path
    | NoValueError path -> {js|No Value Error: expected a value at |js} ^ path
    | RecordParseError (path, suberror) ->
        (({js|Record parse error: at path |js} ^ path) ^ {js| received record parse error - |js})
        ^ suberror
    | UnknownEnumValueError (path, type_, value) ->
        Fmt.str "Unknown enum value '%s' at path %s for type %s" value path type_
    | BytesDecodeError path -> "Invalid base64 string at path " ^ path
    | CustomError error -> {js|Other parse error: |js} ^ error
    | InvalidMemberError error -> "Invalid member: " ^ jsonParseErrorToString error

  let path_to_string path = path |> List.rev |> String.concat "."

  let deserialize_res converter ?(path = [ "$" ]) (tree : t) =
    try Ok (converter tree path) with JsonDeserializeError error -> Error error

  let deserialize_wrong_type_error path expected =
    JsonDeserializeError (WrongTypeError (path_to_string path, expected))

  let deserialize_unknown_enum_value_error path type_ value =
    JsonDeserializeError (UnknownEnumValueError (path_to_string path, type_, value))

  let unit_of_yojson (tree : t) path = ()

  let string_of_yojson (tree : t) path =
    match tree with `String x -> x | _ -> raise (deserialize_wrong_type_error path "string")

  let byte_of_yojson (tree : t) path =
    match tree with `Int x -> x | _ -> raise (deserialize_wrong_type_error path "byte")

  let short_of_yojson (tree : t) path =
    match tree with `Int x -> x | _ -> raise (deserialize_wrong_type_error path "short")

  let int_of_yojson (tree : t) path =
    match tree with `Int x -> x | _ -> raise (deserialize_wrong_type_error path "int")

  let long_of_yojson (tree : t) path =
    match tree with
    | `Int x -> CoreTypes.Int64.of_int x
    | `Intlit s | `String s -> (
        try CoreTypes.Int64.of_string s
        with Failure _ -> raise (deserialize_wrong_type_error path "long"))
    | _ -> raise (deserialize_wrong_type_error path "long")

  let float_of_yojson (tree : t) path =
    match tree with
    | `Float x -> x
    | `Int x -> Float.of_int x
    | `Intlit s -> (
        match float_of_string_opt s with
        | Some x -> x
        | None -> raise (deserialize_wrong_type_error path "float"))
    | `String "NaN" -> Float.nan
    | `String "Infinity" -> Float.infinity
    | `String "-Infinity" -> Float.neg_infinity
    | _ -> raise (deserialize_wrong_type_error path "float")

  let double_of_yojson (tree : t) path =
    match tree with
    | `Float x -> x
    | `Int x -> Float.of_int x
    | `Intlit s -> (
        match float_of_string_opt s with
        | Some x -> x
        | None -> raise (deserialize_wrong_type_error path "double"))
    | `String "NaN" -> Float.nan
    | `String "Infinity" -> Float.infinity
    | `String "-Infinity" -> Float.neg_infinity
    | _ -> raise (deserialize_wrong_type_error path "double")

  (* Lists are dense unless marked [@sparse]: clients discard the null entries of a dense list, and
     keep those of a sparse one ([parser] receives them). *)
  let sparse_list_of_yojson parser (tree : t) path =
    match tree with
    | `List x -> List.mapi (fun i e -> parser e (string_of_int i :: path)) x
    | _ -> raise (deserialize_wrong_type_error path "list")

  let list_of_yojson parser (tree : t) path =
    sparse_list_of_yojson
      (fun e path -> match e with `Null -> None | _ -> Some (parser e path))
      tree path
    |> List.filter_map Fun.id

  let big_int_of_yojson (tree : t) path =
    match tree with
    | `Int x -> CoreTypes.BigInt.of_int x
    | `Intlit s | `String s -> (
        try CoreTypes.BigInt.of_string s
        with Invalid_argument _ -> raise (deserialize_wrong_type_error path "bigint"))
    | _ -> raise (deserialize_wrong_type_error path "bigint")

  let bool_of_yojson (tree : t) path =
    match tree with `Bool x -> x | _ -> raise (deserialize_wrong_type_error path "bool")

  let assoc_of_yojson (tree : t) path =
    match tree with `Assoc l -> l | _ -> raise (deserialize_wrong_type_error path "object")

  (* As for lists: entries with a null value are discarded unless the map is [@sparse]. *)
  let sparse_map_of_yojson key_converter value_converter (tree : t) path =
    match tree with
    | `Assoc l ->
        List.map
          (fun (k, v) -> (key_converter (`String k) (k :: path), value_converter v (k :: path)))
          l
    | _ -> raise (deserialize_wrong_type_error path "map")

  let map_of_yojson key_converter value_converter (tree : t) path =
    let tree =
      match tree with
      | `Assoc l -> `Assoc (List.filter (function _, `Null -> false | _ -> true) l)
      | _ -> tree
    in
    sparse_map_of_yojson key_converter value_converter tree path

  let json_of_yojson (tree : t) _path : CoreTypes.Document.t = Yojson.Safe.to_basic tree

  let blob_of_yojson (tree : t) path =
    match tree with
    | `String base64 -> (
        try base64 |> Base64.decode_exn |> Bytes.of_string
        with _ -> raise (JsonDeserializeError (BytesDecodeError (path_to_string path))))
    | _ -> raise (deserialize_wrong_type_error path "bytes")

  let big_decimal_of_yojson (tree : t) path =
    let of_str s =
      try CoreTypes.BigDecimal.of_string s
      with Invalid_argument _ | Failure _ ->
        raise (deserialize_wrong_type_error path "bigdecimal")
    in
    match tree with
    | `String str | `Intlit str -> of_str str
    | `Int i -> CoreTypes.BigDecimal.of_string (Int.to_string i)
    | `Float f -> of_str (Float.to_string f)
    | _ -> raise (deserialize_wrong_type_error path "bigdecimal")

  let timestamp_epoch_seconds_of_yojson (tree : t) path =
    (match tree with
      | `Int fl -> CoreTypes.Timestamp.of_float_s (fl |> Float.of_int)
      | `Intlit s -> Option.bind (float_of_string_opt s) CoreTypes.Timestamp.of_float_s
      | `Float fl -> CoreTypes.Timestamp.of_float_s fl
      | _ -> raise (deserialize_wrong_type_error path "timestamp(epoch-seconds)"))
    |> Option.get_or_exn
         ~exn:
           (JsonDeserializeError
              (RecordParseError (path_to_string path, "unable to parse POSIX timestamp as number")))

  let timestamp_iso_8601_of_yojson (tree : t) path =
    (match tree with
      | `String str ->
          CoreTypes.Timestamp.of_rfc3339 str
          |> Result.map (fun (t, _, _) -> t)
          |> Result.map_error (function `RFC3339 (_range, error) ->
              JsonDeserializeError
                (CustomError
                   (Fmt.str "unable to parse ISO 8601 timestamp: %a" Timestamp.pp_rfc3339_error
                      error)))
      | _ -> Error (deserialize_wrong_type_error path "timestamp(iso8601)"))
    |> function
    | Ok x -> x
    | Error e -> raise e

  let timestamp_http_date_of_yojson (tree : t) path =
    (match tree with
      | `String str -> (
          try
            Scanf.sscanf str "%s@, %d %s %d %d:%d:%d GMT"
              (fun weekday day month year hour minute second ->
                let _weekday =
                  match weekday with
                  | "Sun" -> `Sun
                  | "Mon" -> `Mon
                  | "Tue" -> `Tue
                  | "Wed" -> `Wed
                  | "Thu" -> `Thu
                  | "Fri" -> `Fri
                  | "Sat" -> `Sat
                  | _ -> raise (JsonDeserializeError (CustomError "unexpected weekday"))
                in
                let month =
                  match month with
                  | "Jan" -> 1
                  | "Feb" -> 2
                  | "Mar" -> 3
                  | "Apr" -> 4
                  | "May" -> 5
                  | "Jun" -> 6
                  | "Jul" -> 7
                  | "Aug" -> 8
                  | "Sep" -> 9
                  | "Oct" -> 10
                  | "Nov" -> 11
                  | "Dec" -> 12
                  | _ -> raise (JsonDeserializeError (CustomError "unexpected month"))
                in
                CoreTypes.Timestamp.of_date_time ((year, month, day), ((hour, minute, second), 0)))
          with Scanf.Scan_failure _ | End_of_file | Failure _ ->
            raise (JsonDeserializeError (CustomError ("invalid http-date timestamp: " ^ str))))
      | _ -> raise (deserialize_wrong_type_error path "timestamp(http-date)"))
    |> Option.get_or_exn ~exn:(JsonDeserializeError (CustomError "invalid timestamp"))

  (* Marks a missing value inside [converter]'s input as belonging to a member that is itself
     present, so that [option_of_yojson] doesn't mistake that member for an absent one. *)
  let convert_member converter value path =
    try converter value path
    with JsonDeserializeError (NoValueError _ as error) ->
      raise (JsonDeserializeError (InvalidMemberError error))

  (* A structure member explicitly set to null is treated as absent. *)
  let value_for_key converter key (l : (string * t) list) path =
    let path = key :: path in
    match List.assoc_opt key l with
    | Some `Null | None -> raise (JsonDeserializeError (NoValueError (path_to_string path)))
    | Some value -> convert_member converter value path

  (* Like [value_for_key], but returns [default] if the member is missing or null. *)
  let value_for_key_or ~default converter key (l : (string * t) list) path =
    match List.assoc_opt key l with
    | Some `Null | None -> default
    | Some value -> convert_member converter value (key :: path)

  (* Like [value_for_key], but for required members that hold a document (any JSON value). Null is a
     valid document, so it is returned as a value. Only a member that isn't there at all counts as
     missing. *)
  let document_for_key ?default converter key (l : (string * t) list) path =
    let path = key :: path in
    match (List.assoc_opt key l, default) with
    | Some value, _ -> convert_member converter value path
    | None, Some default -> default
    | None, None -> raise (JsonDeserializeError (NoValueError (path_to_string path)))

  (* The set member of a union object. Clients must ignore a [__type] tag and
     members explicitly set to null. *)
  let union_member_of_yojson (tree : t) path =
    assoc_of_yojson tree path
    |> List.find_opt (function "__type", _ | _, `Null -> false | _ -> true)
    |> Option.get_or_exn ~exn:(deserialize_wrong_type_error path "union")

  let option_of_yojson (converter : (string * t) list -> string list -> 'a)
      (tree : (string * t) list) path =
    try Some (converter tree path) with JsonDeserializeError (NoValueError _) -> None

  let nullable_of_yojson (converter : t -> string list -> 'a) (tree : t) path : 'a Nullable.t =
    match tree with `Null -> Null | _ -> Value (converter tree path)
end
