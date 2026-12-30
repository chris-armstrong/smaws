open Smaws_Lib.Json.SerializeHelpers
open Types

let farewell_to_yojson (x : farewell) =
  assoc_to_yojson
    [
      ("phrase", option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.phrase);
    ]

let dialog_to_yojson (x : dialog) =
  assoc_to_yojson
    [
      ("farewell", option_to_yojson farewell_to_yojson x.farewell);
      ( "greeting",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.greeting );
      ( "language",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.language );
    ]

let dialog_list_to_yojson tree = list_to_yojson dialog_to_yojson tree

let dialog_map_to_yojson tree =
  map_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson dialog_to_yojson tree

let top_level_to_yojson (x : top_level) =
  assoc_to_yojson
    [
      ("dialogMap", option_to_yojson dialog_map_to_yojson x.dialog_map);
      ("dialogList", option_to_yojson dialog_list_to_yojson x.dialog_list);
      ("dialog", Some (dialog_to_yojson x.dialog));
    ]

let test_string_map_to_yojson tree =
  map_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson
    Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson tree

let test_string_list_to_yojson tree =
  list_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson tree

let test_int_enum_to_yojson (x : test_int_enum) = match x with TWO -> `Int 2 | ONE -> `Int 1

let test_enum_to_yojson (x : test_enum) =
  match x with BAZ -> `String "BAZ" | BAR -> `String "BAR" | FOO -> `String "FOO"

let simple_scalar_properties_output_to_yojson (x : simple_scalar_properties_output) =
  assoc_to_yojson
    [
      ( "doubleValue",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.double_to_yojson x.double_value );
      ( "floatValue",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.float__to_yojson x.float_value );
    ]

let simple_scalar_properties_input_to_yojson (x : simple_scalar_properties_input) =
  assoc_to_yojson
    [
      ( "doubleValue",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.double_to_yojson x.double_value );
      ( "floatValue",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.float__to_yojson x.float_value );
    ]

let required_string_map_to_yojson tree =
  map_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson
    Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson tree

let required_string_list_to_yojson tree =
  list_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson tree

let required_int_enum_to_yojson (x : required_int_enum) =
  match x with TWO -> `Int 2 | ONE -> `Int 1

let required_enum_to_yojson (x : required_enum) =
  match x with BAZ -> `String "BAZ" | BAR -> `String "BAR" | FOO -> `String "FOO"

let no_custom_code_error_to_yojson (x : no_custom_code_error) =
  assoc_to_yojson
    [
      ("message", option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.message);
    ]

let custom_code_error_to_yojson (x : custom_code_error) =
  assoc_to_yojson
    [
      ("message", option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.message);
    ]

let put_with_content_encoding_input_to_yojson (x : put_with_content_encoding_input) =
  assoc_to_yojson
    [
      ("data", option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.data);
      ( "encoding",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.encoding );
    ]

let operation_with_required_members_with_defaults_output_to_yojson
    (x : operation_with_required_members_with_defaults_output) =
  assoc_to_yojson
    [
      ("requiredIntEnum", Some (required_int_enum_to_yojson x.required_int_enum));
      ("requiredEnum", Some (required_enum_to_yojson x.required_enum));
      ("requiredMap", Some (required_string_map_to_yojson x.required_map));
      ( "requiredDouble",
        Some (Smaws_Lib.Smithy_api.Json_serializers.double_to_yojson x.required_double) );
      ( "requiredFloat",
        Some (Smaws_Lib.Smithy_api.Json_serializers.float__to_yojson x.required_float) );
      ("requiredLong", Some (Smaws_Lib.Smithy_api.Json_serializers.long_to_yojson x.required_long));
      ( "requiredInteger",
        Some (Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.required_integer) );
      ( "requiredShort",
        Some (Smaws_Lib.Smithy_api.Json_serializers.short_to_yojson x.required_short) );
      ("requiredByte", Some (Smaws_Lib.Smithy_api.Json_serializers.byte_to_yojson x.required_byte));
      ("requiredBlob", Some (Smaws_Lib.Smithy_api.Json_serializers.blob_to_yojson x.required_blob));
      ( "requiredTimestamp",
        Some
          (Smaws_Lib.Smithy_api.Json_serializers.timestamp_epoch_seconds_to_yojson
             x.required_timestamp) );
      ("requiredList", Some (required_string_list_to_yojson x.required_list));
      ( "requiredBoolean",
        Some (Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson x.required_boolean) );
      ( "requiredString",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.required_string) );
    ]

let operation_with_required_members_output_to_yojson (x : operation_with_required_members_output) =
  assoc_to_yojson
    [
      ("requiredMap", Some (required_string_map_to_yojson x.required_map));
      ( "requiredDouble",
        Some (Smaws_Lib.Smithy_api.Json_serializers.double_to_yojson x.required_double) );
      ( "requiredFloat",
        Some (Smaws_Lib.Smithy_api.Json_serializers.float__to_yojson x.required_float) );
      ("requiredLong", Some (Smaws_Lib.Smithy_api.Json_serializers.long_to_yojson x.required_long));
      ( "requiredInteger",
        Some (Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.required_integer) );
      ( "requiredShort",
        Some (Smaws_Lib.Smithy_api.Json_serializers.short_to_yojson x.required_short) );
      ("requiredByte", Some (Smaws_Lib.Smithy_api.Json_serializers.byte_to_yojson x.required_byte));
      ("requiredBlob", Some (Smaws_Lib.Smithy_api.Json_serializers.blob_to_yojson x.required_blob));
      ( "requiredTimestamp",
        Some
          (Smaws_Lib.Smithy_api.Json_serializers.timestamp_epoch_seconds_to_yojson
             x.required_timestamp) );
      ("requiredList", Some (required_string_list_to_yojson x.required_list));
      ( "requiredBoolean",
        Some (Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson x.required_boolean) );
      ( "requiredString",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.required_string) );
    ]

let operation_with_nested_structure_output_to_yojson (x : operation_with_nested_structure_output) =
  assoc_to_yojson
    [
      ("dialogMap", option_to_yojson dialog_map_to_yojson x.dialog_map);
      ("dialogList", option_to_yojson dialog_list_to_yojson x.dialog_list);
      ("dialog", Some (dialog_to_yojson x.dialog));
    ]

let operation_with_nested_structure_input_to_yojson (x : operation_with_nested_structure_input) =
  assoc_to_yojson [ ("topLevel", Some (top_level_to_yojson x.top_level)) ]

let operation_with_defaults_output_to_yojson (x : operation_with_defaults_output) =
  assoc_to_yojson
    [
      ( "zeroDouble",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.double_to_yojson x.zero_double );
      ( "zeroFloat",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.float__to_yojson x.zero_float );
      ("zeroLong", option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.long_to_yojson x.zero_long);
      ( "zeroInteger",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.zero_integer );
      ( "zeroShort",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.short_to_yojson x.zero_short );
      ("zeroByte", option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.byte_to_yojson x.zero_byte);
      ( "emptyBlob",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.blob_to_yojson x.empty_blob );
      ( "falseBoolean",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson x.false_boolean );
      ( "emptyString",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.empty_string );
      ("defaultIntEnum", option_to_yojson test_int_enum_to_yojson x.default_int_enum);
      ("defaultEnum", option_to_yojson test_enum_to_yojson x.default_enum);
      ("defaultMap", option_to_yojson test_string_map_to_yojson x.default_map);
      ( "defaultDouble",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.double_to_yojson x.default_double );
      ( "defaultFloat",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.float__to_yojson x.default_float );
      ( "defaultLong",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.long_to_yojson x.default_long );
      ( "defaultInteger",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.default_integer
      );
      ( "defaultShort",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.short_to_yojson x.default_short );
      ( "defaultByte",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.byte_to_yojson x.default_byte );
      ( "defaultBlob",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.blob_to_yojson x.default_blob );
      ( "defaultTimestamp",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.timestamp_epoch_seconds_to_yojson
          x.default_timestamp );
      ( "defaultNullDocument",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.document_to_yojson
          x.default_null_document );
      ( "defaultDocumentList",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.document_to_yojson
          x.default_document_list );
      ( "defaultDocumentBoolean",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.document_to_yojson
          x.default_document_boolean );
      ( "defaultDocumentString",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.document_to_yojson
          x.default_document_string );
      ( "defaultDocumentMap",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.document_to_yojson
          x.default_document_map );
      ("defaultList", option_to_yojson test_string_list_to_yojson x.default_list);
      ( "defaultBoolean",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson x.default_boolean
      );
      ( "defaultString",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.default_string );
    ]

let defaults_to_yojson (x : defaults) =
  assoc_to_yojson
    [
      ( "zeroDouble",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.double_to_yojson x.zero_double );
      ( "zeroFloat",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.float__to_yojson x.zero_float );
      ("zeroLong", option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.long_to_yojson x.zero_long);
      ( "zeroInteger",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.zero_integer );
      ( "zeroShort",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.short_to_yojson x.zero_short );
      ("zeroByte", option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.byte_to_yojson x.zero_byte);
      ( "emptyBlob",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.blob_to_yojson x.empty_blob );
      ( "falseBoolean",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson x.false_boolean );
      ( "emptyString",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.empty_string );
      ("defaultIntEnum", option_to_yojson test_int_enum_to_yojson x.default_int_enum);
      ("defaultEnum", option_to_yojson test_enum_to_yojson x.default_enum);
      ("defaultMap", option_to_yojson test_string_map_to_yojson x.default_map);
      ( "defaultDouble",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.double_to_yojson x.default_double );
      ( "defaultFloat",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.float__to_yojson x.default_float );
      ( "defaultLong",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.long_to_yojson x.default_long );
      ( "defaultInteger",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.default_integer
      );
      ( "defaultShort",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.short_to_yojson x.default_short );
      ( "defaultByte",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.byte_to_yojson x.default_byte );
      ( "defaultBlob",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.blob_to_yojson x.default_blob );
      ( "defaultTimestamp",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.timestamp_epoch_seconds_to_yojson
          x.default_timestamp );
      ( "defaultNullDocument",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.document_to_yojson
          x.default_null_document );
      ( "defaultDocumentList",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.document_to_yojson
          x.default_document_list );
      ( "defaultDocumentBoolean",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.document_to_yojson
          x.default_document_boolean );
      ( "defaultDocumentString",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.document_to_yojson
          x.default_document_string );
      ( "defaultDocumentMap",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.document_to_yojson
          x.default_document_map );
      ("defaultList", option_to_yojson test_string_list_to_yojson x.default_list);
      ( "defaultBoolean",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson x.default_boolean
      );
      ( "defaultString",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.default_string );
    ]

let client_optional_defaults_to_yojson (x : client_optional_defaults) =
  assoc_to_yojson
    [
      ("member", option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.member);
    ]

let operation_with_defaults_input_to_yojson (x : operation_with_defaults_input) =
  assoc_to_yojson
    [
      ( "otherTopLevelDefault",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson
          x.other_top_level_default );
      ( "topLevelDefault",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.top_level_default
      );
      ( "clientOptionalDefaults",
        option_to_yojson client_optional_defaults_to_yojson x.client_optional_defaults );
      ("defaults", option_to_yojson defaults_to_yojson x.defaults);
    ]

let no_input_and_output_output_to_yojson = unit_to_yojson

let my_union_to_yojson (x : my_union) =
  match x with
  | StructureValue arg ->
      assoc_to_yojson
        [ ("structureValue", Some (Shared.Json_serializers.greeting_struct_to_yojson arg)) ]
  | MapValue arg ->
      assoc_to_yojson [ ("mapValue", Some (Shared.Json_serializers.string_map_to_yojson arg)) ]
  | ListValue arg ->
      assoc_to_yojson [ ("listValue", Some (Shared.Json_serializers.string_list_to_yojson arg)) ]
  | IntEnumValue arg ->
      assoc_to_yojson
        [ ("intEnumValue", Some (Shared.Json_serializers.integer_enum_to_yojson arg)) ]
  | EnumValue arg ->
      assoc_to_yojson [ ("enumValue", Some (Shared.Json_serializers.foo_enum_to_yojson arg)) ]
  | TimestampValue arg ->
      assoc_to_yojson
        [
          ( "timestampValue",
            Some (Smaws_Lib.Smithy_api.Json_serializers.timestamp_epoch_seconds_to_yojson arg) );
        ]
  | BlobValue arg ->
      assoc_to_yojson
        [ ("blobValue", Some (Smaws_Lib.Smithy_api.Json_serializers.blob_to_yojson arg)) ]
  | NumberValue arg ->
      assoc_to_yojson
        [ ("numberValue", Some (Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson arg)) ]
  | BooleanValue arg ->
      assoc_to_yojson
        [ ("booleanValue", Some (Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson arg)) ]
  | StringValue arg ->
      assoc_to_yojson
        [ ("stringValue", Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson arg)) ]

let json_unions_output_to_yojson (x : json_unions_output) =
  assoc_to_yojson [ ("contents", option_to_yojson my_union_to_yojson x.contents) ]

let json_unions_input_to_yojson (x : json_unions_input) =
  assoc_to_yojson [ ("contents", option_to_yojson my_union_to_yojson x.contents) ]

let invalid_greeting_to_yojson (x : invalid_greeting) =
  assoc_to_yojson
    [
      ("Message", option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.message);
    ]

let foo_error_to_yojson = unit_to_yojson

let complex_nested_error_data_to_yojson (x : complex_nested_error_data) =
  assoc_to_yojson
    [ ("Foo", option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.foo) ]

let complex_error_to_yojson (x : complex_error) =
  assoc_to_yojson
    [
      ("Nested", option_to_yojson complex_nested_error_data_to_yojson x.nested);
      ( "TopLevel",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.top_level );
    ]

let greeting_with_errors_output_to_yojson (x : greeting_with_errors_output) =
  assoc_to_yojson
    [
      ( "greeting",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.greeting );
    ]

let greeting_with_errors_input_to_yojson (x : greeting_with_errors_input) =
  assoc_to_yojson
    [
      ( "greeting",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.greeting );
    ]

let endpoint_with_host_label_operation_input_to_yojson
    (x : endpoint_with_host_label_operation_input) =
  assoc_to_yojson
    [ ("label", Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.label)) ]

let empty_input_and_empty_output_output_to_yojson = unit_to_yojson
let empty_input_and_empty_output_input_to_yojson = unit_to_yojson
let content_type_parameters_output_to_yojson = unit_to_yojson

let content_type_parameters_input_to_yojson (x : content_type_parameters_input) =
  assoc_to_yojson
    [ ("value", option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.value) ]
