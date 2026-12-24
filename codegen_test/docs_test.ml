open Smaws_parse.Html

let mydom = (module BasicDom : Alcotest.TESTABLE with type t = BasicDom.t)
let check_odoc name expected input = Alcotest.(check string) name expected (html_to_odoc input)

let test_text () =
  check_odoc "processes text correctly"
    "All text nodes with unnecessary * line breaks * and tabs are cleaned up\n\n\
     and [code is formatted as code]\n\n\n\
     {v\n\
     but pre blocks\n\
     \tare left alone\n\
     v}"
    ("<p> All text nodes\r\n\
      with unnecessary\r\n\
      \t* line breaks\r\n\
      * and tabs\r\n\
      are cleaned up</p><p>and <code>code is formatted as code</code></p>"
   ^ "<pre>but pre blocks\n\tare left alone</pre>")

let test_formatting () =
  check_odoc "formats bold italic" "This is {b some bold text} and {i italics}"
    "<p>This is <b>some bold text</b> and <i>italics</i></p>"

let test_unordered_list () =
  check_odoc "formats unordered lists" "{ul {- Item A} {- {b Item B}}}"
    "<ul><li>Item A</li><li><b>Item B</b></li></ul>"

let test_list_after_text () =
  check_odoc "lists start on their own line" "Values:\n{ul {- A} {- B}}\nafter"
    "Values:<ul><li>A</li><li>B</li></ul>after"

let test_list_stray_nodes () =
  check_odoc "stray nodes join the previous item" "{ul {- [PENDING] trailing} {- [SUCCESS]}}"
    "<ul> <li><code>PENDING</code></li> trailing <li><code>SUCCESS</code></li></ul>"

let test_nested_list () =
  check_odoc "nested lists" "{ul {- Outer\n\n\n{ul {- Inner}}}}"
    "<ul><li><p>Outer</p><ul><li>Inner</li></ul></li></ul>"

let test_dl () =
  check_odoc "definition lists"
    "{ul {- {b Term} Definition} {- {b A} / {b B} \n{ul {- One} {- Two}}}}"
    "<dl><dt>Term</dt><dd>Definition</dd><dt>A</dt><dt>B</dt><dd>One</dd><dd>Two</dd></dl>"

let test_link () =
  check_odoc "correctly renders links"
    "It correctly transforms {{: https://www.example.com }a link containing} something."
    "<p>It correctly transforms <a href=\"https://www.example.com\">a link containing</a> \
     something.</p>"

let test_empty_markup () =
  check_odoc "drops empty markup" "a link and b  c d"
    "<p><a href=\"\">a link</a> and <b></b>b <i> </i>c <code></code>d<ul></ul></p>"

let test_link_without_label () =
  check_odoc "link without a label" "See {:https://example.com}"
    "See <a href=\"https://example.com\"></a>"

let test_block_in_bold () =
  check_odoc "no bold around block content" "Intro\n{ul {- item}}"
    "<b>Intro<ul><li>item</li></ul></b>"

let test_escaping () =
  check_odoc "escapes odoc markup" "Use \\{x\\} and \\[y\\] \\@z and [a\\[0\\]] and [C:\\ ]"
    "Use {x} and [y] @z and <code>a[0]</code> and <code>C:\\</code>"

let test_multiline_code () = check_odoc "code is kept on one line" "[a b]" "<code>a\n\nb</code>"

let test_placeholders () =
  check_odoc "keeps placeholders and drops fullname" "arn:aws:<region>:x"
    "<fullname>Service</fullname>arn:aws:<region>:x"

let test_multi_paragraphs () =
  check_odoc "correct renders multiple paragraphs" "This is {b line 1}\n\nand this is line 2"
    "<p>This is <b>line 1</b></p><p>and this is line 2</p>"

let resolve = function
  | "ConsistentRead" ->
      Some { reference = Some "type-input.consistent_read"; name = "consistent_read" }
  | "Table" -> Some { reference = Some "type-table"; name = "Table" }
  | _ -> None

let test_references () =
  Alcotest.(check string)
    "emits references"
    "Set {!type-input.consistent_read}, see {!type-table} and {!type-table} but not [Other]"
    (html_to_odoc ~resolve
       "Set <code>ConsistentRead</code>, see <a>Table</a> and <code> Table </code> but not \
        <code>Other</code>")

let test_no_reference_in_link () =
  Alcotest.(check string)
    "no reference inside a link" "{{: https://x }[consistent_read] and [Table]}"
    (html_to_odoc ~resolve
       "<a href=\"https://x\"><code>ConsistentRead</code> and <code>Table</code></a>")

let doc_env scope =
  let open Smithy_ast in
  let shape name descriptor = Dependencies.{ name; descriptor; targets = []; recursWith = None } in
  let member name = Shape.{ name; target = "smithy.api#String"; traits = None } in
  let structure members =
    Shape.StructureShape { traits = None; members = List.map member members }
  in
  Codegen.Docs.make_env ~scope ~operation_names:[ "com.amazonaws.ex#GetItem" ]
    [
      shape "com.amazonaws.ex#GetItemInput" (structure [ "ConsistentRead"; "TableName" ]);
      shape "com.amazonaws.ex#GetItemOutput" (structure [ "Item"; "TableName" ]);
      shape "com.amazonaws.ex#TableName" (Shape.StringShape { traits = None });
    ]

let code_doc txt =
  [
    Smithy_ast.Trait.DocumentationTrait
      ("<p>" ^ String.concat " " (List.map (fun c -> "<code>" ^ c ^ "</code>") txt) ^ "</p>");
  ]

let test_operation_references () =
  Alcotest.(check string)
    "operation docs refer through Types; input members win"
    "{!module-GetItem} {!Types.type-get_item_input.consistent_read} \
     {!Types.type-get_item_input.table_name} {!Types.type-get_item_output.item} [Unknown]"
    (Codegen.Docs.convert_docs ~env:(doc_env In_operations)
       ~members_of:[ "com.amazonaws.ex#GetItemInput"; "com.amazonaws.ex#GetItemOutput" ]
       (Some (code_doc [ "GetItem"; "ConsistentRead"; "TableName"; "Item"; "Unknown" ])))

let test_type_references () =
  Alcotest.(check string)
    "type docs refer locally; operations are not linked" "[GetItem] {!type-table_name} [Item]"
    (Codegen.Docs.convert_docs ~env:(doc_env In_types) ~members_of:[]
       (Some (code_doc [ "GetItem"; "TableName"; "Item" ])))

let test_suite =
  Alcotest.
    [
      test_case "Processes text correctly" `Quick test_text;
      test_case "Converts formatting" `Quick test_formatting;
      test_case "Unordered list" `Quick test_unordered_list;
      test_case "List after text" `Quick test_list_after_text;
      test_case "List with stray nodes" `Quick test_list_stray_nodes;
      test_case "Nested list" `Quick test_nested_list;
      test_case "Definition list" `Quick test_dl;
      test_case "Simple link" `Quick test_link;
      test_case "Empty markup" `Quick test_empty_markup;
      test_case "Link without label" `Quick test_link_without_label;
      test_case "Block inside bold" `Quick test_block_in_bold;
      test_case "Escaping" `Quick test_escaping;
      test_case "Multi-line code" `Quick test_multiline_code;
      test_case "Placeholders" `Quick test_placeholders;
      test_case "Multiple paragraphs" `Quick test_multi_paragraphs;
      test_case "References" `Quick test_references;
      test_case "No reference in link" `Quick test_no_reference_in_link;
      test_case "Operation references" `Quick test_operation_references;
      test_case "Type references" `Quick test_type_references;
    ]
