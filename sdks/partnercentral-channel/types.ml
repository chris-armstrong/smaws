type nonrec validation_exception_reason =
  | BUSINESS_VALIDATION_FAILED [@ocaml.doc ""]
  | REQUEST_VALIDATION_FAILED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec validation_exception_field = {
  message : Smaws_Lib.Smithy_api.Types.string_;
      [@ocaml.doc "A descriptive message about the validation error."]
  code : Smaws_Lib.Smithy_api.Types.string_; [@ocaml.doc "The validation error code for the field."]
  name : Smaws_Lib.Smithy_api.Types.string_;
      [@ocaml.doc "The name of the field that failed validation."]
}
[@@ocaml.doc "Information about a field that failed validation."]

type nonrec validation_exception_field_list = validation_exception_field list [@@ocaml.doc ""]

type nonrec validation_exception = {
  field_list : validation_exception_field_list option;
      [@ocaml.doc "A list of fields that failed validation."]
  reason : validation_exception_reason; [@ocaml.doc "The reason for the validation failure."]
  message : Smaws_Lib.Smithy_api.Types.string_;
      [@ocaml.doc "A message describing the validation error."]
}
[@@ocaml.doc "The request failed validation due to invalid input parameters."]

type nonrec arn = string [@@ocaml.doc ""]

type nonrec relationship_id = string [@@ocaml.doc ""]

type nonrec revision = string [@@ocaml.doc ""]

type nonrec relationship_display_name = string [@@ocaml.doc ""]

type nonrec update_relationship_detail = {
  display_name : relationship_display_name option;
      [@ocaml.doc "The updated display name of the relationship."]
  revision : revision option; [@ocaml.doc "The new revision number of the relationship."]
  id : relationship_id option; [@ocaml.doc "The unique identifier of the updated relationship."]
  arn : arn option; [@ocaml.doc "The Amazon Resource Name (ARN) of the updated relationship."]
}
[@@ocaml.doc "Contains details about an updated relationship."]

type nonrec update_relationship_response = {
  relationship_detail : update_relationship_detail option;
      [@ocaml.doc "Details of the updated relationship."]
}
[@@ocaml.doc ""]

type nonrec catalog = string [@@ocaml.doc ""]

type nonrec relationship_identifier = string [@@ocaml.doc ""]

type nonrec program_management_account_identifier = string [@@ocaml.doc ""]

type nonrec coverage =
  | MANAGEMENT_ACCOUNT_ONLY [@ocaml.doc ""]
  | ENTIRE_ORGANIZATION [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec account_id = string [@@ocaml.doc ""]

type nonrec resold_enterprise = {
  charge_account_id : account_id option;
      [@ocaml.doc "The AWS account ID to charge for the support plan."]
  tam_location : Smaws_Lib.Smithy_api.Types.string_;
      [@ocaml.doc "The location of the Technical Account Manager (TAM)."]
  coverage : coverage; [@ocaml.doc "The coverage level for resold enterprise support."]
}
[@@ocaml.doc "Configuration for resold enterprise support plans."]

type nonrec provider = DISTRIBUTION_SELLER [@ocaml.doc ""] | DISTRIBUTOR [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec partner_led_support = {
  tam_location : Smaws_Lib.Smithy_api.Types.string_;
      [@ocaml.doc "The location of the Technical Account Manager (TAM)."]
  provider : provider option; [@ocaml.doc "The provider of the partner-led support."]
  coverage : coverage; [@ocaml.doc "The coverage level for partner-led support."]
}
[@@ocaml.doc "Configuration for partner-led support plans."]

type nonrec resold_unified_operations = {
  charge_account_id : account_id option;
      [@ocaml.doc "The AWS account ID to charge for the support plan."]
  tam_location : Smaws_Lib.Smithy_api.Types.string_;
      [@ocaml.doc "The location of the Technical Account Manager (TAM)."]
  coverage : coverage; [@ocaml.doc "The coverage level for resold unified operations support."]
}
[@@ocaml.doc "Configuration for resold unified operations support plans."]

type nonrec support_plan =
  | ResoldUnifiedOperations of resold_unified_operations
      [@ocaml.doc "Configuration for resold unified operations support plans."]
  | PartnerLedSupport of partner_led_support
      [@ocaml.doc "Configuration for partner-led support plans."]
  | ResoldEnterprise of resold_enterprise
      [@ocaml.doc "Configuration for resold enterprise support plans."]
[@@ocaml.doc "Configuration for different types of support plans."]

type nonrec update_relationship_request = {
  requested_support_plan : support_plan option;
      [@ocaml.doc "The updated support plan for the relationship."]
  display_name : relationship_display_name option;
      [@ocaml.doc "The new display name for the relationship."]
  revision : revision option; [@ocaml.doc "The current revision number of the relationship."]
  program_management_account_identifier : program_management_account_identifier;
      [@ocaml.doc
        "The identifier of the program management account associated with the relationship."]
  identifier : relationship_identifier;
      [@ocaml.doc "The unique identifier of the relationship to update."]
  catalog : catalog; [@ocaml.doc "The catalog identifier for the relationship."]
}
[@@ocaml.doc ""]

type nonrec throttling_exception = {
  quota_code : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The quota code associated with the throttling error."]
  service_code : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The service code associated with the throttling error."]
  message : Smaws_Lib.Smithy_api.Types.string_;
      [@ocaml.doc "A message describing the throttling error."]
}
[@@ocaml.doc "The request was throttled due to too many requests being sent in a short period."]

type nonrec resource_not_found_exception = {
  resource_type : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The type of the resource that was not found."]
  resource_id : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The identifier of the resource that was not found."]
  message : Smaws_Lib.Smithy_api.Types.string_;
      [@ocaml.doc "A message describing the resource not found error."]
}
[@@ocaml.doc "The specified resource was not found."]

type nonrec internal_server_exception = {
  message : Smaws_Lib.Smithy_api.Types.string_;
      [@ocaml.doc "A message describing the internal server error."]
}
[@@ocaml.doc "An internal server error occurred while processing the request."]

type nonrec conflict_exception = {
  resource_type : Smaws_Lib.Smithy_api.Types.string_;
      [@ocaml.doc "The type of the resource that caused the conflict."]
  resource_id : Smaws_Lib.Smithy_api.Types.string_;
      [@ocaml.doc "The identifier of the resource that caused the conflict."]
  message : Smaws_Lib.Smithy_api.Types.string_; [@ocaml.doc "A message describing the conflict."]
}
[@@ocaml.doc
  "The request could not be completed due to a conflict with the current state of the resource."]

type nonrec access_denied_exception = {
  reason : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The reason for the access denial."]
  message : Smaws_Lib.Smithy_api.Types.string_;
      [@ocaml.doc "A message describing the access denial."]
}
[@@ocaml.doc "The request was denied due to insufficient permissions."]

type nonrec program_management_account_id = string [@@ocaml.doc ""]

type nonrec program_management_account_display_name = string [@@ocaml.doc ""]

type nonrec update_program_management_account_detail = {
  display_name : program_management_account_display_name option;
      [@ocaml.doc "The updated display name of the program management account."]
  revision : revision option;
      [@ocaml.doc "The new revision number of the program management account."]
  arn : arn option;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the updated program management account."]
  id : program_management_account_id option;
      [@ocaml.doc "The unique identifier of the updated program management account."]
}
[@@ocaml.doc "Contains details about an updated program management account."]

type nonrec update_program_management_account_response = {
  program_management_account_detail : update_program_management_account_detail option;
      [@ocaml.doc "Details of the updated program management account."]
}
[@@ocaml.doc ""]

type nonrec update_program_management_account_request = {
  display_name : program_management_account_display_name option;
      [@ocaml.doc "The new display name for the program management account."]
  revision : revision option;
      [@ocaml.doc "The current revision number of the program management account."]
  identifier : program_management_account_identifier;
      [@ocaml.doc "The unique identifier of the program management account to update."]
  catalog : catalog; [@ocaml.doc "The catalog identifier for the program management account."]
}
[@@ocaml.doc ""]

type nonrec untag_resource_response = unit [@@ocaml.doc ""]

type nonrec taggable_arn = string [@@ocaml.doc ""]

type nonrec tag_key = string [@@ocaml.doc ""]

type nonrec tag_key_list = tag_key list [@@ocaml.doc ""]

type nonrec untag_resource_request = {
  tag_keys : tag_key_list; [@ocaml.doc "The keys of the tags to remove from the resource."]
  resource_arn : taggable_arn;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the resource to remove tags from."]
}
[@@ocaml.doc ""]

type nonrec tag_value = string [@@ocaml.doc ""]

type nonrec tag_resource_response = unit [@@ocaml.doc ""]

type nonrec tag = {
  value : tag_value; [@ocaml.doc "The value of the tag."]
  key : tag_key; [@ocaml.doc "The key of the tag."]
}
[@@ocaml.doc "A key-value pair that can be associated with a resource."]

type nonrec tag_list = tag list [@@ocaml.doc ""]

type nonrec tag_resource_request = {
  tags : tag_list; [@ocaml.doc "Key-value pairs to associate with the resource."]
  resource_arn : taggable_arn; [@ocaml.doc "The Amazon Resource Name (ARN) of the resource to tag."]
}
[@@ocaml.doc ""]

type nonrec start_service_period_type_sort_name = UPDATED_AT [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec sort_order = DESCENDING [@ocaml.doc ""] | ASCENDING [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec start_service_period_type_sort = {
  sort_by : start_service_period_type_sort_name; [@ocaml.doc "The field to sort by."]
  sort_order : sort_order; [@ocaml.doc "The sort order (ascending or descending)."]
}
[@@ocaml.doc "Sorting options specific to start service period handshakes."]

type nonrec service_period_type =
  | FIXED_COMMITMENT_PERIOD [@ocaml.doc ""]
  | MINIMUM_NOTICE_PERIOD [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec service_period_type_list = service_period_type list [@@ocaml.doc ""]

type nonrec start_service_period_type_filters = {
  service_period_types : service_period_type_list option;
      [@ocaml.doc "Filter by service period types."]
}
[@@ocaml.doc "Filters specific to start service period handshakes."]

type nonrec note = string [@@ocaml.doc ""]

type nonrec minimum_notice_days = string [@@ocaml.doc ""]

type nonrec date_time = Smaws_Lib.CoreTypes.Timestamp.t [@@ocaml.doc ""]

type nonrec start_service_period_payload = {
  end_date : date_time option; [@ocaml.doc "The end date of the service period."]
  minimum_notice_days : minimum_notice_days option;
      [@ocaml.doc "The minimum number of days notice required for changes."]
  service_period_type : service_period_type;
      [@ocaml.doc "The type of service period being started."]
  note : note option;
      [@ocaml.doc "A note providing additional information about the service period."]
  program_management_account_identifier : program_management_account_identifier;
      [@ocaml.doc "The identifier of the program management account."]
}
[@@ocaml.doc "Payload for start service period handshake requests."]

type nonrec start_service_period_handshake_detail = {
  end_date : date_time option; [@ocaml.doc "The end date of the service period."]
  start_date : date_time option; [@ocaml.doc "The start date of the service period."]
  minimum_notice_days : minimum_notice_days option;
      [@ocaml.doc "The minimum number of days notice required for changes."]
  service_period_type : service_period_type option;
      [@ocaml.doc "The type of service period being started."]
  note : note option;
      [@ocaml.doc "A note providing additional information about the service period."]
}
[@@ocaml.doc "Details specific to start service period handshakes."]

type nonrec service_quota_exceeded_exception = {
  quota_code : Smaws_Lib.Smithy_api.Types.string_;
      [@ocaml.doc "The code identifying the specific quota that would be exceeded."]
  resource_type : Smaws_Lib.Smithy_api.Types.string_;
      [@ocaml.doc "The type of the resource that would exceed the quota."]
  resource_id : Smaws_Lib.Smithy_api.Types.string_;
      [@ocaml.doc "The identifier of the resource that would exceed the quota."]
  message : Smaws_Lib.Smithy_api.Types.string_;
      [@ocaml.doc "A message describing the service quota exceeded error."]
}
[@@ocaml.doc "The request would exceed a service quota limit."]

type nonrec sector =
  | GOVERNMENT_EXCEPTION [@ocaml.doc ""]
  | GOVERNMENT [@ocaml.doc ""]
  | COMMERCIAL [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec revoke_service_period_type_sort_name = UPDATED_AT [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec revoke_service_period_type_sort = {
  sort_by : revoke_service_period_type_sort_name; [@ocaml.doc "The field to sort by."]
  sort_order : sort_order; [@ocaml.doc "The sort order (ascending or descending)."]
}
[@@ocaml.doc "Sorting options specific to revoke service period handshakes."]

type nonrec revoke_service_period_type_filters = {
  service_period_types : service_period_type_list option;
      [@ocaml.doc "Filter by service period types."]
}
[@@ocaml.doc "Filters specific to revoke service period handshakes."]

type nonrec revoke_service_period_payload = {
  note : note option; [@ocaml.doc "A note explaining the reason for revoking the service period."]
  program_management_account_identifier : program_management_account_identifier;
      [@ocaml.doc "The identifier of the program management account."]
}
[@@ocaml.doc "Payload for revoke service period handshake requests."]

type nonrec revoke_service_period_handshake_detail = {
  end_date : date_time option; [@ocaml.doc "The end date of the service period being revoked."]
  start_date : date_time option; [@ocaml.doc "The start date of the service period being revoked."]
  minimum_notice_days : minimum_notice_days option;
      [@ocaml.doc "The minimum number of days notice required for revocation."]
  service_period_type : service_period_type option;
      [@ocaml.doc "The type of service period being revoked."]
  note : note option; [@ocaml.doc "A note explaining the reason for revoking the service period."]
}
[@@ocaml.doc "Details specific to revoke service period handshakes."]

type nonrec resale_account_model =
  | SOLUTION_PROVIDER [@ocaml.doc ""]
  | END_CUSTOMER [@ocaml.doc ""]
  | DISTRIBUTOR [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec association_type =
  | INTERNAL [@ocaml.doc ""]
  | END_CUSTOMER [@ocaml.doc ""]
  | DOWNSTREAM_SELLER [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec relationship_summary = {
  start_date : date_time option; [@ocaml.doc "The start date of the relationship."]
  updated_at : date_time option;
      [@ocaml.doc "The timestamp when the relationship was last updated."]
  created_at : date_time option; [@ocaml.doc "The timestamp when the relationship was created."]
  sector : sector option; [@ocaml.doc "The business sector for the relationship."]
  display_name : relationship_display_name option;
      [@ocaml.doc "The display name of the relationship."]
  associated_account_id : account_id option;
      [@ocaml.doc "The AWS account ID associated in this relationship."]
  program_management_account_id : program_management_account_id option;
      [@ocaml.doc "The identifier of the program management account."]
  association_type : association_type option;
      [@ocaml.doc "The type of association for the relationship."]
  catalog : catalog option; [@ocaml.doc "The catalog identifier associated with the relationship."]
  revision : revision option; [@ocaml.doc "The current revision number of the relationship."]
  id : relationship_id option; [@ocaml.doc "The unique identifier of the relationship."]
  arn : arn option; [@ocaml.doc "The Amazon Resource Name (ARN) of the relationship."]
}
[@@ocaml.doc "Summary information about a partner relationship."]

type nonrec relationship_summaries = relationship_summary list [@@ocaml.doc ""]

type nonrec relationship_resource = Smaws_Lib.CoreTypes.Resource.t [@@ocaml.doc ""]

type nonrec relationship_display_name_list = relationship_display_name list [@@ocaml.doc ""]

type nonrec relationship_detail = {
  start_date : date_time option; [@ocaml.doc "The start date of the relationship."]
  updated_at : date_time option;
      [@ocaml.doc "The timestamp when the relationship was last updated."]
  created_at : date_time option; [@ocaml.doc "The timestamp when the relationship was created."]
  sector : sector option; [@ocaml.doc "The business sector for the relationship."]
  resale_account_model : resale_account_model option;
      [@ocaml.doc "The resale account model for the relationship."]
  display_name : relationship_display_name option;
      [@ocaml.doc "The display name of the relationship."]
  associated_account_id : account_id option;
      [@ocaml.doc "The AWS account ID associated in this relationship."]
  program_management_account_id : program_management_account_id option;
      [@ocaml.doc "The identifier of the program management account."]
  association_type : association_type option;
      [@ocaml.doc "The type of association for the relationship."]
  catalog : catalog option; [@ocaml.doc "The catalog identifier associated with the relationship."]
  revision : revision option; [@ocaml.doc "The current revision number of the relationship."]
  id : relationship_id option; [@ocaml.doc "The unique identifier of the relationship."]
  arn : arn option; [@ocaml.doc "The Amazon Resource Name (ARN) of the relationship."]
}
[@@ocaml.doc "Detailed information about a partner relationship."]

type nonrec channel_handshake_id = string [@@ocaml.doc ""]

type nonrec handshake_status =
  | EXPIRED [@ocaml.doc ""]
  | CANCELED [@ocaml.doc ""]
  | REJECTED [@ocaml.doc ""]
  | ACCEPTED [@ocaml.doc ""]
  | PENDING [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec reject_channel_handshake_detail = {
  status : handshake_status option; [@ocaml.doc "The current status of the rejected handshake."]
  arn : arn option; [@ocaml.doc "The Amazon Resource Name (ARN) of the rejected handshake."]
  id : channel_handshake_id option; [@ocaml.doc "The unique identifier of the rejected handshake."]
}
[@@ocaml.doc "Contains details about a rejected channel handshake."]

type nonrec reject_channel_handshake_response = {
  channel_handshake_detail : reject_channel_handshake_detail option;
      [@ocaml.doc "Details of the rejected channel handshake."]
}
[@@ocaml.doc ""]

type nonrec channel_handshake_identifier = string [@@ocaml.doc ""]

type nonrec reject_channel_handshake_request = {
  identifier : channel_handshake_identifier;
      [@ocaml.doc "The unique identifier of the channel handshake to reject."]
  catalog : catalog; [@ocaml.doc "The catalog identifier for the handshake request."]
}
[@@ocaml.doc ""]

type nonrec program_management_account_type_sort_name = UPDATED_AT [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec program_management_account_type_sort = {
  sort_by : program_management_account_type_sort_name; [@ocaml.doc "The field to sort by."]
  sort_order : sort_order; [@ocaml.doc "The sort order (ascending or descending)."]
}
[@@ocaml.doc "Type-specific sorting options for program management accounts."]

type nonrec program =
  | DISTRIBUTION_SELLER [@ocaml.doc ""]
  | DISTRIBUTION [@ocaml.doc ""]
  | SOLUTION_PROVIDER [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec program_list = program list [@@ocaml.doc ""]

type nonrec program_management_account_type_filters = {
  programs : program_list option; [@ocaml.doc "Filter by program types."]
}
[@@ocaml.doc "Type-specific filters for program management accounts."]

type nonrec program_management_account_status =
  | INACTIVE [@ocaml.doc ""]
  | ACTIVE [@ocaml.doc ""]
  | PENDING [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec program_management_account_summary = {
  status : program_management_account_status option;
      [@ocaml.doc "The current status of the program management account."]
  start_date : date_time option; [@ocaml.doc "The start date of the program management account."]
  updated_at : date_time option; [@ocaml.doc "The timestamp when the account was last updated."]
  created_at : date_time option; [@ocaml.doc "The timestamp when the account was created."]
  arn : arn option; [@ocaml.doc "The Amazon Resource Name (ARN) of the program management account."]
  account_id : account_id option;
      [@ocaml.doc "The AWS account ID associated with the program management account."]
  display_name : program_management_account_display_name option;
      [@ocaml.doc "The display name of the program management account."]
  program : program option; [@ocaml.doc "The program type for the management account."]
  catalog : catalog option; [@ocaml.doc "The catalog identifier associated with the account."]
  revision : revision option;
      [@ocaml.doc "The current revision number of the program management account."]
  id : program_management_account_id option;
      [@ocaml.doc "The unique identifier of the program management account."]
}
[@@ocaml.doc "Summary information about a program management account."]

type nonrec program_management_account_summaries = program_management_account_summary list
[@@ocaml.doc ""]

type nonrec program_management_account_status_list = program_management_account_status list
[@@ocaml.doc ""]

type nonrec program_management_account_resource = Smaws_Lib.CoreTypes.Resource.t [@@ocaml.doc ""]

type nonrec program_management_account_identifier_list = program_management_account_identifier list
[@@ocaml.doc ""]

type nonrec program_management_account_handshake_detail = {
  program : program option; [@ocaml.doc "The program associated with the handshake."]
}
[@@ocaml.doc "Details specific to program management account handshakes."]

type nonrec program_management_account_display_name_list =
  program_management_account_display_name list
[@@ocaml.doc ""]

type nonrec partner_profile_display_name = string [@@ocaml.doc ""]

type nonrec list_tags_for_resource_response = {
  tags : tag_list option; [@ocaml.doc "Key-value pairs associated with the resource."]
}
[@@ocaml.doc ""]

type nonrec list_tags_for_resource_request = {
  resource_arn : taggable_arn;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the resource to list tags for."]
}
[@@ocaml.doc ""]

type nonrec participant_type = RECEIVER [@ocaml.doc ""] | SENDER [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec next_token = string [@@ocaml.doc ""]

type nonrec list_relationships_sort_name = UPDATED_AT [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec list_relationships_sort_base = {
  sort_by : list_relationships_sort_name; [@ocaml.doc "The field to sort by."]
  sort_order : sort_order; [@ocaml.doc "The sort order (ascending or descending)."]
}
[@@ocaml.doc "Base sorting configuration for relationships."]

type nonrec list_relationships_response = {
  next_token : next_token option;
      [@ocaml.doc "Token for retrieving the next page of results, if available."]
  items : relationship_summaries option; [@ocaml.doc "List of relationships matching the criteria."]
}
[@@ocaml.doc ""]

type nonrec account_id_list = account_id list [@@ocaml.doc ""]

type nonrec association_type_list = association_type list [@@ocaml.doc ""]

type nonrec list_relationships_request = {
  next_token : next_token option; [@ocaml.doc "Token for retrieving the next page of results."]
  sort : list_relationships_sort_base option; [@ocaml.doc "Sorting options for the results."]
  program_management_account_identifiers : program_management_account_identifier_list option;
      [@ocaml.doc "Filter by program management account identifiers."]
  display_names : relationship_display_name_list option; [@ocaml.doc "Filter by display names."]
  association_types : association_type_list option; [@ocaml.doc "Filter by association types."]
  associated_account_ids : account_id_list option;
      [@ocaml.doc "Filter by associated AWS account IDs."]
  max_results : Smaws_Lib.Smithy_api.Types.integer option;
      [@ocaml.doc "The maximum number of results to return in a single call."]
  catalog : catalog; [@ocaml.doc "The catalog identifier to filter relationships."]
}
[@@ocaml.doc ""]

type nonrec list_program_management_accounts_sort_name = UPDATED_AT [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec list_program_management_accounts_sort_base = {
  sort_by : list_program_management_accounts_sort_name; [@ocaml.doc "The field to sort by."]
  sort_order : sort_order; [@ocaml.doc "The sort order (ascending or descending)."]
}
[@@ocaml.doc "Base sorting configuration for program management accounts."]

type nonrec list_program_management_accounts_response = {
  next_token : next_token option;
      [@ocaml.doc "Token for retrieving the next page of results, if available."]
  items : program_management_account_summaries option;
      [@ocaml.doc "List of program management accounts matching the criteria."]
}
[@@ocaml.doc ""]

type nonrec list_program_management_accounts_request = {
  next_token : next_token option; [@ocaml.doc "Token for retrieving the next page of results."]
  sort : list_program_management_accounts_sort_base option;
      [@ocaml.doc "Sorting options for the results."]
  statuses : program_management_account_status_list option;
      [@ocaml.doc "Filter by program management account statuses."]
  account_ids : account_id_list option; [@ocaml.doc "Filter by AWS account IDs."]
  programs : program_list option; [@ocaml.doc "Filter by program types."]
  display_names : program_management_account_display_name_list option;
      [@ocaml.doc "Filter by display names."]
  max_results : Smaws_Lib.Smithy_api.Types.integer option;
      [@ocaml.doc "The maximum number of results to return in a single call."]
  catalog : catalog; [@ocaml.doc "The catalog identifier to filter accounts."]
}
[@@ocaml.doc ""]

type nonrec list_channel_handshakes_type_sort =
  | ProgramManagementAccountTypeSort of program_management_account_type_sort
      [@ocaml.doc "Sorting options specific to program management account handshakes."]
  | RevokeServicePeriodTypeSort of revoke_service_period_type_sort
      [@ocaml.doc "Sorting options specific to revoke service period handshakes."]
  | StartServicePeriodTypeSort of start_service_period_type_sort
      [@ocaml.doc "Sorting options specific to start service period handshakes."]
[@@ocaml.doc "Type-specific sorting options for listing channel handshakes."]

type nonrec list_channel_handshakes_type_filters =
  | ProgramManagementAccountTypeFilters of program_management_account_type_filters
      [@ocaml.doc "Filters specific to program management account handshakes."]
  | RevokeServicePeriodTypeFilters of revoke_service_period_type_filters
      [@ocaml.doc "Filters specific to revoke service period handshakes."]
  | StartServicePeriodTypeFilters of start_service_period_type_filters
      [@ocaml.doc "Filters specific to start service period handshakes."]
[@@ocaml.doc "Type-specific filters for listing channel handshakes."]

type nonrec handshake_type =
  | PROGRAM_MANAGEMENT_ACCOUNT [@ocaml.doc ""]
  | REVOKE_SERVICE_PERIOD [@ocaml.doc ""]
  | START_SERVICE_PERIOD [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec associated_resource_id = string [@@ocaml.doc ""]

type nonrec handshake_detail =
  | ProgramManagementAccountHandshakeDetail of program_management_account_handshake_detail
      [@ocaml.doc "Details for a program management account handshake."]
  | RevokeServicePeriodHandshakeDetail of revoke_service_period_handshake_detail
      [@ocaml.doc "Details for a revoke service period handshake."]
  | StartServicePeriodHandshakeDetail of start_service_period_handshake_detail
      [@ocaml.doc "Details for a start service period handshake."]
[@@ocaml.doc "Contains detailed information about different types of handshakes."]

type nonrec channel_handshake_summary = {
  status : handshake_status option; [@ocaml.doc "The current status of the handshake."]
  updated_at : date_time option; [@ocaml.doc "The timestamp when the handshake was last updated."]
  created_at : date_time option; [@ocaml.doc "The timestamp when the handshake was created."]
  detail : handshake_detail option; [@ocaml.doc "Detailed information about the handshake."]
  associated_resource_id : associated_resource_id option;
      [@ocaml.doc "The identifier of the resource associated with the handshake."]
  receiver_account_id : account_id option;
      [@ocaml.doc "The AWS account ID of the handshake receiver."]
  sender_display_name : partner_profile_display_name option;
      [@ocaml.doc "The display name of the handshake sender."]
  sender_account_id : account_id option; [@ocaml.doc "The AWS account ID of the handshake sender."]
  owner_account_id : account_id option; [@ocaml.doc "The AWS account ID of the handshake owner."]
  handshake_type : handshake_type option; [@ocaml.doc "The type of the handshake."]
  catalog : catalog option; [@ocaml.doc "The catalog identifier associated with the handshake."]
  arn : arn option; [@ocaml.doc "The Amazon Resource Name (ARN) of the handshake."]
  id : channel_handshake_id option; [@ocaml.doc "The unique identifier of the handshake."]
}
[@@ocaml.doc "Summary information about a channel handshake."]

type nonrec channel_handshake_summaries = channel_handshake_summary list [@@ocaml.doc ""]

type nonrec list_channel_handshakes_response = {
  next_token : next_token option;
      [@ocaml.doc "Token for retrieving the next page of results, if available."]
  items : channel_handshake_summaries option;
      [@ocaml.doc "List of channel handshakes matching the criteria."]
}
[@@ocaml.doc ""]

type nonrec handshake_status_list = handshake_status list [@@ocaml.doc ""]

type nonrec associated_resource_identifier = string [@@ocaml.doc ""]

type nonrec associated_resource_identifier_list = associated_resource_identifier list
[@@ocaml.doc ""]

type nonrec list_channel_handshakes_request = {
  next_token : next_token option; [@ocaml.doc "Token for retrieving the next page of results."]
  handshake_type_sort : list_channel_handshakes_type_sort option;
      [@ocaml.doc "Type-specific sorting options for handshakes."]
  handshake_type_filters : list_channel_handshakes_type_filters option;
      [@ocaml.doc "Type-specific filters for handshakes."]
  associated_resource_identifiers : associated_resource_identifier_list option;
      [@ocaml.doc "Filter by associated resource identifiers."]
  statuses : handshake_status_list option; [@ocaml.doc "Filter results by handshake status."]
  max_results : Smaws_Lib.Smithy_api.Types.integer option;
      [@ocaml.doc "The maximum number of results to return in a single call."]
  participant_type : participant_type;
      [@ocaml.doc "Filter by participant type (sender or receiver)."]
  catalog : catalog; [@ocaml.doc "The catalog identifier to filter handshakes."]
  handshake_type : handshake_type; [@ocaml.doc "Filter results by handshake type."]
}
[@@ocaml.doc ""]

type nonrec get_relationship_response = {
  relationship_detail : relationship_detail option;
      [@ocaml.doc "Details of the requested relationship."]
}
[@@ocaml.doc ""]

type nonrec get_relationship_request = {
  identifier : relationship_identifier;
      [@ocaml.doc "The unique identifier of the relationship to retrieve."]
  program_management_account_identifier : program_management_account_identifier;
      [@ocaml.doc
        "The identifier of the program management account associated with the relationship."]
  catalog : catalog; [@ocaml.doc "The catalog identifier for the relationship."]
}
[@@ocaml.doc ""]

type nonrec delete_relationship_response = unit [@@ocaml.doc ""]

type nonrec client_token = string [@@ocaml.doc ""]

type nonrec delete_relationship_request = {
  client_token : client_token option;
      [@ocaml.doc "A unique, case-sensitive identifier to ensure idempotency of the request."]
  program_management_account_identifier : program_management_account_identifier;
      [@ocaml.doc
        "The identifier of the program management account associated with the relationship."]
  identifier : relationship_identifier;
      [@ocaml.doc "The unique identifier of the relationship to delete."]
  catalog : catalog; [@ocaml.doc "The catalog identifier for the relationship."]
}
[@@ocaml.doc ""]

type nonrec delete_program_management_account_response = unit [@@ocaml.doc ""]

type nonrec delete_program_management_account_request = {
  client_token : client_token option;
      [@ocaml.doc "A unique, case-sensitive identifier to ensure idempotency of the request."]
  identifier : program_management_account_identifier;
      [@ocaml.doc "The unique identifier of the program management account to delete."]
  catalog : catalog; [@ocaml.doc "The catalog identifier for the program management account."]
}
[@@ocaml.doc ""]

type nonrec create_relationship_detail = {
  id : relationship_id option; [@ocaml.doc "The unique identifier of the created relationship."]
  arn : arn option; [@ocaml.doc "The Amazon Resource Name (ARN) of the created relationship."]
}
[@@ocaml.doc "Contains details about a newly created relationship."]

type nonrec create_relationship_response = {
  relationship_detail : create_relationship_detail option;
      [@ocaml.doc "Details of the created relationship."]
}
[@@ocaml.doc ""]

type nonrec create_relationship_request = {
  requested_support_plan : support_plan option;
      [@ocaml.doc "The support plan requested for this relationship."]
  tags : tag_list option; [@ocaml.doc "Key-value pairs to associate with the relationship."]
  client_token : client_token option;
      [@ocaml.doc "A unique, case-sensitive identifier to ensure idempotency of the request."]
  sector : sector; [@ocaml.doc "The business sector for the relationship."]
  resale_account_model : resale_account_model option;
      [@ocaml.doc "The resale account model for the relationship."]
  display_name : relationship_display_name;
      [@ocaml.doc "A human-readable name for the relationship."]
  associated_account_id : account_id;
      [@ocaml.doc "The AWS account ID to associate in this relationship."]
  program_management_account_identifier : program_management_account_identifier;
      [@ocaml.doc "The identifier of the program management account for this relationship."]
  association_type : association_type;
      [@ocaml.doc "The type of association for the relationship (e.g., reseller, distributor)."]
  catalog : catalog; [@ocaml.doc "The catalog identifier for the relationship."]
}
[@@ocaml.doc ""]

type nonrec create_program_management_account_detail = {
  arn : arn option;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the created program management account."]
  id : program_management_account_id option;
      [@ocaml.doc "The unique identifier of the created program management account."]
}
[@@ocaml.doc "Contains details about a newly created program management account."]

type nonrec create_program_management_account_response = {
  program_management_account_detail : create_program_management_account_detail option;
      [@ocaml.doc "Details of the created program management account."]
}
[@@ocaml.doc ""]

type nonrec create_program_management_account_request = {
  tags : tag_list option;
      [@ocaml.doc "Key-value pairs to associate with the program management account."]
  client_token : client_token option;
      [@ocaml.doc "A unique, case-sensitive identifier to ensure idempotency of the request."]
  account_id : account_id;
      [@ocaml.doc "The AWS account ID to associate with the program management account."]
  display_name : program_management_account_display_name;
      [@ocaml.doc "A human-readable name for the program management account."]
  program : program; [@ocaml.doc "The program type for the management account."]
  catalog : catalog; [@ocaml.doc "The catalog identifier for the program management account."]
}
[@@ocaml.doc ""]

type nonrec create_channel_handshake_detail = {
  arn : arn option; [@ocaml.doc "The Amazon Resource Name (ARN) of the created handshake."]
  id : channel_handshake_id option; [@ocaml.doc "The unique identifier of the created handshake."]
}
[@@ocaml.doc "Contains details about a newly created channel handshake."]

type nonrec create_channel_handshake_response = {
  channel_handshake_detail : create_channel_handshake_detail option;
      [@ocaml.doc "Details of the created channel handshake."]
}
[@@ocaml.doc ""]

type nonrec channel_handshake_payload =
  | RevokeServicePeriodPayload of revoke_service_period_payload
      [@ocaml.doc "Payload for revoking a service period handshake."]
  | StartServicePeriodPayload of start_service_period_payload
      [@ocaml.doc "Payload for starting a service period handshake."]
[@@ocaml.doc "Contains the payload data for different types of channel handshakes."]

type nonrec create_channel_handshake_request = {
  tags : tag_list option; [@ocaml.doc "Key-value pairs to associate with the channel handshake."]
  client_token : client_token option;
      [@ocaml.doc "A unique, case-sensitive identifier to ensure idempotency of the request."]
  payload : channel_handshake_payload option;
      [@ocaml.doc "The payload containing specific details for the handshake type."]
  associated_resource_identifier : associated_resource_identifier;
      [@ocaml.doc "The identifier of the resource associated with this handshake."]
  catalog : catalog; [@ocaml.doc "The catalog identifier for the handshake request."]
  handshake_type : handshake_type;
      [@ocaml.doc
        "The type of handshake to create (e.g., start service period, revoke service period)."]
}
[@@ocaml.doc ""]

type nonrec channel_handshake_resource = Smaws_Lib.CoreTypes.Resource.t [@@ocaml.doc ""]

type nonrec cancel_channel_handshake_detail = {
  status : handshake_status option; [@ocaml.doc "The current status of the canceled handshake."]
  arn : arn option; [@ocaml.doc "The Amazon Resource Name (ARN) of the canceled handshake."]
  id : channel_handshake_id option; [@ocaml.doc "The unique identifier of the canceled handshake."]
}
[@@ocaml.doc "Contains details about a canceled channel handshake."]

type nonrec cancel_channel_handshake_response = {
  channel_handshake_detail : cancel_channel_handshake_detail option;
      [@ocaml.doc "Details of the canceled channel handshake."]
}
[@@ocaml.doc ""]

type nonrec cancel_channel_handshake_request = {
  identifier : channel_handshake_identifier;
      [@ocaml.doc "The unique identifier of the channel handshake to cancel."]
  catalog : catalog; [@ocaml.doc "The catalog identifier for the handshake request."]
}
[@@ocaml.doc ""]

type nonrec accept_channel_handshake_detail = {
  status : handshake_status option; [@ocaml.doc "The current status of the accepted handshake."]
  arn : arn option; [@ocaml.doc "The Amazon Resource Name (ARN) of the accepted handshake."]
  id : channel_handshake_id option; [@ocaml.doc "The unique identifier of the accepted handshake."]
}
[@@ocaml.doc "Contains details about an accepted channel handshake."]

type nonrec accept_channel_handshake_response = {
  channel_handshake_detail : accept_channel_handshake_detail option;
      [@ocaml.doc "Details of the accepted channel handshake."]
}
[@@ocaml.doc ""]

type nonrec accept_channel_handshake_request = {
  identifier : channel_handshake_identifier;
      [@ocaml.doc "The unique identifier of the channel handshake to accept."]
  catalog : catalog; [@ocaml.doc "The catalog identifier for the handshake request."]
}
[@@ocaml.doc ""]
