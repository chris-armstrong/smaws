[@@@ocaml.text
"CodeDeploy is a deployment service that automates application deployments to Amazon EC2 \
 instances, on-premises instances running in your own facility, serverless Lambda functions, or \
 applications in an Amazon ECS service.\n\n\
\ You can deploy a nearly unlimited variety of application content, such as an updated Lambda \
 function, updated applications in an Amazon ECS service, code, web and configuration files, \
 executables, packages, scripts, multimedia files, and so on. CodeDeploy can deploy application \
 content stored in Amazon S3 buckets, GitHub repositories, or Bitbucket repositories. You do not \
 need to make changes to your existing code before you can use CodeDeploy.\n\n\
\ CodeDeploy makes it easier for you to rapidly release new features, helps you avoid downtime \
 during application deployment, and handles the complexity of updating your applications, without \
 many of the risks associated with error-prone manual deployments.\n\n\
\  {b CodeDeploy Components} \n\n\
\ Use the information in this guide to help you work with the following CodeDeploy components:\n\n\
\ \n\
 {ul {- {b Application}: A name that uniquely identifies the application you want to deploy. \
 CodeDeploy uses this name, which functions as a container, to ensure the correct combination of \
 revision, deployment configuration, and deployment group are referenced during a deployment.} {- \
 {b Deployment group}: A set of individual instances, CodeDeploy Lambda deployment configuration \
 settings, or an Amazon ECS service and network details. A Lambda deployment group specifies how \
 to route traffic to a new version of a Lambda function. An Amazon ECS deployment group specifies \
 the service created in Amazon ECS to deploy, a load balancer, and a listener to reroute \
 production traffic to an updated containerized application. An Amazon EC2/On-premises deployment \
 group contains individually tagged instances, Amazon EC2 instances in Amazon EC2 Auto Scaling \
 groups, or both. All deployment groups can specify optional trigger, alarm, and rollback \
 settings.} {- {b Deployment configuration}: A set of deployment rules and deployment success and \
 failure conditions used by CodeDeploy during a deployment.} {- {b Deployment}: The process and \
 the components used when updating a Lambda function, a containerized application in an Amazon ECS \
 service, or of installing content on one or more instances.} {- {b Application revisions}: For an \
 Lambda deployment, this is an AppSpec file that specifies the Lambda function to be updated and \
 one or more functions to validate deployment lifecycle events. For an Amazon ECS deployment, this \
 is an AppSpec file that specifies the Amazon ECS task definition, container, and port where \
 production traffic is rerouted. For an EC2/On-premises deployment, this is an archive file that \
 contains source content\226\128\148source code, webpages, executable files, and deployment \
 scripts\226\128\148along with an AppSpec file. Revisions are stored in Amazon S3 buckets or \
 GitHub repositories. For Amazon S3, a revision is uniquely identified by its Amazon S3 object key \
 and its ETag, version, or both. For GitHub, a revision is uniquely identified by its commit ID.}}\n\
\ This guide also contains information to help you get details about the instances in your \
 deployments, to make on-premises instances available for CodeDeploy deployments, to get details \
 about a Lambda function deployment, and to get details about Amazon ECS service deployments.\n\n\
\  {b CodeDeploy Information Resources} \n\n\
\ \n\
 {ul {- {{: https://docs.aws.amazon.com/codedeploy/latest/userguide }CodeDeploy User Guide}} {- \
 {{: https://docs.aws.amazon.com/codedeploy/latest/APIReference/ }CodeDeploy API Reference Guide}} \
 {- {{: https://docs.aws.amazon.com/cli/latest/reference/deploy/index.html }CLI Reference for \
 CodeDeploy}} {- {{: https://forums.aws.amazon.com/forum.jspa?forumID=179 }CodeDeploy Developer \
 Forum}}}\n\n\
 CodeDeploy client library built on EIO."]

open Types

(** {1:types Types} *)

module Types = Types

(** {1:builders Builders} *)

val make_minimum_healthy_hosts_per_zone :
  ?value:minimum_healthy_hosts_per_zone_value ->
  ?type_:minimum_healthy_hosts_per_zone_type ->
  unit ->
  minimum_healthy_hosts_per_zone

val make_zonal_config :
  ?minimum_healthy_hosts_per_zone:minimum_healthy_hosts_per_zone ->
  ?monitor_duration_in_seconds:wait_time_in_seconds ->
  ?first_zone_monitor_duration_in_seconds:wait_time_in_seconds ->
  unit ->
  zonal_config

val make_auto_scaling_group :
  ?termination_hook:auto_scaling_group_hook ->
  ?hook:auto_scaling_group_hook ->
  ?name:auto_scaling_group_name ->
  unit ->
  auto_scaling_group

val make_update_deployment_group_output :
  ?hooks_not_cleaned_up:auto_scaling_group_list -> unit -> update_deployment_group_output

val make_ec2_tag_filter :
  ?type_:ec2_tag_filter_type -> ?value:value -> ?key:key -> unit -> ec2_tag_filter

val make_tag_filter : ?type_:tag_filter_type -> ?value:value -> ?key:key -> unit -> tag_filter

val make_trigger_config :
  ?trigger_events:trigger_event_type_list ->
  ?trigger_target_arn:trigger_target_arn ->
  ?trigger_name:trigger_name ->
  unit ->
  trigger_config

val make_alarm : ?name:alarm_name -> unit -> alarm

val make_alarm_configuration :
  ?alarms:alarm_list ->
  ?ignore_poll_alarm_failure:boolean_ ->
  ?enabled:boolean_ ->
  unit ->
  alarm_configuration

val make_auto_rollback_configuration :
  ?events:auto_rollback_events_list -> ?enabled:boolean_ -> unit -> auto_rollback_configuration

val make_deployment_style :
  ?deployment_option:deployment_option ->
  ?deployment_type:deployment_type ->
  unit ->
  deployment_style

val make_blue_instance_termination_option :
  ?termination_wait_time_in_minutes:duration ->
  ?action:instance_action ->
  unit ->
  blue_instance_termination_option

val make_deployment_ready_option :
  ?wait_time_in_minutes:duration ->
  ?action_on_timeout:deployment_ready_action ->
  unit ->
  deployment_ready_option

val make_green_fleet_provisioning_option :
  ?action:green_fleet_provisioning_action -> unit -> green_fleet_provisioning_option

val make_blue_green_deployment_configuration :
  ?green_fleet_provisioning_option:green_fleet_provisioning_option ->
  ?deployment_ready_option:deployment_ready_option ->
  ?terminate_blue_instances_on_deployment_success:blue_instance_termination_option ->
  unit ->
  blue_green_deployment_configuration

val make_elb_info : ?name:elb_name -> unit -> elb_info
val make_target_group_info : ?name:target_group_name -> unit -> target_group_info
val make_traffic_route : ?listener_arns:listener_arn_list -> unit -> traffic_route

val make_target_group_pair_info :
  ?test_traffic_route:traffic_route ->
  ?prod_traffic_route:traffic_route ->
  ?target_groups:target_group_info_list ->
  unit ->
  target_group_pair_info

val make_load_balancer_info :
  ?target_group_pair_info_list:target_group_pair_info_list ->
  ?target_group_info_list:target_group_info_list ->
  ?elb_info_list:elb_info_list ->
  unit ->
  load_balancer_info

val make_ec2_tag_set : ?ec2_tag_set_list:ec2_tag_set_list -> unit -> ec2_tag_set

val make_ecs_service :
  ?cluster_name:ecs_cluster_name -> ?service_name:ecs_service_name -> unit -> ecs_service

val make_on_premises_tag_set :
  ?on_premises_tag_set_list:on_premises_tag_set_list -> unit -> on_premises_tag_set

val make_update_deployment_group_input :
  ?termination_hook_enabled:nullable_boolean ->
  ?on_premises_tag_set:on_premises_tag_set ->
  ?ecs_services:ecs_service_list ->
  ?ec2_tag_set:ec2_tag_set ->
  ?load_balancer_info:load_balancer_info ->
  ?blue_green_deployment_configuration:blue_green_deployment_configuration ->
  ?deployment_style:deployment_style ->
  ?outdated_instances_strategy:outdated_instances_strategy ->
  ?auto_rollback_configuration:auto_rollback_configuration ->
  ?alarm_configuration:alarm_configuration ->
  ?trigger_configurations:trigger_config_list ->
  ?service_role_arn:role ->
  ?auto_scaling_groups:auto_scaling_group_name_list ->
  ?on_premises_instance_tag_filters:tag_filter_list ->
  ?ec2_tag_filters:ec2_tag_filter_list ->
  ?deployment_config_name:deployment_config_name ->
  ?new_deployment_group_name:deployment_group_name ->
  current_deployment_group_name:deployment_group_name ->
  application_name:application_name ->
  unit ->
  update_deployment_group_input

val make_update_application_input :
  ?new_application_name:application_name ->
  ?application_name:application_name ->
  unit ->
  update_application_input

val make_untag_resource_output : unit -> unit

val make_untag_resource_input :
  tag_keys:tag_key_list -> resource_arn:arn -> unit -> untag_resource_input

val make_time_based_canary :
  ?canary_interval:wait_time_in_mins -> ?canary_percentage:percentage -> unit -> time_based_canary

val make_time_based_linear :
  ?linear_interval:wait_time_in_mins -> ?linear_percentage:percentage -> unit -> time_based_linear

val make_traffic_routing_config :
  ?time_based_linear:time_based_linear ->
  ?time_based_canary:time_based_canary ->
  ?type_:traffic_routing_type ->
  unit ->
  traffic_routing_config

val make_time_range : ?end_:timestamp -> ?start:timestamp -> unit -> time_range

val make_target_instances :
  ?ec2_tag_set:ec2_tag_set ->
  ?auto_scaling_groups:auto_scaling_group_name_list ->
  ?tag_filters:ec2_tag_filter_list ->
  unit ->
  target_instances

val make_tag_resource_output : unit -> unit
val make_tag : ?value:value -> ?key:key -> unit -> tag
val make_tag_resource_input : tags:tag_list -> resource_arn:arn -> unit -> tag_resource_input

val make_stop_deployment_output :
  ?status_message:message -> ?status:stop_status -> unit -> stop_deployment_output

val make_stop_deployment_input :
  ?auto_rollback_enabled:nullable_boolean ->
  deployment_id:deployment_id ->
  unit ->
  stop_deployment_input

val make_skip_wait_time_for_instance_termination_input :
  ?deployment_id:deployment_id -> unit -> skip_wait_time_for_instance_termination_input

val make_s3_location :
  ?e_tag:e_tag ->
  ?version:version_id ->
  ?bundle_type:bundle_type ->
  ?key:s3_key ->
  ?bucket:s3_bucket ->
  unit ->
  s3_location

val make_rollback_info :
  ?rollback_message:description ->
  ?rollback_triggering_deployment_id:deployment_id ->
  ?rollback_deployment_id:deployment_id ->
  unit ->
  rollback_info

val make_git_hub_location :
  ?commit_id:commit_id -> ?repository:repository -> unit -> git_hub_location

val make_raw_string : ?sha256:raw_string_sha256 -> ?content:raw_string_content -> unit -> raw_string

val make_app_spec_content :
  ?sha256:raw_string_sha256 -> ?content:raw_string_content -> unit -> app_spec_content

val make_revision_location :
  ?app_spec_content:app_spec_content ->
  ?string_:raw_string ->
  ?git_hub_location:git_hub_location ->
  ?s3_location:s3_location ->
  ?revision_type:revision_location_type ->
  unit ->
  revision_location

val make_generic_revision_info :
  ?register_time:timestamp ->
  ?last_used_time:timestamp ->
  ?first_used_time:timestamp ->
  ?deployment_groups:deployment_groups_list ->
  ?description:description ->
  unit ->
  generic_revision_info

val make_revision_info :
  ?generic_revision_info:generic_revision_info ->
  ?revision_location:revision_location ->
  unit ->
  revision_info

val make_remove_tags_from_on_premises_instances_input :
  instance_names:instance_name_list ->
  tags:tag_list ->
  unit ->
  remove_tags_from_on_premises_instances_input

val make_related_deployments :
  ?auto_update_outdated_instances_deployment_ids:deployments_list ->
  ?auto_update_outdated_instances_root_deployment_id:deployment_id ->
  unit ->
  related_deployments

val make_register_on_premises_instance_input :
  ?iam_user_arn:iam_user_arn ->
  ?iam_session_arn:iam_session_arn ->
  instance_name:instance_name ->
  unit ->
  register_on_premises_instance_input

val make_register_application_revision_input :
  ?description:description ->
  revision:revision_location ->
  application_name:application_name ->
  unit ->
  register_application_revision_input

val make_put_lifecycle_event_hook_execution_status_output :
  ?lifecycle_event_hook_execution_id:lifecycle_event_hook_execution_id ->
  unit ->
  put_lifecycle_event_hook_execution_status_output

val make_put_lifecycle_event_hook_execution_status_input :
  ?status:lifecycle_event_status ->
  ?lifecycle_event_hook_execution_id:lifecycle_event_hook_execution_id ->
  ?deployment_id:deployment_id ->
  unit ->
  put_lifecycle_event_hook_execution_status_input

val make_minimum_healthy_hosts :
  ?value:minimum_healthy_hosts_value ->
  ?type_:minimum_healthy_hosts_type ->
  unit ->
  minimum_healthy_hosts

val make_list_tags_for_resource_output :
  ?next_token:next_token -> ?tags:tag_list -> unit -> list_tags_for_resource_output

val make_list_tags_for_resource_input :
  ?next_token:next_token -> resource_arn:arn -> unit -> list_tags_for_resource_input

val make_list_on_premises_instances_output :
  ?next_token:next_token ->
  ?instance_names:instance_name_list ->
  unit ->
  list_on_premises_instances_output

val make_list_on_premises_instances_input :
  ?next_token:next_token ->
  ?tag_filters:tag_filter_list ->
  ?registration_status:registration_status ->
  unit ->
  list_on_premises_instances_input

val make_list_git_hub_account_token_names_output :
  ?next_token:next_token ->
  ?token_name_list:git_hub_account_token_name_list ->
  unit ->
  list_git_hub_account_token_names_output

val make_list_git_hub_account_token_names_input :
  ?next_token:next_token -> unit -> list_git_hub_account_token_names_input

val make_list_deployments_output :
  ?next_token:next_token -> ?deployments:deployments_list -> unit -> list_deployments_output

val make_list_deployments_input :
  ?next_token:next_token ->
  ?create_time_range:time_range ->
  ?include_only_statuses:deployment_status_list ->
  ?external_id:external_id ->
  ?deployment_group_name:deployment_group_name ->
  ?application_name:application_name ->
  unit ->
  list_deployments_input

val make_list_deployment_targets_output :
  ?next_token:next_token -> ?target_ids:target_id_list -> unit -> list_deployment_targets_output

val make_list_deployment_targets_input :
  ?target_filters:target_filters ->
  ?next_token:next_token ->
  deployment_id:deployment_id ->
  unit ->
  list_deployment_targets_input

val make_list_deployment_instances_output :
  ?next_token:next_token ->
  ?instances_list:instances_list ->
  unit ->
  list_deployment_instances_output

val make_list_deployment_instances_input :
  ?instance_type_filter:instance_type_list ->
  ?instance_status_filter:instance_status_list ->
  ?next_token:next_token ->
  deployment_id:deployment_id ->
  unit ->
  list_deployment_instances_input

val make_list_deployment_groups_output :
  ?next_token:next_token ->
  ?deployment_groups:deployment_groups_list ->
  ?application_name:application_name ->
  unit ->
  list_deployment_groups_output

val make_list_deployment_groups_input :
  ?next_token:next_token ->
  application_name:application_name ->
  unit ->
  list_deployment_groups_input

val make_list_deployment_configs_output :
  ?next_token:next_token ->
  ?deployment_configs_list:deployment_configs_list ->
  unit ->
  list_deployment_configs_output

val make_list_deployment_configs_input :
  ?next_token:next_token -> unit -> list_deployment_configs_input

val make_list_applications_output :
  ?next_token:next_token -> ?applications:applications_list -> unit -> list_applications_output

val make_list_applications_input : ?next_token:next_token -> unit -> list_applications_input

val make_list_application_revisions_output :
  ?next_token:next_token ->
  ?revisions:revision_location_list ->
  unit ->
  list_application_revisions_output

val make_list_application_revisions_input :
  ?next_token:next_token ->
  ?deployed:list_state_filter_action ->
  ?s3_key_prefix:s3_key ->
  ?s3_bucket:s3_bucket ->
  ?sort_order:sort_order ->
  ?sort_by:application_revision_sort_by ->
  application_name:application_name ->
  unit ->
  list_application_revisions_input

val make_diagnostics :
  ?log_tail:log_tail ->
  ?message:lifecycle_message ->
  ?script_name:script_name ->
  ?error_code:lifecycle_error_code ->
  unit ->
  diagnostics

val make_lifecycle_event :
  ?status:lifecycle_event_status ->
  ?end_time:timestamp ->
  ?start_time:timestamp ->
  ?diagnostics:diagnostics ->
  ?lifecycle_event_name:lifecycle_event_name ->
  unit ->
  lifecycle_event

val make_last_deployment_info :
  ?create_time:timestamp ->
  ?end_time:timestamp ->
  ?status:deployment_status ->
  ?deployment_id:deployment_id ->
  unit ->
  last_deployment_info

val make_lambda_function_info :
  ?target_version_weight:traffic_weight ->
  ?target_version:version ->
  ?current_version:version ->
  ?function_alias:lambda_function_alias ->
  ?function_name:lambda_function_name ->
  unit ->
  lambda_function_info

val make_lambda_target :
  ?lambda_function_info:lambda_function_info ->
  ?lifecycle_events:lifecycle_event_list ->
  ?last_updated_at:time ->
  ?status:target_status ->
  ?target_arn:target_arn ->
  ?target_id:target_id ->
  ?deployment_id:deployment_id ->
  unit ->
  lambda_target

val make_instance_target :
  ?instance_label:target_label ->
  ?lifecycle_events:lifecycle_event_list ->
  ?last_updated_at:time ->
  ?status:target_status ->
  ?target_arn:target_arn ->
  ?target_id:target_id ->
  ?deployment_id:deployment_id ->
  unit ->
  instance_target

val make_instance_summary :
  ?instance_type:instance_type ->
  ?lifecycle_events:lifecycle_event_list ->
  ?last_updated_at:timestamp ->
  ?status:instance_status ->
  ?instance_id:instance_id ->
  ?deployment_id:deployment_id ->
  unit ->
  instance_summary

val make_instance_info :
  ?tags:tag_list ->
  ?deregister_time:timestamp ->
  ?register_time:timestamp ->
  ?instance_arn:instance_arn ->
  ?iam_user_arn:iam_user_arn ->
  ?iam_session_arn:iam_session_arn ->
  ?instance_name:instance_name ->
  unit ->
  instance_info

val make_get_on_premises_instance_output :
  ?instance_info:instance_info -> unit -> get_on_premises_instance_output

val make_get_on_premises_instance_input :
  instance_name:instance_name -> unit -> get_on_premises_instance_input

val make_ecs_task_set :
  ?task_set_label:target_label ->
  ?target_group:target_group_info ->
  ?traffic_weight:traffic_weight ->
  ?status:ecs_task_set_status ->
  ?running_count:ecs_task_set_count ->
  ?pending_count:ecs_task_set_count ->
  ?desired_count:ecs_task_set_count ->
  ?identifer:ecs_task_set_identifier ->
  unit ->
  ecs_task_set

val make_ecs_target :
  ?task_sets_info:ecs_task_set_list ->
  ?status:target_status ->
  ?lifecycle_events:lifecycle_event_list ->
  ?last_updated_at:time ->
  ?target_arn:target_arn ->
  ?target_id:target_id ->
  ?deployment_id:deployment_id ->
  unit ->
  ecs_target

val make_cloud_formation_target :
  ?target_version_weight:traffic_weight ->
  ?resource_type:cloud_formation_resource_type ->
  ?status:target_status ->
  ?lifecycle_events:lifecycle_event_list ->
  ?last_updated_at:time ->
  ?target_id:target_id ->
  ?deployment_id:deployment_id ->
  unit ->
  cloud_formation_target

val make_deployment_target :
  ?cloud_formation_target:cloud_formation_target ->
  ?ecs_target:ecs_target ->
  ?lambda_target:lambda_target ->
  ?instance_target:instance_target ->
  ?deployment_target_type:deployment_target_type ->
  unit ->
  deployment_target

val make_get_deployment_target_output :
  ?deployment_target:deployment_target -> unit -> get_deployment_target_output

val make_get_deployment_target_input :
  target_id:target_id -> deployment_id:deployment_id -> unit -> get_deployment_target_input

val make_error_information : ?message:error_message -> ?code:error_code -> unit -> error_information

val make_deployment_overview :
  ?ready:instance_count ->
  ?skipped:instance_count ->
  ?failed:instance_count ->
  ?succeeded:instance_count ->
  ?in_progress:instance_count ->
  ?pending:instance_count ->
  unit ->
  deployment_overview

val make_deployment_info :
  ?override_alarm_configuration:alarm_configuration ->
  ?related_deployments:related_deployments ->
  ?external_id:external_id ->
  ?compute_platform:compute_platform ->
  ?deployment_status_messages:deployment_status_message_list ->
  ?file_exists_behavior:file_exists_behavior ->
  ?additional_deployment_status_info:additional_deployment_status_info ->
  ?load_balancer_info:load_balancer_info ->
  ?blue_green_deployment_configuration:blue_green_deployment_configuration ->
  ?instance_termination_wait_time_started:boolean_ ->
  ?target_instances:target_instances ->
  ?deployment_style:deployment_style ->
  ?rollback_info:rollback_info ->
  ?update_outdated_instances_only:boolean_ ->
  ?auto_rollback_configuration:auto_rollback_configuration ->
  ?ignore_application_stop_failures:boolean_ ->
  ?creator:deployment_creator ->
  ?description:description ->
  ?deployment_overview:deployment_overview ->
  ?complete_time:timestamp ->
  ?start_time:timestamp ->
  ?create_time:timestamp ->
  ?error_information:error_information ->
  ?status:deployment_status ->
  ?revision:revision_location ->
  ?previous_revision:revision_location ->
  ?deployment_id:deployment_id ->
  ?deployment_config_name:deployment_config_name ->
  ?deployment_group_name:deployment_group_name ->
  ?application_name:application_name ->
  unit ->
  deployment_info

val make_get_deployment_output : ?deployment_info:deployment_info -> unit -> get_deployment_output

val make_get_deployment_instance_output :
  ?instance_summary:instance_summary -> unit -> get_deployment_instance_output

val make_get_deployment_instance_input :
  instance_id:instance_id -> deployment_id:deployment_id -> unit -> get_deployment_instance_input

val make_get_deployment_input : deployment_id:deployment_id -> unit -> get_deployment_input

val make_deployment_group_info :
  ?termination_hook_enabled:boolean_ ->
  ?ecs_services:ecs_service_list ->
  ?compute_platform:compute_platform ->
  ?on_premises_tag_set:on_premises_tag_set ->
  ?ec2_tag_set:ec2_tag_set ->
  ?last_attempted_deployment:last_deployment_info ->
  ?last_successful_deployment:last_deployment_info ->
  ?load_balancer_info:load_balancer_info ->
  ?blue_green_deployment_configuration:blue_green_deployment_configuration ->
  ?outdated_instances_strategy:outdated_instances_strategy ->
  ?deployment_style:deployment_style ->
  ?auto_rollback_configuration:auto_rollback_configuration ->
  ?alarm_configuration:alarm_configuration ->
  ?trigger_configurations:trigger_config_list ->
  ?target_revision:revision_location ->
  ?service_role_arn:role ->
  ?auto_scaling_groups:auto_scaling_group_list ->
  ?on_premises_instance_tag_filters:tag_filter_list ->
  ?ec2_tag_filters:ec2_tag_filter_list ->
  ?deployment_config_name:deployment_config_name ->
  ?deployment_group_name:deployment_group_name ->
  ?deployment_group_id:deployment_group_id ->
  ?application_name:application_name ->
  unit ->
  deployment_group_info

val make_get_deployment_group_output :
  ?deployment_group_info:deployment_group_info -> unit -> get_deployment_group_output

val make_get_deployment_group_input :
  deployment_group_name:deployment_group_name ->
  application_name:application_name ->
  unit ->
  get_deployment_group_input

val make_deployment_config_info :
  ?zonal_config:zonal_config ->
  ?traffic_routing_config:traffic_routing_config ->
  ?compute_platform:compute_platform ->
  ?create_time:timestamp ->
  ?minimum_healthy_hosts:minimum_healthy_hosts ->
  ?deployment_config_name:deployment_config_name ->
  ?deployment_config_id:deployment_config_id ->
  unit ->
  deployment_config_info

val make_get_deployment_config_output :
  ?deployment_config_info:deployment_config_info -> unit -> get_deployment_config_output

val make_get_deployment_config_input :
  deployment_config_name:deployment_config_name -> unit -> get_deployment_config_input

val make_get_application_revision_output :
  ?revision_info:generic_revision_info ->
  ?revision:revision_location ->
  ?application_name:application_name ->
  unit ->
  get_application_revision_output

val make_get_application_revision_input :
  revision:revision_location ->
  application_name:application_name ->
  unit ->
  get_application_revision_input

val make_application_info :
  ?compute_platform:compute_platform ->
  ?git_hub_account_name:git_hub_account_token_name ->
  ?linked_to_git_hub:boolean_ ->
  ?create_time:timestamp ->
  ?application_name:application_name ->
  ?application_id:application_id ->
  unit ->
  application_info

val make_get_application_output : ?application:application_info -> unit -> get_application_output
val make_get_application_input : application_name:application_name -> unit -> get_application_input

val make_deregister_on_premises_instance_input :
  instance_name:instance_name -> unit -> deregister_on_premises_instance_input

val make_delete_resources_by_external_id_output : unit -> unit

val make_delete_resources_by_external_id_input :
  ?external_id:external_id -> unit -> delete_resources_by_external_id_input

val make_delete_git_hub_account_token_output :
  ?token_name:git_hub_account_token_name -> unit -> delete_git_hub_account_token_output

val make_delete_git_hub_account_token_input :
  ?token_name:git_hub_account_token_name -> unit -> delete_git_hub_account_token_input

val make_delete_deployment_group_output :
  ?hooks_not_cleaned_up:auto_scaling_group_list -> unit -> delete_deployment_group_output

val make_delete_deployment_group_input :
  deployment_group_name:deployment_group_name ->
  application_name:application_name ->
  unit ->
  delete_deployment_group_input

val make_delete_deployment_config_input :
  deployment_config_name:deployment_config_name -> unit -> delete_deployment_config_input

val make_delete_application_input :
  application_name:application_name -> unit -> delete_application_input

val make_create_deployment_output : ?deployment_id:deployment_id -> unit -> create_deployment_output

val make_create_deployment_input :
  ?override_alarm_configuration:alarm_configuration ->
  ?file_exists_behavior:file_exists_behavior ->
  ?update_outdated_instances_only:boolean_ ->
  ?auto_rollback_configuration:auto_rollback_configuration ->
  ?target_instances:target_instances ->
  ?ignore_application_stop_failures:boolean_ ->
  ?description:description ->
  ?deployment_config_name:deployment_config_name ->
  ?revision:revision_location ->
  ?deployment_group_name:deployment_group_name ->
  application_name:application_name ->
  unit ->
  create_deployment_input

val make_create_deployment_group_output :
  ?deployment_group_id:deployment_group_id -> unit -> create_deployment_group_output

val make_create_deployment_group_input :
  ?termination_hook_enabled:nullable_boolean ->
  ?tags:tag_list ->
  ?on_premises_tag_set:on_premises_tag_set ->
  ?ecs_services:ecs_service_list ->
  ?ec2_tag_set:ec2_tag_set ->
  ?load_balancer_info:load_balancer_info ->
  ?blue_green_deployment_configuration:blue_green_deployment_configuration ->
  ?deployment_style:deployment_style ->
  ?outdated_instances_strategy:outdated_instances_strategy ->
  ?auto_rollback_configuration:auto_rollback_configuration ->
  ?alarm_configuration:alarm_configuration ->
  ?trigger_configurations:trigger_config_list ->
  ?auto_scaling_groups:auto_scaling_group_name_list ->
  ?on_premises_instance_tag_filters:tag_filter_list ->
  ?ec2_tag_filters:ec2_tag_filter_list ->
  ?deployment_config_name:deployment_config_name ->
  service_role_arn:role ->
  deployment_group_name:deployment_group_name ->
  application_name:application_name ->
  unit ->
  create_deployment_group_input

val make_create_deployment_config_output :
  ?deployment_config_id:deployment_config_id -> unit -> create_deployment_config_output

val make_create_deployment_config_input :
  ?zonal_config:zonal_config ->
  ?compute_platform:compute_platform ->
  ?traffic_routing_config:traffic_routing_config ->
  ?minimum_healthy_hosts:minimum_healthy_hosts ->
  deployment_config_name:deployment_config_name ->
  unit ->
  create_deployment_config_input

val make_create_application_output :
  ?application_id:application_id -> unit -> create_application_output

val make_create_application_input :
  ?tags:tag_list ->
  ?compute_platform:compute_platform ->
  application_name:application_name ->
  unit ->
  create_application_input

val make_continue_deployment_input :
  ?deployment_wait_type:deployment_wait_type ->
  ?deployment_id:deployment_id ->
  unit ->
  continue_deployment_input

val make_batch_get_on_premises_instances_output :
  ?instance_infos:instance_info_list -> unit -> batch_get_on_premises_instances_output

val make_batch_get_on_premises_instances_input :
  instance_names:instance_name_list -> unit -> batch_get_on_premises_instances_input

val make_batch_get_deployment_targets_output :
  ?deployment_targets:deployment_target_list -> unit -> batch_get_deployment_targets_output

val make_batch_get_deployment_targets_input :
  target_ids:target_id_list ->
  deployment_id:deployment_id ->
  unit ->
  batch_get_deployment_targets_input

val make_batch_get_deployments_output :
  ?deployments_info:deployments_info_list -> unit -> batch_get_deployments_output

val make_batch_get_deployments_input :
  deployment_ids:deployments_list -> unit -> batch_get_deployments_input

val make_batch_get_deployment_instances_output :
  ?error_message:error_message ->
  ?instances_summary:instance_summary_list ->
  unit ->
  batch_get_deployment_instances_output

val make_batch_get_deployment_instances_input :
  instance_ids:instances_list ->
  deployment_id:deployment_id ->
  unit ->
  batch_get_deployment_instances_input

val make_batch_get_deployment_groups_output :
  ?error_message:error_message ->
  ?deployment_groups_info:deployment_group_info_list ->
  unit ->
  batch_get_deployment_groups_output

val make_batch_get_deployment_groups_input :
  deployment_group_names:deployment_groups_list ->
  application_name:application_name ->
  unit ->
  batch_get_deployment_groups_input

val make_batch_get_applications_output :
  ?applications_info:applications_info_list -> unit -> batch_get_applications_output

val make_batch_get_applications_input :
  application_names:applications_list -> unit -> batch_get_applications_input

val make_batch_get_application_revisions_output :
  ?revisions:revision_info_list ->
  ?error_message:error_message ->
  ?application_name:application_name ->
  unit ->
  batch_get_application_revisions_output

val make_batch_get_application_revisions_input :
  revisions:revision_location_list ->
  application_name:application_name ->
  unit ->
  batch_get_application_revisions_input

val make_add_tags_to_on_premises_instances_input :
  instance_names:instance_name_list ->
  tags:tag_list ->
  unit ->
  add_tags_to_on_premises_instances_input
(** {1:operations Operations} *)

module AddTagsToOnPremisesInstances : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InstanceLimitExceededException of instance_limit_exceeded_exception
    | `InstanceNameRequiredException of instance_name_required_exception
    | `InstanceNotRegisteredException of instance_not_registered_exception
    | `InvalidInstanceNameException of invalid_instance_name_exception
    | `InvalidTagException of invalid_tag_exception
    | `TagLimitExceededException of tag_limit_exceeded_exception
    | `TagRequiredException of tag_required_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    add_tags_to_on_premises_instances_input ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InstanceLimitExceededException of instance_limit_exceeded_exception
      | `InstanceNameRequiredException of instance_name_required_exception
      | `InstanceNotRegisteredException of instance_not_registered_exception
      | `InvalidInstanceNameException of invalid_instance_name_exception
      | `InvalidTagException of invalid_tag_exception
      | `TagLimitExceededException of tag_limit_exceeded_exception
      | `TagRequiredException of tag_required_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    add_tags_to_on_premises_instances_input ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InstanceLimitExceededException of instance_limit_exceeded_exception
      | `InstanceNameRequiredException of instance_name_required_exception
      | `InstanceNotRegisteredException of instance_not_registered_exception
      | `InvalidInstanceNameException of invalid_instance_name_exception
      | `InvalidTagException of invalid_tag_exception
      | `TagLimitExceededException of tag_limit_exceeded_exception
      | `TagRequiredException of tag_required_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Adds tags to on-premises instances."]

module BatchGetApplicationRevisions : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ApplicationDoesNotExistException of application_does_not_exist_exception
    | `ApplicationNameRequiredException of application_name_required_exception
    | `BatchLimitExceededException of batch_limit_exceeded_exception
    | `InvalidApplicationNameException of invalid_application_name_exception
    | `InvalidRevisionException of invalid_revision_exception
    | `RevisionRequiredException of revision_required_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    batch_get_application_revisions_input ->
    ( batch_get_application_revisions_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ApplicationDoesNotExistException of application_does_not_exist_exception
      | `ApplicationNameRequiredException of application_name_required_exception
      | `BatchLimitExceededException of batch_limit_exceeded_exception
      | `InvalidApplicationNameException of invalid_application_name_exception
      | `InvalidRevisionException of invalid_revision_exception
      | `RevisionRequiredException of revision_required_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    batch_get_application_revisions_input ->
    ( batch_get_application_revisions_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ApplicationDoesNotExistException of application_does_not_exist_exception
      | `ApplicationNameRequiredException of application_name_required_exception
      | `BatchLimitExceededException of batch_limit_exceeded_exception
      | `InvalidApplicationNameException of invalid_application_name_exception
      | `InvalidRevisionException of invalid_revision_exception
      | `RevisionRequiredException of revision_required_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Gets information about one or more application revisions. The maximum number of application \
   revisions that can be returned is 25."]

module BatchGetApplications : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ApplicationDoesNotExistException of application_does_not_exist_exception
    | `ApplicationNameRequiredException of application_name_required_exception
    | `BatchLimitExceededException of batch_limit_exceeded_exception
    | `InvalidApplicationNameException of invalid_application_name_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    batch_get_applications_input ->
    ( batch_get_applications_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ApplicationDoesNotExistException of application_does_not_exist_exception
      | `ApplicationNameRequiredException of application_name_required_exception
      | `BatchLimitExceededException of batch_limit_exceeded_exception
      | `InvalidApplicationNameException of invalid_application_name_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    batch_get_applications_input ->
    ( batch_get_applications_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ApplicationDoesNotExistException of application_does_not_exist_exception
      | `ApplicationNameRequiredException of application_name_required_exception
      | `BatchLimitExceededException of batch_limit_exceeded_exception
      | `InvalidApplicationNameException of invalid_application_name_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Gets information about one or more applications. The maximum number of applications that can be \
   returned is 100."]

module BatchGetDeploymentGroups : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ApplicationDoesNotExistException of application_does_not_exist_exception
    | `ApplicationNameRequiredException of application_name_required_exception
    | `BatchLimitExceededException of batch_limit_exceeded_exception
    | `DeploymentConfigDoesNotExistException of deployment_config_does_not_exist_exception
    | `DeploymentGroupNameRequiredException of deployment_group_name_required_exception
    | `InvalidApplicationNameException of invalid_application_name_exception
    | `InvalidDeploymentGroupNameException of invalid_deployment_group_name_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    batch_get_deployment_groups_input ->
    ( batch_get_deployment_groups_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ApplicationDoesNotExistException of application_does_not_exist_exception
      | `ApplicationNameRequiredException of application_name_required_exception
      | `BatchLimitExceededException of batch_limit_exceeded_exception
      | `DeploymentConfigDoesNotExistException of deployment_config_does_not_exist_exception
      | `DeploymentGroupNameRequiredException of deployment_group_name_required_exception
      | `InvalidApplicationNameException of invalid_application_name_exception
      | `InvalidDeploymentGroupNameException of invalid_deployment_group_name_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    batch_get_deployment_groups_input ->
    ( batch_get_deployment_groups_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ApplicationDoesNotExistException of application_does_not_exist_exception
      | `ApplicationNameRequiredException of application_name_required_exception
      | `BatchLimitExceededException of batch_limit_exceeded_exception
      | `DeploymentConfigDoesNotExistException of deployment_config_does_not_exist_exception
      | `DeploymentGroupNameRequiredException of deployment_group_name_required_exception
      | `InvalidApplicationNameException of invalid_application_name_exception
      | `InvalidDeploymentGroupNameException of invalid_deployment_group_name_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Gets information about one or more deployment groups."]

module BatchGetDeploymentInstances : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BatchLimitExceededException of batch_limit_exceeded_exception
    | `DeploymentDoesNotExistException of deployment_does_not_exist_exception
    | `DeploymentIdRequiredException of deployment_id_required_exception
    | `InstanceIdRequiredException of instance_id_required_exception
    | `InvalidComputePlatformException of invalid_compute_platform_exception
    | `InvalidDeploymentIdException of invalid_deployment_id_exception
    | `InvalidInstanceNameException of invalid_instance_name_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    batch_get_deployment_instances_input ->
    ( batch_get_deployment_instances_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BatchLimitExceededException of batch_limit_exceeded_exception
      | `DeploymentDoesNotExistException of deployment_does_not_exist_exception
      | `DeploymentIdRequiredException of deployment_id_required_exception
      | `InstanceIdRequiredException of instance_id_required_exception
      | `InvalidComputePlatformException of invalid_compute_platform_exception
      | `InvalidDeploymentIdException of invalid_deployment_id_exception
      | `InvalidInstanceNameException of invalid_instance_name_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    batch_get_deployment_instances_input ->
    ( batch_get_deployment_instances_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BatchLimitExceededException of batch_limit_exceeded_exception
      | `DeploymentDoesNotExistException of deployment_does_not_exist_exception
      | `DeploymentIdRequiredException of deployment_id_required_exception
      | `InstanceIdRequiredException of instance_id_required_exception
      | `InvalidComputePlatformException of invalid_compute_platform_exception
      | `InvalidDeploymentIdException of invalid_deployment_id_exception
      | `InvalidInstanceNameException of invalid_instance_name_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This method works, but is deprecated. Use {!module-BatchGetDeploymentTargets} instead. \n\n\
  \   Returns an array of one or more instances associated with a deployment. This method works \
   with EC2/On-premises and Lambda compute platforms. The newer \
   {!module-BatchGetDeploymentTargets} works with all compute platforms. The maximum number of \
   instances that can be returned is 25."]

module BatchGetDeployments : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BatchLimitExceededException of batch_limit_exceeded_exception
    | `DeploymentIdRequiredException of deployment_id_required_exception
    | `InvalidDeploymentIdException of invalid_deployment_id_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    batch_get_deployments_input ->
    ( batch_get_deployments_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BatchLimitExceededException of batch_limit_exceeded_exception
      | `DeploymentIdRequiredException of deployment_id_required_exception
      | `InvalidDeploymentIdException of invalid_deployment_id_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    batch_get_deployments_input ->
    ( batch_get_deployments_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BatchLimitExceededException of batch_limit_exceeded_exception
      | `DeploymentIdRequiredException of deployment_id_required_exception
      | `InvalidDeploymentIdException of invalid_deployment_id_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Gets information about one or more deployments. The maximum number of deployments that can be \
   returned is 25."]

module BatchGetDeploymentTargets : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DeploymentDoesNotExistException of deployment_does_not_exist_exception
    | `DeploymentIdRequiredException of deployment_id_required_exception
    | `DeploymentNotStartedException of deployment_not_started_exception
    | `DeploymentTargetDoesNotExistException of deployment_target_does_not_exist_exception
    | `DeploymentTargetIdRequiredException of deployment_target_id_required_exception
    | `DeploymentTargetListSizeExceededException of deployment_target_list_size_exceeded_exception
    | `InstanceDoesNotExistException of instance_does_not_exist_exception
    | `InvalidDeploymentIdException of invalid_deployment_id_exception
    | `InvalidDeploymentTargetIdException of invalid_deployment_target_id_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    batch_get_deployment_targets_input ->
    ( batch_get_deployment_targets_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DeploymentDoesNotExistException of deployment_does_not_exist_exception
      | `DeploymentIdRequiredException of deployment_id_required_exception
      | `DeploymentNotStartedException of deployment_not_started_exception
      | `DeploymentTargetDoesNotExistException of deployment_target_does_not_exist_exception
      | `DeploymentTargetIdRequiredException of deployment_target_id_required_exception
      | `DeploymentTargetListSizeExceededException of deployment_target_list_size_exceeded_exception
      | `InstanceDoesNotExistException of instance_does_not_exist_exception
      | `InvalidDeploymentIdException of invalid_deployment_id_exception
      | `InvalidDeploymentTargetIdException of invalid_deployment_target_id_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    batch_get_deployment_targets_input ->
    ( batch_get_deployment_targets_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DeploymentDoesNotExistException of deployment_does_not_exist_exception
      | `DeploymentIdRequiredException of deployment_id_required_exception
      | `DeploymentNotStartedException of deployment_not_started_exception
      | `DeploymentTargetDoesNotExistException of deployment_target_does_not_exist_exception
      | `DeploymentTargetIdRequiredException of deployment_target_id_required_exception
      | `DeploymentTargetListSizeExceededException of deployment_target_list_size_exceeded_exception
      | `InstanceDoesNotExistException of instance_does_not_exist_exception
      | `InvalidDeploymentIdException of invalid_deployment_id_exception
      | `InvalidDeploymentTargetIdException of invalid_deployment_target_id_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns an array of one or more targets associated with a deployment. This method works with \
   all compute types and should be used instead of the deprecated \
   {!module-BatchGetDeploymentInstances}. The maximum number of targets that can be returned is \
   25.\n\n\
  \  The type of targets returned depends on the deployment's compute platform or deployment \
   method: \n\n\
  \ \n\
   {ul {- {b EC2/On-premises}: Information about Amazon EC2 instance targets.} {- {b Lambda}: \
   Information about Lambda functions targets.} {- {b Amazon ECS}: Information about Amazon ECS \
   service targets.} {- {b CloudFormation}: Information about targets of blue/green deployments \
   initiated by a CloudFormation stack update.}}"]

module BatchGetOnPremisesInstances : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BatchLimitExceededException of batch_limit_exceeded_exception
    | `InstanceNameRequiredException of instance_name_required_exception
    | `InvalidInstanceNameException of invalid_instance_name_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    batch_get_on_premises_instances_input ->
    ( batch_get_on_premises_instances_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BatchLimitExceededException of batch_limit_exceeded_exception
      | `InstanceNameRequiredException of instance_name_required_exception
      | `InvalidInstanceNameException of invalid_instance_name_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    batch_get_on_premises_instances_input ->
    ( batch_get_on_premises_instances_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BatchLimitExceededException of batch_limit_exceeded_exception
      | `InstanceNameRequiredException of instance_name_required_exception
      | `InvalidInstanceNameException of invalid_instance_name_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Gets information about one or more on-premises instances. The maximum number of on-premises \
   instances that can be returned is 25."]

module ContinueDeployment : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DeploymentAlreadyCompletedException of deployment_already_completed_exception
    | `DeploymentDoesNotExistException of deployment_does_not_exist_exception
    | `DeploymentIdRequiredException of deployment_id_required_exception
    | `DeploymentIsNotInReadyStateException of deployment_is_not_in_ready_state_exception
    | `InvalidDeploymentIdException of invalid_deployment_id_exception
    | `InvalidDeploymentStatusException of invalid_deployment_status_exception
    | `InvalidDeploymentWaitTypeException of invalid_deployment_wait_type_exception
    | `UnsupportedActionForDeploymentTypeException of
      unsupported_action_for_deployment_type_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    continue_deployment_input ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DeploymentAlreadyCompletedException of deployment_already_completed_exception
      | `DeploymentDoesNotExistException of deployment_does_not_exist_exception
      | `DeploymentIdRequiredException of deployment_id_required_exception
      | `DeploymentIsNotInReadyStateException of deployment_is_not_in_ready_state_exception
      | `InvalidDeploymentIdException of invalid_deployment_id_exception
      | `InvalidDeploymentStatusException of invalid_deployment_status_exception
      | `InvalidDeploymentWaitTypeException of invalid_deployment_wait_type_exception
      | `UnsupportedActionForDeploymentTypeException of
        unsupported_action_for_deployment_type_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    continue_deployment_input ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DeploymentAlreadyCompletedException of deployment_already_completed_exception
      | `DeploymentDoesNotExistException of deployment_does_not_exist_exception
      | `DeploymentIdRequiredException of deployment_id_required_exception
      | `DeploymentIsNotInReadyStateException of deployment_is_not_in_ready_state_exception
      | `InvalidDeploymentIdException of invalid_deployment_id_exception
      | `InvalidDeploymentStatusException of invalid_deployment_status_exception
      | `InvalidDeploymentWaitTypeException of invalid_deployment_wait_type_exception
      | `UnsupportedActionForDeploymentTypeException of
        unsupported_action_for_deployment_type_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "For a blue/green deployment, starts the process of rerouting traffic from instances in the \
   original environment to instances in the replacement environment without waiting for a \
   specified wait time to elapse. (Traffic rerouting, which is achieved by registering instances \
   in the replacement environment with the load balancer, can start as soon as all instances have \
   a status of Ready.)"]

module CreateApplication : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ApplicationAlreadyExistsException of application_already_exists_exception
    | `ApplicationLimitExceededException of application_limit_exceeded_exception
    | `ApplicationNameRequiredException of application_name_required_exception
    | `InvalidApplicationNameException of invalid_application_name_exception
    | `InvalidComputePlatformException of invalid_compute_platform_exception
    | `InvalidTagsToAddException of invalid_tags_to_add_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_application_input ->
    ( create_application_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ApplicationAlreadyExistsException of application_already_exists_exception
      | `ApplicationLimitExceededException of application_limit_exceeded_exception
      | `ApplicationNameRequiredException of application_name_required_exception
      | `InvalidApplicationNameException of invalid_application_name_exception
      | `InvalidComputePlatformException of invalid_compute_platform_exception
      | `InvalidTagsToAddException of invalid_tags_to_add_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_application_input ->
    ( create_application_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ApplicationAlreadyExistsException of application_already_exists_exception
      | `ApplicationLimitExceededException of application_limit_exceeded_exception
      | `ApplicationNameRequiredException of application_name_required_exception
      | `InvalidApplicationNameException of invalid_application_name_exception
      | `InvalidComputePlatformException of invalid_compute_platform_exception
      | `InvalidTagsToAddException of invalid_tags_to_add_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Creates an application."]

module CreateDeployment : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AlarmsLimitExceededException of alarms_limit_exceeded_exception
    | `ApplicationDoesNotExistException of application_does_not_exist_exception
    | `ApplicationNameRequiredException of application_name_required_exception
    | `DeploymentConfigDoesNotExistException of deployment_config_does_not_exist_exception
    | `DeploymentGroupDoesNotExistException of deployment_group_does_not_exist_exception
    | `DeploymentGroupNameRequiredException of deployment_group_name_required_exception
    | `DeploymentLimitExceededException of deployment_limit_exceeded_exception
    | `DescriptionTooLongException of description_too_long_exception
    | `InvalidAlarmConfigException of invalid_alarm_config_exception
    | `InvalidApplicationNameException of invalid_application_name_exception
    | `InvalidAutoRollbackConfigException of invalid_auto_rollback_config_exception
    | `InvalidAutoScalingGroupException of invalid_auto_scaling_group_exception
    | `InvalidDeploymentConfigNameException of invalid_deployment_config_name_exception
    | `InvalidDeploymentGroupNameException of invalid_deployment_group_name_exception
    | `InvalidFileExistsBehaviorException of invalid_file_exists_behavior_exception
    | `InvalidGitHubAccountTokenException of invalid_git_hub_account_token_exception
    | `InvalidIgnoreApplicationStopFailuresValueException of
      invalid_ignore_application_stop_failures_value_exception
    | `InvalidLoadBalancerInfoException of invalid_load_balancer_info_exception
    | `InvalidRevisionException of invalid_revision_exception
    | `InvalidRoleException of invalid_role_exception
    | `InvalidTargetInstancesException of invalid_target_instances_exception
    | `InvalidTrafficRoutingConfigurationException of
      invalid_traffic_routing_configuration_exception
    | `InvalidUpdateOutdatedInstancesOnlyValueException of
      invalid_update_outdated_instances_only_value_exception
    | `RevisionDoesNotExistException of revision_does_not_exist_exception
    | `RevisionRequiredException of revision_required_exception
    | `ThrottlingException of throttling_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_deployment_input ->
    ( create_deployment_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AlarmsLimitExceededException of alarms_limit_exceeded_exception
      | `ApplicationDoesNotExistException of application_does_not_exist_exception
      | `ApplicationNameRequiredException of application_name_required_exception
      | `DeploymentConfigDoesNotExistException of deployment_config_does_not_exist_exception
      | `DeploymentGroupDoesNotExistException of deployment_group_does_not_exist_exception
      | `DeploymentGroupNameRequiredException of deployment_group_name_required_exception
      | `DeploymentLimitExceededException of deployment_limit_exceeded_exception
      | `DescriptionTooLongException of description_too_long_exception
      | `InvalidAlarmConfigException of invalid_alarm_config_exception
      | `InvalidApplicationNameException of invalid_application_name_exception
      | `InvalidAutoRollbackConfigException of invalid_auto_rollback_config_exception
      | `InvalidAutoScalingGroupException of invalid_auto_scaling_group_exception
      | `InvalidDeploymentConfigNameException of invalid_deployment_config_name_exception
      | `InvalidDeploymentGroupNameException of invalid_deployment_group_name_exception
      | `InvalidFileExistsBehaviorException of invalid_file_exists_behavior_exception
      | `InvalidGitHubAccountTokenException of invalid_git_hub_account_token_exception
      | `InvalidIgnoreApplicationStopFailuresValueException of
        invalid_ignore_application_stop_failures_value_exception
      | `InvalidLoadBalancerInfoException of invalid_load_balancer_info_exception
      | `InvalidRevisionException of invalid_revision_exception
      | `InvalidRoleException of invalid_role_exception
      | `InvalidTargetInstancesException of invalid_target_instances_exception
      | `InvalidTrafficRoutingConfigurationException of
        invalid_traffic_routing_configuration_exception
      | `InvalidUpdateOutdatedInstancesOnlyValueException of
        invalid_update_outdated_instances_only_value_exception
      | `RevisionDoesNotExistException of revision_does_not_exist_exception
      | `RevisionRequiredException of revision_required_exception
      | `ThrottlingException of throttling_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_deployment_input ->
    ( create_deployment_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AlarmsLimitExceededException of alarms_limit_exceeded_exception
      | `ApplicationDoesNotExistException of application_does_not_exist_exception
      | `ApplicationNameRequiredException of application_name_required_exception
      | `DeploymentConfigDoesNotExistException of deployment_config_does_not_exist_exception
      | `DeploymentGroupDoesNotExistException of deployment_group_does_not_exist_exception
      | `DeploymentGroupNameRequiredException of deployment_group_name_required_exception
      | `DeploymentLimitExceededException of deployment_limit_exceeded_exception
      | `DescriptionTooLongException of description_too_long_exception
      | `InvalidAlarmConfigException of invalid_alarm_config_exception
      | `InvalidApplicationNameException of invalid_application_name_exception
      | `InvalidAutoRollbackConfigException of invalid_auto_rollback_config_exception
      | `InvalidAutoScalingGroupException of invalid_auto_scaling_group_exception
      | `InvalidDeploymentConfigNameException of invalid_deployment_config_name_exception
      | `InvalidDeploymentGroupNameException of invalid_deployment_group_name_exception
      | `InvalidFileExistsBehaviorException of invalid_file_exists_behavior_exception
      | `InvalidGitHubAccountTokenException of invalid_git_hub_account_token_exception
      | `InvalidIgnoreApplicationStopFailuresValueException of
        invalid_ignore_application_stop_failures_value_exception
      | `InvalidLoadBalancerInfoException of invalid_load_balancer_info_exception
      | `InvalidRevisionException of invalid_revision_exception
      | `InvalidRoleException of invalid_role_exception
      | `InvalidTargetInstancesException of invalid_target_instances_exception
      | `InvalidTrafficRoutingConfigurationException of
        invalid_traffic_routing_configuration_exception
      | `InvalidUpdateOutdatedInstancesOnlyValueException of
        invalid_update_outdated_instances_only_value_exception
      | `RevisionDoesNotExistException of revision_does_not_exist_exception
      | `RevisionRequiredException of revision_required_exception
      | `ThrottlingException of throttling_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Deploys an application revision through the specified deployment group."]

module CreateDeploymentConfig : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DeploymentConfigAlreadyExistsException of deployment_config_already_exists_exception
    | `DeploymentConfigLimitExceededException of deployment_config_limit_exceeded_exception
    | `DeploymentConfigNameRequiredException of deployment_config_name_required_exception
    | `InvalidComputePlatformException of invalid_compute_platform_exception
    | `InvalidDeploymentConfigNameException of invalid_deployment_config_name_exception
    | `InvalidMinimumHealthyHostValueException of invalid_minimum_healthy_host_value_exception
    | `InvalidTrafficRoutingConfigurationException of
      invalid_traffic_routing_configuration_exception
    | `InvalidZonalDeploymentConfigurationException of
      invalid_zonal_deployment_configuration_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_deployment_config_input ->
    ( create_deployment_config_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DeploymentConfigAlreadyExistsException of deployment_config_already_exists_exception
      | `DeploymentConfigLimitExceededException of deployment_config_limit_exceeded_exception
      | `DeploymentConfigNameRequiredException of deployment_config_name_required_exception
      | `InvalidComputePlatformException of invalid_compute_platform_exception
      | `InvalidDeploymentConfigNameException of invalid_deployment_config_name_exception
      | `InvalidMinimumHealthyHostValueException of invalid_minimum_healthy_host_value_exception
      | `InvalidTrafficRoutingConfigurationException of
        invalid_traffic_routing_configuration_exception
      | `InvalidZonalDeploymentConfigurationException of
        invalid_zonal_deployment_configuration_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_deployment_config_input ->
    ( create_deployment_config_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DeploymentConfigAlreadyExistsException of deployment_config_already_exists_exception
      | `DeploymentConfigLimitExceededException of deployment_config_limit_exceeded_exception
      | `DeploymentConfigNameRequiredException of deployment_config_name_required_exception
      | `InvalidComputePlatformException of invalid_compute_platform_exception
      | `InvalidDeploymentConfigNameException of invalid_deployment_config_name_exception
      | `InvalidMinimumHealthyHostValueException of invalid_minimum_healthy_host_value_exception
      | `InvalidTrafficRoutingConfigurationException of
        invalid_traffic_routing_configuration_exception
      | `InvalidZonalDeploymentConfigurationException of
        invalid_zonal_deployment_configuration_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Creates a deployment configuration."]

module CreateDeploymentGroup : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AlarmsLimitExceededException of alarms_limit_exceeded_exception
    | `ApplicationDoesNotExistException of application_does_not_exist_exception
    | `ApplicationNameRequiredException of application_name_required_exception
    | `DeploymentConfigDoesNotExistException of deployment_config_does_not_exist_exception
    | `DeploymentGroupAlreadyExistsException of deployment_group_already_exists_exception
    | `DeploymentGroupLimitExceededException of deployment_group_limit_exceeded_exception
    | `DeploymentGroupNameRequiredException of deployment_group_name_required_exception
    | `ECSServiceMappingLimitExceededException of ecs_service_mapping_limit_exceeded_exception
    | `InvalidAlarmConfigException of invalid_alarm_config_exception
    | `InvalidApplicationNameException of invalid_application_name_exception
    | `InvalidAutoRollbackConfigException of invalid_auto_rollback_config_exception
    | `InvalidAutoScalingGroupException of invalid_auto_scaling_group_exception
    | `InvalidBlueGreenDeploymentConfigurationException of
      invalid_blue_green_deployment_configuration_exception
    | `InvalidDeploymentConfigNameException of invalid_deployment_config_name_exception
    | `InvalidDeploymentGroupNameException of invalid_deployment_group_name_exception
    | `InvalidDeploymentStyleException of invalid_deployment_style_exception
    | `InvalidEC2TagCombinationException of invalid_ec2_tag_combination_exception
    | `InvalidEC2TagException of invalid_ec2_tag_exception
    | `InvalidECSServiceException of invalid_ecs_service_exception
    | `InvalidInputException of invalid_input_exception
    | `InvalidLoadBalancerInfoException of invalid_load_balancer_info_exception
    | `InvalidOnPremisesTagCombinationException of invalid_on_premises_tag_combination_exception
    | `InvalidRoleException of invalid_role_exception
    | `InvalidTagException of invalid_tag_exception
    | `InvalidTagsToAddException of invalid_tags_to_add_exception
    | `InvalidTargetGroupPairException of invalid_target_group_pair_exception
    | `InvalidTrafficRoutingConfigurationException of
      invalid_traffic_routing_configuration_exception
    | `InvalidTriggerConfigException of invalid_trigger_config_exception
    | `LifecycleHookLimitExceededException of lifecycle_hook_limit_exceeded_exception
    | `RoleRequiredException of role_required_exception
    | `TagSetListLimitExceededException of tag_set_list_limit_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `TriggerTargetsLimitExceededException of trigger_targets_limit_exceeded_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_deployment_group_input ->
    ( create_deployment_group_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AlarmsLimitExceededException of alarms_limit_exceeded_exception
      | `ApplicationDoesNotExistException of application_does_not_exist_exception
      | `ApplicationNameRequiredException of application_name_required_exception
      | `DeploymentConfigDoesNotExistException of deployment_config_does_not_exist_exception
      | `DeploymentGroupAlreadyExistsException of deployment_group_already_exists_exception
      | `DeploymentGroupLimitExceededException of deployment_group_limit_exceeded_exception
      | `DeploymentGroupNameRequiredException of deployment_group_name_required_exception
      | `ECSServiceMappingLimitExceededException of ecs_service_mapping_limit_exceeded_exception
      | `InvalidAlarmConfigException of invalid_alarm_config_exception
      | `InvalidApplicationNameException of invalid_application_name_exception
      | `InvalidAutoRollbackConfigException of invalid_auto_rollback_config_exception
      | `InvalidAutoScalingGroupException of invalid_auto_scaling_group_exception
      | `InvalidBlueGreenDeploymentConfigurationException of
        invalid_blue_green_deployment_configuration_exception
      | `InvalidDeploymentConfigNameException of invalid_deployment_config_name_exception
      | `InvalidDeploymentGroupNameException of invalid_deployment_group_name_exception
      | `InvalidDeploymentStyleException of invalid_deployment_style_exception
      | `InvalidEC2TagCombinationException of invalid_ec2_tag_combination_exception
      | `InvalidEC2TagException of invalid_ec2_tag_exception
      | `InvalidECSServiceException of invalid_ecs_service_exception
      | `InvalidInputException of invalid_input_exception
      | `InvalidLoadBalancerInfoException of invalid_load_balancer_info_exception
      | `InvalidOnPremisesTagCombinationException of invalid_on_premises_tag_combination_exception
      | `InvalidRoleException of invalid_role_exception
      | `InvalidTagException of invalid_tag_exception
      | `InvalidTagsToAddException of invalid_tags_to_add_exception
      | `InvalidTargetGroupPairException of invalid_target_group_pair_exception
      | `InvalidTrafficRoutingConfigurationException of
        invalid_traffic_routing_configuration_exception
      | `InvalidTriggerConfigException of invalid_trigger_config_exception
      | `LifecycleHookLimitExceededException of lifecycle_hook_limit_exceeded_exception
      | `RoleRequiredException of role_required_exception
      | `TagSetListLimitExceededException of tag_set_list_limit_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `TriggerTargetsLimitExceededException of trigger_targets_limit_exceeded_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_deployment_group_input ->
    ( create_deployment_group_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AlarmsLimitExceededException of alarms_limit_exceeded_exception
      | `ApplicationDoesNotExistException of application_does_not_exist_exception
      | `ApplicationNameRequiredException of application_name_required_exception
      | `DeploymentConfigDoesNotExistException of deployment_config_does_not_exist_exception
      | `DeploymentGroupAlreadyExistsException of deployment_group_already_exists_exception
      | `DeploymentGroupLimitExceededException of deployment_group_limit_exceeded_exception
      | `DeploymentGroupNameRequiredException of deployment_group_name_required_exception
      | `ECSServiceMappingLimitExceededException of ecs_service_mapping_limit_exceeded_exception
      | `InvalidAlarmConfigException of invalid_alarm_config_exception
      | `InvalidApplicationNameException of invalid_application_name_exception
      | `InvalidAutoRollbackConfigException of invalid_auto_rollback_config_exception
      | `InvalidAutoScalingGroupException of invalid_auto_scaling_group_exception
      | `InvalidBlueGreenDeploymentConfigurationException of
        invalid_blue_green_deployment_configuration_exception
      | `InvalidDeploymentConfigNameException of invalid_deployment_config_name_exception
      | `InvalidDeploymentGroupNameException of invalid_deployment_group_name_exception
      | `InvalidDeploymentStyleException of invalid_deployment_style_exception
      | `InvalidEC2TagCombinationException of invalid_ec2_tag_combination_exception
      | `InvalidEC2TagException of invalid_ec2_tag_exception
      | `InvalidECSServiceException of invalid_ecs_service_exception
      | `InvalidInputException of invalid_input_exception
      | `InvalidLoadBalancerInfoException of invalid_load_balancer_info_exception
      | `InvalidOnPremisesTagCombinationException of invalid_on_premises_tag_combination_exception
      | `InvalidRoleException of invalid_role_exception
      | `InvalidTagException of invalid_tag_exception
      | `InvalidTagsToAddException of invalid_tags_to_add_exception
      | `InvalidTargetGroupPairException of invalid_target_group_pair_exception
      | `InvalidTrafficRoutingConfigurationException of
        invalid_traffic_routing_configuration_exception
      | `InvalidTriggerConfigException of invalid_trigger_config_exception
      | `LifecycleHookLimitExceededException of lifecycle_hook_limit_exceeded_exception
      | `RoleRequiredException of role_required_exception
      | `TagSetListLimitExceededException of tag_set_list_limit_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `TriggerTargetsLimitExceededException of trigger_targets_limit_exceeded_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Creates a deployment group to which application revisions are deployed."]

module DeleteApplication : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ApplicationNameRequiredException of application_name_required_exception
    | `InvalidApplicationNameException of invalid_application_name_exception
    | `InvalidRoleException of invalid_role_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_application_input ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ApplicationNameRequiredException of application_name_required_exception
      | `InvalidApplicationNameException of invalid_application_name_exception
      | `InvalidRoleException of invalid_role_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_application_input ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ApplicationNameRequiredException of application_name_required_exception
      | `InvalidApplicationNameException of invalid_application_name_exception
      | `InvalidRoleException of invalid_role_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Deletes an application."]

module DeleteDeploymentConfig : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DeploymentConfigInUseException of deployment_config_in_use_exception
    | `DeploymentConfigNameRequiredException of deployment_config_name_required_exception
    | `InvalidDeploymentConfigNameException of invalid_deployment_config_name_exception
    | `InvalidOperationException of invalid_operation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_deployment_config_input ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DeploymentConfigInUseException of deployment_config_in_use_exception
      | `DeploymentConfigNameRequiredException of deployment_config_name_required_exception
      | `InvalidDeploymentConfigNameException of invalid_deployment_config_name_exception
      | `InvalidOperationException of invalid_operation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_deployment_config_input ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DeploymentConfigInUseException of deployment_config_in_use_exception
      | `DeploymentConfigNameRequiredException of deployment_config_name_required_exception
      | `InvalidDeploymentConfigNameException of invalid_deployment_config_name_exception
      | `InvalidOperationException of invalid_operation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes a deployment configuration.\n\n\
  \  A deployment configuration cannot be deleted if it is currently in use. Predefined \
   configurations cannot be deleted."]

module DeleteDeploymentGroup : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ApplicationNameRequiredException of application_name_required_exception
    | `DeploymentGroupNameRequiredException of deployment_group_name_required_exception
    | `InvalidApplicationNameException of invalid_application_name_exception
    | `InvalidDeploymentGroupNameException of invalid_deployment_group_name_exception
    | `InvalidRoleException of invalid_role_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_deployment_group_input ->
    ( delete_deployment_group_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ApplicationNameRequiredException of application_name_required_exception
      | `DeploymentGroupNameRequiredException of deployment_group_name_required_exception
      | `InvalidApplicationNameException of invalid_application_name_exception
      | `InvalidDeploymentGroupNameException of invalid_deployment_group_name_exception
      | `InvalidRoleException of invalid_role_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_deployment_group_input ->
    ( delete_deployment_group_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ApplicationNameRequiredException of application_name_required_exception
      | `DeploymentGroupNameRequiredException of deployment_group_name_required_exception
      | `InvalidApplicationNameException of invalid_application_name_exception
      | `InvalidDeploymentGroupNameException of invalid_deployment_group_name_exception
      | `InvalidRoleException of invalid_role_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Deletes a deployment group."]

module DeleteGitHubAccountToken : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `GitHubAccountTokenDoesNotExistException of git_hub_account_token_does_not_exist_exception
    | `GitHubAccountTokenNameRequiredException of git_hub_account_token_name_required_exception
    | `InvalidGitHubAccountTokenNameException of invalid_git_hub_account_token_name_exception
    | `OperationNotSupportedException of operation_not_supported_exception
    | `ResourceValidationException of resource_validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_git_hub_account_token_input ->
    ( delete_git_hub_account_token_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `GitHubAccountTokenDoesNotExistException of git_hub_account_token_does_not_exist_exception
      | `GitHubAccountTokenNameRequiredException of git_hub_account_token_name_required_exception
      | `InvalidGitHubAccountTokenNameException of invalid_git_hub_account_token_name_exception
      | `OperationNotSupportedException of operation_not_supported_exception
      | `ResourceValidationException of resource_validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_git_hub_account_token_input ->
    ( delete_git_hub_account_token_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `GitHubAccountTokenDoesNotExistException of git_hub_account_token_does_not_exist_exception
      | `GitHubAccountTokenNameRequiredException of git_hub_account_token_name_required_exception
      | `InvalidGitHubAccountTokenNameException of invalid_git_hub_account_token_name_exception
      | `OperationNotSupportedException of operation_not_supported_exception
      | `ResourceValidationException of resource_validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Deletes a GitHub account connection."]

module DeleteResourcesByExternalId : sig
  val error_to_string : [ | Smaws_Lib.Protocols.AwsJson.error ] -> string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_resources_by_external_id_input ->
    (delete_resources_by_external_id_output, [> Smaws_Lib.Protocols.AwsJson.error ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_resources_by_external_id_input ->
    ( delete_resources_by_external_id_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes resources linked to an external ID. This action only applies if you have configured \
   blue/green deployments through CloudFormation. \n\n\
  \  It is not necessary to call this action directly. CloudFormation calls it on your behalf when \
   it needs to delete stack resources. This action is offered publicly in case you need to delete \
   resources to comply with General Data Protection Regulation (GDPR) requirements."]

module DeregisterOnPremisesInstance : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InstanceNameRequiredException of instance_name_required_exception
    | `InvalidInstanceNameException of invalid_instance_name_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    deregister_on_premises_instance_input ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InstanceNameRequiredException of instance_name_required_exception
      | `InvalidInstanceNameException of invalid_instance_name_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    deregister_on_premises_instance_input ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InstanceNameRequiredException of instance_name_required_exception
      | `InvalidInstanceNameException of invalid_instance_name_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Deregisters an on-premises instance."]

module GetApplication : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ApplicationDoesNotExistException of application_does_not_exist_exception
    | `ApplicationNameRequiredException of application_name_required_exception
    | `InvalidApplicationNameException of invalid_application_name_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_application_input ->
    ( get_application_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ApplicationDoesNotExistException of application_does_not_exist_exception
      | `ApplicationNameRequiredException of application_name_required_exception
      | `InvalidApplicationNameException of invalid_application_name_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_application_input ->
    ( get_application_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ApplicationDoesNotExistException of application_does_not_exist_exception
      | `ApplicationNameRequiredException of application_name_required_exception
      | `InvalidApplicationNameException of invalid_application_name_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Gets information about an application."]

module GetApplicationRevision : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ApplicationDoesNotExistException of application_does_not_exist_exception
    | `ApplicationNameRequiredException of application_name_required_exception
    | `InvalidApplicationNameException of invalid_application_name_exception
    | `InvalidRevisionException of invalid_revision_exception
    | `RevisionDoesNotExistException of revision_does_not_exist_exception
    | `RevisionRequiredException of revision_required_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_application_revision_input ->
    ( get_application_revision_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ApplicationDoesNotExistException of application_does_not_exist_exception
      | `ApplicationNameRequiredException of application_name_required_exception
      | `InvalidApplicationNameException of invalid_application_name_exception
      | `InvalidRevisionException of invalid_revision_exception
      | `RevisionDoesNotExistException of revision_does_not_exist_exception
      | `RevisionRequiredException of revision_required_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_application_revision_input ->
    ( get_application_revision_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ApplicationDoesNotExistException of application_does_not_exist_exception
      | `ApplicationNameRequiredException of application_name_required_exception
      | `InvalidApplicationNameException of invalid_application_name_exception
      | `InvalidRevisionException of invalid_revision_exception
      | `RevisionDoesNotExistException of revision_does_not_exist_exception
      | `RevisionRequiredException of revision_required_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Gets information about an application revision."]

module GetDeployment : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DeploymentDoesNotExistException of deployment_does_not_exist_exception
    | `DeploymentIdRequiredException of deployment_id_required_exception
    | `InvalidDeploymentIdException of invalid_deployment_id_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_deployment_input ->
    ( get_deployment_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DeploymentDoesNotExistException of deployment_does_not_exist_exception
      | `DeploymentIdRequiredException of deployment_id_required_exception
      | `InvalidDeploymentIdException of invalid_deployment_id_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_deployment_input ->
    ( get_deployment_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DeploymentDoesNotExistException of deployment_does_not_exist_exception
      | `DeploymentIdRequiredException of deployment_id_required_exception
      | `InvalidDeploymentIdException of invalid_deployment_id_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Gets information about a deployment.\n\n\
  \   The [content] property of the [appSpecContent] object in the returned revision is always \
   null. Use {!module-GetApplicationRevision} and the [sha256] property of the returned \
   [appSpecContent] object to get the content of the deployment\226\128\153s AppSpec file."]

module GetDeploymentConfig : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DeploymentConfigDoesNotExistException of deployment_config_does_not_exist_exception
    | `DeploymentConfigNameRequiredException of deployment_config_name_required_exception
    | `InvalidComputePlatformException of invalid_compute_platform_exception
    | `InvalidDeploymentConfigNameException of invalid_deployment_config_name_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_deployment_config_input ->
    ( get_deployment_config_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DeploymentConfigDoesNotExistException of deployment_config_does_not_exist_exception
      | `DeploymentConfigNameRequiredException of deployment_config_name_required_exception
      | `InvalidComputePlatformException of invalid_compute_platform_exception
      | `InvalidDeploymentConfigNameException of invalid_deployment_config_name_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_deployment_config_input ->
    ( get_deployment_config_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DeploymentConfigDoesNotExistException of deployment_config_does_not_exist_exception
      | `DeploymentConfigNameRequiredException of deployment_config_name_required_exception
      | `InvalidComputePlatformException of invalid_compute_platform_exception
      | `InvalidDeploymentConfigNameException of invalid_deployment_config_name_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Gets information about a deployment configuration."]

module GetDeploymentGroup : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ApplicationDoesNotExistException of application_does_not_exist_exception
    | `ApplicationNameRequiredException of application_name_required_exception
    | `DeploymentConfigDoesNotExistException of deployment_config_does_not_exist_exception
    | `DeploymentGroupDoesNotExistException of deployment_group_does_not_exist_exception
    | `DeploymentGroupNameRequiredException of deployment_group_name_required_exception
    | `InvalidApplicationNameException of invalid_application_name_exception
    | `InvalidDeploymentGroupNameException of invalid_deployment_group_name_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_deployment_group_input ->
    ( get_deployment_group_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ApplicationDoesNotExistException of application_does_not_exist_exception
      | `ApplicationNameRequiredException of application_name_required_exception
      | `DeploymentConfigDoesNotExistException of deployment_config_does_not_exist_exception
      | `DeploymentGroupDoesNotExistException of deployment_group_does_not_exist_exception
      | `DeploymentGroupNameRequiredException of deployment_group_name_required_exception
      | `InvalidApplicationNameException of invalid_application_name_exception
      | `InvalidDeploymentGroupNameException of invalid_deployment_group_name_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_deployment_group_input ->
    ( get_deployment_group_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ApplicationDoesNotExistException of application_does_not_exist_exception
      | `ApplicationNameRequiredException of application_name_required_exception
      | `DeploymentConfigDoesNotExistException of deployment_config_does_not_exist_exception
      | `DeploymentGroupDoesNotExistException of deployment_group_does_not_exist_exception
      | `DeploymentGroupNameRequiredException of deployment_group_name_required_exception
      | `InvalidApplicationNameException of invalid_application_name_exception
      | `InvalidDeploymentGroupNameException of invalid_deployment_group_name_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Gets information about a deployment group."]

module GetDeploymentInstance : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DeploymentDoesNotExistException of deployment_does_not_exist_exception
    | `DeploymentIdRequiredException of deployment_id_required_exception
    | `InstanceDoesNotExistException of instance_does_not_exist_exception
    | `InstanceIdRequiredException of instance_id_required_exception
    | `InvalidComputePlatformException of invalid_compute_platform_exception
    | `InvalidDeploymentIdException of invalid_deployment_id_exception
    | `InvalidInstanceNameException of invalid_instance_name_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_deployment_instance_input ->
    ( get_deployment_instance_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DeploymentDoesNotExistException of deployment_does_not_exist_exception
      | `DeploymentIdRequiredException of deployment_id_required_exception
      | `InstanceDoesNotExistException of instance_does_not_exist_exception
      | `InstanceIdRequiredException of instance_id_required_exception
      | `InvalidComputePlatformException of invalid_compute_platform_exception
      | `InvalidDeploymentIdException of invalid_deployment_id_exception
      | `InvalidInstanceNameException of invalid_instance_name_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_deployment_instance_input ->
    ( get_deployment_instance_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DeploymentDoesNotExistException of deployment_does_not_exist_exception
      | `DeploymentIdRequiredException of deployment_id_required_exception
      | `InstanceDoesNotExistException of instance_does_not_exist_exception
      | `InstanceIdRequiredException of instance_id_required_exception
      | `InvalidComputePlatformException of invalid_compute_platform_exception
      | `InvalidDeploymentIdException of invalid_deployment_id_exception
      | `InvalidInstanceNameException of invalid_instance_name_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Gets information about an instance as part of a deployment."]

module GetDeploymentTarget : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DeploymentDoesNotExistException of deployment_does_not_exist_exception
    | `DeploymentIdRequiredException of deployment_id_required_exception
    | `DeploymentNotStartedException of deployment_not_started_exception
    | `DeploymentTargetDoesNotExistException of deployment_target_does_not_exist_exception
    | `DeploymentTargetIdRequiredException of deployment_target_id_required_exception
    | `InvalidDeploymentIdException of invalid_deployment_id_exception
    | `InvalidDeploymentTargetIdException of invalid_deployment_target_id_exception
    | `InvalidInstanceNameException of invalid_instance_name_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_deployment_target_input ->
    ( get_deployment_target_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DeploymentDoesNotExistException of deployment_does_not_exist_exception
      | `DeploymentIdRequiredException of deployment_id_required_exception
      | `DeploymentNotStartedException of deployment_not_started_exception
      | `DeploymentTargetDoesNotExistException of deployment_target_does_not_exist_exception
      | `DeploymentTargetIdRequiredException of deployment_target_id_required_exception
      | `InvalidDeploymentIdException of invalid_deployment_id_exception
      | `InvalidDeploymentTargetIdException of invalid_deployment_target_id_exception
      | `InvalidInstanceNameException of invalid_instance_name_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_deployment_target_input ->
    ( get_deployment_target_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DeploymentDoesNotExistException of deployment_does_not_exist_exception
      | `DeploymentIdRequiredException of deployment_id_required_exception
      | `DeploymentNotStartedException of deployment_not_started_exception
      | `DeploymentTargetDoesNotExistException of deployment_target_does_not_exist_exception
      | `DeploymentTargetIdRequiredException of deployment_target_id_required_exception
      | `InvalidDeploymentIdException of invalid_deployment_id_exception
      | `InvalidDeploymentTargetIdException of invalid_deployment_target_id_exception
      | `InvalidInstanceNameException of invalid_instance_name_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Returns information about a deployment target."]

module GetOnPremisesInstance : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InstanceNameRequiredException of instance_name_required_exception
    | `InstanceNotRegisteredException of instance_not_registered_exception
    | `InvalidInstanceNameException of invalid_instance_name_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_on_premises_instance_input ->
    ( get_on_premises_instance_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InstanceNameRequiredException of instance_name_required_exception
      | `InstanceNotRegisteredException of instance_not_registered_exception
      | `InvalidInstanceNameException of invalid_instance_name_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_on_premises_instance_input ->
    ( get_on_premises_instance_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InstanceNameRequiredException of instance_name_required_exception
      | `InstanceNotRegisteredException of instance_not_registered_exception
      | `InvalidInstanceNameException of invalid_instance_name_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Gets information about an on-premises instance."]

module ListApplicationRevisions : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ApplicationDoesNotExistException of application_does_not_exist_exception
    | `ApplicationNameRequiredException of application_name_required_exception
    | `BucketNameFilterRequiredException of bucket_name_filter_required_exception
    | `InvalidApplicationNameException of invalid_application_name_exception
    | `InvalidBucketNameFilterException of invalid_bucket_name_filter_exception
    | `InvalidDeployedStateFilterException of invalid_deployed_state_filter_exception
    | `InvalidKeyPrefixFilterException of invalid_key_prefix_filter_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidSortByException of invalid_sort_by_exception
    | `InvalidSortOrderException of invalid_sort_order_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_application_revisions_input ->
    ( list_application_revisions_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ApplicationDoesNotExistException of application_does_not_exist_exception
      | `ApplicationNameRequiredException of application_name_required_exception
      | `BucketNameFilterRequiredException of bucket_name_filter_required_exception
      | `InvalidApplicationNameException of invalid_application_name_exception
      | `InvalidBucketNameFilterException of invalid_bucket_name_filter_exception
      | `InvalidDeployedStateFilterException of invalid_deployed_state_filter_exception
      | `InvalidKeyPrefixFilterException of invalid_key_prefix_filter_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidSortByException of invalid_sort_by_exception
      | `InvalidSortOrderException of invalid_sort_order_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_application_revisions_input ->
    ( list_application_revisions_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ApplicationDoesNotExistException of application_does_not_exist_exception
      | `ApplicationNameRequiredException of application_name_required_exception
      | `BucketNameFilterRequiredException of bucket_name_filter_required_exception
      | `InvalidApplicationNameException of invalid_application_name_exception
      | `InvalidBucketNameFilterException of invalid_bucket_name_filter_exception
      | `InvalidDeployedStateFilterException of invalid_deployed_state_filter_exception
      | `InvalidKeyPrefixFilterException of invalid_key_prefix_filter_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidSortByException of invalid_sort_by_exception
      | `InvalidSortOrderException of invalid_sort_order_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Lists information about revisions for an application."]

module ListApplications : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidNextTokenException of invalid_next_token_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_applications_input ->
    ( list_applications_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidNextTokenException of invalid_next_token_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_applications_input ->
    ( list_applications_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidNextTokenException of invalid_next_token_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Lists the applications registered with the user or Amazon Web Services account."]

module ListDeploymentConfigs : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidNextTokenException of invalid_next_token_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_deployment_configs_input ->
    ( list_deployment_configs_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidNextTokenException of invalid_next_token_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_deployment_configs_input ->
    ( list_deployment_configs_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidNextTokenException of invalid_next_token_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Lists the deployment configurations with the user or Amazon Web Services account."]

module ListDeploymentGroups : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ApplicationDoesNotExistException of application_does_not_exist_exception
    | `ApplicationNameRequiredException of application_name_required_exception
    | `InvalidApplicationNameException of invalid_application_name_exception
    | `InvalidNextTokenException of invalid_next_token_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_deployment_groups_input ->
    ( list_deployment_groups_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ApplicationDoesNotExistException of application_does_not_exist_exception
      | `ApplicationNameRequiredException of application_name_required_exception
      | `InvalidApplicationNameException of invalid_application_name_exception
      | `InvalidNextTokenException of invalid_next_token_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_deployment_groups_input ->
    ( list_deployment_groups_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ApplicationDoesNotExistException of application_does_not_exist_exception
      | `ApplicationNameRequiredException of application_name_required_exception
      | `InvalidApplicationNameException of invalid_application_name_exception
      | `InvalidNextTokenException of invalid_next_token_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Lists the deployment groups for an application registered with the Amazon Web Services user or \
   Amazon Web Services account."]

module ListDeploymentInstances : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DeploymentDoesNotExistException of deployment_does_not_exist_exception
    | `DeploymentIdRequiredException of deployment_id_required_exception
    | `DeploymentNotStartedException of deployment_not_started_exception
    | `InvalidComputePlatformException of invalid_compute_platform_exception
    | `InvalidDeploymentIdException of invalid_deployment_id_exception
    | `InvalidDeploymentInstanceTypeException of invalid_deployment_instance_type_exception
    | `InvalidInstanceStatusException of invalid_instance_status_exception
    | `InvalidInstanceTypeException of invalid_instance_type_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidTargetFilterNameException of invalid_target_filter_name_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_deployment_instances_input ->
    ( list_deployment_instances_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DeploymentDoesNotExistException of deployment_does_not_exist_exception
      | `DeploymentIdRequiredException of deployment_id_required_exception
      | `DeploymentNotStartedException of deployment_not_started_exception
      | `InvalidComputePlatformException of invalid_compute_platform_exception
      | `InvalidDeploymentIdException of invalid_deployment_id_exception
      | `InvalidDeploymentInstanceTypeException of invalid_deployment_instance_type_exception
      | `InvalidInstanceStatusException of invalid_instance_status_exception
      | `InvalidInstanceTypeException of invalid_instance_type_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidTargetFilterNameException of invalid_target_filter_name_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_deployment_instances_input ->
    ( list_deployment_instances_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DeploymentDoesNotExistException of deployment_does_not_exist_exception
      | `DeploymentIdRequiredException of deployment_id_required_exception
      | `DeploymentNotStartedException of deployment_not_started_exception
      | `InvalidComputePlatformException of invalid_compute_platform_exception
      | `InvalidDeploymentIdException of invalid_deployment_id_exception
      | `InvalidDeploymentInstanceTypeException of invalid_deployment_instance_type_exception
      | `InvalidInstanceStatusException of invalid_instance_status_exception
      | `InvalidInstanceTypeException of invalid_instance_type_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidTargetFilterNameException of invalid_target_filter_name_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "The newer {!module-BatchGetDeploymentTargets} should be used instead because it works with all \
   compute types. {!module-ListDeploymentInstances} throws an exception if it is used with a \
   compute platform other than EC2/On-premises or Lambda. \n\n\
  \   Lists the instance for a deployment associated with the user or Amazon Web Services account."]

module ListDeploymentTargets : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DeploymentDoesNotExistException of deployment_does_not_exist_exception
    | `DeploymentIdRequiredException of deployment_id_required_exception
    | `DeploymentNotStartedException of deployment_not_started_exception
    | `InvalidDeploymentIdException of invalid_deployment_id_exception
    | `InvalidDeploymentInstanceTypeException of invalid_deployment_instance_type_exception
    | `InvalidInstanceStatusException of invalid_instance_status_exception
    | `InvalidInstanceTypeException of invalid_instance_type_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidTargetFilterNameException of invalid_target_filter_name_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_deployment_targets_input ->
    ( list_deployment_targets_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DeploymentDoesNotExistException of deployment_does_not_exist_exception
      | `DeploymentIdRequiredException of deployment_id_required_exception
      | `DeploymentNotStartedException of deployment_not_started_exception
      | `InvalidDeploymentIdException of invalid_deployment_id_exception
      | `InvalidDeploymentInstanceTypeException of invalid_deployment_instance_type_exception
      | `InvalidInstanceStatusException of invalid_instance_status_exception
      | `InvalidInstanceTypeException of invalid_instance_type_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidTargetFilterNameException of invalid_target_filter_name_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_deployment_targets_input ->
    ( list_deployment_targets_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DeploymentDoesNotExistException of deployment_does_not_exist_exception
      | `DeploymentIdRequiredException of deployment_id_required_exception
      | `DeploymentNotStartedException of deployment_not_started_exception
      | `InvalidDeploymentIdException of invalid_deployment_id_exception
      | `InvalidDeploymentInstanceTypeException of invalid_deployment_instance_type_exception
      | `InvalidInstanceStatusException of invalid_instance_status_exception
      | `InvalidInstanceTypeException of invalid_instance_type_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidTargetFilterNameException of invalid_target_filter_name_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Returns an array of target IDs that are associated a deployment."]

module ListDeployments : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ApplicationDoesNotExistException of application_does_not_exist_exception
    | `ApplicationNameRequiredException of application_name_required_exception
    | `DeploymentGroupDoesNotExistException of deployment_group_does_not_exist_exception
    | `DeploymentGroupNameRequiredException of deployment_group_name_required_exception
    | `InvalidApplicationNameException of invalid_application_name_exception
    | `InvalidDeploymentGroupNameException of invalid_deployment_group_name_exception
    | `InvalidDeploymentStatusException of invalid_deployment_status_exception
    | `InvalidExternalIdException of invalid_external_id_exception
    | `InvalidInputException of invalid_input_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidTimeRangeException of invalid_time_range_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_deployments_input ->
    ( list_deployments_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ApplicationDoesNotExistException of application_does_not_exist_exception
      | `ApplicationNameRequiredException of application_name_required_exception
      | `DeploymentGroupDoesNotExistException of deployment_group_does_not_exist_exception
      | `DeploymentGroupNameRequiredException of deployment_group_name_required_exception
      | `InvalidApplicationNameException of invalid_application_name_exception
      | `InvalidDeploymentGroupNameException of invalid_deployment_group_name_exception
      | `InvalidDeploymentStatusException of invalid_deployment_status_exception
      | `InvalidExternalIdException of invalid_external_id_exception
      | `InvalidInputException of invalid_input_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidTimeRangeException of invalid_time_range_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_deployments_input ->
    ( list_deployments_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ApplicationDoesNotExistException of application_does_not_exist_exception
      | `ApplicationNameRequiredException of application_name_required_exception
      | `DeploymentGroupDoesNotExistException of deployment_group_does_not_exist_exception
      | `DeploymentGroupNameRequiredException of deployment_group_name_required_exception
      | `InvalidApplicationNameException of invalid_application_name_exception
      | `InvalidDeploymentGroupNameException of invalid_deployment_group_name_exception
      | `InvalidDeploymentStatusException of invalid_deployment_status_exception
      | `InvalidExternalIdException of invalid_external_id_exception
      | `InvalidInputException of invalid_input_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidTimeRangeException of invalid_time_range_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Lists the deployments in a deployment group for an application registered with the user or \
   Amazon Web Services account."]

module ListGitHubAccountTokenNames : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidNextTokenException of invalid_next_token_exception
    | `OperationNotSupportedException of operation_not_supported_exception
    | `ResourceValidationException of resource_validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_git_hub_account_token_names_input ->
    ( list_git_hub_account_token_names_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidNextTokenException of invalid_next_token_exception
      | `OperationNotSupportedException of operation_not_supported_exception
      | `ResourceValidationException of resource_validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_git_hub_account_token_names_input ->
    ( list_git_hub_account_token_names_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidNextTokenException of invalid_next_token_exception
      | `OperationNotSupportedException of operation_not_supported_exception
      | `ResourceValidationException of resource_validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Lists the names of stored connections to GitHub accounts."]

module ListOnPremisesInstances : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidNextTokenException of invalid_next_token_exception
    | `InvalidRegistrationStatusException of invalid_registration_status_exception
    | `InvalidTagFilterException of invalid_tag_filter_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_on_premises_instances_input ->
    ( list_on_premises_instances_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidRegistrationStatusException of invalid_registration_status_exception
      | `InvalidTagFilterException of invalid_tag_filter_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_on_premises_instances_input ->
    ( list_on_premises_instances_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidNextTokenException of invalid_next_token_exception
      | `InvalidRegistrationStatusException of invalid_registration_status_exception
      | `InvalidTagFilterException of invalid_tag_filter_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Gets a list of names for one or more on-premises instances.\n\n\
  \ Unless otherwise specified, both registered and deregistered on-premises instance names are \
   listed. To list only registered or deregistered on-premises instance names, use the \
   registration status parameter."]

module ListTagsForResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ArnNotSupportedException of arn_not_supported_exception
    | `InvalidArnException of invalid_arn_exception
    | `ResourceArnRequiredException of resource_arn_required_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_tags_for_resource_input ->
    ( list_tags_for_resource_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ArnNotSupportedException of arn_not_supported_exception
      | `InvalidArnException of invalid_arn_exception
      | `ResourceArnRequiredException of resource_arn_required_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_tags_for_resource_input ->
    ( list_tags_for_resource_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ArnNotSupportedException of arn_not_supported_exception
      | `InvalidArnException of invalid_arn_exception
      | `ResourceArnRequiredException of resource_arn_required_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a list of tags for the resource identified by a specified Amazon Resource Name (ARN). \
   Tags are used to organize and categorize your CodeDeploy resources."]

module PutLifecycleEventHookExecutionStatus : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DeploymentDoesNotExistException of deployment_does_not_exist_exception
    | `DeploymentIdRequiredException of deployment_id_required_exception
    | `InvalidDeploymentIdException of invalid_deployment_id_exception
    | `InvalidLifecycleEventHookExecutionIdException of
      invalid_lifecycle_event_hook_execution_id_exception
    | `InvalidLifecycleEventHookExecutionStatusException of
      invalid_lifecycle_event_hook_execution_status_exception
    | `LifecycleEventAlreadyCompletedException of lifecycle_event_already_completed_exception
    | `UnsupportedActionForDeploymentTypeException of
      unsupported_action_for_deployment_type_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    put_lifecycle_event_hook_execution_status_input ->
    ( put_lifecycle_event_hook_execution_status_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DeploymentDoesNotExistException of deployment_does_not_exist_exception
      | `DeploymentIdRequiredException of deployment_id_required_exception
      | `InvalidDeploymentIdException of invalid_deployment_id_exception
      | `InvalidLifecycleEventHookExecutionIdException of
        invalid_lifecycle_event_hook_execution_id_exception
      | `InvalidLifecycleEventHookExecutionStatusException of
        invalid_lifecycle_event_hook_execution_status_exception
      | `LifecycleEventAlreadyCompletedException of lifecycle_event_already_completed_exception
      | `UnsupportedActionForDeploymentTypeException of
        unsupported_action_for_deployment_type_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    put_lifecycle_event_hook_execution_status_input ->
    ( put_lifecycle_event_hook_execution_status_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DeploymentDoesNotExistException of deployment_does_not_exist_exception
      | `DeploymentIdRequiredException of deployment_id_required_exception
      | `InvalidDeploymentIdException of invalid_deployment_id_exception
      | `InvalidLifecycleEventHookExecutionIdException of
        invalid_lifecycle_event_hook_execution_id_exception
      | `InvalidLifecycleEventHookExecutionStatusException of
        invalid_lifecycle_event_hook_execution_status_exception
      | `LifecycleEventAlreadyCompletedException of lifecycle_event_already_completed_exception
      | `UnsupportedActionForDeploymentTypeException of
        unsupported_action_for_deployment_type_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Sets the result of a Lambda validation function. The function validates lifecycle hooks during \
   a deployment that uses the Lambda or Amazon ECS compute platform. For Lambda deployments, the \
   available lifecycle hooks are [BeforeAllowTraffic] and [AfterAllowTraffic]. For Amazon ECS \
   deployments, the available lifecycle hooks are [BeforeInstall], [AfterInstall], \
   [AfterAllowTestTraffic], [BeforeAllowTraffic], and [AfterAllowTraffic]. Lambda validation \
   functions return [Succeeded] or [Failed]. For more information, see {{: \
   https://docs.aws.amazon.com/codedeploy/latest/userguide/reference-appspec-file-structure-hooks.html#appspec-hooks-lambda \
   }AppSpec 'hooks' Section for an Lambda Deployment } and {{: \
   https://docs.aws.amazon.com/codedeploy/latest/userguide/reference-appspec-file-structure-hooks.html#appspec-hooks-ecs \
   }AppSpec 'hooks' Section for an Amazon ECS Deployment}."]

module RegisterApplicationRevision : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ApplicationDoesNotExistException of application_does_not_exist_exception
    | `ApplicationNameRequiredException of application_name_required_exception
    | `DescriptionTooLongException of description_too_long_exception
    | `InvalidApplicationNameException of invalid_application_name_exception
    | `InvalidRevisionException of invalid_revision_exception
    | `RevisionRequiredException of revision_required_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    register_application_revision_input ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ApplicationDoesNotExistException of application_does_not_exist_exception
      | `ApplicationNameRequiredException of application_name_required_exception
      | `DescriptionTooLongException of description_too_long_exception
      | `InvalidApplicationNameException of invalid_application_name_exception
      | `InvalidRevisionException of invalid_revision_exception
      | `RevisionRequiredException of revision_required_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    register_application_revision_input ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ApplicationDoesNotExistException of application_does_not_exist_exception
      | `ApplicationNameRequiredException of application_name_required_exception
      | `DescriptionTooLongException of description_too_long_exception
      | `InvalidApplicationNameException of invalid_application_name_exception
      | `InvalidRevisionException of invalid_revision_exception
      | `RevisionRequiredException of revision_required_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Registers with CodeDeploy a revision for the specified application."]

module RegisterOnPremisesInstance : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `IamArnRequiredException of iam_arn_required_exception
    | `IamSessionArnAlreadyRegisteredException of iam_session_arn_already_registered_exception
    | `IamUserArnAlreadyRegisteredException of iam_user_arn_already_registered_exception
    | `IamUserArnRequiredException of iam_user_arn_required_exception
    | `InstanceNameAlreadyRegisteredException of instance_name_already_registered_exception
    | `InstanceNameRequiredException of instance_name_required_exception
    | `InvalidIamSessionArnException of invalid_iam_session_arn_exception
    | `InvalidIamUserArnException of invalid_iam_user_arn_exception
    | `InvalidInstanceNameException of invalid_instance_name_exception
    | `MultipleIamArnsProvidedException of multiple_iam_arns_provided_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    register_on_premises_instance_input ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `IamArnRequiredException of iam_arn_required_exception
      | `IamSessionArnAlreadyRegisteredException of iam_session_arn_already_registered_exception
      | `IamUserArnAlreadyRegisteredException of iam_user_arn_already_registered_exception
      | `IamUserArnRequiredException of iam_user_arn_required_exception
      | `InstanceNameAlreadyRegisteredException of instance_name_already_registered_exception
      | `InstanceNameRequiredException of instance_name_required_exception
      | `InvalidIamSessionArnException of invalid_iam_session_arn_exception
      | `InvalidIamUserArnException of invalid_iam_user_arn_exception
      | `InvalidInstanceNameException of invalid_instance_name_exception
      | `MultipleIamArnsProvidedException of multiple_iam_arns_provided_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    register_on_premises_instance_input ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `IamArnRequiredException of iam_arn_required_exception
      | `IamSessionArnAlreadyRegisteredException of iam_session_arn_already_registered_exception
      | `IamUserArnAlreadyRegisteredException of iam_user_arn_already_registered_exception
      | `IamUserArnRequiredException of iam_user_arn_required_exception
      | `InstanceNameAlreadyRegisteredException of instance_name_already_registered_exception
      | `InstanceNameRequiredException of instance_name_required_exception
      | `InvalidIamSessionArnException of invalid_iam_session_arn_exception
      | `InvalidIamUserArnException of invalid_iam_user_arn_exception
      | `InvalidInstanceNameException of invalid_instance_name_exception
      | `MultipleIamArnsProvidedException of multiple_iam_arns_provided_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Registers an on-premises instance.\n\n\
  \  Only one IAM ARN (an IAM session ARN or IAM user ARN) is supported in the request. You cannot \
   use both."]

module RemoveTagsFromOnPremisesInstances : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InstanceLimitExceededException of instance_limit_exceeded_exception
    | `InstanceNameRequiredException of instance_name_required_exception
    | `InstanceNotRegisteredException of instance_not_registered_exception
    | `InvalidInstanceNameException of invalid_instance_name_exception
    | `InvalidTagException of invalid_tag_exception
    | `TagLimitExceededException of tag_limit_exceeded_exception
    | `TagRequiredException of tag_required_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    remove_tags_from_on_premises_instances_input ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InstanceLimitExceededException of instance_limit_exceeded_exception
      | `InstanceNameRequiredException of instance_name_required_exception
      | `InstanceNotRegisteredException of instance_not_registered_exception
      | `InvalidInstanceNameException of invalid_instance_name_exception
      | `InvalidTagException of invalid_tag_exception
      | `TagLimitExceededException of tag_limit_exceeded_exception
      | `TagRequiredException of tag_required_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    remove_tags_from_on_premises_instances_input ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InstanceLimitExceededException of instance_limit_exceeded_exception
      | `InstanceNameRequiredException of instance_name_required_exception
      | `InstanceNotRegisteredException of instance_not_registered_exception
      | `InvalidInstanceNameException of invalid_instance_name_exception
      | `InvalidTagException of invalid_tag_exception
      | `TagLimitExceededException of tag_limit_exceeded_exception
      | `TagRequiredException of tag_required_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Removes one or more tags from one or more on-premises instances."]

module SkipWaitTimeForInstanceTermination : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DeploymentAlreadyCompletedException of deployment_already_completed_exception
    | `DeploymentDoesNotExistException of deployment_does_not_exist_exception
    | `DeploymentIdRequiredException of deployment_id_required_exception
    | `DeploymentNotStartedException of deployment_not_started_exception
    | `InvalidDeploymentIdException of invalid_deployment_id_exception
    | `UnsupportedActionForDeploymentTypeException of
      unsupported_action_for_deployment_type_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    skip_wait_time_for_instance_termination_input ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DeploymentAlreadyCompletedException of deployment_already_completed_exception
      | `DeploymentDoesNotExistException of deployment_does_not_exist_exception
      | `DeploymentIdRequiredException of deployment_id_required_exception
      | `DeploymentNotStartedException of deployment_not_started_exception
      | `InvalidDeploymentIdException of invalid_deployment_id_exception
      | `UnsupportedActionForDeploymentTypeException of
        unsupported_action_for_deployment_type_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    skip_wait_time_for_instance_termination_input ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DeploymentAlreadyCompletedException of deployment_already_completed_exception
      | `DeploymentDoesNotExistException of deployment_does_not_exist_exception
      | `DeploymentIdRequiredException of deployment_id_required_exception
      | `DeploymentNotStartedException of deployment_not_started_exception
      | `InvalidDeploymentIdException of invalid_deployment_id_exception
      | `UnsupportedActionForDeploymentTypeException of
        unsupported_action_for_deployment_type_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "In a blue/green deployment, overrides any specified wait time and starts terminating instances \
   immediately after the traffic routing is complete."]

module StopDeployment : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DeploymentAlreadyCompletedException of deployment_already_completed_exception
    | `DeploymentDoesNotExistException of deployment_does_not_exist_exception
    | `DeploymentGroupDoesNotExistException of deployment_group_does_not_exist_exception
    | `DeploymentIdRequiredException of deployment_id_required_exception
    | `InvalidDeploymentIdException of invalid_deployment_id_exception
    | `UnsupportedActionForDeploymentTypeException of
      unsupported_action_for_deployment_type_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    stop_deployment_input ->
    ( stop_deployment_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DeploymentAlreadyCompletedException of deployment_already_completed_exception
      | `DeploymentDoesNotExistException of deployment_does_not_exist_exception
      | `DeploymentGroupDoesNotExistException of deployment_group_does_not_exist_exception
      | `DeploymentIdRequiredException of deployment_id_required_exception
      | `InvalidDeploymentIdException of invalid_deployment_id_exception
      | `UnsupportedActionForDeploymentTypeException of
        unsupported_action_for_deployment_type_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    stop_deployment_input ->
    ( stop_deployment_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DeploymentAlreadyCompletedException of deployment_already_completed_exception
      | `DeploymentDoesNotExistException of deployment_does_not_exist_exception
      | `DeploymentGroupDoesNotExistException of deployment_group_does_not_exist_exception
      | `DeploymentIdRequiredException of deployment_id_required_exception
      | `InvalidDeploymentIdException of invalid_deployment_id_exception
      | `UnsupportedActionForDeploymentTypeException of
        unsupported_action_for_deployment_type_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Attempts to stop an ongoing deployment."]

module TagResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ApplicationDoesNotExistException of application_does_not_exist_exception
    | `ArnNotSupportedException of arn_not_supported_exception
    | `DeploymentConfigDoesNotExistException of deployment_config_does_not_exist_exception
    | `DeploymentGroupDoesNotExistException of deployment_group_does_not_exist_exception
    | `InvalidArnException of invalid_arn_exception
    | `InvalidTagsToAddException of invalid_tags_to_add_exception
    | `ResourceArnRequiredException of resource_arn_required_exception
    | `TagRequiredException of tag_required_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    tag_resource_input ->
    ( tag_resource_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ApplicationDoesNotExistException of application_does_not_exist_exception
      | `ArnNotSupportedException of arn_not_supported_exception
      | `DeploymentConfigDoesNotExistException of deployment_config_does_not_exist_exception
      | `DeploymentGroupDoesNotExistException of deployment_group_does_not_exist_exception
      | `InvalidArnException of invalid_arn_exception
      | `InvalidTagsToAddException of invalid_tags_to_add_exception
      | `ResourceArnRequiredException of resource_arn_required_exception
      | `TagRequiredException of tag_required_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    tag_resource_input ->
    ( tag_resource_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ApplicationDoesNotExistException of application_does_not_exist_exception
      | `ArnNotSupportedException of arn_not_supported_exception
      | `DeploymentConfigDoesNotExistException of deployment_config_does_not_exist_exception
      | `DeploymentGroupDoesNotExistException of deployment_group_does_not_exist_exception
      | `InvalidArnException of invalid_arn_exception
      | `InvalidTagsToAddException of invalid_tags_to_add_exception
      | `ResourceArnRequiredException of resource_arn_required_exception
      | `TagRequiredException of tag_required_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Associates the list of tags in the input {!Types.type-tag_resource_input.tags} parameter with \
   the resource identified by the {!Types.type-tag_resource_input.resource_arn} input parameter."]

module UntagResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ApplicationDoesNotExistException of application_does_not_exist_exception
    | `ArnNotSupportedException of arn_not_supported_exception
    | `DeploymentConfigDoesNotExistException of deployment_config_does_not_exist_exception
    | `DeploymentGroupDoesNotExistException of deployment_group_does_not_exist_exception
    | `InvalidArnException of invalid_arn_exception
    | `InvalidTagsToAddException of invalid_tags_to_add_exception
    | `ResourceArnRequiredException of resource_arn_required_exception
    | `TagRequiredException of tag_required_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    untag_resource_input ->
    ( untag_resource_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ApplicationDoesNotExistException of application_does_not_exist_exception
      | `ArnNotSupportedException of arn_not_supported_exception
      | `DeploymentConfigDoesNotExistException of deployment_config_does_not_exist_exception
      | `DeploymentGroupDoesNotExistException of deployment_group_does_not_exist_exception
      | `InvalidArnException of invalid_arn_exception
      | `InvalidTagsToAddException of invalid_tags_to_add_exception
      | `ResourceArnRequiredException of resource_arn_required_exception
      | `TagRequiredException of tag_required_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    untag_resource_input ->
    ( untag_resource_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ApplicationDoesNotExistException of application_does_not_exist_exception
      | `ArnNotSupportedException of arn_not_supported_exception
      | `DeploymentConfigDoesNotExistException of deployment_config_does_not_exist_exception
      | `DeploymentGroupDoesNotExistException of deployment_group_does_not_exist_exception
      | `InvalidArnException of invalid_arn_exception
      | `InvalidTagsToAddException of invalid_tags_to_add_exception
      | `ResourceArnRequiredException of resource_arn_required_exception
      | `TagRequiredException of tag_required_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Disassociates a resource from a list of tags. The resource is identified by the \
   {!Types.type-untag_resource_input.resource_arn} input parameter. The tags are identified by the \
   list of keys in the {!Types.type-untag_resource_input.tag_keys} input parameter."]

module UpdateApplication : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ApplicationAlreadyExistsException of application_already_exists_exception
    | `ApplicationDoesNotExistException of application_does_not_exist_exception
    | `ApplicationNameRequiredException of application_name_required_exception
    | `InvalidApplicationNameException of invalid_application_name_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_application_input ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ApplicationAlreadyExistsException of application_already_exists_exception
      | `ApplicationDoesNotExistException of application_does_not_exist_exception
      | `ApplicationNameRequiredException of application_name_required_exception
      | `InvalidApplicationNameException of invalid_application_name_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_application_input ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ApplicationAlreadyExistsException of application_already_exists_exception
      | `ApplicationDoesNotExistException of application_does_not_exist_exception
      | `ApplicationNameRequiredException of application_name_required_exception
      | `InvalidApplicationNameException of invalid_application_name_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Changes the name of an application."]

(** {1:serialization Serialization and Deserialization} *)
module UpdateDeploymentGroup : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AlarmsLimitExceededException of alarms_limit_exceeded_exception
    | `ApplicationDoesNotExistException of application_does_not_exist_exception
    | `ApplicationNameRequiredException of application_name_required_exception
    | `DeploymentConfigDoesNotExistException of deployment_config_does_not_exist_exception
    | `DeploymentGroupAlreadyExistsException of deployment_group_already_exists_exception
    | `DeploymentGroupDoesNotExistException of deployment_group_does_not_exist_exception
    | `DeploymentGroupNameRequiredException of deployment_group_name_required_exception
    | `ECSServiceMappingLimitExceededException of ecs_service_mapping_limit_exceeded_exception
    | `InvalidAlarmConfigException of invalid_alarm_config_exception
    | `InvalidApplicationNameException of invalid_application_name_exception
    | `InvalidAutoRollbackConfigException of invalid_auto_rollback_config_exception
    | `InvalidAutoScalingGroupException of invalid_auto_scaling_group_exception
    | `InvalidBlueGreenDeploymentConfigurationException of
      invalid_blue_green_deployment_configuration_exception
    | `InvalidDeploymentConfigNameException of invalid_deployment_config_name_exception
    | `InvalidDeploymentGroupNameException of invalid_deployment_group_name_exception
    | `InvalidDeploymentStyleException of invalid_deployment_style_exception
    | `InvalidEC2TagCombinationException of invalid_ec2_tag_combination_exception
    | `InvalidEC2TagException of invalid_ec2_tag_exception
    | `InvalidECSServiceException of invalid_ecs_service_exception
    | `InvalidInputException of invalid_input_exception
    | `InvalidLoadBalancerInfoException of invalid_load_balancer_info_exception
    | `InvalidOnPremisesTagCombinationException of invalid_on_premises_tag_combination_exception
    | `InvalidRoleException of invalid_role_exception
    | `InvalidTagException of invalid_tag_exception
    | `InvalidTargetGroupPairException of invalid_target_group_pair_exception
    | `InvalidTrafficRoutingConfigurationException of
      invalid_traffic_routing_configuration_exception
    | `InvalidTriggerConfigException of invalid_trigger_config_exception
    | `LifecycleHookLimitExceededException of lifecycle_hook_limit_exceeded_exception
    | `TagSetListLimitExceededException of tag_set_list_limit_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `TriggerTargetsLimitExceededException of trigger_targets_limit_exceeded_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_deployment_group_input ->
    ( update_deployment_group_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AlarmsLimitExceededException of alarms_limit_exceeded_exception
      | `ApplicationDoesNotExistException of application_does_not_exist_exception
      | `ApplicationNameRequiredException of application_name_required_exception
      | `DeploymentConfigDoesNotExistException of deployment_config_does_not_exist_exception
      | `DeploymentGroupAlreadyExistsException of deployment_group_already_exists_exception
      | `DeploymentGroupDoesNotExistException of deployment_group_does_not_exist_exception
      | `DeploymentGroupNameRequiredException of deployment_group_name_required_exception
      | `ECSServiceMappingLimitExceededException of ecs_service_mapping_limit_exceeded_exception
      | `InvalidAlarmConfigException of invalid_alarm_config_exception
      | `InvalidApplicationNameException of invalid_application_name_exception
      | `InvalidAutoRollbackConfigException of invalid_auto_rollback_config_exception
      | `InvalidAutoScalingGroupException of invalid_auto_scaling_group_exception
      | `InvalidBlueGreenDeploymentConfigurationException of
        invalid_blue_green_deployment_configuration_exception
      | `InvalidDeploymentConfigNameException of invalid_deployment_config_name_exception
      | `InvalidDeploymentGroupNameException of invalid_deployment_group_name_exception
      | `InvalidDeploymentStyleException of invalid_deployment_style_exception
      | `InvalidEC2TagCombinationException of invalid_ec2_tag_combination_exception
      | `InvalidEC2TagException of invalid_ec2_tag_exception
      | `InvalidECSServiceException of invalid_ecs_service_exception
      | `InvalidInputException of invalid_input_exception
      | `InvalidLoadBalancerInfoException of invalid_load_balancer_info_exception
      | `InvalidOnPremisesTagCombinationException of invalid_on_premises_tag_combination_exception
      | `InvalidRoleException of invalid_role_exception
      | `InvalidTagException of invalid_tag_exception
      | `InvalidTargetGroupPairException of invalid_target_group_pair_exception
      | `InvalidTrafficRoutingConfigurationException of
        invalid_traffic_routing_configuration_exception
      | `InvalidTriggerConfigException of invalid_trigger_config_exception
      | `LifecycleHookLimitExceededException of lifecycle_hook_limit_exceeded_exception
      | `TagSetListLimitExceededException of tag_set_list_limit_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `TriggerTargetsLimitExceededException of trigger_targets_limit_exceeded_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_deployment_group_input ->
    ( update_deployment_group_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AlarmsLimitExceededException of alarms_limit_exceeded_exception
      | `ApplicationDoesNotExistException of application_does_not_exist_exception
      | `ApplicationNameRequiredException of application_name_required_exception
      | `DeploymentConfigDoesNotExistException of deployment_config_does_not_exist_exception
      | `DeploymentGroupAlreadyExistsException of deployment_group_already_exists_exception
      | `DeploymentGroupDoesNotExistException of deployment_group_does_not_exist_exception
      | `DeploymentGroupNameRequiredException of deployment_group_name_required_exception
      | `ECSServiceMappingLimitExceededException of ecs_service_mapping_limit_exceeded_exception
      | `InvalidAlarmConfigException of invalid_alarm_config_exception
      | `InvalidApplicationNameException of invalid_application_name_exception
      | `InvalidAutoRollbackConfigException of invalid_auto_rollback_config_exception
      | `InvalidAutoScalingGroupException of invalid_auto_scaling_group_exception
      | `InvalidBlueGreenDeploymentConfigurationException of
        invalid_blue_green_deployment_configuration_exception
      | `InvalidDeploymentConfigNameException of invalid_deployment_config_name_exception
      | `InvalidDeploymentGroupNameException of invalid_deployment_group_name_exception
      | `InvalidDeploymentStyleException of invalid_deployment_style_exception
      | `InvalidEC2TagCombinationException of invalid_ec2_tag_combination_exception
      | `InvalidEC2TagException of invalid_ec2_tag_exception
      | `InvalidECSServiceException of invalid_ecs_service_exception
      | `InvalidInputException of invalid_input_exception
      | `InvalidLoadBalancerInfoException of invalid_load_balancer_info_exception
      | `InvalidOnPremisesTagCombinationException of invalid_on_premises_tag_combination_exception
      | `InvalidRoleException of invalid_role_exception
      | `InvalidTagException of invalid_tag_exception
      | `InvalidTargetGroupPairException of invalid_target_group_pair_exception
      | `InvalidTrafficRoutingConfigurationException of
        invalid_traffic_routing_configuration_exception
      | `InvalidTriggerConfigException of invalid_trigger_config_exception
      | `LifecycleHookLimitExceededException of lifecycle_hook_limit_exceeded_exception
      | `TagSetListLimitExceededException of tag_set_list_limit_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `TriggerTargetsLimitExceededException of trigger_targets_limit_exceeded_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Changes information about a deployment group."]

module Json_serializers = Json_serializers
module Json_deserializers = Json_deserializers
