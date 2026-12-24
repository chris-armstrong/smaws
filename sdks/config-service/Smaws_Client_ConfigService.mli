(** Config Service client library built on EIO. *)

open Types

(** {1:types Types} *)

module Types = Types

(** {1:builders Builders} *)

val make_untag_resource_request :
  tag_keys:tag_key_list -> resource_arn:amazon_resource_name -> unit -> untag_resource_request

val make_aggregate_resource_identifier :
  ?resource_name:resource_name ->
  resource_type:resource_type ->
  resource_id:resource_id ->
  source_region:aws_region ->
  source_account_id:account_id ->
  unit ->
  aggregate_resource_identifier

val make_time_window : ?end_time:date -> ?start_time:date -> unit -> time_window

val make_template_ssm_document_details :
  ?document_version:ssm_document_version ->
  document_name:ssm_document_name ->
  unit ->
  template_ssm_document_details

val make_tag : ?value:tag_value -> ?key:tag_key -> unit -> tag

val make_tag_resource_request :
  tags:tag_list -> resource_arn:amazon_resource_name -> unit -> tag_resource_request

val make_stored_query_metadata :
  ?description:query_description ->
  query_name:query_name ->
  query_arn:query_arn ->
  query_id:query_id ->
  unit ->
  stored_query_metadata

val make_stored_query :
  ?expression:query_expression ->
  ?description:query_description ->
  ?query_arn:query_arn ->
  ?query_id:query_id ->
  query_name:query_name ->
  unit ->
  stored_query

val make_stop_configuration_recorder_request :
  configuration_recorder_name:recorder_name -> unit -> stop_configuration_recorder_request

val make_status_detail_filters :
  ?member_account_rule_status:member_account_rule_status ->
  ?account_id:account_id ->
  unit ->
  status_detail_filters

val make_static_value : values:static_parameter_values -> unit -> static_value

val make_start_resource_evaluation_response :
  ?resource_evaluation_id:resource_evaluation_id -> unit -> start_resource_evaluation_response

val make_resource_details :
  ?resource_configuration_schema_type:resource_configuration_schema_type ->
  resource_configuration:resource_configuration ->
  resource_type:string_with_char_limit256 ->
  resource_id:base_resource_id ->
  unit ->
  resource_details

val make_evaluation_context :
  ?evaluation_context_identifier:evaluation_context_identifier -> unit -> evaluation_context

val make_start_resource_evaluation_request :
  ?client_token:client_token ->
  ?evaluation_timeout:evaluation_timeout ->
  ?evaluation_context:evaluation_context ->
  evaluation_mode:evaluation_mode ->
  resource_details:resource_details ->
  unit ->
  start_resource_evaluation_request

val make_resource_key :
  resource_id:resource_id -> resource_type:resource_type -> unit -> resource_key

val make_start_remediation_execution_response :
  ?failed_items:resource_keys ->
  ?failure_message:string_ ->
  unit ->
  start_remediation_execution_response

val make_start_remediation_execution_request :
  resource_keys:resource_keys ->
  config_rule_name:config_rule_name ->
  unit ->
  start_remediation_execution_request

val make_start_configuration_recorder_request :
  configuration_recorder_name:recorder_name -> unit -> start_configuration_recorder_request

val make_start_config_rules_evaluation_response : unit -> unit

val make_start_config_rules_evaluation_request :
  ?config_rule_names:reevaluate_config_rule_names -> unit -> start_config_rules_evaluation_request

val make_field_info : ?name:field_name -> unit -> field_info
val make_query_info : ?select_fields:field_info_list -> unit -> query_info

val make_select_resource_config_response :
  ?next_token:next_token ->
  ?query_info:query_info ->
  ?results:results ->
  unit ->
  select_resource_config_response

val make_select_resource_config_request :
  ?next_token:next_token ->
  ?limit:limit ->
  expression:expression ->
  unit ->
  select_resource_config_request

val make_select_aggregate_resource_config_response :
  ?next_token:next_token ->
  ?query_info:query_info ->
  ?results:results ->
  unit ->
  select_aggregate_resource_config_response

val make_select_aggregate_resource_config_request :
  ?next_token:next_token ->
  ?max_results:limit ->
  ?limit:limit ->
  configuration_aggregator_name:configuration_aggregator_name ->
  expression:expression ->
  unit ->
  select_aggregate_resource_config_request

val make_put_stored_query_response : ?query_arn:query_arn -> unit -> put_stored_query_response

val make_put_stored_query_request :
  ?tags:tags_list -> stored_query:stored_query -> unit -> put_stored_query_request

val make_put_service_linked_configuration_recorder_response :
  ?name:recorder_name ->
  ?arn:amazon_resource_name ->
  unit ->
  put_service_linked_configuration_recorder_response

val make_put_service_linked_configuration_recorder_request :
  ?tags:tags_list ->
  service_principal:service_principal ->
  unit ->
  put_service_linked_configuration_recorder_request

val make_retention_configuration :
  retention_period_in_days:retention_period_in_days ->
  name:retention_configuration_name ->
  unit ->
  retention_configuration

val make_put_retention_configuration_response :
  ?retention_configuration:retention_configuration -> unit -> put_retention_configuration_response

val make_put_retention_configuration_request :
  retention_period_in_days:retention_period_in_days -> unit -> put_retention_configuration_request

val make_put_resource_config_request :
  ?tags:tags ->
  ?resource_name:resource_name ->
  configuration:configuration ->
  resource_id:resource_id ->
  schema_version_id:schema_version_id ->
  resource_type:resource_type_string ->
  unit ->
  put_resource_config_request

val make_remediation_exception :
  ?expiration_time:date ->
  ?message:string_with_char_limit1024 ->
  resource_id:string_with_char_limit1024 ->
  resource_type:string_with_char_limit256 ->
  config_rule_name:config_rule_name ->
  unit ->
  remediation_exception

val make_failed_remediation_exception_batch :
  ?failed_items:remediation_exceptions ->
  ?failure_message:string_ ->
  unit ->
  failed_remediation_exception_batch

val make_put_remediation_exceptions_response :
  ?failed_batches:failed_remediation_exception_batches ->
  unit ->
  put_remediation_exceptions_response

val make_remediation_exception_resource_key :
  ?resource_id:string_with_char_limit1024 ->
  ?resource_type:string_with_char_limit256 ->
  unit ->
  remediation_exception_resource_key

val make_put_remediation_exceptions_request :
  ?expiration_time:date ->
  ?message:string_with_char_limit1024 ->
  resource_keys:remediation_exception_resource_keys ->
  config_rule_name:config_rule_name ->
  unit ->
  put_remediation_exceptions_request

val make_resource_value : value:resource_value_type -> unit -> resource_value

val make_remediation_parameter_value :
  ?static_value:static_value ->
  ?resource_value:resource_value ->
  unit ->
  remediation_parameter_value

val make_ssm_controls :
  ?error_percentage:percentage ->
  ?concurrent_execution_rate_percentage:percentage ->
  unit ->
  ssm_controls

val make_execution_controls : ?ssm_controls:ssm_controls -> unit -> execution_controls

val make_remediation_configuration :
  ?created_by_service:string_with_char_limit1024 ->
  ?arn:string_with_char_limit1024 ->
  ?retry_attempt_seconds:auto_remediation_attempt_seconds ->
  ?maximum_automatic_attempts:auto_remediation_attempts ->
  ?execution_controls:execution_controls ->
  ?automatic:boolean_ ->
  ?resource_type:string_ ->
  ?parameters:remediation_parameters ->
  ?target_version:string_ ->
  target_id:string_with_char_limit256 ->
  target_type:remediation_target_type ->
  config_rule_name:config_rule_name ->
  unit ->
  remediation_configuration

val make_failed_remediation_batch :
  ?failed_items:remediation_configurations ->
  ?failure_message:string_ ->
  unit ->
  failed_remediation_batch

val make_put_remediation_configurations_response :
  ?failed_batches:failed_remediation_batches -> unit -> put_remediation_configurations_response

val make_put_remediation_configurations_request :
  remediation_configurations:remediation_configurations ->
  unit ->
  put_remediation_configurations_request

val make_put_organization_conformance_pack_response :
  ?organization_conformance_pack_arn:string_with_char_limit256 ->
  unit ->
  put_organization_conformance_pack_response

val make_conformance_pack_input_parameter :
  parameter_value:parameter_value ->
  parameter_name:parameter_name ->
  unit ->
  conformance_pack_input_parameter

val make_put_organization_conformance_pack_request :
  ?tags:tags_list ->
  ?excluded_accounts:excluded_accounts ->
  ?conformance_pack_input_parameters:conformance_pack_input_parameters ->
  ?delivery_s3_key_prefix:delivery_s3_key_prefix ->
  ?delivery_s3_bucket:delivery_s3_bucket ->
  ?template_body:template_body ->
  ?template_s3_uri:template_s3_uri ->
  organization_conformance_pack_name:organization_conformance_pack_name ->
  unit ->
  put_organization_conformance_pack_request

val make_put_organization_config_rule_response :
  ?organization_config_rule_arn:string_with_char_limit256 ->
  unit ->
  put_organization_config_rule_response

val make_organization_managed_rule_metadata :
  ?tag_value_scope:string_with_char_limit256 ->
  ?tag_key_scope:string_with_char_limit128 ->
  ?resource_id_scope:string_with_char_limit768 ->
  ?resource_types_scope:resource_types_scope ->
  ?maximum_execution_frequency:maximum_execution_frequency ->
  ?input_parameters:string_with_char_limit1024 ->
  ?description:string_with_char_limit256_min0 ->
  rule_identifier:string_with_char_limit256 ->
  unit ->
  organization_managed_rule_metadata

val make_organization_custom_rule_metadata :
  ?tag_value_scope:string_with_char_limit256 ->
  ?tag_key_scope:string_with_char_limit128 ->
  ?resource_id_scope:string_with_char_limit768 ->
  ?resource_types_scope:resource_types_scope ->
  ?maximum_execution_frequency:maximum_execution_frequency ->
  ?input_parameters:string_with_char_limit1024 ->
  ?description:string_with_char_limit256_min0 ->
  organization_config_rule_trigger_types:organization_config_rule_trigger_types ->
  lambda_function_arn:string_with_char_limit256 ->
  unit ->
  organization_custom_rule_metadata

val make_organization_custom_policy_rule_metadata :
  ?debug_log_delivery_accounts:debug_log_delivery_accounts ->
  ?tag_value_scope:string_with_char_limit256 ->
  ?tag_key_scope:string_with_char_limit128 ->
  ?resource_id_scope:string_with_char_limit768 ->
  ?resource_types_scope:resource_types_scope ->
  ?maximum_execution_frequency:maximum_execution_frequency ->
  ?input_parameters:string_with_char_limit1024 ->
  ?organization_config_rule_trigger_types:organization_config_rule_trigger_type_no_s_ns ->
  ?description:string_with_char_limit256_min0 ->
  policy_text:policy_text ->
  policy_runtime:policy_runtime ->
  unit ->
  organization_custom_policy_rule_metadata

val make_put_organization_config_rule_request :
  ?tags:tags_list ->
  ?organization_custom_policy_rule_metadata:organization_custom_policy_rule_metadata ->
  ?excluded_accounts:excluded_accounts ->
  ?organization_custom_rule_metadata:organization_custom_rule_metadata ->
  ?organization_managed_rule_metadata:organization_managed_rule_metadata ->
  organization_config_rule_name:organization_config_rule_name ->
  unit ->
  put_organization_config_rule_request

val make_put_external_evaluation_response : unit -> unit

val make_external_evaluation :
  ?annotation:string_with_char_limit256 ->
  ordering_timestamp:ordering_timestamp ->
  compliance_type:compliance_type ->
  compliance_resource_id:base_resource_id ->
  compliance_resource_type:string_with_char_limit256 ->
  unit ->
  external_evaluation

val make_put_external_evaluation_request :
  external_evaluation:external_evaluation ->
  config_rule_name:config_rule_name ->
  unit ->
  put_external_evaluation_request

val make_evaluation :
  ?annotation:string_with_char_limit256 ->
  ordering_timestamp:ordering_timestamp ->
  compliance_type:compliance_type ->
  compliance_resource_id:base_resource_id ->
  compliance_resource_type:string_with_char_limit256 ->
  unit ->
  evaluation

val make_put_evaluations_response :
  ?failed_evaluations:evaluations -> unit -> put_evaluations_response

val make_put_evaluations_request :
  ?test_mode:boolean_ ->
  ?evaluations:evaluations ->
  result_token:string_ ->
  unit ->
  put_evaluations_request

val make_config_snapshot_delivery_properties :
  ?delivery_frequency:maximum_execution_frequency -> unit -> config_snapshot_delivery_properties

val make_delivery_channel :
  ?config_snapshot_delivery_properties:config_snapshot_delivery_properties ->
  ?sns_topic_ar_n:string_ ->
  ?s3_kms_key_arn:string_ ->
  ?s3_key_prefix:string_ ->
  ?s3_bucket_name:string_ ->
  ?name:channel_name ->
  unit ->
  delivery_channel

val make_put_delivery_channel_request :
  delivery_channel:delivery_channel -> unit -> put_delivery_channel_request

val make_put_conformance_pack_response :
  ?conformance_pack_arn:conformance_pack_arn -> unit -> put_conformance_pack_response

val make_put_conformance_pack_request :
  ?tags:tags_list ->
  ?template_ssm_document_details:template_ssm_document_details ->
  ?conformance_pack_input_parameters:conformance_pack_input_parameters ->
  ?delivery_s3_key_prefix:delivery_s3_key_prefix ->
  ?delivery_s3_bucket:delivery_s3_bucket ->
  ?template_body:template_body ->
  ?template_s3_uri:template_s3_uri ->
  conformance_pack_name:conformance_pack_name ->
  unit ->
  put_conformance_pack_request

val make_exclusion_by_resource_types :
  ?resource_types:resource_type_list -> unit -> exclusion_by_resource_types

val make_recording_strategy : ?use_only:recording_strategy_type -> unit -> recording_strategy

val make_recording_group :
  ?recording_strategy:recording_strategy ->
  ?exclusion_by_resource_types:exclusion_by_resource_types ->
  ?resource_types:resource_type_list ->
  ?include_global_resource_types:include_global_resource_types ->
  ?all_supported:all_supported ->
  unit ->
  recording_group

val make_recording_mode_override :
  ?description:description ->
  recording_frequency:recording_frequency ->
  resource_types:recording_mode_resource_types_list ->
  unit ->
  recording_mode_override

val make_recording_mode :
  ?recording_mode_overrides:recording_mode_overrides ->
  recording_frequency:recording_frequency ->
  unit ->
  recording_mode

val make_configuration_recorder :
  ?service_principal:service_principal ->
  ?recording_scope:recording_scope ->
  ?recording_mode:recording_mode ->
  ?recording_group:recording_group ->
  ?role_ar_n:string_ ->
  ?name:recorder_name ->
  ?arn:amazon_resource_name ->
  unit ->
  configuration_recorder

val make_put_configuration_recorder_request :
  ?tags:tags_list ->
  configuration_recorder:configuration_recorder ->
  unit ->
  put_configuration_recorder_request

val make_account_aggregation_source :
  ?aws_regions:aggregator_region_list ->
  ?all_aws_regions:boolean_ ->
  account_ids:account_aggregation_source_account_list ->
  unit ->
  account_aggregation_source

val make_organization_aggregation_source :
  ?all_aws_regions:boolean_ ->
  ?aws_regions:aggregator_region_list ->
  role_arn:string_ ->
  unit ->
  organization_aggregation_source

val make_aggregator_filter_resource_type :
  ?value:resource_type_value_list ->
  ?type_:aggregator_filter_type ->
  unit ->
  aggregator_filter_resource_type

val make_aggregator_filter_service_principal :
  ?value:service_principal_value_list ->
  ?type_:aggregator_filter_type ->
  unit ->
  aggregator_filter_service_principal

val make_aggregator_filters :
  ?service_principal:aggregator_filter_service_principal ->
  ?resource_type:aggregator_filter_resource_type ->
  unit ->
  aggregator_filters

val make_configuration_aggregator :
  ?aggregator_filters:aggregator_filters ->
  ?created_by:string_with_char_limit256 ->
  ?last_updated_time:date ->
  ?creation_time:date ->
  ?organization_aggregation_source:organization_aggregation_source ->
  ?account_aggregation_sources:account_aggregation_source_list ->
  ?configuration_aggregator_arn:configuration_aggregator_arn ->
  ?configuration_aggregator_name:configuration_aggregator_name ->
  unit ->
  configuration_aggregator

val make_put_configuration_aggregator_response :
  ?configuration_aggregator:configuration_aggregator ->
  unit ->
  put_configuration_aggregator_response

val make_put_configuration_aggregator_request :
  ?aggregator_filters:aggregator_filters ->
  ?tags:tags_list ->
  ?organization_aggregation_source:organization_aggregation_source ->
  ?account_aggregation_sources:account_aggregation_source_list ->
  configuration_aggregator_name:configuration_aggregator_name ->
  unit ->
  put_configuration_aggregator_request

val make_scope :
  ?service_principals:service_principals ->
  ?compliance_resource_id:base_resource_id ->
  ?tag_value:string_with_char_limit256 ->
  ?tag_key:string_with_char_limit128 ->
  ?compliance_resource_types:compliance_resource_types ->
  unit ->
  scope

val make_source_detail :
  ?maximum_execution_frequency:maximum_execution_frequency ->
  ?message_type:message_type ->
  ?event_source:event_source ->
  unit ->
  source_detail

val make_custom_policy_details :
  ?enable_debug_log_delivery:boolean_ ->
  policy_text:policy_text ->
  policy_runtime:policy_runtime ->
  unit ->
  custom_policy_details

val make_source :
  ?custom_policy_details:custom_policy_details ->
  ?source_details:source_details ->
  ?source_identifier:string_with_char_limit256 ->
  owner:owner ->
  unit ->
  source

val make_evaluation_mode_configuration :
  ?mode:evaluation_mode -> unit -> evaluation_mode_configuration

val make_config_rule :
  ?rule_evaluation_visibility:rule_evaluation_visibility ->
  ?evaluation_modes:evaluation_modes ->
  ?created_by:string_with_char_limit256 ->
  ?config_rule_state:config_rule_state ->
  ?maximum_execution_frequency:maximum_execution_frequency ->
  ?input_parameters:string_with_char_limit1024 ->
  ?scope:scope ->
  ?description:emptiable_string_with_char_limit256 ->
  ?config_rule_id:string_with_char_limit64 ->
  ?config_rule_arn:string_with_char_limit256 ->
  ?config_rule_name:config_rule_name ->
  source:source ->
  unit ->
  config_rule

val make_put_config_rule_request :
  ?tags:tags_list -> config_rule:config_rule -> unit -> put_config_rule_request

val make_aggregation_authorization :
  ?creation_time:date ->
  ?authorized_aws_region:aws_region ->
  ?authorized_account_id:account_id ->
  ?aggregation_authorization_arn:string_ ->
  unit ->
  aggregation_authorization

val make_put_aggregation_authorization_response :
  ?aggregation_authorization:aggregation_authorization ->
  unit ->
  put_aggregation_authorization_response

val make_put_aggregation_authorization_request :
  ?tags:tags_list ->
  authorized_aws_region:aws_region ->
  authorized_account_id:account_id ->
  unit ->
  put_aggregation_authorization_request

val make_list_tags_for_resource_response :
  ?next_token:next_token -> ?tags:tag_list -> unit -> list_tags_for_resource_response

val make_list_tags_for_resource_request :
  ?next_token:next_token ->
  ?limit:limit ->
  resource_arn:amazon_resource_name ->
  unit ->
  list_tags_for_resource_request

val make_list_stored_queries_response :
  ?next_token:string_ ->
  ?stored_query_metadata:stored_query_metadata_list ->
  unit ->
  list_stored_queries_response

val make_list_stored_queries_request :
  ?max_results:limit -> ?next_token:string_ -> unit -> list_stored_queries_request

val make_resource_evaluation :
  ?evaluation_start_timestamp:date ->
  ?evaluation_mode:evaluation_mode ->
  ?resource_evaluation_id:resource_evaluation_id ->
  unit ->
  resource_evaluation

val make_list_resource_evaluations_response :
  ?next_token:string_ ->
  ?resource_evaluations:resource_evaluations ->
  unit ->
  list_resource_evaluations_response

val make_resource_evaluation_filters :
  ?evaluation_context_identifier:evaluation_context_identifier ->
  ?time_window:time_window ->
  ?evaluation_mode:evaluation_mode ->
  unit ->
  resource_evaluation_filters

val make_list_resource_evaluations_request :
  ?next_token:string_ ->
  ?limit:list_resource_evaluations_page_item_limit ->
  ?filters:resource_evaluation_filters ->
  unit ->
  list_resource_evaluations_request

val make_resource_identifier :
  ?resource_deletion_time:resource_deletion_time ->
  ?resource_name:resource_name ->
  ?resource_id:resource_id ->
  ?resource_type:resource_type ->
  unit ->
  resource_identifier

val make_list_discovered_resources_response :
  ?next_token:next_token ->
  ?resource_identifiers:resource_identifier_list ->
  unit ->
  list_discovered_resources_response

val make_list_discovered_resources_request :
  ?next_token:next_token ->
  ?include_deleted_resources:boolean_ ->
  ?limit:limit ->
  ?resource_name:resource_name ->
  ?resource_ids:resource_id_list ->
  resource_type:resource_type ->
  unit ->
  list_discovered_resources_request

val make_conformance_pack_compliance_score :
  ?last_updated_time:last_updated_time ->
  ?conformance_pack_name:conformance_pack_name ->
  ?score:compliance_score ->
  unit ->
  conformance_pack_compliance_score

val make_list_conformance_pack_compliance_scores_response :
  ?next_token:next_token ->
  conformance_pack_compliance_scores:conformance_pack_compliance_scores ->
  unit ->
  list_conformance_pack_compliance_scores_response

val make_conformance_pack_compliance_scores_filters :
  conformance_pack_names:conformance_pack_name_filter ->
  unit ->
  conformance_pack_compliance_scores_filters

val make_list_conformance_pack_compliance_scores_request :
  ?next_token:next_token ->
  ?limit:page_size_limit ->
  ?sort_by:sort_by ->
  ?sort_order:sort_order ->
  ?filters:conformance_pack_compliance_scores_filters ->
  unit ->
  list_conformance_pack_compliance_scores_request

val make_configuration_recorder_summary :
  ?service_principal:service_principal ->
  recording_scope:recording_scope ->
  name:recorder_name ->
  arn:amazon_resource_name ->
  unit ->
  configuration_recorder_summary

val make_list_configuration_recorders_response :
  ?next_token:next_token ->
  configuration_recorder_summaries:configuration_recorder_summaries ->
  unit ->
  list_configuration_recorders_response

val make_configuration_recorder_filter :
  ?filter_value:configuration_recorder_filter_values ->
  ?filter_name:configuration_recorder_filter_name ->
  unit ->
  configuration_recorder_filter

val make_list_configuration_recorders_request :
  ?next_token:next_token ->
  ?max_results:max_results ->
  ?filters:configuration_recorder_filter_list ->
  unit ->
  list_configuration_recorders_request

val make_list_aggregate_discovered_resources_response :
  ?next_token:next_token ->
  ?resource_identifiers:discovered_resource_identifier_list ->
  unit ->
  list_aggregate_discovered_resources_response

val make_resource_filters :
  ?region:aws_region ->
  ?resource_name:resource_name ->
  ?resource_id:resource_id ->
  ?account_id:account_id ->
  unit ->
  resource_filters

val make_list_aggregate_discovered_resources_request :
  ?next_token:next_token ->
  ?limit:limit ->
  ?filters:resource_filters ->
  resource_type:resource_type ->
  configuration_aggregator_name:configuration_aggregator_name ->
  unit ->
  list_aggregate_discovered_resources_request

val make_get_stored_query_response : ?stored_query:stored_query -> unit -> get_stored_query_response
val make_get_stored_query_request : query_name:query_name -> unit -> get_stored_query_request

val make_evaluation_status :
  ?failure_reason:string_with_char_limit1024 ->
  status:resource_evaluation_status ->
  unit ->
  evaluation_status

val make_get_resource_evaluation_summary_response :
  ?resource_details:resource_details ->
  ?evaluation_context:evaluation_context ->
  ?compliance:compliance_type ->
  ?evaluation_start_timestamp:date ->
  ?evaluation_status:evaluation_status ->
  ?evaluation_mode:evaluation_mode ->
  ?resource_evaluation_id:resource_evaluation_id ->
  unit ->
  get_resource_evaluation_summary_response

val make_get_resource_evaluation_summary_request :
  resource_evaluation_id:resource_evaluation_id -> unit -> get_resource_evaluation_summary_request

val make_relationship :
  ?relationship_name:relationship_name ->
  ?resource_name:resource_name ->
  ?resource_id:resource_id ->
  ?resource_type:resource_type ->
  unit ->
  relationship

val make_configuration_item :
  ?configuration_item_delivery_time:configuration_item_delivery_time ->
  ?recording_frequency:recording_frequency ->
  ?supplementary_configuration:supplementary_configuration ->
  ?configuration:configuration ->
  ?relationships:relationship_list ->
  ?related_events:related_event_list ->
  ?tags:tags ->
  ?resource_creation_time:resource_creation_time ->
  ?availability_zone:availability_zone ->
  ?aws_region:aws_region ->
  ?resource_name:resource_name ->
  ?resource_id:resource_id ->
  ?resource_type:resource_type ->
  ?arn:ar_n ->
  ?configuration_item_md5_hash:configuration_item_md5_hash ->
  ?configuration_state_id:configuration_state_id ->
  ?configuration_item_status:configuration_item_status ->
  ?configuration_item_capture_time:configuration_item_capture_time ->
  ?account_id:account_id ->
  ?version:version ->
  unit ->
  configuration_item

val make_get_resource_config_history_response :
  ?next_token:next_token ->
  ?configuration_items:configuration_item_list ->
  unit ->
  get_resource_config_history_response

val make_get_resource_config_history_request :
  ?next_token:next_token ->
  ?limit:limit ->
  ?chronological_order:chronological_order ->
  ?earlier_time:earlier_time ->
  ?later_time:later_time ->
  resource_id:resource_id ->
  resource_type:resource_type ->
  unit ->
  get_resource_config_history_request

val make_get_organization_custom_rule_policy_response :
  ?policy_text:policy_text -> unit -> get_organization_custom_rule_policy_response

val make_get_organization_custom_rule_policy_request :
  organization_config_rule_name:organization_config_rule_name ->
  unit ->
  get_organization_custom_rule_policy_request

val make_organization_conformance_pack_detailed_status :
  ?last_update_time:date ->
  ?error_message:string_ ->
  ?error_code:string_ ->
  status:organization_resource_detailed_status ->
  conformance_pack_name:string_with_char_limit256 ->
  account_id:account_id ->
  unit ->
  organization_conformance_pack_detailed_status

val make_get_organization_conformance_pack_detailed_status_response :
  ?next_token:string_ ->
  ?organization_conformance_pack_detailed_statuses:organization_conformance_pack_detailed_statuses ->
  unit ->
  get_organization_conformance_pack_detailed_status_response

val make_organization_resource_detailed_status_filters :
  ?status:organization_resource_detailed_status ->
  ?account_id:account_id ->
  unit ->
  organization_resource_detailed_status_filters

val make_get_organization_conformance_pack_detailed_status_request :
  ?next_token:string_ ->
  ?limit:cosmos_page_limit ->
  ?filters:organization_resource_detailed_status_filters ->
  organization_conformance_pack_name:organization_conformance_pack_name ->
  unit ->
  get_organization_conformance_pack_detailed_status_request

val make_member_account_status :
  ?last_update_time:date ->
  ?error_message:string_ ->
  ?error_code:string_ ->
  member_account_rule_status:member_account_rule_status ->
  config_rule_name:string_with_char_limit64 ->
  account_id:account_id ->
  unit ->
  member_account_status

val make_get_organization_config_rule_detailed_status_response :
  ?next_token:string_ ->
  ?organization_config_rule_detailed_status:organization_config_rule_detailed_status ->
  unit ->
  get_organization_config_rule_detailed_status_response

val make_get_organization_config_rule_detailed_status_request :
  ?next_token:string_ ->
  ?limit:cosmos_page_limit ->
  ?filters:status_detail_filters ->
  organization_config_rule_name:organization_config_rule_name ->
  unit ->
  get_organization_config_rule_detailed_status_request

val make_resource_count : ?count:long -> ?resource_type:resource_type -> unit -> resource_count

val make_get_discovered_resource_counts_response :
  ?next_token:next_token ->
  ?resource_counts:resource_counts ->
  ?total_discovered_resources:long ->
  unit ->
  get_discovered_resource_counts_response

val make_get_discovered_resource_counts_request :
  ?next_token:next_token ->
  ?limit:limit ->
  ?resource_types:resource_types ->
  unit ->
  get_discovered_resource_counts_request

val make_get_custom_rule_policy_response :
  ?policy_text:policy_text -> unit -> get_custom_rule_policy_response

val make_get_custom_rule_policy_request :
  ?config_rule_name:config_rule_name -> unit -> get_custom_rule_policy_request

val make_conformance_pack_compliance_summary :
  conformance_pack_compliance_status:conformance_pack_compliance_type ->
  conformance_pack_name:conformance_pack_name ->
  unit ->
  conformance_pack_compliance_summary

val make_get_conformance_pack_compliance_summary_response :
  ?next_token:next_token ->
  ?conformance_pack_compliance_summary_list:conformance_pack_compliance_summary_list ->
  unit ->
  get_conformance_pack_compliance_summary_response

val make_get_conformance_pack_compliance_summary_request :
  ?next_token:next_token ->
  ?limit:page_size_limit ->
  conformance_pack_names:conformance_pack_names_to_summarize_list ->
  unit ->
  get_conformance_pack_compliance_summary_request

val make_evaluation_result_qualifier :
  ?evaluation_mode:evaluation_mode ->
  ?resource_id:base_resource_id ->
  ?resource_type:string_with_char_limit256 ->
  ?config_rule_name:config_rule_name ->
  unit ->
  evaluation_result_qualifier

val make_evaluation_result_identifier :
  ?resource_evaluation_id:resource_evaluation_id ->
  ?ordering_timestamp:date ->
  ?evaluation_result_qualifier:evaluation_result_qualifier ->
  unit ->
  evaluation_result_identifier

val make_get_conformance_pack_compliance_details_response :
  ?next_token:next_token ->
  ?conformance_pack_rule_evaluation_results:conformance_pack_rule_evaluation_results_list ->
  conformance_pack_name:conformance_pack_name ->
  unit ->
  get_conformance_pack_compliance_details_response

val make_conformance_pack_evaluation_filters :
  ?resource_ids:conformance_pack_compliance_resource_ids ->
  ?resource_type:string_with_char_limit256 ->
  ?compliance_type:conformance_pack_compliance_type ->
  ?config_rule_names:conformance_pack_config_rule_names ->
  unit ->
  conformance_pack_evaluation_filters

val make_get_conformance_pack_compliance_details_request :
  ?next_token:next_token ->
  ?limit:get_conformance_pack_compliance_details_limit ->
  ?filters:conformance_pack_evaluation_filters ->
  conformance_pack_name:conformance_pack_name ->
  unit ->
  get_conformance_pack_compliance_details_request

val make_compliance_contributor_count :
  ?cap_exceeded:boolean_ -> ?capped_count:integer -> unit -> compliance_contributor_count

val make_compliance_summary :
  ?compliance_summary_timestamp:date ->
  ?non_compliant_resource_count:compliance_contributor_count ->
  ?compliant_resource_count:compliance_contributor_count ->
  unit ->
  compliance_summary

val make_compliance_summary_by_resource_type :
  ?compliance_summary:compliance_summary ->
  ?resource_type:string_with_char_limit256 ->
  unit ->
  compliance_summary_by_resource_type

val make_get_compliance_summary_by_resource_type_response :
  ?compliance_summaries_by_resource_type:compliance_summaries_by_resource_type ->
  unit ->
  get_compliance_summary_by_resource_type_response

val make_get_compliance_summary_by_resource_type_request :
  ?resource_types:resource_types -> unit -> get_compliance_summary_by_resource_type_request

val make_get_compliance_summary_by_config_rule_response :
  ?compliance_summary:compliance_summary -> unit -> get_compliance_summary_by_config_rule_response

val make_get_compliance_details_by_resource_response :
  ?next_token:string_ ->
  ?evaluation_results:evaluation_results ->
  unit ->
  get_compliance_details_by_resource_response

val make_get_compliance_details_by_resource_request :
  ?resource_evaluation_id:resource_evaluation_id ->
  ?next_token:string_ ->
  ?compliance_types:compliance_types ->
  ?resource_id:base_resource_id ->
  ?resource_type:string_with_char_limit256 ->
  unit ->
  get_compliance_details_by_resource_request

val make_get_compliance_details_by_config_rule_response :
  ?next_token:next_token ->
  ?evaluation_results:evaluation_results ->
  unit ->
  get_compliance_details_by_config_rule_response

val make_get_compliance_details_by_config_rule_request :
  ?next_token:next_token ->
  ?limit:limit ->
  ?compliance_types:compliance_types ->
  config_rule_name:string_with_char_limit64 ->
  unit ->
  get_compliance_details_by_config_rule_request

val make_get_aggregate_resource_config_response :
  ?configuration_item:configuration_item -> unit -> get_aggregate_resource_config_response

val make_get_aggregate_resource_config_request :
  resource_identifier:aggregate_resource_identifier ->
  configuration_aggregator_name:configuration_aggregator_name ->
  unit ->
  get_aggregate_resource_config_request

val make_grouped_resource_count :
  resource_count:long -> group_name:string_with_char_limit256 -> unit -> grouped_resource_count

val make_get_aggregate_discovered_resource_counts_response :
  ?next_token:next_token ->
  ?grouped_resource_counts:grouped_resource_count_list ->
  ?group_by_key:string_with_char_limit256 ->
  total_discovered_resources:long ->
  unit ->
  get_aggregate_discovered_resource_counts_response

val make_resource_count_filters :
  ?region:aws_region ->
  ?account_id:account_id ->
  ?resource_type:resource_type ->
  unit ->
  resource_count_filters

val make_get_aggregate_discovered_resource_counts_request :
  ?next_token:next_token ->
  ?limit:group_by_api_limit ->
  ?group_by_key:resource_count_group_key ->
  ?filters:resource_count_filters ->
  configuration_aggregator_name:configuration_aggregator_name ->
  unit ->
  get_aggregate_discovered_resource_counts_request

val make_aggregate_conformance_pack_compliance_count :
  ?non_compliant_conformance_pack_count:integer ->
  ?compliant_conformance_pack_count:integer ->
  unit ->
  aggregate_conformance_pack_compliance_count

val make_aggregate_conformance_pack_compliance_summary :
  ?group_name:string_with_char_limit256 ->
  ?compliance_summary:aggregate_conformance_pack_compliance_count ->
  unit ->
  aggregate_conformance_pack_compliance_summary

val make_get_aggregate_conformance_pack_compliance_summary_response :
  ?next_token:next_token ->
  ?group_by_key:string_with_char_limit256 ->
  ?aggregate_conformance_pack_compliance_summaries:
    aggregate_conformance_pack_compliance_summary_list ->
  unit ->
  get_aggregate_conformance_pack_compliance_summary_response

val make_aggregate_conformance_pack_compliance_summary_filters :
  ?aws_region:aws_region ->
  ?account_id:account_id ->
  unit ->
  aggregate_conformance_pack_compliance_summary_filters

val make_get_aggregate_conformance_pack_compliance_summary_request :
  ?next_token:next_token ->
  ?limit:limit ->
  ?group_by_key:aggregate_conformance_pack_compliance_summary_group_key ->
  ?filters:aggregate_conformance_pack_compliance_summary_filters ->
  configuration_aggregator_name:configuration_aggregator_name ->
  unit ->
  get_aggregate_conformance_pack_compliance_summary_request

val make_aggregate_compliance_count :
  ?compliance_summary:compliance_summary ->
  ?group_name:string_with_char_limit256 ->
  unit ->
  aggregate_compliance_count

val make_get_aggregate_config_rule_compliance_summary_response :
  ?next_token:next_token ->
  ?aggregate_compliance_counts:aggregate_compliance_count_list ->
  ?group_by_key:string_with_char_limit256 ->
  unit ->
  get_aggregate_config_rule_compliance_summary_response

val make_config_rule_compliance_summary_filters :
  ?aws_region:aws_region -> ?account_id:account_id -> unit -> config_rule_compliance_summary_filters

val make_get_aggregate_config_rule_compliance_summary_request :
  ?next_token:next_token ->
  ?limit:group_by_api_limit ->
  ?group_by_key:config_rule_compliance_summary_group_key ->
  ?filters:config_rule_compliance_summary_filters ->
  configuration_aggregator_name:configuration_aggregator_name ->
  unit ->
  get_aggregate_config_rule_compliance_summary_request

val make_get_aggregate_compliance_details_by_config_rule_response :
  ?next_token:next_token ->
  ?aggregate_evaluation_results:aggregate_evaluation_result_list ->
  unit ->
  get_aggregate_compliance_details_by_config_rule_response

val make_get_aggregate_compliance_details_by_config_rule_request :
  ?next_token:next_token ->
  ?limit:limit ->
  ?compliance_type:compliance_type ->
  aws_region:aws_region ->
  account_id:account_id ->
  config_rule_name:config_rule_name ->
  configuration_aggregator_name:configuration_aggregator_name ->
  unit ->
  get_aggregate_compliance_details_by_config_rule_request

val make_disassociate_resource_types_response :
  configuration_recorder:configuration_recorder -> unit -> disassociate_resource_types_response

val make_disassociate_resource_types_request :
  resource_types:resource_type_list ->
  configuration_recorder_arn:amazon_resource_name ->
  unit ->
  disassociate_resource_types_request

val make_describe_retention_configurations_response :
  ?next_token:next_token ->
  ?retention_configurations:retention_configuration_list ->
  unit ->
  describe_retention_configurations_response

val make_describe_retention_configurations_request :
  ?next_token:next_token ->
  ?retention_configuration_names:retention_configuration_name_list ->
  unit ->
  describe_retention_configurations_request

val make_remediation_execution_step :
  ?stop_time:date ->
  ?start_time:date ->
  ?error_message:string_ ->
  ?state:remediation_execution_step_state ->
  ?name:string_ ->
  unit ->
  remediation_execution_step

val make_remediation_execution_status :
  ?last_updated_time:date ->
  ?invocation_time:date ->
  ?step_details:remediation_execution_steps ->
  ?state:remediation_execution_state ->
  ?resource_key:resource_key ->
  unit ->
  remediation_execution_status

val make_describe_remediation_execution_status_response :
  ?next_token:string_ ->
  ?remediation_execution_statuses:remediation_execution_statuses ->
  unit ->
  describe_remediation_execution_status_response

val make_describe_remediation_execution_status_request :
  ?next_token:string_ ->
  ?limit:limit ->
  ?resource_keys:resource_keys ->
  config_rule_name:config_rule_name ->
  unit ->
  describe_remediation_execution_status_request

val make_describe_remediation_exceptions_response :
  ?next_token:string_ ->
  ?remediation_exceptions:remediation_exceptions ->
  unit ->
  describe_remediation_exceptions_response

val make_describe_remediation_exceptions_request :
  ?next_token:string_ ->
  ?limit:limit ->
  ?resource_keys:remediation_exception_resource_keys ->
  config_rule_name:config_rule_name ->
  unit ->
  describe_remediation_exceptions_request

val make_describe_remediation_configurations_response :
  ?remediation_configurations:remediation_configurations ->
  unit ->
  describe_remediation_configurations_response

val make_describe_remediation_configurations_request :
  config_rule_names:config_rule_names -> unit -> describe_remediation_configurations_request

val make_pending_aggregation_request :
  ?requester_aws_region:aws_region ->
  ?requester_account_id:account_id ->
  unit ->
  pending_aggregation_request

val make_describe_pending_aggregation_requests_response :
  ?next_token:string_ ->
  ?pending_aggregation_requests:pending_aggregation_request_list ->
  unit ->
  describe_pending_aggregation_requests_response

val make_describe_pending_aggregation_requests_request :
  ?next_token:string_ ->
  ?limit:describe_pending_aggregation_requests_limit ->
  unit ->
  describe_pending_aggregation_requests_request

val make_organization_conformance_pack_status :
  ?last_update_time:date ->
  ?error_message:string_ ->
  ?error_code:string_ ->
  status:organization_resource_status ->
  organization_conformance_pack_name:organization_conformance_pack_name ->
  unit ->
  organization_conformance_pack_status

val make_describe_organization_conformance_pack_statuses_response :
  ?next_token:string_ ->
  ?organization_conformance_pack_statuses:organization_conformance_pack_statuses ->
  unit ->
  describe_organization_conformance_pack_statuses_response

val make_describe_organization_conformance_pack_statuses_request :
  ?next_token:string_ ->
  ?limit:cosmos_page_limit ->
  ?organization_conformance_pack_names:organization_conformance_pack_names ->
  unit ->
  describe_organization_conformance_pack_statuses_request

val make_organization_conformance_pack :
  ?excluded_accounts:excluded_accounts ->
  ?conformance_pack_input_parameters:conformance_pack_input_parameters ->
  ?delivery_s3_key_prefix:delivery_s3_key_prefix ->
  ?delivery_s3_bucket:delivery_s3_bucket ->
  last_update_time:date ->
  organization_conformance_pack_arn:string_with_char_limit256 ->
  organization_conformance_pack_name:organization_conformance_pack_name ->
  unit ->
  organization_conformance_pack

val make_describe_organization_conformance_packs_response :
  ?next_token:string_ ->
  ?organization_conformance_packs:organization_conformance_packs ->
  unit ->
  describe_organization_conformance_packs_response

val make_describe_organization_conformance_packs_request :
  ?next_token:string_ ->
  ?limit:cosmos_page_limit ->
  ?organization_conformance_pack_names:organization_conformance_pack_names ->
  unit ->
  describe_organization_conformance_packs_request

val make_organization_config_rule_status :
  ?last_update_time:date ->
  ?error_message:string_ ->
  ?error_code:string_ ->
  organization_rule_status:organization_rule_status ->
  organization_config_rule_name:organization_config_rule_name ->
  unit ->
  organization_config_rule_status

val make_describe_organization_config_rule_statuses_response :
  ?next_token:string_ ->
  ?organization_config_rule_statuses:organization_config_rule_statuses ->
  unit ->
  describe_organization_config_rule_statuses_response

val make_describe_organization_config_rule_statuses_request :
  ?next_token:string_ ->
  ?limit:cosmos_page_limit ->
  ?organization_config_rule_names:organization_config_rule_names ->
  unit ->
  describe_organization_config_rule_statuses_request

val make_organization_custom_policy_rule_metadata_no_policy :
  ?debug_log_delivery_accounts:debug_log_delivery_accounts ->
  ?policy_runtime:policy_runtime ->
  ?tag_value_scope:string_with_char_limit256 ->
  ?tag_key_scope:string_with_char_limit128 ->
  ?resource_id_scope:string_with_char_limit768 ->
  ?resource_types_scope:resource_types_scope ->
  ?maximum_execution_frequency:maximum_execution_frequency ->
  ?input_parameters:string_with_char_limit1024 ->
  ?organization_config_rule_trigger_types:organization_config_rule_trigger_type_no_s_ns ->
  ?description:string_with_char_limit256_min0 ->
  unit ->
  organization_custom_policy_rule_metadata_no_policy

val make_organization_config_rule :
  ?organization_custom_policy_rule_metadata:organization_custom_policy_rule_metadata_no_policy ->
  ?last_update_time:date ->
  ?excluded_accounts:excluded_accounts ->
  ?organization_custom_rule_metadata:organization_custom_rule_metadata ->
  ?organization_managed_rule_metadata:organization_managed_rule_metadata ->
  organization_config_rule_arn:string_with_char_limit256 ->
  organization_config_rule_name:organization_config_rule_name ->
  unit ->
  organization_config_rule

val make_describe_organization_config_rules_response :
  ?next_token:string_ ->
  ?organization_config_rules:organization_config_rules ->
  unit ->
  describe_organization_config_rules_response

val make_describe_organization_config_rules_request :
  ?next_token:string_ ->
  ?limit:cosmos_page_limit ->
  ?organization_config_rule_names:organization_config_rule_names ->
  unit ->
  describe_organization_config_rules_request

val make_config_export_delivery_info :
  ?next_delivery_time:date ->
  ?last_successful_time:date ->
  ?last_attempt_time:date ->
  ?last_error_message:string_ ->
  ?last_error_code:string_ ->
  ?last_status:delivery_status ->
  unit ->
  config_export_delivery_info

val make_config_stream_delivery_info :
  ?last_status_change_time:date ->
  ?last_error_message:string_ ->
  ?last_error_code:string_ ->
  ?last_status:delivery_status ->
  unit ->
  config_stream_delivery_info

val make_delivery_channel_status :
  ?config_stream_delivery_info:config_stream_delivery_info ->
  ?config_history_delivery_info:config_export_delivery_info ->
  ?config_snapshot_delivery_info:config_export_delivery_info ->
  ?name:string_ ->
  unit ->
  delivery_channel_status

val make_describe_delivery_channel_status_response :
  ?delivery_channels_status:delivery_channel_status_list ->
  unit ->
  describe_delivery_channel_status_response

val make_describe_delivery_channel_status_request :
  ?delivery_channel_names:delivery_channel_name_list ->
  unit ->
  describe_delivery_channel_status_request

val make_describe_delivery_channels_response :
  ?delivery_channels:delivery_channel_list -> unit -> describe_delivery_channels_response

val make_describe_delivery_channels_request :
  ?delivery_channel_names:delivery_channel_name_list -> unit -> describe_delivery_channels_request

val make_conformance_pack_status_detail :
  ?last_update_completed_time:date ->
  ?conformance_pack_status_reason:conformance_pack_status_reason ->
  last_update_requested_time:date ->
  stack_arn:stack_arn ->
  conformance_pack_state:conformance_pack_state ->
  conformance_pack_arn:conformance_pack_arn ->
  conformance_pack_id:conformance_pack_id ->
  conformance_pack_name:conformance_pack_name ->
  unit ->
  conformance_pack_status_detail

val make_describe_conformance_pack_status_response :
  ?next_token:next_token ->
  ?conformance_pack_status_details:conformance_pack_status_details_list ->
  unit ->
  describe_conformance_pack_status_response

val make_describe_conformance_pack_status_request :
  ?next_token:next_token ->
  ?limit:page_size_limit ->
  ?conformance_pack_names:conformance_pack_names_list ->
  unit ->
  describe_conformance_pack_status_request

val make_conformance_pack_detail :
  ?template_ssm_document_details:template_ssm_document_details ->
  ?created_by:string_with_char_limit256 ->
  ?last_update_requested_time:date ->
  ?conformance_pack_input_parameters:conformance_pack_input_parameters ->
  ?delivery_s3_key_prefix:delivery_s3_key_prefix ->
  ?delivery_s3_bucket:delivery_s3_bucket ->
  conformance_pack_id:conformance_pack_id ->
  conformance_pack_arn:conformance_pack_arn ->
  conformance_pack_name:conformance_pack_name ->
  unit ->
  conformance_pack_detail

val make_describe_conformance_packs_response :
  ?next_token:next_token ->
  ?conformance_pack_details:conformance_pack_detail_list ->
  unit ->
  describe_conformance_packs_response

val make_describe_conformance_packs_request :
  ?next_token:next_token ->
  ?limit:page_size_limit ->
  ?conformance_pack_names:conformance_pack_names_list ->
  unit ->
  describe_conformance_packs_request

val make_conformance_pack_rule_compliance :
  ?controls:controls_list ->
  ?compliance_type:conformance_pack_compliance_type ->
  ?config_rule_name:config_rule_name ->
  unit ->
  conformance_pack_rule_compliance

val make_describe_conformance_pack_compliance_response :
  ?next_token:next_token ->
  conformance_pack_rule_compliance_list:conformance_pack_rule_compliance_list ->
  conformance_pack_name:conformance_pack_name ->
  unit ->
  describe_conformance_pack_compliance_response

val make_conformance_pack_compliance_filters :
  ?compliance_type:conformance_pack_compliance_type ->
  ?config_rule_names:conformance_pack_config_rule_names ->
  unit ->
  conformance_pack_compliance_filters

val make_describe_conformance_pack_compliance_request :
  ?next_token:next_token ->
  ?limit:describe_conformance_pack_compliance_limit ->
  ?filters:conformance_pack_compliance_filters ->
  conformance_pack_name:conformance_pack_name ->
  unit ->
  describe_conformance_pack_compliance_request

val make_configuration_recorder_status :
  ?service_principal:service_principal ->
  ?last_status_change_time:date ->
  ?last_error_message:string_ ->
  ?last_error_code:string_ ->
  ?last_status:recorder_status ->
  ?recording:boolean_ ->
  ?last_stop_time:date ->
  ?last_start_time:date ->
  ?name:string_ ->
  ?arn:amazon_resource_name ->
  unit ->
  configuration_recorder_status

val make_describe_configuration_recorder_status_response :
  ?configuration_recorders_status:configuration_recorder_status_list ->
  unit ->
  describe_configuration_recorder_status_response

val make_describe_configuration_recorder_status_request :
  ?arn:amazon_resource_name ->
  ?service_principal:service_principal ->
  ?configuration_recorder_names:configuration_recorder_name_list ->
  unit ->
  describe_configuration_recorder_status_request

val make_describe_configuration_recorders_response :
  ?configuration_recorders:configuration_recorder_list ->
  unit ->
  describe_configuration_recorders_response

val make_describe_configuration_recorders_request :
  ?arn:amazon_resource_name ->
  ?service_principal:service_principal ->
  ?configuration_recorder_names:configuration_recorder_name_list ->
  unit ->
  describe_configuration_recorders_request

val make_aggregated_source_status :
  ?last_error_message:string_ ->
  ?last_error_code:string_ ->
  ?last_update_time:date ->
  ?last_update_status:aggregated_source_status_type ->
  ?aws_region:aws_region ->
  ?source_type:aggregated_source_type ->
  ?source_id:string_ ->
  unit ->
  aggregated_source_status

val make_describe_configuration_aggregator_sources_status_response :
  ?next_token:string_ ->
  ?aggregated_source_status_list:aggregated_source_status_list ->
  unit ->
  describe_configuration_aggregator_sources_status_response

val make_describe_configuration_aggregator_sources_status_request :
  ?limit:limit ->
  ?next_token:string_ ->
  ?update_status:aggregated_source_status_type_list ->
  configuration_aggregator_name:configuration_aggregator_name ->
  unit ->
  describe_configuration_aggregator_sources_status_request

val make_describe_configuration_aggregators_response :
  ?next_token:string_ ->
  ?configuration_aggregators:configuration_aggregator_list ->
  unit ->
  describe_configuration_aggregators_response

val make_describe_configuration_aggregators_request :
  ?limit:limit ->
  ?next_token:string_ ->
  ?configuration_aggregator_names:configuration_aggregator_name_list ->
  unit ->
  describe_configuration_aggregators_request

val make_describe_config_rules_response :
  ?next_token:string_ -> ?config_rules:config_rules -> unit -> describe_config_rules_response

val make_describe_config_rules_filters :
  ?rule_evaluation_visibility:rule_evaluation_visibility ->
  ?evaluation_mode:evaluation_mode ->
  unit ->
  describe_config_rules_filters

val make_describe_config_rules_request :
  ?filters:describe_config_rules_filters ->
  ?next_token:string_ ->
  ?config_rule_names:config_rule_names ->
  unit ->
  describe_config_rules_request

val make_config_rule_evaluation_status :
  ?last_debug_log_delivery_time:date ->
  ?last_debug_log_delivery_status_reason:string_ ->
  ?last_debug_log_delivery_status:string_ ->
  ?first_evaluation_started:boolean_ ->
  ?last_error_message:string_ ->
  ?last_error_code:string_ ->
  ?last_deactivated_time:date ->
  ?first_activated_time:date ->
  ?last_failed_evaluation_time:date ->
  ?last_successful_evaluation_time:date ->
  ?last_failed_invocation_time:date ->
  ?last_successful_invocation_time:date ->
  ?config_rule_id:string_ ->
  ?config_rule_arn:string_ ->
  ?config_rule_name:config_rule_name ->
  unit ->
  config_rule_evaluation_status

val make_describe_config_rule_evaluation_status_response :
  ?next_token:string_ ->
  ?config_rules_evaluation_status:config_rule_evaluation_status_list ->
  unit ->
  describe_config_rule_evaluation_status_response

val make_describe_config_rule_evaluation_status_request :
  ?limit:rule_limit ->
  ?next_token:string_ ->
  ?config_rule_names:config_rule_names ->
  unit ->
  describe_config_rule_evaluation_status_request

val make_compliance :
  ?compliance_contributor_count:compliance_contributor_count ->
  ?compliance_type:compliance_type ->
  unit ->
  compliance

val make_compliance_by_resource :
  ?compliance:compliance ->
  ?resource_id:base_resource_id ->
  ?resource_type:string_with_char_limit256 ->
  unit ->
  compliance_by_resource

val make_describe_compliance_by_resource_response :
  ?next_token:next_token ->
  ?compliance_by_resources:compliance_by_resources ->
  unit ->
  describe_compliance_by_resource_response

val make_describe_compliance_by_resource_request :
  ?next_token:next_token ->
  ?limit:limit ->
  ?compliance_types:compliance_types ->
  ?resource_id:base_resource_id ->
  ?resource_type:string_with_char_limit256 ->
  unit ->
  describe_compliance_by_resource_request

val make_compliance_by_config_rule :
  ?compliance:compliance ->
  ?config_rule_name:string_with_char_limit64 ->
  unit ->
  compliance_by_config_rule

val make_describe_compliance_by_config_rule_response :
  ?next_token:string_ ->
  ?compliance_by_config_rules:compliance_by_config_rules ->
  unit ->
  describe_compliance_by_config_rule_response

val make_describe_compliance_by_config_rule_request :
  ?next_token:string_ ->
  ?compliance_types:compliance_types ->
  ?config_rule_names:config_rule_names ->
  unit ->
  describe_compliance_by_config_rule_request

val make_describe_aggregation_authorizations_response :
  ?next_token:string_ ->
  ?aggregation_authorizations:aggregation_authorization_list ->
  unit ->
  describe_aggregation_authorizations_response

val make_describe_aggregation_authorizations_request :
  ?next_token:string_ -> ?limit:limit -> unit -> describe_aggregation_authorizations_request

val make_aggregate_conformance_pack_compliance :
  ?total_rule_count:integer ->
  ?non_compliant_rule_count:integer ->
  ?compliant_rule_count:integer ->
  ?compliance_type:conformance_pack_compliance_type ->
  unit ->
  aggregate_conformance_pack_compliance

val make_aggregate_compliance_by_conformance_pack :
  ?aws_region:aws_region ->
  ?account_id:account_id ->
  ?compliance:aggregate_conformance_pack_compliance ->
  ?conformance_pack_name:conformance_pack_name ->
  unit ->
  aggregate_compliance_by_conformance_pack

val make_describe_aggregate_compliance_by_conformance_packs_response :
  ?next_token:next_token ->
  ?aggregate_compliance_by_conformance_packs:aggregate_compliance_by_conformance_pack_list ->
  unit ->
  describe_aggregate_compliance_by_conformance_packs_response

val make_aggregate_conformance_pack_compliance_filters :
  ?aws_region:aws_region ->
  ?account_id:account_id ->
  ?compliance_type:conformance_pack_compliance_type ->
  ?conformance_pack_name:conformance_pack_name ->
  unit ->
  aggregate_conformance_pack_compliance_filters

val make_describe_aggregate_compliance_by_conformance_packs_request :
  ?next_token:next_token ->
  ?limit:limit ->
  ?filters:aggregate_conformance_pack_compliance_filters ->
  configuration_aggregator_name:configuration_aggregator_name ->
  unit ->
  describe_aggregate_compliance_by_conformance_packs_request

val make_aggregate_compliance_by_config_rule :
  ?aws_region:aws_region ->
  ?account_id:account_id ->
  ?compliance:compliance ->
  ?config_rule_name:config_rule_name ->
  unit ->
  aggregate_compliance_by_config_rule

val make_describe_aggregate_compliance_by_config_rules_response :
  ?next_token:next_token ->
  ?aggregate_compliance_by_config_rules:aggregate_compliance_by_config_rule_list ->
  unit ->
  describe_aggregate_compliance_by_config_rules_response

val make_config_rule_compliance_filters :
  ?aws_region:aws_region ->
  ?account_id:account_id ->
  ?compliance_type:compliance_type ->
  ?config_rule_name:config_rule_name ->
  unit ->
  config_rule_compliance_filters

val make_describe_aggregate_compliance_by_config_rules_request :
  ?next_token:next_token ->
  ?limit:group_by_api_limit ->
  ?filters:config_rule_compliance_filters ->
  configuration_aggregator_name:configuration_aggregator_name ->
  unit ->
  describe_aggregate_compliance_by_config_rules_request

val make_deliver_config_snapshot_response :
  ?config_snapshot_id:string_ -> unit -> deliver_config_snapshot_response

val make_deliver_config_snapshot_request :
  delivery_channel_name:channel_name -> unit -> deliver_config_snapshot_request

val make_delete_stored_query_response : unit -> unit
val make_delete_stored_query_request : query_name:query_name -> unit -> delete_stored_query_request

val make_delete_service_linked_configuration_recorder_response :
  name:recorder_name ->
  arn:amazon_resource_name ->
  unit ->
  delete_service_linked_configuration_recorder_response

val make_delete_service_linked_configuration_recorder_request :
  service_principal:service_principal ->
  unit ->
  delete_service_linked_configuration_recorder_request

val make_delete_retention_configuration_request :
  retention_configuration_name:retention_configuration_name ->
  unit ->
  delete_retention_configuration_request

val make_delete_resource_config_request :
  resource_id:resource_id ->
  resource_type:resource_type_string ->
  unit ->
  delete_resource_config_request

val make_failed_delete_remediation_exceptions_batch :
  ?failed_items:remediation_exception_resource_keys ->
  ?failure_message:string_ ->
  unit ->
  failed_delete_remediation_exceptions_batch

val make_delete_remediation_exceptions_response :
  ?failed_batches:failed_delete_remediation_exceptions_batches ->
  unit ->
  delete_remediation_exceptions_response

val make_delete_remediation_exceptions_request :
  resource_keys:remediation_exception_resource_keys ->
  config_rule_name:config_rule_name ->
  unit ->
  delete_remediation_exceptions_request

val make_delete_remediation_configuration_response : unit -> unit

val make_delete_remediation_configuration_request :
  ?resource_type:string_ ->
  config_rule_name:config_rule_name ->
  unit ->
  delete_remediation_configuration_request

val make_delete_pending_aggregation_request_request :
  requester_aws_region:aws_region ->
  requester_account_id:account_id ->
  unit ->
  delete_pending_aggregation_request_request

val make_delete_organization_conformance_pack_request :
  organization_conformance_pack_name:organization_conformance_pack_name ->
  unit ->
  delete_organization_conformance_pack_request

val make_delete_organization_config_rule_request :
  organization_config_rule_name:organization_config_rule_name ->
  unit ->
  delete_organization_config_rule_request

val make_delete_evaluation_results_response : unit -> unit

val make_delete_evaluation_results_request :
  config_rule_name:string_with_char_limit64 -> unit -> delete_evaluation_results_request

val make_delete_delivery_channel_request :
  delivery_channel_name:channel_name -> unit -> delete_delivery_channel_request

val make_delete_conformance_pack_request :
  conformance_pack_name:conformance_pack_name -> unit -> delete_conformance_pack_request

val make_delete_configuration_recorder_request :
  configuration_recorder_name:recorder_name -> unit -> delete_configuration_recorder_request

val make_delete_configuration_aggregator_request :
  configuration_aggregator_name:configuration_aggregator_name ->
  unit ->
  delete_configuration_aggregator_request

val make_delete_config_rule_request :
  config_rule_name:config_rule_name -> unit -> delete_config_rule_request

val make_delete_aggregation_authorization_request :
  authorized_aws_region:aws_region ->
  authorized_account_id:account_id ->
  unit ->
  delete_aggregation_authorization_request

val make_base_configuration_item :
  ?configuration_item_delivery_time:configuration_item_delivery_time ->
  ?recording_frequency:recording_frequency ->
  ?supplementary_configuration:supplementary_configuration ->
  ?configuration:configuration ->
  ?resource_creation_time:resource_creation_time ->
  ?availability_zone:availability_zone ->
  ?aws_region:aws_region ->
  ?resource_name:resource_name ->
  ?resource_id:resource_id ->
  ?resource_type:resource_type ->
  ?arn:ar_n ->
  ?configuration_state_id:configuration_state_id ->
  ?configuration_item_status:configuration_item_status ->
  ?configuration_item_capture_time:configuration_item_capture_time ->
  ?account_id:account_id ->
  ?version:version ->
  unit ->
  base_configuration_item

val make_batch_get_resource_config_response :
  ?unprocessed_resource_keys:resource_keys ->
  ?base_configuration_items:base_configuration_items ->
  unit ->
  batch_get_resource_config_response

val make_batch_get_resource_config_request :
  resource_keys:resource_keys -> unit -> batch_get_resource_config_request

val make_batch_get_aggregate_resource_config_response :
  ?unprocessed_resource_identifiers:unprocessed_resource_identifier_list ->
  ?base_configuration_items:base_configuration_items ->
  unit ->
  batch_get_aggregate_resource_config_response

val make_batch_get_aggregate_resource_config_request :
  resource_identifiers:resource_identifiers_list ->
  configuration_aggregator_name:configuration_aggregator_name ->
  unit ->
  batch_get_aggregate_resource_config_request

val make_associate_resource_types_response :
  configuration_recorder:configuration_recorder -> unit -> associate_resource_types_response

val make_associate_resource_types_request :
  resource_types:resource_type_list ->
  configuration_recorder_arn:amazon_resource_name ->
  unit ->
  associate_resource_types_request
(** {1:operations Operations} *)

module AssociateResourceTypes : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `NoSuchConfigurationRecorderException of no_such_configuration_recorder_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    associate_resource_types_request ->
    ( associate_resource_types_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConflictException of conflict_exception
      | `NoSuchConfigurationRecorderException of no_such_configuration_recorder_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    associate_resource_types_request ->
    ( associate_resource_types_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConflictException of conflict_exception
      | `NoSuchConfigurationRecorderException of no_such_configuration_recorder_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Adds all resource types specified in the [ResourceTypes] list to the \
   {{:https://docs.aws.amazon.com/config/latest/APIReference/API_RecordingGroup.html}RecordingGroup} \
   of specified configuration recorder and includes those resource types when recording.\n\n\
  \ For this operation, the specified configuration recorder must use a \
   {{:https://docs.aws.amazon.com/config/latest/APIReference/API_RecordingStrategy.html}RecordingStrategy} \
   that is either [INCLUSION_BY_RESOURCE_TYPES] or [EXCLUSION_BY_RESOURCE_TYPES].\n\
  \ "]

module BatchGetAggregateResourceConfig : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `NoSuchConfigurationAggregatorException of no_such_configuration_aggregator_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    batch_get_aggregate_resource_config_request ->
    ( batch_get_aggregate_resource_config_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `NoSuchConfigurationAggregatorException of no_such_configuration_aggregator_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    batch_get_aggregate_resource_config_request ->
    ( batch_get_aggregate_resource_config_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `NoSuchConfigurationAggregatorException of no_such_configuration_aggregator_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns the current configuration items for resources that are present in your Config \
   aggregator. The operation also returns a list of resources that are not processed in the \
   current request. If there are no unprocessed resources, the operation returns an empty \
   [unprocessedResourceIdentifiers] list. \n\n\
  \  {ul\n\
  \        {-  The API does not return results for deleted resources.\n\
  \            \n\
  \             }\n\
  \        {-   The API does not return tags and relationships.\n\
  \            \n\
  \             }\n\
  \        }\n\
  \   "]

module BatchGetResourceConfig : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `NoAvailableConfigurationRecorderException of no_available_configuration_recorder_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    batch_get_resource_config_request ->
    ( batch_get_resource_config_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `NoAvailableConfigurationRecorderException of no_available_configuration_recorder_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    batch_get_resource_config_request ->
    ( batch_get_resource_config_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `NoAvailableConfigurationRecorderException of no_available_configuration_recorder_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns the [BaseConfigurationItem] for one or more requested resources. The operation also \
   returns a list of resources that are not processed in the current request. If there are no \
   unprocessed resources, the operation returns an empty unprocessedResourceKeys list. \n\n\
  \  {ul\n\
  \        {-  The API does not return results for deleted resources.\n\
  \            \n\
  \             }\n\
  \        {-   The API does not return any tags for the requested resources. This information is \
   filtered out of the supplementaryConfiguration section of the API response.\n\
  \            \n\
  \             }\n\
  \        }\n\
  \   "]

module DeleteAggregationAuthorization : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterValueException of invalid_parameter_value_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_aggregation_authorization_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidParameterValueException of invalid_parameter_value_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_aggregation_authorization_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidParameterValueException of invalid_parameter_value_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes the authorization granted to the specified configuration aggregator account in a \
   specified region.\n"]

module DeleteConfigRule : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `NoSuchConfigRuleException of no_such_config_rule_exception
    | `ResourceInUseException of resource_in_use_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_config_rule_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `NoSuchConfigRuleException of no_such_config_rule_exception
      | `ResourceInUseException of resource_in_use_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_config_rule_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `NoSuchConfigRuleException of no_such_config_rule_exception
      | `ResourceInUseException of resource_in_use_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes the specified Config rule and all of its evaluation results.\n\n\
  \ Config sets the state of a rule to [DELETING] until the deletion is complete. You cannot \
   update a rule while it is in this state. If you make a [PutConfigRule] or [DeleteConfigRule] \
   request for the rule, you will receive a [ResourceInUseException].\n\
  \ \n\
  \  You can check the state of a rule by using the [DescribeConfigRules] request.\n\
  \  \n\
  \     {b Recommendation: Consider excluding the [AWS::Config::ResourceCompliance] resource type \
   from recording before deleting rules} \n\
  \    \n\
  \     Deleting rules creates configuration items (CIs) for [AWS::Config::ResourceCompliance] \
   that can affect your costs for the configuration recorder. If you are deleting rules which \
   evaluate a large number of resource types, this can lead to a spike in the number of CIs \
   recorded.\n\
  \     \n\
  \      To avoid the associated costs, you can opt to disable recording for the \
   [AWS::Config::ResourceCompliance] resource type before deleting rules, and re-enable recording \
   after the rules have been deleted.\n\
  \      \n\
  \       However, since deleting rules is an asynchronous process, it might take an hour or more \
   to complete. During the time when recording is disabled for [AWS::Config::ResourceCompliance], \
   rule evaluations will not be recorded in the associated resource\226\128\153s history.\n\
  \       \n\
  \        "]

module DeleteConfigurationAggregator : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `NoSuchConfigurationAggregatorException of no_such_configuration_aggregator_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_configuration_aggregator_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `NoSuchConfigurationAggregatorException of no_such_configuration_aggregator_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_configuration_aggregator_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `NoSuchConfigurationAggregatorException of no_such_configuration_aggregator_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes the specified configuration aggregator and the aggregated data associated with the \
   aggregator.\n"]

module DeleteConfigurationRecorder : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `NoSuchConfigurationRecorderException of no_such_configuration_recorder_exception
    | `UnmodifiableEntityException of unmodifiable_entity_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_configuration_recorder_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `NoSuchConfigurationRecorderException of no_such_configuration_recorder_exception
      | `UnmodifiableEntityException of unmodifiable_entity_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_configuration_recorder_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `NoSuchConfigurationRecorderException of no_such_configuration_recorder_exception
      | `UnmodifiableEntityException of unmodifiable_entity_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes the customer managed configuration recorder.\n\n\
  \ This operation does not delete the configuration information that was previously recorded. You \
   will be able to access the previously recorded information by using the \
   {{:https://docs.aws.amazon.com/config/latest/APIReference/API_GetResourceConfigHistory.html}GetResourceConfigHistory} \
   operation, but you will not be able to access this information in the Config console until you \
   have created a new customer managed configuration recorder.\n\
  \ "]

module DeleteConformancePack : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `NoSuchConformancePackException of no_such_conformance_pack_exception
    | `ResourceInUseException of resource_in_use_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_conformance_pack_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `NoSuchConformancePackException of no_such_conformance_pack_exception
      | `ResourceInUseException of resource_in_use_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_conformance_pack_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `NoSuchConformancePackException of no_such_conformance_pack_exception
      | `ResourceInUseException of resource_in_use_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes the specified conformance pack and all the Config rules, remediation actions, and all \
   evaluation results within that conformance pack.\n\n\
  \ Config sets the conformance pack to [DELETE_IN_PROGRESS] until the deletion is complete. You \
   cannot update a conformance pack while it is in this state.\n\
  \ \n\
  \    {b Recommendation: Consider excluding the [AWS::Config::ResourceCompliance] resource type \
   from recording before deleting rules} \n\
  \   \n\
  \    Deleting rules creates configuration items (CIs) for [AWS::Config::ResourceCompliance] that \
   can affect your costs for the configuration recorder. If you are deleting rules which evaluate \
   a large number of resource types, this can lead to a spike in the number of CIs recorded.\n\
  \    \n\
  \     To avoid the associated costs, you can opt to disable recording for the \
   [AWS::Config::ResourceCompliance] resource type before deleting rules, and re-enable recording \
   after the rules have been deleted.\n\
  \     \n\
  \      However, since deleting rules is an asynchronous process, it might take an hour or more \
   to complete. During the time when recording is disabled for [AWS::Config::ResourceCompliance], \
   rule evaluations will not be recorded in the associated resource\226\128\153s history.\n\
  \      \n\
  \       "]

module DeleteDeliveryChannel : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `LastDeliveryChannelDeleteFailedException of last_delivery_channel_delete_failed_exception
    | `NoSuchDeliveryChannelException of no_such_delivery_channel_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_delivery_channel_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `LastDeliveryChannelDeleteFailedException of last_delivery_channel_delete_failed_exception
      | `NoSuchDeliveryChannelException of no_such_delivery_channel_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_delivery_channel_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `LastDeliveryChannelDeleteFailedException of last_delivery_channel_delete_failed_exception
      | `NoSuchDeliveryChannelException of no_such_delivery_channel_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes the delivery channel.\n\n\
  \ Before you can delete the delivery channel, you must stop the customer managed configuration \
   recorder. You can use the [StopConfigurationRecorder] operation to stop the customer managed \
   configuration recorder.\n\
  \ "]

module DeleteEvaluationResults : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `NoSuchConfigRuleException of no_such_config_rule_exception
    | `ResourceInUseException of resource_in_use_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_evaluation_results_request ->
    ( delete_evaluation_results_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `NoSuchConfigRuleException of no_such_config_rule_exception
      | `ResourceInUseException of resource_in_use_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_evaluation_results_request ->
    ( delete_evaluation_results_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `NoSuchConfigRuleException of no_such_config_rule_exception
      | `ResourceInUseException of resource_in_use_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes the evaluation results for the specified Config rule. You can specify one Config rule \
   per request. After you delete the evaluation results, you can call the \
   [StartConfigRulesEvaluation] API to start evaluating your Amazon Web Services resources against \
   the rule.\n"]

module DeleteOrganizationConfigRule : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `NoSuchOrganizationConfigRuleException of no_such_organization_config_rule_exception
    | `OrganizationAccessDeniedException of organization_access_denied_exception
    | `ResourceInUseException of resource_in_use_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_organization_config_rule_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `NoSuchOrganizationConfigRuleException of no_such_organization_config_rule_exception
      | `OrganizationAccessDeniedException of organization_access_denied_exception
      | `ResourceInUseException of resource_in_use_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_organization_config_rule_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `NoSuchOrganizationConfigRuleException of no_such_organization_config_rule_exception
      | `OrganizationAccessDeniedException of organization_access_denied_exception
      | `ResourceInUseException of resource_in_use_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes the specified organization Config rule and all of its evaluation results from all \
   member accounts in that organization. \n\n\
  \ Only a management account and a delegated administrator account can delete an organization \
   Config rule. When calling this API with a delegated administrator, you must ensure \
   Organizations [ListDelegatedAdministrator] permissions are added.\n\
  \ \n\
  \  Config sets the state of a rule to DELETE_IN_PROGRESS until the deletion is complete. You \
   cannot update a rule while it is in this state.\n\
  \  \n\
  \     {b Recommendation: Consider excluding the [AWS::Config::ResourceCompliance] resource type \
   from recording before deleting rules} \n\
  \    \n\
  \     Deleting rules creates configuration items (CIs) for [AWS::Config::ResourceCompliance] \
   that can affect your costs for the configuration recorder. If you are deleting rules which \
   evaluate a large number of resource types, this can lead to a spike in the number of CIs \
   recorded.\n\
  \     \n\
  \      To avoid the associated costs, you can opt to disable recording for the \
   [AWS::Config::ResourceCompliance] resource type before deleting rules, and re-enable recording \
   after the rules have been deleted.\n\
  \      \n\
  \       However, since deleting rules is an asynchronous process, it might take an hour or more \
   to complete. During the time when recording is disabled for [AWS::Config::ResourceCompliance], \
   rule evaluations will not be recorded in the associated resource\226\128\153s history.\n\
  \       \n\
  \        "]

module DeleteOrganizationConformancePack : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `NoSuchOrganizationConformancePackException of no_such_organization_conformance_pack_exception
    | `OrganizationAccessDeniedException of organization_access_denied_exception
    | `ResourceInUseException of resource_in_use_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_organization_conformance_pack_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `NoSuchOrganizationConformancePackException of
        no_such_organization_conformance_pack_exception
      | `OrganizationAccessDeniedException of organization_access_denied_exception
      | `ResourceInUseException of resource_in_use_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_organization_conformance_pack_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `NoSuchOrganizationConformancePackException of
        no_such_organization_conformance_pack_exception
      | `OrganizationAccessDeniedException of organization_access_denied_exception
      | `ResourceInUseException of resource_in_use_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes the specified organization conformance pack and all of the Config rules and remediation \
   actions from all member accounts in that organization. \n\n\
  \  Only a management account or a delegated administrator account can delete an organization \
   conformance pack. When calling this API with a delegated administrator, you must ensure \
   Organizations [ListDelegatedAdministrator] permissions are added.\n\
  \ \n\
  \  Config sets the state of a conformance pack to DELETE_IN_PROGRESS until the deletion is \
   complete. You cannot update a conformance pack while it is in this state. \n\
  \  \n\
  \     {b Recommendation: Consider excluding the [AWS::Config::ResourceCompliance] resource type \
   from recording before deleting rules} \n\
  \    \n\
  \     Deleting rules creates configuration items (CIs) for [AWS::Config::ResourceCompliance] \
   that can affect your costs for the configuration recorder. If you are deleting rules which \
   evaluate a large number of resource types, this can lead to a spike in the number of CIs \
   recorded.\n\
  \     \n\
  \      To avoid the associated costs, you can opt to disable recording for the \
   [AWS::Config::ResourceCompliance] resource type before deleting rules, and re-enable recording \
   after the rules have been deleted.\n\
  \      \n\
  \       However, since deleting rules is an asynchronous process, it might take an hour or more \
   to complete. During the time when recording is disabled for [AWS::Config::ResourceCompliance], \
   rule evaluations will not be recorded in the associated resource\226\128\153s history.\n\
  \       \n\
  \        "]

module DeletePendingAggregationRequest : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterValueException of invalid_parameter_value_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_pending_aggregation_request_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidParameterValueException of invalid_parameter_value_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_pending_aggregation_request_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidParameterValueException of invalid_parameter_value_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes pending authorization requests for a specified aggregator account in a specified region.\n"]

module DeleteRemediationConfiguration : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InsufficientPermissionsException of insufficient_permissions_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `NoSuchRemediationConfigurationException of no_such_remediation_configuration_exception
    | `RemediationInProgressException of remediation_in_progress_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_remediation_configuration_request ->
    ( delete_remediation_configuration_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InsufficientPermissionsException of insufficient_permissions_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `NoSuchRemediationConfigurationException of no_such_remediation_configuration_exception
      | `RemediationInProgressException of remediation_in_progress_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_remediation_configuration_request ->
    ( delete_remediation_configuration_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InsufficientPermissionsException of insufficient_permissions_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `NoSuchRemediationConfigurationException of no_such_remediation_configuration_exception
      | `RemediationInProgressException of remediation_in_progress_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Deletes the remediation configuration.\n"]

module DeleteRemediationExceptions : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `NoSuchRemediationExceptionException of no_such_remediation_exception_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_remediation_exceptions_request ->
    ( delete_remediation_exceptions_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `NoSuchRemediationExceptionException of no_such_remediation_exception_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_remediation_exceptions_request ->
    ( delete_remediation_exceptions_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `NoSuchRemediationExceptionException of no_such_remediation_exception_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes one or more remediation exceptions mentioned in the resource keys.\n\n\
  \  Config generates a remediation exception when a problem occurs executing a remediation action \
   to a specific resource. Remediation exceptions blocks auto-remediation until the exception is \
   cleared.\n\
  \  \n\
  \   "]

module DeleteResourceConfig : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `NoRunningConfigurationRecorderException of no_running_configuration_recorder_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_resource_config_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `NoRunningConfigurationRecorderException of no_running_configuration_recorder_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_resource_config_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `NoRunningConfigurationRecorderException of no_running_configuration_recorder_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Records the configuration state for a custom resource that has been deleted. This API records a \
   new ConfigurationItem with a ResourceDeleted status. You can retrieve the ConfigurationItems \
   recorded for this resource in your Config History. \n"]

module DeleteRetentionConfiguration : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `NoSuchRetentionConfigurationException of no_such_retention_configuration_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_retention_configuration_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `NoSuchRetentionConfigurationException of no_such_retention_configuration_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_retention_configuration_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `NoSuchRetentionConfigurationException of no_such_retention_configuration_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Deletes the retention configuration.\n"]

module DeleteServiceLinkedConfigurationRecorder : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `NoSuchConfigurationRecorderException of no_such_configuration_recorder_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_service_linked_configuration_recorder_request ->
    ( delete_service_linked_configuration_recorder_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConflictException of conflict_exception
      | `NoSuchConfigurationRecorderException of no_such_configuration_recorder_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_service_linked_configuration_recorder_request ->
    ( delete_service_linked_configuration_recorder_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConflictException of conflict_exception
      | `NoSuchConfigurationRecorderException of no_such_configuration_recorder_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes an existing service-linked configuration recorder.\n\n\
  \ This operation does not delete the configuration information that was previously recorded. You \
   will be able to access the previously recorded information by using the \
   {{:https://docs.aws.amazon.com/config/latest/APIReference/API_GetResourceConfigHistory.html}GetResourceConfigHistory} \
   operation, but you will not be able to access this information in the Config console until you \
   have created a new service-linked configuration recorder for the same service.\n\
  \ \n\
  \    {b The recording scope determines if you receive configuration items} \n\
  \   \n\
  \    The recording scope is set by the service that is linked to the configuration recorder and \
   determines whether you receive configuration items (CIs) in the delivery channel. If the \
   recording scope is internal, you will not receive CIs in the delivery channel.\n\
  \    \n\
  \     "]

module DeleteStoredQuery : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_stored_query_request ->
    ( delete_stored_query_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ResourceNotFoundException of resource_not_found_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_stored_query_request ->
    ( delete_stored_query_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ResourceNotFoundException of resource_not_found_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes the stored query for a single Amazon Web Services account and a single Amazon Web \
   Services Region.\n"]

module DeliverConfigSnapshot : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `NoAvailableConfigurationRecorderException of no_available_configuration_recorder_exception
    | `NoRunningConfigurationRecorderException of no_running_configuration_recorder_exception
    | `NoSuchDeliveryChannelException of no_such_delivery_channel_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    deliver_config_snapshot_request ->
    ( deliver_config_snapshot_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `NoAvailableConfigurationRecorderException of no_available_configuration_recorder_exception
      | `NoRunningConfigurationRecorderException of no_running_configuration_recorder_exception
      | `NoSuchDeliveryChannelException of no_such_delivery_channel_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    deliver_config_snapshot_request ->
    ( deliver_config_snapshot_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `NoAvailableConfigurationRecorderException of no_available_configuration_recorder_exception
      | `NoRunningConfigurationRecorderException of no_running_configuration_recorder_exception
      | `NoSuchDeliveryChannelException of no_such_delivery_channel_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Schedules delivery of a configuration snapshot to the Amazon S3 bucket in the specified \
   delivery channel. After the delivery has started, Config sends the following notifications \
   using an Amazon SNS topic that you have specified.\n\n\
  \ {ul\n\
  \       {-  Notification of the start of the delivery.\n\
  \           \n\
  \            }\n\
  \       {-  Notification of the completion of the delivery, if the delivery was successfully \
   completed.\n\
  \           \n\
  \            }\n\
  \       {-  Notification of delivery failure, if the delivery failed.\n\
  \           \n\
  \            }\n\
  \       }\n\
  \  "]

module DescribeAggregateComplianceByConfigRules : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidLimitException of invalid_limit_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `NoSuchConfigurationAggregatorException of no_such_configuration_aggregator_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_aggregate_compliance_by_config_rules_request ->
    ( describe_aggregate_compliance_by_config_rules_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `NoSuchConfigurationAggregatorException of no_such_configuration_aggregator_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_aggregate_compliance_by_config_rules_request ->
    ( describe_aggregate_compliance_by_config_rules_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `NoSuchConfigurationAggregatorException of no_such_configuration_aggregator_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a list of compliant and noncompliant rules with the number of resources for compliant \
   and noncompliant rules. Does not display rules that do not have compliance results. \n\n\
  \  The results can return an empty result page, but if you have a [nextToken], the results are \
   displayed on the next page.\n\
  \  \n\
  \   "]

module DescribeAggregateComplianceByConformancePacks : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidLimitException of invalid_limit_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `NoSuchConfigurationAggregatorException of no_such_configuration_aggregator_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_aggregate_compliance_by_conformance_packs_request ->
    ( describe_aggregate_compliance_by_conformance_packs_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `NoSuchConfigurationAggregatorException of no_such_configuration_aggregator_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_aggregate_compliance_by_conformance_packs_request ->
    ( describe_aggregate_compliance_by_conformance_packs_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `NoSuchConfigurationAggregatorException of no_such_configuration_aggregator_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a list of the existing and deleted conformance packs and their associated compliance \
   status with the count of compliant and noncompliant Config rules within each conformance pack. \
   Also returns the total rule count which includes compliant rules, noncompliant rules, and rules \
   that cannot be evaluated due to insufficient data.\n\n\
  \  The results can return an empty result page, but if you have a [nextToken], the results are \
   displayed on the next page.\n\
  \  \n\
  \   "]

module DescribeAggregationAuthorizations : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidLimitException of invalid_limit_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_aggregation_authorizations_request ->
    ( describe_aggregation_authorizations_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_aggregation_authorizations_request ->
    ( describe_aggregation_authorizations_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a list of authorizations granted to various aggregator accounts and regions.\n"]

module DescribeComplianceByConfigRule : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `NoSuchConfigRuleException of no_such_config_rule_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_compliance_by_config_rule_request ->
    ( describe_compliance_by_config_rule_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `NoSuchConfigRuleException of no_such_config_rule_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_compliance_by_config_rule_request ->
    ( describe_compliance_by_config_rule_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `NoSuchConfigRuleException of no_such_config_rule_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Indicates whether the specified Config rules are compliant. If a rule is noncompliant, this \
   operation returns the number of Amazon Web Services resources that do not comply with the \
   rule.\n\n\
  \ A rule is compliant if all of the evaluated resources comply with it. It is noncompliant if \
   any of these resources do not comply.\n\
  \ \n\
  \  If Config has no current evaluation results for the rule, it returns [INSUFFICIENT_DATA]. \
   This result might indicate one of the following conditions:\n\
  \  \n\
  \   {ul\n\
  \         {-  Config has never invoked an evaluation for the rule. To check whether it has, use \
   the [DescribeConfigRuleEvaluationStatus] action to get the [LastSuccessfulInvocationTime] and \
   [LastFailedInvocationTime].\n\
  \             \n\
  \              }\n\
  \         {-  The rule's Lambda function is failing to send evaluation results to Config. Verify \
   that the role you assigned to your configuration recorder includes the [config:PutEvaluations] \
   permission. If the rule is a custom rule, verify that the Lambda execution role includes the \
   [config:PutEvaluations] permission.\n\
  \             \n\
  \              }\n\
  \         {-  The rule's Lambda function has returned [NOT_APPLICABLE] for all evaluation \
   results. This can occur if the resources were deleted or removed from the rule's scope.\n\
  \             \n\
  \              }\n\
  \         }\n\
  \  "]

module DescribeComplianceByResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_compliance_by_resource_request ->
    ( describe_compliance_by_resource_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_compliance_by_resource_request ->
    ( describe_compliance_by_resource_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Indicates whether the specified Amazon Web Services resources are compliant. If a resource is \
   noncompliant, this operation returns the number of Config rules that the resource does not \
   comply with.\n\n\
  \ A resource is compliant if it complies with all the Config rules that evaluate it. It is \
   noncompliant if it does not comply with one or more of these rules.\n\
  \ \n\
  \  If Config has no current evaluation results for the resource, it returns [INSUFFICIENT_DATA]. \
   This result might indicate one of the following conditions about the rules that evaluate the \
   resource:\n\
  \  \n\
  \   {ul\n\
  \         {-  Config has never invoked an evaluation for the rule. To check whether it has, use \
   the [DescribeConfigRuleEvaluationStatus] action to get the [LastSuccessfulInvocationTime] and \
   [LastFailedInvocationTime].\n\
  \             \n\
  \              }\n\
  \         {-  The rule's Lambda function is failing to send evaluation results to Config. Verify \
   that the role that you assigned to your configuration recorder includes the \
   [config:PutEvaluations] permission. If the rule is a custom rule, verify that the Lambda \
   execution role includes the [config:PutEvaluations] permission.\n\
  \             \n\
  \              }\n\
  \         {-  The rule's Lambda function has returned [NOT_APPLICABLE] for all evaluation \
   results. This can occur if the resources were deleted or removed from the rule's scope.\n\
  \             \n\
  \              }\n\
  \         }\n\
  \  "]

module DescribeConfigRuleEvaluationStatus : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `NoSuchConfigRuleException of no_such_config_rule_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_config_rule_evaluation_status_request ->
    ( describe_config_rule_evaluation_status_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `NoSuchConfigRuleException of no_such_config_rule_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_config_rule_evaluation_status_request ->
    ( describe_config_rule_evaluation_status_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `NoSuchConfigRuleException of no_such_config_rule_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns status information for each of your Config managed rules. The status includes \
   information such as the last time Config invoked the rule, the last time Config failed to \
   invoke the rule, and the related error for the last failure.\n"]

module DescribeConfigRules : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `NoSuchConfigRuleException of no_such_config_rule_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_config_rules_request ->
    ( describe_config_rules_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `NoSuchConfigRuleException of no_such_config_rule_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_config_rules_request ->
    ( describe_config_rules_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `NoSuchConfigRuleException of no_such_config_rule_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Returns details about your Config rules.\n"]

module DescribeConfigurationAggregators : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidLimitException of invalid_limit_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `NoSuchConfigurationAggregatorException of no_such_configuration_aggregator_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_configuration_aggregators_request ->
    ( describe_configuration_aggregators_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `NoSuchConfigurationAggregatorException of no_such_configuration_aggregator_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_configuration_aggregators_request ->
    ( describe_configuration_aggregators_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `NoSuchConfigurationAggregatorException of no_such_configuration_aggregator_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns the details of one or more configuration aggregators. If the configuration aggregator \
   is not specified, this operation returns the details for all the configuration aggregators \
   associated with the account. \n"]

module DescribeConfigurationAggregatorSourcesStatus : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidLimitException of invalid_limit_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `NoSuchConfigurationAggregatorException of no_such_configuration_aggregator_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_configuration_aggregator_sources_status_request ->
    ( describe_configuration_aggregator_sources_status_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `NoSuchConfigurationAggregatorException of no_such_configuration_aggregator_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_configuration_aggregator_sources_status_request ->
    ( describe_configuration_aggregator_sources_status_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `NoSuchConfigurationAggregatorException of no_such_configuration_aggregator_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns status information for sources within an aggregator. The status includes information \
   about the last time Config verified authorization between the source account and an aggregator \
   account. In case of a failure, the status contains the related error code or message. \n"]

module DescribeConfigurationRecorders : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `NoSuchConfigurationRecorderException of no_such_configuration_recorder_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_configuration_recorders_request ->
    ( describe_configuration_recorders_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `NoSuchConfigurationRecorderException of no_such_configuration_recorder_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_configuration_recorders_request ->
    ( describe_configuration_recorders_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `NoSuchConfigurationRecorderException of no_such_configuration_recorder_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns details for the configuration recorder you specify.\n\n\
  \ If a configuration recorder is not specified, this operation returns details for the customer \
   managed configuration recorder configured for the account, if applicable.\n\
  \ \n\
  \   When making a request to this operation, you can only specify one configuration recorder.\n\
  \   \n\
  \    "]

module DescribeConfigurationRecorderStatus : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `NoSuchConfigurationRecorderException of no_such_configuration_recorder_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_configuration_recorder_status_request ->
    ( describe_configuration_recorder_status_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `NoSuchConfigurationRecorderException of no_such_configuration_recorder_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_configuration_recorder_status_request ->
    ( describe_configuration_recorder_status_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `NoSuchConfigurationRecorderException of no_such_configuration_recorder_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns the current status of the configuration recorder you specify as well as the status of \
   the last recording event for the configuration recorders.\n\n\
  \ For a detailed status of recording events over time, add your Config events to Amazon \
   CloudWatch metrics and use CloudWatch metrics.\n\
  \ \n\
  \  If a configuration recorder is not specified, this operation returns the status for the \
   customer managed configuration recorder configured for the account, if applicable.\n\
  \  \n\
  \    When making a request to this operation, you can only specify one configuration recorder.\n\
  \    \n\
  \     "]

module DescribeConformancePackCompliance : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidLimitException of invalid_limit_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `NoSuchConfigRuleInConformancePackException of
      no_such_config_rule_in_conformance_pack_exception
    | `NoSuchConformancePackException of no_such_conformance_pack_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_conformance_pack_compliance_request ->
    ( describe_conformance_pack_compliance_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `NoSuchConfigRuleInConformancePackException of
        no_such_config_rule_in_conformance_pack_exception
      | `NoSuchConformancePackException of no_such_conformance_pack_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_conformance_pack_compliance_request ->
    ( describe_conformance_pack_compliance_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `NoSuchConfigRuleInConformancePackException of
        no_such_config_rule_in_conformance_pack_exception
      | `NoSuchConformancePackException of no_such_conformance_pack_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns compliance details for each rule in that conformance pack.\n\n\
  \  You must provide exact rule names.\n\
  \  \n\
  \   "]

module DescribeConformancePacks : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidLimitException of invalid_limit_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `NoSuchConformancePackException of no_such_conformance_pack_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_conformance_packs_request ->
    ( describe_conformance_packs_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `NoSuchConformancePackException of no_such_conformance_pack_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_conformance_packs_request ->
    ( describe_conformance_packs_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `NoSuchConformancePackException of no_such_conformance_pack_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Returns a list of one or more conformance packs.\n"]

module DescribeConformancePackStatus : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidLimitException of invalid_limit_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_conformance_pack_status_request ->
    ( describe_conformance_pack_status_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_conformance_pack_status_request ->
    ( describe_conformance_pack_status_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Provides one or more conformance packs deployment status.\n\n\
  \  If there are no conformance packs then you will see an empty result.\n\
  \  \n\
  \   "]

module DescribeDeliveryChannels : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `NoSuchDeliveryChannelException of no_such_delivery_channel_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_delivery_channels_request ->
    ( describe_delivery_channels_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `NoSuchDeliveryChannelException of no_such_delivery_channel_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_delivery_channels_request ->
    ( describe_delivery_channels_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `NoSuchDeliveryChannelException of no_such_delivery_channel_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns details about the specified delivery channel. If a delivery channel is not specified, \
   this operation returns the details of all delivery channels associated with the account.\n\n\
  \  Currently, you can specify only one delivery channel per region in your account.\n\
  \  \n\
  \   "]

module DescribeDeliveryChannelStatus : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `NoSuchDeliveryChannelException of no_such_delivery_channel_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_delivery_channel_status_request ->
    ( describe_delivery_channel_status_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `NoSuchDeliveryChannelException of no_such_delivery_channel_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_delivery_channel_status_request ->
    ( describe_delivery_channel_status_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `NoSuchDeliveryChannelException of no_such_delivery_channel_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns the current status of the specified delivery channel. If a delivery channel is not \
   specified, this operation returns the current status of all delivery channels associated with \
   the account.\n\n\
  \  Currently, you can specify only one delivery channel per region in your account.\n\
  \  \n\
  \   "]

module DescribeOrganizationConfigRules : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidLimitException of invalid_limit_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `NoSuchOrganizationConfigRuleException of no_such_organization_config_rule_exception
    | `OrganizationAccessDeniedException of organization_access_denied_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_organization_config_rules_request ->
    ( describe_organization_config_rules_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `NoSuchOrganizationConfigRuleException of no_such_organization_config_rule_exception
      | `OrganizationAccessDeniedException of organization_access_denied_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_organization_config_rules_request ->
    ( describe_organization_config_rules_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `NoSuchOrganizationConfigRuleException of no_such_organization_config_rule_exception
      | `OrganizationAccessDeniedException of organization_access_denied_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a list of organization Config rules. \n\n\
  \  When you specify the limit and the next token, you receive a paginated response.\n\
  \  \n\
  \   Limit and next token are not applicable if you specify organization Config rule names. It is \
   only applicable, when you request all the organization Config rules.\n\
  \   \n\
  \     {i For accounts within an organization} \n\
  \    \n\
  \     If you deploy an organizational rule or conformance pack in an organization administrator \
   account, and then establish a delegated administrator and deploy an organizational rule or \
   conformance pack in the delegated administrator account, you won't be able to see the \
   organizational rule or conformance pack in the organization administrator account from the \
   delegated administrator account or see the organizational rule or conformance pack in the \
   delegated administrator account from organization administrator account. The \
   [DescribeOrganizationConfigRules] and [DescribeOrganizationConformancePacks] APIs can only see \
   and interact with the organization-related resource that were deployed from within the account \
   calling those APIs.\n\
  \     \n\
  \      "]

module DescribeOrganizationConfigRuleStatuses : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidLimitException of invalid_limit_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `NoSuchOrganizationConfigRuleException of no_such_organization_config_rule_exception
    | `OrganizationAccessDeniedException of organization_access_denied_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_organization_config_rule_statuses_request ->
    ( describe_organization_config_rule_statuses_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `NoSuchOrganizationConfigRuleException of no_such_organization_config_rule_exception
      | `OrganizationAccessDeniedException of organization_access_denied_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_organization_config_rule_statuses_request ->
    ( describe_organization_config_rule_statuses_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `NoSuchOrganizationConfigRuleException of no_such_organization_config_rule_exception
      | `OrganizationAccessDeniedException of organization_access_denied_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Provides organization Config rule deployment status for an organization.\n\n\
  \  The status is not considered successful until organization Config rule is successfully \
   deployed in all the member accounts with an exception of excluded accounts.\n\
  \  \n\
  \   When you specify the limit and the next token, you receive a paginated response. Limit and \
   next token are not applicable if you specify organization Config rule names. It is only \
   applicable, when you request all the organization Config rules.\n\
  \   \n\
  \    "]

module DescribeOrganizationConformancePacks : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidLimitException of invalid_limit_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `NoSuchOrganizationConformancePackException of no_such_organization_conformance_pack_exception
    | `OrganizationAccessDeniedException of organization_access_denied_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_organization_conformance_packs_request ->
    ( describe_organization_conformance_packs_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `NoSuchOrganizationConformancePackException of
        no_such_organization_conformance_pack_exception
      | `OrganizationAccessDeniedException of organization_access_denied_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_organization_conformance_packs_request ->
    ( describe_organization_conformance_packs_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `NoSuchOrganizationConformancePackException of
        no_such_organization_conformance_pack_exception
      | `OrganizationAccessDeniedException of organization_access_denied_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a list of organization conformance packs. \n\n\
  \  When you specify the limit and the next token, you receive a paginated response. \n\
  \  \n\
  \   Limit and next token are not applicable if you specify organization conformance packs names. \
   They are only applicable, when you request all the organization conformance packs. \n\
  \   \n\
  \     {i For accounts within an organization} \n\
  \    \n\
  \     If you deploy an organizational rule or conformance pack in an organization administrator \
   account, and then establish a delegated administrator and deploy an organizational rule or \
   conformance pack in the delegated administrator account, you won't be able to see the \
   organizational rule or conformance pack in the organization administrator account from the \
   delegated administrator account or see the organizational rule or conformance pack in the \
   delegated administrator account from organization administrator account. The \
   [DescribeOrganizationConfigRules] and [DescribeOrganizationConformancePacks] APIs can only see \
   and interact with the organization-related resource that were deployed from within the account \
   calling those APIs.\n\
  \     \n\
  \      "]

module DescribeOrganizationConformancePackStatuses : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidLimitException of invalid_limit_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `NoSuchOrganizationConformancePackException of no_such_organization_conformance_pack_exception
    | `OrganizationAccessDeniedException of organization_access_denied_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_organization_conformance_pack_statuses_request ->
    ( describe_organization_conformance_pack_statuses_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `NoSuchOrganizationConformancePackException of
        no_such_organization_conformance_pack_exception
      | `OrganizationAccessDeniedException of organization_access_denied_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_organization_conformance_pack_statuses_request ->
    ( describe_organization_conformance_pack_statuses_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `NoSuchOrganizationConformancePackException of
        no_such_organization_conformance_pack_exception
      | `OrganizationAccessDeniedException of organization_access_denied_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Provides organization conformance pack deployment status for an organization. \n\n\
  \  The status is not considered successful until organization conformance pack is successfully \
   deployed in all the member accounts with an exception of excluded accounts.\n\
  \  \n\
  \   When you specify the limit and the next token, you receive a paginated response. Limit and \
   next token are not applicable if you specify organization conformance pack names. They are only \
   applicable, when you request all the organization conformance packs.\n\
  \   \n\
  \    "]

module DescribePendingAggregationRequests : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidLimitException of invalid_limit_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_pending_aggregation_requests_request ->
    ( describe_pending_aggregation_requests_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_pending_aggregation_requests_request ->
    ( describe_pending_aggregation_requests_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Returns a list of all pending aggregation requests.\n"]

module DescribeRemediationConfigurations : sig
  val error_to_string : [ | Smaws_Lib.Protocols.AwsJson.error ] -> string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_remediation_configurations_request ->
    (describe_remediation_configurations_response, [> Smaws_Lib.Protocols.AwsJson.error ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_remediation_configurations_request ->
    ( describe_remediation_configurations_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Returns the details of one or more remediation configurations.\n"]

module DescribeRemediationExceptions : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_remediation_exceptions_request ->
    ( describe_remediation_exceptions_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_remediation_exceptions_request ->
    ( describe_remediation_exceptions_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns the details of one or more remediation exceptions. A detailed view of a remediation \
   exception for a set of resources that includes an explanation of an exception and the time when \
   the exception will be deleted. When you specify the limit and the next token, you receive a \
   paginated response. \n\n\
  \  Config generates a remediation exception when a problem occurs executing a remediation action \
   to a specific resource. Remediation exceptions blocks auto-remediation until the exception is \
   cleared.\n\
  \  \n\
  \   When you specify the limit and the next token, you receive a paginated response. \n\
  \   \n\
  \    Limit and next token are not applicable if you request resources in batch. It is only \
   applicable, when you request all resources.\n\
  \    \n\
  \     "]

module DescribeRemediationExecutionStatus : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `NoSuchRemediationConfigurationException of no_such_remediation_configuration_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_remediation_execution_status_request ->
    ( describe_remediation_execution_status_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `NoSuchRemediationConfigurationException of no_such_remediation_configuration_exception ]
    )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_remediation_execution_status_request ->
    ( describe_remediation_execution_status_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `NoSuchRemediationConfigurationException of no_such_remediation_configuration_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Provides a detailed view of a Remediation Execution for a set of resources including state, \
   timestamps for when steps for the remediation execution occur, and any error messages for steps \
   that have failed. When you specify the limit and the next token, you receive a paginated \
   response.\n"]

module DescribeRetentionConfigurations : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `NoSuchRetentionConfigurationException of no_such_retention_configuration_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_retention_configurations_request ->
    ( describe_retention_configurations_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `NoSuchRetentionConfigurationException of no_such_retention_configuration_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_retention_configurations_request ->
    ( describe_retention_configurations_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `NoSuchRetentionConfigurationException of no_such_retention_configuration_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns the details of one or more retention configurations. If the retention configuration \
   name is not specified, this operation returns the details for all the retention configurations \
   for that account.\n\n\
  \  Currently, Config supports only one retention configuration per region in your account.\n\
  \  \n\
  \   "]

module DisassociateResourceTypes : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `NoSuchConfigurationRecorderException of no_such_configuration_recorder_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    disassociate_resource_types_request ->
    ( disassociate_resource_types_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConflictException of conflict_exception
      | `NoSuchConfigurationRecorderException of no_such_configuration_recorder_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    disassociate_resource_types_request ->
    ( disassociate_resource_types_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConflictException of conflict_exception
      | `NoSuchConfigurationRecorderException of no_such_configuration_recorder_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Removes all resource types specified in the [ResourceTypes] list from the \
   {{:https://docs.aws.amazon.com/config/latest/APIReference/API_RecordingGroup.html}RecordingGroup} \
   of configuration recorder and excludes these resource types when recording.\n\n\
  \ For this operation, the configuration recorder must use a \
   {{:https://docs.aws.amazon.com/config/latest/APIReference/API_RecordingStrategy.html}RecordingStrategy} \
   that is either [INCLUSION_BY_RESOURCE_TYPES] or [EXCLUSION_BY_RESOURCE_TYPES].\n\
  \ "]

module GetAggregateComplianceDetailsByConfigRule : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidLimitException of invalid_limit_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `NoSuchConfigurationAggregatorException of no_such_configuration_aggregator_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_aggregate_compliance_details_by_config_rule_request ->
    ( get_aggregate_compliance_details_by_config_rule_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `NoSuchConfigurationAggregatorException of no_such_configuration_aggregator_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_aggregate_compliance_details_by_config_rule_request ->
    ( get_aggregate_compliance_details_by_config_rule_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `NoSuchConfigurationAggregatorException of no_such_configuration_aggregator_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns the evaluation results for the specified Config rule for a specific resource in a rule. \
   The results indicate which Amazon Web Services resources were evaluated by the rule, when each \
   resource was last evaluated, and whether each resource complies with the rule. \n\n\
  \  The results can return an empty result page. But if you have a [nextToken], the results are \
   displayed on the next page.\n\
  \  \n\
  \   "]

module GetAggregateConfigRuleComplianceSummary : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidLimitException of invalid_limit_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `NoSuchConfigurationAggregatorException of no_such_configuration_aggregator_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_aggregate_config_rule_compliance_summary_request ->
    ( get_aggregate_config_rule_compliance_summary_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `NoSuchConfigurationAggregatorException of no_such_configuration_aggregator_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_aggregate_config_rule_compliance_summary_request ->
    ( get_aggregate_config_rule_compliance_summary_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `NoSuchConfigurationAggregatorException of no_such_configuration_aggregator_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns the number of compliant and noncompliant rules for one or more accounts and regions in \
   an aggregator.\n\n\
  \  The results can return an empty result page, but if you have a nextToken, the results are \
   displayed on the next page.\n\
  \  \n\
  \   "]

module GetAggregateConformancePackComplianceSummary : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidLimitException of invalid_limit_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `NoSuchConfigurationAggregatorException of no_such_configuration_aggregator_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_aggregate_conformance_pack_compliance_summary_request ->
    ( get_aggregate_conformance_pack_compliance_summary_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `NoSuchConfigurationAggregatorException of no_such_configuration_aggregator_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_aggregate_conformance_pack_compliance_summary_request ->
    ( get_aggregate_conformance_pack_compliance_summary_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `NoSuchConfigurationAggregatorException of no_such_configuration_aggregator_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns the count of compliant and noncompliant conformance packs across all Amazon Web \
   Services accounts and Amazon Web Services Regions in an aggregator. You can filter based on \
   Amazon Web Services account ID or Amazon Web Services Region.\n\n\
  \  The results can return an empty result page, but if you have a nextToken, the results are \
   displayed on the next page.\n\
  \  \n\
  \   "]

module GetAggregateDiscoveredResourceCounts : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidLimitException of invalid_limit_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `NoSuchConfigurationAggregatorException of no_such_configuration_aggregator_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_aggregate_discovered_resource_counts_request ->
    ( get_aggregate_discovered_resource_counts_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `NoSuchConfigurationAggregatorException of no_such_configuration_aggregator_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_aggregate_discovered_resource_counts_request ->
    ( get_aggregate_discovered_resource_counts_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `NoSuchConfigurationAggregatorException of no_such_configuration_aggregator_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns the resource counts across accounts and regions that are present in your Config \
   aggregator. You can request the resource counts by providing filters and GroupByKey.\n\n\
  \ For example, if the input contains accountID 12345678910 and region us-east-1 in filters, the \
   API returns the count of resources in account ID 12345678910 and region us-east-1. If the input \
   contains ACCOUNT_ID as a GroupByKey, the API returns resource counts for all source accounts \
   that are present in your aggregator.\n\
  \ "]

module GetAggregateResourceConfig : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `NoSuchConfigurationAggregatorException of no_such_configuration_aggregator_exception
    | `OversizedConfigurationItemException of oversized_configuration_item_exception
    | `ResourceNotDiscoveredException of resource_not_discovered_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_aggregate_resource_config_request ->
    ( get_aggregate_resource_config_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `NoSuchConfigurationAggregatorException of no_such_configuration_aggregator_exception
      | `OversizedConfigurationItemException of oversized_configuration_item_exception
      | `ResourceNotDiscoveredException of resource_not_discovered_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_aggregate_resource_config_request ->
    ( get_aggregate_resource_config_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `NoSuchConfigurationAggregatorException of no_such_configuration_aggregator_exception
      | `OversizedConfigurationItemException of oversized_configuration_item_exception
      | `ResourceNotDiscoveredException of resource_not_discovered_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns configuration item that is aggregated for your specific resource in a specific source \
   account and region.\n\n\
  \  The API does not return results for deleted resources.\n\
  \  \n\
  \   "]

module GetComplianceDetailsByConfigRule : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `NoSuchConfigRuleException of no_such_config_rule_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_compliance_details_by_config_rule_request ->
    ( get_compliance_details_by_config_rule_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `NoSuchConfigRuleException of no_such_config_rule_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_compliance_details_by_config_rule_request ->
    ( get_compliance_details_by_config_rule_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `NoSuchConfigRuleException of no_such_config_rule_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns the evaluation results for the specified Config rule. The results indicate which Amazon \
   Web Services resources were evaluated by the rule, when each resource was last evaluated, and \
   whether each resource complies with the rule.\n"]

module GetComplianceDetailsByResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterValueException of invalid_parameter_value_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_compliance_details_by_resource_request ->
    ( get_compliance_details_by_resource_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidParameterValueException of invalid_parameter_value_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_compliance_details_by_resource_request ->
    ( get_compliance_details_by_resource_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidParameterValueException of invalid_parameter_value_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns the evaluation results for the specified Amazon Web Services resource. The results \
   indicate which Config rules were used to evaluate the resource, when each rule was last \
   invoked, and whether the resource complies with each rule.\n"]

module GetComplianceSummaryByConfigRule : sig
  val error_to_string : [ | Smaws_Lib.Protocols.AwsJson.error ] -> string

  val request :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    (get_compliance_summary_by_config_rule_response, [> Smaws_Lib.Protocols.AwsJson.error ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    ( get_compliance_summary_by_config_rule_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns the number of Config rules that are compliant and noncompliant, up to a maximum of 25 \
   for each.\n"]

module GetComplianceSummaryByResourceType : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterValueException of invalid_parameter_value_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_compliance_summary_by_resource_type_request ->
    ( get_compliance_summary_by_resource_type_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidParameterValueException of invalid_parameter_value_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_compliance_summary_by_resource_type_request ->
    ( get_compliance_summary_by_resource_type_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidParameterValueException of invalid_parameter_value_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns the number of resources that are compliant and the number that are noncompliant. You \
   can specify one or more resource types to get these numbers for each resource type. The maximum \
   number returned is 100.\n"]

module GetConformancePackComplianceDetails : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidLimitException of invalid_limit_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `NoSuchConfigRuleInConformancePackException of
      no_such_config_rule_in_conformance_pack_exception
    | `NoSuchConformancePackException of no_such_conformance_pack_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_conformance_pack_compliance_details_request ->
    ( get_conformance_pack_compliance_details_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `NoSuchConfigRuleInConformancePackException of
        no_such_config_rule_in_conformance_pack_exception
      | `NoSuchConformancePackException of no_such_conformance_pack_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_conformance_pack_compliance_details_request ->
    ( get_conformance_pack_compliance_details_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `NoSuchConfigRuleInConformancePackException of
        no_such_config_rule_in_conformance_pack_exception
      | `NoSuchConformancePackException of no_such_conformance_pack_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns compliance details of a conformance pack for all Amazon Web Services resources that are \
   monitered by conformance pack.\n"]

module GetConformancePackComplianceSummary : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidLimitException of invalid_limit_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `NoSuchConformancePackException of no_such_conformance_pack_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_conformance_pack_compliance_summary_request ->
    ( get_conformance_pack_compliance_summary_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `NoSuchConformancePackException of no_such_conformance_pack_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_conformance_pack_compliance_summary_request ->
    ( get_conformance_pack_compliance_summary_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `NoSuchConformancePackException of no_such_conformance_pack_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns compliance details for the conformance pack based on the cumulative compliance results \
   of all the rules in that conformance pack.\n"]

module GetCustomRulePolicy : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `NoSuchConfigRuleException of no_such_config_rule_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_custom_rule_policy_request ->
    ( get_custom_rule_policy_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `NoSuchConfigRuleException of no_such_config_rule_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_custom_rule_policy_request ->
    ( get_custom_rule_policy_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `NoSuchConfigRuleException of no_such_config_rule_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns the policy definition containing the logic for your Config Custom Policy rule.\n"]

module GetDiscoveredResourceCounts : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidLimitException of invalid_limit_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_discovered_resource_counts_request ->
    ( get_discovered_resource_counts_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_discovered_resource_counts_request ->
    ( get_discovered_resource_counts_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns the resource types, the number of each resource type, and the total number of resources \
   that Config is recording in this region for your Amazon Web Services account. \n\n\
  \  {b Example} \n\
  \ \n\
  \  {ol\n\
  \        {-  Config is recording three resource types in the US East (Ohio) Region for your \
   account: 25 EC2 instances, 20 IAM users, and 15 S3 buckets.\n\
  \            \n\
  \             }\n\
  \        {-  You make a call to the [GetDiscoveredResourceCounts] action and specify that you \
   want all resource types. \n\
  \            \n\
  \             }\n\
  \        {-  Config returns the following:\n\
  \            \n\
  \             {ul\n\
  \                   {-  The resource types (EC2 instances, IAM users, and S3 buckets).\n\
  \                       \n\
  \                        }\n\
  \                   {-  The number of each resource type (25, 20, and 15).\n\
  \                       \n\
  \                        }\n\
  \                   {-  The total number of all resources (60).\n\
  \                       \n\
  \                        }\n\
  \                   \n\
  \         }\n\
  \          }\n\
  \        }\n\
  \   The response is paginated. By default, Config lists 100 [ResourceCount] objects on each \
   page. You can customize this number with the [limit] parameter. The response includes a \
   [nextToken] string. To get the next page of results, run the request again and specify the \
   string for the [nextToken] parameter.\n\
  \   \n\
  \     If you make a call to the [GetDiscoveredResourceCounts] action, you might not immediately \
   receive resource counts in the following situations:\n\
  \     \n\
  \      {ul\n\
  \            {-  You are a new Config customer.\n\
  \                \n\
  \                 }\n\
  \            {-  You just enabled resource recording.\n\
  \                \n\
  \                 }\n\
  \            }\n\
  \   It might take a few minutes for Config to record and count your resources. Wait a few \
   minutes and then retry the [GetDiscoveredResourceCounts] action. \n\
  \   \n\
  \    "]

module GetOrganizationConfigRuleDetailedStatus : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidLimitException of invalid_limit_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `NoSuchOrganizationConfigRuleException of no_such_organization_config_rule_exception
    | `OrganizationAccessDeniedException of organization_access_denied_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_organization_config_rule_detailed_status_request ->
    ( get_organization_config_rule_detailed_status_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `NoSuchOrganizationConfigRuleException of no_such_organization_config_rule_exception
      | `OrganizationAccessDeniedException of organization_access_denied_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_organization_config_rule_detailed_status_request ->
    ( get_organization_config_rule_detailed_status_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `NoSuchOrganizationConfigRuleException of no_such_organization_config_rule_exception
      | `OrganizationAccessDeniedException of organization_access_denied_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns detailed status for each member account within an organization for a given organization \
   Config rule.\n"]

module GetOrganizationConformancePackDetailedStatus : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidLimitException of invalid_limit_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `NoSuchOrganizationConformancePackException of no_such_organization_conformance_pack_exception
    | `OrganizationAccessDeniedException of organization_access_denied_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_organization_conformance_pack_detailed_status_request ->
    ( get_organization_conformance_pack_detailed_status_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `NoSuchOrganizationConformancePackException of
        no_such_organization_conformance_pack_exception
      | `OrganizationAccessDeniedException of organization_access_denied_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_organization_conformance_pack_detailed_status_request ->
    ( get_organization_conformance_pack_detailed_status_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `NoSuchOrganizationConformancePackException of
        no_such_organization_conformance_pack_exception
      | `OrganizationAccessDeniedException of organization_access_denied_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns detailed status for each member account within an organization for a given organization \
   conformance pack.\n"]

module GetOrganizationCustomRulePolicy : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `NoSuchOrganizationConfigRuleException of no_such_organization_config_rule_exception
    | `OrganizationAccessDeniedException of organization_access_denied_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_organization_custom_rule_policy_request ->
    ( get_organization_custom_rule_policy_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `NoSuchOrganizationConfigRuleException of no_such_organization_config_rule_exception
      | `OrganizationAccessDeniedException of organization_access_denied_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_organization_custom_rule_policy_request ->
    ( get_organization_custom_rule_policy_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `NoSuchOrganizationConfigRuleException of no_such_organization_config_rule_exception
      | `OrganizationAccessDeniedException of organization_access_denied_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns the policy definition containing the logic for your organization Config Custom Policy \
   rule.\n"]

module GetResourceConfigHistory : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidLimitException of invalid_limit_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidTimeRangeException of invalid_time_range_exception
    | `NoAvailableConfigurationRecorderException of no_available_configuration_recorder_exception
    | `ResourceNotDiscoveredException of resource_not_discovered_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_resource_config_history_request ->
    ( get_resource_config_history_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidTimeRangeException of invalid_time_range_exception
      | `NoAvailableConfigurationRecorderException of no_available_configuration_recorder_exception
      | `ResourceNotDiscoveredException of resource_not_discovered_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_resource_config_history_request ->
    ( get_resource_config_history_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidTimeRangeException of invalid_time_range_exception
      | `NoAvailableConfigurationRecorderException of no_available_configuration_recorder_exception
      | `ResourceNotDiscoveredException of resource_not_discovered_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  " For accurate reporting on the compliance status, you must record the \
   [AWS::Config::ResourceCompliance] resource type.\n\
  \ \n\
  \  For more information, see \
   {{:https://docs.aws.amazon.com/config/latest/developerguide/select-resources.html}Recording \
   Amazon Web Services Resources} in the {i Config Resources Developer Guide}.\n\
  \  \n\
  \    Returns a list of configurations items (CIs) for the specified resource.\n\
  \    \n\
  \      {b Contents} \n\
  \     \n\
  \      The list contains details about each state of the resource during the specified time \
   interval. If you specified a retention period to retain your CIs between a minimum of 30 days \
   and a maximum of 7 years (2557 days), Config returns the CIs for the specified retention \
   period. \n\
  \      \n\
  \        {b Pagination} \n\
  \       \n\
  \        The response is paginated. By default, Config returns a limit of 10 configuration items \
   per page. You can customize this number with the [limit] parameter. The response includes a \
   [nextToken] string. To get the next page of results, run the request again and specify the \
   string for the [nextToken] parameter.\n\
  \        \n\
  \          Each call to the API is limited to span a duration of seven days. It is likely that \
   the number of records returned is smaller than the specified [limit]. In such cases, you can \
   make another call, using the [nextToken].\n\
  \          \n\
  \           "]

module GetResourceEvaluationSummary : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_resource_evaluation_summary_request ->
    ( get_resource_evaluation_summary_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_resource_evaluation_summary_request ->
    ( get_resource_evaluation_summary_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a summary of resource evaluation for the specified resource evaluation ID from the \
   proactive rules that were run. The results indicate which evaluation context was used to \
   evaluate the rules, which resource details were evaluated, the evaluation mode that was run, \
   and whether the resource details comply with the configuration of the proactive rules. \n\n\
  \  To see additional information about the evaluation result, such as which rule flagged a \
   resource as NON_COMPLIANT, use the \
   {{:https://docs.aws.amazon.com/config/latest/APIReference/API_GetComplianceDetailsByResource.html}GetComplianceDetailsByResource} \
   API. For more information, see the \
   {{:https://docs.aws.amazon.com/config/latest/APIReference/API_GetResourceEvaluationSummary.html#API_GetResourceEvaluationSummary_Examples}Examples} \
   section.\n\
  \  \n\
  \   "]

module GetStoredQuery : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_stored_query_request ->
    ( get_stored_query_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ResourceNotFoundException of resource_not_found_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_stored_query_request ->
    ( get_stored_query_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ResourceNotFoundException of resource_not_found_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Returns the details of a specific stored query.\n"]

module ListAggregateDiscoveredResources : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidLimitException of invalid_limit_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `NoSuchConfigurationAggregatorException of no_such_configuration_aggregator_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_aggregate_discovered_resources_request ->
    ( list_aggregate_discovered_resources_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `NoSuchConfigurationAggregatorException of no_such_configuration_aggregator_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_aggregate_discovered_resources_request ->
    ( list_aggregate_discovered_resources_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `NoSuchConfigurationAggregatorException of no_such_configuration_aggregator_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Accepts a resource type and returns a list of resource identifiers that are aggregated for a \
   specific resource type across accounts and regions. A resource identifier includes the resource \
   type, ID, (if available) the custom resource name, source account, and source region. You can \
   narrow the results to include only resources that have specific resource IDs, or a resource \
   name, or source account ID, or source region.\n\n\
  \ For example, if the input consists of accountID 12345678910 and the region is us-east-1 for \
   resource type [AWS::EC2::Instance] then the API returns all the EC2 instance identifiers of \
   accountID 12345678910 and region us-east-1.\n\
  \ "]

module ListConfigurationRecorders : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error | `ValidationException of validation_exception ] -> string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_configuration_recorders_request ->
    ( list_configuration_recorders_response,
      [> Smaws_Lib.Protocols.AwsJson.error | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_configuration_recorders_request ->
    ( list_configuration_recorders_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Returns a list of configuration recorders depending on the filters you specify.\n"]

module ListConformancePackComplianceScores : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidLimitException of invalid_limit_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_conformance_pack_compliance_scores_request ->
    ( list_conformance_pack_compliance_scores_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_conformance_pack_compliance_scores_request ->
    ( list_conformance_pack_compliance_scores_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a list of conformance pack compliance scores. A compliance score is the percentage of \
   the number of compliant rule-resource combinations in a conformance pack compared to the number \
   of total possible rule-resource combinations in the conformance pack. This metric provides you \
   with a high-level view of the compliance state of your conformance packs. You can use it to \
   identify, investigate, and understand the level of compliance in your conformance packs.\n\n\
  \  Conformance packs with no evaluation results will have a compliance score of \
   [INSUFFICIENT_DATA].\n\
  \  \n\
  \   "]

module ListDiscoveredResources : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidLimitException of invalid_limit_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `NoAvailableConfigurationRecorderException of no_available_configuration_recorder_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_discovered_resources_request ->
    ( list_discovered_resources_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `NoAvailableConfigurationRecorderException of no_available_configuration_recorder_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_discovered_resources_request ->
    ( list_discovered_resources_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `NoAvailableConfigurationRecorderException of no_available_configuration_recorder_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a list of resource resource identifiers for the specified resource types for the \
   resources of that type. A {i resource identifier} includes the resource type, ID, and (if \
   available) the custom resource name.\n\n\
  \ The results consist of resources that Config has {i discovered}, including those that Config \
   is not currently recording. You can narrow the results to include only resources that have \
   specific resource IDs or a resource name.\n\
  \ \n\
  \   You can specify either resource IDs or a resource name, but not both, in the same request.\n\
  \   \n\
  \       {i CloudFormation stack recording behavior in Config} \n\
  \      \n\
  \       When a CloudFormation stack fails to create (for example, it enters the \
   [ROLLBACK_FAILED] state), Config does not record a configuration item (CI) for that stack. \
   Configuration items are only recorded for stacks that reach the following states:\n\
  \       \n\
  \        {ul\n\
  \              {-   [CREATE_COMPLETE] \n\
  \                  \n\
  \                   }\n\
  \              {-   [UPDATE_COMPLETE] \n\
  \                  \n\
  \                   }\n\
  \              {-   [UPDATE_ROLLBACK_COMPLETE] \n\
  \                  \n\
  \                   }\n\
  \              {-   [UPDATE_ROLLBACK_FAILED] \n\
  \                  \n\
  \                   }\n\
  \              {-   [DELETE_FAILED] \n\
  \                  \n\
  \                   }\n\
  \              {-   [DELETE_COMPLETE] \n\
  \                  \n\
  \                   }\n\
  \              }\n\
  \   Because no CI is created for a failed stack creation, you won't see configuration history \
   for that stack in Config, even after the stack is deleted. This helps make sure that Config \
   only tracks resources that were successfully provisioned.\n\
  \   \n\
  \    "]

module ListResourceEvaluations : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `InvalidTimeRangeException of invalid_time_range_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_resource_evaluations_request ->
    ( list_resource_evaluations_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `InvalidTimeRangeException of invalid_time_range_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_resource_evaluations_request ->
    ( list_resource_evaluations_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `InvalidTimeRangeException of invalid_time_range_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Returns a list of proactive resource evaluations.\n"]

module ListStoredQueries : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidNextTokenException of invalid_next_token_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_stored_queries_request ->
    ( list_stored_queries_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidNextTokenException of invalid_next_token_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_stored_queries_request ->
    ( list_stored_queries_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidNextTokenException of invalid_next_token_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Lists the stored queries for a single Amazon Web Services account and a single Amazon Web \
   Services Region. The default is 100. \n"]

module ListTagsForResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidLimitException of invalid_limit_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_tags_for_resource_request ->
    ( list_tags_for_resource_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_tags_for_resource_request ->
    ( list_tags_for_resource_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "List the tags for Config resource.\n"]

module PutAggregationAuthorization : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterValueException of invalid_parameter_value_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    put_aggregation_authorization_request ->
    ( put_aggregation_authorization_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidParameterValueException of invalid_parameter_value_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    put_aggregation_authorization_request ->
    ( put_aggregation_authorization_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidParameterValueException of invalid_parameter_value_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Authorizes the aggregator account and region to collect data from the source account and \
   region. \n\n\
  \   {b Tags are added at creation and cannot be updated with this operation} \n\
  \  \n\
  \    [PutAggregationAuthorization] is an idempotent API. Subsequent requests won\226\128\153t \
   create a duplicate resource if one was already created. If a following request has different \
   [tags] values, Config will ignore these differences and treat it as an idempotent request of \
   the previous. In this case, [tags] will not be updated, even if they are different.\n\
  \   \n\
  \    Use \
   {{:https://docs.aws.amazon.com/config/latest/APIReference/API_TagResource.html}TagResource} and \
   {{:https://docs.aws.amazon.com/config/latest/APIReference/API_UntagResource.html}UntagResource} \
   to update tags after creation.\n\
  \    \n\
  \     "]

module PutConfigRule : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InsufficientPermissionsException of insufficient_permissions_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `MaxNumberOfConfigRulesExceededException of max_number_of_config_rules_exceeded_exception
    | `NoAvailableConfigurationRecorderException of no_available_configuration_recorder_exception
    | `ResourceInUseException of resource_in_use_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    put_config_rule_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InsufficientPermissionsException of insufficient_permissions_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `MaxNumberOfConfigRulesExceededException of max_number_of_config_rules_exceeded_exception
      | `NoAvailableConfigurationRecorderException of no_available_configuration_recorder_exception
      | `ResourceInUseException of resource_in_use_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    put_config_rule_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InsufficientPermissionsException of insufficient_permissions_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `MaxNumberOfConfigRulesExceededException of max_number_of_config_rules_exceeded_exception
      | `NoAvailableConfigurationRecorderException of no_available_configuration_recorder_exception
      | `ResourceInUseException of resource_in_use_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Adds or updates an Config rule to evaluate if your Amazon Web Services resources comply with \
   your desired configurations. For information on how many Config rules you can have per account, \
   see {{:https://docs.aws.amazon.com/config/latest/developerguide/configlimits.html} {b Service \
   Limits} } in the {i Config Developer Guide}.\n\n\
  \ There are two types of rules: {i Config Managed Rules} and {i Config Custom Rules}. You can \
   use [PutConfigRule] to create both Config Managed Rules and Config Custom Rules.\n\
  \ \n\
  \  Config Managed Rules are predefined, customizable rules created by Config. For a list of \
   managed rules, see \
   {{:https://docs.aws.amazon.com/config/latest/developerguide/managed-rules-by-aws-config.html}List \
   of Config Managed Rules}. If you are adding an Config managed rule, you must specify the rule's \
   identifier for the [SourceIdentifier] key.\n\
  \  \n\
  \   Config Custom Rules are rules that you create from scratch. There are two ways to create \
   Config custom rules: with Lambda functions \
   ({{:https://docs.aws.amazon.com/config/latest/developerguide/gettingstarted-concepts.html#gettingstarted-concepts-function} \
   Lambda Developer Guide}) and with Guard \
   ({{:https://github.com/aws-cloudformation/cloudformation-guard}Guard GitHub Repository}), a \
   policy-as-code language. Config custom rules created with Lambda are called {i Config Custom \
   Lambda Rules} and Config custom rules created with Guard are called {i Config Custom Policy \
   Rules}.\n\
  \   \n\
  \    If you are adding a new Config Custom Lambda rule, you first need to create an Lambda \
   function that the rule invokes to evaluate your resources. When you use [PutConfigRule] to add \
   a Custom Lambda rule to Config, you must specify the Amazon Resource Name (ARN) that Lambda \
   assigns to the function. You specify the ARN in the [SourceIdentifier] key. This key is part of \
   the [Source] object, which is part of the [ConfigRule] object. \n\
  \    \n\
  \     For any new Config rule that you add, specify the [ConfigRuleName] in the [ConfigRule] \
   object. Do not specify the [ConfigRuleArn] or the [ConfigRuleId]. These values are generated by \
   Config for new rules.\n\
  \     \n\
  \      If you are updating a rule that you added previously, you can specify the rule by \
   [ConfigRuleName], [ConfigRuleId], or [ConfigRuleArn] in the [ConfigRule] data type that you use \
   in this request.\n\
  \      \n\
  \       For more information about developing and using Config rules, see \
   {{:https://docs.aws.amazon.com/config/latest/developerguide/evaluate-config.html}Evaluating \
   Resources with Config Rules} in the {i Config Developer Guide}.\n\
  \       \n\
  \          {b Tags are added at creation and cannot be updated with this operation} \n\
  \         \n\
  \           [PutConfigRule] is an idempotent API. Subsequent requests won\226\128\153t create a \
   duplicate resource if one was already created. If a following request has different [tags] \
   values, Config will ignore these differences and treat it as an idempotent request of the \
   previous. In this case, [tags] will not be updated, even if they are different.\n\
  \          \n\
  \           Use \
   {{:https://docs.aws.amazon.com/config/latest/APIReference/API_TagResource.html}TagResource} and \
   {{:https://docs.aws.amazon.com/config/latest/APIReference/API_UntagResource.html}UntagResource} \
   to update tags after creation.\n\
  \           \n\
  \            "]

module PutConfigurationAggregator : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `InvalidRoleException of invalid_role_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NoAvailableOrganizationException of no_available_organization_exception
    | `OrganizationAccessDeniedException of organization_access_denied_exception
    | `OrganizationAllFeaturesNotEnabledException of organization_all_features_not_enabled_exception
    ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    put_configuration_aggregator_request ->
    ( put_configuration_aggregator_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `InvalidRoleException of invalid_role_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NoAvailableOrganizationException of no_available_organization_exception
      | `OrganizationAccessDeniedException of organization_access_denied_exception
      | `OrganizationAllFeaturesNotEnabledException of
        organization_all_features_not_enabled_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    put_configuration_aggregator_request ->
    ( put_configuration_aggregator_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `InvalidRoleException of invalid_role_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NoAvailableOrganizationException of no_available_organization_exception
      | `OrganizationAccessDeniedException of organization_access_denied_exception
      | `OrganizationAllFeaturesNotEnabledException of
        organization_all_features_not_enabled_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates and updates the configuration aggregator with the selected source accounts and regions. \
   The source account can be individual account(s) or an organization.\n\n\
  \  [accountIds] that are passed will be replaced with existing accounts. If you want to add \
   additional accounts into the aggregator, call [DescribeConfigurationAggregators] to get the \
   previous accounts and then append new ones.\n\
  \ \n\
  \   Config should be enabled in source accounts and regions you want to aggregate.\n\
  \   \n\
  \    If your source type is an organization, you must be signed in to the management account or \
   a registered delegated administrator and all the features must be enabled in your organization. \
   If the caller is a management account, Config calls [EnableAwsServiceAccess] API to enable \
   integration between Config and Organizations. If the caller is a registered delegated \
   administrator, Config calls [ListDelegatedAdministrators] API to verify whether the caller is a \
   valid delegated administrator.\n\
  \    \n\
  \     To register a delegated administrator, see \
   {{:https://docs.aws.amazon.com/config/latest/developerguide/set-up-aggregator-cli.html#register-a-delegated-administrator-cli}Register \
   a Delegated Administrator} in the {i Config developer guide}. \n\
  \     \n\
  \         {b Tags are added at creation and cannot be updated with this operation} \n\
  \        \n\
  \          [PutConfigurationAggregator] is an idempotent API. Subsequent requests \
   won\226\128\153t create a duplicate resource if one was already created. If a following request \
   has different [tags] values, Config will ignore these differences and treat it as an idempotent \
   request of the previous. In this case, [tags] will not be updated, even if they are different.\n\
  \         \n\
  \          Use \
   {{:https://docs.aws.amazon.com/config/latest/APIReference/API_TagResource.html}TagResource} and \
   {{:https://docs.aws.amazon.com/config/latest/APIReference/API_UntagResource.html}UntagResource} \
   to update tags after creation.\n\
  \          \n\
  \           "]

module PutConfigurationRecorder : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidConfigurationRecorderNameException of invalid_configuration_recorder_name_exception
    | `InvalidRecordingGroupException of invalid_recording_group_exception
    | `InvalidRoleException of invalid_role_exception
    | `MaxNumberOfConfigurationRecordersExceededException of
      max_number_of_configuration_recorders_exceeded_exception
    | `UnmodifiableEntityException of unmodifiable_entity_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    put_configuration_recorder_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidConfigurationRecorderNameException of invalid_configuration_recorder_name_exception
      | `InvalidRecordingGroupException of invalid_recording_group_exception
      | `InvalidRoleException of invalid_role_exception
      | `MaxNumberOfConfigurationRecordersExceededException of
        max_number_of_configuration_recorders_exceeded_exception
      | `UnmodifiableEntityException of unmodifiable_entity_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    put_configuration_recorder_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidConfigurationRecorderNameException of invalid_configuration_recorder_name_exception
      | `InvalidRecordingGroupException of invalid_recording_group_exception
      | `InvalidRoleException of invalid_role_exception
      | `MaxNumberOfConfigurationRecordersExceededException of
        max_number_of_configuration_recorders_exceeded_exception
      | `UnmodifiableEntityException of unmodifiable_entity_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates or updates the customer managed configuration recorder.\n\n\
  \ You can use this operation to create a new customer managed configuration recorder or to \
   update the [roleARN] and the [recordingGroup] for an existing customer managed configuration \
   recorder.\n\
  \ \n\
  \  To start the customer managed configuration recorder and begin recording configuration \
   changes for the resource types you specify, use the \
   {{:https://docs.aws.amazon.com/config/latest/APIReference/API_StartConfigurationRecorder.html}StartConfigurationRecorder} \
   operation.\n\
  \  \n\
  \   For more information, see \
   {{:https://docs.aws.amazon.com/config/latest/developerguide/stop-start-recorder.html} {b \
   Working with the Configuration Recorder} } in the {i Config Developer Guide}.\n\
  \   \n\
  \      {b One customer managed configuration recorder per account per Region} \n\
  \     \n\
  \      You can create only one customer managed configuration recorder for each account for each \
   Amazon Web Services Region.\n\
  \      \n\
  \        {b Default is to record all supported resource types, excluding the global IAM resource \
   types} \n\
  \       \n\
  \        If you have not specified values for the [recordingGroup] field, the default for the \
   customer managed configuration recorder is to record all supported resource types, excluding \
   the global IAM resource types: [AWS::IAM::Group], [AWS::IAM::Policy], [AWS::IAM::Role], and \
   [AWS::IAM::User].\n\
  \        \n\
  \          {b Tags are added at creation and cannot be updated} \n\
  \         \n\
  \           [PutConfigurationRecorder] is an idempotent API. Subsequent requests \
   won\226\128\153t create a duplicate resource if one was already created. If a following request \
   has different tags values, Config will ignore these differences and treat it as an idempotent \
   request of the previous. In this case, tags will not be updated, even if they are different.\n\
  \          \n\
  \           Use \
   {{:https://docs.aws.amazon.com/config/latest/APIReference/API_TagResource.html}TagResource} and \
   {{:https://docs.aws.amazon.com/config/latest/APIReference/API_UntagResource.html}UntagResource} \
   to update tags after creation.\n\
  \           \n\
  \            "]

module PutConformancePack : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConformancePackTemplateValidationException of conformance_pack_template_validation_exception
    | `InsufficientPermissionsException of insufficient_permissions_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `MaxNumberOfConformancePacksExceededException of
      max_number_of_conformance_packs_exceeded_exception
    | `ResourceInUseException of resource_in_use_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    put_conformance_pack_request ->
    ( put_conformance_pack_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConformancePackTemplateValidationException of
        conformance_pack_template_validation_exception
      | `InsufficientPermissionsException of insufficient_permissions_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `MaxNumberOfConformancePacksExceededException of
        max_number_of_conformance_packs_exceeded_exception
      | `ResourceInUseException of resource_in_use_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    put_conformance_pack_request ->
    ( put_conformance_pack_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConformancePackTemplateValidationException of
        conformance_pack_template_validation_exception
      | `InsufficientPermissionsException of insufficient_permissions_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `MaxNumberOfConformancePacksExceededException of
        max_number_of_conformance_packs_exceeded_exception
      | `ResourceInUseException of resource_in_use_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates or updates a conformance pack. A conformance pack is a collection of Config rules that \
   can be easily deployed in an account and a region and across an organization. For information \
   on how many conformance packs you can have per account, see \
   {{:https://docs.aws.amazon.com/config/latest/developerguide/configlimits.html} {b Service \
   Limits} } in the {i Config Developer Guide}.\n\n\
  \  When you use [PutConformancePack] to deploy conformance packs in your account, the operation \
   can create Config rules and remediation actions without requiring [config:PutConfigRule] or \
   [config:PutRemediationConfigurations] permissions in your account IAM policies.\n\
  \  \n\
  \   This API uses the [AWSServiceRoleForConfigConforms] service-linked role in your account to \
   create conformance pack resources. This service-linked role includes the permissions to create \
   Config rules and remediation configurations, even if your account IAM policies explicitly deny \
   these actions.\n\
  \   \n\
  \     This API creates a service-linked role [AWSServiceRoleForConfigConforms] in your account. \
   The service-linked role is created only when the role does not exist in your account. \n\
  \     \n\
  \       You must specify only one of the follow parameters: [TemplateS3Uri], [TemplateBody] or \
   [TemplateSSMDocumentDetails].\n\
  \       \n\
  \           {b Tags are added at creation and cannot be updated with this operation} \n\
  \          \n\
  \            [PutConformancePack] is an idempotent API. Subsequent requests won't create a \
   duplicate resource if one was already created. If a following request has different [tags] \
   values, Config will ignore these differences and treat it as an idempotent request of the \
   previous. In this case, [tags] will not be updated, even if they are different.\n\
  \           \n\
  \            Use \
   {{:https://docs.aws.amazon.com/config/latest/APIReference/API_TagResource.html}TagResource} and \
   {{:https://docs.aws.amazon.com/config/latest/APIReference/API_UntagResource.html}UntagResource} \
   to update tags after creation.\n\
  \            \n\
  \             "]

module PutDeliveryChannel : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InsufficientDeliveryPolicyException of insufficient_delivery_policy_exception
    | `InvalidDeliveryChannelNameException of invalid_delivery_channel_name_exception
    | `InvalidS3KeyPrefixException of invalid_s3_key_prefix_exception
    | `InvalidS3KmsKeyArnException of invalid_s3_kms_key_arn_exception
    | `InvalidSNSTopicARNException of invalid_sns_topic_arn_exception
    | `MaxNumberOfDeliveryChannelsExceededException of
      max_number_of_delivery_channels_exceeded_exception
    | `NoAvailableConfigurationRecorderException of no_available_configuration_recorder_exception
    | `NoSuchBucketException of no_such_bucket_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    put_delivery_channel_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InsufficientDeliveryPolicyException of insufficient_delivery_policy_exception
      | `InvalidDeliveryChannelNameException of invalid_delivery_channel_name_exception
      | `InvalidS3KeyPrefixException of invalid_s3_key_prefix_exception
      | `InvalidS3KmsKeyArnException of invalid_s3_kms_key_arn_exception
      | `InvalidSNSTopicARNException of invalid_sns_topic_arn_exception
      | `MaxNumberOfDeliveryChannelsExceededException of
        max_number_of_delivery_channels_exceeded_exception
      | `NoAvailableConfigurationRecorderException of no_available_configuration_recorder_exception
      | `NoSuchBucketException of no_such_bucket_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    put_delivery_channel_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InsufficientDeliveryPolicyException of insufficient_delivery_policy_exception
      | `InvalidDeliveryChannelNameException of invalid_delivery_channel_name_exception
      | `InvalidS3KeyPrefixException of invalid_s3_key_prefix_exception
      | `InvalidS3KmsKeyArnException of invalid_s3_kms_key_arn_exception
      | `InvalidSNSTopicARNException of invalid_sns_topic_arn_exception
      | `MaxNumberOfDeliveryChannelsExceededException of
        max_number_of_delivery_channels_exceeded_exception
      | `NoAvailableConfigurationRecorderException of no_available_configuration_recorder_exception
      | `NoSuchBucketException of no_such_bucket_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates or updates a delivery channel to deliver configuration information and other compliance \
   information.\n\n\
  \ You can use this operation to create a new delivery channel or to update the Amazon S3 bucket \
   and the Amazon SNS topic of an existing delivery channel.\n\
  \ \n\
  \  For more information, see \
   {{:https://docs.aws.amazon.com/config/latest/developerguide/manage-delivery-channel.html} {b \
   Working with the Delivery Channel} } in the {i Config Developer Guide.} \n\
  \  \n\
  \     {b One delivery channel per account per Region} \n\
  \    \n\
  \     You can have only one delivery channel for each account for each Amazon Web Services Region.\n\
  \     \n\
  \      "]

module PutEvaluations : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `InvalidResultTokenException of invalid_result_token_exception
    | `NoSuchConfigRuleException of no_such_config_rule_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    put_evaluations_request ->
    ( put_evaluations_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `InvalidResultTokenException of invalid_result_token_exception
      | `NoSuchConfigRuleException of no_such_config_rule_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    put_evaluations_request ->
    ( put_evaluations_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `InvalidResultTokenException of invalid_result_token_exception
      | `NoSuchConfigRuleException of no_such_config_rule_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Used by an Lambda function to deliver evaluation results to Config. This operation is required \
   in every Lambda function that is invoked by an Config rule.\n"]

module PutExternalEvaluation : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `NoSuchConfigRuleException of no_such_config_rule_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    put_external_evaluation_request ->
    ( put_external_evaluation_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `NoSuchConfigRuleException of no_such_config_rule_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    put_external_evaluation_request ->
    ( put_external_evaluation_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `NoSuchConfigRuleException of no_such_config_rule_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Add or updates the evaluations for process checks. This API checks if the rule is a process \
   check when the name of the Config rule is provided.\n"]

module PutOrganizationConfigRule : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InsufficientPermissionsException of insufficient_permissions_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `MaxNumberOfOrganizationConfigRulesExceededException of
      max_number_of_organization_config_rules_exceeded_exception
    | `NoAvailableOrganizationException of no_available_organization_exception
    | `OrganizationAccessDeniedException of organization_access_denied_exception
    | `OrganizationAllFeaturesNotEnabledException of organization_all_features_not_enabled_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    put_organization_config_rule_request ->
    ( put_organization_config_rule_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InsufficientPermissionsException of insufficient_permissions_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `MaxNumberOfOrganizationConfigRulesExceededException of
        max_number_of_organization_config_rules_exceeded_exception
      | `NoAvailableOrganizationException of no_available_organization_exception
      | `OrganizationAccessDeniedException of organization_access_denied_exception
      | `OrganizationAllFeaturesNotEnabledException of
        organization_all_features_not_enabled_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    put_organization_config_rule_request ->
    ( put_organization_config_rule_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InsufficientPermissionsException of insufficient_permissions_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `MaxNumberOfOrganizationConfigRulesExceededException of
        max_number_of_organization_config_rules_exceeded_exception
      | `NoAvailableOrganizationException of no_available_organization_exception
      | `OrganizationAccessDeniedException of organization_access_denied_exception
      | `OrganizationAllFeaturesNotEnabledException of
        organization_all_features_not_enabled_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Adds or updates an Config rule for your entire organization to evaluate if your Amazon Web \
   Services resources comply with your desired configurations. For information on how many \
   organization Config rules you can have per account, see \
   {{:https://docs.aws.amazon.com/config/latest/developerguide/configlimits.html} {b Service \
   Limits} } in the {i Config Developer Guide}.\n\n\
  \  Only a management account and a delegated administrator can create or update an organization \
   Config rule. When calling this API with a delegated administrator, you must ensure \
   Organizations [ListDelegatedAdministrator] permissions are added. An organization can have up \
   to 3 delegated administrators.\n\
  \ \n\
  \  This API enables organization service access through the [EnableAWSServiceAccess] action and \
   creates a service-linked role [AWSServiceRoleForConfigMultiAccountSetup] in the management or \
   delegated administrator account of your organization. The service-linked role is created only \
   when the role does not exist in the caller account. Config verifies the existence of role with \
   [GetRole] action.\n\
  \  \n\
  \   To use this API with delegated administrator, register a delegated administrator by calling \
   Amazon Web Services Organization [register-delegated-administrator] for \
   [config-multiaccountsetup.amazonaws.com]. \n\
  \   \n\
  \    There are two types of rules: {i Config Managed Rules} and {i Config Custom Rules}. You can \
   use [PutOrganizationConfigRule] to create both Config Managed Rules and Config Custom Rules.\n\
  \    \n\
  \     Config Managed Rules are predefined, customizable rules created by Config. For a list of \
   managed rules, see \
   {{:https://docs.aws.amazon.com/config/latest/developerguide/managed-rules-by-aws-config.html}List \
   of Config Managed Rules}. If you are adding an Config managed rule, you must specify the rule's \
   identifier for the [RuleIdentifier] key.\n\
  \     \n\
  \      Config Custom Rules are rules that you create from scratch. There are two ways to create \
   Config custom rules: with Lambda functions \
   ({{:https://docs.aws.amazon.com/config/latest/developerguide/gettingstarted-concepts.html#gettingstarted-concepts-function} \
   Lambda Developer Guide}) and with Guard \
   ({{:https://github.com/aws-cloudformation/cloudformation-guard}Guard GitHub Repository}), a \
   policy-as-code language. Config custom rules created with Lambda are called {i Config Custom \
   Lambda Rules} and Config custom rules created with Guard are called {i Config Custom Policy \
   Rules}.\n\
  \      \n\
  \       If you are adding a new Config Custom Lambda rule, you first need to create an Lambda \
   function in the management account or a delegated administrator that the rule invokes to \
   evaluate your resources. You also need to create an IAM role in the managed account that can be \
   assumed by the Lambda function. When you use [PutOrganizationConfigRule] to add a Custom Lambda \
   rule to Config, you must specify the Amazon Resource Name (ARN) that Lambda assigns to the \
   function.\n\
  \       \n\
  \         Prerequisite: Ensure you call [EnableAllFeatures] API to enable all features in an \
   organization.\n\
  \         \n\
  \          Make sure to specify one of either [OrganizationCustomPolicyRuleMetadata] for Custom \
   Policy rules, [OrganizationCustomRuleMetadata] for Custom Lambda rules, or \
   [OrganizationManagedRuleMetadata] for managed rules.\n\
  \          \n\
  \           "]

module PutOrganizationConformancePack : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InsufficientPermissionsException of insufficient_permissions_exception
    | `MaxNumberOfOrganizationConformancePacksExceededException of
      max_number_of_organization_conformance_packs_exceeded_exception
    | `NoAvailableOrganizationException of no_available_organization_exception
    | `OrganizationAccessDeniedException of organization_access_denied_exception
    | `OrganizationAllFeaturesNotEnabledException of organization_all_features_not_enabled_exception
    | `OrganizationConformancePackTemplateValidationException of
      organization_conformance_pack_template_validation_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    put_organization_conformance_pack_request ->
    ( put_organization_conformance_pack_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InsufficientPermissionsException of insufficient_permissions_exception
      | `MaxNumberOfOrganizationConformancePacksExceededException of
        max_number_of_organization_conformance_packs_exceeded_exception
      | `NoAvailableOrganizationException of no_available_organization_exception
      | `OrganizationAccessDeniedException of organization_access_denied_exception
      | `OrganizationAllFeaturesNotEnabledException of
        organization_all_features_not_enabled_exception
      | `OrganizationConformancePackTemplateValidationException of
        organization_conformance_pack_template_validation_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    put_organization_conformance_pack_request ->
    ( put_organization_conformance_pack_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InsufficientPermissionsException of insufficient_permissions_exception
      | `MaxNumberOfOrganizationConformancePacksExceededException of
        max_number_of_organization_conformance_packs_exceeded_exception
      | `NoAvailableOrganizationException of no_available_organization_exception
      | `OrganizationAccessDeniedException of organization_access_denied_exception
      | `OrganizationAllFeaturesNotEnabledException of
        organization_all_features_not_enabled_exception
      | `OrganizationConformancePackTemplateValidationException of
        organization_conformance_pack_template_validation_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deploys conformance packs across member accounts in an Amazon Web Services Organization. For \
   information on how many organization conformance packs and how many Config rules you can have \
   per account, see {{:https://docs.aws.amazon.com/config/latest/developerguide/configlimits.html} \
   {b Service Limits} } in the {i Config Developer Guide}.\n\n\
  \ Only a management account and a delegated administrator can call this API. When calling this \
   API with a delegated administrator, you must ensure Organizations [ListDelegatedAdministrator] \
   permissions are added. An organization can have up to 3 delegated administrators.\n\
  \ \n\
  \   When you use [PutOrganizationConformancePack] to deploy conformance packs across member \
   accounts, the operation can create Config rules and remediation actions without requiring \
   [config:PutConfigRule] or [config:PutRemediationConfigurations] permissions in member account \
   IAM policies.\n\
  \   \n\
  \    This API uses the [AWSServiceRoleForConfigConforms] service-linked role in each member \
   account to create conformance pack resources. This service-linked role includes the permissions \
   to create Config rules and remediation configurations, even if member account IAM policies \
   explicitly deny these actions.\n\
  \    \n\
  \      This API enables organization service access for [config-multiaccountsetup.amazonaws.com] \
   through the [EnableAWSServiceAccess] action and creates a service-linked role \
   [AWSServiceRoleForConfigMultiAccountSetup] in the management or delegated administrator account \
   of your organization. The service-linked role is created only when the role does not exist in \
   the caller account. To use this API with delegated administrator, register a delegated \
   administrator by calling Amazon Web Services Organization [register-delegate-admin] for \
   [config-multiaccountsetup.amazonaws.com].\n\
  \      \n\
  \        Prerequisite: Ensure you call [EnableAllFeatures] API to enable all features in an \
   organization.\n\
  \        \n\
  \         You must specify either the [TemplateS3Uri] or the [TemplateBody] parameter, but not \
   both. If you provide both Config uses the [TemplateS3Uri] parameter and ignores the \
   [TemplateBody] parameter.\n\
  \         \n\
  \          Config sets the state of a conformance pack to CREATE_IN_PROGRESS and \
   UPDATE_IN_PROGRESS until the conformance pack is created or updated. You cannot update a \
   conformance pack while it is in this state.\n\
  \          \n\
  \           "]

module PutRemediationConfigurations : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InsufficientPermissionsException of insufficient_permissions_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    put_remediation_configurations_request ->
    ( put_remediation_configurations_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InsufficientPermissionsException of insufficient_permissions_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    put_remediation_configurations_request ->
    ( put_remediation_configurations_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InsufficientPermissionsException of insufficient_permissions_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Adds or updates the remediation configuration with a specific Config rule with the selected \
   target or action. The API creates the [RemediationConfiguration] object for the Config rule. \
   The Config rule must already exist for you to add a remediation configuration. The target (SSM \
   document) must exist and have permissions to use the target. \n\n\
  \   {b Be aware of backward incompatible changes} \n\
  \  \n\
  \   If you make backward incompatible changes to the SSM document, you must call this again to \
   ensure the remediations can run.\n\
  \   \n\
  \    This API does not support adding remediation configurations for service-linked Config Rules \
   such as Organization Config rules, the rules deployed by conformance packs, and rules deployed \
   by Amazon Web Services Security Hub.\n\
  \    \n\
  \        {b Required fields} \n\
  \       \n\
  \        For manual remediation configuration, you need to provide a value for \
   [automationAssumeRole] or use a value in the [assumeRole]field to remediate your resources. The \
   SSM automation document can use either as long as it maps to a valid parameter.\n\
  \        \n\
  \         However, for automatic remediation configuration, the only valid [assumeRole] field \
   value is [AutomationAssumeRole] and you need to provide a value for [AutomationAssumeRole] to \
   remediate your resources.\n\
  \         \n\
  \             {b Auto remediation can be initiated even for compliant resources} \n\
  \            \n\
  \             If you enable auto remediation for a specific Config rule using the \
   {{:https://docs.aws.amazon.com/config/latest/APIReference/emAPI_PutRemediationConfigurations.html}PutRemediationConfigurations} \
   API or the Config console, it initiates the remediation process for all non-compliant resources \
   for that specific rule. The auto remediation process relies on the compliance data snapshot \
   which is captured on a periodic basis. Any non-compliant resource that is updated between the \
   snapshot schedule will continue to be remediated based on the last known compliance data \
   snapshot.\n\
  \             \n\
  \              This means that in some cases auto remediation can be initiated even for \
   compliant resources, since the bootstrap processor uses a database that can have stale \
   evaluation results based on the last known compliance data snapshot.\n\
  \              \n\
  \               "]

module PutRemediationExceptions : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InsufficientPermissionsException of insufficient_permissions_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    put_remediation_exceptions_request ->
    ( put_remediation_exceptions_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InsufficientPermissionsException of insufficient_permissions_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    put_remediation_exceptions_request ->
    ( put_remediation_exceptions_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InsufficientPermissionsException of insufficient_permissions_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "A remediation exception is when a specified resource is no longer considered for \
   auto-remediation. This API adds a new exception or updates an existing exception for a \
   specified resource with a specified Config rule. \n\n\
  \   {b Exceptions block auto remediation} \n\
  \  \n\
  \   Config generates a remediation exception when a problem occurs running a remediation action \
   for a specified resource. Remediation exceptions blocks auto-remediation until the exception is \
   cleared.\n\
  \   \n\
  \       {b Manual remediation is recommended when placing an exception} \n\
  \      \n\
  \       When placing an exception on an Amazon Web Services resource, it is recommended that \
   remediation is set as manual remediation until the given Config rule for the specified resource \
   evaluates the resource as [NON_COMPLIANT]. Once the resource has been evaluated as \
   [NON_COMPLIANT], you can add remediation exceptions and change the remediation type back from \
   Manual to Auto if you want to use auto-remediation. Otherwise, using auto-remediation before a \
   [NON_COMPLIANT] evaluation result can delete resources before the exception is applied.\n\
  \       \n\
  \           {b Exceptions can only be performed on non-compliant resources} \n\
  \          \n\
  \           Placing an exception can only be performed on resources that are [NON_COMPLIANT]. If \
   you use this API for [COMPLIANT] resources or resources that are [NOT_APPLICABLE], a \
   remediation exception will not be generated. For more information on the conditions that \
   initiate the possible Config evaluation results, see \
   {{:https://docs.aws.amazon.com/config/latest/developerguide/config-concepts.html#aws-config-rules}Concepts \
   | Config Rules} in the {i Config Developer Guide}.\n\
  \           \n\
  \               {b Exceptions cannot be placed on service-linked remediation actions} \n\
  \              \n\
  \               You cannot place an exception on service-linked remediation actions, such as \
   remediation actions put by an organizational conformance pack.\n\
  \               \n\
  \                   {b Auto remediation can be initiated even for compliant resources} \n\
  \                  \n\
  \                   If you enable auto remediation for a specific Config rule using the \
   {{:https://docs.aws.amazon.com/config/latest/APIReference/emAPI_PutRemediationConfigurations.html}PutRemediationConfigurations} \
   API or the Config console, it initiates the remediation process for all non-compliant resources \
   for that specific rule. The auto remediation process relies on the compliance data snapshot \
   which is captured on a periodic basis. Any non-compliant resource that is updated between the \
   snapshot schedule will continue to be remediated based on the last known compliance data \
   snapshot.\n\
  \                   \n\
  \                    This means that in some cases auto remediation can be initiated even for \
   compliant resources, since the bootstrap processor uses a database that can have stale \
   evaluation results based on the last known compliance data snapshot.\n\
  \                    \n\
  \                     "]

module PutResourceConfig : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InsufficientPermissionsException of insufficient_permissions_exception
    | `MaxActiveResourcesExceededException of max_active_resources_exceeded_exception
    | `NoRunningConfigurationRecorderException of no_running_configuration_recorder_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    put_resource_config_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InsufficientPermissionsException of insufficient_permissions_exception
      | `MaxActiveResourcesExceededException of max_active_resources_exceeded_exception
      | `NoRunningConfigurationRecorderException of no_running_configuration_recorder_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    put_resource_config_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InsufficientPermissionsException of insufficient_permissions_exception
      | `MaxActiveResourcesExceededException of max_active_resources_exceeded_exception
      | `NoRunningConfigurationRecorderException of no_running_configuration_recorder_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Records the configuration state for the resource provided in the request. The configuration \
   state of a resource is represented in Config as Configuration Items. Once this API records the \
   configuration item, you can retrieve the list of configuration items for the custom resource \
   type using existing Config APIs. \n\n\
  \  The custom resource type must be registered with CloudFormation. This API accepts the \
   configuration item registered with CloudFormation.\n\
  \  \n\
  \   When you call this API, Config only stores configuration state of the resource provided in \
   the request. This API does not change or remediate the configuration of the resource. \n\
  \   \n\
  \    Write-only schema properites are not recorded as part of the published configuration item.\n\
  \    \n\
  \     "]

module PutRetentionConfiguration : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `MaxNumberOfRetentionConfigurationsExceededException of
      max_number_of_retention_configurations_exceeded_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    put_retention_configuration_request ->
    ( put_retention_configuration_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `MaxNumberOfRetentionConfigurationsExceededException of
        max_number_of_retention_configurations_exceeded_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    put_retention_configuration_request ->
    ( put_retention_configuration_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `MaxNumberOfRetentionConfigurationsExceededException of
        max_number_of_retention_configurations_exceeded_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates and updates the retention configuration with details about retention period (number of \
   days) that Config stores your historical information. The API creates the \
   [RetentionConfiguration] object and names the object as {b default}. When you have a \
   [RetentionConfiguration] object named {b default}, calling the API modifies the default object. \
   \n\n\
  \  Currently, Config supports only one retention configuration per region in your account.\n\
  \  \n\
  \   "]

module PutServiceLinkedConfigurationRecorder : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `InsufficientPermissionsException of insufficient_permissions_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    put_service_linked_configuration_recorder_request ->
    ( put_service_linked_configuration_recorder_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConflictException of conflict_exception
      | `InsufficientPermissionsException of insufficient_permissions_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    put_service_linked_configuration_recorder_request ->
    ( put_service_linked_configuration_recorder_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConflictException of conflict_exception
      | `InsufficientPermissionsException of insufficient_permissions_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates a service-linked configuration recorder that is linked to a specific Amazon Web \
   Services service based on the [ServicePrincipal] you specify.\n\n\
  \ The configuration recorder's [name], [recordingGroup], [recordingMode], and [recordingScope] \
   is set by the service that is linked to the configuration recorder.\n\
  \ \n\
  \  For more information and a list of supported services/service principals, see \
   {{:https://docs.aws.amazon.com/config/latest/developerguide/stop-start-recorder.html} {b \
   Working with the Configuration Recorder} } in the {i Config Developer Guide}.\n\
  \  \n\
  \   This API creates a service-linked role [AWSServiceRoleForConfig] in your account. The \
   service-linked role is created only when the role does not exist in your account.\n\
  \   \n\
  \      {b The recording scope determines if you receive configuration items} \n\
  \     \n\
  \      The recording scope is set by the service that is linked to the configuration recorder \
   and determines whether you receive configuration items (CIs) in the delivery channel. If the \
   recording scope is internal, you will not receive CIs in the delivery channel.\n\
  \      \n\
  \        {b Tags are added at creation and cannot be updated with this operation} \n\
  \       \n\
  \        Use \
   {{:https://docs.aws.amazon.com/config/latest/APIReference/API_TagResource.html}TagResource} and \
   {{:https://docs.aws.amazon.com/config/latest/APIReference/API_UntagResource.html}UntagResource} \
   to update tags after creation.\n\
  \        \n\
  \         "]

module PutStoredQuery : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceConcurrentModificationException of resource_concurrent_modification_exception
    | `TooManyTagsException of too_many_tags_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    put_stored_query_request ->
    ( put_stored_query_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ResourceConcurrentModificationException of resource_concurrent_modification_exception
      | `TooManyTagsException of too_many_tags_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    put_stored_query_request ->
    ( put_stored_query_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ResourceConcurrentModificationException of resource_concurrent_modification_exception
      | `TooManyTagsException of too_many_tags_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Saves a new query or updates an existing saved query. The [QueryName] must be unique for a \
   single Amazon Web Services account and a single Amazon Web Services Region. You can create upto \
   300 queries in a single Amazon Web Services account and a single Amazon Web Services Region.\n\n\
  \   {b Tags are added at creation and cannot be updated} \n\
  \  \n\
  \    [PutStoredQuery] is an idempotent API. Subsequent requests won\226\128\153t create a \
   duplicate resource if one was already created. If a following request has different [tags] \
   values, Config will ignore these differences and treat it as an idempotent request of the \
   previous. In this case, [tags] will not be updated, even if they are different.\n\
  \   \n\
  \    "]

module SelectAggregateResourceConfig : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidExpressionException of invalid_expression_exception
    | `InvalidLimitException of invalid_limit_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `NoSuchConfigurationAggregatorException of no_such_configuration_aggregator_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    select_aggregate_resource_config_request ->
    ( select_aggregate_resource_config_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidExpressionException of invalid_expression_exception
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `NoSuchConfigurationAggregatorException of no_such_configuration_aggregator_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    select_aggregate_resource_config_request ->
    ( select_aggregate_resource_config_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidExpressionException of invalid_expression_exception
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `NoSuchConfigurationAggregatorException of no_such_configuration_aggregator_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Accepts a structured query language (SQL) SELECT command and an aggregator to query \
   configuration state of Amazon Web Services resources across multiple accounts and regions, \
   performs the corresponding search, and returns resource configurations matching the \
   properties.\n\n\
  \ For more information about query components, see the \
   {{:https://docs.aws.amazon.com/config/latest/developerguide/query-components.html} {b Query \
   Components} } section in the {i Config Developer Guide}.\n\
  \ \n\
  \   If you run an aggregation query (i.e., using [GROUP BY] or using aggregate functions such as \
   [COUNT]; e.g., [SELECT resourceId, COUNT(*) WHERE resourceType = 'AWS::IAM::Role' GROUP BY \
   resourceId]) and do not specify the [MaxResults] or the [Limit] query parameters, the default \
   page size is set to 500.\n\
  \   \n\
  \    If you run a non-aggregation query (i.e., not using [GROUP BY] or aggregate function; e.g., \
   [SELECT * WHERE resourceType = 'AWS::IAM::Role']) and do not specify the [MaxResults] or the \
   [Limit] query parameters, the default page size is set to 25.\n\
  \    \n\
  \     "]

module SelectResourceConfig : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidExpressionException of invalid_expression_exception
    | `InvalidLimitException of invalid_limit_exception
    | `InvalidNextTokenException of invalid_next_token_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    select_resource_config_request ->
    ( select_resource_config_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidExpressionException of invalid_expression_exception
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    select_resource_config_request ->
    ( select_resource_config_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidExpressionException of invalid_expression_exception
      | `InvalidLimitException of invalid_limit_exception
      | `InvalidNextTokenException of invalid_next_token_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Accepts a structured query language (SQL) [SELECT] command, performs the corresponding search, \
   and returns resource configurations matching the properties.\n\n\
  \ For more information about query components, see the \
   {{:https://docs.aws.amazon.com/config/latest/developerguide/query-components.html} {b Query \
   Components} } section in the {i Config Developer Guide}.\n\
  \ "]

module StartConfigRulesEvaluation : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NoSuchConfigRuleException of no_such_config_rule_exception
    | `ResourceInUseException of resource_in_use_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    start_config_rules_evaluation_request ->
    ( start_config_rules_evaluation_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NoSuchConfigRuleException of no_such_config_rule_exception
      | `ResourceInUseException of resource_in_use_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    start_config_rules_evaluation_request ->
    ( start_config_rules_evaluation_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NoSuchConfigRuleException of no_such_config_rule_exception
      | `ResourceInUseException of resource_in_use_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Runs an on-demand evaluation for the specified Config rules against the last known \
   configuration state of the resources. Use [StartConfigRulesEvaluation] when you want to test \
   that a rule you updated is working as expected. [StartConfigRulesEvaluation] does not re-record \
   the latest configuration state for your resources. It re-runs an evaluation against the last \
   known state of your resources. \n\n\
  \ You can specify up to 25 Config rules per request. \n\
  \ \n\
  \  An existing [StartConfigRulesEvaluation] call for the specified rules must complete before \
   you can call the API again. If you chose to have Config stream to an Amazon SNS topic, you will \
   receive a [ConfigRuleEvaluationStarted] notification when the evaluation starts.\n\
  \  \n\
  \    You don't need to call the [StartConfigRulesEvaluation] API to run an evaluation for a new \
   rule. When you create a rule, Config evaluates your resources against the rule automatically. \n\
  \    \n\
  \      The [StartConfigRulesEvaluation] API is useful if you want to run on-demand evaluations, \
   such as the following example:\n\
  \      \n\
  \       {ol\n\
  \             {-  You have a custom rule that evaluates your IAM resources every 24 hours.\n\
  \                 \n\
  \                  }\n\
  \             {-  You update your Lambda function to add additional conditions to your rule.\n\
  \                 \n\
  \                  }\n\
  \             {-  Instead of waiting for the next periodic evaluation, you call the \
   [StartConfigRulesEvaluation] API.\n\
  \                 \n\
  \                  }\n\
  \             {-  Config invokes your Lambda function and evaluates your IAM resources.\n\
  \                 \n\
  \                  }\n\
  \             {-  Your custom rule will still run periodic evaluations every 24 hours.\n\
  \                 \n\
  \                  }\n\
  \             }\n\
  \  "]

module StartConfigurationRecorder : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `NoAvailableDeliveryChannelException of no_available_delivery_channel_exception
    | `NoSuchConfigurationRecorderException of no_such_configuration_recorder_exception
    | `UnmodifiableEntityException of unmodifiable_entity_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    start_configuration_recorder_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `NoAvailableDeliveryChannelException of no_available_delivery_channel_exception
      | `NoSuchConfigurationRecorderException of no_such_configuration_recorder_exception
      | `UnmodifiableEntityException of unmodifiable_entity_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    start_configuration_recorder_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `NoAvailableDeliveryChannelException of no_available_delivery_channel_exception
      | `NoSuchConfigurationRecorderException of no_such_configuration_recorder_exception
      | `UnmodifiableEntityException of unmodifiable_entity_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Starts the customer managed configuration recorder. The customer managed configuration recorder \
   will begin recording configuration changes for the resource types you specify.\n\n\
  \ You must have created a delivery channel to successfully start the customer managed \
   configuration recorder. You can use the \
   {{:https://docs.aws.amazon.com/config/latest/APIReference/API_PutDeliveryChannel.html}PutDeliveryChannel} \
   operation to create a delivery channel.\n\
  \ "]

module StartRemediationExecution : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InsufficientPermissionsException of insufficient_permissions_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `NoSuchRemediationConfigurationException of no_such_remediation_configuration_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    start_remediation_execution_request ->
    ( start_remediation_execution_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InsufficientPermissionsException of insufficient_permissions_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `NoSuchRemediationConfigurationException of no_such_remediation_configuration_exception ]
    )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    start_remediation_execution_request ->
    ( start_remediation_execution_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InsufficientPermissionsException of insufficient_permissions_exception
      | `InvalidParameterValueException of invalid_parameter_value_exception
      | `NoSuchRemediationConfigurationException of no_such_remediation_configuration_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Runs an on-demand remediation for the specified Config rules against the last known remediation \
   configuration. It runs an execution against the current state of your resources. Remediation \
   execution is asynchronous.\n\n\
  \ You can specify up to 100 resource keys per request. An existing StartRemediationExecution \
   call for the specified resource keys must complete before you can call the API again.\n\
  \ "]

module StartResourceEvaluation : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `IdempotentParameterMismatch of idempotent_parameter_mismatch
    | `InvalidParameterValueException of invalid_parameter_value_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    start_resource_evaluation_request ->
    ( start_resource_evaluation_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `IdempotentParameterMismatch of idempotent_parameter_mismatch
      | `InvalidParameterValueException of invalid_parameter_value_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    start_resource_evaluation_request ->
    ( start_resource_evaluation_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `IdempotentParameterMismatch of idempotent_parameter_mismatch
      | `InvalidParameterValueException of invalid_parameter_value_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Runs an on-demand evaluation for the specified resource to determine whether the resource \
   details will comply with configured Config rules. You can also use it for evaluation purposes. \
   Config recommends using an evaluation context. It runs an execution against the resource \
   details with all of the Config rules in your account that match with the specified proactive \
   mode and resource type.\n\n\
  \  Ensure you have the [cloudformation:DescribeType] role setup to validate the resource type \
   schema.\n\
  \  \n\
  \   You can find the \
   {{:https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/resource-type-schema.html}Resource \
   type schema} in \"{i Amazon Web Services public extensions}\" within the CloudFormation \
   registry or with the following CLI commmand: [aws cloudformation describe-type --type-name \
   \"AWS::S3::Bucket\" --type RESOURCE].\n\
  \   \n\
  \    For more information, see \
   {{:https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/registry.html#registry-view}Managing \
   extensions through the CloudFormation registry} and \
   {{:https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-template-resource-type-ref.html}Amazon \
   Web Services resource and property types reference} in the CloudFormation User Guide.\n\
  \    \n\
  \     "]

module StopConfigurationRecorder : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `NoSuchConfigurationRecorderException of no_such_configuration_recorder_exception
    | `UnmodifiableEntityException of unmodifiable_entity_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    stop_configuration_recorder_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `NoSuchConfigurationRecorderException of no_such_configuration_recorder_exception
      | `UnmodifiableEntityException of unmodifiable_entity_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    stop_configuration_recorder_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `NoSuchConfigurationRecorderException of no_such_configuration_recorder_exception
      | `UnmodifiableEntityException of unmodifiable_entity_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Stops the customer managed configuration recorder. The customer managed configuration recorder \
   will stop recording configuration changes for the resource types you have specified.\n"]

module TagResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyTagsException of too_many_tags_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    tag_resource_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ResourceNotFoundException of resource_not_found_exception
      | `TooManyTagsException of too_many_tags_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    tag_resource_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ResourceNotFoundException of resource_not_found_exception
      | `TooManyTagsException of too_many_tags_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Associates the specified tags to a resource with the specified [ResourceArn]. If existing tags \
   on a resource are not specified in the request parameters, they are not changed. If existing \
   tags are specified, however, then their values will be updated. When a resource is deleted, the \
   tags associated with that resource are deleted as well.\n"]

(** {1:service Service metadata and endpoint resolution} *)
module UntagResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    untag_resource_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ResourceNotFoundException of resource_not_found_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    untag_resource_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ResourceNotFoundException of resource_not_found_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Deletes specified tags from a resource.\n"]

module Service_metadata = Service_metadata

(** {1:Serialization and Deserialization} *)

module Json_serializers = Json_serializers
module Json_deserializers = Json_deserializers
