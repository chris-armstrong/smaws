(** DynamoDB client library built on EIO. *)

open Types

(** {1:types Types} *)

module Types = Types

(** {1:builders Builders} *)

val make_put_request : item:put_item_input_attribute_map -> unit -> put_request
val make_delete_request : key:key -> unit -> delete_request

val make_write_request :
  ?delete_request:delete_request -> ?put_request:put_request -> unit -> write_request

val make_warm_throughput :
  ?write_units_per_second:long_object ->
  ?read_units_per_second:long_object ->
  unit ->
  warm_throughput

val make_time_to_live_specification :
  attribute_name:time_to_live_attribute_name ->
  enabled:time_to_live_enabled ->
  unit ->
  time_to_live_specification

val make_update_time_to_live_output :
  ?time_to_live_specification:time_to_live_specification -> unit -> update_time_to_live_output

val make_update_time_to_live_input :
  time_to_live_specification:time_to_live_specification ->
  table_name:table_arn ->
  unit ->
  update_time_to_live_input

val make_auto_scaling_target_tracking_scaling_policy_configuration_description :
  ?scale_out_cooldown:integer_object ->
  ?scale_in_cooldown:integer_object ->
  ?disable_scale_in:boolean_object ->
  target_value:double_object ->
  unit ->
  auto_scaling_target_tracking_scaling_policy_configuration_description

val make_auto_scaling_policy_description :
  ?target_tracking_scaling_policy_configuration:
    auto_scaling_target_tracking_scaling_policy_configuration_description ->
  ?policy_name:auto_scaling_policy_name ->
  unit ->
  auto_scaling_policy_description

val make_auto_scaling_settings_description :
  ?scaling_policies:auto_scaling_policy_description_list ->
  ?auto_scaling_role_arn:string_ ->
  ?auto_scaling_disabled:boolean_object ->
  ?maximum_units:positive_long_object ->
  ?minimum_units:positive_long_object ->
  unit ->
  auto_scaling_settings_description

val make_replica_global_secondary_index_auto_scaling_description :
  ?provisioned_write_capacity_auto_scaling_settings:auto_scaling_settings_description ->
  ?provisioned_read_capacity_auto_scaling_settings:auto_scaling_settings_description ->
  ?index_status:index_status ->
  ?index_name:index_name ->
  unit ->
  replica_global_secondary_index_auto_scaling_description

val make_replica_auto_scaling_description :
  ?replica_status:replica_status ->
  ?replica_provisioned_write_capacity_auto_scaling_settings:auto_scaling_settings_description ->
  ?replica_provisioned_read_capacity_auto_scaling_settings:auto_scaling_settings_description ->
  ?global_secondary_indexes:replica_global_secondary_index_auto_scaling_description_list ->
  ?region_name:region_name ->
  unit ->
  replica_auto_scaling_description

val make_table_auto_scaling_description :
  ?replicas:replica_auto_scaling_description_list ->
  ?table_status:table_status ->
  ?table_name:table_name ->
  unit ->
  table_auto_scaling_description

val make_update_table_replica_auto_scaling_output :
  ?table_auto_scaling_description:table_auto_scaling_description ->
  unit ->
  update_table_replica_auto_scaling_output

val make_auto_scaling_target_tracking_scaling_policy_configuration_update :
  ?scale_out_cooldown:integer_object ->
  ?scale_in_cooldown:integer_object ->
  ?disable_scale_in:boolean_object ->
  target_value:double_object ->
  unit ->
  auto_scaling_target_tracking_scaling_policy_configuration_update

val make_auto_scaling_policy_update :
  ?policy_name:auto_scaling_policy_name ->
  target_tracking_scaling_policy_configuration:
    auto_scaling_target_tracking_scaling_policy_configuration_update ->
  unit ->
  auto_scaling_policy_update

val make_auto_scaling_settings_update :
  ?scaling_policy_update:auto_scaling_policy_update ->
  ?auto_scaling_role_arn:auto_scaling_role_arn ->
  ?auto_scaling_disabled:boolean_object ->
  ?maximum_units:positive_long_object ->
  ?minimum_units:positive_long_object ->
  unit ->
  auto_scaling_settings_update

val make_global_secondary_index_auto_scaling_update :
  ?provisioned_write_capacity_auto_scaling_update:auto_scaling_settings_update ->
  ?index_name:index_name ->
  unit ->
  global_secondary_index_auto_scaling_update

val make_replica_global_secondary_index_auto_scaling_update :
  ?provisioned_read_capacity_auto_scaling_update:auto_scaling_settings_update ->
  ?index_name:index_name ->
  unit ->
  replica_global_secondary_index_auto_scaling_update

val make_replica_auto_scaling_update :
  ?replica_provisioned_read_capacity_auto_scaling_update:auto_scaling_settings_update ->
  ?replica_global_secondary_index_updates:replica_global_secondary_index_auto_scaling_update_list ->
  region_name:region_name ->
  unit ->
  replica_auto_scaling_update

val make_update_table_replica_auto_scaling_input :
  ?replica_updates:replica_auto_scaling_update_list ->
  ?provisioned_write_capacity_auto_scaling_update:auto_scaling_settings_update ->
  ?global_secondary_index_updates:global_secondary_index_auto_scaling_update_list ->
  table_name:table_arn ->
  unit ->
  update_table_replica_auto_scaling_input

val make_attribute_definition :
  attribute_type:scalar_attribute_type ->
  attribute_name:key_schema_attribute_name ->
  unit ->
  attribute_definition

val make_key_schema_element :
  key_type:key_type -> attribute_name:key_schema_attribute_name -> unit -> key_schema_element

val make_provisioned_throughput_description :
  ?write_capacity_units:non_negative_long_object ->
  ?read_capacity_units:non_negative_long_object ->
  ?number_of_decreases_today:positive_long_object ->
  ?last_decrease_date_time:date ->
  ?last_increase_date_time:date ->
  unit ->
  provisioned_throughput_description

val make_billing_mode_summary :
  ?last_update_to_pay_per_request_date_time:date ->
  ?billing_mode:billing_mode ->
  unit ->
  billing_mode_summary

val make_projection :
  ?non_key_attributes:non_key_attribute_name_list ->
  ?projection_type:projection_type ->
  unit ->
  projection

val make_local_secondary_index_description :
  ?index_arn:string_ ->
  ?item_count:long_object ->
  ?index_size_bytes:long_object ->
  ?projection:projection ->
  ?key_schema:key_schema ->
  ?index_name:index_name ->
  unit ->
  local_secondary_index_description

val make_on_demand_throughput :
  ?max_write_request_units:long_object ->
  ?max_read_request_units:long_object ->
  unit ->
  on_demand_throughput

val make_global_secondary_index_warm_throughput_description :
  ?status:index_status ->
  ?write_units_per_second:positive_long_object ->
  ?read_units_per_second:positive_long_object ->
  unit ->
  global_secondary_index_warm_throughput_description

val make_global_secondary_index_description :
  ?warm_throughput:global_secondary_index_warm_throughput_description ->
  ?on_demand_throughput:on_demand_throughput ->
  ?index_arn:string_ ->
  ?item_count:long_object ->
  ?index_size_bytes:long_object ->
  ?provisioned_throughput:provisioned_throughput_description ->
  ?backfilling:backfilling ->
  ?index_status:index_status ->
  ?projection:projection ->
  ?key_schema:key_schema ->
  ?index_name:index_name ->
  unit ->
  global_secondary_index_description

val make_stream_specification :
  ?stream_view_type:stream_view_type ->
  stream_enabled:stream_enabled ->
  unit ->
  stream_specification

val make_provisioned_throughput_override :
  ?read_capacity_units:positive_long_object -> unit -> provisioned_throughput_override

val make_on_demand_throughput_override :
  ?max_read_request_units:long_object -> unit -> on_demand_throughput_override

val make_table_warm_throughput_description :
  ?status:table_status ->
  ?write_units_per_second:positive_long_object ->
  ?read_units_per_second:positive_long_object ->
  unit ->
  table_warm_throughput_description

val make_replica_global_secondary_index_description :
  ?warm_throughput:global_secondary_index_warm_throughput_description ->
  ?on_demand_throughput_override:on_demand_throughput_override ->
  ?provisioned_throughput_override:provisioned_throughput_override ->
  ?index_name:index_name ->
  unit ->
  replica_global_secondary_index_description

val make_table_class_summary :
  ?last_update_date_time:date -> ?table_class:table_class -> unit -> table_class_summary

val make_replica_description :
  ?global_table_settings_replication_mode:global_table_settings_replication_mode ->
  ?replica_table_class_summary:table_class_summary ->
  ?replica_inaccessible_date_time:date ->
  ?global_secondary_indexes:replica_global_secondary_index_description_list ->
  ?warm_throughput:table_warm_throughput_description ->
  ?on_demand_throughput_override:on_demand_throughput_override ->
  ?provisioned_throughput_override:provisioned_throughput_override ->
  ?kms_master_key_id:kms_master_key_id ->
  ?replica_status_percent_progress:replica_status_percent_progress ->
  ?replica_status_description:replica_status_description ->
  ?replica_arn:string_ ->
  ?replica_status:replica_status ->
  ?region_name:region_name ->
  unit ->
  replica_description

val make_global_table_witness_description :
  ?witness_status:witness_status ->
  ?region_name:region_name ->
  unit ->
  global_table_witness_description

val make_restore_summary :
  ?source_table_arn:table_arn ->
  ?source_backup_arn:backup_arn ->
  restore_in_progress:restore_in_progress ->
  restore_date_time:date ->
  unit ->
  restore_summary

val make_sse_description :
  ?inaccessible_encryption_date_time:date ->
  ?kms_master_key_arn:kms_master_key_arn ->
  ?sse_type:sse_type ->
  ?status:sse_status ->
  unit ->
  sse_description

val make_archival_summary :
  ?archival_backup_arn:backup_arn ->
  ?archival_reason:archival_reason ->
  ?archival_date_time:date ->
  unit ->
  archival_summary

val make_table_description :
  ?multi_region_consistency:multi_region_consistency ->
  ?warm_throughput:table_warm_throughput_description ->
  ?on_demand_throughput:on_demand_throughput ->
  ?deletion_protection_enabled:deletion_protection_enabled ->
  ?table_class_summary:table_class_summary ->
  ?archival_summary:archival_summary ->
  ?sse_description:sse_description ->
  ?restore_summary:restore_summary ->
  ?global_table_settings_replication_mode:global_table_settings_replication_mode ->
  ?global_table_witnesses:global_table_witness_description_list ->
  ?replicas:replica_description_list ->
  ?global_table_version:string_ ->
  ?latest_stream_arn:stream_arn ->
  ?latest_stream_label:string_ ->
  ?stream_specification:stream_specification ->
  ?global_secondary_indexes:global_secondary_index_description_list ->
  ?local_secondary_indexes:local_secondary_index_description_list ->
  ?billing_mode_summary:billing_mode_summary ->
  ?table_id:table_id ->
  ?table_arn:string_ ->
  ?item_count:long_object ->
  ?table_size_bytes:long_object ->
  ?provisioned_throughput:provisioned_throughput_description ->
  ?creation_date_time:date ->
  ?table_status:table_status ->
  ?key_schema:key_schema ->
  ?table_name:table_name ->
  ?attribute_definitions:attribute_definitions ->
  unit ->
  table_description

val make_update_table_output : ?table_description:table_description -> unit -> update_table_output

val make_provisioned_throughput :
  write_capacity_units:positive_long_object ->
  read_capacity_units:positive_long_object ->
  unit ->
  provisioned_throughput

val make_update_global_secondary_index_action :
  ?warm_throughput:warm_throughput ->
  ?on_demand_throughput:on_demand_throughput ->
  ?provisioned_throughput:provisioned_throughput ->
  index_name:index_name ->
  unit ->
  update_global_secondary_index_action

val make_create_global_secondary_index_action :
  ?warm_throughput:warm_throughput ->
  ?on_demand_throughput:on_demand_throughput ->
  ?provisioned_throughput:provisioned_throughput ->
  projection:projection ->
  key_schema:key_schema ->
  index_name:index_name ->
  unit ->
  create_global_secondary_index_action

val make_delete_global_secondary_index_action :
  index_name:index_name -> unit -> delete_global_secondary_index_action

val make_global_secondary_index_update :
  ?delete:delete_global_secondary_index_action ->
  ?create:create_global_secondary_index_action ->
  ?update:update_global_secondary_index_action ->
  unit ->
  global_secondary_index_update

val make_sse_specification :
  ?kms_master_key_id:kms_master_key_id ->
  ?sse_type:sse_type ->
  ?enabled:sse_enabled ->
  unit ->
  sse_specification

val make_replica_global_secondary_index :
  ?on_demand_throughput_override:on_demand_throughput_override ->
  ?provisioned_throughput_override:provisioned_throughput_override ->
  index_name:index_name ->
  unit ->
  replica_global_secondary_index

val make_create_replication_group_member_action :
  ?table_class_override:table_class ->
  ?global_secondary_indexes:replica_global_secondary_index_list ->
  ?on_demand_throughput_override:on_demand_throughput_override ->
  ?provisioned_throughput_override:provisioned_throughput_override ->
  ?kms_master_key_id:kms_master_key_id ->
  region_name:region_name ->
  unit ->
  create_replication_group_member_action

val make_update_replication_group_member_action :
  ?table_class_override:table_class ->
  ?global_secondary_indexes:replica_global_secondary_index_list ->
  ?on_demand_throughput_override:on_demand_throughput_override ->
  ?provisioned_throughput_override:provisioned_throughput_override ->
  ?kms_master_key_id:kms_master_key_id ->
  region_name:region_name ->
  unit ->
  update_replication_group_member_action

val make_delete_replication_group_member_action :
  region_name:region_name -> unit -> delete_replication_group_member_action

val make_replication_group_update :
  ?delete:delete_replication_group_member_action ->
  ?update:update_replication_group_member_action ->
  ?create:create_replication_group_member_action ->
  unit ->
  replication_group_update

val make_create_global_table_witness_group_member_action :
  region_name:region_name -> unit -> create_global_table_witness_group_member_action

val make_delete_global_table_witness_group_member_action :
  region_name:region_name -> unit -> delete_global_table_witness_group_member_action

val make_global_table_witness_group_update :
  ?delete:delete_global_table_witness_group_member_action ->
  ?create:create_global_table_witness_group_member_action ->
  unit ->
  global_table_witness_group_update

val make_update_table_input :
  ?global_table_settings_replication_mode:global_table_settings_replication_mode ->
  ?warm_throughput:warm_throughput ->
  ?on_demand_throughput:on_demand_throughput ->
  ?global_table_witness_updates:global_table_witness_group_update_list ->
  ?multi_region_consistency:multi_region_consistency ->
  ?deletion_protection_enabled:deletion_protection_enabled ->
  ?table_class:table_class ->
  ?replica_updates:replication_group_update_list ->
  ?sse_specification:sse_specification ->
  ?stream_specification:stream_specification ->
  ?global_secondary_index_updates:global_secondary_index_update_list ->
  ?provisioned_throughput:provisioned_throughput ->
  ?billing_mode:billing_mode ->
  ?attribute_definitions:attribute_definitions ->
  table_name:table_arn ->
  unit ->
  update_table_input

val make_update_kinesis_streaming_configuration :
  ?approximate_creation_date_time_precision:approximate_creation_date_time_precision ->
  unit ->
  update_kinesis_streaming_configuration

val make_update_kinesis_streaming_destination_output :
  ?update_kinesis_streaming_configuration:update_kinesis_streaming_configuration ->
  ?destination_status:destination_status ->
  ?stream_arn:stream_arn ->
  ?table_name:table_name ->
  unit ->
  update_kinesis_streaming_destination_output

val make_update_kinesis_streaming_destination_input :
  ?update_kinesis_streaming_configuration:update_kinesis_streaming_configuration ->
  stream_arn:stream_arn ->
  table_name:table_arn ->
  unit ->
  update_kinesis_streaming_destination_input

val make_capacity :
  ?capacity_units:consumed_capacity_units ->
  ?write_capacity_units:consumed_capacity_units ->
  ?read_capacity_units:consumed_capacity_units ->
  unit ->
  capacity

val make_consumed_capacity :
  ?global_secondary_indexes:secondary_indexes_capacity_map ->
  ?local_secondary_indexes:secondary_indexes_capacity_map ->
  ?table:capacity ->
  ?write_capacity_units:consumed_capacity_units ->
  ?read_capacity_units:consumed_capacity_units ->
  ?capacity_units:consumed_capacity_units ->
  ?table_name:table_arn ->
  unit ->
  consumed_capacity

val make_item_collection_metrics :
  ?size_estimate_range_g_b:item_collection_size_estimate_range ->
  ?item_collection_key:item_collection_key_attribute_map ->
  unit ->
  item_collection_metrics

val make_update_item_output :
  ?item_collection_metrics:item_collection_metrics ->
  ?consumed_capacity:consumed_capacity ->
  ?attributes:attribute_map ->
  unit ->
  update_item_output

val make_attribute_value_update :
  ?action:attribute_action -> ?value:attribute_value -> unit -> attribute_value_update

val make_expected_attribute_value :
  ?attribute_value_list:attribute_value_list ->
  ?comparison_operator:comparison_operator ->
  ?exists:boolean_object ->
  ?value:attribute_value ->
  unit ->
  expected_attribute_value

val make_update_item_input :
  ?return_values_on_condition_check_failure:return_values_on_condition_check_failure ->
  ?expression_attribute_values:expression_attribute_value_map ->
  ?expression_attribute_names:expression_attribute_name_map ->
  ?condition_expression:condition_expression ->
  ?update_expression:update_expression ->
  ?return_item_collection_metrics:return_item_collection_metrics ->
  ?return_consumed_capacity:return_consumed_capacity ->
  ?return_values:return_value ->
  ?conditional_operator:conditional_operator ->
  ?expected:expected_attribute_map ->
  ?attribute_updates:attribute_updates ->
  key:key ->
  table_name:table_arn ->
  unit ->
  update_item_input

val make_throttling_reason : ?resource:resource -> ?reason:reason -> unit -> throttling_reason

val make_replica_global_secondary_index_settings_description :
  ?provisioned_write_capacity_auto_scaling_settings:auto_scaling_settings_description ->
  ?provisioned_write_capacity_units:positive_long_object ->
  ?provisioned_read_capacity_auto_scaling_settings:auto_scaling_settings_description ->
  ?provisioned_read_capacity_units:positive_long_object ->
  ?index_status:index_status ->
  index_name:index_name ->
  unit ->
  replica_global_secondary_index_settings_description

val make_replica_settings_description :
  ?replica_table_class_summary:table_class_summary ->
  ?replica_global_secondary_index_settings:replica_global_secondary_index_settings_description_list ->
  ?replica_provisioned_write_capacity_auto_scaling_settings:auto_scaling_settings_description ->
  ?replica_provisioned_write_capacity_units:non_negative_long_object ->
  ?replica_provisioned_read_capacity_auto_scaling_settings:auto_scaling_settings_description ->
  ?replica_provisioned_read_capacity_units:non_negative_long_object ->
  ?replica_billing_mode_summary:billing_mode_summary ->
  ?replica_status:replica_status ->
  region_name:region_name ->
  unit ->
  replica_settings_description

val make_update_global_table_settings_output :
  ?replica_settings:replica_settings_description_list ->
  ?global_table_name:table_name ->
  unit ->
  update_global_table_settings_output

val make_global_table_global_secondary_index_settings_update :
  ?provisioned_write_capacity_auto_scaling_settings_update:auto_scaling_settings_update ->
  ?provisioned_write_capacity_units:positive_long_object ->
  index_name:index_name ->
  unit ->
  global_table_global_secondary_index_settings_update

val make_replica_global_secondary_index_settings_update :
  ?provisioned_read_capacity_auto_scaling_settings_update:auto_scaling_settings_update ->
  ?provisioned_read_capacity_units:positive_long_object ->
  index_name:index_name ->
  unit ->
  replica_global_secondary_index_settings_update

val make_replica_settings_update :
  ?replica_table_class:table_class ->
  ?replica_global_secondary_index_settings_update:
    replica_global_secondary_index_settings_update_list ->
  ?replica_provisioned_read_capacity_auto_scaling_settings_update:auto_scaling_settings_update ->
  ?replica_provisioned_read_capacity_units:positive_long_object ->
  region_name:region_name ->
  unit ->
  replica_settings_update

val make_update_global_table_settings_input :
  ?replica_settings_update:replica_settings_update_list ->
  ?global_table_global_secondary_index_settings_update:
    global_table_global_secondary_index_settings_update_list ->
  ?global_table_provisioned_write_capacity_auto_scaling_settings_update:auto_scaling_settings_update ->
  ?global_table_provisioned_write_capacity_units:positive_long_object ->
  ?global_table_billing_mode:billing_mode ->
  global_table_name:table_name ->
  unit ->
  update_global_table_settings_input

val make_global_table_description :
  ?global_table_name:table_name ->
  ?global_table_status:global_table_status ->
  ?creation_date_time:date ->
  ?global_table_arn:global_table_arn_string ->
  ?replication_group:replica_description_list ->
  unit ->
  global_table_description

val make_update_global_table_output :
  ?global_table_description:global_table_description -> unit -> update_global_table_output

val make_create_replica_action : region_name:region_name -> unit -> create_replica_action
val make_delete_replica_action : region_name:region_name -> unit -> delete_replica_action

val make_replica_update :
  ?delete:delete_replica_action -> ?create:create_replica_action -> unit -> replica_update

val make_update_global_table_input :
  replica_updates:replica_update_list ->
  global_table_name:table_name ->
  unit ->
  update_global_table_input

val make_update_contributor_insights_output :
  ?contributor_insights_mode:contributor_insights_mode ->
  ?contributor_insights_status:contributor_insights_status ->
  ?index_name:index_name ->
  ?table_name:table_name ->
  unit ->
  update_contributor_insights_output

val make_update_contributor_insights_input :
  ?contributor_insights_mode:contributor_insights_mode ->
  ?index_name:index_name ->
  contributor_insights_action:contributor_insights_action ->
  table_name:table_arn ->
  unit ->
  update_contributor_insights_input

val make_point_in_time_recovery_description :
  ?latest_restorable_date_time:date ->
  ?earliest_restorable_date_time:date ->
  ?recovery_period_in_days:recovery_period_in_days ->
  ?point_in_time_recovery_status:point_in_time_recovery_status ->
  unit ->
  point_in_time_recovery_description

val make_continuous_backups_description :
  ?point_in_time_recovery_description:point_in_time_recovery_description ->
  continuous_backups_status:continuous_backups_status ->
  unit ->
  continuous_backups_description

val make_update_continuous_backups_output :
  ?continuous_backups_description:continuous_backups_description ->
  unit ->
  update_continuous_backups_output

val make_point_in_time_recovery_specification :
  ?recovery_period_in_days:recovery_period_in_days ->
  point_in_time_recovery_enabled:boolean_object ->
  unit ->
  point_in_time_recovery_specification

val make_update_continuous_backups_input :
  point_in_time_recovery_specification:point_in_time_recovery_specification ->
  table_name:table_arn ->
  unit ->
  update_continuous_backups_input

val make_update :
  ?return_values_on_condition_check_failure:return_values_on_condition_check_failure ->
  ?expression_attribute_values:expression_attribute_value_map ->
  ?expression_attribute_names:expression_attribute_name_map ->
  ?condition_expression:condition_expression ->
  table_name:table_arn ->
  update_expression:update_expression ->
  key:key ->
  unit ->
  update

val make_untag_resource_input :
  tag_keys:tag_key_list -> resource_arn:resource_arn_string -> unit -> untag_resource_input

val make_cancellation_reason :
  ?message:error_message -> ?code:code -> ?item:attribute_map -> unit -> cancellation_reason

val make_transact_write_items_output :
  ?item_collection_metrics:item_collection_metrics_per_table ->
  ?consumed_capacity:consumed_capacity_multiple ->
  unit ->
  transact_write_items_output

val make_condition_check :
  ?return_values_on_condition_check_failure:return_values_on_condition_check_failure ->
  ?expression_attribute_values:expression_attribute_value_map ->
  ?expression_attribute_names:expression_attribute_name_map ->
  condition_expression:condition_expression ->
  table_name:table_arn ->
  key:key ->
  unit ->
  condition_check

val make_put :
  ?return_values_on_condition_check_failure:return_values_on_condition_check_failure ->
  ?expression_attribute_values:expression_attribute_value_map ->
  ?expression_attribute_names:expression_attribute_name_map ->
  ?condition_expression:condition_expression ->
  table_name:table_arn ->
  item:put_item_input_attribute_map ->
  unit ->
  put

val make_delete :
  ?return_values_on_condition_check_failure:return_values_on_condition_check_failure ->
  ?expression_attribute_values:expression_attribute_value_map ->
  ?expression_attribute_names:expression_attribute_name_map ->
  ?condition_expression:condition_expression ->
  table_name:table_arn ->
  key:key ->
  unit ->
  delete

val make_transact_write_item :
  ?update:update ->
  ?delete:delete ->
  ?put:put ->
  ?condition_check:condition_check ->
  unit ->
  transact_write_item

val make_transact_write_items_input :
  ?client_request_token:client_request_token ->
  ?return_item_collection_metrics:return_item_collection_metrics ->
  ?return_consumed_capacity:return_consumed_capacity ->
  transact_items:transact_write_item_list ->
  unit ->
  transact_write_items_input

val make_item_response : ?item:attribute_map -> unit -> item_response

val make_transact_get_items_output :
  ?responses:item_response_list ->
  ?consumed_capacity:consumed_capacity_multiple ->
  unit ->
  transact_get_items_output

val make_get :
  ?expression_attribute_names:expression_attribute_name_map ->
  ?projection_expression:projection_expression ->
  table_name:table_arn ->
  key:key ->
  unit ->
  get

val make_transact_get_item : get:get -> unit -> transact_get_item

val make_transact_get_items_input :
  ?return_consumed_capacity:return_consumed_capacity ->
  transact_items:transact_get_item_list ->
  unit ->
  transact_get_items_input

val make_time_to_live_description :
  ?attribute_name:time_to_live_attribute_name ->
  ?time_to_live_status:time_to_live_status ->
  unit ->
  time_to_live_description

val make_tag : value:tag_value_string -> key:tag_key_string -> unit -> tag

val make_tag_resource_input :
  tags:tag_list -> resource_arn:resource_arn_string -> unit -> tag_resource_input

val make_global_secondary_index :
  ?warm_throughput:warm_throughput ->
  ?on_demand_throughput:on_demand_throughput ->
  ?provisioned_throughput:provisioned_throughput ->
  projection:projection ->
  key_schema:key_schema ->
  index_name:index_name ->
  unit ->
  global_secondary_index

val make_table_creation_parameters :
  ?global_secondary_indexes:global_secondary_index_list ->
  ?sse_specification:sse_specification ->
  ?on_demand_throughput:on_demand_throughput ->
  ?provisioned_throughput:provisioned_throughput ->
  ?billing_mode:billing_mode ->
  key_schema:key_schema ->
  attribute_definitions:attribute_definitions ->
  table_name:table_name ->
  unit ->
  table_creation_parameters

val make_local_secondary_index_info :
  ?projection:projection ->
  ?key_schema:key_schema ->
  ?index_name:index_name ->
  unit ->
  local_secondary_index_info

val make_global_secondary_index_info :
  ?on_demand_throughput:on_demand_throughput ->
  ?provisioned_throughput:provisioned_throughput ->
  ?projection:projection ->
  ?key_schema:key_schema ->
  ?index_name:index_name ->
  unit ->
  global_secondary_index_info

val make_source_table_feature_details :
  ?sse_description:sse_description ->
  ?time_to_live_description:time_to_live_description ->
  ?stream_description:stream_specification ->
  ?global_secondary_indexes:global_secondary_indexes ->
  ?local_secondary_indexes:local_secondary_indexes ->
  unit ->
  source_table_feature_details

val make_source_table_details :
  ?billing_mode:billing_mode ->
  ?item_count:item_count ->
  ?on_demand_throughput:on_demand_throughput ->
  ?table_size_bytes:long_object ->
  ?table_arn:table_arn ->
  provisioned_throughput:provisioned_throughput ->
  table_creation_date_time:table_creation_date_time ->
  key_schema:key_schema ->
  table_id:table_id ->
  table_name:table_name ->
  unit ->
  source_table_details

val make_scan_output :
  ?consumed_capacity:consumed_capacity ->
  ?last_evaluated_key:key ->
  ?scanned_count:integer ->
  ?count:integer ->
  ?items:item_list ->
  unit ->
  scan_output

val make_condition :
  ?attribute_value_list:attribute_value_list ->
  comparison_operator:comparison_operator ->
  unit ->
  condition

val make_scan_input :
  ?consistent_read:consistent_read ->
  ?expression_attribute_values:expression_attribute_value_map ->
  ?expression_attribute_names:expression_attribute_name_map ->
  ?filter_expression:condition_expression ->
  ?projection_expression:projection_expression ->
  ?segment:scan_segment ->
  ?total_segments:scan_total_segments ->
  ?return_consumed_capacity:return_consumed_capacity ->
  ?exclusive_start_key:key ->
  ?conditional_operator:conditional_operator ->
  ?scan_filter:filter_condition_map ->
  ?select:select ->
  ?limit:positive_integer_object ->
  ?attributes_to_get:attribute_name_list ->
  ?index_name:index_name ->
  table_name:table_arn ->
  unit ->
  scan_input

val make_s3_bucket_source :
  ?s3_key_prefix:s3_prefix ->
  ?s3_bucket_owner:s3_bucket_owner ->
  s3_bucket:s3_bucket ->
  unit ->
  s3_bucket_source

val make_restore_table_to_point_in_time_output :
  ?table_description:table_description -> unit -> restore_table_to_point_in_time_output

val make_local_secondary_index :
  projection:projection ->
  key_schema:key_schema ->
  index_name:index_name ->
  unit ->
  local_secondary_index

val make_restore_table_to_point_in_time_input :
  ?sse_specification_override:sse_specification ->
  ?on_demand_throughput_override:on_demand_throughput ->
  ?provisioned_throughput_override:provisioned_throughput ->
  ?local_secondary_index_override:local_secondary_index_list ->
  ?global_secondary_index_override:global_secondary_index_list ->
  ?billing_mode_override:billing_mode ->
  ?restore_date_time:date ->
  ?use_latest_restorable_time:boolean_object ->
  ?source_table_name:table_name ->
  ?source_table_arn:table_arn ->
  target_table_name:table_name ->
  unit ->
  restore_table_to_point_in_time_input

val make_restore_table_from_backup_output :
  ?table_description:table_description -> unit -> restore_table_from_backup_output

val make_restore_table_from_backup_input :
  ?sse_specification_override:sse_specification ->
  ?on_demand_throughput_override:on_demand_throughput ->
  ?provisioned_throughput_override:provisioned_throughput ->
  ?local_secondary_index_override:local_secondary_index_list ->
  ?global_secondary_index_override:global_secondary_index_list ->
  ?billing_mode_override:billing_mode ->
  backup_arn:backup_arn ->
  target_table_name:table_name ->
  unit ->
  restore_table_from_backup_input

val make_replica : ?region_name:region_name -> unit -> replica

val make_query_output :
  ?consumed_capacity:consumed_capacity ->
  ?last_evaluated_key:key ->
  ?scanned_count:integer ->
  ?count:integer ->
  ?items:item_list ->
  unit ->
  query_output

val make_query_input :
  ?expression_attribute_values:expression_attribute_value_map ->
  ?expression_attribute_names:expression_attribute_name_map ->
  ?key_condition_expression:key_expression ->
  ?filter_expression:condition_expression ->
  ?projection_expression:projection_expression ->
  ?return_consumed_capacity:return_consumed_capacity ->
  ?exclusive_start_key:key ->
  ?scan_index_forward:boolean_object ->
  ?conditional_operator:conditional_operator ->
  ?query_filter:filter_condition_map ->
  ?key_conditions:key_conditions ->
  ?consistent_read:consistent_read ->
  ?limit:positive_integer_object ->
  ?attributes_to_get:attribute_name_list ->
  ?select:select ->
  ?index_name:index_name ->
  table_name:table_arn ->
  unit ->
  query_input

val make_put_resource_policy_output :
  ?revision_id:policy_revision_id -> unit -> put_resource_policy_output

val make_put_resource_policy_input :
  ?confirm_remove_self_resource_access:confirm_remove_self_resource_access ->
  ?expected_revision_id:policy_revision_id ->
  policy:resource_policy ->
  resource_arn:resource_arn_string ->
  unit ->
  put_resource_policy_input

val make_put_item_output :
  ?item_collection_metrics:item_collection_metrics ->
  ?consumed_capacity:consumed_capacity ->
  ?attributes:attribute_map ->
  unit ->
  put_item_output

val make_put_item_input :
  ?return_values_on_condition_check_failure:return_values_on_condition_check_failure ->
  ?expression_attribute_values:expression_attribute_value_map ->
  ?expression_attribute_names:expression_attribute_name_map ->
  ?condition_expression:condition_expression ->
  ?conditional_operator:conditional_operator ->
  ?return_item_collection_metrics:return_item_collection_metrics ->
  ?return_consumed_capacity:return_consumed_capacity ->
  ?return_values:return_value ->
  ?expected:expected_attribute_map ->
  item:put_item_input_attribute_map ->
  table_name:table_arn ->
  unit ->
  put_item_input

val make_batch_statement_error :
  ?item:attribute_map ->
  ?message:string_ ->
  ?code:batch_statement_error_code_enum ->
  unit ->
  batch_statement_error

val make_batch_statement_response :
  ?item:attribute_map ->
  ?table_name:table_name ->
  ?error:batch_statement_error ->
  unit ->
  batch_statement_response

val make_batch_statement_request :
  ?return_values_on_condition_check_failure:return_values_on_condition_check_failure ->
  ?consistent_read:consistent_read ->
  ?parameters:prepared_statement_parameters ->
  statement:parti_ql_statement ->
  unit ->
  batch_statement_request

val make_parameterized_statement :
  ?return_values_on_condition_check_failure:return_values_on_condition_check_failure ->
  ?parameters:prepared_statement_parameters ->
  statement:parti_ql_statement ->
  unit ->
  parameterized_statement

val make_list_tags_of_resource_output :
  ?next_token:next_token_string -> ?tags:tag_list -> unit -> list_tags_of_resource_output

val make_list_tags_of_resource_input :
  ?next_token:next_token_string ->
  resource_arn:resource_arn_string ->
  unit ->
  list_tags_of_resource_input

val make_list_tables_output :
  ?last_evaluated_table_name:table_name ->
  ?table_names:table_name_list ->
  unit ->
  list_tables_output

val make_list_tables_input :
  ?limit:list_tables_input_limit ->
  ?exclusive_start_table_name:table_name ->
  unit ->
  list_tables_input

val make_import_summary :
  ?end_time:import_end_time ->
  ?start_time:import_start_time ->
  ?input_format:input_format ->
  ?cloud_watch_log_group_arn:cloud_watch_log_group_arn ->
  ?s3_bucket_source:s3_bucket_source ->
  ?table_arn:table_arn ->
  ?import_status:import_status ->
  ?import_arn:import_arn ->
  unit ->
  import_summary

val make_list_imports_output :
  ?next_token:import_next_token ->
  ?import_summary_list:import_summary_list ->
  unit ->
  list_imports_output

val make_list_imports_input :
  ?next_token:import_next_token ->
  ?page_size:list_imports_max_limit ->
  ?table_arn:table_arn ->
  unit ->
  list_imports_input

val make_global_table :
  ?replication_group:replica_list -> ?global_table_name:table_name -> unit -> global_table

val make_list_global_tables_output :
  ?last_evaluated_global_table_name:table_name ->
  ?global_tables:global_table_list ->
  unit ->
  list_global_tables_output

val make_list_global_tables_input :
  ?region_name:region_name ->
  ?limit:positive_integer_object ->
  ?exclusive_start_global_table_name:table_name ->
  unit ->
  list_global_tables_input

val make_export_summary :
  ?export_type:export_type ->
  ?export_status:export_status ->
  ?export_arn:export_arn ->
  unit ->
  export_summary

val make_list_exports_output :
  ?next_token:export_next_token -> ?export_summaries:export_summaries -> unit -> list_exports_output

val make_list_exports_input :
  ?next_token:export_next_token ->
  ?max_results:list_exports_max_limit ->
  ?table_arn:table_arn ->
  unit ->
  list_exports_input

val make_contributor_insights_summary :
  ?contributor_insights_mode:contributor_insights_mode ->
  ?contributor_insights_status:contributor_insights_status ->
  ?index_name:index_name ->
  ?table_name:table_name ->
  unit ->
  contributor_insights_summary

val make_list_contributor_insights_output :
  ?next_token:next_token_string ->
  ?contributor_insights_summaries:contributor_insights_summaries ->
  unit ->
  list_contributor_insights_output

val make_list_contributor_insights_input :
  ?max_results:list_contributor_insights_limit ->
  ?next_token:next_token_string ->
  ?table_name:table_arn ->
  unit ->
  list_contributor_insights_input

val make_backup_summary :
  ?backup_size_bytes:backup_size_bytes ->
  ?backup_type:backup_type ->
  ?backup_status:backup_status ->
  ?backup_expiry_date_time:date ->
  ?backup_creation_date_time:backup_creation_date_time ->
  ?backup_name:backup_name ->
  ?backup_arn:backup_arn ->
  ?table_arn:table_arn ->
  ?table_id:table_id ->
  ?table_name:table_name ->
  unit ->
  backup_summary

val make_list_backups_output :
  ?last_evaluated_backup_arn:backup_arn ->
  ?backup_summaries:backup_summaries ->
  unit ->
  list_backups_output

val make_list_backups_input :
  ?backup_type:backup_type_filter ->
  ?exclusive_start_backup_arn:backup_arn ->
  ?time_range_upper_bound:time_range_upper_bound ->
  ?time_range_lower_bound:time_range_lower_bound ->
  ?limit:backups_input_limit ->
  ?table_name:table_arn ->
  unit ->
  list_backups_input

val make_enable_kinesis_streaming_configuration :
  ?approximate_creation_date_time_precision:approximate_creation_date_time_precision ->
  unit ->
  enable_kinesis_streaming_configuration

val make_kinesis_streaming_destination_output :
  ?enable_kinesis_streaming_configuration:enable_kinesis_streaming_configuration ->
  ?destination_status:destination_status ->
  ?stream_arn:stream_arn ->
  ?table_name:table_name ->
  unit ->
  kinesis_streaming_destination_output

val make_kinesis_streaming_destination_input :
  ?enable_kinesis_streaming_configuration:enable_kinesis_streaming_configuration ->
  stream_arn:stream_arn ->
  table_name:table_arn ->
  unit ->
  kinesis_streaming_destination_input

val make_kinesis_data_stream_destination :
  ?approximate_creation_date_time_precision:approximate_creation_date_time_precision ->
  ?destination_status_description:string_ ->
  ?destination_status:destination_status ->
  ?stream_arn:stream_arn ->
  unit ->
  kinesis_data_stream_destination

val make_keys_and_attributes :
  ?expression_attribute_names:expression_attribute_name_map ->
  ?projection_expression:projection_expression ->
  ?consistent_read:consistent_read ->
  ?attributes_to_get:attribute_name_list ->
  keys:key_list ->
  unit ->
  keys_and_attributes

val make_csv_options :
  ?header_list:csv_header_list -> ?delimiter:csv_delimiter -> unit -> csv_options

val make_input_format_options : ?csv:csv_options -> unit -> input_format_options

val make_incremental_export_specification :
  ?export_view_type:export_view_type ->
  ?export_to_time:export_to_time ->
  ?export_from_time:export_from_time ->
  unit ->
  incremental_export_specification

val make_import_table_description :
  ?failure_message:failure_message ->
  ?failure_code:failure_code ->
  ?imported_item_count:imported_item_count ->
  ?processed_item_count:processed_item_count ->
  ?processed_size_bytes:long_object ->
  ?end_time:import_end_time ->
  ?start_time:import_start_time ->
  ?table_creation_parameters:table_creation_parameters ->
  ?input_compression_type:input_compression_type ->
  ?input_format_options:input_format_options ->
  ?input_format:input_format ->
  ?cloud_watch_log_group_arn:cloud_watch_log_group_arn ->
  ?error_count:error_count ->
  ?s3_bucket_source:s3_bucket_source ->
  ?client_token:client_token ->
  ?table_id:table_id ->
  ?table_arn:table_arn ->
  ?import_status:import_status ->
  ?import_arn:import_arn ->
  unit ->
  import_table_description

val make_import_table_output :
  import_table_description:import_table_description -> unit -> import_table_output

val make_import_table_input :
  ?input_compression_type:input_compression_type ->
  ?input_format_options:input_format_options ->
  ?client_token:client_token ->
  table_creation_parameters:table_creation_parameters ->
  input_format:input_format ->
  s3_bucket_source:s3_bucket_source ->
  unit ->
  import_table_input

val make_get_resource_policy_output :
  ?revision_id:policy_revision_id -> ?policy:resource_policy -> unit -> get_resource_policy_output

val make_get_resource_policy_input :
  resource_arn:resource_arn_string -> unit -> get_resource_policy_input

val make_get_item_output :
  ?consumed_capacity:consumed_capacity -> ?item:attribute_map -> unit -> get_item_output

val make_get_item_input :
  ?expression_attribute_names:expression_attribute_name_map ->
  ?projection_expression:projection_expression ->
  ?return_consumed_capacity:return_consumed_capacity ->
  ?consistent_read:consistent_read ->
  ?attributes_to_get:attribute_name_list ->
  key:key ->
  table_name:table_arn ->
  unit ->
  get_item_input

val make_failure_exception :
  ?exception_description:exception_description ->
  ?exception_name:exception_name ->
  unit ->
  failure_exception

val make_export_description :
  ?incremental_export_specification:incremental_export_specification ->
  ?export_type:export_type ->
  ?item_count:item_count ->
  ?billed_size_bytes:billed_size_bytes ->
  ?export_format:export_format ->
  ?failure_message:failure_message ->
  ?failure_code:failure_code ->
  ?s3_sse_kms_key_id:s3_sse_kms_key_id ->
  ?s3_sse_algorithm:s3_sse_algorithm ->
  ?s3_prefix:s3_prefix ->
  ?s3_bucket_owner:s3_bucket_owner ->
  ?s3_bucket:s3_bucket ->
  ?client_token:client_token ->
  ?export_time:export_time ->
  ?table_id:table_id ->
  ?table_arn:table_arn ->
  ?export_manifest:export_manifest ->
  ?end_time:export_end_time ->
  ?start_time:export_start_time ->
  ?export_status:export_status ->
  ?export_arn:export_arn ->
  unit ->
  export_description

val make_export_table_to_point_in_time_output :
  ?export_description:export_description -> unit -> export_table_to_point_in_time_output

val make_export_table_to_point_in_time_input :
  ?incremental_export_specification:incremental_export_specification ->
  ?export_type:export_type ->
  ?export_format:export_format ->
  ?s3_sse_kms_key_id:s3_sse_kms_key_id ->
  ?s3_sse_algorithm:s3_sse_algorithm ->
  ?s3_prefix:s3_prefix ->
  ?s3_bucket_owner:s3_bucket_owner ->
  ?client_token:client_token ->
  ?export_time:export_time ->
  s3_bucket:s3_bucket ->
  table_arn:table_arn ->
  unit ->
  export_table_to_point_in_time_input

val make_execute_transaction_output :
  ?consumed_capacity:consumed_capacity_multiple ->
  ?responses:item_response_list ->
  unit ->
  execute_transaction_output

val make_execute_transaction_input :
  ?return_consumed_capacity:return_consumed_capacity ->
  ?client_request_token:client_request_token ->
  transact_statements:parameterized_statements ->
  unit ->
  execute_transaction_input

val make_execute_statement_output :
  ?last_evaluated_key:key ->
  ?consumed_capacity:consumed_capacity ->
  ?next_token:parti_ql_next_token ->
  ?items:item_list ->
  unit ->
  execute_statement_output

val make_execute_statement_input :
  ?return_values_on_condition_check_failure:return_values_on_condition_check_failure ->
  ?limit:positive_integer_object ->
  ?return_consumed_capacity:return_consumed_capacity ->
  ?next_token:parti_ql_next_token ->
  ?consistent_read:consistent_read ->
  ?parameters:prepared_statement_parameters ->
  statement:parti_ql_statement ->
  unit ->
  execute_statement_input

val make_endpoint : cache_period_in_minutes:long -> address:string_ -> unit -> endpoint

val make_describe_time_to_live_output :
  ?time_to_live_description:time_to_live_description -> unit -> describe_time_to_live_output

val make_describe_time_to_live_input : table_name:table_arn -> unit -> describe_time_to_live_input

val make_describe_table_replica_auto_scaling_output :
  ?table_auto_scaling_description:table_auto_scaling_description ->
  unit ->
  describe_table_replica_auto_scaling_output

val make_describe_table_replica_auto_scaling_input :
  table_name:table_arn -> unit -> describe_table_replica_auto_scaling_input

val make_describe_table_output : ?table:table_description -> unit -> describe_table_output
val make_describe_table_input : table_name:table_arn -> unit -> describe_table_input

val make_describe_limits_output :
  ?table_max_write_capacity_units:positive_long_object ->
  ?table_max_read_capacity_units:positive_long_object ->
  ?account_max_write_capacity_units:positive_long_object ->
  ?account_max_read_capacity_units:positive_long_object ->
  unit ->
  describe_limits_output

val make_describe_limits_input : unit -> unit

val make_describe_kinesis_streaming_destination_output :
  ?kinesis_data_stream_destinations:kinesis_data_stream_destinations ->
  ?table_name:table_name ->
  unit ->
  describe_kinesis_streaming_destination_output

val make_describe_kinesis_streaming_destination_input :
  table_name:table_arn -> unit -> describe_kinesis_streaming_destination_input

val make_describe_import_output :
  import_table_description:import_table_description -> unit -> describe_import_output

val make_describe_import_input : import_arn:import_arn -> unit -> describe_import_input

val make_describe_global_table_settings_output :
  ?replica_settings:replica_settings_description_list ->
  ?global_table_name:table_name ->
  unit ->
  describe_global_table_settings_output

val make_describe_global_table_settings_input :
  global_table_name:table_name -> unit -> describe_global_table_settings_input

val make_describe_global_table_output :
  ?global_table_description:global_table_description -> unit -> describe_global_table_output

val make_describe_global_table_input :
  global_table_name:table_name -> unit -> describe_global_table_input

val make_describe_export_output :
  ?export_description:export_description -> unit -> describe_export_output

val make_describe_export_input : export_arn:export_arn -> unit -> describe_export_input
val make_describe_endpoints_response : endpoints:endpoints -> unit -> describe_endpoints_response
val make_describe_endpoints_request : unit -> unit

val make_describe_contributor_insights_output :
  ?contributor_insights_mode:contributor_insights_mode ->
  ?failure_exception:failure_exception ->
  ?last_update_date_time:last_update_date_time ->
  ?contributor_insights_status:contributor_insights_status ->
  ?contributor_insights_rule_list:contributor_insights_rule_list ->
  ?index_name:index_name ->
  ?table_name:table_name ->
  unit ->
  describe_contributor_insights_output

val make_describe_contributor_insights_input :
  ?index_name:index_name -> table_name:table_arn -> unit -> describe_contributor_insights_input

val make_describe_continuous_backups_output :
  ?continuous_backups_description:continuous_backups_description ->
  unit ->
  describe_continuous_backups_output

val make_describe_continuous_backups_input :
  table_name:table_arn -> unit -> describe_continuous_backups_input

val make_backup_details :
  ?backup_expiry_date_time:date ->
  ?backup_size_bytes:backup_size_bytes ->
  backup_creation_date_time:backup_creation_date_time ->
  backup_type:backup_type ->
  backup_status:backup_status ->
  backup_name:backup_name ->
  backup_arn:backup_arn ->
  unit ->
  backup_details

val make_backup_description :
  ?source_table_feature_details:source_table_feature_details ->
  ?source_table_details:source_table_details ->
  ?backup_details:backup_details ->
  unit ->
  backup_description

val make_describe_backup_output :
  ?backup_description:backup_description -> unit -> describe_backup_output

val make_describe_backup_input : backup_arn:backup_arn -> unit -> describe_backup_input
val make_delete_table_output : ?table_description:table_description -> unit -> delete_table_output
val make_delete_table_input : table_name:table_arn -> unit -> delete_table_input

val make_delete_resource_policy_output :
  ?revision_id:policy_revision_id -> unit -> delete_resource_policy_output

val make_delete_resource_policy_input :
  ?expected_revision_id:policy_revision_id ->
  resource_arn:resource_arn_string ->
  unit ->
  delete_resource_policy_input

val make_delete_item_output :
  ?item_collection_metrics:item_collection_metrics ->
  ?consumed_capacity:consumed_capacity ->
  ?attributes:attribute_map ->
  unit ->
  delete_item_output

val make_delete_item_input :
  ?return_values_on_condition_check_failure:return_values_on_condition_check_failure ->
  ?expression_attribute_values:expression_attribute_value_map ->
  ?expression_attribute_names:expression_attribute_name_map ->
  ?condition_expression:condition_expression ->
  ?return_item_collection_metrics:return_item_collection_metrics ->
  ?return_consumed_capacity:return_consumed_capacity ->
  ?return_values:return_value ->
  ?conditional_operator:conditional_operator ->
  ?expected:expected_attribute_map ->
  key:key ->
  table_name:table_arn ->
  unit ->
  delete_item_input

val make_delete_backup_output :
  ?backup_description:backup_description -> unit -> delete_backup_output

val make_delete_backup_input : backup_arn:backup_arn -> unit -> delete_backup_input
val make_create_table_output : ?table_description:table_description -> unit -> create_table_output

val make_create_table_input :
  ?global_table_settings_replication_mode:global_table_settings_replication_mode ->
  ?global_table_source_arn:table_arn ->
  ?on_demand_throughput:on_demand_throughput ->
  ?resource_policy:resource_policy ->
  ?warm_throughput:warm_throughput ->
  ?deletion_protection_enabled:deletion_protection_enabled ->
  ?table_class:table_class ->
  ?tags:tag_list ->
  ?sse_specification:sse_specification ->
  ?stream_specification:stream_specification ->
  ?provisioned_throughput:provisioned_throughput ->
  ?billing_mode:billing_mode ->
  ?global_secondary_indexes:global_secondary_index_list ->
  ?local_secondary_indexes:local_secondary_index_list ->
  ?key_schema:key_schema ->
  ?attribute_definitions:attribute_definitions ->
  table_name:table_arn ->
  unit ->
  create_table_input

val make_create_global_table_output :
  ?global_table_description:global_table_description -> unit -> create_global_table_output

val make_create_global_table_input :
  replication_group:replica_list ->
  global_table_name:table_name ->
  unit ->
  create_global_table_input

val make_create_backup_output : ?backup_details:backup_details -> unit -> create_backup_output

val make_create_backup_input :
  backup_name:backup_name -> table_name:table_arn -> unit -> create_backup_input

val make_batch_write_item_output :
  ?consumed_capacity:consumed_capacity_multiple ->
  ?item_collection_metrics:item_collection_metrics_per_table ->
  ?unprocessed_items:batch_write_item_request_map ->
  unit ->
  batch_write_item_output

val make_batch_write_item_input :
  ?return_item_collection_metrics:return_item_collection_metrics ->
  ?return_consumed_capacity:return_consumed_capacity ->
  request_items:batch_write_item_request_map ->
  unit ->
  batch_write_item_input

val make_batch_get_item_output :
  ?consumed_capacity:consumed_capacity_multiple ->
  ?unprocessed_keys:batch_get_request_map ->
  ?responses:batch_get_response_map ->
  unit ->
  batch_get_item_output

val make_batch_get_item_input :
  ?return_consumed_capacity:return_consumed_capacity ->
  request_items:batch_get_request_map ->
  unit ->
  batch_get_item_input

val make_batch_execute_statement_output :
  ?consumed_capacity:consumed_capacity_multiple ->
  ?responses:parti_ql_batch_response ->
  unit ->
  batch_execute_statement_output

val make_batch_execute_statement_input :
  ?return_consumed_capacity:return_consumed_capacity ->
  statements:parti_ql_batch_request ->
  unit ->
  batch_execute_statement_input
(** {1:operations Operations} *)

module BatchExecuteStatement : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `RequestLimitExceeded of request_limit_exceeded
    | `ThrottlingException of throttling_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    batch_execute_statement_input ->
    ( batch_execute_statement_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `RequestLimitExceeded of request_limit_exceeded
      | `ThrottlingException of throttling_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    batch_execute_statement_input ->
    ( batch_execute_statement_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `RequestLimitExceeded of request_limit_exceeded
      | `ThrottlingException of throttling_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This operation allows you to perform batch reads or writes on data stored in DynamoDB, using \
   PartiQL. Each read statement in a [BatchExecuteStatement] must specify an equality condition on \
   all key attributes. This enforces that each [SELECT] statement in a batch returns at most a \
   single item. For more information, see \
   {{:https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/ql-reference.multiplestatements.batching.html}Running \
   batch operations with PartiQL for DynamoDB }.\n\n\
  \  The entire batch must consist of either read statements or write statements, you cannot mix \
   both in one batch.\n\
  \  \n\
  \     A HTTP 200 response does not mean that all statements in the BatchExecuteStatement \
   succeeded. Error details for individual statements can be found under the \
   {{:https://docs.aws.amazon.com/amazondynamodb/latest/APIReference/API_BatchStatementResponse.html#DDB-Type-BatchStatementResponse-Error}Error} \
   field of the [BatchStatementResponse] for each statement.\n\
  \     \n\
  \      "]

module BatchGetItem : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidEndpointException of invalid_endpoint_exception
    | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
    | `RequestLimitExceeded of request_limit_exceeded
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    batch_get_item_input ->
    ( batch_get_item_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `RequestLimitExceeded of request_limit_exceeded
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    batch_get_item_input ->
    ( batch_get_item_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `RequestLimitExceeded of request_limit_exceeded
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "The [BatchGetItem] operation returns the attributes of one or more items from one or more \
   tables. You identify requested items by primary key.\n\n\
  \ A single operation can retrieve up to 16 MB of data, which can contain as many as 100 items. \
   [BatchGetItem] returns a partial result if the response size limit is exceeded, the table's \
   provisioned throughput is exceeded, more than 1MB per partition is requested, or an internal \
   processing failure occurs. If a partial result is returned, the operation returns a value for \
   [UnprocessedKeys]. You can use this value to retry the operation starting with the next item to \
   get.\n\
  \ \n\
  \   If you request more than 100 items, [BatchGetItem] returns a [ValidationException] with the \
   message \"Too many items requested for the BatchGetItem call.\"\n\
  \   \n\
  \     For example, if you ask to retrieve 100 items, but each individual item is 300 KB in size, \
   the system returns 52 items (so as not to exceed the 16 MB limit). It also returns an \
   appropriate [UnprocessedKeys] value so you can get the next page of results. If desired, your \
   application can include its own logic to assemble the pages of results into one dataset.\n\
  \     \n\
  \      If {i none} of the items can be processed due to insufficient provisioned throughput on \
   all of the tables in the request, then [BatchGetItem] returns a \
   [ProvisionedThroughputExceededException]. If {i at least one} of the items is successfully \
   processed, then [BatchGetItem] completes successfully, while returning the keys of the unread \
   items in [UnprocessedKeys].\n\
  \      \n\
  \        If DynamoDB returns any unprocessed items, you should retry the batch operation on \
   those items. However, {i we strongly recommend that you use an exponential backoff algorithm}. \
   If you retry the batch operation immediately, the underlying read or write requests can still \
   fail due to throttling on the individual tables. If you delay the batch operation using \
   exponential backoff, the individual requests in the batch are much more likely to succeed.\n\
  \        \n\
  \         For more information, see \
   {{:https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/ErrorHandling.html#BatchOperations}Batch \
   Operations and Error Handling} in the {i Amazon DynamoDB Developer Guide}.\n\
  \         \n\
  \           By default, [BatchGetItem] performs eventually consistent reads on every table in \
   the request. If you want strongly consistent reads instead, you can set [ConsistentRead] to \
   [true] for any or all tables.\n\
  \           \n\
  \            In order to minimize response latency, [BatchGetItem] may retrieve items in parallel.\n\
  \            \n\
  \             When designing your application, keep in mind that DynamoDB does not return items \
   in any particular order. To help parse the response by item, include the primary key values for \
   the items in your request in the [ProjectionExpression] parameter.\n\
  \             \n\
  \              If a requested item does not exist, it is not returned in the result. Requests \
   for nonexistent items consume the minimum read capacity units according to the type of read. \
   For more information, see \
   {{:https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/WorkingWithTables.html#CapacityUnitCalculations}Working \
   with Tables} in the {i Amazon DynamoDB Developer Guide}.\n\
  \              \n\
  \                 [BatchGetItem] will result in a [ValidationException] if the same key is \
   specified multiple times.\n\
  \                \n\
  \                 "]

module BatchWriteItem : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidEndpointException of invalid_endpoint_exception
    | `ItemCollectionSizeLimitExceededException of item_collection_size_limit_exceeded_exception
    | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
    | `ReplicatedWriteConflictException of replicated_write_conflict_exception
    | `RequestLimitExceeded of request_limit_exceeded
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    batch_write_item_input ->
    ( batch_write_item_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `ItemCollectionSizeLimitExceededException of item_collection_size_limit_exceeded_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ReplicatedWriteConflictException of replicated_write_conflict_exception
      | `RequestLimitExceeded of request_limit_exceeded
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    batch_write_item_input ->
    ( batch_write_item_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `ItemCollectionSizeLimitExceededException of item_collection_size_limit_exceeded_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ReplicatedWriteConflictException of replicated_write_conflict_exception
      | `RequestLimitExceeded of request_limit_exceeded
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "The [BatchWriteItem] operation puts or deletes multiple items in one or more tables. A single \
   call to [BatchWriteItem] can transmit up to 16MB of data over the network, consisting of up to \
   25 item put or delete operations. While individual items can be up to 400 KB once stored, it's \
   important to note that an item's representation might be greater than 400KB while being sent in \
   DynamoDB's JSON format for the API call. For more details on this distinction, see \
   {{:https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/HowItWorks.NamingRulesDataTypes.html}Naming \
   Rules and Data Types}.\n\n\
  \   [BatchWriteItem] cannot update items. If you perform a [BatchWriteItem] operation on an \
   existing item, that item's values will be overwritten by the operation and it will appear like \
   it was updated. To update items, we recommend you use the [UpdateItem] action.\n\
  \  \n\
  \    The individual [PutItem] and [DeleteItem] operations specified in [BatchWriteItem] are \
   atomic; however [BatchWriteItem] as a whole is not. If any requested operations fail because \
   the table's provisioned throughput is exceeded or an internal processing failure occurs, the \
   failed operations are returned in the [UnprocessedItems] response parameter. You can \
   investigate and optionally resend the requests. Typically, you would call [BatchWriteItem] in a \
   loop. Each iteration would check for unprocessed items and submit a new [BatchWriteItem] \
   request with those unprocessed items until all items have been processed.\n\
  \    \n\
  \     For tables and indexes with provisioned capacity, if none of the items can be processed \
   due to insufficient provisioned throughput on all of the tables in the request, then \
   [BatchWriteItem] returns a [ProvisionedThroughputExceededException]. For all tables and \
   indexes, if none of the items can be processed due to other throttling scenarios (such as \
   exceeding partition level limits), then [BatchWriteItem] returns a [ThrottlingException].\n\
  \     \n\
  \       If DynamoDB returns any unprocessed items, you should retry the batch operation on those \
   items. However, {i we strongly recommend that you use an exponential backoff algorithm}. If you \
   retry the batch operation immediately, the underlying read or write requests can still fail due \
   to throttling on the individual tables. If you delay the batch operation using exponential \
   backoff, the individual requests in the batch are much more likely to succeed.\n\
  \       \n\
  \        For more information, see \
   {{:https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/ErrorHandling.html#Programming.Errors.BatchOperations}Batch \
   Operations and Error Handling} in the {i Amazon DynamoDB Developer Guide}.\n\
  \        \n\
  \          With [BatchWriteItem], you can efficiently write or delete large amounts of data, \
   such as from Amazon EMR, or copy data from another database into DynamoDB. In order to improve \
   performance with these large-scale operations, [BatchWriteItem] does not behave in the same way \
   as individual [PutItem] and [DeleteItem] calls would. For example, you cannot specify \
   conditions on individual put and delete requests, and [BatchWriteItem] does not return deleted \
   items in the response.\n\
  \          \n\
  \           If you use a programming language that supports concurrency, you can use threads to \
   write items in parallel. Your application must include the necessary logic to manage the \
   threads. With languages that don't support threading, you must update or delete the specified \
   items one at a time. In both situations, [BatchWriteItem] performs the specified put and delete \
   operations in parallel, giving you the power of the thread pool approach without having to \
   introduce complexity into your application.\n\
  \           \n\
  \            Parallel processing reduces latency, but each specified put and delete request \
   consumes the same number of write capacity units whether it is processed in parallel or not. \
   Delete operations on nonexistent items consume one write capacity unit.\n\
  \            \n\
  \             If one or more of the following is true, DynamoDB rejects the entire batch write \
   operation:\n\
  \             \n\
  \              {ul\n\
  \                    {-  One or more tables specified in the [BatchWriteItem] request does not \
   exist.\n\
  \                        \n\
  \                         }\n\
  \                    {-  Primary key attributes specified on an item in the request do not match \
   those in the corresponding table's primary key schema.\n\
  \                        \n\
  \                         }\n\
  \                    {-  You try to perform multiple operations on the same item in the same \
   [BatchWriteItem] request. For example, you cannot put and delete the same item in the same \
   [BatchWriteItem] request. \n\
  \                        \n\
  \                         }\n\
  \                    {-   Your request contains at least two items with identical hash and range \
   keys (which essentially is two put operations). \n\
  \                        \n\
  \                         }\n\
  \                    {-  There are more than 25 requests in the batch.\n\
  \                        \n\
  \                         }\n\
  \                    {-  Any individual item in a batch exceeds 400 KB.\n\
  \                        \n\
  \                         }\n\
  \                    {-  The total request size exceeds 16 MB.\n\
  \                        \n\
  \                         }\n\
  \                    {-  Any individual items with keys exceeding the key length limits. For a \
   partition key, the limit is 2048 bytes and for a sort key, the limit is 1024 bytes.\n\
  \                        \n\
  \                         }\n\
  \                    }\n\
  \  "]

module CreateBackup : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BackupInUseException of backup_in_use_exception
    | `ContinuousBackupsUnavailableException of continuous_backups_unavailable_exception
    | `InternalServerError of internal_server_error
    | `InvalidEndpointException of invalid_endpoint_exception
    | `LimitExceededException of limit_exceeded_exception
    | `TableInUseException of table_in_use_exception
    | `TableNotFoundException of table_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_backup_input ->
    ( create_backup_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BackupInUseException of backup_in_use_exception
      | `ContinuousBackupsUnavailableException of continuous_backups_unavailable_exception
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `LimitExceededException of limit_exceeded_exception
      | `TableInUseException of table_in_use_exception
      | `TableNotFoundException of table_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_backup_input ->
    ( create_backup_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BackupInUseException of backup_in_use_exception
      | `ContinuousBackupsUnavailableException of continuous_backups_unavailable_exception
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `LimitExceededException of limit_exceeded_exception
      | `TableInUseException of table_in_use_exception
      | `TableNotFoundException of table_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates a backup for an existing table.\n\n\
  \  Each time you create an on-demand backup, the entire table data is backed up. There is no \
   limit to the number of on-demand backups that can be taken. \n\
  \ \n\
  \   When you create an on-demand backup, a time marker of the request is cataloged, and the \
   backup is created asynchronously, by applying all changes until the time of the request to the \
   last full table snapshot. Backup requests are processed instantaneously and become available \
   for restore within minutes. \n\
  \  \n\
  \   You can call [CreateBackup] at a maximum rate of 50 times per second.\n\
  \   \n\
  \    All backups in DynamoDB work without consuming any provisioned throughput on the table.\n\
  \    \n\
  \      If you submit a backup request on 2018-12-14 at 14:25:00, the backup is guaranteed to \
   contain all data committed to the table up to 14:24:00, and data committed after 14:26:00 will \
   not be. The backup might contain data modifications made between 14:24:00 and 14:26:00. \
   On-demand backup does not support causal consistency. \n\
  \     \n\
  \       Along with data, the following are also included on the backups: \n\
  \      \n\
  \       {ul\n\
  \             {-  Global secondary indexes (GSIs)\n\
  \                 \n\
  \                  }\n\
  \             {-  Local secondary indexes (LSIs)\n\
  \                 \n\
  \                  }\n\
  \             {-  Streams\n\
  \                 \n\
  \                  }\n\
  \             {-  Provisioned read and write capacity\n\
  \                 \n\
  \                  }\n\
  \             }\n\
  \  "]

module CreateGlobalTable : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `GlobalTableAlreadyExistsException of global_table_already_exists_exception
    | `InternalServerError of internal_server_error
    | `InvalidEndpointException of invalid_endpoint_exception
    | `LimitExceededException of limit_exceeded_exception
    | `TableNotFoundException of table_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_global_table_input ->
    ( create_global_table_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `GlobalTableAlreadyExistsException of global_table_already_exists_exception
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `LimitExceededException of limit_exceeded_exception
      | `TableNotFoundException of table_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_global_table_input ->
    ( create_global_table_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `GlobalTableAlreadyExistsException of global_table_already_exists_exception
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `LimitExceededException of limit_exceeded_exception
      | `TableNotFoundException of table_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates a global table from an existing table. A global table creates a replication \
   relationship between two or more DynamoDB tables with the same table name in the provided \
   Regions. \n\n\
  \  This documentation is for version 2017.11.29 (Legacy) of global tables, which should be \
   avoided for new global tables. Customers should use \
   {{:https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/GlobalTables.html}Global \
   Tables version 2019.11.21 (Current)} when possible, because it provides greater flexibility, \
   higher efficiency, and consumes less write capacity than 2017.11.29 (Legacy).\n\
  \  \n\
  \   To determine which version you're using, see \
   {{:https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/globaltables.DetermineVersion.html}Determining \
   the global table version you are using}. To update existing global tables from version \
   2017.11.29 (Legacy) to version 2019.11.21 (Current), see \
   {{:https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/V2globaltables_upgrade.html}Upgrading \
   global tables}.\n\
  \   \n\
  \     If you want to add a new replica table to a global table, each of the following conditions \
   must be true:\n\
  \     \n\
  \      {ul\n\
  \            {-  The table must have the same primary key as all of the other replicas.\n\
  \                \n\
  \                 }\n\
  \            {-  The table must have the same name as all of the other replicas.\n\
  \                \n\
  \                 }\n\
  \            {-  The table must have DynamoDB Streams enabled, with the stream containing both \
   the new and the old images of the item.\n\
  \                \n\
  \                 }\n\
  \            {-  None of the replica tables in the global table can contain any data.\n\
  \                \n\
  \                 }\n\
  \            }\n\
  \    If global secondary indexes are specified, then the following conditions must also be met: \n\
  \   \n\
  \    {ul\n\
  \          {-   The global secondary indexes must have the same name. \n\
  \              \n\
  \               }\n\
  \          {-   The global secondary indexes must have the same hash key and sort key (if \
   present). \n\
  \              \n\
  \               }\n\
  \          }\n\
  \    If local secondary indexes are specified, then the following conditions must also be met: \n\
  \   \n\
  \    {ul\n\
  \          {-   The local secondary indexes must have the same name. \n\
  \              \n\
  \               }\n\
  \          {-   The local secondary indexes must have the same hash key and sort key (if \
   present). \n\
  \              \n\
  \               }\n\
  \          }\n\
  \     Write capacity settings should be set consistently across your replica tables and \
   secondary indexes. DynamoDB strongly recommends enabling auto scaling to manage the write \
   capacity settings for all of your global tables replicas and indexes. \n\
  \    \n\
  \      If you prefer to manage write capacity settings manually, you should provision equal \
   replicated write capacity units to your replica tables. You should also provision equal \
   replicated write capacity units to matching secondary indexes across your global table. \n\
  \     \n\
  \      "]

module CreateTable : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidEndpointException of invalid_endpoint_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceInUseException of resource_in_use_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_table_input ->
    ( create_table_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceInUseException of resource_in_use_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_table_input ->
    ( create_table_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceInUseException of resource_in_use_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "The [CreateTable] operation adds a new table to your account. In an Amazon Web Services \
   account, table names must be unique within each Region. That is, you can have two tables with \
   same name if you create the tables in different Regions.\n\n\
  \  [CreateTable] is an asynchronous operation. Upon receiving a [CreateTable] request, DynamoDB \
   immediately returns a response with a [TableStatus] of [CREATING]. After the table is created, \
   DynamoDB sets the [TableStatus] to [ACTIVE]. You can perform read and write operations only on \
   an [ACTIVE] table. \n\
  \ \n\
  \  You can optionally define secondary indexes on the new table, as part of the [CreateTable] \
   operation. If you want to create multiple tables with secondary indexes on them, you must \
   create the tables sequentially. Only one table with secondary indexes can be in the [CREATING] \
   state at any given time.\n\
  \  \n\
  \   You can use the [DescribeTable] action to check the table status.\n\
  \   "]

module DeleteBackup : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BackupInUseException of backup_in_use_exception
    | `BackupNotFoundException of backup_not_found_exception
    | `InternalServerError of internal_server_error
    | `InvalidEndpointException of invalid_endpoint_exception
    | `LimitExceededException of limit_exceeded_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_backup_input ->
    ( delete_backup_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BackupInUseException of backup_in_use_exception
      | `BackupNotFoundException of backup_not_found_exception
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `LimitExceededException of limit_exceeded_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_backup_input ->
    ( delete_backup_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BackupInUseException of backup_in_use_exception
      | `BackupNotFoundException of backup_not_found_exception
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `LimitExceededException of limit_exceeded_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes an existing backup of a table.\n\n\
  \ You can call [DeleteBackup] at a maximum rate of 10 times per second.\n\
  \ "]

module DeleteItem : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConditionalCheckFailedException of conditional_check_failed_exception
    | `InternalServerError of internal_server_error
    | `InvalidEndpointException of invalid_endpoint_exception
    | `ItemCollectionSizeLimitExceededException of item_collection_size_limit_exceeded_exception
    | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
    | `ReplicatedWriteConflictException of replicated_write_conflict_exception
    | `RequestLimitExceeded of request_limit_exceeded
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `TransactionConflictException of transaction_conflict_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_item_input ->
    ( delete_item_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConditionalCheckFailedException of conditional_check_failed_exception
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `ItemCollectionSizeLimitExceededException of item_collection_size_limit_exceeded_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ReplicatedWriteConflictException of replicated_write_conflict_exception
      | `RequestLimitExceeded of request_limit_exceeded
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `TransactionConflictException of transaction_conflict_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_item_input ->
    ( delete_item_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConditionalCheckFailedException of conditional_check_failed_exception
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `ItemCollectionSizeLimitExceededException of item_collection_size_limit_exceeded_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ReplicatedWriteConflictException of replicated_write_conflict_exception
      | `RequestLimitExceeded of request_limit_exceeded
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `TransactionConflictException of transaction_conflict_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes a single item in a table by primary key. You can perform a conditional delete operation \
   that deletes the item if it exists, or if it has an expected attribute value.\n\n\
  \ In addition to deleting an item, you can also return the item's attribute values in the same \
   operation, using the [ReturnValues] parameter.\n\
  \ \n\
  \  Unless you specify conditions, the [DeleteItem] is an idempotent operation; running it \
   multiple times on the same item or attribute does {i not} result in an error response.\n\
  \  \n\
  \   Conditional deletes are useful for deleting items only if specific conditions are met. If \
   those conditions are met, DynamoDB performs the delete. Otherwise, the item is not deleted.\n\
  \   "]

module DeleteResourcePolicy : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidEndpointException of invalid_endpoint_exception
    | `LimitExceededException of limit_exceeded_exception
    | `PolicyNotFoundException of policy_not_found_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_resource_policy_input ->
    ( delete_resource_policy_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `LimitExceededException of limit_exceeded_exception
      | `PolicyNotFoundException of policy_not_found_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_resource_policy_input ->
    ( delete_resource_policy_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `LimitExceededException of limit_exceeded_exception
      | `PolicyNotFoundException of policy_not_found_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes the resource-based policy attached to the resource, which can be a table or stream.\n\n\
  \  [DeleteResourcePolicy] is an idempotent operation; running it multiple times on the same \
   resource {i doesn't} result in an error response, unless you specify an [ExpectedRevisionId], \
   which will then return a [PolicyNotFoundException].\n\
  \ \n\
  \   To make sure that you don't inadvertently lock yourself out of your own resources, the root \
   principal in your Amazon Web Services account can perform [DeleteResourcePolicy] requests, even \
   if your resource-based policy explicitly denies the root principal's access. \n\
  \   \n\
  \       [DeleteResourcePolicy] is an asynchronous operation. If you issue a [GetResourcePolicy] \
   request immediately after running the [DeleteResourcePolicy] request, DynamoDB might still \
   return the deleted policy. This is because the policy for your resource might not have been \
   deleted yet. Wait for a few seconds, and then try the [GetResourcePolicy] request again.\n\
  \      \n\
  \       "]

module DeleteTable : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidEndpointException of invalid_endpoint_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_table_input ->
    ( delete_table_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_table_input ->
    ( delete_table_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "The [DeleteTable] operation deletes a table and all of its items. After a [DeleteTable] \
   request, the specified table is in the [DELETING] state until DynamoDB completes the deletion. \
   If the table is in the [ACTIVE] state, you can delete it. If a table is in [CREATING] or \
   [UPDATING] states, then DynamoDB returns a [ResourceInUseException]. If the specified table \
   does not exist, DynamoDB returns a [ResourceNotFoundException]. If table is already in the \
   [DELETING] state, no error is returned. \n\n\
  \  DynamoDB might continue to accept data read and write operations, such as [GetItem] and \
   [PutItem], on a table in the [DELETING] state until the table deletion is complete. For the \
   full list of table states, see \
   {{:https://docs.aws.amazon.com/amazondynamodb/latest/APIReference/API_TableDescription.html#DDB-Type-TableDescription-TableStatus}TableStatus}.\n\
  \  \n\
  \    When you delete a table, any indexes on that table are also deleted.\n\
  \    \n\
  \     If you have DynamoDB Streams enabled on the table, then the corresponding stream on that \
   table goes into the [DISABLED] state, and the stream is automatically deleted after 24 hours.\n\
  \     \n\
  \      Use the [DescribeTable] action to check the status of the table. \n\
  \      "]

module DescribeBackup : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BackupNotFoundException of backup_not_found_exception
    | `InternalServerError of internal_server_error
    | `InvalidEndpointException of invalid_endpoint_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_backup_input ->
    ( describe_backup_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BackupNotFoundException of backup_not_found_exception
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_backup_input ->
    ( describe_backup_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BackupNotFoundException of backup_not_found_exception
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Describes an existing backup of a table.\n\n\
  \ You can call [DescribeBackup] at a maximum rate of 10 times per second.\n\
  \ "]

module DescribeContinuousBackups : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidEndpointException of invalid_endpoint_exception
    | `TableNotFoundException of table_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_continuous_backups_input ->
    ( describe_continuous_backups_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `TableNotFoundException of table_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_continuous_backups_input ->
    ( describe_continuous_backups_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `TableNotFoundException of table_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Checks the status of continuous backups and point in time recovery on the specified table. \
   Continuous backups are [ENABLED] on all tables at table creation. If point in time recovery is \
   enabled, [PointInTimeRecoveryStatus] will be set to ENABLED.\n\n\
  \  After continuous backups and point in time recovery are enabled, you can restore to any point \
   in time within [EarliestRestorableDateTime] and [LatestRestorableDateTime]. \n\
  \ \n\
  \   [LatestRestorableDateTime] is typically 5 minutes before the current time. You can restore \
   your table to any point in time in the last 35 days. You can set the recovery period to any \
   value between 1 and 35 days. \n\
  \  \n\
  \   You can call [DescribeContinuousBackups] at a maximum rate of 10 times per second.\n\
  \   "]

module DescribeContributorInsights : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_contributor_insights_input ->
    ( describe_contributor_insights_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_contributor_insights_input ->
    ( describe_contributor_insights_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns information about contributor insights for a given table or global secondary index.\n"]

module DescribeEndpoints : sig
  val error_to_string : [ | Smaws_Lib.Protocols.AwsJson.error ] -> string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_endpoints_request ->
    (describe_endpoints_response, [> Smaws_Lib.Protocols.AwsJson.error ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_endpoints_request ->
    ( describe_endpoints_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns the regional endpoint information. For more information on policy permissions, please \
   see \
   {{:https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/inter-network-traffic-privacy.html#inter-network-traffic-DescribeEndpoints}Internetwork \
   traffic privacy}.\n"]

module DescribeExport : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ExportNotFoundException of export_not_found_exception
    | `InternalServerError of internal_server_error
    | `LimitExceededException of limit_exceeded_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_export_input ->
    ( describe_export_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ExportNotFoundException of export_not_found_exception
      | `InternalServerError of internal_server_error
      | `LimitExceededException of limit_exceeded_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_export_input ->
    ( describe_export_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ExportNotFoundException of export_not_found_exception
      | `InternalServerError of internal_server_error
      | `LimitExceededException of limit_exceeded_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Describes an existing table export.\n"]

module DescribeGlobalTable : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `GlobalTableNotFoundException of global_table_not_found_exception
    | `InternalServerError of internal_server_error
    | `InvalidEndpointException of invalid_endpoint_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_global_table_input ->
    ( describe_global_table_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `GlobalTableNotFoundException of global_table_not_found_exception
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_global_table_input ->
    ( describe_global_table_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `GlobalTableNotFoundException of global_table_not_found_exception
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns information about the specified global table.\n\n\
  \  This documentation is for version 2017.11.29 (Legacy) of global tables, which should be \
   avoided for new global tables. Customers should use \
   {{:https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/GlobalTables.html}Global \
   Tables version 2019.11.21 (Current)} when possible, because it provides greater flexibility, \
   higher efficiency, and consumes less write capacity than 2017.11.29 (Legacy).\n\
  \  \n\
  \   To determine which version you're using, see \
   {{:https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/globaltables.DetermineVersion.html}Determining \
   the global table version you are using}. To update existing global tables from version \
   2017.11.29 (Legacy) to version 2019.11.21 (Current), see \
   {{:https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/V2globaltables_upgrade.html}Upgrading \
   global tables}.\n\
  \   \n\
  \    "]

module DescribeGlobalTableSettings : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `GlobalTableNotFoundException of global_table_not_found_exception
    | `InternalServerError of internal_server_error
    | `InvalidEndpointException of invalid_endpoint_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_global_table_settings_input ->
    ( describe_global_table_settings_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `GlobalTableNotFoundException of global_table_not_found_exception
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_global_table_settings_input ->
    ( describe_global_table_settings_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `GlobalTableNotFoundException of global_table_not_found_exception
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Describes Region-specific settings for a global table.\n\n\
  \  This documentation is for version 2017.11.29 (Legacy) of global tables, which should be \
   avoided for new global tables. Customers should use \
   {{:https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/GlobalTables.html}Global \
   Tables version 2019.11.21 (Current)} when possible, because it provides greater flexibility, \
   higher efficiency, and consumes less write capacity than 2017.11.29 (Legacy).\n\
  \  \n\
  \   To determine which version you're using, see \
   {{:https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/globaltables.DetermineVersion.html}Determining \
   the global table version you are using}. To update existing global tables from version \
   2017.11.29 (Legacy) to version 2019.11.21 (Current), see \
   {{:https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/V2globaltables_upgrade.html}Upgrading \
   global tables}.\n\
  \   \n\
  \    "]

module DescribeImport : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error | `ImportNotFoundException of import_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_import_input ->
    ( describe_import_output,
      [> Smaws_Lib.Protocols.AwsJson.error | `ImportNotFoundException of import_not_found_exception ]
    )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_import_input ->
    ( describe_import_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error | `ImportNotFoundException of import_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc " Represents the properties of the import. \n"]

module DescribeKinesisStreamingDestination : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidEndpointException of invalid_endpoint_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_kinesis_streaming_destination_input ->
    ( describe_kinesis_streaming_destination_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_kinesis_streaming_destination_input ->
    ( describe_kinesis_streaming_destination_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Returns information about the status of Kinesis streaming.\n"]

module DescribeLimits : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidEndpointException of invalid_endpoint_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_limits_input ->
    ( describe_limits_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_limits_input ->
    ( describe_limits_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns the current provisioned-capacity quotas for your Amazon Web Services account in a \
   Region, both for the Region as a whole and for any one DynamoDB table that you create there.\n\n\
  \ When you establish an Amazon Web Services account, the account has initial quotas on the \
   maximum read capacity units and write capacity units that you can provision across all of your \
   DynamoDB tables in a given Region. Also, there are per-table quotas that apply when you create \
   a table there. For more information, see \
   {{:https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/Limits.html}Service, \
   Account, and Table Quotas} page in the {i Amazon DynamoDB Developer Guide}.\n\
  \ \n\
  \  Although you can increase these quotas by filing a case at \
   {{:https://console.aws.amazon.com/support/home#/}Amazon Web Services Support Center}, obtaining \
   the increase is not instantaneous. The [DescribeLimits] action lets you write code to compare \
   the capacity you are currently using to those quotas imposed by your account so that you have \
   enough time to apply for an increase before you hit a quota.\n\
  \  \n\
  \   For example, you could use one of the Amazon Web Services SDKs to do the following:\n\
  \   \n\
  \    {ol\n\
  \          {-  Call [DescribeLimits] for a particular Region to obtain your current account \
   quotas on provisioned capacity there.\n\
  \              \n\
  \               }\n\
  \          {-  Create a variable to hold the aggregate read capacity units provisioned for all \
   your tables in that Region, and one to hold the aggregate write capacity units. Zero them both.\n\
  \              \n\
  \               }\n\
  \          {-  Call [ListTables] to obtain a list of all your DynamoDB tables.\n\
  \              \n\
  \               }\n\
  \          {-  For each table name listed by [ListTables], do the following:\n\
  \              \n\
  \               {ul\n\
  \                     {-  Call [DescribeTable] with the table name.\n\
  \                         \n\
  \                          }\n\
  \                     {-  Use the data returned by [DescribeTable] to add the read capacity \
   units and write capacity units provisioned for the table itself to your variables.\n\
  \                         \n\
  \                          }\n\
  \                     {-  If the table has one or more global secondary indexes (GSIs), loop \
   over these GSIs and add their provisioned capacity values to your variables as well.\n\
  \                         \n\
  \                          }\n\
  \                     \n\
  \           }\n\
  \            }\n\
  \          {-  Report the account quotas for that Region returned by [DescribeLimits], along \
   with the total current provisioned capacity levels you have calculated.\n\
  \              \n\
  \               }\n\
  \          }\n\
  \   This will let you see whether you are getting close to your account-level quotas.\n\
  \   \n\
  \    The per-table quotas apply only when you are creating a new table. They restrict the sum of \
   the provisioned capacity of the new table itself and all its global secondary indexes.\n\
  \    \n\
  \     For existing tables and their GSIs, DynamoDB doesn't let you increase provisioned capacity \
   extremely rapidly, but the only quota that applies is that the aggregate provisioned capacity \
   over all your tables and GSIs cannot exceed either of the per-account quotas.\n\
  \     \n\
  \        [DescribeLimits] should only be called periodically. You can expect throttling errors \
   if you call it more than once in a minute.\n\
  \       \n\
  \         The [DescribeLimits] Request element has no content.\n\
  \         "]

module DescribeTable : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidEndpointException of invalid_endpoint_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_table_input ->
    ( describe_table_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_table_input ->
    ( describe_table_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns information about the table, including the current status of the table, when it was \
   created, the primary key schema, and any indexes on the table.\n\n\
  \  If you issue a [DescribeTable] request immediately after a [CreateTable] request, DynamoDB \
   might return a [ResourceNotFoundException]. This is because [DescribeTable] uses an eventually \
   consistent query, and the metadata for your table might not be available at that moment. Wait \
   for a few seconds, and then try the [DescribeTable] request again.\n\
  \  \n\
  \   "]

module DescribeTableReplicaAutoScaling : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_table_replica_auto_scaling_input ->
    ( describe_table_replica_auto_scaling_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_table_replica_auto_scaling_input ->
    ( describe_table_replica_auto_scaling_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Describes auto scaling settings across replicas of the global table at once.\n"]

module DescribeTimeToLive : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidEndpointException of invalid_endpoint_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_time_to_live_input ->
    ( describe_time_to_live_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_time_to_live_input ->
    ( describe_time_to_live_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Gives a description of the Time to Live (TTL) status on the specified table. \n"]

module DisableKinesisStreamingDestination : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidEndpointException of invalid_endpoint_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    kinesis_streaming_destination_input ->
    ( kinesis_streaming_destination_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    kinesis_streaming_destination_input ->
    ( kinesis_streaming_destination_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Stops replication from the DynamoDB table to the Kinesis data stream. This is done without \
   deleting either of the resources.\n"]

module EnableKinesisStreamingDestination : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidEndpointException of invalid_endpoint_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    kinesis_streaming_destination_input ->
    ( kinesis_streaming_destination_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    kinesis_streaming_destination_input ->
    ( kinesis_streaming_destination_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Starts table data replication to the specified Kinesis data stream at a timestamp chosen during \
   the enable workflow. If this operation doesn't return results immediately, use \
   DescribeKinesisStreamingDestination to check if streaming to the Kinesis data stream is ACTIVE.\n"]

module ExecuteStatement : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConditionalCheckFailedException of conditional_check_failed_exception
    | `DuplicateItemException of duplicate_item_exception
    | `InternalServerError of internal_server_error
    | `ItemCollectionSizeLimitExceededException of item_collection_size_limit_exceeded_exception
    | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
    | `RequestLimitExceeded of request_limit_exceeded
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `TransactionConflictException of transaction_conflict_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    execute_statement_input ->
    ( execute_statement_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConditionalCheckFailedException of conditional_check_failed_exception
      | `DuplicateItemException of duplicate_item_exception
      | `InternalServerError of internal_server_error
      | `ItemCollectionSizeLimitExceededException of item_collection_size_limit_exceeded_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `RequestLimitExceeded of request_limit_exceeded
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `TransactionConflictException of transaction_conflict_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    execute_statement_input ->
    ( execute_statement_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConditionalCheckFailedException of conditional_check_failed_exception
      | `DuplicateItemException of duplicate_item_exception
      | `InternalServerError of internal_server_error
      | `ItemCollectionSizeLimitExceededException of item_collection_size_limit_exceeded_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `RequestLimitExceeded of request_limit_exceeded
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `TransactionConflictException of transaction_conflict_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This operation allows you to perform reads and singleton writes on data stored in DynamoDB, \
   using PartiQL.\n\n\
  \ For PartiQL reads ([SELECT] statement), if the total number of processed items exceeds the \
   maximum dataset size limit of 1 MB, the read stops and results are returned to the user as a \
   [LastEvaluatedKey] value to continue the read in a subsequent operation. If the filter criteria \
   in [WHERE] clause does not match any data, the read will return an empty result set.\n\
  \ \n\
  \  A single [SELECT] statement response can return up to the maximum number of items (if using \
   the Limit parameter) or a maximum of 1 MB of data (and then apply any filtering to the results \
   using [WHERE] clause). If [LastEvaluatedKey] is present in the response, you need to paginate \
   the result set. If [NextToken] is present, you need to paginate the result set and include \
   [NextToken].\n\
  \  "]

module ExecuteTransaction : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
    | `InternalServerError of internal_server_error
    | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
    | `RequestLimitExceeded of request_limit_exceeded
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `TransactionCanceledException of transaction_canceled_exception
    | `TransactionInProgressException of transaction_in_progress_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    execute_transaction_input ->
    ( execute_transaction_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
      | `InternalServerError of internal_server_error
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `RequestLimitExceeded of request_limit_exceeded
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `TransactionCanceledException of transaction_canceled_exception
      | `TransactionInProgressException of transaction_in_progress_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    execute_transaction_input ->
    ( execute_transaction_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
      | `InternalServerError of internal_server_error
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `RequestLimitExceeded of request_limit_exceeded
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `TransactionCanceledException of transaction_canceled_exception
      | `TransactionInProgressException of transaction_in_progress_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This operation allows you to perform transactional reads or writes on data stored in DynamoDB, \
   using PartiQL.\n\n\
  \  The entire transaction must consist of either read statements or write statements, you cannot \
   mix both in one transaction. The EXISTS function is an exception and can be used to check the \
   condition of specific attributes of the item in a similar manner to [ConditionCheck] in the \
   {{:https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/transaction-apis.html#transaction-apis-txwriteitems}TransactWriteItems} \
   API.\n\
  \  \n\
  \   "]

module ExportTableToPointInTime : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ExportConflictException of export_conflict_exception
    | `InternalServerError of internal_server_error
    | `InvalidExportTimeException of invalid_export_time_exception
    | `LimitExceededException of limit_exceeded_exception
    | `PointInTimeRecoveryUnavailableException of point_in_time_recovery_unavailable_exception
    | `TableNotFoundException of table_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    export_table_to_point_in_time_input ->
    ( export_table_to_point_in_time_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ExportConflictException of export_conflict_exception
      | `InternalServerError of internal_server_error
      | `InvalidExportTimeException of invalid_export_time_exception
      | `LimitExceededException of limit_exceeded_exception
      | `PointInTimeRecoveryUnavailableException of point_in_time_recovery_unavailable_exception
      | `TableNotFoundException of table_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    export_table_to_point_in_time_input ->
    ( export_table_to_point_in_time_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ExportConflictException of export_conflict_exception
      | `InternalServerError of internal_server_error
      | `InvalidExportTimeException of invalid_export_time_exception
      | `LimitExceededException of limit_exceeded_exception
      | `PointInTimeRecoveryUnavailableException of point_in_time_recovery_unavailable_exception
      | `TableNotFoundException of table_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Exports table data to an S3 bucket. The table must have point in time recovery enabled, and you \
   can export data from any time within the point in time recovery window.\n"]

module GetItem : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidEndpointException of invalid_endpoint_exception
    | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
    | `RequestLimitExceeded of request_limit_exceeded
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_item_input ->
    ( get_item_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `RequestLimitExceeded of request_limit_exceeded
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_item_input ->
    ( get_item_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `RequestLimitExceeded of request_limit_exceeded
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "The [GetItem] operation returns a set of attributes for the item with the given primary key. If \
   there is no matching item, [GetItem] does not return any data and there will be no [Item] \
   element in the response.\n\n\
  \  [GetItem] provides an eventually consistent read by default. If your application requires a \
   strongly consistent read, set [ConsistentRead] to [true]. Although a strongly consistent read \
   might take more time than an eventually consistent read, it always returns the last updated \
   value.\n\
  \ "]

module GetResourcePolicy : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidEndpointException of invalid_endpoint_exception
    | `PolicyNotFoundException of policy_not_found_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_resource_policy_input ->
    ( get_resource_policy_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `PolicyNotFoundException of policy_not_found_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_resource_policy_input ->
    ( get_resource_policy_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `PolicyNotFoundException of policy_not_found_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns the resource-based policy document attached to the resource, which can be a table or \
   stream, in JSON format.\n\n\
  \  [GetResourcePolicy] follows an \
   {{:https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/HowItWorks.ReadConsistency.html} \
   {i eventually consistent} } model. The following list describes the outcomes when you issue the \
   [GetResourcePolicy] request immediately after issuing another request:\n\
  \ \n\
  \  {ul\n\
  \        {-  If you issue a [GetResourcePolicy] request immediately after a [PutResourcePolicy] \
   request, DynamoDB might return a [PolicyNotFoundException].\n\
  \            \n\
  \             }\n\
  \        {-  If you issue a [GetResourcePolicy]request immediately after a \
   [DeleteResourcePolicy] request, DynamoDB might return the policy that was present before the \
   deletion request.\n\
  \            \n\
  \             }\n\
  \        {-  If you issue a [GetResourcePolicy] request immediately after a [CreateTable] \
   request, which includes a resource-based policy, DynamoDB might return a \
   [ResourceNotFoundException] or a [PolicyNotFoundException].\n\
  \            \n\
  \             }\n\
  \        }\n\
  \   Because [GetResourcePolicy] uses an {i eventually consistent} query, the metadata for your \
   policy or table might not be available at that moment. Wait for a few seconds, and then retry \
   the [GetResourcePolicy] request.\n\
  \   \n\
  \    After a [GetResourcePolicy] request returns a policy created using the [PutResourcePolicy] \
   request, the policy will be applied in the authorization of requests to the resource. Because \
   this process is eventually consistent, it will take some time to apply the policy to all \
   requests to a resource. Policies that you attach while creating a table using the [CreateTable] \
   request will always be applied to all requests for that table.\n\
  \    "]

module ImportTable : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ImportConflictException of import_conflict_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceInUseException of resource_in_use_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    import_table_input ->
    ( import_table_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ImportConflictException of import_conflict_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceInUseException of resource_in_use_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    import_table_input ->
    ( import_table_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ImportConflictException of import_conflict_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceInUseException of resource_in_use_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc " Imports table data from an S3 bucket. \n"]

module ListBackups : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidEndpointException of invalid_endpoint_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_backups_input ->
    ( list_backups_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_backups_input ->
    ( list_backups_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "List DynamoDB backups that are associated with an Amazon Web Services account and weren't made \
   with Amazon Web Services Backup. To list these backups for a given table, specify [TableName]. \
   [ListBackups] returns a paginated list of results with at most 1 MB worth of items in a page. \
   You can also specify a maximum number of entries to be returned in a page.\n\n\
  \ In the request, start time is inclusive, but end time is exclusive. Note that these boundaries \
   are for the time at which the original backup was requested.\n\
  \ \n\
  \  You can call [ListBackups] a maximum of five times per second.\n\
  \  \n\
  \   If you want to retrieve the complete list of backups made with Amazon Web Services Backup, \
   use the \
   {{:https://docs.aws.amazon.com/aws-backup/latest/devguide/API_ListBackupJobs.html}Amazon Web \
   Services Backup list API.} \n\
  \   "]

module ListContributorInsights : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_contributor_insights_input ->
    ( list_contributor_insights_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_contributor_insights_input ->
    ( list_contributor_insights_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a list of ContributorInsightsSummary for a table and all its global secondary indexes.\n"]

module ListExports : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `LimitExceededException of limit_exceeded_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_exports_input ->
    ( list_exports_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `LimitExceededException of limit_exceeded_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_exports_input ->
    ( list_exports_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `LimitExceededException of limit_exceeded_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Lists completed exports within the past 90 days, in reverse alphanumeric order of [ExportArn].\n"]

module ListGlobalTables : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidEndpointException of invalid_endpoint_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_global_tables_input ->
    ( list_global_tables_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_global_tables_input ->
    ( list_global_tables_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Lists all global tables that have a replica in the specified Region.\n\n\
  \  This documentation is for version 2017.11.29 (Legacy) of global tables, which should be \
   avoided for new global tables. Customers should use \
   {{:https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/GlobalTables.html}Global \
   Tables version 2019.11.21 (Current)} when possible, because it provides greater flexibility, \
   higher efficiency, and consumes less write capacity than 2017.11.29 (Legacy).\n\
  \  \n\
  \   To determine which version you're using, see \
   {{:https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/globaltables.DetermineVersion.html}Determining \
   the global table version you are using}. To update existing global tables from version \
   2017.11.29 (Legacy) to version 2019.11.21 (Current), see \
   {{:https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/V2globaltables_upgrade.html}Upgrading \
   global tables}.\n\
  \   \n\
  \    "]

module ListImports : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error | `LimitExceededException of limit_exceeded_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_imports_input ->
    ( list_imports_output,
      [> Smaws_Lib.Protocols.AwsJson.error | `LimitExceededException of limit_exceeded_exception ]
    )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_imports_input ->
    ( list_imports_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error | `LimitExceededException of limit_exceeded_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc " Lists completed imports within the past 90 days. \n"]

module ListTables : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidEndpointException of invalid_endpoint_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_tables_input ->
    ( list_tables_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_tables_input ->
    ( list_tables_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns an array of table names associated with the current account and endpoint. The output \
   from [ListTables] is paginated, with each page returning a maximum of 100 table names.\n"]

module ListTagsOfResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidEndpointException of invalid_endpoint_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_tags_of_resource_input ->
    ( list_tags_of_resource_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_tags_of_resource_input ->
    ( list_tags_of_resource_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "List all tags on an Amazon DynamoDB resource. You can call ListTagsOfResource up to 10 times \
   per second, per account.\n\n\
  \ For an overview on tagging DynamoDB resources, see \
   {{:https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/Tagging.html}Tagging for \
   DynamoDB} in the {i Amazon DynamoDB Developer Guide}.\n\
  \ "]

module PutItem : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConditionalCheckFailedException of conditional_check_failed_exception
    | `InternalServerError of internal_server_error
    | `InvalidEndpointException of invalid_endpoint_exception
    | `ItemCollectionSizeLimitExceededException of item_collection_size_limit_exceeded_exception
    | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
    | `ReplicatedWriteConflictException of replicated_write_conflict_exception
    | `RequestLimitExceeded of request_limit_exceeded
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `TransactionConflictException of transaction_conflict_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    put_item_input ->
    ( put_item_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConditionalCheckFailedException of conditional_check_failed_exception
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `ItemCollectionSizeLimitExceededException of item_collection_size_limit_exceeded_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ReplicatedWriteConflictException of replicated_write_conflict_exception
      | `RequestLimitExceeded of request_limit_exceeded
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `TransactionConflictException of transaction_conflict_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    put_item_input ->
    ( put_item_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConditionalCheckFailedException of conditional_check_failed_exception
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `ItemCollectionSizeLimitExceededException of item_collection_size_limit_exceeded_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ReplicatedWriteConflictException of replicated_write_conflict_exception
      | `RequestLimitExceeded of request_limit_exceeded
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `TransactionConflictException of transaction_conflict_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates a new item, or replaces an old item with a new item. If an item that has the same \
   primary key as the new item already exists in the specified table, the new item completely \
   replaces the existing item. You can perform a conditional put operation (add a new item if one \
   with the specified primary key doesn't exist), or replace an existing item if it has certain \
   attribute values. You can return the item's attribute values in the same operation, using the \
   [ReturnValues] parameter.\n\n\
  \ When you add an item, the primary key attributes are the only required attributes. \n\
  \ \n\
  \  Empty String and Binary attribute values are allowed. Attribute values of type String and \
   Binary must have a length greater than zero if the attribute is used as a key attribute for a \
   table or index. Set type attributes cannot be empty. \n\
  \  \n\
  \   Invalid Requests with empty values will be rejected with a [ValidationException] exception.\n\
  \   \n\
  \     To prevent a new item from replacing an existing item, use a conditional expression that \
   contains the [attribute_not_exists] function with the name of the attribute being used as the \
   partition key for the table. Since every record must contain that attribute, the \
   [attribute_not_exists] function will only succeed if no matching item exists.\n\
  \     \n\
  \        To determine whether [PutItem] overwrote an existing item, use [ReturnValues] set to \
   [ALL_OLD]. If the response includes the [Attributes] element, an existing item was overwritten.\n\
  \        \n\
  \          For more information about [PutItem], see \
   {{:https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/WorkingWithItems.html}Working \
   with Items} in the {i Amazon DynamoDB Developer Guide}.\n\
  \          "]

module PutResourcePolicy : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidEndpointException of invalid_endpoint_exception
    | `LimitExceededException of limit_exceeded_exception
    | `PolicyNotFoundException of policy_not_found_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    put_resource_policy_input ->
    ( put_resource_policy_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `LimitExceededException of limit_exceeded_exception
      | `PolicyNotFoundException of policy_not_found_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    put_resource_policy_input ->
    ( put_resource_policy_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `LimitExceededException of limit_exceeded_exception
      | `PolicyNotFoundException of policy_not_found_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Attaches a resource-based policy document to the resource, which can be a table or stream. When \
   you attach a resource-based policy using this API, the policy application is \
   {{:https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/HowItWorks.ReadConsistency.html} \
   {i eventually consistent} }.\n\n\
  \  [PutResourcePolicy] is an idempotent operation; running it multiple times on the same \
   resource using the same policy document will return the same revision ID. If you specify an \
   [ExpectedRevisionId] that doesn't match the current policy's [RevisionId], the \
   [PolicyNotFoundException] will be returned.\n\
  \ \n\
  \    [PutResourcePolicy] is an asynchronous operation. If you issue a [GetResourcePolicy] \
   request immediately after a [PutResourcePolicy] request, DynamoDB might return your previous \
   policy, if there was one, or return the [PolicyNotFoundException]. This is because \
   [GetResourcePolicy] uses an eventually consistent query, and the metadata for your policy or \
   table might not be available at that moment. Wait for a few seconds, and then try the \
   [GetResourcePolicy] request again.\n\
  \   \n\
  \    "]

module Query : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidEndpointException of invalid_endpoint_exception
    | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
    | `RequestLimitExceeded of request_limit_exceeded
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    query_input ->
    ( query_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `RequestLimitExceeded of request_limit_exceeded
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    query_input ->
    ( query_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `RequestLimitExceeded of request_limit_exceeded
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "You must provide the name of the partition key attribute and a single value for that attribute. \
   [Query] returns all items with that partition key value. Optionally, you can provide a sort key \
   attribute and use a comparison operator to refine the search results.\n\n\
  \ Use the [KeyConditionExpression] parameter to provide a specific value for the partition key. \
   The [Query] operation will return all of the items from the table or index with that partition \
   key value. You can optionally narrow the scope of the [Query] operation by specifying a sort \
   key value and a comparison operator in [KeyConditionExpression]. To further refine the [Query] \
   results, you can optionally provide a [FilterExpression]. A [FilterExpression] determines which \
   items within the results should be returned to you. All of the other results are discarded. \n\
  \ \n\
  \   A [Query] operation always returns a result set. If no matching items are found, the result \
   set will be empty. Queries that do not return results consume the minimum number of read \
   capacity units for that type of read operation. \n\
  \  \n\
  \     DynamoDB calculates the number of read capacity units consumed based on item size, not on \
   the amount of data that is returned to an application. The number of capacity units consumed \
   will be the same whether you request all of the attributes (the default behavior) or just some \
   of them (using a projection expression). The number will also be the same whether or not you \
   use a [FilterExpression]. \n\
  \    \n\
  \       [Query] results are always sorted by the sort key value. If the data type of the sort \
   key is Number, the results are returned in numeric order; otherwise, the results are returned \
   in order of UTF-8 bytes. By default, the sort order is ascending. To reverse the order, set the \
   [ScanIndexForward] parameter to false. \n\
  \      \n\
  \        A single [Query] operation will read up to the maximum number of items set (if using \
   the [Limit] parameter) or a maximum of 1 MB of data and then apply any filtering to the results \
   using [FilterExpression]. If [LastEvaluatedKey] is present in the response, you will need to \
   paginate the result set. For more information, see \
   {{:https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/Query.html#Query.Pagination}Paginating \
   the Results} in the {i Amazon DynamoDB Developer Guide}. \n\
  \       \n\
  \         [FilterExpression] is applied after a [Query] finishes, but before the results are \
   returned. A [FilterExpression] cannot contain partition key or sort key attributes. You need to \
   specify those attributes in the [KeyConditionExpression]. \n\
  \        \n\
  \           A [Query] operation can return an empty result set and a [LastEvaluatedKey] if all \
   the items read for the page of results are filtered out. \n\
  \          \n\
  \            You can query a table, a local secondary index, or a global secondary index. For a \
   query on a table or on a local secondary index, you can set the [ConsistentRead] parameter to \
   [true] and obtain a strongly consistent result. Global secondary indexes support eventually \
   consistent reads only, so do not specify [ConsistentRead] when querying a global secondary \
   index.\n\
  \            "]

module RestoreTableFromBackup : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BackupInUseException of backup_in_use_exception
    | `BackupNotFoundException of backup_not_found_exception
    | `InternalServerError of internal_server_error
    | `InvalidEndpointException of invalid_endpoint_exception
    | `LimitExceededException of limit_exceeded_exception
    | `TableAlreadyExistsException of table_already_exists_exception
    | `TableInUseException of table_in_use_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    restore_table_from_backup_input ->
    ( restore_table_from_backup_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BackupInUseException of backup_in_use_exception
      | `BackupNotFoundException of backup_not_found_exception
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `LimitExceededException of limit_exceeded_exception
      | `TableAlreadyExistsException of table_already_exists_exception
      | `TableInUseException of table_in_use_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    restore_table_from_backup_input ->
    ( restore_table_from_backup_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BackupInUseException of backup_in_use_exception
      | `BackupNotFoundException of backup_not_found_exception
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `LimitExceededException of limit_exceeded_exception
      | `TableAlreadyExistsException of table_already_exists_exception
      | `TableInUseException of table_in_use_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates a new table from an existing backup. Any number of users can execute up to 50 \
   concurrent restores (any type of restore) in a given account. \n\n\
  \ You can call [RestoreTableFromBackup] at a maximum rate of 10 times per second.\n\
  \ \n\
  \  You must manually set up the following on the restored table:\n\
  \  \n\
  \   {ul\n\
  \         {-  Auto scaling policies\n\
  \             \n\
  \              }\n\
  \         {-  IAM policies\n\
  \             \n\
  \              }\n\
  \         {-  Amazon CloudWatch metrics and alarms\n\
  \             \n\
  \              }\n\
  \         {-  Tags\n\
  \             \n\
  \              }\n\
  \         {-  Stream settings\n\
  \             \n\
  \              }\n\
  \         {-  Time to Live (TTL) settings\n\
  \             \n\
  \              }\n\
  \         }\n\
  \  "]

module RestoreTableToPointInTime : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidEndpointException of invalid_endpoint_exception
    | `InvalidRestoreTimeException of invalid_restore_time_exception
    | `LimitExceededException of limit_exceeded_exception
    | `PointInTimeRecoveryUnavailableException of point_in_time_recovery_unavailable_exception
    | `TableAlreadyExistsException of table_already_exists_exception
    | `TableInUseException of table_in_use_exception
    | `TableNotFoundException of table_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    restore_table_to_point_in_time_input ->
    ( restore_table_to_point_in_time_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `InvalidRestoreTimeException of invalid_restore_time_exception
      | `LimitExceededException of limit_exceeded_exception
      | `PointInTimeRecoveryUnavailableException of point_in_time_recovery_unavailable_exception
      | `TableAlreadyExistsException of table_already_exists_exception
      | `TableInUseException of table_in_use_exception
      | `TableNotFoundException of table_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    restore_table_to_point_in_time_input ->
    ( restore_table_to_point_in_time_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `InvalidRestoreTimeException of invalid_restore_time_exception
      | `LimitExceededException of limit_exceeded_exception
      | `PointInTimeRecoveryUnavailableException of point_in_time_recovery_unavailable_exception
      | `TableAlreadyExistsException of table_already_exists_exception
      | `TableInUseException of table_in_use_exception
      | `TableNotFoundException of table_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Restores the specified table to the specified point in time within [EarliestRestorableDateTime] \
   and [LatestRestorableDateTime]. You can restore your table to any point in time in the last 35 \
   days. You can set the recovery period to any value between 1 and 35 days. Any number of users \
   can execute up to 50 concurrent restores (any type of restore) in a given account. \n\n\
  \ When you restore using point in time recovery, DynamoDB restores your table data to the state \
   based on the selected date and time (day:hour:minute:second) to a new table. \n\
  \ \n\
  \  Along with data, the following are also included on the new restored table using point in \
   time recovery: \n\
  \  \n\
  \   {ul\n\
  \         {-  Global secondary indexes (GSIs)\n\
  \             \n\
  \              }\n\
  \         {-  Local secondary indexes (LSIs)\n\
  \             \n\
  \              }\n\
  \         {-  Provisioned read and write capacity\n\
  \             \n\
  \              }\n\
  \         {-  Encryption settings\n\
  \             \n\
  \                All these settings come from the current settings of the source table at the \
   time of restore. \n\
  \               \n\
  \                 }\n\
  \         }\n\
  \   You must manually set up the following on the restored table:\n\
  \   \n\
  \    {ul\n\
  \          {-  Auto scaling policies\n\
  \              \n\
  \               }\n\
  \          {-  IAM policies\n\
  \              \n\
  \               }\n\
  \          {-  Amazon CloudWatch metrics and alarms\n\
  \              \n\
  \               }\n\
  \          {-  Tags\n\
  \              \n\
  \               }\n\
  \          {-  Stream settings\n\
  \              \n\
  \               }\n\
  \          {-  Time to Live (TTL) settings\n\
  \              \n\
  \               }\n\
  \          {-  Point in time recovery settings\n\
  \              \n\
  \               }\n\
  \          }\n\
  \  "]

module Scan : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidEndpointException of invalid_endpoint_exception
    | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
    | `RequestLimitExceeded of request_limit_exceeded
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    scan_input ->
    ( scan_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `RequestLimitExceeded of request_limit_exceeded
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    scan_input ->
    ( scan_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `RequestLimitExceeded of request_limit_exceeded
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "The [Scan] operation returns one or more items and item attributes by accessing every item in a \
   table or a secondary index. To have DynamoDB return fewer items, you can provide a \
   [FilterExpression] operation.\n\n\
  \ If the total size of scanned items exceeds the maximum dataset size limit of 1 MB, the scan \
   completes and results are returned to the user. The [LastEvaluatedKey] value is also returned \
   and the requestor can use the [LastEvaluatedKey] to continue the scan in a subsequent \
   operation. Each scan response also includes number of items that were scanned (ScannedCount) as \
   part of the request. If using a [FilterExpression], a scan result can result in no items \
   meeting the criteria and the [Count] will result in zero. If you did not use a \
   [FilterExpression] in the scan request, then [Count] is the same as [ScannedCount].\n\
  \ \n\
  \    [Count] and [ScannedCount] only return the count of items specific to a single scan request \
   and, unless the table is less than 1MB, do not represent the total number of items in the \
   table. \n\
  \   \n\
  \     A single [Scan] operation first reads up to the maximum number of items set (if using the \
   [Limit] parameter) or a maximum of 1 MB of data and then applies any filtering to the results \
   if a [FilterExpression] is provided. If [LastEvaluatedKey] is present in the response, \
   pagination is required to complete the full table scan. For more information, see \
   {{:https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/Scan.html#Scan.Pagination}Paginating \
   the Results} in the {i Amazon DynamoDB Developer Guide}.\n\
  \     \n\
  \       [Scan] operations proceed sequentially; however, for faster performance on a large table \
   or secondary index, applications can request a parallel [Scan] operation by providing the \
   [Segment] and [TotalSegments] parameters. For more information, see \
   {{:https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/Scan.html#Scan.ParallelScan}Parallel \
   Scan} in the {i Amazon DynamoDB Developer Guide}.\n\
  \      \n\
  \       By default, a [Scan] uses eventually consistent reads when accessing the items in a \
   table. Therefore, the results from an eventually consistent [Scan] may not include the latest \
   item changes at the time the scan iterates through each item in the table. If you require a \
   strongly consistent read of each item as the scan iterates through the items in the table, you \
   can set the [ConsistentRead] parameter to true. Strong consistency only relates to the \
   consistency of the read at the item level.\n\
  \       \n\
  \          DynamoDB does not provide snapshot isolation for a scan operation when the \
   [ConsistentRead] parameter is set to true. Thus, a DynamoDB scan operation does not guarantee \
   that all reads in a scan see a consistent snapshot of the table when the scan operation was \
   requested. \n\
  \         \n\
  \          "]

module TagResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidEndpointException of invalid_endpoint_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    tag_resource_input ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    tag_resource_input ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Associate a set of tags with an Amazon DynamoDB resource. You can then activate these \
   user-defined tags so that they appear on the Billing and Cost Management console for cost \
   allocation tracking. You can call TagResource up to five times per second, per account. \n\n\
  \ {ul\n\
  \       {-   [TagResource] is an asynchronous operation. If you issue a [ListTagsOfResource] \
   request immediately after a [TagResource] request, DynamoDB might return your previous tag set, \
   if there was one, or an empty tag set. This is because [ListTagsOfResource] uses an eventually \
   consistent query, and the metadata for your tags or table might not be available at that \
   moment. Wait for a few seconds, and then try the [ListTagsOfResource] request again.\n\
  \           \n\
  \            }\n\
  \       {-  The application or removal of tags using [TagResource] and [UntagResource] APIs is \
   eventually consistent. [ListTagsOfResource] API will only reflect the changes after a few \
   seconds.\n\
  \           \n\
  \            }\n\
  \       }\n\
  \   For an overview on tagging DynamoDB resources, see \
   {{:https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/Tagging.html}Tagging for \
   DynamoDB} in the {i Amazon DynamoDB Developer Guide}.\n\
  \   "]

module TransactGetItems : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidEndpointException of invalid_endpoint_exception
    | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
    | `RequestLimitExceeded of request_limit_exceeded
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `TransactionCanceledException of transaction_canceled_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    transact_get_items_input ->
    ( transact_get_items_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `RequestLimitExceeded of request_limit_exceeded
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `TransactionCanceledException of transaction_canceled_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    transact_get_items_input ->
    ( transact_get_items_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `RequestLimitExceeded of request_limit_exceeded
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `TransactionCanceledException of transaction_canceled_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  " [TransactGetItems] is a synchronous operation that atomically retrieves multiple items from \
   one or more tables (but not from indexes) in a single account and Region. A [TransactGetItems] \
   call can contain up to 100 [TransactGetItem] objects, each of which contains a [Get] structure \
   that specifies an item to retrieve from a table in the account and Region. A call to \
   [TransactGetItems] cannot retrieve items from tables in more than one Amazon Web Services \
   account or Region. The aggregate size of the items in the transaction cannot exceed 4 MB.\n\n\
  \ DynamoDB rejects the entire [TransactGetItems] request if any of the following is true:\n\
  \ \n\
  \  {ul\n\
  \        {-  A conflicting operation is in the process of updating an item to be read.\n\
  \            \n\
  \             }\n\
  \        {-  There is insufficient provisioned capacity for the transaction to be completed.\n\
  \            \n\
  \             }\n\
  \        {-  There is a user error, such as an invalid data format.\n\
  \            \n\
  \             }\n\
  \        {-  The aggregate size of the items in the transaction exceeded 4 MB.\n\
  \            \n\
  \             }\n\
  \        }\n\
  \  "]

module TransactWriteItems : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
    | `InternalServerError of internal_server_error
    | `InvalidEndpointException of invalid_endpoint_exception
    | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
    | `RequestLimitExceeded of request_limit_exceeded
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `TransactionCanceledException of transaction_canceled_exception
    | `TransactionInProgressException of transaction_in_progress_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    transact_write_items_input ->
    ( transact_write_items_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `RequestLimitExceeded of request_limit_exceeded
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `TransactionCanceledException of transaction_canceled_exception
      | `TransactionInProgressException of transaction_in_progress_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    transact_write_items_input ->
    ( transact_write_items_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `RequestLimitExceeded of request_limit_exceeded
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `TransactionCanceledException of transaction_canceled_exception
      | `TransactionInProgressException of transaction_in_progress_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  " [TransactWriteItems] is a synchronous write operation that groups up to 100 action requests. \
   These actions can target items in different tables, but not in different Amazon Web Services \
   accounts or Regions, and no two actions can target the same item. For example, you cannot both \
   [ConditionCheck] and [Update] the same item. The aggregate size of the items in the transaction \
   cannot exceed 4 MB.\n\n\
  \ The actions are completed atomically so that either all of them succeed, or all of them fail. \
   They are defined by the following objects:\n\
  \ \n\
  \  {ul\n\
  \        {-   [Put] \194\160\226\128\148 \194\160 Initiates a [PutItem] operation to write a new \
   item. This structure specifies the primary key of the item to be written, the name of the table \
   to write it in, an optional condition expression that must be satisfied for the write to \
   succeed, a list of the item's attributes, and a field indicating whether to retrieve the item's \
   attributes if the condition is not met.\n\
  \            \n\
  \             }\n\
  \        {-   [Update] \194\160\226\128\148 \194\160 Initiates an [UpdateItem] operation to \
   update an existing item. This structure specifies the primary key of the item to be updated, \
   the name of the table where it resides, an optional condition expression that must be satisfied \
   for the update to succeed, an expression that defines one or more attributes to be updated, and \
   a field indicating whether to retrieve the item's attributes if the condition is not met.\n\
  \            \n\
  \             }\n\
  \        {-   [Delete] \194\160\226\128\148 \194\160 Initiates a [DeleteItem] operation to \
   delete an existing item. This structure specifies the primary key of the item to be deleted, \
   the name of the table where it resides, an optional condition expression that must be satisfied \
   for the deletion to succeed, and a field indicating whether to retrieve the item's attributes \
   if the condition is not met.\n\
  \            \n\
  \             }\n\
  \        {-   [ConditionCheck] \194\160\226\128\148 \194\160 Applies a condition to an item that \
   is not being modified by the transaction. This structure specifies the primary key of the item \
   to be checked, the name of the table where it resides, a condition expression that must be \
   satisfied for the transaction to succeed, and a field indicating whether to retrieve the item's \
   attributes if the condition is not met.\n\
  \            \n\
  \             }\n\
  \        }\n\
  \   DynamoDB rejects the entire [TransactWriteItems] request if any of the following is true:\n\
  \   \n\
  \    {ul\n\
  \          {-  A condition in one of the condition expressions is not met.\n\
  \              \n\
  \               }\n\
  \          {-  An ongoing operation is in the process of updating the same item.\n\
  \              \n\
  \               }\n\
  \          {-  There is insufficient provisioned capacity for the transaction to be completed.\n\
  \              \n\
  \               }\n\
  \          {-  An item size becomes too large (bigger than 400 KB), a local secondary index \
   (LSI) becomes too large, or a similar validation error occurs because of changes made by the \
   transaction.\n\
  \              \n\
  \               }\n\
  \          {-  The aggregate size of the items in the transaction exceeds 4 MB.\n\
  \              \n\
  \               }\n\
  \          {-  There is a user error, such as an invalid data format.\n\
  \              \n\
  \               }\n\
  \          }\n\
  \  "]

module UntagResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidEndpointException of invalid_endpoint_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    untag_resource_input ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    untag_resource_input ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Removes the association of tags from an Amazon DynamoDB resource. You can call [UntagResource] \
   up to five times per second, per account. \n\n\
  \ {ul\n\
  \       {-   [UntagResource] is an asynchronous operation. If you issue a [ListTagsOfResource] \
   request immediately after an [UntagResource] request, DynamoDB might return your previous tag \
   set, if there was one, or an empty tag set. This is because [ListTagsOfResource] uses an \
   eventually consistent query, and the metadata for your tags or table might not be available at \
   that moment. Wait for a few seconds, and then try the [ListTagsOfResource] request again.\n\
  \           \n\
  \            }\n\
  \       {-  The application or removal of tags using [TagResource] and [UntagResource] APIs is \
   eventually consistent. [ListTagsOfResource] API will only reflect the changes after a few \
   seconds.\n\
  \           \n\
  \            }\n\
  \       }\n\
  \   For an overview on tagging DynamoDB resources, see \
   {{:https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/Tagging.html}Tagging for \
   DynamoDB} in the {i Amazon DynamoDB Developer Guide}.\n\
  \   "]

module UpdateContinuousBackups : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ContinuousBackupsUnavailableException of continuous_backups_unavailable_exception
    | `InternalServerError of internal_server_error
    | `InvalidEndpointException of invalid_endpoint_exception
    | `TableNotFoundException of table_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_continuous_backups_input ->
    ( update_continuous_backups_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ContinuousBackupsUnavailableException of continuous_backups_unavailable_exception
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `TableNotFoundException of table_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_continuous_backups_input ->
    ( update_continuous_backups_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ContinuousBackupsUnavailableException of continuous_backups_unavailable_exception
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `TableNotFoundException of table_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  " [UpdateContinuousBackups] enables or disables point in time recovery for the specified table. \
   A successful [UpdateContinuousBackups] call returns the current [ContinuousBackupsDescription]. \
   Continuous backups are [ENABLED] on all tables at table creation. If point in time recovery is \
   enabled, [PointInTimeRecoveryStatus] will be set to ENABLED.\n\n\
  \  Once continuous backups and point in time recovery are enabled, you can restore to any point \
   in time within [EarliestRestorableDateTime] and [LatestRestorableDateTime]. \n\
  \ \n\
  \   [LatestRestorableDateTime] is typically 5 minutes before the current time. You can restore \
   your table to any point in time in the last 35 days. You can set the [RecoveryPeriodInDays] to \
   any value between 1 and 35 days.\n\
  \  "]

module UpdateContributorInsights : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_contributor_insights_input ->
    ( update_contributor_insights_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_contributor_insights_input ->
    ( update_contributor_insights_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Updates the status for contributor insights for a specific table or index. CloudWatch \
   Contributor Insights for DynamoDB graphs display the partition key and (if applicable) sort key \
   of frequently accessed items and frequently throttled items in plaintext. If you require the \
   use of Amazon Web Services Key Management Service (KMS) to encrypt this table\226\128\153s \
   partition key and sort key data with an Amazon Web Services managed key or customer managed \
   key, you should not enable CloudWatch Contributor Insights for DynamoDB for this table.\n"]

module UpdateGlobalTable : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `GlobalTableNotFoundException of global_table_not_found_exception
    | `InternalServerError of internal_server_error
    | `InvalidEndpointException of invalid_endpoint_exception
    | `ReplicaAlreadyExistsException of replica_already_exists_exception
    | `ReplicaNotFoundException of replica_not_found_exception
    | `TableNotFoundException of table_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_global_table_input ->
    ( update_global_table_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `GlobalTableNotFoundException of global_table_not_found_exception
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `ReplicaAlreadyExistsException of replica_already_exists_exception
      | `ReplicaNotFoundException of replica_not_found_exception
      | `TableNotFoundException of table_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_global_table_input ->
    ( update_global_table_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `GlobalTableNotFoundException of global_table_not_found_exception
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `ReplicaAlreadyExistsException of replica_already_exists_exception
      | `ReplicaNotFoundException of replica_not_found_exception
      | `TableNotFoundException of table_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Adds or removes replicas in the specified global table. The global table must already exist to \
   be able to use this operation. Any replica to be added must be empty, have the same name as the \
   global table, have the same key schema, have DynamoDB Streams enabled, and have the same \
   provisioned and maximum write capacity units.\n\n\
  \  This documentation is for version 2017.11.29 (Legacy) of global tables, which should be \
   avoided for new global tables. Customers should use \
   {{:https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/GlobalTables.html}Global \
   Tables version 2019.11.21 (Current)} when possible, because it provides greater flexibility, \
   higher efficiency, and consumes less write capacity than 2017.11.29 (Legacy).\n\
  \  \n\
  \   To determine which version you're using, see \
   {{:https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/globaltables.DetermineVersion.html}Determining \
   the global table version you are using}. To update existing global tables from version \
   2017.11.29 (Legacy) to version 2019.11.21 (Current), see \
   {{:https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/V2globaltables_upgrade.html}Upgrading \
   global tables}.\n\
  \   \n\
  \       If you are using global tables \
   {{:https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/GlobalTables.html}Version \
   2019.11.21} (Current) you can use \
   {{:https://docs.aws.amazon.com/amazondynamodb/latest/APIReference/API_UpdateTable.html}UpdateTable} \
   instead. \n\
  \      \n\
  \        Although you can use [UpdateGlobalTable] to add replicas and remove replicas in a \
   single request, for simplicity we recommend that you issue separate requests for adding or \
   removing replicas. \n\
  \       \n\
  \          If global secondary indexes are specified, then the following conditions must also be \
   met: \n\
  \         \n\
  \          {ul\n\
  \                {-   The global secondary indexes must have the same name. \n\
  \                    \n\
  \                     }\n\
  \                {-   The global secondary indexes must have the same hash key and sort key (if \
   present). \n\
  \                    \n\
  \                     }\n\
  \                {-   The global secondary indexes must have the same provisioned and maximum \
   write capacity units. \n\
  \                    \n\
  \                     }\n\
  \                }\n\
  \  "]

module UpdateGlobalTableSettings : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `GlobalTableNotFoundException of global_table_not_found_exception
    | `IndexNotFoundException of index_not_found_exception
    | `InternalServerError of internal_server_error
    | `InvalidEndpointException of invalid_endpoint_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ReplicaNotFoundException of replica_not_found_exception
    | `ResourceInUseException of resource_in_use_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_global_table_settings_input ->
    ( update_global_table_settings_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `GlobalTableNotFoundException of global_table_not_found_exception
      | `IndexNotFoundException of index_not_found_exception
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ReplicaNotFoundException of replica_not_found_exception
      | `ResourceInUseException of resource_in_use_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_global_table_settings_input ->
    ( update_global_table_settings_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `GlobalTableNotFoundException of global_table_not_found_exception
      | `IndexNotFoundException of index_not_found_exception
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ReplicaNotFoundException of replica_not_found_exception
      | `ResourceInUseException of resource_in_use_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Updates settings for a global table.\n\n\
  \  This documentation is for version 2017.11.29 (Legacy) of global tables, which should be \
   avoided for new global tables. Customers should use \
   {{:https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/GlobalTables.html}Global \
   Tables version 2019.11.21 (Current)} when possible, because it provides greater flexibility, \
   higher efficiency, and consumes less write capacity than 2017.11.29 (Legacy).\n\
  \  \n\
  \   To determine which version you're using, see \
   {{:https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/globaltables.DetermineVersion.html}Determining \
   the global table version you are using}. To update existing global tables from version \
   2017.11.29 (Legacy) to version 2019.11.21 (Current), see \
   {{:https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/V2globaltables_upgrade.html}Upgrading \
   global tables}.\n\
  \   \n\
  \    "]

module UpdateItem : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConditionalCheckFailedException of conditional_check_failed_exception
    | `InternalServerError of internal_server_error
    | `InvalidEndpointException of invalid_endpoint_exception
    | `ItemCollectionSizeLimitExceededException of item_collection_size_limit_exceeded_exception
    | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
    | `ReplicatedWriteConflictException of replicated_write_conflict_exception
    | `RequestLimitExceeded of request_limit_exceeded
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `TransactionConflictException of transaction_conflict_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_item_input ->
    ( update_item_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConditionalCheckFailedException of conditional_check_failed_exception
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `ItemCollectionSizeLimitExceededException of item_collection_size_limit_exceeded_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ReplicatedWriteConflictException of replicated_write_conflict_exception
      | `RequestLimitExceeded of request_limit_exceeded
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `TransactionConflictException of transaction_conflict_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_item_input ->
    ( update_item_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConditionalCheckFailedException of conditional_check_failed_exception
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `ItemCollectionSizeLimitExceededException of item_collection_size_limit_exceeded_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ReplicatedWriteConflictException of replicated_write_conflict_exception
      | `RequestLimitExceeded of request_limit_exceeded
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `TransactionConflictException of transaction_conflict_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Edits an existing item's attributes, or adds a new item to the table if it does not already \
   exist. You can put, delete, or add attribute values. You can also perform a conditional update \
   on an existing item (insert a new attribute name-value pair if it doesn't exist, or replace an \
   existing name-value pair if it has certain expected attribute values).\n\n\
  \ You can also return the item's attribute values in the same [UpdateItem] operation using the \
   [ReturnValues] parameter.\n\
  \ "]

module UpdateKinesisStreamingDestination : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidEndpointException of invalid_endpoint_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_kinesis_streaming_destination_input ->
    ( update_kinesis_streaming_destination_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_kinesis_streaming_destination_input ->
    ( update_kinesis_streaming_destination_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "The command to update the Kinesis stream destination.\n"]

module UpdateTable : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidEndpointException of invalid_endpoint_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_table_input ->
    ( update_table_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_table_input ->
    ( update_table_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Modifies the provisioned throughput settings, global secondary indexes, or DynamoDB Streams \
   settings for a given table.\n\n\
  \ You can only perform one of the following operations at once:\n\
  \ \n\
  \  {ul\n\
  \        {-  Modify the provisioned throughput settings of the table.\n\
  \            \n\
  \             }\n\
  \        {-  Remove a global secondary index from the table.\n\
  \            \n\
  \             }\n\
  \        {-  Create a new global secondary index on the table. After the index begins \
   backfilling, you can use [UpdateTable] to perform other operations.\n\
  \            \n\
  \             }\n\
  \        }\n\
  \    [UpdateTable] is an asynchronous operation; while it's executing, the table status changes \
   from [ACTIVE] to [UPDATING]. While it's [UPDATING], you can't issue another [UpdateTable] \
   request. When the table returns to the [ACTIVE] state, the [UpdateTable] operation is complete.\n\
  \   "]

module UpdateTableReplicaAutoScaling : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_table_replica_auto_scaling_input ->
    ( update_table_replica_auto_scaling_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_table_replica_auto_scaling_input ->
    ( update_table_replica_auto_scaling_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Updates auto scaling settings on your global tables at once.\n"]

(** {1:service Service metadata and endpoint resolution} *)
module UpdateTimeToLive : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `InvalidEndpointException of invalid_endpoint_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_time_to_live_input ->
    ( update_time_to_live_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_time_to_live_input ->
    ( update_time_to_live_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `InvalidEndpointException of invalid_endpoint_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "The [UpdateTimeToLive] method enables or disables Time to Live (TTL) for the specified table. A \
   successful [UpdateTimeToLive] call returns the current [TimeToLiveSpecification]. It can take \
   up to one hour for the change to fully process. Any additional [UpdateTimeToLive] calls for the \
   same table during this one hour duration result in a [ValidationException]. \n\n\
  \ TTL compares the current time in epoch time format to the time stored in the TTL attribute of \
   an item. If the epoch time value stored in the attribute is less than the current time, the \
   item is marked as expired and subsequently deleted.\n\
  \ \n\
  \    The epoch time format is the number of seconds elapsed since 12:00:00 AM January 1, 1970 \
   UTC. \n\
  \   \n\
  \     DynamoDB deletes expired items on a best-effort basis to ensure availability of throughput \
   for other data operations. \n\
  \     \n\
  \       DynamoDB typically deletes expired items within two days of expiration. The exact \
   duration within which an item gets deleted after expiration is specific to the nature of the \
   workload. Items that have expired and not been deleted will still show up in reads, queries, \
   and scans.\n\
  \       \n\
  \         As items are deleted, they are removed from any local secondary index and global \
   secondary index immediately in the same eventually consistent way as a standard delete \
   operation.\n\
  \         \n\
  \          For more information, see \
   {{:https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/TTL.html}Time To Live} in \
   the Amazon DynamoDB Developer Guide. \n\
  \          "]

module Service_metadata = Service_metadata

(** {1:Serialization and Deserialization} *)

module Json_serializers = Json_serializers
module Json_deserializers = Json_deserializers
