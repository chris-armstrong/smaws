type nonrec usage = {
  unit_ : Smaws_Lib.Smithy_api.Types.string_ option; [@ocaml.doc "The usage unit."]
  product_code : Smaws_Lib.Smithy_api.Types.string_ option; [@ocaml.doc "The product code."]
  operation : Smaws_Lib.Smithy_api.Types.string_ option; [@ocaml.doc "The operation value."]
  usage_amount : Smaws_Lib.Smithy_api.Types.double option; [@ocaml.doc "The usage amount."]
  usage_type : Smaws_Lib.Smithy_api.Types.string_ option; [@ocaml.doc "The usage type."]
}
[@@ocaml.doc "Details about the usage."]

type nonrec usage_list = usage list [@@ocaml.doc ""]

type nonrec estimated_discounts = {
  other_discount : Smaws_Lib.Smithy_api.Types.double option;
      [@ocaml.doc
        "Estimated other discounts include all discounts that are not itemized. Itemized discounts \
         include [reservedInstanceDiscount] and \
         {!type-estimated_discounts.savings_plans_discount}."]
  reserved_instances_discount : Smaws_Lib.Smithy_api.Types.double option;
      [@ocaml.doc "Estimated reserved instance discounts."]
  savings_plans_discount : Smaws_Lib.Smithy_api.Types.double option;
      [@ocaml.doc "Estimated Savings Plans discounts."]
}
[@@ocaml.doc
  "Estimated discount details of the current and recommended resource configuration for a \
   recommendation."]

type nonrec resource_pricing = {
  estimated_cost_after_discounts : Smaws_Lib.Smithy_api.Types.double option;
      [@ocaml.doc
        "The savings estimate incorporating all discounts with Amazon Web Services, such as \
         Reserved Instances and Savings Plans."]
  estimated_discounts : estimated_discounts option;
      [@ocaml.doc "The estimated discounts for a recommendation."]
  estimated_net_unused_amortized_commitments : Smaws_Lib.Smithy_api.Types.double option;
      [@ocaml.doc "The estimated net unused amortized commitment for the recommendation."]
  estimated_cost_before_discounts : Smaws_Lib.Smithy_api.Types.double option;
      [@ocaml.doc
        "The savings estimate using Amazon Web Services public pricing without incorporating any \
         discounts."]
}
[@@ocaml.doc "Contains pricing information about the specified resource."]

type nonrec resource_cost_calculation = {
  pricing : resource_pricing option; [@ocaml.doc "Pricing details of the resource recommendation."]
  usages : usage_list option; [@ocaml.doc "Usage details of the resource recommendation."]
}
[@@ocaml.doc "Cost impact of the resource recommendation."]

type nonrec work_spaces = { cost_calculation : resource_cost_calculation option [@ocaml.doc ""] }
[@@ocaml.doc "The WorkSpaces recommendation details."]

type nonrec validation_exception_reason =
  | OTHER [@ocaml.doc ""]
  | FIELD_VALIDATION_FAILED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec validation_exception_detail = {
  message : Smaws_Lib.Smithy_api.Types.string_;
      [@ocaml.doc "A message with the reason for the validation exception error."]
  field_name : Smaws_Lib.Smithy_api.Types.string_;
      [@ocaml.doc "The field name where the invalid entry was detected."]
}
[@@ocaml.doc
  "The input failed to meet the constraints specified by the Amazon Web Services service in a \
   specified field."]

type nonrec validation_exception_details = validation_exception_detail list [@@ocaml.doc ""]

type nonrec validation_exception = {
  fields : validation_exception_details option; [@ocaml.doc "The list of fields that are invalid."]
  reason : validation_exception_reason option;
      [@ocaml.doc "The reason for the validation exception."]
  message : Smaws_Lib.Smithy_api.Types.string_; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The input fails to satisfy the constraints specified by an Amazon Web Services service."]

type nonrec savings_estimation_mode =
  | AFTER_DISCOUNTS [@ocaml.doc ""]
  | BEFORE_DISCOUNTS [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec member_account_discount_visibility = NONE [@ocaml.doc ""] | ALL [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec term = THREE_YEARS [@ocaml.doc ""] | ONE_YEAR [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec payment_option =
  | NO_UPFRONT [@ocaml.doc ""]
  | PARTIAL_UPFRONT [@ocaml.doc ""]
  | ALL_UPFRONT [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec preferred_commitment = {
  payment_option : payment_option option;
      [@ocaml.doc
        "The preferred upfront payment structure for commitments. If the value is null, it will \
         default to [AllUpfront] (highest savings) where applicable."]
  term : term option;
      [@ocaml.doc
        "The preferred length of the commitment period. If the value is null, it will default to \
         [ThreeYears] (highest savings) where applicable."]
}
[@@ocaml.doc
  "The preferred configuration for Reserved Instances and Savings Plans commitment-based \
   discounts, consisting of a payment option and a commitment duration."]

type nonrec update_preferences_response = {
  preferred_commitment : preferred_commitment option;
      [@ocaml.doc
        "Shows the updated preferences for how Reserved Instances and Savings Plans cost-saving \
         opportunities are prioritized in terms of payment option and term length."]
  member_account_discount_visibility : member_account_discount_visibility option;
      [@ocaml.doc "Shows the status of the \"member account discount visibility\" preference."]
  savings_estimation_mode : savings_estimation_mode option;
      [@ocaml.doc "Shows the status of the \"savings estimation mode\" preference."]
}
[@@ocaml.doc ""]

type nonrec update_preferences_request = {
  preferred_commitment : preferred_commitment option;
      [@ocaml.doc
        "Sets the preferences for how Reserved Instances and Savings Plans cost-saving \
         opportunities are prioritized in terms of payment option and term length."]
  member_account_discount_visibility : member_account_discount_visibility option;
      [@ocaml.doc "Sets the \"member account discount visibility\" preference."]
  savings_estimation_mode : savings_estimation_mode option;
      [@ocaml.doc "Sets the \"savings estimation mode\" preference."]
}
[@@ocaml.doc ""]

type nonrec throttling_exception = {
  message : Smaws_Lib.Smithy_api.Types.string_ option; [@ocaml.doc ""]
}
[@@ocaml.doc "The request was denied due to request throttling."]

type nonrec internal_server_exception = {
  message : Smaws_Lib.Smithy_api.Types.string_; [@ocaml.doc ""]
}
[@@ocaml.doc
  "An error on the server occurred during the processing of your request. Try again later."]

type nonrec access_denied_exception = {
  message : Smaws_Lib.Smithy_api.Types.string_; [@ocaml.doc ""]
}
[@@ocaml.doc "You are not authorized to use this operation with the given parameters."]

type nonrec update_enrollment_status_response = {
  status : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The enrollment status of the account."]
}
[@@ocaml.doc ""]

type nonrec enrollment_status = INACTIVE [@ocaml.doc ""] | ACTIVE [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec update_enrollment_status_request = {
  include_member_accounts : Smaws_Lib.Smithy_api.Types.boolean_ option;
      [@ocaml.doc
        "Indicates whether to enroll member accounts of the organization if the account is the \
         management account or delegated administrator."]
  status : enrollment_status; [@ocaml.doc "Sets the account status."]
}
[@@ocaml.doc ""]

type nonrec time_period = {
  end_ : Smaws_Lib.Smithy_api.Types.string_;
      [@ocaml.doc
        "The end of the time period (exclusive). Specify the date in ISO 8601 format, such as \
         2024-12-31."]
  start : Smaws_Lib.Smithy_api.Types.string_;
      [@ocaml.doc
        "The beginning of the time period (inclusive). Specify the date in ISO 8601 format, such \
         as 2024-01-01."]
}
[@@ocaml.doc
  "Specifies a date range for retrieving efficiency metrics. The start date is inclusive and the \
   end date is exclusive."]

type nonrec tag = {
  value : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The value that's associated with the tag."]
  key : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The key that's associated with the tag."]
}
[@@ocaml.doc "The tag structure that contains a tag key and value."]

type nonrec tag_list = tag list [@@ocaml.doc ""]

type nonrec summary_metrics_result = {
  savings_percentage : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc
        "The savings percentage based on your Amazon Web Services spend over the past 30 days.\n\n\
        \  Savings percentage is only supported when filtering by Region, account ID, or tags."]
}
[@@ocaml.doc
  "The results or descriptions for the additional metrics, based on whether the metrics were or \
   were not requested."]

type nonrec summary_metrics = SAVINGS_PERCENTAGE [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec summary_metrics_list = summary_metrics list [@@ocaml.doc ""]

type nonrec storage_configuration = {
  size_in_gb : Smaws_Lib.Smithy_api.Types.double option; [@ocaml.doc "The storage volume."]
  type_ : Smaws_Lib.Smithy_api.Types.string_ option; [@ocaml.doc "The storage type."]
}
[@@ocaml.doc "The storage configuration used for recommendations."]

type nonrec source = COST_EXPLORER [@ocaml.doc ""] | COMPUTE_OPTIMIZER [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec savings_plans_pricing = {
  estimated_on_demand_cost : Smaws_Lib.Smithy_api.Types.double option;
      [@ocaml.doc "Estimated On-Demand cost you will pay after buying the Savings Plans."]
  savings_percentage : Smaws_Lib.Smithy_api.Types.double option;
      [@ocaml.doc
        "Estimated savings as a percentage of your overall costs after buying the Savings Plans."]
  estimated_monthly_commitment : Smaws_Lib.Smithy_api.Types.double option;
      [@ocaml.doc "Estimated monthly commitment for the Savings Plans."]
  monthly_savings_plans_eligible_cost : Smaws_Lib.Smithy_api.Types.double option;
      [@ocaml.doc "The cost of paying for the recommended Savings Plans monthly."]
}
[@@ocaml.doc "Pricing information about a Savings Plans."]

type nonrec savings_plans_cost_calculation = {
  pricing : savings_plans_pricing option;
      [@ocaml.doc "Pricing details of the purchase recommendation."]
}
[@@ocaml.doc "Cost impact of the purchase recommendation."]

type nonrec sage_maker_savings_plans_configuration = {
  hourly_commitment : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The hourly commitment for the Savings Plans type."]
  payment_option : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The payment option for the commitment."]
  term : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The Savings Plans recommendation term in years."]
  account_scope : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The account scope for which you want recommendations."]
}
[@@ocaml.doc "The SageMaker Savings Plans configuration used for recommendations."]

type nonrec sage_maker_savings_plans = {
  cost_calculation : savings_plans_cost_calculation option;
      [@ocaml.doc "Cost impact of the Savings Plans purchase recommendation."]
  configuration : sage_maker_savings_plans_configuration option;
      [@ocaml.doc "The SageMaker Savings Plans configuration used for recommendations."]
}
[@@ocaml.doc "The SageMaker Savings Plans recommendation details."]

type nonrec sage_maker_endpoint = {
  cost_calculation : resource_cost_calculation option; [@ocaml.doc ""]
}
[@@ocaml.doc "The SageMaker endpoint recommendation details."]

type nonrec resource_type =
  | SAGE_MAKER_ENDPOINT [@ocaml.doc ""]
  | WORK_SPACES [@ocaml.doc ""]
  | DOCUMENT_DB_CLUSTER [@ocaml.doc ""]
  | MEMORY_DB_CLUSTER [@ocaml.doc ""]
  | ELASTI_CACHE_CLUSTER [@ocaml.doc ""]
  | DYNAMO_DB_TABLE [@ocaml.doc ""]
  | NAT_GATEWAY [@ocaml.doc ""]
  | MEMORY_DB_RESERVED_INSTANCES [@ocaml.doc ""]
  | DYNAMO_DB_RESERVED_CAPACITY [@ocaml.doc ""]
  | AURORA_DB_CLUSTER_STORAGE [@ocaml.doc ""]
  | RDS_DB_INSTANCE [@ocaml.doc ""]
  | RDS_DB_INSTANCE_STORAGE [@ocaml.doc ""]
  | ELASTI_CACHE_RESERVED_INSTANCES [@ocaml.doc ""]
  | REDSHIFT_RESERVED_INSTANCES [@ocaml.doc ""]
  | OPEN_SEARCH_RESERVED_INSTANCES [@ocaml.doc ""]
  | RDS_RESERVED_INSTANCES [@ocaml.doc ""]
  | EC2_RESERVED_INSTANCES [@ocaml.doc ""]
  | SAGE_MAKER_SAVINGS_PLANS [@ocaml.doc ""]
  | COMPUTE_SAVINGS_PLANS [@ocaml.doc ""]
  | EC2_INSTANCE_SAVINGS_PLANS [@ocaml.doc ""]
  | EC2_AUTO_SCALING_GROUP [@ocaml.doc ""]
  | ECS_SERVICE [@ocaml.doc ""]
  | EBS_VOLUME [@ocaml.doc ""]
  | LAMBDA_FUNCTION [@ocaml.doc ""]
  | EC2_INSTANCE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec resource_type_list = resource_type list [@@ocaml.doc ""]

type nonrec resource_not_found_exception = {
  resource_id : Smaws_Lib.Smithy_api.Types.string_;
      [@ocaml.doc "The identifier of the resource that was not found."]
  message : Smaws_Lib.Smithy_api.Types.string_; [@ocaml.doc ""]
}
[@@ocaml.doc "The specified Amazon Resource Name (ARN) in the request doesn't exist."]

type nonrec resource_id_list = Smaws_Lib.Smithy_api.Types.string_ list [@@ocaml.doc ""]

type nonrec compute_configuration = {
  platform : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc
        "The platform of the resource. The platform is the specific combination of operating \
         system, license model, and software on an instance."]
  architecture : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The architecture of the resource."]
  memory_size_in_m_b : Smaws_Lib.Smithy_api.Types.integer option;
      [@ocaml.doc "The memory size of the resource."]
  v_cpu : Smaws_Lib.Smithy_api.Types.double option;
      [@ocaml.doc "The number of vCPU cores in the resource."]
}
[@@ocaml.doc
  "Describes the performance configuration for compute services such as Amazon EC2, Lambda, and \
   ECS."]

type nonrec lambda_function_configuration = {
  compute : compute_configuration option; [@ocaml.doc "Details about the compute configuration."]
}
[@@ocaml.doc "The Lambda function configuration used for recommendations."]

type nonrec lambda_function = {
  cost_calculation : resource_cost_calculation option;
      [@ocaml.doc "Cost impact of the recommendation."]
  configuration : lambda_function_configuration option;
      [@ocaml.doc "The Lambda function configuration used for recommendations."]
}
[@@ocaml.doc "The Lambda function recommendation details."]

type nonrec ecs_service_configuration = {
  compute : compute_configuration option; [@ocaml.doc "Details about the compute configuration."]
}
[@@ocaml.doc "The ECS service configuration used for recommendations."]

type nonrec ecs_service = {
  cost_calculation : resource_cost_calculation option;
      [@ocaml.doc "Cost impact of the recommendation."]
  configuration : ecs_service_configuration option;
      [@ocaml.doc "The ECS service configuration used for recommendations."]
}
[@@ocaml.doc "The ECS service recommendation details."]

type nonrec instance_configuration = {
  type_ : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The instance type of the configuration."]
}
[@@ocaml.doc "The instance configuration used for recommendations."]

type nonrec ec2_instance_configuration = {
  instance : instance_configuration option; [@ocaml.doc "Details about the instance."]
}
[@@ocaml.doc "The EC2 instance configuration used for recommendations."]

type nonrec ec2_instance = {
  cost_calculation : resource_cost_calculation option;
      [@ocaml.doc "Cost impact of the recommendation."]
  configuration : ec2_instance_configuration option;
      [@ocaml.doc "The EC2 instance configuration used for recommendations."]
}
[@@ocaml.doc
  "Describes the EC2 instance configuration of the current and recommended resource configuration \
   for a recommendation."]

type nonrec block_storage_performance_configuration = {
  throughput : Smaws_Lib.Smithy_api.Types.double option;
      [@ocaml.doc "The throughput that the volume supports."]
  iops : Smaws_Lib.Smithy_api.Types.double option;
      [@ocaml.doc "The number of I/O operations per second."]
}
[@@ocaml.doc
  "Describes the Amazon Elastic Block Store performance configuration of the current and \
   recommended resource configuration for a recommendation."]

type nonrec ebs_volume_configuration = {
  attachment_state : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The Amazon Elastic Block Store attachment state."]
  performance : block_storage_performance_configuration option;
      [@ocaml.doc "The Amazon Elastic Block Store performance configuration."]
  storage : storage_configuration option;
      [@ocaml.doc "The disk storage of the Amazon Elastic Block Store volume."]
}
[@@ocaml.doc "The Amazon Elastic Block Store volume configuration used for recommendations."]

type nonrec ebs_volume = {
  cost_calculation : resource_cost_calculation option;
      [@ocaml.doc "Cost impact of the recommendation."]
  configuration : ebs_volume_configuration option;
      [@ocaml.doc "The Amazon Elastic Block Store volume configuration used for recommendations."]
}
[@@ocaml.doc
  "Describes the Amazon Elastic Block Store volume configuration of the current and recommended \
   resource configuration for a recommendation."]

type nonrec mixed_instance_configuration = {
  type_ : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The instance type of the configuration."]
}
[@@ocaml.doc "The configuration for the EC2 Auto Scaling group with mixed instance types."]

type nonrec mixed_instance_configuration_list = mixed_instance_configuration list [@@ocaml.doc ""]

type nonrec ec2_auto_scaling_group_type =
  | MIXED_INSTANCE_TYPES [@ocaml.doc ""]
  | SINGLE_INSTANCE_TYPE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec allocation_strategy = LOWEST_PRICE [@ocaml.doc ""] | PRIORITIZED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec ec2_auto_scaling_group_configuration = {
  allocation_strategy : allocation_strategy option;
      [@ocaml.doc
        "The strategy used for allocating instances, based on a predefined priority order or based \
         on the lowest available price."]
  type_ : ec2_auto_scaling_group_type option;
      [@ocaml.doc
        "The type of EC2 Auto Scaling group, showing whether it consists of a single instance type \
         or mixed instance types."]
  mixed_instances : mixed_instance_configuration_list option;
      [@ocaml.doc
        "A list of instance types for an EC2 Auto Scaling group with mixed instance types."]
  instance : instance_configuration option;
      [@ocaml.doc
        "Details about the instance for the EC2 Auto Scaling group with a single instance type."]
}
[@@ocaml.doc "The EC2 Auto Scaling group configuration used for recommendations."]

type nonrec ec2_auto_scaling_group = {
  cost_calculation : resource_cost_calculation option;
      [@ocaml.doc "Cost impact of the recommendation."]
  configuration : ec2_auto_scaling_group_configuration option;
      [@ocaml.doc "The EC2 Auto Scaling group configuration used for recommendations."]
}
[@@ocaml.doc "The EC2 Auto Scaling group recommendation details."]

type nonrec ec2_reserved_instances_configuration = {
  size_flex_eligible : Smaws_Lib.Smithy_api.Types.boolean_ option;
      [@ocaml.doc "Determines whether the recommendation is size flexible."]
  tenancy : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "Determines whether the recommended reservation is dedicated or shared."]
  platform : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc
        "The platform of the recommended reservation. The platform is the specific combination of \
         operating system, license model, and software on an instance."]
  current_generation : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "Determines whether the recommendation is for a current generation instance."]
  instance_type : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The type of instance that Amazon Web Services recommends."]
  instance_family : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The instance family of the recommended reservation."]
  offering_class : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc
        "Indicates whether the recommendation is for standard or convertible reservations."]
  number_of_instances_to_purchase : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The number of instances that Amazon Web Services recommends that you purchase."]
  normalized_units_to_purchase : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc
        "The number of normalized units that Amazon Web Services recommends that you purchase."]
  monthly_recurring_cost : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "How much purchasing these reserved instances costs you on a monthly basis."]
  upfront_cost : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "How much purchasing this instance costs you upfront."]
  reserved_instances_region : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The Amazon Web Services Region of the commitment."]
  payment_option : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The payment option for the commitment."]
  term : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The reserved instances recommendation term in years."]
  service : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The service for which you want recommendations."]
  account_scope : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The account scope for which you want recommendations."]
}
[@@ocaml.doc "The EC2 reserved instances configuration used for recommendations."]

type nonrec reserved_instances_pricing = {
  estimated_monthly_amortized_reservation_cost : Smaws_Lib.Smithy_api.Types.double option;
      [@ocaml.doc
        "The estimated cost of your recurring monthly fees for the recommended reserved instance \
         across the month."]
  savings_percentage : Smaws_Lib.Smithy_api.Types.double option;
      [@ocaml.doc
        "The savings percentage relative to the total On-Demand costs that are associated with \
         this instance."]
  monthly_reservation_eligible_cost : Smaws_Lib.Smithy_api.Types.double option;
      [@ocaml.doc "The cost of paying for the recommended reserved instance monthly."]
  estimated_on_demand_cost : Smaws_Lib.Smithy_api.Types.double option;
      [@ocaml.doc
        "The remaining On-Demand cost estimated to not be covered by the recommended reserved \
         instance, over the length of the lookback period."]
}
[@@ocaml.doc "Pricing details for your recommended reserved instance."]

type nonrec reserved_instances_cost_calculation = {
  pricing : reserved_instances_pricing option;
      [@ocaml.doc "Pricing details of the purchase recommendation."]
}
[@@ocaml.doc "Cost impact of the purchase recommendation."]

type nonrec ec2_reserved_instances = {
  cost_calculation : reserved_instances_cost_calculation option;
      [@ocaml.doc "Cost impact of the purchase recommendation."]
  configuration : ec2_reserved_instances_configuration option;
      [@ocaml.doc "The EC2 reserved instances configuration used for recommendations."]
}
[@@ocaml.doc "The EC2 reserved instances recommendation details."]

type nonrec rds_reserved_instances_configuration = {
  deployment_option : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc
        "Determines whether the recommendation is for a reservation in a single Availability Zone \
         or a reservation with a backup in a second Availability Zone."]
  database_engine : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The database engine that the recommended reservation supports."]
  database_edition : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The database edition that the recommended reservation supports."]
  license_model : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The license model that the recommended reservation supports."]
  current_generation : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "Determines whether the recommendation is for a current generation instance."]
  size_flex_eligible : Smaws_Lib.Smithy_api.Types.boolean_ option;
      [@ocaml.doc "Determines whether the recommendation is size flexible."]
  instance_type : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The type of instance that Amazon Web Services recommends."]
  instance_family : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The instance family of the recommended reservation."]
  number_of_instances_to_purchase : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The number of instances that Amazon Web Services recommends that you purchase."]
  normalized_units_to_purchase : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc
        "The number of normalized units that Amazon Web Services recommends that you purchase."]
  monthly_recurring_cost : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "How much purchasing this instance costs you on a monthly basis."]
  upfront_cost : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "How much purchasing this instance costs you upfront."]
  reserved_instances_region : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The Amazon Web Services Region of the commitment."]
  payment_option : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The payment option for the commitment."]
  term : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The reserved instances recommendation term in years."]
  service : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The service for which you want recommendations."]
  account_scope : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The account scope for which you want recommendations."]
}
[@@ocaml.doc "The RDS reserved instances configuration used for recommendations."]

type nonrec rds_reserved_instances = {
  cost_calculation : reserved_instances_cost_calculation option;
      [@ocaml.doc "Cost impact of the purchase recommendation."]
  configuration : rds_reserved_instances_configuration option;
      [@ocaml.doc "The RDS reserved instances configuration used for recommendations."]
}
[@@ocaml.doc "The RDS reserved instances recommendation details."]

type nonrec elasti_cache_reserved_instances_configuration = {
  size_flex_eligible : Smaws_Lib.Smithy_api.Types.boolean_ option;
      [@ocaml.doc "Determines whether the recommendation is size flexible."]
  current_generation : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "Determines whether the recommendation is for a current generation instance."]
  instance_type : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The type of instance that Amazon Web Services recommends."]
  instance_family : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The instance family of the recommended reservation."]
  number_of_instances_to_purchase : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The number of instances that Amazon Web Services recommends that you purchase."]
  normalized_units_to_purchase : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc
        "The number of normalized units that Amazon Web Services recommends that you purchase."]
  monthly_recurring_cost : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "How much purchasing these reserved instances costs you on a monthly basis."]
  upfront_cost : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "How much purchasing this instance costs you upfront."]
  reserved_instances_region : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The Amazon Web Services Region of the commitment."]
  payment_option : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The payment option for the commitment."]
  term : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The reserved instances recommendation term in years."]
  service : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The service for which you want recommendations."]
  account_scope : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The account scope for which you want recommendations."]
}
[@@ocaml.doc "The ElastiCache reserved instances configuration used for recommendations."]

type nonrec elasti_cache_reserved_instances = {
  cost_calculation : reserved_instances_cost_calculation option;
      [@ocaml.doc "Cost impact of the purchase recommendation."]
  configuration : elasti_cache_reserved_instances_configuration option;
      [@ocaml.doc "The ElastiCache reserved instances configuration used for recommendations."]
}
[@@ocaml.doc "The ElastiCache reserved instances recommendation details."]

type nonrec open_search_reserved_instances_configuration = {
  size_flex_eligible : Smaws_Lib.Smithy_api.Types.boolean_ option;
      [@ocaml.doc "Determines whether the recommendation is size flexible."]
  current_generation : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "Determines whether the recommendation is for a current generation instance."]
  instance_type : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The type of instance that Amazon Web Services recommends."]
  number_of_instances_to_purchase : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The number of instances that Amazon Web Services recommends that you purchase."]
  normalized_units_to_purchase : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc
        "The number of normalized units that Amazon Web Services recommends that you purchase."]
  monthly_recurring_cost : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "How much purchasing these reserved instances costs you on a monthly basis."]
  upfront_cost : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "How much purchasing this instance costs you upfront."]
  reserved_instances_region : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The Amazon Web Services Region of the commitment."]
  payment_option : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The payment option for the commitment."]
  term : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The reserved instances recommendation term in years."]
  service : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The service for which you want recommendations."]
  account_scope : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The account scope for which you want recommendations."]
}
[@@ocaml.doc "The OpenSearch reserved instances configuration used for recommendations."]

type nonrec open_search_reserved_instances = {
  cost_calculation : reserved_instances_cost_calculation option;
      [@ocaml.doc "Cost impact of the purchase recommendation."]
  configuration : open_search_reserved_instances_configuration option;
      [@ocaml.doc "The OpenSearch reserved instances configuration used for recommendations."]
}
[@@ocaml.doc "The OpenSearch reserved instances recommendation details."]

type nonrec redshift_reserved_instances_configuration = {
  current_generation : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "Determines whether the recommendation is for a current generation instance."]
  size_flex_eligible : Smaws_Lib.Smithy_api.Types.boolean_ option;
      [@ocaml.doc "Determines whether the recommendation is size flexible."]
  instance_type : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The type of instance that Amazon Web Services recommends."]
  instance_family : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The instance family of the recommended reservation."]
  number_of_instances_to_purchase : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The number of instances that Amazon Web Services recommends that you purchase."]
  normalized_units_to_purchase : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc
        "The number of normalized units that Amazon Web Services recommends that you purchase."]
  monthly_recurring_cost : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "How much purchasing these reserved instances costs you on a monthly basis."]
  upfront_cost : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "How much purchasing this instance costs you upfront."]
  reserved_instances_region : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The Amazon Web Services Region of the commitment."]
  payment_option : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The payment option for the commitment."]
  term : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The reserved instances recommendation term in years."]
  service : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The service for which you want recommendations."]
  account_scope : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The account scope for which you want recommendations."]
}
[@@ocaml.doc "The Redshift reserved instances configuration used for recommendations."]

type nonrec redshift_reserved_instances = {
  cost_calculation : reserved_instances_cost_calculation option;
      [@ocaml.doc "Cost impact of the purchase recommendation."]
  configuration : redshift_reserved_instances_configuration option;
      [@ocaml.doc "The Redshift reserved instances configuration used for recommendations."]
}
[@@ocaml.doc "The Redshift reserved instances recommendation details."]

type nonrec ec2_instance_savings_plans_configuration = {
  savings_plans_region : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The Amazon Web Services Region of the commitment."]
  instance_family : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The instance family of the recommended Savings Plans."]
  hourly_commitment : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The hourly commitment for the Savings Plans type."]
  payment_option : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The payment option for the commitment."]
  term : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The Savings Plans recommendation term in years."]
  account_scope : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The account scope for which you want recommendations."]
}
[@@ocaml.doc "The EC2 instance Savings Plans configuration used for recommendations."]

type nonrec ec2_instance_savings_plans = {
  cost_calculation : savings_plans_cost_calculation option;
      [@ocaml.doc "Cost impact of the Savings Plans purchase recommendation."]
  configuration : ec2_instance_savings_plans_configuration option;
      [@ocaml.doc "The EC2 instance Savings Plans configuration used for recommendations."]
}
[@@ocaml.doc "The EC2 instance Savings Plans recommendation details."]

type nonrec compute_savings_plans_configuration = {
  hourly_commitment : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The hourly commitment for the Savings Plans type."]
  payment_option : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The payment option for the commitment."]
  term : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The Savings Plans recommendation term in years."]
  account_scope : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc
        "The account scope for which you want recommendations. Amazon Web Services calculates \
         recommendations including the management account and member accounts if the value is set \
         to [PAYER]. If the value is [LINKED], recommendations are calculated for individual \
         member accounts only."]
}
[@@ocaml.doc "The Compute Savings Plans configuration used for recommendations."]

type nonrec compute_savings_plans = {
  cost_calculation : savings_plans_cost_calculation option;
      [@ocaml.doc "Cost impact of the Savings Plans purchase recommendation."]
  configuration : compute_savings_plans_configuration option;
      [@ocaml.doc "Configuration details of the Compute Savings Plans to purchase."]
}
[@@ocaml.doc "The Compute Savings Plans recommendation details."]

type nonrec db_instance_configuration = {
  db_instance_class : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The DB instance class of the DB instance."]
}
[@@ocaml.doc "The DB instance configuration used for recommendations."]

type nonrec rds_db_instance_configuration = {
  instance : db_instance_configuration option;
      [@ocaml.doc "Details about the instance configuration."]
}
[@@ocaml.doc "The Amazon RDS DB instance configuration used for recommendations."]

type nonrec rds_db_instance = {
  cost_calculation : resource_cost_calculation option; [@ocaml.doc ""]
  configuration : rds_db_instance_configuration option;
      [@ocaml.doc "The Amazon RDS DB instance configuration used for recommendations."]
}
[@@ocaml.doc "Contains the details of an Amazon RDS DB instance."]

type nonrec rds_db_instance_storage_configuration = {
  storage_throughput : Smaws_Lib.Smithy_api.Types.double option;
      [@ocaml.doc "The storage throughput for the DB instance."]
  iops : Smaws_Lib.Smithy_api.Types.double option;
      [@ocaml.doc
        "The amount of Provisioned IOPS (input/output operations per second) to be initially \
         allocated for the DB instance."]
  allocated_storage_in_gb : Smaws_Lib.Smithy_api.Types.double option;
      [@ocaml.doc "The new amount of storage in GB to allocate for the DB instance."]
  storage_type : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The storage type to associate with the DB instance."]
}
[@@ocaml.doc "The Amazon RDS DB instance storage configuration used for recommendations."]

type nonrec rds_db_instance_storage = {
  cost_calculation : resource_cost_calculation option; [@ocaml.doc ""]
  configuration : rds_db_instance_storage_configuration option;
      [@ocaml.doc "The Amazon RDS DB instance storage configuration used for recommendations."]
}
[@@ocaml.doc "Contains the details of an Amazon RDS DB instance storage."]

type nonrec aurora_db_cluster_storage_configuration = {
  storage_type : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The storage type to associate with the Aurora DB cluster."]
}
[@@ocaml.doc "The Aurora DB cluster storage configuration used for recommendations."]

type nonrec aurora_db_cluster_storage = {
  cost_calculation : resource_cost_calculation option; [@ocaml.doc ""]
  configuration : aurora_db_cluster_storage_configuration option;
      [@ocaml.doc "The Aurora DB cluster storage configuration used for recommendations."]
}
[@@ocaml.doc "Contains the details of an Aurora DB cluster storage."]

type nonrec dynamo_db_reserved_capacity_configuration = {
  capacity_units : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The capacity unit of the recommended reservation."]
  number_of_capacity_units_to_purchase : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc
        "The number of reserved capacity units that Amazon Web Services recommends that you \
         purchase."]
  monthly_recurring_cost : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "How much purchasing this reserved capacity costs you on a monthly basis."]
  upfront_cost : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "How much purchasing this reserved capacity costs you upfront."]
  reserved_instances_region : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The Amazon Web Services Region of the commitment."]
  payment_option : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The payment option for the commitment."]
  term : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The reserved capacity recommendation term in years."]
  service : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The service for which you want recommendations."]
  account_scope : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The account scope for which you want recommendations."]
}
[@@ocaml.doc "The DynamoDB reserved capacity configuration used for recommendations."]

type nonrec dynamo_db_reserved_capacity = {
  cost_calculation : reserved_instances_cost_calculation option; [@ocaml.doc ""]
  configuration : dynamo_db_reserved_capacity_configuration option;
      [@ocaml.doc "The DynamoDB reserved capacity configuration used for recommendations."]
}
[@@ocaml.doc "The DynamoDB reserved capacity recommendation details."]

type nonrec memory_db_reserved_instances_configuration = {
  current_generation : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "Determines whether the recommendation is for a current generation instance."]
  size_flex_eligible : Smaws_Lib.Smithy_api.Types.boolean_ option;
      [@ocaml.doc "Determines whether the recommendation is size flexible."]
  instance_family : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The instance family of the recommended reservation."]
  instance_type : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The type of instance that Amazon Web Services recommends."]
  number_of_instances_to_purchase : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The number of instances that Amazon Web Services recommends that you purchase."]
  normalized_units_to_purchase : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc
        "The number of normalized units that Amazon Web Services recommends that you purchase."]
  monthly_recurring_cost : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "How much purchasing these reserved instances costs you on a monthly basis."]
  upfront_cost : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "How much purchasing these reserved instances costs you upfront."]
  reserved_instances_region : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The Amazon Web Services Region of the commitment."]
  payment_option : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The payment option for the commitment."]
  term : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The reserved instances recommendation term in years."]
  service : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The service for which you want recommendations."]
  account_scope : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The account scope for which you want recommendations."]
}
[@@ocaml.doc
  "The MemoryDB reserved instances configuration used for recommendations.\n\n\
  \  While the API reference uses \"MemoryDB reserved instances\", the user guide and other \
   documentation refer to them as \"MemoryDB reserved nodes\", as the terms are used \
   interchangeably."]

type nonrec memory_db_reserved_instances = {
  cost_calculation : reserved_instances_cost_calculation option; [@ocaml.doc ""]
  configuration : memory_db_reserved_instances_configuration option;
      [@ocaml.doc "The MemoryDB reserved instances configuration used for recommendations."]
}
[@@ocaml.doc
  "The MemoryDB reserved instances recommendation details.\n\n\
  \  While the API reference uses \"MemoryDB reserved instances\", the user guide and other \
   documentation refer to them as \"MemoryDB reserved nodes\", as the terms are used \
   interchangeably."]

type nonrec nat_gateway_configuration = {
  packets_in_from_destination : Smaws_Lib.Smithy_api.Types.long option;
      [@ocaml.doc "The number of packets received from the destination through the NAT Gateway."]
  packets_in_from_source : Smaws_Lib.Smithy_api.Types.long option;
      [@ocaml.doc "The number of packets received from the source through the NAT Gateway."]
  active_connection_count : Smaws_Lib.Smithy_api.Types.long option;
      [@ocaml.doc "The number of active connections through the NAT Gateway."]
}
[@@ocaml.doc "The NAT Gateway configuration used for recommendations."]

type nonrec nat_gateway = {
  cost_calculation : resource_cost_calculation option; [@ocaml.doc ""]
  configuration : nat_gateway_configuration option;
      [@ocaml.doc "The NAT Gateway configuration used for recommendations."]
}
[@@ocaml.doc "The NAT Gateway recommendation details."]

type nonrec dynamo_db_table = {
  cost_calculation : resource_cost_calculation option; [@ocaml.doc ""]
}
[@@ocaml.doc "The DynamoDB table recommendation details."]

type nonrec elasti_cache_cluster = {
  cost_calculation : resource_cost_calculation option; [@ocaml.doc ""]
}
[@@ocaml.doc "The ElastiCache cluster recommendation details."]

type nonrec memory_db_cluster = {
  cost_calculation : resource_cost_calculation option; [@ocaml.doc ""]
}
[@@ocaml.doc "The MemoryDB cluster recommendation details."]

type nonrec document_db_cluster = {
  cost_calculation : resource_cost_calculation option; [@ocaml.doc ""]
}
[@@ocaml.doc "The Amazon DocumentDB cluster recommendation details."]

type nonrec resource_details =
  | SageMakerEndpoint of sage_maker_endpoint
      [@ocaml.doc "The SageMaker endpoint recommendation details."]
  | WorkSpaces of work_spaces [@ocaml.doc "The WorkSpaces recommendation details."]
  | DocumentDbCluster of document_db_cluster
      [@ocaml.doc "The Amazon DocumentDB cluster recommendation details."]
  | MemoryDbCluster of memory_db_cluster [@ocaml.doc "The MemoryDB cluster recommendation details."]
  | ElastiCacheCluster of elasti_cache_cluster
      [@ocaml.doc "The ElastiCache cluster recommendation details."]
  | DynamoDbTable of dynamo_db_table [@ocaml.doc "The DynamoDB table recommendation details."]
  | NatGateway of nat_gateway [@ocaml.doc "The NAT Gateway recommendation details."]
  | MemoryDbReservedInstances of memory_db_reserved_instances
      [@ocaml.doc "The MemoryDB reserved instances recommendation details."]
  | DynamoDbReservedCapacity of dynamo_db_reserved_capacity
      [@ocaml.doc "The DynamoDB reserved capacity recommendation details."]
  | AuroraDbClusterStorage of aurora_db_cluster_storage
      [@ocaml.doc "The Aurora DB cluster storage recommendation details."]
  | RdsDbInstanceStorage of rds_db_instance_storage
      [@ocaml.doc "The DB instance storage recommendation details."]
  | RdsDbInstance of rds_db_instance [@ocaml.doc "The DB instance recommendation details."]
  | SageMakerSavingsPlans of sage_maker_savings_plans
      [@ocaml.doc "The SageMaker AI Savings Plans recommendation details."]
  | ComputeSavingsPlans of compute_savings_plans
      [@ocaml.doc "The Compute Savings Plans recommendation details."]
  | Ec2InstanceSavingsPlans of ec2_instance_savings_plans
      [@ocaml.doc "The EC2 instance Savings Plans recommendation details."]
  | RedshiftReservedInstances of redshift_reserved_instances
      [@ocaml.doc "The Redshift reserved instances recommendation details."]
  | OpenSearchReservedInstances of open_search_reserved_instances
      [@ocaml.doc "The OpenSearch reserved instances recommendation details."]
  | ElastiCacheReservedInstances of elasti_cache_reserved_instances
      [@ocaml.doc "The ElastiCache reserved instances recommendation details."]
  | RdsReservedInstances of rds_reserved_instances
      [@ocaml.doc "The RDS reserved instances recommendation details."]
  | Ec2ReservedInstances of ec2_reserved_instances
      [@ocaml.doc "The EC2 reserved instances recommendation details."]
  | Ec2AutoScalingGroup of ec2_auto_scaling_group
      [@ocaml.doc "The EC2 Auto Scaling group recommendation details."]
  | EbsVolume of ebs_volume
      [@ocaml.doc "The Amazon Elastic Block Store volume recommendation details."]
  | Ec2Instance of ec2_instance [@ocaml.doc "The EC2 instance recommendation details."]
  | EcsService of ecs_service [@ocaml.doc "The ECS service recommendation details."]
  | LambdaFunction of lambda_function [@ocaml.doc "The Lambda function recommendation details."]
[@@ocaml.doc "Contains detailed information about the specified resource."]

type nonrec resource_arn_list = Smaws_Lib.Smithy_api.Types.string_ list [@@ocaml.doc ""]

type nonrec region_list = Smaws_Lib.Smithy_api.Types.string_ list [@@ocaml.doc ""]

type nonrec recommendation_summary = {
  recommendation_count : Smaws_Lib.Smithy_api.Types.integer option;
      [@ocaml.doc "The total number of instance recommendations."]
  estimated_monthly_savings : Smaws_Lib.Smithy_api.Types.double option;
      [@ocaml.doc "The estimated total savings resulting from modifications, on a monthly basis."]
  group : Smaws_Lib.Smithy_api.Types.string_ option; [@ocaml.doc "The grouping of recommendations."]
}
[@@ocaml.doc
  "The summary of rightsizing recommendations, including de-duped savings from all types of \
   recommendations."]

type nonrec recommendation_summaries_list = recommendation_summary list [@@ocaml.doc ""]

type nonrec datetime = Smaws_Lib.CoreTypes.Timestamp.t [@@ocaml.doc ""]

type nonrec recommendation = {
  tags : tag_list option; [@ocaml.doc "A list of tags assigned to the recommendation."]
  source : source option; [@ocaml.doc "The source of the recommendation."]
  recommendation_lookback_period_in_days : Smaws_Lib.Smithy_api.Types.integer option;
      [@ocaml.doc "The lookback period that's used to generate the recommendation."]
  last_refresh_timestamp : datetime option;
      [@ocaml.doc "The time when the recommendation was last generated."]
  recommended_resource_summary : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "Describes the recommended resource."]
  current_resource_summary : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "Describes the current resource."]
  rollback_possible : Smaws_Lib.Smithy_api.Types.boolean_ option;
      [@ocaml.doc "Whether or not implementing the recommendation can be rolled back."]
  action_type : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The type of tasks that can be carried out by this action."]
  restart_needed : Smaws_Lib.Smithy_api.Types.boolean_ option;
      [@ocaml.doc "Whether or not implementing the recommendation requires a restart."]
  implementation_effort : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The effort required to implement the recommendation."]
  currency_code : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The currency code used for the recommendation."]
  estimated_monthly_cost : Smaws_Lib.Smithy_api.Types.double option;
      [@ocaml.doc
        "The estimated monthly cost of the current resource. For Reserved Instances and Savings \
         Plans, it refers to the cost for eligible usage."]
  estimated_savings_percentage : Smaws_Lib.Smithy_api.Types.double option;
      [@ocaml.doc
        "The estimated savings percentage relative to the total cost over the cost calculation \
         lookback period."]
  estimated_monthly_savings : Smaws_Lib.Smithy_api.Types.double option;
      [@ocaml.doc "The estimated monthly savings amount for the recommendation."]
  recommended_resource_type : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The recommended resource type."]
  current_resource_type : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The current resource type."]
  resource_arn : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The Amazon Resource Name (ARN) for the recommendation."]
  resource_id : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The resource ID for the recommendation."]
  region : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The Amazon Web Services Region of the resource."]
  account_id : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The account to which the recommendation applies."]
  recommendation_id : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The ID for the recommendation."]
}
[@@ocaml.doc "Describes a recommendation."]

type nonrec recommendation_list = recommendation list [@@ocaml.doc ""]

type nonrec recommendation_id_list = Smaws_Lib.Smithy_api.Types.string_ list [@@ocaml.doc ""]

type nonrec order = DESC [@ocaml.doc ""] | ASC [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec order_by = {
  order : order option; [@ocaml.doc "The order that's used to sort the data."]
  dimension : Smaws_Lib.Smithy_api.Types.string_ option; [@ocaml.doc "Sorts by dimension values."]
}
[@@ocaml.doc "Defines how rows will be sorted in the response."]

type nonrec metrics_by_time = {
  timestamp : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc
        "The timestamp for this data point. The format depends on the granularity: YYYY-MM-DD for \
         daily metrics, or YYYY-MM for monthly metrics."]
  spend : Smaws_Lib.Smithy_api.Types.double option;
      [@ocaml.doc "The total spending amount for this time period."]
  savings : Smaws_Lib.Smithy_api.Types.double option;
      [@ocaml.doc
        "The estimated savings amount for this time period, representing the potential cost \
         reduction achieved through optimization recommendations."]
  score : Smaws_Lib.Smithy_api.Types.double option;
      [@ocaml.doc
        "The efficiency score for this time period. The score represents a measure of how \
         effectively the cloud resources are being optimized, with higher scores indicating better \
         optimization performance."]
}
[@@ocaml.doc
  "Contains efficiency metrics for a specific point in time, including an efficiency score, \
   potential savings, optimizable spend, and timestamp."]

type nonrec metrics_by_time_list = metrics_by_time list [@@ocaml.doc ""]

type nonrec max_results = int [@@ocaml.doc ""]

type nonrec list_recommendations_response = {
  next_token : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The token to retrieve the next set of results."]
  items : recommendation_list option; [@ocaml.doc "List of all savings recommendations."]
}
[@@ocaml.doc ""]

type nonrec implementation_effort =
  | VERY_HIGH [@ocaml.doc ""]
  | HIGH [@ocaml.doc ""]
  | MEDIUM [@ocaml.doc ""]
  | LOW [@ocaml.doc ""]
  | VERY_LOW [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec implementation_effort_list = implementation_effort list [@@ocaml.doc ""]

type nonrec account_id = string [@@ocaml.doc ""]

type nonrec account_id_list = account_id list [@@ocaml.doc ""]

type nonrec action_type =
  | SCALE_IN [@ocaml.doc ""]
  | DELETE [@ocaml.doc ""]
  | MIGRATE_TO_GRAVITON [@ocaml.doc ""]
  | PURCHASE_RESERVED_INSTANCES [@ocaml.doc ""]
  | PURCHASE_SAVINGS_PLANS [@ocaml.doc ""]
  | UPGRADE [@ocaml.doc ""]
  | STOP [@ocaml.doc ""]
  | RIGHTSIZE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec action_type_list = action_type list [@@ocaml.doc ""]

type nonrec filter = {
  recommendation_ids : recommendation_id_list option;
      [@ocaml.doc "The IDs for the recommendations."]
  resource_arns : resource_arn_list option;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the recommendation."]
  resource_ids : resource_id_list option; [@ocaml.doc "The resource ID of the recommendation."]
  tags : tag_list option; [@ocaml.doc "A list of tags assigned to the recommendation."]
  action_types : action_type_list option;
      [@ocaml.doc "The type of action you can take by adopting the recommendation."]
  resource_types : resource_type_list option;
      [@ocaml.doc "The resource type of the recommendation."]
  regions : region_list option; [@ocaml.doc "The Amazon Web Services Region of the resource."]
  account_ids : account_id_list option;
      [@ocaml.doc "The account to which the recommendation applies."]
  implementation_efforts : implementation_effort_list option;
      [@ocaml.doc "The effort required to implement the recommendation."]
  rollback_possible : Smaws_Lib.Smithy_api.Types.boolean_ option;
      [@ocaml.doc "Whether or not implementing the recommendation can be rolled back."]
  restart_needed : Smaws_Lib.Smithy_api.Types.boolean_ option;
      [@ocaml.doc "Whether or not implementing the recommendation requires a restart."]
}
[@@ocaml.doc
  "Describes a filter that returns a more specific list of recommendations. Filters \
   recommendations by different dimensions."]

type nonrec list_recommendations_request = {
  next_token : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The token to retrieve the next set of results."]
  max_results : max_results option;
      [@ocaml.doc "The maximum number of recommendations that are returned for the request."]
  include_all_recommendations : Smaws_Lib.Smithy_api.Types.primitive_boolean option;
      [@ocaml.doc
        "List of all recommendations for a resource, or a single recommendation if de-duped by \
         [resourceId]."]
  order_by : order_by option; [@ocaml.doc "The ordering of recommendations by a dimension."]
  filter : filter option;
      [@ocaml.doc "The constraints that you want all returned recommendations to match."]
}
[@@ocaml.doc ""]

type nonrec list_recommendation_summaries_response = {
  next_token : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The token to retrieve the next set of results."]
  metrics : summary_metrics_result option;
      [@ocaml.doc
        "The results or descriptions for the additional metrics, based on whether the metrics were \
         or were not requested."]
  currency_code : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The currency code used for the recommendation."]
  group_by : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The dimension used to group the recommendations by."]
  items : recommendation_summaries_list option;
      [@ocaml.doc "A list of all savings recommendations."]
  estimated_total_deduped_savings : Smaws_Lib.Smithy_api.Types.double option;
      [@ocaml.doc "The total overall savings for the aggregated view."]
}
[@@ocaml.doc ""]

type nonrec list_recommendation_summaries_request = {
  next_token : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The token to retrieve the next set of results."]
  metrics : summary_metrics_list option;
      [@ocaml.doc
        "Additional metrics to be returned for the request. The only valid value is \
         [savingsPercentage]."]
  max_results : max_results option;
      [@ocaml.doc "The maximum number of recommendations to be returned for the request."]
  group_by : Smaws_Lib.Smithy_api.Types.string_;
      [@ocaml.doc "The grouping of recommendations by a dimension."]
  filter : filter option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec account_enrollment_status = {
  created_timestamp : Smaws_Lib.Smithy_api.Types.timestamp option;
      [@ocaml.doc "The time when the account enrollment status was created."]
  last_updated_timestamp : Smaws_Lib.Smithy_api.Types.timestamp option;
      [@ocaml.doc "The time when the account enrollment status was last updated."]
  status : enrollment_status option; [@ocaml.doc "The account enrollment status."]
  account_id : account_id option; [@ocaml.doc "The Amazon Web Services account ID."]
}
[@@ocaml.doc
  "Describes the enrollment status of an organization's member accounts in Cost Optimization Hub."]

type nonrec account_enrollment_statuses = account_enrollment_status list [@@ocaml.doc ""]

type nonrec list_enrollment_statuses_response = {
  next_token : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The token to retrieve the next set of results."]
  include_member_accounts : Smaws_Lib.Smithy_api.Types.boolean_ option;
      [@ocaml.doc
        "The enrollment status of all member accounts in the organization if the account is the \
         management account or delegated administrator."]
  items : account_enrollment_statuses option;
      [@ocaml.doc
        "The enrollment status of a specific account ID, including creation and last updated \
         timestamps."]
}
[@@ocaml.doc ""]

type nonrec list_enrollment_statuses_request = {
  max_results : max_results option;
      [@ocaml.doc "The maximum number of objects that are returned for the request."]
  next_token : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The token to retrieve the next set of results."]
  account_id : account_id option;
      [@ocaml.doc "The account ID of a member account in the organization."]
  include_organization_info : Smaws_Lib.Smithy_api.Types.primitive_boolean option;
      [@ocaml.doc "Indicates whether to return the enrollment status for the organization."]
}
[@@ocaml.doc ""]

type nonrec efficiency_metrics_by_group = {
  message : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc
        "An explanation of why efficiency metrics could not be calculated for this group when the \
         metricsByTime field is null. Common reasons include insufficient or inconclusive cost and \
         usage data during the specified time period. This field is null or empty when metrics are \
         successfully calculated."]
  group : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc
        "The value of the grouping dimension for this set of metrics. For example, if grouped by \
         account ID, this field contains the account ID. If no grouping is specified, this field \
         is empty."]
  metrics_by_time : metrics_by_time_list option;
      [@ocaml.doc
        "A list of time-series data points containing efficiency metrics for this group. Each data \
         point includes an efficiency score, estimated savings, spending, and a timestamp \
         corresponding to the specified granularity. This field is null when efficiency metrics \
         cannot be calculated for the group, in which case the message field provides an \
         explanation."]
}
[@@ocaml.doc
  "Contains cost efficiency metrics for a specific group over time. The group is defined by the \
   grouping dimension specified in the request, such as account ID, Amazon Web Services Region."]

type nonrec efficiency_metrics_by_group_list = efficiency_metrics_by_group list [@@ocaml.doc ""]

type nonrec list_efficiency_metrics_response = {
  next_token : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc
        "The token to retrieve the next page of results. When this value is present in the \
         response, additional groups are available. Pass this token in the \
         {!type-list_efficiency_metrics_response.next_token} parameter of a subsequent request to \
         retrieve the next page."]
  efficiency_metrics_by_group : efficiency_metrics_by_group_list option;
      [@ocaml.doc
        "A list of cost efficiency metrics grouped by the specified dimension. Each group contains \
         time-series data points with cost efficiency, potential savings, and optimzable spend for \
         the specified time period."]
}
[@@ocaml.doc ""]

type nonrec granularity_type =
  | MONTHLY
      [@ocaml.doc
        "Metrics are aggregated monthly, with each data point representing a full month's worth of \
         efficiency data. Timestamps are formatted as YYYY-MM."]
  | DAILY
      [@ocaml.doc
        "Metrics are aggregated daily, with each data point representing a single day's worth of \
         efficiency data. Timestamps are formatted as YYYY-MM-DD."]
[@@ocaml.doc "The time granularity for aggregating the cost efficiency metrics."]

type nonrec list_efficiency_metrics_request = {
  next_token : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc
        "The token to retrieve the next page of results. This value is returned in the response \
         when the number of groups exceeds the specified \
         {!type-list_efficiency_metrics_request.max_results} value."]
  order_by : order_by option;
      [@ocaml.doc
        "The ordering specification for the results. Defines which dimension to sort by and \
         whether to sort in ascending or descending order."]
  max_results : max_results option;
      [@ocaml.doc
        "The maximum number of groups to return in the response. Valid values range from 0 to \
         1000. Use in conjunction with {!type-list_efficiency_metrics_request.next_token} to \
         paginate through results when the total number of groups exceeds this limit."]
  time_period : time_period;
      [@ocaml.doc
        "The time period for which to retrieve the cost efficiency metrics. The start date is \
         inclusive and the end date is exclusive. Dates can be specified in either YYYY-MM-DD \
         format or YYYY-MM format depending on the desired granularity."]
  granularity : granularity_type;
      [@ocaml.doc
        "The time granularity for the cost efficiency metrics. Specify [Daily] for metrics \
         aggregated by day, or [Monthly] for metrics aggregated by month."]
  group_by : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc
        "The dimension by which to group the cost efficiency metrics. Valid values include account \
         ID, Amazon Web Services Region. When no grouping is specified, metrics are aggregated \
         across all resources in the specified time period."]
}
[@@ocaml.doc ""]

type nonrec get_recommendation_response = {
  tags : tag_list option;
      [@ocaml.doc
        "A list of tags associated with the resource for which the recommendation exists."]
  recommended_resource_details : resource_details option;
      [@ocaml.doc "The details about the recommended resource."]
  current_resource_details : resource_details option; [@ocaml.doc "The details for the resource."]
  rollback_possible : Smaws_Lib.Smithy_api.Types.boolean_ option;
      [@ocaml.doc "Whether or not implementing the recommendation can be rolled back."]
  action_type : action_type option;
      [@ocaml.doc "The type of action you can take by adopting the recommendation."]
  restart_needed : Smaws_Lib.Smithy_api.Types.boolean_ option;
      [@ocaml.doc "Whether or not implementing the recommendation requires a restart."]
  implementation_effort : implementation_effort option;
      [@ocaml.doc "The effort required to implement the recommendation."]
  estimated_monthly_cost : Smaws_Lib.Smithy_api.Types.double option;
      [@ocaml.doc
        "The estimated monthly cost of the current resource. For Reserved Instances and Savings \
         Plans, it refers to the cost for eligible usage."]
  estimated_monthly_savings : Smaws_Lib.Smithy_api.Types.double option;
      [@ocaml.doc "The estimated monthly savings amount for the recommendation."]
  last_refresh_timestamp : datetime option;
      [@ocaml.doc "The time when the recommendation was last generated."]
  source : source option; [@ocaml.doc "The source of the recommendation."]
  region : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The Amazon Web Services Region of the resource."]
  recommended_resource_type : resource_type option;
      [@ocaml.doc "The resource type of the recommendation."]
  current_resource_type : resource_type option; [@ocaml.doc "The type of resource."]
  estimated_savings_over_cost_calculation_lookback_period :
    Smaws_Lib.Smithy_api.Types.double option;
      [@ocaml.doc
        "The estimated savings amount over the lookback period used to calculate cost impact for a \
         recommendation."]
  estimated_savings_percentage : Smaws_Lib.Smithy_api.Types.double option;
      [@ocaml.doc
        "The estimated savings percentage relative to the total cost over the cost calculation \
         lookback period."]
  cost_calculation_lookback_period_in_days : Smaws_Lib.Smithy_api.Types.integer option;
      [@ocaml.doc "The lookback period used to calculate cost impact for a recommendation."]
  recommendation_lookback_period_in_days : Smaws_Lib.Smithy_api.Types.integer option;
      [@ocaml.doc "The lookback period that's used to generate the recommendation."]
  currency_code : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The currency code used for the recommendation."]
  account_id : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The account to which the recommendation applies."]
  resource_arn : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the resource."]
  resource_id : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc
        "The unique identifier for the resource. This is the same as the Amazon Resource Name \
         (ARN), if available."]
  recommendation_id : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "The ID for the recommendation."]
}
[@@ocaml.doc ""]

type nonrec get_recommendation_request = {
  recommendation_id : Smaws_Lib.Smithy_api.Types.string_;
      [@ocaml.doc "The ID for the recommendation."]
}
[@@ocaml.doc ""]

type nonrec get_preferences_response = {
  preferred_commitment : preferred_commitment option;
      [@ocaml.doc
        "Retrieves the current preferences for how Reserved Instances and Savings Plans \
         cost-saving opportunities are prioritized in terms of payment option and term length."]
  member_account_discount_visibility : member_account_discount_visibility option;
      [@ocaml.doc "Retrieves the status of the \"member account discount visibility\" preference."]
  savings_estimation_mode : savings_estimation_mode option;
      [@ocaml.doc "Retrieves the status of the \"savings estimation mode\" preference."]
}
[@@ocaml.doc ""]

type nonrec get_preferences_request = unit [@@ocaml.doc ""]
