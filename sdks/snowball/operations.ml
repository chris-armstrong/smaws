open Types
open Service_metadata

module CancelCluster = struct
  let error_to_string = function
    | `InvalidJobStateException _ -> "com.amazonaws.snowball#InvalidJobStateException"
    | `InvalidResourceException _ -> "com.amazonaws.snowball#InvalidResourceException"
    | `KMSRequestFailedException _ -> "com.amazonaws.snowball#KMSRequestFailedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidJobStateException" ->
          `InvalidJobStateException
            (Json_deserializers.invalid_job_state_exception_of_yojson tree path)
      | _, "InvalidResourceException" ->
          `InvalidResourceException
            (Json_deserializers.invalid_resource_exception_of_yojson tree path)
      | _, "KMSRequestFailedException" ->
          `KMSRequestFailedException
            (Json_deserializers.kms_request_failed_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : cancel_cluster_request) =
    let input = Json_serializers.cancel_cluster_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.CancelCluster" ~service ~context ~input
      ~output_deserializer:Json_deserializers.cancel_cluster_result_of_yojson ~error_deserializer

  let request_with_metadata context (request : cancel_cluster_request) =
    let input = Json_serializers.cancel_cluster_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.CancelCluster" ~service ~context ~input
      ~output_deserializer:Json_deserializers.cancel_cluster_result_of_yojson ~error_deserializer
end

module CancelJob = struct
  let error_to_string = function
    | `InvalidJobStateException _ -> "com.amazonaws.snowball#InvalidJobStateException"
    | `InvalidResourceException _ -> "com.amazonaws.snowball#InvalidResourceException"
    | `KMSRequestFailedException _ -> "com.amazonaws.snowball#KMSRequestFailedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidJobStateException" ->
          `InvalidJobStateException
            (Json_deserializers.invalid_job_state_exception_of_yojson tree path)
      | _, "InvalidResourceException" ->
          `InvalidResourceException
            (Json_deserializers.invalid_resource_exception_of_yojson tree path)
      | _, "KMSRequestFailedException" ->
          `KMSRequestFailedException
            (Json_deserializers.kms_request_failed_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : cancel_job_request) =
    let input = Json_serializers.cancel_job_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.CancelJob" ~service ~context ~input
      ~output_deserializer:Json_deserializers.cancel_job_result_of_yojson ~error_deserializer

  let request_with_metadata context (request : cancel_job_request) =
    let input = Json_serializers.cancel_job_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.CancelJob" ~service ~context ~input
      ~output_deserializer:Json_deserializers.cancel_job_result_of_yojson ~error_deserializer
end

module CreateAddress = struct
  let error_to_string = function
    | `InvalidAddressException _ -> "com.amazonaws.snowball#InvalidAddressException"
    | `UnsupportedAddressException _ -> "com.amazonaws.snowball#UnsupportedAddressException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidAddressException" ->
          `InvalidAddressException
            (Json_deserializers.invalid_address_exception_of_yojson tree path)
      | _, "UnsupportedAddressException" ->
          `UnsupportedAddressException
            (Json_deserializers.unsupported_address_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : create_address_request) =
    let input = Json_serializers.create_address_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.CreateAddress" ~service ~context ~input
      ~output_deserializer:Json_deserializers.create_address_result_of_yojson ~error_deserializer

  let request_with_metadata context (request : create_address_request) =
    let input = Json_serializers.create_address_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.CreateAddress" ~service ~context ~input
      ~output_deserializer:Json_deserializers.create_address_result_of_yojson ~error_deserializer
end

module CreateCluster = struct
  let error_to_string = function
    | `Ec2RequestFailedException _ -> "com.amazonaws.snowball#Ec2RequestFailedException"
    | `InvalidInputCombinationException _ ->
        "com.amazonaws.snowball#InvalidInputCombinationException"
    | `InvalidResourceException _ -> "com.amazonaws.snowball#InvalidResourceException"
    | `KMSRequestFailedException _ -> "com.amazonaws.snowball#KMSRequestFailedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "Ec2RequestFailedException" ->
          `Ec2RequestFailedException
            (Json_deserializers.ec2_request_failed_exception_of_yojson tree path)
      | _, "InvalidInputCombinationException" ->
          `InvalidInputCombinationException
            (Json_deserializers.invalid_input_combination_exception_of_yojson tree path)
      | _, "InvalidResourceException" ->
          `InvalidResourceException
            (Json_deserializers.invalid_resource_exception_of_yojson tree path)
      | _, "KMSRequestFailedException" ->
          `KMSRequestFailedException
            (Json_deserializers.kms_request_failed_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : create_cluster_request) =
    let input = Json_serializers.create_cluster_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.CreateCluster" ~service ~context ~input
      ~output_deserializer:Json_deserializers.create_cluster_result_of_yojson ~error_deserializer

  let request_with_metadata context (request : create_cluster_request) =
    let input = Json_serializers.create_cluster_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.CreateCluster" ~service ~context ~input
      ~output_deserializer:Json_deserializers.create_cluster_result_of_yojson ~error_deserializer
end

module CreateJob = struct
  let error_to_string = function
    | `ClusterLimitExceededException _ -> "com.amazonaws.snowball#ClusterLimitExceededException"
    | `Ec2RequestFailedException _ -> "com.amazonaws.snowball#Ec2RequestFailedException"
    | `InvalidInputCombinationException _ ->
        "com.amazonaws.snowball#InvalidInputCombinationException"
    | `InvalidResourceException _ -> "com.amazonaws.snowball#InvalidResourceException"
    | `KMSRequestFailedException _ -> "com.amazonaws.snowball#KMSRequestFailedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ClusterLimitExceededException" ->
          `ClusterLimitExceededException
            (Json_deserializers.cluster_limit_exceeded_exception_of_yojson tree path)
      | _, "Ec2RequestFailedException" ->
          `Ec2RequestFailedException
            (Json_deserializers.ec2_request_failed_exception_of_yojson tree path)
      | _, "InvalidInputCombinationException" ->
          `InvalidInputCombinationException
            (Json_deserializers.invalid_input_combination_exception_of_yojson tree path)
      | _, "InvalidResourceException" ->
          `InvalidResourceException
            (Json_deserializers.invalid_resource_exception_of_yojson tree path)
      | _, "KMSRequestFailedException" ->
          `KMSRequestFailedException
            (Json_deserializers.kms_request_failed_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : create_job_request) =
    let input = Json_serializers.create_job_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.CreateJob" ~service ~context ~input
      ~output_deserializer:Json_deserializers.create_job_result_of_yojson ~error_deserializer

  let request_with_metadata context (request : create_job_request) =
    let input = Json_serializers.create_job_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.CreateJob" ~service ~context ~input
      ~output_deserializer:Json_deserializers.create_job_result_of_yojson ~error_deserializer
end

module CreateLongTermPricing = struct
  let error_to_string = function
    | `InvalidResourceException _ -> "com.amazonaws.snowball#InvalidResourceException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidResourceException" ->
          `InvalidResourceException
            (Json_deserializers.invalid_resource_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : create_long_term_pricing_request) =
    let input = Json_serializers.create_long_term_pricing_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.CreateLongTermPricing" ~service ~context ~input
      ~output_deserializer:Json_deserializers.create_long_term_pricing_result_of_yojson
      ~error_deserializer

  let request_with_metadata context (request : create_long_term_pricing_request) =
    let input = Json_serializers.create_long_term_pricing_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.CreateLongTermPricing" ~service ~context ~input
      ~output_deserializer:Json_deserializers.create_long_term_pricing_result_of_yojson
      ~error_deserializer
end

module CreateReturnShippingLabel = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.snowball#ConflictException"
    | `InvalidInputCombinationException _ ->
        "com.amazonaws.snowball#InvalidInputCombinationException"
    | `InvalidJobStateException _ -> "com.amazonaws.snowball#InvalidJobStateException"
    | `InvalidResourceException _ -> "com.amazonaws.snowball#InvalidResourceException"
    | `ReturnShippingLabelAlreadyExistsException _ ->
        "com.amazonaws.snowball#ReturnShippingLabelAlreadyExistsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InvalidInputCombinationException" ->
          `InvalidInputCombinationException
            (Json_deserializers.invalid_input_combination_exception_of_yojson tree path)
      | _, "InvalidJobStateException" ->
          `InvalidJobStateException
            (Json_deserializers.invalid_job_state_exception_of_yojson tree path)
      | _, "InvalidResourceException" ->
          `InvalidResourceException
            (Json_deserializers.invalid_resource_exception_of_yojson tree path)
      | _, "ReturnShippingLabelAlreadyExistsException" ->
          `ReturnShippingLabelAlreadyExistsException
            (Json_deserializers.return_shipping_label_already_exists_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : create_return_shipping_label_request) =
    let input = Json_serializers.create_return_shipping_label_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.CreateReturnShippingLabel" ~service ~context
      ~input ~output_deserializer:Json_deserializers.create_return_shipping_label_result_of_yojson
      ~error_deserializer

  let request_with_metadata context (request : create_return_shipping_label_request) =
    let input = Json_serializers.create_return_shipping_label_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.CreateReturnShippingLabel" ~service ~context
      ~input ~output_deserializer:Json_deserializers.create_return_shipping_label_result_of_yojson
      ~error_deserializer
end

module DescribeAddress = struct
  let error_to_string = function
    | `InvalidResourceException _ -> "com.amazonaws.snowball#InvalidResourceException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidResourceException" ->
          `InvalidResourceException
            (Json_deserializers.invalid_resource_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : describe_address_request) =
    let input = Json_serializers.describe_address_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.DescribeAddress" ~service ~context ~input
      ~output_deserializer:Json_deserializers.describe_address_result_of_yojson ~error_deserializer

  let request_with_metadata context (request : describe_address_request) =
    let input = Json_serializers.describe_address_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.DescribeAddress" ~service ~context ~input
      ~output_deserializer:Json_deserializers.describe_address_result_of_yojson ~error_deserializer
end

module DescribeAddresses = struct
  let error_to_string = function
    | `InvalidNextTokenException _ -> "com.amazonaws.snowball#InvalidNextTokenException"
    | `InvalidResourceException _ -> "com.amazonaws.snowball#InvalidResourceException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidResourceException" ->
          `InvalidResourceException
            (Json_deserializers.invalid_resource_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : describe_addresses_request) =
    let input = Json_serializers.describe_addresses_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.DescribeAddresses" ~service ~context ~input
      ~output_deserializer:Json_deserializers.describe_addresses_result_of_yojson
      ~error_deserializer

  let request_with_metadata context (request : describe_addresses_request) =
    let input = Json_serializers.describe_addresses_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.DescribeAddresses" ~service ~context ~input
      ~output_deserializer:Json_deserializers.describe_addresses_result_of_yojson
      ~error_deserializer
end

module DescribeCluster = struct
  let error_to_string = function
    | `InvalidResourceException _ -> "com.amazonaws.snowball#InvalidResourceException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidResourceException" ->
          `InvalidResourceException
            (Json_deserializers.invalid_resource_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : describe_cluster_request) =
    let input = Json_serializers.describe_cluster_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.DescribeCluster" ~service ~context ~input
      ~output_deserializer:Json_deserializers.describe_cluster_result_of_yojson ~error_deserializer

  let request_with_metadata context (request : describe_cluster_request) =
    let input = Json_serializers.describe_cluster_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.DescribeCluster" ~service ~context ~input
      ~output_deserializer:Json_deserializers.describe_cluster_result_of_yojson ~error_deserializer
end

module DescribeJob = struct
  let error_to_string = function
    | `InvalidResourceException _ -> "com.amazonaws.snowball#InvalidResourceException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidResourceException" ->
          `InvalidResourceException
            (Json_deserializers.invalid_resource_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : describe_job_request) =
    let input = Json_serializers.describe_job_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.DescribeJob" ~service ~context ~input
      ~output_deserializer:Json_deserializers.describe_job_result_of_yojson ~error_deserializer

  let request_with_metadata context (request : describe_job_request) =
    let input = Json_serializers.describe_job_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.DescribeJob" ~service ~context ~input
      ~output_deserializer:Json_deserializers.describe_job_result_of_yojson ~error_deserializer
end

module DescribeReturnShippingLabel = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.snowball#ConflictException"
    | `InvalidJobStateException _ -> "com.amazonaws.snowball#InvalidJobStateException"
    | `InvalidResourceException _ -> "com.amazonaws.snowball#InvalidResourceException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InvalidJobStateException" ->
          `InvalidJobStateException
            (Json_deserializers.invalid_job_state_exception_of_yojson tree path)
      | _, "InvalidResourceException" ->
          `InvalidResourceException
            (Json_deserializers.invalid_resource_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : describe_return_shipping_label_request) =
    let input = Json_serializers.describe_return_shipping_label_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.DescribeReturnShippingLabel" ~service ~context
      ~input ~output_deserializer:Json_deserializers.describe_return_shipping_label_result_of_yojson
      ~error_deserializer

  let request_with_metadata context (request : describe_return_shipping_label_request) =
    let input = Json_serializers.describe_return_shipping_label_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.DescribeReturnShippingLabel" ~service ~context
      ~input ~output_deserializer:Json_deserializers.describe_return_shipping_label_result_of_yojson
      ~error_deserializer
end

module GetJobManifest = struct
  let error_to_string = function
    | `InvalidJobStateException _ -> "com.amazonaws.snowball#InvalidJobStateException"
    | `InvalidResourceException _ -> "com.amazonaws.snowball#InvalidResourceException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidJobStateException" ->
          `InvalidJobStateException
            (Json_deserializers.invalid_job_state_exception_of_yojson tree path)
      | _, "InvalidResourceException" ->
          `InvalidResourceException
            (Json_deserializers.invalid_resource_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : get_job_manifest_request) =
    let input = Json_serializers.get_job_manifest_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.GetJobManifest" ~service ~context ~input
      ~output_deserializer:Json_deserializers.get_job_manifest_result_of_yojson ~error_deserializer

  let request_with_metadata context (request : get_job_manifest_request) =
    let input = Json_serializers.get_job_manifest_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.GetJobManifest" ~service ~context ~input
      ~output_deserializer:Json_deserializers.get_job_manifest_result_of_yojson ~error_deserializer
end

module GetJobUnlockCode = struct
  let error_to_string = function
    | `InvalidJobStateException _ -> "com.amazonaws.snowball#InvalidJobStateException"
    | `InvalidResourceException _ -> "com.amazonaws.snowball#InvalidResourceException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidJobStateException" ->
          `InvalidJobStateException
            (Json_deserializers.invalid_job_state_exception_of_yojson tree path)
      | _, "InvalidResourceException" ->
          `InvalidResourceException
            (Json_deserializers.invalid_resource_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : get_job_unlock_code_request) =
    let input = Json_serializers.get_job_unlock_code_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.GetJobUnlockCode" ~service ~context ~input
      ~output_deserializer:Json_deserializers.get_job_unlock_code_result_of_yojson
      ~error_deserializer

  let request_with_metadata context (request : get_job_unlock_code_request) =
    let input = Json_serializers.get_job_unlock_code_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.GetJobUnlockCode" ~service ~context ~input
      ~output_deserializer:Json_deserializers.get_job_unlock_code_result_of_yojson
      ~error_deserializer
end

module GetSnowballUsage = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : get_snowball_usage_request) =
    let input = Json_serializers.get_snowball_usage_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.GetSnowballUsage" ~service ~context ~input
      ~output_deserializer:Json_deserializers.get_snowball_usage_result_of_yojson
      ~error_deserializer

  let request_with_metadata context (request : get_snowball_usage_request) =
    let input = Json_serializers.get_snowball_usage_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.GetSnowballUsage" ~service ~context ~input
      ~output_deserializer:Json_deserializers.get_snowball_usage_result_of_yojson
      ~error_deserializer
end

module GetSoftwareUpdates = struct
  let error_to_string = function
    | `InvalidJobStateException _ -> "com.amazonaws.snowball#InvalidJobStateException"
    | `InvalidResourceException _ -> "com.amazonaws.snowball#InvalidResourceException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidJobStateException" ->
          `InvalidJobStateException
            (Json_deserializers.invalid_job_state_exception_of_yojson tree path)
      | _, "InvalidResourceException" ->
          `InvalidResourceException
            (Json_deserializers.invalid_resource_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : get_software_updates_request) =
    let input = Json_serializers.get_software_updates_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.GetSoftwareUpdates" ~service ~context ~input
      ~output_deserializer:Json_deserializers.get_software_updates_result_of_yojson
      ~error_deserializer

  let request_with_metadata context (request : get_software_updates_request) =
    let input = Json_serializers.get_software_updates_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.GetSoftwareUpdates" ~service ~context ~input
      ~output_deserializer:Json_deserializers.get_software_updates_result_of_yojson
      ~error_deserializer
end

module ListClusterJobs = struct
  let error_to_string = function
    | `InvalidNextTokenException _ -> "com.amazonaws.snowball#InvalidNextTokenException"
    | `InvalidResourceException _ -> "com.amazonaws.snowball#InvalidResourceException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidResourceException" ->
          `InvalidResourceException
            (Json_deserializers.invalid_resource_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : list_cluster_jobs_request) =
    let input = Json_serializers.list_cluster_jobs_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.ListClusterJobs" ~service ~context ~input
      ~output_deserializer:Json_deserializers.list_cluster_jobs_result_of_yojson ~error_deserializer

  let request_with_metadata context (request : list_cluster_jobs_request) =
    let input = Json_serializers.list_cluster_jobs_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.ListClusterJobs" ~service ~context ~input
      ~output_deserializer:Json_deserializers.list_cluster_jobs_result_of_yojson ~error_deserializer
end

module ListClusters = struct
  let error_to_string = function
    | `InvalidNextTokenException _ -> "com.amazonaws.snowball#InvalidNextTokenException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : list_clusters_request) =
    let input = Json_serializers.list_clusters_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.ListClusters" ~service ~context ~input
      ~output_deserializer:Json_deserializers.list_clusters_result_of_yojson ~error_deserializer

  let request_with_metadata context (request : list_clusters_request) =
    let input = Json_serializers.list_clusters_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.ListClusters" ~service ~context ~input
      ~output_deserializer:Json_deserializers.list_clusters_result_of_yojson ~error_deserializer
end

module ListCompatibleImages = struct
  let error_to_string = function
    | `Ec2RequestFailedException _ -> "com.amazonaws.snowball#Ec2RequestFailedException"
    | `InvalidNextTokenException _ -> "com.amazonaws.snowball#InvalidNextTokenException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "Ec2RequestFailedException" ->
          `Ec2RequestFailedException
            (Json_deserializers.ec2_request_failed_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : list_compatible_images_request) =
    let input = Json_serializers.list_compatible_images_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.ListCompatibleImages" ~service ~context ~input
      ~output_deserializer:Json_deserializers.list_compatible_images_result_of_yojson
      ~error_deserializer

  let request_with_metadata context (request : list_compatible_images_request) =
    let input = Json_serializers.list_compatible_images_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.ListCompatibleImages" ~service ~context ~input
      ~output_deserializer:Json_deserializers.list_compatible_images_result_of_yojson
      ~error_deserializer
end

module ListJobs = struct
  let error_to_string = function
    | `InvalidNextTokenException _ -> "com.amazonaws.snowball#InvalidNextTokenException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : list_jobs_request) =
    let input = Json_serializers.list_jobs_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.ListJobs" ~service ~context ~input
      ~output_deserializer:Json_deserializers.list_jobs_result_of_yojson ~error_deserializer

  let request_with_metadata context (request : list_jobs_request) =
    let input = Json_serializers.list_jobs_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.ListJobs" ~service ~context ~input
      ~output_deserializer:Json_deserializers.list_jobs_result_of_yojson ~error_deserializer
end

module ListLongTermPricing = struct
  let error_to_string = function
    | `InvalidNextTokenException _ -> "com.amazonaws.snowball#InvalidNextTokenException"
    | `InvalidResourceException _ -> "com.amazonaws.snowball#InvalidResourceException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidResourceException" ->
          `InvalidResourceException
            (Json_deserializers.invalid_resource_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : list_long_term_pricing_request) =
    let input = Json_serializers.list_long_term_pricing_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.ListLongTermPricing" ~service ~context ~input
      ~output_deserializer:Json_deserializers.list_long_term_pricing_result_of_yojson
      ~error_deserializer

  let request_with_metadata context (request : list_long_term_pricing_request) =
    let input = Json_serializers.list_long_term_pricing_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.ListLongTermPricing" ~service ~context ~input
      ~output_deserializer:Json_deserializers.list_long_term_pricing_result_of_yojson
      ~error_deserializer
end

module ListPickupLocations = struct
  let error_to_string = function
    | `InvalidResourceException _ -> "com.amazonaws.snowball#InvalidResourceException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidResourceException" ->
          `InvalidResourceException
            (Json_deserializers.invalid_resource_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : list_pickup_locations_request) =
    let input = Json_serializers.list_pickup_locations_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.ListPickupLocations" ~service ~context ~input
      ~output_deserializer:Json_deserializers.list_pickup_locations_result_of_yojson
      ~error_deserializer

  let request_with_metadata context (request : list_pickup_locations_request) =
    let input = Json_serializers.list_pickup_locations_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.ListPickupLocations" ~service ~context ~input
      ~output_deserializer:Json_deserializers.list_pickup_locations_result_of_yojson
      ~error_deserializer
end

module ListServiceVersions = struct
  let error_to_string = function
    | `InvalidNextTokenException _ -> "com.amazonaws.snowball#InvalidNextTokenException"
    | `InvalidResourceException _ -> "com.amazonaws.snowball#InvalidResourceException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidResourceException" ->
          `InvalidResourceException
            (Json_deserializers.invalid_resource_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : list_service_versions_request) =
    let input = Json_serializers.list_service_versions_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.ListServiceVersions" ~service ~context ~input
      ~output_deserializer:Json_deserializers.list_service_versions_result_of_yojson
      ~error_deserializer

  let request_with_metadata context (request : list_service_versions_request) =
    let input = Json_serializers.list_service_versions_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.ListServiceVersions" ~service ~context ~input
      ~output_deserializer:Json_deserializers.list_service_versions_result_of_yojson
      ~error_deserializer
end

module UpdateCluster = struct
  let error_to_string = function
    | `Ec2RequestFailedException _ -> "com.amazonaws.snowball#Ec2RequestFailedException"
    | `InvalidInputCombinationException _ ->
        "com.amazonaws.snowball#InvalidInputCombinationException"
    | `InvalidJobStateException _ -> "com.amazonaws.snowball#InvalidJobStateException"
    | `InvalidResourceException _ -> "com.amazonaws.snowball#InvalidResourceException"
    | `KMSRequestFailedException _ -> "com.amazonaws.snowball#KMSRequestFailedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "Ec2RequestFailedException" ->
          `Ec2RequestFailedException
            (Json_deserializers.ec2_request_failed_exception_of_yojson tree path)
      | _, "InvalidInputCombinationException" ->
          `InvalidInputCombinationException
            (Json_deserializers.invalid_input_combination_exception_of_yojson tree path)
      | _, "InvalidJobStateException" ->
          `InvalidJobStateException
            (Json_deserializers.invalid_job_state_exception_of_yojson tree path)
      | _, "InvalidResourceException" ->
          `InvalidResourceException
            (Json_deserializers.invalid_resource_exception_of_yojson tree path)
      | _, "KMSRequestFailedException" ->
          `KMSRequestFailedException
            (Json_deserializers.kms_request_failed_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : update_cluster_request) =
    let input = Json_serializers.update_cluster_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.UpdateCluster" ~service ~context ~input
      ~output_deserializer:Json_deserializers.update_cluster_result_of_yojson ~error_deserializer

  let request_with_metadata context (request : update_cluster_request) =
    let input = Json_serializers.update_cluster_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.UpdateCluster" ~service ~context ~input
      ~output_deserializer:Json_deserializers.update_cluster_result_of_yojson ~error_deserializer
end

module UpdateJob = struct
  let error_to_string = function
    | `ClusterLimitExceededException _ -> "com.amazonaws.snowball#ClusterLimitExceededException"
    | `Ec2RequestFailedException _ -> "com.amazonaws.snowball#Ec2RequestFailedException"
    | `InvalidInputCombinationException _ ->
        "com.amazonaws.snowball#InvalidInputCombinationException"
    | `InvalidJobStateException _ -> "com.amazonaws.snowball#InvalidJobStateException"
    | `InvalidResourceException _ -> "com.amazonaws.snowball#InvalidResourceException"
    | `KMSRequestFailedException _ -> "com.amazonaws.snowball#KMSRequestFailedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ClusterLimitExceededException" ->
          `ClusterLimitExceededException
            (Json_deserializers.cluster_limit_exceeded_exception_of_yojson tree path)
      | _, "Ec2RequestFailedException" ->
          `Ec2RequestFailedException
            (Json_deserializers.ec2_request_failed_exception_of_yojson tree path)
      | _, "InvalidInputCombinationException" ->
          `InvalidInputCombinationException
            (Json_deserializers.invalid_input_combination_exception_of_yojson tree path)
      | _, "InvalidJobStateException" ->
          `InvalidJobStateException
            (Json_deserializers.invalid_job_state_exception_of_yojson tree path)
      | _, "InvalidResourceException" ->
          `InvalidResourceException
            (Json_deserializers.invalid_resource_exception_of_yojson tree path)
      | _, "KMSRequestFailedException" ->
          `KMSRequestFailedException
            (Json_deserializers.kms_request_failed_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : update_job_request) =
    let input = Json_serializers.update_job_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.UpdateJob" ~service ~context ~input
      ~output_deserializer:Json_deserializers.update_job_result_of_yojson ~error_deserializer

  let request_with_metadata context (request : update_job_request) =
    let input = Json_serializers.update_job_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.UpdateJob" ~service ~context ~input
      ~output_deserializer:Json_deserializers.update_job_result_of_yojson ~error_deserializer
end

module UpdateJobShipmentState = struct
  let error_to_string = function
    | `InvalidJobStateException _ -> "com.amazonaws.snowball#InvalidJobStateException"
    | `InvalidResourceException _ -> "com.amazonaws.snowball#InvalidResourceException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidJobStateException" ->
          `InvalidJobStateException
            (Json_deserializers.invalid_job_state_exception_of_yojson tree path)
      | _, "InvalidResourceException" ->
          `InvalidResourceException
            (Json_deserializers.invalid_resource_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : update_job_shipment_state_request) =
    let input = Json_serializers.update_job_shipment_state_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.UpdateJobShipmentState" ~service ~context
      ~input ~output_deserializer:Json_deserializers.update_job_shipment_state_result_of_yojson
      ~error_deserializer

  let request_with_metadata context (request : update_job_shipment_state_request) =
    let input = Json_serializers.update_job_shipment_state_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.UpdateJobShipmentState" ~service ~context
      ~input ~output_deserializer:Json_deserializers.update_job_shipment_state_result_of_yojson
      ~error_deserializer
end

module UpdateLongTermPricing = struct
  let error_to_string = function
    | `InvalidResourceException _ -> "com.amazonaws.snowball#InvalidResourceException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidResourceException" ->
          `InvalidResourceException
            (Json_deserializers.invalid_resource_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : update_long_term_pricing_request) =
    let input = Json_serializers.update_long_term_pricing_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.UpdateLongTermPricing" ~service ~context ~input
      ~output_deserializer:Json_deserializers.update_long_term_pricing_result_of_yojson
      ~error_deserializer

  let request_with_metadata context (request : update_long_term_pricing_request) =
    let input = Json_serializers.update_long_term_pricing_request_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"AWSIESnowballJobManagementService.UpdateLongTermPricing" ~service ~context ~input
      ~output_deserializer:Json_deserializers.update_long_term_pricing_result_of_yojson
      ~error_deserializer
end
