open Smaws_Lib.Json.DeserializeHelpers
open Types

let farewell_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     phrase =
       Some
         (value_for_key_or ~default:"bye" Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson
            "phrase" _list path);
   }
    : farewell)

let dialog_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     farewell = option_of_yojson (value_for_key farewell_of_yojson "farewell") _list path;
     greeting =
       Some
         (value_for_key_or ~default:"hi" Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson
            "greeting" _list path);
     language =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson "language")
         _list path;
   }
    : dialog)

let dialog_list_of_yojson tree path = list_of_yojson dialog_of_yojson tree path

let dialog_map_of_yojson tree path =
  map_of_yojson Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson dialog_of_yojson tree path

let top_level_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     dialog_map = Some (value_for_key_or ~default:[] dialog_map_of_yojson "dialogMap" _list path);
     dialog_list = Some (value_for_key_or ~default:[] dialog_list_of_yojson "dialogList" _list path);
     dialog =
       value_for_key_or
         ~default:({ farewell = None; greeting = Some "hi"; language = None } : dialog)
         dialog_of_yojson "dialog" _list path;
   }
    : top_level)

let test_string_map_of_yojson tree path =
  map_of_yojson Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson
    Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson tree path

let test_string_list_of_yojson tree path =
  list_of_yojson Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson tree path

let test_int_enum_of_yojson (tree : t) path =
  ((match tree with
    | `Int 2 -> TWO
    | `Int 1 -> ONE
    | `String value -> raise (deserialize_unknown_enum_value_error path "TestIntEnum" value)
    | _ -> raise (deserialize_wrong_type_error path "TestIntEnum")
     : test_int_enum)
    : test_int_enum)

let test_enum_of_yojson (tree : t) path =
  ((match tree with
    | `String "BAZ" -> BAZ
    | `String "BAR" -> BAR
    | `String "FOO" -> FOO
    | `String value -> raise (deserialize_unknown_enum_value_error path "TestEnum" value)
    | _ -> raise (deserialize_wrong_type_error path "TestEnum")
     : test_enum)
    : test_enum)

let simple_scalar_properties_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     double_value =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.double_of_yojson "doubleValue")
         _list path;
     float_value =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.float__of_yojson "floatValue")
         _list path;
   }
    : simple_scalar_properties_output)

let simple_scalar_properties_input_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     double_value =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.double_of_yojson "doubleValue")
         _list path;
     float_value =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.float__of_yojson "floatValue")
         _list path;
   }
    : simple_scalar_properties_input)

let required_string_map_of_yojson tree path =
  map_of_yojson Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson
    Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson tree path

let required_string_list_of_yojson tree path =
  list_of_yojson Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson tree path

let required_int_enum_of_yojson (tree : t) path =
  ((match tree with
    | `Int 2 -> TWO
    | `Int 1 -> ONE
    | `String value -> raise (deserialize_unknown_enum_value_error path "RequiredIntEnum" value)
    | _ -> raise (deserialize_wrong_type_error path "RequiredIntEnum")
     : required_int_enum)
    : required_int_enum)

let required_enum_of_yojson (tree : t) path =
  ((match tree with
    | `String "BAZ" -> BAZ
    | `String "BAR" -> BAR
    | `String "FOO" -> FOO
    | `String value -> raise (deserialize_unknown_enum_value_error path "RequiredEnum" value)
    | _ -> raise (deserialize_wrong_type_error path "RequiredEnum")
     : required_enum)
    : required_enum)

let no_custom_code_error_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     message =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson "message")
         _list path;
   }
    : no_custom_code_error)

let custom_code_error_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     message =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson "message")
         _list path;
   }
    : custom_code_error)

let put_with_content_encoding_input_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     data =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson "data")
         _list path;
     encoding =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson "encoding")
         _list path;
   }
    : put_with_content_encoding_input)

let operation_with_required_members_with_defaults_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     required_int_enum =
       value_for_key_or
         ~default:(ONE : required_int_enum)
         required_int_enum_of_yojson "requiredIntEnum" _list path;
     required_enum =
       value_for_key_or
         ~default:(FOO : required_enum)
         required_enum_of_yojson "requiredEnum" _list path;
     required_map =
       value_for_key_or ~default:[] required_string_map_of_yojson "requiredMap" _list path;
     required_double =
       value_for_key_or ~default:1. Smaws_Lib.Smithy_api.Json_deserializers.double_of_yojson
         "requiredDouble" _list path;
     required_float =
       value_for_key_or ~default:1. Smaws_Lib.Smithy_api.Json_deserializers.float__of_yojson
         "requiredFloat" _list path;
     required_long =
       value_for_key_or ~default:100L Smaws_Lib.Smithy_api.Json_deserializers.long_of_yojson
         "requiredLong" _list path;
     required_integer =
       value_for_key_or ~default:10 Smaws_Lib.Smithy_api.Json_deserializers.integer_of_yojson
         "requiredInteger" _list path;
     required_short =
       value_for_key_or ~default:1 Smaws_Lib.Smithy_api.Json_deserializers.short_of_yojson
         "requiredShort" _list path;
     required_byte =
       value_for_key_or ~default:1 Smaws_Lib.Smithy_api.Json_deserializers.byte_of_yojson
         "requiredByte" _list path;
     required_blob =
       value_for_key_or ~default:(Stdlib.Bytes.of_string "blob")
         Smaws_Lib.Smithy_api.Json_deserializers.blob_of_yojson "requiredBlob" _list path;
     required_timestamp =
       value_for_key_or
         ~default:(Stdlib.Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 1.))
         Smaws_Lib.Smithy_api.Json_deserializers.timestamp_epoch_seconds_of_yojson
         "requiredTimestamp" _list path;
     required_list =
       value_for_key_or ~default:[] required_string_list_of_yojson "requiredList" _list path;
     required_boolean =
       value_for_key_or ~default:true Smaws_Lib.Smithy_api.Json_deserializers.boolean__of_yojson
         "requiredBoolean" _list path;
     required_string =
       value_for_key_or ~default:"hi" Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson
         "requiredString" _list path;
   }
    : operation_with_required_members_with_defaults_output)

let operation_with_required_members_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     required_map =
       value_for_key_or ~default:[] required_string_map_of_yojson "requiredMap" _list path;
     required_double =
       value_for_key_or ~default:0. Smaws_Lib.Smithy_api.Json_deserializers.double_of_yojson
         "requiredDouble" _list path;
     required_float =
       value_for_key_or ~default:0. Smaws_Lib.Smithy_api.Json_deserializers.float__of_yojson
         "requiredFloat" _list path;
     required_long =
       value_for_key_or ~default:0L Smaws_Lib.Smithy_api.Json_deserializers.long_of_yojson
         "requiredLong" _list path;
     required_integer =
       value_for_key_or ~default:0 Smaws_Lib.Smithy_api.Json_deserializers.integer_of_yojson
         "requiredInteger" _list path;
     required_short =
       value_for_key_or ~default:0 Smaws_Lib.Smithy_api.Json_deserializers.short_of_yojson
         "requiredShort" _list path;
     required_byte =
       value_for_key_or ~default:0 Smaws_Lib.Smithy_api.Json_deserializers.byte_of_yojson
         "requiredByte" _list path;
     required_blob =
       value_for_key_or ~default:Stdlib.Bytes.empty
         Smaws_Lib.Smithy_api.Json_deserializers.blob_of_yojson "requiredBlob" _list path;
     required_timestamp =
       value_for_key_or
         ~default:(Stdlib.Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 0.))
         Smaws_Lib.Smithy_api.Json_deserializers.timestamp_epoch_seconds_of_yojson
         "requiredTimestamp" _list path;
     required_list =
       value_for_key_or ~default:[] required_string_list_of_yojson "requiredList" _list path;
     required_boolean =
       value_for_key_or ~default:false Smaws_Lib.Smithy_api.Json_deserializers.boolean__of_yojson
         "requiredBoolean" _list path;
     required_string =
       value_for_key_or ~default:"" Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson
         "requiredString" _list path;
   }
    : operation_with_required_members_output)

let operation_with_nested_structure_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     dialog_map = Some (value_for_key_or ~default:[] dialog_map_of_yojson "dialogMap" _list path);
     dialog_list = Some (value_for_key_or ~default:[] dialog_list_of_yojson "dialogList" _list path);
     dialog =
       value_for_key_or
         ~default:({ farewell = None; greeting = Some "hi"; language = None } : dialog)
         dialog_of_yojson "dialog" _list path;
   }
    : operation_with_nested_structure_output)

let operation_with_nested_structure_input_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     top_level =
       value_for_key_or
         ~default:
           ({
              dialog_map = Some [];
              dialog_list = Some [];
              dialog = ({ farewell = None; greeting = Some "hi"; language = None } : dialog);
            }
             : top_level)
         top_level_of_yojson "topLevel" _list path;
   }
    : operation_with_nested_structure_input)

let operation_with_defaults_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     zero_double =
       Some
         (value_for_key_or ~default:0. Smaws_Lib.Smithy_api.Json_deserializers.double_of_yojson
            "zeroDouble" _list path);
     zero_float =
       Some
         (value_for_key_or ~default:0. Smaws_Lib.Smithy_api.Json_deserializers.float__of_yojson
            "zeroFloat" _list path);
     zero_long =
       Some
         (value_for_key_or ~default:0L Smaws_Lib.Smithy_api.Json_deserializers.long_of_yojson
            "zeroLong" _list path);
     zero_integer =
       Some
         (value_for_key_or ~default:0 Smaws_Lib.Smithy_api.Json_deserializers.integer_of_yojson
            "zeroInteger" _list path);
     zero_short =
       Some
         (value_for_key_or ~default:0 Smaws_Lib.Smithy_api.Json_deserializers.short_of_yojson
            "zeroShort" _list path);
     zero_byte =
       Some
         (value_for_key_or ~default:0 Smaws_Lib.Smithy_api.Json_deserializers.byte_of_yojson
            "zeroByte" _list path);
     empty_blob =
       Some
         (value_for_key_or ~default:(Stdlib.Bytes.of_string "")
            Smaws_Lib.Smithy_api.Json_deserializers.blob_of_yojson "emptyBlob" _list path);
     false_boolean =
       Some
         (value_for_key_or ~default:false Smaws_Lib.Smithy_api.Json_deserializers.boolean__of_yojson
            "falseBoolean" _list path);
     empty_string =
       Some
         (value_for_key_or ~default:"" Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson
            "emptyString" _list path);
     default_int_enum =
       Some
         (value_for_key_or
            ~default:(ONE : test_int_enum)
            test_int_enum_of_yojson "defaultIntEnum" _list path);
     default_enum =
       Some
         (value_for_key_or ~default:(FOO : test_enum) test_enum_of_yojson "defaultEnum" _list path);
     default_map =
       Some (value_for_key_or ~default:[] test_string_map_of_yojson "defaultMap" _list path);
     default_double =
       Some
         (value_for_key_or ~default:1. Smaws_Lib.Smithy_api.Json_deserializers.double_of_yojson
            "defaultDouble" _list path);
     default_float =
       Some
         (value_for_key_or ~default:1. Smaws_Lib.Smithy_api.Json_deserializers.float__of_yojson
            "defaultFloat" _list path);
     default_long =
       Some
         (value_for_key_or ~default:100L Smaws_Lib.Smithy_api.Json_deserializers.long_of_yojson
            "defaultLong" _list path);
     default_integer =
       Some
         (value_for_key_or ~default:10 Smaws_Lib.Smithy_api.Json_deserializers.integer_of_yojson
            "defaultInteger" _list path);
     default_short =
       Some
         (value_for_key_or ~default:1 Smaws_Lib.Smithy_api.Json_deserializers.short_of_yojson
            "defaultShort" _list path);
     default_byte =
       Some
         (value_for_key_or ~default:1 Smaws_Lib.Smithy_api.Json_deserializers.byte_of_yojson
            "defaultByte" _list path);
     default_blob =
       Some
         (value_for_key_or ~default:(Stdlib.Bytes.of_string "abc")
            Smaws_Lib.Smithy_api.Json_deserializers.blob_of_yojson "defaultBlob" _list path);
     default_timestamp =
       Some
         (value_for_key_or
            ~default:(Stdlib.Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 0.))
            Smaws_Lib.Smithy_api.Json_deserializers.timestamp_epoch_seconds_of_yojson
            "defaultTimestamp" _list path);
     default_null_document =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.document_of_yojson
            "defaultNullDocument")
         _list path;
     default_document_list =
       Some
         (value_for_key_or ~default:(`List [])
            Smaws_Lib.Smithy_api.Json_deserializers.document_of_yojson "defaultDocumentList" _list
            path);
     default_document_boolean =
       Some
         (value_for_key_or ~default:(`Bool true)
            Smaws_Lib.Smithy_api.Json_deserializers.document_of_yojson "defaultDocumentBoolean"
            _list path);
     default_document_string =
       Some
         (value_for_key_or ~default:(`String "hi")
            Smaws_Lib.Smithy_api.Json_deserializers.document_of_yojson "defaultDocumentString" _list
            path);
     default_document_map =
       Some
         (value_for_key_or ~default:(`Assoc [])
            Smaws_Lib.Smithy_api.Json_deserializers.document_of_yojson "defaultDocumentMap" _list
            path);
     default_list =
       Some (value_for_key_or ~default:[] test_string_list_of_yojson "defaultList" _list path);
     default_boolean =
       Some
         (value_for_key_or ~default:true Smaws_Lib.Smithy_api.Json_deserializers.boolean__of_yojson
            "defaultBoolean" _list path);
     default_string =
       Some
         (value_for_key_or ~default:"hi" Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson
            "defaultString" _list path);
   }
    : operation_with_defaults_output)

let defaults_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     zero_double =
       Some
         (value_for_key_or ~default:0. Smaws_Lib.Smithy_api.Json_deserializers.double_of_yojson
            "zeroDouble" _list path);
     zero_float =
       Some
         (value_for_key_or ~default:0. Smaws_Lib.Smithy_api.Json_deserializers.float__of_yojson
            "zeroFloat" _list path);
     zero_long =
       Some
         (value_for_key_or ~default:0L Smaws_Lib.Smithy_api.Json_deserializers.long_of_yojson
            "zeroLong" _list path);
     zero_integer =
       Some
         (value_for_key_or ~default:0 Smaws_Lib.Smithy_api.Json_deserializers.integer_of_yojson
            "zeroInteger" _list path);
     zero_short =
       Some
         (value_for_key_or ~default:0 Smaws_Lib.Smithy_api.Json_deserializers.short_of_yojson
            "zeroShort" _list path);
     zero_byte =
       Some
         (value_for_key_or ~default:0 Smaws_Lib.Smithy_api.Json_deserializers.byte_of_yojson
            "zeroByte" _list path);
     empty_blob =
       Some
         (value_for_key_or ~default:(Stdlib.Bytes.of_string "")
            Smaws_Lib.Smithy_api.Json_deserializers.blob_of_yojson "emptyBlob" _list path);
     false_boolean =
       Some
         (value_for_key_or ~default:false Smaws_Lib.Smithy_api.Json_deserializers.boolean__of_yojson
            "falseBoolean" _list path);
     empty_string =
       Some
         (value_for_key_or ~default:"" Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson
            "emptyString" _list path);
     default_int_enum =
       Some
         (value_for_key_or
            ~default:(ONE : test_int_enum)
            test_int_enum_of_yojson "defaultIntEnum" _list path);
     default_enum =
       Some
         (value_for_key_or ~default:(FOO : test_enum) test_enum_of_yojson "defaultEnum" _list path);
     default_map =
       Some (value_for_key_or ~default:[] test_string_map_of_yojson "defaultMap" _list path);
     default_double =
       Some
         (value_for_key_or ~default:1. Smaws_Lib.Smithy_api.Json_deserializers.double_of_yojson
            "defaultDouble" _list path);
     default_float =
       Some
         (value_for_key_or ~default:1. Smaws_Lib.Smithy_api.Json_deserializers.float__of_yojson
            "defaultFloat" _list path);
     default_long =
       Some
         (value_for_key_or ~default:100L Smaws_Lib.Smithy_api.Json_deserializers.long_of_yojson
            "defaultLong" _list path);
     default_integer =
       Some
         (value_for_key_or ~default:10 Smaws_Lib.Smithy_api.Json_deserializers.integer_of_yojson
            "defaultInteger" _list path);
     default_short =
       Some
         (value_for_key_or ~default:1 Smaws_Lib.Smithy_api.Json_deserializers.short_of_yojson
            "defaultShort" _list path);
     default_byte =
       Some
         (value_for_key_or ~default:1 Smaws_Lib.Smithy_api.Json_deserializers.byte_of_yojson
            "defaultByte" _list path);
     default_blob =
       Some
         (value_for_key_or ~default:(Stdlib.Bytes.of_string "abc")
            Smaws_Lib.Smithy_api.Json_deserializers.blob_of_yojson "defaultBlob" _list path);
     default_timestamp =
       Some
         (value_for_key_or
            ~default:(Stdlib.Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 0.))
            Smaws_Lib.Smithy_api.Json_deserializers.timestamp_epoch_seconds_of_yojson
            "defaultTimestamp" _list path);
     default_null_document =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.document_of_yojson
            "defaultNullDocument")
         _list path;
     default_document_list =
       Some
         (value_for_key_or ~default:(`List [])
            Smaws_Lib.Smithy_api.Json_deserializers.document_of_yojson "defaultDocumentList" _list
            path);
     default_document_boolean =
       Some
         (value_for_key_or ~default:(`Bool true)
            Smaws_Lib.Smithy_api.Json_deserializers.document_of_yojson "defaultDocumentBoolean"
            _list path);
     default_document_string =
       Some
         (value_for_key_or ~default:(`String "hi")
            Smaws_Lib.Smithy_api.Json_deserializers.document_of_yojson "defaultDocumentString" _list
            path);
     default_document_map =
       Some
         (value_for_key_or ~default:(`Assoc [])
            Smaws_Lib.Smithy_api.Json_deserializers.document_of_yojson "defaultDocumentMap" _list
            path);
     default_list =
       Some (value_for_key_or ~default:[] test_string_list_of_yojson "defaultList" _list path);
     default_boolean =
       Some
         (value_for_key_or ~default:true Smaws_Lib.Smithy_api.Json_deserializers.boolean__of_yojson
            "defaultBoolean" _list path);
     default_string =
       Some
         (value_for_key_or ~default:"hi" Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson
            "defaultString" _list path);
   }
    : defaults)

let client_optional_defaults_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     member =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.integer_of_yojson "member")
         _list path;
   }
    : client_optional_defaults)

let operation_with_defaults_input_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     other_top_level_default =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.integer_of_yojson
            "otherTopLevelDefault")
         _list path;
     top_level_default =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson "topLevelDefault")
         _list path;
     client_optional_defaults =
       option_of_yojson
         (value_for_key client_optional_defaults_of_yojson "clientOptionalDefaults")
         _list path;
     defaults = option_of_yojson (value_for_key defaults_of_yojson "defaults") _list path;
   }
    : operation_with_defaults_input)

let no_input_and_output_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let my_union_of_yojson (tree : t) path =
  let key, value_ = union_member_of_yojson tree path in
  (match key with
   | "structureValue" ->
       StructureValue (Shared.Json_deserializers.greeting_struct_of_yojson value_ path)
   | "mapValue" -> MapValue (Shared.Json_deserializers.string_map_of_yojson value_ path)
   | "listValue" -> ListValue (Shared.Json_deserializers.string_list_of_yojson value_ path)
   | "intEnumValue" -> IntEnumValue (Shared.Json_deserializers.integer_enum_of_yojson value_ path)
   | "enumValue" -> EnumValue (Shared.Json_deserializers.foo_enum_of_yojson value_ path)
   | "timestampValue" ->
       TimestampValue
         (Smaws_Lib.Smithy_api.Json_deserializers.timestamp_epoch_seconds_of_yojson value_ path)
   | "blobValue" -> BlobValue (Smaws_Lib.Smithy_api.Json_deserializers.blob_of_yojson value_ path)
   | "numberValue" ->
       NumberValue (Smaws_Lib.Smithy_api.Json_deserializers.integer_of_yojson value_ path)
   | "booleanValue" ->
       BooleanValue (Smaws_Lib.Smithy_api.Json_deserializers.boolean__of_yojson value_ path)
   | "stringValue" ->
       StringValue (Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson value_ path)
   | _ as unknown -> raise (deserialize_unknown_enum_value_error path "MyUnion" unknown)
    : my_union)

let json_unions_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ contents = option_of_yojson (value_for_key my_union_of_yojson "contents") _list path }
    : json_unions_output)

let json_unions_input_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ contents = option_of_yojson (value_for_key my_union_of_yojson "contents") _list path }
    : json_unions_input)

let invalid_greeting_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     message =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson "Message")
         _list path;
   }
    : invalid_greeting)

let foo_error_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let complex_nested_error_data_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     foo =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson "Foo")
         _list path;
   }
    : complex_nested_error_data)

let complex_error_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     nested =
       option_of_yojson (value_for_key complex_nested_error_data_of_yojson "Nested") _list path;
     top_level =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson "TopLevel")
         _list path;
   }
    : complex_error)

let greeting_with_errors_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     greeting =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson "greeting")
         _list path;
   }
    : greeting_with_errors_output)

let greeting_with_errors_input_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     greeting =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson "greeting")
         _list path;
   }
    : greeting_with_errors_input)

let endpoint_with_host_label_operation_input_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     label =
       value_for_key_or ~default:"" Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson
         "label" _list path;
   }
    : endpoint_with_host_label_operation_input)

let empty_input_and_empty_output_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let empty_input_and_empty_output_input_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let content_type_parameters_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let content_type_parameters_input_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     value =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.integer_of_yojson "value")
         _list path;
   }
    : content_type_parameters_input)
