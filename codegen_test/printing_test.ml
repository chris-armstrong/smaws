open Ppxlib

module B = Ast_builder.Make (struct
  let loc = Location.none
end)

(* The attribute ppxlib >= 0.39 adds to package types quoted under OCaml 5.4. *)
let migration_attribute =
  B.attribute
    ~name:(Loc.make ~loc:Location.none "ppxlib.migration.split_package_attributes_5_4")
    ~payload:(PStr [])

let package_binding =
  let loc = Location.none in
  let package_type = [%type: (module Http.Client)] in
  let package_type = { package_type with ptyp_attributes = [ migration_attribute ] } in
  [%stri let http_type : [%t package_type] = (module Mock)]

let contains ~sub s =
  let n = String.length sub in
  let rec loop i = i + n <= String.length s && (String.sub s i n = sub || loop (i + 1)) in
  loop 0

let test_suite =
  [
    ( "migration attributes are not printed",
      `Quick,
      fun () ->
        let raw = Fmt.str "%a" Pprintast.structure [ package_binding ] in
        Alcotest.(check bool)
          "plain printing shows the attribute" true
          (contains ~sub:"ppxlib.migration" raw);
        let printed = Fmt.str "%a" Codegen.Ppx_util.print_structure [ package_binding ] in
        Alcotest.(check bool)
          "no ppxlib.migration attribute" false
          (contains ~sub:"ppxlib.migration" printed);
        Alcotest.(check bool)
          "package type still printed" true
          (contains ~sub:"Http.Client" printed) );
  ]
