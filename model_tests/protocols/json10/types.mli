type farewell = { phrase : Smaws_Lib.Smithy_api.Types.string_ option [@ocaml.doc ""] }
[@@ocaml.doc ""] [@@deriving show, eq]

type dialog = {
  farewell : farewell option; [@ocaml.doc ""]
  greeting : Smaws_Lib.Smithy_api.Types.string_ option; [@ocaml.doc ""]
  language : Smaws_Lib.Smithy_api.Types.string_ option; [@ocaml.doc ""]
}
[@@ocaml.doc ""] [@@deriving show, eq]

type dialog_list = dialog list [@@ocaml.doc ""] [@@deriving show, eq]

type dialog_map = (Smaws_Lib.Smithy_api.Types.string_ * dialog) list
[@@ocaml.doc ""] [@@deriving show, eq]

type top_level = {
  dialog_map : dialog_map option; [@ocaml.doc ""]
  dialog_list : dialog_list option; [@ocaml.doc ""]
  dialog : dialog; [@ocaml.doc ""]
}
[@@ocaml.doc ""] [@@deriving show, eq]

type test_string_map =
  (Smaws_Lib.Smithy_api.Types.string_ * Smaws_Lib.Smithy_api.Types.string_) list
[@@ocaml.doc ""] [@@deriving show, eq]

type test_string_list = Smaws_Lib.Smithy_api.Types.string_ list
[@@ocaml.doc ""] [@@deriving show, eq]

type test_int_enum = TWO [@ocaml.doc ""] | ONE [@ocaml.doc ""]
[@@ocaml.doc ""] [@@deriving show, eq]

type test_enum = BAZ [@ocaml.doc ""] | BAR [@ocaml.doc ""] | FOO [@ocaml.doc ""]
[@@ocaml.doc ""] [@@deriving show, eq]

type simple_scalar_properties_output = {
  double_value : Smaws_Lib.Smithy_api.Types.double option; [@ocaml.doc ""]
  float_value : Smaws_Lib.Smithy_api.Types.float_ option; [@ocaml.doc ""]
}
[@@ocaml.doc ""] [@@deriving show, eq]

type simple_scalar_properties_input = {
  double_value : Smaws_Lib.Smithy_api.Types.double option; [@ocaml.doc ""]
  float_value : Smaws_Lib.Smithy_api.Types.float_ option; [@ocaml.doc ""]
}
[@@ocaml.doc ""] [@@deriving show, eq]

type required_string_map =
  (Smaws_Lib.Smithy_api.Types.string_ * Smaws_Lib.Smithy_api.Types.string_) list
[@@ocaml.doc ""] [@@deriving show, eq]

type required_string_list = Smaws_Lib.Smithy_api.Types.string_ list
[@@ocaml.doc ""] [@@deriving show, eq]

type required_int_enum = TWO [@ocaml.doc ""] | ONE [@ocaml.doc ""]
[@@ocaml.doc ""] [@@deriving show, eq]

type required_enum = BAZ [@ocaml.doc ""] | BAR [@ocaml.doc ""] | FOO [@ocaml.doc ""]
[@@ocaml.doc ""] [@@deriving show, eq]

type no_custom_code_error = { message : Smaws_Lib.Smithy_api.Types.string_ option [@ocaml.doc ""] }
[@@ocaml.doc ""] [@@deriving show, eq]

type custom_code_error = { message : Smaws_Lib.Smithy_api.Types.string_ option [@ocaml.doc ""] }
[@@ocaml.doc ""] [@@deriving show, eq]

type put_with_content_encoding_input = {
  data : Smaws_Lib.Smithy_api.Types.string_ option; [@ocaml.doc ""]
  encoding : Smaws_Lib.Smithy_api.Types.string_ option; [@ocaml.doc ""]
}
[@@ocaml.doc ""] [@@deriving show, eq]

type operation_with_required_members_with_defaults_output = {
  required_int_enum : required_int_enum; [@ocaml.doc ""]
  required_enum : required_enum; [@ocaml.doc ""]
  required_map : required_string_map; [@ocaml.doc ""]
  required_double : Smaws_Lib.Smithy_api.Types.double; [@ocaml.doc ""]
  required_float : Smaws_Lib.Smithy_api.Types.float_; [@ocaml.doc ""]
  required_long : Smaws_Lib.Smithy_api.Types.long; [@ocaml.doc ""]
  required_integer : Smaws_Lib.Smithy_api.Types.integer; [@ocaml.doc ""]
  required_short : Smaws_Lib.Smithy_api.Types.short; [@ocaml.doc ""]
  required_byte : Smaws_Lib.Smithy_api.Types.byte; [@ocaml.doc ""]
  required_blob : Smaws_Lib.Smithy_api.Types.blob; [@ocaml.doc ""]
  required_timestamp : Smaws_Lib.Smithy_api.Types.timestamp; [@ocaml.doc ""]
  required_list : required_string_list; [@ocaml.doc ""]
  required_boolean : Smaws_Lib.Smithy_api.Types.boolean_; [@ocaml.doc ""]
  required_string : Smaws_Lib.Smithy_api.Types.string_; [@ocaml.doc ""]
}
[@@ocaml.doc ""] [@@deriving show, eq]

type operation_with_required_members_output = {
  required_map : required_string_map; [@ocaml.doc ""]
  required_double : Smaws_Lib.Smithy_api.Types.double; [@ocaml.doc ""]
  required_float : Smaws_Lib.Smithy_api.Types.float_; [@ocaml.doc ""]
  required_long : Smaws_Lib.Smithy_api.Types.long; [@ocaml.doc ""]
  required_integer : Smaws_Lib.Smithy_api.Types.integer; [@ocaml.doc ""]
  required_short : Smaws_Lib.Smithy_api.Types.short; [@ocaml.doc ""]
  required_byte : Smaws_Lib.Smithy_api.Types.byte; [@ocaml.doc ""]
  required_blob : Smaws_Lib.Smithy_api.Types.blob; [@ocaml.doc ""]
  required_timestamp : Smaws_Lib.Smithy_api.Types.timestamp; [@ocaml.doc ""]
  required_list : required_string_list; [@ocaml.doc ""]
  required_boolean : Smaws_Lib.Smithy_api.Types.boolean_; [@ocaml.doc ""]
  required_string : Smaws_Lib.Smithy_api.Types.string_; [@ocaml.doc ""]
}
[@@ocaml.doc ""] [@@deriving show, eq]

type operation_with_nested_structure_output = {
  dialog_map : dialog_map option; [@ocaml.doc ""]
  dialog_list : dialog_list option; [@ocaml.doc ""]
  dialog : dialog; [@ocaml.doc ""]
}
[@@ocaml.doc ""] [@@deriving show, eq]

type operation_with_nested_structure_input = { top_level : top_level [@ocaml.doc ""] }
[@@ocaml.doc ""] [@@deriving show, eq]

type operation_with_defaults_output = {
  zero_double : Smaws_Lib.Smithy_api.Types.double option; [@ocaml.doc ""]
  zero_float : Smaws_Lib.Smithy_api.Types.float_ option; [@ocaml.doc ""]
  zero_long : Smaws_Lib.Smithy_api.Types.long option; [@ocaml.doc ""]
  zero_integer : Smaws_Lib.Smithy_api.Types.integer option; [@ocaml.doc ""]
  zero_short : Smaws_Lib.Smithy_api.Types.short option; [@ocaml.doc ""]
  zero_byte : Smaws_Lib.Smithy_api.Types.byte option; [@ocaml.doc ""]
  empty_blob : Smaws_Lib.Smithy_api.Types.blob option; [@ocaml.doc ""]
  false_boolean : Smaws_Lib.Smithy_api.Types.boolean_ option; [@ocaml.doc ""]
  empty_string : Smaws_Lib.Smithy_api.Types.string_ option; [@ocaml.doc ""]
  default_int_enum : test_int_enum option; [@ocaml.doc ""]
  default_enum : test_enum option; [@ocaml.doc ""]
  default_map : test_string_map option; [@ocaml.doc ""]
  default_double : Smaws_Lib.Smithy_api.Types.double option; [@ocaml.doc ""]
  default_float : Smaws_Lib.Smithy_api.Types.float_ option; [@ocaml.doc ""]
  default_long : Smaws_Lib.Smithy_api.Types.long option; [@ocaml.doc ""]
  default_integer : Smaws_Lib.Smithy_api.Types.integer option; [@ocaml.doc ""]
  default_short : Smaws_Lib.Smithy_api.Types.short option; [@ocaml.doc ""]
  default_byte : Smaws_Lib.Smithy_api.Types.byte option; [@ocaml.doc ""]
  default_blob : Smaws_Lib.Smithy_api.Types.blob option; [@ocaml.doc ""]
  default_timestamp : Smaws_Lib.Smithy_api.Types.timestamp option; [@ocaml.doc ""]
  default_null_document : Smaws_Lib.Smithy_api.Types.document option; [@ocaml.doc ""]
  default_document_list : Smaws_Lib.Smithy_api.Types.document option; [@ocaml.doc ""]
  default_document_boolean : Smaws_Lib.Smithy_api.Types.document option; [@ocaml.doc ""]
  default_document_string : Smaws_Lib.Smithy_api.Types.document option; [@ocaml.doc ""]
  default_document_map : Smaws_Lib.Smithy_api.Types.document option; [@ocaml.doc ""]
  default_list : test_string_list option; [@ocaml.doc ""]
  default_boolean : Smaws_Lib.Smithy_api.Types.boolean_ option; [@ocaml.doc ""]
  default_string : Smaws_Lib.Smithy_api.Types.string_ option; [@ocaml.doc ""]
}
[@@ocaml.doc ""] [@@deriving show, eq]

type defaults = {
  zero_double : Smaws_Lib.Smithy_api.Types.double option; [@ocaml.doc ""]
  zero_float : Smaws_Lib.Smithy_api.Types.float_ option; [@ocaml.doc ""]
  zero_long : Smaws_Lib.Smithy_api.Types.long option; [@ocaml.doc ""]
  zero_integer : Smaws_Lib.Smithy_api.Types.integer option; [@ocaml.doc ""]
  zero_short : Smaws_Lib.Smithy_api.Types.short option; [@ocaml.doc ""]
  zero_byte : Smaws_Lib.Smithy_api.Types.byte option; [@ocaml.doc ""]
  empty_blob : Smaws_Lib.Smithy_api.Types.blob option; [@ocaml.doc ""]
  false_boolean : Smaws_Lib.Smithy_api.Types.boolean_ option; [@ocaml.doc ""]
  empty_string : Smaws_Lib.Smithy_api.Types.string_ option; [@ocaml.doc ""]
  default_int_enum : test_int_enum option; [@ocaml.doc ""]
  default_enum : test_enum option; [@ocaml.doc ""]
  default_map : test_string_map option; [@ocaml.doc ""]
  default_double : Smaws_Lib.Smithy_api.Types.double option; [@ocaml.doc ""]
  default_float : Smaws_Lib.Smithy_api.Types.float_ option; [@ocaml.doc ""]
  default_long : Smaws_Lib.Smithy_api.Types.long option; [@ocaml.doc ""]
  default_integer : Smaws_Lib.Smithy_api.Types.integer option; [@ocaml.doc ""]
  default_short : Smaws_Lib.Smithy_api.Types.short option; [@ocaml.doc ""]
  default_byte : Smaws_Lib.Smithy_api.Types.byte option; [@ocaml.doc ""]
  default_blob : Smaws_Lib.Smithy_api.Types.blob option; [@ocaml.doc ""]
  default_timestamp : Smaws_Lib.Smithy_api.Types.timestamp option; [@ocaml.doc ""]
  default_null_document : Smaws_Lib.Smithy_api.Types.document option; [@ocaml.doc ""]
  default_document_list : Smaws_Lib.Smithy_api.Types.document option; [@ocaml.doc ""]
  default_document_boolean : Smaws_Lib.Smithy_api.Types.document option; [@ocaml.doc ""]
  default_document_string : Smaws_Lib.Smithy_api.Types.document option; [@ocaml.doc ""]
  default_document_map : Smaws_Lib.Smithy_api.Types.document option; [@ocaml.doc ""]
  default_list : test_string_list option; [@ocaml.doc ""]
  default_boolean : Smaws_Lib.Smithy_api.Types.boolean_ option; [@ocaml.doc ""]
  default_string : Smaws_Lib.Smithy_api.Types.string_ option; [@ocaml.doc ""]
}
[@@ocaml.doc ""] [@@deriving show, eq]

type client_optional_defaults = {
  member : Smaws_Lib.Smithy_api.Types.integer option; [@ocaml.doc ""]
}
[@@ocaml.doc ""] [@@deriving show, eq]

type operation_with_defaults_input = {
  other_top_level_default : Smaws_Lib.Smithy_api.Types.integer option; [@ocaml.doc ""]
  top_level_default : Smaws_Lib.Smithy_api.Types.string_ option; [@ocaml.doc ""]
  client_optional_defaults : client_optional_defaults option; [@ocaml.doc ""]
  defaults : defaults option; [@ocaml.doc ""]
}
[@@ocaml.doc ""] [@@deriving show, eq]

type no_input_and_output_output = unit [@@ocaml.doc ""] [@@deriving show, eq]

type my_union =
  | StructureValue of Shared.Types.greeting_struct [@ocaml.doc ""]
  | MapValue of Shared.Types.string_map [@ocaml.doc ""]
  | ListValue of Shared.Types.string_list [@ocaml.doc ""]
  | IntEnumValue of Shared.Types.integer_enum [@ocaml.doc ""]
  | EnumValue of Shared.Types.foo_enum [@ocaml.doc ""]
  | TimestampValue of Smaws_Lib.Smithy_api.Types.timestamp [@ocaml.doc ""]
  | BlobValue of Smaws_Lib.Smithy_api.Types.blob [@ocaml.doc ""]
  | NumberValue of Smaws_Lib.Smithy_api.Types.integer [@ocaml.doc ""]
  | BooleanValue of Smaws_Lib.Smithy_api.Types.boolean_ [@ocaml.doc ""]
  | StringValue of Smaws_Lib.Smithy_api.Types.string_ [@ocaml.doc ""]
[@@ocaml.doc "A union with a representative set of types for members."] [@@deriving show, eq]

type json_unions_output = { contents : my_union option [@ocaml.doc ""] }
[@@ocaml.doc ""] [@@deriving show, eq]

type json_unions_input = { contents : my_union option [@ocaml.doc ""] }
[@@ocaml.doc ""] [@@deriving show, eq]

type invalid_greeting = { message : Smaws_Lib.Smithy_api.Types.string_ option [@ocaml.doc ""] }
[@@ocaml.doc "This error is thrown when an invalid greeting value is provided."]
[@@deriving show, eq]

type foo_error = unit [@@ocaml.doc ""] [@@deriving show, eq]

type complex_nested_error_data = { foo : Smaws_Lib.Smithy_api.Types.string_ option [@ocaml.doc ""] }
[@@ocaml.doc ""] [@@deriving show, eq]

type complex_error = {
  nested : complex_nested_error_data option; [@ocaml.doc ""]
  top_level : Smaws_Lib.Smithy_api.Types.string_ option; [@ocaml.doc ""]
}
[@@ocaml.doc "This error is thrown when a request is invalid."] [@@deriving show, eq]

type greeting_with_errors_output = {
  greeting : Smaws_Lib.Smithy_api.Types.string_ option; [@ocaml.doc ""]
}
[@@ocaml.doc ""] [@@deriving show, eq]

type greeting_with_errors_input = {
  greeting : Smaws_Lib.Smithy_api.Types.string_ option; [@ocaml.doc ""]
}
[@@ocaml.doc ""] [@@deriving show, eq]

type endpoint_with_host_label_operation_input = {
  label : Smaws_Lib.Smithy_api.Types.string_; [@ocaml.doc ""]
}
[@@ocaml.doc ""] [@@deriving show, eq]

type empty_input_and_empty_output_output = unit [@@ocaml.doc ""] [@@deriving show, eq]

type empty_input_and_empty_output_input = unit [@@ocaml.doc ""] [@@deriving show, eq]

type content_type_parameters_output = unit [@@ocaml.doc ""] [@@deriving show, eq]

type content_type_parameters_input = {
  value : Smaws_Lib.Smithy_api.Types.integer option; [@ocaml.doc ""]
}
[@@ocaml.doc ""] [@@deriving show, eq]
