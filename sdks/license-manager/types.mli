type nonrec message = string [@@ocaml.doc ""]

type nonrec validation_exception = { message : message option [@ocaml.doc ""] }
[@@ocaml.doc "The provided input is not valid. Try your request again."]

type nonrec usage_operation = string [@@ocaml.doc ""]

type nonrec update_service_settings_response = unit [@@ocaml.doc ""]

type nonrec string_ = string [@@ocaml.doc ""]

type nonrec boolean_ = bool [@@ocaml.doc ""]

type nonrec organization_configuration = {
  enable_integration : boolean_; [@ocaml.doc "Enables Organizations integration."]
}
[@@ocaml.doc "Configuration information for Organizations."]

type nonrec box_boolean = bool [@@ocaml.doc ""]

type nonrec string_list = string_ list [@@ocaml.doc ""]

type nonrec update_service_settings_request = {
  enabled_discovery_source_regions : string_list option;
      [@ocaml.doc "Cross region discovery enabled source regions."]
  enable_cross_accounts_discovery : box_boolean option;
      [@ocaml.doc "Activates cross-account discovery."]
  organization_configuration : organization_configuration option;
      [@ocaml.doc "Enables integration with Organizations for cross-account discovery."]
  sns_topic_arn : string_ option;
      [@ocaml.doc
        "Amazon Resource Name (ARN) of the Amazon SNS topic used for License Manager alerts."]
  s3_bucket_arn : string_ option;
      [@ocaml.doc
        "Amazon Resource Name (ARN) of the Amazon S3 bucket where the License Manager information \
         is stored."]
}
[@@ocaml.doc ""]

type nonrec server_internal_exception = { message : message option [@ocaml.doc ""] }
[@@ocaml.doc "The server experienced an internal error. Try again."]

type nonrec rate_limit_exceeded_exception = { message : message option [@ocaml.doc ""] }
[@@ocaml.doc "Too many requests have been submitted. Try again after a brief wait."]

type nonrec invalid_parameter_value_exception = { message : message option [@ocaml.doc ""] }
[@@ocaml.doc "One or more parameter values are not valid."]

type nonrec conflict_exception = { message : message option [@ocaml.doc ""] }
[@@ocaml.doc "There was a conflict processing the request. Try your request again."]

type nonrec authorization_exception = { message : message option [@ocaml.doc ""] }
[@@ocaml.doc
  "The Amazon Web Services user account does not have permission to perform the action. Check the \
   IAM policy associated with this account."]

type nonrec access_denied_exception = { message : message option [@ocaml.doc ""] }
[@@ocaml.doc "Access to resource denied."]

type nonrec update_license_specifications_for_resource_response = unit [@@ocaml.doc ""]

type nonrec license_specification = {
  ami_association_scope : string_ option;
      [@ocaml.doc "Scope of AMI associations. The possible value is [cross-account]."]
  license_configuration_arn : string_;
      [@ocaml.doc "Amazon Resource Name (ARN) of the license configuration."]
}
[@@ocaml.doc "Details for associating a license configuration with a resource."]

type nonrec license_specifications = license_specification list [@@ocaml.doc ""]

type nonrec update_license_specifications_for_resource_request = {
  remove_license_specifications : license_specifications option;
      [@ocaml.doc "ARNs of the license configurations to remove."]
  add_license_specifications : license_specifications option;
      [@ocaml.doc "ARNs of the license configurations to add."]
  resource_arn : string_;
      [@ocaml.doc "Amazon Resource Name (ARN) of the Amazon Web Services resource."]
}
[@@ocaml.doc ""]

type nonrec license_usage_exception = { message : message option [@ocaml.doc ""] }
[@@ocaml.doc "You do not have enough licenses available to support a new resource launch."]

type nonrec invalid_resource_state_exception = { message : message option [@ocaml.doc ""] }
[@@ocaml.doc
  "License Manager cannot allocate a license to a resource because of its state. \n\n\
  \ For example, you cannot allocate a license to an instance in the process of shutting down."]

type nonrec update_license_manager_report_generator_response = unit [@@ocaml.doc ""]

type nonrec report_generator_name = string [@@ocaml.doc ""]

type nonrec report_type =
  | LICENSE_ASSET_GROUP_USAGE_REPORT [@ocaml.doc ""]
  | LICENSE_CONFIGURATION_USAGE_REPORT [@ocaml.doc ""]
  | LICENSE_CONFIGURATION_SUMMARY_REPORT [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec report_type_list = report_type list [@@ocaml.doc ""]

type nonrec arn = string [@@ocaml.doc ""]

type nonrec arn_list = arn list [@@ocaml.doc ""]

type nonrec date_time = Smaws_Lib.CoreTypes.Timestamp.t [@@ocaml.doc ""]

type nonrec report_context = {
  report_end_date : date_time option; [@ocaml.doc "End date for the report data collection period."]
  report_start_date : date_time option;
      [@ocaml.doc "Start date for the report data collection period."]
  license_asset_group_arns : arn_list option;
      [@ocaml.doc
        "Amazon Resource Names (ARNs) of the license asset groups to include in the report."]
  license_configuration_arns : arn_list option;
      [@ocaml.doc
        "Amazon Resource Name (ARN) of the license configuration that this generator reports on."]
}
[@@ocaml.doc "Details of the license configuration that this generator reports on."]

type nonrec integer = int [@@ocaml.doc ""]

type nonrec report_frequency_type =
  | ONE_TIME [@ocaml.doc ""]
  | MONTH [@ocaml.doc ""]
  | WEEK [@ocaml.doc ""]
  | DAY [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec report_frequency = {
  period : report_frequency_type option;
      [@ocaml.doc "Time period between each report. The period can be daily, weekly, or monthly."]
  value : integer option;
      [@ocaml.doc
        "Number of times within the frequency period that a report is generated. The only \
         supported value is [1]."]
}
[@@ocaml.doc "Details about how frequently reports are generated."]

type nonrec client_request_token = string [@@ocaml.doc ""]

type nonrec update_license_manager_report_generator_request = {
  description : string_ option; [@ocaml.doc "Description of the report generator."]
  client_token : client_request_token;
      [@ocaml.doc
        "Unique, case-sensitive identifier that you provide to ensure the idempotency of the \
         request."]
  report_frequency : report_frequency; [@ocaml.doc "Frequency by which reports are generated."]
  report_context : report_context; [@ocaml.doc "The report context."]
  type_ : report_type_list;
      [@ocaml.doc
        "Type of reports to generate. The following report types are supported:\n\n\
        \ \n\
         {ul {- License configuration report - Reports the number and details of consumed licenses \
         for a license configuration.} {- Resource report - Reports the tracked licenses and \
         resource consumption for a license configuration.}}"]
  report_generator_name : report_generator_name; [@ocaml.doc "Name of the report generator."]
  license_manager_report_generator_arn : string_;
      [@ocaml.doc "Amazon Resource Name (ARN) of the report generator to update."]
}
[@@ocaml.doc ""]

type nonrec resource_not_found_exception = { message : message option [@ocaml.doc ""] }
[@@ocaml.doc "The resource cannot be found."]

type nonrec resource_limit_exceeded_exception = { message : message option [@ocaml.doc ""] }
[@@ocaml.doc "Your resource limits have been exceeded."]

type nonrec update_license_configuration_response = unit [@@ocaml.doc ""]

type nonrec license_configuration_status = DISABLED [@ocaml.doc ""] | AVAILABLE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec box_long = Smaws_Lib.CoreTypes.Int64.t [@@ocaml.doc ""]

type nonrec product_information_filter = {
  product_information_filter_comparator : string_; [@ocaml.doc "Logical operator."]
  product_information_filter_value : string_list option; [@ocaml.doc "Filter value."]
  product_information_filter_name : string_; [@ocaml.doc "Filter name."]
}
[@@ocaml.doc "Describes product information filters."]

type nonrec product_information_filter_list = product_information_filter list [@@ocaml.doc ""]

type nonrec product_information = {
  product_information_filter_list : product_information_filter_list;
      [@ocaml.doc
        "A Product information filter consists of a [ProductInformationFilterComparator] which is \
         a logical operator, a [ProductInformationFilterName] which specifies the type of filter \
         being declared, and a [ProductInformationFilterValue] that specifies the value to filter \
         on. \n\n\
        \ Accepted values for [ProductInformationFilterName] are listed here along with \
         descriptions and valid options for [ProductInformationFilterComparator]. \n\n\
        \ The following filters and are supported when the resource type is [SSM_MANAGED]:\n\n\
        \ \n\
         {ul {- [Application Name] - The name of the application. Logical operator is [EQUALS].} \
         {- [Application Publisher] - The publisher of the application. Logical operator is \
         [EQUALS].} {- [Application Version] - The version of the application. Logical operator is \
         [EQUALS].} {- [Platform Name] - The name of the platform. Logical operator is [EQUALS].} \
         {- [Platform Type] - The platform type. Logical operator is [EQUALS].} {- [Tag:key] - The \
         key of a tag attached to an Amazon Web Services resource you wish to exclude from \
         automated discovery. Logical operator is [NOT_EQUALS]. The key for your tag must be \
         appended to [Tag:] following the example: [Tag:name-of-your-key]. \
         [ProductInformationFilterValue] is optional if you are not using values for the key.} {- \
         [AccountId] - The 12-digit ID of an Amazon Web Services account you wish to exclude from \
         automated discovery. Logical operator is [NOT_EQUALS].} {- [License Included] - The type \
         of license included. Logical operators are [EQUALS] and [NOT_EQUALS]. Possible values \
         are: [sql-server-enterprise] | [sql-server-standard] | [sql-server-web] | \
         [windows-server-datacenter].}}\n\
        \ The following filters and logical operators are supported when the resource type is \
         [RDS]:\n\n\
        \ \n\
         {ul {- [Engine Edition] - The edition of the database engine. Logical operator is \
         [EQUALS]. Possible values are: [oracle-ee] | [oracle-se] | [oracle-se1] | [oracle-se2] | \
         [db2-se] | [db2-ae].} {- [License Pack] - The license pack. Logical operator is [EQUALS]. \
         Possible values are: [data guard] | [diagnostic pack sqlt] | [tuning pack sqlt] | [ols] | \
         [olap].}}"]
  resource_type : string_;
      [@ocaml.doc "Resource type. The possible values are [SSM_MANAGED] | [RDS]."]
}
[@@ocaml.doc "Describes product information for a license configuration."]

type nonrec product_information_list = product_information list [@@ocaml.doc ""]

type nonrec update_license_configuration_request = {
  license_expiry : box_long option; [@ocaml.doc "License configuration expiry time."]
  disassociate_when_not_found : box_boolean option;
      [@ocaml.doc "When true, disassociates a resource when software is uninstalled."]
  product_information_list : product_information_list option;
      [@ocaml.doc "New product information."]
  description : string_ option; [@ocaml.doc "New description of the license configuration."]
  name : string_ option; [@ocaml.doc "New name of the license configuration."]
  license_count_hard_limit : box_boolean option;
      [@ocaml.doc "New hard limit of the number of available licenses."]
  license_count : box_long option;
      [@ocaml.doc "New number of licenses managed by the license configuration."]
  license_rules : string_list option;
      [@ocaml.doc
        "New license rule. The only rule that you can add after you create a license configuration \
         is licenseAffinityToHost."]
  license_configuration_status : license_configuration_status option;
      [@ocaml.doc "New status of the license configuration."]
  license_configuration_arn : string_;
      [@ocaml.doc "Amazon Resource Name (ARN) of the license configuration."]
}
[@@ocaml.doc ""]

type nonrec update_license_asset_ruleset_response = {
  license_asset_ruleset_arn : string_;
      [@ocaml.doc "Amazon Resource Name (ARN) of the license asset ruleset."]
}
[@@ocaml.doc ""]

type nonrec license_asset_resource_name = string [@@ocaml.doc ""]

type nonrec license_asset_resource_description = string [@@ocaml.doc ""]

type nonrec matching_rule_statement = {
  value_to_match : string_list; [@ocaml.doc "Value to match."]
  constraint_ : string_; [@ocaml.doc "Constraint."]
  key_to_match : string_;
      [@ocaml.doc
        "Key to match.\n\n\
        \ The following keys and are supported when the RuleStatement type is [Instance]: \n\n\
        \ \n\
         {ul {- [Platform] - The name of the platform. Logical operators are [EQUALS] and \
         [NOT_EQUALS].} {- [EC2BillingProduct] - The billing product code. Logical operators are \
         [EQUALS] and [NOT_EQUALS]. Possible values are: [windows-server-enterprise] | \
         [windows-byol] | [rhel] | [rhel-byol] | [rhel-high-availability] | [ubuntu-pro] | \
         [suse-linux] | [sql-server-standard] | [sql-server-enterprise].} {- \
         [MarketPlaceProductCode] - The Marketplace product code. Logical operators are [EQUALS] \
         and [NOT_EQUALS].} {- [AMIId] - The ID of the AMI. Logical operators are [EQUALS] and \
         [NOT_EQUALS].} {- [InstanceType] - The instance type. Logical operators are [EQUALS] and \
         [NOT_EQUALS].} {- [InstanceId] - The ID of the instance. Logical operators are [EQUALS] \
         and [NOT_EQUALS].} {- [HostId] - The ID of the host. Logical operators are [EQUALS] and \
         [NOT_EQUALS].} {- [AccountId] - The ID of the account. Logical operators are [EQUALS] and \
         [NOT_EQUALS].}}\n\
        \ The following keys and are supported when the RuleStatement type is {!type-license}: \n\n\
        \ \n\
         {ul {- [LicenseArn] - The ARN of a Managed Entitlement License. Logical operators are \
         [EQUALS] and [NOT_EQUALS].} {- [ProductSKU] - The productSKU of the license. Logical \
         operators are [EQUALS] and [NOT_EQUALS].} {- {!type-issuer} - The issuer of the license. \
         Logical operators are [EQUALS] and [NOT_EQUALS].} {- [Beneficiary] - The beneficiary of \
         the license. Logical operators are [EQUALS] and [NOT_EQUALS].} {- {!type-license_status} \
         - The status of the license. Logical operators are [EQUALS] and [NOT_EQUALS].} {- \
         [HomeRegion] - The home region of the license. Logical operators are [EQUALS] and \
         [NOT_EQUALS].}}\n\
        \ The following keys and are supported when the RuleStatement type is [License \
         Configuration]: \n\n\
        \ \n\
         {ul {- [LicenseConfigurationArn] - The ARN of a self-managed license configuration. \
         Logical operators are [EQUALS] and [NOT_EQUALS].} {- [AccountId] - The account of the \
         license configuration. Logical operators are [EQUALS] and [NOT_EQUALS].}}"]
}
[@@ocaml.doc "Matching rule statement."]

type nonrec matching_rule_statement_list = matching_rule_statement list [@@ocaml.doc ""]

type nonrec script_rule_statement = {
  script : string_; [@ocaml.doc "Script code used to evaluate the rule condition."]
  key_to_match : string_; [@ocaml.doc "Key name to match against in the script rule evaluation."]
}
[@@ocaml.doc "Rule statement that uses a script to evaluate license asset conditions."]

type nonrec script_rule_statement_list = script_rule_statement list [@@ocaml.doc ""]

type nonrec and_rule_statement = {
  script_rule_statements : script_rule_statement_list option; [@ocaml.doc "Script rule statements."]
  matching_rule_statements : matching_rule_statement_list option;
      [@ocaml.doc "Matching rule statements."]
}
[@@ocaml.doc "AND rule statement."]

type nonrec or_rule_statement = {
  script_rule_statements : script_rule_statement_list option; [@ocaml.doc "Script rule statements."]
  matching_rule_statements : matching_rule_statement_list option;
      [@ocaml.doc "Matching rule statements."]
}
[@@ocaml.doc "OR rule statement."]

type nonrec license_configuration_rule_statement = {
  matching_rule_statement : matching_rule_statement option; [@ocaml.doc "Matching rule statement."]
  or_rule_statement : or_rule_statement option; [@ocaml.doc "OR rule statement."]
  and_rule_statement : and_rule_statement option; [@ocaml.doc "AND rule statement."]
}
[@@ocaml.doc "License configuration rule statement."]

type nonrec license_rule_statement = {
  matching_rule_statement : matching_rule_statement option; [@ocaml.doc "Matching rule statement."]
  or_rule_statement : or_rule_statement option; [@ocaml.doc "OR rule statement."]
  and_rule_statement : and_rule_statement option; [@ocaml.doc "AND rule statement."]
}
[@@ocaml.doc "License rule statement."]

type nonrec instance_rule_statement = {
  script_rule_statement : script_rule_statement option; [@ocaml.doc "Script rule statement."]
  matching_rule_statement : matching_rule_statement option; [@ocaml.doc "Matching rule statement."]
  or_rule_statement : or_rule_statement option; [@ocaml.doc "OR rule statement."]
  and_rule_statement : and_rule_statement option; [@ocaml.doc "AND rule statement."]
}
[@@ocaml.doc "Instance rule statement."]

type nonrec rule_statement = {
  instance_rule_statement : instance_rule_statement option; [@ocaml.doc "Instance rule statement."]
  license_rule_statement : license_rule_statement option; [@ocaml.doc "License rule statement."]
  license_configuration_rule_statement : license_configuration_rule_statement option;
      [@ocaml.doc "License configuration rule statement."]
}
[@@ocaml.doc "Rule statement."]

type nonrec license_asset_rule = { rule_statement : rule_statement [@ocaml.doc "Rule statement."] }
[@@ocaml.doc "License asset rule."]

type nonrec license_asset_rule_list = license_asset_rule list [@@ocaml.doc ""]

type nonrec update_license_asset_ruleset_request = {
  client_token : string_;
      [@ocaml.doc
        "Unique, case-sensitive identifier that you provide to ensure the idempotency of the \
         request."]
  license_asset_ruleset_arn : arn;
      [@ocaml.doc "Amazon Resource Name (ARN) of the license asset ruleset."]
  rules : license_asset_rule_list; [@ocaml.doc "License asset rules."]
  description : license_asset_resource_description option;
      [@ocaml.doc "License asset ruleset description."]
  name : license_asset_resource_name option; [@ocaml.doc "License asset ruleset name."]
}
[@@ocaml.doc ""]

type nonrec update_license_asset_group_response = {
  status : string_; [@ocaml.doc "License asset group status."]
  license_asset_group_arn : string_;
      [@ocaml.doc "Amazon Resource Name (ARN) of the license asset group."]
}
[@@ocaml.doc ""]

type nonrec license_asset_group_configuration = {
  usage_dimension : string_ option; [@ocaml.doc "License Asset Group Configuration Usage dimension."]
}
[@@ocaml.doc "License asset group configuration."]

type nonrec license_asset_group_configuration_list = license_asset_group_configuration list
[@@ocaml.doc ""]

type nonrec license_asset_ruleset_arn_list = arn list [@@ocaml.doc ""]

type nonrec license_asset_group_property = {
  value : string_; [@ocaml.doc "Property value."]
  key : string_; [@ocaml.doc "Property key."]
}
[@@ocaml.doc "License asset group property."]

type nonrec license_asset_group_property_list = license_asset_group_property list [@@ocaml.doc ""]

type nonrec license_asset_group_status =
  | DELETED [@ocaml.doc ""]
  | DISABLED [@ocaml.doc ""]
  | ACTIVE [@ocaml.doc ""]
[@@ocaml.doc
  "License asset group status. Allowed values are\n\n\
  \ \n\
   {ul {- [ACTIVE]} {- [DISABLED]} {- [DELETED]}}"]

type nonrec update_license_asset_group_request = {
  client_token : string_;
      [@ocaml.doc
        "Unique, case-sensitive identifier that you provide to ensure the idempotency of the \
         request."]
  status : license_asset_group_status option;
      [@ocaml.doc "License asset group status. The possible values are [ACTIVE] | [DISABLED]."]
  license_asset_group_arn : arn;
      [@ocaml.doc "Amazon Resource Name (ARN) of the license asset group."]
  properties : license_asset_group_property_list option;
      [@ocaml.doc "License asset group properties."]
  associated_license_asset_ruleset_ar_ns : license_asset_ruleset_arn_list;
      [@ocaml.doc "ARNs of associated license asset rulesets."]
  license_asset_group_configurations : license_asset_group_configuration_list option;
      [@ocaml.doc "License asset group configurations."]
  description : license_asset_resource_description option;
      [@ocaml.doc "License asset group description."]
  name : license_asset_resource_name option; [@ocaml.doc "License asset group name."]
}
[@@ocaml.doc ""]

type nonrec untag_resource_response = unit [@@ocaml.doc ""]

type nonrec tag_key_list = string_ list [@@ocaml.doc ""]

type nonrec untag_resource_request = {
  tag_keys : tag_key_list; [@ocaml.doc "Keys identifying the tags to remove."]
  resource_arn : string_; [@ocaml.doc "Amazon Resource Name (ARN) of the resource."]
}
[@@ocaml.doc ""]

type nonrec unsupported_digital_signature_method_exception = {
  message : message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The digital signature method is unsupported. Try your request again."]

type nonrec token_type = REFRESH_TOKEN [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec token_string = string [@@ocaml.doc ""]

type nonrec iso8601_date_time = string [@@ocaml.doc ""]

type nonrec max_size3_string_list = string_ list [@@ocaml.doc ""]

type nonrec token_data = {
  status : string_ option;
      [@ocaml.doc "Token status. The possible values are [AVAILABLE] and [DELETED]."]
  role_arns : arn_list option;
      [@ocaml.doc "Amazon Resource Names (ARN) of the roles included in the token."]
  token_properties : max_size3_string_list option; [@ocaml.doc "Data specified by the caller."]
  expiration_time : iso8601_date_time option;
      [@ocaml.doc "Token expiration time, in ISO8601-UTC format."]
  license_arn : string_ option; [@ocaml.doc "Amazon Resource Name (ARN) of the license."]
  token_type : string_ option;
      [@ocaml.doc "Type of token generated. The supported value is [REFRESH_TOKEN]."]
  token_id : string_ option; [@ocaml.doc "Token ID."]
}
[@@ocaml.doc "Describes a token."]

type nonrec token_list = token_data list [@@ocaml.doc ""]

type nonrec tag_resource_response = unit [@@ocaml.doc ""]

type nonrec tag = {
  value : string_ option; [@ocaml.doc "The tag value."]
  key : string_ option; [@ocaml.doc "The tag key."]
}
[@@ocaml.doc
  "Details about the tags for a resource. For more information about tagging support in License \
   Manager, see the {{: \
   https://docs.aws.amazon.com/license-manager/latest/APIReference/API_TagResource.html \
   }TagResource} operation."]

type nonrec tag_list = tag list [@@ocaml.doc ""]

type nonrec tag_resource_request = {
  tags : tag_list; [@ocaml.doc "One or more tags."]
  resource_arn : string_;
      [@ocaml.doc
        "Amazon Resource Name (ARN) of the resource. The following examples provide an example ARN \
         for each supported resource in License Manager:\n\n\
        \ \n\
         {ul {- Licenses - \
         [arn:aws:license-manager::111122223333:license:l-EXAMPLE2da7646d6861033667f20e895]} {- \
         Grants - \
         [arn:aws:license-manager::111122223333:grant:g-EXAMPLE7b19f4a0ab73679b0beb52707]} {- \
         License configurations - \
         [arn:aws:license-manager:us-east-1:111122223333:license-configuration:lic-EXAMPLE6a788d4c8acd4264ff0ecf2ed2d]} \
         {- Report generators - \
         [arn:aws:license-manager:us-east-1:111122223333:report-generator:r-EXAMPLE825b4a4f8fe5a3e0c88824e5fc6]}}"]
}
[@@ocaml.doc ""]

type nonrec status_reason_message = string [@@ocaml.doc ""]

type nonrec signed_token = string [@@ocaml.doc ""]

type nonrec cross_account_discovery_service_status = {
  message : string_ option; [@ocaml.doc "Status message for cross-account discovery service."]
}
[@@ocaml.doc "Status information for cross-account discovery service."]

type nonrec region_status = { status : string_ option [@ocaml.doc "Status value for the region."] }
[@@ocaml.doc "Status information for a specific region."]

type nonrec region_status_map = (string_ * region_status) list [@@ocaml.doc ""]

type nonrec cross_region_discovery_status = {
  message : region_status_map option;
      [@ocaml.doc "Map of region status messages for cross-region discovery."]
}
[@@ocaml.doc "Status information for cross-region discovery."]

type nonrec service_status = {
  cross_region_discovery : cross_region_discovery_status option;
      [@ocaml.doc "Status of cross-region discovery service."]
  cross_account_discovery : cross_account_discovery_service_status option;
      [@ocaml.doc "Status of cross-account discovery service."]
}
[@@ocaml.doc "Overall service status information for License Manager."]

type nonrec s3_location = {
  key_prefix : string_ option; [@ocaml.doc "Prefix of the S3 bucket reports are published to."]
  bucket : string_ option; [@ocaml.doc "Name of the S3 bucket reports are published to."]
}
[@@ocaml.doc "Details of the S3 bucket that report generator reports are published to."]

type nonrec resource_type =
  | SYSTEMS_MANAGER_MANAGED_INSTANCE [@ocaml.doc ""]
  | RDS [@ocaml.doc ""]
  | EC2_AMI [@ocaml.doc ""]
  | EC2_HOST [@ocaml.doc ""]
  | EC2_INSTANCE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec resource_inventory = {
  instance_type : string_ option; [@ocaml.doc "EC2 instance type of the resource."]
  region : string_ option; [@ocaml.doc "Region where the resource is located."]
  host_id : string_ option; [@ocaml.doc "Dedicated Host ID where the resource is running."]
  ami_id : string_ option;
      [@ocaml.doc "Amazon Machine Image (AMI) ID associated with the resource."]
  usage_operation : string_ option;
      [@ocaml.doc
        "Usage operation value that corresponds to the license type for billing purposes."]
  marketplace_product_codes : string_list option;
      [@ocaml.doc "List of Marketplace product codes associated with the resource."]
  resource_owning_account_id : string_ option;
      [@ocaml.doc "ID of the account that owns the resource."]
  platform_version : string_ option;
      [@ocaml.doc "Platform version of the resource in the inventory."]
  platform : string_ option; [@ocaml.doc "Platform of the resource."]
  resource_arn : string_ option; [@ocaml.doc "Amazon Resource Name (ARN) of the resource."]
  resource_type : resource_type option; [@ocaml.doc "Type of resource."]
  resource_id : string_ option; [@ocaml.doc "ID of the resource."]
}
[@@ocaml.doc "Details about a resource."]

type nonrec resource_inventory_list = resource_inventory list [@@ocaml.doc ""]

type nonrec report_generator = {
  tags : tag_list option; [@ocaml.doc "Tags associated with the report generator."]
  create_time : string_ option; [@ocaml.doc "Time the report was created."]
  s3_location : s3_location option;
      [@ocaml.doc "Details of the S3 bucket that report generator reports are published to."]
  description : string_ option; [@ocaml.doc "Description of the report generator."]
  report_creator_account : string_ option;
      [@ocaml.doc "The Amazon Web Services account ID used to create the report generator."]
  last_report_generation_time : string_ option;
      [@ocaml.doc "Time the last report was generated at."]
  last_run_failure_reason : string_ option;
      [@ocaml.doc "Failure message for the last report generation attempt."]
  last_run_status : string_ option; [@ocaml.doc "Status of the last report generation attempt."]
  license_manager_report_generator_arn : string_ option;
      [@ocaml.doc "Amazon Resource Name (ARN) of the report generator."]
  report_frequency : report_frequency option;
      [@ocaml.doc "Details about how frequently reports are generated."]
  report_context : report_context option;
      [@ocaml.doc "License configuration type for this generator."]
  report_type : report_type_list option; [@ocaml.doc "Type of reports that are generated."]
  report_generator_name : string_ option; [@ocaml.doc "Name of the report generator."]
}
[@@ocaml.doc "Describe the details of a report generator."]

type nonrec report_generator_list = report_generator list [@@ocaml.doc ""]

type nonrec renew_type = MONTHLY [@ocaml.doc ""] | WEEKLY [@ocaml.doc ""] | NONE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec grant_status =
  | WORKFLOW_COMPLETED [@ocaml.doc ""]
  | DISABLED [@ocaml.doc ""]
  | PENDING_DELETE [@ocaml.doc ""]
  | DELETED [@ocaml.doc ""]
  | FAILED_WORKFLOW [@ocaml.doc ""]
  | ACTIVE [@ocaml.doc ""]
  | REJECTED [@ocaml.doc ""]
  | PENDING_ACCEPT [@ocaml.doc ""]
  | PENDING_WORKFLOW [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec reject_grant_response = {
  version : string_ option; [@ocaml.doc "Grant version."]
  status : grant_status option; [@ocaml.doc "Grant status."]
  grant_arn : arn option; [@ocaml.doc "Grant ARN."]
}
[@@ocaml.doc ""]

type nonrec reject_grant_request = {
  grant_arn : arn; [@ocaml.doc "Amazon Resource Name (ARN) of the grant."]
}
[@@ocaml.doc ""]

type nonrec location = string [@@ocaml.doc ""]

type nonrec redirect_exception = {
  message : message option; [@ocaml.doc ""]
  location : location option; [@ocaml.doc ""]
}
[@@ocaml.doc "This is not the correct Region for the resource. Try again."]

type nonrec received_status =
  | WORKFLOW_COMPLETED [@ocaml.doc ""]
  | DISABLED [@ocaml.doc ""]
  | DELETED [@ocaml.doc ""]
  | FAILED_WORKFLOW [@ocaml.doc ""]
  | ACTIVE [@ocaml.doc ""]
  | REJECTED [@ocaml.doc ""]
  | PENDING_ACCEPT [@ocaml.doc ""]
  | PENDING_WORKFLOW [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec allowed_operation =
  | CREATE_TOKEN [@ocaml.doc ""]
  | LIST_PURCHASED_LICENSES [@ocaml.doc ""]
  | EXTEND_CONSUMPTION_LICENSE [@ocaml.doc ""]
  | CHECK_IN_LICENSE [@ocaml.doc ""]
  | CHECKOUT_BORROW_LICENSE [@ocaml.doc ""]
  | CHECKOUT_LICENSE [@ocaml.doc ""]
  | CREATE_GRANT [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec allowed_operation_list = allowed_operation list [@@ocaml.doc ""]

type nonrec received_metadata = {
  allowed_operations : allowed_operation_list option; [@ocaml.doc "Allowed operations."]
  received_status_reason : status_reason_message option; [@ocaml.doc "Received status reason."]
  received_status : received_status option; [@ocaml.doc "Received status."]
}
[@@ocaml.doc "Metadata associated with received licenses and grants."]

type nonrec box_integer = int [@@ocaml.doc ""]

type nonrec provisional_configuration = {
  max_time_to_live_in_minutes : box_integer;
      [@ocaml.doc "Maximum time for the provisional configuration, in minutes."]
}
[@@ocaml.doc "Details about a provisional configuration."]

type nonrec product_code_type = MARKETPLACE [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec product_code_id = string [@@ocaml.doc ""]

type nonrec product_code_list_item = {
  product_code_type : product_code_type; [@ocaml.doc "The product code type"]
  product_code_id : product_code_id; [@ocaml.doc "The product code ID"]
}
[@@ocaml.doc "A list item that contains a product code."]

type nonrec product_code_list = product_code_list_item list [@@ocaml.doc ""]

type nonrec principal_arn_list = arn list [@@ocaml.doc ""]

type nonrec activation_override_behavior =
  | ALL_GRANTS_PERMITTED_BY_ISSUER [@ocaml.doc ""]
  | DISTRIBUTED_GRANTS_ONLY [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec options = {
  activation_override_behavior : activation_override_behavior option;
      [@ocaml.doc
        "An activation option for your grant that determines the behavior of activating a grant. \
         Activation options can only be used with granted licenses sourced from the Amazon Web \
         Services Marketplace. Additionally, the operation must specify the value of [ACTIVE] for \
         the [Status] parameter.\n\n\
        \ \n\
         {ul {- As a license administrator, you can optionally specify an \
         {!type-options.activation_override_behavior} when activating a grant.} {- As a grantor, \
         you can optionally specify an {!type-options.activation_override_behavior} when you \
         activate a grant for a grantee account in your organization.} {- As a grantee, if the \
         grantor creating the distributed grant doesn\226\128\153t specify an \
         {!type-options.activation_override_behavior}, you can optionally specify one when you are \
         activating the grant.}}\n\
        \ \n\
         {ul {- {b DISTRIBUTED_GRANTS_ONLY} Use this value to activate a grant without replacing \
         any member account\226\128\153s active grants for the same product.} {- {b \
         ALL_GRANTS_PERMITTED_BY_ISSUER} Use this value to activate a grant and disable other \
         active grants in any member accounts for the same product. This action will also replace \
         their previously activated grants with this activated grant.}}"]
}
[@@ocaml.doc
  "The options you can specify when you create a new version of a grant, such as activation \
   override behavior. For more information, see {{: \
   https://docs.aws.amazon.com/license-manager/latest/userguide/granted-licenses.html }Granted \
   licenses in License Manager} in the {i License Manager User Guide}."]

type nonrec no_entitlements_allowed_exception = { message : message option [@ocaml.doc ""] }
[@@ocaml.doc
  "There are no entitlements found for this license, or the entitlement maximum count is reached."]

type nonrec metadata = {
  value : string_ option; [@ocaml.doc "The value."]
  name : string_ option; [@ocaml.doc "The key name."]
}
[@@ocaml.doc "Describes key/value pairs."]

type nonrec metadata_list = metadata list [@@ocaml.doc ""]

type nonrec max_size100 = int [@@ocaml.doc ""]

type nonrec managed_resource_summary = {
  association_count : box_long option; [@ocaml.doc "Number of resources associated with licenses."]
  resource_type : resource_type option; [@ocaml.doc "Type of resource associated with a license."]
}
[@@ocaml.doc "Summary information about a managed resource."]

type nonrec managed_resource_summary_list = managed_resource_summary list [@@ocaml.doc ""]

type nonrec long = Smaws_Lib.CoreTypes.Int64.t [@@ocaml.doc ""]

type nonrec license_configuration_usage = {
  consumed_licenses : box_long option; [@ocaml.doc "Number of licenses consumed by the resource."]
  association_time : date_time option;
      [@ocaml.doc "Time when the license configuration was initially associated with the resource."]
  resource_owner_id : string_ option; [@ocaml.doc "ID of the account that owns the resource."]
  resource_status : string_ option; [@ocaml.doc "Status of the resource."]
  resource_type : resource_type option; [@ocaml.doc "Type of resource."]
  resource_arn : string_ option; [@ocaml.doc "Amazon Resource Name (ARN) of the resource."]
}
[@@ocaml.doc "Details about the usage of a resource associated with a license configuration."]

type nonrec license_configuration_usage_list = license_configuration_usage list [@@ocaml.doc ""]

type nonrec list_usage_for_license_configuration_response = {
  next_token : string_ option; [@ocaml.doc "Token for the next set of results."]
  license_configuration_usage_list : license_configuration_usage_list option;
      [@ocaml.doc "Information about the license configurations."]
}
[@@ocaml.doc ""]

type nonrec filter_name = string [@@ocaml.doc ""]

type nonrec filter_value = string [@@ocaml.doc ""]

type nonrec filter_values = filter_value list [@@ocaml.doc ""]

type nonrec filter = {
  values : filter_values option;
      [@ocaml.doc
        "The value of the filter, which is case-sensitive. You can only specify one value for the \
         filter."]
  name : filter_name option; [@ocaml.doc "Name of the filter. Filter names are case-sensitive."]
}
[@@ocaml.doc
  "A filter name and value pair that is used to return more specific results from a describe \
   operation. Filters can be used to match a set of resources by specific criteria, such as tags, \
   attributes, or IDs."]

type nonrec filters = filter list [@@ocaml.doc ""]

type nonrec list_usage_for_license_configuration_request = {
  filters : filters option;
      [@ocaml.doc
        "Filters to scope the results. The following filters and logical operators are supported:\n\n\
        \ \n\
         {ul {- [resourceArn] - The ARN of the license configuration resource.} {- [resourceType] \
         - The resource type ([EC2_INSTANCE] | [EC2_HOST] | [EC2_AMI] | \
         [SYSTEMS_MANAGER_MANAGED_INSTANCE]).} {- [resourceAccount] - The ID of the account that \
         owns the resource.}}"]
  next_token : string_ option; [@ocaml.doc "Token for the next set of results."]
  max_results : box_integer option;
      [@ocaml.doc "Maximum number of results to return in a single call."]
  license_configuration_arn : string_;
      [@ocaml.doc "Amazon Resource Name (ARN) of the license configuration."]
}
[@@ocaml.doc ""]

type nonrec filter_limit_exceeded_exception = { message : message option [@ocaml.doc ""] }
[@@ocaml.doc "The request uses too many filters or too many filter values."]

type nonrec list_tokens_response = {
  next_token : string_ option; [@ocaml.doc "Token for the next set of results."]
  tokens : token_list option; [@ocaml.doc "Received token details."]
}
[@@ocaml.doc ""]

type nonrec filter_list = filter list [@@ocaml.doc ""]

type nonrec list_tokens_request = {
  max_results : max_size100 option;
      [@ocaml.doc "Maximum number of results to return in a single call."]
  next_token : string_ option; [@ocaml.doc "Token for the next set of results."]
  filters : filter_list option;
      [@ocaml.doc
        "Filters to scope the results. The following filter is supported:\n\n\
        \ \n\
         {ul {- [LicenseArns]}}"]
  token_ids : string_list option; [@ocaml.doc "Token IDs."]
}
[@@ocaml.doc ""]

type nonrec list_tags_for_resource_response = {
  tags : tag_list option; [@ocaml.doc "Information about the tags."]
}
[@@ocaml.doc ""]

type nonrec list_tags_for_resource_request = {
  resource_arn : string_; [@ocaml.doc "Amazon Resource Name (ARN) of the resource."]
}
[@@ocaml.doc ""]

type nonrec list_resource_inventory_response = {
  next_token : string_ option; [@ocaml.doc "Token for the next set of results."]
  resource_inventory_list : resource_inventory_list option;
      [@ocaml.doc "Information about the resources."]
}
[@@ocaml.doc ""]

type nonrec inventory_filter_condition =
  | CONTAINS [@ocaml.doc ""]
  | BEGINS_WITH [@ocaml.doc ""]
  | NOT_EQUALS [@ocaml.doc ""]
  | EQUALS [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec inventory_filter = {
  value : string_ option; [@ocaml.doc "Value of the filter."]
  condition : inventory_filter_condition; [@ocaml.doc "Condition of the filter."]
  name : string_; [@ocaml.doc "Name of the filter."]
}
[@@ocaml.doc "An inventory filter."]

type nonrec inventory_filter_list = inventory_filter list [@@ocaml.doc ""]

type nonrec list_resource_inventory_request = {
  filters : inventory_filter_list option;
      [@ocaml.doc
        "Filters to scope the results. The following filters and logical operators are supported:\n\n\
        \ \n\
         {ul {- [account_id] - The ID of the Amazon Web Services account that owns the resource. \
         Logical operators are [EQUALS] | [NOT_EQUALS].} {- [application_name] - The name of the \
         application. Logical operators are [EQUALS] | [BEGINS_WITH].} {- [license_included] - The \
         type of license included. Logical operators are [EQUALS] | [NOT_EQUALS]. Possible values \
         are [sql-server-enterprise] | [sql-server-standard] | [sql-server-web] | \
         [windows-server-datacenter].} {- [platform] - The platform of the resource. Logical \
         operators are [EQUALS] | [BEGINS_WITH].} {- [resource_id] - The ID of the resource. \
         Logical operators are [EQUALS] | [NOT_EQUALS].} {- [tag:] - The key/value combination of \
         a tag assigned to the resource. Logical operators are [EQUALS] (single account) or \
         [EQUALS] | [NOT_EQUALS] (cross account).}}"]
  next_token : string_ option; [@ocaml.doc "Token for the next set of results."]
  max_results : box_integer option;
      [@ocaml.doc "Maximum number of results to return in a single call."]
}
[@@ocaml.doc ""]

type nonrec failed_dependency_exception = {
  error_code : string_ option; [@ocaml.doc ""]
  message : message option; [@ocaml.doc ""]
}
[@@ocaml.doc "A dependency required to run the API is missing."]

type nonrec issuer_details = {
  key_fingerprint : string_ option; [@ocaml.doc "Issuer key fingerprint."]
  sign_key : string_ option;
      [@ocaml.doc
        "Asymmetric KMS key from Key Management Service. The KMS key must have a key usage of sign \
         and verify, and support the RSASSA-PSS SHA-256 signing algorithm."]
  name : string_ option; [@ocaml.doc "Issuer name."]
}
[@@ocaml.doc "Details associated with the issuer of a license."]

type nonrec license_status =
  | DELETED [@ocaml.doc ""]
  | PENDING_DELETE [@ocaml.doc ""]
  | EXPIRED [@ocaml.doc ""]
  | SUSPENDED [@ocaml.doc ""]
  | DEACTIVATED [@ocaml.doc ""]
  | PENDING_AVAILABLE [@ocaml.doc ""]
  | AVAILABLE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec datetime_range = {
  end_ : iso8601_date_time option; [@ocaml.doc "End of the time range."]
  \#begin : iso8601_date_time; [@ocaml.doc "Start of the time range."]
}
[@@ocaml.doc "Describes a time range, in ISO8601-UTC format."]

type nonrec entitlement_unit =
  | COUNT_PER_SECOND [@ocaml.doc ""]
  | TERABITS_PER_SECOND [@ocaml.doc ""]
  | GIGABITS_PER_SECOND [@ocaml.doc ""]
  | MEGABITS_PER_SECOND [@ocaml.doc ""]
  | KILOBITS_PER_SECOND [@ocaml.doc ""]
  | BITS_PER_SECOND [@ocaml.doc ""]
  | TERABYTES_PER_SECOND [@ocaml.doc ""]
  | GIGABYTES_PER_SECOND [@ocaml.doc ""]
  | MEGABYTES_PER_SECOND [@ocaml.doc ""]
  | KILOBYTES_PER_SECOND [@ocaml.doc ""]
  | BYTES_PER_SECOND [@ocaml.doc ""]
  | PERCENT [@ocaml.doc ""]
  | TERABITS [@ocaml.doc ""]
  | GIGABITS [@ocaml.doc ""]
  | MEGABITS [@ocaml.doc ""]
  | KILOBITS [@ocaml.doc ""]
  | BITS [@ocaml.doc ""]
  | TERABYTES [@ocaml.doc ""]
  | GIGABYTES [@ocaml.doc ""]
  | MEGABYTES [@ocaml.doc ""]
  | KILOBYTES [@ocaml.doc ""]
  | BYTES [@ocaml.doc ""]
  | MILLISECONDS [@ocaml.doc ""]
  | MICROSECONDS [@ocaml.doc ""]
  | SECONDS [@ocaml.doc ""]
  | NONE [@ocaml.doc ""]
  | COUNT [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec entitlement = {
  allow_check_in : box_boolean option; [@ocaml.doc "Indicates whether check-ins are allowed."]
  unit_ : entitlement_unit; [@ocaml.doc "Entitlement unit."]
  overage : box_boolean option; [@ocaml.doc "Indicates whether overages are allowed."]
  max_count : long option; [@ocaml.doc "Maximum entitlement count. Use if the unit is not None."]
  value : string_ option; [@ocaml.doc "Entitlement resource. Use only if the unit is None."]
  name : string_; [@ocaml.doc "Entitlement name."]
}
[@@ocaml.doc "Describes a resource entitled for use with a license."]

type nonrec entitlement_list = entitlement list [@@ocaml.doc ""]

type nonrec borrow_configuration = {
  max_time_to_live_in_minutes : box_integer;
      [@ocaml.doc "Maximum time for the borrow configuration, in minutes."]
  allow_early_check_in : box_boolean; [@ocaml.doc "Indicates whether early check-ins are allowed."]
}
[@@ocaml.doc "Details about a borrow configuration."]

type nonrec consumption_configuration = {
  borrow_configuration : borrow_configuration option;
      [@ocaml.doc "Details about a borrow configuration."]
  provisional_configuration : provisional_configuration option;
      [@ocaml.doc "Details about a provisional configuration."]
  renew_type : renew_type option; [@ocaml.doc "Renewal frequency."]
}
[@@ocaml.doc "Details about a consumption configuration."]

type nonrec granted_license = {
  received_metadata : received_metadata option; [@ocaml.doc "Granted license received metadata."]
  version : string_ option; [@ocaml.doc "Version of the granted license."]
  create_time : iso8601_date_time option; [@ocaml.doc "Creation time of the granted license."]
  license_metadata : metadata_list option; [@ocaml.doc "Granted license metadata."]
  consumption_configuration : consumption_configuration option;
      [@ocaml.doc "Configuration for consumption of the license."]
  entitlements : entitlement_list option; [@ocaml.doc "License entitlements."]
  beneficiary : string_ option; [@ocaml.doc "Granted license beneficiary."]
  validity : datetime_range option;
      [@ocaml.doc
        "Date and time range during which the granted license is valid, in ISO8601-UTC format."]
  status : license_status option; [@ocaml.doc "Granted license status."]
  home_region : string_ option; [@ocaml.doc "Home Region of the granted license."]
  issuer : issuer_details option; [@ocaml.doc "Granted license issuer."]
  product_sk_u : string_ option; [@ocaml.doc "Product SKU."]
  product_name : string_ option; [@ocaml.doc "Product name."]
  license_name : string_ option; [@ocaml.doc "License name."]
  license_arn : arn option; [@ocaml.doc "Amazon Resource Name (ARN) of the license."]
}
[@@ocaml.doc "Describes a license that is granted to a grantee."]

type nonrec granted_license_list = granted_license list [@@ocaml.doc ""]

type nonrec list_received_licenses_response = {
  next_token : string_ option; [@ocaml.doc "Token for the next set of results."]
  licenses : granted_license_list option; [@ocaml.doc "Received license details."]
}
[@@ocaml.doc ""]

type nonrec list_received_licenses_request = {
  max_results : max_size100 option;
      [@ocaml.doc "Maximum number of results to return in a single call."]
  next_token : string_ option; [@ocaml.doc "Token for the next set of results."]
  filters : filter_list option;
      [@ocaml.doc
        "Filters to scope the results. The following filters are supported:\n\n\
        \ \n\
         {ul {- [ProductSKU]} {- [Status]} {- [Fingerprint]} {- [IssuerName]} {- [Beneficiary]}}"]
  license_arns : arn_list option; [@ocaml.doc "Amazon Resource Names (ARNs) of the licenses."]
}
[@@ocaml.doc ""]

type nonrec list_received_licenses_for_organization_response = {
  next_token : string_ option; [@ocaml.doc "Token for the next set of results."]
  licenses : granted_license_list option;
      [@ocaml.doc "Lists the licenses the organization has received."]
}
[@@ocaml.doc ""]

type nonrec list_received_licenses_for_organization_request = {
  max_results : max_size100 option;
      [@ocaml.doc "Maximum number of results to return in a single call."]
  next_token : string_ option; [@ocaml.doc "Token for the next set of results."]
  filters : filter_list option;
      [@ocaml.doc
        "Filters to scope the results. The following filters are supported:\n\n\
        \ \n\
         {ul {- [Beneficiary]} {- [ProductSKU]}}"]
}
[@@ocaml.doc ""]

type nonrec grant = {
  options : options option; [@ocaml.doc "The options specified for the grant."]
  granted_operations : allowed_operation_list; [@ocaml.doc "Granted operations."]
  version : string_; [@ocaml.doc "Grant version."]
  status_reason : status_reason_message option; [@ocaml.doc "Grant status reason."]
  grant_status : grant_status; [@ocaml.doc "Grant status."]
  home_region : string_; [@ocaml.doc "Home Region of the grant."]
  grantee_principal_arn : arn; [@ocaml.doc "The grantee principal ARN."]
  license_arn : arn; [@ocaml.doc "License ARN."]
  parent_arn : arn; [@ocaml.doc "Parent ARN."]
  grant_name : string_; [@ocaml.doc "Grant name."]
  grant_arn : arn; [@ocaml.doc "Amazon Resource Name (ARN) of the grant."]
}
[@@ocaml.doc "Describes a grant."]

type nonrec grant_list = grant list [@@ocaml.doc ""]

type nonrec list_received_grants_response = {
  next_token : string_ option; [@ocaml.doc "Token for the next set of results."]
  grants : grant_list option; [@ocaml.doc "Received grant details."]
}
[@@ocaml.doc ""]

type nonrec list_received_grants_request = {
  max_results : max_size100 option;
      [@ocaml.doc "Maximum number of results to return in a single call."]
  next_token : string_ option; [@ocaml.doc "Token for the next set of results."]
  filters : filter_list option;
      [@ocaml.doc
        "Filters to scope the results. The following filters are supported:\n\n\
        \ \n\
         {ul {- [ProductSKU]} {- [LicenseIssuerName]} {- [LicenseArn]} {- {!type-grant_status}} {- \
         [GranterAccountId]}}"]
  grant_arns : arn_list option; [@ocaml.doc "Amazon Resource Names (ARNs) of the grants."]
}
[@@ocaml.doc ""]

type nonrec list_received_grants_for_organization_response = {
  next_token : string_ option; [@ocaml.doc "Token for the next set of results."]
  grants : grant_list option; [@ocaml.doc "Lists the grants the organization has received."]
}
[@@ocaml.doc ""]

type nonrec list_received_grants_for_organization_request = {
  max_results : max_size100 option;
      [@ocaml.doc "Maximum number of results to return in a single call."]
  next_token : string_ option; [@ocaml.doc "Token for the next set of results."]
  filters : filter_list option;
      [@ocaml.doc
        "Filters to scope the results. The following filters are supported:\n\n\
        \ \n\
         {ul {- [ParentArn]} {- [GranteePrincipalArn]}}"]
  license_arn : arn; [@ocaml.doc "The Amazon Resource Name (ARN) of the received license."]
}
[@@ocaml.doc ""]

type nonrec license = {
  version : string_ option; [@ocaml.doc "License version."]
  create_time : iso8601_date_time option; [@ocaml.doc "License creation time."]
  license_metadata : metadata_list option; [@ocaml.doc "License metadata."]
  consumption_configuration : consumption_configuration option;
      [@ocaml.doc "Configuration for consumption of the license."]
  entitlements : entitlement_list option; [@ocaml.doc "License entitlements."]
  beneficiary : string_ option; [@ocaml.doc "License beneficiary."]
  validity : datetime_range option;
      [@ocaml.doc "Date and time range during which the license is valid, in ISO8601-UTC format."]
  status : license_status option; [@ocaml.doc "License status."]
  home_region : string_ option; [@ocaml.doc "Home Region of the license."]
  issuer : issuer_details option; [@ocaml.doc "License issuer."]
  product_sk_u : string_ option; [@ocaml.doc "Product SKU."]
  product_name : string_ option; [@ocaml.doc "Product name."]
  license_name : string_ option; [@ocaml.doc "License name."]
  license_arn : arn option; [@ocaml.doc "Amazon Resource Name (ARN) of the license."]
}
[@@ocaml.doc "Software license that is managed in License Manager."]

type nonrec license_list = license list [@@ocaml.doc ""]

type nonrec list_licenses_response = {
  next_token : string_ option; [@ocaml.doc "Token for the next set of results."]
  licenses : license_list option; [@ocaml.doc "License details."]
}
[@@ocaml.doc ""]

type nonrec list_licenses_request = {
  max_results : max_size100 option;
      [@ocaml.doc "Maximum number of results to return in a single call."]
  next_token : string_ option; [@ocaml.doc "Token for the next set of results."]
  filters : filter_list option;
      [@ocaml.doc
        "Filters to scope the results. The following filters are supported:\n\n\
        \ \n\
         {ul {- [Beneficiary]} {- [ProductSKU]} {- [Fingerprint]} {- [Status]}}"]
  license_arns : arn_list option; [@ocaml.doc "Amazon Resource Names (ARNs) of the licenses."]
}
[@@ocaml.doc ""]

type nonrec list_license_versions_response = {
  next_token : string_ option; [@ocaml.doc "Token for the next set of results."]
  licenses : license_list option; [@ocaml.doc "License details."]
}
[@@ocaml.doc ""]

type nonrec list_license_versions_request = {
  max_results : max_size100 option;
      [@ocaml.doc "Maximum number of results to return in a single call."]
  next_token : string_ option; [@ocaml.doc "Token for the next set of results."]
  license_arn : arn; [@ocaml.doc "Amazon Resource Name (ARN) of the license."]
}
[@@ocaml.doc ""]

type nonrec list_license_specifications_for_resource_response = {
  next_token : string_ option; [@ocaml.doc "Token for the next set of results."]
  license_specifications : license_specifications option;
      [@ocaml.doc "License configurations associated with a resource."]
}
[@@ocaml.doc ""]

type nonrec list_license_specifications_for_resource_request = {
  next_token : string_ option; [@ocaml.doc "Token for the next set of results."]
  max_results : box_integer option;
      [@ocaml.doc "Maximum number of results to return in a single call."]
  resource_arn : string_;
      [@ocaml.doc
        "Amazon Resource Name (ARN) of a resource that has an associated license configuration."]
}
[@@ocaml.doc ""]

type nonrec list_license_manager_report_generators_response = {
  next_token : string_ option; [@ocaml.doc "Token for the next set of results."]
  report_generators : report_generator_list option;
      [@ocaml.doc
        "A report generator that creates periodic reports about your license configurations."]
}
[@@ocaml.doc ""]

type nonrec list_license_manager_report_generators_request = {
  max_results : max_size100 option;
      [@ocaml.doc "Maximum number of results to return in a single call."]
  next_token : string_ option; [@ocaml.doc "Token for the next set of results."]
  filters : filter_list option;
      [@ocaml.doc
        "Filters to scope the results. The following filters are supported: \n\n\
        \ \n\
         {ul {- [LicenseConfigurationArn]}}"]
}
[@@ocaml.doc ""]

type nonrec license_conversion_task_id = string [@@ocaml.doc ""]

type nonrec license_conversion_context = {
  product_codes : product_code_list option;
      [@ocaml.doc "Product codes referred to in the license conversion process."]
  usage_operation : usage_operation option;
      [@ocaml.doc
        "The Usage operation value that corresponds to the license type you are converting your \
         resource from. For more information about which platforms correspond to which usage \
         operation values see {{: \
         https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/billing-info-fields.html#billing-info \
         }Sample data: usage operation by platform }"]
}
[@@ocaml.doc "Information about a license type conversion task."]

type nonrec license_conversion_task_status =
  | FAILED [@ocaml.doc ""]
  | SUCCEEDED [@ocaml.doc ""]
  | IN_PROGRESS [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec license_conversion_task = {
  end_time : date_time option; [@ocaml.doc "The time the conversion task was completed."]
  license_conversion_time : date_time option;
      [@ocaml.doc "The time the usage operation value of the resource was changed."]
  start_time : date_time option; [@ocaml.doc "The time the conversion task was started at."]
  status_message : string_ option; [@ocaml.doc "The status message for the conversion task."]
  status : license_conversion_task_status option; [@ocaml.doc "The status of the conversion task."]
  destination_license_context : license_conversion_context option;
      [@ocaml.doc "Information about the license type this conversion task converted to."]
  source_license_context : license_conversion_context option;
      [@ocaml.doc "Information about the license type this conversion task converted from."]
  resource_arn : string_ option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the resource associated with the license type \
         conversion task."]
  license_conversion_task_id : license_conversion_task_id option;
      [@ocaml.doc "The ID of the license type conversion task."]
}
[@@ocaml.doc "Information about a license type conversion task."]

type nonrec license_conversion_tasks = license_conversion_task list [@@ocaml.doc ""]

type nonrec list_license_conversion_tasks_response = {
  next_token : string_ option; [@ocaml.doc "Token for the next set of results."]
  license_conversion_tasks : license_conversion_tasks option;
      [@ocaml.doc "Information about the license configuration tasks for your account."]
}
[@@ocaml.doc ""]

type nonrec list_license_conversion_tasks_request = {
  filters : filters option;
      [@ocaml.doc "Filters to scope the results. Valid filters are [ResourceArns] and [Status]."]
  max_results : box_integer option;
      [@ocaml.doc "Maximum number of results to return in a single call."]
  next_token : string_ option; [@ocaml.doc "Token for the next set of results."]
}
[@@ocaml.doc ""]

type nonrec license_counting_type =
  | SOCKET [@ocaml.doc ""]
  | CORE [@ocaml.doc ""]
  | INSTANCE [@ocaml.doc ""]
  | VCPU [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec consumed_license_summary = {
  consumed_licenses : box_long option; [@ocaml.doc "Number of licenses consumed by the resource."]
  resource_type : resource_type option;
      [@ocaml.doc "Resource type of the resource consuming a license."]
}
[@@ocaml.doc "Details about license consumption."]

type nonrec consumed_license_summary_list = consumed_license_summary list [@@ocaml.doc ""]

type nonrec automated_discovery_information = {
  last_run_time : date_time option; [@ocaml.doc "Time that automated discovery last ran."]
}
[@@ocaml.doc "Describes automated discovery."]

type nonrec license_configuration = {
  license_expiry : box_long option;
      [@ocaml.doc "License configuration expiry time in Unix timestamp format."]
  automated_discovery_information : automated_discovery_information option;
      [@ocaml.doc "Automated discovery information."]
  product_information_list : product_information_list option; [@ocaml.doc "Product information."]
  managed_resource_summary_list : managed_resource_summary_list option;
      [@ocaml.doc "Summaries for managed resources."]
  consumed_license_summary_list : consumed_license_summary_list option;
      [@ocaml.doc "Summaries for licenses consumed by various resources."]
  owner_account_id : string_ option; [@ocaml.doc "Account ID of the license configuration's owner."]
  status : string_ option; [@ocaml.doc "Status of the license configuration."]
  consumed_licenses : box_long option; [@ocaml.doc "Number of licenses consumed."]
  disassociate_when_not_found : box_boolean option;
      [@ocaml.doc "When true, disassociates a resource when software is uninstalled."]
  license_count_hard_limit : box_boolean option;
      [@ocaml.doc "Number of available licenses as a hard limit."]
  license_count : box_long option;
      [@ocaml.doc "Number of licenses managed by the license configuration."]
  license_rules : string_list option; [@ocaml.doc "License rules."]
  license_counting_type : license_counting_type option;
      [@ocaml.doc "Dimension to use to track the license inventory."]
  description : string_ option; [@ocaml.doc "Description of the license configuration."]
  name : string_ option; [@ocaml.doc "Name of the license configuration."]
  license_configuration_arn : string_ option;
      [@ocaml.doc "Amazon Resource Name (ARN) of the license configuration."]
  license_configuration_id : string_ option; [@ocaml.doc "Unique ID of the license configuration."]
}
[@@ocaml.doc
  "A license configuration is an abstraction of a customer license agreement that can be consumed \
   and enforced by License Manager. Components include specifications for the license type \
   (licensing by instance, socket, CPU, or vCPU), allowed tenancy (shared tenancy, Dedicated \
   Instance, Dedicated Host, or all of these), host affinity (how long a VM must be associated \
   with a host), and the number of licenses purchased and used."]

type nonrec license_configurations = license_configuration list [@@ocaml.doc ""]

type nonrec list_license_configurations_response = {
  next_token : string_ option; [@ocaml.doc "Token for the next set of results."]
  license_configurations : license_configurations option;
      [@ocaml.doc "Information about the license configurations."]
}
[@@ocaml.doc ""]

type nonrec list_license_configurations_request = {
  filters : filters option;
      [@ocaml.doc
        "Filters to scope the results. The following filters and logical operators are supported:\n\n\
        \ \n\
         {ul {- [licenseCountingType] - The dimension for which licenses are counted. Possible \
         values are [vCPU] | [Instance] | [Core] | [Socket].} {- [enforceLicenseCount] - A Boolean \
         value that indicates whether hard license enforcement is used.} {- [usagelimitExceeded] - \
         A Boolean value that indicates whether the available licenses have been exceeded.}}"]
  next_token : string_ option; [@ocaml.doc "Token for the next set of results."]
  max_results : box_integer option;
      [@ocaml.doc "Maximum number of results to return in a single call."]
  license_configuration_arns : string_list option;
      [@ocaml.doc "Amazon Resource Names (ARN) of the license configurations."]
}
[@@ocaml.doc ""]

type nonrec list_license_configurations_for_organization_response = {
  next_token : string_ option; [@ocaml.doc "Token for the next set of results."]
  license_configurations : license_configurations option; [@ocaml.doc "License configurations."]
}
[@@ocaml.doc ""]

type nonrec list_license_configurations_for_organization_request = {
  filters : filters option; [@ocaml.doc "Filters to scope the results."]
  next_token : string_ option; [@ocaml.doc "Token for the next set of results."]
  max_results : box_integer option;
      [@ocaml.doc "Maximum number of results to return in a single call."]
  license_configuration_arns : string_list option; [@ocaml.doc "License configuration ARNs."]
}
[@@ocaml.doc ""]

type nonrec license_asset_ruleset = {
  license_asset_ruleset_arn : arn;
      [@ocaml.doc "Amazon Resource Name (ARN) of the license asset ruleset."]
  rules : license_asset_rule_list; [@ocaml.doc "License asset rules."]
  description : string_ option; [@ocaml.doc "License asset ruleset description."]
  name : string_; [@ocaml.doc "License asset ruleset name."]
}
[@@ocaml.doc "License asset ruleset."]

type nonrec license_asset_ruleset_list = license_asset_ruleset list [@@ocaml.doc ""]

type nonrec list_license_asset_rulesets_response = {
  next_token : string_ option; [@ocaml.doc "Token for the next set of results."]
  license_asset_rulesets : license_asset_ruleset_list option; [@ocaml.doc "License asset rulesets."]
}
[@@ocaml.doc ""]

type nonrec list_license_asset_rulesets_request = {
  next_token : string_ option; [@ocaml.doc "Token for the next set of results."]
  max_results : box_integer option;
      [@ocaml.doc "Maximum number of results to return in a single call."]
  show_aws_managed_license_asset_rulesets : boolean_ option;
      [@ocaml.doc "Specifies whether to show License Manager managed license asset rulesets."]
  filters : filters option;
      [@ocaml.doc
        "Filters to scope the results. Following filters are supported\n\n \n{ul {- [Name]}}"]
}
[@@ocaml.doc ""]

type nonrec license_asset_group = {
  latest_resource_discovery_time : date_time option; [@ocaml.doc "Latest resource discovery time."]
  latest_usage_analysis_time : date_time option; [@ocaml.doc "Latest usage analysis time."]
  status_message : string_ option; [@ocaml.doc "License asset group status message."]
  status : license_asset_group_status; [@ocaml.doc "License asset group status."]
  license_asset_group_arn : arn;
      [@ocaml.doc "Amazon Resource Name (ARN) of the license asset group."]
  properties : license_asset_group_property_list option;
      [@ocaml.doc "License asset group properties."]
  associated_license_asset_ruleset_ar_ns : license_asset_ruleset_arn_list;
      [@ocaml.doc "ARNs of associated license asset rulesets."]
  license_asset_group_configurations : license_asset_group_configuration_list option;
      [@ocaml.doc "License asset group configurations."]
  description : string_ option; [@ocaml.doc "License asset group description."]
  name : string_; [@ocaml.doc "License asset group name."]
}
[@@ocaml.doc "License asset group."]

type nonrec license_asset_group_list = license_asset_group list [@@ocaml.doc ""]

type nonrec list_license_asset_groups_response = {
  next_token : string_ option; [@ocaml.doc "Token for the next set of results."]
  license_asset_groups : license_asset_group_list option; [@ocaml.doc "License asset groups."]
}
[@@ocaml.doc ""]

type nonrec list_license_asset_groups_request = {
  next_token : string_ option; [@ocaml.doc "Token for the next set of results."]
  max_results : box_integer option;
      [@ocaml.doc "Maximum number of results to return in a single call."]
  filters : filters option;
      [@ocaml.doc
        "Filters to scope the results. Following filters are supported\n\n\
        \ \n\
         {ul {- [LicenseAssetRulesetArn]}}"]
}
[@@ocaml.doc ""]

type nonrec license_operation_failure = {
  metadata_list : metadata_list option; [@ocaml.doc "Reserved."]
  operation_requested_by : string_ option;
      [@ocaml.doc "The requester is \"License Manager Automated Discovery\"."]
  resource_owner_id : string_ option;
      [@ocaml.doc "ID of the Amazon Web Services account that owns the resource."]
  operation_name : string_ option; [@ocaml.doc "Name of the operation."]
  failure_time : date_time option; [@ocaml.doc "Failure time."]
  error_message : string_ option; [@ocaml.doc "Error message."]
  resource_type : resource_type option; [@ocaml.doc "Resource type."]
  resource_arn : string_ option; [@ocaml.doc "Amazon Resource Name (ARN) of the resource."]
}
[@@ocaml.doc "Describes the failure of a license operation."]

type nonrec license_operation_failure_list = license_operation_failure list [@@ocaml.doc ""]

type nonrec list_failures_for_license_configuration_operations_response = {
  next_token : string_ option; [@ocaml.doc "Token for the next set of results."]
  license_operation_failure_list : license_operation_failure_list option;
      [@ocaml.doc "License configuration operations that failed."]
}
[@@ocaml.doc ""]

type nonrec list_failures_for_license_configuration_operations_request = {
  next_token : string_ option; [@ocaml.doc "Token for the next set of results."]
  max_results : box_integer option;
      [@ocaml.doc "Maximum number of results to return in a single call."]
  license_configuration_arn : string_;
      [@ocaml.doc "Amazon Resource Name of the license configuration."]
}
[@@ocaml.doc ""]

type nonrec list_distributed_grants_response = {
  next_token : string_ option; [@ocaml.doc "Token for the next set of results."]
  grants : grant_list option; [@ocaml.doc "Distributed grant details."]
}
[@@ocaml.doc ""]

type nonrec list_distributed_grants_request = {
  max_results : max_size100 option;
      [@ocaml.doc "Maximum number of results to return in a single call."]
  next_token : string_ option; [@ocaml.doc "Token for the next set of results."]
  filters : filter_list option;
      [@ocaml.doc
        "Filters to scope the results. The following filters are supported:\n\n\
        \ \n\
         {ul {- [LicenseArn]} {- {!type-grant_status}} {- [GranteePrincipalARN]} {- [ProductSKU]} \
         {- [LicenseIssuerName]}}"]
  grant_arns : arn_list option; [@ocaml.doc "Amazon Resource Names (ARNs) of the grants."]
}
[@@ocaml.doc ""]

type nonrec license_configuration_association = {
  ami_association_scope : string_ option;
      [@ocaml.doc "Scope of AMI associations. The possible value is [cross-account]."]
  association_time : date_time option;
      [@ocaml.doc "Time when the license configuration was associated with the resource."]
  resource_owner_id : string_ option;
      [@ocaml.doc
        "ID of the Amazon Web Services account that owns the resource consuming licenses."]
  resource_type : resource_type option; [@ocaml.doc "Type of server resource."]
  resource_arn : string_ option; [@ocaml.doc "Amazon Resource Name (ARN) of the resource."]
}
[@@ocaml.doc "Describes an association with a license configuration."]

type nonrec license_configuration_associations = license_configuration_association list
[@@ocaml.doc ""]

type nonrec list_associations_for_license_configuration_response = {
  next_token : string_ option; [@ocaml.doc "Token for the next set of results."]
  license_configuration_associations : license_configuration_associations option;
      [@ocaml.doc "Information about the associations for the license configuration."]
}
[@@ocaml.doc ""]

type nonrec list_associations_for_license_configuration_request = {
  next_token : string_ option; [@ocaml.doc "Token for the next set of results."]
  max_results : box_integer option;
      [@ocaml.doc "Maximum number of results to return in a single call."]
  license_configuration_arn : string_;
      [@ocaml.doc "Amazon Resource Name (ARN) of a license configuration."]
}
[@@ocaml.doc ""]

type nonrec asset = {
  latest_asset_discovery_time : date_time option; [@ocaml.doc "Latest asset discovery time."]
  asset_arn : string_ option; [@ocaml.doc "Amazon Resource Name (ARN) of the asset."]
}
[@@ocaml.doc "Asset."]

type nonrec asset_list = asset list [@@ocaml.doc ""]

type nonrec list_assets_for_license_asset_group_response = {
  next_token : string_ option; [@ocaml.doc "Token for the next set of results."]
  assets : asset_list option; [@ocaml.doc "Assets."]
}
[@@ocaml.doc ""]

type nonrec list_assets_for_license_asset_group_request = {
  next_token : string_ option; [@ocaml.doc "Token for the next set of results."]
  max_results : box_integer option;
      [@ocaml.doc "Maximum number of results to return in a single call."]
  asset_type : string_;
      [@ocaml.doc
        "Asset type. The possible values are [Instance] | {!type-license} | \
         {!type-license_configuration}."]
  license_asset_group_arn : string_;
      [@ocaml.doc "Amazon Resource Name (ARN) of the license asset group."]
}
[@@ocaml.doc ""]

type nonrec entitlement_data_unit =
  | COUNT_PER_SECOND [@ocaml.doc ""]
  | TERABITS_PER_SECOND [@ocaml.doc ""]
  | GIGABITS_PER_SECOND [@ocaml.doc ""]
  | MEGABITS_PER_SECOND [@ocaml.doc ""]
  | KILOBITS_PER_SECOND [@ocaml.doc ""]
  | BITS_PER_SECOND [@ocaml.doc ""]
  | TERABYTES_PER_SECOND [@ocaml.doc ""]
  | GIGABYTES_PER_SECOND [@ocaml.doc ""]
  | MEGABYTES_PER_SECOND [@ocaml.doc ""]
  | KILOBYTES_PER_SECOND [@ocaml.doc ""]
  | BYTES_PER_SECOND [@ocaml.doc ""]
  | PERCENT [@ocaml.doc ""]
  | TERABITS [@ocaml.doc ""]
  | GIGABITS [@ocaml.doc ""]
  | MEGABITS [@ocaml.doc ""]
  | KILOBITS [@ocaml.doc ""]
  | BITS [@ocaml.doc ""]
  | TERABYTES [@ocaml.doc ""]
  | GIGABYTES [@ocaml.doc ""]
  | MEGABYTES [@ocaml.doc ""]
  | KILOBYTES [@ocaml.doc ""]
  | BYTES [@ocaml.doc ""]
  | MILLISECONDS [@ocaml.doc ""]
  | MICROSECONDS [@ocaml.doc ""]
  | SECONDS [@ocaml.doc ""]
  | NONE [@ocaml.doc ""]
  | COUNT [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec entitlement_usage = {
  unit_ : entitlement_data_unit; [@ocaml.doc "Entitlement usage unit."]
  max_count : string_ option; [@ocaml.doc "Maximum entitlement usage count."]
  consumed_value : string_; [@ocaml.doc "Resource usage consumed."]
  name : string_; [@ocaml.doc "Entitlement usage name."]
}
[@@ocaml.doc "Usage associated with an entitlement resource."]

type nonrec entitlement_usage_list = entitlement_usage list [@@ocaml.doc ""]

type nonrec license_usage = {
  entitlement_usages : entitlement_usage_list option; [@ocaml.doc "License entitlement usages."]
}
[@@ocaml.doc "Describes the entitlement usage associated with a license."]

type nonrec license_deletion_status = DELETED [@ocaml.doc ""] | PENDING_DELETE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec issuer = {
  sign_key : string_ option;
      [@ocaml.doc
        "Asymmetric KMS key from Key Management Service. The KMS key must have a key usage of sign \
         and verify, and support the RSASSA-PSS SHA-256 signing algorithm."]
  name : string_; [@ocaml.doc "Issuer name."]
}
[@@ocaml.doc "Details about the issuer of a license."]

type nonrec get_service_settings_response = {
  service_status : service_status option; [@ocaml.doc "Service status."]
  cross_region_discovery_source_regions : string_list option;
      [@ocaml.doc "Cross region discovery source regions."]
  cross_region_discovery_home_region : string_ option;
      [@ocaml.doc "Cross region discovery home region."]
  license_manager_resource_share_arn : string_ option;
      [@ocaml.doc
        "Amazon Resource Name (ARN) of the resource share. The License Manager management account \
         provides member accounts with access to this share."]
  enable_cross_accounts_discovery : box_boolean option;
      [@ocaml.doc "Indicates whether cross-account discovery is enabled."]
  organization_configuration : organization_configuration option;
      [@ocaml.doc
        "Indicates whether Organizations is integrated with License Manager for cross-account \
         discovery."]
  sns_topic_arn : string_ option;
      [@ocaml.doc "SNS topic configured to receive notifications from License Manager."]
  s3_bucket_arn : string_ option;
      [@ocaml.doc
        "Regional S3 bucket path for storing reports, license trail event data, discovery data, \
         and so on."]
}
[@@ocaml.doc ""]

type nonrec get_service_settings_request = unit [@@ocaml.doc ""]

type nonrec get_license_usage_response = {
  license_usage : license_usage option; [@ocaml.doc "License usage details."]
}
[@@ocaml.doc ""]

type nonrec get_license_usage_request = {
  license_arn : arn; [@ocaml.doc "Amazon Resource Name (ARN) of the license."]
}
[@@ocaml.doc ""]

type nonrec get_license_response = { license : license option [@ocaml.doc "License details."] }
[@@ocaml.doc ""]

type nonrec get_license_request = {
  version : string_ option; [@ocaml.doc "License version."]
  license_arn : arn; [@ocaml.doc "Amazon Resource Name (ARN) of the license."]
}
[@@ocaml.doc ""]

type nonrec get_license_manager_report_generator_response = {
  report_generator : report_generator option;
      [@ocaml.doc
        "A report generator that creates periodic reports about your license configurations."]
}
[@@ocaml.doc ""]

type nonrec get_license_manager_report_generator_request = {
  license_manager_report_generator_arn : string_;
      [@ocaml.doc "Amazon Resource Name (ARN) of the report generator."]
}
[@@ocaml.doc ""]

type nonrec get_license_conversion_task_response = {
  end_time : date_time option;
      [@ocaml.doc "Time at which the license type conversion task was completed."]
  license_conversion_time : date_time option;
      [@ocaml.doc "Amount of time to complete the license type conversion."]
  start_time : date_time option;
      [@ocaml.doc "Time at which the license type conversion task was started ."]
  status : license_conversion_task_status option;
      [@ocaml.doc "Status of the license type conversion task."]
  status_message : string_ option; [@ocaml.doc "The status message for the conversion task."]
  destination_license_context : license_conversion_context option;
      [@ocaml.doc "Information about the license type converted to."]
  source_license_context : license_conversion_context option;
      [@ocaml.doc "Information about the license type converted from."]
  resource_arn : string_ option;
      [@ocaml.doc
        "Amazon Resource Names (ARN) of the resources the license conversion task is associated \
         with."]
  license_conversion_task_id : license_conversion_task_id option;
      [@ocaml.doc "ID of the license type conversion task."]
}
[@@ocaml.doc ""]

type nonrec get_license_conversion_task_request = {
  license_conversion_task_id : license_conversion_task_id;
      [@ocaml.doc "ID of the license type conversion task to retrieve information on."]
}
[@@ocaml.doc ""]

type nonrec get_license_configuration_response = {
  license_expiry : box_long option; [@ocaml.doc "License Expiry."]
  disassociate_when_not_found : box_boolean option;
      [@ocaml.doc "When true, disassociates a resource when software is uninstalled."]
  automated_discovery_information : automated_discovery_information option;
      [@ocaml.doc "Automated discovery information."]
  product_information_list : product_information_list option; [@ocaml.doc "Product information."]
  tags : tag_list option; [@ocaml.doc "Tags for the license configuration."]
  managed_resource_summary_list : managed_resource_summary_list option;
      [@ocaml.doc "Summaries of the managed resources."]
  consumed_license_summary_list : consumed_license_summary_list option;
      [@ocaml.doc "Summaries of the licenses consumed by resources."]
  owner_account_id : string_ option;
      [@ocaml.doc "Account ID of the owner of the license configuration."]
  status : string_ option; [@ocaml.doc "License configuration status."]
  consumed_licenses : box_long option; [@ocaml.doc "Number of licenses assigned to resources."]
  license_count_hard_limit : box_boolean option;
      [@ocaml.doc "Sets the number of available licenses as a hard limit."]
  license_count : box_long option; [@ocaml.doc "Number of available licenses."]
  license_rules : string_list option; [@ocaml.doc "License rules."]
  license_counting_type : license_counting_type option;
      [@ocaml.doc "Dimension for which the licenses are counted."]
  description : string_ option; [@ocaml.doc "Description of the license configuration."]
  name : string_ option; [@ocaml.doc "Name of the license configuration."]
  license_configuration_arn : string_ option;
      [@ocaml.doc "Amazon Resource Name (ARN) of the license configuration."]
  license_configuration_id : string_ option; [@ocaml.doc "Unique ID for the license configuration."]
}
[@@ocaml.doc ""]

type nonrec get_license_configuration_request = {
  license_configuration_arn : string_;
      [@ocaml.doc "Amazon Resource Name (ARN) of the license configuration."]
}
[@@ocaml.doc ""]

type nonrec get_license_asset_ruleset_response = {
  license_asset_ruleset : license_asset_ruleset; [@ocaml.doc "License asset ruleset."]
}
[@@ocaml.doc ""]

type nonrec get_license_asset_ruleset_request = {
  license_asset_ruleset_arn : arn;
      [@ocaml.doc "Amazon Resource Name (ARN) of the license asset ruleset."]
}
[@@ocaml.doc ""]

type nonrec get_license_asset_group_response = {
  license_asset_group : license_asset_group; [@ocaml.doc "License asset group."]
}
[@@ocaml.doc ""]

type nonrec get_license_asset_group_request = {
  license_asset_group_arn : arn;
      [@ocaml.doc "Amazon Resource Name (ARN) of the license asset group."]
}
[@@ocaml.doc ""]

type nonrec get_grant_response = { grant : grant option [@ocaml.doc "Grant details."] }
[@@ocaml.doc ""]

type nonrec get_grant_request = {
  version : string_ option; [@ocaml.doc "Grant version."]
  grant_arn : arn; [@ocaml.doc "Amazon Resource Name (ARN) of the grant."]
}
[@@ocaml.doc ""]

type nonrec get_access_token_response = {
  access_token : token_string option; [@ocaml.doc "Temporary access token."]
}
[@@ocaml.doc ""]

type nonrec get_access_token_request = {
  token_properties : max_size3_string_list option;
      [@ocaml.doc "Token properties to validate against those present in the JWT token."]
  token : token_string; [@ocaml.doc "Refresh token, encoded as a JWT token."]
}
[@@ocaml.doc ""]

type nonrec extend_license_consumption_response = {
  expiration : iso8601_date_time option;
      [@ocaml.doc "Date and time at which the license consumption expires."]
  license_consumption_token : string_ option; [@ocaml.doc "License consumption token."]
}
[@@ocaml.doc ""]

type nonrec extend_license_consumption_request = {
  dry_run : boolean_ option;
      [@ocaml.doc
        "Checks whether you have the required permissions for the action, without actually making \
         the request. Provides an error response if you do not have the required permissions."]
  license_consumption_token : string_; [@ocaml.doc "License consumption token."]
}
[@@ocaml.doc ""]

type nonrec entitlement_not_allowed_exception = { message : message option [@ocaml.doc ""] }
[@@ocaml.doc "The entitlement is not allowed."]

type nonrec entitlement_data = {
  unit_ : entitlement_data_unit; [@ocaml.doc "Entitlement data unit."]
  value : string_ option; [@ocaml.doc "Entitlement data value."]
  name : string_; [@ocaml.doc "Entitlement data name."]
}
[@@ocaml.doc "Data associated with an entitlement resource."]

type nonrec entitlement_data_list = entitlement_data list [@@ocaml.doc ""]

type nonrec digital_signature_method = JWT_PS384 [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec delete_token_response = unit [@@ocaml.doc ""]

type nonrec delete_token_request = { token_id : string_ [@ocaml.doc "Token ID."] } [@@ocaml.doc ""]

type nonrec delete_license_response = {
  deletion_date : iso8601_date_time option; [@ocaml.doc "Date when the license is deleted."]
  status : license_deletion_status option; [@ocaml.doc "License status."]
}
[@@ocaml.doc ""]

type nonrec delete_license_request = {
  source_version : string_; [@ocaml.doc "Current version of the license."]
  license_arn : arn; [@ocaml.doc "Amazon Resource Name (ARN) of the license."]
}
[@@ocaml.doc ""]

type nonrec delete_license_manager_report_generator_response = unit [@@ocaml.doc ""]

type nonrec delete_license_manager_report_generator_request = {
  license_manager_report_generator_arn : string_;
      [@ocaml.doc "Amazon Resource Name (ARN) of the report generator to be deleted."]
}
[@@ocaml.doc ""]

type nonrec delete_license_configuration_response = unit [@@ocaml.doc ""]

type nonrec delete_license_configuration_request = {
  license_configuration_arn : string_; [@ocaml.doc "ID of the license configuration."]
}
[@@ocaml.doc ""]

type nonrec delete_license_asset_ruleset_response = unit [@@ocaml.doc ""]

type nonrec delete_license_asset_ruleset_request = {
  license_asset_ruleset_arn : arn;
      [@ocaml.doc "Amazon Resource Name (ARN) of the license asset ruleset."]
}
[@@ocaml.doc ""]

type nonrec delete_license_asset_group_response = {
  status : license_asset_group_status; [@ocaml.doc "License asset group status."]
}
[@@ocaml.doc ""]

type nonrec delete_license_asset_group_request = {
  license_asset_group_arn : arn;
      [@ocaml.doc "Amazon Resource Name (ARN) of the license asset group."]
}
[@@ocaml.doc ""]

type nonrec delete_grant_response = {
  version : string_ option; [@ocaml.doc "Grant version."]
  status : grant_status option; [@ocaml.doc "Grant status."]
  grant_arn : arn option; [@ocaml.doc "Grant ARN."]
}
[@@ocaml.doc ""]

type nonrec delete_grant_request = {
  version : string_; [@ocaml.doc "Current version of the grant."]
  status_reason : status_reason_message option;
      [@ocaml.doc "The Status reason for the delete request."]
  grant_arn : arn; [@ocaml.doc "Amazon Resource Name (ARN) of the grant."]
}
[@@ocaml.doc ""]

type nonrec create_token_response = {
  token : token_string option; [@ocaml.doc "Refresh token, encoded as a JWT token."]
  token_type : token_type option; [@ocaml.doc "Token type."]
  token_id : string_ option; [@ocaml.doc "Token ID."]
}
[@@ocaml.doc ""]

type nonrec client_token = string [@@ocaml.doc ""]

type nonrec create_token_request = {
  client_token : client_token; [@ocaml.doc "Idempotency token, valid for 10 minutes."]
  token_properties : max_size3_string_list option;
      [@ocaml.doc
        "Data specified by the caller to be included in the JWT token. The data is mapped to the \
         amr claim of the JWT token."]
  expiration_in_days : integer option;
      [@ocaml.doc
        "Token expiration, in days, counted from token creation. The default is 365 days."]
  role_arns : arn_list option;
      [@ocaml.doc
        "Amazon Resource Name (ARN) of the IAM roles to embed in the token. License Manager does \
         not check whether the roles are in use."]
  license_arn : arn;
      [@ocaml.doc
        "Amazon Resource Name (ARN) of the license. The ARN is mapped to the aud claim of the JWT \
         token."]
}
[@@ocaml.doc ""]

type nonrec create_license_version_response = {
  status : license_status option; [@ocaml.doc "License status."]
  version : string_ option; [@ocaml.doc "New version of the license."]
  license_arn : arn option; [@ocaml.doc "License ARN."]
}
[@@ocaml.doc ""]

type nonrec create_license_version_request = {
  source_version : string_ option; [@ocaml.doc "Current version of the license."]
  client_token : client_token;
      [@ocaml.doc
        "Unique, case-sensitive identifier that you provide to ensure the idempotency of the \
         request."]
  status : license_status; [@ocaml.doc "License status."]
  consumption_configuration : consumption_configuration;
      [@ocaml.doc
        "Configuration for consumption of the license. Choose a provisional configuration for \
         workloads running with continuous connectivity. Choose a borrow configuration for \
         workloads with offline usage."]
  entitlements : entitlement_list; [@ocaml.doc "License entitlements."]
  license_metadata : metadata_list option; [@ocaml.doc "Information about the license."]
  validity : datetime_range;
      [@ocaml.doc "Date and time range during which the license is valid, in ISO8601-UTC format."]
  home_region : string_; [@ocaml.doc "Home Region of the license."]
  issuer : issuer; [@ocaml.doc "License issuer."]
  product_name : string_; [@ocaml.doc "Product name."]
  license_name : string_; [@ocaml.doc "License name."]
  license_arn : arn; [@ocaml.doc "Amazon Resource Name (ARN) of the license."]
}
[@@ocaml.doc ""]

type nonrec create_license_response = {
  version : string_ option; [@ocaml.doc "License version."]
  status : license_status option; [@ocaml.doc "License status."]
  license_arn : arn option; [@ocaml.doc "Amazon Resource Name (ARN) of the license."]
}
[@@ocaml.doc ""]

type nonrec create_license_request = {
  tags : tag_list option;
      [@ocaml.doc
        "Tags to add to the license. For more information about tagging support in License \
         Manager, see the {{: \
         https://docs.aws.amazon.com/license-manager/latest/APIReference/API_TagResource.html \
         }TagResource} operation."]
  client_token : client_token;
      [@ocaml.doc
        "Unique, case-sensitive identifier that you provide to ensure the idempotency of the \
         request."]
  license_metadata : metadata_list option; [@ocaml.doc "Information about the license."]
  consumption_configuration : consumption_configuration;
      [@ocaml.doc
        "Configuration for consumption of the license. Choose a provisional configuration for \
         workloads running with continuous connectivity. Choose a borrow configuration for \
         workloads with offline usage."]
  beneficiary : string_; [@ocaml.doc "License beneficiary."]
  entitlements : entitlement_list; [@ocaml.doc "License entitlements."]
  validity : datetime_range;
      [@ocaml.doc "Date and time range during which the license is valid, in ISO8601-UTC format."]
  home_region : string_; [@ocaml.doc "Home Region for the license."]
  issuer : issuer; [@ocaml.doc "License issuer."]
  product_sk_u : string_; [@ocaml.doc "Product SKU."]
  product_name : string_; [@ocaml.doc "Product name."]
  license_name : string_; [@ocaml.doc "License name."]
}
[@@ocaml.doc ""]

type nonrec create_license_manager_report_generator_response = {
  license_manager_report_generator_arn : string_ option;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the new report generator."]
}
[@@ocaml.doc ""]

type nonrec create_license_manager_report_generator_request = {
  tags : tag_list option; [@ocaml.doc "Tags to add to the report generator."]
  description : string_ option; [@ocaml.doc "Description of the report generator."]
  client_token : client_request_token;
      [@ocaml.doc
        "Unique, case-sensitive identifier that you provide to ensure the idempotency of the \
         request."]
  report_frequency : report_frequency;
      [@ocaml.doc
        "Frequency by which reports are generated. Reports can be generated daily, monthly, or \
         weekly."]
  report_context : report_context;
      [@ocaml.doc "Defines the type of license configuration the report generator tracks."]
  type_ : report_type_list;
      [@ocaml.doc
        "Type of reports to generate. The following report types an be generated:\n\n\
        \ \n\
         {ul {- License configuration report - Reports the number and details of consumed licenses \
         for a license configuration.} {- Resource report - Reports the tracked licenses and \
         resource consumption for a license configuration.}}"]
  report_generator_name : report_generator_name; [@ocaml.doc "Name of the report generator."]
}
[@@ocaml.doc ""]

type nonrec create_license_conversion_task_for_resource_response = {
  license_conversion_task_id : license_conversion_task_id option;
      [@ocaml.doc "The ID of the created license type conversion task."]
}
[@@ocaml.doc ""]

type nonrec create_license_conversion_task_for_resource_request = {
  destination_license_context : license_conversion_context;
      [@ocaml.doc
        "Information that identifies the license type you are converting to. For the structure of \
         the destination license, see {{: \
         https://docs.aws.amazon.com/license-manager/latest/userguide/conversion-procedures.html#conversion-cli \
         }Convert a license type using the CLI } in the {i License Manager User Guide}."]
  source_license_context : license_conversion_context;
      [@ocaml.doc
        "Information that identifies the license type you are converting from. For the structure \
         of the source license, see {{: \
         https://docs.aws.amazon.com/license-manager/latest/userguide/conversion-procedures.html#conversion-cli \
         }Convert a license type using the CLI } in the {i License Manager User Guide}."]
  resource_arn : arn;
      [@ocaml.doc
        "Amazon Resource Name (ARN) of the resource you are converting the license type for."]
}
[@@ocaml.doc ""]

type nonrec create_license_configuration_response = {
  license_configuration_arn : string_ option;
      [@ocaml.doc "Amazon Resource Name (ARN) of the license configuration."]
}
[@@ocaml.doc ""]

type nonrec create_license_configuration_request = {
  license_expiry : box_long option; [@ocaml.doc "License configuration expiry."]
  product_information_list : product_information_list option; [@ocaml.doc "Product information."]
  disassociate_when_not_found : box_boolean option;
      [@ocaml.doc "When true, disassociates a resource when software is uninstalled."]
  tags : tag_list option; [@ocaml.doc "Tags to add to the license configuration."]
  license_rules : string_list option;
      [@ocaml.doc
        "License rules. The syntax is #name=value (for example, \
         #allowedTenancy=EC2-DedicatedHost). The available rules vary by dimension, as follows.\n\n\
        \ \n\
         {ul {- [Cores] dimension: [allowedTenancy] | [licenseAffinityToHost] | [maximumCores] | \
         [minimumCores]} {- [Instances] dimension: [allowedTenancy] | [maximumVcpus] | \
         [minimumVcpus]} {- [Sockets] dimension: [allowedTenancy] | [licenseAffinityToHost] | \
         [maximumSockets] | [minimumSockets]} {- [vCPUs] dimension: [allowedTenancy] | \
         [honorVcpuOptimization] | [maximumVcpus] | [minimumVcpus]}}\n\
        \ The unit for [licenseAffinityToHost] is days and the range is 1 to 180. The possible \
         values for [allowedTenancy] are [EC2-Default], [EC2-DedicatedHost], and \
         [EC2-DedicatedInstance]. The possible values for [honorVcpuOptimization] are [True] and \
         [False]."]
  license_count_hard_limit : box_boolean option;
      [@ocaml.doc
        "Indicates whether hard or soft license enforcement is used. Exceeding a hard limit blocks \
         the launch of new instances."]
  license_count : box_long option;
      [@ocaml.doc "Number of licenses managed by the license configuration."]
  license_counting_type : license_counting_type;
      [@ocaml.doc "Dimension used to track the license inventory."]
  description : string_ option; [@ocaml.doc "Description of the license configuration."]
  name : string_; [@ocaml.doc "Name of the license configuration."]
}
[@@ocaml.doc ""]

type nonrec create_license_asset_ruleset_response = {
  license_asset_ruleset_arn : string_;
      [@ocaml.doc "Amazon Resource Name (ARN) of the license asset ruleset."]
}
[@@ocaml.doc ""]

type nonrec create_license_asset_ruleset_request = {
  client_token : string_;
      [@ocaml.doc
        "Unique, case-sensitive identifier that you provide to ensure the idempotency of the \
         request."]
  tags : tag_list option; [@ocaml.doc "Tags to add to the license asset ruleset."]
  rules : license_asset_rule_list; [@ocaml.doc "License asset rules."]
  description : license_asset_resource_description option;
      [@ocaml.doc "License asset ruleset description."]
  name : license_asset_resource_name; [@ocaml.doc "License asset ruleset name."]
}
[@@ocaml.doc ""]

type nonrec create_license_asset_group_response = {
  status : string_; [@ocaml.doc "License asset group status."]
  license_asset_group_arn : string_;
      [@ocaml.doc "Amazon Resource Name (ARN) of the license asset group."]
}
[@@ocaml.doc ""]

type nonrec create_license_asset_group_request = {
  client_token : string_;
      [@ocaml.doc
        "Unique, case-sensitive identifier that you provide to ensure the idempotency of the \
         request."]
  tags : tag_list option; [@ocaml.doc "Tags to add to the license asset group."]
  properties : license_asset_group_property_list option;
      [@ocaml.doc "License asset group properties."]
  associated_license_asset_ruleset_ar_ns : license_asset_ruleset_arn_list;
      [@ocaml.doc "ARNs of associated license asset rulesets."]
  license_asset_group_configurations : license_asset_group_configuration_list;
      [@ocaml.doc "License asset group configurations."]
  description : license_asset_resource_description option;
      [@ocaml.doc "License asset group description."]
  name : license_asset_resource_name; [@ocaml.doc "License asset group name."]
}
[@@ocaml.doc ""]

type nonrec create_grant_version_response = {
  version : string_ option; [@ocaml.doc "New version of the grant."]
  status : grant_status option; [@ocaml.doc "Grant status."]
  grant_arn : arn option; [@ocaml.doc "Grant ARN."]
}
[@@ocaml.doc ""]

type nonrec create_grant_version_request = {
  options : options option; [@ocaml.doc "The options specified for the grant."]
  source_version : string_ option; [@ocaml.doc "Current version of the grant."]
  status_reason : status_reason_message option; [@ocaml.doc "Grant status reason."]
  status : grant_status option; [@ocaml.doc "Grant status."]
  allowed_operations : allowed_operation_list option;
      [@ocaml.doc "Allowed operations for the grant."]
  grant_name : string_ option; [@ocaml.doc "Grant name."]
  grant_arn : arn; [@ocaml.doc "Amazon Resource Name (ARN) of the grant."]
  client_token : client_token;
      [@ocaml.doc
        "Unique, case-sensitive identifier that you provide to ensure the idempotency of the \
         request."]
}
[@@ocaml.doc ""]

type nonrec create_grant_response = {
  version : string_ option; [@ocaml.doc "Grant version."]
  status : grant_status option; [@ocaml.doc "Grant status."]
  grant_arn : arn option; [@ocaml.doc "Grant ARN."]
}
[@@ocaml.doc ""]

type nonrec create_grant_request = {
  tags : tag_list option;
      [@ocaml.doc
        "Tags to add to the grant. For more information about tagging support in License Manager, \
         see the {{: \
         https://docs.aws.amazon.com/license-manager/latest/APIReference/API_TagResource.html \
         }TagResource} operation."]
  allowed_operations : allowed_operation_list; [@ocaml.doc "Allowed operations for the grant."]
  home_region : string_; [@ocaml.doc "Home Region of the grant."]
  principals : principal_arn_list;
      [@ocaml.doc
        "The grant principals. You can specify one of the following as an Amazon Resource Name \
         (ARN):\n\n\
        \ \n\
         {ul {- An Amazon Web Services account, which includes only the account specified.}}\n\
        \ \n\
         {ul {- An organizational unit (OU), which includes all accounts in the OU.}}\n\
        \ \n\
         {ul {- An organization, which will include all accounts across your organization.}}"]
  license_arn : arn; [@ocaml.doc "Amazon Resource Name (ARN) of the license."]
  grant_name : string_; [@ocaml.doc "Grant name."]
  client_token : client_token;
      [@ocaml.doc
        "Unique, case-sensitive identifier that you provide to ensure the idempotency of the \
         request."]
}
[@@ocaml.doc ""]

type nonrec checkout_type = PERPETUAL [@ocaml.doc ""] | PROVISIONAL [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec checkout_license_response = {
  license_arn : string_ option; [@ocaml.doc "Amazon Resource Name (ARN) of the checkout license."]
  expiration : iso8601_date_time option;
      [@ocaml.doc "Date and time at which the license checkout expires."]
  issued_at : iso8601_date_time option;
      [@ocaml.doc "Date and time at which the license checkout is issued."]
  node_id : string_ option; [@ocaml.doc "Node ID."]
  signed_token : signed_token option; [@ocaml.doc "Signed token."]
  entitlements_allowed : entitlement_data_list option; [@ocaml.doc "Allowed license entitlements."]
  license_consumption_token : string_ option; [@ocaml.doc "License consumption token."]
  checkout_type : checkout_type option; [@ocaml.doc "Checkout type."]
}
[@@ocaml.doc ""]

type nonrec checkout_license_request = {
  node_id : string_ option; [@ocaml.doc "Node ID."]
  beneficiary : string_ option; [@ocaml.doc "License beneficiary."]
  client_token : client_token;
      [@ocaml.doc
        "Unique, case-sensitive identifier that you provide to ensure the idempotency of the \
         request."]
  entitlements : entitlement_data_list; [@ocaml.doc "License entitlements."]
  key_fingerprint : string_; [@ocaml.doc "Key fingerprint identifying the license."]
  checkout_type : checkout_type; [@ocaml.doc "Checkout type."]
  product_sk_u : string_; [@ocaml.doc "Product SKU."]
}
[@@ocaml.doc ""]

type nonrec checkout_borrow_license_response = {
  checkout_metadata : metadata_list option; [@ocaml.doc "Information about constraints."]
  expiration : iso8601_date_time option;
      [@ocaml.doc "Date and time at which the license checkout expires."]
  issued_at : iso8601_date_time option;
      [@ocaml.doc "Date and time at which the license checkout is issued."]
  signed_token : signed_token option; [@ocaml.doc "Signed token."]
  node_id : string_ option; [@ocaml.doc "Node ID."]
  entitlements_allowed : entitlement_data_list option; [@ocaml.doc "Allowed license entitlements."]
  license_consumption_token : string_ option; [@ocaml.doc "License consumption token."]
  license_arn : arn option; [@ocaml.doc "Amazon Resource Name (ARN) of the license."]
}
[@@ocaml.doc ""]

type nonrec checkout_borrow_license_request = {
  client_token : client_token;
      [@ocaml.doc
        "Unique, case-sensitive identifier that you provide to ensure the idempotency of the \
         request."]
  checkout_metadata : metadata_list option; [@ocaml.doc "Information about constraints."]
  node_id : string_ option; [@ocaml.doc "Node ID."]
  digital_signature_method : digital_signature_method;
      [@ocaml.doc
        "Digital signature method. The possible value is JSON Web Signature (JWS) algorithm PS384. \
         For more information, see {{: https://tools.ietf.org/html/rfc7518#section-3.5 }RFC 7518 \
         Digital Signature with RSASSA-PSS}."]
  entitlements : entitlement_data_list;
      [@ocaml.doc "License entitlements. Partial checkouts are not supported."]
  license_arn : arn;
      [@ocaml.doc
        "Amazon Resource Name (ARN) of the license. The license must use the borrow consumption \
         configuration."]
}
[@@ocaml.doc ""]

type nonrec check_in_license_response = unit [@@ocaml.doc ""]

type nonrec check_in_license_request = {
  beneficiary : string_ option; [@ocaml.doc "License beneficiary."]
  license_consumption_token : string_; [@ocaml.doc "License consumption token."]
}
[@@ocaml.doc ""]

type nonrec accept_grant_response = {
  version : string_ option; [@ocaml.doc "Grant version."]
  status : grant_status option; [@ocaml.doc "Grant status."]
  grant_arn : arn option; [@ocaml.doc "Grant ARN."]
}
[@@ocaml.doc ""]

type nonrec accept_grant_request = {
  grant_arn : arn; [@ocaml.doc "Amazon Resource Name (ARN) of the grant."]
}
[@@ocaml.doc ""]
