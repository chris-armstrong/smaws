open Base
module Longident = Ppx_longident

module B = Ppxlib.Ast_builder.Make (struct
  let loc = Location.none
end)

let loc = Location.none
let lident_noloc name = Location.mknoloc (Longident.Lident name)
let lstr_noloc (name : string) = Location.mknoloc name

let make_lident ~names =
  match names with
  | [] -> failwith "Empty list of names"
  | [ name ] -> Longident.Lident name
  | head :: tail ->
      let lident = Longident.Lident head in
      List.fold tail ~init:lident ~f:(fun acc name -> Longident.Ldot (acc, name))

let stri_open names =
  B.pstr_open
    (B.open_infos ~expr:(B.pmod_ident (Location.mknoloc (make_lident ~names))) ~override:Fresh)

let sigi_open names =
  B.psig_open (B.open_infos ~expr:(Location.mknoloc (make_lident ~names)) ~override:Fresh)

let exp_ident name = B.pexp_ident (lident_noloc name)
let exp_str name = B.pexp_constant (Pconst_string (name, loc, None))
let exp_int value = B.pexp_constant (Pconst_integer (value |> Int.to_string, None))

let exp_fun arg_name arg_type exp =
  B.pexp_fun Nolabel None
    (B.ppat_constraint
       (B.ppat_var (Location.mknoloc arg_name))
       (B.ptyp_constr (lident_noloc arg_type) []))
    exp

let exp_fun_with_return_type return_type arg_name arg_type exp =
  let func_param =
    B.pparam_val Nolabel None
      (* (B.ptyp_constr (lident_noloc arg_type) []) *)
      (B.ppat_var (Location.mknoloc arg_name))
  in
  B.pexp_function [ func_param ] (Some return_type) exp

let exp_fun_untyped arg_name exp =
  B.pexp_fun Nolabel None (B.ppat_var (Location.mknoloc arg_name)) exp

let const_str s = B.pexp_constant (Pconst_string (s, loc, None))
let pat_const_str s = B.ppat_constant (Pconst_string (s, loc, None))

(* ppxlib's internal AST predates OCaml 5.4's package types: when metaquot quotes one under OCaml
   5.4, ppxlib >= 0.39 records the difference in a [ppxlib.migration.*] attribute that is copied
   into the AST we build. It is meaningless in generated source, so it is dropped before printing
   to keep the output identical across ppxlib versions. *)
let strip_migration_attributes =
  object
    inherit Ppxlib.Ast_traverse.map as super

    method! attributes attributes =
      super#attributes
        (List.filter attributes ~f:(fun (attribute : Ppxlib.attribute) ->
             not (String.is_prefix attribute.attr_name.txt ~prefix:"ppxlib.migration.")))
  end

let print_structure fmt structure =
  Ppxlib.Pprintast.structure fmt (strip_migration_attributes#structure structure)

let print_signature fmt signature =
  Ppxlib.Pprintast.signature fmt (strip_migration_attributes#signature signature)
