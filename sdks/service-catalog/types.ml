type nonrec verbose = bool [@@ocaml.doc ""]

type nonrec user_arn_session = string [@@ocaml.doc ""]

type nonrec user_arn = string [@@ocaml.doc ""]

type nonrec use_previous_value = bool [@@ocaml.doc ""]

type nonrec instruction_type = string [@@ocaml.doc ""]

type nonrec instruction_value = string [@@ocaml.doc ""]

type nonrec usage_instruction = {
  value : instruction_value option; [@ocaml.doc "The usage instruction value for this type."]
  type_ : instruction_type option; [@ocaml.doc "The usage instruction type for the value."]
}
[@@ocaml.doc "Additional information provided by the administrator."]

type nonrec usage_instructions = usage_instruction list [@@ocaml.doc ""]

type nonrec updated_time = Smaws_Lib.CoreTypes.Timestamp.t [@@ocaml.doc ""]

type nonrec tag_option_key = string [@@ocaml.doc ""]

type nonrec tag_option_value = string [@@ocaml.doc ""]

type nonrec tag_option_active = bool [@@ocaml.doc ""]

type nonrec tag_option_id = string [@@ocaml.doc ""]

type nonrec owner = string [@@ocaml.doc ""]

type nonrec tag_option_detail = {
  owner : owner option;
      [@ocaml.doc
        "The Amazon Web Services account Id of the owner account that created the TagOption."]
  id : tag_option_id option; [@ocaml.doc "The TagOption identifier."]
  active : tag_option_active option; [@ocaml.doc "The TagOption active state."]
  value : tag_option_value option; [@ocaml.doc "The TagOption value."]
  key : tag_option_key option; [@ocaml.doc "The TagOption key."]
}
[@@ocaml.doc "Information about a TagOption."]

type nonrec update_tag_option_output = {
  tag_option_detail : tag_option_detail option; [@ocaml.doc "Information about the TagOption."]
}
[@@ocaml.doc ""]

type nonrec update_tag_option_input = {
  active : tag_option_active option; [@ocaml.doc "The updated active state."]
  value : tag_option_value option; [@ocaml.doc "The updated value."]
  id : tag_option_id; [@ocaml.doc "The TagOption identifier."]
}
[@@ocaml.doc ""]

type nonrec error_message = string [@@ocaml.doc ""]

type nonrec tag_option_not_migrated_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "An operation requiring TagOptions failed because the TagOptions migration process has not been \
   performed for this account. Use the Amazon Web Services Management Console to perform the \
   migration process before retrying the operation."]

type nonrec resource_not_found_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc "The specified resource was not found."]

type nonrec invalid_parameters_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc "One or more parameters provided to the operation are not valid."]

type nonrec duplicate_resource_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc "The specified resource is a duplicate."]

type nonrec id = string [@@ocaml.doc ""]

type nonrec service_action_name = string [@@ocaml.doc ""]

type nonrec service_action_description = string [@@ocaml.doc ""]

type nonrec service_action_definition_type = SsmAutomation [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec service_action_summary = {
  definition_type : service_action_definition_type option;
      [@ocaml.doc "The self-service action definition type. For example, [SSM_AUTOMATION]."]
  description : service_action_description option;
      [@ocaml.doc "The self-service action description."]
  name : service_action_name option; [@ocaml.doc "The self-service action name."]
  id : id option; [@ocaml.doc "The self-service action identifier."]
}
[@@ocaml.doc "Detailed information about the self-service action."]

type nonrec service_action_definition_value = string [@@ocaml.doc ""]

type nonrec service_action_definition_key =
  | Parameters [@ocaml.doc ""]
  | AssumeRole [@ocaml.doc ""]
  | Version [@ocaml.doc ""]
  | Name [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec service_action_definition_map =
  (service_action_definition_key * service_action_definition_value) list
[@@ocaml.doc ""]

type nonrec service_action_detail = {
  definition : service_action_definition_map option;
      [@ocaml.doc "A map that defines the self-service action."]
  service_action_summary : service_action_summary option;
      [@ocaml.doc "Summary information about the self-service action."]
}
[@@ocaml.doc "An object containing detailed information about the self-service action."]

type nonrec update_service_action_output = {
  service_action_detail : service_action_detail option;
      [@ocaml.doc "Detailed information about the self-service action."]
}
[@@ocaml.doc ""]

type nonrec accept_language = string [@@ocaml.doc ""]

type nonrec update_service_action_input = {
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
  description : service_action_description option;
      [@ocaml.doc "The self-service action description."]
  definition : service_action_definition_map option;
      [@ocaml.doc "A map that defines the self-service action."]
  name : service_action_name option; [@ocaml.doc "The self-service action name."]
  id : id; [@ocaml.doc "The self-service action identifier."]
}
[@@ocaml.doc ""]

type nonrec account_id = string [@@ocaml.doc ""]

type nonrec stack_set_accounts = account_id list [@@ocaml.doc ""]

type nonrec region = string [@@ocaml.doc ""]

type nonrec stack_set_regions = region list [@@ocaml.doc ""]

type nonrec stack_set_failure_tolerance_count = int [@@ocaml.doc ""]

type nonrec stack_set_failure_tolerance_percentage = int [@@ocaml.doc ""]

type nonrec stack_set_max_concurrency_count = int [@@ocaml.doc ""]

type nonrec stack_set_max_concurrency_percentage = int [@@ocaml.doc ""]

type nonrec stack_set_operation_type =
  | DELETE [@ocaml.doc ""]
  | UPDATE [@ocaml.doc ""]
  | CREATE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec update_provisioning_preferences = {
  stack_set_operation_type : stack_set_operation_type option;
      [@ocaml.doc
        "Determines what action Service Catalog performs to a stack set or a stack instance \
         represented by the provisioned product. The default value is [UPDATE] if nothing is \
         specified.\n\n\
        \ Applicable only to a [CFN_STACKSET] provisioned product type.\n\n\
        \ \n\
         {ul {- {b CREATE} Creates a new stack instance in the stack set represented by the \
         provisioned product. In this case, only new stack instances are created based on accounts \
         and Regions; if new ProductId or ProvisioningArtifactID are passed, they will be \
         ignored.} {- {b UPDATE} Updates the stack set represented by the provisioned product and \
         also its stack instances.} {- {b DELETE} Deletes a stack instance in the stack set \
         represented by the provisioned product.}}"]
  stack_set_max_concurrency_percentage : stack_set_max_concurrency_percentage option;
      [@ocaml.doc
        "The maximum percentage of accounts in which to perform this operation at one time.\n\n\
        \ When calculating the number of accounts based on the specified percentage, Service \
         Catalog rounds down to the next whole number. This is true except in cases where rounding \
         down would result is zero. In this case, Service Catalog sets the number as [1] instead.\n\n\
        \ Note that this setting lets you specify the maximum for operations. For large \
         deployments, under certain circumstances the actual number of accounts acted upon \
         concurrently may be lower due to service throttling.\n\n\
        \ Applicable only to a [CFN_STACKSET] provisioned product type.\n\n\
        \ Conditional: You must specify either [StackSetMaxConcurrentCount] or \
         [StackSetMaxConcurrentPercentage], but not both."]
  stack_set_max_concurrency_count : stack_set_max_concurrency_count option;
      [@ocaml.doc
        "The maximum number of accounts in which to perform this operation at one time. This is \
         dependent on the value of \
         {!type-update_provisioning_preferences.stack_set_failure_tolerance_count}. \
         [StackSetMaxConcurrentCount] is at most one more than the \
         {!type-update_provisioning_preferences.stack_set_failure_tolerance_count}.\n\n\
        \ Note that this setting lets you specify the maximum for operations. For large \
         deployments, under certain circumstances the actual number of accounts acted upon \
         concurrently may be lower due to service throttling.\n\n\
        \ Applicable only to a [CFN_STACKSET] provisioned product type.\n\n\
        \ Conditional: You must specify either [StackSetMaxConcurrentCount] or \
         [StackSetMaxConcurrentPercentage], but not both."]
  stack_set_failure_tolerance_percentage : stack_set_failure_tolerance_percentage option;
      [@ocaml.doc
        "The percentage of accounts, per Region, for which this stack operation can fail before \
         Service Catalog stops the operation in that Region. If the operation is stopped in a \
         Region, Service Catalog doesn't attempt the operation in any subsequent Regions.\n\n\
        \ When calculating the number of accounts based on the specified percentage, Service \
         Catalog rounds down to the next whole number.\n\n\
        \ Applicable only to a [CFN_STACKSET] provisioned product type.\n\n\
        \ Conditional: You must specify either \
         {!type-update_provisioning_preferences.stack_set_failure_tolerance_count} or \
         {!type-update_provisioning_preferences.stack_set_failure_tolerance_percentage}, but not \
         both."]
  stack_set_failure_tolerance_count : stack_set_failure_tolerance_count option;
      [@ocaml.doc
        "The number of accounts, per Region, for which this operation can fail before Service \
         Catalog stops the operation in that Region. If the operation is stopped in a Region, \
         Service Catalog doesn't attempt the operation in any subsequent Regions.\n\n\
        \ Applicable only to a [CFN_STACKSET] provisioned product type.\n\n\
        \ Conditional: You must specify either \
         {!type-update_provisioning_preferences.stack_set_failure_tolerance_count} or \
         {!type-update_provisioning_preferences.stack_set_failure_tolerance_percentage}, but not \
         both.\n\n\
        \ The default value is [0] if no value is specified."]
  stack_set_regions : stack_set_regions option;
      [@ocaml.doc
        "One or more Amazon Web Services Regions where the provisioned product will be available.\n\n\
        \ Applicable only to a [CFN_STACKSET] provisioned product type.\n\n\
        \ The specified Regions should be within the list of Regions from the [STACKSET] \
         constraint. To get the list of Regions in the [STACKSET] constraint, use the \
         [DescribeProvisioningParameters] operation.\n\n\
        \ If no values are specified, the default value is all Regions from the [STACKSET] \
         constraint."]
  stack_set_accounts : stack_set_accounts option;
      [@ocaml.doc
        "One or more Amazon Web Services accounts that will have access to the provisioned \
         product.\n\n\
        \ Applicable only to a [CFN_STACKSET] provisioned product type.\n\n\
        \ The Amazon Web Services accounts specified should be within the list of accounts in the \
         [STACKSET] constraint. To get the list of accounts in the [STACKSET] constraint, use the \
         [DescribeProvisioningParameters] operation.\n\n\
        \ If no values are specified, the default value is all accounts from the [STACKSET] \
         constraint."]
}
[@@ocaml.doc
  "The user-defined preferences that will be applied when updating a provisioned product. Not all \
   preferences are applicable to all provisioned product types."]

type nonrec parameter_key = string [@@ocaml.doc ""]

type nonrec parameter_value = string [@@ocaml.doc ""]

type nonrec update_provisioning_parameter = {
  use_previous_value : use_previous_value option;
      [@ocaml.doc
        "If set to true, {!type-update_provisioning_parameter.value} is ignored and the previous \
         parameter value is kept."]
  value : parameter_value option; [@ocaml.doc "The parameter value."]
  key : parameter_key option; [@ocaml.doc "The parameter key."]
}
[@@ocaml.doc "The parameter key-value pair used to update a provisioned product."]

type nonrec update_provisioning_parameters = update_provisioning_parameter list [@@ocaml.doc ""]

type nonrec provisioning_artifact_name = string [@@ocaml.doc ""]

type nonrec provisioning_artifact_type =
  | EXTERNAL [@ocaml.doc ""]
  | TERRAFORM_CLOUD [@ocaml.doc ""]
  | TERRAFORM_OPEN_SOURCE [@ocaml.doc ""]
  | MARKETPLACE_CAR [@ocaml.doc ""]
  | MARKETPLACE_AMI [@ocaml.doc ""]
  | CLOUD_FORMATION_TEMPLATE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec creation_time = Smaws_Lib.CoreTypes.Timestamp.t [@@ocaml.doc ""]

type nonrec provisioning_artifact_active = bool [@@ocaml.doc ""]

type nonrec provisioning_artifact_guidance = DEPRECATED [@ocaml.doc ""] | DEFAULT [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec source_revision = string [@@ocaml.doc ""]

type nonrec provisioning_artifact_detail = {
  source_revision : source_revision option;
      [@ocaml.doc
        "Specifies the revision of the external artifact that was used to automatically sync the \
         Service Catalog product and create the provisioning artifact. Service Catalog includes \
         this response parameter as a high level field to the existing \
         {!type-provisioning_artifact_detail} type, which is returned as part of the response for \
         [CreateProduct], [UpdateProduct], [DescribeProductAsAdmin], \
         [DescribeProvisioningArtifact], [ListProvisioningArtifact], and \
         [UpdateProvisioningArticat] APIs. \n\n\
        \ This field only exists for Repo-Synced products."]
  guidance : provisioning_artifact_guidance option;
      [@ocaml.doc
        "Information set by the administrator to provide guidance to end users about which \
         provisioning artifacts to use."]
  active : provisioning_artifact_active option;
      [@ocaml.doc "Indicates whether the product version is active."]
  created_time : creation_time option; [@ocaml.doc "The UTC time stamp of the creation time."]
  type_ : provisioning_artifact_type option;
      [@ocaml.doc
        "The type of provisioning artifact.\n\n\
        \ \n\
         {ul {- [CLOUD_FORMATION_TEMPLATE] - CloudFormation template} {- [TERRAFORM_OPEN_SOURCE] - \
         Terraform Open Source configuration file} {- [TERRAFORM_CLOUD] - Terraform Cloud \
         configuration file} {- [EXTERNAL] - External configuration file}}"]
  description : provisioning_artifact_name option;
      [@ocaml.doc "The description of the provisioning artifact."]
  name : provisioning_artifact_name option; [@ocaml.doc "The name of the provisioning artifact."]
  id : id option; [@ocaml.doc "The identifier of the provisioning artifact."]
}
[@@ocaml.doc "Information about a provisioning artifact (also known as a version) for a product."]

type nonrec provisioning_artifact_info_value = string [@@ocaml.doc ""]

type nonrec provisioning_artifact_info_key = string [@@ocaml.doc ""]

type nonrec provisioning_artifact_info =
  (provisioning_artifact_info_key * provisioning_artifact_info_value) list
[@@ocaml.doc ""]

type nonrec status = FAILED [@ocaml.doc ""] | CREATING [@ocaml.doc ""] | AVAILABLE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec update_provisioning_artifact_output = {
  status : status option; [@ocaml.doc "The status of the current request."]
  info : provisioning_artifact_info option;
      [@ocaml.doc "The URL of the CloudFormation template in Amazon S3 or GitHub in JSON format."]
  provisioning_artifact_detail : provisioning_artifact_detail option;
      [@ocaml.doc "Information about the provisioning artifact."]
}
[@@ocaml.doc ""]

type nonrec provisioning_artifact_description = string [@@ocaml.doc ""]

type nonrec update_provisioning_artifact_input = {
  guidance : provisioning_artifact_guidance option;
      [@ocaml.doc
        "Information set by the administrator to provide guidance to end users about which \
         provisioning artifacts to use.\n\n\
        \ The [DEFAULT] value indicates that the product version is active.\n\n\
        \ The administrator can set the guidance to [DEPRECATED] to inform users that the product \
         version is deprecated. Users are able to make updates to a provisioned product of a \
         deprecated version but cannot launch new provisioned products using a deprecated version."]
  active : provisioning_artifact_active option;
      [@ocaml.doc
        "Indicates whether the product version is active.\n\n\
        \ Inactive provisioning artifacts are invisible to end users. End users cannot launch or \
         update a provisioned product from an inactive provisioning artifact."]
  description : provisioning_artifact_description option;
      [@ocaml.doc "The updated description of the provisioning artifact."]
  name : provisioning_artifact_name option;
      [@ocaml.doc "The updated name of the provisioning artifact."]
  provisioning_artifact_id : id; [@ocaml.doc "The identifier of the provisioning artifact."]
  product_id : id; [@ocaml.doc "The product identifier."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec property_value = string [@@ocaml.doc ""]

type nonrec property_key = LaunchRole [@ocaml.doc ""] | Owner [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec provisioned_product_properties = (property_key * property_value) list [@@ocaml.doc ""]

type nonrec record_status =
  | FAILED [@ocaml.doc ""]
  | SUCCEEDED [@ocaml.doc ""]
  | IN_PROGRESS_IN_ERROR [@ocaml.doc ""]
  | IN_PROGRESS [@ocaml.doc ""]
  | CREATED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec update_provisioned_product_properties_output = {
  status : record_status option; [@ocaml.doc "The status of the request."]
  record_id : id option; [@ocaml.doc "The identifier of the record."]
  provisioned_product_properties : provisioned_product_properties option;
      [@ocaml.doc "A map that contains the properties updated."]
  provisioned_product_id : id option; [@ocaml.doc "The provisioned product identifier."]
}
[@@ocaml.doc ""]

type nonrec idempotency_token = string [@@ocaml.doc ""]

type nonrec update_provisioned_product_properties_input = {
  idempotency_token : idempotency_token;
      [@ocaml.doc
        "The idempotency token that uniquely identifies the provisioning product update request."]
  provisioned_product_properties : provisioned_product_properties;
      [@ocaml.doc
        "A map that contains the provisioned product properties to be updated.\n\n\
        \ The [LAUNCH_ROLE] key accepts role ARNs. This key allows an administrator to call \
         [UpdateProvisionedProductProperties] to update the launch role that is associated with a \
         provisioned product. This role is used when an end user calls a provisioning operation \
         such as [UpdateProvisionedProduct], [TerminateProvisionedProduct], or \
         [ExecuteProvisionedProductServiceAction]. Only a role ARN is valid. A user ARN is \
         invalid. \n\n\
        \ The [OWNER] key accepts user ARNs, IAM role ARNs, and STS assumed-role ARNs. The owner \
         is the user that has permission to see, update, terminate, and execute service actions in \
         the provisioned product.\n\n\
        \ The administrator can change the owner of a provisioned product to another IAM or STS \
         entity within the same account. Both end user owners and administrators can see ownership \
         history of the provisioned product using the [ListRecordHistory] API. The new owner can \
         describe all past records for the provisioned product using the [DescribeRecord] API. The \
         previous owner can no longer use [DescribeRecord], but can still see the product's \
         history from when he was an owner using [ListRecordHistory].\n\n\
        \ If a provisioned product ownership is assigned to an end user, they can see and perform \
         any action through the API or Service Catalog console such as update, terminate, and \
         execute service actions. If an end user provisions a product and the owner is updated to \
         someone else, they will no longer be able to see or perform any actions through API or \
         the Service Catalog console on that provisioned product."]
  provisioned_product_id : id; [@ocaml.doc "The identifier of the provisioned product."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec invalid_state_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "An attempt was made to modify a resource that is in a state that is not valid. Check your \
   resources to ensure that they are in valid states before retrying the operation."]

type nonrec provisioned_product_name = string [@@ocaml.doc ""]

type nonrec created_time = Smaws_Lib.CoreTypes.Timestamp.t [@@ocaml.doc ""]

type nonrec provisioned_product_type = string [@@ocaml.doc ""]

type nonrec record_type = string [@@ocaml.doc ""]

type nonrec error_code = string [@@ocaml.doc ""]

type nonrec error_description = string [@@ocaml.doc ""]

type nonrec record_error = {
  description : error_description option; [@ocaml.doc "The description of the error."]
  code : error_code option; [@ocaml.doc "The numeric value of the error."]
}
[@@ocaml.doc "The error code and description resulting from an operation."]

type nonrec record_errors = record_error list [@@ocaml.doc ""]

type nonrec record_tag_key = string [@@ocaml.doc ""]

type nonrec record_tag_value = string [@@ocaml.doc ""]

type nonrec record_tag = {
  value : record_tag_value option; [@ocaml.doc "The value for this tag."]
  key : record_tag_key option; [@ocaml.doc "The key for this tag."]
}
[@@ocaml.doc "Information about a tag, which is a key-value pair."]

type nonrec record_tags = record_tag list [@@ocaml.doc ""]

type nonrec role_arn = string [@@ocaml.doc ""]

type nonrec record_detail = {
  launch_role_arn : role_arn option;
      [@ocaml.doc "The ARN of the launch role associated with the provisioned product."]
  record_tags : record_tags option; [@ocaml.doc "One or more tags."]
  record_errors : record_errors option; [@ocaml.doc "The errors that occurred."]
  path_id : id option; [@ocaml.doc "The path identifier."]
  provisioning_artifact_id : id option; [@ocaml.doc "The identifier of the provisioning artifact."]
  product_id : id option; [@ocaml.doc "The product identifier."]
  provisioned_product_id : id option; [@ocaml.doc "The identifier of the provisioned product."]
  record_type : record_type option;
      [@ocaml.doc
        "The record type.\n\n\
        \ \n\
         {ul {- [PROVISION_PRODUCT]} {- [UPDATE_PROVISIONED_PRODUCT]} {- \
         [TERMINATE_PROVISIONED_PRODUCT]}}"]
  provisioned_product_type : provisioned_product_type option;
      [@ocaml.doc
        "The type of provisioned product. The supported values are [CFN_STACK], [CFN_STACKSET], \
         [TERRAFORM_OPEN_SOURCE], [TERRAFORM_CLOUD], and [EXTERNAL]."]
  updated_time : updated_time option; [@ocaml.doc "The time when the record was last updated."]
  created_time : created_time option; [@ocaml.doc "The UTC time stamp of the creation time."]
  status : record_status option;
      [@ocaml.doc
        "The status of the provisioned product.\n\n\
        \ \n\
         {ul {- [CREATED] - The request was created but the operation has not started.} {- \
         [IN_PROGRESS] - The requested operation is in progress.} {- [IN_PROGRESS_IN_ERROR] - The \
         provisioned product is under change but the requested operation failed and some \
         remediation is occurring. For example, a rollback.} {- [SUCCEEDED] - The requested \
         operation has successfully completed.} {- [FAILED] - The requested operation has \
         unsuccessfully completed. Investigate using the error messages returned.}}"]
  provisioned_product_name : provisioned_product_name option;
      [@ocaml.doc "The user-friendly name of the provisioned product."]
  record_id : id option; [@ocaml.doc "The identifier of the record."]
}
[@@ocaml.doc "Information about a request operation."]

type nonrec update_provisioned_product_output = {
  record_detail : record_detail option; [@ocaml.doc "Information about the result of the request."]
}
[@@ocaml.doc ""]

type nonrec provisioned_product_name_or_arn = string [@@ocaml.doc ""]

type nonrec product_view_name = string [@@ocaml.doc ""]

type nonrec portfolio_display_name = string [@@ocaml.doc ""]

type nonrec tag_key = string [@@ocaml.doc ""]

type nonrec tag_value = string [@@ocaml.doc ""]

type nonrec tag = {
  value : tag_value; [@ocaml.doc "The value for this key."]
  key : tag_key; [@ocaml.doc "The tag key."]
}
[@@ocaml.doc
  "Information about a tag. A tag is a key-value pair. Tags are propagated to the resources \
   created when provisioning a product."]

type nonrec tags = tag list [@@ocaml.doc ""]

type nonrec update_provisioned_product_input = {
  update_token : idempotency_token;
      [@ocaml.doc "The idempotency token that uniquely identifies the provisioning update request."]
  tags : tags option;
      [@ocaml.doc
        "One or more tags. Requires the product to have [RESOURCE_UPDATE] constraint with \
         [TagUpdatesOnProvisionedProduct] set to [ALLOWED] to allow tag updates."]
  provisioning_preferences : update_provisioning_preferences option;
      [@ocaml.doc
        "An object that contains information about the provisioning preferences for a stack set."]
  provisioning_parameters : update_provisioning_parameters option;
      [@ocaml.doc "The new parameters."]
  path_name : portfolio_display_name option;
      [@ocaml.doc "The name of the path. You must provide the name or ID, but not both."]
  path_id : id option;
      [@ocaml.doc
        "The path identifier. This value is optional if the product has a default path, and \
         required if the product has more than one path. You must provide the name or ID, but not \
         both."]
  provisioning_artifact_name : provisioning_artifact_name option;
      [@ocaml.doc
        "The name of the provisioning artifact. You must provide the name or ID, but not both."]
  provisioning_artifact_id : id option; [@ocaml.doc "The identifier of the provisioning artifact."]
  product_name : product_view_name option;
      [@ocaml.doc "The name of the product. You must provide the name or ID, but not both."]
  product_id : id option;
      [@ocaml.doc "The identifier of the product. You must provide the name or ID, but not both."]
  provisioned_product_id : id option;
      [@ocaml.doc
        "The identifier of the provisioned product. You must provide the name or ID, but not both."]
  provisioned_product_name : provisioned_product_name_or_arn option;
      [@ocaml.doc
        "The name of the provisioned product. You cannot specify both \
         {!type-update_provisioned_product_input.provisioned_product_name} and \
         {!type-update_provisioned_product_input.provisioned_product_id}."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec product_view_owner = string [@@ocaml.doc ""]

type nonrec product_view_short_description = string [@@ocaml.doc ""]

type nonrec product_type =
  | EXTERNAL [@ocaml.doc ""]
  | TERRAFORM_CLOUD [@ocaml.doc ""]
  | TERRAFORM_OPEN_SOURCE [@ocaml.doc ""]
  | MARKETPLACE [@ocaml.doc ""]
  | CLOUD_FORMATION_TEMPLATE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec product_view_distributor = string [@@ocaml.doc ""]

type nonrec has_default_path = bool [@@ocaml.doc ""]

type nonrec support_email = string [@@ocaml.doc ""]

type nonrec support_description = string [@@ocaml.doc ""]

type nonrec support_url = string [@@ocaml.doc ""]

type nonrec product_view_summary = {
  support_url : support_url option;
      [@ocaml.doc "The URL information to obtain support for this Product."]
  support_description : support_description option;
      [@ocaml.doc "The description of the support for this Product."]
  support_email : support_email option;
      [@ocaml.doc "The email contact information to obtain support for this Product."]
  has_default_path : has_default_path option;
      [@ocaml.doc
        "Indicates whether the product has a default path. If the product does not have a default \
         path, call [ListLaunchPaths] to disambiguate between paths. Otherwise, [ListLaunchPaths] \
         is not required, and the output of {!type-product_view_summary} can be used directly with \
         [DescribeProvisioningParameters]."]
  distributor : product_view_distributor option;
      [@ocaml.doc
        "The distributor of the product. Contact the product administrator for the significance of \
         this value."]
  type_ : product_type option;
      [@ocaml.doc
        "The product type. Contact the product administrator for the significance of this value. \
         If this value is [MARKETPLACE], the product was created by Amazon Web Services \
         Marketplace."]
  short_description : product_view_short_description option;
      [@ocaml.doc "Short description of the product."]
  owner : product_view_owner option;
      [@ocaml.doc
        "The owner of the product. Contact the product administrator for the significance of this \
         value."]
  name : product_view_name option; [@ocaml.doc "The name of the product."]
  product_id : id option; [@ocaml.doc "The product identifier."]
  id : id option; [@ocaml.doc "The product view identifier."]
}
[@@ocaml.doc "Summary information about a product view."]

type nonrec resource_ar_n = string [@@ocaml.doc ""]

type nonrec source_type = CODESTAR [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec code_star_connection_arn = string [@@ocaml.doc ""]

type nonrec repository = string [@@ocaml.doc ""]

type nonrec repository_branch = string [@@ocaml.doc ""]

type nonrec repository_artifact_path = string [@@ocaml.doc ""]

type nonrec code_star_parameters = {
  artifact_path : repository_artifact_path;
      [@ocaml.doc
        "The absolute path wehre the artifact resides within the repo and branch, formatted as \
         \"folder/file.json.\""]
  branch : repository_branch; [@ocaml.doc "The specific branch where the artifact resides."]
  repository : repository;
      [@ocaml.doc
        "The specific repository where the product\226\128\153s artifact-to-be-synced resides, \
         formatted as \"Account/Repo.\""]
  connection_arn : code_star_connection_arn;
      [@ocaml.doc
        "The CodeStar ARN, which is the connection between Service Catalog and the external \
         repository."]
}
[@@ocaml.doc "The subtype containing details about the Codestar connection [Type]."]

type nonrec source_connection_parameters = {
  code_star : code_star_parameters option; [@ocaml.doc "Provides [ConnectionType] details."]
}
[@@ocaml.doc "Provides connection details."]

type nonrec last_sync_time = Smaws_Lib.CoreTypes.Timestamp.t [@@ocaml.doc ""]

type nonrec last_sync_status = FAILED [@ocaml.doc ""] | SUCCEEDED [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec last_sync_status_message = string [@@ocaml.doc ""]

type nonrec last_successful_sync_time = Smaws_Lib.CoreTypes.Timestamp.t [@@ocaml.doc ""]

type nonrec last_sync = {
  last_successful_sync_provisioning_artifact_id : id option;
      [@ocaml.doc
        "The ProvisioningArtifactID of the ProvisioningArtifact created from the latest successful \
         sync."]
  last_successful_sync_time : last_successful_sync_time option;
      [@ocaml.doc
        "The time of the latest successful sync from the source repo artifact to the Service \
         Catalog product."]
  last_sync_status_message : last_sync_status_message option;
      [@ocaml.doc "The sync's status message."]
  last_sync_status : last_sync_status option;
      [@ocaml.doc "The current status of the sync. Responses include [SUCCEEDED] or [FAILED]."]
  last_sync_time : last_sync_time option;
      [@ocaml.doc
        "The time of the last attempted sync from the repository to the Service Catalog product."]
}
[@@ocaml.doc
  "Provides details about the product's connection sync and contains the following sub-fields. \n\n\
  \ \n\
   {ul {- {!type-last_sync.last_sync_time}} {- {!type-last_sync.last_sync_status}} {- \
   {!type-last_sync.last_sync_status_message}} {- {!type-last_sync.last_successful_sync_time}} {- \
   [LastSuccessfulSyncProvisioningArtifactID]}}"]

type nonrec source_connection_detail = {
  last_sync : last_sync option;
      [@ocaml.doc
        "Provides details about the product's connection sync and contains the following \
         sub-fields. \n\n\
        \ \n\
         {ul {- {!type-last_sync_time}} {- {!type-last_sync_status}} {- \
         {!type-last_sync_status_message}} {- {!type-last_successful_sync_time}} {- \
         [LastSuccessfulSyncProvisioningArtifactID]}}"]
  connection_parameters : source_connection_parameters option;
      [@ocaml.doc
        "The connection details based on the connection {!type-source_connection_detail.type_}."]
  type_ : source_type option;
      [@ocaml.doc "The only supported {!type-source_connection} type is Codestar."]
}
[@@ocaml.doc "Provides details about the configured {!type-source_connection}."]

type nonrec product_view_detail = {
  source_connection : source_connection_detail option;
      [@ocaml.doc
        "A top level {!type-product_view_detail} response containing details about the \
         product\226\128\153s connection. Service Catalog returns this field for the \
         [CreateProduct], [UpdateProduct], [DescribeProductAsAdmin], and [SearchProductAsAdmin] \
         APIs. This response contains the same fields as the [ConnectionParameters] request, with \
         the addition of the {!type-last_sync} response."]
  created_time : created_time option; [@ocaml.doc "The UTC time stamp of the creation time."]
  product_ar_n : resource_ar_n option; [@ocaml.doc "The ARN of the product."]
  status : status option;
      [@ocaml.doc
        "The status of the product.\n\n\
        \ \n\
         {ul {- [AVAILABLE] - The product is ready for use.} {- [CREATING] - Product creation has \
         started; the product is not ready for use.} {- [FAILED] - An action failed.}}"]
  product_view_summary : product_view_summary option;
      [@ocaml.doc "Summary information about the product view."]
}
[@@ocaml.doc "Information about a product view."]

type nonrec update_product_output = {
  tags : tags option; [@ocaml.doc "Information about the tags associated with the product."]
  product_view_detail : product_view_detail option;
      [@ocaml.doc "Information about the product view."]
}
[@@ocaml.doc ""]

type nonrec add_tags = tag list [@@ocaml.doc ""]

type nonrec tag_keys = tag_key list [@@ocaml.doc ""]

type nonrec source_connection = {
  connection_parameters : source_connection_parameters;
      [@ocaml.doc "The connection details based on the connection {!type-source_connection.type_}."]
  type_ : source_type option;
      [@ocaml.doc "The only supported {!type-source_connection} type is Codestar."]
}
[@@ocaml.doc
  "A top level {!type-product_view_detail} response containing details about the \
   product\226\128\153s connection. Service Catalog returns this field for the [CreateProduct], \
   [UpdateProduct], [DescribeProductAsAdmin], and [SearchProductAsAdmin] APIs. This response \
   contains the same fields as the {!type-source_connection.connection_parameters} request, with \
   the addition of the {!type-last_sync} response."]

type nonrec update_product_input = {
  source_connection : source_connection option;
      [@ocaml.doc
        "Specifies connection details for the updated product and syncs the product to the \
         connection source artifact. This automatically manages the product's artifacts based on \
         changes to the source. The {!type-update_product_input.source_connection} parameter \
         consists of the following sub-fields.\n\n\
        \ \n\
         {ul {- [Type]} {- [ConnectionParamters]}}"]
  remove_tags : tag_keys option; [@ocaml.doc "The tags to remove from the product."]
  add_tags : add_tags option; [@ocaml.doc "The tags to add to the product."]
  support_url : support_url option; [@ocaml.doc "The updated support URL for the product."]
  support_email : support_email option; [@ocaml.doc "The updated support email for the product."]
  support_description : support_description option;
      [@ocaml.doc "The updated support description for the product."]
  distributor : product_view_owner option; [@ocaml.doc "The updated distributor of the product."]
  description : product_view_short_description option;
      [@ocaml.doc "The updated description of the product."]
  owner : product_view_owner option; [@ocaml.doc "The updated owner of the product."]
  name : product_view_name option; [@ocaml.doc "The updated product name."]
  id : id; [@ocaml.doc "The product identifier."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec share_status =
  | ERROR [@ocaml.doc ""]
  | COMPLETED_WITH_ERRORS [@ocaml.doc ""]
  | COMPLETED [@ocaml.doc ""]
  | IN_PROGRESS [@ocaml.doc ""]
  | NOT_STARTED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec update_portfolio_share_output = {
  status : share_status option;
      [@ocaml.doc
        "The status of [UpdatePortfolioShare] operation. You can also obtain the operation status \
         using [DescribePortfolioShareStatus] API."]
  portfolio_share_token : id option;
      [@ocaml.doc
        "The token that tracks the status of the [UpdatePortfolioShare] operation for external \
         account to account or organizational type sharing."]
}
[@@ocaml.doc ""]

type nonrec organization_node_type =
  | ACCOUNT [@ocaml.doc ""]
  | ORGANIZATIONAL_UNIT [@ocaml.doc ""]
  | ORGANIZATION [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec organization_node_value = string [@@ocaml.doc ""]

type nonrec organization_node = {
  value : organization_node_value option; [@ocaml.doc "The identifier of the organization node."]
  type_ : organization_node_type option; [@ocaml.doc "The organization node type."]
}
[@@ocaml.doc "Information about the organization node."]

type nonrec nullable_boolean = bool [@@ocaml.doc ""]

type nonrec update_portfolio_share_input = {
  share_principals : nullable_boolean option;
      [@ocaml.doc
        "A flag to enables or disables {!type-principals} sharing in the portfolio. If this field \
         is not provided, the current state of the {!type-principals} sharing on the portfolio \
         share will not be modified."]
  share_tag_options : nullable_boolean option;
      [@ocaml.doc
        "Enables or disables [TagOptions] sharing for the portfolio share. If this field is not \
         provided, the current state of TagOptions sharing on the portfolio share will not be \
         modified."]
  organization_node : organization_node option; [@ocaml.doc ""]
  account_id : account_id option;
      [@ocaml.doc
        "The Amazon Web Services account Id of the recipient account. This field is required when \
         updating an external account to account type share."]
  portfolio_id : id;
      [@ocaml.doc "The unique identifier of the portfolio for which the share will be updated."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec operation_not_supported_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc "The operation is not supported."]

type nonrec portfolio_description = string [@@ocaml.doc ""]

type nonrec provider_name = string [@@ocaml.doc ""]

type nonrec portfolio_detail = {
  provider_name : provider_name option; [@ocaml.doc "The name of the portfolio provider."]
  created_time : creation_time option; [@ocaml.doc "The UTC time stamp of the creation time."]
  description : portfolio_description option; [@ocaml.doc "The description of the portfolio."]
  display_name : portfolio_display_name option; [@ocaml.doc "The name to use for display purposes."]
  ar_n : resource_ar_n option; [@ocaml.doc "The ARN assigned to the portfolio."]
  id : id option; [@ocaml.doc "The portfolio identifier."]
}
[@@ocaml.doc "Information about a portfolio."]

type nonrec update_portfolio_output = {
  tags : tags option; [@ocaml.doc "Information about the tags associated with the portfolio."]
  portfolio_detail : portfolio_detail option; [@ocaml.doc "Information about the portfolio."]
}
[@@ocaml.doc ""]

type nonrec update_portfolio_input = {
  remove_tags : tag_keys option; [@ocaml.doc "The tags to remove."]
  add_tags : add_tags option; [@ocaml.doc "The tags to add."]
  provider_name : provider_name option; [@ocaml.doc "The updated name of the portfolio provider."]
  description : portfolio_description option;
      [@ocaml.doc "The updated description of the portfolio."]
  display_name : portfolio_display_name option; [@ocaml.doc "The name to use for display purposes."]
  id : id; [@ocaml.doc "The portfolio identifier."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec limit_exceeded_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "The current limits of the service would have been exceeded by this operation. Decrease your \
   resource use or increase your service limits and retry the operation."]

type nonrec constraint_type = string [@@ocaml.doc ""]

type nonrec constraint_description = string [@@ocaml.doc ""]

type nonrec constraint_detail = {
  portfolio_id : id option;
      [@ocaml.doc
        "The identifier of the portfolio the product resides in. The constraint applies only to \
         the instance of the product that lives within this portfolio."]
  product_id : id option;
      [@ocaml.doc
        "The identifier of the product the constraint applies to. Note that a constraint applies \
         to a specific instance of a product within a certain portfolio."]
  owner : account_id option; [@ocaml.doc "The owner of the constraint."]
  description : constraint_description option; [@ocaml.doc "The description of the constraint."]
  type_ : constraint_type option;
      [@ocaml.doc
        "The type of constraint.\n\n\
        \ \n\
         {ul {- [LAUNCH]} {- [NOTIFICATION]} {- STACKSET} {- [TEMPLATE]}}"]
  constraint_id : id option; [@ocaml.doc "The identifier of the constraint."]
}
[@@ocaml.doc "Information about a constraint."]

type nonrec constraint_parameters = string [@@ocaml.doc ""]

type nonrec update_constraint_output = {
  status : status option; [@ocaml.doc "The status of the current request."]
  constraint_parameters : constraint_parameters option; [@ocaml.doc "The constraint parameters."]
  constraint_detail : constraint_detail option; [@ocaml.doc "Information about the constraint."]
}
[@@ocaml.doc ""]

type nonrec update_constraint_input = {
  parameters : constraint_parameters option;
      [@ocaml.doc
        "The constraint parameters, in JSON format. The syntax depends on the constraint type as \
         follows:\n\n\
        \ \n\
         {ul {- {b LAUNCH} You are required to specify either the {!type-role_arn} or the \
         [LocalRoleName] but can't use both.\n\n\
        \ Specify the {!type-role_arn} property as follows:\n\n\
        \  [{\"RoleArn\" : \"arn:aws:iam::123456789012:role/LaunchRole\"}] \n\n\
        \ Specify the [LocalRoleName] property as follows:\n\n\
        \  [{\"LocalRoleName\": \"SCBasicLaunchRole\"}] \n\n\
        \ If you specify the [LocalRoleName] property, when an account uses the launch constraint, \
         the IAM role with that name in the account will be used. This allows launch-role \
         constraints to be account-agnostic so the administrator can create fewer resources per \
         shared account.\n\n\
        \  The given role name must exist in the account used to create the launch constraint and \
         the account of the user who launches a product with this launch constraint.\n\n\
        \  You cannot have both a [LAUNCH] and a [STACKSET] constraint.\n\n\
        \ You also cannot have more than one [LAUNCH] constraint on a product and portfolio.} {- \
         {b NOTIFICATION} Specify the {!type-notification_arns} property as follows:\n\n\
        \  [{\"NotificationArns\" : \\[\"arn:aws:sns:us-east-1:123456789012:Topic\"\\]}]} {- {b \
         RESOURCE_UPDATE} Specify the [TagUpdatesOnProvisionedProduct] property as follows:\n\n\
        \  [{\"Version\":\"2.0\",\"Properties\":{\"TagUpdateOnProvisionedProduct\":\"String\"}}] \n\n\
        \ The [TagUpdatesOnProvisionedProduct] property accepts a string value of [ALLOWED] or \
         [NOT_ALLOWED].} {- {b STACKSET} Specify the {!type-update_constraint_input.parameters} \
         property as follows:\n\n\
        \  [{\"Version\": \"String\", \"Properties\": {\"AccountList\": \\[ \"String\" \\], \
         \"RegionList\": \\[ \"String\" \\], \"AdminRole\": \"String\", \"ExecutionRole\": \
         \"String\"}}] \n\n\
        \ You cannot have both a [LAUNCH] and a [STACKSET] constraint.\n\n\
        \ You also cannot have more than one [STACKSET] constraint on a product and portfolio.\n\n\
        \ Products with a [STACKSET] constraint will launch an CloudFormation stack set.} {- {b \
         TEMPLATE} Specify the [Rules] property. For more information, see {{: \
         http://docs.aws.amazon.com/servicecatalog/latest/adminguide/reference-template_constraint_rules.html \
         }Template Constraint Rules}.}}"]
  description : constraint_description option;
      [@ocaml.doc "The updated description of the constraint."]
  id : id; [@ocaml.doc "The identifier of the constraint."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec unique_tag_value = string [@@ocaml.doc ""]

type nonrec unique_tag_key = string [@@ocaml.doc ""]

type nonrec unique_tag_resource_identifier = {
  value : unique_tag_value option; [@ocaml.doc "A unique value that's attached to a resource."]
  key : unique_tag_key option; [@ocaml.doc "A unique key that's attached to a resource."]
}
[@@ocaml.doc "The unique key-value pair for a tag that identifies provisioned product resources."]

type nonrec total_results_count = int [@@ocaml.doc ""]

type nonrec terminate_provisioned_product_output = {
  record_detail : record_detail option; [@ocaml.doc "Information about the result of this request."]
}
[@@ocaml.doc ""]

type nonrec ignore_errors = bool [@@ocaml.doc ""]

type nonrec retain_physical_resources = bool [@@ocaml.doc ""]

type nonrec terminate_provisioned_product_input = {
  retain_physical_resources : retain_physical_resources option;
      [@ocaml.doc
        "When this boolean parameter is set to true, the [TerminateProvisionedProduct] API deletes \
         the Service Catalog provisioned product. However, it does not remove the CloudFormation \
         stack, stack set, or the underlying resources of the deleted provisioned product. The \
         default value is false."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
  ignore_errors : ignore_errors option;
      [@ocaml.doc
        "If set to true, Service Catalog stops managing the specified provisioned product even if \
         it cannot delete the underlying resources."]
  terminate_token : idempotency_token;
      [@ocaml.doc
        "An idempotency token that uniquely identifies the termination request. This token is only \
         valid during the termination process. After the provisioned product is terminated, \
         subsequent requests to terminate the same provisioned product always return {b \
         ResourceNotFound}."]
  provisioned_product_id : id option;
      [@ocaml.doc
        "The identifier of the provisioned product. You cannot specify both \
         {!type-terminate_provisioned_product_input.provisioned_product_name} and \
         {!type-terminate_provisioned_product_input.provisioned_product_id}."]
  provisioned_product_name : provisioned_product_name_or_arn option;
      [@ocaml.doc
        "The name of the provisioned product. You cannot specify both \
         {!type-terminate_provisioned_product_input.provisioned_product_name} and \
         {!type-terminate_provisioned_product_input.provisioned_product_id}."]
}
[@@ocaml.doc ""]

type nonrec tag_option_values = tag_option_value list [@@ocaml.doc ""]

type nonrec tag_option_summary = {
  values : tag_option_values option; [@ocaml.doc "The TagOption value."]
  key : tag_option_key option; [@ocaml.doc "The TagOption key."]
}
[@@ocaml.doc "Summary information about a TagOption."]

type nonrec tag_option_summaries = tag_option_summary list [@@ocaml.doc ""]

type nonrec tag_option_details = tag_option_detail list [@@ocaml.doc ""]

type nonrec successful_shares = account_id list [@@ocaml.doc ""]

type nonrec string_ = string [@@ocaml.doc ""]

type nonrec status_message = string [@@ocaml.doc ""]

type nonrec status_detail = string [@@ocaml.doc ""]

type nonrec stack_instance_status =
  | INOPERABLE [@ocaml.doc ""]
  | OUTDATED [@ocaml.doc ""]
  | CURRENT [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec stack_instance = {
  stack_instance_status : stack_instance_status option;
      [@ocaml.doc
        "The status of the stack instance, in terms of its synchronization with its associated \
         stack set. \n\n\
        \ \n\
         {ul {- [INOPERABLE]: A [DeleteStackInstances] operation has failed and left the stack in \
         an unstable state. Stacks in this state are excluded from further [UpdateStackSet] \
         operations. You might need to perform a [DeleteStackInstances] operation, with \
         [RetainStacks] set to true, to delete the stack instance, and then delete the stack \
         manually.} {- [OUTDATED]: The stack isn't currently up to date with the stack set because \
         either the associated stack failed during a [CreateStackSet] or [UpdateStackSet] \
         operation, or the stack was part of a [CreateStackSet] or [UpdateStackSet] operation that \
         failed or was stopped before the stack was created or updated.} {- [CURRENT]: The stack \
         is currently up to date with the stack set.}}"]
  region : region option;
      [@ocaml.doc
        "The name of the Amazon Web Services Region that the stack instance is associated with."]
  account : account_id option;
      [@ocaml.doc
        "The name of the Amazon Web Services account that the stack instance is associated with."]
}
[@@ocaml.doc
  "An CloudFormation stack, in a specific account and Region, that's part of a stack set \
   operation. A stack instance is a reference to an attempted or actual stack in a given account \
   within a given Region. A stack instance can exist without a stack\226\128\148for example, if \
   the stack couldn't be created for some reason. A stack instance is associated with only one \
   stack set. Each stack instance contains the ID of its associated stack set, as well as the ID \
   of the actual stack and the stack status."]

type nonrec stack_instances = stack_instance list [@@ocaml.doc ""]

type nonrec provisioning_artifact_property_value = string [@@ocaml.doc ""]

type nonrec provisioning_artifact_property_name = Id [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec source_provisioning_artifact_properties_map =
  (provisioning_artifact_property_name * provisioning_artifact_property_value) list
[@@ocaml.doc ""]

type nonrec source_provisioning_artifact_properties =
  source_provisioning_artifact_properties_map list
[@@ocaml.doc ""]

type nonrec sort_order = DESCENDING [@ocaml.doc ""] | ASCENDING [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec sort_field = string [@@ocaml.doc ""]

type nonrec namespaces = account_id list [@@ocaml.doc ""]

type nonrec message = string [@@ocaml.doc ""]

type nonrec error = string [@@ocaml.doc ""]

type nonrec share_error = {
  error : error option; [@ocaml.doc "Error type that happened when processing the operation."]
  message : message option; [@ocaml.doc "Information about the error."]
  accounts : namespaces option; [@ocaml.doc "List of accounts impacted by the error."]
}
[@@ocaml.doc "Errors that occurred during the portfolio share operation."]

type nonrec share_errors = share_error list [@@ocaml.doc ""]

type nonrec share_details = {
  share_errors : share_errors option; [@ocaml.doc "List of errors."]
  successful_shares : successful_shares option;
      [@ocaml.doc "List of accounts for whom the operation succeeded."]
}
[@@ocaml.doc "Information about the portfolio share operation."]

type nonrec service_action_summaries = service_action_summary list [@@ocaml.doc ""]

type nonrec service_action_association = {
  provisioning_artifact_id : id;
      [@ocaml.doc "The identifier of the provisioning artifact. For example, [pa-4abcdjnxjj6ne]."]
  product_id : id; [@ocaml.doc "The product identifier. For example, [prod-abcdzk7xy33qa]."]
  service_action_id : id;
      [@ocaml.doc "The self-service action identifier. For example, [act-fs7abcd89wxyz]."]
}
[@@ocaml.doc
  "A self-service action association consisting of the Action ID, the Product ID, and the \
   Provisioning Artifact ID."]

type nonrec service_action_associations = service_action_association list [@@ocaml.doc ""]

type nonrec service_action_association_error_message = string [@@ocaml.doc ""]

type nonrec service_action_association_error_code =
  | InvalidParameterException [@ocaml.doc ""]
  | ThrottlingException [@ocaml.doc ""]
  | ResourceNotFoundException [@ocaml.doc ""]
  | LimitExceededException [@ocaml.doc ""]
  | InternalFailure [@ocaml.doc ""]
  | DuplicateResourceException [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec search_provisioned_products_page_size = int [@@ocaml.doc ""]

type nonrec provisioned_product_status =
  | PLAN_IN_PROGRESS [@ocaml.doc ""]
  | ERROR [@ocaml.doc ""]
  | TAINTED [@ocaml.doc ""]
  | UNDER_CHANGE [@ocaml.doc ""]
  | AVAILABLE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec provisioned_product_status_message = string [@@ocaml.doc ""]

type nonrec physical_id = string [@@ocaml.doc ""]

type nonrec provisioned_product_attribute = {
  user_arn_session : user_arn_session option;
      [@ocaml.doc "The ARN of the user in the session. This ARN might contain a session ID."]
  user_arn : user_arn option; [@ocaml.doc "The Amazon Resource Name (ARN) of the user."]
  provisioning_artifact_name : provisioning_artifact_name option;
      [@ocaml.doc "The name of the provisioning artifact."]
  provisioning_artifact_id : id option; [@ocaml.doc "The identifier of the provisioning artifact."]
  product_name : product_view_name option; [@ocaml.doc "The name of the product."]
  product_id : id option; [@ocaml.doc "The product identifier."]
  physical_id : physical_id option;
      [@ocaml.doc
        "The assigned identifier for the resource, such as an EC2 instance ID or an S3 bucket name."]
  tags : tags option; [@ocaml.doc "One or more tags."]
  last_successful_provisioning_record_id : id option;
      [@ocaml.doc
        "The record identifier of the last successful request performed on this provisioned \
         product of the following types:\n\n\
        \ \n\
         {ul {- ProvisionProduct} {- UpdateProvisionedProduct} {- ExecuteProvisionedProductPlan} \
         {- TerminateProvisionedProduct}}"]
  last_provisioning_record_id : id option;
      [@ocaml.doc
        "The record identifier of the last request performed on this provisioned product of the \
         following types:\n\n\
        \ \n\
         {ul {- ProvisionProduct} {- UpdateProvisionedProduct} {- ExecuteProvisionedProductPlan} \
         {- TerminateProvisionedProduct}}"]
  last_record_id : id option;
      [@ocaml.doc
        "The record identifier of the last request performed on this provisioned product."]
  idempotency_token : idempotency_token option;
      [@ocaml.doc
        "A unique identifier that you provide to ensure idempotency. If multiple requests differ \
         only by the idempotency token, the same response is returned for each repeated request."]
  created_time : created_time option; [@ocaml.doc "The UTC time stamp of the creation time."]
  status_message : provisioned_product_status_message option;
      [@ocaml.doc "The current status message of the provisioned product."]
  status : provisioned_product_status option;
      [@ocaml.doc
        "The current status of the provisioned product.\n\n\
        \ \n\
         {ul {- [AVAILABLE] - Stable state, ready to perform any operation. The most recent \
         operation succeeded and completed.} {- [UNDER_CHANGE] - Transitive state. Operations \
         performed might not have valid results. Wait for an [AVAILABLE] status before performing \
         operations.} {- [TAINTED] - Stable state, ready to perform any operation. The stack has \
         completed the requested operation but is not exactly what was requested. For example, a \
         request to update to a new version failed and the stack rolled back to the current \
         version.} {- [ERROR] - An unexpected error occurred. The provisioned product exists but \
         the stack is not running. For example, CloudFormation received a parameter value that was \
         not valid and could not launch the stack.} {- [PLAN_IN_PROGRESS] - Transitive state. The \
         plan operations were performed to provision a new product, but resources have not yet \
         been created. After reviewing the list of resources to be created, execute the plan. Wait \
         for an [AVAILABLE] status before performing operations.}}"]
  id : id option; [@ocaml.doc "The identifier of the provisioned product."]
  type_ : provisioned_product_type option;
      [@ocaml.doc
        "The type of provisioned product. The supported values are [CFN_STACK], [CFN_STACKSET], \
         [TERRAFORM_OPEN_SOURCE], [TERRAFORM_CLOUD], and [EXTERNAL]."]
  arn : provisioned_product_name_or_arn option; [@ocaml.doc "The ARN of the provisioned product."]
  name : provisioned_product_name_or_arn option;
      [@ocaml.doc "The user-friendly name of the provisioned product."]
}
[@@ocaml.doc "Information about a provisioned product."]

type nonrec provisioned_product_attributes = provisioned_product_attribute list [@@ocaml.doc ""]

type nonrec page_token = string [@@ocaml.doc ""]

type nonrec search_provisioned_products_output = {
  next_page_token : page_token option;
      [@ocaml.doc
        "The page token to use to retrieve the next set of results. If there are no additional \
         results, this value is null."]
  total_results_count : total_results_count option;
      [@ocaml.doc "The number of provisioned products found."]
  provisioned_products : provisioned_product_attributes option;
      [@ocaml.doc "Information about the provisioned products."]
}
[@@ocaml.doc ""]

type nonrec access_level_filter_key =
  | USER [@ocaml.doc ""]
  | ROLE [@ocaml.doc ""]
  | ACCOUNT [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec access_level_filter_value = string [@@ocaml.doc ""]

type nonrec access_level_filter = {
  value : access_level_filter_value option;
      [@ocaml.doc "The user to which the access level applies. The only supported value is [self]."]
  key : access_level_filter_key option;
      [@ocaml.doc
        "The access level.\n\n\
        \ \n\
         {ul {- [Account] - Filter results based on the account.} {- [Role] - Filter results based \
         on the federated role of the specified user.} {- [User] - Filter results based on the \
         specified user.}}"]
}
[@@ocaml.doc "The access level to use to filter results."]

type nonrec provisioned_product_view_filter_value = string [@@ocaml.doc ""]

type nonrec provisioned_product_view_filter_values = provisioned_product_view_filter_value list
[@@ocaml.doc ""]

type nonrec provisioned_product_view_filter_by = SearchQuery [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec provisioned_product_filters =
  (provisioned_product_view_filter_by * provisioned_product_view_filter_values) list
[@@ocaml.doc ""]

type nonrec search_provisioned_products_input = {
  page_token : page_token option;
      [@ocaml.doc
        "The page token for the next set of results. To retrieve the first set of results, use \
         null."]
  page_size : search_provisioned_products_page_size option;
      [@ocaml.doc "The maximum number of items to return with this call."]
  sort_order : sort_order option;
      [@ocaml.doc "The sort order. If no value is specified, the results are not sorted."]
  sort_by : sort_field option;
      [@ocaml.doc
        "The sort field. If no value is specified, the results are not sorted. The valid values \
         are [arn], [id], [name], and [lastRecordId]."]
  filters : provisioned_product_filters option;
      [@ocaml.doc
        "The search filters.\n\n\
        \ When the key is [SearchQuery], the searchable fields are [arn], [createdTime], [id], \
         [lastRecordId], [idempotencyToken], [name], [physicalId], [productId], \
         [provisioningArtifactId], [type], [status], [tags], [userArn], [userArnSession], \
         [lastProvisioningRecordId], [lastSuccessfulProvisioningRecordId], [productName], and \
         [provisioningArtifactName].\n\n\
        \ Example: [\"SearchQuery\":\\[\"status:AVAILABLE\"\\]]"]
  access_level_filter : access_level_filter option;
      [@ocaml.doc "The access level to use to obtain results. The default is [Account]."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec product_view_summaries = product_view_summary list [@@ocaml.doc ""]

type nonrec attribute_value = string [@@ocaml.doc ""]

type nonrec approximate_count = int [@@ocaml.doc ""]

type nonrec product_view_aggregation_value = {
  approximate_count : approximate_count option;
      [@ocaml.doc "An approximate count of the products that match the value."]
  value : attribute_value option; [@ocaml.doc "The value of the product view aggregation."]
}
[@@ocaml.doc
  "A single product view aggregation value/count pair, containing metadata about each product to \
   which the calling user has access."]

type nonrec product_view_aggregation_values = product_view_aggregation_value list [@@ocaml.doc ""]

type nonrec product_view_aggregation_type = string [@@ocaml.doc ""]

type nonrec product_view_aggregations =
  (product_view_aggregation_type * product_view_aggregation_values) list
[@@ocaml.doc ""]

type nonrec search_products_output = {
  next_page_token : page_token option;
      [@ocaml.doc
        "The page token to use to retrieve the next set of results. If there are no additional \
         results, this value is null."]
  product_view_aggregations : product_view_aggregations option;
      [@ocaml.doc "The product view aggregations."]
  product_view_summaries : product_view_summaries option;
      [@ocaml.doc "Information about the product views."]
}
[@@ocaml.doc ""]

type nonrec product_view_filter_value = string [@@ocaml.doc ""]

type nonrec product_view_filter_values = product_view_filter_value list [@@ocaml.doc ""]

type nonrec product_view_filter_by =
  | SourceProductId [@ocaml.doc ""]
  | ProductType [@ocaml.doc ""]
  | Owner [@ocaml.doc ""]
  | FullTextSearch [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec product_view_filters = (product_view_filter_by * product_view_filter_values) list
[@@ocaml.doc ""]

type nonrec page_size_max100 = int [@@ocaml.doc ""]

type nonrec product_view_sort_by =
  | CreationDate [@ocaml.doc ""]
  | VersionCount [@ocaml.doc ""]
  | Title [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec search_products_input = {
  page_token : page_token option;
      [@ocaml.doc
        "The page token for the next set of results. To retrieve the first set of results, use \
         null."]
  sort_order : sort_order option;
      [@ocaml.doc "The sort order. If no value is specified, the results are not sorted."]
  sort_by : product_view_sort_by option;
      [@ocaml.doc "The sort field. If no value is specified, the results are not sorted."]
  page_size : page_size_max100 option;
      [@ocaml.doc "The maximum number of items to return with this call."]
  filters : product_view_filters option;
      [@ocaml.doc
        "The search filters. If no search filters are specified, the output includes all products \
         to which the caller has access."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec product_view_details = product_view_detail list [@@ocaml.doc ""]

type nonrec search_products_as_admin_output = {
  next_page_token : page_token option;
      [@ocaml.doc
        "The page token to use to retrieve the next set of results. If there are no additional \
         results, this value is null."]
  product_view_details : product_view_details option;
      [@ocaml.doc "Information about the product views."]
}
[@@ocaml.doc ""]

type nonrec page_size = int [@@ocaml.doc ""]

type nonrec product_source = ACCOUNT [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec search_products_as_admin_input = {
  product_source : product_source option; [@ocaml.doc "Access level of the source of the product."]
  page_size : page_size option; [@ocaml.doc "The maximum number of items to return with this call."]
  page_token : page_token option;
      [@ocaml.doc
        "The page token for the next set of results. To retrieve the first set of results, use \
         null."]
  sort_order : sort_order option;
      [@ocaml.doc "The sort order. If no value is specified, the results are not sorted."]
  sort_by : product_view_sort_by option;
      [@ocaml.doc "The sort field. If no value is specified, the results are not sorted."]
  filters : product_view_filters option;
      [@ocaml.doc
        "The search filters. If no search filters are specified, the output includes all products \
         to which the administrator has access."]
  portfolio_id : id option; [@ocaml.doc "The portfolio identifier."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec search_filter_value = string [@@ocaml.doc ""]

type nonrec search_filter_key = string [@@ocaml.doc ""]

type nonrec resource_attribute =
  | TAGS [@ocaml.doc ""]
  | DELETIONPOLICY [@ocaml.doc ""]
  | UPDATEPOLICY [@ocaml.doc ""]
  | CREATIONPOLICY [@ocaml.doc ""]
  | METADATA [@ocaml.doc ""]
  | PROPERTIES [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec scope = resource_attribute list [@@ocaml.doc ""]

type nonrec provisioned_product_id = string [@@ocaml.doc ""]

type nonrec last_request_id = string [@@ocaml.doc ""]

type nonrec provisioned_product_detail = {
  launch_role_arn : role_arn option;
      [@ocaml.doc "The ARN of the launch role associated with the provisioned product."]
  provisioning_artifact_id : id option;
      [@ocaml.doc "The identifier of the provisioning artifact. For example, [pa-4abcdjnxjj6ne]."]
  product_id : id option; [@ocaml.doc "The product identifier. For example, [prod-abcdzk7xy33qa]."]
  last_successful_provisioning_record_id : id option;
      [@ocaml.doc
        "The record identifier of the last successful request performed on this provisioned \
         product of the following types:\n\n\
        \ \n\
         {ul {- ProvisionProduct} {- UpdateProvisionedProduct} {- ExecuteProvisionedProductPlan} \
         {- TerminateProvisionedProduct}}"]
  last_provisioning_record_id : id option;
      [@ocaml.doc
        "The record identifier of the last request performed on this provisioned product of the \
         following types:\n\n\
        \ \n\
         {ul {- ProvisionProduct} {- UpdateProvisionedProduct} {- ExecuteProvisionedProductPlan} \
         {- TerminateProvisionedProduct}}"]
  last_record_id : last_request_id option;
      [@ocaml.doc
        "The record identifier of the last request performed on this provisioned product."]
  idempotency_token : idempotency_token option;
      [@ocaml.doc
        "A unique identifier that you provide to ensure idempotency. If multiple requests differ \
         only by the idempotency token, the same response is returned for each repeated request."]
  created_time : created_time option; [@ocaml.doc "The UTC time stamp of the creation time."]
  status_message : provisioned_product_status_message option;
      [@ocaml.doc "The current status message of the provisioned product."]
  status : provisioned_product_status option;
      [@ocaml.doc
        "The current status of the provisioned product.\n\n\
        \ \n\
         {ul {- [AVAILABLE] - Stable state, ready to perform any operation. The most recent \
         operation succeeded and completed.} {- [UNDER_CHANGE] - Transitive state. Operations \
         performed might not have valid results. Wait for an [AVAILABLE] status before performing \
         operations.} {- [TAINTED] - Stable state, ready to perform any operation. The stack has \
         completed the requested operation but is not exactly what was requested. For example, a \
         request to update to a new version failed and the stack rolled back to the current \
         version.} {- [ERROR] - An unexpected error occurred. The provisioned product exists but \
         the stack is not running. For example, CloudFormation received a parameter value that was \
         not valid and could not launch the stack.} {- [PLAN_IN_PROGRESS] - Transitive state. The \
         plan operations were performed to provision a new product, but resources have not yet \
         been created. After reviewing the list of resources to be created, execute the plan. Wait \
         for an [AVAILABLE] status before performing operations.}}"]
  id : provisioned_product_id option; [@ocaml.doc "The identifier of the provisioned product."]
  type_ : provisioned_product_type option;
      [@ocaml.doc
        "The type of provisioned product. The supported values are [CFN_STACK], [CFN_STACKSET], \
         [TERRAFORM_OPEN_SOURCE], [TERRAFORM_CLOUD], and [EXTERNAL]."]
  arn : provisioned_product_name_or_arn option; [@ocaml.doc "The ARN of the provisioned product."]
  name : provisioned_product_name_or_arn option;
      [@ocaml.doc "The user-friendly name of the provisioned product."]
}
[@@ocaml.doc "Information about a provisioned product."]

type nonrec provisioned_product_details = provisioned_product_detail list [@@ocaml.doc ""]

type nonrec scan_provisioned_products_output = {
  next_page_token : page_token option;
      [@ocaml.doc
        "The page token to use to retrieve the next set of results. If there are no additional \
         results, this value is null."]
  provisioned_products : provisioned_product_details option;
      [@ocaml.doc "Information about the provisioned products."]
}
[@@ocaml.doc ""]

type nonrec scan_provisioned_products_input = {
  page_token : page_token option;
      [@ocaml.doc
        "The page token for the next set of results. To retrieve the first set of results, use \
         null."]
  page_size : page_size option; [@ocaml.doc "The maximum number of items to return with this call."]
  access_level_filter : access_level_filter option;
      [@ocaml.doc "The access level to use to obtain results. The default is [User]."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec resource_type = string [@@ocaml.doc ""]

type nonrec property_name = string [@@ocaml.doc ""]

type nonrec requires_recreation =
  | ALWAYS [@ocaml.doc ""]
  | CONDITIONALLY [@ocaml.doc ""]
  | NEVER [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec resource_target_definition = {
  requires_recreation : requires_recreation option;
      [@ocaml.doc
        "If the attribute is [Properties], indicates whether a change to this property causes the \
         resource to be re-created."]
  name : property_name option;
      [@ocaml.doc
        "If the attribute is [Properties], the value is the name of the property. Otherwise, the \
         value is null."]
  attribute : resource_attribute option; [@ocaml.doc "The attribute to be changed."]
}
[@@ocaml.doc "Information about a change to a resource attribute."]

type nonrec resource_in_use_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "A resource that is currently in use. Ensure that the resource is not in use and retry the \
   operation."]

type nonrec resource_id = string [@@ocaml.doc ""]

type nonrec resource_detail_id = string [@@ocaml.doc ""]

type nonrec resource_detail_ar_n = string [@@ocaml.doc ""]

type nonrec resource_detail_name = string [@@ocaml.doc ""]

type nonrec resource_detail_description = string [@@ocaml.doc ""]

type nonrec resource_detail_created_time = Smaws_Lib.CoreTypes.Timestamp.t [@@ocaml.doc ""]

type nonrec resource_detail = {
  created_time : resource_detail_created_time option;
      [@ocaml.doc "The creation time of the resource."]
  description : resource_detail_description option; [@ocaml.doc "The description of the resource."]
  name : resource_detail_name option; [@ocaml.doc "The name of the resource."]
  ar_n : resource_detail_ar_n option; [@ocaml.doc "The ARN of the resource."]
  id : resource_detail_id option; [@ocaml.doc "The identifier of the resource."]
}
[@@ocaml.doc "Information about a resource."]

type nonrec resource_details = resource_detail list [@@ocaml.doc ""]

type nonrec change_action = REMOVE [@ocaml.doc ""] | MODIFY [@ocaml.doc ""] | ADD [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec logical_resource_id = string [@@ocaml.doc ""]

type nonrec physical_resource_id = string [@@ocaml.doc ""]

type nonrec plan_resource_type = string [@@ocaml.doc ""]

type nonrec replacement =
  | CONDITIONAL [@ocaml.doc ""]
  | FALSE [@ocaml.doc ""]
  | TRUE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec evaluation_type = DYNAMIC [@ocaml.doc ""] | STATIC [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec causing_entity = string [@@ocaml.doc ""]

type nonrec resource_change_detail = {
  causing_entity : causing_entity option;
      [@ocaml.doc "The ID of the entity that caused the change."]
  evaluation : evaluation_type option;
      [@ocaml.doc
        "For static evaluations, the value of the resource attribute will change and the new value \
         is known. For dynamic evaluations, the value might change, and any new value will be \
         determined when the plan is updated."]
  target : resource_target_definition option;
      [@ocaml.doc "Information about the resource attribute to be modified."]
}
[@@ocaml.doc "Information about a change to a resource attribute."]

type nonrec resource_change_details = resource_change_detail list [@@ocaml.doc ""]

type nonrec resource_change = {
  details : resource_change_details option; [@ocaml.doc "Information about the resource changes."]
  scope : scope option; [@ocaml.doc "The change scope."]
  replacement : replacement option;
      [@ocaml.doc
        "If the change type is [Modify], indicates whether the existing resource is deleted and \
         replaced with a new one."]
  resource_type : plan_resource_type option; [@ocaml.doc "The type of resource."]
  physical_resource_id : physical_resource_id option;
      [@ocaml.doc "The ID of the resource, if it was already created."]
  logical_resource_id : logical_resource_id option;
      [@ocaml.doc "The ID of the resource, as defined in the CloudFormation template."]
  action : change_action option; [@ocaml.doc "The change action."]
}
[@@ocaml.doc "Information about a resource change that will occur when a plan is executed."]

type nonrec resource_changes = resource_change list [@@ocaml.doc ""]

type nonrec reject_portfolio_share_output = unit [@@ocaml.doc ""]

type nonrec portfolio_share_type =
  | AWS_ORGANIZATIONS [@ocaml.doc ""]
  | AWS_SERVICECATALOG [@ocaml.doc ""]
  | IMPORTED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec reject_portfolio_share_input = {
  portfolio_share_type : portfolio_share_type option;
      [@ocaml.doc
        "The type of shared portfolios to reject. The default is to reject imported portfolios.\n\n\
        \ \n\
         {ul {- [AWS_ORGANIZATIONS] - Reject portfolios shared by the management account of your \
         organization.} {- [IMPORTED] - Reject imported portfolios.} {- [AWS_SERVICECATALOG] - Not \
         supported. (Throws ResourceNotFoundException.)}}\n\
        \ For example, [aws servicecatalog reject-portfolio-share --portfolio-id \
         \"port-2qwzkwxt3y5fk\" --portfolio-share-type AWS_ORGANIZATIONS]"]
  portfolio_id : id; [@ocaml.doc "The portfolio identifier."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec output_key = string [@@ocaml.doc ""]

type nonrec output_value = string [@@ocaml.doc ""]

type nonrec description = string [@@ocaml.doc ""]

type nonrec record_output = {
  description : description option; [@ocaml.doc "The description of the output."]
  output_value : output_value option; [@ocaml.doc "The output value."]
  output_key : output_key option; [@ocaml.doc "The output key."]
}
[@@ocaml.doc
  "The output for the product created as the result of a request. For example, the output for a \
   CloudFormation-backed product that creates an S3 bucket would include the S3 bucket URL."]

type nonrec record_outputs = record_output list [@@ocaml.doc ""]

type nonrec record_details = record_detail list [@@ocaml.doc ""]

type nonrec provisioning_preferences = {
  stack_set_max_concurrency_percentage : stack_set_max_concurrency_percentage option;
      [@ocaml.doc
        "The maximum percentage of accounts in which to perform this operation at one time.\n\n\
        \ When calculating the number of accounts based on the specified percentage, Service \
         Catalog rounds down to the next whole number. This is true except in cases where rounding \
         down would result is zero. In this case, Service Catalog sets the number as [1] instead.\n\n\
        \ Note that this setting lets you specify the maximum for operations. For large \
         deployments, under certain circumstances the actual number of accounts acted upon \
         concurrently may be lower due to service throttling.\n\n\
        \ Applicable only to a [CFN_STACKSET] provisioned product type.\n\n\
        \ Conditional: You must specify either [StackSetMaxConcurrentCount] or \
         [StackSetMaxConcurrentPercentage], but not both."]
  stack_set_max_concurrency_count : stack_set_max_concurrency_count option;
      [@ocaml.doc
        "The maximum number of accounts in which to perform this operation at one time. This is \
         dependent on the value of \
         {!type-provisioning_preferences.stack_set_failure_tolerance_count}. \
         [StackSetMaxConcurrentCount] is at most one more than the \
         {!type-provisioning_preferences.stack_set_failure_tolerance_count}.\n\n\
        \ Note that this setting lets you specify the maximum for operations. For large \
         deployments, under certain circumstances the actual number of accounts acted upon \
         concurrently may be lower due to service throttling.\n\n\
        \ Applicable only to a [CFN_STACKSET] provisioned product type.\n\n\
        \ Conditional: You must specify either [StackSetMaxConcurrentCount] or \
         [StackSetMaxConcurrentPercentage], but not both."]
  stack_set_failure_tolerance_percentage : stack_set_failure_tolerance_percentage option;
      [@ocaml.doc
        "The percentage of accounts, per Region, for which this stack operation can fail before \
         Service Catalog stops the operation in that Region. If the operation is stopped in a \
         Region, Service Catalog doesn't attempt the operation in any subsequent Regions.\n\n\
        \ When calculating the number of accounts based on the specified percentage, Service \
         Catalog rounds down to the next whole number.\n\n\
        \ Applicable only to a [CFN_STACKSET] provisioned product type.\n\n\
        \ Conditional: You must specify either \
         {!type-provisioning_preferences.stack_set_failure_tolerance_count} or \
         {!type-provisioning_preferences.stack_set_failure_tolerance_percentage}, but not both."]
  stack_set_failure_tolerance_count : stack_set_failure_tolerance_count option;
      [@ocaml.doc
        "The number of accounts, per Region, for which this operation can fail before Service \
         Catalog stops the operation in that Region. If the operation is stopped in a Region, \
         Service Catalog doesn't attempt the operation in any subsequent Regions.\n\n\
        \ Applicable only to a [CFN_STACKSET] provisioned product type.\n\n\
        \ Conditional: You must specify either \
         {!type-provisioning_preferences.stack_set_failure_tolerance_count} or \
         {!type-provisioning_preferences.stack_set_failure_tolerance_percentage}, but not both.\n\n\
        \ The default value is [0] if no value is specified."]
  stack_set_regions : stack_set_regions option;
      [@ocaml.doc
        "One or more Amazon Web Services Regions where the provisioned product will be available.\n\n\
        \ Applicable only to a [CFN_STACKSET] provisioned product type.\n\n\
        \ The specified Regions should be within the list of Regions from the [STACKSET] \
         constraint. To get the list of Regions in the [STACKSET] constraint, use the \
         [DescribeProvisioningParameters] operation.\n\n\
        \ If no values are specified, the default value is all Regions from the [STACKSET] \
         constraint."]
  stack_set_accounts : stack_set_accounts option;
      [@ocaml.doc
        "One or more Amazon Web Services accounts where the provisioned product will be available.\n\n\
        \ Applicable only to a [CFN_STACKSET] provisioned product type.\n\n\
        \ The specified accounts should be within the list of accounts from the [STACKSET] \
         constraint. To get the list of accounts in the [STACKSET] constraint, use the \
         [DescribeProvisioningParameters] operation.\n\n\
        \ If no values are specified, the default value is all acounts from the [STACKSET] \
         constraint."]
}
[@@ocaml.doc
  "The user-defined preferences that will be applied when updating a provisioned product. Not all \
   preferences are applicable to all provisioned product type\n\n\
  \ One or more Amazon Web Services accounts that will have access to the provisioned product.\n\n\
  \ Applicable only to a [CFN_STACKSET] provisioned product type.\n\n\
  \ The Amazon Web Services accounts specified should be within the list of accounts in the \
   [STACKSET] constraint. To get the list of accounts in the [STACKSET] constraint, use the \
   [DescribeProvisioningParameters] operation.\n\n\
  \ If no values are specified, the default value is all accounts from the [STACKSET] constraint."]

type nonrec provisioning_parameter = {
  value : parameter_value option; [@ocaml.doc "The parameter value."]
  key : parameter_key option; [@ocaml.doc "The parameter key."]
}
[@@ocaml.doc "Information about a parameter used to provision a product."]

type nonrec provisioning_parameters = provisioning_parameter list [@@ocaml.doc ""]

type nonrec provisioning_artifact_created_time = Smaws_Lib.CoreTypes.Timestamp.t [@@ocaml.doc ""]

type nonrec provisioning_artifact = {
  guidance : provisioning_artifact_guidance option;
      [@ocaml.doc
        "Information set by the administrator to provide guidance to end users about which \
         provisioning artifacts to use."]
  created_time : provisioning_artifact_created_time option;
      [@ocaml.doc "The UTC time stamp of the creation time."]
  description : provisioning_artifact_description option;
      [@ocaml.doc "The description of the provisioning artifact."]
  name : provisioning_artifact_name option; [@ocaml.doc "The name of the provisioning artifact."]
  id : id option; [@ocaml.doc "The identifier of the provisioning artifact."]
}
[@@ocaml.doc
  "Information about a provisioning artifact. A provisioning artifact is also known as a product \
   version."]

type nonrec provisioning_artifacts = provisioning_artifact list [@@ocaml.doc ""]

type nonrec provisioning_artifact_view = {
  provisioning_artifact : provisioning_artifact option;
      [@ocaml.doc
        "Information about a provisioning artifact. A provisioning artifact is also known as a \
         product version."]
  product_view_summary : product_view_summary option;
      [@ocaml.doc "Summary information about a product view."]
}
[@@ocaml.doc
  "An object that contains summary information about a product view and a provisioning artifact."]

type nonrec provisioning_artifact_views = provisioning_artifact_view list [@@ocaml.doc ""]

type nonrec provisioning_artifact_summary = {
  provisioning_artifact_metadata : provisioning_artifact_info option;
      [@ocaml.doc
        "The metadata for the provisioning artifact. This is used with Amazon Web Services \
         Marketplace products."]
  created_time : provisioning_artifact_created_time option;
      [@ocaml.doc "The UTC time stamp of the creation time."]
  description : provisioning_artifact_description option;
      [@ocaml.doc "The description of the provisioning artifact."]
  name : provisioning_artifact_name option; [@ocaml.doc "The name of the provisioning artifact."]
  id : id option; [@ocaml.doc "The identifier of the provisioning artifact."]
}
[@@ocaml.doc
  "Summary information about a provisioning artifact (also known as a version) for a product."]

type nonrec provisioning_artifact_summaries = provisioning_artifact_summary list [@@ocaml.doc ""]

type nonrec disable_template_validation = bool [@@ocaml.doc ""]

type nonrec provisioning_artifact_properties = {
  disable_template_validation : disable_template_validation option;
      [@ocaml.doc
        "If set to true, Service Catalog stops validating the specified provisioning artifact even \
         if it is invalid. \n\n\
        \ Service Catalog does not support template validation for the [TERRAFORM_OS] product type."]
  type_ : provisioning_artifact_type option;
      [@ocaml.doc
        "The type of provisioning artifact.\n\n\
        \ \n\
         {ul {- [CLOUD_FORMATION_TEMPLATE] - CloudFormation template} {- [TERRAFORM_OPEN_SOURCE] - \
         Terraform Open Source configuration file} {- [TERRAFORM_CLOUD] - Terraform Cloud \
         configuration file} {- [EXTERNAL] - External configuration file}}"]
  info : provisioning_artifact_info option;
      [@ocaml.doc
        "Specify the template source with one of the following options, but not both. Keys \
         accepted: \\[ [LoadTemplateFromURL], [ImportFromPhysicalId] \\]\n\n\
        \ The URL of the CloudFormation template in Amazon S3 or GitHub in JSON format. Specify \
         the URL in JSON format as follows:\n\n\
        \  [\"LoadTemplateFromURL\": \
         \"https://s3.amazonaws.com/cf-templates-ozkq9d3hgiq2-us-east-1/...\"] \n\n\
        \  [ImportFromPhysicalId]: The physical id of the resource that contains the template. \
         Currently only supports CloudFormation stack arn. Specify the physical id in JSON format \
         as follows: [ImportFromPhysicalId: \
         \226\128\156arn:aws:cloudformation:\\[us-east-1\\]:\\[accountId\\]:stack/\\[StackName\\]/\\[resourceId\\]]"]
  description : provisioning_artifact_description option;
      [@ocaml.doc
        "The description of the provisioning artifact, including how it differs from the previous \
         provisioning artifact."]
  name : provisioning_artifact_name option;
      [@ocaml.doc
        "The name of the provisioning artifact (for example, v1 v2beta). No spaces are allowed."]
}
[@@ocaml.doc "Information about a provisioning artifact (also known as a version) for a product."]

type nonrec provisioning_artifact_preferences = {
  stack_set_regions : stack_set_regions option;
      [@ocaml.doc
        "One or more Amazon Web Services Regions where stack instances are deployed from the stack \
         set. These Regions can be scoped in [ProvisioningPreferences$StackSetRegions] and \
         [UpdateProvisioningPreferences$StackSetRegions].\n\n\
        \ Applicable only to a [CFN_STACKSET] provisioned product type."]
  stack_set_accounts : stack_set_accounts option;
      [@ocaml.doc
        "One or more Amazon Web Services accounts where stack instances are deployed from the \
         stack set. These accounts can be scoped in [ProvisioningPreferences$StackSetAccounts] and \
         [UpdateProvisioningPreferences$StackSetAccounts].\n\n\
        \ Applicable only to a [CFN_STACKSET] provisioned product type."]
}
[@@ocaml.doc
  "The user-defined preferences that will be applied during product provisioning, unless \
   overridden by {!type-provisioning_preferences} or {!type-update_provisioning_preferences}.\n\n\
  \ For more information on maximum concurrent accounts and failure tolerance, see {{: \
   https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-concepts.html#stackset-ops-options \
   }Stack set operation options} in the {i CloudFormation User Guide}."]

type nonrec default_value = string [@@ocaml.doc ""]

type nonrec parameter_type = string [@@ocaml.doc ""]

type nonrec no_echo = bool [@@ocaml.doc ""]

type nonrec allowed_values = string_ list [@@ocaml.doc ""]

type nonrec parameter_constraints = {
  min_value : string_ option;
      [@ocaml.doc
        "A numeric value that determines the smallest numeric value you want to allow for [Number] \
         types."]
  max_value : string_ option;
      [@ocaml.doc
        "A numeric value that determines the largest numeric value you want to allow for [Number] \
         types."]
  min_length : string_ option;
      [@ocaml.doc
        "An integer value that determines the smallest number of characters you want to allow for \
         {!type-string_} types."]
  max_length : string_ option;
      [@ocaml.doc
        "An integer value that determines the largest number of characters you want to allow for \
         {!type-string_} types."]
  constraint_description : string_ option;
      [@ocaml.doc
        "A string that explains a constraint when the constraint is violated. For example, without \
         a constraint description, a parameter that has an allowed pattern of [\\[A-Za-z0-9\\]+] \
         displays the following error message when the user specifies an invalid value:\n\n\
        \  [Malformed input-Parameter MyParameter must match pattern \\[A-Za-z0-9\\]+] \n\n\
        \ By adding a constraint description, such as must only contain letters (uppercase and \
         lowercase) and numbers, you can display the following customized error message:\n\n\
        \  [Malformed input-Parameter MyParameter must only contain uppercase and lowercase \
         letters and numbers.]"]
  allowed_pattern : string_ option;
      [@ocaml.doc
        "A regular expression that represents the patterns that allow for {!type-string_} types. \
         The pattern must match the entire parameter value provided."]
  allowed_values : allowed_values option;
      [@ocaml.doc "The values that the administrator has allowed for the parameter."]
}
[@@ocaml.doc "The constraints that the administrator has put on the parameter."]

type nonrec provisioning_artifact_parameter = {
  parameter_constraints : parameter_constraints option;
      [@ocaml.doc "Constraints that the administrator has put on a parameter."]
  description : description option; [@ocaml.doc "The description of the parameter."]
  is_no_echo : no_echo option;
      [@ocaml.doc
        "If this value is true, the value for this parameter is obfuscated from view when the \
         parameter is retrieved. This parameter is used to hide sensitive information."]
  parameter_type : parameter_type option; [@ocaml.doc "The parameter type."]
  default_value : default_value option; [@ocaml.doc "The default value."]
  parameter_key : parameter_key option; [@ocaml.doc "The parameter key."]
}
[@@ocaml.doc "Information about a parameter used to provision a product."]

type nonrec provisioning_artifact_parameters = provisioning_artifact_parameter list [@@ocaml.doc ""]

type nonrec provisioning_artifact_output_key = string [@@ocaml.doc ""]

type nonrec output_description = string [@@ocaml.doc ""]

type nonrec provisioning_artifact_output = {
  description : output_description option;
      [@ocaml.doc "Description of the provisioning artifact output key."]
  key : provisioning_artifact_output_key option; [@ocaml.doc "The provisioning artifact output key."]
}
[@@ocaml.doc "Provisioning artifact output."]

type nonrec provisioning_artifact_outputs = provisioning_artifact_output list [@@ocaml.doc ""]

type nonrec provisioning_artifact_details = provisioning_artifact_detail list [@@ocaml.doc ""]

type nonrec provisioned_product_plan_name = string [@@ocaml.doc ""]

type nonrec provisioned_product_plan_type = CLOUDFORMATION [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec provisioned_product_plan_summary = {
  provisioning_artifact_id : id option; [@ocaml.doc "The identifier of the provisioning artifact."]
  plan_type : provisioned_product_plan_type option; [@ocaml.doc "The plan type."]
  provision_product_name : provisioned_product_name option;
      [@ocaml.doc "The user-friendly name of the provisioned product."]
  provision_product_id : id option; [@ocaml.doc "The product identifier."]
  plan_id : id option; [@ocaml.doc "The plan identifier."]
  plan_name : provisioned_product_plan_name option; [@ocaml.doc "The name of the plan."]
}
[@@ocaml.doc "Summary information about a plan."]

type nonrec provisioned_product_plans = provisioned_product_plan_summary list [@@ocaml.doc ""]

type nonrec provisioned_product_plan_status =
  | EXECUTE_FAILED [@ocaml.doc ""]
  | EXECUTE_SUCCESS [@ocaml.doc ""]
  | EXECUTE_IN_PROGRESS [@ocaml.doc ""]
  | CREATE_FAILED [@ocaml.doc ""]
  | CREATE_SUCCESS [@ocaml.doc ""]
  | CREATE_IN_PROGRESS [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec notification_arn = string [@@ocaml.doc ""]

type nonrec notification_arns = notification_arn list [@@ocaml.doc ""]

type nonrec provisioned_product_plan_details = {
  status_message : status_message option; [@ocaml.doc "The status message."]
  tags : tags option; [@ocaml.doc "One or more tags."]
  provisioning_parameters : update_provisioning_parameters option;
      [@ocaml.doc
        "Parameters specified by the administrator that are required for provisioning the product."]
  notification_arns : notification_arns option;
      [@ocaml.doc
        "Passed to CloudFormation. The SNS topic ARNs to which to publish stack-related events."]
  updated_time : updated_time option;
      [@ocaml.doc "The UTC time stamp when the plan was last updated."]
  status : provisioned_product_plan_status option; [@ocaml.doc "The status."]
  provisioning_artifact_id : id option; [@ocaml.doc "The identifier of the provisioning artifact."]
  plan_type : provisioned_product_plan_type option; [@ocaml.doc "The plan type."]
  provision_product_name : provisioned_product_name option;
      [@ocaml.doc "The user-friendly name of the provisioned product."]
  provision_product_id : id option; [@ocaml.doc "The product identifier."]
  plan_id : id option; [@ocaml.doc "The plan identifier."]
  plan_name : provisioned_product_plan_name option; [@ocaml.doc "The name of the plan."]
  product_id : id option; [@ocaml.doc "The product identifier."]
  path_id : id option;
      [@ocaml.doc
        "The path identifier of the product. This value is optional if the product has a default \
         path, and required if the product has more than one path. To list the paths for a \
         product, use [ListLaunchPaths]."]
  created_time : created_time option; [@ocaml.doc "The UTC time stamp of the creation time."]
}
[@@ocaml.doc "Information about a plan."]

type nonrec provision_product_output = {
  record_detail : record_detail option;
      [@ocaml.doc "Information about the result of provisioning the product."]
}
[@@ocaml.doc ""]

type nonrec provision_product_input = {
  provision_token : idempotency_token;
      [@ocaml.doc "An idempotency token that uniquely identifies the provisioning request."]
  notification_arns : notification_arns option;
      [@ocaml.doc
        "Passed to CloudFormation. The SNS topic ARNs to which to publish stack-related events."]
  tags : tags option; [@ocaml.doc "One or more tags."]
  provisioning_preferences : provisioning_preferences option;
      [@ocaml.doc
        "An object that contains information about the provisioning preferences for a stack set."]
  provisioning_parameters : provisioning_parameters option;
      [@ocaml.doc
        "Parameters specified by the administrator that are required for provisioning the product."]
  provisioned_product_name : provisioned_product_name;
      [@ocaml.doc
        "A user-friendly name for the provisioned product. This value must be unique for the \
         Amazon Web Services account and cannot be updated after the product is provisioned."]
  path_name : portfolio_display_name option;
      [@ocaml.doc "The name of the path. You must provide the name or ID, but not both."]
  path_id : id option;
      [@ocaml.doc
        "The path identifier of the product. This value is optional if the product has a default \
         path, and required if the product has more than one path. To list the paths for a \
         product, use [ListLaunchPaths]. You must provide the name or ID, but not both."]
  provisioning_artifact_name : provisioning_artifact_name option;
      [@ocaml.doc
        "The name of the provisioning artifact. You must provide the name or ID, but not both."]
  provisioning_artifact_id : id option;
      [@ocaml.doc
        "The identifier of the provisioning artifact. You must provide the name or ID, but not \
         both."]
  product_name : product_view_name option;
      [@ocaml.doc "The name of the product. You must provide the name or ID, but not both."]
  product_id : id option;
      [@ocaml.doc "The product identifier. You must provide the name or ID, but not both."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec product_arn = string [@@ocaml.doc ""]

type nonrec principal_ar_n = string [@@ocaml.doc ""]

type nonrec principal_type = IAM_PATTERN [@ocaml.doc ""] | IAM [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec principal = {
  principal_type : principal_type option;
      [@ocaml.doc
        "The principal type. The supported value is [IAM] if you use a fully defined ARN, or \
         [IAM_PATTERN] if you use an ARN with no [accountID], with or without wildcard characters."]
  principal_ar_n : principal_ar_n option;
      [@ocaml.doc
        "The ARN of the principal (user, role, or group). This field allows for an ARN with no \
         [accountID], with or without wildcard characters if the {!type-principal.principal_type} \
         is an [IAM_PATTERN]. \n\n\
        \ For more information, review {{: \
         https://docs.aws.amazon.com/cli/latest/reference/servicecatalog/associate-principal-with-portfolio.html#options \
         }associate-principal-with-portfolio} in the Amazon Web Services CLI Command Reference."]
}
[@@ocaml.doc "Information about a principal."]

type nonrec principals = principal list [@@ocaml.doc ""]

type nonrec describe_portfolio_share_type =
  | ORGANIZATION_MEMBER_ACCOUNT [@ocaml.doc ""]
  | ORGANIZATIONAL_UNIT [@ocaml.doc ""]
  | ORGANIZATION [@ocaml.doc ""]
  | ACCOUNT [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec boolean_ = bool [@@ocaml.doc ""]

type nonrec portfolio_share_detail = {
  share_principals : boolean_ option;
      [@ocaml.doc
        "Indicates if {!type-principal} sharing is enabled or disabled for the portfolio share."]
  share_tag_options : boolean_ option;
      [@ocaml.doc
        "Indicates whether TagOptions sharing is enabled or disabled for the portfolio share."]
  accepted : boolean_ option;
      [@ocaml.doc
        "Indicates whether the shared portfolio is imported by the recipient account. If the \
         recipient is in an organization node, the share is automatically imported, and the field \
         is always set to true."]
  type_ : describe_portfolio_share_type option; [@ocaml.doc "The type of the portfolio share."]
  principal_id : id option;
      [@ocaml.doc
        "The identifier of the recipient entity that received the portfolio share. The recipient \
         entity can be one of the following:\n\n\
        \ 1. An external account.\n\n\
        \ 2. An organziation member account.\n\n\
        \ 3. An organzational unit (OU).\n\n\
        \ 4. The organization itself. (This shares with every account in the organization)."]
}
[@@ocaml.doc "Information about the portfolio share."]

type nonrec portfolio_share_details = portfolio_share_detail list [@@ocaml.doc ""]

type nonrec portfolio_name = string [@@ocaml.doc ""]

type nonrec portfolio_details = portfolio_detail list [@@ocaml.doc ""]

type nonrec output_keys = output_key list [@@ocaml.doc ""]

type nonrec organization_nodes = organization_node list [@@ocaml.doc ""]

type nonrec notify_update_provisioned_product_engine_workflow_result_output = unit [@@ocaml.doc ""]

type nonrec engine_workflow_token = string [@@ocaml.doc ""]

type nonrec engine_workflow_status = FAILED [@ocaml.doc ""] | SUCCEEDED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec engine_workflow_failure_reason = string [@@ocaml.doc ""]

type nonrec notify_update_provisioned_product_engine_workflow_result_input = {
  idempotency_token : idempotency_token;
      [@ocaml.doc "The idempotency token that identifies the update engine execution."]
  outputs : record_outputs option; [@ocaml.doc "The output of the update engine execution."]
  failure_reason : engine_workflow_failure_reason option;
      [@ocaml.doc "The reason why the update engine execution failed."]
  status : engine_workflow_status; [@ocaml.doc "The status of the update engine execution."]
  record_id : id; [@ocaml.doc "The identifier of the record."]
  workflow_token : engine_workflow_token;
      [@ocaml.doc
        "The encrypted contents of the update engine execution payload that Service Catalog sends \
         after the Terraform product update workflow starts."]
}
[@@ocaml.doc ""]

type nonrec notify_terminate_provisioned_product_engine_workflow_result_output = unit
[@@ocaml.doc ""]

type nonrec notify_terminate_provisioned_product_engine_workflow_result_input = {
  idempotency_token : idempotency_token;
      [@ocaml.doc "The idempotency token that identifies the terminate engine execution."]
  failure_reason : engine_workflow_failure_reason option;
      [@ocaml.doc "The reason why the terminate engine execution failed."]
  status : engine_workflow_status; [@ocaml.doc "The status of the terminate engine execution."]
  record_id : id; [@ocaml.doc "The identifier of the record."]
  workflow_token : engine_workflow_token;
      [@ocaml.doc
        "The encrypted contents of the terminate engine execution payload that Service Catalog \
         sends after the Terraform product terminate workflow starts."]
}
[@@ocaml.doc ""]

type nonrec notify_provision_product_engine_workflow_result_output = unit [@@ocaml.doc ""]

type nonrec engine_workflow_resource_identifier = {
  unique_tag : unique_tag_resource_identifier option;
      [@ocaml.doc
        "The unique key-value pair for a tag that identifies provisioned product resources."]
}
[@@ocaml.doc "The ID for the provisioned product resources that are part of a resource group."]

type nonrec notify_provision_product_engine_workflow_result_input = {
  idempotency_token : idempotency_token;
      [@ocaml.doc "The idempotency token that identifies the provisioning engine execution."]
  outputs : record_outputs option; [@ocaml.doc "The output of the provisioning engine execution."]
  resource_identifier : engine_workflow_resource_identifier option;
      [@ocaml.doc "The ID for the provisioned product resources that are part of a resource group."]
  failure_reason : engine_workflow_failure_reason option;
      [@ocaml.doc "The reason why the provisioning engine execution failed."]
  status : engine_workflow_status; [@ocaml.doc "The status of the provisioning engine execution."]
  record_id : id; [@ocaml.doc "The identifier of the record."]
  workflow_token : engine_workflow_token;
      [@ocaml.doc
        "The encrypted contents of the provisioning engine execution payload that Service Catalog \
         sends after the Terraform product provisioning workflow starts."]
}
[@@ocaml.doc ""]

type nonrec list_tag_options_output = {
  page_token : page_token option;
      [@ocaml.doc
        "The page token for the next set of results. To retrieve the first set of results, use \
         null."]
  tag_option_details : tag_option_details option; [@ocaml.doc "Information about the TagOptions."]
}
[@@ocaml.doc ""]

type nonrec list_tag_options_filters = {
  active : tag_option_active option; [@ocaml.doc "The active state."]
  value : tag_option_value option; [@ocaml.doc "The TagOption value."]
  key : tag_option_key option; [@ocaml.doc "The TagOption key."]
}
[@@ocaml.doc "Filters to use when listing TagOptions."]

type nonrec list_tag_options_input = {
  page_token : page_token option;
      [@ocaml.doc
        "The page token for the next set of results. To retrieve the first set of results, use \
         null."]
  page_size : page_size option; [@ocaml.doc "The maximum number of items to return with this call."]
  filters : list_tag_options_filters option;
      [@ocaml.doc
        "The search filters. If no search filters are specified, the output includes all \
         TagOptions."]
}
[@@ocaml.doc ""]

type nonrec list_stack_instances_for_provisioned_product_output = {
  next_page_token : page_token option;
      [@ocaml.doc
        "The page token to use to retrieve the next set of results. If there are no additional \
         results, this value is null."]
  stack_instances : stack_instances option; [@ocaml.doc "List of stack instances."]
}
[@@ocaml.doc ""]

type nonrec list_stack_instances_for_provisioned_product_input = {
  page_size : page_size option; [@ocaml.doc "The maximum number of items to return with this call."]
  page_token : page_token option;
      [@ocaml.doc
        "The page token for the next set of results. To retrieve the first set of results, use \
         null."]
  provisioned_product_id : id; [@ocaml.doc "The identifier of the provisioned product."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec list_service_actions_output = {
  next_page_token : page_token option;
      [@ocaml.doc
        "The page token to use to retrieve the next set of results. If there are no additional \
         results, this value is null."]
  service_action_summaries : service_action_summaries option;
      [@ocaml.doc
        "An object containing information about the service actions associated with the \
         provisioning artifact."]
}
[@@ocaml.doc ""]

type nonrec list_service_actions_input = {
  page_token : page_token option;
      [@ocaml.doc
        "The page token for the next set of results. To retrieve the first set of results, use \
         null."]
  page_size : page_size option; [@ocaml.doc "The maximum number of items to return with this call."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec list_service_actions_for_provisioning_artifact_output = {
  next_page_token : page_token option;
      [@ocaml.doc
        "The page token to use to retrieve the next set of results. If there are no additional \
         results, this value is null."]
  service_action_summaries : service_action_summaries option;
      [@ocaml.doc
        "An object containing information about the self-service actions associated with the \
         provisioning artifact."]
}
[@@ocaml.doc ""]

type nonrec list_service_actions_for_provisioning_artifact_input = {
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
  page_token : page_token option;
      [@ocaml.doc
        "The page token for the next set of results. To retrieve the first set of results, use \
         null."]
  page_size : page_size option; [@ocaml.doc "The maximum number of items to return with this call."]
  provisioning_artifact_id : id;
      [@ocaml.doc "The identifier of the provisioning artifact. For example, [pa-4abcdjnxjj6ne]."]
  product_id : id; [@ocaml.doc "The product identifier. For example, [prod-abcdzk7xy33qa]."]
}
[@@ocaml.doc ""]

type nonrec list_resources_for_tag_option_output = {
  page_token : page_token option;
      [@ocaml.doc
        "The page token for the next set of results. To retrieve the first set of results, use \
         null."]
  resource_details : resource_details option; [@ocaml.doc "Information about the resources."]
}
[@@ocaml.doc ""]

type nonrec list_resources_for_tag_option_input = {
  page_token : page_token option;
      [@ocaml.doc
        "The page token for the next set of results. To retrieve the first set of results, use \
         null."]
  page_size : page_size option; [@ocaml.doc "The maximum number of items to return with this call."]
  resource_type : resource_type option;
      [@ocaml.doc "The resource type.\n\n \n{ul {- [Portfolio]} {- [Product]}}"]
  tag_option_id : tag_option_id; [@ocaml.doc "The TagOption identifier."]
}
[@@ocaml.doc ""]

type nonrec list_record_history_search_filter = {
  value : search_filter_value option; [@ocaml.doc "The filter value."]
  key : search_filter_key option;
      [@ocaml.doc
        "The filter key.\n\n\
        \ \n\
         {ul {- [product] - Filter results based on the specified product identifier.} {- \
         [provisionedproduct] - Filter results based on the provisioned product identifier.}}"]
}
[@@ocaml.doc "The search filter to use when listing history records."]

type nonrec list_record_history_output = {
  next_page_token : page_token option;
      [@ocaml.doc
        "The page token to use to retrieve the next set of results. If there are no additional \
         results, this value is null."]
  record_details : record_details option; [@ocaml.doc "The records, in reverse chronological order."]
}
[@@ocaml.doc ""]

type nonrec list_record_history_input = {
  page_token : page_token option;
      [@ocaml.doc
        "The page token for the next set of results. To retrieve the first set of results, use \
         null."]
  page_size : page_size option; [@ocaml.doc "The maximum number of items to return with this call."]
  search_filter : list_record_history_search_filter option;
      [@ocaml.doc "The search filter to scope the results."]
  access_level_filter : access_level_filter option;
      [@ocaml.doc "The access level to use to obtain results. The default is [User]."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec list_provisioning_artifacts_output = {
  next_page_token : page_token option;
      [@ocaml.doc
        "The page token to use to retrieve the next set of results. If there are no additional \
         results, this value is null."]
  provisioning_artifact_details : provisioning_artifact_details option;
      [@ocaml.doc "Information about the provisioning artifacts."]
}
[@@ocaml.doc ""]

type nonrec list_provisioning_artifacts_input = {
  product_id : id; [@ocaml.doc "The product identifier."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec list_provisioning_artifacts_for_service_action_output = {
  next_page_token : page_token option;
      [@ocaml.doc
        "The page token to use to retrieve the next set of results. If there are no additional \
         results, this value is null."]
  provisioning_artifact_views : provisioning_artifact_views option;
      [@ocaml.doc
        "An array of objects with information about product views and provisioning artifacts."]
}
[@@ocaml.doc ""]

type nonrec list_provisioning_artifacts_for_service_action_input = {
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
  page_token : page_token option;
      [@ocaml.doc
        "The page token for the next set of results. To retrieve the first set of results, use \
         null."]
  page_size : page_size option; [@ocaml.doc "The maximum number of items to return with this call."]
  service_action_id : id;
      [@ocaml.doc "The self-service action identifier. For example, [act-fs7abcd89wxyz]."]
}
[@@ocaml.doc ""]

type nonrec list_provisioned_product_plans_output = {
  next_page_token : page_token option;
      [@ocaml.doc
        "The page token to use to retrieve the next set of results. If there are no additional \
         results, this value is null."]
  provisioned_product_plans : provisioned_product_plans option;
      [@ocaml.doc "Information about the plans."]
}
[@@ocaml.doc ""]

type nonrec list_provisioned_product_plans_input = {
  access_level_filter : access_level_filter option;
      [@ocaml.doc "The access level to use to obtain results. The default is [User]."]
  page_token : page_token option;
      [@ocaml.doc
        "The page token for the next set of results. To retrieve the first set of results, use \
         null."]
  page_size : page_size option; [@ocaml.doc "The maximum number of items to return with this call."]
  provision_product_id : id option; [@ocaml.doc "The product identifier."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec list_principals_for_portfolio_output = {
  next_page_token : page_token option;
      [@ocaml.doc
        "The page token to use to retrieve the next set of results. If there are no additional \
         results, this value is null."]
  principals : principals option;
      [@ocaml.doc
        "The {!type-principal_ar_n}s and corresponding {!type-principal_type}s associated with the \
         portfolio."]
}
[@@ocaml.doc ""]

type nonrec list_principals_for_portfolio_input = {
  page_token : page_token option;
      [@ocaml.doc
        "The page token for the next set of results. To retrieve the first set of results, use \
         null."]
  page_size : page_size option; [@ocaml.doc "The maximum number of items to return with this call."]
  portfolio_id : id; [@ocaml.doc "The portfolio identifier."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec list_portfolios_output = {
  next_page_token : page_token option;
      [@ocaml.doc
        "The page token to use to retrieve the next set of results. If there are no additional \
         results, this value is null."]
  portfolio_details : portfolio_details option; [@ocaml.doc "Information about the portfolios."]
}
[@@ocaml.doc ""]

type nonrec list_portfolios_input = {
  page_size : page_size_max100 option;
      [@ocaml.doc "The maximum number of items to return with this call."]
  page_token : page_token option;
      [@ocaml.doc
        "The page token for the next set of results. To retrieve the first set of results, use \
         null."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec list_portfolios_for_product_output = {
  next_page_token : page_token option;
      [@ocaml.doc
        "The page token to use to retrieve the next set of results. If there are no additional \
         results, this value is null."]
  portfolio_details : portfolio_details option; [@ocaml.doc "Information about the portfolios."]
}
[@@ocaml.doc ""]

type nonrec list_portfolios_for_product_input = {
  page_size : page_size_max100 option;
      [@ocaml.doc "The maximum number of items to return with this call."]
  page_token : page_token option;
      [@ocaml.doc
        "The page token for the next set of results. To retrieve the first set of results, use \
         null."]
  product_id : id; [@ocaml.doc "The product identifier."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec account_ids = account_id list [@@ocaml.doc ""]

type nonrec list_portfolio_access_output = {
  next_page_token : page_token option;
      [@ocaml.doc
        "The page token to use to retrieve the next set of results. If there are no additional \
         results, this value is null."]
  account_ids : account_ids option;
      [@ocaml.doc
        "Information about the Amazon Web Services accounts with access to the portfolio."]
}
[@@ocaml.doc ""]

type nonrec list_portfolio_access_input = {
  page_size : page_size_max100 option;
      [@ocaml.doc "The maximum number of items to return with this call."]
  page_token : page_token option;
      [@ocaml.doc
        "The page token for the next set of results. To retrieve the first set of results, use \
         null."]
  organization_parent_id : id option;
      [@ocaml.doc
        "The ID of an organization node the portfolio is shared with. All children of this node \
         with an inherited portfolio share will be returned."]
  portfolio_id : id; [@ocaml.doc "The portfolio identifier."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec list_organization_portfolio_access_output = {
  next_page_token : page_token option;
      [@ocaml.doc
        "The page token to use to retrieve the next set of results. If there are no additional \
         results, this value is null."]
  organization_nodes : organization_nodes option;
      [@ocaml.doc "Displays information about the organization nodes."]
}
[@@ocaml.doc ""]

type nonrec list_organization_portfolio_access_input = {
  page_size : page_size option; [@ocaml.doc "The maximum number of items to return with this call."]
  page_token : page_token option;
      [@ocaml.doc
        "The page token for the next set of results. To retrieve the first set of results, use \
         null."]
  organization_node_type : organization_node_type;
      [@ocaml.doc
        "The organization node type that will be returned in the output.\n\n\
        \ \n\
         {ul {- [ORGANIZATION] - Organization that has access to the portfolio.} {- \
         [ORGANIZATIONAL_UNIT] - Organizational unit that has access to the portfolio within your \
         organization.} {- [ACCOUNT] - Account that has access to the portfolio within your \
         organization.}}"]
  portfolio_id : id; [@ocaml.doc "The portfolio identifier. For example, [port-2abcdext3y5fk]."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec constraint_summary = {
  description : constraint_description option; [@ocaml.doc "The description of the constraint."]
  type_ : constraint_type option;
      [@ocaml.doc
        "The type of constraint.\n\n\
        \ \n\
         {ul {- [LAUNCH]} {- [NOTIFICATION]} {- STACKSET} {- [TEMPLATE]}}"]
}
[@@ocaml.doc "Summary information about a constraint."]

type nonrec constraint_summaries = constraint_summary list [@@ocaml.doc ""]

type nonrec launch_path_summary = {
  name : portfolio_name option; [@ocaml.doc "The name of the portfolio that contains the product."]
  tags : tags option; [@ocaml.doc "The tags associated with this product path."]
  constraint_summaries : constraint_summaries option;
      [@ocaml.doc "The constraints on the portfolio-product relationship."]
  id : id option; [@ocaml.doc "The identifier of the product path."]
}
[@@ocaml.doc "Summary information about a product path for a user."]

type nonrec launch_path_summaries = launch_path_summary list [@@ocaml.doc ""]

type nonrec list_launch_paths_output = {
  next_page_token : page_token option;
      [@ocaml.doc
        "The page token to use to retrieve the next set of results. If there are no additional \
         results, this value is null."]
  launch_path_summaries : launch_path_summaries option;
      [@ocaml.doc "Information about the launch path."]
}
[@@ocaml.doc ""]

type nonrec list_launch_paths_input = {
  page_token : page_token option;
      [@ocaml.doc
        "The page token for the next set of results. To retrieve the first set of results, use \
         null."]
  page_size : page_size option; [@ocaml.doc "The maximum number of items to return with this call."]
  product_id : id; [@ocaml.doc "The product identifier."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec constraint_details = constraint_detail list [@@ocaml.doc ""]

type nonrec list_constraints_for_portfolio_output = {
  next_page_token : page_token option;
      [@ocaml.doc
        "The page token to use to retrieve the next set of results. If there are no additional \
         results, this value is null."]
  constraint_details : constraint_details option; [@ocaml.doc "Information about the constraints."]
}
[@@ocaml.doc ""]

type nonrec list_constraints_for_portfolio_input = {
  page_token : page_token option;
      [@ocaml.doc
        "The page token for the next set of results. To retrieve the first set of results, use \
         null."]
  page_size : page_size option; [@ocaml.doc "The maximum number of items to return with this call."]
  product_id : id option; [@ocaml.doc "The product identifier."]
  portfolio_id : id; [@ocaml.doc "The portfolio identifier."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec budget_name = string [@@ocaml.doc ""]

type nonrec budget_detail = {
  budget_name : budget_name option; [@ocaml.doc "Name of the associated budget."]
}
[@@ocaml.doc "Information about a budget."]

type nonrec budgets = budget_detail list [@@ocaml.doc ""]

type nonrec list_budgets_for_resource_output = {
  next_page_token : page_token option;
      [@ocaml.doc
        "The page token to use to retrieve the next set of results. If there are no additional \
         results, this value is null."]
  budgets : budgets option; [@ocaml.doc "Information about the associated budgets."]
}
[@@ocaml.doc ""]

type nonrec list_budgets_for_resource_input = {
  page_token : page_token option;
      [@ocaml.doc
        "The page token for the next set of results. To retrieve the first set of results, use \
         null."]
  page_size : page_size option; [@ocaml.doc "The maximum number of items to return with this call."]
  resource_id : id; [@ocaml.doc "The resource identifier."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec list_accepted_portfolio_shares_output = {
  next_page_token : page_token option;
      [@ocaml.doc
        "The page token to use to retrieve the next set of results. If there are no additional \
         results, this value is null."]
  portfolio_details : portfolio_details option; [@ocaml.doc "Information about the portfolios."]
}
[@@ocaml.doc ""]

type nonrec list_accepted_portfolio_shares_input = {
  portfolio_share_type : portfolio_share_type option;
      [@ocaml.doc
        "The type of shared portfolios to list. The default is to list imported portfolios.\n\n\
        \ \n\
         {ul {- [AWS_ORGANIZATIONS] - List portfolios accepted and shared via organizational \
         sharing by the management account or delegated administrator of your organization.} {- \
         [AWS_SERVICECATALOG] - Deprecated type.} {- [IMPORTED] - List imported portfolios that \
         have been accepted and shared through account-to-account sharing.}}"]
  page_size : page_size_max100 option;
      [@ocaml.doc "The maximum number of items to return with this call."]
  page_token : page_token option;
      [@ocaml.doc
        "The page token for the next set of results. To retrieve the first set of results, use \
         null."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec launch_path = {
  name : portfolio_name option; [@ocaml.doc "The name of the launch path."]
  id : id option; [@ocaml.doc "The identifier of the launch path."]
}
[@@ocaml.doc "A launch path object."]

type nonrec launch_paths = launch_path list [@@ocaml.doc ""]

type nonrec import_as_provisioned_product_output = {
  record_detail : record_detail option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec import_as_provisioned_product_input = {
  idempotency_token : idempotency_token;
      [@ocaml.doc
        "A unique identifier that you provide to ensure idempotency. If multiple requests differ \
         only by the idempotency token, the same response is returned for each repeated request."]
  physical_id : physical_id;
      [@ocaml.doc
        "The unique identifier of the resource to be imported. It only currently supports \
         CloudFormation stack IDs."]
  provisioned_product_name : provisioned_product_name;
      [@ocaml.doc
        "The user-friendly name of the provisioned product. The value must be unique for the \
         Amazon Web Services account. The name cannot be updated after the product is provisioned."]
  provisioning_artifact_id : id; [@ocaml.doc "The identifier of the provisioning artifact."]
  product_id : id; [@ocaml.doc "The product identifier."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec get_provisioned_product_outputs_output = {
  next_page_token : page_token option;
      [@ocaml.doc
        "The page token to use to retrieve the next set of results. If there are no additional \
         results, this value is null."]
  outputs : record_outputs option;
      [@ocaml.doc
        "Information about the product created as the result of a request. For example, the output \
         for a CloudFormation-backed product that creates an S3 bucket would include the S3 bucket \
         URL."]
}
[@@ocaml.doc ""]

type nonrec get_provisioned_product_outputs_input = {
  page_token : page_token option;
      [@ocaml.doc
        "The page token for the next set of results. To retrieve the first set of results, use \
         null."]
  page_size : page_size option; [@ocaml.doc "The maximum number of items to return with this call."]
  output_keys : output_keys option;
      [@ocaml.doc
        "The list of keys that the API should return with their values. If none are provided, the \
         API will return all outputs of the provisioned product."]
  provisioned_product_name : provisioned_product_name option;
      [@ocaml.doc "The name of the provisioned product that you want the outputs from."]
  provisioned_product_id : id option;
      [@ocaml.doc "The identifier of the provisioned product that you want the outputs from."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec access_status =
  | DISABLED [@ocaml.doc ""]
  | UNDER_CHANGE [@ocaml.doc ""]
  | ENABLED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec get_aws_organizations_access_status_output = {
  access_status : access_status option; [@ocaml.doc "The status of the portfolio share feature."]
}
[@@ocaml.doc ""]

type nonrec get_aws_organizations_access_status_input = unit [@@ocaml.doc ""]

type nonrec failed_service_action_association = {
  error_message : service_action_association_error_message option;
      [@ocaml.doc "A text description of the error."]
  error_code : service_action_association_error_code option;
      [@ocaml.doc "The error code. Valid values are listed below."]
  provisioning_artifact_id : id option;
      [@ocaml.doc "The identifier of the provisioning artifact. For example, [pa-4abcdjnxjj6ne]."]
  product_id : id option; [@ocaml.doc "The product identifier. For example, [prod-abcdzk7xy33qa]."]
  service_action_id : id option;
      [@ocaml.doc "The self-service action identifier. For example, [act-fs7abcd89wxyz]."]
}
[@@ocaml.doc
  "An object containing information about the error, along with identifying information about the \
   self-service action and its associations."]

type nonrec failed_service_action_associations = failed_service_action_association list
[@@ocaml.doc ""]

type nonrec execution_parameter_key = string [@@ocaml.doc ""]

type nonrec execution_parameter_type = string [@@ocaml.doc ""]

type nonrec execution_parameter_value = string [@@ocaml.doc ""]

type nonrec execution_parameter_value_list = execution_parameter_value list [@@ocaml.doc ""]

type nonrec execution_parameter = {
  default_values : execution_parameter_value_list option;
      [@ocaml.doc "The default values for the execution parameter."]
  type_ : execution_parameter_type option; [@ocaml.doc "The execution parameter type."]
  name : execution_parameter_key option; [@ocaml.doc "The name of the execution parameter."]
}
[@@ocaml.doc
  "Details of an execution parameter value that is passed to a self-service action when executed \
   on a provisioned product."]

type nonrec execution_parameters = execution_parameter list [@@ocaml.doc ""]

type nonrec execution_parameter_map =
  (execution_parameter_key * execution_parameter_value_list) list
[@@ocaml.doc ""]

type nonrec execute_provisioned_product_service_action_output = {
  record_detail : record_detail option;
      [@ocaml.doc
        "An object containing detailed information about the result of provisioning the product."]
}
[@@ocaml.doc ""]

type nonrec execute_provisioned_product_service_action_input = {
  parameters : execution_parameter_map option;
      [@ocaml.doc
        "A map of all self-service action parameters and their values. If a provided parameter is \
         of a special type, such as [TARGET], the provided value will override the default value \
         generated by Service Catalog. If the parameters field is not provided, no additional \
         parameters are passed and default values will be used for any special parameters such as \
         [TARGET]."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
  execute_token : idempotency_token;
      [@ocaml.doc "An idempotency token that uniquely identifies the execute request."]
  service_action_id : id;
      [@ocaml.doc "The self-service action identifier. For example, [act-fs7abcd89wxyz]."]
  provisioned_product_id : id; [@ocaml.doc "The identifier of the provisioned product."]
}
[@@ocaml.doc ""]

type nonrec execute_provisioned_product_plan_output = {
  record_detail : record_detail option;
      [@ocaml.doc "Information about the result of provisioning the product."]
}
[@@ocaml.doc ""]

type nonrec execute_provisioned_product_plan_input = {
  idempotency_token : idempotency_token;
      [@ocaml.doc
        "A unique identifier that you provide to ensure idempotency. If multiple requests differ \
         only by the idempotency token, the same response is returned for each repeated request."]
  plan_id : id; [@ocaml.doc "The plan identifier."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec enable_aws_organizations_access_output = unit [@@ocaml.doc ""]

type nonrec enable_aws_organizations_access_input = unit [@@ocaml.doc ""]

type nonrec disassociate_tag_option_from_resource_output = unit [@@ocaml.doc ""]

type nonrec disassociate_tag_option_from_resource_input = {
  tag_option_id : tag_option_id; [@ocaml.doc "The TagOption identifier."]
  resource_id : resource_id; [@ocaml.doc "The resource identifier."]
}
[@@ocaml.doc ""]

type nonrec disassociate_service_action_from_provisioning_artifact_output = unit [@@ocaml.doc ""]

type nonrec disassociate_service_action_from_provisioning_artifact_input = {
  idempotency_token : idempotency_token option;
      [@ocaml.doc
        "A unique identifier that you provide to ensure idempotency. If multiple requests from the \
         same Amazon Web Services account use the same idempotency token, the same response is \
         returned for each repeated request."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
  service_action_id : id;
      [@ocaml.doc "The self-service action identifier. For example, [act-fs7abcd89wxyz]."]
  provisioning_artifact_id : id;
      [@ocaml.doc "The identifier of the provisioning artifact. For example, [pa-4abcdjnxjj6ne]."]
  product_id : id; [@ocaml.doc "The product identifier. For example, [prod-abcdzk7xy33qa]."]
}
[@@ocaml.doc ""]

type nonrec disassociate_product_from_portfolio_output = unit [@@ocaml.doc ""]

type nonrec disassociate_product_from_portfolio_input = {
  portfolio_id : id; [@ocaml.doc "The portfolio identifier."]
  product_id : id; [@ocaml.doc "The product identifier."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec disassociate_principal_from_portfolio_output = unit [@@ocaml.doc ""]

type nonrec disassociate_principal_from_portfolio_input = {
  principal_type : principal_type option;
      [@ocaml.doc
        "The supported value is [IAM] if you use a fully defined ARN, or [IAM_PATTERN] if you \
         specify an [IAM] ARN with no AccountId, with or without wildcard characters."]
  principal_ar_n : principal_ar_n;
      [@ocaml.doc
        "The ARN of the principal (user, role, or group). This field allows an ARN with no \
         [accountID] with or without wildcard characters if \
         {!type-disassociate_principal_from_portfolio_input.principal_type} is [IAM_PATTERN]."]
  portfolio_id : id; [@ocaml.doc "The portfolio identifier."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec disassociate_budget_from_resource_output = unit [@@ocaml.doc ""]

type nonrec disassociate_budget_from_resource_input = {
  resource_id : id;
      [@ocaml.doc
        "The resource identifier you want to disassociate from. Either a portfolio-id or a \
         product-id."]
  budget_name : budget_name; [@ocaml.doc "The name of the budget you want to disassociate."]
}
[@@ocaml.doc ""]

type nonrec disable_aws_organizations_access_output = unit [@@ocaml.doc ""]

type nonrec disable_aws_organizations_access_input = unit [@@ocaml.doc ""]

type nonrec describe_tag_option_output = {
  tag_option_detail : tag_option_detail option; [@ocaml.doc "Information about the TagOption."]
}
[@@ocaml.doc ""]

type nonrec describe_tag_option_input = {
  id : tag_option_id; [@ocaml.doc "The TagOption identifier."]
}
[@@ocaml.doc ""]

type nonrec describe_service_action_output = {
  service_action_detail : service_action_detail option;
      [@ocaml.doc "Detailed information about the self-service action."]
}
[@@ocaml.doc ""]

type nonrec describe_service_action_input = {
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
  id : id; [@ocaml.doc "The self-service action identifier."]
}
[@@ocaml.doc ""]

type nonrec describe_service_action_execution_parameters_output = {
  service_action_parameters : execution_parameters option;
      [@ocaml.doc "The parameters of the self-service action."]
}
[@@ocaml.doc ""]

type nonrec describe_service_action_execution_parameters_input = {
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
  service_action_id : id; [@ocaml.doc "The self-service action identifier."]
  provisioned_product_id : id; [@ocaml.doc "The identifier of the provisioned product."]
}
[@@ocaml.doc ""]

type nonrec describe_record_output = {
  next_page_token : page_token option;
      [@ocaml.doc
        "The page token to use to retrieve the next set of results. If there are no additional \
         results, this value is null."]
  record_outputs : record_outputs option;
      [@ocaml.doc
        "Information about the product created as the result of a request. For example, the output \
         for a CloudFormation-backed product that creates an S3 bucket would include the S3 bucket \
         URL."]
  record_detail : record_detail option; [@ocaml.doc "Information about the product."]
}
[@@ocaml.doc ""]

type nonrec describe_record_input = {
  page_size : page_size option; [@ocaml.doc "The maximum number of items to return with this call."]
  page_token : page_token option;
      [@ocaml.doc
        "The page token for the next set of results. To retrieve the first set of results, use \
         null."]
  id : id;
      [@ocaml.doc
        "The record identifier of the provisioned product. This identifier is returned by the \
         request operation."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec describe_provisioning_parameters_output = {
  provisioning_artifact_output_keys : provisioning_artifact_outputs option;
      [@ocaml.doc
        "A list of the keys and descriptions of the outputs. These outputs can be referenced from \
         a provisioned product launched from this provisioning artifact."]
  provisioning_artifact_outputs : provisioning_artifact_outputs option;
      [@ocaml.doc "The output of the provisioning artifact."]
  provisioning_artifact_preferences : provisioning_artifact_preferences option;
      [@ocaml.doc
        "An object that contains information about preferences, such as Regions and accounts, for \
         the provisioning artifact."]
  tag_options : tag_option_summaries option;
      [@ocaml.doc "Information about the TagOptions associated with the resource."]
  usage_instructions : usage_instructions option;
      [@ocaml.doc
        "Any additional metadata specifically related to the provisioning of the product. For \
         example, see the [Version] field of the CloudFormation template."]
  constraint_summaries : constraint_summaries option;
      [@ocaml.doc "Information about the constraints used to provision the product."]
  provisioning_artifact_parameters : provisioning_artifact_parameters option;
      [@ocaml.doc "Information about the parameters used to provision the product."]
}
[@@ocaml.doc ""]

type nonrec describe_provisioning_parameters_input = {
  path_name : portfolio_display_name option;
      [@ocaml.doc "The name of the path. You must provide the name or ID, but not both."]
  path_id : id option;
      [@ocaml.doc
        "The path identifier of the product. This value is optional if the product has a default \
         path, and required if the product has more than one path. To list the paths for a \
         product, use [ListLaunchPaths]. You must provide the name or ID, but not both."]
  provisioning_artifact_name : provisioning_artifact_name option;
      [@ocaml.doc
        "The name of the provisioning artifact. You must provide the name or ID, but not both."]
  provisioning_artifact_id : id option;
      [@ocaml.doc
        "The identifier of the provisioning artifact. You must provide the name or ID, but not \
         both."]
  product_name : product_view_name option;
      [@ocaml.doc "The name of the product. You must provide the name or ID, but not both."]
  product_id : id option;
      [@ocaml.doc "The product identifier. You must provide the product name or ID, but not both."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec describe_provisioning_artifact_output = {
  provisioning_artifact_parameters : provisioning_artifact_parameters option;
      [@ocaml.doc "Information about the parameters used to provision the product."]
  status : status option; [@ocaml.doc "The status of the current request."]
  info : provisioning_artifact_info option;
      [@ocaml.doc "The URL of the CloudFormation template in Amazon S3 or GitHub in JSON format."]
  provisioning_artifact_detail : provisioning_artifact_detail option;
      [@ocaml.doc "Information about the provisioning artifact."]
}
[@@ocaml.doc ""]

type nonrec describe_provisioning_artifact_input = {
  include_provisioning_artifact_parameters : boolean_ option;
      [@ocaml.doc
        "Indicates if the API call response does or does not include additional details about the \
         provisioning parameters."]
  verbose : verbose option; [@ocaml.doc "Indicates whether a verbose level of detail is enabled."]
  product_name : product_view_name option; [@ocaml.doc "The product name."]
  provisioning_artifact_name : provisioning_artifact_name option;
      [@ocaml.doc "The provisioning artifact name."]
  product_id : id option; [@ocaml.doc "The product identifier."]
  provisioning_artifact_id : id option; [@ocaml.doc "The identifier of the provisioning artifact."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec describe_provisioned_product_plan_output = {
  next_page_token : page_token option;
      [@ocaml.doc
        "The page token to use to retrieve the next set of results. If there are no additional \
         results, this value is null."]
  resource_changes : resource_changes option;
      [@ocaml.doc
        "Information about the resource changes that will occur when the plan is executed."]
  provisioned_product_plan_details : provisioned_product_plan_details option;
      [@ocaml.doc "Information about the plan."]
}
[@@ocaml.doc ""]

type nonrec describe_provisioned_product_plan_input = {
  page_token : page_token option;
      [@ocaml.doc
        "The page token for the next set of results. To retrieve the first set of results, use \
         null."]
  page_size : page_size option; [@ocaml.doc "The maximum number of items to return with this call."]
  plan_id : id; [@ocaml.doc "The plan identifier."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec cloud_watch_dashboard_name = string [@@ocaml.doc ""]

type nonrec cloud_watch_dashboard = {
  name : cloud_watch_dashboard_name option; [@ocaml.doc "The name of the CloudWatch dashboard."]
}
[@@ocaml.doc "Information about a CloudWatch dashboard."]

type nonrec cloud_watch_dashboards = cloud_watch_dashboard list [@@ocaml.doc ""]

type nonrec describe_provisioned_product_output = {
  cloud_watch_dashboards : cloud_watch_dashboards option;
      [@ocaml.doc "Any CloudWatch dashboards that were created when provisioning the product."]
  provisioned_product_detail : provisioned_product_detail option;
      [@ocaml.doc "Information about the provisioned product."]
}
[@@ocaml.doc ""]

type nonrec describe_provisioned_product_input = {
  name : provisioned_product_name option;
      [@ocaml.doc
        "The name of the provisioned product. You must provide the name or ID, but not both.\n\n\
        \ If you do not provide a name or ID, or you provide both name and ID, an \
         {!type-invalid_parameters_exception} will occur."]
  id : id option;
      [@ocaml.doc
        "The provisioned product identifier. You must provide the name or ID, but not both.\n\n\
        \ If you do not provide a name or ID, or you provide both name and ID, an \
         {!type-invalid_parameters_exception} will occur."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc
  "DescribeProvisionedProductAPI input structure. AcceptLanguage - \\[Optional\\] The language \
   code for localization. Id - \\[Optional\\] The provisioned product identifier. Name - \
   \\[Optional\\] Another provisioned product identifier. Customers must provide either Id or \
   Name."]

type nonrec describe_product_view_output = {
  provisioning_artifacts : provisioning_artifacts option;
      [@ocaml.doc "Information about the provisioning artifacts for the product."]
  product_view_summary : product_view_summary option;
      [@ocaml.doc "Summary information about the product."]
}
[@@ocaml.doc ""]

type nonrec describe_product_view_input = {
  id : id; [@ocaml.doc "The product view identifier."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec describe_product_output = {
  launch_paths : launch_paths option; [@ocaml.doc "Information about the associated launch paths."]
  budgets : budgets option; [@ocaml.doc "Information about the associated budgets."]
  provisioning_artifacts : provisioning_artifacts option;
      [@ocaml.doc "Information about the provisioning artifacts for the specified product."]
  product_view_summary : product_view_summary option;
      [@ocaml.doc "Summary information about the product view."]
}
[@@ocaml.doc ""]

type nonrec describe_product_input = {
  name : product_view_name option; [@ocaml.doc "The product name."]
  id : id option; [@ocaml.doc "The product identifier."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec describe_product_as_admin_output = {
  budgets : budgets option; [@ocaml.doc "Information about the associated budgets."]
  tag_options : tag_option_details option;
      [@ocaml.doc "Information about the TagOptions associated with the product."]
  tags : tags option; [@ocaml.doc "Information about the tags associated with the product."]
  provisioning_artifact_summaries : provisioning_artifact_summaries option;
      [@ocaml.doc
        "Information about the provisioning artifacts (also known as versions) for the specified \
         product."]
  product_view_detail : product_view_detail option;
      [@ocaml.doc "Information about the product view."]
}
[@@ocaml.doc ""]

type nonrec describe_product_as_admin_input = {
  source_portfolio_id : id option;
      [@ocaml.doc
        "The unique identifier of the shared portfolio that the specified product is associated \
         with.\n\n\
        \ You can provide this parameter to retrieve the shared TagOptions associated with the \
         product. If this parameter is provided and if TagOptions sharing is enabled in the \
         portfolio share, the API returns both local and shared TagOptions associated with the \
         product. Otherwise only local TagOptions will be returned."]
  name : product_view_name option; [@ocaml.doc "The product name."]
  id : id option; [@ocaml.doc "The product identifier."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec describe_portfolio_shares_output = {
  portfolio_share_details : portfolio_share_details option;
      [@ocaml.doc "Summaries about each of the portfolio shares."]
  next_page_token : page_token option;
      [@ocaml.doc
        "The page token to use to retrieve the next set of results. If there are no additional \
         results, this value is null."]
}
[@@ocaml.doc ""]

type nonrec describe_portfolio_shares_input = {
  page_size : page_size_max100 option;
      [@ocaml.doc "The maximum number of items to return with this call."]
  page_token : page_token option;
      [@ocaml.doc
        "The page token for the next set of results. To retrieve the first set of results, use \
         null."]
  type_ : describe_portfolio_share_type;
      [@ocaml.doc
        "The type of portfolio share to summarize. This field acts as a filter on the type of \
         portfolio share, which can be one of the following:\n\n\
        \ 1. [ACCOUNT] - Represents an external account to account share.\n\n\
        \ 2. [ORGANIZATION] - Represents a share to an organization. This share is available to \
         every account in the organization.\n\n\
        \ 3. [ORGANIZATIONAL_UNIT] - Represents a share to an organizational unit.\n\n\
        \ 4. [ORGANIZATION_MEMBER_ACCOUNT] - Represents a share to an account in the organization."]
  portfolio_id : id;
      [@ocaml.doc "The unique identifier of the portfolio for which shares will be retrieved."]
}
[@@ocaml.doc ""]

type nonrec describe_portfolio_share_status_output = {
  share_details : share_details option;
      [@ocaml.doc "Information about the portfolio share operation."]
  status : share_status option; [@ocaml.doc "Status of the portfolio share operation."]
  organization_node_value : organization_node_value option;
      [@ocaml.doc
        "Organization node identifier. It can be either account id, organizational unit id or \
         organization id."]
  portfolio_id : id option; [@ocaml.doc "The portfolio identifier."]
  portfolio_share_token : id option;
      [@ocaml.doc
        "The token for the portfolio share operation. For example, [share-6v24abcdefghi]."]
}
[@@ocaml.doc ""]

type nonrec describe_portfolio_share_status_input = {
  portfolio_share_token : id;
      [@ocaml.doc
        "The token for the portfolio share operation. This token is returned either by \
         CreatePortfolioShare or by DeletePortfolioShare."]
}
[@@ocaml.doc ""]

type nonrec describe_portfolio_output = {
  budgets : budgets option; [@ocaml.doc "Information about the associated budgets."]
  tag_options : tag_option_details option;
      [@ocaml.doc "Information about the TagOptions associated with the portfolio."]
  tags : tags option; [@ocaml.doc "Information about the tags associated with the portfolio."]
  portfolio_detail : portfolio_detail option; [@ocaml.doc "Information about the portfolio."]
}
[@@ocaml.doc ""]

type nonrec describe_portfolio_input = {
  id : id; [@ocaml.doc "The portfolio identifier."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec copy_product_status =
  | FAILED [@ocaml.doc ""]
  | IN_PROGRESS [@ocaml.doc ""]
  | SUCCEEDED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec describe_copy_product_status_output = {
  status_detail : status_detail option; [@ocaml.doc "The status message."]
  target_product_id : id option; [@ocaml.doc "The identifier of the copied product."]
  copy_product_status : copy_product_status option;
      [@ocaml.doc "The status of the copy product operation."]
}
[@@ocaml.doc ""]

type nonrec describe_copy_product_status_input = {
  copy_product_token : id;
      [@ocaml.doc
        "The token for the copy product operation. This token is returned by [CopyProduct]."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec describe_constraint_output = {
  status : status option; [@ocaml.doc "The status of the current request."]
  constraint_parameters : constraint_parameters option; [@ocaml.doc "The constraint parameters."]
  constraint_detail : constraint_detail option; [@ocaml.doc "Information about the constraint."]
}
[@@ocaml.doc ""]

type nonrec describe_constraint_input = {
  id : id; [@ocaml.doc "The identifier of the constraint."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec delete_tag_option_output = unit [@@ocaml.doc ""]

type nonrec delete_tag_option_input = {
  id : tag_option_id; [@ocaml.doc "The TagOption identifier."]
}
[@@ocaml.doc ""]

type nonrec delete_service_action_output = unit [@@ocaml.doc ""]

type nonrec delete_service_action_input = {
  idempotency_token : idempotency_token option;
      [@ocaml.doc
        "A unique identifier that you provide to ensure idempotency. If multiple requests from the \
         same Amazon Web Services account use the same idempotency token, the same response is \
         returned for each repeated request."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
  id : id; [@ocaml.doc "The self-service action identifier. For example, [act-fs7abcd89wxyz]."]
}
[@@ocaml.doc ""]

type nonrec delete_provisioning_artifact_output = unit [@@ocaml.doc ""]

type nonrec delete_provisioning_artifact_input = {
  provisioning_artifact_id : id; [@ocaml.doc "The identifier of the provisioning artifact."]
  product_id : id; [@ocaml.doc "The product identifier."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec delete_provisioned_product_plan_output = unit [@@ocaml.doc ""]

type nonrec delete_provisioned_product_plan_input = {
  ignore_errors : ignore_errors option;
      [@ocaml.doc
        "If set to true, Service Catalog stops managing the specified provisioned product even if \
         it cannot delete the underlying resources."]
  plan_id : id; [@ocaml.doc "The plan identifier."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec delete_product_output = unit [@@ocaml.doc ""]

type nonrec delete_product_input = {
  id : id; [@ocaml.doc "The product identifier."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec delete_portfolio_share_output = {
  portfolio_share_token : id option;
      [@ocaml.doc
        "The portfolio share unique identifier. This will only be returned if delete is made to an \
         organization node."]
}
[@@ocaml.doc ""]

type nonrec delete_portfolio_share_input = {
  organization_node : organization_node option;
      [@ocaml.doc "The organization node to whom you are going to stop sharing."]
  account_id : account_id option; [@ocaml.doc "The Amazon Web Services account ID."]
  portfolio_id : id; [@ocaml.doc "The portfolio identifier."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec delete_portfolio_output = unit [@@ocaml.doc ""]

type nonrec delete_portfolio_input = {
  id : id; [@ocaml.doc "The portfolio identifier."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec delete_constraint_output = unit [@@ocaml.doc ""]

type nonrec delete_constraint_input = {
  id : id; [@ocaml.doc "The identifier of the constraint."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec create_tag_option_output = {
  tag_option_detail : tag_option_detail option; [@ocaml.doc "Information about the TagOption."]
}
[@@ocaml.doc ""]

type nonrec create_tag_option_input = {
  value : tag_option_value; [@ocaml.doc "The TagOption value."]
  key : tag_option_key; [@ocaml.doc "The TagOption key."]
}
[@@ocaml.doc ""]

type nonrec create_service_action_output = {
  service_action_detail : service_action_detail option;
      [@ocaml.doc "An object containing information about the self-service action."]
}
[@@ocaml.doc ""]

type nonrec create_service_action_input = {
  idempotency_token : idempotency_token;
      [@ocaml.doc
        "A unique identifier that you provide to ensure idempotency. If multiple requests differ \
         only by the idempotency token, the same response is returned for each repeated request."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
  description : service_action_description option;
      [@ocaml.doc "The self-service action description."]
  definition : service_action_definition_map;
      [@ocaml.doc
        "The self-service action definition. Can be one of the following:\n\n\
        \ \n\
         {ul {- {b Name} The name of the Amazon Web Services Systems Manager document (SSM \
         document). For example, [AWS-RestartEC2Instance].\n\n\
        \ If you are using a shared SSM document, you must provide the ARN instead of the name.} \
         {- {b Version} The Amazon Web Services Systems Manager automation document version. For \
         example, [\"Version\": \"1\"]} {- {b AssumeRole} The Amazon Resource Name (ARN) of the \
         role that performs the self-service actions on your behalf. For example, [\"AssumeRole\": \
         \"arn:aws:iam::12345678910:role/ActionRole\"].\n\n\
        \ To reuse the provisioned product launch role, set to [\"AssumeRole\": \"LAUNCH_ROLE\"].} \
         {- {b Parameters} The list of parameters in JSON format.\n\n\
        \ For example: [\\[{\\\"Name\\\":\\\"InstanceId\\\",\\\"Type\\\":\\\"TARGET\\\"}\\]] or \
         [\\[{\\\"Name\\\":\\\"InstanceId\\\",\\\"Type\\\":\\\"TEXT_VALUE\\\"}\\]].}}"]
  definition_type : service_action_definition_type;
      [@ocaml.doc "The service action definition type. For example, [SSM_AUTOMATION]."]
  name : service_action_name; [@ocaml.doc "The self-service action name."]
}
[@@ocaml.doc ""]

type nonrec create_provisioning_artifact_output = {
  status : status option; [@ocaml.doc "The status of the current request."]
  info : provisioning_artifact_info option;
      [@ocaml.doc
        "Specify the template source with one of the following options, but not both. Keys \
         accepted: \\[ [LoadTemplateFromURL], [ImportFromPhysicalId] \\].\n\n\
        \ Use the URL of the CloudFormation template in Amazon S3 or GitHub in JSON format. \n\n\
        \  [LoadTemplateFromURL] \n\n\
        \ Use the URL of the CloudFormation template in Amazon S3 or GitHub in JSON format.\n\n\
        \  [ImportFromPhysicalId] \n\n\
        \ Use the physical id of the resource that contains the template; currently supports \
         CloudFormation stack ARN."]
  provisioning_artifact_detail : provisioning_artifact_detail option;
      [@ocaml.doc "Information about the provisioning artifact."]
}
[@@ocaml.doc ""]

type nonrec create_provisioning_artifact_input = {
  idempotency_token : idempotency_token;
      [@ocaml.doc
        "A unique identifier that you provide to ensure idempotency. If multiple requests differ \
         only by the idempotency token, the same response is returned for each repeated request."]
  parameters : provisioning_artifact_properties;
      [@ocaml.doc "The configuration for the provisioning artifact."]
  product_id : id; [@ocaml.doc "The product identifier."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec create_provisioned_product_plan_output = {
  provisioning_artifact_id : id option; [@ocaml.doc "The identifier of the provisioning artifact."]
  provisioned_product_name : provisioned_product_name option;
      [@ocaml.doc "The user-friendly name of the provisioned product."]
  provision_product_id : id option; [@ocaml.doc "The product identifier."]
  plan_id : id option; [@ocaml.doc "The plan identifier."]
  plan_name : provisioned_product_plan_name option; [@ocaml.doc "The name of the plan."]
}
[@@ocaml.doc ""]

type nonrec create_provisioned_product_plan_input = {
  tags : tags option;
      [@ocaml.doc
        "One or more tags.\n\n\
        \ If the plan is for an existing provisioned product, the product must have a \
         [RESOURCE_UPDATE] constraint with [TagUpdatesOnProvisionedProduct] set to [ALLOWED] to \
         allow tag updates."]
  idempotency_token : idempotency_token;
      [@ocaml.doc
        "A unique identifier that you provide to ensure idempotency. If multiple requests differ \
         only by the idempotency token, the same response is returned for each repeated request."]
  provisioning_parameters : update_provisioning_parameters option;
      [@ocaml.doc
        "Parameters specified by the administrator that are required for provisioning the product."]
  provisioning_artifact_id : id; [@ocaml.doc "The identifier of the provisioning artifact."]
  provisioned_product_name : provisioned_product_name;
      [@ocaml.doc
        "A user-friendly name for the provisioned product. This value must be unique for the \
         Amazon Web Services account and cannot be updated after the product is provisioned."]
  product_id : id; [@ocaml.doc "The product identifier."]
  path_id : id option;
      [@ocaml.doc
        "The path identifier of the product. This value is optional if the product has a default \
         path, and required if the product has more than one path. To list the paths for a \
         product, use [ListLaunchPaths]."]
  notification_arns : notification_arns option;
      [@ocaml.doc
        "Passed to CloudFormation. The SNS topic ARNs to which to publish stack-related events."]
  plan_type : provisioned_product_plan_type; [@ocaml.doc "The plan type."]
  plan_name : provisioned_product_plan_name; [@ocaml.doc "The name of the plan."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec create_product_output = {
  tags : tags option; [@ocaml.doc "Information about the tags associated with the product."]
  provisioning_artifact_detail : provisioning_artifact_detail option;
      [@ocaml.doc "Information about the provisioning artifact."]
  product_view_detail : product_view_detail option;
      [@ocaml.doc "Information about the product view."]
}
[@@ocaml.doc ""]

type nonrec create_product_input = {
  source_connection : source_connection option;
      [@ocaml.doc
        "Specifies connection details for the created product and syncs the product to the \
         connection source artifact. This automatically manages the product's artifacts based on \
         changes to the source. The {!type-create_product_input.source_connection} parameter \
         consists of the following sub-fields.\n\n\
        \ \n\
         {ul {- [Type]} {- [ConnectionParamters]}}"]
  idempotency_token : idempotency_token;
      [@ocaml.doc
        "A unique identifier that you provide to ensure idempotency. If multiple requests differ \
         only by the idempotency token, the same response is returned for each repeated request."]
  provisioning_artifact_parameters : provisioning_artifact_properties option;
      [@ocaml.doc "The configuration of the provisioning artifact."]
  tags : add_tags option; [@ocaml.doc "One or more tags."]
  product_type : product_type; [@ocaml.doc "The type of product."]
  support_url : support_url option;
      [@ocaml.doc
        "The contact URL for product support.\n\n\
        \  [^https?:\\/\\// ]/ is the pattern used to validate SupportUrl."]
  support_email : support_email option; [@ocaml.doc "The contact email for product support."]
  support_description : support_description option;
      [@ocaml.doc "The support information about the product."]
  distributor : product_view_owner option; [@ocaml.doc "The distributor of the product."]
  description : product_view_short_description option;
      [@ocaml.doc "The description of the product."]
  owner : product_view_owner; [@ocaml.doc "The owner of the product."]
  name : product_view_name; [@ocaml.doc "The name of the product."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec create_portfolio_share_output = {
  portfolio_share_token : id option;
      [@ocaml.doc
        "The portfolio shares a unique identifier that only returns if the portfolio is shared to \
         an organization node."]
}
[@@ocaml.doc ""]

type nonrec create_portfolio_share_input = {
  share_principals : boolean_ option;
      [@ocaml.doc
        "This parameter is only supported for portfolios with an {b OrganizationalNode} Type of \
         [ORGANIZATION] or [ORGANIZATIONAL_UNIT]. \n\n\
        \ Enables or disables {!type-principal} sharing when creating the portfolio share. If you \
         do {b not} provide this flag, principal sharing is disabled. \n\n\
        \ When you enable Principal Name Sharing for a portfolio share, the share recipient \
         account end users with a principal that matches any of the associated IAM patterns can \
         provision products from the portfolio. Once shared, the share recipient can view \
         associations of {!type-principal_type}: [IAM_PATTERN] on their portfolio. You can create \
         the principals in the recipient account before or after creating the share."]
  share_tag_options : boolean_ option;
      [@ocaml.doc
        "Enables or disables [TagOptions ] sharing when creating the portfolio share. If this flag \
         is not provided, TagOptions sharing is disabled."]
  organization_node : organization_node option;
      [@ocaml.doc
        "The organization node to whom you are going to share. When you pass \
         {!type-create_portfolio_share_input.organization_node}, it creates [PortfolioShare] for \
         all of the Amazon Web Services accounts that are associated to the \
         {!type-create_portfolio_share_input.organization_node}. The output returns a \
         [PortfolioShareToken], which enables the administrator to monitor the status of the \
         [PortfolioShare] creation process."]
  account_id : account_id option;
      [@ocaml.doc "The Amazon Web Services account ID. For example, [123456789012]."]
  portfolio_id : id; [@ocaml.doc "The portfolio identifier."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec create_portfolio_output = {
  tags : tags option; [@ocaml.doc "Information about the tags associated with the portfolio."]
  portfolio_detail : portfolio_detail option; [@ocaml.doc "Information about the portfolio."]
}
[@@ocaml.doc ""]

type nonrec create_portfolio_input = {
  idempotency_token : idempotency_token;
      [@ocaml.doc
        "A unique identifier that you provide to ensure idempotency. If multiple requests differ \
         only by the idempotency token, the same response is returned for each repeated request."]
  tags : add_tags option; [@ocaml.doc "One or more tags."]
  provider_name : provider_name; [@ocaml.doc "The name of the portfolio provider."]
  description : portfolio_description option; [@ocaml.doc "The description of the portfolio."]
  display_name : portfolio_display_name; [@ocaml.doc "The name to use for display purposes."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec create_constraint_output = {
  status : status option; [@ocaml.doc "The status of the current request."]
  constraint_parameters : constraint_parameters option; [@ocaml.doc "The constraint parameters."]
  constraint_detail : constraint_detail option; [@ocaml.doc "Information about the constraint."]
}
[@@ocaml.doc ""]

type nonrec create_constraint_input = {
  idempotency_token : idempotency_token;
      [@ocaml.doc
        "A unique identifier that you provide to ensure idempotency. If multiple requests differ \
         only by the idempotency token, the same response is returned for each repeated request."]
  description : constraint_description option; [@ocaml.doc "The description of the constraint."]
  type_ : constraint_type;
      [@ocaml.doc
        "The type of constraint.\n\n\
        \ \n\
         {ul {- [LAUNCH]} {- [NOTIFICATION]} {- [RESOURCE_UPDATE]} {- [STACKSET]} {- [TEMPLATE]}}"]
  parameters : constraint_parameters;
      [@ocaml.doc
        "The constraint parameters, in JSON format. The syntax depends on the constraint type as \
         follows:\n\n\
        \ \n\
         {ul {- {b LAUNCH} You are required to specify either the {!type-role_arn} or the \
         [LocalRoleName] but can't use both.\n\n\
        \ Specify the {!type-role_arn} property as follows:\n\n\
        \  [{\"RoleArn\" : \"arn:aws:iam::123456789012:role/LaunchRole\"}] \n\n\
        \ Specify the [LocalRoleName] property as follows:\n\n\
        \  [{\"LocalRoleName\": \"SCBasicLaunchRole\"}] \n\n\
        \ If you specify the [LocalRoleName] property, when an account uses the launch constraint, \
         the IAM role with that name in the account will be used. This allows launch-role \
         constraints to be account-agnostic so the administrator can create fewer resources per \
         shared account.\n\n\
        \  The given role name must exist in the account used to create the launch constraint and \
         the account of the user who launches a product with this launch constraint.\n\n\
        \  You cannot have both a [LAUNCH] and a [STACKSET] constraint.\n\n\
        \ You also cannot have more than one [LAUNCH] constraint on a product and portfolio.} {- \
         {b NOTIFICATION} Specify the {!type-notification_arns} property as follows:\n\n\
        \  [{\"NotificationArns\" : \\[\"arn:aws:sns:us-east-1:123456789012:Topic\"\\]}]} {- {b \
         RESOURCE_UPDATE} Specify the [TagUpdatesOnProvisionedProduct] property as follows:\n\n\
        \  [{\"Version\":\"2.0\",\"Properties\":{\"TagUpdateOnProvisionedProduct\":\"String\"}}] \n\n\
        \ The [TagUpdatesOnProvisionedProduct] property accepts a string value of [ALLOWED] or \
         [NOT_ALLOWED].} {- {b STACKSET} Specify the {!type-create_constraint_input.parameters} \
         property as follows:\n\n\
        \  [{\"Version\": \"String\", \"Properties\": {\"AccountList\": \\[ \"String\" \\], \
         \"RegionList\": \\[ \"String\" \\], \"AdminRole\": \"String\", \"ExecutionRole\": \
         \"String\"}}] \n\n\
        \ You cannot have both a [LAUNCH] and a [STACKSET] constraint.\n\n\
        \ You also cannot have more than one [STACKSET] constraint on a product and portfolio.\n\n\
        \ Products with a [STACKSET] constraint will launch an CloudFormation stack set.} {- {b \
         TEMPLATE} Specify the [Rules] property. For more information, see {{: \
         http://docs.aws.amazon.com/servicecatalog/latest/adminguide/reference-template_constraint_rules.html \
         }Template Constraint Rules}.}}"]
  product_id : id; [@ocaml.doc "The product identifier."]
  portfolio_id : id; [@ocaml.doc "The portfolio identifier."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec copy_product_output = {
  copy_product_token : id option;
      [@ocaml.doc "The token to use to track the progress of the operation."]
}
[@@ocaml.doc ""]

type nonrec copy_option = CopyTags [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec copy_options = copy_option list [@@ocaml.doc ""]

type nonrec copy_product_input = {
  idempotency_token : idempotency_token;
      [@ocaml.doc
        "A unique identifier that you provide to ensure idempotency. If multiple requests differ \
         only by the idempotency token, the same response is returned for each repeated request."]
  copy_options : copy_options option;
      [@ocaml.doc
        "The copy options. If the value is [CopyTags], the tags from the source product are copied \
         to the target product."]
  source_provisioning_artifact_identifiers : source_provisioning_artifact_properties option;
      [@ocaml.doc
        "The identifiers of the provisioning artifacts (also known as versions) of the product to \
         copy. By default, all provisioning artifacts are copied."]
  target_product_name : product_view_name option;
      [@ocaml.doc "A name for the target product. The default is the name of the source product."]
  target_product_id : id option;
      [@ocaml.doc "The identifier of the target product. By default, a new product is created."]
  source_product_arn : product_arn;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the source product."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec batch_disassociate_service_action_from_provisioning_artifact_output = {
  failed_service_action_associations : failed_service_action_associations option;
      [@ocaml.doc
        "An object that contains a list of errors, along with information to help you identify the \
         self-service action."]
}
[@@ocaml.doc ""]

type nonrec batch_disassociate_service_action_from_provisioning_artifact_input = {
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
  service_action_associations : service_action_associations;
      [@ocaml.doc
        "One or more associations, each consisting of the Action ID, the Product ID, and the \
         Provisioning Artifact ID."]
}
[@@ocaml.doc ""]

type nonrec batch_associate_service_action_with_provisioning_artifact_output = {
  failed_service_action_associations : failed_service_action_associations option;
      [@ocaml.doc
        "An object that contains a list of errors, along with information to help you identify the \
         self-service action."]
}
[@@ocaml.doc ""]

type nonrec batch_associate_service_action_with_provisioning_artifact_input = {
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
  service_action_associations : service_action_associations;
      [@ocaml.doc
        "One or more associations, each consisting of the Action ID, the Product ID, and the \
         Provisioning Artifact ID."]
}
[@@ocaml.doc ""]

type nonrec associate_tag_option_with_resource_output = unit [@@ocaml.doc ""]

type nonrec associate_tag_option_with_resource_input = {
  tag_option_id : tag_option_id; [@ocaml.doc "The TagOption identifier."]
  resource_id : resource_id; [@ocaml.doc "The resource identifier."]
}
[@@ocaml.doc ""]

type nonrec associate_service_action_with_provisioning_artifact_output = unit [@@ocaml.doc ""]

type nonrec associate_service_action_with_provisioning_artifact_input = {
  idempotency_token : idempotency_token option;
      [@ocaml.doc
        "A unique identifier that you provide to ensure idempotency. If multiple requests from the \
         same Amazon Web Services account use the same idempotency token, the same response is \
         returned for each repeated request."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
  service_action_id : id;
      [@ocaml.doc "The self-service action identifier. For example, [act-fs7abcd89wxyz]."]
  provisioning_artifact_id : id;
      [@ocaml.doc "The identifier of the provisioning artifact. For example, [pa-4abcdjnxjj6ne]."]
  product_id : id; [@ocaml.doc "The product identifier. For example, [prod-abcdzk7xy33qa]."]
}
[@@ocaml.doc ""]

type nonrec associate_product_with_portfolio_output = unit [@@ocaml.doc ""]

type nonrec associate_product_with_portfolio_input = {
  source_portfolio_id : id option; [@ocaml.doc "The identifier of the source portfolio."]
  portfolio_id : id; [@ocaml.doc "The portfolio identifier."]
  product_id : id; [@ocaml.doc "The product identifier."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec associate_principal_with_portfolio_output = unit [@@ocaml.doc ""]

type nonrec associate_principal_with_portfolio_input = {
  principal_type : principal_type;
      [@ocaml.doc
        "The principal type. The supported value is [IAM] if you use a fully defined Amazon \
         Resource Name (ARN), or [IAM_PATTERN] if you use an ARN with no [accountID], with or \
         without wildcard characters."]
  principal_ar_n : principal_ar_n;
      [@ocaml.doc
        "The ARN of the principal (user, role, or group). If the \
         {!type-associate_principal_with_portfolio_input.principal_type} is [IAM], the supported \
         value is a fully defined {{: \
         https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html#identifiers-arns \
         }IAM Amazon Resource Name (ARN)}. If the \
         {!type-associate_principal_with_portfolio_input.principal_type} is [IAM_PATTERN], the \
         supported value is an [IAM] ARN {i without an AccountID} in the following format:\n\n\
        \  {i arn:partition:iam:::resource-type/resource-id} \n\n\
        \ The ARN resource-id can be either:\n\n\
        \ \n\
         {ul {- A fully formed resource-id. For example, {i arn:aws:iam:::role/resource-name} or \
         {i arn:aws:iam:::role/resource-path/resource-name}} {- A wildcard ARN. The wildcard ARN \
         accepts [IAM_PATTERN] values with a \"*\" or \"?\" in the resource-id segment of the ARN. \
         For example {i arn:partition:service:::resource-type/resource-path/resource-name}. The \
         new symbols are exclusive to the {b resource-path} and {b resource-name} and cannot \
         replace the {b resource-type} or other ARN values. \n\n\
        \ The ARN path and principal name allow unlimited wildcard characters.}}\n\
        \ Examples of an {b acceptable} wildcard ARN:\n\n\
        \ \n\
         {ul {- arn:aws:iam:::role/ResourceName_*} {- arn:aws:iam:::role/*/ResourceName_?}}\n\
        \ Examples of an {b unacceptable} wildcard ARN:\n\n\
        \ \n\
         {ul {- arn:aws:iam:::*/ResourceName}}\n\
        \ You can associate multiple [IAM_PATTERN]s even if the account has no principal with that \
         name. \n\n\
        \ The \"?\" wildcard character matches zero or one of any character. This is similar to \
         \".?\" in regular regex context. The \"*\" wildcard character matches any number of any \
         characters. This is similar to \".*\" in regular regex context.\n\n\
        \ In the IAM Principal ARN format ({i \
         arn:partition:iam:::resource-type/resource-path/resource-name}), valid resource-type \
         values include {b user/}, {b group/}, or {b role/}. The \"?\" and \"*\" characters are \
         allowed only after the resource-type in the resource-id segment. You can use special \
         characters anywhere within the resource-id. \n\n\
        \ The \"*\" character also matches the \"/\" character, allowing paths to be formed {i \
         within} the resource-id. For example, {i arn:aws:iam:::role/{b *}/ResourceName_?} matches \
         both {i arn:aws:iam:::role/pathA/pathB/ResourceName_1} and {i \
         arn:aws:iam:::role/pathA/ResourceName_1}."]
  portfolio_id : id; [@ocaml.doc "The portfolio identifier."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]

type nonrec associate_budget_with_resource_output = unit [@@ocaml.doc ""]

type nonrec associate_budget_with_resource_input = {
  resource_id : id; [@ocaml.doc "The resource identifier. Either a portfolio-id or a product-id."]
  budget_name : budget_name; [@ocaml.doc "The name of the budget you want to associate."]
}
[@@ocaml.doc ""]

type nonrec accept_portfolio_share_output = unit [@@ocaml.doc ""]

type nonrec accept_portfolio_share_input = {
  portfolio_share_type : portfolio_share_type option;
      [@ocaml.doc
        "The type of shared portfolios to accept. The default is to accept imported portfolios.\n\n\
        \ \n\
         {ul {- [AWS_ORGANIZATIONS] - Accept portfolios shared by the management account of your \
         organization.} {- [IMPORTED] - Accept imported portfolios.} {- [AWS_SERVICECATALOG] - Not \
         supported. (Throws ResourceNotFoundException.)}}\n\
        \ For example, [aws servicecatalog accept-portfolio-share --portfolio-id \
         \"port-2qwzkwxt3y5fk\" --portfolio-share-type AWS_ORGANIZATIONS]"]
  portfolio_id : id; [@ocaml.doc "The portfolio identifier."]
  accept_language : accept_language option;
      [@ocaml.doc "The language code.\n\n \n{ul {- [jp] - Japanese} {- [zh] - Chinese}}"]
}
[@@ocaml.doc ""]
