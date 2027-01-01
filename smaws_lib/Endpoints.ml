(** Runtime support for Smithy endpoint rule sets ([smithy.rules#endpointRuleSet]).

    Each generated SDK compiles its rule set into a {!resolver} (see its [Service_metadata] module).
    This module provides the parameter and endpoint types, plus the rule-function library the
    compiled resolvers call. *)

type value = String of string | Bool of bool | String_array of string list

type params = (string * value) list
(** Endpoint parameters, keyed either by parameter name (["Region"]) or by built-in identifier
    (["AWS::Region"]). A name takes precedence over a built-in. *)

type property =
  [ `Bool of bool
  | `Int of int
  | `String of string
  | `List of property list
  | `Assoc of (string * property) list ]

type t = {
  url : string;
  headers : (string * string list) list;
  properties : (string * property) list;
}

type resolver = params -> (t, string) result

exception Endpoint_error of string

let () =
  Printexc.register_printer (function
    | Endpoint_error message -> Some ("Endpoint resolution failed: " ^ message)
    | _ -> None)

type sigv4 = { signing_name : string option; signing_region : string option }

(** The first [sigv4] entry of the endpoint's [authSchemes] property, if any. *)
let sigv4 (endpoint : t) =
  let string_field fields name =
    match List.assoc_opt name fields with Some (`String s) -> Some s | _ -> None
  in
  match List.assoc_opt "authSchemes" endpoint.properties with
  | Some (`List schemes) ->
      List.find_map
        (function
          | `Assoc fields when string_field fields "name" = Some "sigv4" ->
              Some
                {
                  signing_name = string_field fields "signingName";
                  signing_region = string_field fields "signingRegion";
                }
          | _ -> None)
        schemes
  | _ -> None

module Partition = struct
  type t = {
    name : string;
    dns_suffix : string;
    dual_stack_dns_suffix : string;
    supports_fips : bool;
    supports_dual_stack : bool;
    implicit_global_region : string;
  }

  (* Matcher for the ECMAScript [regionRegex] patterns of partitions.json: ^, $, literals, \w, \d,
     escaped characters, character classes, (a|b), +, * and ?. Str is not used because it keeps
     its match state in globals, which several domains cannot share. *)
  module Region_regex = struct
    type atom = Char_pred of (char -> bool) | Group of seq list
    and quant = One | Plus | Star | Opt
    and term = atom * quant
    and seq = term list

    type t = { anchor_start : bool; anchor_end : bool; branches : seq list }

    let is_word = function 'a' .. 'z' | 'A' .. 'Z' | '0' .. '9' | '_' -> true | _ -> false
    let is_digit = function '0' .. '9' -> true | _ -> false

    let compile pattern =
      let n = String.length pattern in
      let i = ref 0 in
      let anchor_start =
        if !i < n && pattern.[!i] = '^' then (
          incr i;
          true)
        else false
      in
      let ends_with_unescaped_dollar () =
        if n > !i && pattern.[n - 1] = '$' then (
          let rec count_bs k acc =
            if k >= !i && pattern.[k] = '\\' then count_bs (k - 1) (acc + 1) else acc
          in
          count_bs (n - 2) 0 mod 2 = 0)
        else false
      in
      let limit = if ends_with_unescaped_dollar () then n - 1 else n in
      let anchor_end = limit < n in
      let rec parse_branches () =
        let first = parse_seq () in
        let rec more acc =
          if !i < limit && pattern.[!i] = '|' then (
            incr i;
            more (parse_seq () :: acc))
          else List.rev acc
        in
        more [ first ]
      and parse_seq () =
        let rec loop acc =
          if !i >= limit || pattern.[!i] = '|' || pattern.[!i] = ')' then List.rev acc
          else (
            let atom = parse_atom () in
            let quant =
              if !i < limit then (
                match pattern.[!i] with
                | '+' ->
                    incr i;
                    Plus
                | '*' ->
                    incr i;
                    Star
                | '?' ->
                    incr i;
                    Opt
                | _ -> One)
              else One
            in
            loop ((atom, quant) :: acc))
        in
        loop []
      and parse_atom () =
        match pattern.[!i] with
        | '(' ->
            incr i;
            let bs = parse_branches () in
            if !i < limit && pattern.[!i] = ')' then incr i;
            Group bs
        | '[' ->
            incr i;
            let negate =
              if !i < limit && pattern.[!i] = '^' then (
                incr i;
                true)
              else false
            in
            let preds = ref [] in
            let next_class_char () =
              if pattern.[!i] = '\\' && !i + 1 < limit then (
                let c = pattern.[!i + 1] in
                i := !i + 2;
                match c with 'w' -> `Pred is_word | 'd' -> `Pred is_digit | c -> `Char c)
              else (
                let c = pattern.[!i] in
                incr i;
                `Char c)
            in
            while !i < limit && pattern.[!i] <> ']' do
              match next_class_char () with
              | `Pred p -> preds := p :: !preds
              | `Char c ->
                  if !i + 1 < limit && pattern.[!i] = '-' && pattern.[!i + 1] <> ']' then (
                    incr i;
                    match next_class_char () with
                    | `Char hi -> preds := (fun ch -> ch >= c && ch <= hi) :: !preds
                    | `Pred p -> preds := (fun ch -> ch = c || ch = '-') :: p :: !preds)
                  else preds := (fun ch -> ch = c) :: !preds
            done;
            if !i < limit && pattern.[!i] = ']' then incr i;
            let ps = !preds in
            Char_pred
              (fun ch ->
                let matched = List.exists (fun p -> p ch) ps in
                if negate then not matched else matched)
        | '\\' when !i + 1 < limit ->
            let c = pattern.[!i + 1] in
            i := !i + 2;
            Char_pred (match c with 'w' -> is_word | 'd' -> is_digit | c -> fun ch -> ch = c)
        | '.' ->
            incr i;
            Char_pred (fun ch -> ch <> '\n')
        | c ->
            incr i;
            Char_pred (fun ch -> ch = c)
      in
      let branches = parse_branches () in
      { anchor_start; anchor_end; branches }

    let matches { anchor_start; anchor_end; branches } s =
      let n = String.length s in
      let rec match_branches branches pos cont =
        List.exists (fun seq -> match_seq seq pos cont) branches
      and match_atom atom pos cont =
        match atom with
        | Char_pred p -> pos < n && p s.[pos] && cont (pos + 1)
        | Group bs -> match_branches bs pos cont
      and match_seq seq pos cont =
        match seq with
        | [] -> cont pos
        | (atom, One) :: rest -> match_atom atom pos (fun p -> match_seq rest p cont)
        | (atom, Opt) :: rest ->
            match_atom atom pos (fun p -> match_seq rest p cont) || match_seq rest pos cont
        | (atom, Plus) :: rest ->
            match_atom atom pos (fun p -> match_seq ((atom, Star) :: rest) p cont)
        | (atom, Star) :: rest ->
            match_atom atom pos (fun p ->
                (p > pos && match_seq ((atom, Star) :: rest) p cont) || match_seq rest p cont)
            || match_seq rest pos cont
      in
      let finish pos = if anchor_end then pos = n else true in
      if anchor_start then match_branches branches 0 finish
      else (
        let rec from i = i <= n && (match_branches branches i finish || from (i + 1)) in
        from 0)
  end

  type entry = { id : string; region_regex : Region_regex.t; regions : string list; outputs : t }

  let of_json json =
    let open Yojson.Safe.Util in
    let outputs json =
      {
        name = json |> member "name" |> to_string;
        dns_suffix = json |> member "dnsSuffix" |> to_string;
        dual_stack_dns_suffix = json |> member "dualStackDnsSuffix" |> to_string;
        supports_fips = json |> member "supportsFIPS" |> to_bool;
        supports_dual_stack = json |> member "supportsDualStack" |> to_bool;
        implicit_global_region = json |> member "implicitGlobalRegion" |> to_string;
      }
    in
    json |> member "partitions" |> to_list
    |> List.map (fun partition ->
        {
          id = partition |> member "id" |> to_string;
          region_regex = partition |> member "regionRegex" |> to_string |> Region_regex.compile;
          regions = partition |> member "regions" |> keys;
          outputs = partition |> member "outputs" |> outputs;
        })

  let partitions = of_json (Yojson.Safe.from_string Partitions_json.contents)

  (** Explicitly listed regions first, then the region patterns, then the [aws] partition. *)
  let of_region region =
    let listed = List.find_opt (fun p -> List.mem region p.regions) partitions in
    let matching () =
      List.find_opt (fun p -> Region_regex.matches p.region_regex region) partitions
    in
    let default () = List.find_opt (fun p -> p.id = "aws") partitions in
    match listed with
    | Some p -> Some p.outputs
    | None -> (
        match matching () with
        | Some p -> Some p.outputs
        | None -> Option.map (fun p -> p.outputs) (default ()))
end

module Arn = struct
  type t = {
    partition : string;
    service : string;
    region : string;
    account_id : string;
    resource_id : string list;
  }

  let parse arn =
    match String.split_on_char ':' arn with
    | "arn" :: partition :: service :: region :: account_id :: (_ :: _ as resource)
      when partition <> "" && service <> "" ->
        let resource = String.concat ":" resource in
        if resource = "" then None
        else (
          let resource_id =
            resource |> String.split_on_char ':' |> List.concat_map (String.split_on_char '/')
          in
          Some { partition; service; region; account_id; resource_id })
    | _ -> None
end

module Url = struct
  type t = {
    scheme : string;
    authority : string;
    path : string;
    normalized_path : string;
    is_ip : bool;
  }

  let is_ipv4 host =
    match String.split_on_char '.' host with
    | [ _; _; _; _ ] as parts ->
        List.for_all
          (fun part ->
            part <> ""
            && String.length part <= 3
            && String.for_all (function '0' .. '9' -> true | _ -> false) part
            && int_of_string part <= 255)
          parts
    | _ -> false

  let parse url =
    match Uri.of_string url with
    | exception Failure _ -> None
    | uri -> (
        match (Option.map String.lowercase_ascii (Uri.scheme uri), Uri.host uri) with
        | Some (("http" | "https") as scheme), Some host
          when Uri.query uri = [] && not (String.contains url '?') ->
            let authority =
              match Uri.port uri with Some port -> Printf.sprintf "%s:%d" host port | None -> host
            in
            let authority =
              if String.contains host ':' then (
                (* Uri strips the brackets of an IPv6 literal. *)
                match Uri.port uri with
                | Some port -> Printf.sprintf "[%s]:%d" host port
                | None -> "[" ^ host ^ "]")
              else authority
            in
            let path = Uri.path uri in
            let normalized_path =
              let with_leading = if String.starts_with ~prefix:"/" path then path else "/" ^ path in
              if String.ends_with ~suffix:"/" with_leading then with_leading else with_leading ^ "/"
            in
            Some
              {
                scheme;
                authority;
                path;
                normalized_path;
                is_ip = is_ipv4 host || String.contains host ':';
              }
        | _ -> None)
end

(** Functions and combinators used by the generated resolvers. A rule evaluates to [None] when its
    conditions do not hold, so that the next rule is tried. *)
module Rules = struct
  type outcome = (t, string) result option

  module Syntax = struct
    let ( let* ) = Option.bind
  end

  module Partition = Partition
  module Arn = Arn
  module Url = Url

  let check condition = if condition then Some () else None

  let rec first (rules : (unit -> outcome) list) =
    match rules with
    | [] -> None
    | rule :: rest -> ( match rule () with Some _ as outcome -> outcome | None -> first rest)

  (** Once a tree rule's conditions hold, one of its rules must apply. *)
  let tree rules =
    match first rules with
    | Some _ as outcome -> outcome
    | None -> Some (Error "No rules in the tree matched")

  let resolve rules =
    match first rules with Some outcome -> outcome | None -> Error "No endpoint rule matched"

  let param (params : params) ~name ~built_in =
    match List.assoc_opt name params with
    | Some _ as value -> value
    | None -> Option.bind built_in (fun built_in -> List.assoc_opt built_in params)

  let string_param params ~name ~built_in =
    match param params ~name ~built_in with Some (String s) -> Some s | _ -> None

  let bool_param params ~name ~built_in =
    match param params ~name ~built_in with Some (Bool b) -> Some b | _ -> None

  let string_array_param params ~name ~built_in =
    match param params ~name ~built_in with Some (String_array l) -> Some l | _ -> None

  let missing name = Error ("Missing required parameter: " ^ name)
  let nth list index = if index < 0 then None else List.nth_opt list index
  let partition = Partition.of_region
  let parse_arn = Arn.parse
  let parse_url = Url.parse
  let is_alnum = function 'a' .. 'z' | 'A' .. 'Z' | '0' .. '9' -> true | _ -> false

  let is_valid_host_label value allow_sub_domains =
    let valid_label label =
      let len = String.length label in
      len >= 1 && len <= 63
      && is_alnum label.[0]
      && is_alnum label.[len - 1]
      && String.for_all (fun c -> is_alnum c || c = '-') label
    in
    if allow_sub_domains then List.for_all valid_label (String.split_on_char '.' value)
    else valid_label value

  let is_virtual_hostable_s3_bucket value allow_sub_domains =
    let is_lower_alnum = function 'a' .. 'z' | '0' .. '9' -> true | _ -> false in
    let valid_label label =
      let len = String.length label in
      len >= 3 && len <= 63
      && is_lower_alnum label.[0]
      && is_lower_alnum label.[len - 1]
      && String.for_all (fun c -> is_lower_alnum c || c = '-') label
    in
    let labels = String.split_on_char '.' value in
    (not (Url.is_ipv4 value))
    && if allow_sub_domains then List.for_all valid_label labels else valid_label value

  let substring input start stop reverse =
    let len = String.length input in
    if String.exists (fun c -> Char.code c > 127) input || start < 0 || start >= stop || stop > len
    then None
    else (
      let pos = if reverse then len - stop else start in
      Some (String.sub input pos (stop - start)))

  let uri_encode value =
    let buffer = Buffer.create (String.length value) in
    String.iter
      (fun c ->
        match c with
        | 'a' .. 'z' | 'A' .. 'Z' | '0' .. '9' | '-' | '_' | '.' | '~' -> Buffer.add_char buffer c
        | c -> Buffer.add_string buffer (Printf.sprintf "%%%02X" (Char.code c)))
      value;
    Buffer.contents buffer
end

(** The region becomes part of the host name and of the signed credential scope. *)
let validate_region region =
  if Rules.is_valid_host_label region false then Ok ()
  else Error (Printf.sprintf "invalid region: %S" region)

(** Check that a URL built by a rule set is only [https://] and a host name. Rule sets insert
    regions and operation inputs (such as Kinesis's [StreamId]) without checking them, and a value
    holding a delimiter such as ['/'] or ['@'] would send the signed request to another host. Do not
    apply this to the custom endpoint, which the application chooses. *)
let validate_url url =
  let prefix = "https://" in
  let start = String.length prefix in
  let stop = String.length url - if String.ends_with ~suffix:"/" url then 1 else 0 in
  let valid =
    String.starts_with ~prefix url && stop > start
    && stop - start <= 253
    && Rules.is_valid_host_label (String.sub url start (stop - start)) true
  in
  (* DynamoDB's rule set uses this constant for DynamoDB Local, in the region "local". *)
  let dynamodb_local = String.equal url "http://localhost:8000" in
  if valid || dynamodb_local then Ok () else Error (Printf.sprintf "invalid endpoint URL: %S" url)
