open Types
open Service_metadata

module AssociateGatewayToServer = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.backupgateway#ConflictException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : associate_gateway_to_server_input) =
    let input = Json_serializers.associate_gateway_to_server_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.AssociateGatewayToServer" ~service ~context ~input
      ~output_deserializer:Json_deserializers.associate_gateway_to_server_output_of_yojson
      ~error_deserializer

  let request_with_metadata context (request : associate_gateway_to_server_input) =
    let input = Json_serializers.associate_gateway_to_server_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.AssociateGatewayToServer" ~service ~context ~input
      ~output_deserializer:Json_deserializers.associate_gateway_to_server_output_of_yojson
      ~error_deserializer
end

module CreateGateway = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : create_gateway_input) =
    let input = Json_serializers.create_gateway_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.CreateGateway" ~service ~context ~input
      ~output_deserializer:Json_deserializers.create_gateway_output_of_yojson ~error_deserializer

  let request_with_metadata context (request : create_gateway_input) =
    let input = Json_serializers.create_gateway_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.CreateGateway" ~service ~context ~input
      ~output_deserializer:Json_deserializers.create_gateway_output_of_yojson ~error_deserializer
end

module DeleteGateway = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.backupgateway#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : delete_gateway_input) =
    let input = Json_serializers.delete_gateway_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.DeleteGateway" ~service ~context ~input
      ~output_deserializer:Json_deserializers.delete_gateway_output_of_yojson ~error_deserializer

  let request_with_metadata context (request : delete_gateway_input) =
    let input = Json_serializers.delete_gateway_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.DeleteGateway" ~service ~context ~input
      ~output_deserializer:Json_deserializers.delete_gateway_output_of_yojson ~error_deserializer
end

module DeleteHypervisor = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.backupgateway#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.backupgateway#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.backupgateway#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : delete_hypervisor_input) =
    let input = Json_serializers.delete_hypervisor_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.DeleteHypervisor" ~service ~context ~input
      ~output_deserializer:Json_deserializers.delete_hypervisor_output_of_yojson ~error_deserializer

  let request_with_metadata context (request : delete_hypervisor_input) =
    let input = Json_serializers.delete_hypervisor_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.DeleteHypervisor" ~service ~context ~input
      ~output_deserializer:Json_deserializers.delete_hypervisor_output_of_yojson ~error_deserializer
end

module DisassociateGatewayFromServer = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.backupgateway#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.backupgateway#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : disassociate_gateway_from_server_input) =
    let input = Json_serializers.disassociate_gateway_from_server_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.DisassociateGatewayFromServer" ~service ~context
      ~input
      ~output_deserializer:Json_deserializers.disassociate_gateway_from_server_output_of_yojson
      ~error_deserializer

  let request_with_metadata context (request : disassociate_gateway_from_server_input) =
    let input = Json_serializers.disassociate_gateway_from_server_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.DisassociateGatewayFromServer" ~service ~context
      ~input
      ~output_deserializer:Json_deserializers.disassociate_gateway_from_server_output_of_yojson
      ~error_deserializer
end

module GetBandwidthRateLimitSchedule = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.backupgateway#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : get_bandwidth_rate_limit_schedule_input) =
    let input = Json_serializers.get_bandwidth_rate_limit_schedule_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.GetBandwidthRateLimitSchedule" ~service ~context
      ~input
      ~output_deserializer:Json_deserializers.get_bandwidth_rate_limit_schedule_output_of_yojson
      ~error_deserializer

  let request_with_metadata context (request : get_bandwidth_rate_limit_schedule_input) =
    let input = Json_serializers.get_bandwidth_rate_limit_schedule_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.GetBandwidthRateLimitSchedule" ~service ~context
      ~input
      ~output_deserializer:Json_deserializers.get_bandwidth_rate_limit_schedule_output_of_yojson
      ~error_deserializer
end

module GetGateway = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.backupgateway#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : get_gateway_input) =
    let input = Json_serializers.get_gateway_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.GetGateway" ~service ~context ~input
      ~output_deserializer:Json_deserializers.get_gateway_output_of_yojson ~error_deserializer

  let request_with_metadata context (request : get_gateway_input) =
    let input = Json_serializers.get_gateway_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.GetGateway" ~service ~context ~input
      ~output_deserializer:Json_deserializers.get_gateway_output_of_yojson ~error_deserializer
end

module GetHypervisor = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.backupgateway#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : get_hypervisor_input) =
    let input = Json_serializers.get_hypervisor_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.GetHypervisor" ~service ~context ~input
      ~output_deserializer:Json_deserializers.get_hypervisor_output_of_yojson ~error_deserializer

  let request_with_metadata context (request : get_hypervisor_input) =
    let input = Json_serializers.get_hypervisor_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.GetHypervisor" ~service ~context ~input
      ~output_deserializer:Json_deserializers.get_hypervisor_output_of_yojson ~error_deserializer
end

module GetHypervisorPropertyMappings = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.backupgateway#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : get_hypervisor_property_mappings_input) =
    let input = Json_serializers.get_hypervisor_property_mappings_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.GetHypervisorPropertyMappings" ~service ~context
      ~input
      ~output_deserializer:Json_deserializers.get_hypervisor_property_mappings_output_of_yojson
      ~error_deserializer

  let request_with_metadata context (request : get_hypervisor_property_mappings_input) =
    let input = Json_serializers.get_hypervisor_property_mappings_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.GetHypervisorPropertyMappings" ~service ~context
      ~input
      ~output_deserializer:Json_deserializers.get_hypervisor_property_mappings_output_of_yojson
      ~error_deserializer
end

module GetVirtualMachine = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.backupgateway#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : get_virtual_machine_input) =
    let input = Json_serializers.get_virtual_machine_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.GetVirtualMachine" ~service ~context ~input
      ~output_deserializer:Json_deserializers.get_virtual_machine_output_of_yojson
      ~error_deserializer

  let request_with_metadata context (request : get_virtual_machine_input) =
    let input = Json_serializers.get_virtual_machine_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.GetVirtualMachine" ~service ~context ~input
      ~output_deserializer:Json_deserializers.get_virtual_machine_output_of_yojson
      ~error_deserializer
end

module ImportHypervisorConfiguration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.backupgateway#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.backupgateway#ConflictException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : import_hypervisor_configuration_input) =
    let input = Json_serializers.import_hypervisor_configuration_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.ImportHypervisorConfiguration" ~service ~context
      ~input
      ~output_deserializer:Json_deserializers.import_hypervisor_configuration_output_of_yojson
      ~error_deserializer

  let request_with_metadata context (request : import_hypervisor_configuration_input) =
    let input = Json_serializers.import_hypervisor_configuration_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.ImportHypervisorConfiguration" ~service ~context
      ~input
      ~output_deserializer:Json_deserializers.import_hypervisor_configuration_output_of_yojson
      ~error_deserializer
end

module ListGateways = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : list_gateways_input) =
    let input = Json_serializers.list_gateways_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.ListGateways" ~service ~context ~input
      ~output_deserializer:Json_deserializers.list_gateways_output_of_yojson ~error_deserializer

  let request_with_metadata context (request : list_gateways_input) =
    let input = Json_serializers.list_gateways_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.ListGateways" ~service ~context ~input
      ~output_deserializer:Json_deserializers.list_gateways_output_of_yojson ~error_deserializer
end

module ListHypervisors = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : list_hypervisors_input) =
    let input = Json_serializers.list_hypervisors_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.ListHypervisors" ~service ~context ~input
      ~output_deserializer:Json_deserializers.list_hypervisors_output_of_yojson ~error_deserializer

  let request_with_metadata context (request : list_hypervisors_input) =
    let input = Json_serializers.list_hypervisors_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.ListHypervisors" ~service ~context ~input
      ~output_deserializer:Json_deserializers.list_hypervisors_output_of_yojson ~error_deserializer
end

module ListTagsForResource = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.backupgateway#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : list_tags_for_resource_input) =
    let input = Json_serializers.list_tags_for_resource_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.ListTagsForResource" ~service ~context ~input
      ~output_deserializer:Json_deserializers.list_tags_for_resource_output_of_yojson
      ~error_deserializer

  let request_with_metadata context (request : list_tags_for_resource_input) =
    let input = Json_serializers.list_tags_for_resource_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.ListTagsForResource" ~service ~context ~input
      ~output_deserializer:Json_deserializers.list_tags_for_resource_output_of_yojson
      ~error_deserializer
end

module ListVirtualMachines = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : list_virtual_machines_input) =
    let input = Json_serializers.list_virtual_machines_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.ListVirtualMachines" ~service ~context ~input
      ~output_deserializer:Json_deserializers.list_virtual_machines_output_of_yojson
      ~error_deserializer

  let request_with_metadata context (request : list_virtual_machines_input) =
    let input = Json_serializers.list_virtual_machines_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.ListVirtualMachines" ~service ~context ~input
      ~output_deserializer:Json_deserializers.list_virtual_machines_output_of_yojson
      ~error_deserializer
end

module PutBandwidthRateLimitSchedule = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.backupgateway#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : put_bandwidth_rate_limit_schedule_input) =
    let input = Json_serializers.put_bandwidth_rate_limit_schedule_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.PutBandwidthRateLimitSchedule" ~service ~context
      ~input
      ~output_deserializer:Json_deserializers.put_bandwidth_rate_limit_schedule_output_of_yojson
      ~error_deserializer

  let request_with_metadata context (request : put_bandwidth_rate_limit_schedule_input) =
    let input = Json_serializers.put_bandwidth_rate_limit_schedule_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.PutBandwidthRateLimitSchedule" ~service ~context
      ~input
      ~output_deserializer:Json_deserializers.put_bandwidth_rate_limit_schedule_output_of_yojson
      ~error_deserializer
end

module PutHypervisorPropertyMappings = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.backupgateway#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.backupgateway#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.backupgateway#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : put_hypervisor_property_mappings_input) =
    let input = Json_serializers.put_hypervisor_property_mappings_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.PutHypervisorPropertyMappings" ~service ~context
      ~input
      ~output_deserializer:Json_deserializers.put_hypervisor_property_mappings_output_of_yojson
      ~error_deserializer

  let request_with_metadata context (request : put_hypervisor_property_mappings_input) =
    let input = Json_serializers.put_hypervisor_property_mappings_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.PutHypervisorPropertyMappings" ~service ~context
      ~input
      ~output_deserializer:Json_deserializers.put_hypervisor_property_mappings_output_of_yojson
      ~error_deserializer
end

module PutMaintenanceStartTime = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.backupgateway#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.backupgateway#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : put_maintenance_start_time_input) =
    let input = Json_serializers.put_maintenance_start_time_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.PutMaintenanceStartTime" ~service ~context ~input
      ~output_deserializer:Json_deserializers.put_maintenance_start_time_output_of_yojson
      ~error_deserializer

  let request_with_metadata context (request : put_maintenance_start_time_input) =
    let input = Json_serializers.put_maintenance_start_time_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.PutMaintenanceStartTime" ~service ~context ~input
      ~output_deserializer:Json_deserializers.put_maintenance_start_time_output_of_yojson
      ~error_deserializer
end

module StartVirtualMachinesMetadataSync = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.backupgateway#AccessDeniedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.backupgateway#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : start_virtual_machines_metadata_sync_input) =
    let input = Json_serializers.start_virtual_machines_metadata_sync_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.StartVirtualMachinesMetadataSync" ~service ~context
      ~input
      ~output_deserializer:Json_deserializers.start_virtual_machines_metadata_sync_output_of_yojson
      ~error_deserializer

  let request_with_metadata context (request : start_virtual_machines_metadata_sync_input) =
    let input = Json_serializers.start_virtual_machines_metadata_sync_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.StartVirtualMachinesMetadataSync" ~service ~context
      ~input
      ~output_deserializer:Json_deserializers.start_virtual_machines_metadata_sync_output_of_yojson
      ~error_deserializer
end

module TagResource = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.backupgateway#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : tag_resource_input) =
    let input = Json_serializers.tag_resource_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.TagResource" ~service ~context ~input
      ~output_deserializer:Json_deserializers.tag_resource_output_of_yojson ~error_deserializer

  let request_with_metadata context (request : tag_resource_input) =
    let input = Json_serializers.tag_resource_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.TagResource" ~service ~context ~input
      ~output_deserializer:Json_deserializers.tag_resource_output_of_yojson ~error_deserializer
end

module TestHypervisorConfiguration = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.backupgateway#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.backupgateway#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : test_hypervisor_configuration_input) =
    let input = Json_serializers.test_hypervisor_configuration_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.TestHypervisorConfiguration" ~service ~context ~input
      ~output_deserializer:Json_deserializers.test_hypervisor_configuration_output_of_yojson
      ~error_deserializer

  let request_with_metadata context (request : test_hypervisor_configuration_input) =
    let input = Json_serializers.test_hypervisor_configuration_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.TestHypervisorConfiguration" ~service ~context ~input
      ~output_deserializer:Json_deserializers.test_hypervisor_configuration_output_of_yojson
      ~error_deserializer
end

module UntagResource = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.backupgateway#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : untag_resource_input) =
    let input = Json_serializers.untag_resource_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.UntagResource" ~service ~context ~input
      ~output_deserializer:Json_deserializers.untag_resource_output_of_yojson ~error_deserializer

  let request_with_metadata context (request : untag_resource_input) =
    let input = Json_serializers.untag_resource_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.UntagResource" ~service ~context ~input
      ~output_deserializer:Json_deserializers.untag_resource_output_of_yojson ~error_deserializer
end

module UpdateGatewayInformation = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.backupgateway#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.backupgateway#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : update_gateway_information_input) =
    let input = Json_serializers.update_gateway_information_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.UpdateGatewayInformation" ~service ~context ~input
      ~output_deserializer:Json_deserializers.update_gateway_information_output_of_yojson
      ~error_deserializer

  let request_with_metadata context (request : update_gateway_information_input) =
    let input = Json_serializers.update_gateway_information_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.UpdateGatewayInformation" ~service ~context ~input
      ~output_deserializer:Json_deserializers.update_gateway_information_output_of_yojson
      ~error_deserializer
end

module UpdateGatewaySoftwareNow = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.backupgateway#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : update_gateway_software_now_input) =
    let input = Json_serializers.update_gateway_software_now_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.UpdateGatewaySoftwareNow" ~service ~context ~input
      ~output_deserializer:Json_deserializers.update_gateway_software_now_output_of_yojson
      ~error_deserializer

  let request_with_metadata context (request : update_gateway_software_now_input) =
    let input = Json_serializers.update_gateway_software_now_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.UpdateGatewaySoftwareNow" ~service ~context ~input
      ~output_deserializer:Json_deserializers.update_gateway_software_now_output_of_yojson
      ~error_deserializer
end

module UpdateHypervisor = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.backupgateway#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.backupgateway#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.backupgateway#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let request context (request : update_hypervisor_input) =
    let input = Json_serializers.update_hypervisor_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.UpdateHypervisor" ~service ~context ~input
      ~output_deserializer:Json_deserializers.update_hypervisor_output_of_yojson ~error_deserializer

  let request_with_metadata context (request : update_hypervisor_input) =
    let input = Json_serializers.update_hypervisor_input_to_yojson request in
    Smaws_Lib.Protocols.AwsJson.request_with_metadata ~endpoint_params:[]
      ~shape_name:"BackupOnPremises_v20210101.UpdateHypervisor" ~service ~context ~input
      ~output_deserializer:Json_deserializers.update_hypervisor_output_of_yojson ~error_deserializer
end
