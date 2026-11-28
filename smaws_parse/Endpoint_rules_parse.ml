(** Parse the [smithy.rules#*] traits into {!Smithy_ast.Endpoint_rules}. These parsers work on the
    raw JSON tree because rule and parameter order is significant and {!Json.Decode.parseRecord}
    does not preserve it. *)

open Base
open Smithy_ast.Endpoint_rules

type error = Json.Decode.jsonParseError

let ( let* ) r f = Result.bind r ~f
let ( let+ ) r f = Result.map r ~f
let fail path msg : ('a, error) Result.t = Error (Json.Decode.CustomError (path ^ ": " ^ msg))

let all_map ~path ~f items =
  List.mapi items ~f:(fun i item -> f ~path:(Printf.sprintf "%s[%d]" path i) item) |> Result.all

let all_assoc ~path ~f items =
  List.map items ~f:(fun (key, value) ->
      let+ value = f ~path:(path ^ "." ^ key) value in
      (key, value))
  |> Result.all

let assoc ~path (json : Yojson.Safe.t) =
  match json with `Assoc fields -> Ok fields | _ -> fail path "expected an object"

let member name fields = List.Assoc.find fields ~equal:String.equal name

let required_member ~path name fields =
  member name fields |> Result.of_option ~error:(Json.Decode.NoValueError (path ^ "." ^ name))

let transpose = function None -> Ok None | Some r -> Result.map r ~f:Option.some
let to_string ~path = function `String s -> Ok s | _ -> fail path "expected a string"
let to_bool ~path = function `Bool b -> Ok b | _ -> fail path "expected a boolean"
let to_list ~path = function `List l -> Ok l | _ -> fail path "expected an array"

let optional_string ~path name fields =
  member name fields |> Option.map ~f:(to_string ~path:(path ^ "." ^ name)) |> transpose

let parse_path ~path s =
  let segment piece =
    match String.lsplit2 piece ~on:'[' with
    | None -> Ok [ Field piece ]
    | Some (name, indices) ->
        let fields = if String.is_empty name then [] else [ Field name ] in
        let* indices =
          String.split indices ~on:'['
          |> List.map ~f:(fun index ->
              String.chop_suffix index ~suffix:"]"
              |> Option.bind ~f:Int.of_string_opt
              |> Option.map ~f:(fun i -> Index i)
              |> Result.of_option ~error:(Json.Decode.CustomError (path ^ ": bad path " ^ s)))
          |> Result.all
        in
        Ok (fields @ indices)
  in
  String.split s ~on:'.' |> List.map ~f:segment |> Result.all |> Result.map ~f:List.concat

let parse_template ~path s =
  let len = String.length s in
  let buffer = Buffer.create len in
  let flush parts =
    if Buffer.length buffer = 0 then parts
    else (
      let literal = Buffer.contents buffer in
      Buffer.clear buffer;
      Literal literal :: parts)
  in
  let rec loop i parts =
    if i >= len then Ok (List.rev (flush parts))
    else (
      match s.[i] with
      | ('{' | '}') as c when i + 1 < len && Char.equal s.[i + 1] c ->
          Buffer.add_char buffer c;
          loop (i + 2) parts
      | '{' ->
          let* close =
            String.index_from s i '}'
            |> Result.of_option ~error:(Json.Decode.CustomError (path ^ ": unclosed { in " ^ s))
          in
          let var = String.sub s ~pos:(i + 1) ~len:(close - i - 1) in
          let* part =
            match String.lsplit2 var ~on:'#' with
            | None -> Ok (Var (var, []))
            | Some (name, attr) ->
                let+ segments = parse_path ~path attr in
                Var (name, segments)
          in
          loop (close + 1) (part :: flush parts)
      | c ->
          Buffer.add_char buffer c;
          loop (i + 1) parts)
  in
  loop 0 []

let rec parse_expr ~path (json : Yojson.Safe.t) =
  match json with
  | `Bool b -> Ok (Bool b)
  | `Int i -> Ok (Int i)
  | `String s -> parse_template ~path s |> Result.map ~f:(fun t -> String t)
  | `Assoc fields -> (
      match (member "ref" fields, member "fn" fields) with
      | Some name, _ -> to_string ~path name |> Result.map ~f:(fun name -> Ref name)
      | None, Some fn -> parse_call ~path fn fields
      | None, None -> fail path "expected a reference or a function call")
  | _ -> fail path "unsupported expression"

and parse_call ~path fn fields =
  let* fn = to_string ~path fn in
  let* argv = required_member ~path "argv" fields in
  let* argv = to_list ~path argv in
  let* args = all_map ~path:(path ^ ".argv") argv ~f:(fun ~path arg -> parse_expr ~path arg) in
  match (fn, args, argv) with
  | "getAttr", [ target; _ ], [ _; `String attr ] ->
      let+ segments = parse_path ~path attr in
      Get_attr (target, segments)
  | _ -> Ok (Call (fn, args))

let parse_condition ~path json =
  let* fields = assoc ~path json in
  let* expr = parse_expr ~path json in
  let+ assign = optional_string ~path "assign" fields in
  { expr; assign }

let rec parse_property ~path (json : Yojson.Safe.t) =
  match json with
  | `Bool b -> Ok (Property_bool b)
  | `Int i -> Ok (Property_int i)
  | `String s -> parse_template ~path s |> Result.map ~f:(fun t -> Property_string t)
  | `List l -> all_map ~path l ~f:parse_property |> Result.map ~f:(fun l -> Property_list l)
  | `Assoc fields ->
      all_assoc ~path fields ~f:parse_property |> Result.map ~f:(fun l -> Property_object l)
  | _ -> fail path "unsupported endpoint property"

let parse_endpoint ~path json =
  let* fields = assoc ~path json in
  let* url = required_member ~path "url" fields in
  let* url = parse_expr ~path:(path ^ ".url") url in
  let* headers =
    member "headers" fields
    |> Option.value_map ~default:(Ok []) ~f:(fun headers ->
        let path = path ^ ".headers" in
        let* headers = assoc ~path headers in
        all_assoc ~path headers ~f:(fun ~path values ->
            let* values = to_list ~path values in
            all_map ~path values ~f:parse_expr))
  in
  let+ properties =
    member "properties" fields
    |> Option.value_map ~default:(Ok []) ~f:(fun properties ->
        let path = path ^ ".properties" in
        let* properties = assoc ~path properties in
        all_assoc ~path properties ~f:parse_property)
  in
  { url; headers; properties }

let rec parse_rule ~path json =
  let* fields = assoc ~path json in
  let* conditions =
    member "conditions" fields
    |> Option.value_map ~default:(Ok []) ~f:(fun conditions ->
        let path = path ^ ".conditions" in
        let* conditions = to_list ~path conditions in
        all_map ~path conditions ~f:parse_condition)
  in
  let* documentation = optional_string ~path "documentation" fields in
  let* type_ = required_member ~path "type" fields in
  let* type_ = to_string ~path type_ in
  let+ kind =
    match type_ with
    | "endpoint" ->
        let* endpoint = required_member ~path "endpoint" fields in
        parse_endpoint ~path:(path ^ ".endpoint") endpoint
        |> Result.map ~f:(fun endpoint -> Endpoint endpoint)
    | "error" ->
        let* error = required_member ~path "error" fields in
        parse_expr ~path:(path ^ ".error") error |> Result.map ~f:(fun error -> Error error)
    | "tree" ->
        let* rules = required_member ~path "rules" fields in
        parse_rules ~path:(path ^ ".rules") rules |> Result.map ~f:(fun rules -> Tree rules)
    | other -> fail path ("unknown rule type " ^ other)
  in
  { conditions; documentation; kind }

and parse_rules ~path json =
  let* rules = to_list ~path json in
  all_map ~path rules ~f:parse_rule

let parse_parameter_type ~path json =
  let* type_ = to_string ~path json in
  match String.lowercase type_ with
  | "string" -> Ok String_param
  | "boolean" -> Ok Boolean_param
  | "stringarray" -> Ok String_array_param
  | other -> fail path ("unknown parameter type " ^ other)

let parse_parameter_value ~path (json : Yojson.Safe.t) =
  match json with
  | `String s -> Ok (Value_string s)
  | `Bool b -> Ok (Value_bool b)
  | `List l -> all_map ~path l ~f:to_string |> Result.map ~f:(fun l -> Value_string_array l)
  | _ -> fail path "unsupported parameter value"

let parse_parameter ~path (name, json) =
  let* fields = assoc ~path json in
  let* type_ = required_member ~path "type" fields in
  let* type_ = parse_parameter_type ~path type_ in
  let* built_in = optional_string ~path "builtIn" fields in
  let* required =
    member "required" fields
    |> Option.value_map ~default:(Ok false) ~f:(to_bool ~path:(path ^ ".required"))
  in
  let* default =
    member "default" fields
    |> Option.map ~f:(parse_parameter_value ~path:(path ^ ".default"))
    |> transpose
  in
  let+ documentation = optional_string ~path "documentation" fields in
  { name; type_; built_in; required; default; documentation }

let parse_rule_set json =
  let path = "smithy.rules#endpointRuleSet" in
  let* fields = assoc ~path json in
  let* version = required_member ~path "version" fields in
  let* version = to_string ~path version in
  let* parameters =
    member "parameters" fields
    |> Option.value_map ~default:(Ok []) ~f:(fun parameters ->
        let path = path ^ ".parameters" in
        let* parameters = assoc ~path parameters in
        List.map parameters ~f:(fun ((name, _) as p) -> parse_parameter ~path:(path ^ "." ^ name) p)
        |> Result.all)
  in
  let* rules = required_member ~path "rules" fields in
  let+ rules = parse_rules ~path:(path ^ ".rules") rules in
  { version; parameters; rules }

let parse_parameter_values ~path json =
  let* fields = assoc ~path json in
  all_assoc ~path fields ~f:parse_parameter_value

let optional_values ~path name fields =
  member name fields
  |> Option.value_map ~default:(Ok []) ~f:(parse_parameter_values ~path:(path ^ "." ^ name))

let parse_operation_input ~path json =
  let* fields = assoc ~path json in
  let* operation_name = required_member ~path "operationName" fields in
  let* operation_name = to_string ~path operation_name in
  let* built_in_params = optional_values ~path "builtInParams" fields in
  let+ client_params = optional_values ~path "clientParams" fields in
  {
    operation_name;
    operation_params = member "operationParams" fields;
    built_in_params;
    client_params;
  }

let parse_expectation ~path json =
  let* fields = assoc ~path json in
  match (member "error" fields, member "endpoint" fields) with
  | Some error, _ -> to_string ~path error |> Result.map ~f:(fun e -> Expect_error e)
  | None, Some endpoint ->
      let path = path ^ ".endpoint" in
      let* endpoint = assoc ~path endpoint in
      let* url = required_member ~path "url" endpoint in
      let* url = to_string ~path url in
      let+ headers =
        member "headers" endpoint
        |> Option.value_map ~default:(Ok []) ~f:(fun headers ->
            let* headers = assoc ~path headers in
            all_assoc ~path headers ~f:(fun ~path values ->
                let* values = to_list ~path values in
                all_map ~path values ~f:to_string))
      in
      let properties = member "properties" endpoint |> Option.value ~default:(`Assoc []) in
      Expect_endpoint { url; headers; properties }
  | None, None -> fail path "expected an error or an endpoint"

let parse_test_case ~path json =
  let* fields = assoc ~path json in
  let* documentation = optional_string ~path "documentation" fields in
  let* params = optional_values ~path "params" fields in
  let* operation_inputs =
    member "operationInputs" fields
    |> Option.value_map ~default:(Ok []) ~f:(fun inputs ->
        let path = path ^ ".operationInputs" in
        let* inputs = to_list ~path inputs in
        all_map ~path inputs ~f:parse_operation_input)
  in
  let* expect = required_member ~path "expect" fields in
  let+ expect = parse_expectation ~path:(path ^ ".expect") expect in
  { documentation; params; operation_inputs; expect }

let parse_tests json =
  let path = "smithy.rules#endpointTests" in
  let* fields = assoc ~path json in
  let* test_cases = required_member ~path "testCases" fields in
  let path = path ^ ".testCases" in
  let* test_cases = to_list ~path test_cases in
  all_map ~path test_cases ~f:parse_test_case

let parse_client_context_params json =
  let path = "smithy.rules#clientContextParams" in
  let* params = assoc ~path json in
  List.map params ~f:(fun (name, json) ->
      let path = path ^ "." ^ name in
      let* fields = assoc ~path json in
      let* type_ = required_member ~path "type" fields in
      let* type_ = parse_parameter_type ~path type_ in
      let+ documentation = optional_string ~path "documentation" fields in
      ({ name; type_; documentation } : client_context_param))
  |> Result.all
