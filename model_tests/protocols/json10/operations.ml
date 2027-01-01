open Types
open Service_metadata

module ContentTypeParameters = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : content_type_parameters_input) =
    let input = Json_serializers.content_type_parameters_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"JsonRpc10.ContentTypeParameters" ~service ~context ~input
      ~output_deserializer:Json_deserializers.content_type_parameters_output_of_yojson
      ~error_deserializer

  let request_with_metadata context (request : content_type_parameters_input) =
    let input = Json_serializers.content_type_parameters_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"JsonRpc10.ContentTypeParameters" ~service ~context ~input
      ~output_deserializer:Json_deserializers.content_type_parameters_output_of_yojson
      ~error_deserializer
end

module EmptyInputAndEmptyOutput = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : empty_input_and_empty_output_input) =
    let input = Json_serializers.empty_input_and_empty_output_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"JsonRpc10.EmptyInputAndEmptyOutput" ~service ~context ~input
      ~output_deserializer:Json_deserializers.empty_input_and_empty_output_output_of_yojson
      ~error_deserializer

  let request_with_metadata context (request : empty_input_and_empty_output_input) =
    let input = Json_serializers.empty_input_and_empty_output_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"JsonRpc10.EmptyInputAndEmptyOutput" ~service ~context ~input
      ~output_deserializer:Json_deserializers.empty_input_and_empty_output_output_of_yojson
      ~error_deserializer
end

module EndpointOperation = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    let input = Smaws_Lib.Smithy_api.Json_serializers.unit__to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"JsonRpc10.EndpointOperation" ~service ~context ~input
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    let input = Smaws_Lib.Smithy_api.Json_serializers.unit__to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"JsonRpc10.EndpointOperation" ~service ~context ~input
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer
end

module EndpointWithHostLabelOperation = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : endpoint_with_host_label_operation_input) =
    let input = Json_serializers.endpoint_with_host_label_operation_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"JsonRpc10.EndpointWithHostLabelOperation" ~service ~context ~input
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request_with_metadata context (request : endpoint_with_host_label_operation_input) =
    let input = Json_serializers.endpoint_with_host_label_operation_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"JsonRpc10.EndpointWithHostLabelOperation" ~service ~context ~input
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer
end

module GreetingWithErrors = struct
  let error_to_string = function
    | `ComplexError _ -> "aws.protocoltests.json10#ComplexError"
    | `FooError _ -> "aws.protocoltests.json10#FooError"
    | `InvalidGreeting _ -> "aws.protocoltests.json10#InvalidGreeting"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ComplexError" -> `ComplexError (Json_deserializers.complex_error_of_yojson tree path)
      | _, "FooError" -> `FooError (Json_deserializers.foo_error_of_yojson tree path)
      | _, "InvalidGreeting" ->
          `InvalidGreeting (Json_deserializers.invalid_greeting_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : greeting_with_errors_input) =
    let input = Json_serializers.greeting_with_errors_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"JsonRpc10.GreetingWithErrors" ~service ~context ~input
      ~output_deserializer:Json_deserializers.greeting_with_errors_output_of_yojson
      ~error_deserializer

  let request_with_metadata context (request : greeting_with_errors_input) =
    let input = Json_serializers.greeting_with_errors_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"JsonRpc10.GreetingWithErrors" ~service ~context ~input
      ~output_deserializer:Json_deserializers.greeting_with_errors_output_of_yojson
      ~error_deserializer
end

module HostWithPathOperation = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    let input = Smaws_Lib.Smithy_api.Json_serializers.unit__to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"JsonRpc10.HostWithPathOperation" ~service ~context ~input
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    let input = Smaws_Lib.Smithy_api.Json_serializers.unit__to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"JsonRpc10.HostWithPathOperation" ~service ~context ~input
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer
end

module JsonUnions = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : json_unions_input) =
    let input = Json_serializers.json_unions_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[] ~shape_name:"JsonRpc10.JsonUnions"
      ~service ~context ~input ~output_deserializer:Json_deserializers.json_unions_output_of_yojson
      ~error_deserializer

  let request_with_metadata context (request : json_unions_input) =
    let input = Json_serializers.json_unions_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"JsonRpc10.JsonUnions" ~service ~context ~input
      ~output_deserializer:Json_deserializers.json_unions_output_of_yojson ~error_deserializer
end

module NoInputAndNoOutput = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    let input = Smaws_Lib.Smithy_api.Json_serializers.unit__to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"JsonRpc10.NoInputAndNoOutput" ~service ~context ~input
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    let input = Smaws_Lib.Smithy_api.Json_serializers.unit__to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"JsonRpc10.NoInputAndNoOutput" ~service ~context ~input
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer
end

module NoInputAndOutput = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    let input = Smaws_Lib.Smithy_api.Json_serializers.unit__to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[] ~shape_name:"JsonRpc10.NoInputAndOutput"
      ~service ~context ~input
      ~output_deserializer:Json_deserializers.no_input_and_output_output_of_yojson
      ~error_deserializer

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    let input = Smaws_Lib.Smithy_api.Json_serializers.unit__to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"JsonRpc10.NoInputAndOutput" ~service ~context ~input
      ~output_deserializer:Json_deserializers.no_input_and_output_output_of_yojson
      ~error_deserializer
end

module OperationWithDefaults = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : operation_with_defaults_input) =
    let input = Json_serializers.operation_with_defaults_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"JsonRpc10.OperationWithDefaults" ~service ~context ~input
      ~output_deserializer:Json_deserializers.operation_with_defaults_output_of_yojson
      ~error_deserializer

  let request_with_metadata context (request : operation_with_defaults_input) =
    let input = Json_serializers.operation_with_defaults_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"JsonRpc10.OperationWithDefaults" ~service ~context ~input
      ~output_deserializer:Json_deserializers.operation_with_defaults_output_of_yojson
      ~error_deserializer
end

module OperationWithNestedStructure = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : operation_with_nested_structure_input) =
    let input = Json_serializers.operation_with_nested_structure_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"JsonRpc10.OperationWithNestedStructure" ~service ~context ~input
      ~output_deserializer:Json_deserializers.operation_with_nested_structure_output_of_yojson
      ~error_deserializer

  let request_with_metadata context (request : operation_with_nested_structure_input) =
    let input = Json_serializers.operation_with_nested_structure_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"JsonRpc10.OperationWithNestedStructure" ~service ~context ~input
      ~output_deserializer:Json_deserializers.operation_with_nested_structure_output_of_yojson
      ~error_deserializer
end

module OperationWithRequiredMembers = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    let input = Smaws_Lib.Smithy_api.Json_serializers.unit__to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"JsonRpc10.OperationWithRequiredMembers" ~service ~context ~input
      ~output_deserializer:Json_deserializers.operation_with_required_members_output_of_yojson
      ~error_deserializer

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    let input = Smaws_Lib.Smithy_api.Json_serializers.unit__to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"JsonRpc10.OperationWithRequiredMembers" ~service ~context ~input
      ~output_deserializer:Json_deserializers.operation_with_required_members_output_of_yojson
      ~error_deserializer
end

module OperationWithRequiredMembersWithDefaults = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    let input = Smaws_Lib.Smithy_api.Json_serializers.unit__to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"JsonRpc10.OperationWithRequiredMembersWithDefaults" ~service ~context ~input
      ~output_deserializer:
        Json_deserializers.operation_with_required_members_with_defaults_output_of_yojson
      ~error_deserializer

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    let input = Smaws_Lib.Smithy_api.Json_serializers.unit__to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"JsonRpc10.OperationWithRequiredMembersWithDefaults" ~service ~context ~input
      ~output_deserializer:
        Json_deserializers.operation_with_required_members_with_defaults_output_of_yojson
      ~error_deserializer
end

module PutWithContentEncoding = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : put_with_content_encoding_input) =
    let input = Json_serializers.put_with_content_encoding_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"JsonRpc10.PutWithContentEncoding" ~service ~context ~input
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request_with_metadata context (request : put_with_content_encoding_input) =
    let input = Json_serializers.put_with_content_encoding_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"JsonRpc10.PutWithContentEncoding" ~service ~context ~input
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer
end

module QueryCompatibleOperation = struct
  let error_to_string = function
    | `CustomCodeError _ -> "aws.protocoltests.json10#CustomCodeError"
    | `NoCustomCodeError _ -> "aws.protocoltests.json10#NoCustomCodeError"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CustomCodeError" ->
          `CustomCodeError (Json_deserializers.custom_code_error_of_yojson tree path)
      | _, "NoCustomCodeError" ->
          `NoCustomCodeError (Json_deserializers.no_custom_code_error_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    let input = Smaws_Lib.Smithy_api.Json_serializers.unit__to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"JsonRpc10.QueryCompatibleOperation" ~service ~context ~input
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    let input = Smaws_Lib.Smithy_api.Json_serializers.unit__to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"JsonRpc10.QueryCompatibleOperation" ~service ~context ~input
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer
end

module QueryIncompatibleOperation = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    let input = Smaws_Lib.Smithy_api.Json_serializers.unit__to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"JsonRpc10.QueryIncompatibleOperation" ~service ~context ~input
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    let input = Smaws_Lib.Smithy_api.Json_serializers.unit__to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"JsonRpc10.QueryIncompatibleOperation" ~service ~context ~input
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer
end

module SimpleScalarProperties = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : simple_scalar_properties_input) =
    let input = Json_serializers.simple_scalar_properties_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"JsonRpc10.SimpleScalarProperties" ~service ~context ~input
      ~output_deserializer:Json_deserializers.simple_scalar_properties_output_of_yojson
      ~error_deserializer

  let request_with_metadata context (request : simple_scalar_properties_input) =
    let input = Json_serializers.simple_scalar_properties_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"JsonRpc10.SimpleScalarProperties" ~service ~context ~input
      ~output_deserializer:Json_deserializers.simple_scalar_properties_output_of_yojson
      ~error_deserializer
end
