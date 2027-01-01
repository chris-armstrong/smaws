(** JSON RPC 10 client library built on EIO. *)

open Types

(** {1:types Types} *)

module Types = Types

(** {1:builders Builders} *)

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
(** {1:operations Operations} *)

module ContentTypeParameters : sig
  val error_to_string : [ | Smaws_Lib.Protocols.AwsJson.error ] -> string

  val request :
    'http_type Smaws_Lib.Context.t ->
    content_type_parameters_input ->
    (content_type_parameters_output, [> Smaws_Lib.Protocols.AwsJson.error ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    content_type_parameters_input ->
    ( content_type_parameters_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "The example tests how servers must support requests containing a `Content-Type` header with \
   parameters."]

module EmptyInputAndEmptyOutput : sig
  val error_to_string : [ | Smaws_Lib.Protocols.AwsJson.error ] -> string

  val request :
    'http_type Smaws_Lib.Context.t ->
    empty_input_and_empty_output_input ->
    (empty_input_and_empty_output_output, [> Smaws_Lib.Protocols.AwsJson.error ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    empty_input_and_empty_output_input ->
    ( empty_input_and_empty_output_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "The example tests how requests and responses are serialized when there's no request or response \
   payload because the operation has an empty input and empty output structure that reuses the \
   same shape. While this should be rare, code generators must support this."]

module EndpointOperation : sig
  val error_to_string : [ | Smaws_Lib.Protocols.AwsJson.error ] -> string

  val request :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    (Smaws_Lib.Smithy_api.Types.unit_, [> Smaws_Lib.Protocols.AwsJson.error ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc ""]

module EndpointWithHostLabelOperation : sig
  val error_to_string : [ | Smaws_Lib.Protocols.AwsJson.error ] -> string

  val request :
    'http_type Smaws_Lib.Context.t ->
    endpoint_with_host_label_operation_input ->
    (Smaws_Lib.Smithy_api.Types.unit_, [> Smaws_Lib.Protocols.AwsJson.error ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    endpoint_with_host_label_operation_input ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc ""]

module GreetingWithErrors : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ComplexError of complex_error
    | `FooError of foo_error
    | `InvalidGreeting of invalid_greeting ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    greeting_with_errors_input ->
    ( greeting_with_errors_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ComplexError of complex_error
      | `FooError of foo_error
      | `InvalidGreeting of invalid_greeting ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    greeting_with_errors_input ->
    ( greeting_with_errors_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ComplexError of complex_error
      | `FooError of foo_error
      | `InvalidGreeting of invalid_greeting ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This operation has three possible return values: 1. A successful response in the form of \
   GreetingWithErrorsOutput 2. An InvalidGreeting error. 3. A ComplexError error. Implementations \
   must be able to successfully take a response and properly deserialize successful and error \
   responses."]

module HostWithPathOperation : sig
  val error_to_string : [ | Smaws_Lib.Protocols.AwsJson.error ] -> string

  val request :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    (Smaws_Lib.Smithy_api.Types.unit_, [> Smaws_Lib.Protocols.AwsJson.error ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc ""]

module JsonUnions : sig
  val error_to_string : [ | Smaws_Lib.Protocols.AwsJson.error ] -> string

  val request :
    'http_type Smaws_Lib.Context.t ->
    json_unions_input ->
    (json_unions_output, [> Smaws_Lib.Protocols.AwsJson.error ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    json_unions_input ->
    ( json_unions_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "This operation uses unions for inputs and outputs."]

module NoInputAndNoOutput : sig
  val error_to_string : [ | Smaws_Lib.Protocols.AwsJson.error ] -> string

  val request :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    (Smaws_Lib.Smithy_api.Types.unit_, [> Smaws_Lib.Protocols.AwsJson.error ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "The example tests how requests and responses are serialized when there's no request or response \
   payload because the operation has no input or output. While this should be rare, code \
   generators must support this."]

module NoInputAndOutput : sig
  val error_to_string : [ | Smaws_Lib.Protocols.AwsJson.error ] -> string

  val request :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    (no_input_and_output_output, [> Smaws_Lib.Protocols.AwsJson.error ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    ( no_input_and_output_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "The example tests how requests and responses are serialized when there's no request or response \
   payload because the operation has no input and the output is empty. While this should be rare, \
   code generators must support this."]

module OperationWithDefaults : sig
  val error_to_string : [ | Smaws_Lib.Protocols.AwsJson.error ] -> string

  val request :
    'http_type Smaws_Lib.Context.t ->
    operation_with_defaults_input ->
    (operation_with_defaults_output, [> Smaws_Lib.Protocols.AwsJson.error ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    operation_with_defaults_input ->
    ( operation_with_defaults_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc ""]

module OperationWithNestedStructure : sig
  val error_to_string : [ | Smaws_Lib.Protocols.AwsJson.error ] -> string

  val request :
    'http_type Smaws_Lib.Context.t ->
    operation_with_nested_structure_input ->
    (operation_with_nested_structure_output, [> Smaws_Lib.Protocols.AwsJson.error ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    operation_with_nested_structure_input ->
    ( operation_with_nested_structure_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc ""]

module OperationWithRequiredMembers : sig
  val error_to_string : [ | Smaws_Lib.Protocols.AwsJson.error ] -> string

  val request :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    (operation_with_required_members_output, [> Smaws_Lib.Protocols.AwsJson.error ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    ( operation_with_required_members_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc ""]

module OperationWithRequiredMembersWithDefaults : sig
  val error_to_string : [ | Smaws_Lib.Protocols.AwsJson.error ] -> string

  val request :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    ( operation_with_required_members_with_defaults_output,
      [> Smaws_Lib.Protocols.AwsJson.error ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    ( operation_with_required_members_with_defaults_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc ""]

module PutWithContentEncoding : sig
  val error_to_string : [ | Smaws_Lib.Protocols.AwsJson.error ] -> string

  val request :
    'http_type Smaws_Lib.Context.t ->
    put_with_content_encoding_input ->
    (Smaws_Lib.Smithy_api.Types.unit_, [> Smaws_Lib.Protocols.AwsJson.error ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    put_with_content_encoding_input ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc ""]

module QueryCompatibleOperation : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CustomCodeError of custom_code_error
    | `NoCustomCodeError of no_custom_code_error ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `CustomCodeError of custom_code_error
      | `NoCustomCodeError of no_custom_code_error ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `CustomCodeError of custom_code_error
      | `NoCustomCodeError of no_custom_code_error ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc ""]

module QueryIncompatibleOperation : sig
  val error_to_string : [ | Smaws_Lib.Protocols.AwsJson.error ] -> string

  val request :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    (Smaws_Lib.Smithy_api.Types.unit_, [> Smaws_Lib.Protocols.AwsJson.error ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc ""]

(** {1:service Service metadata and endpoint resolution} *)
module SimpleScalarProperties : sig
  val error_to_string : [ | Smaws_Lib.Protocols.AwsJson.error ] -> string

  val request :
    'http_type Smaws_Lib.Context.t ->
    simple_scalar_properties_input ->
    (simple_scalar_properties_output, [> Smaws_Lib.Protocols.AwsJson.error ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    simple_scalar_properties_input ->
    ( simple_scalar_properties_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc ""]

module Service_metadata = Service_metadata

(** {1:Serialization and Deserialization} *)

module Json_serializers = Json_serializers
module Json_deserializers = Json_deserializers
