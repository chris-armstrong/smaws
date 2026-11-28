(** Typed form of the [smithy.rules#endpointRuleSet] and [smithy.rules#endpointTests] traits. *)

open Base

type path_segment = Field of string | Index of int [@@deriving show, equal]

(** A string literal in a rule set is a template: [{Var}] and [{Var#path}] are substituted. *)
type template_part = Literal of string | Var of string * path_segment list
[@@deriving show, equal]

type template = template_part list [@@deriving show, equal]

type expr =
  | Bool of bool
  | Int of int
  | String of template
  | Ref of string
  | Get_attr of expr * path_segment list
  | Call of string * expr list
[@@deriving show, equal]

type condition = { expr : expr; assign : string option } [@@deriving show, equal]

(** Endpoint properties are arbitrary JSON in which strings are templates. *)
type property =
  | Property_bool of bool
  | Property_int of int
  | Property_string of template
  | Property_list of property list
  | Property_object of (string * property) list
[@@deriving show, equal]

type endpoint = {
  url : expr;
  headers : (string * expr list) list;
  properties : (string * property) list;
}
[@@deriving show, equal]

type rule = { conditions : condition list; documentation : string option; kind : rule_kind }
and rule_kind = Endpoint of endpoint | Error of expr | Tree of rule list [@@deriving show, equal]

type parameter_type = String_param | Boolean_param | String_array_param [@@deriving show, equal]

type parameter_value =
  | Value_string of string
  | Value_bool of bool
  | Value_string_array of string list
[@@deriving show, equal]

type parameter = {
  name : string;
  type_ : parameter_type;
  built_in : string option;
  required : bool;
  default : parameter_value option;
  documentation : string option;
}
[@@deriving show, equal]

type rule_set = { version : string; parameters : parameter list; rules : rule list }
[@@deriving show, equal]

type test_expectation =
  | Expect_error of string
  | Expect_endpoint of {
      url : string;
      headers : (string * string list) list;
      properties : Yojson.Safe.t;
    }
[@@deriving show, equal]

type operation_input = {
  operation_name : string;
  operation_params : Yojson.Safe.t option;
  built_in_params : (string * parameter_value) list;
  client_params : (string * parameter_value) list;
}
[@@deriving show, equal]

type test_case = {
  documentation : string option;
  params : (string * parameter_value) list;
  operation_inputs : operation_input list;
  expect : test_expectation;
}
[@@deriving show, equal]

type client_context_param = { name : string; type_ : parameter_type; documentation : string option }
[@@deriving show, equal]
