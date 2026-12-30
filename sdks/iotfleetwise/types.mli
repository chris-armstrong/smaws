type nonrec wildcard_signal_name = string [@@ocaml.doc ""]

type nonrec vehicle_name = string [@@ocaml.doc ""]

type nonrec vehicles = vehicle_name list [@@ocaml.doc ""]

type nonrec arn = string [@@ocaml.doc ""]

type nonrec timestamp = Smaws_Lib.CoreTypes.Timestamp.t [@@ocaml.doc ""]

type nonrec attribute_value = string [@@ocaml.doc ""]

type nonrec attribute_name = string [@@ocaml.doc ""]

type nonrec attributes_map = (attribute_name * attribute_value) list [@@ocaml.doc ""]

type nonrec vehicle_summary = {
  attributes : attributes_map option;
      [@ocaml.doc
        "Static information about a vehicle in a key-value pair. For example:\n\n\
        \  [\"engineType\"] : [\"1.3 L R2\"]"]
  last_modification_time : timestamp;
      [@ocaml.doc
        "The time the vehicle was last updated in seconds since epoch (January 1, 1970 at midnight \
         UTC time)."]
  creation_time : timestamp;
      [@ocaml.doc
        "The time the vehicle was created in seconds since epoch (January 1, 1970 at midnight UTC \
         time)."]
  decoder_manifest_arn : arn;
      [@ocaml.doc "The ARN of a decoder manifest associated with the vehicle."]
  model_manifest_arn : arn;
      [@ocaml.doc "The ARN of a vehicle model (model manifest) associated with the vehicle."]
  arn : arn; [@ocaml.doc "The Amazon Resource Name (ARN) of the vehicle."]
  vehicle_name : vehicle_name; [@ocaml.doc "The unique ID of the vehicle."]
}
[@@ocaml.doc
  "Information about a vehicle.\n\n\
  \ To return this information about vehicles in your account, you can use the API operation."]

type nonrec vehicle_summaries = vehicle_summary list [@@ocaml.doc ""]

type nonrec update_vehicle_response_item = {
  arn : arn option; [@ocaml.doc "The Amazon Resource Name (ARN) of the updated vehicle."]
  vehicle_name : vehicle_name option; [@ocaml.doc "The unique ID of the updated vehicle."]
}
[@@ocaml.doc "Information about the updated vehicle."]

type nonrec update_vehicle_response_items = update_vehicle_response_item list [@@ocaml.doc ""]

type nonrec update_mode = MERGE [@ocaml.doc ""] | OVERWRITE [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec resource_identifier = string [@@ocaml.doc ""]

type nonrec time_unit =
  | HOUR [@ocaml.doc ""]
  | MINUTE [@ocaml.doc ""]
  | SECOND [@ocaml.doc ""]
  | MILLISECOND [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec positive_integer = int [@@ocaml.doc ""]

type nonrec time_period = {
  value : positive_integer; [@ocaml.doc "A number of time units."]
  unit_ : time_unit; [@ocaml.doc "A unit of time."]
}
[@@ocaml.doc "The length of time between state template updates."]

type nonrec periodic_state_template_update_strategy = {
  state_template_update_rate : time_period; [@ocaml.doc ""]
}
[@@ocaml.doc
  "Vehicles associated with the state template will stream telemetry data during a specified time \
   period."]

type nonrec on_change_state_template_update_strategy = unit [@@ocaml.doc ""]

type nonrec state_template_update_strategy =
  | OnChange of on_change_state_template_update_strategy [@ocaml.doc ""]
  | Periodic of periodic_state_template_update_strategy [@ocaml.doc ""]
[@@ocaml.doc
  "The update strategy for the state template. Vehicles associated with the state template can \
   stream telemetry data with either an [onChange] or [periodic] update strategy. \n\n\
  \  Access to certain Amazon Web Services IoT FleetWise features is currently gated. For more \
   information, see {{: \
   https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html }Amazon \
   Web Services Region and feature availability} in the {i Amazon Web Services IoT FleetWise \
   Developer Guide}."]

type nonrec state_template_association = {
  state_template_update_strategy : state_template_update_strategy; [@ocaml.doc ""]
  identifier : resource_identifier; [@ocaml.doc "The unique ID of the state template."]
}
[@@ocaml.doc
  "The state template associated with a vehicle. State templates contain state properties, which \
   are signals that belong to a signal catalog that is synchronized between the Amazon Web \
   Services IoT FleetWise Edge and the Amazon Web Services Cloud.\n\n\
  \  Access to certain Amazon Web Services IoT FleetWise features is currently gated. For more \
   information, see {{: \
   https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html }Amazon \
   Web Services Region and feature availability} in the {i Amazon Web Services IoT FleetWise \
   Developer Guide}."]

type nonrec state_template_associations = state_template_association list [@@ocaml.doc ""]

type nonrec state_template_association_identifiers = resource_identifier list [@@ocaml.doc ""]

type nonrec update_vehicle_request_item = {
  state_templates_to_update : state_template_associations option;
      [@ocaml.doc
        "Change the [stateTemplateUpdateStrategy] of state templates already associated with the \
         vehicle."]
  state_templates_to_remove : state_template_association_identifiers option;
      [@ocaml.doc "Remove existing state template associations from the vehicle."]
  state_templates_to_add : state_template_associations option;
      [@ocaml.doc
        "Associate additional state templates to track the state of the vehicle. State templates \
         determine which signal updates the vehicle sends to the cloud."]
  attribute_update_mode : update_mode option;
      [@ocaml.doc
        "The method the specified attributes will update the existing attributes on the vehicle. \
         Use[Overwite] to replace the vehicle attributes with the specified attributes. Or use \
         [Merge] to combine all attributes.\n\n\
        \ This is required if attributes are present in the input."]
  attributes : attributes_map option;
      [@ocaml.doc
        "Static information about a vehicle in a key-value pair. For example:\n\n\
        \  [\"engineType\"] : [\"1.3 L R2\"]"]
  decoder_manifest_arn : arn option;
      [@ocaml.doc "The ARN of the signal decoder manifest associated with the vehicle to update."]
  model_manifest_arn : arn option;
      [@ocaml.doc
        "The ARN of the vehicle model (model manifest) associated with the vehicle to update."]
  vehicle_name : vehicle_name; [@ocaml.doc "The unique ID of the vehicle to update."]
}
[@@ocaml.doc
  "Information about the vehicle to update.\n\n\
  \  Access to certain Amazon Web Services IoT FleetWise features is currently gated. For more \
   information, see {{: \
   https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html }Amazon \
   Web Services Region and feature availability} in the {i Amazon Web Services IoT FleetWise \
   Developer Guide}."]

type nonrec update_vehicle_request_items = update_vehicle_request_item list [@@ocaml.doc ""]

type nonrec number = int [@@ocaml.doc ""]

type nonrec string_ = string [@@ocaml.doc ""]

type nonrec update_vehicle_error = {
  message : string_ option; [@ocaml.doc "A message associated with the error."]
  code : number option; [@ocaml.doc "The relevant HTTP error code (400+)."]
  vehicle_name : vehicle_name option; [@ocaml.doc "The ID of the vehicle with the error."]
}
[@@ocaml.doc "An HTTP error resulting from updating the description for a vehicle."]

type nonrec update_vehicle_errors = update_vehicle_error list [@@ocaml.doc ""]

type nonrec uint32 = Smaws_Lib.CoreTypes.Int64.t [@@ocaml.doc ""]

type nonrec status_str = string [@@ocaml.doc ""]

type nonrec signal_catalog_summary = {
  last_modification_time : timestamp option;
      [@ocaml.doc
        "The time the signal catalog was last updated in seconds since epoch (January 1, 1970 at \
         midnight UTC time)."]
  creation_time : timestamp option;
      [@ocaml.doc
        "The time the signal catalog was created in seconds since epoch (January 1, 1970 at \
         midnight UTC time)."]
  arn : arn option; [@ocaml.doc "The Amazon Resource Name (ARN) of the signal catalog."]
  name : string_ option; [@ocaml.doc "The name of the signal catalog."]
}
[@@ocaml.doc
  "Information about a collection of standardized signals, which can be attributes, branches, \
   sensors, or actuators."]

type nonrec signal_catalog_summaries = signal_catalog_summary list [@@ocaml.doc ""]

type nonrec resource_name = string [@@ocaml.doc ""]

type nonrec priority = int [@@ocaml.doc ""]

type nonrec positive_long = Smaws_Lib.CoreTypes.Int64.t [@@ocaml.doc ""]

type nonrec non_negative_integer = int [@@ocaml.doc ""]

type nonrec next_token = string [@@ocaml.doc ""]

type nonrec description = string [@@ocaml.doc ""]

type nonrec manifest_status =
  | VALIDATING [@ocaml.doc ""]
  | INVALID [@ocaml.doc ""]
  | DRAFT [@ocaml.doc ""]
  | ACTIVE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec model_manifest_summary = {
  last_modification_time : timestamp;
      [@ocaml.doc
        "The time the vehicle model was last updated, in seconds since epoch (January 1, 1970 at \
         midnight UTC time)."]
  creation_time : timestamp;
      [@ocaml.doc
        "The time the vehicle model was created, in seconds since epoch (January 1, 1970 at \
         midnight UTC time)."]
  status : manifest_status option;
      [@ocaml.doc
        "The state of the vehicle model. If the status is [ACTIVE], the vehicle model can't be \
         edited. If the status is [DRAFT], you can edit the vehicle model."]
  description : description option; [@ocaml.doc "A brief description of the vehicle model."]
  signal_catalog_arn : arn option;
      [@ocaml.doc "The ARN of the signal catalog associated with the vehicle model."]
  arn : arn option; [@ocaml.doc "The Amazon Resource Name (ARN) of the vehicle model."]
  name : string_ option; [@ocaml.doc "The name of the vehicle model."]
}
[@@ocaml.doc
  "Information about a vehicle model (model manifest). You can use the API operation to return \
   this information about multiple vehicle models."]

type nonrec model_manifest_summaries = model_manifest_summary list [@@ocaml.doc ""]

type nonrec message = string [@@ocaml.doc ""]

type nonrec max_string_size = Smaws_Lib.CoreTypes.Int64.t [@@ocaml.doc ""]

type nonrec max_sample_count = Smaws_Lib.CoreTypes.Int64.t [@@ocaml.doc ""]

type nonrec max_results = int [@@ocaml.doc ""]

type nonrec list_vehicles_max_results = int [@@ocaml.doc ""]

type nonrec list_of_strings = string_ list [@@ocaml.doc ""]

type nonrec language_version = int [@@ocaml.doc ""]

type nonrec fleet_id = string [@@ocaml.doc ""]

type nonrec fleets = fleet_id list [@@ocaml.doc ""]

type nonrec fleet_summary = {
  last_modification_time : timestamp option;
      [@ocaml.doc
        "The time the fleet was last updated in seconds since epoch (January 1, 1970 at midnight \
         UTC time)."]
  creation_time : timestamp;
      [@ocaml.doc
        "The time the fleet was created, in seconds since epoch (January 1, 1970 at midnight UTC \
         time)."]
  signal_catalog_arn : arn; [@ocaml.doc "The ARN of the signal catalog associated with the fleet."]
  description : description option; [@ocaml.doc "A brief description of the fleet."]
  arn : arn; [@ocaml.doc "The Amazon Resource Name (ARN) of the fleet."]
  id : fleet_id; [@ocaml.doc "The unique ID of the fleet."]
}
[@@ocaml.doc
  "Information about a fleet.\n\n\
  \ You can use the API operation to return this information about multiple fleets."]

type nonrec fleet_summaries = fleet_summary list [@@ocaml.doc ""]

type nonrec fetch_config_event_expression = string [@@ocaml.doc ""]

type nonrec event_expression = string [@@ocaml.doc ""]

type nonrec error_message = string [@@ocaml.doc ""]

type nonrec double = float [@@ocaml.doc ""]

type nonrec decoder_manifest_summary = {
  message : message option;
      [@ocaml.doc
        "The detailed message for the decoder manifest. When a decoder manifest is in an [INVALID] \
         status, the message contains detailed reason and help information."]
  last_modification_time : timestamp;
      [@ocaml.doc
        "The time the decoder manifest was last updated in seconds since epoch (January 1, 1970 at \
         midnight UTC time)."]
  creation_time : timestamp;
      [@ocaml.doc
        "The time the decoder manifest was created in seconds since epoch (January 1, 1970 at \
         midnight UTC time)."]
  status : manifest_status option;
      [@ocaml.doc
        "The state of the decoder manifest. If the status is [ACTIVE], the decoder manifest can't \
         be edited. If the status is marked [DRAFT], you can edit the decoder manifest."]
  description : description option; [@ocaml.doc "A brief description of the decoder manifest."]
  model_manifest_arn : arn option;
      [@ocaml.doc
        "The ARN of a vehicle model (model manifest) associated with the decoder manifest."]
  arn : arn option;
      [@ocaml.doc
        "The ARN of a vehicle model (model manifest) associated with the decoder manifest."]
  name : string_ option; [@ocaml.doc "The name of the decoder manifest."]
}
[@@ocaml.doc
  "Information about a created decoder manifest. You can use the API operation to return this \
   information about multiple decoder manifests."]

type nonrec decoder_manifest_summaries = decoder_manifest_summary list [@@ocaml.doc ""]

type nonrec customer_account_id = string [@@ocaml.doc ""]

type nonrec create_vehicle_response_item = {
  thing_arn : arn option;
      [@ocaml.doc "The ARN of a created or validated Amazon Web Services IoT thing."]
  arn : arn option; [@ocaml.doc "The ARN of the created vehicle."]
  vehicle_name : vehicle_name option; [@ocaml.doc "The unique ID of the vehicle to create."]
}
[@@ocaml.doc "Information about a created vehicle."]

type nonrec create_vehicle_responses = create_vehicle_response_item list [@@ocaml.doc ""]

type nonrec vehicle_association_behavior =
  | VALIDATE_IOT_THING_EXISTS [@ocaml.doc ""]
  | CREATE_IOT_THING [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec tag_key = string [@@ocaml.doc ""]

type nonrec tag_value = string [@@ocaml.doc ""]

type nonrec tag = {
  value : tag_value; [@ocaml.doc "The tag's value."]
  key : tag_key; [@ocaml.doc "The tag's key."]
}
[@@ocaml.doc "A set of key/value pairs that are used to manage the resource."]

type nonrec tag_list = tag list [@@ocaml.doc ""]

type nonrec create_vehicle_request_item = {
  state_templates : state_template_associations option;
      [@ocaml.doc
        "Associate state templates to track the state of the vehicle. State templates determine \
         which signal updates the vehicle sends to the cloud."]
  tags : tag_list option; [@ocaml.doc "Metadata which can be used to manage the vehicle."]
  association_behavior : vehicle_association_behavior option;
      [@ocaml.doc
        "An option to create a new Amazon Web Services IoT thing when creating a vehicle, or to \
         validate an existing thing as a vehicle."]
  attributes : attributes_map option;
      [@ocaml.doc
        "Static information about a vehicle in a key-value pair. For example: [\"engine Type\"] : \
         [\"v6\"]"]
  decoder_manifest_arn : arn;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of a decoder manifest associated with the vehicle to \
         create."]
  model_manifest_arn : arn;
      [@ocaml.doc "The ARN of the vehicle model (model manifest) to create the vehicle from."]
  vehicle_name : vehicle_name; [@ocaml.doc "The unique ID of the vehicle to create."]
}
[@@ocaml.doc "Information about the vehicle to create."]

type nonrec create_vehicle_request_items = create_vehicle_request_item list [@@ocaml.doc ""]

type nonrec create_vehicle_error = {
  message : string_ option; [@ocaml.doc "A description of the HTTP error."]
  code : string_ option; [@ocaml.doc "An HTTP error code."]
  vehicle_name : vehicle_name option; [@ocaml.doc "The ID of the vehicle with the error."]
}
[@@ocaml.doc "An HTTP error resulting from creating a vehicle."]

type nonrec create_vehicle_errors = create_vehicle_error list [@@ocaml.doc ""]

type nonrec collection_period_ms = Smaws_Lib.CoreTypes.Int64.t [@@ocaml.doc ""]

type nonrec campaign_arn = string [@@ocaml.doc ""]

type nonrec campaign_name = string [@@ocaml.doc ""]

type nonrec campaign_status =
  | SUSPENDED [@ocaml.doc ""]
  | RUNNING [@ocaml.doc ""]
  | WAITING_FOR_APPROVAL [@ocaml.doc ""]
  | CREATING [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec campaign_summary = {
  last_modification_time : timestamp; [@ocaml.doc "The last time the campaign was modified."]
  creation_time : timestamp; [@ocaml.doc "The time the campaign was created."]
  status : campaign_status option;
      [@ocaml.doc
        "The state of a campaign. The status can be one of the following:\n\n\
        \ \n\
         {ul {- [CREATING] - Amazon Web Services IoT FleetWise is processing your request to \
         create the campaign.} {- [WAITING_FOR_APPROVAL] - After a campaign is created, it enters \
         the [WAITING_FOR_APPROVAL] state. To allow Amazon Web Services IoT FleetWise to deploy \
         the campaign to the target vehicle or fleet, use the API operation to approve the \
         campaign.} {- [RUNNING] - The campaign is active.} {- [SUSPENDED] - The campaign is \
         suspended. To resume the campaign, use the API operation.}}"]
  target_arn : arn option;
      [@ocaml.doc "The ARN of a vehicle or fleet to which the campaign is deployed."]
  signal_catalog_arn : arn option;
      [@ocaml.doc "The ARN of the signal catalog associated with the campaign."]
  description : description option; [@ocaml.doc "The description of the campaign."]
  name : campaign_name option; [@ocaml.doc "The name of a campaign."]
  arn : campaign_arn option; [@ocaml.doc "The Amazon Resource Name (ARN) of a campaign."]
}
[@@ocaml.doc
  "Information about a campaign. \n\n\
  \ You can use the API operation to return this information about multiple created campaigns."]

type nonrec campaign_summaries = campaign_summary list [@@ocaml.doc ""]

type nonrec attribute_values_list = attribute_value list [@@ocaml.doc ""]

type nonrec attribute_names_list = attribute_name list [@@ocaml.doc ""]

type nonrec action_event_expression = string [@@ocaml.doc ""]

type nonrec vehicle_state =
  | READY_FOR_CHECKIN [@ocaml.doc ""]
  | DELETING [@ocaml.doc ""]
  | SUSPENDED [@ocaml.doc ""]
  | HEALTHY [@ocaml.doc ""]
  | READY [@ocaml.doc ""]
  | CREATED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec vehicle_status = {
  status : vehicle_state option;
      [@ocaml.doc
        "The status of a campaign, which can be one of the following:\n\n\
        \ \n\
         {ul {- [CREATED] - The campaign exists but is not yet approved.} {- [READY] - The \
         campaign is approved but has not been deployed to the vehicle. Data has not arrived at \
         the vehicle yet.} {- [HEALTHY] - The campaign is deployed to the vehicle.} {- [SUSPENDED] \
         - The campaign is suspended and data collection is paused.} {- [DELETING] - The campaign \
         is being removed from the vehicle.} {- [READY_FOR_CHECKIN] - The campaign is approved and \
         waiting for vehicle check-in before deployment.}}"]
  vehicle_name : vehicle_name option; [@ocaml.doc "The unique ID of the vehicle."]
  campaign_name : campaign_name option; [@ocaml.doc "The name of a campaign."]
}
[@@ocaml.doc "Information about a campaign associated with a vehicle."]

type nonrec vehicle_status_list = vehicle_status list [@@ocaml.doc ""]

type nonrec vehicle_resource = Smaws_Lib.CoreTypes.Resource.t [@@ocaml.doc ""]

type nonrec vehicle_middleware_protocol = ROS_2 [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec vehicle_middleware_name = string [@@ocaml.doc ""]

type nonrec vehicle_middleware = {
  protocol_name : vehicle_middleware_protocol;
      [@ocaml.doc "The protocol name of the vehicle middleware."]
  name : vehicle_middleware_name; [@ocaml.doc "The name of the vehicle middleware."]
}
[@@ocaml.doc
  "The vehicle middleware defined as a type of network interface. Examples of vehicle middleware \
   include [ROS2] and [SOME/IP]."]

type nonrec vehicle_association_resource = Smaws_Lib.CoreTypes.Resource.t [@@ocaml.doc ""]

type nonrec validation_exception_reason =
  | OTHER [@ocaml.doc ""]
  | FIELD_VALIDATION_FAILED [@ocaml.doc ""]
  | CANNOT_PARSE [@ocaml.doc ""]
  | UNKNOWN_OPERATION [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec validation_exception_field = {
  message : Smaws_Lib.Smithy_api.Types.string_; [@ocaml.doc "A message about the validation error."]
  name : Smaws_Lib.Smithy_api.Types.string_;
      [@ocaml.doc "The name of the parameter field with the validation error."]
}
[@@ocaml.doc
  "A validation error due to mismatch between the expected data type, length, or pattern of the \
   parameter and the input."]

type nonrec validation_exception_field_list = validation_exception_field list [@@ocaml.doc ""]

type nonrec validation_exception = {
  field_list : validation_exception_field_list option;
      [@ocaml.doc
        "The list of fields that fail to satisfy the constraints specified by an Amazon Web \
         Services service."]
  reason : validation_exception_reason option;
      [@ocaml.doc
        "The reason the input failed to satisfy the constraints specified by an Amazon Web \
         Services service."]
  message : string_; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The input fails to satisfy the constraints specified by an Amazon Web Services service."]

type nonrec update_vehicle_response = {
  arn : arn option; [@ocaml.doc "The ARN of the updated vehicle."]
  vehicle_name : vehicle_name option; [@ocaml.doc "The ID of the updated vehicle."]
}
[@@ocaml.doc ""]

type nonrec update_vehicle_request = {
  state_templates_to_update : state_template_associations option;
      [@ocaml.doc
        "Change the [stateTemplateUpdateStrategy] of state templates already associated with the \
         vehicle."]
  state_templates_to_remove : state_template_association_identifiers option;
      [@ocaml.doc "Remove state templates from the vehicle."]
  state_templates_to_add : state_template_associations option;
      [@ocaml.doc "Associate state templates with the vehicle."]
  attribute_update_mode : update_mode option;
      [@ocaml.doc
        "The method the specified attributes will update the existing attributes on the vehicle. \
         Use[Overwite] to replace the vehicle attributes with the specified attributes. Or use \
         [Merge] to combine all attributes.\n\n\
        \ This is required if attributes are present in the input."]
  attributes : attributes_map option;
      [@ocaml.doc
        "Static information about a vehicle in a key-value pair. For example:\n\n\
        \  [\"engineType\"] : [\"1.3 L R2\"]"]
  decoder_manifest_arn : arn option;
      [@ocaml.doc "The ARN of the decoder manifest associated with this vehicle."]
  model_manifest_arn : arn option;
      [@ocaml.doc "The ARN of a vehicle model (model manifest) associated with the vehicle."]
  vehicle_name : vehicle_name; [@ocaml.doc "The unique ID of the vehicle to update."]
}
[@@ocaml.doc ""]

type nonrec retry_after_seconds = int [@@ocaml.doc ""]

type nonrec throttling_exception = {
  retry_after_seconds : retry_after_seconds option;
      [@ocaml.doc "The number of seconds to wait before retrying the command."]
  service_code : string_ option;
      [@ocaml.doc "The code for the service that couldn't be completed due to throttling."]
  quota_code : string_ option;
      [@ocaml.doc "The quota identifier of the applied throttling rules for this request."]
  message : string_; [@ocaml.doc ""]
}
[@@ocaml.doc "The request couldn't be completed due to throttling."]

type nonrec resource_not_found_exception = {
  resource_type : string_; [@ocaml.doc "The type of resource that wasn't found."]
  resource_id : string_; [@ocaml.doc "The identifier of the resource that wasn't found."]
  message : string_; [@ocaml.doc ""]
}
[@@ocaml.doc "The resource wasn't found."]

type nonrec limit_exceeded_exception = {
  resource_type : string_; [@ocaml.doc "The type of resource that was exceeded."]
  resource_id : string_; [@ocaml.doc "The identifier of the resource that was exceeded."]
  message : string_; [@ocaml.doc ""]
}
[@@ocaml.doc "A service quota was exceeded."]

type nonrec internal_server_exception = {
  retry_after_seconds : retry_after_seconds option;
      [@ocaml.doc "The number of seconds to wait before retrying the command."]
  message : string_; [@ocaml.doc ""]
}
[@@ocaml.doc "The request couldn't be completed because the server temporarily failed."]

type nonrec conflict_exception = {
  resource_type : string_;
      [@ocaml.doc "The type of resource on which there are conflicting operations.."]
  resource : string_; [@ocaml.doc "The resource on which there are conflicting operations."]
  message : string_; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The request has conflicting operations. This can occur if you're trying to perform more than \
   one operation on the same resource at the same time."]

type nonrec access_denied_exception = { message : string_ [@ocaml.doc ""] }
[@@ocaml.doc "You don't have sufficient permission to perform this action."]

type nonrec resource_unique_id = string [@@ocaml.doc ""]

type nonrec update_state_template_response = {
  id : resource_unique_id option; [@ocaml.doc "The unique ID of the state template."]
  arn : arn option; [@ocaml.doc "The Amazon Resource Name (ARN) of the state template."]
  name : resource_name option; [@ocaml.doc "The name of the state template."]
}
[@@ocaml.doc ""]

type nonrec node_path = string [@@ocaml.doc ""]

type nonrec state_template_properties = node_path list [@@ocaml.doc ""]

type nonrec state_template_data_extra_dimension_node_path_list = node_path list [@@ocaml.doc ""]

type nonrec state_template_metadata_extra_dimension_node_path_list = node_path list [@@ocaml.doc ""]

type nonrec update_state_template_request = {
  metadata_extra_dimensions : state_template_metadata_extra_dimension_node_path_list option;
      [@ocaml.doc
        "A list of vehicle attributes to associate with user properties of the messages published \
         on the state template's MQTT topic. (See {{: \
         https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/process-visualize-data.html#process-last-known-state-vehicle-data \
         } Processing last known state vehicle data using MQTT messaging}). For example, if you \
         add [Vehicle.Attributes.Make] and [Vehicle.Attributes.Model] attributes, Amazon Web \
         Services IoT FleetWise will include these attributes as User Properties with the MQTT \
         message."]
  data_extra_dimensions : state_template_data_extra_dimension_node_path_list option;
      [@ocaml.doc
        "A list of vehicle attributes to associate with the payload published on the state \
         template's MQTT topic. (See {{: \
         https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/process-visualize-data.html#process-last-known-state-vehicle-data \
         } Processing last known state vehicle data using MQTT messaging}). For example, if you \
         add [Vehicle.Attributes.Make] and [Vehicle.Attributes.Model] attributes, Amazon Web \
         Services IoT FleetWise will enrich the protobuf encoded payload with those attributes in \
         the [extraDimensions] field.\n\n\
        \ Default: An empty array"]
  state_template_properties_to_remove : state_template_properties option;
      [@ocaml.doc "Remove signals from which data is collected as part of the state template."]
  state_template_properties_to_add : state_template_properties option;
      [@ocaml.doc "Add signals from which data is collected as part of the state template."]
  description : description option; [@ocaml.doc "A brief description of the state template."]
  identifier : resource_identifier; [@ocaml.doc "The unique ID of the state template."]
}
[@@ocaml.doc ""]

type nonrec fully_qualified_name = string [@@ocaml.doc ""]

type nonrec invalid_signal = {
  reason : string_ option; [@ocaml.doc "A message about why the signal isn't valid."]
  name : fully_qualified_name option; [@ocaml.doc "The name of the signal that isn't valid."]
}
[@@ocaml.doc "A reason that a signal isn't valid."]

type nonrec invalid_signals = invalid_signal list [@@ocaml.doc ""]

type nonrec invalid_signals_exception = {
  invalid_signals : invalid_signals option; [@ocaml.doc "The signals which caused the exception."]
  message : string_ option; [@ocaml.doc ""]
}
[@@ocaml.doc "The request couldn't be completed because it contains signals that aren't valid."]

type nonrec update_signal_catalog_response = {
  arn : arn; [@ocaml.doc "The ARN of the updated signal catalog."]
  name : resource_name; [@ocaml.doc "The name of the updated signal catalog."]
}
[@@ocaml.doc ""]

type nonrec branch = {
  comment : message option; [@ocaml.doc "A comment in addition to the description."]
  deprecation_message : message option;
      [@ocaml.doc "The deprecation message for the node or the branch that was moved or deleted."]
  description : description option; [@ocaml.doc "A brief description of the branch."]
  fully_qualified_name : string_;
      [@ocaml.doc
        "The fully qualified name of the branch. For example, the fully qualified name of a branch \
         might be [Vehicle.Body.Engine]."]
}
[@@ocaml.doc "A group of signals that are defined in a hierarchical structure."]

type nonrec node_data_type =
  | STRUCT_ARRAY [@ocaml.doc ""]
  | STRUCT [@ocaml.doc ""]
  | UNKNOWN [@ocaml.doc ""]
  | UNIX_TIMESTAMP_ARRAY [@ocaml.doc ""]
  | STRING_ARRAY [@ocaml.doc ""]
  | DOUBLE_ARRAY [@ocaml.doc ""]
  | FLOAT_ARRAY [@ocaml.doc ""]
  | BOOLEAN_ARRAY [@ocaml.doc ""]
  | UINT64_ARRAY [@ocaml.doc ""]
  | INT64_ARRAY [@ocaml.doc ""]
  | UINT32_ARRAY [@ocaml.doc ""]
  | INT32_ARRAY [@ocaml.doc ""]
  | UINT16_ARRAY [@ocaml.doc ""]
  | INT16_ARRAY [@ocaml.doc ""]
  | UINT8_ARRAY [@ocaml.doc ""]
  | INT8_ARRAY [@ocaml.doc ""]
  | UNIX_TIMESTAMP [@ocaml.doc ""]
  | STRING [@ocaml.doc ""]
  | DOUBLE [@ocaml.doc ""]
  | FLOAT [@ocaml.doc ""]
  | BOOLEAN [@ocaml.doc ""]
  | UINT64 [@ocaml.doc ""]
  | INT64 [@ocaml.doc ""]
  | UINT32 [@ocaml.doc ""]
  | INT32 [@ocaml.doc ""]
  | UINT16 [@ocaml.doc ""]
  | INT16 [@ocaml.doc ""]
  | UINT8 [@ocaml.doc ""]
  | INT8 [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec sensor = {
  struct_fully_qualified_name : node_path option;
      [@ocaml.doc
        "The fully qualified name of the struct node for a sensor if the data type of the actuator \
         is [Struct] or [StructArray]. For example, the struct fully qualified name of a sensor \
         might be [Vehicle.ADAS.CameraStruct]."]
  comment : message option; [@ocaml.doc "A comment in addition to the description."]
  deprecation_message : message option;
      [@ocaml.doc "The deprecation message for the node or the branch that was moved or deleted."]
  max : double option; [@ocaml.doc "The specified possible maximum value of the sensor."]
  min : double option; [@ocaml.doc "The specified possible minimum value of the sensor."]
  allowed_values : list_of_strings option;
      [@ocaml.doc "A list of possible values a sensor can take."]
  unit_ : string_ option;
      [@ocaml.doc "The scientific unit of measurement for data collected by the sensor."]
  description : description option; [@ocaml.doc "A brief description of a sensor."]
  data_type : node_data_type; [@ocaml.doc "The specified data type of the sensor."]
  fully_qualified_name : string_;
      [@ocaml.doc
        "The fully qualified name of the sensor. For example, the fully qualified name of a sensor \
         might be [Vehicle.Body.Engine.Battery]."]
}
[@@ocaml.doc
  "An input component that reports the environmental condition of a vehicle.\n\n\
  \  You can collect data about fluid levels, temperatures, vibrations, or battery voltage from \
   sensors."]

type nonrec actuator = {
  struct_fully_qualified_name : node_path option;
      [@ocaml.doc
        "The fully qualified name of the struct node for the actuator if the data type of the \
         actuator is [Struct] or [StructArray]. For example, the struct fully qualified name of an \
         actuator might be [Vehicle.Door.LockStruct]."]
  comment : message option; [@ocaml.doc "A comment in addition to the description."]
  deprecation_message : message option;
      [@ocaml.doc "The deprecation message for the node or the branch that was moved or deleted."]
  assigned_value : string_ option; [@ocaml.doc "A specified value for the actuator."]
  max : double option; [@ocaml.doc "The specified possible maximum value of an actuator."]
  min : double option; [@ocaml.doc "The specified possible minimum value of an actuator."]
  allowed_values : list_of_strings option;
      [@ocaml.doc "A list of possible values an actuator can take."]
  unit_ : string_ option; [@ocaml.doc "The scientific unit for the actuator."]
  description : description option; [@ocaml.doc "A brief description of the actuator."]
  data_type : node_data_type; [@ocaml.doc "The specified data type of the actuator."]
  fully_qualified_name : string_;
      [@ocaml.doc
        "The fully qualified name of the actuator. For example, the fully qualified name of an \
         actuator might be [Vehicle.Front.Left.Door.Lock]."]
}
[@@ocaml.doc
  "A signal that represents a vehicle device such as the engine, heater, and door locks. Data from \
   an actuator reports the state of a certain vehicle device.\n\n\
  \   Updating actuator data can change the state of a device. For example, you can turn on or off \
   the heater by updating its actuator data."]

type nonrec attribute = {
  comment : message option; [@ocaml.doc "A comment in addition to the description."]
  deprecation_message : message option;
      [@ocaml.doc "The deprecation message for the node or the branch that was moved or deleted."]
  default_value : string_ option; [@ocaml.doc "The default value of the attribute."]
  assigned_value : string_ option; [@ocaml.doc "A specified value for the attribute."]
  max : double option; [@ocaml.doc "The specified possible maximum value of the attribute."]
  min : double option; [@ocaml.doc "The specified possible minimum value of the attribute."]
  allowed_values : list_of_strings option;
      [@ocaml.doc "A list of possible values an attribute can be assigned."]
  unit_ : string_ option; [@ocaml.doc "The scientific unit for the attribute."]
  description : description option; [@ocaml.doc "A brief description of the attribute."]
  data_type : node_data_type; [@ocaml.doc "The specified data type of the attribute."]
  fully_qualified_name : string_;
      [@ocaml.doc
        "The fully qualified name of the attribute. For example, the fully qualified name of an \
         attribute might be [Vehicle.Body.Engine.Type]."]
}
[@@ocaml.doc
  "A signal that represents static information about the vehicle, such as engine type or \
   manufacturing date."]

type nonrec custom_struct = {
  comment : message option; [@ocaml.doc "A comment in addition to the description."]
  deprecation_message : message option;
      [@ocaml.doc "The deprecation message for the node or the branch that was moved or deleted."]
  description : description option; [@ocaml.doc "A brief description of the custom structure."]
  fully_qualified_name : string_;
      [@ocaml.doc
        "The fully qualified name of the custom structure. For example, the fully qualified name \
         of a custom structure might be [ComplexDataTypes.VehicleDataTypes.SVMCamera]."]
}
[@@ocaml.doc "The custom structure represents a complex or higher-order data structure."]

type nonrec node_data_encoding = TYPED [@ocaml.doc ""] | BINARY [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec custom_property = {
  struct_fully_qualified_name : node_path option;
      [@ocaml.doc
        "The fully qualified name of the struct node for the custom property if the data type of \
         the custom property is [Struct] or [StructArray]."]
  comment : message option; [@ocaml.doc "A comment in addition to the description."]
  deprecation_message : message option;
      [@ocaml.doc "The deprecation message for the node or the branch that was moved or deleted."]
  description : description option; [@ocaml.doc "A brief description of the custom property."]
  data_encoding : node_data_encoding option;
      [@ocaml.doc "Indicates whether the property is binary data."]
  data_type : node_data_type; [@ocaml.doc "The data type for the custom property."]
  fully_qualified_name : string_;
      [@ocaml.doc
        "The fully qualified name of the custom property. For example, the fully qualified name of \
         a custom property might be [ComplexDataTypes.VehicleDataTypes.SVMCamera.FPS]."]
}
[@@ocaml.doc
  "Represents a member of the complex data structure. The data type of the property can be either \
   primitive or another [struct]."]

type nonrec node =
  | Property of custom_property
      [@ocaml.doc
        "Represents a member of the complex data structure. The [datatype] of the property can be \
         either primitive or another [struct]."]
  | Struct of custom_struct [@ocaml.doc "Represents a complex or higher-order data structure."]
  | Attribute of attribute
      [@ocaml.doc
        "Information about a node specified as an attribute.\n\n\
        \  An attribute represents static information about a vehicle."]
  | Actuator of actuator
      [@ocaml.doc
        "Information about a node specified as an actuator.\n\n\
        \  An actuator is a digital representation of a vehicle device."]
  | Sensor of sensor [@ocaml.doc ""]
  | Branch of branch
      [@ocaml.doc
        "Information about a node specified as a branch.\n\n\
        \  A group of signals that are defined in a hierarchical structure."]
[@@ocaml.doc
  "A general abstraction of a signal. A node can be specified as an actuator, attribute, branch, \
   or sensor."]

type nonrec nodes = node list [@@ocaml.doc ""]

type nonrec node_paths = node_path list [@@ocaml.doc ""]

type nonrec update_signal_catalog_request = {
  nodes_to_remove : node_paths option;
      [@ocaml.doc "A list of [fullyQualifiedName] of nodes to remove from the signal catalog."]
  nodes_to_update : nodes option;
      [@ocaml.doc "A list of information about nodes to update in the signal catalog."]
  nodes_to_add : nodes option;
      [@ocaml.doc "A list of information about nodes to add to the signal catalog."]
  description : description option;
      [@ocaml.doc "A brief description of the signal catalog to update."]
  name : resource_name; [@ocaml.doc "The name of the signal catalog to update."]
}
[@@ocaml.doc ""]

type nonrec invalid_node_exception = {
  message : string_ option; [@ocaml.doc ""]
  reason : string_ option; [@ocaml.doc "The reason the node validation failed."]
  invalid_nodes : nodes option; [@ocaml.doc "The specified node type isn't valid."]
}
[@@ocaml.doc
  "The specified node type doesn't match the expected node type for a node. You can specify the \
   node type as branch, sensor, actuator, or attribute."]

type nonrec update_model_manifest_response = {
  arn : arn; [@ocaml.doc "The Amazon Resource Name (ARN) of the updated vehicle model."]
  name : resource_name; [@ocaml.doc "The name of the updated vehicle model."]
}
[@@ocaml.doc ""]

type nonrec update_model_manifest_request = {
  status : manifest_status option;
      [@ocaml.doc
        "The state of the vehicle model. If the status is [ACTIVE], the vehicle model can't be \
         edited. If the status is [DRAFT], you can edit the vehicle model."]
  nodes_to_remove : node_paths option;
      [@ocaml.doc
        "A list of [fullyQualifiedName] of nodes, which are a general abstraction of signals, to \
         remove from the vehicle model."]
  nodes_to_add : node_paths option;
      [@ocaml.doc
        "A list of [fullyQualifiedName] of nodes, which are a general abstraction of signals, to \
         add to the vehicle model."]
  description : description option; [@ocaml.doc "A brief description of the vehicle model."]
  name : resource_name; [@ocaml.doc "The name of the vehicle model to update."]
}
[@@ocaml.doc ""]

type nonrec update_fleet_response = {
  arn : arn option; [@ocaml.doc "The Amazon Resource Name (ARN) of the updated fleet."]
  id : fleet_id option; [@ocaml.doc "The ID of the updated fleet."]
}
[@@ocaml.doc ""]

type nonrec update_fleet_request = {
  description : description option; [@ocaml.doc "An updated description of the fleet."]
  fleet_id : fleet_id; [@ocaml.doc "The ID of the fleet to update."]
}
[@@ocaml.doc ""]

type nonrec update_decoder_manifest_response = {
  arn : arn; [@ocaml.doc "The Amazon Resource Name (ARN) of the updated decoder manifest."]
  name : resource_name; [@ocaml.doc "The name of the updated decoder manifest."]
}
[@@ocaml.doc ""]

type nonrec signal_decoder_type =
  | CUSTOM_DECODING_SIGNAL [@ocaml.doc ""]
  | MESSAGE_SIGNAL [@ocaml.doc ""]
  | OBD_SIGNAL [@ocaml.doc ""]
  | CAN_SIGNAL [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec interface_id = string [@@ocaml.doc ""]

type nonrec can_signal_name = string [@@ocaml.doc ""]

type nonrec signal_value_type = FLOATING_POINT [@ocaml.doc ""] | INTEGER [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec can_signal = {
  signal_value_type : signal_value_type option;
      [@ocaml.doc "The value type of the signal. The default value is [INTEGER]."]
  name : can_signal_name option; [@ocaml.doc "The name of the signal."]
  length : non_negative_integer; [@ocaml.doc "How many bytes of data are in the message."]
  factor : double; [@ocaml.doc "A multiplier used to decode the CAN message."]
  offset : double;
      [@ocaml.doc
        "The offset used to calculate the signal value. Combined with factor, the calculation is \
         [value = raw_value * factor + offset]."]
  start_bit : non_negative_integer;
      [@ocaml.doc
        "Indicates the beginning of the CAN signal. This should always be the least significant \
         bit (LSB).\n\n\
        \ This value might be different from the value in a DBC file. For little endian signals, \
         {!type-can_signal.start_bit} is the same value as in the DBC file. For big endian signals \
         in a DBC file, the start bit is the most significant bit (MSB). You will have to \
         calculate the LSB instead and pass it as the {!type-can_signal.start_bit}."]
  is_signed : Smaws_Lib.Smithy_api.Types.primitive_boolean;
      [@ocaml.doc
        "Determines whether the message is signed ([true]) or not ([false]). If it's signed, the \
         message can represent both positive and negative numbers. The \
         {!type-can_signal.is_signed} parameter only applies to the [INTEGER] raw signal type, and \
         it doesn't affect the [FLOATING_POINT] raw signal type."]
  is_big_endian : Smaws_Lib.Smithy_api.Types.primitive_boolean;
      [@ocaml.doc "Whether the byte ordering of a CAN message is big-endian."]
  message_id : non_negative_integer; [@ocaml.doc "The ID of the message."]
}
[@@ocaml.doc
  "Information about a single controller area network (CAN) signal and the messages it receives \
   and transmits."]

type nonrec obd_byte_length = int [@@ocaml.doc ""]

type nonrec obd_bitmask_length = int [@@ocaml.doc ""]

type nonrec obd_signal = {
  signal_value_type : signal_value_type option;
      [@ocaml.doc "The value type of the signal. The default value is [INTEGER]."]
  is_signed : Smaws_Lib.Smithy_api.Types.primitive_boolean option;
      [@ocaml.doc
        "Determines whether the message is signed ([true]) or not ([false]). If it's signed, the \
         message can represent both positive and negative numbers. The \
         {!type-obd_signal.is_signed} parameter only applies to the [INTEGER] raw signal type, and \
         it doesn't affect the [FLOATING_POINT] raw signal type. The default value is [false]."]
  bit_mask_length : obd_bitmask_length option;
      [@ocaml.doc "The number of bits to mask in a message."]
  bit_right_shift : non_negative_integer option;
      [@ocaml.doc "The number of positions to shift bits in the message."]
  byte_length : obd_byte_length; [@ocaml.doc "The length of a message."]
  start_byte : non_negative_integer; [@ocaml.doc "Indicates the beginning of the message."]
  offset : double;
      [@ocaml.doc
        "The offset used to calculate the signal value. Combined with scaling, the calculation is \
         [value = raw_value * scaling + offset]."]
  scaling : double; [@ocaml.doc "A multiplier used to decode the message."]
  pid : non_negative_integer;
      [@ocaml.doc "The diagnostic code used to request data from a vehicle for this signal."]
  service_mode : non_negative_integer;
      [@ocaml.doc "The mode of operation (diagnostic service) in a message."]
  pid_response_length : positive_integer; [@ocaml.doc "The length of the requested data."]
}
[@@ocaml.doc
  "Information about signal messages using the on-board diagnostics (OBD) II protocol in a vehicle."]

type nonrec topic_name = string [@@ocaml.doc ""]

type nonrec ros2_primitive_type =
  | WSTRING [@ocaml.doc ""]
  | STRING [@ocaml.doc ""]
  | UINT64 [@ocaml.doc ""]
  | INT64 [@ocaml.doc ""]
  | UINT32 [@ocaml.doc ""]
  | INT32 [@ocaml.doc ""]
  | UINT16 [@ocaml.doc ""]
  | INT16 [@ocaml.doc ""]
  | UINT8 [@ocaml.doc ""]
  | INT8 [@ocaml.doc ""]
  | FLOAT64 [@ocaml.doc ""]
  | FLOAT32 [@ocaml.doc ""]
  | CHAR [@ocaml.doc ""]
  | BYTE [@ocaml.doc ""]
  | BOOL [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec ros2_primitive_message_definition = {
  upper_bound : max_string_size option;
      [@ocaml.doc "An optional attribute specifying the upper bound for [STRING] and [WSTRING]."]
  scaling : double option; [@ocaml.doc "A multiplier used to decode the message."]
  offset : double option;
      [@ocaml.doc
        "The offset used to calculate the signal value. Combined with scaling, the calculation is \
         [value = raw_value * scaling + offset]."]
  primitive_type : ros2_primitive_type;
      [@ocaml.doc
        "The primitive type (integer, floating point, boolean, etc.) for the ROS 2 primitive \
         message definition."]
}
[@@ocaml.doc "Represents a ROS 2 compliant primitive type message of the complex data structure."]

type nonrec primitive_message_definition =
  | Ros2PrimitiveMessageDefinition of ros2_primitive_message_definition
      [@ocaml.doc
        "Information about a [PrimitiveMessage] using a ROS 2 compliant primitive type message of \
         the complex data structure."]
[@@ocaml.doc "Represents a primitive type node of the complex data structure."]

type nonrec structure_message_name = string [@@ocaml.doc ""]

type nonrec structured_message_list_type =
  | DYNAMIC_BOUNDED_CAPACITY [@ocaml.doc ""]
  | DYNAMIC_UNBOUNDED_CAPACITY [@ocaml.doc ""]
  | FIXED_CAPACITY [@ocaml.doc ""]
[@@ocaml.doc ""]

type structured_message =
  | StructuredMessageDefinition of structured_message_definition
      [@ocaml.doc "Represents a struct type node of the complex data structure."]
  | StructuredMessageListDefinition of structured_message_list_definition
      [@ocaml.doc "Represents a list type node of the complex data structure."]
  | PrimitiveMessageDefinition of primitive_message_definition
      [@ocaml.doc "Represents a primitive type node of the complex data structure."]
[@@ocaml.doc
  "The structured message for the message signal. It can be defined with either a \
   [primitiveMessageDefinition], [structuredMessageListDefinition], or \
   [structuredMessageDefinition] recursively."]

and structured_message_definition = structured_message_field_name_and_data_type_pair list
[@@ocaml.doc ""]

and structured_message_field_name_and_data_type_pair = {
  data_type : structured_message; [@ocaml.doc "The data type."]
  field_name : structure_message_name;
      [@ocaml.doc
        "The field name of the structured message. It determines how a data value is referenced in \
         the target language."]
}
[@@ocaml.doc "Represents a {!type-structure_message_name} to [DataType] map element."]

and structured_message_list_definition = {
  capacity : non_negative_integer option;
      [@ocaml.doc
        "The capacity of the structured message list definition when the list type is \
         [FIXED_CAPACITY] or [DYNAMIC_BOUNDED_CAPACITY]."]
  list_type : structured_message_list_type;
      [@ocaml.doc "The type of list of the structured message list definition."]
  member_type : structured_message;
      [@ocaml.doc "The member type of the structured message list definition."]
  name : structure_message_name; [@ocaml.doc "The name of the structured message list definition."]
}
[@@ocaml.doc "Represents a list type node of the complex data structure."]

type nonrec message_signal = {
  structured_message : structured_message;
      [@ocaml.doc
        "The structured message for the message signal. It can be defined with either a \
         [primitiveMessageDefinition], [structuredMessageListDefinition], or \
         [structuredMessageDefinition] recursively."]
  topic_name : topic_name;
      [@ocaml.doc "The topic name for the message signal. It corresponds to topics in ROS 2."]
}
[@@ocaml.doc
  "The decoding information for a specific message which support higher order data types."]

type nonrec custom_decoding_id = string [@@ocaml.doc ""]

type nonrec custom_decoding_signal = {
  id : custom_decoding_id; [@ocaml.doc "The ID of the signal."]
}
[@@ocaml.doc
  "Information about signals using a custom decoding protocol as defined by the customer.\n\n\
  \  Access to certain Amazon Web Services IoT FleetWise features is currently gated. For more \
   information, see {{: \
   https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html }Amazon \
   Web Services Region and feature availability} in the {i Amazon Web Services IoT FleetWise \
   Developer Guide}."]

type nonrec signal_decoder = {
  custom_decoding_signal : custom_decoding_signal option;
      [@ocaml.doc
        "Information about a {{: \
         https://docs.aws.amazon.com/iot-fleetwise/latest/APIReference/API_CustomDecodingSignal.html \
         }custom signal decoder}.\n\n\
        \  Access to certain Amazon Web Services IoT FleetWise features is currently gated. For \
         more information, see {{: \
         https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html \
         }Amazon Web Services Region and feature availability} in the {i Amazon Web Services IoT \
         FleetWise Developer Guide}."]
  message_signal : message_signal option;
      [@ocaml.doc
        "The decoding information for a specific message which supports higher order data types."]
  obd_signal : obd_signal option;
      [@ocaml.doc
        "Information about signal decoder using the on-board diagnostic (OBD) II protocol."]
  can_signal : can_signal option;
      [@ocaml.doc
        "Information about signal decoder using the Controller Area Network (CAN) protocol."]
  interface_id : interface_id;
      [@ocaml.doc
        "The ID of a network interface that specifies what network protocol a vehicle follows."]
  type_ : signal_decoder_type;
      [@ocaml.doc
        "The network protocol for the vehicle. For example, [CAN_SIGNAL] specifies a protocol that \
         defines how data is communicated between electronic control units (ECUs). [OBD_SIGNAL] \
         specifies a protocol that defines how self-diagnostic data is communicated between ECUs."]
  fully_qualified_name : fully_qualified_name;
      [@ocaml.doc "The fully qualified name of a signal decoder as defined in a vehicle model."]
}
[@@ocaml.doc "Information about a signal decoder."]

type nonrec signal_decoders = signal_decoder list [@@ocaml.doc ""]

type nonrec fqns = fully_qualified_name list [@@ocaml.doc ""]

type nonrec network_interface_type =
  | CUSTOM_DECODING_INTERFACE [@ocaml.doc ""]
  | VEHICLE_MIDDLEWARE [@ocaml.doc ""]
  | OBD_INTERFACE [@ocaml.doc ""]
  | CAN_INTERFACE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec can_interface_name = string [@@ocaml.doc ""]

type nonrec protocol_name = string [@@ocaml.doc ""]

type nonrec protocol_version = string [@@ocaml.doc ""]

type nonrec can_interface = {
  protocol_version : protocol_version option;
      [@ocaml.doc "The version of the communication protocol for the interface."]
  protocol_name : protocol_name option;
      [@ocaml.doc "The name of the communication protocol for the interface."]
  name : can_interface_name; [@ocaml.doc "The unique name of the interface."]
}
[@@ocaml.doc "A single controller area network (CAN) device interface."]

type nonrec obd_interface_name = string [@@ocaml.doc ""]

type nonrec obd_standard = string [@@ocaml.doc ""]

type nonrec obd_interface = {
  has_transmission_ecu : Smaws_Lib.Smithy_api.Types.primitive_boolean option;
      [@ocaml.doc "Whether the vehicle has a transmission control module (TCM)."]
  use_extended_ids : Smaws_Lib.Smithy_api.Types.primitive_boolean option;
      [@ocaml.doc "Whether to use extended IDs in the message."]
  dtc_request_interval_seconds : non_negative_integer option;
      [@ocaml.doc "The maximum number message requests per diagnostic trouble code per second."]
  pid_request_interval_seconds : non_negative_integer option;
      [@ocaml.doc "The maximum number message requests per second."]
  obd_standard : obd_standard option; [@ocaml.doc "The standard OBD II PID."]
  request_message_id : non_negative_integer;
      [@ocaml.doc "The ID of the message requesting vehicle data."]
  name : obd_interface_name; [@ocaml.doc "The name of the interface."]
}
[@@ocaml.doc
  "A network interface that specifies the on-board diagnostic (OBD) II network protocol."]

type nonrec custom_decoding_signal_interface_name = string [@@ocaml.doc ""]

type nonrec custom_decoding_interface = {
  name : custom_decoding_signal_interface_name; [@ocaml.doc "The name of the interface."]
}
[@@ocaml.doc
  "Represents a custom network interface as defined by the customer.\n\n\
  \  Access to certain Amazon Web Services IoT FleetWise features is currently gated. For more \
   information, see {{: \
   https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html }Amazon \
   Web Services Region and feature availability} in the {i Amazon Web Services IoT FleetWise \
   Developer Guide}."]

type nonrec network_interface = {
  custom_decoding_interface : custom_decoding_interface option;
      [@ocaml.doc
        "Information about a {{: \
         https://docs.aws.amazon.com/iot-fleetwise/latest/APIReference/API_CustomDecodingInterface.html \
         }custom network interface}."]
  vehicle_middleware : vehicle_middleware option;
      [@ocaml.doc
        "The vehicle middleware defined as a type of network interface. Examples of vehicle \
         middleware include [ROS2] and [SOME/IP]."]
  obd_interface : obd_interface option;
      [@ocaml.doc
        "Information about a network interface specified by the on-board diagnostic (OBD) II \
         protocol."]
  can_interface : can_interface option;
      [@ocaml.doc
        "Information about a network interface specified by the Controller Area Network (CAN) \
         protocol."]
  type_ : network_interface_type;
      [@ocaml.doc
        "The network protocol for the vehicle. For example, [CAN_SIGNAL] specifies a protocol that \
         defines how data is communicated between electronic control units (ECUs). [OBD_SIGNAL] \
         specifies a protocol that defines how self-diagnostic data is communicated between ECUs."]
  interface_id : interface_id; [@ocaml.doc "The ID of the network interface."]
}
[@@ocaml.doc
  "Represents a node and its specifications in an in-vehicle communication network. All signal \
   decoders must be associated with a network node. \n\n\
  \  To return this information about all the network interfaces specified in a decoder manifest, \
   use the API operation."]

type nonrec network_interfaces = network_interface list [@@ocaml.doc ""]

type nonrec interface_ids = interface_id list [@@ocaml.doc ""]

type nonrec default_for_unmapped_signals_type = CUSTOM_DECODING [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec update_decoder_manifest_request = {
  default_for_unmapped_signals : default_for_unmapped_signals_type option;
      [@ocaml.doc
        "Use default decoders for all unmapped signals in the model. You don't need to provide any \
         detailed decoding information.\n\n\
        \  Access to certain Amazon Web Services IoT FleetWise features is currently gated. For \
         more information, see {{: \
         https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html \
         }Amazon Web Services Region and feature availability} in the {i Amazon Web Services IoT \
         FleetWise Developer Guide}."]
  status : manifest_status option;
      [@ocaml.doc
        "The state of the decoder manifest. If the status is [ACTIVE], the decoder manifest can't \
         be edited. If the status is [DRAFT], you can edit the decoder manifest."]
  network_interfaces_to_remove : interface_ids option;
      [@ocaml.doc "A list of network interfaces to remove from the decoder manifest."]
  network_interfaces_to_update : network_interfaces option;
      [@ocaml.doc
        "A list of information about the network interfaces to update in the decoder manifest."]
  network_interfaces_to_add : network_interfaces option;
      [@ocaml.doc
        "A list of information about the network interfaces to add to the decoder manifest."]
  signal_decoders_to_remove : fqns option;
      [@ocaml.doc "A list of signal decoders to remove from the decoder manifest."]
  signal_decoders_to_update : signal_decoders option;
      [@ocaml.doc
        "A list of updated information about decoding signals to update in the decoder manifest."]
  signal_decoders_to_add : signal_decoders option;
      [@ocaml.doc
        "A list of information about decoding additional signals to add to the decoder manifest."]
  description : description option;
      [@ocaml.doc "A brief description of the decoder manifest to update."]
  name : resource_name; [@ocaml.doc "The name of the decoder manifest to update."]
}
[@@ocaml.doc ""]

type nonrec signal_decoder_failure_reason =
  | CUSTOM_DECODING_SIGNAL_INFO_IS_NULL [@ocaml.doc ""]
  | EMPTY_MESSAGE_SIGNAL [@ocaml.doc ""]
  | SIGNAL_DECODER_INCOMPATIBLE_WITH_SIGNAL_CATALOG [@ocaml.doc ""]
  | NO_SIGNAL_IN_CATALOG_FOR_DECODER_SIGNAL [@ocaml.doc ""]
  | STRUCT_SIZE_MISMATCH [@ocaml.doc ""]
  | SIGNAL_DECODER_TYPE_INCOMPATIBLE_WITH_MESSAGE_SIGNAL_TYPE [@ocaml.doc ""]
  | MESSAGE_SIGNAL_INFO_IS_NULL [@ocaml.doc ""]
  | NO_DECODER_INFO_FOR_SIGNAL_IN_MODEL [@ocaml.doc ""]
  | OBD_SIGNAL_INFO_IS_NULL [@ocaml.doc ""]
  | CAN_SIGNAL_INFO_IS_NULL [@ocaml.doc ""]
  | SIGNAL_NOT_IN_MODEL [@ocaml.doc ""]
  | NETWORK_INTERFACE_TYPE_INCOMPATIBLE_WITH_SIGNAL_DECODER_TYPE [@ocaml.doc ""]
  | SIGNAL_NOT_ASSOCIATED_WITH_NETWORK_INTERFACE [@ocaml.doc ""]
  | SIGNAL_TO_ADD_ALREADY_EXISTS [@ocaml.doc ""]
  | CONFLICTING_SIGNAL [@ocaml.doc ""]
  | DUPLICATE_SIGNAL [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec invalid_signal_decoder = {
  hint : message option; [@ocaml.doc "The possible cause for the invalid signal decoder."]
  reason : signal_decoder_failure_reason option;
      [@ocaml.doc "A message about why the signal decoder isn't valid."]
  name : fully_qualified_name option; [@ocaml.doc "The name of a signal decoder that isn't valid."]
}
[@@ocaml.doc "A reason that a signal decoder isn't valid."]

type nonrec invalid_signal_decoders = invalid_signal_decoder list [@@ocaml.doc ""]

type nonrec network_interface_failure_reason =
  | CUSTOM_DECODING_SIGNAL_NETWORK_INTERFACE_INFO_IS_NULL [@ocaml.doc ""]
  | VEHICLE_MIDDLEWARE_NETWORK_INTERFACE_INFO_IS_NULL [@ocaml.doc ""]
  | NETWORK_INTERFACE_TO_REMOVE_ASSOCIATED_WITH_SIGNALS [@ocaml.doc ""]
  | OBD_NETWORK_INTERFACE_INFO_IS_NULL [@ocaml.doc ""]
  | CAN_NETWORK_INTERFACE_INFO_IS_NULL [@ocaml.doc ""]
  | NETWORK_INTERFACE_TO_ADD_ALREADY_EXISTS [@ocaml.doc ""]
  | CONFLICTING_NETWORK_INTERFACE [@ocaml.doc ""]
  | DUPLICATE_INTERFACE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec invalid_network_interface = {
  reason : network_interface_failure_reason option;
      [@ocaml.doc "A message about why the interface isn't valid."]
  interface_id : interface_id option; [@ocaml.doc "The ID of the interface that isn't valid."]
}
[@@ocaml.doc "A reason a vehicle network interface isn't valid."]

type nonrec invalid_network_interfaces = invalid_network_interface list [@@ocaml.doc ""]

type nonrec decoder_manifest_validation_exception = {
  message : string_ option; [@ocaml.doc ""]
  invalid_network_interfaces : invalid_network_interfaces option;
      [@ocaml.doc
        "The request couldn't be completed because of invalid network interfaces in the request."]
  invalid_signals : invalid_signal_decoders option;
      [@ocaml.doc "The request couldn't be completed because of invalid signals in the request."]
}
[@@ocaml.doc
  "The request couldn't be completed because it contains signal decoders with one or more \
   validation errors."]

type nonrec update_campaign_response = {
  status : campaign_status option;
      [@ocaml.doc
        "The state of a campaign. The status can be one of:\n\n\
        \ \n\
         {ul {- [CREATING] - Amazon Web Services IoT FleetWise is processing your request to \
         create the campaign.} {- [WAITING_FOR_APPROVAL] - After you create a campaign, it enters \
         this state. Use the API operation to approve the campaign for deployment to the target \
         vehicle or fleet.} {- [RUNNING] - The campaign is active.} {- [SUSPENDED] - The campaign \
         is suspended. To resume the campaign, use the API operation.}}"]
  name : campaign_name option; [@ocaml.doc "The name of the updated campaign."]
  arn : campaign_arn option; [@ocaml.doc "The Amazon Resource Name (ARN) of the campaign."]
}
[@@ocaml.doc ""]

type nonrec data_extra_dimension_node_path_list = node_path list [@@ocaml.doc ""]

type nonrec update_campaign_action =
  | UPDATE [@ocaml.doc ""]
  | RESUME [@ocaml.doc ""]
  | SUSPEND [@ocaml.doc ""]
  | APPROVE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec update_campaign_request = {
  action : update_campaign_action;
      [@ocaml.doc
        "Specifies how to update a campaign. The action can be one of the following:\n\n\
        \ \n\
         {ul {- [APPROVE] - To approve delivering a data collection scheme to vehicles.} {- \
         [SUSPEND] - To suspend collecting signal data. The campaign is deleted from vehicles and \
         all vehicles in the suspended campaign will stop sending data.} {- [RESUME] - To \
         reactivate the [SUSPEND] campaign. The campaign is redeployed to all vehicles and the \
         vehicles will resume sending data.} {- [UPDATE] - To update a campaign.}}"]
  data_extra_dimensions : data_extra_dimension_node_path_list option;
      [@ocaml.doc
        "A list of vehicle attributes to associate with a signal. \n\n Default: An empty array"]
  description : description option; [@ocaml.doc "The description of the campaign."]
  name : campaign_name; [@ocaml.doc "The name of the campaign to update."]
}
[@@ocaml.doc ""]

type nonrec untag_resource_response = unit [@@ocaml.doc ""]

type nonrec amazon_resource_name = string [@@ocaml.doc ""]

type nonrec tag_key_list = tag_key list [@@ocaml.doc ""]

type nonrec untag_resource_request = {
  tag_keys : tag_key_list;
      [@ocaml.doc "A list of the keys of the tags to be removed from the resource."]
  resource_ar_n : amazon_resource_name; [@ocaml.doc "The ARN of the resource."]
}
[@@ocaml.doc ""]

type nonrec trigger_mode = RISING_EDGE [@ocaml.doc ""] | ALWAYS [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec timestream_table_name = string [@@ocaml.doc ""]

type nonrec timestream_table_arn = string [@@ocaml.doc ""]

type nonrec timestream_database_name = string [@@ocaml.doc ""]

type nonrec timestream_resources = {
  timestream_table_name : timestream_table_name;
      [@ocaml.doc "The name of the registered Amazon Timestream database table."]
  timestream_database_name : timestream_database_name;
      [@ocaml.doc "The name of the registered Amazon Timestream database."]
}
[@@ocaml.doc
  "The registered Amazon Timestream resources that Amazon Web Services IoT FleetWise edge agent \
   software can transfer your vehicle data to."]

type nonrec registration_status =
  | REGISTRATION_FAILURE [@ocaml.doc ""]
  | REGISTRATION_SUCCESS [@ocaml.doc ""]
  | REGISTRATION_PENDING [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec timestream_registration_response = {
  error_message : error_message option;
      [@ocaml.doc "A message associated with a registration error."]
  registration_status : registration_status;
      [@ocaml.doc
        "The status of registering your Amazon Timestream resources. The status can be one of \
         [REGISTRATION_SUCCESS], [REGISTRATION_PENDING], [REGISTRATION_FAILURE]."]
  timestream_table_arn : arn option; [@ocaml.doc "The ARN of the Timestream database table."]
  timestream_database_arn : arn option;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the Timestream database."]
  timestream_table_name : timestream_table_name;
      [@ocaml.doc "The name of the Timestream database table."]
  timestream_database_name : timestream_database_name;
      [@ocaml.doc "The name of the Timestream database."]
}
[@@ocaml.doc "Information about the registered Amazon Timestream resources or errors, if any."]

type nonrec iam_role_arn = string [@@ocaml.doc ""]

type nonrec timestream_config = {
  execution_role_arn : iam_role_arn;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the task execution role that grants Amazon Web Services \
         IoT FleetWise permission to deliver data to the Amazon Timestream table."]
  timestream_table_arn : timestream_table_arn;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the Amazon Timestream table."]
}
[@@ocaml.doc
  "The Amazon Timestream table where the Amazon Web Services IoT FleetWise campaign sends data. \
   Timestream stores and organizes data to optimize query processing time and to reduce storage \
   costs. For more information, see {{: \
   https://docs.aws.amazon.com/timestream/latest/developerguide/data-modeling.html }Data modeling} \
   in the {i Amazon Timestream Developer Guide}."]

type nonrec time_based_signal_fetch_config = {
  execution_frequency_ms : positive_long;
      [@ocaml.doc "The frequency with which the signal fetch will be executed."]
}
[@@ocaml.doc "Used to configure a frequency-based vehicle signal fetch."]

type nonrec time_based_collection_scheme = {
  period_ms : collection_period_ms;
      [@ocaml.doc
        "The time period (in milliseconds) to decide how often to collect data. For example, if \
         the time period is [60000], the Edge Agent software collects data once every minute."]
}
[@@ocaml.doc
  "Information about a collection scheme that uses a time period to decide how often to collect \
   data."]

type nonrec tag_resource_response = unit [@@ocaml.doc ""]

type nonrec tag_resource_request = {
  tags : tag_list; [@ocaml.doc "The new or modified tags for the resource."]
  resource_ar_n : amazon_resource_name; [@ocaml.doc "The ARN of the resource."]
}
[@@ocaml.doc ""]

type nonrec storage_minimum_time_to_live_value = int [@@ocaml.doc ""]

type nonrec storage_minimum_time_to_live_unit =
  | WEEKS [@ocaml.doc ""]
  | DAYS [@ocaml.doc ""]
  | HOURS [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec storage_minimum_time_to_live = {
  value : storage_minimum_time_to_live_value;
      [@ocaml.doc "The minimum amount of time to store the data."]
  unit_ : storage_minimum_time_to_live_unit; [@ocaml.doc "The time increment type."]
}
[@@ocaml.doc
  "Information about the minimum amount of time that data will be kept.\n\n\
  \  Access to certain Amazon Web Services IoT FleetWise features is currently gated. For more \
   information, see {{: \
   https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html }Amazon \
   Web Services Region and feature availability} in the {i Amazon Web Services IoT FleetWise \
   Developer Guide}."]

type nonrec storage_maximum_size_value = int [@@ocaml.doc ""]

type nonrec storage_maximum_size_unit =
  | TB [@ocaml.doc ""]
  | GB [@ocaml.doc ""]
  | MB [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec storage_maximum_size = {
  value : storage_maximum_size_value; [@ocaml.doc "The maximum amount of time to store data."]
  unit_ : storage_maximum_size_unit; [@ocaml.doc "The data type of the data to store."]
}
[@@ocaml.doc
  "The maximum storage size for the data partition.\n\n\
  \  Access to certain Amazon Web Services IoT FleetWise features is currently gated. For more \
   information, see {{: \
   https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html }Amazon \
   Web Services Region and feature availability} in the {i Amazon Web Services IoT FleetWise \
   Developer Guide}."]

type nonrec storage_location = string [@@ocaml.doc ""]

type nonrec storage_compression_format = GZIP [@ocaml.doc ""] | NONE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec state_template_summary = {
  id : resource_unique_id option; [@ocaml.doc "The unique ID of the state template."]
  last_modification_time : timestamp option;
      [@ocaml.doc
        "The time the state template was last updated, in seconds since epoch (January 1, 1970 at \
         midnight UTC time)."]
  creation_time : timestamp option;
      [@ocaml.doc
        "The time the state template was created, in seconds since epoch (January 1, 1970 at \
         midnight UTC time)."]
  description : description option; [@ocaml.doc "A brief description of the state template."]
  signal_catalog_arn : arn option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the signal catalog associated with the state template."]
  arn : arn option; [@ocaml.doc "The Amazon Resource Name (ARN) of the state template."]
  name : resource_name option; [@ocaml.doc "The name of the state template."]
}
[@@ocaml.doc
  "Information about a state template.\n\n\
  \  Access to certain Amazon Web Services IoT FleetWise features is currently gated. For more \
   information, see {{: \
   https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html }Amazon \
   Web Services Region and feature availability} in the {i Amazon Web Services IoT FleetWise \
   Developer Guide}."]

type nonrec state_template_summaries = state_template_summary list [@@ocaml.doc ""]

type nonrec state_template_resource = Smaws_Lib.CoreTypes.Resource.t [@@ocaml.doc ""]

type nonrec spooling_mode = TO_DISK [@ocaml.doc ""] | OFF [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec signal_node_type =
  | CUSTOM_PROPERTY [@ocaml.doc ""]
  | CUSTOM_STRUCT [@ocaml.doc ""]
  | BRANCH [@ocaml.doc ""]
  | ATTRIBUTE [@ocaml.doc ""]
  | ACTUATOR [@ocaml.doc ""]
  | SENSOR [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec data_partition_id = string [@@ocaml.doc ""]

type nonrec signal_information = {
  data_partition_id : data_partition_id option;
      [@ocaml.doc
        "The ID of the data partition this signal is associated with.\n\n\
        \ The ID must match one of the IDs provided in [dataPartitions]. This is accomplished \
         either by specifying a particular data partition ID or by using [default] for an \
         established default partition. You can establish a default partition in the \
         {!type-data_partition} data type.\n\n\
        \  If you upload a signal as a condition for a campaign's data partition, the same signal \
         must be included in [signalsToCollect].\n\n\
        \   Access to certain Amazon Web Services IoT FleetWise features is currently gated. For \
         more information, see {{: \
         https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html \
         }Amazon Web Services Region and feature availability} in the {i Amazon Web Services IoT \
         FleetWise Developer Guide}."]
  minimum_sampling_interval_ms : uint32 option;
      [@ocaml.doc
        "The minimum duration of time (in milliseconds) between two triggering events to collect \
         data.\n\n\
        \  If a signal changes often, you might want to collect data at a slower rate."]
  max_sample_count : max_sample_count option;
      [@ocaml.doc "The maximum number of samples to collect."]
  name : wildcard_signal_name; [@ocaml.doc "The name of the signal."]
}
[@@ocaml.doc "Information about a signal."]

type nonrec signal_information_list = signal_information list [@@ocaml.doc ""]

type nonrec condition_based_signal_fetch_config = {
  trigger_mode : trigger_mode;
      [@ocaml.doc "Indicates the mode in which the signal fetch is triggered."]
  condition_expression : fetch_config_event_expression;
      [@ocaml.doc "The condition that must be satisfied to trigger a signal fetch."]
}
[@@ocaml.doc "Specifies the condition under which a signal fetch occurs."]

type nonrec signal_fetch_config =
  | ConditionBased of condition_based_signal_fetch_config
      [@ocaml.doc "The configuration of a condition-based signal fetch operation."]
  | TimeBased of time_based_signal_fetch_config
      [@ocaml.doc "The configuration of a time-based signal fetch operation."]
[@@ocaml.doc
  "The configuration of the signal fetch operation.\n\n\
  \  Access to certain Amazon Web Services IoT FleetWise features is currently gated. For more \
   information, see {{: \
   https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html }Amazon \
   Web Services Region and feature availability} in the {i Amazon Web Services IoT FleetWise \
   Developer Guide}."]

type nonrec event_expression_list = action_event_expression list [@@ocaml.doc ""]

type nonrec signal_fetch_information = {
  actions : event_expression_list; [@ocaml.doc "The actions to be performed by the signal fetch."]
  condition_language_version : language_version option;
      [@ocaml.doc "The version of the condition language used."]
  signal_fetch_config : signal_fetch_config;
      [@ocaml.doc "The configuration of the signal fetch operation."]
  fully_qualified_name : node_path;
      [@ocaml.doc "The fully qualified name of the signal to be fetched."]
}
[@@ocaml.doc
  "Information about the signal to be fetched.\n\n\
  \  Access to certain Amazon Web Services IoT FleetWise features is currently gated. For more \
   information, see {{: \
   https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html }Amazon \
   Web Services Region and feature availability} in the {i Amazon Web Services IoT FleetWise \
   Developer Guide}."]

type nonrec signal_fetch_information_list = signal_fetch_information list [@@ocaml.doc ""]

type nonrec signal_catalog_resource = Smaws_Lib.CoreTypes.Resource.t [@@ocaml.doc ""]

type nonrec s3_bucket_arn = string [@@ocaml.doc ""]

type nonrec data_format = PARQUET [@ocaml.doc ""] | JSON [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec prefix = string [@@ocaml.doc ""]

type nonrec s3_config = {
  prefix : prefix option;
      [@ocaml.doc
        "Enter an S3 bucket prefix. The prefix is the string of characters after the bucket name \
         and before the object name. You can use the prefix to organize data stored in Amazon S3 \
         buckets. For more information, see {{: \
         https://docs.aws.amazon.com/AmazonS3/latest/userguide/using-prefixes.html }Organizing \
         objects using prefixes} in the {i Amazon Simple Storage Service User Guide}.\n\n\
        \ By default, Amazon Web Services IoT FleetWise sets the prefix \
         [processed-data/year=YY/month=MM/date=DD/hour=HH/] (in UTC) to data it delivers to Amazon \
         S3. You can enter a prefix to append it to this default prefix. For example, if you enter \
         the prefix {!type-vehicles}, the prefix will be \
         [vehicles/processed-data/year=YY/month=MM/date=DD/hour=HH/]."]
  storage_compression_format : storage_compression_format option;
      [@ocaml.doc
        "By default, stored data is compressed as a .gzip file. Compressed files have a reduced \
         file size, which can optimize the cost of data storage."]
  data_format : data_format option;
      [@ocaml.doc
        "Specify the format that files are saved in the Amazon S3 bucket. You can save files in an \
         Apache Parquet or JSON format.\n\n\
        \ \n\
         {ul {- Parquet - Store data in a columnar storage file format. Parquet is optimal for \
         fast data retrieval and can reduce costs. This option is selected by default.} {- JSON - \
         Store data in a standard text-based JSON file format.}}"]
  bucket_arn : s3_bucket_arn; [@ocaml.doc "The Amazon Resource Name (ARN) of the Amazon S3 bucket."]
}
[@@ocaml.doc
  "The Amazon S3 bucket where the Amazon Web Services IoT FleetWise campaign sends data. Amazon S3 \
   is an object storage service that stores data as objects within buckets. For more information, \
   see {{: https://docs.aws.amazon.com/AmazonS3/latest/userguide/creating-buckets-s3.html \
   }Creating, configuring, and working with Amazon S3 buckets} in the {i Amazon Simple Storage \
   Service User Guide}."]

type nonrec iam_resources = {
  role_arn : iam_role_arn;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the IAM resource that allows Amazon Web Services IoT \
         FleetWise to send data to Amazon Timestream. For example, \
         [arn:aws:iam::123456789012:role/SERVICE-ROLE-ARN]."]
}
[@@ocaml.doc
  "The IAM resource that enables Amazon Web Services IoT FleetWise edge agent software to send \
   data to Amazon Timestream. \n\n\
  \ For more information, see {{: https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles.html \
   }IAM roles} in the {i Identity and Access Management User Guide}."]

type nonrec register_account_response = {
  last_modification_time : timestamp;
      [@ocaml.doc
        "The time this registration was last updated, in seconds since epoch (January 1, 1970 at \
         midnight UTC time)."]
  creation_time : timestamp;
      [@ocaml.doc
        "The time the account was registered, in seconds since epoch (January 1, 1970 at midnight \
         UTC time)."]
  iam_resources : iam_resources;
      [@ocaml.doc
        "The registered IAM resource that allows Amazon Web Services IoT FleetWise to send data to \
         Amazon Timestream."]
  timestream_resources : timestream_resources option; [@ocaml.doc ""]
  register_account_status : registration_status;
      [@ocaml.doc
        "The status of registering your Amazon Web Services account, IAM role, and Timestream \
         resources."]
}
[@@ocaml.doc ""]

type nonrec register_account_request = {
  iam_resources : iam_resources option;
      [@ocaml.doc
        "The IAM resource that allows Amazon Web Services IoT FleetWise to send data to Amazon \
         Timestream."]
  timestream_resources : timestream_resources option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec put_logging_options_response = unit [@@ocaml.doc ""]

type nonrec log_type = ERROR [@ocaml.doc ""] | OFF [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec cloud_watch_log_group_name = string [@@ocaml.doc ""]

type nonrec cloud_watch_log_delivery_options = {
  log_group_name : cloud_watch_log_group_name option;
      [@ocaml.doc "The Amazon CloudWatch Logs group the operation sends data to."]
  log_type : log_type; [@ocaml.doc "The type of log to send data to Amazon CloudWatch Logs."]
}
[@@ocaml.doc "The log delivery option to send data to Amazon CloudWatch Logs."]

type nonrec put_logging_options_request = {
  cloud_watch_log_delivery : cloud_watch_log_delivery_options;
      [@ocaml.doc "Creates or updates the log delivery option to Amazon CloudWatch Logs."]
}
[@@ocaml.doc ""]

type nonrec encryption_status =
  | FAILURE [@ocaml.doc ""]
  | SUCCESS [@ocaml.doc ""]
  | PENDING [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec encryption_type =
  | FLEETWISE_DEFAULT_ENCRYPTION [@ocaml.doc ""]
  | KMS_BASED_ENCRYPTION [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec put_encryption_configuration_response = {
  encryption_type : encryption_type;
      [@ocaml.doc
        "The type of encryption. Set to [KMS_BASED_ENCRYPTION] to use an KMS key that you own and \
         manage. Set to [FLEETWISE_DEFAULT_ENCRYPTION] to use an Amazon Web Services managed key \
         that is owned by the Amazon Web Services IoT FleetWise service account."]
  encryption_status : encryption_status; [@ocaml.doc "The encryption status."]
  kms_key_id : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The ID of the KMS key that is used for encryption."]
}
[@@ocaml.doc ""]

type nonrec put_encryption_configuration_request = {
  encryption_type : encryption_type;
      [@ocaml.doc
        "The type of encryption. Choose [KMS_BASED_ENCRYPTION] to use a KMS key or \
         [FLEETWISE_DEFAULT_ENCRYPTION] to use an Amazon Web Services managed key."]
  kms_key_id : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The ID of the KMS key that is used for encryption."]
}
[@@ocaml.doc ""]

type nonrec node_counts = {
  total_properties : number option; [@ocaml.doc "The total properties for the node."]
  total_structs : number option; [@ocaml.doc "The total structure for the node."]
  total_actuators : number option;
      [@ocaml.doc "The total number of nodes in a vehicle network that represent actuators."]
  total_attributes : number option;
      [@ocaml.doc "The total number of nodes in a vehicle network that represent attributes."]
  total_sensors : number option;
      [@ocaml.doc "The total number of nodes in a vehicle network that represent sensors."]
  total_branches : number option;
      [@ocaml.doc "The total number of nodes in a vehicle network that represent branches."]
  total_nodes : number option; [@ocaml.doc "The total number of nodes in a vehicle network."]
}
[@@ocaml.doc "Information about the number of nodes and node types in a vehicle network."]

type nonrec network_file_blob = bytes [@@ocaml.doc ""]

type nonrec network_files_list = network_file_blob list [@@ocaml.doc ""]

type nonrec model_signals_map = (string_ * string_) list [@@ocaml.doc ""]

type nonrec can_dbc_definition = {
  signals_map : model_signals_map option;
      [@ocaml.doc "Pairs every signal specified in your vehicle model with a signal decoder."]
  can_dbc_files : network_files_list;
      [@ocaml.doc
        "A list of DBC files. You can upload only one DBC file for each network interface and \
         specify up to five (inclusive) files in the list. The DBC file can be a maximum size of \
         200 MB."]
  network_interface : interface_id; [@ocaml.doc "Contains information about a network interface."]
}
[@@ocaml.doc "Configurations used to create a decoder manifest."]

type nonrec network_file_definition =
  | CanDbc of can_dbc_definition
      [@ocaml.doc
        "Information, including CAN DBC files, about the configurations used to create a decoder \
         manifest."]
[@@ocaml.doc "Specifications for defining a vehicle network."]

type nonrec network_file_definitions = network_file_definition list [@@ocaml.doc ""]

type nonrec mqtt_topic_arn = string [@@ocaml.doc ""]

type nonrec mqtt_topic_config = {
  execution_role_arn : iam_role_arn;
      [@ocaml.doc
        "The ARN of the role that grants Amazon Web Services IoT FleetWise permission to access \
         and act on messages sent to the MQTT topic."]
  mqtt_topic_arn : mqtt_topic_arn; [@ocaml.doc "The ARN of the MQTT topic."]
}
[@@ocaml.doc
  "The MQTT topic to which the Amazon Web Services IoT FleetWise campaign routes data. For more \
   information, see {{: https://docs.aws.amazon.com/iot/latest/developerguide/protocols.html \
   }Device communication protocols} in the {i Amazon Web Services IoT Core Developer Guide}.\n\n\
  \  Access to certain Amazon Web Services IoT FleetWise features is currently gated. For more \
   information, see {{: \
   https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html }Amazon \
   Web Services Region and feature availability} in the {i Amazon Web Services IoT FleetWise \
   Developer Guide}."]

type nonrec model_manifest_resource = Smaws_Lib.CoreTypes.Resource.t [@@ocaml.doc ""]

type nonrec list_vehicles_response = {
  next_token : next_token option;
      [@ocaml.doc
        "The token to retrieve the next set of results, or [null] if there are no more results."]
  vehicle_summaries : vehicle_summaries option;
      [@ocaml.doc "A list of vehicles and information about them."]
}
[@@ocaml.doc ""]

type nonrec list_response_scope = METADATA_ONLY [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec list_vehicles_request = {
  list_response_scope : list_response_scope option;
      [@ocaml.doc
        "When you set the {!type-list_vehicles_request.list_response_scope} parameter to \
         [METADATA_ONLY], the list response includes: vehicle name, Amazon Resource Name (ARN), \
         creation time, and last modification time."]
  max_results : list_vehicles_max_results option;
      [@ocaml.doc "The maximum number of items to return, between 1 and 100, inclusive."]
  next_token : next_token option;
      [@ocaml.doc
        "A pagination token for the next set of results.\n\n\
        \ If the results of a search are large, only a portion of the results are returned, and a \
         {!type-list_vehicles_request.next_token} pagination token is returned in the response. To \
         retrieve the next set of results, reissue the search request and include the returned \
         token. When all results have been returned, the response does not contain a pagination \
         token value."]
  attribute_values : attribute_values_list option;
      [@ocaml.doc
        "Static information about a vehicle attribute value in string format. You can use this \
         optional parameter in conjunction with {!type-list_vehicles_request.attribute_names} to \
         list the vehicles containing all the {!type-list_vehicles_request.attribute_values} \
         corresponding to the {!type-list_vehicles_request.attribute_names} filter. For example, \
         {!type-list_vehicles_request.attribute_values} could be \"[1.3 L R2, Blue]\" and the \
         corresponding {!type-list_vehicles_request.attribute_names} filter could be \
         \"[Vehicle.Body.Engine.Type, Vehicle.Color]\". In this case, the API will filter vehicles \
         with attribute name [Vehicle.Body.Engine.Type] that contains a value of [1.3 L R2] AND an \
         attribute name [Vehicle.Color] that contains a value of \"[Blue]\". A request must \
         contain unique values for the {!type-list_vehicles_request.attribute_names} filter and \
         the matching number of {!type-list_vehicles_request.attribute_values} filter to return \
         the subset of vehicles that match the attributes filter condition."]
  attribute_names : attribute_names_list option;
      [@ocaml.doc
        "The fully qualified names of the attributes. You can use this optional parameter to list \
         the vehicles containing all the attributes in the request. For example, \
         {!type-list_vehicles_request.attribute_names} could be \"[Vehicle.Body.Engine.Type, \
         Vehicle.Color]\" and the corresponding {!type-list_vehicles_request.attribute_values} \
         could be \"[1.3 L R2, Blue]\" . In this case, the API will filter vehicles with an \
         attribute name [Vehicle.Body.Engine.Type] that contains a value of [1.3 L R2] AND an \
         attribute name [Vehicle.Color] that contains a value of \"[Blue]\". A request must \
         contain unique values for the {!type-list_vehicles_request.attribute_names} filter and \
         the matching number of {!type-list_vehicles_request.attribute_values} filters to return \
         the subset of vehicles that match the attributes filter condition."]
  model_manifest_arn : arn option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of a vehicle model (model manifest). You can use this \
         optional parameter to list only the vehicles created from a certain vehicle model."]
}
[@@ocaml.doc ""]

type nonrec list_vehicles_in_fleet_response = {
  next_token : next_token option;
      [@ocaml.doc
        "The token to retrieve the next set of results, or [null] if there are no more results."]
  vehicles : vehicles option; [@ocaml.doc "A list of vehicles associated with the fleet."]
}
[@@ocaml.doc ""]

type nonrec list_vehicles_in_fleet_request = {
  max_results : max_results option;
      [@ocaml.doc "The maximum number of items to return, between 1 and 100, inclusive."]
  next_token : next_token option;
      [@ocaml.doc
        "A pagination token for the next set of results.\n\n\
        \ If the results of a search are large, only a portion of the results are returned, and a \
         {!type-list_vehicles_in_fleet_request.next_token} pagination token is returned in the \
         response. To retrieve the next set of results, reissue the search request and include the \
         returned token. When all results have been returned, the response does not contain a \
         pagination token value."]
  fleet_id : fleet_id; [@ocaml.doc "The ID of a fleet."]
}
[@@ocaml.doc ""]

type nonrec list_tags_for_resource_response = {
  tags : tag_list option; [@ocaml.doc "The list of tags assigned to the resource."]
}
[@@ocaml.doc ""]

type nonrec list_tags_for_resource_request = {
  resource_ar_n : amazon_resource_name; [@ocaml.doc "The ARN of the resource."]
}
[@@ocaml.doc ""]

type nonrec list_state_templates_response = {
  next_token : next_token option;
      [@ocaml.doc
        "The token to retrieve the next set of results, or [null] if there are no more results."]
  summaries : state_template_summaries option;
      [@ocaml.doc "A list of information about each state template."]
}
[@@ocaml.doc ""]

type nonrec list_state_templates_request = {
  list_response_scope : list_response_scope option;
      [@ocaml.doc
        "When you set the {!type-list_state_templates_request.list_response_scope} parameter to \
         [METADATA_ONLY], the list response includes: state template ID, Amazon Resource Name \
         (ARN), creation time, and last modification time."]
  max_results : max_results option;
      [@ocaml.doc "The maximum number of items to return, between 1 and 100, inclusive."]
  next_token : next_token option;
      [@ocaml.doc
        "The token to retrieve the next set of results, or [null] if there are no more results."]
}
[@@ocaml.doc ""]

type nonrec list_signal_catalogs_response = {
  next_token : next_token option;
      [@ocaml.doc
        "The token to retrieve the next set of results, or [null] if there are no more results."]
  summaries : signal_catalog_summaries option;
      [@ocaml.doc "A list of information about each signal catalog."]
}
[@@ocaml.doc ""]

type nonrec list_signal_catalogs_request = {
  max_results : max_results option;
      [@ocaml.doc "The maximum number of items to return, between 1 and 100, inclusive."]
  next_token : next_token option;
      [@ocaml.doc
        "A pagination token for the next set of results.\n\n\
        \ If the results of a search are large, only a portion of the results are returned, and a \
         {!type-list_signal_catalogs_request.next_token} pagination token is returned in the \
         response. To retrieve the next set of results, reissue the search request and include the \
         returned token. When all results have been returned, the response does not contain a \
         pagination token value."]
}
[@@ocaml.doc ""]

type nonrec list_signal_catalog_nodes_response = {
  next_token : next_token option;
      [@ocaml.doc
        "The token to retrieve the next set of results, or [null] if there are no more results."]
  nodes : nodes option; [@ocaml.doc "A list of information about nodes."]
}
[@@ocaml.doc ""]

type nonrec list_signal_catalog_nodes_request = {
  signal_node_type : signal_node_type option; [@ocaml.doc "The type of node in the signal catalog."]
  max_results : max_results option;
      [@ocaml.doc "The maximum number of items to return, between 1 and 100, inclusive."]
  next_token : next_token option;
      [@ocaml.doc
        "A pagination token for the next set of results.\n\n\
        \ If the results of a search are large, only a portion of the results are returned, and a \
         {!type-list_signal_catalog_nodes_request.next_token} pagination token is returned in the \
         response. To retrieve the next set of results, reissue the search request and include the \
         returned token. When all results have been returned, the response does not contain a \
         pagination token value."]
  name : resource_name; [@ocaml.doc "The name of the signal catalog to list information about."]
}
[@@ocaml.doc ""]

type nonrec list_model_manifests_response = {
  next_token : next_token option;
      [@ocaml.doc
        "The token to retrieve the next set of results, or [null] if there are no more results."]
  summaries : model_manifest_summaries option;
      [@ocaml.doc "A list of information about vehicle models."]
}
[@@ocaml.doc ""]

type nonrec list_model_manifests_request = {
  list_response_scope : list_response_scope option;
      [@ocaml.doc
        "When you set the {!type-list_model_manifests_request.list_response_scope} parameter to \
         [METADATA_ONLY], the list response includes: model manifest name, Amazon Resource Name \
         (ARN), creation time, and last modification time."]
  max_results : max_results option;
      [@ocaml.doc "The maximum number of items to return, between 1 and 100, inclusive."]
  next_token : next_token option;
      [@ocaml.doc
        "A pagination token for the next set of results.\n\n\
        \ If the results of a search are large, only a portion of the results are returned, and a \
         {!type-list_model_manifests_request.next_token} pagination token is returned in the \
         response. To retrieve the next set of results, reissue the search request and include the \
         returned token. When all results have been returned, the response does not contain a \
         pagination token value."]
  signal_catalog_arn : arn option;
      [@ocaml.doc
        "The ARN of a signal catalog. If you specify a signal catalog, only the vehicle models \
         associated with it are returned."]
}
[@@ocaml.doc ""]

type nonrec list_model_manifest_nodes_response = {
  next_token : next_token option;
      [@ocaml.doc
        "The token to retrieve the next set of results, or [null] if there are no more results."]
  nodes : nodes option; [@ocaml.doc "A list of information about nodes."]
}
[@@ocaml.doc ""]

type nonrec list_model_manifest_nodes_request = {
  max_results : max_results option;
      [@ocaml.doc "The maximum number of items to return, between 1 and 100, inclusive."]
  next_token : next_token option;
      [@ocaml.doc
        "A pagination token for the next set of results.\n\n\
        \ If the results of a search are large, only a portion of the results are returned, and a \
         {!type-list_model_manifest_nodes_request.next_token} pagination token is returned in the \
         response. To retrieve the next set of results, reissue the search request and include the \
         returned token. When all results have been returned, the response does not contain a \
         pagination token value."]
  name : resource_name; [@ocaml.doc "The name of the vehicle model to list information about."]
}
[@@ocaml.doc ""]

type nonrec list_fleets_response = {
  next_token : next_token option;
      [@ocaml.doc
        "The token to retrieve the next set of results, or [null] if there are no more results."]
  fleet_summaries : fleet_summaries option; [@ocaml.doc "A list of information for each fleet."]
}
[@@ocaml.doc ""]

type nonrec list_fleets_request = {
  list_response_scope : list_response_scope option;
      [@ocaml.doc
        "When you set the {!type-list_fleets_request.list_response_scope} parameter to \
         [METADATA_ONLY], the list response includes: fleet ID, Amazon Resource Name (ARN), \
         creation time, and last modification time."]
  max_results : max_results option;
      [@ocaml.doc "The maximum number of items to return, between 1 and 100, inclusive."]
  next_token : next_token option;
      [@ocaml.doc
        "A pagination token for the next set of results.\n\n\
        \ If the results of a search are large, only a portion of the results are returned, and a \
         {!type-list_fleets_request.next_token} pagination token is returned in the response. To \
         retrieve the next set of results, reissue the search request and include the returned \
         token. When all results have been returned, the response does not contain a pagination \
         token value."]
}
[@@ocaml.doc ""]

type nonrec list_fleets_for_vehicle_response = {
  next_token : next_token option;
      [@ocaml.doc
        "The token to retrieve the next set of results, or [null] if there are no more results."]
  fleets : fleets option; [@ocaml.doc "A list of fleet IDs that the vehicle is associated with."]
}
[@@ocaml.doc ""]

type nonrec list_fleets_for_vehicle_request = {
  max_results : max_results option;
      [@ocaml.doc "The maximum number of items to return, between 1 and 100, inclusive."]
  next_token : next_token option;
      [@ocaml.doc
        "A pagination token for the next set of results.\n\n\
        \ If the results of a search are large, only a portion of the results are returned, and a \
         {!type-list_fleets_for_vehicle_request.next_token} pagination token is returned in the \
         response. To retrieve the next set of results, reissue the search request and include the \
         returned token. When all results have been returned, the response does not contain a \
         pagination token value."]
  vehicle_name : vehicle_name; [@ocaml.doc "The ID of the vehicle to retrieve information about."]
}
[@@ocaml.doc ""]

type nonrec list_decoder_manifests_response = {
  next_token : next_token option;
      [@ocaml.doc
        "The token to retrieve the next set of results, or [null] if there are no more results."]
  summaries : decoder_manifest_summaries option;
      [@ocaml.doc "A list of information about each decoder manifest."]
}
[@@ocaml.doc ""]

type nonrec list_decoder_manifests_request = {
  list_response_scope : list_response_scope option;
      [@ocaml.doc
        "When you set the {!type-list_decoder_manifests_request.list_response_scope} parameter to \
         [METADATA_ONLY], the list response includes: decoder manifest name, Amazon Resource Name \
         (ARN), creation time, and last modification time."]
  max_results : max_results option;
      [@ocaml.doc "The maximum number of items to return, between 1 and 100, inclusive."]
  next_token : next_token option;
      [@ocaml.doc
        "A pagination token for the next set of results.\n\n\
        \ If the results of a search are large, only a portion of the results are returned, and a \
         {!type-list_decoder_manifests_request.next_token} pagination token is returned in the \
         response. To retrieve the next set of results, reissue the search request and include the \
         returned token. When all results have been returned, the response does not contain a \
         pagination token value."]
  model_manifest_arn : arn option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of a vehicle model (model manifest) associated with the \
         decoder manifest."]
}
[@@ocaml.doc ""]

type nonrec list_decoder_manifest_signals_response = {
  next_token : next_token option;
      [@ocaml.doc
        "The token to retrieve the next set of results, or [null] if there are no more results."]
  signal_decoders : signal_decoders option;
      [@ocaml.doc "Information about a list of signals to decode."]
}
[@@ocaml.doc ""]

type nonrec list_decoder_manifest_signals_request = {
  max_results : max_results option;
      [@ocaml.doc "The maximum number of items to return, between 1 and 100, inclusive."]
  next_token : next_token option;
      [@ocaml.doc
        "A pagination token for the next set of results.\n\n\
        \ If the results of a search are large, only a portion of the results are returned, and a \
         {!type-list_decoder_manifest_signals_request.next_token} pagination token is returned in \
         the response. To retrieve the next set of results, reissue the search request and include \
         the returned token. When all results have been returned, the response does not contain a \
         pagination token value."]
  name : resource_name; [@ocaml.doc "The name of the decoder manifest to list information about."]
}
[@@ocaml.doc ""]

type nonrec list_decoder_manifest_network_interfaces_response = {
  next_token : next_token option;
      [@ocaml.doc
        "The token to retrieve the next set of results, or [null] if there are no more results."]
  network_interfaces : network_interfaces option;
      [@ocaml.doc "A list of information about network interfaces."]
}
[@@ocaml.doc ""]

type nonrec list_decoder_manifest_network_interfaces_request = {
  max_results : max_results option;
      [@ocaml.doc "The maximum number of items to return, between 1 and 100, inclusive."]
  next_token : next_token option;
      [@ocaml.doc
        "A pagination token for the next set of results.\n\n\
        \ If the results of a search are large, only a portion of the results are returned, and a \
         {!type-list_decoder_manifest_network_interfaces_request.next_token} pagination token is \
         returned in the response. To retrieve the next set of results, reissue the search request \
         and include the returned token. When all results have been returned, the response does \
         not contain a pagination token value."]
  name : resource_name; [@ocaml.doc "The name of the decoder manifest to list information about."]
}
[@@ocaml.doc ""]

type nonrec list_campaigns_response = {
  next_token : next_token option;
      [@ocaml.doc
        "The token to retrieve the next set of results, or [null] if there are no more results."]
  campaign_summaries : campaign_summaries option;
      [@ocaml.doc "A summary of information about each campaign."]
}
[@@ocaml.doc ""]

type nonrec list_campaigns_request = {
  list_response_scope : list_response_scope option;
      [@ocaml.doc
        "When you set the {!type-list_campaigns_request.list_response_scope} parameter to \
         [METADATA_ONLY], the list response includes: campaign name, Amazon Resource Name (ARN), \
         creation time, and last modification time."]
  status : status_str option;
      [@ocaml.doc
        "An optional parameter to filter the results by the status of each created campaign in \
         your account. The status can be one of: [CREATING], [WAITING_FOR_APPROVAL], [RUNNING], or \
         [SUSPENDED]."]
  max_results : max_results option;
      [@ocaml.doc "The maximum number of items to return, between 1 and 100, inclusive."]
  next_token : next_token option;
      [@ocaml.doc
        "A pagination token for the next set of results.\n\n\
        \ If the results of a search are large, only a portion of the results are returned, and a \
         {!type-list_campaigns_request.next_token} pagination token is returned in the response. \
         To retrieve the next set of results, reissue the search request and include the returned \
         token. When all results have been returned, the response does not contain a pagination \
         token value."]
}
[@@ocaml.doc ""]

type nonrec get_vehicle_status_response = {
  next_token : next_token option;
      [@ocaml.doc
        "The token to retrieve the next set of results, or [null] if there are no more results."]
  campaigns : vehicle_status_list option;
      [@ocaml.doc "Lists information about the state of the vehicle with deployed campaigns."]
}
[@@ocaml.doc ""]

type nonrec get_vehicle_status_request = {
  vehicle_name : vehicle_name; [@ocaml.doc "The ID of the vehicle to retrieve information about."]
  max_results : max_results option;
      [@ocaml.doc
        "The maximum number of items to return, between 1 and 100, inclusive. This parameter is \
         only supported for resources of type [CAMPAIGN]."]
  next_token : next_token option;
      [@ocaml.doc
        "A pagination token for the next set of results.\n\n\
        \ If the results of a search are large, only a portion of the results are returned, and a \
         {!type-get_vehicle_status_request.next_token} pagination token is returned in the \
         response. To retrieve the next set of results, reissue the search request and include the \
         returned token. When all results have been returned, the response does not contain a \
         pagination token value. This parameter is only supported for resources of type \
         [CAMPAIGN]."]
}
[@@ocaml.doc ""]

type nonrec iam_registration_response = {
  error_message : error_message option;
      [@ocaml.doc "A message associated with a registration error."]
  registration_status : registration_status;
      [@ocaml.doc
        "The status of registering your IAM resource. The status can be one of \
         [REGISTRATION_SUCCESS], [REGISTRATION_PENDING], [REGISTRATION_FAILURE]."]
  role_arn : arn; [@ocaml.doc "The Amazon Resource Name (ARN) of the IAM role to register."]
}
[@@ocaml.doc
  "Information about registering an Identity and Access Management (IAM) resource so Amazon Web \
   Services IoT FleetWise edge agent software can transfer your vehicle data to Amazon Timestream."]

type nonrec get_register_account_status_response = {
  last_modification_time : timestamp;
      [@ocaml.doc
        "The time this registration was last updated, in seconds since epoch (January 1, 1970 at \
         midnight UTC time)."]
  creation_time : timestamp;
      [@ocaml.doc
        "The time the account was registered, in seconds since epoch (January 1, 1970 at midnight \
         UTC time)."]
  iam_registration_response : iam_registration_response;
      [@ocaml.doc "Information about the registered IAM resources or errors, if any."]
  timestream_registration_response : timestream_registration_response option;
      [@ocaml.doc "Information about the registered Amazon Timestream resources or errors, if any."]
  account_status : registration_status;
      [@ocaml.doc
        "The status of registering your account and resources. The status can be one of:\n\n\
        \ \n\
         {ul {- [REGISTRATION_SUCCESS] - The Amazon Web Services resource is successfully \
         registered.} {- [REGISTRATION_PENDING] - Amazon Web Services IoT FleetWise is processing \
         the registration request. This process takes approximately five minutes to complete.} {- \
         [REGISTRATION_FAILURE] - Amazon Web Services IoT FleetWise can't register the AWS \
         resource. Try again later.}}"]
  customer_account_id : customer_account_id;
      [@ocaml.doc "The unique ID of the Amazon Web Services account, provided at account creation."]
}
[@@ocaml.doc ""]

type nonrec get_register_account_status_request = unit [@@ocaml.doc ""]

type nonrec get_logging_options_response = {
  cloud_watch_log_delivery : cloud_watch_log_delivery_options;
      [@ocaml.doc "Returns information about log delivery to Amazon CloudWatch Logs."]
}
[@@ocaml.doc ""]

type nonrec get_logging_options_request = unit [@@ocaml.doc ""]

type nonrec get_encryption_configuration_response = {
  last_modification_time : timestamp option;
      [@ocaml.doc
        "The time when encryption was last updated in seconds since epoch (January 1, 1970 at \
         midnight UTC time)."]
  creation_time : timestamp option;
      [@ocaml.doc
        "The time when encryption was configured in seconds since epoch (January 1, 1970 at \
         midnight UTC time)."]
  error_message : error_message option;
      [@ocaml.doc
        "The error message that describes why encryption settings couldn't be configured, if \
         applicable."]
  encryption_type : encryption_type;
      [@ocaml.doc
        "The type of encryption. Set to [KMS_BASED_ENCRYPTION] to use a KMS key that you own and \
         manage. Set to [FLEETWISE_DEFAULT_ENCRYPTION] to use an Amazon Web Services managed key \
         that is owned by the Amazon Web Services IoT FleetWise service account."]
  encryption_status : encryption_status; [@ocaml.doc "The encryption status."]
  kms_key_id : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The ID of the KMS key that is used for encryption."]
}
[@@ocaml.doc ""]

type nonrec get_encryption_configuration_request = unit [@@ocaml.doc ""]

type nonrec batch_update_vehicle_response = {
  errors : update_vehicle_errors option;
      [@ocaml.doc
        "A list of information about errors returned while updating a batch of vehicles, or, if \
         there aren't any errors, an empty list."]
  vehicles : update_vehicle_response_items option;
      [@ocaml.doc
        "A list of information about the batch of updated vehicles. \n\n\
        \  This list contains only unique IDs for the vehicles that were updated."]
}
[@@ocaml.doc ""]

type nonrec batch_update_vehicle_request = {
  vehicles : update_vehicle_request_items;
      [@ocaml.doc
        "A list of information about the vehicles to update. For more information, see the API \
         data type."]
}
[@@ocaml.doc ""]

type nonrec batch_create_vehicle_response = {
  errors : create_vehicle_errors option;
      [@ocaml.doc
        "A list of information about creation errors, or an empty list if there aren't any errors."]
  vehicles : create_vehicle_responses option;
      [@ocaml.doc
        "A list of information about a batch of created vehicles. For more information, see the \
         API data type."]
}
[@@ocaml.doc ""]

type nonrec batch_create_vehicle_request = {
  vehicles : create_vehicle_request_items;
      [@ocaml.doc
        "A list of information about each vehicle to create. For more information, see the API \
         data type."]
}
[@@ocaml.doc ""]

type nonrec import_signal_catalog_response = {
  arn : arn; [@ocaml.doc "The Amazon Resource Name (ARN) of the imported signal catalog."]
  name : resource_name; [@ocaml.doc "The name of the imported signal catalog."]
}
[@@ocaml.doc ""]

type nonrec formatted_vss =
  | VssJson of Smaws_Lib.Smithy_api.Types.string_ [@ocaml.doc "Provides the VSS in JSON format."]
[@@ocaml.doc
  "{{: https://www.w3.org/auto/wg/wiki/Vehicle_Signal_Specification_(VSS)/Vehicle_Data_Spec \
   }Vehicle Signal Specification (VSS)} is a precise language used to describe and model signals \
   in vehicle networks. The JSON file collects signal specificiations in a VSS format."]

type nonrec import_signal_catalog_request = {
  tags : tag_list option; [@ocaml.doc "Metadata that can be used to manage the signal catalog."]
  vss : formatted_vss option;
      [@ocaml.doc
        "The contents of the Vehicle Signal Specification (VSS) configuration. VSS is a precise \
         language used to describe and model signals in vehicle networks."]
  description : description option; [@ocaml.doc "A brief description of the signal catalog."]
  name : resource_name; [@ocaml.doc "The name of the signal catalog to import."]
}
[@@ocaml.doc ""]

type nonrec import_decoder_manifest_response = {
  arn : arn;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the decoder manifest that was imported."]
  name : resource_name; [@ocaml.doc "The name of the imported decoder manifest."]
}
[@@ocaml.doc ""]

type nonrec import_decoder_manifest_request = {
  network_file_definitions : network_file_definitions;
      [@ocaml.doc "The file to load into an Amazon Web Services account."]
  name : resource_name; [@ocaml.doc "The name of the decoder manifest to import."]
}
[@@ocaml.doc ""]

type nonrec get_vehicle_response = {
  last_modification_time : timestamp option;
      [@ocaml.doc
        "The time the vehicle was last updated in seconds since epoch (January 1, 1970 at midnight \
         UTC time)."]
  creation_time : timestamp option;
      [@ocaml.doc
        "The time the vehicle was created in seconds since epoch (January 1, 1970 at midnight UTC \
         time)."]
  state_templates : state_template_associations option;
      [@ocaml.doc "State templates associated with the vehicle."]
  attributes : attributes_map option;
      [@ocaml.doc
        "Static information about a vehicle in a key-value pair. For example:\n\n\
        \  [\"engineType\"] : [\"1.3 L R2\"]"]
  decoder_manifest_arn : arn option;
      [@ocaml.doc "The ARN of a decoder manifest associated with the vehicle."]
  model_manifest_arn : arn option;
      [@ocaml.doc "The ARN of a vehicle model (model manifest) associated with the vehicle."]
  arn : arn option;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the vehicle to retrieve information about."]
  vehicle_name : vehicle_name option; [@ocaml.doc "The ID of the vehicle."]
}
[@@ocaml.doc ""]

type nonrec get_vehicle_request = {
  vehicle_name : vehicle_name; [@ocaml.doc "The ID of the vehicle to retrieve information about."]
}
[@@ocaml.doc ""]

type nonrec get_state_template_response = {
  id : resource_unique_id option; [@ocaml.doc "The unique ID of the state template."]
  last_modification_time : timestamp option;
      [@ocaml.doc
        "The time the state template was last updated in seconds since epoch (January 1, 1970 at \
         midnight UTC time)."]
  creation_time : timestamp option;
      [@ocaml.doc
        "The time the state template was created in seconds since epoch (January 1, 1970 at \
         midnight UTC time)."]
  metadata_extra_dimensions : state_template_metadata_extra_dimension_node_path_list option;
      [@ocaml.doc
        "A list of vehicle attributes to associate with user properties of the messages published \
         on the state template's MQTT topic.\n\n\
        \ Default: An empty array"]
  data_extra_dimensions : state_template_data_extra_dimension_node_path_list option;
      [@ocaml.doc
        "A list of vehicle attributes associated with the payload published on the state \
         template's MQTT topic. \n\n\
        \ Default: An empty array"]
  state_template_properties : state_template_properties option;
      [@ocaml.doc
        "A list of signals from which data is collected. The state template properties contain the \
         fully qualified names of the signals."]
  signal_catalog_arn : arn option;
      [@ocaml.doc "The ARN of the signal catalog associated with the state template."]
  description : description option; [@ocaml.doc "A brief description of the state template."]
  arn : arn option; [@ocaml.doc "The Amazon Resource Name (ARN) of the state template."]
  name : resource_name option; [@ocaml.doc "The name of the state template."]
}
[@@ocaml.doc ""]

type nonrec get_state_template_request = {
  identifier : resource_identifier; [@ocaml.doc "The unique ID of the state template."]
}
[@@ocaml.doc ""]

type nonrec get_signal_catalog_response = {
  last_modification_time : timestamp; [@ocaml.doc "The last time the signal catalog was modified."]
  creation_time : timestamp;
      [@ocaml.doc
        "The time the signal catalog was created in seconds since epoch (January 1, 1970 at \
         midnight UTC time)."]
  node_counts : node_counts option;
      [@ocaml.doc "The total number of network nodes specified in a signal catalog."]
  description : description option; [@ocaml.doc "A brief description of the signal catalog."]
  arn : arn; [@ocaml.doc "The Amazon Resource Name (ARN) of the signal catalog."]
  name : resource_name; [@ocaml.doc "The name of the signal catalog."]
}
[@@ocaml.doc ""]

type nonrec get_signal_catalog_request = {
  name : resource_name; [@ocaml.doc "The name of the signal catalog to retrieve information about."]
}
[@@ocaml.doc ""]

type nonrec get_model_manifest_response = {
  last_modification_time : timestamp; [@ocaml.doc "The last time the vehicle model was modified."]
  creation_time : timestamp;
      [@ocaml.doc
        "The time the vehicle model was created, in seconds since epoch (January 1, 1970 at \
         midnight UTC time)."]
  status : manifest_status option;
      [@ocaml.doc
        "The state of the vehicle model. If the status is [ACTIVE], the vehicle model can't be \
         edited. You can edit the vehicle model if the status is marked [DRAFT]."]
  signal_catalog_arn : arn option;
      [@ocaml.doc "The ARN of the signal catalog associated with the vehicle model."]
  description : description option; [@ocaml.doc "A brief description of the vehicle model."]
  arn : arn; [@ocaml.doc "The Amazon Resource Name (ARN) of the vehicle model."]
  name : resource_name; [@ocaml.doc "The name of the vehicle model."]
}
[@@ocaml.doc ""]

type nonrec get_model_manifest_request = {
  name : resource_name; [@ocaml.doc "The name of the vehicle model to retrieve information about."]
}
[@@ocaml.doc ""]

type nonrec get_fleet_response = {
  last_modification_time : timestamp;
      [@ocaml.doc
        "The time the fleet was last updated, in seconds since epoch (January 1, 1970 at midnight \
         UTC time)."]
  creation_time : timestamp;
      [@ocaml.doc
        "The time the fleet was created in seconds since epoch (January 1, 1970 at midnight UTC \
         time)."]
  signal_catalog_arn : arn; [@ocaml.doc "The ARN of a signal catalog associated with the fleet."]
  description : description option; [@ocaml.doc "A brief description of the fleet."]
  arn : arn; [@ocaml.doc "The Amazon Resource Name (ARN) of the fleet."]
  id : fleet_id; [@ocaml.doc "The ID of the fleet."]
}
[@@ocaml.doc ""]

type nonrec get_fleet_request = {
  fleet_id : fleet_id; [@ocaml.doc "The ID of the fleet to retrieve information about."]
}
[@@ocaml.doc ""]

type nonrec get_decoder_manifest_response = {
  message : message option;
      [@ocaml.doc
        "The detailed message for the decoder manifest. When a decoder manifest is in an [INVALID] \
         status, the message contains detailed reason and help information."]
  last_modification_time : timestamp;
      [@ocaml.doc
        "The time the decoder manifest was last updated in seconds since epoch (January 1, 1970 at \
         midnight UTC time)."]
  creation_time : timestamp;
      [@ocaml.doc
        "The time the decoder manifest was created in seconds since epoch (January 1, 1970 at \
         midnight UTC time)."]
  status : manifest_status option;
      [@ocaml.doc
        "The state of the decoder manifest. If the status is [ACTIVE], the decoder manifest can't \
         be edited. If the status is marked [DRAFT], you can edit the decoder manifest."]
  model_manifest_arn : arn option;
      [@ocaml.doc
        "The ARN of a vehicle model (model manifest) associated with the decoder manifest."]
  description : description option; [@ocaml.doc "A brief description of the decoder manifest."]
  arn : arn; [@ocaml.doc "The Amazon Resource Name (ARN) of the decoder manifest."]
  name : string_; [@ocaml.doc "The name of the decoder manifest."]
}
[@@ocaml.doc ""]

type nonrec get_decoder_manifest_request = {
  name : resource_name;
      [@ocaml.doc "The name of the decoder manifest to retrieve information about."]
}
[@@ocaml.doc ""]

type nonrec diagnostics_mode = SEND_ACTIVE_DTCS [@ocaml.doc ""] | OFF [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec compression = SNAPPY [@ocaml.doc ""] | OFF [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec condition_based_collection_scheme = {
  condition_language_version : language_version option;
      [@ocaml.doc "Specifies the version of the conditional expression language."]
  trigger_mode : trigger_mode option;
      [@ocaml.doc
        "Whether to collect data for all triggering events ([ALWAYS]). Specify ([RISING_EDGE]), or \
         specify only when the condition first evaluates to false. For example, triggering on \
         \"AirbagDeployed\"; Users aren't interested on triggering when the airbag is already \
         exploded; they only care about the change from not deployed => deployed."]
  minimum_trigger_interval_ms : uint32 option;
      [@ocaml.doc
        "The minimum duration of time between two triggering events to collect data, in \
         milliseconds.\n\n\
        \  If a signal changes often, you might want to collect data at a slower rate."]
  expression : event_expression;
      [@ocaml.doc
        "The logical expression used to recognize what data to collect. For example, \
         [$variable.`Vehicle.OutsideAirTemperature` >= 105.0]."]
}
[@@ocaml.doc
  "Information about a collection scheme that uses a simple logical expression to recognize what \
   data to collect."]

type nonrec collection_scheme =
  | ConditionBasedCollectionScheme of condition_based_collection_scheme
      [@ocaml.doc
        "Information about a collection scheme that uses a simple logical expression to recognize \
         what data to collect."]
  | TimeBasedCollectionScheme of time_based_collection_scheme
      [@ocaml.doc
        "Information about a collection scheme that uses a time period to decide how often to \
         collect data."]
[@@ocaml.doc "Specifies what data to collect and how often or when to collect it."]

type nonrec data_destination_config =
  | MqttTopicConfig of mqtt_topic_config
      [@ocaml.doc
        "The MQTT topic to which the Amazon Web Services IoT FleetWise campaign routes data.\n\n\
        \  Access to certain Amazon Web Services IoT FleetWise features is currently gated. For \
         more information, see {{: \
         https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html \
         }Amazon Web Services Region and feature availability} in the {i Amazon Web Services IoT \
         FleetWise Developer Guide}."]
  | TimestreamConfig of timestream_config
      [@ocaml.doc "The Amazon Timestream table where the campaign sends data."]
  | S3Config of s3_config
      [@ocaml.doc
        "The Amazon S3 bucket where the Amazon Web Services IoT FleetWise campaign sends data."]
[@@ocaml.doc
  "The destination where the campaign sends data. You can send data to an MQTT topic, or store it \
   in Amazon S3 or Amazon Timestream."]

type nonrec data_destination_configs = data_destination_config list [@@ocaml.doc ""]

type nonrec data_partition_storage_options = {
  minimum_time_to_live : storage_minimum_time_to_live;
      [@ocaml.doc
        "The amount of time that data in this partition will be kept on disk.\n\n\
        \ \n\
         {ul {- After the designated amount of time passes, the data can be removed, but it's not \
         guaranteed to be removed.} {- Before the time expires, data in this partition can still \
         be deleted if the partition reaches its configured maximum size.} {- Newer data will \
         overwrite older data when the partition reaches the maximum size.}}"]
  storage_location : storage_location;
      [@ocaml.doc "The folder name for the data partition under the campaign storage folder."]
  maximum_size : storage_maximum_size;
      [@ocaml.doc
        "The maximum storage size of the data stored in the data partition.\n\n\
        \  Newer data overwrites older data when the partition reaches the maximum size."]
}
[@@ocaml.doc "Size, time, and location options for the data partition."]

type nonrec data_partition_upload_options = {
  condition_language_version : language_version option;
      [@ocaml.doc
        "The version of the condition language. Defaults to the most recent condition language \
         version."]
  expression : event_expression;
      [@ocaml.doc
        "The logical expression used to recognize what data to collect. For example, \
         [$variable.`Vehicle.OutsideAirTemperature` >= 105.0]."]
}
[@@ocaml.doc
  "The upload options for the data partition. If upload options are specified, you must also \
   specify storage options. See {{: \
   https://docs.aws.amazon.com/iot-fleetwise/latest/APIReference/API_DataPartitionStorageOptions.html \
   }DataPartitionStorageOptions}.\n\n\
  \  Access to certain Amazon Web Services IoT FleetWise features is currently gated. For more \
   information, see {{: \
   https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html }Amazon \
   Web Services Region and feature availability} in the {i Amazon Web Services IoT FleetWise \
   Developer Guide}."]

type nonrec data_partition = {
  upload_options : data_partition_upload_options option;
      [@ocaml.doc "The upload options for the data partition."]
  storage_options : data_partition_storage_options;
      [@ocaml.doc "The storage options for a data partition."]
  id : data_partition_id;
      [@ocaml.doc
        "The ID of the data partition. The data partition ID must be unique within a campaign. You \
         can establish a data partition as the default partition for a campaign by using [default] \
         as the ID."]
}
[@@ocaml.doc
  "The configuration for signal data storage and upload options. You can only specify these \
   options when the campaign's spooling mode is [TO_DISK].\n\n\
  \  Access to certain Amazon Web Services IoT FleetWise features is currently gated. For more \
   information, see {{: \
   https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html }Amazon \
   Web Services Region and feature availability} in the {i Amazon Web Services IoT FleetWise \
   Developer Guide}."]

type nonrec data_partitions = data_partition list [@@ocaml.doc ""]

type nonrec get_campaign_response = {
  signals_to_fetch : signal_fetch_information_list option;
      [@ocaml.doc "Information about a list of signals to fetch data from."]
  data_partitions : data_partitions option;
      [@ocaml.doc "The data partitions associated with the signals collected from the vehicle."]
  data_destination_configs : data_destination_configs option;
      [@ocaml.doc
        "The destination where the campaign sends data. You can send data to an MQTT topic, or \
         store it in Amazon S3 or Amazon Timestream.\n\n\
        \ MQTT is the publish/subscribe messaging protocol used by Amazon Web Services IoT to \
         communicate with your devices.\n\n\
        \ Amazon S3 optimizes the cost of data storage and provides additional mechanisms to use \
         vehicle data, such as data lakes, centralized data storage, data processing pipelines, \
         and analytics. \n\n\
        \ You can use Amazon Timestream to access and analyze time series data, and Timestream to \
         query vehicle data so that you can identify trends and patterns."]
  last_modification_time : timestamp option; [@ocaml.doc "The last time the campaign was modified."]
  creation_time : timestamp option;
      [@ocaml.doc
        "The time the campaign was created in seconds since epoch (January 1, 1970 at midnight UTC \
         time)."]
  data_extra_dimensions : data_extra_dimension_node_path_list option;
      [@ocaml.doc "A list of vehicle attributes associated with the campaign."]
  collection_scheme : collection_scheme option;
      [@ocaml.doc "Information about the data collection scheme associated with the campaign."]
  signals_to_collect : signal_information_list option;
      [@ocaml.doc "Information about a list of signals to collect data on."]
  priority : priority option;
      [@ocaml.doc
        "A number indicating the priority of one campaign over another campaign for a certain \
         vehicle or fleet. A campaign with the lowest value is deployed to vehicles before any \
         other campaigns."]
  compression : compression option;
      [@ocaml.doc
        "Whether to compress signals before transmitting data to Amazon Web Services IoT \
         FleetWise. If [OFF] is specified, the signals aren't compressed. If it's not specified, \
         [SNAPPY] is used."]
  spooling_mode : spooling_mode option;
      [@ocaml.doc
        "Whether to store collected data after a vehicle lost a connection with the cloud. After a \
         connection is re-established, the data is automatically forwarded to Amazon Web Services \
         IoT FleetWise."]
  diagnostics_mode : diagnostics_mode option;
      [@ocaml.doc
        "Option for a vehicle to send diagnostic trouble codes to Amazon Web Services IoT \
         FleetWise."]
  post_trigger_collection_duration : uint32 option;
      [@ocaml.doc
        "How long (in seconds) to collect raw data after a triggering event initiates the \
         collection."]
  expiry_time : timestamp option;
      [@ocaml.doc
        "The time the campaign expires, in seconds since epoch (January 1, 1970 at midnight UTC \
         time). Vehicle data won't be collected after the campaign expires."]
  start_time : timestamp option;
      [@ocaml.doc "The time, in milliseconds, to deliver a campaign after it was approved."]
  status : campaign_status option;
      [@ocaml.doc
        "The state of the campaign. The status can be one of: [CREATING], [WAITING_FOR_APPROVAL], \
         [RUNNING], and [SUSPENDED]."]
  target_arn : arn option;
      [@ocaml.doc "The ARN of the vehicle or the fleet targeted by the campaign."]
  signal_catalog_arn : arn option; [@ocaml.doc "The ARN of a signal catalog."]
  description : description option; [@ocaml.doc "The description of the campaign."]
  arn : campaign_arn option; [@ocaml.doc "The Amazon Resource Name (ARN) of the campaign."]
  name : campaign_name option; [@ocaml.doc "The name of the campaign."]
}
[@@ocaml.doc ""]

type nonrec get_campaign_request = {
  name : campaign_name; [@ocaml.doc "The name of the campaign to retrieve information about."]
}
[@@ocaml.doc ""]

type nonrec fleet_resource = Smaws_Lib.CoreTypes.Resource.t [@@ocaml.doc ""]

type nonrec fleet_association_resource = Smaws_Lib.CoreTypes.Resource.t [@@ocaml.doc ""]

type nonrec disassociate_vehicle_fleet_response = unit [@@ocaml.doc ""]

type nonrec disassociate_vehicle_fleet_request = {
  fleet_id : fleet_id; [@ocaml.doc "The unique ID of a fleet."]
  vehicle_name : vehicle_name;
      [@ocaml.doc "The unique ID of the vehicle to disassociate from the fleet."]
}
[@@ocaml.doc ""]

type nonrec delete_vehicle_response = {
  arn : arn; [@ocaml.doc "The Amazon Resource Name (ARN) of the deleted vehicle."]
  vehicle_name : vehicle_name; [@ocaml.doc "The ID of the deleted vehicle."]
}
[@@ocaml.doc ""]

type nonrec delete_vehicle_request = {
  vehicle_name : vehicle_name; [@ocaml.doc "The ID of the vehicle to delete."]
}
[@@ocaml.doc ""]

type nonrec delete_state_template_response = {
  id : resource_unique_id option; [@ocaml.doc "The unique ID of the state template."]
  arn : arn option; [@ocaml.doc "The Amazon Resource Name (ARN) of the state template."]
  name : resource_name option; [@ocaml.doc "The name of the state template."]
}
[@@ocaml.doc ""]

type nonrec delete_state_template_request = {
  identifier : resource_identifier; [@ocaml.doc "The unique ID of the state template."]
}
[@@ocaml.doc ""]

type nonrec delete_signal_catalog_response = {
  arn : arn; [@ocaml.doc "The Amazon Resource Name (ARN) of the deleted signal catalog."]
  name : resource_name; [@ocaml.doc "The name of the deleted signal catalog."]
}
[@@ocaml.doc ""]

type nonrec delete_signal_catalog_request = {
  name : resource_name; [@ocaml.doc "The name of the signal catalog to delete."]
}
[@@ocaml.doc ""]

type nonrec delete_model_manifest_response = {
  arn : arn; [@ocaml.doc "The Amazon Resource Name (ARN) of the deleted model manifest."]
  name : resource_name; [@ocaml.doc "The name of the deleted model manifest."]
}
[@@ocaml.doc ""]

type nonrec delete_model_manifest_request = {
  name : resource_name; [@ocaml.doc "The name of the model manifest to delete."]
}
[@@ocaml.doc ""]

type nonrec delete_fleet_response = {
  arn : arn option; [@ocaml.doc "The Amazon Resource Name (ARN) of the deleted fleet."]
  id : fleet_id option; [@ocaml.doc "The ID of the deleted fleet."]
}
[@@ocaml.doc ""]

type nonrec delete_fleet_request = {
  fleet_id : fleet_id; [@ocaml.doc "The ID of the fleet to delete."]
}
[@@ocaml.doc ""]

type nonrec delete_decoder_manifest_response = {
  arn : arn; [@ocaml.doc "The Amazon Resource Name (ARN) of the deleted decoder manifest."]
  name : resource_name; [@ocaml.doc "The name of the deleted decoder manifest."]
}
[@@ocaml.doc ""]

type nonrec delete_decoder_manifest_request = {
  name : resource_name; [@ocaml.doc "The name of the decoder manifest to delete."]
}
[@@ocaml.doc ""]

type nonrec delete_campaign_response = {
  arn : campaign_arn option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the deleted campaign.\n\n\
        \  The ARN isn\226\128\153t returned if a campaign doesn\226\128\153t exist."]
  name : campaign_name option; [@ocaml.doc "The name of the deleted campaign."]
}
[@@ocaml.doc ""]

type nonrec delete_campaign_request = {
  name : campaign_name; [@ocaml.doc "The name of the campaign to delete."]
}
[@@ocaml.doc ""]

type nonrec decoder_manifest_resource = Smaws_Lib.CoreTypes.Resource.t [@@ocaml.doc ""]

type nonrec create_vehicle_response = {
  thing_arn : arn option;
      [@ocaml.doc "The ARN of a created or validated Amazon Web Services IoT thing."]
  arn : arn option; [@ocaml.doc "The ARN of the created vehicle."]
  vehicle_name : vehicle_name option; [@ocaml.doc "The unique ID of the created vehicle."]
}
[@@ocaml.doc ""]

type nonrec create_vehicle_request = {
  state_templates : state_template_associations option;
      [@ocaml.doc
        "Associate state templates with the vehicle. You can monitor the last known state of the \
         vehicle in near real time."]
  tags : tag_list option; [@ocaml.doc "Metadata that can be used to manage the vehicle."]
  association_behavior : vehicle_association_behavior option;
      [@ocaml.doc
        "An option to create a new Amazon Web Services IoT thing when creating a vehicle, or to \
         validate an existing Amazon Web Services IoT thing as a vehicle. \n\n\
        \ Default:"]
  attributes : attributes_map option;
      [@ocaml.doc
        "Static information about a vehicle in a key-value pair. For example: [\"engineType\"] : \
         [\"1.3 L R2\"] \n\n\
        \ To use attributes with Campaigns or State Templates, you must include them using the \
         request parameters [dataExtraDimensions] and/or [metadataExtraDimensions] (for state \
         templates only) when creating your campaign/state template."]
  decoder_manifest_arn : arn; [@ocaml.doc "The ARN of a decoder manifest."]
  model_manifest_arn : arn; [@ocaml.doc "The Amazon Resource Name ARN of a vehicle model."]
  vehicle_name : vehicle_name; [@ocaml.doc "The unique ID of the vehicle to create."]
}
[@@ocaml.doc ""]

type nonrec create_state_template_response = {
  id : resource_unique_id option; [@ocaml.doc "The unique ID of the state template."]
  arn : arn option; [@ocaml.doc "The Amazon Resource Name (ARN) of the state template."]
  name : resource_name option; [@ocaml.doc "The name of the state template."]
}
[@@ocaml.doc ""]

type nonrec create_state_template_request = {
  tags : tag_list option; [@ocaml.doc "Metadata that can be used to manage the state template."]
  metadata_extra_dimensions : state_template_metadata_extra_dimension_node_path_list option;
      [@ocaml.doc
        "A list of vehicle attributes to associate with user properties of the messages published \
         on the state template's MQTT topic. (See {{: \
         https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/process-visualize-data.html#process-last-known-state-vehicle-data \
         } Processing last known state vehicle data using MQTT messaging}). For example, if you \
         add [Vehicle.Attributes.Make] and [Vehicle.Attributes.Model] attributes, Amazon Web \
         Services IoT FleetWise will include these attributes as User Properties with the MQTT \
         message.\n\n\
        \ Default: An empty array"]
  data_extra_dimensions : state_template_data_extra_dimension_node_path_list option;
      [@ocaml.doc
        "A list of vehicle attributes to associate with the payload published on the state \
         template's MQTT topic. (See {{: \
         https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/process-visualize-data.html#process-last-known-state-vehicle-data \
         } Processing last known state vehicle data using MQTT messaging}). For example, if you \
         add [Vehicle.Attributes.Make] and [Vehicle.Attributes.Model] attributes, Amazon Web \
         Services IoT FleetWise will enrich the protobuf encoded payload with those attributes in \
         the [extraDimensions] field."]
  state_template_properties : state_template_properties;
      [@ocaml.doc
        "A list of signals from which data is collected. The state template properties contain the \
         fully qualified names of the signals."]
  signal_catalog_arn : arn;
      [@ocaml.doc "The ARN of the signal catalog associated with the state template."]
  description : description option; [@ocaml.doc "A brief description of the state template."]
  name : resource_name; [@ocaml.doc "The name of the state template."]
}
[@@ocaml.doc ""]

type nonrec create_signal_catalog_response = {
  arn : arn; [@ocaml.doc "The ARN of the created signal catalog."]
  name : resource_name; [@ocaml.doc "The name of the created signal catalog."]
}
[@@ocaml.doc ""]

type nonrec create_signal_catalog_request = {
  tags : tag_list option; [@ocaml.doc "Metadata that can be used to manage the signal catalog."]
  nodes : nodes option;
      [@ocaml.doc
        "A list of information about nodes, which are a general abstraction of signals. For more \
         information, see the API data type."]
  description : description option; [@ocaml.doc "A brief description of the signal catalog."]
  name : resource_name; [@ocaml.doc "The name of the signal catalog to create."]
}
[@@ocaml.doc ""]

type nonrec create_model_manifest_response = {
  arn : arn; [@ocaml.doc "The ARN of the created vehicle model."]
  name : resource_name; [@ocaml.doc "The name of the created vehicle model."]
}
[@@ocaml.doc ""]

type nonrec create_model_manifest_request = {
  tags : tag_list option; [@ocaml.doc "Metadata that can be used to manage the vehicle model."]
  signal_catalog_arn : arn; [@ocaml.doc "The Amazon Resource Name (ARN) of a signal catalog."]
  nodes : list_of_strings;
      [@ocaml.doc "A list of nodes, which are a general abstraction of signals."]
  description : description option; [@ocaml.doc "A brief description of the vehicle model."]
  name : resource_name; [@ocaml.doc "The name of the vehicle model to create."]
}
[@@ocaml.doc ""]

type nonrec create_fleet_response = {
  arn : arn; [@ocaml.doc "The ARN of the created fleet."]
  id : fleet_id; [@ocaml.doc "The ID of the created fleet."]
}
[@@ocaml.doc ""]

type nonrec create_fleet_request = {
  tags : tag_list option; [@ocaml.doc "Metadata that can be used to manage the fleet."]
  signal_catalog_arn : arn; [@ocaml.doc "The Amazon Resource Name (ARN) of a signal catalog."]
  description : description option; [@ocaml.doc "A brief description of the fleet to create."]
  fleet_id : fleet_id; [@ocaml.doc "The unique ID of the fleet to create."]
}
[@@ocaml.doc ""]

type nonrec create_decoder_manifest_response = {
  arn : arn; [@ocaml.doc "The ARN of the created decoder manifest."]
  name : resource_name; [@ocaml.doc "The name of the created decoder manifest."]
}
[@@ocaml.doc ""]

type nonrec create_decoder_manifest_request = {
  tags : tag_list option; [@ocaml.doc "Metadata that can be used to manage the decoder manifest."]
  default_for_unmapped_signals : default_for_unmapped_signals_type option;
      [@ocaml.doc
        "Use default decoders for all unmapped signals in the model. You don't need to provide any \
         detailed decoding information.\n\n\
        \  Access to certain Amazon Web Services IoT FleetWise features is currently gated. For \
         more information, see {{: \
         https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html \
         }Amazon Web Services Region and feature availability} in the {i Amazon Web Services IoT \
         FleetWise Developer Guide}."]
  network_interfaces : network_interfaces option;
      [@ocaml.doc "A list of information about available network interfaces."]
  signal_decoders : signal_decoders option;
      [@ocaml.doc "A list of information about signal decoders."]
  model_manifest_arn : arn;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the vehicle model (model manifest)."]
  description : description option; [@ocaml.doc "A brief description of the decoder manifest."]
  name : resource_name; [@ocaml.doc "The unique name of the decoder manifest to create."]
}
[@@ocaml.doc ""]

type nonrec create_campaign_response = {
  arn : campaign_arn option; [@ocaml.doc "The ARN of the created campaign."]
  name : campaign_name option; [@ocaml.doc "The name of the created campaign."]
}
[@@ocaml.doc ""]

type nonrec create_campaign_request = {
  signals_to_fetch : signal_fetch_information_list option;
      [@ocaml.doc "A list of information about signals to fetch."]
  data_partitions : data_partitions option;
      [@ocaml.doc "The data partitions associated with the signals collected from the vehicle."]
  data_destination_configs : data_destination_configs option;
      [@ocaml.doc
        "The destination where the campaign sends data. You can send data to an MQTT topic, or \
         store it in Amazon S3 or Amazon Timestream.\n\n\
        \ MQTT is the publish/subscribe messaging protocol used by Amazon Web Services IoT to \
         communicate with your devices.\n\n\
        \ Amazon S3 optimizes the cost of data storage and provides additional mechanisms to use \
         vehicle data, such as data lakes, centralized data storage, data processing pipelines, \
         and analytics. Amazon Web Services IoT FleetWise supports at-least-once file delivery to \
         S3. Your vehicle data is stored on multiple Amazon Web Services IoT FleetWise servers for \
         redundancy and high availability.\n\n\
        \ You can use Amazon Timestream to access and analyze time series data, and Timestream to \
         query vehicle data so that you can identify trends and patterns."]
  tags : tag_list option; [@ocaml.doc "Metadata that can be used to manage the campaign."]
  data_extra_dimensions : data_extra_dimension_node_path_list option;
      [@ocaml.doc
        "A list of vehicle attributes to associate with a campaign. \n\n\
        \ Enrich the data with specified vehicle attributes. For example, add [make] and [model] \
         to the campaign, and Amazon Web Services IoT FleetWise will associate the data with those \
         attributes as dimensions in Amazon Timestream. You can then query the data against [make] \
         and [model].\n\n\
        \ Default: An empty array"]
  collection_scheme : collection_scheme;
      [@ocaml.doc
        "The data collection scheme associated with the campaign. You can specify a scheme that \
         collects data based on time or an event."]
  signals_to_collect : signal_information_list option;
      [@ocaml.doc
        "A list of information about signals to collect. \n\n\
        \  If you upload a signal as a condition in a data partition for a campaign, then those \
         same signals must be included in {!type-create_campaign_request.signals_to_collect}."]
  priority : priority option;
      [@ocaml.doc
        "A number indicating the priority of one campaign over another campaign for a certain \
         vehicle or fleet. A campaign with the lowest value is deployed to vehicles before any \
         other campaigns. If it's not specified, [0] is used. \n\n\
        \ Default: [0]"]
  compression : compression option;
      [@ocaml.doc
        "Determines whether to compress signals before transmitting data to Amazon Web Services \
         IoT FleetWise. If you don't want to compress the signals, use [OFF]. If it's not \
         specified, [SNAPPY] is used. \n\n\
        \ Default: [SNAPPY]"]
  spooling_mode : spooling_mode option;
      [@ocaml.doc
        "Determines whether to store collected data after a vehicle lost a connection with the \
         cloud. After a connection is re-established, the data is automatically forwarded to \
         Amazon Web Services IoT FleetWise. If you want to store collected data when a vehicle \
         loses connection with the cloud, use [TO_DISK]. If it's not specified, [OFF] is used.\n\n\
        \ Default: [OFF]"]
  diagnostics_mode : diagnostics_mode option;
      [@ocaml.doc
        "Option for a vehicle to send diagnostic trouble codes to Amazon Web Services IoT \
         FleetWise. If you want to send diagnostic trouble codes, use [SEND_ACTIVE_DTCS]. If it's \
         not specified, [OFF] is used.\n\n\
        \ Default: [OFF]"]
  post_trigger_collection_duration : uint32 option;
      [@ocaml.doc
        "How long (in milliseconds) to collect raw data after a triggering event initiates the \
         collection. If it's not specified, [0] is used.\n\n\
        \ Default: [0]"]
  expiry_time : timestamp option;
      [@ocaml.doc
        "The time the campaign expires, in seconds since epoch (January 1, 1970 at midnight UTC \
         time). Vehicle data isn't collected after the campaign expires. \n\n\
        \ Default: 253402214400 (December 31, 9999, 00:00:00 UTC)"]
  start_time : timestamp option;
      [@ocaml.doc
        "The time, in milliseconds, to deliver a campaign after it was approved. If it's not \
         specified, [0] is used.\n\n\
        \ Default: [0]"]
  target_arn : arn; [@ocaml.doc "The ARN of the vehicle or fleet to deploy a campaign to."]
  signal_catalog_arn : arn;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the signal catalog to associate with the campaign."]
  description : description option;
      [@ocaml.doc "An optional description of the campaign to help identify its purpose."]
  name : campaign_name; [@ocaml.doc "The name of the campaign to create."]
}
[@@ocaml.doc ""]

type nonrec campaign_resource = Smaws_Lib.CoreTypes.Resource.t [@@ocaml.doc ""]

type nonrec associate_vehicle_fleet_response = unit [@@ocaml.doc ""]

type nonrec associate_vehicle_fleet_request = {
  fleet_id : fleet_id; [@ocaml.doc "The ID of a fleet."]
  vehicle_name : vehicle_name;
      [@ocaml.doc "The unique ID of the vehicle to associate with the fleet."]
}
[@@ocaml.doc ""]
