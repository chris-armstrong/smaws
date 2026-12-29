open Types

let make_farewell ?phrase:(phrase_ : Smaws_Lib.Smithy_api.Types.string_ option) () =
  ({ phrase = phrase_ } : farewell)

let make_dialog ?farewell:(farewell_ : farewell option)
    ?greeting:(greeting_ : Smaws_Lib.Smithy_api.Types.string_ option)
    ?language:(language_ : Smaws_Lib.Smithy_api.Types.string_ option) () =
  ({ farewell = farewell_; greeting = greeting_; language = language_ } : dialog)

let make_top_level ?dialog_map:(dialog_map_ : dialog_map option)
    ?dialog_list:(dialog_list_ : dialog_list option) ~dialog:(dialog_ : dialog) () =
  ({ dialog_map = dialog_map_; dialog_list = dialog_list_; dialog = dialog_ } : top_level)

let make_simple_scalar_properties_output
    ?double_value:(double_value_ : Smaws_Lib.Smithy_api.Types.double option)
    ?float_value:(float_value_ : Smaws_Lib.Smithy_api.Types.float_ option) () =
  ({ double_value = double_value_; float_value = float_value_ } : simple_scalar_properties_output)

let make_simple_scalar_properties_input
    ?double_value:(double_value_ : Smaws_Lib.Smithy_api.Types.double option)
    ?float_value:(float_value_ : Smaws_Lib.Smithy_api.Types.float_ option) () =
  ({ double_value = double_value_; float_value = float_value_ } : simple_scalar_properties_input)

let make_put_with_content_encoding_input ?data:(data_ : Smaws_Lib.Smithy_api.Types.string_ option)
    ?encoding:(encoding_ : Smaws_Lib.Smithy_api.Types.string_ option) () =
  ({ data = data_; encoding = encoding_ } : put_with_content_encoding_input)

let make_operation_with_required_members_with_defaults_output
    ~required_int_enum:(required_int_enum_ : required_int_enum)
    ~required_enum:(required_enum_ : required_enum)
    ~required_map:(required_map_ : required_string_map)
    ~required_double:(required_double_ : Smaws_Lib.Smithy_api.Types.double)
    ~required_float:(required_float_ : Smaws_Lib.Smithy_api.Types.float_)
    ~required_long:(required_long_ : Smaws_Lib.Smithy_api.Types.long)
    ~required_integer:(required_integer_ : Smaws_Lib.Smithy_api.Types.integer)
    ~required_short:(required_short_ : Smaws_Lib.Smithy_api.Types.short)
    ~required_byte:(required_byte_ : Smaws_Lib.Smithy_api.Types.byte)
    ~required_blob:(required_blob_ : Smaws_Lib.Smithy_api.Types.blob)
    ~required_timestamp:(required_timestamp_ : Smaws_Lib.Smithy_api.Types.timestamp)
    ~required_list:(required_list_ : required_string_list)
    ~required_boolean:(required_boolean_ : Smaws_Lib.Smithy_api.Types.boolean_)
    ~required_string:(required_string_ : Smaws_Lib.Smithy_api.Types.string_) () =
  ({
     required_int_enum = required_int_enum_;
     required_enum = required_enum_;
     required_map = required_map_;
     required_double = required_double_;
     required_float = required_float_;
     required_long = required_long_;
     required_integer = required_integer_;
     required_short = required_short_;
     required_byte = required_byte_;
     required_blob = required_blob_;
     required_timestamp = required_timestamp_;
     required_list = required_list_;
     required_boolean = required_boolean_;
     required_string = required_string_;
   }
    : operation_with_required_members_with_defaults_output)

let make_operation_with_required_members_output ~required_map:(required_map_ : required_string_map)
    ~required_double:(required_double_ : Smaws_Lib.Smithy_api.Types.double)
    ~required_float:(required_float_ : Smaws_Lib.Smithy_api.Types.float_)
    ~required_long:(required_long_ : Smaws_Lib.Smithy_api.Types.long)
    ~required_integer:(required_integer_ : Smaws_Lib.Smithy_api.Types.integer)
    ~required_short:(required_short_ : Smaws_Lib.Smithy_api.Types.short)
    ~required_byte:(required_byte_ : Smaws_Lib.Smithy_api.Types.byte)
    ~required_blob:(required_blob_ : Smaws_Lib.Smithy_api.Types.blob)
    ~required_timestamp:(required_timestamp_ : Smaws_Lib.Smithy_api.Types.timestamp)
    ~required_list:(required_list_ : required_string_list)
    ~required_boolean:(required_boolean_ : Smaws_Lib.Smithy_api.Types.boolean_)
    ~required_string:(required_string_ : Smaws_Lib.Smithy_api.Types.string_) () =
  ({
     required_map = required_map_;
     required_double = required_double_;
     required_float = required_float_;
     required_long = required_long_;
     required_integer = required_integer_;
     required_short = required_short_;
     required_byte = required_byte_;
     required_blob = required_blob_;
     required_timestamp = required_timestamp_;
     required_list = required_list_;
     required_boolean = required_boolean_;
     required_string = required_string_;
   }
    : operation_with_required_members_output)

let make_operation_with_nested_structure_output ?dialog_map:(dialog_map_ : dialog_map option)
    ?dialog_list:(dialog_list_ : dialog_list option) ~dialog:(dialog_ : dialog) () =
  ({ dialog_map = dialog_map_; dialog_list = dialog_list_; dialog = dialog_ }
    : operation_with_nested_structure_output)

let make_operation_with_nested_structure_input ~top_level:(top_level_ : top_level) () =
  ({ top_level = top_level_ } : operation_with_nested_structure_input)

let make_operation_with_defaults_output
    ?zero_double:(zero_double_ : Smaws_Lib.Smithy_api.Types.double option)
    ?zero_float:(zero_float_ : Smaws_Lib.Smithy_api.Types.float_ option)
    ?zero_long:(zero_long_ : Smaws_Lib.Smithy_api.Types.long option)
    ?zero_integer:(zero_integer_ : Smaws_Lib.Smithy_api.Types.integer option)
    ?zero_short:(zero_short_ : Smaws_Lib.Smithy_api.Types.short option)
    ?zero_byte:(zero_byte_ : Smaws_Lib.Smithy_api.Types.byte option)
    ?empty_blob:(empty_blob_ : Smaws_Lib.Smithy_api.Types.blob option)
    ?false_boolean:(false_boolean_ : Smaws_Lib.Smithy_api.Types.boolean_ option)
    ?empty_string:(empty_string_ : Smaws_Lib.Smithy_api.Types.string_ option)
    ?default_int_enum:(default_int_enum_ : test_int_enum option)
    ?default_enum:(default_enum_ : test_enum option)
    ?default_map:(default_map_ : test_string_map option)
    ?default_double:(default_double_ : Smaws_Lib.Smithy_api.Types.double option)
    ?default_float:(default_float_ : Smaws_Lib.Smithy_api.Types.float_ option)
    ?default_long:(default_long_ : Smaws_Lib.Smithy_api.Types.long option)
    ?default_integer:(default_integer_ : Smaws_Lib.Smithy_api.Types.integer option)
    ?default_short:(default_short_ : Smaws_Lib.Smithy_api.Types.short option)
    ?default_byte:(default_byte_ : Smaws_Lib.Smithy_api.Types.byte option)
    ?default_blob:(default_blob_ : Smaws_Lib.Smithy_api.Types.blob option)
    ?default_timestamp:(default_timestamp_ : Smaws_Lib.Smithy_api.Types.timestamp option)
    ?default_null_document:(default_null_document_ : Smaws_Lib.Smithy_api.Types.document option)
    ?default_document_list:(default_document_list_ : Smaws_Lib.Smithy_api.Types.document option)
    ?default_document_boolean:
      (default_document_boolean_ : Smaws_Lib.Smithy_api.Types.document option)
    ?default_document_string:(default_document_string_ : Smaws_Lib.Smithy_api.Types.document option)
    ?default_document_map:(default_document_map_ : Smaws_Lib.Smithy_api.Types.document option)
    ?default_list:(default_list_ : test_string_list option)
    ?default_boolean:(default_boolean_ : Smaws_Lib.Smithy_api.Types.boolean_ option)
    ?default_string:(default_string_ : Smaws_Lib.Smithy_api.Types.string_ option) () =
  ({
     zero_double = zero_double_;
     zero_float = zero_float_;
     zero_long = zero_long_;
     zero_integer = zero_integer_;
     zero_short = zero_short_;
     zero_byte = zero_byte_;
     empty_blob = empty_blob_;
     false_boolean = false_boolean_;
     empty_string = empty_string_;
     default_int_enum = default_int_enum_;
     default_enum = default_enum_;
     default_map = default_map_;
     default_double = default_double_;
     default_float = default_float_;
     default_long = default_long_;
     default_integer = default_integer_;
     default_short = default_short_;
     default_byte = default_byte_;
     default_blob = default_blob_;
     default_timestamp = default_timestamp_;
     default_null_document = default_null_document_;
     default_document_list = default_document_list_;
     default_document_boolean = default_document_boolean_;
     default_document_string = default_document_string_;
     default_document_map = default_document_map_;
     default_list = default_list_;
     default_boolean = default_boolean_;
     default_string = default_string_;
   }
    : operation_with_defaults_output)

let make_defaults ?zero_double:(zero_double_ : Smaws_Lib.Smithy_api.Types.double option)
    ?zero_float:(zero_float_ : Smaws_Lib.Smithy_api.Types.float_ option)
    ?zero_long:(zero_long_ : Smaws_Lib.Smithy_api.Types.long option)
    ?zero_integer:(zero_integer_ : Smaws_Lib.Smithy_api.Types.integer option)
    ?zero_short:(zero_short_ : Smaws_Lib.Smithy_api.Types.short option)
    ?zero_byte:(zero_byte_ : Smaws_Lib.Smithy_api.Types.byte option)
    ?empty_blob:(empty_blob_ : Smaws_Lib.Smithy_api.Types.blob option)
    ?false_boolean:(false_boolean_ : Smaws_Lib.Smithy_api.Types.boolean_ option)
    ?empty_string:(empty_string_ : Smaws_Lib.Smithy_api.Types.string_ option)
    ?default_int_enum:(default_int_enum_ : test_int_enum option)
    ?default_enum:(default_enum_ : test_enum option)
    ?default_map:(default_map_ : test_string_map option)
    ?default_double:(default_double_ : Smaws_Lib.Smithy_api.Types.double option)
    ?default_float:(default_float_ : Smaws_Lib.Smithy_api.Types.float_ option)
    ?default_long:(default_long_ : Smaws_Lib.Smithy_api.Types.long option)
    ?default_integer:(default_integer_ : Smaws_Lib.Smithy_api.Types.integer option)
    ?default_short:(default_short_ : Smaws_Lib.Smithy_api.Types.short option)
    ?default_byte:(default_byte_ : Smaws_Lib.Smithy_api.Types.byte option)
    ?default_blob:(default_blob_ : Smaws_Lib.Smithy_api.Types.blob option)
    ?default_timestamp:(default_timestamp_ : Smaws_Lib.Smithy_api.Types.timestamp option)
    ?default_null_document:(default_null_document_ : Smaws_Lib.Smithy_api.Types.document option)
    ?default_document_list:(default_document_list_ : Smaws_Lib.Smithy_api.Types.document option)
    ?default_document_boolean:
      (default_document_boolean_ : Smaws_Lib.Smithy_api.Types.document option)
    ?default_document_string:(default_document_string_ : Smaws_Lib.Smithy_api.Types.document option)
    ?default_document_map:(default_document_map_ : Smaws_Lib.Smithy_api.Types.document option)
    ?default_list:(default_list_ : test_string_list option)
    ?default_boolean:(default_boolean_ : Smaws_Lib.Smithy_api.Types.boolean_ option)
    ?default_string:(default_string_ : Smaws_Lib.Smithy_api.Types.string_ option) () =
  ({
     zero_double = zero_double_;
     zero_float = zero_float_;
     zero_long = zero_long_;
     zero_integer = zero_integer_;
     zero_short = zero_short_;
     zero_byte = zero_byte_;
     empty_blob = empty_blob_;
     false_boolean = false_boolean_;
     empty_string = empty_string_;
     default_int_enum = default_int_enum_;
     default_enum = default_enum_;
     default_map = default_map_;
     default_double = default_double_;
     default_float = default_float_;
     default_long = default_long_;
     default_integer = default_integer_;
     default_short = default_short_;
     default_byte = default_byte_;
     default_blob = default_blob_;
     default_timestamp = default_timestamp_;
     default_null_document = default_null_document_;
     default_document_list = default_document_list_;
     default_document_boolean = default_document_boolean_;
     default_document_string = default_document_string_;
     default_document_map = default_document_map_;
     default_list = default_list_;
     default_boolean = default_boolean_;
     default_string = default_string_;
   }
    : defaults)

let make_client_optional_defaults ?member:(member_ : Smaws_Lib.Smithy_api.Types.integer option) () =
  ({ member = member_ } : client_optional_defaults)

let make_operation_with_defaults_input
    ?other_top_level_default:(other_top_level_default_ : Smaws_Lib.Smithy_api.Types.integer option)
    ?top_level_default:(top_level_default_ : Smaws_Lib.Smithy_api.Types.string_ option)
    ?client_optional_defaults:(client_optional_defaults_ : client_optional_defaults option)
    ?defaults:(defaults_ : defaults option) () =
  ({
     other_top_level_default = other_top_level_default_;
     top_level_default = top_level_default_;
     client_optional_defaults = client_optional_defaults_;
     defaults = defaults_;
   }
    : operation_with_defaults_input)

let make_no_input_and_output_output () = (() : unit)

let make_json_unions_output ?contents:(contents_ : my_union option) () =
  ({ contents = contents_ } : json_unions_output)

let make_json_unions_input ?contents:(contents_ : my_union option) () =
  ({ contents = contents_ } : json_unions_input)

let make_complex_nested_error_data ?foo:(foo_ : Smaws_Lib.Smithy_api.Types.string_ option) () =
  ({ foo = foo_ } : complex_nested_error_data)

let make_greeting_with_errors_output
    ?greeting:(greeting_ : Smaws_Lib.Smithy_api.Types.string_ option) () =
  ({ greeting = greeting_ } : greeting_with_errors_output)

let make_greeting_with_errors_input
    ?greeting:(greeting_ : Smaws_Lib.Smithy_api.Types.string_ option) () =
  ({ greeting = greeting_ } : greeting_with_errors_input)

let make_endpoint_with_host_label_operation_input
    ~label:(label_ : Smaws_Lib.Smithy_api.Types.string_) () =
  ({ label = label_ } : endpoint_with_host_label_operation_input)

let make_empty_input_and_empty_output_output () = (() : unit)
let make_empty_input_and_empty_output_input () = (() : unit)
let make_content_type_parameters_output () = (() : unit)

let make_content_type_parameters_input ?value:(value_ : Smaws_Lib.Smithy_api.Types.integer option)
    () =
  ({ value = value_ } : content_type_parameters_input)
