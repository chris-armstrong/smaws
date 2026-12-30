type nonrec workflow_target_action =
  | POST_RECOVERY [@ocaml.doc ""]
  | DEACTIVATE [@ocaml.doc ""]
  | ACTIVATE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec step_name = string [@@ocaml.doc ""]

type nonrec iam_role_arn = string [@@ocaml.doc ""]

type nonrec lambda_arn = string [@@ocaml.doc ""]

type nonrec lambdas = {
  arn : lambda_arn option; [@ocaml.doc "The Amazon Resource Name (ARN) of the Lambda function."]
  external_id : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The external ID (secret key) for the configuration."]
  cross_account_role : iam_role_arn option;
      [@ocaml.doc "The cross account role for the configuration."]
}
[@@ocaml.doc "Configuration for Amazon Web Services Lambda functions used in a Region switch plan."]

type nonrec lambda_list = lambdas list [@@ocaml.doc ""]

type nonrec region_to_run_in =
  | INACTIVE_REGION [@ocaml.doc ""]
  | ACTIVE_REGION [@ocaml.doc ""]
  | DEACTIVATING_REGION [@ocaml.doc ""]
  | ACTIVATING_REGION [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec lambda_ungraceful_behavior = SKIP [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec lambda_ungraceful = {
  behavior : lambda_ungraceful_behavior option;
      [@ocaml.doc "The ungraceful behavior for a Lambda function, which must be set to [skip]."]
}
[@@ocaml.doc "Configuration for handling failures when invoking Lambda functions."]

type nonrec custom_action_lambda_configuration = {
  ungraceful : lambda_ungraceful option; [@ocaml.doc "The settings for ungraceful execution."]
  region_to_run : region_to_run_in;
      [@ocaml.doc
        "The Amazon Web Services Region for the function to run in. For recovery workflows use \
         [activatingRegion] or [deactivatingRegion]. For post-recovery workflows, use \
         [activeRegion] (the Region with customer traffic) or [inactiveRegion] (the Region with no \
         customer traffic)."]
  retry_interval_minutes : Smaws_Lib.Smithy_api.Types.float_;
      [@ocaml.doc "The retry interval specified."]
  lambdas : lambda_list;
      [@ocaml.doc "The Amazon Web Services Lambda functions for the execution block."]
  timeout_minutes : Smaws_Lib.Smithy_api.Types.integer option;
      [@ocaml.doc "The timeout value specified for the configuration."]
}
[@@ocaml.doc
  "Configuration for Amazon Web Services Lambda functions that perform custom actions during a \
   Region switch."]

type nonrec asg_arn = string [@@ocaml.doc ""]

type nonrec asg = {
  arn : asg_arn option; [@ocaml.doc "The Amazon Resource Name (ARN) of the EC2 Auto Scaling group."]
  external_id : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The external ID (secret key) for the configuration."]
  cross_account_role : iam_role_arn option;
      [@ocaml.doc "The cross account role for the configuration."]
}
[@@ocaml.doc "Configuration for an Amazon EC2 Auto Scaling group used in a Region switch plan."]

type nonrec asg_list = asg list [@@ocaml.doc ""]

type nonrec ec2_ungraceful = {
  minimum_success_percentage : Smaws_Lib.Smithy_api.Types.integer;
      [@ocaml.doc "The minimum success percentage that you specify for EC2 Auto Scaling groups."]
}
[@@ocaml.doc "Configuration for handling failures when performing operations on EC2 resources."]

type nonrec ec2_asg_capacity_monitoring_approach =
  | AUTOSCALING_MAX_IN_LAST_24_HOURS [@ocaml.doc ""]
  | SAMPLED_MAX_IN_LAST_24_HOURS [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec ec2_asg_capacity_increase_configuration = {
  capacity_monitoring_approach : ec2_asg_capacity_monitoring_approach option;
      [@ocaml.doc
        "The monitoring approach that you specify EC2 Auto Scaling groups for the configuration."]
  target_percent : Smaws_Lib.Smithy_api.Types.integer option;
      [@ocaml.doc
        "The target percentage that you specify for EC2 Auto Scaling groups. The default is 100."]
  ungraceful : ec2_ungraceful option; [@ocaml.doc "The settings for ungraceful execution."]
  asgs : asg_list; [@ocaml.doc "The EC2 Auto Scaling groups for the configuration."]
  timeout_minutes : Smaws_Lib.Smithy_api.Types.integer option;
      [@ocaml.doc "The timeout value specified for the configuration."]
}
[@@ocaml.doc
  "Configuration for increasing the capacity of Amazon EC2 Auto Scaling groups during a Region \
   switch."]

type nonrec role_arn = string [@@ocaml.doc ""]

type nonrec execution_approval_configuration = {
  approval_role : role_arn; [@ocaml.doc "The IAM approval role for the configuration."]
  timeout_minutes : Smaws_Lib.Smithy_api.Types.integer option;
      [@ocaml.doc "The timeout value specified for the configuration."]
}
[@@ocaml.doc
  "Configuration for approval steps in a Region switch plan execution. Approval steps require \
   manual intervention before the execution can proceed."]

type nonrec routing_control_arn = string [@@ocaml.doc ""]

type nonrec routing_control_state_change = OFF [@ocaml.doc ""] | ON [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec arc_routing_control_state = {
  state : routing_control_state_change;
      [@ocaml.doc "The state of an ARC routing control, On or Off."]
  routing_control_arn : routing_control_arn;
      [@ocaml.doc "The Amazon Resource Name (ARN) of a routing control."]
}
[@@ocaml.doc "Represents the state of an ARC routing control."]

type nonrec arc_routing_control_states = arc_routing_control_state list [@@ocaml.doc ""]

type nonrec region_and_routing_controls =
  (Smaws_Lib.Smithy_api.Types.string_ * arc_routing_control_states) list
[@@ocaml.doc ""]

type nonrec arc_routing_control_configuration = {
  region_and_routing_controls : region_and_routing_controls;
      [@ocaml.doc "The Region and ARC routing controls for the configuration."]
  external_id : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The external ID (secret key) for the configuration."]
  cross_account_role : iam_role_arn option;
      [@ocaml.doc "The cross account role for the configuration."]
  timeout_minutes : Smaws_Lib.Smithy_api.Types.integer option;
      [@ocaml.doc "The timeout value specified for the configuration."]
}
[@@ocaml.doc
  "Configuration for ARC routing controls used in a Region switch plan. Routing controls are \
   simple on/off switches that you can use to shift traffic away from an impaired Region."]

type nonrec global_aurora_default_behavior =
  | FAILOVER [@ocaml.doc ""]
  | SWITCHOVER_ONLY [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec global_aurora_ungraceful_behavior = FAILOVER [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec global_aurora_ungraceful = {
  ungraceful : global_aurora_ungraceful_behavior option;
      [@ocaml.doc "The settings for ungraceful execution."]
}
[@@ocaml.doc
  "Configuration for handling failures when performing operations on Aurora global databases."]

type nonrec global_cluster_identifier = string [@@ocaml.doc ""]

type nonrec aurora_cluster_arn = string [@@ocaml.doc ""]

type nonrec aurora_cluster_arns = aurora_cluster_arn list [@@ocaml.doc ""]

type nonrec global_aurora_configuration = {
  database_cluster_arns : aurora_cluster_arns;
      [@ocaml.doc "The database cluster Amazon Resource Names (ARNs) for a global database."]
  global_cluster_identifier : global_cluster_identifier;
      [@ocaml.doc "The global cluster identifier for a global database."]
  ungraceful : global_aurora_ungraceful option;
      [@ocaml.doc "The settings for ungraceful execution."]
  behavior : global_aurora_default_behavior;
      [@ocaml.doc
        "The behavior for a global database, that is, only allow switchover or also allow failover."]
  external_id : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The external ID (secret key) for the configuration."]
  cross_account_role : iam_role_arn option;
      [@ocaml.doc "The cross account role for the configuration."]
  timeout_minutes : Smaws_Lib.Smithy_api.Types.integer option;
      [@ocaml.doc "The timeout value specified for the configuration."]
}
[@@ocaml.doc "Configuration for Amazon Aurora global databases used in a Region switch plan."]

type nonrec plan_arn = string [@@ocaml.doc ""]

type nonrec region_switch_plan_configuration = {
  arn : plan_arn; [@ocaml.doc "The Amazon Resource Name (ARN) of the plan configuration."]
  external_id : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The external ID (secret key) for the configuration."]
  cross_account_role : iam_role_arn option;
      [@ocaml.doc "The cross account role for the configuration."]
}
[@@ocaml.doc
  "Configuration for nested Region switch plans. This allows one Region switch plan to trigger \
   another plan as part of its execution."]

type nonrec ecs_cluster_arn = string [@@ocaml.doc ""]

type nonrec ecs_service_arn = string [@@ocaml.doc ""]

type nonrec service = {
  service_arn : ecs_service_arn option; [@ocaml.doc "The Amazon Resource Name (ARN) for a service."]
  cluster_arn : ecs_cluster_arn option;
      [@ocaml.doc "The cluster Amazon Resource Name (ARN) for a service."]
  external_id : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The external ID (secret key) for the service."]
  cross_account_role : iam_role_arn option; [@ocaml.doc "The cross account role for a service."]
}
[@@ocaml.doc "The service for a cross account role."]

type nonrec service_list = service list [@@ocaml.doc ""]

type nonrec ecs_ungraceful = {
  minimum_success_percentage : Smaws_Lib.Smithy_api.Types.integer;
      [@ocaml.doc "The minimum success percentage specified for the configuration."]
}
[@@ocaml.doc "The settings for ungraceful execution."]

type nonrec ecs_capacity_monitoring_approach =
  | CONTAINER_INSIGHTS_MAX_IN_LAST_24_HOURS [@ocaml.doc ""]
  | SAMPLED_MAX_IN_LAST_24_HOURS [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec ecs_capacity_increase_configuration = {
  capacity_monitoring_approach : ecs_capacity_monitoring_approach option;
      [@ocaml.doc
        "The monitoring approach specified for the configuration, for example, [Most_Recent]."]
  target_percent : Smaws_Lib.Smithy_api.Types.integer option;
      [@ocaml.doc "The target percentage specified for the configuration. The default is 100."]
  ungraceful : ecs_ungraceful option; [@ocaml.doc "The settings for ungraceful execution."]
  services : service_list; [@ocaml.doc "The services specified for the configuration."]
  timeout_minutes : Smaws_Lib.Smithy_api.Types.integer option;
      [@ocaml.doc "The timeout value specified for the configuration."]
}
[@@ocaml.doc "The configuration for an Amazon Web Services ECS capacity increase."]

type nonrec kubernetes_resource_type = {
  kind : Smaws_Lib.Smithy_api.Types.string_; [@ocaml.doc "The kind for the Kubernetes resource."]
  api_version : Smaws_Lib.Smithy_api.Types.string_;
      [@ocaml.doc "The API version type for the Kubernetes resource."]
}
[@@ocaml.doc "Defines the type of Kubernetes resource to scale in an Amazon EKS cluster."]

type nonrec kubernetes_namespace = string [@@ocaml.doc ""]

type nonrec kubernetes_scaling_resource = {
  hpa_name : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The hpaname for the Kubernetes resource."]
  name : Smaws_Lib.Smithy_api.Types.string_; [@ocaml.doc "The name for the Kubernetes resource."]
  namespace : kubernetes_namespace; [@ocaml.doc "The namespace for the Kubernetes resource."]
}
[@@ocaml.doc "Defines a Kubernetes resource to scale in an Amazon EKS cluster."]

type nonrec region = string [@@ocaml.doc ""]

type nonrec regional_scaling_resource = (region * kubernetes_scaling_resource) list [@@ocaml.doc ""]

type nonrec kubernetes_scaling_application =
  (Smaws_Lib.Smithy_api.Types.string_ * regional_scaling_resource) list
[@@ocaml.doc ""]

type nonrec kubernetes_scaling_apps = kubernetes_scaling_application list [@@ocaml.doc ""]

type nonrec eks_cluster_arn = string [@@ocaml.doc ""]

type nonrec eks_cluster = {
  cluster_arn : eks_cluster_arn;
      [@ocaml.doc "The Amazon Resource Name (ARN) of an Amazon Web Services EKS cluster."]
  external_id : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The external ID (secret key) for the configuration."]
  cross_account_role : iam_role_arn option;
      [@ocaml.doc "The cross account role for the configuration."]
}
[@@ocaml.doc "The Amazon Web Services EKS cluster execution block configuration."]

type nonrec eks_clusters = eks_cluster list [@@ocaml.doc ""]

type nonrec eks_resource_scaling_ungraceful = {
  minimum_success_percentage : Smaws_Lib.Smithy_api.Types.integer;
      [@ocaml.doc "The minimum success percentage for the configuration."]
}
[@@ocaml.doc "The ungraceful settings for Amazon Web Services EKS resource scaling."]

type nonrec eks_capacity_monitoring_approach = SAMPLED_MAX_IN_LAST_24_HOURS [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec eks_resource_scaling_configuration = {
  capacity_monitoring_approach : eks_capacity_monitoring_approach option;
      [@ocaml.doc
        "The monitoring approach for the configuration, that is, whether it was sampled in the \
         last 24 hours or autoscaled in the last 24 hours."]
  target_percent : Smaws_Lib.Smithy_api.Types.integer option;
      [@ocaml.doc "The target percentage for the configuration. The default is 100."]
  ungraceful : eks_resource_scaling_ungraceful option;
      [@ocaml.doc "The settings for ungraceful execution."]
  eks_clusters : eks_clusters option; [@ocaml.doc "The clusters for the configuration."]
  scaling_resources : kubernetes_scaling_apps option;
      [@ocaml.doc "The scaling resources for the configuration."]
  kubernetes_resource_type : kubernetes_resource_type;
      [@ocaml.doc "The Kubernetes resource type for the configuration."]
  timeout_minutes : Smaws_Lib.Smithy_api.Types.integer option;
      [@ocaml.doc "The timeout value specified for the configuration."]
}
[@@ocaml.doc "The Amazon Web Services EKS resource scaling configuration."]

type nonrec route53_hosted_zone_id = string [@@ocaml.doc ""]

type nonrec route53_record_name = string [@@ocaml.doc ""]

type nonrec route53_resource_record_set_identifier = string [@@ocaml.doc ""]

type nonrec route53_resource_record_set = {
  region : region option; [@ocaml.doc "The Amazon Route 53 record set Region."]
  record_set_identifier : route53_resource_record_set_identifier option;
      [@ocaml.doc "The Amazon Route 53 record set identifier."]
}
[@@ocaml.doc "The Amazon Route 53 record set."]

type nonrec route53_resource_record_set_list = route53_resource_record_set list [@@ocaml.doc ""]

type nonrec route53_health_check_configuration = {
  record_sets : route53_resource_record_set_list option;
      [@ocaml.doc "The Amazon Route 53 health check configuration record sets."]
  record_name : route53_record_name;
      [@ocaml.doc "The Amazon Route 53 health check configuration record name."]
  hosted_zone_id : route53_hosted_zone_id;
      [@ocaml.doc "The Amazon Route 53 health check configuration hosted zone ID."]
  external_id : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The external ID (secret key) for the configuration."]
  cross_account_role : iam_role_arn option;
      [@ocaml.doc "The cross account role for the configuration."]
  timeout_minutes : Smaws_Lib.Smithy_api.Types.integer option;
      [@ocaml.doc "The Amazon Route 53 health check configuration time out (in minutes)."]
}
[@@ocaml.doc "The Amazon Route 53 health check configuration."]

type nonrec document_db_default_behavior =
  | FAILOVER [@ocaml.doc ""]
  | SWITCHOVER_ONLY [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec document_db_ungraceful_behavior = FAILOVER [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec document_db_ungraceful = {
  ungraceful : document_db_ungraceful_behavior option;
      [@ocaml.doc "The settings for ungraceful execution."]
}
[@@ocaml.doc
  "Configuration for handling failures when performing operations on DocumentDB global clusters."]

type nonrec document_db_global_cluster_identifier = string [@@ocaml.doc ""]

type nonrec document_db_cluster_arn = string [@@ocaml.doc ""]

type nonrec document_db_cluster_arns = document_db_cluster_arn list [@@ocaml.doc ""]

type nonrec document_db_configuration = {
  database_cluster_arns : document_db_cluster_arns;
      [@ocaml.doc
        "The database cluster Amazon Resource Names (ARNs) for a DocumentDB global cluster."]
  global_cluster_identifier : document_db_global_cluster_identifier;
      [@ocaml.doc "The global cluster identifier for a DocumentDB global cluster."]
  ungraceful : document_db_ungraceful option; [@ocaml.doc "The settings for ungraceful execution."]
  behavior : document_db_default_behavior;
      [@ocaml.doc
        "The behavior for a global cluster, that is, only allow switchover or also allow failover."]
  external_id : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The external ID (secret key) for the configuration."]
  cross_account_role : iam_role_arn option;
      [@ocaml.doc "The cross account role for the configuration."]
  timeout_minutes : Smaws_Lib.Smithy_api.Types.integer option;
      [@ocaml.doc "The timeout value specified for the configuration."]
}
[@@ocaml.doc "Configuration for Amazon DocumentDB global clusters used in a Region switch plan."]

type nonrec rds_db_instance_arn = string [@@ocaml.doc ""]

type nonrec rds_db_instance_arn_map = (region * rds_db_instance_arn) list [@@ocaml.doc ""]

type nonrec rds_promote_read_replica_configuration = {
  db_instance_arn_map : rds_db_instance_arn_map;
      [@ocaml.doc "A map of database instance ARNs for each Region in the plan."]
  external_id : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The external ID (secret key) for the configuration."]
  cross_account_role : iam_role_arn option;
      [@ocaml.doc "The cross-account role for the configuration."]
  timeout_minutes : Smaws_Lib.Smithy_api.Types.integer option;
      [@ocaml.doc "The timeout value specified for the configuration."]
}
[@@ocaml.doc
  "Configuration for promoting an Amazon RDS read replica to a standalone database instance during \
   a Region switch."]

type nonrec rds_create_cross_region_replica_configuration = {
  db_instance_arn_map : rds_db_instance_arn_map;
      [@ocaml.doc "A map of database instance ARNs for each Region in the plan."]
  external_id : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The external ID (secret key) for the configuration."]
  cross_account_role : iam_role_arn option;
      [@ocaml.doc "The cross-account role for the configuration."]
  timeout_minutes : Smaws_Lib.Smithy_api.Types.integer option;
      [@ocaml.doc "The timeout value specified for the configuration."]
}
[@@ocaml.doc
  "Configuration for creating an Amazon RDS cross-Region read replica during post-recovery in a \
   Region switch."]

type nonrec event_source_mapping_action = DISABLE [@ocaml.doc ""] | ENABLE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec event_source_mapping_arn = string [@@ocaml.doc ""]

type nonrec event_source_mapping = {
  arn : event_source_mapping_arn;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the Lambda event source mapping."]
  external_id : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The external ID (secret key) for the configuration."]
  cross_account_role : iam_role_arn option;
      [@ocaml.doc "The cross account role for the configuration."]
}
[@@ocaml.doc
  "The Amazon Web Services Lambda event source mapping configuration, containing the resource ARN \
   and optional cross-account configuration."]

type nonrec region_event_source_mapping_map = (region * event_source_mapping) list [@@ocaml.doc ""]

type nonrec lambda_event_source_mapping_ungraceful_behavior = SKIP [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec lambda_event_source_mapping_ungraceful = {
  behavior : lambda_event_source_mapping_ungraceful_behavior option;
      [@ocaml.doc
        "Set to [skip] to skip executing this event source mapping step during an ungraceful \
         execution."]
}
[@@ocaml.doc
  "Specifies whether to skip enabling or disabling an event source mapping during an ungraceful \
   execution."]

type nonrec lambda_event_source_mapping_configuration = {
  ungraceful : lambda_event_source_mapping_ungraceful option;
      [@ocaml.doc "The settings for ungraceful execution."]
  region_event_source_mappings : region_event_source_mapping_map;
      [@ocaml.doc
        "Per-region configuration for which Lambda event source mapping to enable or disable when \
         activating or deactivating a region."]
  action : event_source_mapping_action;
      [@ocaml.doc "The action to take - whether to [enable] or [disable] an event source mapping."]
  timeout_minutes : Smaws_Lib.Smithy_api.Types.integer option;
      [@ocaml.doc "The timeout value specified for the configuration."]
}
[@@ocaml.doc
  "Configuration for Amazon Web Services Lambda event source mappings used in a Region switch plan."]

type nonrec region_aurora_cluster_map = (region * aurora_cluster_arn) list
[@@ocaml.doc
  "A map of Region to Aurora database cluster ARN for Aurora Serverless scaling configuration."]

type nonrec aurora_serverless_scaling_configuration = {
  target_percent : Smaws_Lib.Smithy_api.Types.integer option;
      [@ocaml.doc "The target capacity percentage for Aurora Serverless scaling."]
  region_database_cluster_arns : region_aurora_cluster_map;
      [@ocaml.doc
        "Per-Region configuration that maps each Region to the Aurora database cluster ARN for \
         scaling."]
  global_cluster_identifier : global_cluster_identifier;
      [@ocaml.doc "The global cluster identifier for a global database."]
  external_id : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The external ID (secret key) for the configuration."]
  cross_account_role : iam_role_arn option;
      [@ocaml.doc "The cross account role for the configuration."]
  timeout_minutes : Smaws_Lib.Smithy_api.Types.integer option;
      [@ocaml.doc "The timeout value specified for the configuration."]
}
[@@ocaml.doc "Configuration for Amazon Aurora Serverless scaling used in a Region switch plan."]

type nonrec aurora_instance_arn = string [@@ocaml.doc ""]

type nonrec region_aurora_instance_arn_map = (region * aurora_instance_arn) list [@@ocaml.doc ""]

type nonrec aurora_provisioned_scaling_configuration = {
  instance_arns : region_aurora_instance_arn_map;
      [@ocaml.doc
        "Per-Region configuration that maps each Region to the Aurora database instance ARN for \
         scaling."]
  region_database_cluster_arns : region_aurora_cluster_map;
      [@ocaml.doc
        "Per-Region configuration that maps each Region to the Aurora database cluster ARN for \
         scaling."]
  global_cluster_identifier : global_cluster_identifier;
      [@ocaml.doc "The global cluster identifier for a global database."]
  external_id : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The external ID (secret key) for the configuration."]
  cross_account_role : iam_role_arn option;
      [@ocaml.doc "The cross account role for the configuration."]
  timeout_minutes : Smaws_Lib.Smithy_api.Types.integer option;
      [@ocaml.doc "The timeout value specified for the configuration."]
}
[@@ocaml.doc
  "Configuration for Amazon Aurora provisioned cluster scaling used in a Region switch plan."]

type nonrec neptune_default_behavior = FAILOVER [@ocaml.doc ""] | SWITCHOVER_ONLY [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec neptune_ungraceful_behavior = FAILOVER [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec neptune_ungraceful = {
  ungraceful : neptune_ungraceful_behavior option;
      [@ocaml.doc "The settings for ungraceful execution."]
}
[@@ocaml.doc
  "Configuration for handling failures when performing operations on Neptune global databases."]

type nonrec neptune_global_cluster_identifier = string [@@ocaml.doc ""]

type nonrec neptune_cluster_arn = string [@@ocaml.doc ""]

type nonrec region_neptune_cluster_arn_map = (region * neptune_cluster_arn) list
[@@ocaml.doc
  "A map of Region to Neptune database cluster ARN for Neptune global database configuration."]

type nonrec neptune_global_database_configuration = {
  region_database_cluster_arns : region_neptune_cluster_arn_map;
      [@ocaml.doc
        "The database cluster Amazon Resource Names (ARNs) for a Neptune global database."]
  global_cluster_identifier : neptune_global_cluster_identifier;
      [@ocaml.doc "The global cluster identifier for a Neptune global database."]
  ungraceful : neptune_ungraceful option; [@ocaml.doc "The settings for ungraceful execution."]
  behavior : neptune_default_behavior;
      [@ocaml.doc
        "The behavior for a global database, that is, only allow switchover or also allow failover."]
  external_id : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The external ID (secret key) for the configuration."]
  cross_account_role : iam_role_arn option;
      [@ocaml.doc "The cross account role for the configuration."]
  timeout_minutes : Smaws_Lib.Smithy_api.Types.integer option;
      [@ocaml.doc "The timeout value specified for the configuration."]
}
[@@ocaml.doc "Configuration for Amazon Neptune global databases used in a Region switch plan."]

type nonrec execution_block_type =
  | NEPTUNE [@ocaml.doc ""]
  | AURORA_PROVISIONED_SCALING [@ocaml.doc ""]
  | AURORA_SERVERLESS_SCALING [@ocaml.doc ""]
  | LAMBDA_EVENT_SOURCE_MAPPING [@ocaml.doc ""]
  | RDS_CREATE_CROSS_REGION_REPLICA [@ocaml.doc ""]
  | RDS_PROMOTE_READ_REPLICA [@ocaml.doc ""]
  | DOCUMENTDB [@ocaml.doc ""]
  | ROUTE53_HEALTH_CHECK [@ocaml.doc ""]
  | EKS_RESOURCE_SCALING [@ocaml.doc ""]
  | ECS [@ocaml.doc ""]
  | PARALLEL [@ocaml.doc ""]
  | REGION_SWITCH [@ocaml.doc ""]
  | ROUTING_CONTROL [@ocaml.doc ""]
  | EC2_ASG [@ocaml.doc ""]
  | AURORA [@ocaml.doc ""]
  | EXECUTION_APPROVAL [@ocaml.doc ""]
  | CUSTOM_ACTION_LAMBDA [@ocaml.doc ""]
[@@ocaml.doc ""]

type execution_block_configuration =
  | NeptuneGlobalDatabaseConfig of neptune_global_database_configuration
      [@ocaml.doc "A Neptune global database execution block."]
  | AuroraProvisionedScalingConfig of aurora_provisioned_scaling_configuration
      [@ocaml.doc "An Aurora provisioned cluster scaling execution block."]
  | AuroraServerlessScalingConfig of aurora_serverless_scaling_configuration
      [@ocaml.doc "An Aurora Serverless scaling execution block."]
  | LambdaEventSourceMappingConfig of lambda_event_source_mapping_configuration
      [@ocaml.doc "A Lambda event source mapping execution block."]
  | RdsCreateCrossRegionReadReplicaConfig of rds_create_cross_region_replica_configuration
      [@ocaml.doc "An Amazon RDS create cross-Region replica execution block."]
  | RdsPromoteReadReplicaConfig of rds_promote_read_replica_configuration
      [@ocaml.doc "An Amazon RDS promote read replica execution block."]
  | DocumentDbConfig of document_db_configuration [@ocaml.doc ""]
  | Route53HealthCheckConfig of route53_health_check_configuration
      [@ocaml.doc "The Amazon Route 53 health check configuration."]
  | EksResourceScalingConfig of eks_resource_scaling_configuration
      [@ocaml.doc "An Amazon Web Services EKS resource scaling execution block."]
  | EcsCapacityIncreaseConfig of ecs_capacity_increase_configuration
      [@ocaml.doc "The capacity increase specified for the configuration."]
  | RegionSwitchPlanConfig of region_switch_plan_configuration
      [@ocaml.doc "A Region switch plan execution block."]
  | ParallelConfig of parallel_execution_block_configuration
      [@ocaml.doc "A parallel configuration execution block."]
  | GlobalAuroraConfig of global_aurora_configuration
      [@ocaml.doc "An Aurora Global Database execution block."]
  | ArcRoutingControlConfig of arc_routing_control_configuration
      [@ocaml.doc "An ARC routing control execution block."]
  | ExecutionApprovalConfig of execution_approval_configuration
      [@ocaml.doc "A manual approval execution block."]
  | Ec2AsgCapacityIncreaseConfig of ec2_asg_capacity_increase_configuration
      [@ocaml.doc "An EC2 Auto Scaling group execution block."]
  | CustomActionLambdaConfig of custom_action_lambda_configuration
      [@ocaml.doc "An Amazon Web Services Lambda execution block."]
[@@ocaml.doc
  "Execution block configurations for a workflow in a Region switch plan. An execution block \
   represents a specific type of action to perform during a Region switch."]

and parallel_execution_block_configuration = {
  steps : steps; [@ocaml.doc "The steps for a parallel execution block."]
}
[@@ocaml.doc "Configuration for steps that should be executed in parallel during a Region switch."]

and step = {
  execution_block_type : execution_block_type;
      [@ocaml.doc "The type of an execution block in a workflow."]
  execution_block_configuration : execution_block_configuration;
      [@ocaml.doc "The configuration for an execution block in a workflow."]
  description : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The description of a step in a workflow."]
  name : step_name; [@ocaml.doc "The name of a step in a workflow."]
}
[@@ocaml.doc
  "Represents a step in a Region switch plan workflow. Each step performs a specific action during \
   the Region switch process."]

and steps = step list [@@ocaml.doc ""]

type nonrec workflow = {
  workflow_description : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The description of the workflow."]
  workflow_target_region : region option;
      [@ocaml.doc "The Amazon Web Services Region that the workflow targets."]
  workflow_target_action : workflow_target_action;
      [@ocaml.doc
        "The action that the workflow performs. Valid values include [activate] and [deactivate]."]
  steps : steps option; [@ocaml.doc "The steps that make up the workflow."]
}
[@@ocaml.doc
  "Represents a workflow in a Region switch plan. A workflow defines a sequence of steps to \
   execute during a Region switch."]

type nonrec workflow_list = workflow list [@@ocaml.doc ""]

type nonrec alarm_type = TRIGGER [@ocaml.doc ""] | APPLICATION_HEALTH [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec associated_alarm = {
  alarm_type : alarm_type;
      [@ocaml.doc
        "The alarm type for an associated alarm. An associated CloudWatch alarm can be an \
         application health alarm or a trigger alarm."]
  resource_identifier : Smaws_Lib.Smithy_api.Types.string_;
      [@ocaml.doc "The resource identifier for alarms that you associate with a plan."]
  external_id : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The external ID (secret key) for the configuration."]
  cross_account_role : iam_role_arn option;
      [@ocaml.doc "The cross account role for the configuration."]
}
[@@ocaml.doc
  "An Amazon CloudWatch alarm associated with a Region switch plan. These alarms can be used to \
   trigger automatic execution of the plan."]

type nonrec associated_alarm_map = (Smaws_Lib.Smithy_api.Types.string_ * associated_alarm) list
[@@ocaml.doc ""]

type nonrec alarm_condition = GREEN [@ocaml.doc ""] | RED [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec trigger_condition = {
  condition : alarm_condition;
      [@ocaml.doc "The condition that must be met. Valid values include [green] and [red]."]
  associated_alarm_name : Smaws_Lib.Smithy_api.Types.string_;
      [@ocaml.doc "The name of the CloudWatch alarm associated with the condition."]
}
[@@ocaml.doc "Defines a condition that must be met for a trigger to fire."]

type nonrec trigger_condition_list = trigger_condition list [@@ocaml.doc ""]

type nonrec trigger = {
  min_delay_minutes_between_executions : Smaws_Lib.Smithy_api.Types.integer;
      [@ocaml.doc
        "The minimum time, in minutes, that must elapse between automatic executions of the plan."]
  conditions : trigger_condition_list;
      [@ocaml.doc "The conditions that must be met for the trigger to fire."]
  action : workflow_target_action;
      [@ocaml.doc
        "The action to perform when the trigger fires. Valid values include [activate] and \
         [deactivate]."]
  target_region : region; [@ocaml.doc "The Amazon Web Services Region for a trigger."]
  description : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The description for a trigger."]
}
[@@ocaml.doc
  "Defines a condition that can automatically trigger the execution of a Region switch plan."]

type nonrec trigger_list = trigger list [@@ocaml.doc ""]

type nonrec account_id = string [@@ocaml.doc ""]

type nonrec s3_report_output_configuration = {
  bucket_owner : account_id option;
      [@ocaml.doc
        "The Amazon Web Services account ID that owns the S3 bucket. Required to ensure the bucket \
         is still owned by the same expected owner at generation time."]
  bucket_path : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc
        "The S3 bucket name and optional prefix where reports are stored. Format: bucket-name or \
         bucket-name/prefix."]
}
[@@ocaml.doc "Configuration for delivering generated reports to an Amazon S3 bucket."]

type nonrec report_output_configuration =
  | S3Configuration of s3_report_output_configuration
      [@ocaml.doc "Configuration for delivering reports to an Amazon S3 bucket."]
[@@ocaml.doc "Configuration for report output destinations used in a Region switch plan."]

type nonrec report_output_list = report_output_configuration list [@@ocaml.doc ""]

type nonrec report_configuration = {
  report_output : report_output_list option; [@ocaml.doc "The output configuration for the report."]
}
[@@ocaml.doc
  "Configuration for automatic report generation for plan executions. When configured, Region \
   switch automatically generates a report after each plan execution that includes execution \
   events, plan configuration, and CloudWatch alarm states."]

type nonrec plan_name = string [@@ocaml.doc ""]

type nonrec region_list = region list [@@ocaml.doc ""]

type nonrec recovery_approach = ACTIVE_PASSIVE [@ocaml.doc ""] | ACTIVE_ACTIVE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec plan = {
  updated_at : Smaws_Lib.Smithy_api.Types.timestamp option;
      [@ocaml.doc "The timestamp when the plan was last updated."]
  version : Smaws_Lib.Smithy_api.Types.string_ option; [@ocaml.doc "The version for the plan."]
  owner : account_id; [@ocaml.doc "The owner of a plan."]
  primary_region : region option; [@ocaml.doc "The primary Region for a plan."]
  recovery_approach : recovery_approach;
      [@ocaml.doc
        "The recovery approach for a Region switch plan, which can be active/active (activeActive) \
         or active/passive (activePassive)."]
  regions : region_list; [@ocaml.doc "The Amazon Web Services Regions for a plan."]
  name : plan_name; [@ocaml.doc "The name for a plan."]
  report_configuration : report_configuration option;
      [@ocaml.doc "The report configuration for a plan."]
  triggers : trigger_list option; [@ocaml.doc "The triggers for a plan."]
  associated_alarms : associated_alarm_map option;
      [@ocaml.doc "The associated application health alarms for a plan."]
  recovery_time_objective_minutes : Smaws_Lib.Smithy_api.Types.integer option;
      [@ocaml.doc "The recovery time objective for a plan."]
  execution_role : iam_role_arn; [@ocaml.doc "The execution role for a plan."]
  workflows : workflow_list; [@ocaml.doc "The workflows for a plan."]
  description : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The description for a plan."]
  arn : plan_arn; [@ocaml.doc "The Amazon Resource Name (ARN) of the plan."]
}
[@@ocaml.doc
  "Represents a Region switch plan. A plan defines the steps required to shift traffic from one \
   Amazon Web Services Region to another."]

type nonrec update_plan_response = {
  plan : plan option; [@ocaml.doc "The details of the updated Region switch plan."]
}
[@@ocaml.doc ""]

type nonrec update_plan_request = {
  report_configuration : report_configuration option;
      [@ocaml.doc "The updated report configuration for the plan."]
  triggers : trigger_list option;
      [@ocaml.doc
        "The updated conditions that can automatically trigger the execution of the plan."]
  associated_alarms : associated_alarm_map option;
      [@ocaml.doc "The updated CloudWatch alarms associated with the plan."]
  recovery_time_objective_minutes : Smaws_Lib.Smithy_api.Types.integer option;
      [@ocaml.doc "The updated target recovery time objective (RTO) in minutes for the plan."]
  execution_role : iam_role_arn;
      [@ocaml.doc
        "The updated IAM role ARN that grants Region switch the permissions needed to execute the \
         plan steps."]
  workflows : workflow_list; [@ocaml.doc "The updated workflows for the Region switch plan."]
  description : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The updated description for the Region switch plan."]
  arn : plan_arn; [@ocaml.doc "The Amazon Resource Name (ARN) of the plan."]
}
[@@ocaml.doc ""]

type nonrec update_plan_execution_step_response = unit [@@ocaml.doc ""]

type nonrec execution_id = string [@@ocaml.doc ""]

type nonrec execution_comment = string [@@ocaml.doc ""]

type nonrec update_plan_execution_step_action =
  | SKIP [@ocaml.doc ""]
  | SWITCH_TO_UNGRACEFUL [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec update_plan_execution_step_request = {
  action_to_take : update_plan_execution_step_action;
      [@ocaml.doc
        "The updated action to take for the step. This can be used to skip or retry a step."]
  step_name : Smaws_Lib.Smithy_api.Types.string_;
      [@ocaml.doc "The name of the execution step to update."]
  comment : execution_comment; [@ocaml.doc "An optional comment about the plan execution."]
  execution_id : execution_id;
      [@ocaml.doc "The unique identifier of the plan execution containing the step to update."]
  plan_arn : plan_arn;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the plan containing the execution step to update."]
}
[@@ocaml.doc ""]

type nonrec resource_not_found_exception = {
  message : Smaws_Lib.Smithy_api.Types.string_; [@ocaml.doc ""]
}
[@@ocaml.doc "The specified resource was not found.\n\n HTTP Status Code: 404"]

type nonrec access_denied_exception = {
  message : Smaws_Lib.Smithy_api.Types.string_; [@ocaml.doc ""]
}
[@@ocaml.doc "You do not have sufficient access to perform this action.\n\n HTTP Status Code: 403"]

type nonrec update_plan_execution_response = unit [@@ocaml.doc ""]

type nonrec update_plan_execution_action =
  | RESUME [@ocaml.doc ""]
  | PAUSE [@ocaml.doc ""]
  | SWITCH_TO_UNGRACEFUL [@ocaml.doc ""]
  | SWITCH_TO_GRACEFUL [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec update_plan_execution_request = {
  comment : execution_comment option; [@ocaml.doc "An optional comment about the plan execution."]
  action : update_plan_execution_action;
      [@ocaml.doc
        "The action specified for a plan execution, for example, Switch to Graceful or Pause."]
  execution_id : execution_id; [@ocaml.doc "The execution identifier of a plan execution."]
  plan_arn : plan_arn;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the plan with the execution to update."]
}
[@@ocaml.doc ""]

type nonrec illegal_state_exception = {
  message : Smaws_Lib.Smithy_api.Types.string_; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The operation failed because the current state of the resource doesn't allow the operation to \
   proceed.\n\n\
  \ HTTP Status Code: 400"]

type nonrec untag_resource_response = unit [@@ocaml.doc ""]

type nonrec tag_key = string [@@ocaml.doc ""]

type nonrec tag_keys = tag_key list [@@ocaml.doc ""]

type nonrec untag_resource_request = {
  resource_tag_keys : tag_keys; [@ocaml.doc "Tag keys that you remove from a resource."]
  arn : plan_arn; [@ocaml.doc "The Amazon Resource Name (ARN) for a tag you remove a resource from."]
}
[@@ocaml.doc ""]

type nonrec internal_server_exception = {
  message : Smaws_Lib.Smithy_api.Types.string_; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The request processing has failed because of an unknown error, exception, or failure.\n\n\
  \ HTTP Status Code: 500"]

type nonrec tag_value = string [@@ocaml.doc ""]

type nonrec tags = (tag_key * tag_value) list [@@ocaml.doc ""]

type nonrec tag_resource_response = unit [@@ocaml.doc ""]

type nonrec tag_resource_request = {
  tags : tags;
      [@ocaml.doc
        "Tags that you add to a resource. You can add a maximum of 50 tags in Region switch."]
  arn : plan_arn; [@ocaml.doc "The Amazon Resource Name (ARN) for a tag that you add to a resource."]
}
[@@ocaml.doc ""]

type nonrec step_status =
  | PENDING_APPROVAL [@ocaml.doc ""]
  | SKIPPED [@ocaml.doc ""]
  | CANCELLED [@ocaml.doc ""]
  | COMPLETED [@ocaml.doc ""]
  | FAILED [@ocaml.doc ""]
  | RUNNING [@ocaml.doc ""]
  | NOT_STARTED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec execution_mode = UNGRACEFUL [@ocaml.doc ""] | GRACEFUL [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec step_state = {
  step_mode : execution_mode option;
      [@ocaml.doc "The mode for a step execution. The mode can be Graceful or Ungraceful."]
  end_time : Smaws_Lib.Smithy_api.Types.timestamp option;
      [@ocaml.doc "The timestamp when a step endeded execution."]
  start_time : Smaws_Lib.Smithy_api.Types.timestamp option;
      [@ocaml.doc "The timestamp when a step started execution."]
  status : step_status option;
      [@ocaml.doc
        "The status of a step in a workflow. For example, a status might be Completed or Pending \
         Approval."]
  name : step_name option; [@ocaml.doc "The name of a step in a workflow."]
}
[@@ocaml.doc "Represents the state of a step in a plan execution."]

type nonrec step_states = step_state list [@@ocaml.doc ""]

type nonrec start_plan_execution_response = {
  deactivate_region : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The Amazon Web Services Region to deactivate."]
  activate_region : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The Amazon Web Services Region to activate."]
  plan_version : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The version of the plan, a unique number generated by Region switch."]
  plan : plan_arn option; [@ocaml.doc "The details of the Region switch plan."]
  execution_id : execution_id option; [@ocaml.doc "The execution identifier of a plan execution."]
}
[@@ocaml.doc ""]

type nonrec execution_action =
  | POST_RECOVERY [@ocaml.doc ""]
  | DEACTIVATE [@ocaml.doc ""]
  | ACTIVATE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec recovery_execution_id = string [@@ocaml.doc ""]

type nonrec start_plan_execution_request = {
  recovery_execution_id : recovery_execution_id option;
      [@ocaml.doc
        "The execution identifier of the recovery execution that ran in the opposite region \
         post-recovery is ran in. Required when starting a post-recovery execution."]
  latest_version : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc
        "A boolean value indicating whether to use the latest version of the plan. If set to \
         false, you must specify a specific version."]
  comment : execution_comment option;
      [@ocaml.doc "An optional comment explaining why the plan execution is being started."]
  mode : execution_mode option;
      [@ocaml.doc
        "The plan execution mode. Valid values are [graceful], for starting the execution in \
         graceful mode, or [ungraceful], for starting the execution in ungraceful mode."]
  action : execution_action;
      [@ocaml.doc
        "The action to perform. Valid values are [activate] (to shift traffic to the target \
         Region) or [deactivate] (to shift traffic away from the target Region)."]
  target_region : Smaws_Lib.Smithy_api.Types.string_;
      [@ocaml.doc
        "The Amazon Web Services Region to target with this execution. This is the Region that \
         traffic will be shifted to or from, depending on the action."]
  plan_arn : plan_arn; [@ocaml.doc "The Amazon Resource Name (ARN) of the plan to execute."]
}
[@@ocaml.doc ""]

type nonrec illegal_argument_exception = {
  message : Smaws_Lib.Smithy_api.Types.string_; [@ocaml.doc ""]
}
[@@ocaml.doc "The request processing has an invalid argument."]

type nonrec s3_report_output = {
  s3_object_key : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The S3 object key where the generated report is stored."]
}
[@@ocaml.doc "Information about a report delivered to Amazon S3."]

type nonrec route53_health_check_status =
  | UNKNOWN [@ocaml.doc ""]
  | UNHEALTHY [@ocaml.doc ""]
  | HEALTHY [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec route53_health_check_id = string [@@ocaml.doc ""]

type nonrec route53_health_check = {
  region : region; [@ocaml.doc "The Amazon Route 53 Region."]
  status : route53_health_check_status option;
      [@ocaml.doc "The Amazon Route 53 health check status."]
  health_check_id : route53_health_check_id option;
      [@ocaml.doc "The Amazon Route 53 health check ID."]
  record_name : route53_record_name; [@ocaml.doc "The Amazon Route 53 record name."]
  hosted_zone_id : route53_hosted_zone_id;
      [@ocaml.doc "The Amazon Route 53 health check hosted zone ID."]
}
[@@ocaml.doc "The Amazon Route 53 health check."]

type nonrec route53_health_check_list = route53_health_check list [@@ocaml.doc ""]

type nonrec resources = Smaws_Lib.Smithy_api.Types.string_ list [@@ocaml.doc ""]

type nonrec resource_warning_status = RESOLVED [@ocaml.doc ""] | ACTIVE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec minimal_workflow = {
  name : Smaws_Lib.Smithy_api.Types.string_ option; [@ocaml.doc "The name for a minimal workflow"]
  action : execution_action option;
      [@ocaml.doc "The action for a minimal workflow, which can be Activate or Deactivate."]
}
[@@ocaml.doc "A simplified representation of a workflow in a Region switch plan."]

type nonrec resource_arn = string [@@ocaml.doc ""]

type nonrec resource_warning = {
  warning_message : Smaws_Lib.Smithy_api.Types.string_;
      [@ocaml.doc "The warning message about what needs to be corrected."]
  warning_updated_time : Smaws_Lib.Smithy_api.Types.timestamp;
      [@ocaml.doc "The timestamp when the warning was last updated."]
  warning_status : resource_warning_status; [@ocaml.doc "The status of the resource warning."]
  resource_arn : resource_arn option; [@ocaml.doc "The Amazon Resource Name (ARN) of the resource."]
  step_name : step_name option; [@ocaml.doc "The name of the step for the resource warning."]
  version : Smaws_Lib.Smithy_api.Types.string_; [@ocaml.doc "The version for the resource warning."]
  workflow : minimal_workflow option; [@ocaml.doc "The workflow for the resource warning."]
}
[@@ocaml.doc "Represents a warning about a resource in a Region switch plan."]

type nonrec failed_report_error_code =
  | CONFIGURATION_ERROR [@ocaml.doc ""]
  | INVALID_RESOURCE [@ocaml.doc ""]
  | INSUFFICIENT_PERMISSIONS [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec failed_report_output = {
  error_message : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The error message for the failed report generation."]
  error_code : failed_report_error_code option;
      [@ocaml.doc "The error code for the failed report generation."]
}
[@@ocaml.doc "Information about a report generation that failed."]

type nonrec report_output =
  | FailedReportOutput of failed_report_output
      [@ocaml.doc "The details about a failed report generation."]
  | S3ReportOutput of s3_report_output
      [@ocaml.doc "Information about a report delivered to Amazon S3."]
[@@ocaml.doc "The output location or cause of a failure in report generation."]

type nonrec region_switch_plan = Smaws_Lib.CoreTypes.Resource.t [@@ocaml.doc ""]

type nonrec plan_warnings = resource_warning list [@@ocaml.doc ""]

type nonrec abbreviated_plan = {
  recovery_time_objective_minutes : Smaws_Lib.Smithy_api.Types.integer option;
      [@ocaml.doc "The recovery time objective that you've specified."]
  active_plan_execution : execution_id option;
      [@ocaml.doc "Specifies if this is the active plan execution at this time."]
  execution_role : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The execution role is a way to categorize a Region switch plan."]
  description : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The description of a Region switch plan."]
  updated_at : Smaws_Lib.Smithy_api.Types.timestamp option;
      [@ocaml.doc "The timestamp when the plan execution was last updated."]
  version : Smaws_Lib.Smithy_api.Types.string_ option; [@ocaml.doc "The version for the plan."]
  primary_region : region option; [@ocaml.doc "The primary Region for a plan."]
  recovery_approach : recovery_approach;
      [@ocaml.doc
        "The recovery approach for a Region switch plan, which can be active/active (activeActive) \
         or active/passive (activePassive)."]
  regions : region_list;
      [@ocaml.doc "The Amazon Web Services Region specified for a Region switch plan."]
  name : plan_name; [@ocaml.doc "The name of a Region switch plan."]
  owner : account_id; [@ocaml.doc "The owner of a Region switch plan."]
  arn : plan_arn; [@ocaml.doc "The Amazon Resource Name (ARN) of the Region switch plan."]
}
[@@ocaml.doc
  "A summarized representation of a Region switch plan. This structure contains key information \
   about a plan without all the detailed workflow and step data."]

type nonrec plan_list = abbreviated_plan list [@@ocaml.doc ""]

type nonrec next_token = string [@@ocaml.doc ""]

type nonrec max_results = int [@@ocaml.doc ""]

type nonrec list_tags_for_resource_response = {
  resource_tags : tags option; [@ocaml.doc "The tags for a resource."]
}
[@@ocaml.doc ""]

type nonrec list_tags_for_resource_request = {
  arn : plan_arn; [@ocaml.doc "The Amazon Resource Name (ARN) of the resource."]
}
[@@ocaml.doc ""]

type nonrec list_route53_health_checks_response = {
  next_token : next_token option;
      [@ocaml.doc
        "A pagination token. A response may contain no results while still including a \
         {!type-list_route53_health_checks_response.next_token}. Continue paginating until \
         {!type-list_route53_health_checks_response.next_token} is null to retrieve all results."]
  health_checks : route53_health_check_list option;
      [@ocaml.doc "List of the health checks requested."]
}
[@@ocaml.doc ""]

type nonrec list_route53_health_checks_request = {
  next_token : next_token option;
      [@ocaml.doc
        "Specifies that you want to receive the next page of results. Valid only if you received a \
         {!type-list_route53_health_checks_request.next_token} response in the previous request. \
         If you did, it indicates that more output is available. Set this parameter to the value \
         provided by the previous call's {!type-list_route53_health_checks_request.next_token} \
         response to request the next page of results."]
  max_results : max_results option;
      [@ocaml.doc "The maximum number of results to return in the response."]
  record_name : route53_record_name option; [@ocaml.doc "The record name for the health checks."]
  hosted_zone_id : route53_hosted_zone_id option;
      [@ocaml.doc "The hosted zone ID for the health checks."]
  arn : plan_arn;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the Amazon Route 53 health check request."]
}
[@@ocaml.doc ""]

type nonrec list_route53_health_checks_in_region_response = {
  next_token : next_token option;
      [@ocaml.doc
        "A pagination token. A response may contain no results while still including a \
         {!type-list_route53_health_checks_in_region_response.next_token}. Continue paginating \
         until {!type-list_route53_health_checks_in_region_response.next_token} is null to \
         retrieve all results."]
  health_checks : route53_health_check_list option;
      [@ocaml.doc "List of the health checks requested."]
}
[@@ocaml.doc ""]

type nonrec list_route53_health_checks_in_region_request = {
  next_token : next_token option;
      [@ocaml.doc
        "Specifies that you want to receive the next page of results. Valid only if you received a \
         {!type-list_route53_health_checks_in_region_request.next_token} response in the previous \
         request. If you did, it indicates that more output is available. Set this parameter to \
         the value provided by the previous call's \
         {!type-list_route53_health_checks_in_region_request.next_token} response to request the \
         next page of results."]
  max_results : max_results option;
      [@ocaml.doc "The maximum number of results to return in the response."]
  record_name : route53_record_name option; [@ocaml.doc "The record name for the health checks."]
  hosted_zone_id : route53_hosted_zone_id option;
      [@ocaml.doc "The hosted zone ID for the health checks."]
  arn : plan_arn; [@ocaml.doc "The Amazon Resource Name (ARN) of the Arc Region Switch Plan."]
}
[@@ocaml.doc ""]

type nonrec list_plans_response = {
  next_token : next_token option;
      [@ocaml.doc
        "Specifies that you want to receive the next page of results. Valid only if you received a \
         {!type-list_plans_response.next_token} response in the previous request. If you did, it \
         indicates that more output is available. Set this parameter to the value provided by the \
         previous call's {!type-list_plans_response.next_token} response to request the next page \
         of results."]
  plans : plan_list option; [@ocaml.doc "The plans that were requested."]
}
[@@ocaml.doc ""]

type nonrec list_plans_request = {
  next_token : next_token option;
      [@ocaml.doc
        "Specifies that you want to receive the next page of results. Valid only if you received a \
         {!type-list_plans_request.next_token} response in the previous request. If you did, it \
         indicates that more output is available. Set this parameter to the value provided by the \
         previous call's {!type-list_plans_request.next_token} response to request the next page \
         of results."]
  max_results : max_results option;
      [@ocaml.doc "The number of objects that you want to return with this call."]
}
[@@ocaml.doc ""]

type nonrec list_plans_in_region_response = {
  next_token : next_token option;
      [@ocaml.doc
        "Specifies that you want to receive the next page of results. Valid only if you received a \
         {!type-list_plans_in_region_response.next_token} response in the previous request. If you \
         did, it indicates that more output is available. Set this parameter to the value provided \
         by the previous call's {!type-list_plans_in_region_response.next_token} response to \
         request the next page of results."]
  plans : plan_list option; [@ocaml.doc "The plans that were requested."]
}
[@@ocaml.doc ""]

type nonrec list_plans_in_region_request = {
  next_token : next_token option;
      [@ocaml.doc
        "Specifies that you want to receive the next page of results. Valid only if you received a \
         {!type-list_plans_in_region_request.next_token} response in the previous request. If you \
         did, it indicates that more output is available. Set this parameter to the value provided \
         by the previous call's {!type-list_plans_in_region_request.next_token} response to \
         request the next page of results."]
  max_results : max_results option;
      [@ocaml.doc "The number of objects that you want to return with this call."]
}
[@@ocaml.doc ""]

type nonrec execution_state =
  | COMPLETED_MONITORING_APPLICATION_HEALTH [@ocaml.doc ""]
  | PENDING [@ocaml.doc ""]
  | FAILED [@ocaml.doc ""]
  | PENDING_MANUAL_APPROVAL [@ocaml.doc ""]
  | PLAN_EXECUTION_TIMED_OUT [@ocaml.doc ""]
  | CANCELLED [@ocaml.doc ""]
  | COMPLETED_WITH_EXCEPTIONS [@ocaml.doc ""]
  | COMPLETED [@ocaml.doc ""]
  | PAUSED_BY_OPERATOR [@ocaml.doc ""]
  | PAUSED_BY_FAILED_STEP [@ocaml.doc ""]
  | IN_PROGRESS [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec duration = string [@@ocaml.doc ""]

type nonrec abbreviated_execution = {
  actual_recovery_time : duration option;
      [@ocaml.doc
        "The actual recovery time that Region switch calculates for a plan execution. Actual \
         recovery time includes the time for the plan to run added to the time elapsed until the \
         application health alarms that you've specified are healthy again."]
  recovery_execution_id : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc
        "The unique identifier of the most recent recovery execution. Required when starting a \
         post-recovery execution."]
  execution_region : Smaws_Lib.Smithy_api.Types.string_;
      [@ocaml.doc "The Amazon Web Services Region for a plan execution."]
  execution_action : execution_action;
      [@ocaml.doc
        "The plan execution action. Valid values are [activate], to activate an Amazon Web \
         Services Region, or [deactivate], to deactivate a Region."]
  execution_state : execution_state;
      [@ocaml.doc
        "The plan execution state. Provides the state of a plan execution, for example, In \
         Progress or Paused by Operator."]
  mode : execution_mode;
      [@ocaml.doc
        "The plan execution mode. Valid values are [graceful], for graceful executions, or \
         [ungraceful], for ungraceful executions."]
  end_time : Smaws_Lib.Smithy_api.Types.timestamp option;
      [@ocaml.doc "The timestamp when the plan execution was ended."]
  start_time : Smaws_Lib.Smithy_api.Types.timestamp;
      [@ocaml.doc "The timestamp when the plan execution was started."]
  comment : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "An optional comment about the plan execution."]
  updated_at : Smaws_Lib.Smithy_api.Types.timestamp option;
      [@ocaml.doc "The timestamp when the plan execution was last updated."]
  version : Smaws_Lib.Smithy_api.Types.string_ option; [@ocaml.doc "The version for the plan."]
  execution_id : execution_id; [@ocaml.doc "The execution identifier of a plan execution."]
  plan_arn : plan_arn; [@ocaml.doc "The Amazon Resource Name (ARN) of the plan."]
}
[@@ocaml.doc
  "A summarized representation of a plan execution. This structure contains key information about \
   an execution without all the detailed step data."]

type nonrec abbreviated_executions_list = abbreviated_execution list [@@ocaml.doc ""]

type nonrec list_plan_executions_response = {
  next_token : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc
        "Specifies that you want to receive the next page of results. Valid only if you received a \
         {!type-list_plan_executions_response.next_token} response in the previous request. If you \
         did, it indicates that more output is available. Set this parameter to the value provided \
         by the previous call's {!type-list_plan_executions_response.next_token} response to \
         request the next page of results."]
  items : abbreviated_executions_list option;
      [@ocaml.doc "The items in the plan execution to return."]
}
[@@ocaml.doc ""]

type nonrec list_executions_max_results = int [@@ocaml.doc ""]

type nonrec list_plan_executions_request = {
  state : execution_state option;
      [@ocaml.doc
        "The state of the plan execution. For example, the plan execution might be In Progress."]
  next_token : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc
        "Specifies that you want to receive the next page of results. Valid only if you received a \
         {!type-list_plan_executions_request.next_token} response in the previous request. If you \
         did, it indicates that more output is available. Set this parameter to the value provided \
         by the previous call's {!type-list_plan_executions_request.next_token} response to \
         request the next page of results."]
  max_results : list_executions_max_results option;
      [@ocaml.doc "The number of objects that you want to return with this call."]
  plan_arn : plan_arn; [@ocaml.doc "The ARN for the plan."]
}
[@@ocaml.doc ""]

type nonrec execution_event_type =
  | PLAN_EVALUATION_WARNING [@ocaml.doc ""]
  | STEP_PENDING_APPLICATION_HEALTH_MONITOR [@ocaml.doc ""]
  | STEP_EXECUTION_BEHAVIOR_CHANGED_TO_UNGRACEFUL [@ocaml.doc ""]
  | STEP_PENDING_APPROVAL [@ocaml.doc ""]
  | STEP_CANCELED [@ocaml.doc ""]
  | STEP_PAUSED_BY_OPERATOR [@ocaml.doc ""]
  | STEP_PAUSED_BY_ERROR [@ocaml.doc ""]
  | STEP_SKIPPED [@ocaml.doc ""]
  | STEP_FAILED [@ocaml.doc ""]
  | STEP_SUCCEEDED [@ocaml.doc ""]
  | STEP_UPDATE [@ocaml.doc ""]
  | STEP_STARTED [@ocaml.doc ""]
  | EXECUTION_SUCCESS_MONITORING_APPLICATION_HEALTH [@ocaml.doc ""]
  | EXECUTION_PENDING_CHILD_PLAN_MANUAL_APPROVAL [@ocaml.doc ""]
  | EXECUTION_BEHAVIOR_CHANGED_TO_GRACEFUL [@ocaml.doc ""]
  | EXECUTION_BEHAVIOR_CHANGED_TO_UNGRACEFUL [@ocaml.doc ""]
  | EXECUTION_PENDING_APPROVAL [@ocaml.doc ""]
  | EXECUTION_CANCELED [@ocaml.doc ""]
  | EXECUTION_CANCELING [@ocaml.doc ""]
  | EXECUTION_PAUSED [@ocaml.doc ""]
  | EXECUTION_PAUSING [@ocaml.doc ""]
  | EXECUTION_FAILED [@ocaml.doc ""]
  | EXECUTION_SUCCEEDED [@ocaml.doc ""]
  | EXECUTION_STARTED [@ocaml.doc ""]
  | EXECUTION_PENDING [@ocaml.doc ""]
  | UNKNOWN [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec execution_event = {
  previous_event_id : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The event ID of the previous execution event."]
  event_id : Smaws_Lib.Smithy_api.Types.string_; [@ocaml.doc "The event ID for an execution event."]
  description : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The description for an execution event."]
  error : Smaws_Lib.Smithy_api.Types.string_ option; [@ocaml.doc "Errors for an execution event."]
  resources : resources option; [@ocaml.doc "The resources for an execution event."]
  execution_block_type : execution_block_type option;
      [@ocaml.doc "The execution block type for an execution event."]
  step_name : step_name option; [@ocaml.doc "The step name for an execution event."]
  type_ : execution_event_type option; [@ocaml.doc "The type of an execution event."]
  timestamp : Smaws_Lib.Smithy_api.Types.timestamp option;
      [@ocaml.doc "The timestamp for an execution event."]
}
[@@ocaml.doc
  "Represents an event that occurred during a plan execution. These events provide a detailed \
   timeline of the execution process."]

type nonrec execution_event_list = execution_event list [@@ocaml.doc ""]

type nonrec list_plan_execution_events_response = {
  next_token : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc
        "Specifies that you want to receive the next page of results. Valid only if you received a \
         {!type-list_plan_execution_events_response.next_token} response in the previous request. \
         If you did, it indicates that more output is available. Set this parameter to the value \
         provided by the previous call's {!type-list_plan_execution_events_response.next_token} \
         response to request the next page of results."]
  items : execution_event_list option; [@ocaml.doc "The items in the plan execution event."]
}
[@@ocaml.doc ""]

type nonrec list_execution_events_max_results = int [@@ocaml.doc ""]

type nonrec list_plan_execution_events_request = {
  name : step_name option; [@ocaml.doc "The name of the plan execution event."]
  next_token : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc
        "Specifies that you want to receive the next page of results. Valid only if you received a \
         {!type-list_plan_execution_events_request.next_token} response in the previous request. \
         If you did, it indicates that more output is available. Set this parameter to the value \
         provided by the previous call's {!type-list_plan_execution_events_request.next_token} \
         response to request the next page of results."]
  max_results : list_execution_events_max_results option;
      [@ocaml.doc "The number of objects that you want to return with this call."]
  execution_id : execution_id; [@ocaml.doc "The execution identifier of a plan execution."]
  plan_arn : plan_arn; [@ocaml.doc "The Amazon Resource Name (ARN) of the plan."]
}
[@@ocaml.doc ""]

type nonrec get_plan_response = {
  plan : plan option; [@ocaml.doc "The detailed information about the requested Region switch plan."]
}
[@@ocaml.doc ""]

type nonrec get_plan_request = {
  arn : plan_arn; [@ocaml.doc "The Amazon Resource Name (ARN) of the plan."]
}
[@@ocaml.doc ""]

type nonrec get_plan_in_region_response = {
  plan : plan option; [@ocaml.doc "The details of the Region switch plan."]
}
[@@ocaml.doc ""]

type nonrec get_plan_in_region_request = {
  arn : plan_arn; [@ocaml.doc "The Amazon Resource Name (ARN) of the plan in Region."]
}
[@@ocaml.doc ""]

type nonrec get_plan_execution_step_states_max_results = int [@@ocaml.doc ""]

type nonrec generated_report = {
  report_output : report_output option;
      [@ocaml.doc "The output location or cause of a failure in report generation."]
  report_generation_time : Smaws_Lib.Smithy_api.Types.timestamp option;
      [@ocaml.doc "The timestamp when the report was generated."]
}
[@@ocaml.doc "Information about a generated execution report."]

type nonrec generated_report_details = generated_report list [@@ocaml.doc ""]

type nonrec get_plan_execution_response = {
  next_token : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc
        "Specifies that you want to receive the next page of results. Valid only if you received a \
         {!type-get_plan_execution_response.next_token} response in the previous request. If you \
         did, it indicates that more output is available. Set this parameter to the value provided \
         by the previous call's {!type-get_plan_execution_response.next_token} response to request \
         the next page of results."]
  generated_report_details : generated_report_details option;
      [@ocaml.doc
        "Information about the location of a generated report, or the cause of its failure."]
  actual_recovery_time : duration option;
      [@ocaml.doc
        "The actual recovery time that Region switch calculates for a plan execution. Actual \
         recovery time includes the time for the plan to run added to the time elapsed until the \
         application health alarms that you've specified are healthy again."]
  plan : plan option; [@ocaml.doc "The details of the Region switch plan."]
  step_states : step_states option; [@ocaml.doc "The states of the steps in the plan execution."]
  recovery_execution_id : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc
        "The unique identifier of the most recent recovery execution. Required when starting a \
         post-recovery execution."]
  execution_region : Smaws_Lib.Smithy_api.Types.string_;
      [@ocaml.doc "The Amazon Web Services Region for a plan execution."]
  execution_action : execution_action;
      [@ocaml.doc
        "The plan execution action. Valid values are [activate], to activate an Amazon Web \
         Services Region, or [deactivate], to deactivate a Region."]
  execution_state : execution_state;
      [@ocaml.doc
        "The plan execution state. Provides the state of a plan execution, for example, In \
         Progress or Paused by Operator."]
  mode : execution_mode;
      [@ocaml.doc
        "The plan execution mode. Valid values are [graceful], for graceful executions, or \
         [ungraceful], for ungraceful executions."]
  end_time : Smaws_Lib.Smithy_api.Types.timestamp option;
      [@ocaml.doc "The time (UTC) when the plan execution ended."]
  start_time : Smaws_Lib.Smithy_api.Types.timestamp;
      [@ocaml.doc "The time (UTC) when the plan execution started."]
  comment : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "A comment included on the plan execution."]
  updated_at : Smaws_Lib.Smithy_api.Types.timestamp option;
      [@ocaml.doc "The timestamp when the plan execution was last updated."]
  version : Smaws_Lib.Smithy_api.Types.string_ option; [@ocaml.doc "The version for the plan."]
  execution_id : execution_id; [@ocaml.doc "The execution identifier of a plan execution."]
  plan_arn : plan_arn; [@ocaml.doc "The Amazon Resource Name (ARN) of the plan."]
}
[@@ocaml.doc ""]

type nonrec get_plan_execution_request = {
  next_token : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc
        "Specifies that you want to receive the next page of results. Valid only if you received a \
         {!type-get_plan_execution_request.next_token} response in the previous request. If you \
         did, it indicates that more output is available. Set this parameter to the value provided \
         by the previous call's {!type-get_plan_execution_request.next_token} response to request \
         the next page of results."]
  max_results : get_plan_execution_step_states_max_results option;
      [@ocaml.doc "The number of objects that you want to return with this call."]
  execution_id : execution_id; [@ocaml.doc "The execution identifier of a plan execution."]
  plan_arn : plan_arn;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the plan with the execution to retrieve."]
}
[@@ocaml.doc ""]

type nonrec evaluation_status =
  | UNKNOWN [@ocaml.doc ""]
  | PENDING_EVALUATION [@ocaml.doc ""]
  | ACTION_REQUIRED [@ocaml.doc ""]
  | PASSED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec get_plan_evaluation_status_response = {
  next_token : next_token option;
      [@ocaml.doc
        "Specifies that you want to receive the next page of results. Valid only if you received a \
         {!type-get_plan_evaluation_status_response.next_token} response in the previous request. \
         If you did, it indicates that more output is available. Set this parameter to the value \
         provided by the previous call's {!type-get_plan_evaluation_status_response.next_token} \
         response to request the next page of results."]
  warnings : plan_warnings option; [@ocaml.doc "The current evaluation warnings for the plan."]
  evaluation_state : evaluation_status option; [@ocaml.doc "The evaluation state for the plan."]
  region : region option; [@ocaml.doc "The Amazon Web Services Region for the plan."]
  last_evaluated_version : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The version of the last evaluation of the plan."]
  last_evaluation_time : Smaws_Lib.Smithy_api.Types.timestamp option;
      [@ocaml.doc "The time of the last time that Region switch ran an evaluation of the plan."]
  plan_arn : plan_arn; [@ocaml.doc "The Amazon Resource Name (ARN) of the plan."]
}
[@@ocaml.doc ""]

type nonrec get_plan_evaluation_status_request = {
  next_token : next_token option;
      [@ocaml.doc
        "Specifies that you want to receive the next page of results. Valid only if you received a \
         {!type-get_plan_evaluation_status_request.next_token} response in the previous request. \
         If you did, it indicates that more output is available. Set this parameter to the value \
         provided by the previous call's {!type-get_plan_evaluation_status_request.next_token} \
         response to request the next page of results."]
  max_results : max_results option;
      [@ocaml.doc "The number of objects that you want to return with this call."]
  plan_arn : plan_arn;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the Region switch plan to retrieve evaluation status \
         for."]
}
[@@ocaml.doc ""]

type nonrec delete_plan_response = unit [@@ocaml.doc ""]

type nonrec delete_plan_request = {
  arn : plan_arn; [@ocaml.doc "The Amazon Resource Name (ARN) of the plan."]
}
[@@ocaml.doc ""]

type nonrec create_plan_response = {
  plan : plan option; [@ocaml.doc "The details of the created Region switch plan."]
}
[@@ocaml.doc ""]

type nonrec create_plan_request = {
  tags : tags option; [@ocaml.doc "The tags to apply to the Region switch plan."]
  primary_region : region option;
      [@ocaml.doc
        "The primary Amazon Web Services Region for the application. This is the Region where the \
         application normally runs before any Region switch occurs."]
  recovery_approach : recovery_approach;
      [@ocaml.doc
        "The recovery approach for a Region switch plan, which can be active/active (activeActive) \
         or active/passive (activePassive)."]
  regions : region_list;
      [@ocaml.doc
        "An array that specifies the Amazon Web Services Regions for a Region switch plan. Specify \
         two Regions."]
  name : plan_name; [@ocaml.doc "The name of a Region switch plan."]
  report_configuration : report_configuration option; [@ocaml.doc ""]
  triggers : trigger_list option; [@ocaml.doc "The triggers associated with a Region switch plan."]
  associated_alarms : associated_alarm_map option;
      [@ocaml.doc "The alarms associated with a Region switch plan."]
  recovery_time_objective_minutes : Smaws_Lib.Smithy_api.Types.integer option;
      [@ocaml.doc
        "Optionally, you can specify an recovery time objective for a Region switch plan, in \
         minutes."]
  execution_role : iam_role_arn;
      [@ocaml.doc "An execution role is a way to categorize a Region switch plan."]
  workflows : workflow_list; [@ocaml.doc "An array of workflows included in a Region switch plan."]
  description : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The description of a Region switch plan."]
}
[@@ocaml.doc ""]

type nonrec cancel_plan_execution_response = unit [@@ocaml.doc ""]

type nonrec cancel_plan_execution_request = {
  comment : execution_comment option;
      [@ocaml.doc "A comment that you can enter about canceling a plan execution step."]
  execution_id : execution_id; [@ocaml.doc "The execution identifier of a plan execution."]
  plan_arn : plan_arn; [@ocaml.doc "The Amazon Resource Name (ARN) of the plan."]
}
[@@ocaml.doc ""]

type nonrec approve_plan_execution_step_response = unit [@@ocaml.doc ""]

type nonrec approval = DECLINE [@ocaml.doc ""] | APPROVE [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec approve_plan_execution_step_request = {
  comment : execution_comment option;
      [@ocaml.doc "A comment that you can enter about a plan execution."]
  approval : approval; [@ocaml.doc "The status of approval for a plan execution step."]
  step_name : step_name; [@ocaml.doc "The name of a step in a plan execution."]
  execution_id : execution_id; [@ocaml.doc "The execution identifier of a plan execution."]
  plan_arn : plan_arn; [@ocaml.doc "The Amazon Resource Name (ARN) of the plan."]
}
[@@ocaml.doc ""]
