open Types

val make_farewell : ?phrase:Smaws_Lib.Smithy_api.Types.string_ -> unit -> farewell

val make_dialog :
  ?farewell:farewell ->
  ?greeting:Smaws_Lib.Smithy_api.Types.string_ ->
  ?language:Smaws_Lib.Smithy_api.Types.string_ ->
  unit ->
  dialog

val make_top_level :
  ?dialog_map:dialog_map -> ?dialog_list:dialog_list -> dialog:dialog -> unit -> top_level

val make_simple_scalar_properties_output :
  ?double_value:Smaws_Lib.Smithy_api.Types.double ->
  ?float_value:Smaws_Lib.Smithy_api.Types.float_ ->
  unit ->
  simple_scalar_properties_output

val make_simple_scalar_properties_input :
  ?double_value:Smaws_Lib.Smithy_api.Types.double ->
  ?float_value:Smaws_Lib.Smithy_api.Types.float_ ->
  unit ->
  simple_scalar_properties_input

val make_put_with_content_encoding_input :
  ?data:Smaws_Lib.Smithy_api.Types.string_ ->
  ?encoding:Smaws_Lib.Smithy_api.Types.string_ ->
  unit ->
  put_with_content_encoding_input

val make_operation_with_required_members_with_defaults_output :
  required_int_enum:required_int_enum ->
  required_enum:required_enum ->
  required_map:required_string_map ->
  required_double:Smaws_Lib.Smithy_api.Types.double ->
  required_float:Smaws_Lib.Smithy_api.Types.float_ ->
  required_long:Smaws_Lib.Smithy_api.Types.long ->
  required_integer:Smaws_Lib.Smithy_api.Types.integer ->
  required_short:Smaws_Lib.Smithy_api.Types.short ->
  required_byte:Smaws_Lib.Smithy_api.Types.byte ->
  required_blob:Smaws_Lib.Smithy_api.Types.blob ->
  required_timestamp:Smaws_Lib.Smithy_api.Types.timestamp ->
  required_list:required_string_list ->
  required_boolean:Smaws_Lib.Smithy_api.Types.boolean_ ->
  required_string:Smaws_Lib.Smithy_api.Types.string_ ->
  unit ->
  operation_with_required_members_with_defaults_output

val make_operation_with_required_members_output :
  required_map:required_string_map ->
  required_double:Smaws_Lib.Smithy_api.Types.double ->
  required_float:Smaws_Lib.Smithy_api.Types.float_ ->
  required_long:Smaws_Lib.Smithy_api.Types.long ->
  required_integer:Smaws_Lib.Smithy_api.Types.integer ->
  required_short:Smaws_Lib.Smithy_api.Types.short ->
  required_byte:Smaws_Lib.Smithy_api.Types.byte ->
  required_blob:Smaws_Lib.Smithy_api.Types.blob ->
  required_timestamp:Smaws_Lib.Smithy_api.Types.timestamp ->
  required_list:required_string_list ->
  required_boolean:Smaws_Lib.Smithy_api.Types.boolean_ ->
  required_string:Smaws_Lib.Smithy_api.Types.string_ ->
  unit ->
  operation_with_required_members_output

val make_operation_with_nested_structure_output :
  ?dialog_map:dialog_map ->
  ?dialog_list:dialog_list ->
  dialog:dialog ->
  unit ->
  operation_with_nested_structure_output

val make_operation_with_nested_structure_input :
  top_level:top_level -> unit -> operation_with_nested_structure_input

val make_operation_with_defaults_output :
  ?zero_double:Smaws_Lib.Smithy_api.Types.double ->
  ?zero_float:Smaws_Lib.Smithy_api.Types.float_ ->
  ?zero_long:Smaws_Lib.Smithy_api.Types.long ->
  ?zero_integer:Smaws_Lib.Smithy_api.Types.integer ->
  ?zero_short:Smaws_Lib.Smithy_api.Types.short ->
  ?zero_byte:Smaws_Lib.Smithy_api.Types.byte ->
  ?empty_blob:Smaws_Lib.Smithy_api.Types.blob ->
  ?false_boolean:Smaws_Lib.Smithy_api.Types.boolean_ ->
  ?empty_string:Smaws_Lib.Smithy_api.Types.string_ ->
  ?default_int_enum:test_int_enum ->
  ?default_enum:test_enum ->
  ?default_map:test_string_map ->
  ?default_double:Smaws_Lib.Smithy_api.Types.double ->
  ?default_float:Smaws_Lib.Smithy_api.Types.float_ ->
  ?default_long:Smaws_Lib.Smithy_api.Types.long ->
  ?default_integer:Smaws_Lib.Smithy_api.Types.integer ->
  ?default_short:Smaws_Lib.Smithy_api.Types.short ->
  ?default_byte:Smaws_Lib.Smithy_api.Types.byte ->
  ?default_blob:Smaws_Lib.Smithy_api.Types.blob ->
  ?default_timestamp:Smaws_Lib.Smithy_api.Types.timestamp ->
  ?default_null_document:Smaws_Lib.Smithy_api.Types.document ->
  ?default_document_list:Smaws_Lib.Smithy_api.Types.document ->
  ?default_document_boolean:Smaws_Lib.Smithy_api.Types.document ->
  ?default_document_string:Smaws_Lib.Smithy_api.Types.document ->
  ?default_document_map:Smaws_Lib.Smithy_api.Types.document ->
  ?default_list:test_string_list ->
  ?default_boolean:Smaws_Lib.Smithy_api.Types.boolean_ ->
  ?default_string:Smaws_Lib.Smithy_api.Types.string_ ->
  unit ->
  operation_with_defaults_output

val make_defaults :
  ?zero_double:Smaws_Lib.Smithy_api.Types.double ->
  ?zero_float:Smaws_Lib.Smithy_api.Types.float_ ->
  ?zero_long:Smaws_Lib.Smithy_api.Types.long ->
  ?zero_integer:Smaws_Lib.Smithy_api.Types.integer ->
  ?zero_short:Smaws_Lib.Smithy_api.Types.short ->
  ?zero_byte:Smaws_Lib.Smithy_api.Types.byte ->
  ?empty_blob:Smaws_Lib.Smithy_api.Types.blob ->
  ?false_boolean:Smaws_Lib.Smithy_api.Types.boolean_ ->
  ?empty_string:Smaws_Lib.Smithy_api.Types.string_ ->
  ?default_int_enum:test_int_enum ->
  ?default_enum:test_enum ->
  ?default_map:test_string_map ->
  ?default_double:Smaws_Lib.Smithy_api.Types.double ->
  ?default_float:Smaws_Lib.Smithy_api.Types.float_ ->
  ?default_long:Smaws_Lib.Smithy_api.Types.long ->
  ?default_integer:Smaws_Lib.Smithy_api.Types.integer ->
  ?default_short:Smaws_Lib.Smithy_api.Types.short ->
  ?default_byte:Smaws_Lib.Smithy_api.Types.byte ->
  ?default_blob:Smaws_Lib.Smithy_api.Types.blob ->
  ?default_timestamp:Smaws_Lib.Smithy_api.Types.timestamp ->
  ?default_null_document:Smaws_Lib.Smithy_api.Types.document ->
  ?default_document_list:Smaws_Lib.Smithy_api.Types.document ->
  ?default_document_boolean:Smaws_Lib.Smithy_api.Types.document ->
  ?default_document_string:Smaws_Lib.Smithy_api.Types.document ->
  ?default_document_map:Smaws_Lib.Smithy_api.Types.document ->
  ?default_list:test_string_list ->
  ?default_boolean:Smaws_Lib.Smithy_api.Types.boolean_ ->
  ?default_string:Smaws_Lib.Smithy_api.Types.string_ ->
  unit ->
  defaults

val make_client_optional_defaults :
  ?member:Smaws_Lib.Smithy_api.Types.integer -> unit -> client_optional_defaults

val make_operation_with_defaults_input :
  ?other_top_level_default:Smaws_Lib.Smithy_api.Types.integer ->
  ?top_level_default:Smaws_Lib.Smithy_api.Types.string_ ->
  ?client_optional_defaults:client_optional_defaults ->
  ?defaults:defaults ->
  unit ->
  operation_with_defaults_input

val make_no_input_and_output_output : unit -> unit
val make_json_unions_output : ?contents:my_union -> unit -> json_unions_output
val make_json_unions_input : ?contents:my_union -> unit -> json_unions_input

val make_complex_nested_error_data :
  ?foo:Smaws_Lib.Smithy_api.Types.string_ -> unit -> complex_nested_error_data

val make_greeting_with_errors_output :
  ?greeting:Smaws_Lib.Smithy_api.Types.string_ -> unit -> greeting_with_errors_output

val make_greeting_with_errors_input :
  ?greeting:Smaws_Lib.Smithy_api.Types.string_ -> unit -> greeting_with_errors_input

val make_endpoint_with_host_label_operation_input :
  label:Smaws_Lib.Smithy_api.Types.string_ -> unit -> endpoint_with_host_label_operation_input

val make_empty_input_and_empty_output_output : unit -> unit
val make_empty_input_and_empty_output_input : unit -> unit
val make_content_type_parameters_output : unit -> unit

val make_content_type_parameters_input :
  ?value:Smaws_Lib.Smithy_api.Types.integer -> unit -> content_type_parameters_input
