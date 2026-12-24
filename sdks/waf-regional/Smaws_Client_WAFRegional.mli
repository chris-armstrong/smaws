[@@@ocaml.text
"This is {b AWS WAF Classic Regional} documentation. For more information, see {{: \
 https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF Classic} \
 in the developer guide.\n\n\
\  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
 https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer Guide}. \
 With the latest version, AWS WAF has a single set of endpoints for regional and global use. \n\n\
\  This is the {i AWS WAF Regional Classic API Reference} for using AWS WAF Classic with the AWS \
 resources, Elastic Load Balancing (ELB) Application Load Balancers and API Gateway APIs. The AWS \
 WAF Classic actions and data types listed in the reference are available for protecting Elastic \
 Load Balancing (ELB) Application Load Balancers and API Gateway APIs. You can use these actions \
 and data types by means of the endpoints listed in {{: \
 https://docs.aws.amazon.com/general/latest/gr/rande.html#waf_region }AWS Regions and Endpoints}. \
 This guide is for developers who need detailed information about the AWS WAF Classic API actions, \
 data types, and errors. For detailed information about AWS WAF Classic features and an overview \
 of how to use the AWS WAF Classic API, see the {{: \
 https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF Classic} \
 in the developer guide.\n\n\
 WAF Regional client library built on EIO."]

open Types

(** {1:types Types} *)

module Types = Types

(** {1:builders Builders} *)

val make_field_to_match : ?data:match_field_data -> type_:match_field_type -> unit -> field_to_match

val make_xss_match_tuple :
  text_transformation:text_transformation ->
  field_to_match:field_to_match ->
  unit ->
  xss_match_tuple

val make_xss_match_set_update :
  xss_match_tuple:xss_match_tuple -> action:change_action -> unit -> xss_match_set_update

val make_xss_match_set_summary :
  name:resource_name -> xss_match_set_id:resource_id -> unit -> xss_match_set_summary

val make_xss_match_set :
  ?name:resource_name ->
  xss_match_tuples:xss_match_tuples ->
  xss_match_set_id:resource_id ->
  unit ->
  xss_match_set

val make_waf_action : type_:waf_action_type -> unit -> waf_action
val make_waf_override_action : type_:waf_override_action_type -> unit -> waf_override_action
val make_excluded_rule : rule_id:resource_id -> unit -> excluded_rule

val make_activated_rule :
  ?excluded_rules:excluded_rules ->
  ?type_:waf_rule_type ->
  ?override_action:waf_override_action ->
  ?action:waf_action ->
  rule_id:resource_id ->
  priority:rule_priority ->
  unit ->
  activated_rule

val make_web_acl_update :
  activated_rule:activated_rule -> action:change_action -> unit -> web_acl_update

val make_web_acl_summary : name:resource_name -> web_acl_id:resource_id -> unit -> web_acl_summary

val make_web_ac_l :
  ?web_acl_arn:resource_arn ->
  ?metric_name:metric_name ->
  ?name:resource_name ->
  rules:activated_rules ->
  default_action:waf_action ->
  web_acl_id:resource_id ->
  unit ->
  web_ac_l

val make_update_xss_match_set_response :
  ?change_token:change_token -> unit -> update_xss_match_set_response

val make_update_xss_match_set_request :
  updates:xss_match_set_updates ->
  change_token:change_token ->
  xss_match_set_id:resource_id ->
  unit ->
  update_xss_match_set_request

val make_update_web_acl_response : ?change_token:change_token -> unit -> update_web_acl_response

val make_update_web_acl_request :
  ?default_action:waf_action ->
  ?updates:web_acl_updates ->
  change_token:change_token ->
  web_acl_id:resource_id ->
  unit ->
  update_web_acl_request

val make_update_sql_injection_match_set_response :
  ?change_token:change_token -> unit -> update_sql_injection_match_set_response

val make_sql_injection_match_tuple :
  text_transformation:text_transformation ->
  field_to_match:field_to_match ->
  unit ->
  sql_injection_match_tuple

val make_sql_injection_match_set_update :
  sql_injection_match_tuple:sql_injection_match_tuple ->
  action:change_action ->
  unit ->
  sql_injection_match_set_update

val make_update_sql_injection_match_set_request :
  updates:sql_injection_match_set_updates ->
  change_token:change_token ->
  sql_injection_match_set_id:resource_id ->
  unit ->
  update_sql_injection_match_set_request

val make_update_size_constraint_set_response :
  ?change_token:change_token -> unit -> update_size_constraint_set_response

val make_size_constraint :
  size:size ->
  comparison_operator:comparison_operator ->
  text_transformation:text_transformation ->
  field_to_match:field_to_match ->
  unit ->
  size_constraint

val make_size_constraint_set_update :
  size_constraint:size_constraint -> action:change_action -> unit -> size_constraint_set_update

val make_update_size_constraint_set_request :
  updates:size_constraint_set_updates ->
  change_token:change_token ->
  size_constraint_set_id:resource_id ->
  unit ->
  update_size_constraint_set_request

val make_update_rule_response : ?change_token:change_token -> unit -> update_rule_response

val make_predicate :
  data_id:resource_id -> type_:predicate_type -> negated:negated -> unit -> predicate

val make_rule_update : predicate:predicate -> action:change_action -> unit -> rule_update

val make_update_rule_request :
  updates:rule_updates ->
  change_token:change_token ->
  rule_id:resource_id ->
  unit ->
  update_rule_request

val make_update_rule_group_response :
  ?change_token:change_token -> unit -> update_rule_group_response

val make_rule_group_update :
  activated_rule:activated_rule -> action:change_action -> unit -> rule_group_update

val make_update_rule_group_request :
  change_token:change_token ->
  updates:rule_group_updates ->
  rule_group_id:resource_id ->
  unit ->
  update_rule_group_request

val make_update_regex_pattern_set_response :
  ?change_token:change_token -> unit -> update_regex_pattern_set_response

val make_regex_pattern_set_update :
  regex_pattern_string:regex_pattern_string ->
  action:change_action ->
  unit ->
  regex_pattern_set_update

val make_update_regex_pattern_set_request :
  change_token:change_token ->
  updates:regex_pattern_set_updates ->
  regex_pattern_set_id:resource_id ->
  unit ->
  update_regex_pattern_set_request

val make_update_regex_match_set_response :
  ?change_token:change_token -> unit -> update_regex_match_set_response

val make_regex_match_tuple :
  regex_pattern_set_id:resource_id ->
  text_transformation:text_transformation ->
  field_to_match:field_to_match ->
  unit ->
  regex_match_tuple

val make_regex_match_set_update :
  regex_match_tuple:regex_match_tuple -> action:change_action -> unit -> regex_match_set_update

val make_update_regex_match_set_request :
  change_token:change_token ->
  updates:regex_match_set_updates ->
  regex_match_set_id:resource_id ->
  unit ->
  update_regex_match_set_request

val make_update_rate_based_rule_response :
  ?change_token:change_token -> unit -> update_rate_based_rule_response

val make_update_rate_based_rule_request :
  rate_limit:rate_limit ->
  updates:rule_updates ->
  change_token:change_token ->
  rule_id:resource_id ->
  unit ->
  update_rate_based_rule_request

val make_update_ip_set_response : ?change_token:change_token -> unit -> update_ip_set_response

val make_ip_set_descriptor :
  value:ip_set_descriptor_value -> type_:ip_set_descriptor_type -> unit -> ip_set_descriptor

val make_ip_set_update :
  ip_set_descriptor:ip_set_descriptor -> action:change_action -> unit -> ip_set_update

val make_update_ip_set_request :
  updates:ip_set_updates ->
  change_token:change_token ->
  ip_set_id:resource_id ->
  unit ->
  update_ip_set_request

val make_update_geo_match_set_response :
  ?change_token:change_token -> unit -> update_geo_match_set_response

val make_geo_match_constraint :
  value:geo_match_constraint_value ->
  type_:geo_match_constraint_type ->
  unit ->
  geo_match_constraint

val make_geo_match_set_update :
  geo_match_constraint:geo_match_constraint -> action:change_action -> unit -> geo_match_set_update

val make_update_geo_match_set_request :
  updates:geo_match_set_updates ->
  change_token:change_token ->
  geo_match_set_id:resource_id ->
  unit ->
  update_geo_match_set_request

val make_update_byte_match_set_response :
  ?change_token:change_token -> unit -> update_byte_match_set_response

val make_byte_match_tuple :
  positional_constraint:positional_constraint ->
  text_transformation:text_transformation ->
  target_string:byte_match_target_string ->
  field_to_match:field_to_match ->
  unit ->
  byte_match_tuple

val make_byte_match_set_update :
  byte_match_tuple:byte_match_tuple -> action:change_action -> unit -> byte_match_set_update

val make_update_byte_match_set_request :
  updates:byte_match_set_updates ->
  change_token:change_token ->
  byte_match_set_id:resource_id ->
  unit ->
  update_byte_match_set_request

val make_untag_resource_response : unit -> unit

val make_untag_resource_request :
  tag_keys:tag_key_list -> resource_ar_n:resource_arn -> unit -> untag_resource_request

val make_time_window : end_time:timestamp -> start_time:timestamp -> unit -> time_window
val make_tag_resource_response : unit -> unit
val make_tag : value:tag_value -> key:tag_key -> unit -> tag

val make_tag_resource_request :
  tags:tag_list -> resource_ar_n:resource_arn -> unit -> tag_resource_request

val make_tag_info_for_resource :
  ?tag_list:tag_list -> ?resource_ar_n:resource_arn -> unit -> tag_info_for_resource

val make_subscribed_rule_group_summary :
  metric_name:metric_name ->
  name:resource_name ->
  rule_group_id:resource_id ->
  unit ->
  subscribed_rule_group_summary

val make_sql_injection_match_set_summary :
  name:resource_name ->
  sql_injection_match_set_id:resource_id ->
  unit ->
  sql_injection_match_set_summary

val make_sql_injection_match_set :
  ?name:resource_name ->
  sql_injection_match_tuples:sql_injection_match_tuples ->
  sql_injection_match_set_id:resource_id ->
  unit ->
  sql_injection_match_set

val make_size_constraint_set_summary :
  name:resource_name -> size_constraint_set_id:resource_id -> unit -> size_constraint_set_summary

val make_size_constraint_set :
  ?name:resource_name ->
  size_constraints:size_constraints ->
  size_constraint_set_id:resource_id ->
  unit ->
  size_constraint_set

val make_http_header : ?value:header_value -> ?name:header_name -> unit -> http_header

val make_http_request :
  ?headers:http_headers ->
  ?http_version:http_version ->
  ?method_:http_method ->
  ?ur_i:uri_string ->
  ?country:country ->
  ?client_i_p:ip_string ->
  unit ->
  http_request

val make_sampled_http_request :
  ?rule_within_rule_group:resource_id ->
  ?action:action ->
  ?timestamp:timestamp ->
  weight:sample_weight ->
  request:http_request ->
  unit ->
  sampled_http_request

val make_rule_summary : name:resource_name -> rule_id:resource_id -> unit -> rule_summary

val make_rule_group_summary :
  name:resource_name -> rule_group_id:resource_id -> unit -> rule_group_summary

val make_rule_group :
  ?metric_name:metric_name -> ?name:resource_name -> rule_group_id:resource_id -> unit -> rule_group

val make_rule :
  ?metric_name:metric_name ->
  ?name:resource_name ->
  predicates:predicates ->
  rule_id:resource_id ->
  unit ->
  rule

val make_regex_pattern_set_summary :
  name:resource_name -> regex_pattern_set_id:resource_id -> unit -> regex_pattern_set_summary

val make_regex_pattern_set :
  ?name:resource_name ->
  regex_pattern_strings:regex_pattern_strings ->
  regex_pattern_set_id:resource_id ->
  unit ->
  regex_pattern_set

val make_regex_match_set_summary :
  name:resource_name -> regex_match_set_id:resource_id -> unit -> regex_match_set_summary

val make_regex_match_set :
  ?regex_match_tuples:regex_match_tuples ->
  ?name:resource_name ->
  ?regex_match_set_id:resource_id ->
  unit ->
  regex_match_set

val make_rate_based_rule :
  ?metric_name:metric_name ->
  ?name:resource_name ->
  rate_limit:rate_limit ->
  rate_key:rate_key ->
  match_predicates:predicates ->
  rule_id:resource_id ->
  unit ->
  rate_based_rule

val make_put_permission_policy_response : unit -> unit

val make_put_permission_policy_request :
  policy:policy_string -> resource_arn:resource_arn -> unit -> put_permission_policy_request

val make_logging_configuration :
  ?redacted_fields:redacted_fields ->
  log_destination_configs:log_destination_configs ->
  resource_arn:resource_arn ->
  unit ->
  logging_configuration

val make_put_logging_configuration_response :
  ?logging_configuration:logging_configuration -> unit -> put_logging_configuration_response

val make_put_logging_configuration_request :
  logging_configuration:logging_configuration -> unit -> put_logging_configuration_request

val make_list_xss_match_sets_response :
  ?xss_match_sets:xss_match_set_summaries ->
  ?next_marker:next_marker ->
  unit ->
  list_xss_match_sets_response

val make_list_xss_match_sets_request :
  ?limit:pagination_limit -> ?next_marker:next_marker -> unit -> list_xss_match_sets_request

val make_list_web_ac_ls_response :
  ?web_ac_ls:web_acl_summaries -> ?next_marker:next_marker -> unit -> list_web_ac_ls_response

val make_list_web_ac_ls_request :
  ?limit:pagination_limit -> ?next_marker:next_marker -> unit -> list_web_ac_ls_request

val make_list_tags_for_resource_response :
  ?tag_info_for_resource:tag_info_for_resource ->
  ?next_marker:next_marker ->
  unit ->
  list_tags_for_resource_response

val make_list_tags_for_resource_request :
  ?limit:pagination_limit ->
  ?next_marker:next_marker ->
  resource_ar_n:resource_arn ->
  unit ->
  list_tags_for_resource_request

val make_list_subscribed_rule_groups_response :
  ?rule_groups:subscribed_rule_group_summaries ->
  ?next_marker:next_marker ->
  unit ->
  list_subscribed_rule_groups_response

val make_list_subscribed_rule_groups_request :
  ?limit:pagination_limit -> ?next_marker:next_marker -> unit -> list_subscribed_rule_groups_request

val make_list_sql_injection_match_sets_response :
  ?sql_injection_match_sets:sql_injection_match_set_summaries ->
  ?next_marker:next_marker ->
  unit ->
  list_sql_injection_match_sets_response

val make_list_sql_injection_match_sets_request :
  ?limit:pagination_limit ->
  ?next_marker:next_marker ->
  unit ->
  list_sql_injection_match_sets_request

val make_list_size_constraint_sets_response :
  ?size_constraint_sets:size_constraint_set_summaries ->
  ?next_marker:next_marker ->
  unit ->
  list_size_constraint_sets_response

val make_list_size_constraint_sets_request :
  ?limit:pagination_limit -> ?next_marker:next_marker -> unit -> list_size_constraint_sets_request

val make_list_rules_response :
  ?rules:rule_summaries -> ?next_marker:next_marker -> unit -> list_rules_response

val make_list_rules_request :
  ?limit:pagination_limit -> ?next_marker:next_marker -> unit -> list_rules_request

val make_list_rule_groups_response :
  ?rule_groups:rule_group_summaries -> ?next_marker:next_marker -> unit -> list_rule_groups_response

val make_list_rule_groups_request :
  ?limit:pagination_limit -> ?next_marker:next_marker -> unit -> list_rule_groups_request

val make_list_resources_for_web_acl_response :
  ?resource_arns:resource_arns -> unit -> list_resources_for_web_acl_response

val make_list_resources_for_web_acl_request :
  ?resource_type:resource_type ->
  web_acl_id:resource_id ->
  unit ->
  list_resources_for_web_acl_request

val make_list_regex_pattern_sets_response :
  ?regex_pattern_sets:regex_pattern_set_summaries ->
  ?next_marker:next_marker ->
  unit ->
  list_regex_pattern_sets_response

val make_list_regex_pattern_sets_request :
  ?limit:pagination_limit -> ?next_marker:next_marker -> unit -> list_regex_pattern_sets_request

val make_list_regex_match_sets_response :
  ?regex_match_sets:regex_match_set_summaries ->
  ?next_marker:next_marker ->
  unit ->
  list_regex_match_sets_response

val make_list_regex_match_sets_request :
  ?limit:pagination_limit -> ?next_marker:next_marker -> unit -> list_regex_match_sets_request

val make_list_rate_based_rules_response :
  ?rules:rule_summaries -> ?next_marker:next_marker -> unit -> list_rate_based_rules_response

val make_list_rate_based_rules_request :
  ?limit:pagination_limit -> ?next_marker:next_marker -> unit -> list_rate_based_rules_request

val make_list_logging_configurations_response :
  ?next_marker:next_marker ->
  ?logging_configurations:logging_configurations ->
  unit ->
  list_logging_configurations_response

val make_list_logging_configurations_request :
  ?limit:pagination_limit -> ?next_marker:next_marker -> unit -> list_logging_configurations_request

val make_ip_set_summary : name:resource_name -> ip_set_id:resource_id -> unit -> ip_set_summary

val make_list_ip_sets_response :
  ?ip_sets:ip_set_summaries -> ?next_marker:next_marker -> unit -> list_ip_sets_response

val make_list_ip_sets_request :
  ?limit:pagination_limit -> ?next_marker:next_marker -> unit -> list_ip_sets_request

val make_geo_match_set_summary :
  name:resource_name -> geo_match_set_id:resource_id -> unit -> geo_match_set_summary

val make_list_geo_match_sets_response :
  ?geo_match_sets:geo_match_set_summaries ->
  ?next_marker:next_marker ->
  unit ->
  list_geo_match_sets_response

val make_list_geo_match_sets_request :
  ?limit:pagination_limit -> ?next_marker:next_marker -> unit -> list_geo_match_sets_request

val make_byte_match_set_summary :
  name:resource_name -> byte_match_set_id:resource_id -> unit -> byte_match_set_summary

val make_list_byte_match_sets_response :
  ?byte_match_sets:byte_match_set_summaries ->
  ?next_marker:next_marker ->
  unit ->
  list_byte_match_sets_response

val make_list_byte_match_sets_request :
  ?limit:pagination_limit -> ?next_marker:next_marker -> unit -> list_byte_match_sets_request

val make_list_activated_rules_in_rule_group_response :
  ?activated_rules:activated_rules ->
  ?next_marker:next_marker ->
  unit ->
  list_activated_rules_in_rule_group_response

val make_list_activated_rules_in_rule_group_request :
  ?limit:pagination_limit ->
  ?next_marker:next_marker ->
  ?rule_group_id:resource_id ->
  unit ->
  list_activated_rules_in_rule_group_request

val make_ip_set :
  ?name:resource_name ->
  ip_set_descriptors:ip_set_descriptors ->
  ip_set_id:resource_id ->
  unit ->
  ip_set

val make_get_xss_match_set_response :
  ?xss_match_set:xss_match_set -> unit -> get_xss_match_set_response

val make_get_xss_match_set_request :
  xss_match_set_id:resource_id -> unit -> get_xss_match_set_request

val make_get_web_acl_response : ?web_ac_l:web_ac_l -> unit -> get_web_acl_response
val make_get_web_acl_request : web_acl_id:resource_id -> unit -> get_web_acl_request

val make_get_web_acl_for_resource_response :
  ?web_acl_summary:web_acl_summary -> unit -> get_web_acl_for_resource_response

val make_get_web_acl_for_resource_request :
  resource_arn:resource_arn -> unit -> get_web_acl_for_resource_request

val make_get_sql_injection_match_set_response :
  ?sql_injection_match_set:sql_injection_match_set -> unit -> get_sql_injection_match_set_response

val make_get_sql_injection_match_set_request :
  sql_injection_match_set_id:resource_id -> unit -> get_sql_injection_match_set_request

val make_get_size_constraint_set_response :
  ?size_constraint_set:size_constraint_set -> unit -> get_size_constraint_set_response

val make_get_size_constraint_set_request :
  size_constraint_set_id:resource_id -> unit -> get_size_constraint_set_request

val make_get_sampled_requests_response :
  ?time_window:time_window ->
  ?population_size:population_size ->
  ?sampled_requests:sampled_http_requests ->
  unit ->
  get_sampled_requests_response

val make_get_sampled_requests_request :
  max_items:get_sampled_requests_max_items ->
  time_window:time_window ->
  rule_id:resource_id ->
  web_acl_id:resource_id ->
  unit ->
  get_sampled_requests_request

val make_get_rule_response : ?rule:rule -> unit -> get_rule_response
val make_get_rule_request : rule_id:resource_id -> unit -> get_rule_request
val make_get_rule_group_response : ?rule_group:rule_group -> unit -> get_rule_group_response
val make_get_rule_group_request : rule_group_id:resource_id -> unit -> get_rule_group_request

val make_get_regex_pattern_set_response :
  ?regex_pattern_set:regex_pattern_set -> unit -> get_regex_pattern_set_response

val make_get_regex_pattern_set_request :
  regex_pattern_set_id:resource_id -> unit -> get_regex_pattern_set_request

val make_get_regex_match_set_response :
  ?regex_match_set:regex_match_set -> unit -> get_regex_match_set_response

val make_get_regex_match_set_request :
  regex_match_set_id:resource_id -> unit -> get_regex_match_set_request

val make_get_rate_based_rule_response :
  ?rule:rate_based_rule -> unit -> get_rate_based_rule_response

val make_get_rate_based_rule_request : rule_id:resource_id -> unit -> get_rate_based_rule_request

val make_get_rate_based_rule_managed_keys_response :
  ?next_marker:next_marker ->
  ?managed_keys:managed_keys ->
  unit ->
  get_rate_based_rule_managed_keys_response

val make_get_rate_based_rule_managed_keys_request :
  ?next_marker:next_marker ->
  rule_id:resource_id ->
  unit ->
  get_rate_based_rule_managed_keys_request

val make_get_permission_policy_response :
  ?policy:policy_string -> unit -> get_permission_policy_response

val make_get_permission_policy_request :
  resource_arn:resource_arn -> unit -> get_permission_policy_request

val make_get_logging_configuration_response :
  ?logging_configuration:logging_configuration -> unit -> get_logging_configuration_response

val make_get_logging_configuration_request :
  resource_arn:resource_arn -> unit -> get_logging_configuration_request

val make_get_ip_set_response : ?ip_set:ip_set -> unit -> get_ip_set_response
val make_get_ip_set_request : ip_set_id:resource_id -> unit -> get_ip_set_request

val make_geo_match_set :
  ?name:resource_name ->
  geo_match_constraints:geo_match_constraints ->
  geo_match_set_id:resource_id ->
  unit ->
  geo_match_set

val make_get_geo_match_set_response :
  ?geo_match_set:geo_match_set -> unit -> get_geo_match_set_response

val make_get_geo_match_set_request :
  geo_match_set_id:resource_id -> unit -> get_geo_match_set_request

val make_get_change_token_status_response :
  ?change_token_status:change_token_status -> unit -> get_change_token_status_response

val make_get_change_token_status_request :
  change_token:change_token -> unit -> get_change_token_status_request

val make_get_change_token_response : ?change_token:change_token -> unit -> get_change_token_response
val make_get_change_token_request : unit -> unit

val make_byte_match_set :
  ?name:resource_name ->
  byte_match_tuples:byte_match_tuples ->
  byte_match_set_id:resource_id ->
  unit ->
  byte_match_set

val make_get_byte_match_set_response :
  ?byte_match_set:byte_match_set -> unit -> get_byte_match_set_response

val make_get_byte_match_set_request :
  byte_match_set_id:resource_id -> unit -> get_byte_match_set_request

val make_disassociate_web_acl_response : unit -> unit

val make_disassociate_web_acl_request :
  resource_arn:resource_arn -> unit -> disassociate_web_acl_request

val make_delete_xss_match_set_response :
  ?change_token:change_token -> unit -> delete_xss_match_set_response

val make_delete_xss_match_set_request :
  change_token:change_token -> xss_match_set_id:resource_id -> unit -> delete_xss_match_set_request

val make_delete_web_acl_response : ?change_token:change_token -> unit -> delete_web_acl_response

val make_delete_web_acl_request :
  change_token:change_token -> web_acl_id:resource_id -> unit -> delete_web_acl_request

val make_delete_sql_injection_match_set_response :
  ?change_token:change_token -> unit -> delete_sql_injection_match_set_response

val make_delete_sql_injection_match_set_request :
  change_token:change_token ->
  sql_injection_match_set_id:resource_id ->
  unit ->
  delete_sql_injection_match_set_request

val make_delete_size_constraint_set_response :
  ?change_token:change_token -> unit -> delete_size_constraint_set_response

val make_delete_size_constraint_set_request :
  change_token:change_token ->
  size_constraint_set_id:resource_id ->
  unit ->
  delete_size_constraint_set_request

val make_delete_rule_response : ?change_token:change_token -> unit -> delete_rule_response

val make_delete_rule_request :
  change_token:change_token -> rule_id:resource_id -> unit -> delete_rule_request

val make_delete_rule_group_response :
  ?change_token:change_token -> unit -> delete_rule_group_response

val make_delete_rule_group_request :
  change_token:change_token -> rule_group_id:resource_id -> unit -> delete_rule_group_request

val make_delete_regex_pattern_set_response :
  ?change_token:change_token -> unit -> delete_regex_pattern_set_response

val make_delete_regex_pattern_set_request :
  change_token:change_token ->
  regex_pattern_set_id:resource_id ->
  unit ->
  delete_regex_pattern_set_request

val make_delete_regex_match_set_response :
  ?change_token:change_token -> unit -> delete_regex_match_set_response

val make_delete_regex_match_set_request :
  change_token:change_token ->
  regex_match_set_id:resource_id ->
  unit ->
  delete_regex_match_set_request

val make_delete_rate_based_rule_response :
  ?change_token:change_token -> unit -> delete_rate_based_rule_response

val make_delete_rate_based_rule_request :
  change_token:change_token -> rule_id:resource_id -> unit -> delete_rate_based_rule_request

val make_delete_permission_policy_response : unit -> unit

val make_delete_permission_policy_request :
  resource_arn:resource_arn -> unit -> delete_permission_policy_request

val make_delete_logging_configuration_response : unit -> unit

val make_delete_logging_configuration_request :
  resource_arn:resource_arn -> unit -> delete_logging_configuration_request

val make_delete_ip_set_response : ?change_token:change_token -> unit -> delete_ip_set_response

val make_delete_ip_set_request :
  change_token:change_token -> ip_set_id:resource_id -> unit -> delete_ip_set_request

val make_delete_geo_match_set_response :
  ?change_token:change_token -> unit -> delete_geo_match_set_response

val make_delete_geo_match_set_request :
  change_token:change_token -> geo_match_set_id:resource_id -> unit -> delete_geo_match_set_request

val make_delete_byte_match_set_response :
  ?change_token:change_token -> unit -> delete_byte_match_set_response

val make_delete_byte_match_set_request :
  change_token:change_token ->
  byte_match_set_id:resource_id ->
  unit ->
  delete_byte_match_set_request

val make_create_xss_match_set_response :
  ?change_token:change_token ->
  ?xss_match_set:xss_match_set ->
  unit ->
  create_xss_match_set_response

val make_create_xss_match_set_request :
  change_token:change_token -> name:resource_name -> unit -> create_xss_match_set_request

val make_create_web_acl_response :
  ?change_token:change_token -> ?web_ac_l:web_ac_l -> unit -> create_web_acl_response

val make_create_web_acl_request :
  ?tags:tag_list ->
  change_token:change_token ->
  default_action:waf_action ->
  metric_name:metric_name ->
  name:resource_name ->
  unit ->
  create_web_acl_request

val make_create_web_acl_migration_stack_response :
  s3_object_url:s3_object_url -> unit -> create_web_acl_migration_stack_response

val make_create_web_acl_migration_stack_request :
  ignore_unsupported_type:ignore_unsupported_type ->
  s3_bucket_name:s3_bucket_name ->
  web_acl_id:resource_id ->
  unit ->
  create_web_acl_migration_stack_request

val make_create_sql_injection_match_set_response :
  ?change_token:change_token ->
  ?sql_injection_match_set:sql_injection_match_set ->
  unit ->
  create_sql_injection_match_set_response

val make_create_sql_injection_match_set_request :
  change_token:change_token -> name:resource_name -> unit -> create_sql_injection_match_set_request

val make_create_size_constraint_set_response :
  ?change_token:change_token ->
  ?size_constraint_set:size_constraint_set ->
  unit ->
  create_size_constraint_set_response

val make_create_size_constraint_set_request :
  change_token:change_token -> name:resource_name -> unit -> create_size_constraint_set_request

val make_create_rule_response :
  ?change_token:change_token -> ?rule:rule -> unit -> create_rule_response

val make_create_rule_request :
  ?tags:tag_list ->
  change_token:change_token ->
  metric_name:metric_name ->
  name:resource_name ->
  unit ->
  create_rule_request

val make_create_rule_group_response :
  ?change_token:change_token -> ?rule_group:rule_group -> unit -> create_rule_group_response

val make_create_rule_group_request :
  ?tags:tag_list ->
  change_token:change_token ->
  metric_name:metric_name ->
  name:resource_name ->
  unit ->
  create_rule_group_request

val make_create_regex_pattern_set_response :
  ?change_token:change_token ->
  ?regex_pattern_set:regex_pattern_set ->
  unit ->
  create_regex_pattern_set_response

val make_create_regex_pattern_set_request :
  change_token:change_token -> name:resource_name -> unit -> create_regex_pattern_set_request

val make_create_regex_match_set_response :
  ?change_token:change_token ->
  ?regex_match_set:regex_match_set ->
  unit ->
  create_regex_match_set_response

val make_create_regex_match_set_request :
  change_token:change_token -> name:resource_name -> unit -> create_regex_match_set_request

val make_create_rate_based_rule_response :
  ?change_token:change_token -> ?rule:rate_based_rule -> unit -> create_rate_based_rule_response

val make_create_rate_based_rule_request :
  ?tags:tag_list ->
  change_token:change_token ->
  rate_limit:rate_limit ->
  rate_key:rate_key ->
  metric_name:metric_name ->
  name:resource_name ->
  unit ->
  create_rate_based_rule_request

val make_create_ip_set_response :
  ?change_token:change_token -> ?ip_set:ip_set -> unit -> create_ip_set_response

val make_create_ip_set_request :
  change_token:change_token -> name:resource_name -> unit -> create_ip_set_request

val make_create_geo_match_set_response :
  ?change_token:change_token ->
  ?geo_match_set:geo_match_set ->
  unit ->
  create_geo_match_set_response

val make_create_geo_match_set_request :
  change_token:change_token -> name:resource_name -> unit -> create_geo_match_set_request

val make_create_byte_match_set_response :
  ?change_token:change_token ->
  ?byte_match_set:byte_match_set ->
  unit ->
  create_byte_match_set_response

val make_create_byte_match_set_request :
  change_token:change_token -> name:resource_name -> unit -> create_byte_match_set_request

val make_associate_web_acl_response : unit -> unit

val make_associate_web_acl_request :
  resource_arn:resource_arn -> web_acl_id:resource_id -> unit -> associate_web_acl_request
(** {1:operations Operations} *)

module AssociateWebACL : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFUnavailableEntityException of waf_unavailable_entity_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    associate_web_acl_request ->
    ( associate_web_acl_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFUnavailableEntityException of waf_unavailable_entity_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    associate_web_acl_request ->
    ( associate_web_acl_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFUnavailableEntityException of waf_unavailable_entity_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic Regional} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Associates a web ACL with a resource, either an application load balancer or Amazon API \
   Gateway stage."]

module CreateByteMatchSet : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFDisallowedNameException of waf_disallowed_name_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFStaleDataException of waf_stale_data_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_byte_match_set_request ->
    ( create_byte_match_set_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFDisallowedNameException of waf_disallowed_name_exception
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFStaleDataException of waf_stale_data_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_byte_match_set_request ->
    ( create_byte_match_set_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFDisallowedNameException of waf_disallowed_name_exception
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFStaleDataException of waf_stale_data_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Creates a {!Types.type-create_byte_match_set_response.byte_match_set}. You then use \
   {!module-UpdateByteMatchSet} to identify the part of a web request that you want AWS WAF to \
   inspect, such as the values of the [User-Agent] header or the query string. For example, you \
   can create a {!Types.type-create_byte_match_set_response.byte_match_set} that matches any \
   requests with [User-Agent] headers that contain the string [BadBot]. You can then configure AWS \
   WAF to reject those requests.\n\n\
  \ To create and configure a {!Types.type-create_byte_match_set_response.byte_match_set}, perform \
   the following steps:\n\n\
  \ \n\
   {ol {- Use {!module-GetChangeToken} to get the change token that you provide in the \
   {!Types.type-create_byte_match_set_request.change_token} parameter of a \
   {!module-CreateByteMatchSet} request.} {- Submit a {!module-CreateByteMatchSet} request.} {- \
   Use {!module-GetChangeToken} to get the change token that you provide in the \
   {!Types.type-create_byte_match_set_request.change_token} parameter of an \
   {!module-UpdateByteMatchSet} request.} {- Submit an {!module-UpdateByteMatchSet} request to \
   specify the part of the request that you want AWS WAF to inspect (for example, the header or \
   the URI) and the value that you want AWS WAF to watch for.}}\n\
  \ For more information about how to use the AWS WAF API to allow or block HTTP requests, see the \
   {{: https://docs.aws.amazon.com/waf/latest/developerguide/ }AWS WAF Developer Guide}."]

module CreateGeoMatchSet : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFDisallowedNameException of waf_disallowed_name_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFStaleDataException of waf_stale_data_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_geo_match_set_request ->
    ( create_geo_match_set_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFDisallowedNameException of waf_disallowed_name_exception
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFStaleDataException of waf_stale_data_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_geo_match_set_request ->
    ( create_geo_match_set_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFDisallowedNameException of waf_disallowed_name_exception
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFStaleDataException of waf_stale_data_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Creates an {!Types.type-create_geo_match_set_response.geo_match_set}, which you use to \
   specify which web requests you want to allow or block based on the country that the requests \
   originate from. For example, if you're receiving a lot of requests from one or more countries \
   and you want to block the requests, you can create an \
   {!Types.type-create_geo_match_set_response.geo_match_set} that contains those countries and \
   then configure AWS WAF to block the requests. \n\n\
  \ To create and configure a {!Types.type-create_geo_match_set_response.geo_match_set}, perform \
   the following steps:\n\n\
  \ \n\
   {ol {- Use {!module-GetChangeToken} to get the change token that you provide in the \
   {!Types.type-create_geo_match_set_request.change_token} parameter of a \
   {!module-CreateGeoMatchSet} request.} {- Submit a {!module-CreateGeoMatchSet} request.} {- Use \
   {!module-GetChangeToken} to get the change token that you provide in the \
   {!Types.type-create_geo_match_set_request.change_token} parameter of an \
   {!module-UpdateGeoMatchSet} request.} {- Submit an [UpdateGeoMatchSetSet] request to specify \
   the countries that you want AWS WAF to watch for.}}\n\
  \ For more information about how to use the AWS WAF API to allow or block HTTP requests, see the \
   {{: https://docs.aws.amazon.com/waf/latest/developerguide/ }AWS WAF Developer Guide}."]

module CreateIPSet : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFDisallowedNameException of waf_disallowed_name_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFStaleDataException of waf_stale_data_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_ip_set_request ->
    ( create_ip_set_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFDisallowedNameException of waf_disallowed_name_exception
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFStaleDataException of waf_stale_data_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_ip_set_request ->
    ( create_ip_set_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFDisallowedNameException of waf_disallowed_name_exception
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFStaleDataException of waf_stale_data_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Creates an {!Types.type-create_ip_set_response.ip_set}, which you use to specify which web \
   requests that you want to allow or block based on the IP addresses that the requests originate \
   from. For example, if you're receiving a lot of requests from one or more individual IP \
   addresses or one or more ranges of IP addresses and you want to block the requests, you can \
   create an {!Types.type-create_ip_set_response.ip_set} that contains those IP addresses and then \
   configure AWS WAF to block the requests. \n\n\
  \ To create and configure an {!Types.type-create_ip_set_response.ip_set}, perform the following \
   steps:\n\n\
  \ \n\
   {ol {- Use {!module-GetChangeToken} to get the change token that you provide in the \
   {!Types.type-create_ip_set_request.change_token} parameter of a {!module-CreateIPSet} request.} \
   {- Submit a {!module-CreateIPSet} request.} {- Use {!module-GetChangeToken} to get the change \
   token that you provide in the {!Types.type-create_ip_set_request.change_token} parameter of an \
   {!module-UpdateIPSet} request.} {- Submit an {!module-UpdateIPSet} request to specify the IP \
   addresses that you want AWS WAF to watch for.}}\n\
  \ For more information about how to use the AWS WAF API to allow or block HTTP requests, see the \
   {{: https://docs.aws.amazon.com/waf/latest/developerguide/ }AWS WAF Developer Guide}."]

module CreateRateBasedRule : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFBadRequestException of waf_bad_request_exception
    | `WAFDisallowedNameException of waf_disallowed_name_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFStaleDataException of waf_stale_data_exception
    | `WAFTagOperationException of waf_tag_operation_exception
    | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_rate_based_rule_request ->
    ( create_rate_based_rule_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFBadRequestException of waf_bad_request_exception
      | `WAFDisallowedNameException of waf_disallowed_name_exception
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFStaleDataException of waf_stale_data_exception
      | `WAFTagOperationException of waf_tag_operation_exception
      | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_rate_based_rule_request ->
    ( create_rate_based_rule_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFBadRequestException of waf_bad_request_exception
      | `WAFDisallowedNameException of waf_disallowed_name_exception
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFStaleDataException of waf_stale_data_exception
      | `WAFTagOperationException of waf_tag_operation_exception
      | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Creates a {!Types.type-rate_based_rule}. The {!Types.type-rate_based_rule} contains a \
   {!Types.type-create_rate_based_rule_request.rate_limit}, which specifies the maximum number of \
   requests that AWS WAF allows from a specified IP address in a five-minute period. The \
   {!Types.type-rate_based_rule} also contains the {!Types.type-ip_set} objects, \
   {!Types.type-byte_match_set} objects, and other predicates that identify the requests that you \
   want to count or block if these requests exceed the \
   {!Types.type-create_rate_based_rule_request.rate_limit}.\n\n\
  \ If you add more than one predicate to a {!Types.type-rate_based_rule}, a request not only must \
   exceed the {!Types.type-create_rate_based_rule_request.rate_limit}, but it also must match all \
   the conditions to be counted or blocked. For example, suppose you add the following to a \
   {!Types.type-rate_based_rule}:\n\n\
  \ \n\
   {ul {- An {!Types.type-ip_set} that matches the IP address [192.0.2.44/32]} {- A \
   {!Types.type-byte_match_set} that matches [BadBot] in the [User-Agent] header}}\n\
  \ Further, you specify a {!Types.type-create_rate_based_rule_request.rate_limit} of 1,000.\n\n\
  \ You then add the {!Types.type-rate_based_rule} to a {!Types.type-web_ac_l} and specify that \
   you want to block requests that meet the conditions in the rule. For a request to be blocked, \
   it must come from the IP address 192.0.2.44 {i and} the [User-Agent] header in the request must \
   contain the value [BadBot]. Further, requests that match these two conditions must be received \
   at a rate of more than 1,000 requests every five minutes. If both conditions are met and the \
   rate is exceeded, AWS WAF blocks the requests. If the rate drops below 1,000 for a five-minute \
   period, AWS WAF no longer blocks the requests.\n\n\
  \ As a second example, suppose you want to limit requests to a particular page on your site. To \
   do this, you could add the following to a {!Types.type-rate_based_rule}:\n\n\
  \ \n\
   {ul {- A {!Types.type-byte_match_set} with {!Types.type-field_to_match} of [URI]} {- A \
   {!Types.type-positional_constraint} of [STARTS_WITH]} {- A [TargetString] of [login]}}\n\
  \ Further, you specify a {!Types.type-create_rate_based_rule_request.rate_limit} of 1,000.\n\n\
  \ By adding this {!Types.type-rate_based_rule} to a {!Types.type-web_ac_l}, you could limit \
   requests to your login page without affecting the rest of your site.\n\n\
  \ To create and configure a {!Types.type-rate_based_rule}, perform the following steps:\n\n\
  \ \n\
   {ol {- Create and update the predicates that you want to include in the rule. For more \
   information, see {!module-CreateByteMatchSet}, {!module-CreateIPSet}, and \
   {!module-CreateSqlInjectionMatchSet}.} {- Use {!module-GetChangeToken} to get the change token \
   that you provide in the {!Types.type-create_rate_based_rule_request.change_token} parameter of \
   a {!module-CreateRule} request.} {- Submit a {!module-CreateRateBasedRule} request.} {- Use \
   {!module-GetChangeToken} to get the change token that you provide in the \
   {!Types.type-create_rate_based_rule_request.change_token} parameter of an {!module-UpdateRule} \
   request.} {- Submit an {!module-UpdateRateBasedRule} request to specify the predicates that you \
   want to include in the rule.} {- Create and update a {!Types.type-web_ac_l} that contains the \
   {!Types.type-rate_based_rule}. For more information, see {!module-CreateWebACL}.}}\n\
  \ For more information about how to use the AWS WAF API to allow or block HTTP requests, see the \
   {{: https://docs.aws.amazon.com/waf/latest/developerguide/ }AWS WAF Developer Guide}."]

module CreateRegexMatchSet : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFDisallowedNameException of waf_disallowed_name_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFStaleDataException of waf_stale_data_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_regex_match_set_request ->
    ( create_regex_match_set_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFDisallowedNameException of waf_disallowed_name_exception
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFStaleDataException of waf_stale_data_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_regex_match_set_request ->
    ( create_regex_match_set_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFDisallowedNameException of waf_disallowed_name_exception
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFStaleDataException of waf_stale_data_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Creates a {!Types.type-create_regex_match_set_response.regex_match_set}. You then use \
   {!module-UpdateRegexMatchSet} to identify the part of a web request that you want AWS WAF to \
   inspect, such as the values of the [User-Agent] header or the query string. For example, you \
   can create a {!Types.type-create_regex_match_set_response.regex_match_set} that contains a \
   {!Types.type-regex_match_tuple} that looks for any requests with [User-Agent] headers that \
   match a {!Types.type-regex_pattern_set} with pattern [B\\[a@\\]dB\\[o0\\]t]. You can then \
   configure AWS WAF to reject those requests.\n\n\
  \ To create and configure a {!Types.type-create_regex_match_set_response.regex_match_set}, \
   perform the following steps:\n\n\
  \ \n\
   {ol {- Use {!module-GetChangeToken} to get the change token that you provide in the \
   {!Types.type-create_regex_match_set_request.change_token} parameter of a \
   {!module-CreateRegexMatchSet} request.} {- Submit a {!module-CreateRegexMatchSet} request.} {- \
   Use {!module-GetChangeToken} to get the change token that you provide in the \
   {!Types.type-create_regex_match_set_request.change_token} parameter of an \
   {!module-UpdateRegexMatchSet} request.} {- Submit an {!module-UpdateRegexMatchSet} request to \
   specify the part of the request that you want AWS WAF to inspect (for example, the header or \
   the URI) and the value, using a {!Types.type-regex_pattern_set}, that you want AWS WAF to watch \
   for.}}\n\
  \ For more information about how to use the AWS WAF API to allow or block HTTP requests, see the \
   {{: https://docs.aws.amazon.com/waf/latest/developerguide/ }AWS WAF Developer Guide}."]

module CreateRegexPatternSet : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFDisallowedNameException of waf_disallowed_name_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFStaleDataException of waf_stale_data_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_regex_pattern_set_request ->
    ( create_regex_pattern_set_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFDisallowedNameException of waf_disallowed_name_exception
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFStaleDataException of waf_stale_data_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_regex_pattern_set_request ->
    ( create_regex_pattern_set_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFDisallowedNameException of waf_disallowed_name_exception
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFStaleDataException of waf_stale_data_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Creates a {!Types.type-create_regex_pattern_set_response.regex_pattern_set}. You then use \
   {!module-UpdateRegexPatternSet} to specify the regular expression (regex) pattern that you want \
   AWS WAF to search for, such as [B\\[a@\\]dB\\[o0\\]t]. You can then configure AWS WAF to reject \
   those requests.\n\n\
  \ To create and configure a {!Types.type-create_regex_pattern_set_response.regex_pattern_set}, \
   perform the following steps:\n\n\
  \ \n\
   {ol {- Use {!module-GetChangeToken} to get the change token that you provide in the \
   {!Types.type-create_regex_pattern_set_request.change_token} parameter of a \
   {!module-CreateRegexPatternSet} request.} {- Submit a {!module-CreateRegexPatternSet} request.} \
   {- Use {!module-GetChangeToken} to get the change token that you provide in the \
   {!Types.type-create_regex_pattern_set_request.change_token} parameter of an \
   {!module-UpdateRegexPatternSet} request.} {- Submit an {!module-UpdateRegexPatternSet} request \
   to specify the string that you want AWS WAF to watch for.}}\n\
  \ For more information about how to use the AWS WAF API to allow or block HTTP requests, see the \
   {{: https://docs.aws.amazon.com/waf/latest/developerguide/ }AWS WAF Developer Guide}."]

module CreateRule : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFBadRequestException of waf_bad_request_exception
    | `WAFDisallowedNameException of waf_disallowed_name_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFStaleDataException of waf_stale_data_exception
    | `WAFTagOperationException of waf_tag_operation_exception
    | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_rule_request ->
    ( create_rule_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFBadRequestException of waf_bad_request_exception
      | `WAFDisallowedNameException of waf_disallowed_name_exception
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFStaleDataException of waf_stale_data_exception
      | `WAFTagOperationException of waf_tag_operation_exception
      | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_rule_request ->
    ( create_rule_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFBadRequestException of waf_bad_request_exception
      | `WAFDisallowedNameException of waf_disallowed_name_exception
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFStaleDataException of waf_stale_data_exception
      | `WAFTagOperationException of waf_tag_operation_exception
      | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Creates a {!Types.type-create_rule_response.rule}, which contains the {!Types.type-ip_set} \
   objects, {!Types.type-byte_match_set} objects, and other predicates that identify the requests \
   that you want to block. If you add more than one predicate to a \
   {!Types.type-create_rule_response.rule}, a request must match all of the specifications to be \
   allowed or blocked. For example, suppose that you add the following to a \
   {!Types.type-create_rule_response.rule}:\n\n\
  \ \n\
   {ul {- An {!Types.type-ip_set} that matches the IP address [192.0.2.44/32]} {- A \
   {!Types.type-byte_match_set} that matches [BadBot] in the [User-Agent] header}}\n\
  \ You then add the {!Types.type-create_rule_response.rule} to a {!Types.type-web_ac_l} and \
   specify that you want to blocks requests that satisfy the \
   {!Types.type-create_rule_response.rule}. For a request to be blocked, it must come from the IP \
   address 192.0.2.44 {i and} the [User-Agent] header in the request must contain the value \
   [BadBot].\n\n\
  \ To create and configure a {!Types.type-create_rule_response.rule}, perform the following \
   steps:\n\n\
  \ \n\
   {ol {- Create and update the predicates that you want to include in the \
   {!Types.type-create_rule_response.rule}. For more information, see \
   {!module-CreateByteMatchSet}, {!module-CreateIPSet}, and {!module-CreateSqlInjectionMatchSet}.} \
   {- Use {!module-GetChangeToken} to get the change token that you provide in the \
   {!Types.type-create_rule_request.change_token} parameter of a {!module-CreateRule} request.} {- \
   Submit a {!module-CreateRule} request.} {- Use {!module-GetChangeToken} to get the change token \
   that you provide in the {!Types.type-create_rule_request.change_token} parameter of an \
   {!module-UpdateRule} request.} {- Submit an {!module-UpdateRule} request to specify the \
   predicates that you want to include in the {!Types.type-create_rule_response.rule}.} {- Create \
   and update a {!Types.type-web_ac_l} that contains the {!Types.type-create_rule_response.rule}. \
   For more information, see {!module-CreateWebACL}.}}\n\
  \ For more information about how to use the AWS WAF API to allow or block HTTP requests, see the \
   {{: https://docs.aws.amazon.com/waf/latest/developerguide/ }AWS WAF Developer Guide}."]

module CreateRuleGroup : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFBadRequestException of waf_bad_request_exception
    | `WAFDisallowedNameException of waf_disallowed_name_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFStaleDataException of waf_stale_data_exception
    | `WAFTagOperationException of waf_tag_operation_exception
    | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_rule_group_request ->
    ( create_rule_group_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFBadRequestException of waf_bad_request_exception
      | `WAFDisallowedNameException of waf_disallowed_name_exception
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFStaleDataException of waf_stale_data_exception
      | `WAFTagOperationException of waf_tag_operation_exception
      | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_rule_group_request ->
    ( create_rule_group_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFBadRequestException of waf_bad_request_exception
      | `WAFDisallowedNameException of waf_disallowed_name_exception
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFStaleDataException of waf_stale_data_exception
      | `WAFTagOperationException of waf_tag_operation_exception
      | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Creates a {!Types.type-create_rule_group_response.rule_group}. A rule group is a collection \
   of predefined rules that you add to a web ACL. You use {!module-UpdateRuleGroup} to add rules \
   to the rule group.\n\n\
  \ Rule groups are subject to the following limits:\n\n\
  \ \n\
   {ul {- Three rule groups per account. You can request an increase to this limit by contacting \
   customer support.} {- One rule group per web ACL.} {- Ten rules per rule group.}}\n\
  \ For more information about how to use the AWS WAF API to allow or block HTTP requests, see the \
   {{: https://docs.aws.amazon.com/waf/latest/developerguide/ }AWS WAF Developer Guide}."]

module CreateSizeConstraintSet : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFDisallowedNameException of waf_disallowed_name_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFStaleDataException of waf_stale_data_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_size_constraint_set_request ->
    ( create_size_constraint_set_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFDisallowedNameException of waf_disallowed_name_exception
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFStaleDataException of waf_stale_data_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_size_constraint_set_request ->
    ( create_size_constraint_set_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFDisallowedNameException of waf_disallowed_name_exception
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFStaleDataException of waf_stale_data_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Creates a {!Types.type-create_size_constraint_set_response.size_constraint_set}. You then use \
   {!module-UpdateSizeConstraintSet} to identify the part of a web request that you want AWS WAF \
   to check for length, such as the length of the [User-Agent] header or the length of the query \
   string. For example, you can create a \
   {!Types.type-create_size_constraint_set_response.size_constraint_set} that matches any requests \
   that have a query string that is longer than 100 bytes. You can then configure AWS WAF to \
   reject those requests.\n\n\
  \ To create and configure a \
   {!Types.type-create_size_constraint_set_response.size_constraint_set}, perform the following \
   steps:\n\n\
  \ \n\
   {ol {- Use {!module-GetChangeToken} to get the change token that you provide in the \
   {!Types.type-create_size_constraint_set_request.change_token} parameter of a \
   {!module-CreateSizeConstraintSet} request.} {- Submit a {!module-CreateSizeConstraintSet} \
   request.} {- Use {!module-GetChangeToken} to get the change token that you provide in the \
   {!Types.type-create_size_constraint_set_request.change_token} parameter of an \
   {!module-UpdateSizeConstraintSet} request.} {- Submit an {!module-UpdateSizeConstraintSet} \
   request to specify the part of the request that you want AWS WAF to inspect (for example, the \
   header or the URI) and the value that you want AWS WAF to watch for.}}\n\
  \ For more information about how to use the AWS WAF API to allow or block HTTP requests, see the \
   {{: https://docs.aws.amazon.com/waf/latest/developerguide/ }AWS WAF Developer Guide}."]

module CreateSqlInjectionMatchSet : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFDisallowedNameException of waf_disallowed_name_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFStaleDataException of waf_stale_data_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_sql_injection_match_set_request ->
    ( create_sql_injection_match_set_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFDisallowedNameException of waf_disallowed_name_exception
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFStaleDataException of waf_stale_data_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_sql_injection_match_set_request ->
    ( create_sql_injection_match_set_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFDisallowedNameException of waf_disallowed_name_exception
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFStaleDataException of waf_stale_data_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Creates a {!Types.type-create_sql_injection_match_set_response.sql_injection_match_set}, \
   which you use to allow, block, or count requests that contain snippets of SQL code in a \
   specified part of web requests. AWS WAF searches for character sequences that are likely to be \
   malicious strings.\n\n\
  \ To create and configure a \
   {!Types.type-create_sql_injection_match_set_response.sql_injection_match_set}, perform the \
   following steps:\n\n\
  \ \n\
   {ol {- Use {!module-GetChangeToken} to get the change token that you provide in the \
   {!Types.type-create_sql_injection_match_set_request.change_token} parameter of a \
   {!module-CreateSqlInjectionMatchSet} request.} {- Submit a {!module-CreateSqlInjectionMatchSet} \
   request.} {- Use {!module-GetChangeToken} to get the change token that you provide in the \
   {!Types.type-create_sql_injection_match_set_request.change_token} parameter of an \
   {!module-UpdateSqlInjectionMatchSet} request.} {- Submit an \
   {!module-UpdateSqlInjectionMatchSet} request to specify the parts of web requests in which you \
   want to allow, block, or count malicious SQL code.}}\n\
  \ For more information about how to use the AWS WAF API to allow or block HTTP requests, see the \
   {{: https://docs.aws.amazon.com/waf/latest/developerguide/ }AWS WAF Developer Guide}."]

module CreateWebACL : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFBadRequestException of waf_bad_request_exception
    | `WAFDisallowedNameException of waf_disallowed_name_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFStaleDataException of waf_stale_data_exception
    | `WAFTagOperationException of waf_tag_operation_exception
    | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_web_acl_request ->
    ( create_web_acl_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFBadRequestException of waf_bad_request_exception
      | `WAFDisallowedNameException of waf_disallowed_name_exception
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFStaleDataException of waf_stale_data_exception
      | `WAFTagOperationException of waf_tag_operation_exception
      | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_web_acl_request ->
    ( create_web_acl_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFBadRequestException of waf_bad_request_exception
      | `WAFDisallowedNameException of waf_disallowed_name_exception
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFStaleDataException of waf_stale_data_exception
      | `WAFTagOperationException of waf_tag_operation_exception
      | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Creates a {!Types.type-create_web_acl_response.web_ac_l}, which contains the [Rules] that \
   identify the CloudFront web requests that you want to allow, block, or count. AWS WAF evaluates \
   [Rules] in order based on the value of [Priority] for each {!Types.type-rule}.\n\n\
  \ You also specify a default action, either [ALLOW] or [BLOCK]. If a web request doesn't match \
   any of the [Rules] in a {!Types.type-create_web_acl_response.web_ac_l}, AWS WAF responds to the \
   request with the default action. \n\n\
  \ To create and configure a {!Types.type-create_web_acl_response.web_ac_l}, perform the \
   following steps:\n\n\
  \ \n\
   {ol {- Create and update the {!Types.type-byte_match_set} objects and other predicates that you \
   want to include in [Rules]. For more information, see {!module-CreateByteMatchSet}, \
   {!module-UpdateByteMatchSet}, {!module-CreateIPSet}, {!module-UpdateIPSet}, \
   {!module-CreateSqlInjectionMatchSet}, and {!module-UpdateSqlInjectionMatchSet}.} {- Create and \
   update the [Rules] that you want to include in the \
   {!Types.type-create_web_acl_response.web_ac_l}. For more information, see {!module-CreateRule} \
   and {!module-UpdateRule}.} {- Use {!module-GetChangeToken} to get the change token that you \
   provide in the {!Types.type-create_web_acl_request.change_token} parameter of a \
   {!module-CreateWebACL} request.} {- Submit a {!module-CreateWebACL} request.} {- Use \
   {!module-GetChangeToken} to get the change token that you provide in the \
   {!Types.type-create_web_acl_request.change_token} parameter of an {!module-UpdateWebACL} \
   request.} {- Submit an {!module-UpdateWebACL} request to specify the [Rules] that you want to \
   include in the {!Types.type-create_web_acl_response.web_ac_l}, to specify the default action, \
   and to associate the {!Types.type-create_web_acl_response.web_ac_l} with a CloudFront \
   distribution.}}\n\
  \ For more information about how to use the AWS WAF API, see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/ }AWS WAF Developer Guide}."]

module CreateWebACLMigrationStack : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFEntityMigrationException of waf_entity_migration_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_web_acl_migration_stack_request ->
    ( create_web_acl_migration_stack_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFEntityMigrationException of waf_entity_migration_exception
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidOperationException of waf_invalid_operation_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_web_acl_migration_stack_request ->
    ( create_web_acl_migration_stack_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFEntityMigrationException of waf_entity_migration_exception
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidOperationException of waf_invalid_operation_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates an AWS CloudFormation WAFV2 template for the specified web ACL in the specified Amazon \
   S3 bucket. Then, in CloudFormation, you create a stack from the template, to create the web ACL \
   and its resources in AWS WAFV2. Use this to migrate your AWS WAF Classic web ACL to the latest \
   version of AWS WAF.\n\n\
  \ This is part of a larger migration procedure for web ACLs from AWS WAF Classic to the latest \
   version of AWS WAF. For the full procedure, including caveats and manual steps to complete the \
   migration and switch over to the new web ACL, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-migrating-from-classic.html \
   }Migrating your AWS WAF Classic resources to AWS WAF} in the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}."]

module CreateXssMatchSet : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFDisallowedNameException of waf_disallowed_name_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFStaleDataException of waf_stale_data_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_xss_match_set_request ->
    ( create_xss_match_set_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFDisallowedNameException of waf_disallowed_name_exception
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFStaleDataException of waf_stale_data_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_xss_match_set_request ->
    ( create_xss_match_set_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFDisallowedNameException of waf_disallowed_name_exception
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFStaleDataException of waf_stale_data_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Creates an {!Types.type-create_xss_match_set_response.xss_match_set}, which you use to allow, \
   block, or count requests that contain cross-site scripting attacks in the specified part of web \
   requests. AWS WAF searches for character sequences that are likely to be malicious strings.\n\n\
  \ To create and configure an {!Types.type-create_xss_match_set_response.xss_match_set}, perform \
   the following steps:\n\n\
  \ \n\
   {ol {- Use {!module-GetChangeToken} to get the change token that you provide in the \
   {!Types.type-create_xss_match_set_request.change_token} parameter of a \
   {!module-CreateXssMatchSet} request.} {- Submit a {!module-CreateXssMatchSet} request.} {- Use \
   {!module-GetChangeToken} to get the change token that you provide in the \
   {!Types.type-create_xss_match_set_request.change_token} parameter of an \
   {!module-UpdateXssMatchSet} request.} {- Submit an {!module-UpdateXssMatchSet} request to \
   specify the parts of web requests in which you want to allow, block, or count cross-site \
   scripting attacks.}}\n\
  \ For more information about how to use the AWS WAF API to allow or block HTTP requests, see the \
   {{: https://docs.aws.amazon.com/waf/latest/developerguide/ }AWS WAF Developer Guide}."]

module DeleteByteMatchSet : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFReferencedItemException of waf_referenced_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_byte_match_set_request ->
    ( delete_byte_match_set_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFReferencedItemException of waf_referenced_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_byte_match_set_request ->
    ( delete_byte_match_set_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFReferencedItemException of waf_referenced_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Permanently deletes a {!Types.type-byte_match_set}. You can't delete a \
   {!Types.type-byte_match_set} if it's still used in any [Rules] or if it still includes any \
   {!Types.type-byte_match_tuple} objects (any filters).\n\n\
  \ If you just want to remove a {!Types.type-byte_match_set} from a {!Types.type-rule}, use \
   {!module-UpdateRule}.\n\n\
  \ To permanently delete a {!Types.type-byte_match_set}, perform the following steps:\n\n\
  \ \n\
   {ol {- Update the {!Types.type-byte_match_set} to remove filters, if any. For more information, \
   see {!module-UpdateByteMatchSet}.} {- Use {!module-GetChangeToken} to get the change token that \
   you provide in the {!Types.type-delete_byte_match_set_request.change_token} parameter of a \
   {!module-DeleteByteMatchSet} request.} {- Submit a {!module-DeleteByteMatchSet} request.}}"]

module DeleteGeoMatchSet : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFReferencedItemException of waf_referenced_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_geo_match_set_request ->
    ( delete_geo_match_set_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFReferencedItemException of waf_referenced_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_geo_match_set_request ->
    ( delete_geo_match_set_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFReferencedItemException of waf_referenced_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Permanently deletes a {!Types.type-geo_match_set}. You can't delete a \
   {!Types.type-geo_match_set} if it's still used in any [Rules] or if it still includes any \
   countries.\n\n\
  \ If you just want to remove a {!Types.type-geo_match_set} from a {!Types.type-rule}, use \
   {!module-UpdateRule}.\n\n\
  \ To permanently delete a {!Types.type-geo_match_set} from AWS WAF, perform the following steps:\n\n\
  \ \n\
   {ol {- Update the {!Types.type-geo_match_set} to remove any countries. For more information, \
   see {!module-UpdateGeoMatchSet}.} {- Use {!module-GetChangeToken} to get the change token that \
   you provide in the {!Types.type-delete_geo_match_set_request.change_token} parameter of a \
   {!module-DeleteGeoMatchSet} request.} {- Submit a {!module-DeleteGeoMatchSet} request.}}"]

module DeleteIPSet : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFReferencedItemException of waf_referenced_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_ip_set_request ->
    ( delete_ip_set_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFReferencedItemException of waf_referenced_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_ip_set_request ->
    ( delete_ip_set_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFReferencedItemException of waf_referenced_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Permanently deletes an {!Types.type-ip_set}. You can't delete an {!Types.type-ip_set} if it's \
   still used in any [Rules] or if it still includes any IP addresses.\n\n\
  \ If you just want to remove an {!Types.type-ip_set} from a {!Types.type-rule}, use \
   {!module-UpdateRule}.\n\n\
  \ To permanently delete an {!Types.type-ip_set} from AWS WAF, perform the following steps:\n\n\
  \ \n\
   {ol {- Update the {!Types.type-ip_set} to remove IP address ranges, if any. For more \
   information, see {!module-UpdateIPSet}.} {- Use {!module-GetChangeToken} to get the change \
   token that you provide in the {!Types.type-delete_ip_set_request.change_token} parameter of a \
   {!module-DeleteIPSet} request.} {- Submit a {!module-DeleteIPSet} request.}}"]

module DeleteLoggingConfiguration : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_logging_configuration_request ->
    ( delete_logging_configuration_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_logging_configuration_request ->
    ( delete_logging_configuration_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Permanently deletes the {!Types.type-logging_configuration} from the specified web ACL."]

module DeletePermissionPolicy : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_permission_policy_request ->
    ( delete_permission_policy_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_permission_policy_request ->
    ( delete_permission_policy_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Permanently deletes an IAM policy from the specified RuleGroup.\n\n\
  \ The user making the request must be the owner of the RuleGroup."]

module DeleteRateBasedRule : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFReferencedItemException of waf_referenced_item_exception
    | `WAFStaleDataException of waf_stale_data_exception
    | `WAFTagOperationException of waf_tag_operation_exception
    | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_rate_based_rule_request ->
    ( delete_rate_based_rule_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFReferencedItemException of waf_referenced_item_exception
      | `WAFStaleDataException of waf_stale_data_exception
      | `WAFTagOperationException of waf_tag_operation_exception
      | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_rate_based_rule_request ->
    ( delete_rate_based_rule_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFReferencedItemException of waf_referenced_item_exception
      | `WAFStaleDataException of waf_stale_data_exception
      | `WAFTagOperationException of waf_tag_operation_exception
      | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Permanently deletes a {!Types.type-rate_based_rule}. You can't delete a rule if it's still \
   used in any {!Types.type-web_ac_l} objects or if it still includes any predicates, such as \
   {!Types.type-byte_match_set} objects.\n\n\
  \ If you just want to remove a rule from a {!Types.type-web_ac_l}, use {!module-UpdateWebACL}.\n\n\
  \ To permanently delete a {!Types.type-rate_based_rule} from AWS WAF, perform the following \
   steps:\n\n\
  \ \n\
   {ol {- Update the {!Types.type-rate_based_rule} to remove predicates, if any. For more \
   information, see {!module-UpdateRateBasedRule}.} {- Use {!module-GetChangeToken} to get the \
   change token that you provide in the {!Types.type-delete_rate_based_rule_request.change_token} \
   parameter of a {!module-DeleteRateBasedRule} request.} {- Submit a \
   {!module-DeleteRateBasedRule} request.}}"]

module DeleteRegexMatchSet : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFReferencedItemException of waf_referenced_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_regex_match_set_request ->
    ( delete_regex_match_set_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFReferencedItemException of waf_referenced_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_regex_match_set_request ->
    ( delete_regex_match_set_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFReferencedItemException of waf_referenced_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Permanently deletes a {!Types.type-regex_match_set}. You can't delete a \
   {!Types.type-regex_match_set} if it's still used in any [Rules] or if it still includes any \
   {!Types.type-regex_match_tuples} objects (any filters).\n\n\
  \ If you just want to remove a {!Types.type-regex_match_set} from a {!Types.type-rule}, use \
   {!module-UpdateRule}.\n\n\
  \ To permanently delete a {!Types.type-regex_match_set}, perform the following steps:\n\n\
  \ \n\
   {ol {- Update the {!Types.type-regex_match_set} to remove filters, if any. For more \
   information, see {!module-UpdateRegexMatchSet}.} {- Use {!module-GetChangeToken} to get the \
   change token that you provide in the {!Types.type-delete_regex_match_set_request.change_token} \
   parameter of a {!module-DeleteRegexMatchSet} request.} {- Submit a \
   {!module-DeleteRegexMatchSet} request.}}"]

module DeleteRegexPatternSet : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFReferencedItemException of waf_referenced_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_regex_pattern_set_request ->
    ( delete_regex_pattern_set_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFReferencedItemException of waf_referenced_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_regex_pattern_set_request ->
    ( delete_regex_pattern_set_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFReferencedItemException of waf_referenced_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Permanently deletes a {!Types.type-regex_pattern_set}. You can't delete a \
   {!Types.type-regex_pattern_set} if it's still used in any {!Types.type-regex_match_set} or if \
   the {!Types.type-regex_pattern_set} is not empty."]

module DeleteRule : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFReferencedItemException of waf_referenced_item_exception
    | `WAFStaleDataException of waf_stale_data_exception
    | `WAFTagOperationException of waf_tag_operation_exception
    | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_rule_request ->
    ( delete_rule_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFReferencedItemException of waf_referenced_item_exception
      | `WAFStaleDataException of waf_stale_data_exception
      | `WAFTagOperationException of waf_tag_operation_exception
      | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_rule_request ->
    ( delete_rule_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFReferencedItemException of waf_referenced_item_exception
      | `WAFStaleDataException of waf_stale_data_exception
      | `WAFTagOperationException of waf_tag_operation_exception
      | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Permanently deletes a {!Types.type-rule}. You can't delete a {!Types.type-rule} if it's still \
   used in any {!Types.type-web_ac_l} objects or if it still includes any predicates, such as \
   {!Types.type-byte_match_set} objects.\n\n\
  \ If you just want to remove a {!Types.type-rule} from a {!Types.type-web_ac_l}, use \
   {!module-UpdateWebACL}.\n\n\
  \ To permanently delete a {!Types.type-rule} from AWS WAF, perform the following steps:\n\n\
  \ \n\
   {ol {- Update the {!Types.type-rule} to remove predicates, if any. For more information, see \
   {!module-UpdateRule}.} {- Use {!module-GetChangeToken} to get the change token that you provide \
   in the {!Types.type-delete_rule_request.change_token} parameter of a {!module-DeleteRule} \
   request.} {- Submit a {!module-DeleteRule} request.}}"]

module DeleteRuleGroup : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFReferencedItemException of waf_referenced_item_exception
    | `WAFStaleDataException of waf_stale_data_exception
    | `WAFTagOperationException of waf_tag_operation_exception
    | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_rule_group_request ->
    ( delete_rule_group_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidOperationException of waf_invalid_operation_exception
      | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFReferencedItemException of waf_referenced_item_exception
      | `WAFStaleDataException of waf_stale_data_exception
      | `WAFTagOperationException of waf_tag_operation_exception
      | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_rule_group_request ->
    ( delete_rule_group_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidOperationException of waf_invalid_operation_exception
      | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFReferencedItemException of waf_referenced_item_exception
      | `WAFStaleDataException of waf_stale_data_exception
      | `WAFTagOperationException of waf_tag_operation_exception
      | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Permanently deletes a {!Types.type-rule_group}. You can't delete a {!Types.type-rule_group} \
   if it's still used in any {!Types.type-web_ac_l} objects or if it still includes any rules.\n\n\
  \ If you just want to remove a {!Types.type-rule_group} from a {!Types.type-web_ac_l}, use \
   {!module-UpdateWebACL}.\n\n\
  \ To permanently delete a {!Types.type-rule_group} from AWS WAF, perform the following steps:\n\n\
  \ \n\
   {ol {- Update the {!Types.type-rule_group} to remove rules, if any. For more information, see \
   {!module-UpdateRuleGroup}.} {- Use {!module-GetChangeToken} to get the change token that you \
   provide in the {!Types.type-delete_rule_group_request.change_token} parameter of a \
   {!module-DeleteRuleGroup} request.} {- Submit a {!module-DeleteRuleGroup} request.}}"]

module DeleteSizeConstraintSet : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFReferencedItemException of waf_referenced_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_size_constraint_set_request ->
    ( delete_size_constraint_set_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFReferencedItemException of waf_referenced_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_size_constraint_set_request ->
    ( delete_size_constraint_set_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFReferencedItemException of waf_referenced_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Permanently deletes a {!Types.type-size_constraint_set}. You can't delete a \
   {!Types.type-size_constraint_set} if it's still used in any [Rules] or if it still includes any \
   {!Types.type-size_constraint} objects (any filters).\n\n\
  \ If you just want to remove a {!Types.type-size_constraint_set} from a {!Types.type-rule}, use \
   {!module-UpdateRule}.\n\n\
  \ To permanently delete a {!Types.type-size_constraint_set}, perform the following steps:\n\n\
  \ \n\
   {ol {- Update the {!Types.type-size_constraint_set} to remove filters, if any. For more \
   information, see {!module-UpdateSizeConstraintSet}.} {- Use {!module-GetChangeToken} to get the \
   change token that you provide in the \
   {!Types.type-delete_size_constraint_set_request.change_token} parameter of a \
   {!module-DeleteSizeConstraintSet} request.} {- Submit a {!module-DeleteSizeConstraintSet} \
   request.}}"]

module DeleteSqlInjectionMatchSet : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFReferencedItemException of waf_referenced_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_sql_injection_match_set_request ->
    ( delete_sql_injection_match_set_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFReferencedItemException of waf_referenced_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_sql_injection_match_set_request ->
    ( delete_sql_injection_match_set_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFReferencedItemException of waf_referenced_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Permanently deletes a {!Types.type-sql_injection_match_set}. You can't delete a \
   {!Types.type-sql_injection_match_set} if it's still used in any [Rules] or if it still contains \
   any {!Types.type-sql_injection_match_tuple} objects.\n\n\
  \ If you just want to remove a {!Types.type-sql_injection_match_set} from a {!Types.type-rule}, \
   use {!module-UpdateRule}.\n\n\
  \ To permanently delete a {!Types.type-sql_injection_match_set} from AWS WAF, perform the \
   following steps:\n\n\
  \ \n\
   {ol {- Update the {!Types.type-sql_injection_match_set} to remove filters, if any. For more \
   information, see {!module-UpdateSqlInjectionMatchSet}.} {- Use {!module-GetChangeToken} to get \
   the change token that you provide in the \
   {!Types.type-delete_sql_injection_match_set_request.change_token} parameter of a \
   {!module-DeleteSqlInjectionMatchSet} request.} {- Submit a {!module-DeleteSqlInjectionMatchSet} \
   request.}}"]

module DeleteWebACL : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFReferencedItemException of waf_referenced_item_exception
    | `WAFStaleDataException of waf_stale_data_exception
    | `WAFTagOperationException of waf_tag_operation_exception
    | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_web_acl_request ->
    ( delete_web_acl_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFReferencedItemException of waf_referenced_item_exception
      | `WAFStaleDataException of waf_stale_data_exception
      | `WAFTagOperationException of waf_tag_operation_exception
      | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_web_acl_request ->
    ( delete_web_acl_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFReferencedItemException of waf_referenced_item_exception
      | `WAFStaleDataException of waf_stale_data_exception
      | `WAFTagOperationException of waf_tag_operation_exception
      | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Permanently deletes a {!Types.type-web_ac_l}. You can't delete a {!Types.type-web_ac_l} if it \
   still contains any [Rules].\n\n\
  \ To delete a {!Types.type-web_ac_l}, perform the following steps:\n\n\
  \ \n\
   {ol {- Update the {!Types.type-web_ac_l} to remove [Rules], if any. For more information, see \
   {!module-UpdateWebACL}.} {- Use {!module-GetChangeToken} to get the change token that you \
   provide in the {!Types.type-delete_web_acl_request.change_token} parameter of a \
   {!module-DeleteWebACL} request.} {- Submit a {!module-DeleteWebACL} request.}}"]

module DeleteXssMatchSet : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFReferencedItemException of waf_referenced_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_xss_match_set_request ->
    ( delete_xss_match_set_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFReferencedItemException of waf_referenced_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_xss_match_set_request ->
    ( delete_xss_match_set_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonEmptyEntityException of waf_non_empty_entity_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFReferencedItemException of waf_referenced_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Permanently deletes an {!Types.type-xss_match_set}. You can't delete an \
   {!Types.type-xss_match_set} if it's still used in any [Rules] or if it still contains any \
   {!Types.type-xss_match_tuple} objects.\n\n\
  \ If you just want to remove an {!Types.type-xss_match_set} from a {!Types.type-rule}, use \
   {!module-UpdateRule}.\n\n\
  \ To permanently delete an {!Types.type-xss_match_set} from AWS WAF, perform the following \
   steps:\n\n\
  \ \n\
   {ol {- Update the {!Types.type-xss_match_set} to remove filters, if any. For more information, \
   see {!module-UpdateXssMatchSet}.} {- Use {!module-GetChangeToken} to get the change token that \
   you provide in the {!Types.type-delete_xss_match_set_request.change_token} parameter of a \
   {!module-DeleteXssMatchSet} request.} {- Submit a {!module-DeleteXssMatchSet} request.}}"]

module DisassociateWebACL : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    disassociate_web_acl_request ->
    ( disassociate_web_acl_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    disassociate_web_acl_request ->
    ( disassociate_web_acl_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic Regional} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Removes a web ACL from the specified resource, either an application load balancer or Amazon \
   API Gateway stage."]

module GetByteMatchSet : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_byte_match_set_request ->
    ( get_byte_match_set_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_byte_match_set_request ->
    ( get_byte_match_set_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Returns the {!Types.type-get_byte_match_set_response.byte_match_set} specified by \
   {!Types.type-get_byte_match_set_request.byte_match_set_id}."]

module GetChangeToken : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_change_token_request ->
    ( get_change_token_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_change_token_request ->
    ( get_change_token_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  When you want to create, update, or delete AWS WAF objects, get a change token and include \
   the change token in the create, update, or delete request. Change tokens ensure that your \
   application doesn't submit conflicting requests to AWS WAF.\n\n\
  \ Each create, update, or delete request must use a unique change token. If your application \
   submits a {!module-GetChangeToken} request and then submits a second {!module-GetChangeToken} \
   request before submitting a create, update, or delete request, the second \
   {!module-GetChangeToken} request returns the same value as the first {!module-GetChangeToken} \
   request.\n\n\
  \ When you use a change token in a create, update, or delete request, the status of the change \
   token changes to [PENDING], which indicates that AWS WAF is propagating the change to all AWS \
   WAF servers. Use {!module-GetChangeTokenStatus} to determine the status of your change token."]

module GetChangeTokenStatus : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_change_token_status_request ->
    ( get_change_token_status_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_change_token_status_request ->
    ( get_change_token_status_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Returns the status of a {!Types.type-get_change_token_status_request.change_token} that you \
   got by calling {!module-GetChangeToken}. \
   {!Types.type-get_change_token_status_response.change_token_status} is one of the following \
   values:\n\n\
  \ \n\
   {ul {- [PROVISIONED]: You requested the change token by calling {!module-GetChangeToken}, but \
   you haven't used it yet in a call to create, update, or delete an AWS WAF object.} {- \
   [PENDING]: AWS WAF is propagating the create, update, or delete request to all AWS WAF \
   servers.} {- [INSYNC]: Propagation is complete.}}"]

module GetGeoMatchSet : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_geo_match_set_request ->
    ( get_geo_match_set_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_geo_match_set_request ->
    ( get_geo_match_set_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Returns the {!Types.type-get_geo_match_set_response.geo_match_set} that is specified by \
   {!Types.type-get_geo_match_set_request.geo_match_set_id}."]

module GetIPSet : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_ip_set_request ->
    ( get_ip_set_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_ip_set_request ->
    ( get_ip_set_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Returns the {!Types.type-get_ip_set_response.ip_set} that is specified by \
   {!Types.type-get_ip_set_request.ip_set_id}."]

module GetLoggingConfiguration : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_logging_configuration_request ->
    ( get_logging_configuration_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_logging_configuration_request ->
    ( get_logging_configuration_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Returns the {!Types.type-get_logging_configuration_response.logging_configuration} for the \
   specified web ACL."]

module GetPermissionPolicy : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_permission_policy_request ->
    ( get_permission_policy_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_permission_policy_request ->
    ( get_permission_policy_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Returns the IAM policy attached to the RuleGroup."]

module GetRateBasedRule : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_rate_based_rule_request ->
    ( get_rate_based_rule_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_rate_based_rule_request ->
    ( get_rate_based_rule_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Returns the {!Types.type-rate_based_rule} that is specified by the \
   {!Types.type-get_rate_based_rule_request.rule_id} that you included in the \
   {!module-GetRateBasedRule} request."]

module GetRateBasedRuleManagedKeys : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_rate_based_rule_managed_keys_request ->
    ( get_rate_based_rule_managed_keys_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_rate_based_rule_managed_keys_request ->
    ( get_rate_based_rule_managed_keys_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Returns an array of IP addresses currently being blocked by the {!Types.type-rate_based_rule} \
   that is specified by the {!Types.type-get_rate_based_rule_managed_keys_request.rule_id}. The \
   maximum number of managed keys that will be blocked is 10,000. If more than 10,000 addresses \
   exceed the rate limit, the 10,000 addresses with the highest rates will be blocked."]

module GetRegexMatchSet : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_regex_match_set_request ->
    ( get_regex_match_set_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_regex_match_set_request ->
    ( get_regex_match_set_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Returns the {!Types.type-get_regex_match_set_response.regex_match_set} specified by \
   {!Types.type-get_regex_match_set_request.regex_match_set_id}."]

module GetRegexPatternSet : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_regex_pattern_set_request ->
    ( get_regex_pattern_set_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_regex_pattern_set_request ->
    ( get_regex_pattern_set_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Returns the {!Types.type-get_regex_pattern_set_response.regex_pattern_set} specified by \
   {!Types.type-get_regex_pattern_set_request.regex_pattern_set_id}."]

module GetRule : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_rule_request ->
    ( get_rule_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_rule_request ->
    ( get_rule_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Returns the {!Types.type-get_rule_response.rule} that is specified by the \
   {!Types.type-get_rule_request.rule_id} that you included in the {!module-GetRule} request."]

module GetRuleGroup : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_rule_group_request ->
    ( get_rule_group_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_rule_group_request ->
    ( get_rule_group_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Returns the {!Types.type-get_rule_group_response.rule_group} that is specified by the \
   {!Types.type-get_rule_group_request.rule_group_id} that you included in the \
   {!module-GetRuleGroup} request.\n\n\
  \ To view the rules in a rule group, use {!module-ListActivatedRulesInRuleGroup}."]

module GetSampledRequests : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_sampled_requests_request ->
    ( get_sampled_requests_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_sampled_requests_request ->
    ( get_sampled_requests_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Gets detailed information about a specified number of requests--a sample--that AWS WAF \
   randomly selects from among the first 5,000 requests that your AWS resource received during a \
   time range that you choose. You can specify a sample size of up to 500 requests, and you can \
   specify any time range in the previous three hours.\n\n\
  \  {!module-GetSampledRequests} returns a time range, which is usually the time range that you \
   specified. However, if your resource (such as a CloudFront distribution) received 5,000 \
   requests before the specified time range elapsed, {!module-GetSampledRequests} returns an \
   updated time range. This new time range indicates the actual period during which AWS WAF \
   selected the requests in the sample."]

module GetSizeConstraintSet : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_size_constraint_set_request ->
    ( get_size_constraint_set_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_size_constraint_set_request ->
    ( get_size_constraint_set_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Returns the {!Types.type-get_size_constraint_set_response.size_constraint_set} specified by \
   {!Types.type-get_size_constraint_set_request.size_constraint_set_id}."]

module GetSqlInjectionMatchSet : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_sql_injection_match_set_request ->
    ( get_sql_injection_match_set_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_sql_injection_match_set_request ->
    ( get_sql_injection_match_set_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Returns the {!Types.type-get_sql_injection_match_set_response.sql_injection_match_set} that \
   is specified by {!Types.type-get_sql_injection_match_set_request.sql_injection_match_set_id}."]

module GetWebACL : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_web_acl_request ->
    ( get_web_acl_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_web_acl_request ->
    ( get_web_acl_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Returns the {!Types.type-get_web_acl_response.web_ac_l} that is specified by \
   {!Types.type-get_web_acl_request.web_acl_id}."]

module GetWebACLForResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFUnavailableEntityException of waf_unavailable_entity_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_web_acl_for_resource_request ->
    ( get_web_acl_for_resource_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFUnavailableEntityException of waf_unavailable_entity_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_web_acl_for_resource_request ->
    ( get_web_acl_for_resource_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFUnavailableEntityException of waf_unavailable_entity_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic Regional} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Returns the web ACL for the specified resource, either an application load balancer or Amazon \
   API Gateway stage."]

module GetXssMatchSet : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_xss_match_set_request ->
    ( get_xss_match_set_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_xss_match_set_request ->
    ( get_xss_match_set_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Returns the {!Types.type-get_xss_match_set_response.xss_match_set} that is specified by \
   {!Types.type-get_xss_match_set_request.xss_match_set_id}."]

module ListActivatedRulesInRuleGroup : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_activated_rules_in_rule_group_request ->
    ( list_activated_rules_in_rule_group_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_activated_rules_in_rule_group_request ->
    ( list_activated_rules_in_rule_group_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Returns an array of {!Types.type-activated_rule} objects."]

module ListByteMatchSets : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_byte_match_sets_request ->
    ( list_byte_match_sets_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_byte_match_sets_request ->
    ( list_byte_match_sets_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Returns an array of {!Types.type-byte_match_set_summary} objects."]

module ListGeoMatchSets : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_geo_match_sets_request ->
    ( list_geo_match_sets_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_geo_match_sets_request ->
    ( list_geo_match_sets_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Returns an array of {!Types.type-geo_match_set_summary} objects in the response."]

module ListIPSets : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_ip_sets_request ->
    ( list_ip_sets_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_ip_sets_request ->
    ( list_ip_sets_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Returns an array of {!Types.type-ip_set_summary} objects in the response."]

module ListLoggingConfigurations : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_logging_configurations_request ->
    ( list_logging_configurations_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_logging_configurations_request ->
    ( list_logging_configurations_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Returns an array of {!Types.type-logging_configuration} objects."]

module ListRateBasedRules : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_rate_based_rules_request ->
    ( list_rate_based_rules_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_rate_based_rules_request ->
    ( list_rate_based_rules_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Returns an array of {!Types.type-rule_summary} objects."]

module ListRegexMatchSets : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_regex_match_sets_request ->
    ( list_regex_match_sets_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_regex_match_sets_request ->
    ( list_regex_match_sets_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Returns an array of {!Types.type-regex_match_set_summary} objects."]

module ListRegexPatternSets : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_regex_pattern_sets_request ->
    ( list_regex_pattern_sets_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_regex_pattern_sets_request ->
    ( list_regex_pattern_sets_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Returns an array of {!Types.type-regex_pattern_set_summary} objects."]

module ListResourcesForWebACL : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_resources_for_web_acl_request ->
    ( list_resources_for_web_acl_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_resources_for_web_acl_request ->
    ( list_resources_for_web_acl_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic Regional} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Returns an array of resources associated with the specified web ACL."]

module ListRuleGroups : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_rule_groups_request ->
    ( list_rule_groups_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_rule_groups_request ->
    ( list_rule_groups_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Returns an array of {!Types.type-rule_group} objects."]

module ListRules : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_rules_request ->
    ( list_rules_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_rules_request ->
    ( list_rules_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Returns an array of {!Types.type-rule_summary} objects."]

module ListSizeConstraintSets : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_size_constraint_sets_request ->
    ( list_size_constraint_sets_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_size_constraint_sets_request ->
    ( list_size_constraint_sets_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Returns an array of {!Types.type-size_constraint_set_summary} objects."]

module ListSqlInjectionMatchSets : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_sql_injection_match_sets_request ->
    ( list_sql_injection_match_sets_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_sql_injection_match_sets_request ->
    ( list_sql_injection_match_sets_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Returns an array of {!Types.type-sql_injection_match_set} objects."]

module ListSubscribedRuleGroups : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_subscribed_rule_groups_request ->
    ( list_subscribed_rule_groups_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_subscribed_rule_groups_request ->
    ( list_subscribed_rule_groups_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Returns an array of {!Types.type-rule_group} objects that you are subscribed to."]

module ListTagsForResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFBadRequestException of waf_bad_request_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFTagOperationException of waf_tag_operation_exception
    | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_tags_for_resource_request ->
    ( list_tags_for_resource_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFBadRequestException of waf_bad_request_exception
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFTagOperationException of waf_tag_operation_exception
      | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_tags_for_resource_request ->
    ( list_tags_for_resource_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFBadRequestException of waf_bad_request_exception
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFTagOperationException of waf_tag_operation_exception
      | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Retrieves the tags associated with the specified AWS resource. Tags are key:value pairs that \
   you can use to categorize and manage your resources, for purposes like billing. For example, \
   you might set the tag key to \"customer\" and the value to the customer name or ID. You can \
   specify one or more tags to add to each AWS resource, up to 50 tags for a resource.\n\n\
  \ Tagging is only available through the API, SDKs, and CLI. You can't manage or view tags \
   through the AWS WAF Classic console. You can tag the AWS resources that you manage through AWS \
   WAF Classic: web ACLs, rule groups, and rules."]

module ListWebACLs : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_web_ac_ls_request ->
    ( list_web_ac_ls_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_web_ac_ls_request ->
    ( list_web_ac_ls_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Returns an array of {!Types.type-web_acl_summary} objects in the response."]

module ListXssMatchSets : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_xss_match_sets_request ->
    ( list_xss_match_sets_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_xss_match_sets_request ->
    ( list_xss_match_sets_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Returns an array of {!Types.type-xss_match_set} objects."]

module PutLoggingConfiguration : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFServiceLinkedRoleErrorException of waf_service_linked_role_error_exception
    | `WAFStaleDataException of waf_stale_data_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    put_logging_configuration_request ->
    ( put_logging_configuration_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFServiceLinkedRoleErrorException of waf_service_linked_role_error_exception
      | `WAFStaleDataException of waf_stale_data_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    put_logging_configuration_request ->
    ( put_logging_configuration_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFServiceLinkedRoleErrorException of waf_service_linked_role_error_exception
      | `WAFStaleDataException of waf_stale_data_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Associates a {!Types.type-put_logging_configuration_request.logging_configuration} with a \
   specified web ACL.\n\n\
  \ You can access information about all traffic that AWS WAF inspects using the following steps:\n\n\
  \ \n\
   {ol {- Create an Amazon Kinesis Data Firehose. \n\n\
  \ Create the data firehose with a PUT source and in the region that you are operating. However, \
   if you are capturing logs for Amazon CloudFront, always create the firehose in US East (N. \
   Virginia). \n\n\
  \  Do not create the data firehose using a [Kinesis stream] as your source.} {- Associate that \
   firehose to your web ACL using a {!module-PutLoggingConfiguration} request.}}\n\
  \ When you successfully enable logging using a {!module-PutLoggingConfiguration} request, AWS \
   WAF will create a service linked role with the necessary permissions to write logs to the \
   Amazon Kinesis Data Firehose. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/logging.html }Logging Web ACL Traffic \
   Information} in the {i AWS WAF Developer Guide}."]

module PutPermissionPolicy : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidPermissionPolicyException of waf_invalid_permission_policy_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    put_permission_policy_request ->
    ( put_permission_policy_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidPermissionPolicyException of waf_invalid_permission_policy_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    put_permission_policy_request ->
    ( put_permission_policy_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidPermissionPolicyException of waf_invalid_permission_policy_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Attaches an IAM policy to the specified resource. The only supported use for this action is \
   to share a RuleGroup across accounts.\n\n\
  \ The {!module-PutPermissionPolicy} is subject to the following restrictions:\n\n\
  \ \n\
   {ul {- You can attach only one policy with each {!module-PutPermissionPolicy} request.} {- The \
   policy must include an [Effect], {!Types.type-action} and [Principal].} {- [Effect] must \
   specify [Allow].} {- The {!Types.type-action} in the policy must be [waf:UpdateWebACL], \
   [waf-regional:UpdateWebACL], [waf:GetRuleGroup] and [waf-regional:GetRuleGroup] . Any extra or \
   wildcard actions in the policy will be rejected.} {- The policy cannot include a [Resource] \
   parameter.} {- The ARN in the request must be a valid WAF RuleGroup ARN and the RuleGroup must \
   exist in the same region.} {- The user making the request must be the owner of the RuleGroup.} \
   {- Your policy must be composed using IAM Policy version 2012-10-17.}}\n\
  \ For more information, see {{: \
   https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies.html }IAM Policies}. \n\n\
  \ An example of a valid policy parameter is shown in the Examples section below."]

module TagResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFBadRequestException of waf_bad_request_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFTagOperationException of waf_tag_operation_exception
    | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    tag_resource_request ->
    ( tag_resource_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFBadRequestException of waf_bad_request_exception
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFTagOperationException of waf_tag_operation_exception
      | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    tag_resource_request ->
    ( tag_resource_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFBadRequestException of waf_bad_request_exception
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFTagOperationException of waf_tag_operation_exception
      | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Associates tags with the specified AWS resource. Tags are key:value pairs that you can use to \
   categorize and manage your resources, for purposes like billing. For example, you might set the \
   tag key to \"customer\" and the value to the customer name or ID. You can specify one or more \
   tags to add to each AWS resource, up to 50 tags for a resource.\n\n\
  \ Tagging is only available through the API, SDKs, and CLI. You can't manage or view tags \
   through the AWS WAF Classic console. You can use this action to tag the AWS resources that you \
   manage through AWS WAF Classic: web ACLs, rule groups, and rules."]

module UntagResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFBadRequestException of waf_bad_request_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFTagOperationException of waf_tag_operation_exception
    | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    untag_resource_request ->
    ( untag_resource_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFBadRequestException of waf_bad_request_exception
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFTagOperationException of waf_tag_operation_exception
      | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    untag_resource_request ->
    ( untag_resource_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFBadRequestException of waf_bad_request_exception
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFTagOperationException of waf_tag_operation_exception
      | `WAFTagOperationInternalErrorException of waf_tag_operation_internal_error_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use."]

module UpdateByteMatchSet : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFNonexistentContainerException of waf_nonexistent_container_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_byte_match_set_request ->
    ( update_byte_match_set_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidOperationException of waf_invalid_operation_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFNonexistentContainerException of waf_nonexistent_container_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_byte_match_set_request ->
    ( update_byte_match_set_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidOperationException of waf_invalid_operation_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFNonexistentContainerException of waf_nonexistent_container_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Inserts or deletes {!Types.type-byte_match_tuple} objects (filters) in a \
   {!Types.type-byte_match_set}. For each {!Types.type-byte_match_tuple} object, you specify the \
   following values: \n\n\
  \ \n\
   {ul {- Whether to insert or delete the object from the array. If you want to change a \
   {!Types.type-byte_match_set_update} object, you delete the existing object and add a new one.} \
   {- The part of a web request that you want AWS WAF to inspect, such as a query string or the \
   value of the [User-Agent] header.} {- The bytes (typically a string that corresponds with ASCII \
   characters) that you want AWS WAF to look for. For more information, including how you specify \
   the values for the AWS WAF API and the AWS CLI or SDKs, see [TargetString] in the \
   {!Types.type-byte_match_tuple} data type.} {- Where to look, such as at the beginning or the \
   end of a query string.} {- Whether to perform any conversions on the request, such as \
   converting it to lowercase, before inspecting it for the specified string.}}\n\
  \ For example, you can add a {!Types.type-byte_match_set_update} object that matches web \
   requests in which [User-Agent] headers contain the string [BadBot]. You can then configure AWS \
   WAF to block those requests.\n\n\
  \ To create and configure a {!Types.type-byte_match_set}, perform the following steps:\n\n\
  \ \n\
   {ol {- Create a [ByteMatchSet.] For more information, see {!module-CreateByteMatchSet}.} {- Use \
   {!module-GetChangeToken} to get the change token that you provide in the \
   {!Types.type-update_byte_match_set_request.change_token} parameter of an \
   {!module-UpdateByteMatchSet} request.} {- Submit an {!module-UpdateByteMatchSet} request to \
   specify the part of the request that you want AWS WAF to inspect (for example, the header or \
   the URI) and the value that you want AWS WAF to watch for.}}\n\
  \ For more information about how to use the AWS WAF API to allow or block HTTP requests, see the \
   {{: https://docs.aws.amazon.com/waf/latest/developerguide/ }AWS WAF Developer Guide}."]

module UpdateGeoMatchSet : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFNonexistentContainerException of waf_nonexistent_container_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFReferencedItemException of waf_referenced_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_geo_match_set_request ->
    ( update_geo_match_set_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidOperationException of waf_invalid_operation_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFNonexistentContainerException of waf_nonexistent_container_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFReferencedItemException of waf_referenced_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_geo_match_set_request ->
    ( update_geo_match_set_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidOperationException of waf_invalid_operation_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFNonexistentContainerException of waf_nonexistent_container_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFReferencedItemException of waf_referenced_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Inserts or deletes {!Types.type-geo_match_constraint} objects in an \
   {!Types.type-geo_match_set}. For each {!Types.type-geo_match_constraint} object, you specify \
   the following values: \n\n\
  \ \n\
   {ul {- Whether to insert or delete the object from the array. If you want to change an \
   {!Types.type-geo_match_constraint} object, you delete the existing object and add a new one.} \
   {- The [Type]. The only valid value for [Type] is {!Types.type-country}.} {- The [Value], which \
   is a two character code for the country to add to the {!Types.type-geo_match_constraint} \
   object. Valid codes are listed in [GeoMatchConstraint$Value].}}\n\
  \ To create and configure an {!Types.type-geo_match_set}, perform the following steps:\n\n\
  \ \n\
   {ol {- Submit a {!module-CreateGeoMatchSet} request.} {- Use {!module-GetChangeToken} to get \
   the change token that you provide in the \
   {!Types.type-update_geo_match_set_request.change_token} parameter of an \
   {!module-UpdateGeoMatchSet} request.} {- Submit an {!module-UpdateGeoMatchSet} request to \
   specify the country that you want AWS WAF to watch for.}}\n\
  \ When you update an {!Types.type-geo_match_set}, you specify the country that you want to add \
   and/or the country that you want to delete. If you want to change a country, you delete the \
   existing country and add the new one.\n\n\
  \ For more information about how to use the AWS WAF API to allow or block HTTP requests, see the \
   {{: https://docs.aws.amazon.com/waf/latest/developerguide/ }AWS WAF Developer Guide}."]

module UpdateIPSet : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFNonexistentContainerException of waf_nonexistent_container_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFReferencedItemException of waf_referenced_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_ip_set_request ->
    ( update_ip_set_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidOperationException of waf_invalid_operation_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFNonexistentContainerException of waf_nonexistent_container_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFReferencedItemException of waf_referenced_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_ip_set_request ->
    ( update_ip_set_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidOperationException of waf_invalid_operation_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFNonexistentContainerException of waf_nonexistent_container_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFReferencedItemException of waf_referenced_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Inserts or deletes {!Types.type-ip_set_descriptor} objects in an {!Types.type-ip_set}. For \
   each {!Types.type-ip_set_descriptor} object, you specify the following values: \n\n\
  \ \n\
   {ul {- Whether to insert or delete the object from the array. If you want to change an \
   {!Types.type-ip_set_descriptor} object, you delete the existing object and add a new one.} {- \
   The IP address version, [IPv4] or [IPv6].} {- The IP address in CIDR notation, for example, \
   [192.0.2.0/24] (for the range of IP addresses from [192.0.2.0] to [192.0.2.255]) or \
   [192.0.2.44/32] (for the individual IP address [192.0.2.44]).}}\n\
  \ AWS WAF supports IPv4 address ranges: /8 and any range between /16 through /32. AWS WAF \
   supports IPv6 address ranges: /24, /32, /48, /56, /64, and /128. For more information about \
   CIDR notation, see the Wikipedia entry {{: \
   https://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing }Classless Inter-Domain Routing}.\n\n\
  \ IPv6 addresses can be represented using any of the following formats:\n\n\
  \ \n\
   {ul {- 1111:0000:0000:0000:0000:0000:0000:0111/128} {- 1111:0:0:0:0:0:0:0111/128} {- \
   1111::0111/128} {- 1111::111/128}}\n\
  \ You use an {!Types.type-ip_set} to specify which web requests you want to allow or block based \
   on the IP addresses that the requests originated from. For example, if you're receiving a lot \
   of requests from one or a small number of IP addresses and you want to block the requests, you \
   can create an {!Types.type-ip_set} that specifies those IP addresses, and then configure AWS \
   WAF to block the requests. \n\n\
  \ To create and configure an {!Types.type-ip_set}, perform the following steps:\n\n\
  \ \n\
   {ol {- Submit a {!module-CreateIPSet} request.} {- Use {!module-GetChangeToken} to get the \
   change token that you provide in the {!Types.type-update_ip_set_request.change_token} parameter \
   of an {!module-UpdateIPSet} request.} {- Submit an {!module-UpdateIPSet} request to specify the \
   IP addresses that you want AWS WAF to watch for.}}\n\
  \ When you update an {!Types.type-ip_set}, you specify the IP addresses that you want to add \
   and/or the IP addresses that you want to delete. If you want to change an IP address, you \
   delete the existing IP address and add the new one.\n\n\
  \ You can insert a maximum of 1000 addresses in a single request.\n\n\
  \ For more information about how to use the AWS WAF API to allow or block HTTP requests, see the \
   {{: https://docs.aws.amazon.com/waf/latest/developerguide/ }AWS WAF Developer Guide}."]

module UpdateRateBasedRule : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFNonexistentContainerException of waf_nonexistent_container_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFReferencedItemException of waf_referenced_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_rate_based_rule_request ->
    ( update_rate_based_rule_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidOperationException of waf_invalid_operation_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFNonexistentContainerException of waf_nonexistent_container_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFReferencedItemException of waf_referenced_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_rate_based_rule_request ->
    ( update_rate_based_rule_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidOperationException of waf_invalid_operation_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFNonexistentContainerException of waf_nonexistent_container_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFReferencedItemException of waf_referenced_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Inserts or deletes {!Types.type-predicate} objects in a rule and updates the \
   {!Types.type-update_rate_based_rule_request.rate_limit} in the rule. \n\n\
  \ Each {!Types.type-predicate} object identifies a predicate, such as a \
   {!Types.type-byte_match_set} or an {!Types.type-ip_set}, that specifies the web requests that \
   you want to block or count. The {!Types.type-update_rate_based_rule_request.rate_limit} \
   specifies the number of requests every five minutes that triggers the rule.\n\n\
  \ If you add more than one predicate to a {!Types.type-rate_based_rule}, a request must match \
   all the predicates and exceed the {!Types.type-update_rate_based_rule_request.rate_limit} to be \
   counted or blocked. For example, suppose you add the following to a \
   {!Types.type-rate_based_rule}:\n\n\
  \ \n\
   {ul {- An {!Types.type-ip_set} that matches the IP address [192.0.2.44/32]} {- A \
   {!Types.type-byte_match_set} that matches [BadBot] in the [User-Agent] header}}\n\
  \ Further, you specify a {!Types.type-update_rate_based_rule_request.rate_limit} of 1,000.\n\n\
  \ You then add the {!Types.type-rate_based_rule} to a {!Types.type-web_ac_l} and specify that \
   you want to block requests that satisfy the rule. For a request to be blocked, it must come \
   from the IP address 192.0.2.44 {i and} the [User-Agent] header in the request must contain the \
   value [BadBot]. Further, requests that match these two conditions much be received at a rate of \
   more than 1,000 every five minutes. If the rate drops below this limit, AWS WAF no longer \
   blocks the requests.\n\n\
  \ As a second example, suppose you want to limit requests to a particular page on your site. To \
   do this, you could add the following to a {!Types.type-rate_based_rule}:\n\n\
  \ \n\
   {ul {- A {!Types.type-byte_match_set} with {!Types.type-field_to_match} of [URI]} {- A \
   {!Types.type-positional_constraint} of [STARTS_WITH]} {- A [TargetString] of [login]}}\n\
  \ Further, you specify a {!Types.type-update_rate_based_rule_request.rate_limit} of 1,000.\n\n\
  \ By adding this {!Types.type-rate_based_rule} to a {!Types.type-web_ac_l}, you could limit \
   requests to your login page without affecting the rest of your site."]

module UpdateRegexMatchSet : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFDisallowedNameException of waf_disallowed_name_exception
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFNonexistentContainerException of waf_nonexistent_container_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_regex_match_set_request ->
    ( update_regex_match_set_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFDisallowedNameException of waf_disallowed_name_exception
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidOperationException of waf_invalid_operation_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFNonexistentContainerException of waf_nonexistent_container_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_regex_match_set_request ->
    ( update_regex_match_set_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFDisallowedNameException of waf_disallowed_name_exception
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidOperationException of waf_invalid_operation_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFNonexistentContainerException of waf_nonexistent_container_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Inserts or deletes {!Types.type-regex_match_tuple} objects (filters) in a \
   {!Types.type-regex_match_set}. For each {!Types.type-regex_match_set_update} object, you \
   specify the following values: \n\n\
  \ \n\
   {ul {- Whether to insert or delete the object from the array. If you want to change a \
   {!Types.type-regex_match_set_update} object, you delete the existing object and add a new one.} \
   {- The part of a web request that you want AWS WAF to inspectupdate, such as a query string or \
   the value of the [User-Agent] header.} {- The identifier of the pattern (a regular expression) \
   that you want AWS WAF to look for. For more information, see {!Types.type-regex_pattern_set}.} \
   {- Whether to perform any conversions on the request, such as converting it to lowercase, \
   before inspecting it for the specified string.}}\n\
  \  For example, you can create a {!Types.type-regex_pattern_set} that matches any requests with \
   [User-Agent] headers that contain the string [B\\[a@\\]dB\\[o0\\]t]. You can then configure AWS \
   WAF to reject those requests.\n\n\
  \ To create and configure a {!Types.type-regex_match_set}, perform the following steps:\n\n\
  \ \n\
   {ol {- Create a [RegexMatchSet.] For more information, see {!module-CreateRegexMatchSet}.} {- \
   Use {!module-GetChangeToken} to get the change token that you provide in the \
   {!Types.type-update_regex_match_set_request.change_token} parameter of an \
   {!module-UpdateRegexMatchSet} request.} {- Submit an {!module-UpdateRegexMatchSet} request to \
   specify the part of the request that you want AWS WAF to inspect (for example, the header or \
   the URI) and the identifier of the {!Types.type-regex_pattern_set} that contain the regular \
   expression patters you want AWS WAF to watch for.}}\n\
  \ For more information about how to use the AWS WAF API to allow or block HTTP requests, see the \
   {{: https://docs.aws.amazon.com/waf/latest/developerguide/ }AWS WAF Developer Guide}."]

module UpdateRegexPatternSet : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidRegexPatternException of waf_invalid_regex_pattern_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFNonexistentContainerException of waf_nonexistent_container_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_regex_pattern_set_request ->
    ( update_regex_pattern_set_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidOperationException of waf_invalid_operation_exception
      | `WAFInvalidRegexPatternException of waf_invalid_regex_pattern_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFNonexistentContainerException of waf_nonexistent_container_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_regex_pattern_set_request ->
    ( update_regex_pattern_set_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidOperationException of waf_invalid_operation_exception
      | `WAFInvalidRegexPatternException of waf_invalid_regex_pattern_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFNonexistentContainerException of waf_nonexistent_container_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Inserts or deletes {!Types.type-regex_pattern_string} objects in a \
   {!Types.type-regex_pattern_set}. For each {!Types.type-regex_pattern_string} object, you \
   specify the following values: \n\n\
  \ \n\
   {ul {- Whether to insert or delete the {!Types.type-regex_pattern_string}.} {- The regular \
   expression pattern that you want to insert or delete. For more information, see \
   {!Types.type-regex_pattern_set}.}}\n\
  \  For example, you can create a {!Types.type-regex_pattern_string} such as \
   [B\\[a@\\]dB\\[o0\\]t]. AWS WAF will match this {!Types.type-regex_pattern_string} to:\n\n\
  \ \n\
   {ul {- BadBot} {- BadB0t} {- B\\@dBot} {- B\\@dB0t}}\n\
  \ To create and configure a {!Types.type-regex_pattern_set}, perform the following steps:\n\n\
  \ \n\
   {ol {- Create a [RegexPatternSet.] For more information, see {!module-CreateRegexPatternSet}.} \
   {- Use {!module-GetChangeToken} to get the change token that you provide in the \
   {!Types.type-update_regex_pattern_set_request.change_token} parameter of an \
   {!module-UpdateRegexPatternSet} request.} {- Submit an {!module-UpdateRegexPatternSet} request \
   to specify the regular expression pattern that you want AWS WAF to watch for.}}\n\
  \ For more information about how to use the AWS WAF API to allow or block HTTP requests, see the \
   {{: https://docs.aws.amazon.com/waf/latest/developerguide/ }AWS WAF Developer Guide}."]

module UpdateRule : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFNonexistentContainerException of waf_nonexistent_container_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFReferencedItemException of waf_referenced_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_rule_request ->
    ( update_rule_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidOperationException of waf_invalid_operation_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFNonexistentContainerException of waf_nonexistent_container_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFReferencedItemException of waf_referenced_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_rule_request ->
    ( update_rule_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidOperationException of waf_invalid_operation_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFNonexistentContainerException of waf_nonexistent_container_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFReferencedItemException of waf_referenced_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Inserts or deletes {!Types.type-predicate} objects in a {!Types.type-rule}. Each \
   {!Types.type-predicate} object identifies a predicate, such as a {!Types.type-byte_match_set} \
   or an {!Types.type-ip_set}, that specifies the web requests that you want to allow, block, or \
   count. If you add more than one predicate to a {!Types.type-rule}, a request must match all of \
   the specifications to be allowed, blocked, or counted. For example, suppose that you add the \
   following to a {!Types.type-rule}: \n\n\
  \ \n\
   {ul {- A {!Types.type-byte_match_set} that matches the value [BadBot] in the [User-Agent] \
   header} {- An {!Types.type-ip_set} that matches the IP address [192.0.2.44]}}\n\
  \ You then add the {!Types.type-rule} to a {!Types.type-web_ac_l} and specify that you want to \
   block requests that satisfy the {!Types.type-rule}. For a request to be blocked, the \
   [User-Agent] header in the request must contain the value [BadBot] {i and} the request must \
   originate from the IP address 192.0.2.44.\n\n\
  \ To create and configure a {!Types.type-rule}, perform the following steps:\n\n\
  \ \n\
   {ol {- Create and update the predicates that you want to include in the {!Types.type-rule}.} {- \
   Create the {!Types.type-rule}. See {!module-CreateRule}.} {- Use {!module-GetChangeToken} to \
   get the change token that you provide in the {!Types.type-update_rule_request.change_token} \
   parameter of an {!module-UpdateRule} request.} {- Submit an {!module-UpdateRule} request to add \
   predicates to the {!Types.type-rule}.} {- Create and update a {!Types.type-web_ac_l} that \
   contains the {!Types.type-rule}. See {!module-CreateWebACL}.}}\n\
  \ If you want to replace one {!Types.type-byte_match_set} or {!Types.type-ip_set} with another, \
   you delete the existing one and add the new one.\n\n\
  \ For more information about how to use the AWS WAF API to allow or block HTTP requests, see the \
   {{: https://docs.aws.amazon.com/waf/latest/developerguide/ }AWS WAF Developer Guide}."]

module UpdateRuleGroup : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFNonexistentContainerException of waf_nonexistent_container_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_rule_group_request ->
    ( update_rule_group_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidOperationException of waf_invalid_operation_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFNonexistentContainerException of waf_nonexistent_container_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_rule_group_request ->
    ( update_rule_group_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidOperationException of waf_invalid_operation_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFNonexistentContainerException of waf_nonexistent_container_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Inserts or deletes {!Types.type-activated_rule} objects in a {!Types.type-rule_group}.\n\n\
  \ You can only insert [REGULAR] rules into a rule group.\n\n\
  \ You can have a maximum of ten rules per rule group.\n\n\
  \ To create and configure a {!Types.type-rule_group}, perform the following steps:\n\n\
  \ \n\
   {ol {- Create and update the [Rules] that you want to include in the {!Types.type-rule_group}. \
   See {!module-CreateRule}.} {- Use {!module-GetChangeToken} to get the change token that you \
   provide in the {!Types.type-update_rule_group_request.change_token} parameter of an \
   {!module-UpdateRuleGroup} request.} {- Submit an {!module-UpdateRuleGroup} request to add \
   [Rules] to the {!Types.type-rule_group}.} {- Create and update a {!Types.type-web_ac_l} that \
   contains the {!Types.type-rule_group}. See {!module-CreateWebACL}.}}\n\
  \ If you want to replace one {!Types.type-rule} with another, you delete the existing one and \
   add the new one.\n\n\
  \ For more information about how to use the AWS WAF API to allow or block HTTP requests, see the \
   {{: https://docs.aws.amazon.com/waf/latest/developerguide/ }AWS WAF Developer Guide}."]

module UpdateSizeConstraintSet : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFNonexistentContainerException of waf_nonexistent_container_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFReferencedItemException of waf_referenced_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_size_constraint_set_request ->
    ( update_size_constraint_set_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidOperationException of waf_invalid_operation_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFNonexistentContainerException of waf_nonexistent_container_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFReferencedItemException of waf_referenced_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_size_constraint_set_request ->
    ( update_size_constraint_set_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidOperationException of waf_invalid_operation_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFNonexistentContainerException of waf_nonexistent_container_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFReferencedItemException of waf_referenced_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Inserts or deletes {!Types.type-size_constraint} objects (filters) in a \
   {!Types.type-size_constraint_set}. For each {!Types.type-size_constraint} object, you specify \
   the following values: \n\n\
  \ \n\
   {ul {- Whether to insert or delete the object from the array. If you want to change a \
   {!Types.type-size_constraint_set_update} object, you delete the existing object and add a new \
   one.} {- The part of a web request that you want AWS WAF to evaluate, such as the length of a \
   query string or the length of the [User-Agent] header.} {- Whether to perform any \
   transformations on the request, such as converting it to lowercase, before checking its length. \
   Note that transformations of the request body are not supported because the AWS resource \
   forwards only the first [8192] bytes of your request to AWS WAF.\n\n\
  \ You can only specify a single type of TextTransformation.} {- A \
   {!Types.type-comparison_operator} used for evaluating the selected part of the request against \
   the specified {!Types.type-size}, such as equals, greater than, less than, and so on.} {- The \
   length, in bytes, that you want AWS WAF to watch for in selected part of the request. The \
   length is computed after applying the transformation.}}\n\
  \ For example, you can add a {!Types.type-size_constraint_set_update} object that matches web \
   requests in which the length of the [User-Agent] header is greater than 100 bytes. You can then \
   configure AWS WAF to block those requests.\n\n\
  \ To create and configure a {!Types.type-size_constraint_set}, perform the following steps:\n\n\
  \ \n\
   {ol {- Create a [SizeConstraintSet.] For more information, see \
   {!module-CreateSizeConstraintSet}.} {- Use {!module-GetChangeToken} to get the change token \
   that you provide in the {!Types.type-update_size_constraint_set_request.change_token} parameter \
   of an {!module-UpdateSizeConstraintSet} request.} {- Submit an \
   {!module-UpdateSizeConstraintSet} request to specify the part of the request that you want AWS \
   WAF to inspect (for example, the header or the URI) and the value that you want AWS WAF to \
   watch for.}}\n\
  \ For more information about how to use the AWS WAF API to allow or block HTTP requests, see the \
   {{: https://docs.aws.amazon.com/waf/latest/developerguide/ }AWS WAF Developer Guide}."]

module UpdateSqlInjectionMatchSet : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFNonexistentContainerException of waf_nonexistent_container_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_sql_injection_match_set_request ->
    ( update_sql_injection_match_set_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidOperationException of waf_invalid_operation_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFNonexistentContainerException of waf_nonexistent_container_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_sql_injection_match_set_request ->
    ( update_sql_injection_match_set_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidOperationException of waf_invalid_operation_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFNonexistentContainerException of waf_nonexistent_container_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Inserts or deletes {!Types.type-sql_injection_match_tuple} objects (filters) in a \
   {!Types.type-sql_injection_match_set}. For each {!Types.type-sql_injection_match_tuple} object, \
   you specify the following values:\n\n\
  \ \n\
   {ul {- {!Types.type-action}: Whether to insert the object into or delete the object from the \
   array. To change a {!Types.type-sql_injection_match_tuple}, you delete the existing object and \
   add a new one.} {- {!Types.type-field_to_match}: The part of web requests that you want AWS WAF \
   to inspect and, if you want AWS WAF to inspect a header or custom query parameter, the name of \
   the header or parameter.} {- {!Types.type-text_transformation}: Which text transformation, if \
   any, to perform on the web request before inspecting the request for snippets of malicious SQL \
   code.\n\n\
  \ You can only specify a single type of TextTransformation.}}\n\
  \ You use {!Types.type-sql_injection_match_set} objects to specify which CloudFront requests \
   that you want to allow, block, or count. For example, if you're receiving requests that contain \
   snippets of SQL code in the query string and you want to block the requests, you can create a \
   {!Types.type-sql_injection_match_set} with the applicable settings, and then configure AWS WAF \
   to block the requests. \n\n\
  \ To create and configure a {!Types.type-sql_injection_match_set}, perform the following steps:\n\n\
  \ \n\
   {ol {- Submit a {!module-CreateSqlInjectionMatchSet} request.} {- Use {!module-GetChangeToken} \
   to get the change token that you provide in the \
   {!Types.type-update_sql_injection_match_set_request.change_token} parameter of an \
   {!module-UpdateIPSet} request.} {- Submit an {!module-UpdateSqlInjectionMatchSet} request to \
   specify the parts of web requests that you want AWS WAF to inspect for snippets of SQL code.}}\n\
  \ For more information about how to use the AWS WAF API to allow or block HTTP requests, see the \
   {{: https://docs.aws.amazon.com/waf/latest/developerguide/ }AWS WAF Developer Guide}."]

module UpdateWebACL : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFNonexistentContainerException of waf_nonexistent_container_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFReferencedItemException of waf_referenced_item_exception
    | `WAFStaleDataException of waf_stale_data_exception
    | `WAFSubscriptionNotFoundException of waf_subscription_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_web_acl_request ->
    ( update_web_acl_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidOperationException of waf_invalid_operation_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFNonexistentContainerException of waf_nonexistent_container_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFReferencedItemException of waf_referenced_item_exception
      | `WAFStaleDataException of waf_stale_data_exception
      | `WAFSubscriptionNotFoundException of waf_subscription_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_web_acl_request ->
    ( update_web_acl_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidOperationException of waf_invalid_operation_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFNonexistentContainerException of waf_nonexistent_container_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFReferencedItemException of waf_referenced_item_exception
      | `WAFStaleDataException of waf_stale_data_exception
      | `WAFSubscriptionNotFoundException of waf_subscription_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Inserts or deletes {!Types.type-activated_rule} objects in a {!Types.type-web_ac_l}. Each \
   {!Types.type-rule} identifies web requests that you want to allow, block, or count. When you \
   update a {!Types.type-web_ac_l}, you specify the following values:\n\n\
  \ \n\
   {ul {- A default action for the {!Types.type-web_ac_l}, either [ALLOW] or [BLOCK]. AWS WAF \
   performs the default action if a request doesn't match the criteria in any of the [Rules] in a \
   {!Types.type-web_ac_l}.} {- The [Rules] that you want to add or delete. If you want to replace \
   one {!Types.type-rule} with another, you delete the existing {!Types.type-rule} and add the new \
   one.} {- For each {!Types.type-rule}, whether you want AWS WAF to allow requests, block \
   requests, or count requests that match the conditions in the {!Types.type-rule}.} {- The order \
   in which you want AWS WAF to evaluate the [Rules] in a {!Types.type-web_ac_l}. If you add more \
   than one {!Types.type-rule} to a {!Types.type-web_ac_l}, AWS WAF evaluates each request against \
   the [Rules] in order based on the value of [Priority]. (The {!Types.type-rule} that has the \
   lowest value for [Priority] is evaluated first.) When a web request matches all the predicates \
   (such as [ByteMatchSets] and [IPSets]) in a {!Types.type-rule}, AWS WAF immediately takes the \
   corresponding action, allow or block, and doesn't evaluate the request against the remaining \
   [Rules] in the {!Types.type-web_ac_l}, if any.}}\n\
  \ To create and configure a {!Types.type-web_ac_l}, perform the following steps:\n\n\
  \ \n\
   {ol {- Create and update the predicates that you want to include in [Rules]. For more \
   information, see {!module-CreateByteMatchSet}, {!module-UpdateByteMatchSet}, \
   {!module-CreateIPSet}, {!module-UpdateIPSet}, {!module-CreateSqlInjectionMatchSet}, and \
   {!module-UpdateSqlInjectionMatchSet}.} {- Create and update the [Rules] that you want to \
   include in the {!Types.type-web_ac_l}. For more information, see {!module-CreateRule} and \
   {!module-UpdateRule}.} {- Create a {!Types.type-web_ac_l}. See {!module-CreateWebACL}.} {- Use \
   {!module-GetChangeToken} to get the change token that you provide in the \
   {!Types.type-update_web_acl_request.change_token} parameter of an {!module-UpdateWebACL} \
   request.} {- Submit an {!module-UpdateWebACL} request to specify the [Rules] that you want to \
   include in the {!Types.type-web_ac_l}, to specify the default action, and to associate the \
   {!Types.type-web_ac_l} with a CloudFront distribution. \n\n\
  \ The {!Types.type-activated_rule} can be a rule group. If you specify a rule group as your \
   {!Types.type-activated_rule} , you can exclude specific rules from that rule group.\n\n\
  \ If you already have a rule group associated with a web ACL and want to submit an \
   {!module-UpdateWebACL} request to exclude certain rules from that rule group, you must first \
   remove the rule group from the web ACL, the re-insert it again, specifying the excluded rules. \
   For details, see [ActivatedRule$ExcludedRules] .}}\n\
  \ Be aware that if you try to add a RATE_BASED rule to a web ACL without setting the rule type \
   when first creating the rule, the {!module-UpdateWebACL} request will fail because the request \
   tries to add a REGULAR rule (the default rule type) with the specified ID, which does not \
   exist. \n\n\
  \ For more information about how to use the AWS WAF API to allow or block HTTP requests, see the \
   {{: https://docs.aws.amazon.com/waf/latest/developerguide/ }AWS WAF Developer Guide}."]

(** {1:serialization Serialization and Deserialization} *)
module UpdateXssMatchSet : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `WAFInternalErrorException of waf_internal_error_exception
    | `WAFInvalidAccountException of waf_invalid_account_exception
    | `WAFInvalidOperationException of waf_invalid_operation_exception
    | `WAFInvalidParameterException of waf_invalid_parameter_exception
    | `WAFLimitsExceededException of waf_limits_exceeded_exception
    | `WAFNonexistentContainerException of waf_nonexistent_container_exception
    | `WAFNonexistentItemException of waf_nonexistent_item_exception
    | `WAFStaleDataException of waf_stale_data_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_xss_match_set_request ->
    ( update_xss_match_set_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidOperationException of waf_invalid_operation_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFNonexistentContainerException of waf_nonexistent_container_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_xss_match_set_request ->
    ( update_xss_match_set_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `WAFInternalErrorException of waf_internal_error_exception
      | `WAFInvalidAccountException of waf_invalid_account_exception
      | `WAFInvalidOperationException of waf_invalid_operation_exception
      | `WAFInvalidParameterException of waf_invalid_parameter_exception
      | `WAFLimitsExceededException of waf_limits_exceeded_exception
      | `WAFNonexistentContainerException of waf_nonexistent_container_exception
      | `WAFNonexistentItemException of waf_nonexistent_item_exception
      | `WAFStaleDataException of waf_stale_data_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Inserts or deletes {!Types.type-xss_match_tuple} objects (filters) in an \
   {!Types.type-xss_match_set}. For each {!Types.type-xss_match_tuple} object, you specify the \
   following values:\n\n\
  \ \n\
   {ul {- {!Types.type-action}: Whether to insert the object into or delete the object from the \
   array. To change an {!Types.type-xss_match_tuple}, you delete the existing object and add a new \
   one.} {- {!Types.type-field_to_match}: The part of web requests that you want AWS WAF to \
   inspect and, if you want AWS WAF to inspect a header or custom query parameter, the name of the \
   header or parameter.} {- {!Types.type-text_transformation}: Which text transformation, if any, \
   to perform on the web request before inspecting the request for cross-site scripting attacks.\n\n\
  \ You can only specify a single type of TextTransformation.}}\n\
  \ You use {!Types.type-xss_match_set} objects to specify which CloudFront requests that you want \
   to allow, block, or count. For example, if you're receiving requests that contain cross-site \
   scripting attacks in the request body and you want to block the requests, you can create an \
   {!Types.type-xss_match_set} with the applicable settings, and then configure AWS WAF to block \
   the requests. \n\n\
  \ To create and configure an {!Types.type-xss_match_set}, perform the following steps:\n\n\
  \ \n\
   {ol {- Submit a {!module-CreateXssMatchSet} request.} {- Use {!module-GetChangeToken} to get \
   the change token that you provide in the \
   {!Types.type-update_xss_match_set_request.change_token} parameter of an {!module-UpdateIPSet} \
   request.} {- Submit an {!module-UpdateXssMatchSet} request to specify the parts of web requests \
   that you want AWS WAF to inspect for cross-site scripting attacks.}}\n\
  \ For more information about how to use the AWS WAF API to allow or block HTTP requests, see the \
   {{: https://docs.aws.amazon.com/waf/latest/developerguide/ }AWS WAF Developer Guide}."]

module Json_serializers = Json_serializers
module Json_deserializers = Json_deserializers
