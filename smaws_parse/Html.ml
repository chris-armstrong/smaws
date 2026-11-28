open Base
open Markup

module BasicDom = struct
  let equal_name (_, name1) (_, name2) = String.equal name1 name2
  let pp_name fmt ((_, name1) : string * string) = Fmt.pf fmt "%s" name1

  type t = Text of string | Element of string * (string * string) list * t list
  [@@deriving show, eq]

  let simple_element name children = Element (name, [], children)
  let text txt = Text txt
end

open BasicDom

let html_to_tree html =
  html |> string |> parse_html |> signals
  |> tree
       ~text:(fun ss -> Text (String.concat ~sep:"" ss))
       ~element:(fun (_, name) attrs children ->
         Element (name, attrs |> List.map ~f:(fun ((_, name), value) -> (name, value)), children))
  |> Option.value ~default:(Text "")

type code_ref = { reference : string option; name : string }
(** What a [<code>] span names: [reference] is an odoc reference target (without the [{!...}]),
    [name] the text to show when no reference can be emitted (e.g. inside a link). *)

let rec text_of = function Text txt -> txt | Element (_, _, children) -> children_text children
and children_text children = children |> List.map ~f:text_of |> String.concat ~sep:""

let space_re = Re.(compile (rep1 (set " \n\r\t")))
let collapse_spaces txt = Re.replace_string space_re ~by:" " txt
let blank_re = Re.(compile (whole_string (rep (set " \n\r\t"))))
let is_blank txt = Re.execp blank_re txt

let escape_chars chars =
  let re = Re.(compile (set chars)) in
  Re.replace re ~f:(fun g -> "\\" ^ Re.Group.get g 0)

(* A trailing backslash would escape whatever odoc markup follows it. *)
let protect_trailing_backslash txt = if String.is_suffix txt ~suffix:"\\" then txt ^ " " else txt

let escape_code =
  let escape = escape_chars "[]" in
  fun txt -> txt |> escape |> collapse_spaces |> protect_trailing_backslash

let escape_text =
  let escape = escape_chars "{[]}@" in
  fun txt -> txt |> escape |> collapse_spaces |> protect_trailing_backslash

let escape_url url =
  url |> String.strip
  |> String.substr_replace_all ~pattern:"}" ~with_:"%7D"
  |> Re.replace_string space_re ~by:"%20"

(* Keeps a leading newline: a nested list or verbatim block must start on its own line. *)
let trim_block txt = txt |> String.rstrip |> String.lstrip ~drop:(Char.equal ' ')
let block_elements = [ "p"; "ul"; "ol"; "dl"; "li"; "dt"; "dd"; "pre"; "br" ]

(* odoc forbids blank lines and lists inside styled text and link labels. *)
let rec contains_block nodes =
  List.exists nodes ~f:(function
    | Text _ -> false
    | Element (name, _, children) ->
        List.mem block_elements name ~equal:String.equal || contains_block children)

let is_list_item = function Element ("li", _, _) -> true | _ -> false

(** Split the children of a [<ul>]/[<ol>] into items: stray nodes between [<li>]s belong to the
    preceding item, and [<b>] wrappers around [<li>]s are dropped. *)
let list_items children =
  let rec flatten nodes =
    List.concat_map nodes ~f:(function
      | Element ("b", _, inner) when List.exists inner ~f:is_list_item -> flatten inner
      | node -> [ node ])
  in
  let items, current =
    List.fold (flatten children) ~init:([], None) ~f:(fun (items, current) node ->
        match (node, current) with
        | Element ("li", _, inner), _ ->
            ( Option.value_map current ~default:items ~f:(fun c -> List.rev c :: items),
              Some (List.rev inner) )
        | Text txt, None when is_blank txt -> (items, None)
        | node, current -> (items, Some (node :: Option.value current ~default:[])))
  in
  List.rev (Option.value_map current ~default:items ~f:(fun c -> List.rev c :: items))

type ctx = { resolve : string -> code_ref option; in_anchor : bool }

let rec format ~ctx node =
  match node with
  | Text txt -> escape_text txt
  | Element ("p", _, children) -> format_children ~ctx children ^ "\n\n"
  | Element ("br", _, _) -> "\n\n"
  | Element ("code", _, children) -> format_code ~ctx (children_text children)
  | Element ("a", attrs, children) -> (
      match List.Assoc.find attrs ~equal:String.equal "href" with
      | Some url when not (is_blank url) ->
          let label = format_children ~ctx:{ ctx with in_anchor = true } children in
          if contains_block children || ctx.in_anchor then label
          else if is_blank label then "{:" ^ escape_url url ^ "}"
          else "{{: " ^ escape_url url ^ " }" ^ label ^ "}"
      | _ ->
          let txt = String.strip (children_text children) in
          if (not (String.is_empty txt)) && not (String.exists txt ~f:Char.is_whitespace) then
            format_code ~ctx txt
          else format_children ~ctx children)
  | Element (("i" | "em" | "replaceable" | "title"), _, children) -> styled ~ctx "i" children
  | Element (("b" | "strong"), _, children) -> styled ~ctx "b" children
  | Element ((("ul" | "ol") as kind), _, children) ->
      list ~kind
        (list_items children |> List.map ~f:(fun item -> trim_block (format_children ~ctx item)))
  | Element ("dl", _, children) -> list ~kind:"ul" (format_dl ~ctx children)
  | Element ("pre", _, children) ->
      let txt = children_text children |> String.substr_replace_all ~pattern:"v}" ~with_:"v }" in
      if is_blank txt then "" else "\n{v\n" ^ txt ^ "\nv}\n"
  | Element ("fullname", _, _) -> ""
  | Element (("li" | "note" | "important" | "para" | "u" | "span" | "div" | "body"), _, children) ->
      format_children ~ctx children
  | Element (name, _, children) ->
      (* AWS docs write placeholders such as <region> in plain text; the HTML parser turns them
         into elements, so put the placeholder back. *)
      "<" ^ name ^ ">" ^ format_children ~ctx children

and format_children ~ctx children = children |> List.map ~f:(format ~ctx) |> String.concat ~sep:""

and format_code ~ctx txt =
  let code name = if is_blank name then "" else "[" ^ escape_code name ^ "]" in
  match ctx.resolve (String.strip txt) with
  | Some { reference = Some reference; _ } when not ctx.in_anchor -> "{!" ^ reference ^ "}"
  | Some { name; _ } -> code name
  | None -> code txt

and styled ~ctx style children =
  let txt = format_children ~ctx children in
  if is_blank txt || contains_block children then txt else "{" ^ style ^ " " ^ txt ^ "}"

and list ~kind items =
  match List.filter items ~f:(fun item -> not (is_blank item)) with
  | [] -> ""
  | items ->
      "\n{" ^ kind ^ " "
      ^ String.concat ~sep:" " (List.map items ~f:(fun i -> "{- " ^ i ^ "}"))
      ^ "}\n"

(** Render a definition list as a bulleted list of "{b term} definition" items. *)
and format_dl ~ctx children =
  let format_group (terms, definitions) =
    let terms =
      List.rev terms
      |> List.filter_map ~f:(fun (nodes, txt) ->
          if is_blank txt then None
          else if contains_block nodes then Some txt
          else Some ("{b " ^ txt ^ "}"))
    in
    let definitions = List.rev definitions |> List.filter ~f:(fun d -> not (is_blank d)) in
    let body =
      match definitions with
      | [ definition ] -> definition
      | definitions -> list ~kind:"ul" definitions
    in
    String.concat ~sep:" / " terms ^ " " ^ body
  in
  let format_nodes nodes = trim_block (format_children ~ctx nodes) in
  let groups, current =
    List.fold children
      ~init:([], ([], []))
      ~f:(fun (groups, (terms, definitions)) node ->
        match node with
        | Element ("dt", _, nodes) ->
            let groups, terms =
              if List.is_empty definitions then (groups, terms)
              else ((terms, definitions) :: groups, [])
            in
            (groups, ((nodes, format_nodes nodes) :: terms, []))
        | Element ("dd", _, nodes) -> (groups, (terms, format_nodes nodes :: definitions))
        | Text txt when is_blank txt -> (groups, (terms, definitions))
        | node -> (groups, (terms, format_nodes [ node ] :: definitions)))
  in
  current :: groups
  |> List.filter ~f:(fun (terms, definitions) ->
      not (List.is_empty terms && List.is_empty definitions))
  |> List.rev_map ~f:format_group |> List.map ~f:trim_block

let rec body_children = function
  | Element ("body", _, children) -> Some children
  | Element (_, _, children) -> List.find_map children ~f:body_children
  | Text _ -> None

(** Convert an AWS HTML documentation string to odoc markup. [resolve] maps the contents of a
    [<code>] span (or of an [<a>] without [href]) to the generated OCaml item it names. *)
let html_to_odoc ?(resolve = fun _ -> None) html =
  let tree = html_to_tree ("<body>" ^ html ^ "</body>") in
  body_children tree |> Option.value ~default:[ tree ]
  |> format_children ~ctx:{ resolve; in_anchor = false }
  |> String.strip
