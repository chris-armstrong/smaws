type nonrec zoned_date_time = string [@@ocaml.doc ""]

type nonrec year_month_day = string [@@ocaml.doc ""]

type nonrec value = string [@@ocaml.doc ""]

type nonrec values = value list [@@ocaml.doc ""]

type nonrec date_interval = {
  end_ : year_month_day;
      [@ocaml.doc
        "The end of the time period. The end date is exclusive. For example, if [end] is \
         [2017-05-01], Amazon Web Services retrieves cost and usage data from the start date up \
         to, but not including, [2017-05-01]."]
  start : year_month_day;
      [@ocaml.doc
        "The beginning of the time period. The start date is inclusive. For example, if [start] is \
         [2017-01-01], Amazon Web Services retrieves cost and usage data starting at [2017-01-01] \
         up to the end date. The start date must be equal to or no later than the current date to \
         avoid a validation error."]
}
[@@ocaml.doc "The time period of the request."]

type nonrec reservation_group_key = string [@@ocaml.doc ""]

type nonrec reservation_group_value = string [@@ocaml.doc ""]

type nonrec attribute_value = string [@@ocaml.doc ""]

type nonrec attribute_type = string [@@ocaml.doc ""]

type nonrec attributes = (attribute_type * attribute_value) list [@@ocaml.doc ""]

type nonrec utilization_percentage = string [@@ocaml.doc ""]

type nonrec utilization_percentage_in_units = string [@@ocaml.doc ""]

type nonrec purchased_hours = string [@@ocaml.doc ""]

type nonrec purchased_units = string [@@ocaml.doc ""]

type nonrec total_actual_hours = string [@@ocaml.doc ""]

type nonrec total_actual_units = string [@@ocaml.doc ""]

type nonrec unused_hours = string [@@ocaml.doc ""]

type nonrec unused_units = string [@@ocaml.doc ""]

type nonrec on_demand_cost_of_ri_hours_used = string [@@ocaml.doc ""]

type nonrec net_ri_savings = string [@@ocaml.doc ""]

type nonrec total_potential_ri_savings = string [@@ocaml.doc ""]

type nonrec amortized_upfront_fee = string [@@ocaml.doc ""]

type nonrec amortized_recurring_fee = string [@@ocaml.doc ""]

type nonrec total_amortized_fee = string [@@ocaml.doc ""]

type nonrec ri_cost_for_unused_hours = string [@@ocaml.doc ""]

type nonrec realized_savings = string [@@ocaml.doc ""]

type nonrec unrealized_savings = string [@@ocaml.doc ""]

type nonrec reservation_aggregates = {
  unrealized_savings : unrealized_savings option;
      [@ocaml.doc "The unrealized savings because of purchasing and using a reservation."]
  realized_savings : realized_savings option;
      [@ocaml.doc "The realized savings because of purchasing and using a reservation."]
  ri_cost_for_unused_hours : ri_cost_for_unused_hours option;
      [@ocaml.doc "The cost of unused hours for your reservation."]
  total_amortized_fee : total_amortized_fee option;
      [@ocaml.doc "The total cost of your reservation. It's amortized over the reservation period."]
  amortized_recurring_fee : amortized_recurring_fee option;
      [@ocaml.doc
        "The monthly cost of your reservation. It's amortized over the reservation period."]
  amortized_upfront_fee : amortized_upfront_fee option;
      [@ocaml.doc
        "The upfront cost of your reservation. It's amortized over the reservation period."]
  total_potential_ri_savings : total_potential_ri_savings option;
      [@ocaml.doc "How much you might save if you use your entire reservation."]
  net_ri_savings : net_ri_savings option;
      [@ocaml.doc
        "How much you saved due to purchasing and utilizing reservation. Amazon Web Services \
         calculates this by subtracting {!type-reservation_aggregates.total_amortized_fee} from \
         {!type-reservation_aggregates.on_demand_cost_of_ri_hours_used}."]
  on_demand_cost_of_ri_hours_used : on_demand_cost_of_ri_hours_used option;
      [@ocaml.doc "How much your reservation costs if charged On-Demand rates."]
  unused_units : unused_units option;
      [@ocaml.doc
        "The number of Amazon EC2 reservation hours that you didn't use. It's converted to \
         normalized units. Normalized units are available only for Amazon EC2 usage after November \
         11, 2017."]
  unused_hours : unused_hours option;
      [@ocaml.doc "The number of reservation hours that you didn't use."]
  total_actual_units : total_actual_units option;
      [@ocaml.doc
        "The total number of Amazon EC2 reservation hours that you used. It's converted to \
         normalized units. Normalized units are available only for Amazon EC2 usage after November \
         11, 2017."]
  total_actual_hours : total_actual_hours option;
      [@ocaml.doc "The total number of reservation hours that you used."]
  purchased_units : purchased_units option;
      [@ocaml.doc
        "The number of Amazon EC2 reservation hours that you purchased. It's converted to \
         normalized units. Normalized units are available only for Amazon EC2 usage after November \
         11, 2017."]
  purchased_hours : purchased_hours option;
      [@ocaml.doc "How many reservation hours that you purchased."]
  utilization_percentage_in_units : utilization_percentage_in_units option;
      [@ocaml.doc
        "The percentage of Amazon EC2 reservation time that you used. It's converted to normalized \
         units. Normalized units are available only for Amazon EC2 usage after November 11, 2017."]
  utilization_percentage : utilization_percentage option;
      [@ocaml.doc "The percentage of reservation time that you used."]
}
[@@ocaml.doc "The aggregated numbers for your reservation usage."]

type nonrec reservation_utilization_group = {
  utilization : reservation_aggregates option;
      [@ocaml.doc "How much you used this group of reservations."]
  attributes : attributes option; [@ocaml.doc "The attributes for this group of reservations."]
  value : reservation_group_value option;
      [@ocaml.doc "The value of a specific reservation attribute."]
  key : reservation_group_key option; [@ocaml.doc "The key for a specific reservation attribute."]
}
[@@ocaml.doc "A group of reservations that share a set of attributes."]

type nonrec reservation_utilization_groups = reservation_utilization_group list [@@ocaml.doc ""]

type nonrec utilization_by_time = {
  total : reservation_aggregates option;
      [@ocaml.doc "The total number of reservation hours that were used."]
  groups : reservation_utilization_groups option;
      [@ocaml.doc "The groups that this utilization result uses."]
  time_period : date_interval option;
      [@ocaml.doc "The period of time that this utilization was used for."]
}
[@@ocaml.doc "The amount of utilization, in hours."]

type nonrec utilizations_by_time = utilization_by_time list [@@ocaml.doc ""]

type nonrec generic_string = string [@@ocaml.doc ""]

type nonrec usage_services = generic_string list [@@ocaml.doc ""]

type nonrec arn = string [@@ocaml.doc ""]

type nonrec update_cost_category_definition_response = {
  effective_start : zoned_date_time option;
      [@ocaml.doc
        "The cost category's effective start date. It can only be a billing start date (first day \
         of the month)."]
  cost_category_arn : arn option; [@ocaml.doc "The unique identifier for your cost category."]
}
[@@ocaml.doc ""]

type nonrec cost_category_rule_version = CostCategoryExpressionV1 [@ocaml.doc ""]
[@@ocaml.doc "The rule schema version in this particular cost category."]

type nonrec cost_category_value = string [@@ocaml.doc ""]

type nonrec dimension =
  | ANOMALY_TOTAL_IMPACT_PERCENTAGE [@ocaml.doc ""]
  | ANOMALY_TOTAL_IMPACT_ABSOLUTE [@ocaml.doc ""]
  | INVOICING_ENTITY [@ocaml.doc ""]
  | AGREEMENT_END_DATE_TIME_BEFORE [@ocaml.doc ""]
  | AGREEMENT_END_DATE_TIME_AFTER [@ocaml.doc ""]
  | PAYMENT_OPTION [@ocaml.doc ""]
  | SAVINGS_PLAN_ARN [@ocaml.doc ""]
  | SAVINGS_PLANS_TYPE [@ocaml.doc ""]
  | RIGHTSIZING_TYPE [@ocaml.doc ""]
  | RESOURCE_ID [@ocaml.doc ""]
  | RESERVATION_ID [@ocaml.doc ""]
  | BILLING_ENTITY [@ocaml.doc ""]
  | INSTANCE_TYPE_FAMILY [@ocaml.doc ""]
  | CACHE_ENGINE [@ocaml.doc ""]
  | DATABASE_ENGINE [@ocaml.doc ""]
  | DEPLOYMENT_OPTION [@ocaml.doc ""]
  | LEGAL_ENTITY_NAME [@ocaml.doc ""]
  | SUBSCRIPTION_ID [@ocaml.doc ""]
  | PLATFORM [@ocaml.doc ""]
  | SCOPE [@ocaml.doc ""]
  | TENANCY [@ocaml.doc ""]
  | OPERATING_SYSTEM [@ocaml.doc ""]
  | RECORD_TYPE [@ocaml.doc ""]
  | USAGE_TYPE_GROUP [@ocaml.doc ""]
  | USAGE_TYPE [@ocaml.doc ""]
  | SERVICE_CODE [@ocaml.doc ""]
  | SERVICE [@ocaml.doc ""]
  | REGION [@ocaml.doc ""]
  | PURCHASE_TYPE [@ocaml.doc ""]
  | OPERATION [@ocaml.doc ""]
  | LINKED_ACCOUNT_NAME [@ocaml.doc ""]
  | PAYER_ACCOUNT [@ocaml.doc ""]
  | LINKED_ACCOUNT [@ocaml.doc ""]
  | INSTANCE_TYPE [@ocaml.doc ""]
  | AZ [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec match_option =
  | GREATER_THAN_OR_EQUAL [@ocaml.doc ""]
  | CASE_INSENSITIVE [@ocaml.doc ""]
  | CASE_SENSITIVE [@ocaml.doc ""]
  | CONTAINS [@ocaml.doc ""]
  | ENDS_WITH [@ocaml.doc ""]
  | STARTS_WITH [@ocaml.doc ""]
  | ABSENT [@ocaml.doc ""]
  | EQUALS [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec match_options = match_option list [@@ocaml.doc ""]

type nonrec dimension_values = {
  match_options : match_options option;
      [@ocaml.doc
        "The match options that you can use to filter your results.\n\n\
        \  {!type-dimension_values.match_options} is only applicable for actions related to cost \
         category and Anomaly Subscriptions. Refer to the documentation for each specific API to \
         see what is supported.\n\n\
        \ The default values for {!type-dimension_values.match_options} are [EQUALS] and \
         [CASE_SENSITIVE]."]
  values : values option;
      [@ocaml.doc
        "The metadata values that you can use to filter and group your results. You can use \
         [GetDimensionValues] to find specific values."]
  key : dimension option;
      [@ocaml.doc
        "The names of the metadata types that you can use to filter and group your results. For \
         example, [AZ] returns a list of Availability Zones.\n\n\
        \ Not all dimensions are supported in each API. Refer to the documentation for each \
         specific API to see what is supported.\n\n\
        \  [LINKED_ACCOUNT_NAME] and [SERVICE_CODE] can only be used in {{: \
         https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_CostCategoryRule.html \
         }CostCategoryRule}.\n\n\
        \  [ANOMALY_TOTAL_IMPACT_ABSOLUTE] and [ANOMALY_TOTAL_IMPACT_PERCENTAGE] can only be used \
         in {{: \
         https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_AnomalySubscription.html \
         }AnomalySubscriptions}."]
}
[@@ocaml.doc
  "The metadata that you can use to filter and group your results. You can use \
   [GetDimensionValues] to find specific values."]

type nonrec tag_key = string [@@ocaml.doc ""]

type nonrec tag_values = {
  match_options : match_options option;
      [@ocaml.doc
        "The match options that you can use to filter your results. \
         {!type-tag_values.match_options} is only applicable for actions related to cost category. \
         The default values for {!type-tag_values.match_options} are [EQUALS] and \
         [CASE_SENSITIVE]."]
  values : values option; [@ocaml.doc "The specific value of the tag."]
  key : tag_key option; [@ocaml.doc "The key for the tag."]
}
[@@ocaml.doc
  "The values that are available for a tag.\n\n\
  \ If {!type-tag_values.values} and {!type-tag_values.key} aren't specified, the [ABSENT] \
   {!type-match_option} is applied to all tags. That is, it's filtered on resources with no tags.\n\n\
  \ If {!type-tag_values.key} is provided and {!type-tag_values.values} isn't specified, the \
   [ABSENT] {!type-match_option} is applied to the tag {!type-tag_values.key} only. That is, it's \
   filtered on resources without the given tag key."]

type nonrec cost_category_name = string [@@ocaml.doc ""]

type nonrec cost_category_values = {
  match_options : match_options option;
      [@ocaml.doc
        "The match options that you can use to filter your results. MatchOptions is only \
         applicable for actions related to cost category. The default values for \
         {!type-cost_category_values.match_options} is [EQUALS] and [CASE_SENSITIVE]."]
  values : values option; [@ocaml.doc "The specific value of the cost category."]
  key : cost_category_name option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The Cost Categories values used for filtering the costs.\n\n\
  \ If {!type-cost_category_values.values} and {!type-cost_category_values.key} are not specified, \
   the [ABSENT] {!type-match_option} is applied to all Cost Categories. That is, it filters on \
   resources that aren't mapped to any Cost Categories.\n\n\
  \ If {!type-cost_category_values.values} is provided and {!type-cost_category_values.key} isn't \
   specified, the [ABSENT] {!type-match_option} is applied to the Cost Categories \
   {!type-cost_category_values.key} only. That is, it filters on resources without the given Cost \
   Categories key."]

type expression = {
  cost_categories : cost_category_values option;
      [@ocaml.doc "The filter that's based on {!type-cost_category} values."]
  tags : tag_values option; [@ocaml.doc "The specific [Tag] to use for {!type-expression}."]
  dimensions : dimension_values option;
      [@ocaml.doc "The specific {!type-dimension} to use for {!type-expression}."]
  not : expression option;
      [@ocaml.doc "Return results that don't match a {!type-dimension} object."]
  and_ : expressions option;
      [@ocaml.doc "Return results that match both {!type-dimension} objects."]
  \#or : expressions option;
      [@ocaml.doc "Return results that match either {!type-dimension} object."]
}
[@@ocaml.doc
  "Use {!type-expression} to filter in various Cost Explorer APIs.\n\n\
  \ Not all {!type-expression} types are supported in each API. Refer to the documentation for \
   each specific API to see what is supported.\n\n\
  \ There are two patterns:\n\n\
  \ \n\
   {ul {- Simple dimension values.\n\n\
  \ \n\
   {ul {- There are three types of simple dimension values: {!type-expression.cost_categories}, \
   {!type-expression.tags}, and {!type-expression.dimensions}.\n\n\
  \ \n\
   {ul {- Specify the {!type-expression.cost_categories} field to define a filter that acts on \
   Cost Categories.} {- Specify the {!type-expression.tags} field to define a filter that acts on \
   Cost Allocation Tags.} {- Specify the {!type-expression.dimensions} field to define a filter \
   that acts on the {{: \
   https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_DimensionValues.html } \
   [DimensionValues] }.}}} {- For each filter type, you can set the dimension name and values for \
   the filters that you plan to use.\n\n\
  \ \n\
   {ul {- For example, you can filter for [REGION==us-east-1 OR REGION==us-west-1]. For \
   [GetRightsizingRecommendation], the Region is a full name (for example, [REGION==US East (N. \
   Virginia)].} {- The corresponding {!type-expression} for this example is as follows: [{ \
   \"Dimensions\": { \"Key\": \"REGION\", \"Values\": \\[ \"us-east-1\", \"us-west-1\" \\] } }]} \
   {- As shown in the previous example, lists of dimension values are combined with [OR] when \
   applying the filter.}}} {- You can also set different match options to further control how the \
   filter behaves. Not all APIs support match options. Refer to the documentation for each \
   specific API to see what is supported.\n\n\
  \ \n\
   {ul {- For example, you can filter for linked account names that start with \"a\".} {- The \
   corresponding {!type-expression} for this example is as follows: [{ \"Dimensions\": { \"Key\": \
   \"LINKED_ACCOUNT_NAME\", \"MatchOptions\": \\[ \"STARTS_WITH\" \\], \"Values\": \\[ \"a\" \\] } \
   }]}}}}} {- Compound {!type-expression} types with logical operations.\n\n\
  \ \n\
   {ul {- You can use multiple {!type-expression} types and the logical operators [AND/OR/NOT] to \
   create a list of one or more {!type-expression} objects. By doing this, you can filter by more \
   advanced options.} {- For example, you can filter by [((REGION == us-east-1 OR REGION == \
   us-west-1) OR (TAG.Type == Type1)) AND (USAGE_TYPE != DataTransfer)].} {- The corresponding \
   {!type-expression} for this example is as follows: [{ \"And\": \\[ {\"Or\": \\[ \
   {\"Dimensions\": { \"Key\": \"REGION\", \"Values\": \\[ \"us-east-1\", \"us-west-1\" \\] }}, \
   {\"Tags\": { \"Key\": \"TagName\", \"Values\": \\[\"Value1\"\\] } } \\]}, {\"Not\": \
   {\"Dimensions\": { \"Key\": \"USAGE_TYPE\", \"Values\": \\[\"DataTransfer\"\\] }}} \\] } ]}}\n\
  \  Because each {!type-expression} can have only one operator, the service returns an error if \
   more than one is specified. The following example shows an {!type-expression} object that \
   creates an error: [ { \"And\": \\[ ... \\], \"Dimensions\": { \"Key\": \"USAGE_TYPE\", \
   \"Values\": \\[ \"DataTransfer\" \\] } } ] \n\n\
  \ The following is an example of the corresponding error message: [\"Expression has more than \
   one roots. Only one root operator is allowed for each expression: And, Or, Not, Dimensions, \
   Tags, CostCategories\"]}}\n\
  \  For the [GetRightsizingRecommendation] action, a combination of OR and NOT isn't supported. \
   OR isn't supported between different dimensions, or dimensions and tags. NOT operators aren't \
   supported. Dimensions are also limited to [LINKED_ACCOUNT], [REGION], or [RIGHTSIZING_TYPE].\n\n\
  \ For the [GetReservationPurchaseRecommendation] action, only NOT is supported. AND and OR \
   aren't supported. Dimensions are limited to [LINKED_ACCOUNT]."]

and expressions = expression list [@@ocaml.doc ""]

type nonrec cost_category_inherited_value_dimension_name =
  | TAG [@ocaml.doc ""]
  | LINKED_ACCOUNT_NAME [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec cost_category_inherited_value_dimension = {
  dimension_key : generic_string option; [@ocaml.doc "The key to extract cost category values."]
  dimension_name : cost_category_inherited_value_dimension_name option;
      [@ocaml.doc
        "The name of the dimension that's used to group costs.\n\n\
        \ If you specify [LINKED_ACCOUNT_NAME], the cost category value is based on account name. \
         If you specify [TAG], the cost category value is based on the value of the specified tag \
         key."]
}
[@@ocaml.doc
  "When you create or update a cost category, you can define the {!type-cost_category_rule} rule \
   type as [INHERITED_VALUE]. This rule type adds the flexibility to define a rule that \
   dynamically inherits the cost category value from the dimension value that's defined by \
   {!type-cost_category_inherited_value_dimension}. For example, suppose that you want to \
   dynamically group costs that are based on the value of a specific tag key. First, choose an \
   inherited value rule type, and then choose the tag dimension and specify the tag key to use."]

type nonrec cost_category_rule_type = INHERITED_VALUE [@ocaml.doc ""] | REGULAR [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec cost_category_rule = {
  type_ : cost_category_rule_type option;
      [@ocaml.doc
        "You can define the {!type-cost_category_rule} rule type as either [REGULAR] or \
         [INHERITED_VALUE]. The [INHERITED_VALUE] rule type adds the flexibility to define a rule \
         that dynamically inherits the cost category value. This value is from the dimension value \
         that's defined by {!type-cost_category_inherited_value_dimension}. For example, suppose \
         that you want to costs to be dynamically grouped based on the value of a specific tag \
         key. First, choose an inherited value rule type, and then choose the tag dimension and \
         specify the tag key to use."]
  inherited_value : cost_category_inherited_value_dimension option;
      [@ocaml.doc
        "The value the line item is categorized as if the line item contains the matched dimension."]
  rule : expression option;
      [@ocaml.doc
        "An {{: \
         https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Expression.html \
         }Expression} object used to categorize costs. This supports dimensions, tags, and nested \
         expressions. Currently the only dimensions supported are [LINKED_ACCOUNT], \
         [SERVICE_CODE], [RECORD_TYPE], [LINKED_ACCOUNT_NAME], [REGION], and [USAGE_TYPE].\n\n\
        \  [RECORD_TYPE] is a dimension used for Cost Explorer APIs, and is also supported for \
         cost category expressions. This dimension uses different terms, depending on whether \
         you're using the console or API/JSON editor. For a detailed comparison, see {{: \
         https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/manage-cost-categories.html#cost-categories-terms \
         }Term Comparisons} in the {i Billing and Cost Management User Guide}."]
  value : cost_category_value option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "Rules are processed in order. If there are multiple rules that match the line item, then the \
   first rule to match is used to determine that cost category value."]

type nonrec cost_category_rules_list = cost_category_rule list [@@ocaml.doc ""]

type nonrec cost_category_split_charge_rule_targets_list = generic_string list [@@ocaml.doc ""]

type nonrec cost_category_split_charge_method =
  | EVEN [@ocaml.doc ""]
  | PROPORTIONAL [@ocaml.doc ""]
  | FIXED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec cost_category_split_charge_rule_parameter_type =
  | ALLOCATION_PERCENTAGES [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec cost_category_split_charge_rule_parameter_values_list = generic_string list
[@@ocaml.doc ""]

type nonrec cost_category_split_charge_rule_parameter = {
  values : cost_category_split_charge_rule_parameter_values_list;
      [@ocaml.doc "The parameter values."]
  type_ : cost_category_split_charge_rule_parameter_type; [@ocaml.doc "The parameter type."]
}
[@@ocaml.doc "The parameters for a split charge method."]

type nonrec cost_category_split_charge_rule_parameters_list =
  cost_category_split_charge_rule_parameter list
[@@ocaml.doc ""]

type nonrec cost_category_split_charge_rule = {
  parameters : cost_category_split_charge_rule_parameters_list option;
      [@ocaml.doc
        "The parameters for a split charge method. This is only required for the [FIXED] method."]
  method_ : cost_category_split_charge_method;
      [@ocaml.doc
        "The method that's used to define how to split your source costs across your targets. \n\n\
        \  [Proportional] - Allocates charges across your targets based on the proportional \
         weighted cost of each target.\n\n\
        \  [Fixed] - Allocates charges across your targets based on your defined allocation \
         percentage.\n\n\
        \ >[Even] - Allocates costs evenly across all targets."]
  targets : cost_category_split_charge_rule_targets_list;
      [@ocaml.doc
        "The cost category values that you want to split costs across. These values can't be used \
         as a source in other split charge rules."]
  source : generic_string;
      [@ocaml.doc
        "The cost category value that you want to split. That value can't be used as a source or a \
         target in other split charge rules. To indicate uncategorized costs, you can use an empty \
         string as the source."]
}
[@@ocaml.doc
  "Use the split charge rule to split the cost of one cost category value across several other \
   target values."]

type nonrec cost_category_split_charge_rules_list = cost_category_split_charge_rule list
[@@ocaml.doc ""]

type nonrec update_cost_category_definition_request = {
  split_charge_rules : cost_category_split_charge_rules_list option;
      [@ocaml.doc
        "The split charge rules used to allocate your charges between your cost category values."]
  default_value : cost_category_value option; [@ocaml.doc ""]
  rules : cost_category_rules_list;
      [@ocaml.doc
        "The {!type-expression} object used to categorize costs. For more information, see {{: \
         https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_CostCategoryRule.html \
         }CostCategoryRule }."]
  rule_version : cost_category_rule_version; [@ocaml.doc ""]
  effective_start : zoned_date_time option;
      [@ocaml.doc
        "The cost category's effective start date. It can only be a billing start date (first day \
         of the month). If the date isn't provided, it's the first day of the current month. Dates \
         can't be before the previous twelve months, or in the future."]
  cost_category_arn : arn; [@ocaml.doc "The unique identifier for your cost category."]
}
[@@ocaml.doc ""]

type nonrec error_message = string [@@ocaml.doc ""]

type nonrec service_quota_exceeded_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "You've reached the limit on the number of resources you can create, or exceeded the size of an \
   individual resource."]

type nonrec resource_not_found_exception = {
  resource_name : arn option; [@ocaml.doc ""]
  message : error_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The specified ARN in the request doesn't exist."]

type nonrec limit_exceeded_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc "You made too many calls in a short period of time. Try again later."]

type nonrec update_cost_allocation_tags_status_error = {
  message : error_message option;
      [@ocaml.doc "A message explaining why the action failed on this entry."]
  code : generic_string option;
      [@ocaml.doc "An error code representing why the action failed on this entry."]
  tag_key : tag_key option; [@ocaml.doc "The key for the cost allocation tag."]
}
[@@ocaml.doc
  "Gives a detailed description of the result of an action. It's on each cost allocation tag entry \
   in the request."]

type nonrec update_cost_allocation_tags_status_errors =
  update_cost_allocation_tags_status_error list
[@@ocaml.doc ""]

type nonrec update_cost_allocation_tags_status_response = {
  errors : update_cost_allocation_tags_status_errors option;
      [@ocaml.doc
        "A list of {!type-update_cost_allocation_tags_status_error} objects with error details \
         about each cost allocation tag that can't be updated. If there's no failure, an empty \
         array returns."]
}
[@@ocaml.doc ""]

type nonrec cost_allocation_tag_status = INACTIVE [@ocaml.doc ""] | ACTIVE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec cost_allocation_tag_status_entry = {
  status : cost_allocation_tag_status; [@ocaml.doc "The status of a cost allocation tag."]
  tag_key : tag_key; [@ocaml.doc "The key for the cost allocation tag."]
}
[@@ocaml.doc
  "The cost allocation tag status. The status of a key can either be active or inactive."]

type nonrec cost_allocation_tag_status_list = cost_allocation_tag_status_entry list [@@ocaml.doc ""]

type nonrec update_cost_allocation_tags_status_request = {
  cost_allocation_tags_status : cost_allocation_tag_status_list;
      [@ocaml.doc
        "The list of {!type-cost_allocation_tag_status_entry} objects that are used to update cost \
         allocation tags status for this request."]
}
[@@ocaml.doc ""]

type nonrec update_anomaly_subscription_response = {
  subscription_arn : generic_string; [@ocaml.doc "A cost anomaly subscription ARN."]
}
[@@ocaml.doc ""]

type nonrec nullable_non_negative_double = float [@@ocaml.doc ""]

type nonrec anomaly_subscription_frequency =
  | WEEKLY [@ocaml.doc ""]
  | IMMEDIATE [@ocaml.doc ""]
  | DAILY [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec monitor_arn_list = arn list [@@ocaml.doc ""]

type nonrec subscriber_address = string [@@ocaml.doc ""]

type nonrec subscriber_type = SNS [@ocaml.doc ""] | EMAIL [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec subscriber_status = DECLINED [@ocaml.doc ""] | CONFIRMED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec subscriber = {
  status : subscriber_status option;
      [@ocaml.doc "Indicates if the subscriber accepts the notifications."]
  type_ : subscriber_type option; [@ocaml.doc "The notification delivery channel."]
  address : subscriber_address option;
      [@ocaml.doc
        "The email address or SNS Amazon Resource Name (ARN). This depends on the \
         {!type-subscriber.type_}."]
}
[@@ocaml.doc "The recipient of {!type-anomaly_subscription} notifications."]

type nonrec subscribers = subscriber list [@@ocaml.doc ""]

type nonrec update_anomaly_subscription_request = {
  threshold_expression : expression option;
      [@ocaml.doc
        "The update to the {{: \
         https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Expression.html \
         }Expression} object used to specify the anomalies that you want to generate alerts for. \
         This supports dimensions and nested expressions. The supported dimensions are \
         [ANOMALY_TOTAL_IMPACT_ABSOLUTE] and [ANOMALY_TOTAL_IMPACT_PERCENTAGE], corresponding to \
         an anomaly\226\128\153s TotalImpact and TotalImpactPercentage, respectively (see {{: \
         https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Impact.html \
         }Impact} for more details). The supported nested expression types are [AND] and [OR]. The \
         match option [GREATER_THAN_OR_EQUAL] is required. Values must be numbers between 0 and \
         10,000,000,000 in string format.\n\n\
        \ You can specify either Threshold or ThresholdExpression, but not both.\n\n\
        \ The following are examples of valid ThresholdExpressions:\n\n\
        \ \n\
         {ul {- Absolute threshold: [{ \"Dimensions\": { \"Key\": \
         \"ANOMALY_TOTAL_IMPACT_ABSOLUTE\", \"MatchOptions\": \\[ \"GREATER_THAN_OR_EQUAL\" \\], \
         \"Values\": \\[ \"100\" \\] } }]} {- Percentage threshold: [{ \"Dimensions\": { \"Key\": \
         \"ANOMALY_TOTAL_IMPACT_PERCENTAGE\", \"MatchOptions\": \\[ \"GREATER_THAN_OR_EQUAL\" \\], \
         \"Values\": \\[ \"100\" \\] } }]} {- [AND] two thresholds together: [{ \"And\": \\[ { \
         \"Dimensions\": { \"Key\": \"ANOMALY_TOTAL_IMPACT_ABSOLUTE\", \"MatchOptions\": \\[ \
         \"GREATER_THAN_OR_EQUAL\" \\], \"Values\": \\[ \"100\" \\] } }, { \"Dimensions\": { \
         \"Key\": \"ANOMALY_TOTAL_IMPACT_PERCENTAGE\", \"MatchOptions\": \\[ \
         \"GREATER_THAN_OR_EQUAL\" \\], \"Values\": \\[ \"100\" \\] } } \\] }]} {- [OR] two \
         thresholds together: [{ \"Or\": \\[ { \"Dimensions\": { \"Key\": \
         \"ANOMALY_TOTAL_IMPACT_ABSOLUTE\", \"MatchOptions\": \\[ \"GREATER_THAN_OR_EQUAL\" \\], \
         \"Values\": \\[ \"100\" \\] } }, { \"Dimensions\": { \"Key\": \
         \"ANOMALY_TOTAL_IMPACT_PERCENTAGE\", \"MatchOptions\": \\[ \"GREATER_THAN_OR_EQUAL\" \\], \
         \"Values\": \\[ \"100\" \\] } } \\] }]}}"]
  subscription_name : generic_string option; [@ocaml.doc "The new name of the subscription."]
  subscribers : subscribers option; [@ocaml.doc "The update to the subscriber list."]
  monitor_arn_list : monitor_arn_list option; [@ocaml.doc "A list of cost anomaly monitor ARNs."]
  frequency : anomaly_subscription_frequency option;
      [@ocaml.doc "The update to the frequency value that subscribers receive notifications."]
  threshold : nullable_non_negative_double option;
      [@ocaml.doc
        "(deprecated)\n\n\
        \ The update to the threshold value for receiving notifications. \n\n\
        \ This field has been deprecated. To update a threshold, use ThresholdExpression. \
         Continued use of Threshold will be treated as shorthand syntax for a \
         ThresholdExpression.\n\n\
        \ You can specify either Threshold or ThresholdExpression, but not both."]
  subscription_arn : generic_string;
      [@ocaml.doc "A cost anomaly subscription Amazon Resource Name (ARN)."]
}
[@@ocaml.doc ""]

type nonrec unknown_subscription_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc "The cost anomaly subscription does not exist for the account."]

type nonrec unknown_monitor_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc "The cost anomaly monitor does not exist for the account."]

type nonrec update_anomaly_monitor_response = {
  monitor_arn : generic_string; [@ocaml.doc "A cost anomaly monitor ARN."]
}
[@@ocaml.doc ""]

type nonrec update_anomaly_monitor_request = {
  monitor_name : generic_string option; [@ocaml.doc "The new name for the cost anomaly monitor."]
  monitor_arn : generic_string; [@ocaml.doc "Cost anomaly monitor Amazon Resource Names (ARNs)."]
}
[@@ocaml.doc ""]

type nonrec untag_resource_response = unit [@@ocaml.doc ""]

type nonrec resource_tag_key = string [@@ocaml.doc ""]

type nonrec resource_tag_key_list = resource_tag_key list [@@ocaml.doc ""]

type nonrec untag_resource_request = {
  resource_tag_keys : resource_tag_key_list;
      [@ocaml.doc
        "A list of tag keys associated with tags that need to be removed from the resource. If you \
         specify a tag key that doesn't exist, it's ignored. Although the maximum number of array \
         members is 200, user-tag maximum is 50. The remaining are reserved for Amazon Web \
         Services use."]
  resource_arn : arn;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the resource. For a list of supported resources, see \
         {{: \
         https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_ResourceTag.html \
         }ResourceTag}."]
}
[@@ocaml.doc ""]

type nonrec unresolvable_usage_unit_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "Cost Explorer was unable to identify the usage unit. Provide [UsageType/UsageTypeGroup] filter \
   selections that contain matching units, for example: [hours]."]

type nonrec total_running_normalized_units = string [@@ocaml.doc ""]

type nonrec total_running_hours = string [@@ocaml.doc ""]

type nonrec numeric_operator =
  | BETWEEN [@ocaml.doc ""]
  | LESS_THAN [@ocaml.doc ""]
  | GREATER_THAN [@ocaml.doc ""]
  | LESS_THAN_OR_EQUAL [@ocaml.doc ""]
  | GREATER_THAN_OR_EQUAL [@ocaml.doc ""]
  | EQUAL [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec generic_double = float [@@ocaml.doc ""]

type nonrec total_impact_filter = {
  end_value : generic_double option;
      [@ocaml.doc "The upper bound dollar value that's used in the filter."]
  start_value : generic_double;
      [@ocaml.doc "The lower bound dollar value that's used in the filter."]
  numeric_operator : numeric_operator; [@ocaml.doc "The comparing value that's used in the filter."]
}
[@@ocaml.doc "Filters cost anomalies based on the total impact."]

type nonrec too_many_tags_exception = {
  resource_name : arn option; [@ocaml.doc ""]
  message : error_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "Can occur if you specify a number of tags for a resource greater than the maximum 50 user tags \
   per resource."]

type nonrec terminate_recommendation_detail = {
  currency_code : generic_string option;
      [@ocaml.doc
        "The currency code that Amazon Web Services used to calculate the costs for this instance."]
  estimated_monthly_savings : generic_string option;
      [@ocaml.doc "The estimated savings that result from modification, on a monthly basis."]
}
[@@ocaml.doc "Details on termination recommendation."]

type nonrec term_in_years = THREE_YEARS [@ocaml.doc ""] | ONE_YEAR [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec generic_boolean = bool [@@ocaml.doc ""]

type nonrec ec2_resource_details = {
  vcpu : generic_string option;
      [@ocaml.doc "The number of VCPU cores in the Amazon Web Services instance type."]
  storage : generic_string option;
      [@ocaml.doc
        "The disk storage of the Amazon Web Services instance. This doesn't include EBS storage."]
  network_performance : generic_string option;
      [@ocaml.doc "The network performance capacity of the Amazon Web Services instance."]
  memory : generic_string option;
      [@ocaml.doc "The memory capacity of the Amazon Web Services instance."]
  sku : generic_string option; [@ocaml.doc "The SKU of the product."]
  region : generic_string option; [@ocaml.doc "The Amazon Web Services Region of the instance."]
  platform : generic_string option;
      [@ocaml.doc
        "The platform of the Amazon Web Services instance. The platform is the specific \
         combination of operating system, license model, and software on an instance."]
  instance_type : generic_string option; [@ocaml.doc "The type of Amazon Web Services instance."]
  hourly_on_demand_rate : generic_string option;
      [@ocaml.doc "The hourly public On-Demand rate for the instance type."]
}
[@@ocaml.doc "Details on the Amazon EC2 Resource."]

type nonrec resource_details = {
  ec2_resource_details : ec2_resource_details option;
      [@ocaml.doc "Details for the Amazon EC2 resource."]
}
[@@ocaml.doc "Details for the resource."]

type nonrec ebs_resource_utilization = {
  ebs_write_bytes_per_second : generic_string option;
      [@ocaml.doc "The maximum size of write operations per second."]
  ebs_read_bytes_per_second : generic_string option;
      [@ocaml.doc "The maximum size of read operations per second"]
  ebs_write_ops_per_second : generic_string option;
      [@ocaml.doc "The maximum number of write operations per second."]
  ebs_read_ops_per_second : generic_string option;
      [@ocaml.doc "The maximum number of read operations per second."]
}
[@@ocaml.doc
  "The EBS field that contains a list of EBS metrics that are associated with the current instance."]

type nonrec disk_resource_utilization = {
  disk_write_bytes_per_second : generic_string option;
      [@ocaml.doc "The maximum write throughput operations per second."]
  disk_read_bytes_per_second : generic_string option;
      [@ocaml.doc "The maximum read throughput operations per second."]
  disk_write_ops_per_second : generic_string option;
      [@ocaml.doc "The maximum number of write operations per second."]
  disk_read_ops_per_second : generic_string option;
      [@ocaml.doc "The maximum number of read operations per second."]
}
[@@ocaml.doc
  "The field that contains a list of disk (local storage) metrics that are associated with the \
   current instance."]

type nonrec network_resource_utilization = {
  network_packets_out_per_second : generic_string option;
      [@ocaml.doc "The network outbound packets that are measured in packets per second."]
  network_packets_in_per_second : generic_string option;
      [@ocaml.doc "The network inbound packets that are measured in packets per second."]
  network_out_bytes_per_second : generic_string option;
      [@ocaml.doc "The network outbound throughput utilization measured in Bytes per second (Bps)."]
  network_in_bytes_per_second : generic_string option;
      [@ocaml.doc "The network inbound throughput utilization measured in Bytes per second (Bps)."]
}
[@@ocaml.doc
  "The network field that contains a list of network metrics that are associated with the current \
   instance."]

type nonrec ec2_resource_utilization = {
  network_resource_utilization : network_resource_utilization option;
      [@ocaml.doc
        "The network field that contains a list of network metrics that are associated with the \
         current instance."]
  disk_resource_utilization : disk_resource_utilization option;
      [@ocaml.doc
        "The field that contains a list of disk (local storage) metrics that are associated with \
         the current instance."]
  ebs_resource_utilization : ebs_resource_utilization option;
      [@ocaml.doc
        "The EBS field that contains a list of EBS metrics that are associated with the current \
         instance."]
  max_storage_utilization_percentage : generic_string option;
      [@ocaml.doc
        "The maximum observed or expected storage utilization of the instance. This doesn't \
         include EBS storage."]
  max_memory_utilization_percentage : generic_string option;
      [@ocaml.doc "The maximum observed or expected memory utilization of the instance."]
  max_cpu_utilization_percentage : generic_string option;
      [@ocaml.doc "The maximum observed or expected CPU utilization of the instance."]
}
[@@ocaml.doc "Utilization metrics for the instance."]

type nonrec resource_utilization = {
  ec2_resource_utilization : ec2_resource_utilization option;
      [@ocaml.doc "The utilization of current Amazon EC2 instance."]
}
[@@ocaml.doc "Resource utilization of current resource."]

type nonrec platform_difference =
  | VIRTUALIZATION_TYPE [@ocaml.doc ""]
  | INSTANCE_STORE_AVAILABILITY [@ocaml.doc ""]
  | STORAGE_INTERFACE [@ocaml.doc ""]
  | NETWORK_INTERFACE [@ocaml.doc ""]
  | HYPERVISOR [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec platform_differences = platform_difference list [@@ocaml.doc ""]

type nonrec target_instance = {
  platform_differences : platform_differences option;
      [@ocaml.doc
        "Explains the actions that you might need to take to successfully migrate your workloads \
         from the current instance type to the recommended instance type."]
  expected_resource_utilization : resource_utilization option;
      [@ocaml.doc "The expected utilization metrics for target instance type."]
  resource_details : resource_details option; [@ocaml.doc "Details on the target instance type."]
  default_target_instance : generic_boolean option;
      [@ocaml.doc
        "Determines whether this recommendation is the defaulted Amazon Web Services \
         recommendation."]
  currency_code : generic_string option;
      [@ocaml.doc
        "The currency code that Amazon Web Services used to calculate the costs for this instance."]
  estimated_monthly_savings : generic_string option;
      [@ocaml.doc "The estimated savings that result from modification, on a monthly basis."]
  estimated_monthly_cost : generic_string option;
      [@ocaml.doc "The expected cost to operate this instance type on a monthly basis."]
}
[@@ocaml.doc "Details on recommended instance."]

type nonrec target_instances_list = target_instance list [@@ocaml.doc ""]

type nonrec tag_values_list = tag_values list [@@ocaml.doc ""]

type nonrec tag_resource_response = unit [@@ocaml.doc ""]

type nonrec resource_tag_value = string [@@ocaml.doc ""]

type nonrec resource_tag = {
  value : resource_tag_value; [@ocaml.doc "The value that's associated with the tag."]
  key : resource_tag_key; [@ocaml.doc "The key that's associated with the tag."]
}
[@@ocaml.doc
  "The tag structure that contains a tag key and value. \n\n\
  \  Tagging is supported only for the following Cost Explorer resource types: {{: \
   https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_AnomalyMonitor.html } \
   [AnomalyMonitor] }, {{: \
   https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_AnomalySubscription.html \
   } [AnomalySubscription] }, {{: \
   https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_CostCategory.html } \
   [CostCategory] }."]

type nonrec resource_tag_list = resource_tag list [@@ocaml.doc ""]

type nonrec tag_resource_request = {
  resource_tags : resource_tag_list;
      [@ocaml.doc
        "A list of tag key-value pairs to be added to the resource.\n\n\
        \ Each tag consists of a key and a value, and each key must be unique for the resource. \
         The following restrictions apply to resource tags:\n\n\
        \ \n\
         {ul {- Although the maximum number of array members is 200, you can assign a maximum of \
         50 user-tags to one resource. The remaining are reserved for Amazon Web Services use} {- \
         The maximum length of a key is 128 characters} {- The maximum length of a value is 256 \
         characters} {- Keys and values can only contain alphanumeric characters, spaces, and any \
         of the following: [_.:/=+@-]} {- Keys and values are case sensitive} {- Keys and values \
         are trimmed for any leading or trailing whitespaces} {- Don\226\128\153t use [aws:] as a \
         prefix for your keys. This prefix is reserved for Amazon Web Services use}}"]
  resource_arn : arn;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the resource. For a list of supported resources, see \
         {{: \
         https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_ResourceTag.html \
         }ResourceTag}."]
}
[@@ocaml.doc ""]

type nonrec entity = string [@@ocaml.doc ""]

type nonrec tag_list = entity list [@@ocaml.doc ""]

type nonrec supported_savings_plans_type =
  | DATABASE_SP [@ocaml.doc ""]
  | SAGEMAKER_SP [@ocaml.doc ""]
  | EC2_INSTANCE_SP [@ocaml.doc ""]
  | COMPUTE_SP [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec recommendation_id = string [@@ocaml.doc ""]

type nonrec start_savings_plans_purchase_recommendation_generation_response = {
  estimated_completion_time : zoned_date_time option;
      [@ocaml.doc "The estimated time for when the recommendation generation will complete."]
  generation_started_time : zoned_date_time option;
      [@ocaml.doc "The start time of the recommendation generation."]
  recommendation_id : recommendation_id option;
      [@ocaml.doc "The ID for this specific recommendation."]
}
[@@ocaml.doc ""]

type nonrec start_savings_plans_purchase_recommendation_generation_request = unit [@@ocaml.doc ""]

type nonrec generation_exists_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc "A request to generate a recommendation or analysis is already in progress."]

type nonrec data_unavailable_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc "The requested data is unavailable."]

type nonrec cost_allocation_tag_backfill_status =
  | FAILED [@ocaml.doc ""]
  | PROCESSING [@ocaml.doc ""]
  | SUCCEEDED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec cost_allocation_tag_backfill_request = {
  last_updated_at : zoned_date_time option;
      [@ocaml.doc "The time when the backfill status was last updated."]
  backfill_status : cost_allocation_tag_backfill_status option;
      [@ocaml.doc "The status of the cost allocation tag backfill request."]
  completed_at : zoned_date_time option; [@ocaml.doc "The backfill completion time."]
  requested_at : zoned_date_time option; [@ocaml.doc "The time when the backfill was requested."]
  backfill_from : zoned_date_time option; [@ocaml.doc "The date the backfill starts from."]
}
[@@ocaml.doc
  "The cost allocation tag backfill request structure that contains metadata and details of a \
   certain backfill."]

type nonrec start_cost_allocation_tag_backfill_response = {
  backfill_request : cost_allocation_tag_backfill_request option;
      [@ocaml.doc "An object containing detailed metadata of your new backfill request."]
}
[@@ocaml.doc ""]

type nonrec start_cost_allocation_tag_backfill_request = {
  backfill_from : zoned_date_time;
      [@ocaml.doc
        "The date you want the backfill to start from. The date can only be a first day of the \
         month (a billing start date). Dates can't precede the previous twelve months, or in the \
         future."]
}
[@@ocaml.doc ""]

type nonrec backfill_limit_exceeded_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "A request to backfill is already in progress. Once the previous request is complete, you can \
   create another request."]

type nonrec analysis_id = string [@@ocaml.doc ""]

type nonrec start_commitment_purchase_analysis_response = {
  estimated_completion_time : zoned_date_time;
      [@ocaml.doc "The estimated time for when the analysis will complete."]
  analysis_started_time : zoned_date_time; [@ocaml.doc "The start time of the analysis."]
  analysis_id : analysis_id;
      [@ocaml.doc "The analysis ID that's associated with the commitment purchase analysis."]
}
[@@ocaml.doc ""]

type nonrec account_scope = LINKED [@ocaml.doc ""] | PAYER [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec account_id = string [@@ocaml.doc ""]

type nonrec analysis_type =
  | TARGET_AVERAGE_COVERAGE [@ocaml.doc ""]
  | CUSTOM_COMMITMENT [@ocaml.doc ""]
  | MAX_SAVINGS [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec payment_option =
  | HEAVY_UTILIZATION [@ocaml.doc ""]
  | MEDIUM_UTILIZATION [@ocaml.doc ""]
  | LIGHT_UTILIZATION [@ocaml.doc ""]
  | ALL_UPFRONT [@ocaml.doc ""]
  | PARTIAL_UPFRONT [@ocaml.doc ""]
  | NO_UPFRONT [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec savings_plans_commitment = float [@@ocaml.doc ""]

type nonrec savings_plans = {
  offering_id : generic_string option;
      [@ocaml.doc
        "The unique ID that's used to distinguish Savings Plans commitments from one another."]
  savings_plans_commitment : savings_plans_commitment option;
      [@ocaml.doc "The Savings Plans commitment."]
  term_in_years : term_in_years option;
      [@ocaml.doc "The term that you want the Savings Plans commitment for."]
  instance_family : generic_string option;
      [@ocaml.doc "The instance family of the Savings Plans commitment."]
  region : generic_string option;
      [@ocaml.doc "The Region associated with the Savings Plans commitment."]
  savings_plans_type : supported_savings_plans_type option; [@ocaml.doc "The Savings Plans type."]
  payment_option : payment_option option;
      [@ocaml.doc "The payment option for the Savings Plans commitment."]
}
[@@ocaml.doc "The Savings Plans commitment details."]

type nonrec savings_plans_to_add = savings_plans list [@@ocaml.doc ""]

type nonrec savings_plans_id = string [@@ocaml.doc ""]

type nonrec savings_plans_to_exclude = savings_plans_id list [@@ocaml.doc ""]

type nonrec savings_plans_target_coverage = int [@@ocaml.doc ""]

type nonrec savings_plans_purchase_analysis_configuration = {
  savings_plans_target_coverage : savings_plans_target_coverage option;
      [@ocaml.doc
        "Specifies the target Savings Plans coverage as a percentage from [10] to [100]. This \
         field is required when \
         {!type-savings_plans_purchase_analysis_configuration.analysis_type} is \
         [TARGET_AVERAGE_COVERAGE]. It defines the target average hourly coverage that the \
         recommended Savings Plans commitment should achieve over the lookback period."]
  look_back_time_period : date_interval;
      [@ocaml.doc "The time period associated with the analysis."]
  savings_plans_to_exclude : savings_plans_to_exclude option;
      [@ocaml.doc "Savings Plans to exclude from the analysis."]
  savings_plans_to_add : savings_plans_to_add;
      [@ocaml.doc "Savings Plans to include in the analysis."]
  analysis_type : analysis_type; [@ocaml.doc "The type of analysis."]
  account_id : account_id option; [@ocaml.doc "The account that the analysis is for."]
  account_scope : account_scope option;
      [@ocaml.doc "The account scope that you want your analysis for."]
}
[@@ocaml.doc "The configuration for the Savings Plans purchase analysis."]

type nonrec commitment_purchase_analysis_configuration = {
  savings_plans_purchase_analysis_configuration :
    savings_plans_purchase_analysis_configuration option;
      [@ocaml.doc "The configuration for the Savings Plans purchase analysis."]
}
[@@ocaml.doc "The configuration for the commitment purchase analysis."]

type nonrec start_commitment_purchase_analysis_request = {
  commitment_purchase_analysis_configuration : commitment_purchase_analysis_configuration;
      [@ocaml.doc "The configuration for the commitment purchase analysis."]
}
[@@ocaml.doc ""]

type nonrec sort_order = DESCENDING [@ocaml.doc ""] | ASCENDING [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec sort_definition_key = string [@@ocaml.doc ""]

type nonrec sort_definition = {
  sort_order : sort_order option; [@ocaml.doc "The order that's used to sort the data."]
  key : sort_definition_key; [@ocaml.doc "The key that's used to sort the data."]
}
[@@ocaml.doc "The details for how to sort the data."]

type nonrec sort_definitions = sort_definition list [@@ocaml.doc ""]

type nonrec offering_class = CONVERTIBLE [@ocaml.doc ""] | STANDARD [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec ec2_specification = {
  offering_class : offering_class option;
      [@ocaml.doc
        "Indicates whether you want a recommendation for standard or convertible reservations."]
}
[@@ocaml.doc
  "The Amazon EC2 hardware specifications that you want Amazon Web Services to provide \
   recommendations for."]

type nonrec service_specification = {
  ec2_specification : ec2_specification option;
      [@ocaml.doc
        "The Amazon EC2 hardware specifications that you want Amazon Web Services to provide \
         recommendations for."]
}
[@@ocaml.doc "Hardware specifications for the service that you want recommendations for."]

type nonrec search_string = string [@@ocaml.doc ""]

type nonrec savings_plans_utilization = {
  utilization_percentage : generic_string option;
      [@ocaml.doc
        "The amount of {!type-savings_plans_utilization.used_commitment} divided by the \
         {!type-savings_plans_utilization.total_commitment} for your Savings Plans."]
  unused_commitment : generic_string option;
      [@ocaml.doc
        "The amount of your Savings Plans commitment that wasn't consumed from Savings Plans \
         eligible usage in a specific period."]
  used_commitment : generic_string option;
      [@ocaml.doc
        "The amount of your Savings Plans commitment that was consumed from Savings Plans eligible \
         usage in a specific period."]
  total_commitment : generic_string option;
      [@ocaml.doc
        "The total amount of Savings Plans commitment that's been purchased in an account (or set \
         of accounts)."]
}
[@@ocaml.doc "The measurement of how well you're using your existing Savings Plans."]

type nonrec savings_plans_savings = {
  on_demand_cost_equivalent : generic_string option;
      [@ocaml.doc
        "How much the amount that the usage would have cost if it was accrued at the On-Demand \
         rate."]
  net_savings : generic_string option;
      [@ocaml.doc
        "The savings amount that you're accumulating for the usage that's covered by a Savings \
         Plans, when compared to the On-Demand equivalent of the same usage."]
}
[@@ocaml.doc
  "The amount of savings that you're accumulating, against the public On-Demand rate of the usage \
   accrued in an account."]

type nonrec savings_plans_amortized_commitment = {
  total_amortized_commitment : generic_string option;
      [@ocaml.doc
        "The total amortized amount of your Savings Plans commitment, regardless of your Savings \
         Plans purchase method."]
  amortized_upfront_commitment : generic_string option;
      [@ocaml.doc
        "The amortized amount of your Savings Plans commitment that was purchased with an \
         [Upfront] or [PartialUpfront] Savings Plans."]
  amortized_recurring_commitment : generic_string option;
      [@ocaml.doc
        "The amortized amount of your Savings Plans commitment that was purchased with either a \
         [Partial] or a [NoUpfront]."]
}
[@@ocaml.doc
  "The amortized amount of Savings Plans purchased in a specific account during a specific time \
   interval."]

type nonrec savings_plans_utilization_by_time = {
  amortized_commitment : savings_plans_amortized_commitment option;
      [@ocaml.doc
        "The total amortized commitment for a Savings Plans. This includes the sum of the upfront \
         and recurring Savings Plans fees."]
  savings : savings_plans_savings option;
      [@ocaml.doc
        "The amount that's saved by using existing Savings Plans. Savings returns both net savings \
         from Savings Plans and also the [onDemandCostEquivalent] of the Savings Plans when \
         considering the utilization rate."]
  utilization : savings_plans_utilization;
      [@ocaml.doc
        "A ratio of your effectiveness of using existing Savings Plans to apply to workloads that \
         are Savings Plans eligible."]
  time_period : date_interval; [@ocaml.doc ""]
}
[@@ocaml.doc "The amount of Savings Plans utilization (in hours)."]

type nonrec savings_plans_utilizations_by_time = savings_plans_utilization_by_time list
[@@ocaml.doc ""]

type nonrec savings_plan_arn = string [@@ocaml.doc ""]

type nonrec savings_plans_utilization_detail = {
  amortized_commitment : savings_plans_amortized_commitment option;
      [@ocaml.doc
        "The total amortized commitment for a Savings Plans. Includes the sum of the upfront and \
         recurring Savings Plans fees."]
  savings : savings_plans_savings option;
      [@ocaml.doc
        "The amount saved by using existing Savings Plans. Savings returns both net savings from \
         savings plans and also the [onDemandCostEquivalent] of the Savings Plans when considering \
         the utilization rate."]
  utilization : savings_plans_utilization option;
      [@ocaml.doc
        "A ratio of your effectiveness of using existing Savings Plans to apply to workloads that \
         are Savings Plans eligible."]
  attributes : attributes option;
      [@ocaml.doc "The attribute that applies to a specific {!type-dimension}."]
  savings_plan_arn : savings_plan_arn option;
      [@ocaml.doc "The unique Amazon Resource Name (ARN) for a particular Savings Plan."]
}
[@@ocaml.doc
  "A single daily or monthly Savings Plans utilization rate and details for your account. A \
   management account in an organization have access to member accounts. You can use \
   [GetDimensionValues] to determine the possible dimension values."]

type nonrec savings_plans_utilization_details = savings_plans_utilization_detail list
[@@ocaml.doc ""]

type nonrec savings_plans_utilization_aggregates = {
  amortized_commitment : savings_plans_amortized_commitment option;
      [@ocaml.doc
        "The total amortized commitment for a Savings Plans. This includes the sum of the upfront \
         and recurring Savings Plans fees."]
  savings : savings_plans_savings option;
      [@ocaml.doc
        "The amount that's saved by using existing Savings Plans. Savings returns both net savings \
         from Savings Plans and also the [onDemandCostEquivalent] of the Savings Plans when \
         considering the utilization rate."]
  utilization : savings_plans_utilization;
      [@ocaml.doc
        "A ratio of your effectiveness of using existing Savings Plans to apply to workloads that \
         are Savings Plans eligible."]
}
[@@ocaml.doc "The aggregated utilization metrics for your Savings Plans usage."]

type nonrec savings_plans_purchase_recommendation_summary = {
  estimated_on_demand_cost_with_current_commitment : generic_string option;
      [@ocaml.doc
        "The estimated On-Demand costs you expect with no additional commitment. It's based on \
         your usage of the selected time period and the Savings Plans you own."]
  estimated_monthly_savings_amount : generic_string option;
      [@ocaml.doc
        "The estimated monthly savings amount that's based on the recommended Savings Plans \
         purchase."]
  estimated_savings_percentage : generic_string option;
      [@ocaml.doc
        "The estimated savings relative to the total cost of On-Demand usage, over the lookback \
         period. This is calculated as [estimatedSavingsAmount]/ \
         {!type-savings_plans_purchase_recommendation_summary.current_on_demand_spend}*100."]
  hourly_commitment_to_purchase : generic_string option;
      [@ocaml.doc
        "The recommended hourly commitment that's based on the recommendation parameters."]
  daily_commitment_to_purchase : generic_string option;
      [@ocaml.doc "The recommended Savings Plans cost on a daily (24 hourly) basis."]
  total_recommendation_count : generic_string option;
      [@ocaml.doc
        "The aggregate number of Savings Plans recommendations that exist for your account."]
  estimated_savings_amount : generic_string option;
      [@ocaml.doc
        "The estimated total savings over the lookback period, based on the purchase of the \
         recommended Savings Plans."]
  current_on_demand_spend : generic_string option;
      [@ocaml.doc
        "The current total on demand spend of the applicable usage types over the lookback period."]
  estimated_total_cost : generic_string option;
      [@ocaml.doc
        "The estimated total cost of the usage after purchasing the recommended Savings Plans. \
         This is a sum of the cost of Savings Plans during this term, and the remaining On-Demand \
         usage."]
  currency_code : generic_string option;
      [@ocaml.doc
        "The currency code that Amazon Web Services used to generate the recommendations and \
         present potential savings."]
  estimated_ro_i : generic_string option;
      [@ocaml.doc
        "The estimated return on investment that's based on the recommended Savings Plans and \
         estimated savings."]
}
[@@ocaml.doc "Summary metrics for your Savings Plans Purchase Recommendations."]

type nonrec savings_plans_purchase_recommendation_metadata = {
  additional_metadata : generic_string option;
      [@ocaml.doc "Additional metadata that might be applicable to the recommendation."]
  generation_timestamp : generic_string option;
      [@ocaml.doc "The timestamp that shows when the recommendations were generated."]
  recommendation_id : generic_string option;
      [@ocaml.doc "The unique identifier for the recommendation set."]
}
[@@ocaml.doc "Metadata about your Savings Plans Purchase Recommendations."]

type nonrec savings_plans_details = {
  offering_id : generic_string option;
      [@ocaml.doc "The unique ID that's used to distinguish Savings Plans from one another."]
  instance_family : generic_string option;
      [@ocaml.doc "A group of instance types that Savings Plans applies to."]
  region : generic_string option;
      [@ocaml.doc
        "A collection of Amazon Web Services resources in a geographic area. Each Amazon Web \
         Services Region is isolated and independent of the other Regions."]
}
[@@ocaml.doc "The attribute details on a specific Savings Plan."]

type nonrec recommendation_detail_id = string [@@ocaml.doc ""]

type nonrec savings_plans_purchase_recommendation_detail = {
  recommendation_detail_id : recommendation_detail_id option;
      [@ocaml.doc "Contains detailed information about a specific Savings Plan recommendation."]
  current_average_hourly_on_demand_spend : generic_string option;
      [@ocaml.doc
        "The average value of hourly On-Demand spend over the lookback period of the applicable \
         usage type."]
  current_maximum_hourly_on_demand_spend : generic_string option;
      [@ocaml.doc
        "The highest value of hourly On-Demand spend over the lookback period of the applicable \
         usage type."]
  current_minimum_hourly_on_demand_spend : generic_string option;
      [@ocaml.doc
        "The lowest value of hourly On-Demand spend over the lookback period of the applicable \
         usage type."]
  estimated_monthly_savings_amount : generic_string option;
      [@ocaml.doc "The estimated monthly savings amount based on the recommended Savings Plans."]
  estimated_average_utilization : generic_string option;
      [@ocaml.doc "The estimated utilization of the recommended Savings Plans."]
  hourly_commitment_to_purchase : generic_string option;
      [@ocaml.doc
        "The recommended hourly commitment level for the Savings Plans type and the configuration \
         that's based on the usage during the lookback period."]
  estimated_savings_percentage : generic_string option;
      [@ocaml.doc
        "The estimated savings percentage relative to the total cost of applicable On-Demand usage \
         over the lookback period."]
  estimated_savings_amount : generic_string option;
      [@ocaml.doc
        "The estimated savings amount that's based on the recommended Savings Plans over the \
         length of the lookback period."]
  estimated_on_demand_cost_with_current_commitment : generic_string option;
      [@ocaml.doc
        "The estimated On-Demand costs you expect with no additional commitment, based on your \
         usage of the selected time period and the Savings Plans you own."]
  estimated_on_demand_cost : generic_string option;
      [@ocaml.doc
        "The remaining On-Demand cost estimated to not be covered by the recommended Savings \
         Plans, over the length of the lookback period."]
  estimated_sp_cost : generic_string option;
      [@ocaml.doc
        "The cost of the recommended Savings Plans over the length of the lookback period."]
  currency_code : generic_string option;
      [@ocaml.doc
        "The currency code that Amazon Web Services used to generate the recommendations and \
         present potential savings."]
  estimated_ro_i : generic_string option;
      [@ocaml.doc
        "The estimated return on investment that's based on the recommended Savings Plans that you \
         purchased. This is calculated as [estimatedSavingsAmount]/ [estimatedSPCost]*100."]
  upfront_cost : generic_string option;
      [@ocaml.doc
        "The upfront cost of the recommended Savings Plans, based on the selected payment option."]
  account_id : generic_string option;
      [@ocaml.doc "The [AccountID] the recommendation is generated for."]
  savings_plans_details : savings_plans_details option;
      [@ocaml.doc "Details for your recommended Savings Plans."]
}
[@@ocaml.doc "Details for your recommended Savings Plans."]

type nonrec savings_plans_purchase_recommendation_detail_list =
  savings_plans_purchase_recommendation_detail list
[@@ocaml.doc ""]

type nonrec lookback_period_in_days =
  | SIXTY_DAYS [@ocaml.doc ""]
  | THIRTY_DAYS [@ocaml.doc ""]
  | SEVEN_DAYS [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec savings_plans_purchase_recommendation = {
  savings_plans_purchase_recommendation_summary :
    savings_plans_purchase_recommendation_summary option;
      [@ocaml.doc "Summary metrics for your Savings Plans Recommendations."]
  savings_plans_purchase_recommendation_details :
    savings_plans_purchase_recommendation_detail_list option;
      [@ocaml.doc
        "Details for the Savings Plans that we recommend that you purchase to cover existing \
         Savings Plans eligible workloads."]
  lookback_period_in_days : lookback_period_in_days option;
      [@ocaml.doc "The lookback period in days that's used to generate the recommendation."]
  payment_option : payment_option option;
      [@ocaml.doc "The payment option that's used to generate the recommendation."]
  term_in_years : term_in_years option;
      [@ocaml.doc
        "The Savings Plans recommendation term in years. It's used to generate the recommendation."]
  savings_plans_type : supported_savings_plans_type option;
      [@ocaml.doc "The requested Savings Plans recommendation type."]
  account_scope : account_scope option;
      [@ocaml.doc
        "The account scope that you want your recommendations for. Amazon Web Services calculates \
         recommendations that include the management account and member accounts if the value is \
         set to [PAYER]. If the value is [LINKED], recommendations are calculated for individual \
         member accounts only."]
}
[@@ocaml.doc "Contains your request parameters, Savings Plan Recommendations Summary, and Details."]

type nonrec recommendation_detail_hourly_metrics = {
  estimated_new_commitment_utilization : generic_string option;
      [@ocaml.doc "The estimated utilization for the recommended Savings Plan."]
  estimated_coverage : generic_string option;
      [@ocaml.doc "The estimated coverage amount based on the recommended Savings Plan."]
  current_coverage : generic_string option;
      [@ocaml.doc
        "The current amount of Savings Plans eligible usage that the Savings Plan covered."]
  estimated_on_demand_cost : generic_string option;
      [@ocaml.doc
        "The remaining On-Demand cost estimated to not be covered by the recommended Savings Plan, \
         over the length of the lookback period."]
  start_time : zoned_date_time option; [@ocaml.doc ""]
}
[@@ocaml.doc "Contains the hourly metrics for the given recommendation over the lookback period."]

type nonrec metrics_over_lookback_period = recommendation_detail_hourly_metrics list
[@@ocaml.doc ""]

type nonrec savings_plans_purchase_analysis_details = {
  metrics_over_lookback_period : metrics_over_lookback_period option;
      [@ocaml.doc
        "The related hourly cost, coverage, and utilization metrics over the lookback period."]
  additional_metadata : generic_string option;
      [@ocaml.doc "Additional metadata that might be applicable to the commitment."]
  upfront_cost : generic_string option;
      [@ocaml.doc "The upfront cost of the Savings Plan based on the selected payment option."]
  latest_usage_timestamp : generic_string option;
      [@ocaml.doc "The date and time of the last hour that went into the analysis."]
  estimated_commitment_cost : generic_string option;
      [@ocaml.doc "The estimated cost of the Savings Plan over the length of the lookback period."]
  estimated_savings_percentage : generic_string option;
      [@ocaml.doc
        "The estimated savings percentage relative to the total cost over the cost calculation \
         lookback period."]
  estimated_savings_amount : generic_string option;
      [@ocaml.doc
        "The estimated savings amount that's based on the Savings Plan over the length of the \
         lookback period."]
  estimated_ro_i : generic_string option;
      [@ocaml.doc
        "The estimated return on investment that's based on the Savings Plan and estimated \
         savings. This is calculated as estimatedSavingsAmount/estimatedSPCost*100."]
  estimated_on_demand_cost_with_current_commitment : generic_string option;
      [@ocaml.doc
        "The estimated On-Demand cost you expect with no additional commitment based on your usage \
         of the selected time period and the Savings Plan you own."]
  estimated_on_demand_cost : generic_string option;
      [@ocaml.doc
        "The remaining On-Demand cost estimated to not be covered by the Savings Plan over the \
         length of the lookback period."]
  estimated_monthly_savings_amount : generic_string option;
      [@ocaml.doc "The estimated monthly savings amount based on the Savings Plan."]
  estimated_average_utilization : generic_string option;
      [@ocaml.doc "The estimated utilization of the Savings Plan."]
  estimated_average_coverage : generic_string option;
      [@ocaml.doc "The estimated coverage of the Savings Plan."]
  hourly_commitment_to_purchase : generic_string option;
      [@ocaml.doc "The recommended or custom hourly commitment."]
  existing_hourly_commitment : generic_string option;
      [@ocaml.doc "The existing hourly commitment for the Savings Plan type."]
  current_on_demand_spend : generic_string option;
      [@ocaml.doc "The current total On-Demand spend over the lookback period."]
  current_minimum_hourly_on_demand_spend : generic_string option;
      [@ocaml.doc "The lowest value of hourly On-Demand spend over the lookback period."]
  current_maximum_hourly_on_demand_spend : generic_string option;
      [@ocaml.doc "The highest value of hourly On-Demand spend over the lookback period."]
  current_average_hourly_on_demand_spend : generic_string option;
      [@ocaml.doc "The average value of hourly On-Demand spend over the lookback period."]
  current_average_coverage : generic_string option;
      [@ocaml.doc "The average value of hourly coverage over the lookback period."]
  lookback_period_in_hours : generic_string option;
      [@ocaml.doc "The lookback period in hours that's used to generate the analysis."]
  currency_code : generic_string option; [@ocaml.doc "The currency code used for the analysis."]
}
[@@ocaml.doc "Details about the Savings Plans purchase analysis."]

type nonrec savings_plans_data_type =
  | SAVINGS [@ocaml.doc ""]
  | AMORTIZED_COMMITMENT [@ocaml.doc ""]
  | UTILIZATION [@ocaml.doc ""]
  | ATTRIBUTES [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec savings_plans_data_types = savings_plans_data_type list [@@ocaml.doc ""]

type nonrec savings_plans_coverage_data = {
  coverage_percentage : generic_string option;
      [@ocaml.doc
        "The percentage of your existing Savings Plans covered usage, divided by all of your \
         eligible Savings Plans usage in an account (or set of accounts)."]
  total_cost : generic_string option;
      [@ocaml.doc
        "The total cost of your Amazon Web Services usage, regardless of your purchase option."]
  on_demand_cost : generic_string option;
      [@ocaml.doc "The cost of your Amazon Web Services usage at the public On-Demand rate."]
  spend_covered_by_savings_plans : generic_string option;
      [@ocaml.doc "The amount of your Amazon Web Services usage that's covered by a Savings Plans."]
}
[@@ocaml.doc
  "Specific coverage percentage, On-Demand costs, and spend covered by Savings Plans, and total \
   Savings Plans costs for an account."]

type nonrec savings_plans_coverage = {
  time_period : date_interval option; [@ocaml.doc ""]
  coverage : savings_plans_coverage_data option;
      [@ocaml.doc "The amount of Savings Plans eligible usage that the Savings Plans covered."]
  attributes : attributes option;
      [@ocaml.doc "The attribute that applies to a specific {!type-dimension}."]
}
[@@ocaml.doc
  "The amount of Savings Plans eligible usage that's covered by Savings Plans. All calculations \
   consider the On-Demand equivalent of your Savings Plans usage."]

type nonrec savings_plans_coverages = savings_plans_coverage list [@@ocaml.doc ""]

type nonrec root_cause_impact = {
  contribution : generic_double;
      [@ocaml.doc
        "The dollar amount that this root cause contributed to the anomaly's TotalImpact."]
}
[@@ocaml.doc "The dollar value of the root cause."]

type nonrec root_cause = {
  impact : root_cause_impact option; [@ocaml.doc "The dollar impact for the root cause."]
  usage_type : generic_string option;
      [@ocaml.doc
        "The {!type-root_cause.usage_type} value that's associated with the cost anomaly."]
  linked_account_name : generic_string option;
      [@ocaml.doc "The member account name value that's associated with the cost anomaly."]
  linked_account : generic_string option;
      [@ocaml.doc "The member account value that's associated with the cost anomaly."]
  region : generic_string option;
      [@ocaml.doc "The Amazon Web Services Region that's associated with the cost anomaly."]
  service : generic_string option;
      [@ocaml.doc "The Amazon Web Services service name that's associated with the cost anomaly."]
}
[@@ocaml.doc
  "The combination of Amazon Web Services service, linked account, linked account name, Region, \
   and usage type where a cost anomaly is observed, along with the dollar and percentage amount of \
   the anomaly impact. The linked account name will only be available when the account name can be \
   identified."]

type nonrec root_causes = root_cause list [@@ocaml.doc ""]

type nonrec rightsizing_type = MODIFY [@ocaml.doc ""] | TERMINATE [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec rightsizing_recommendation_summary = {
  savings_percentage : generic_string option;
      [@ocaml.doc
        "The savings percentage based on the recommended modifications. It's relative to the total \
         On-Demand costs that are associated with these instances."]
  savings_currency_code : generic_string option;
      [@ocaml.doc "The currency code that Amazon Web Services used to calculate the savings."]
  estimated_total_monthly_savings_amount : generic_string option;
      [@ocaml.doc "The estimated total savings resulting from modifications, on a monthly basis."]
  total_recommendation_count : generic_string option;
      [@ocaml.doc "The total number of instance recommendations."]
}
[@@ocaml.doc "The summary of rightsizing recommendations"]

type nonrec rightsizing_recommendation_metadata = {
  additional_metadata : generic_string option;
      [@ocaml.doc "Additional metadata that might be applicable to the recommendation."]
  lookback_period_in_days : lookback_period_in_days option;
      [@ocaml.doc
        "The number of days of previous usage that Amazon Web Services considers when making the \
         recommendation."]
  generation_timestamp : generic_string option;
      [@ocaml.doc "The timestamp for when Amazon Web Services made the recommendation."]
  recommendation_id : generic_string option; [@ocaml.doc "The ID for the recommendation."]
}
[@@ocaml.doc "Metadata for a recommendation set."]

type nonrec current_instance = {
  currency_code : generic_string option;
      [@ocaml.doc
        "The currency code that Amazon Web Services used to calculate the costs for this instance."]
  monthly_cost : generic_string option;
      [@ocaml.doc "The current On-Demand cost of operating this instance on a monthly basis."]
  total_running_hours_in_lookback_period : generic_string option;
      [@ocaml.doc "The total number of hours that the instance ran during the lookback period."]
  on_demand_hours_in_lookback_period : generic_string option;
      [@ocaml.doc
        "The number of hours during the lookback period that's billed at On-Demand rates."]
  savings_plans_covered_hours_in_lookback_period : generic_string option;
      [@ocaml.doc "The number of hours during the lookback period that's covered by Savings Plans."]
  reservation_covered_hours_in_lookback_period : generic_string option;
      [@ocaml.doc "The number of hours during the lookback period that's covered by reservations."]
  resource_utilization : resource_utilization option;
      [@ocaml.doc "Utilization information of the current instance during the lookback period."]
  resource_details : resource_details option;
      [@ocaml.doc "Details about the resource and utilization."]
  tags : tag_values_list option;
      [@ocaml.doc "Cost allocation resource tags that are applied to the instance."]
  instance_name : generic_string option;
      [@ocaml.doc
        "The name that you given an instance. This field shows as blank if you haven't given the \
         instance a name."]
  resource_id : generic_string option; [@ocaml.doc "Resource ID of the current instance."]
}
[@@ocaml.doc "Context about the current instance."]

type nonrec modify_recommendation_detail = {
  target_instances : target_instances_list option;
      [@ocaml.doc
        "Determines whether this instance type is the Amazon Web Services default recommendation."]
}
[@@ocaml.doc "Details for the modification recommendation."]

type nonrec finding_reason_code =
  | DISK_THROUGHPUT_UNDER_PROVISIONED [@ocaml.doc ""]
  | DISK_THROUGHPUT_OVER_PROVISIONED [@ocaml.doc ""]
  | DISK_IOPS_UNDER_PROVISIONED [@ocaml.doc ""]
  | DISK_IOPS_OVER_PROVISIONED [@ocaml.doc ""]
  | NETWORK_PPS_UNDER_PROVISIONED [@ocaml.doc ""]
  | NETWORK_PPS_OVER_PROVISIONED [@ocaml.doc ""]
  | NETWORK_BANDWIDTH_UNDER_PROVISIONED [@ocaml.doc ""]
  | NETWORK_BANDWIDTH_OVER_PROVISIONED [@ocaml.doc ""]
  | EBS_IOPS_UNDER_PROVISIONED [@ocaml.doc ""]
  | EBS_IOPS_OVER_PROVISIONED [@ocaml.doc ""]
  | EBS_THROUGHPUT_UNDER_PROVISIONED [@ocaml.doc ""]
  | EBS_THROUGHPUT_OVER_PROVISIONED [@ocaml.doc ""]
  | MEMORY_UNDER_PROVISIONED [@ocaml.doc ""]
  | MEMORY_OVER_PROVISIONED [@ocaml.doc ""]
  | CPU_UNDER_PROVISIONED [@ocaml.doc ""]
  | CPU_OVER_PROVISIONED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec finding_reason_codes = finding_reason_code list [@@ocaml.doc ""]

type nonrec rightsizing_recommendation = {
  finding_reason_codes : finding_reason_codes option;
      [@ocaml.doc
        "The list of possible reasons why the recommendation is generated, such as under- or \
         over-utilization of specific metrics (for example, CPU, Memory, Network)."]
  terminate_recommendation_detail : terminate_recommendation_detail option;
      [@ocaml.doc "The details for termination recommendations."]
  modify_recommendation_detail : modify_recommendation_detail option;
      [@ocaml.doc "The details for the modification recommendations."]
  rightsizing_type : rightsizing_type option;
      [@ocaml.doc "A recommendation to either terminate or modify the resource."]
  current_instance : current_instance option; [@ocaml.doc "Context regarding the current instance."]
  account_id : generic_string option; [@ocaml.doc "The account that this recommendation is for."]
}
[@@ocaml.doc "Recommendations to rightsize resources."]

type nonrec rightsizing_recommendation_list = rightsizing_recommendation list [@@ocaml.doc ""]

type nonrec recommendation_target =
  | CROSS_INSTANCE_FAMILY [@ocaml.doc ""]
  | SAME_INSTANCE_FAMILY [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec rightsizing_recommendation_configuration = {
  benefits_considered : generic_boolean;
      [@ocaml.doc
        "The option to consider RI or Savings Plans discount benefits in your savings calculation. \
         The default value is [TRUE]."]
  recommendation_target : recommendation_target;
      [@ocaml.doc
        "The option to see recommendations within the same instance family or recommendations for \
         instances across other families. The default value is [SAME_INSTANCE_FAMILY]."]
}
[@@ocaml.doc
  "You can use {!type-rightsizing_recommendation_configuration} to customize recommendations \
   across two attributes. You can choose to view recommendations for instances within the same \
   instance families or across different instance families. You can also choose to view your \
   estimated savings that are associated with recommendations with consideration of existing \
   Savings Plans or Reserved Instance (RI) benefits, or neither."]

type nonrec metric_amount = string [@@ocaml.doc ""]

type nonrec metric_unit = string [@@ocaml.doc ""]

type nonrec metric_value = {
  unit_ : metric_unit option; [@ocaml.doc "The unit that the metric is given in."]
  amount : metric_amount option; [@ocaml.doc "The actual number that represents the metric."]
}
[@@ocaml.doc "The aggregated value for a metric."]

type nonrec metric_name = string [@@ocaml.doc ""]

type nonrec metrics = (metric_name * metric_value) list [@@ocaml.doc ""]

type nonrec key = string [@@ocaml.doc ""]

type nonrec keys = key list [@@ocaml.doc ""]

type nonrec group = {
  metrics : metrics option; [@ocaml.doc "The metrics that are included in this group."]
  keys : keys option; [@ocaml.doc "The keys that are included in this group."]
}
[@@ocaml.doc "One level of grouped data in the results."]

type nonrec groups = group list [@@ocaml.doc ""]

type nonrec estimated = bool [@@ocaml.doc ""]

type nonrec result_by_time = {
  estimated : estimated option; [@ocaml.doc "Determines whether the result is estimated."]
  groups : groups option; [@ocaml.doc "The groups that this time period includes."]
  total : metrics option;
      [@ocaml.doc "The total amount of cost or usage accrued during the time period."]
  time_period : date_interval option; [@ocaml.doc "The time period that the result covers."]
}
[@@ocaml.doc "The result that's associated with a time period."]

type nonrec results_by_time = result_by_time list [@@ocaml.doc ""]

type nonrec resource_type = string [@@ocaml.doc ""]

type nonrec resource_types_filter_input = resource_type list [@@ocaml.doc ""]

type nonrec resource_types = resource_type list [@@ocaml.doc ""]

type nonrec reserved_normalized_units = string [@@ocaml.doc ""]

type nonrec reserved_hours = string [@@ocaml.doc ""]

type nonrec dynamo_db_capacity_details = {
  region : generic_string option;
      [@ocaml.doc "The Amazon Web Services Region of the recommended reservation."]
  capacity_units : generic_string option;
      [@ocaml.doc "The capacity unit of the recommended reservation."]
}
[@@ocaml.doc "The DynamoDB reservations that Amazon Web Services recommends that you purchase."]

type nonrec reserved_capacity_details = {
  dynamo_db_capacity_details : dynamo_db_capacity_details option;
      [@ocaml.doc
        "The DynamoDB reservations that Amazon Web Services recommends that you purchase."]
}
[@@ocaml.doc
  "Details about the reservations that Amazon Web Services recommends that you purchase."]

type nonrec ec2_instance_details = {
  size_flex_eligible : generic_boolean option;
      [@ocaml.doc "Determines whether the recommended reservation is size flexible."]
  current_generation : generic_boolean option;
      [@ocaml.doc "Determines whether the recommendation is for a current-generation instance."]
  tenancy : generic_string option;
      [@ocaml.doc "Determines whether the recommended reservation is dedicated or shared."]
  platform : generic_string option;
      [@ocaml.doc
        "The platform of the recommended reservation. The platform is the specific combination of \
         operating system, license model, and software on an instance."]
  availability_zone : generic_string option;
      [@ocaml.doc "The Availability Zone of the recommended reservation."]
  region : generic_string option;
      [@ocaml.doc "The Amazon Web Services Region of the recommended reservation."]
  instance_type : generic_string option;
      [@ocaml.doc "The type of instance that Amazon Web Services recommends."]
  family : generic_string option; [@ocaml.doc "The instance family of the recommended reservation."]
}
[@@ocaml.doc
  "Details about the Amazon EC2 reservations that Amazon Web Services recommends that you purchase."]

type nonrec rds_instance_details = {
  deployment_model : generic_string option;
      [@ocaml.doc "Determines whether the recommendation is for a reservation for RDS Custom."]
  size_flex_eligible : generic_boolean option;
      [@ocaml.doc "Determines whether the recommended reservation is size flexible."]
  current_generation : generic_boolean option;
      [@ocaml.doc "Determines whether the recommendation is for a current-generation instance."]
  license_model : generic_string option;
      [@ocaml.doc "The license model that the recommended reservation supports."]
  deployment_option : generic_string option;
      [@ocaml.doc
        "Determines whether the recommendation is for a reservation in a single Availability Zone \
         or a reservation with a backup in a second Availability Zone."]
  database_edition : generic_string option;
      [@ocaml.doc "The database edition that the recommended reservation supports."]
  database_engine : generic_string option;
      [@ocaml.doc "The database engine that the recommended reservation supports."]
  region : generic_string option;
      [@ocaml.doc "The Amazon Web Services Region of the recommended reservation."]
  instance_type : generic_string option;
      [@ocaml.doc "The type of instance that Amazon Web Services recommends."]
  family : generic_string option; [@ocaml.doc "The instance family of the recommended reservation."]
}
[@@ocaml.doc
  "Details about the Amazon RDS reservations that Amazon Web Services recommends that you purchase."]

type nonrec redshift_instance_details = {
  size_flex_eligible : generic_boolean option;
      [@ocaml.doc "Determines whether the recommended reservation is size flexible."]
  current_generation : generic_boolean option;
      [@ocaml.doc "Determines whether the recommendation is for a current-generation instance."]
  region : generic_string option;
      [@ocaml.doc "The Amazon Web Services Region of the recommended reservation."]
  node_type : generic_string option;
      [@ocaml.doc "The type of node that Amazon Web Services recommends."]
  family : generic_string option; [@ocaml.doc "The instance family of the recommended reservation."]
}
[@@ocaml.doc
  "Details about the Amazon Redshift reservations that Amazon Web Services recommends that you \
   purchase."]

type nonrec elasti_cache_instance_details = {
  size_flex_eligible : generic_boolean option;
      [@ocaml.doc "Determines whether the recommended reservation is size flexible."]
  current_generation : generic_boolean option;
      [@ocaml.doc "Determines whether the recommendation is for a current generation instance."]
  product_description : generic_string option;
      [@ocaml.doc "The description of the recommended reservation."]
  region : generic_string option;
      [@ocaml.doc "The Amazon Web Services Region of the recommended reservation."]
  node_type : generic_string option;
      [@ocaml.doc "The type of node that Amazon Web Services recommends."]
  family : generic_string option; [@ocaml.doc "The instance family of the recommended reservation."]
}
[@@ocaml.doc
  "Details about the Amazon ElastiCache reservations that Amazon Web Services recommends that you \
   purchase."]

type nonrec es_instance_details = {
  size_flex_eligible : generic_boolean option;
      [@ocaml.doc "Determines whether the recommended reservation is size flexible."]
  current_generation : generic_boolean option;
      [@ocaml.doc "Determines whether the recommendation is for a current-generation instance."]
  region : generic_string option;
      [@ocaml.doc "The Amazon Web Services Region of the recommended reservation."]
  instance_size : generic_string option;
      [@ocaml.doc "The size of instance that Amazon Web Services recommends."]
  instance_class : generic_string option;
      [@ocaml.doc "The class of instance that Amazon Web Services recommends."]
}
[@@ocaml.doc
  "Details about the Amazon OpenSearch Service reservations that Amazon Web Services recommends \
   that you purchase."]

type nonrec memory_db_instance_details = {
  size_flex_eligible : generic_boolean option;
      [@ocaml.doc "Determines whether the recommended reservation is size flexible."]
  current_generation : generic_boolean option;
      [@ocaml.doc "Determines whether the recommendation is for a current generation instance."]
  region : generic_string option;
      [@ocaml.doc "The Amazon Web Services Region of the recommended reservation."]
  node_type : generic_string option; [@ocaml.doc "The node type of the recommended reservation."]
  family : generic_string option; [@ocaml.doc "The instance family of the recommended reservation."]
}
[@@ocaml.doc
  "Details about the MemoryDB reservations that Amazon Web Services recommends that you purchase."]

type nonrec instance_details = {
  memory_db_instance_details : memory_db_instance_details option;
      [@ocaml.doc
        "The MemoryDB reservations that Amazon Web Services recommends that you purchase."]
  es_instance_details : es_instance_details option;
      [@ocaml.doc
        "The Amazon OpenSearch Service reservations that Amazon Web Services recommends that you \
         purchase."]
  elasti_cache_instance_details : elasti_cache_instance_details option;
      [@ocaml.doc
        "The ElastiCache reservations that Amazon Web Services recommends that you purchase."]
  redshift_instance_details : redshift_instance_details option;
      [@ocaml.doc
        "The Amazon Redshift reservations that Amazon Web Services recommends that you purchase."]
  rds_instance_details : rds_instance_details option;
      [@ocaml.doc
        "The Amazon RDS reservations that Amazon Web Services recommends that you purchase."]
  ec2_instance_details : ec2_instance_details option;
      [@ocaml.doc
        "The Amazon EC2 reservations that Amazon Web Services recommends that you purchase."]
}
[@@ocaml.doc
  "Details about the reservations that Amazon Web Services recommends that you purchase."]

type nonrec reservation_purchase_recommendation_detail = {
  average_number_of_capacity_units_used_per_hour : generic_string option;
      [@ocaml.doc
        "The average number of provisioned capacity units that you used in an hour during the \
         historical period. Amazon Web Services uses this to calculate your recommended \
         reservation purchases."]
  maximum_number_of_capacity_units_used_per_hour : generic_string option;
      [@ocaml.doc
        "The maximum number of provisioned capacity units that you used in an hour during the \
         historical period. Amazon Web Services uses this to calculate your recommended \
         reservation purchases."]
  minimum_number_of_capacity_units_used_per_hour : generic_string option;
      [@ocaml.doc
        "The minimum number of provisioned capacity units that you used in an hour during the \
         historical period. Amazon Web Services uses this to calculate your recommended \
         reservation purchases."]
  recommended_number_of_capacity_units_to_purchase : generic_string option;
      [@ocaml.doc
        "The number of reserved capacity units that Amazon Web Services recommends that you \
         purchase."]
  reserved_capacity_details : reserved_capacity_details option;
      [@ocaml.doc
        "Details about the reservations that Amazon Web Services recommends that you purchase."]
  recurring_standard_monthly_cost : generic_string option;
      [@ocaml.doc "How much purchasing this instance costs you on a monthly basis."]
  upfront_cost : generic_string option;
      [@ocaml.doc "How much purchasing this instance costs you upfront."]
  estimated_reservation_cost_for_lookback_period : generic_string option;
      [@ocaml.doc
        "How much Amazon Web Services estimates that you might spend for all usage during the \
         specified historical period if you had a reservation."]
  estimated_monthly_on_demand_cost : generic_string option;
      [@ocaml.doc
        "How much Amazon Web Services estimates that you spend on On-Demand Instances in a month."]
  estimated_monthly_savings_percentage : generic_string option;
      [@ocaml.doc
        "How much Amazon Web Services estimates that this specific recommendation might save you \
         in a month, as a percentage of your overall costs."]
  estimated_monthly_savings_amount : generic_string option;
      [@ocaml.doc
        "How much Amazon Web Services estimates that this specific recommendation might save you \
         in a month."]
  currency_code : generic_string option;
      [@ocaml.doc
        "The currency code that Amazon Web Services used to calculate the costs for this instance."]
  estimated_break_even_in_months : generic_string option;
      [@ocaml.doc
        "How long Amazon Web Services estimates that it takes for this instance to start saving \
         you money, in months."]
  average_utilization : generic_string option;
      [@ocaml.doc
        "The average utilization of your instances. Amazon Web Services uses this to calculate \
         your recommended reservation purchases."]
  average_normalized_units_used_per_hour : generic_string option;
      [@ocaml.doc
        "The average number of normalized units that you used in an hour during the historical \
         period. Amazon Web Services uses this to calculate your recommended reservation \
         purchases."]
  average_number_of_instances_used_per_hour : generic_string option;
      [@ocaml.doc
        "The average number of instances that you used in an hour during the historical period. \
         Amazon Web Services uses this to calculate your recommended reservation purchases."]
  maximum_normalized_units_used_per_hour : generic_string option;
      [@ocaml.doc
        "The maximum number of normalized units that you used in an hour during the historical \
         period. Amazon Web Services uses this to calculate your recommended reservation \
         purchases."]
  maximum_number_of_instances_used_per_hour : generic_string option;
      [@ocaml.doc
        "The maximum number of instances that you used in an hour during the historical period. \
         Amazon Web Services uses this to calculate your recommended reservation purchases."]
  minimum_normalized_units_used_per_hour : generic_string option;
      [@ocaml.doc
        "The minimum number of normalized units that you used in an hour during the historical \
         period. Amazon Web Services uses this to calculate your recommended reservation \
         purchases."]
  minimum_number_of_instances_used_per_hour : generic_string option;
      [@ocaml.doc
        "The minimum number of instances that you used in an hour during the historical period. \
         Amazon Web Services uses this to calculate your recommended reservation purchases."]
  recommended_normalized_units_to_purchase : generic_string option;
      [@ocaml.doc
        "The number of normalized units that Amazon Web Services recommends that you purchase."]
  recommended_number_of_instances_to_purchase : generic_string option;
      [@ocaml.doc "The number of instances that Amazon Web Services recommends that you purchase."]
  instance_details : instance_details option;
      [@ocaml.doc
        "Details about the reservations that Amazon Web Services recommends that you purchase."]
  account_id : generic_string option;
      [@ocaml.doc "The account that this Reserved Instance (RI) recommendation is for."]
}
[@@ocaml.doc "Details about your recommended reservation purchase."]

type nonrec reservation_purchase_recommendation_details =
  reservation_purchase_recommendation_detail list
[@@ocaml.doc ""]

type nonrec reservation_purchase_recommendation_summary = {
  currency_code : generic_string option;
      [@ocaml.doc "The currency code used for this recommendation."]
  total_estimated_monthly_savings_percentage : generic_string option;
      [@ocaml.doc
        "The total amount that Amazon Web Services estimates that this recommendation could save \
         you in a month, as a percentage of your costs."]
  total_estimated_monthly_savings_amount : generic_string option;
      [@ocaml.doc
        "The total amount that Amazon Web Services estimates that this recommendation could save \
         you in a month."]
}
[@@ocaml.doc
  "A summary about this recommendation, such as the currency code, the amount that Amazon Web \
   Services estimates that you could save, and the total amount of reservation to purchase."]

type nonrec reservation_purchase_recommendation = {
  recommendation_summary : reservation_purchase_recommendation_summary option;
      [@ocaml.doc "A summary about the recommended purchase."]
  recommendation_details : reservation_purchase_recommendation_details option;
      [@ocaml.doc "Details about the recommended purchases."]
  service_specification : service_specification option;
      [@ocaml.doc "Hardware specifications for the service that you want recommendations for."]
  payment_option : payment_option option;
      [@ocaml.doc
        "The payment option for the reservation (for example, [AllUpfront] or [NoUpfront])."]
  term_in_years : term_in_years option;
      [@ocaml.doc "The term of the reservation that you want recommendations for, in years."]
  lookback_period_in_days : lookback_period_in_days option;
      [@ocaml.doc
        "How many days of previous usage that Amazon Web Services considers when making this \
         recommendation."]
  account_scope : account_scope option;
      [@ocaml.doc
        "The account scope that Amazon Web Services recommends that you purchase this instance \
         for. For example, you can purchase this reservation for an entire organization in Amazon \
         Web Services Organizations."]
}
[@@ocaml.doc "A specific reservation that Amazon Web Services recommends for purchase."]

type nonrec reservation_purchase_recommendations = reservation_purchase_recommendation list
[@@ocaml.doc ""]

type nonrec reservation_purchase_recommendation_metadata = {
  additional_metadata : generic_string option;
      [@ocaml.doc "Additional metadata that might be applicable to the recommendation."]
  generation_timestamp : generic_string option;
      [@ocaml.doc "The timestamp for when Amazon Web Services made the recommendation."]
  recommendation_id : generic_string option; [@ocaml.doc "The ID for the recommendation."]
}
[@@ocaml.doc
  "Information about a recommendation, such as the timestamp for when Amazon Web Services made a \
   specific recommendation."]

type nonrec on_demand_hours = string [@@ocaml.doc ""]

type nonrec coverage_hours_percentage = string [@@ocaml.doc ""]

type nonrec coverage_hours = {
  coverage_hours_percentage : coverage_hours_percentage option;
      [@ocaml.doc "The percentage of instance hours that a reservation covered."]
  total_running_hours : total_running_hours option;
      [@ocaml.doc "The total instance usage, in hours."]
  reserved_hours : reserved_hours option;
      [@ocaml.doc "The number of instance running hours that reservations covered."]
  on_demand_hours : on_demand_hours option;
      [@ocaml.doc "The number of instance running hours that On-Demand Instances covered."]
}
[@@ocaml.doc "How long a running instance either used a reservation or was On-Demand."]

type nonrec on_demand_normalized_units = string [@@ocaml.doc ""]

type nonrec coverage_normalized_units_percentage = string [@@ocaml.doc ""]

type nonrec coverage_normalized_units = {
  coverage_normalized_units_percentage : coverage_normalized_units_percentage option;
      [@ocaml.doc
        "The percentage of your used instance normalized units that a reservation covers."]
  total_running_normalized_units : total_running_normalized_units option;
      [@ocaml.doc "The total number of normalized units that you used."]
  reserved_normalized_units : reserved_normalized_units option;
      [@ocaml.doc "The number of normalized units that a reservation covers."]
  on_demand_normalized_units : on_demand_normalized_units option;
      [@ocaml.doc
        "The number of normalized units that are covered by On-Demand Instances instead of a \
         reservation."]
}
[@@ocaml.doc
  "The amount of instance usage, in normalized units. You can use normalized units to see your EC2 \
   usage for multiple sizes of instances in a uniform way. For example, suppose that you run an \
   xlarge instance and a 2xlarge instance. If you run both instances for the same amount of time, \
   the 2xlarge instance uses twice as much of your reservation as the xlarge instance, even though \
   both instances show only one instance-hour. When you use normalized units instead of \
   instance-hours, the xlarge instance used 8 normalized units, and the 2xlarge instance used 16 \
   normalized units.\n\n\
  \ For more information, see {{: \
   https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ri-modifying.html }Modifying Reserved \
   Instances} in the {i Amazon Elastic Compute Cloud User Guide for Linux Instances}."]

type nonrec on_demand_cost = string [@@ocaml.doc ""]

type nonrec coverage_cost = {
  on_demand_cost : on_demand_cost option; [@ocaml.doc "How much an On-Demand Instance costs."]
}
[@@ocaml.doc "How much it costs to run an instance."]

type nonrec coverage = {
  coverage_cost : coverage_cost option;
      [@ocaml.doc "The amount of cost that the reservation covered."]
  coverage_normalized_units : coverage_normalized_units option;
      [@ocaml.doc "The amount of instance usage that the reservation covered, in normalized units."]
  coverage_hours : coverage_hours option;
      [@ocaml.doc "The amount of instance usage that the reservation covered, in hours."]
}
[@@ocaml.doc "The amount of instance usage that a reservation covered."]

type nonrec reservation_coverage_group = {
  coverage : coverage option;
      [@ocaml.doc "How much instance usage this group of reservations covered."]
  attributes : attributes option; [@ocaml.doc "The attributes for this group of reservations."]
}
[@@ocaml.doc "A group of reservations that share a set of attributes."]

type nonrec reservation_coverage_groups = reservation_coverage_group list [@@ocaml.doc ""]

type nonrec request_changed_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "Your request parameters changed between pages. Try again with the old parameters or without a \
   pagination token."]

type nonrec recommendations_page_size = int [@@ocaml.doc ""]

type nonrec recommendation_id_list = recommendation_id list [@@ocaml.doc ""]

type nonrec recommendation_detail_data = {
  metrics_over_lookback_period : metrics_over_lookback_period option;
      [@ocaml.doc
        "The related hourly cost, coverage, and utilization metrics over the lookback period."]
  estimated_average_coverage : generic_string option;
      [@ocaml.doc "The estimated coverage of the recommended Savings Plan."]
  current_average_coverage : generic_string option;
      [@ocaml.doc "The average value of hourly coverage over the lookback period."]
  upfront_cost : generic_string option;
      [@ocaml.doc
        "The upfront cost of the recommended Savings Plan, based on the selected payment option."]
  hourly_commitment_to_purchase : generic_string option;
      [@ocaml.doc
        "The recommended hourly commitment level for the Savings Plan type and the configuration \
         that's based on the usage during the lookback period."]
  existing_hourly_commitment : generic_string option;
      [@ocaml.doc "The existing hourly commitment for the Savings Plan type."]
  estimated_savings_percentage : generic_string option;
      [@ocaml.doc
        "The estimated savings percentage relative to the total cost of applicable On-Demand usage \
         over the lookback period."]
  estimated_savings_amount : generic_string option;
      [@ocaml.doc
        "The estimated savings amount that's based on the recommended Savings Plan over the length \
         of the lookback period."]
  estimated_sp_cost : generic_string option;
      [@ocaml.doc
        "The cost of the recommended Savings Plan over the length of the lookback period."]
  estimated_ro_i : generic_string option;
      [@ocaml.doc
        "The estimated return on investment that's based on the recommended Savings Plan that you \
         purchased. This is calculated as estimatedSavingsAmount/estimatedSPCost*100."]
  estimated_on_demand_cost_with_current_commitment : generic_string option;
      [@ocaml.doc
        "The estimated On-Demand costs you expect with no additional commitment, based on your \
         usage of the selected time period and the Savings Plan you own."]
  estimated_on_demand_cost : generic_string option;
      [@ocaml.doc
        "The remaining On-Demand cost estimated to not be covered by the recommended Savings Plan, \
         over the length of the lookback period."]
  estimated_monthly_savings_amount : generic_string option;
      [@ocaml.doc "The estimated monthly savings amount based on the recommended Savings Plan."]
  estimated_average_utilization : generic_string option;
      [@ocaml.doc "The estimated utilization of the recommended Savings Plan."]
  current_minimum_hourly_on_demand_spend : generic_string option;
      [@ocaml.doc
        "The lowest value of hourly On-Demand spend over the lookback period of the applicable \
         usage type."]
  current_maximum_hourly_on_demand_spend : generic_string option;
      [@ocaml.doc
        "The highest value of hourly On-Demand spend over the lookback period of the applicable \
         usage type."]
  current_average_hourly_on_demand_spend : generic_string option;
      [@ocaml.doc
        "The average value of hourly On-Demand spend over the lookback period of the applicable \
         usage type."]
  latest_usage_timestamp : zoned_date_time option; [@ocaml.doc ""]
  generation_timestamp : zoned_date_time option; [@ocaml.doc ""]
  offering_id : generic_string option;
      [@ocaml.doc "The unique ID that's used to distinguish Savings Plans from one another."]
  region : generic_string option; [@ocaml.doc "The region the recommendation is generated for."]
  instance_family : generic_string option;
      [@ocaml.doc "The instance family of the recommended Savings Plan."]
  currency_code : generic_string option;
      [@ocaml.doc
        "The currency code that Amazon Web Services used to generate the recommendation and \
         present potential savings."]
  account_id : generic_string option;
      [@ocaml.doc "The AccountID that the recommendation is generated for."]
  payment_option : payment_option option;
      [@ocaml.doc "The payment option for the commitment (for example, All Upfront or No Upfront)."]
  term_in_years : term_in_years option; [@ocaml.doc "The term of the commitment in years."]
  savings_plans_type : supported_savings_plans_type option;
      [@ocaml.doc "The requested Savings Plan recommendation type."]
  lookback_period_in_days : lookback_period_in_days option;
      [@ocaml.doc
        "How many days of previous usage that Amazon Web Services considers when making this \
         recommendation."]
  account_scope : account_scope option;
      [@ocaml.doc
        "The account scope that you want your recommendations for. Amazon Web Services calculates \
         recommendations including the management account and member accounts if the value is set \
         to PAYER. If the value is LINKED, recommendations are calculated for individual member \
         accounts only."]
}
[@@ocaml.doc "The details and metrics for the given recommendation."]

type nonrec provide_anomaly_feedback_response = {
  anomaly_id : generic_string; [@ocaml.doc "The ID of the modified cost anomaly."]
}
[@@ocaml.doc ""]

type nonrec anomaly_feedback_type =
  | PLANNED_ACTIVITY [@ocaml.doc ""]
  | NO [@ocaml.doc ""]
  | YES [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec provide_anomaly_feedback_request = {
  feedback : anomaly_feedback_type;
      [@ocaml.doc
        "Describes whether the cost anomaly was a planned activity or you considered it an anomaly."]
  anomaly_id : generic_string; [@ocaml.doc "A cost anomaly ID."]
}
[@@ocaml.doc ""]

type nonrec prediction_interval_level = int [@@ocaml.doc ""]

type nonrec page_size = int [@@ocaml.doc ""]

type nonrec non_negative_long = Smaws_Lib.CoreTypes.Int64.t [@@ocaml.doc ""]

type nonrec non_negative_integer = int [@@ocaml.doc ""]

type nonrec next_page_token = string [@@ocaml.doc ""]

type nonrec monitor_type = CUSTOM [@ocaml.doc ""] | DIMENSIONAL [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec monitor_dimension =
  | COST_CATEGORY [@ocaml.doc ""]
  | TAG [@ocaml.doc ""]
  | LINKED_ACCOUNT [@ocaml.doc ""]
  | SERVICE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec metric_names = metric_name list [@@ocaml.doc ""]

type nonrec metric =
  | NORMALIZED_USAGE_AMOUNT [@ocaml.doc ""]
  | USAGE_QUANTITY [@ocaml.doc ""]
  | NET_AMORTIZED_COST [@ocaml.doc ""]
  | NET_UNBLENDED_COST [@ocaml.doc ""]
  | AMORTIZED_COST [@ocaml.doc ""]
  | UNBLENDED_COST [@ocaml.doc ""]
  | BLENDED_COST [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec max_results = int [@@ocaml.doc ""]

type nonrec list_tags_for_resource_response = {
  resource_tags : resource_tag_list option;
      [@ocaml.doc "A list of tag key value pairs that are associated with the resource."]
}
[@@ocaml.doc ""]

type nonrec list_tags_for_resource_request = {
  resource_arn : arn;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the resource. For a list of supported resources, see \
         {{: \
         https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_ResourceTag.html \
         }ResourceTag}."]
}
[@@ocaml.doc ""]

type nonrec generation_status =
  | FAILED [@ocaml.doc ""]
  | PROCESSING [@ocaml.doc ""]
  | SUCCEEDED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec generation_summary = {
  estimated_completion_time : zoned_date_time option;
      [@ocaml.doc
        "Indicates the estimated time for when the recommendation generation will complete."]
  generation_completion_time : zoned_date_time option;
      [@ocaml.doc "Indicates the completion time of the recommendation generation."]
  generation_started_time : zoned_date_time option;
      [@ocaml.doc "Indicates the start time of the recommendation generation."]
  generation_status : generation_status option;
      [@ocaml.doc
        "Indicates whether the recommendation generation succeeded, is processing, or failed."]
  recommendation_id : recommendation_id option;
      [@ocaml.doc "Indicates the ID for this specific recommendation."]
}
[@@ocaml.doc "The summary of the Savings Plans recommendation generation."]

type nonrec generation_summary_list = generation_summary list [@@ocaml.doc ""]

type nonrec list_savings_plans_purchase_recommendation_generation_response = {
  next_page_token : next_page_token option;
      [@ocaml.doc "The token to retrieve the next set of results."]
  generation_summary_list : generation_summary_list option;
      [@ocaml.doc "The list of historical recommendation generations."]
}
[@@ocaml.doc ""]

type nonrec list_savings_plans_purchase_recommendation_generation_request = {
  next_page_token : next_page_token option;
      [@ocaml.doc "The token to retrieve the next set of results."]
  page_size : recommendations_page_size option;
      [@ocaml.doc
        "The number of recommendations that you want returned in a single response object."]
  recommendation_ids : recommendation_id_list option;
      [@ocaml.doc "The IDs for each specific recommendation."]
  generation_status : generation_status option;
      [@ocaml.doc "The status of the recommendation generation."]
}
[@@ocaml.doc ""]

type nonrec invalid_next_token_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc "The pagination token is invalid. Try again without a pagination token."]

type nonrec generic_arn = string [@@ocaml.doc ""]

type nonrec cost_category_resource_association = {
  cost_category_arn : arn option; [@ocaml.doc "The unique identifier for your cost category."]
  cost_category_name : cost_category_name option; [@ocaml.doc ""]
  resource_arn : generic_arn option; [@ocaml.doc "The unique identifier for an associated resource."]
}
[@@ocaml.doc
  "A reference to a cost category association that contains information on an associated resource."]

type nonrec cost_category_resource_associations = cost_category_resource_association list
[@@ocaml.doc ""]

type nonrec list_cost_category_resource_associations_response = {
  next_token : next_page_token option;
      [@ocaml.doc
        "The token to retrieve the next set of results. Amazon Web Services provides the token \
         when the response from a previous call has more results than the maximum page size."]
  cost_category_resource_associations : cost_category_resource_associations option;
      [@ocaml.doc
        "A reference to a cost category association that contains information on an associated \
         resource."]
}
[@@ocaml.doc ""]

type nonrec cost_category_max_results = int [@@ocaml.doc ""]

type nonrec list_cost_category_resource_associations_request = {
  max_results : cost_category_max_results option;
      [@ocaml.doc "The number of entries a paginated response contains."]
  next_token : next_page_token option;
      [@ocaml.doc
        "The token to retrieve the next set of results. Amazon Web Services provides the token \
         when the response from a previous call has more results than the maximum page size."]
  cost_category_arn : arn option; [@ocaml.doc "The unique identifier for your cost category."]
}
[@@ocaml.doc ""]

type nonrec cost_category_status_component = COST_EXPLORER [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec cost_category_status = APPLIED [@ocaml.doc ""] | PROCESSING [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec cost_category_processing_status = {
  status : cost_category_status option;
      [@ocaml.doc "The process status for a specific cost category."]
  component : cost_category_status_component option;
      [@ocaml.doc "The Cost Management product name of the applied status."]
}
[@@ocaml.doc
  "The list of processing statuses for Cost Management products for a specific cost category."]

type nonrec cost_category_processing_status_list = cost_category_processing_status list
[@@ocaml.doc ""]

type nonrec cost_category_values_list = cost_category_value list [@@ocaml.doc ""]

type nonrec cost_category_reference = {
  supported_resource_types : resource_types option;
      [@ocaml.doc "The resource types supported by a specific cost category."]
  default_value : cost_category_value option; [@ocaml.doc ""]
  values : cost_category_values_list option;
      [@ocaml.doc "A list of unique cost category values in a specific cost category."]
  processing_status : cost_category_processing_status_list option;
      [@ocaml.doc
        "The list of processing statuses for Cost Management products for a specific cost category."]
  number_of_rules : non_negative_integer option;
      [@ocaml.doc "The number of rules that are associated with a specific cost category."]
  effective_end : zoned_date_time option; [@ocaml.doc "The cost category's effective end date."]
  effective_start : zoned_date_time option; [@ocaml.doc "The cost category's effective start date."]
  name : cost_category_name option; [@ocaml.doc ""]
  cost_category_arn : arn option; [@ocaml.doc "The unique identifier for your cost category."]
}
[@@ocaml.doc
  "A reference to a cost category containing only enough information to identify the Cost \
   Category.\n\n\
  \ You can use this information to retrieve the full cost category information using \
   [DescribeCostCategory]."]

type nonrec cost_category_references_list = cost_category_reference list [@@ocaml.doc ""]

type nonrec list_cost_category_definitions_response = {
  next_token : next_page_token option;
      [@ocaml.doc
        "The token to retrieve the next set of results. Amazon Web Services provides the token \
         when the response from a previous call has more results than the maximum page size."]
  cost_category_references : cost_category_references_list option;
      [@ocaml.doc
        "A reference to a cost category that contains enough information to identify the Cost \
         Category."]
}
[@@ocaml.doc ""]

type nonrec list_cost_category_definitions_request = {
  supported_resource_types : resource_types_filter_input option;
      [@ocaml.doc
        "Filter cost category definitions that are supported by given resource types based on the \
         latest version. If the filter is present, the result only includes Cost Categories that \
         supports input resource type. If the filter isn't provided, no filtering is applied. The \
         valid values are [billing:rispgroupsharing] and [billing:billingview]."]
  max_results : cost_category_max_results option;
      [@ocaml.doc "The number of entries a paginated response contains."]
  next_token : next_page_token option;
      [@ocaml.doc
        "The token to retrieve the next set of results. Amazon Web Services provides the token \
         when the response from a previous call has more results than the maximum page size."]
  effective_on : zoned_date_time option;
      [@ocaml.doc "The date when the cost category was effective."]
}
[@@ocaml.doc ""]

type nonrec cost_allocation_tag_type =
  | USER_DEFINED [@ocaml.doc ""]
  | AWS_GENERATED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec cost_allocation_tag = {
  last_used_date : zoned_date_time option;
      [@ocaml.doc "The last month that the tag was used on an Amazon Web Services resource."]
  last_updated_date : zoned_date_time option;
      [@ocaml.doc "The last date that the tag was either activated or deactivated."]
  status : cost_allocation_tag_status; [@ocaml.doc "The status of a cost allocation tag."]
  type_ : cost_allocation_tag_type;
      [@ocaml.doc
        "The type of cost allocation tag. You can use [AWSGenerated] or [UserDefined] type tags. \
         [AWSGenerated] type tags are tags that Amazon Web Services defines and applies to support \
         Amazon Web Services resources for cost allocation purposes. [UserDefined] type tags are \
         tags that you define, create, and apply to resources."]
  tag_key : tag_key; [@ocaml.doc "The key for the cost allocation tag."]
}
[@@ocaml.doc
  "The cost allocation tag structure. This includes detailed metadata for the \
   {!type-cost_allocation_tag} object."]

type nonrec cost_allocation_tag_list = cost_allocation_tag list [@@ocaml.doc ""]

type nonrec list_cost_allocation_tags_response = {
  next_token : next_page_token option;
      [@ocaml.doc
        "The token to retrieve the next set of results. Amazon Web Services provides the token \
         when the response from a previous call has more results than the maximum page size."]
  cost_allocation_tags : cost_allocation_tag_list option;
      [@ocaml.doc
        "A list of cost allocation tags that includes the detailed metadata for each one."]
}
[@@ocaml.doc ""]

type nonrec cost_allocation_tag_key_list = tag_key list [@@ocaml.doc ""]

type nonrec cost_allocation_tags_max_results = int [@@ocaml.doc ""]

type nonrec list_cost_allocation_tags_request = {
  max_results : cost_allocation_tags_max_results option;
      [@ocaml.doc
        "The maximum number of objects that are returned for this request. By default, the request \
         returns 100 results."]
  next_token : next_page_token option;
      [@ocaml.doc
        "The token to retrieve the next set of results. Amazon Web Services provides the token \
         when the response from a previous call has more results than the maximum page size."]
  type_ : cost_allocation_tag_type option;
      [@ocaml.doc
        "The type of {!type-cost_allocation_tag} object that are returned for this request. The \
         [AWSGenerated] type tags are tags that Amazon Web Services defines and applies to support \
         Amazon Web Services resources for cost allocation purposes. The [UserDefined] type tags \
         are tags that you define, create, and apply to resources."]
  tag_keys : cost_allocation_tag_key_list option;
      [@ocaml.doc "The list of cost allocation tag keys that are returned for this request."]
  status : cost_allocation_tag_status option;
      [@ocaml.doc "The status of cost allocation tag keys that are returned for this request."]
}
[@@ocaml.doc ""]

type nonrec cost_allocation_tag_backfill_request_list = cost_allocation_tag_backfill_request list
[@@ocaml.doc ""]

type nonrec list_cost_allocation_tag_backfill_history_response = {
  next_token : next_page_token option;
      [@ocaml.doc
        "The token to retrieve the next set of results. Amazon Web Services provides the token \
         when the response from a previous call has more results than the maximum page size."]
  backfill_requests : cost_allocation_tag_backfill_request_list option;
      [@ocaml.doc "The list of historical cost allocation tag backfill requests."]
}
[@@ocaml.doc ""]

type nonrec list_cost_allocation_tag_backfill_history_request = {
  max_results : cost_allocation_tags_max_results option;
      [@ocaml.doc "The maximum number of objects that are returned for this request."]
  next_token : next_page_token option;
      [@ocaml.doc
        "The token to retrieve the next set of results. Amazon Web Services provides the token \
         when the response from a previous call has more results than the maximum page size."]
}
[@@ocaml.doc ""]

type nonrec analysis_status =
  | FAILED [@ocaml.doc ""]
  | PROCESSING [@ocaml.doc ""]
  | SUCCEEDED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec error_code =
  | INVALID_ACCOUNT_ID [@ocaml.doc ""]
  | INVALID_SAVINGS_PLANS_TO_EXCLUDE [@ocaml.doc ""]
  | INVALID_SAVINGS_PLANS_TO_ADD [@ocaml.doc ""]
  | INTERNAL_FAILURE [@ocaml.doc ""]
  | NO_USAGE_FOUND [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec analysis_summary = {
  commitment_purchase_analysis_configuration : commitment_purchase_analysis_configuration option;
      [@ocaml.doc "The configuration for the commitment purchase analysis."]
  analysis_id : analysis_id option;
      [@ocaml.doc "The analysis ID that's associated with the commitment purchase analysis."]
  error_code : error_code option; [@ocaml.doc "The error code used for the analysis."]
  analysis_status : analysis_status option; [@ocaml.doc "The status of the analysis."]
  analysis_started_time : zoned_date_time option; [@ocaml.doc "The start time of the analysis."]
  analysis_completion_time : zoned_date_time option;
      [@ocaml.doc "The completion time of the analysis."]
  estimated_completion_time : zoned_date_time option;
      [@ocaml.doc "The estimated time for when the analysis will complete."]
}
[@@ocaml.doc "A summary of the analysis."]

type nonrec analysis_summary_list = analysis_summary list [@@ocaml.doc ""]

type nonrec list_commitment_purchase_analyses_response = {
  next_page_token : next_page_token option;
      [@ocaml.doc "The token to retrieve the next set of results."]
  analysis_summary_list : analysis_summary_list option; [@ocaml.doc "The list of analyses."]
}
[@@ocaml.doc ""]

type nonrec analyses_page_size = int [@@ocaml.doc ""]

type nonrec analysis_ids = analysis_id list [@@ocaml.doc ""]

type nonrec list_commitment_purchase_analyses_request = {
  analysis_ids : analysis_ids option;
      [@ocaml.doc "The analysis IDs associated with the commitment purchase analyses."]
  page_size : analyses_page_size option;
      [@ocaml.doc "The number of analyses that you want returned in a single response object."]
  next_page_token : next_page_token option;
      [@ocaml.doc "The token to retrieve the next set of results."]
  analysis_status : analysis_status option; [@ocaml.doc "The status of the analysis."]
}
[@@ocaml.doc ""]

type nonrec impact = {
  total_impact_percentage : nullable_non_negative_double option;
      [@ocaml.doc
        "The cumulative percentage difference between the total actual spend and total expected \
         spend. It is calculated as [(TotalImpact / TotalExpectedSpend) * 100]. When \
         {!type-impact.total_expected_spend} is zero, this field is omitted. Expected spend can be \
         zero in situations such as when you start to use a service for the first time."]
  total_expected_spend : nullable_non_negative_double option;
      [@ocaml.doc
        "The cumulative dollar amount that was expected to be spent during the anomaly. It is \
         calculated using advanced machine learning models to determine the typical spending \
         pattern based on historical data for a customer."]
  total_actual_spend : nullable_non_negative_double option;
      [@ocaml.doc "The cumulative dollar amount that was actually spent during the anomaly."]
  total_impact : generic_double option;
      [@ocaml.doc
        "The cumulative dollar difference between the total actual spend and total expected spend. \
         It is calculated as [TotalActualSpend - TotalExpectedSpend]."]
  max_impact : generic_double;
      [@ocaml.doc "The maximum dollar value that's observed for an anomaly."]
}
[@@ocaml.doc "The dollar value of the anomaly."]

type nonrec group_definition_type =
  | COST_CATEGORY [@ocaml.doc ""]
  | TAG [@ocaml.doc ""]
  | DIMENSION [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec group_definition_key = string [@@ocaml.doc ""]

type nonrec group_definition = {
  key : group_definition_key option;
      [@ocaml.doc "The string that represents a key for a specified group."]
  type_ : group_definition_type option; [@ocaml.doc "The string that represents the type of group."]
}
[@@ocaml.doc
  "Represents a group when you specify a group by criteria or in the response to a query with a \
   specific grouping."]

type nonrec group_definitions = group_definition list [@@ocaml.doc ""]

type nonrec granularity = HOURLY [@ocaml.doc ""] | MONTHLY [@ocaml.doc ""] | DAILY [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec forecast_result = {
  prediction_interval_upper_bound : generic_string option;
      [@ocaml.doc "The upper limit for the prediction interval."]
  prediction_interval_lower_bound : generic_string option;
      [@ocaml.doc "The lower limit for the prediction interval."]
  mean_value : generic_string option; [@ocaml.doc "The mean value of the forecast."]
  time_period : date_interval option; [@ocaml.doc "The period of time that the forecast covers."]
}
[@@ocaml.doc "The forecast that's created for your query."]

type nonrec forecast_results_by_time = forecast_result list [@@ocaml.doc ""]

type nonrec get_usage_forecast_response = {
  forecast_results_by_time : forecast_results_by_time option;
      [@ocaml.doc
        "The forecasts for your query, in order. For [DAILY] forecasts, this is a list of days. \
         For [MONTHLY] forecasts, this is a list of months."]
  total : metric_value option;
      [@ocaml.doc "How much you're forecasted to use over the forecast period."]
}
[@@ocaml.doc ""]

type nonrec billing_view_arn = string [@@ocaml.doc ""]

type nonrec get_usage_forecast_request = {
  prediction_interval_level : prediction_interval_level option;
      [@ocaml.doc
        "Amazon Web Services Cost Explorer always returns the mean forecast as a single point. You \
         can request a prediction interval around the mean by specifying a confidence level. The \
         higher the confidence level, the more confident Cost Explorer is about the actual value \
         falling in the prediction interval. Higher confidence levels result in wider prediction \
         intervals."]
  billing_view_arn : billing_view_arn option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) that uniquely identifies a specific billing view. The ARN \
         is used to specify which particular billing view you want to interact with or retrieve \
         information from when making API calls related to Amazon Web Services Billing and Cost \
         Management features. The BillingViewArn can be retrieved by calling the ListBillingViews \
         API."]
  filter : expression option;
      [@ocaml.doc
        "The filters that you want to use to filter your forecast. The [GetUsageForecast] API \
         supports filtering by the following dimensions:\n\n\
        \ \n\
         {ul {- [AZ]} {- [INSTANCE_TYPE]} {- [LINKED_ACCOUNT]} {- [LINKED_ACCOUNT_NAME]} {- \
         [OPERATION]} {- [PURCHASE_TYPE]} {- [REGION]} {- [SERVICE]} {- [USAGE_TYPE]} {- \
         [USAGE_TYPE_GROUP]} {- [RECORD_TYPE]} {- [OPERATING_SYSTEM]} {- [TENANCY]} {- [SCOPE]} {- \
         [PLATFORM]} {- [SUBSCRIPTION_ID]} {- [LEGAL_ENTITY_NAME]} {- [DEPLOYMENT_OPTION]} {- \
         [DATABASE_ENGINE]} {- [INSTANCE_TYPE_FAMILY]} {- [BILLING_ENTITY]} {- [RESERVATION_ID]} \
         {- [SAVINGS_PLAN_ARN]}}"]
  granularity : granularity;
      [@ocaml.doc
        "How granular you want the forecast to be. You can get 3 months of [DAILY] forecasts or 18 \
         months of [MONTHLY] forecasts.\n\n\
        \ The [GetUsageForecast] operation supports only [DAILY] and [MONTHLY] granularities."]
  metric : metric;
      [@ocaml.doc
        "Which metric Cost Explorer uses to create your forecast.\n\n\
        \ Valid values for a [GetUsageForecast] call are the following:\n\n\
        \ \n\
         {ul {- USAGE_QUANTITY} {- NORMALIZED_USAGE_AMOUNT}}"]
  time_period : date_interval;
      [@ocaml.doc
        "The start and end dates of the period that you want to retrieve usage forecast for. The \
         start date is included in the period, but the end date isn't included in the period. For \
         example, if [start] is [2017-01-01] and [end] is [2017-05-01], then the cost and usage \
         data is retrieved from [2017-01-01] up to and including [2017-04-30] but not including \
         [2017-05-01]. The start date must be equal to or later than the current date to avoid a \
         validation error."]
}
[@@ocaml.doc ""]

type nonrec billing_view_health_status_exception = {
  message : error_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The billing view status must be [HEALTHY] to perform this action. Try again when the status is \
   [HEALTHY]."]

type nonrec get_tags_response = {
  total_size : page_size; [@ocaml.doc "The total number of query results."]
  return_size : page_size;
      [@ocaml.doc "The number of query results that Amazon Web Services returns at a time."]
  tags : tag_list; [@ocaml.doc "The tags that match your request."]
  next_page_token : next_page_token option;
      [@ocaml.doc
        "The token for the next set of retrievable results. Amazon Web Services provides the token \
         when the response from a previous call has more results than the maximum page size."]
}
[@@ocaml.doc ""]

type nonrec get_tags_request = {
  next_page_token : next_page_token option;
      [@ocaml.doc
        "The token to retrieve the next set of results. Amazon Web Services provides the token \
         when the response from a previous call has more results than the maximum page size."]
  max_results : max_results option;
      [@ocaml.doc
        "This field is only used when SortBy is provided in the request. The maximum number of \
         objects that are returned for this request. If MaxResults isn't specified with SortBy, \
         the request returns 1000 results as the default value for this parameter.\n\n\
        \ For [GetTags], MaxResults has an upper quota of 1000."]
  billing_view_arn : billing_view_arn option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) that uniquely identifies a specific billing view. The ARN \
         is used to specify which particular billing view you want to interact with or retrieve \
         information from when making API calls related to Amazon Web Services Billing and Cost \
         Management features. The BillingViewArn can be retrieved by calling the ListBillingViews \
         API."]
  sort_by : sort_definitions option;
      [@ocaml.doc
        "The value that you want to sort the data by.\n\n\
        \ The key represents cost and usage metrics. The following values are supported:\n\n\
        \ \n\
         {ul {- [BlendedCost]} {- [UnblendedCost]} {- [AmortizedCost]} {- [NetAmortizedCost]} {- \
         [NetUnblendedCost]} {- [UsageQuantity]} {- [NormalizedUsageAmount]}}\n\
        \ The supported values for {!type-sort_order} are [ASCENDING] and [DESCENDING].\n\n\
        \ When you use {!type-get_tags_request.sort_by}, {!type-get_tags_request.next_page_token} \
         and {!type-get_tags_request.search_string} aren't supported."]
  filter : expression option; [@ocaml.doc ""]
  tag_key : tag_key option; [@ocaml.doc "The key of the tag that you want to return values for."]
  time_period : date_interval;
      [@ocaml.doc
        "The start and end dates for retrieving the dimension values. The start date is inclusive, \
         but the end date is exclusive. For example, if [start] is [2017-01-01] and [end] is \
         [2017-05-01], then the cost and usage data is retrieved from [2017-01-01] up to and \
         including [2017-04-30] but not including [2017-05-01]."]
  search_string : search_string option; [@ocaml.doc "The value that you want to search for."]
}
[@@ocaml.doc ""]

type nonrec bill_expiration_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc "The requested report expired. Update the date interval and try again."]

type nonrec get_savings_plans_utilization_response = {
  total : savings_plans_utilization_aggregates;
      [@ocaml.doc
        "The total amount of cost/commitment that you used your Savings Plans, regardless of date \
         ranges."]
  savings_plans_utilizations_by_time : savings_plans_utilizations_by_time option;
      [@ocaml.doc
        "The amount of cost/commitment that you used your Savings Plans. You can use it to specify \
         date ranges."]
}
[@@ocaml.doc ""]

type nonrec get_savings_plans_utilization_request = {
  sort_by : sort_definition option;
      [@ocaml.doc
        "The value that you want to sort the data by.\n\n\
        \ The following values are supported for {!type-key}:\n\n\
        \ \n\
         {ul {- {!type-utilization_percentage}} {- [TotalCommitment]} {- [UsedCommitment]} {- \
         [UnusedCommitment]} {- [NetSavings]}}\n\
        \ The supported values for {!type-sort_order} are [ASCENDING] and [DESCENDING]."]
  filter : expression option;
      [@ocaml.doc
        "Filters Savings Plans utilization coverage data for active Savings Plans dimensions. You \
         can filter data with the following dimensions:\n\n\
        \ \n\
         {ul {- [LINKED_ACCOUNT]} {- [SAVINGS_PLAN_ARN]} {- [SAVINGS_PLANS_TYPE]} {- [REGION]} {- \
         [PAYMENT_OPTION]} {- [INSTANCE_TYPE_FAMILY]}}\n\
        \  [GetSavingsPlansUtilization] uses the same {{: \
         https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Expression.html \
         }Expression} object as the other operations, but only [AND] is supported among each \
         dimension."]
  granularity : granularity option;
      [@ocaml.doc
        "The granularity of the Amazon Web Services utillization data for your Savings Plans.\n\n\
        \ The [GetSavingsPlansUtilization] operation supports only [DAILY] and [MONTHLY] \
         granularities."]
  time_period : date_interval;
      [@ocaml.doc
        "The time period that you want the usage and costs for. The [Start] date must be within 13 \
         months. The [End] date must be after the [Start] date, and before the current date. \
         Future dates can't be used as an [End] date."]
}
[@@ocaml.doc ""]

type nonrec get_savings_plans_utilization_details_response = {
  next_token : next_page_token option;
      [@ocaml.doc
        "The token to retrieve the next set of results. Amazon Web Services provides the token \
         when the response from a previous call has more results than the maximum page size."]
  time_period : date_interval; [@ocaml.doc ""]
  total : savings_plans_utilization_aggregates option;
      [@ocaml.doc "The total Savings Plans utilization, regardless of time period."]
  savings_plans_utilization_details : savings_plans_utilization_details;
      [@ocaml.doc
        "Retrieves a single daily or monthly Savings Plans utilization rate and details for your \
         account."]
}
[@@ocaml.doc ""]

type nonrec get_savings_plans_utilization_details_request = {
  sort_by : sort_definition option;
      [@ocaml.doc
        "The value that you want to sort the data by.\n\n\
        \ The following values are supported for {!type-key}:\n\n\
        \ \n\
         {ul {- {!type-utilization_percentage}} {- [TotalCommitment]} {- [UsedCommitment]} {- \
         [UnusedCommitment]} {- [NetSavings]} {- [AmortizedRecurringCommitment]} {- \
         [AmortizedUpfrontCommitment]}}\n\
        \ The supported values for {!type-sort_order} are [ASCENDING] and [DESCENDING]."]
  max_results : max_results option;
      [@ocaml.doc
        "The number of items to be returned in a response. The default is [20], with a minimum \
         value of [1]."]
  next_token : next_page_token option;
      [@ocaml.doc
        "The token to retrieve the next set of results. Amazon Web Services provides the token \
         when the response from a previous call has more results than the maximum page size."]
  data_type : savings_plans_data_types option; [@ocaml.doc "The data type."]
  filter : expression option;
      [@ocaml.doc
        "Filters Savings Plans utilization coverage data for active Savings Plans dimensions. You \
         can filter data with the following dimensions:\n\n\
        \ \n\
         {ul {- [LINKED_ACCOUNT]} {- [SAVINGS_PLAN_ARN]} {- [REGION]} {- [PAYMENT_OPTION]} {- \
         [INSTANCE_TYPE_FAMILY]}}\n\
        \  [GetSavingsPlansUtilizationDetails] uses the same {{: \
         https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Expression.html \
         }Expression} object as the other operations, but only [AND] is supported among each \
         dimension."]
  time_period : date_interval;
      [@ocaml.doc
        "The time period that you want the usage and costs for. The [Start] date must be within 13 \
         months. The [End] date must be after the [Start] date, and before the current date. \
         Future dates can't be used as an [End] date."]
}
[@@ocaml.doc ""]

type nonrec get_savings_plans_purchase_recommendation_response = {
  next_page_token : next_page_token option;
      [@ocaml.doc
        "The token for the next set of retrievable results. Amazon Web Services provides the token \
         when the response from a previous call has more results than the maximum page size."]
  savings_plans_purchase_recommendation : savings_plans_purchase_recommendation option;
      [@ocaml.doc
        "Contains your request parameters, Savings Plan Recommendations Summary, and Details."]
  metadata : savings_plans_purchase_recommendation_metadata option;
      [@ocaml.doc "Information that regards this specific recommendation set."]
}
[@@ocaml.doc ""]

type nonrec get_savings_plans_purchase_recommendation_request = {
  filter : expression option;
      [@ocaml.doc
        "You can filter your recommendations by Account ID with the [LINKED_ACCOUNT] dimension. To \
         filter your recommendations by Account ID, specify {!type-key} as [LINKED_ACCOUNT] and \
         {!type-value} as the comma-separated Acount ID(s) that you want to see Savings Plans \
         purchase recommendations for.\n\n\
        \ For GetSavingsPlansPurchaseRecommendation, the \
         {!type-get_savings_plans_purchase_recommendation_request.filter} doesn't include \
         [CostCategories] or [Tags]. It only includes [Dimensions]. With [Dimensions], {!type-key} \
         must be [LINKED_ACCOUNT] and {!type-value} can be a single Account ID or multiple \
         comma-separated Account IDs that you want to see Savings Plans Purchase Recommendations \
         for. [AND] and [OR] operators are not supported."]
  lookback_period_in_days : lookback_period_in_days;
      [@ocaml.doc "The lookback period that's used to generate the recommendation."]
  page_size : recommendations_page_size option;
      [@ocaml.doc
        "The number of recommendations that you want returned in a single response object."]
  next_page_token : next_page_token option;
      [@ocaml.doc
        "The token to retrieve the next set of results. Amazon Web Services provides the token \
         when the response from a previous call has more results than the maximum page size."]
  account_scope : account_scope option;
      [@ocaml.doc
        "The account scope that you want your recommendations for. Amazon Web Services calculates \
         recommendations including the management account and member accounts if the value is set \
         to [PAYER]. If the value is [LINKED], recommendations are calculated for individual \
         member accounts only."]
  payment_option : payment_option;
      [@ocaml.doc "The payment option that's used to generate these recommendations."]
  term_in_years : term_in_years;
      [@ocaml.doc
        "The savings plan recommendation term that's used to generate these recommendations."]
  savings_plans_type : supported_savings_plans_type;
      [@ocaml.doc "The Savings Plans recommendation type that's requested."]
}
[@@ocaml.doc ""]

type nonrec get_savings_plans_coverage_response = {
  next_token : next_page_token option;
      [@ocaml.doc
        "The token to retrieve the next set of results. Amazon Web Services provides the token \
         when the response from a previous call has more results than the maximum page size."]
  savings_plans_coverages : savings_plans_coverages;
      [@ocaml.doc "The amount of spend that your Savings Plans covered."]
}
[@@ocaml.doc ""]

type nonrec get_savings_plans_coverage_request = {
  sort_by : sort_definition option;
      [@ocaml.doc
        "The value that you want to sort the data by.\n\n\
        \ The following values are supported for {!type-key}:\n\n\
        \ \n\
         {ul {- [SpendCoveredBySavingsPlan]} {- {!type-on_demand_cost}} {- [CoveragePercentage]} \
         {- [TotalCost]} {- [InstanceFamily]} {- [Region]} {- [Service]}}\n\
        \ The supported values for {!type-sort_order} are [ASCENDING] and [DESCENDING]."]
  max_results : max_results option;
      [@ocaml.doc
        "The number of items to be returned in a response. The default is [20], with a minimum \
         value of [1]."]
  next_token : next_page_token option;
      [@ocaml.doc
        "The token to retrieve the next set of results. Amazon Web Services provides the token \
         when the response from a previous call has more results than the maximum page size."]
  metrics : metric_names option;
      [@ocaml.doc
        "The measurement that you want your Savings Plans coverage reported in. The only valid \
         value is [SpendCoveredBySavingsPlans]."]
  filter : expression option;
      [@ocaml.doc
        "Filters Savings Plans coverage data by dimensions. You can filter data for Savings Plans \
         usage with the following dimensions:\n\n\
        \ \n\
         {ul {- [LINKED_ACCOUNT]} {- [REGION]} {- [SERVICE]} {- [INSTANCE_FAMILY]}}\n\
        \  [GetSavingsPlansCoverage] uses the same {{: \
         https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Expression.html \
         }Expression} object as the other operations, but only [AND] is supported among each \
         dimension. If there are multiple values for a dimension, they are OR'd together.\n\n\
        \ Cost category is also supported."]
  granularity : granularity option;
      [@ocaml.doc
        "The granularity of the Amazon Web Services cost data for your Savings Plans. \
         {!type-get_savings_plans_coverage_request.granularity} can't be set if \
         {!type-get_savings_plans_coverage_request.group_by} is set.\n\n\
        \ The [GetSavingsPlansCoverage] operation supports only [DAILY] and [MONTHLY] \
         granularities."]
  group_by : group_definitions option;
      [@ocaml.doc
        "You can group the data using the attributes [INSTANCE_FAMILY], [REGION], or [SERVICE]."]
  time_period : date_interval;
      [@ocaml.doc
        "The time period that you want the usage and costs for. The [Start] date must be within 13 \
         months. The [End] date must be after the [Start] date, and before the current date. \
         Future dates can't be used as an [End] date."]
}
[@@ocaml.doc ""]

type nonrec get_savings_plan_purchase_recommendation_details_response = {
  recommendation_detail_data : recommendation_detail_data option;
      [@ocaml.doc "Contains detailed information about a specific Savings Plan recommendation."]
  recommendation_detail_id : recommendation_detail_id option;
      [@ocaml.doc "The ID that is associated with the Savings Plan recommendation."]
}
[@@ocaml.doc ""]

type nonrec get_savings_plan_purchase_recommendation_details_request = {
  recommendation_detail_id : recommendation_detail_id;
      [@ocaml.doc "The ID that is associated with the Savings Plan recommendation."]
}
[@@ocaml.doc ""]

type nonrec get_rightsizing_recommendation_response = {
  configuration : rightsizing_recommendation_configuration option;
      [@ocaml.doc
        "You can use Configuration to customize recommendations across two attributes. You can \
         choose to view recommendations for instances within the same instance families or across \
         different instance families. You can also choose to view your estimated savings that are \
         associated with recommendations with consideration of existing Savings Plans or RI \
         benefits, or neither."]
  next_page_token : next_page_token option;
      [@ocaml.doc "The token to retrieve the next set of results."]
  rightsizing_recommendations : rightsizing_recommendation_list option;
      [@ocaml.doc "Recommendations to rightsize resources."]
  summary : rightsizing_recommendation_summary option;
      [@ocaml.doc "Summary of this recommendation set."]
  metadata : rightsizing_recommendation_metadata option;
      [@ocaml.doc "Information regarding this specific recommendation set."]
}
[@@ocaml.doc ""]

type nonrec get_rightsizing_recommendation_request = {
  next_page_token : next_page_token option;
      [@ocaml.doc
        "The pagination token that indicates the next set of results that you want to retrieve."]
  page_size : recommendations_page_size option;
      [@ocaml.doc
        "The number of recommendations that you want returned in a single response object."]
  service : generic_string;
      [@ocaml.doc
        "The specific service that you want recommendations for. The only valid value for \
         [GetRightsizingRecommendation] is \"[AmazonEC2]\"."]
  configuration : rightsizing_recommendation_configuration option;
      [@ocaml.doc
        "You can use Configuration to customize recommendations across two attributes. You can \
         choose to view recommendations for instances within the same instance families or across \
         different instance families. You can also choose to view your estimated savings that are \
         associated with recommendations with consideration of existing Savings Plans or RI \
         benefits, or neither."]
  filter : expression option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec get_reservation_utilization_response = {
  next_page_token : next_page_token option;
      [@ocaml.doc
        "The token for the next set of retrievable results. Amazon Web Services provides the token \
         when the response from a previous call has more results than the maximum page size."]
  total : reservation_aggregates option;
      [@ocaml.doc "The total amount of time that you used your Reserved Instances (RIs)."]
  utilizations_by_time : utilizations_by_time;
      [@ocaml.doc "The amount of time that you used your Reserved Instances (RIs)."]
}
[@@ocaml.doc ""]

type nonrec get_reservation_utilization_request = {
  max_results : max_results option;
      [@ocaml.doc
        "The maximum number of objects that you returned for this request. If more objects are \
         available, in the response, Amazon Web Services provides a NextPageToken value that you \
         can use in a subsequent call to get the next batch of objects."]
  next_page_token : next_page_token option;
      [@ocaml.doc
        "The token to retrieve the next set of results. Amazon Web Services provides the token \
         when the response from a previous call has more results than the maximum page size."]
  sort_by : sort_definition option;
      [@ocaml.doc
        "The value that you want to sort the data by.\n\n\
        \ The following values are supported for {!type-key}:\n\n\
        \ \n\
         {ul {- {!type-utilization_percentage}} {- {!type-utilization_percentage_in_units}} {- \
         {!type-purchased_hours}} {- {!type-purchased_units}} {- {!type-total_actual_hours}} {- \
         {!type-total_actual_units}} {- {!type-unused_hours}} {- {!type-unused_units}} {- \
         {!type-on_demand_cost_of_ri_hours_used}} {- {!type-net_ri_savings}} {- \
         {!type-total_potential_ri_savings}} {- {!type-amortized_upfront_fee}} {- \
         {!type-amortized_recurring_fee}} {- {!type-total_amortized_fee}} {- \
         {!type-ri_cost_for_unused_hours}} {- {!type-realized_savings}} {- \
         {!type-unrealized_savings}}}\n\
        \ The supported values for {!type-sort_order} are [ASCENDING] and [DESCENDING]."]
  filter : expression option;
      [@ocaml.doc
        "Filters utilization data by dimensions. You can filter by the following dimensions:\n\n\
        \ \n\
         {ul {- AZ} {- CACHE_ENGINE} {- DEPLOYMENT_OPTION} {- INSTANCE_TYPE} {- LINKED_ACCOUNT} {- \
         OPERATING_SYSTEM} {- PLATFORM} {- REGION} {- SERVICE\n\n\
        \  If not specified, the [SERVICE] filter defaults to Amazon Elastic Compute Cloud - \
         Compute. Supported values for [SERVICE] are Amazon Elastic Compute Cloud - Compute, \
         Amazon Relational Database Service, Amazon ElastiCache, Amazon Redshift, and Amazon \
         Elasticsearch Service. The value for the [SERVICE] filter should not exceed \"1\".} {- \
         SCOPE} {- TENANCY}}\n\
        \  [GetReservationUtilization] uses the same {{: \
         https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Expression.html \
         }Expression} object as the other operations, but only [AND] is supported among each \
         dimension, and nesting is supported up to only one level deep. If there are multiple \
         values for a dimension, they are OR'd together."]
  granularity : granularity option;
      [@ocaml.doc
        "If {!type-get_reservation_utilization_request.group_by} is set, \
         {!type-get_reservation_utilization_request.granularity} can't be set. If \
         {!type-get_reservation_utilization_request.granularity} isn't set, the response object \
         doesn't include {!type-get_reservation_utilization_request.granularity}, either [MONTHLY] \
         or [DAILY]. If both {!type-get_reservation_utilization_request.group_by} and \
         {!type-get_reservation_utilization_request.granularity} aren't set, \
         [GetReservationUtilization] defaults to [DAILY].\n\n\
        \ The [GetReservationUtilization] operation supports only [DAILY] and [MONTHLY] \
         granularities."]
  group_by : group_definitions option;
      [@ocaml.doc "Groups only by [SUBSCRIPTION_ID]. Metadata is included."]
  time_period : date_interval;
      [@ocaml.doc
        "Sets the start and end dates for retrieving Reserved Instance (RI) utilization. The start \
         date is inclusive, but the end date is exclusive. For example, if [start] is [2017-01-01] \
         and [end] is [2017-05-01], then the cost and usage data is retrieved from [2017-01-01] up \
         to and including [2017-04-30] but not including [2017-05-01]."]
}
[@@ocaml.doc ""]

type nonrec get_reservation_purchase_recommendation_response = {
  next_page_token : next_page_token option;
      [@ocaml.doc "The pagination token for the next set of retrievable results."]
  recommendations : reservation_purchase_recommendations option;
      [@ocaml.doc "Recommendations for reservations to purchase."]
  metadata : reservation_purchase_recommendation_metadata option;
      [@ocaml.doc
        "Information about this specific recommendation call, such as the time stamp for when Cost \
         Explorer generated this recommendation."]
}
[@@ocaml.doc ""]

type nonrec get_reservation_purchase_recommendation_request = {
  next_page_token : next_page_token option;
      [@ocaml.doc
        "The pagination token that indicates the next set of results that you want to retrieve."]
  page_size : recommendations_page_size option;
      [@ocaml.doc
        "The number of recommendations that you want returned in a single response object."]
  service_specification : service_specification option;
      [@ocaml.doc
        "The hardware specifications for the service instances that you want recommendations for, \
         such as standard or convertible Amazon EC2 instances."]
  payment_option : payment_option option;
      [@ocaml.doc "The reservation purchase option that you want recommendations for."]
  term_in_years : term_in_years option;
      [@ocaml.doc "The reservation term that you want recommendations for."]
  lookback_period_in_days : lookback_period_in_days option;
      [@ocaml.doc
        "The number of previous days that you want Amazon Web Services to consider when it \
         calculates your recommendations."]
  account_scope : account_scope option;
      [@ocaml.doc
        "The account scope that you want your recommendations for. Amazon Web Services calculates \
         recommendations including the management account and member accounts if the value is set \
         to [PAYER]. If the value is [LINKED], recommendations are calculated for individual \
         member accounts only."]
  filter : expression option; [@ocaml.doc ""]
  service : generic_string; [@ocaml.doc "The specific service that you want recommendations for."]
  account_id : generic_string option;
      [@ocaml.doc "The account ID that's associated with the recommendation."]
}
[@@ocaml.doc ""]

type nonrec coverage_by_time = {
  total : coverage option; [@ocaml.doc "The total reservation coverage, in hours."]
  groups : reservation_coverage_groups option;
      [@ocaml.doc "The groups of instances that the reservation covered."]
  time_period : date_interval option; [@ocaml.doc "The period that this coverage was used over."]
}
[@@ocaml.doc "Reservation coverage for a specified period, in hours."]

type nonrec coverages_by_time = coverage_by_time list [@@ocaml.doc ""]

type nonrec get_reservation_coverage_response = {
  next_page_token : next_page_token option;
      [@ocaml.doc
        "The token for the next set of retrievable results. Amazon Web Services provides the token \
         when the response from a previous call has more results than the maximum page size."]
  total : coverage option;
      [@ocaml.doc "The total amount of instance usage that a reservation covered."]
  coverages_by_time : coverages_by_time;
      [@ocaml.doc "The amount of time that your reservations covered."]
}
[@@ocaml.doc ""]

type nonrec get_reservation_coverage_request = {
  max_results : max_results option;
      [@ocaml.doc
        "The maximum number of objects that you returned for this request. If more objects are \
         available, in the response, Amazon Web Services provides a NextPageToken value that you \
         can use in a subsequent call to get the next batch of objects."]
  sort_by : sort_definition option;
      [@ocaml.doc
        "The value by which you want to sort the data.\n\n\
        \ The following values are supported for {!type-key}:\n\n\
        \ \n\
         {ul {- {!type-on_demand_cost}} {- {!type-coverage_hours_percentage}} {- \
         {!type-on_demand_hours}} {- {!type-reserved_hours}} {- {!type-total_running_hours}} {- \
         {!type-coverage_normalized_units_percentage}} {- {!type-on_demand_normalized_units}} {- \
         {!type-reserved_normalized_units}} {- {!type-total_running_normalized_units}} {- [Time]}}\n\
        \ Supported values for {!type-sort_order} are [ASCENDING] or [DESCENDING]."]
  next_page_token : next_page_token option;
      [@ocaml.doc
        "The token to retrieve the next set of results. Amazon Web Services provides the token \
         when the response from a previous call has more results than the maximum page size."]
  metrics : metric_names option;
      [@ocaml.doc
        "The measurement that you want your reservation coverage reported in.\n\n\
        \ Valid values are [Hour], [Unit], and [Cost]. You can use multiple values in a request."]
  filter : expression option;
      [@ocaml.doc
        "Filters utilization data by dimensions. You can filter by the following dimensions:\n\n\
        \ \n\
         {ul {- AZ} {- CACHE_ENGINE} {- DATABASE_ENGINE} {- DEPLOYMENT_OPTION} {- INSTANCE_TYPE} \
         {- LINKED_ACCOUNT} {- OPERATING_SYSTEM} {- PLATFORM} {- REGION} {- SERVICE} {- TAG} {- \
         TENANCY}}\n\
        \  [GetReservationCoverage] uses the same {{: \
         https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Expression.html \
         }Expression} object as the other operations, but only [AND] is supported among each \
         dimension. You can nest only one level deep. If there are multiple values for a \
         dimension, they are OR'd together.\n\n\
        \ If you don't provide a [SERVICE] filter, Cost Explorer defaults to EC2.\n\n\
        \ Cost category is also supported."]
  granularity : granularity option;
      [@ocaml.doc
        "The granularity of the Amazon Web Services cost data for the reservation. Valid values \
         are [MONTHLY] and [DAILY].\n\n\
        \ If {!type-get_reservation_coverage_request.group_by} is set, \
         {!type-get_reservation_coverage_request.granularity} can't be set. If \
         {!type-get_reservation_coverage_request.granularity} isn't set, the response object \
         doesn't include {!type-get_reservation_coverage_request.granularity}, either [MONTHLY] or \
         [DAILY].\n\n\
        \ The [GetReservationCoverage] operation supports only [DAILY] and [MONTHLY] granularities."]
  group_by : group_definitions option;
      [@ocaml.doc
        "You can group the data by the following attributes:\n\n\
        \ \n\
         {ul {- AZ} {- CACHE_ENGINE} {- DATABASE_ENGINE} {- DEPLOYMENT_OPTION} {- INSTANCE_TYPE} \
         {- INVOICING_ENTITY} {- LINKED_ACCOUNT} {- OPERATING_SYSTEM} {- PLATFORM} {- REGION} {- \
         TENANCY}}"]
  time_period : date_interval;
      [@ocaml.doc
        "The start and end dates of the period that you want to retrieve data about reservation \
         coverage for. You can retrieve data for a maximum of 13 months: the last 12 months and \
         the current month. The start date is inclusive, but the end date is exclusive. For \
         example, if [start] is [2017-01-01] and [end] is [2017-05-01], then the cost and usage \
         data is retrieved from [2017-01-01] up to and including [2017-04-30] but not including \
         [2017-05-01]."]
}
[@@ocaml.doc
  "You can use the following request parameters to query for how much of your instance usage a \
   reservation covered."]

type nonrec dimension_values_with_attributes = {
  attributes : attributes option;
      [@ocaml.doc "The attribute that applies to a specific {!type-dimension}."]
  value : value option; [@ocaml.doc "The value of a dimension with a specific attribute."]
}
[@@ocaml.doc
  "The metadata of a specific type that you can use to filter and group your results. You can use \
   [GetDimensionValues] to find specific values."]

type nonrec dimension_values_with_attributes_list = dimension_values_with_attributes list
[@@ocaml.doc ""]

type nonrec get_dimension_values_response = {
  next_page_token : next_page_token option;
      [@ocaml.doc
        "The token for the next set of retrievable results. Amazon Web Services provides the token \
         when the response from a previous call has more results than the maximum page size."]
  total_size : page_size; [@ocaml.doc "The total number of search results."]
  return_size : page_size;
      [@ocaml.doc "The number of results that Amazon Web Services returned at one time."]
  dimension_values : dimension_values_with_attributes_list;
      [@ocaml.doc
        "The filters that you used to filter your request. Some dimensions are available only for \
         a specific context.\n\n\
        \ If you set the context to [COST_AND_USAGE], you can use the following dimensions for \
         searching:\n\n\
        \ \n\
         {ul {- AZ - The Availability Zone. An example is [us-east-1a].} {- DATABASE_ENGINE - The \
         Amazon Relational Database Service database. Examples are Aurora or MySQL.} {- \
         INSTANCE_TYPE - The type of Amazon EC2 instance. An example is [m4.xlarge].} {- \
         LEGAL_ENTITY_NAME - The name of the organization that sells you Amazon Web Services \
         services, such as Amazon Web Services.} {- LINKED_ACCOUNT - The description in the \
         attribute map that includes the full name of the member account. The value field contains \
         the Amazon Web Services ID of the member account.} {- OPERATING_SYSTEM - The operating \
         system. Examples are Windows or Linux.} {- OPERATION - The action performed. Examples \
         include [RunInstance] and [CreateBucket].} {- PLATFORM - The Amazon EC2 operating system. \
         Examples are Windows or Linux.} {- PURCHASE_TYPE - The reservation type of the purchase \
         to which this usage is related. Examples include On-Demand Instances and Standard \
         Reserved Instances.} {- SERVICE - The Amazon Web Services service such as Amazon \
         DynamoDB.} {- USAGE_TYPE - The type of usage. An example is DataTransfer-In-Bytes. The \
         response for the [GetDimensionValues] operation includes a unit attribute. Examples \
         include GB and Hrs.} {- USAGE_TYPE_GROUP - The grouping of common usage types. An example \
         is Amazon EC2: CloudWatch \226\128\147 Alarms. The response for this operation includes a \
         unit attribute.} {- RECORD_TYPE - The different types of charges such as RI fees, usage \
         costs, tax refunds, and credits.} {- RESOURCE_ID - The unique identifier of the resource. \
         ResourceId is an opt-in feature only available for last 14 days for EC2-Compute Service. \
         You can opt-in by enabling [Hourly] and [Resource Level Data] in Cost Management Console \
         preferences.}}\n\
        \ If you set the context to [RESERVATIONS], you can use the following dimensions for \
         searching:\n\n\
        \ \n\
         {ul {- AZ - The Availability Zone. An example is [us-east-1a].} {- CACHE_ENGINE - The \
         Amazon ElastiCache operating system. Examples are Windows or Linux.} {- DEPLOYMENT_OPTION \
         - The scope of Amazon Relational Database Service deployments. Valid values are \
         [SingleAZ] and [MultiAZ].} {- INSTANCE_TYPE - The type of Amazon EC2 instance. An example \
         is [m4.xlarge].} {- LINKED_ACCOUNT - The description in the attribute map that includes \
         the full name of the member account. The value field contains the Amazon Web Services ID \
         of the member account.} {- PLATFORM - The Amazon EC2 operating system. Examples are \
         Windows or Linux.} {- REGION - The Amazon Web Services Region.} {- SCOPE (Utilization \
         only) - The scope of a Reserved Instance (RI). Values are regional or a single \
         Availability Zone.} {- TAG (Coverage only) - The tags that are associated with a Reserved \
         Instance (RI).} {- TENANCY - The tenancy of a resource. Examples are shared or \
         dedicated.}}\n\
        \ If you set the context to [SAVINGS_PLANS], you can use the following dimensions for \
         searching:\n\n\
        \ \n\
         {ul {- SAVINGS_PLANS_TYPE - Type of Savings Plans (EC2 Instance or Compute)} {- \
         PAYMENT_OPTION - Payment option for the given Savings Plans (for example, All Upfront)} \
         {- REGION - The Amazon Web Services Region.} {- INSTANCE_TYPE_FAMILY - The family of \
         instances (For example, [m5])} {- LINKED_ACCOUNT - The description in the attribute map \
         that includes the full name of the member account. The value field contains the Amazon \
         Web Services ID of the member account.} {- SAVINGS_PLAN_ARN - The unique identifier for \
         your Savings Plan}}"]
}
[@@ocaml.doc ""]

type nonrec context =
  | SAVINGS_PLANS [@ocaml.doc ""]
  | RESERVATIONS [@ocaml.doc ""]
  | COST_AND_USAGE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec get_dimension_values_request = {
  next_page_token : next_page_token option;
      [@ocaml.doc
        "The token to retrieve the next set of results. Amazon Web Services provides the token \
         when the response from a previous call has more results than the maximum page size."]
  max_results : max_results option;
      [@ocaml.doc
        "This field is only used when SortBy is provided in the request. The maximum number of \
         objects that are returned for this request. If MaxResults isn't specified with SortBy, \
         the request returns 1000 results as the default value for this parameter.\n\n\
        \ For [GetDimensionValues], MaxResults has an upper limit of 1000."]
  billing_view_arn : billing_view_arn option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) that uniquely identifies a specific billing view. The ARN \
         is used to specify which particular billing view you want to interact with or retrieve \
         information from when making API calls related to Amazon Web Services Billing and Cost \
         Management features. The BillingViewArn can be retrieved by calling the ListBillingViews \
         API."]
  sort_by : sort_definitions option;
      [@ocaml.doc
        "The value that you want to sort the data by.\n\n\
        \ The key represents cost and usage metrics. The following values are supported:\n\n\
        \ \n\
         {ul {- [BlendedCost]} {- [UnblendedCost]} {- [AmortizedCost]} {- [NetAmortizedCost]} {- \
         [NetUnblendedCost]} {- [UsageQuantity]} {- [NormalizedUsageAmount]}}\n\
        \ The supported values for the {!type-sort_order} key are [ASCENDING] or [DESCENDING].\n\n\
        \ When you specify a {!type-get_dimension_values_request.sort_by} paramater, the context \
         must be [COST_AND_USAGE]. Further, when using \
         {!type-get_dimension_values_request.sort_by}, \
         {!type-get_dimension_values_request.next_page_token} and \
         {!type-get_dimension_values_request.search_string} aren't supported."]
  filter : expression option; [@ocaml.doc ""]
  context : context option;
      [@ocaml.doc
        "The context for the call to [GetDimensionValues]. This can be [RESERVATIONS] or \
         [COST_AND_USAGE]. The default value is [COST_AND_USAGE]. If the context is set to \
         [RESERVATIONS], the resulting dimension values can be used in the \
         [GetReservationUtilization] operation. If the context is set to [COST_AND_USAGE], the \
         resulting dimension values can be used in the [GetCostAndUsage] operation.\n\n\
        \ If you set the context to [COST_AND_USAGE], you can use the following dimensions for \
         searching:\n\n\
        \ \n\
         {ul {- AZ - The Availability Zone. An example is [us-east-1a].} {- BILLING_ENTITY - The \
         Amazon Web Services seller that your account is with. Possible values are the following:\n\n\
        \ - Amazon Web Services(Amazon Web Services): The entity that sells Amazon Web Services \
         services.\n\n\
        \ - AISPL (Amazon Internet Services Pvt. Ltd.): The local Indian entity that's an acting \
         reseller for Amazon Web Services services in India.\n\n\
        \ - Amazon Web Services Marketplace: The entity that supports the sale of solutions that \
         are built on Amazon Web Services by third-party software providers.} {- CACHE_ENGINE - \
         The Amazon ElastiCache operating system. Examples are Windows or Linux.} {- \
         DEPLOYMENT_OPTION - The scope of Amazon Relational Database Service deployments. Valid \
         values are [SingleAZ] and [MultiAZ].} {- DATABASE_ENGINE - The Amazon Relational Database \
         Service database. Examples are Aurora or MySQL.} {- INSTANCE_TYPE - The type of Amazon \
         EC2 instance. An example is [m4.xlarge].} {- INSTANCE_TYPE_FAMILY - A family of instance \
         types optimized to fit different use cases. Examples are [Compute Optimized] (for \
         example, [C4], [C5], [C6g], and [C7g]), [Memory Optimization] (for example, [R4], [R5n], \
         [R5b], and [R6g]).} {- INVOICING_ENTITY - The name of the entity that issues the Amazon \
         Web Services invoice.} {- LEGAL_ENTITY_NAME - The name of the organization that sells you \
         Amazon Web Services services, such as Amazon Web Services.} {- LINKED_ACCOUNT - The \
         description in the attribute map that includes the full name of the member account. The \
         value field contains the Amazon Web Services ID of the member account.} {- \
         OPERATING_SYSTEM - The operating system. Examples are Windows or Linux.} {- OPERATION - \
         The action performed. Examples include [RunInstance] and [CreateBucket].} {- PLATFORM - \
         The Amazon EC2 operating system. Examples are Windows or Linux.} {- PURCHASE_TYPE - The \
         reservation type of the purchase that this usage is related to. Examples include \
         On-Demand Instances and Standard Reserved Instances.} {- RESERVATION_ID - The unique \
         identifier for an Amazon Web Services Reservation Instance.} {- SAVINGS_PLAN_ARN - The \
         unique identifier for your Savings Plans.} {- SAVINGS_PLANS_TYPE - Type of Savings Plans \
         (EC2 Instance or Compute).} {- SERVICE - The Amazon Web Services service such as Amazon \
         DynamoDB.} {- TENANCY - The tenancy of a resource. Examples are shared or dedicated.} {- \
         USAGE_TYPE - The type of usage. An example is DataTransfer-In-Bytes. The response for the \
         [GetDimensionValues] operation includes a unit attribute. Examples include GB and Hrs.} \
         {- USAGE_TYPE_GROUP - The grouping of common usage types. An example is Amazon EC2: \
         CloudWatch \226\128\147 Alarms. The response for this operation includes a unit \
         attribute.} {- REGION - The Amazon Web Services Region.} {- RECORD_TYPE - The different \
         types of charges such as Reserved Instance (RI) fees, usage costs, tax refunds, and \
         credits.} {- RESOURCE_ID - The unique identifier of the resource. ResourceId is an opt-in \
         feature only available for last 14 days for EC2-Compute Service.}}\n\
        \ If you set the context to [RESERVATIONS], you can use the following dimensions for \
         searching:\n\n\
        \ \n\
         {ul {- AZ - The Availability Zone. An example is [us-east-1a].} {- CACHE_ENGINE - The \
         Amazon ElastiCache operating system. Examples are Windows or Linux.} {- DEPLOYMENT_OPTION \
         - The scope of Amazon Relational Database Service deployments. Valid values are \
         [SingleAZ] and [MultiAZ].} {- INSTANCE_TYPE - The type of Amazon EC2 instance. An example \
         is [m4.xlarge].} {- LINKED_ACCOUNT - The description in the attribute map that includes \
         the full name of the member account. The value field contains the Amazon Web Services ID \
         of the member account.} {- PLATFORM - The Amazon EC2 operating system. Examples are \
         Windows or Linux.} {- REGION - The Amazon Web Services Region.} {- SCOPE (Utilization \
         only) - The scope of a Reserved Instance (RI). Values are regional or a single \
         Availability Zone.} {- TAG (Coverage only) - The tags that are associated with a Reserved \
         Instance (RI).} {- TENANCY - The tenancy of a resource. Examples are shared or \
         dedicated.}}\n\
        \ If you set the context to [SAVINGS_PLANS], you can use the following dimensions for \
         searching:\n\n\
        \ \n\
         {ul {- SAVINGS_PLANS_TYPE - Type of Savings Plans (EC2 Instance or Compute)} {- \
         PAYMENT_OPTION - The payment option for the given Savings Plans (for example, All \
         Upfront)} {- REGION - The Amazon Web Services Region.} {- INSTANCE_TYPE_FAMILY - The \
         family of instances (For example, [m5])} {- LINKED_ACCOUNT - The description in the \
         attribute map that includes the full name of the member account. The value field contains \
         the Amazon Web Services ID of the member account.} {- SAVINGS_PLAN_ARN - The unique \
         identifier for your Savings Plans.}}"]
  dimension : dimension;
      [@ocaml.doc
        "The name of the dimension. Each {!type-get_dimension_values_request.dimension} is \
         available for a different {!type-get_dimension_values_request.context}. For more \
         information, see {!type-get_dimension_values_request.context}. [LINK_ACCOUNT_NAME] and \
         [SERVICE_CODE] can only be used in {{: \
         https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/AAPI_CostCategoryRule.html \
         }CostCategoryRule}."]
  time_period : date_interval;
      [@ocaml.doc
        "The start date and end date for retrieving the dimension values. The start date is \
         inclusive, but the end date is exclusive. For example, if [start] is [2017-01-01] and \
         [end] is [2017-05-01], then the cost and usage data is retrieved from [2017-01-01] up to \
         and including [2017-04-30] but not including [2017-05-01]."]
  search_string : search_string option;
      [@ocaml.doc "The value that you want to search the filter values for."]
}
[@@ocaml.doc ""]

type nonrec get_cost_forecast_response = {
  forecast_results_by_time : forecast_results_by_time option;
      [@ocaml.doc
        "The forecasts for your query, in order. For [DAILY] forecasts, this is a list of days. \
         For [MONTHLY] forecasts, this is a list of months."]
  total : metric_value option;
      [@ocaml.doc "How much you are forecasted to spend over the forecast period, in [USD]."]
}
[@@ocaml.doc ""]

type nonrec get_cost_forecast_request = {
  prediction_interval_level : prediction_interval_level option;
      [@ocaml.doc
        "Cost Explorer always returns the mean forecast as a single point. You can request a \
         prediction interval around the mean by specifying a confidence level. The higher the \
         confidence level, the more confident Cost Explorer is about the actual value falling in \
         the prediction interval. Higher confidence levels result in wider prediction intervals."]
  billing_view_arn : billing_view_arn option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) that uniquely identifies a specific billing view. The ARN \
         is used to specify which particular billing view you want to interact with or retrieve \
         information from when making API calls related to Amazon Web Services Billing and Cost \
         Management features. The BillingViewArn can be retrieved by calling the ListBillingViews \
         API."]
  filter : expression option;
      [@ocaml.doc
        "The filters that you want to use to filter your forecast. The [GetCostForecast] API \
         supports filtering by the following dimensions:\n\n\
        \ \n\
         {ul {- [AZ]} {- [INSTANCE_TYPE]} {- [LINKED_ACCOUNT]} {- [OPERATION]} {- [PURCHASE_TYPE]} \
         {- [REGION]} {- [SERVICE]} {- [USAGE_TYPE]} {- [USAGE_TYPE_GROUP]} {- [RECORD_TYPE]} {- \
         [OPERATING_SYSTEM]} {- [TENANCY]} {- [SCOPE]} {- [PLATFORM]} {- [SUBSCRIPTION_ID]} {- \
         [LEGAL_ENTITY_NAME]} {- [DEPLOYMENT_OPTION]} {- [DATABASE_ENGINE]} {- \
         [INSTANCE_TYPE_FAMILY]} {- [BILLING_ENTITY]} {- [RESERVATION_ID]} {- [SAVINGS_PLAN_ARN]}}"]
  granularity : granularity;
      [@ocaml.doc
        "How granular you want the forecast to be. You can get 3 months of [DAILY] forecasts or 18 \
         months of [MONTHLY] forecasts.\n\n\
        \ The [GetCostForecast] operation supports only [DAILY] and [MONTHLY] granularities."]
  metric : metric;
      [@ocaml.doc
        "Which metric Cost Explorer uses to create your forecast. For more information about \
         blended and unblended rates, see {{: \
         http://aws.amazon.com/premiumsupport/knowledge-center/blended-rates-intro/ }Why does the \
         \"blended\" annotation appear on some line items in my bill?}. \n\n\
        \ Valid values for a [GetCostForecast] call are the following:\n\n\
        \ \n\
         {ul {- AMORTIZED_COST} {- BLENDED_COST} {- NET_AMORTIZED_COST} {- NET_UNBLENDED_COST} {- \
         UNBLENDED_COST}}"]
  time_period : date_interval;
      [@ocaml.doc
        "The period of time that you want the forecast to cover. The start date must be equal to \
         or no later than the current date to avoid a validation error."]
}
[@@ocaml.doc ""]

type nonrec comparison_metric_value = {
  unit_ : generic_string option;
      [@ocaml.doc "The unit of measurement applicable to all numeric values in this comparison."]
  difference : generic_string option;
      [@ocaml.doc
        "The calculated difference between \
         {!type-comparison_metric_value.comparison_time_period_amount} and \
         {!type-comparison_metric_value.baseline_time_period_amount}."]
  comparison_time_period_amount : generic_string option;
      [@ocaml.doc "The numeric value for the comparison time period measurement."]
  baseline_time_period_amount : generic_string option;
      [@ocaml.doc "The numeric value for the baseline time period measurement."]
}
[@@ocaml.doc
  "Contains cost or usage metric values for comparing two time periods. Each value includes \
   amounts for the baseline and comparison time periods, their difference, and the unit of \
   measurement."]

type nonrec comparison_metrics = (metric_name * comparison_metric_value) list [@@ocaml.doc ""]

type nonrec cost_driver = {
  metrics : comparison_metrics option;
      [@ocaml.doc
        "A mapping of metric names to their comparison values, measuring the impact of this cost \
         driver."]
  name : generic_string option; [@ocaml.doc "The specific identifier of the cost driver."]
  type_ : generic_string option;
      [@ocaml.doc
        "The category or classification of the cost driver.\n\n\
        \ Values include: BUNDLED_DISCOUNT, CREDIT, OUT_OF_CYCLE_CHARGE, REFUND, \
         RECURRING_RESERVATION_FEE, RESERVATION_USAGE, RI_VOLUME_DISCOUNT, SAVINGS_PLAN_USAGE, \
         SAVINGS_PLAN_RECURRING_FEE, SUPPORT_FEE, TAX, UPFRONT_RESERVATION_FEE, USAGE_CHANGE, \
         COMMITMENT"]
}
[@@ocaml.doc
  "Represents factors that contribute to cost variations between the baseline and comparison time \
   periods, including the type of driver, an identifier of the driver, and associated metrics."]

type nonrec cost_drivers = cost_driver list [@@ocaml.doc ""]

type nonrec cost_comparison_driver = {
  cost_drivers : cost_drivers option;
      [@ocaml.doc
        "An array of cost drivers, each representing a cost difference between the baseline and \
         comparison time periods. Each entry also includes a metric delta (for example, usage \
         change) that contributed to the cost variance, along with the identifier and type of \
         change."]
  metrics : comparison_metrics option;
      [@ocaml.doc "A mapping of metric names to their comparison values."]
  cost_selector : expression option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "Represents a collection of cost drivers and their associated metrics for cost comparison \
   analysis."]

type nonrec cost_comparison_drivers = cost_comparison_driver list [@@ocaml.doc ""]

type nonrec get_cost_comparison_drivers_response = {
  next_page_token : next_page_token option;
      [@ocaml.doc "The token to retrieve the next set of paginated results."]
  cost_comparison_drivers : cost_comparison_drivers option;
      [@ocaml.doc
        "An array of comparison results showing factors that drive significant cost differences \
         between [BaselineTimePeriod] and [ComparisonTimePeriod]."]
}
[@@ocaml.doc ""]

type nonrec cost_comparison_drivers_max_results = int [@@ocaml.doc ""]

type nonrec get_cost_comparison_drivers_request = {
  next_page_token : next_page_token option;
      [@ocaml.doc "The token to retrieve the next set of paginated results."]
  max_results : cost_comparison_drivers_max_results option;
      [@ocaml.doc "The maximum number of results that are returned for the request."]
  group_by : group_definitions option;
      [@ocaml.doc
        "You can group results using the attributes [DIMENSION], [TAG], and [COST_CATEGORY]. Note \
         that [SERVICE] and [USAGE_TYPE] dimensions are automatically included in the cost \
         comparison drivers analysis."]
  filter : expression option; [@ocaml.doc ""]
  metric_for_comparison : metric_name;
      [@ocaml.doc
        "The cost and usage metric to compare. Valid values are [AmortizedCost], [BlendedCost], \
         [NetAmortizedCost], [NetUnblendedCost], [NormalizedUsageAmount], [UnblendedCost], and \
         [UsageQuantity]."]
  comparison_time_period : date_interval;
      [@ocaml.doc
        "The comparison time period for analysis. This time period's cost and usage data will be \
         compared against the baseline time period. The interval must start and end on the first \
         day of a month, with a duration of exactly one month."]
  baseline_time_period : date_interval;
      [@ocaml.doc
        "The reference time period for comparison. This time period serves as the baseline against \
         which other cost and usage data will be compared. The interval must start and end on the \
         first day of a month, with a duration of exactly one month."]
  billing_view_arn : billing_view_arn option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) that uniquely identifies a specific billing view. The ARN \
         is used to specify which particular billing view you want to interact with or retrieve \
         information from when making API calls related to Amazon Web Services Billing and Cost \
         Management features. The BillingViewArn can be retrieved by calling the ListBillingViews \
         API."]
}
[@@ocaml.doc ""]

type nonrec cost_category_names_list = cost_category_name list [@@ocaml.doc ""]

type nonrec get_cost_categories_response = {
  total_size : page_size; [@ocaml.doc "The total number of objects."]
  return_size : page_size; [@ocaml.doc "The number of objects that are returned."]
  cost_category_values : cost_category_values_list option;
      [@ocaml.doc
        "The cost category values.\n\n\
        \ If the {!type-cost_category_name} key isn't specified in the request, the \
         {!type-get_cost_categories_response.cost_category_values} fields aren't returned."]
  cost_category_names : cost_category_names_list option;
      [@ocaml.doc "The names of the cost categories."]
  next_page_token : next_page_token option;
      [@ocaml.doc
        "If the number of objects that are still available for retrieval exceeds the quota, Amazon \
         Web Services returns a NextPageToken value in the response. To retrieve the next batch of \
         objects, provide the marker from the prior call in your next request."]
}
[@@ocaml.doc ""]

type nonrec get_cost_categories_request = {
  next_page_token : next_page_token option;
      [@ocaml.doc
        "If the number of objects that are still available for retrieval exceeds the quota, Amazon \
         Web Services returns a NextPageToken value in the response. To retrieve the next batch of \
         objects, provide the NextPageToken from the previous call in your next request."]
  max_results : max_results option;
      [@ocaml.doc
        "This field is only used when the {!type-get_cost_categories_request.sort_by} value is \
         provided in the request.\n\n\
        \ The maximum number of objects that are returned for this request. If \
         {!type-get_cost_categories_request.max_results} isn't specified with the \
         {!type-get_cost_categories_request.sort_by} value, the request returns 1000 results as \
         the default value for this parameter.\n\n\
        \ For [GetCostCategories], MaxResults has an upper quota of 1000."]
  billing_view_arn : billing_view_arn option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) that uniquely identifies a specific billing view. The ARN \
         is used to specify which particular billing view you want to interact with or retrieve \
         information from when making API calls related to Amazon Web Services Billing and Cost \
         Management features. The BillingViewArn can be retrieved by calling the ListBillingViews \
         API."]
  sort_by : sort_definitions option;
      [@ocaml.doc
        "The value that you sort the data by.\n\n\
        \ The key represents the cost and usage metrics. The following values are supported:\n\n\
        \ \n\
         {ul {- [BlendedCost]} {- [UnblendedCost]} {- [AmortizedCost]} {- [NetAmortizedCost]} {- \
         [NetUnblendedCost]} {- [UsageQuantity]} {- [NormalizedUsageAmount]}}\n\
        \ The supported key values for the {!type-sort_order} value are [ASCENDING] and \
         [DESCENDING].\n\n\
        \ When you use the {!type-get_cost_categories_request.sort_by} value, the \
         {!type-get_cost_categories_request.next_page_token} and \
         {!type-get_cost_categories_request.search_string} key values aren't supported."]
  filter : expression option; [@ocaml.doc ""]
  cost_category_name : cost_category_name option; [@ocaml.doc ""]
  time_period : date_interval; [@ocaml.doc ""]
  search_string : search_string option;
      [@ocaml.doc
        "The value that you want to search the filter values for.\n\n\
        \ If you don't specify a {!type-get_cost_categories_request.cost_category_name}, \
         {!type-get_cost_categories_request.search_string} is used to filter cost category names \
         that match the {!type-get_cost_categories_request.search_string} pattern. If you specify \
         a {!type-get_cost_categories_request.cost_category_name}, \
         {!type-get_cost_categories_request.search_string} is used to filter cost category values \
         that match the {!type-get_cost_categories_request.search_string} pattern."]
}
[@@ocaml.doc ""]

type nonrec get_cost_and_usage_with_resources_response = {
  dimension_value_attributes : dimension_values_with_attributes_list option;
      [@ocaml.doc
        "The attributes that apply to a specific dimension value. For example, if the value is a \
         linked account, the attribute is that account name."]
  results_by_time : results_by_time option;
      [@ocaml.doc "The time period that's covered by the results in the response."]
  group_definitions : group_definitions option;
      [@ocaml.doc
        "The groups that are specified by the [Filter] or [GroupBy] parameters in the request."]
  next_page_token : next_page_token option;
      [@ocaml.doc
        "The token for the next set of retrievable results. Amazon Web Services provides the token \
         when the response from a previous call has more results than the maximum page size."]
}
[@@ocaml.doc ""]

type nonrec get_cost_and_usage_with_resources_request = {
  next_page_token : next_page_token option;
      [@ocaml.doc
        "The token to retrieve the next set of results. Amazon Web Services provides the token \
         when the response from a previous call has more results than the maximum page size."]
  billing_view_arn : billing_view_arn option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) that uniquely identifies a specific billing view. The ARN \
         is used to specify which particular billing view you want to interact with or retrieve \
         information from when making API calls related to Amazon Web Services Billing and Cost \
         Management features. The BillingViewArn can be retrieved by calling the ListBillingViews \
         API."]
  group_by : group_definitions option;
      [@ocaml.doc
        "You can group Amazon Web Services costs using up to two different groups: [DIMENSION], \
         [TAG], [COST_CATEGORY]."]
  metrics : metric_names option;
      [@ocaml.doc
        "Which metrics are returned in the query. For more information about blended and unblended \
         rates, see {{: http://aws.amazon.com/premiumsupport/knowledge-center/blended-rates-intro/ \
         }Why does the \"blended\" annotation appear on some line items in my bill?}. \n\n\
        \ Valid values are [AmortizedCost], [BlendedCost], [NetAmortizedCost], [NetUnblendedCost], \
         [NormalizedUsageAmount], [UnblendedCost], and [UsageQuantity]. \n\n\
        \  If you return the [UsageQuantity] metric, the service aggregates all usage numbers \
         without taking the units into account. For example, if you aggregate [usageQuantity] \
         across all of Amazon EC2, the results aren't meaningful because Amazon EC2 compute hours \
         and data transfer are measured in different units (for example, hour or GB). To get more \
         meaningful [UsageQuantity] metrics, filter by [UsageType] or [UsageTypeGroups]. \n\n\
        \   {!type-get_cost_and_usage_with_resources_request.metrics} is required for \
         [GetCostAndUsageWithResources] requests."]
  filter : expression;
      [@ocaml.doc
        "Filters Amazon Web Services costs by different dimensions. For example, you can specify \
         [SERVICE] and [LINKED_ACCOUNT] and get the costs that are associated with that account's \
         usage of that service. You can nest {!type-expression} objects to define any combination \
         of dimension filters. For more information, see {{: \
         https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Expression.html \
         }Expression}. \n\n\
        \ The [GetCostAndUsageWithResources] operation requires that you either group by or filter \
         by a [ResourceId]. It requires the {{: \
         https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Expression.html \
         }Expression} [\"SERVICE = Amazon Elastic Compute Cloud - Compute\"] in the filter.\n\n\
        \ Valid values for {!type-match_options} for [Dimensions] are [EQUALS] and \
         [CASE_SENSITIVE].\n\n\
        \ Valid values for {!type-match_options} for [CostCategories] and [Tags] are [EQUALS], \
         [ABSENT], and [CASE_SENSITIVE]. Default values are [EQUALS] and [CASE_SENSITIVE]."]
  granularity : granularity;
      [@ocaml.doc
        "Sets the Amazon Web Services cost granularity to [MONTHLY], [DAILY], or [HOURLY]. If \
         {!type-get_cost_and_usage_with_resources_request.granularity} isn't set, the response \
         object doesn't include the {!type-get_cost_and_usage_with_resources_request.granularity}, \
         [MONTHLY], [DAILY], or [HOURLY]."]
  time_period : date_interval;
      [@ocaml.doc
        "Sets the start and end dates for retrieving Amazon Web Services costs. The range must be \
         within the last 14 days (the start date cannot be earlier than 14 days ago). The start \
         date is inclusive, but the end date is exclusive. For example, if [start] is [2017-01-01] \
         and [end] is [2017-05-01], then the cost and usage data is retrieved from [2017-01-01] up \
         to and including [2017-04-30] but not including [2017-05-01]."]
}
[@@ocaml.doc ""]

type nonrec get_cost_and_usage_response = {
  dimension_value_attributes : dimension_values_with_attributes_list option;
      [@ocaml.doc
        "The attributes that apply to a specific dimension value. For example, if the value is a \
         linked account, the attribute is that account name."]
  results_by_time : results_by_time option;
      [@ocaml.doc "The time period that's covered by the results in the response."]
  group_definitions : group_definitions option;
      [@ocaml.doc
        "The groups that are specified by the [Filter] or [GroupBy] parameters in the request."]
  next_page_token : next_page_token option;
      [@ocaml.doc
        "The token for the next set of retrievable results. Amazon Web Services provides the token \
         when the response from a previous call has more results than the maximum page size."]
}
[@@ocaml.doc ""]

type nonrec get_cost_and_usage_request = {
  next_page_token : next_page_token option;
      [@ocaml.doc
        "The token to retrieve the next set of results. Amazon Web Services provides the token \
         when the response from a previous call has more results than the maximum page size."]
  billing_view_arn : billing_view_arn option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) that uniquely identifies a specific billing view. The ARN \
         is used to specify which particular billing view you want to interact with or retrieve \
         information from when making API calls related to Amazon Web Services Billing and Cost \
         Management features. The BillingViewArn can be retrieved by calling the ListBillingViews \
         API."]
  group_by : group_definitions option;
      [@ocaml.doc
        "You can group Amazon Web Services costs using up to two different groups, either \
         dimensions, tag keys, cost categories, or any two group by types.\n\n\
        \ Valid values for the [DIMENSION] type are [AZ], [INSTANCE_TYPE], [LEGAL_ENTITY_NAME], \
         [INVOICING_ENTITY], [LINKED_ACCOUNT], [OPERATION], [PLATFORM], [PURCHASE_TYPE], \
         [SERVICE], [TENANCY], [RECORD_TYPE], and [USAGE_TYPE].\n\n\
        \ When you group by the [TAG] type and include a valid tag key, you get all tag values, \
         including empty strings."]
  metrics : metric_names;
      [@ocaml.doc
        "Which metrics are returned in the query. For more information about blended and unblended \
         rates, see {{: http://aws.amazon.com/premiumsupport/knowledge-center/blended-rates-intro/ \
         }Why does the \"blended\" annotation appear on some line items in my bill?}. \n\n\
        \ Valid values are [AmortizedCost], [BlendedCost], [NetAmortizedCost], [NetUnblendedCost], \
         [NormalizedUsageAmount], [UnblendedCost], and [UsageQuantity]. \n\n\
        \  If you return the [UsageQuantity] metric, the service aggregates all usage numbers \
         without taking into account the units. For example, if you aggregate [usageQuantity] \
         across all of Amazon EC2, the results aren't meaningful because Amazon EC2 compute hours \
         and data transfer are measured in different units (for example, hours and GB). To get \
         more meaningful [UsageQuantity] metrics, filter by [UsageType] or [UsageTypeGroups]. \n\n\
        \   {!type-get_cost_and_usage_request.metrics} is required for [GetCostAndUsage] requests."]
  filter : expression option;
      [@ocaml.doc
        "Filters Amazon Web Services costs by different dimensions. For example, you can specify \
         [SERVICE] and [LINKED_ACCOUNT] and get the costs that are associated with that account's \
         usage of that service. You can nest {!type-expression} objects to define any combination \
         of dimension filters. For more information, see {{: \
         https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Expression.html \
         }Expression}. \n\n\
        \ Valid values for {!type-match_options} for [Dimensions] are [EQUALS] and \
         [CASE_SENSITIVE].\n\n\
        \ Valid values for {!type-match_options} for [CostCategories] and [Tags] are [EQUALS], \
         [ABSENT], and [CASE_SENSITIVE]. Default values are [EQUALS] and [CASE_SENSITIVE]."]
  granularity : granularity;
      [@ocaml.doc
        "Sets the Amazon Web Services cost granularity to [MONTHLY] or [DAILY], or [HOURLY]. If \
         {!type-get_cost_and_usage_request.granularity} isn't set, the response object doesn't \
         include the {!type-get_cost_and_usage_request.granularity}, either [MONTHLY] or [DAILY], \
         or [HOURLY]."]
  time_period : date_interval;
      [@ocaml.doc
        "Sets the start date and end date for retrieving Amazon Web Services costs. The start date \
         is inclusive, but the end date is exclusive. For example, if [start] is [2017-01-01] and \
         [end] is [2017-05-01], then the cost and usage data is retrieved from [2017-01-01] up to \
         and including [2017-04-30] but not including [2017-05-01]."]
}
[@@ocaml.doc ""]

type nonrec cost_and_usage_comparison = {
  metrics : comparison_metrics option;
      [@ocaml.doc "A mapping of metric names to their comparison values."]
  cost_and_usage_selector : expression option; [@ocaml.doc ""]
}
[@@ocaml.doc "Represents a comparison of cost and usage metrics between two time periods."]

type nonrec cost_and_usage_comparisons = cost_and_usage_comparison list [@@ocaml.doc ""]

type nonrec get_cost_and_usage_comparisons_response = {
  next_page_token : next_page_token option;
      [@ocaml.doc "The token to retrieve the next set of paginated results."]
  total_cost_and_usage : comparison_metrics option;
      [@ocaml.doc
        "A summary of the total cost and usage, comparing amounts between [BaselineTimePeriod] and \
         [ComparisonTimePeriod] and their differences. This total represents the aggregate total \
         across all paginated results, if the response spans multiple pages."]
  cost_and_usage_comparisons : cost_and_usage_comparisons option;
      [@ocaml.doc
        "An array of comparison results showing cost and usage metrics between \
         [BaselineTimePeriod] and [ComparisonTimePeriod]."]
}
[@@ocaml.doc ""]

type nonrec cost_and_usage_comparisons_max_results = int [@@ocaml.doc ""]

type nonrec get_cost_and_usage_comparisons_request = {
  next_page_token : next_page_token option;
      [@ocaml.doc "The token to retrieve the next set of paginated results."]
  max_results : cost_and_usage_comparisons_max_results option;
      [@ocaml.doc "The maximum number of results that are returned for the request."]
  group_by : group_definitions option;
      [@ocaml.doc
        "You can group results using the attributes [DIMENSION], [TAG], and [COST_CATEGORY]."]
  filter : expression option; [@ocaml.doc ""]
  metric_for_comparison : metric_name;
      [@ocaml.doc
        "The cost and usage metric to compare. Valid values are [AmortizedCost], [BlendedCost], \
         [NetAmortizedCost], [NetUnblendedCost], [NormalizedUsageAmount], [UnblendedCost], and \
         [UsageQuantity]."]
  comparison_time_period : date_interval;
      [@ocaml.doc
        "The comparison time period for analysis. This time period's cost and usage data will be \
         compared against the baseline time period. The interval must start and end on the first \
         day of a month, with a duration of exactly one month."]
  baseline_time_period : date_interval;
      [@ocaml.doc
        "The reference time period for comparison. This time period serves as the baseline against \
         which other cost and usage data will be compared. The interval must start and end on the \
         first day of a month, with a duration of exactly one month."]
  billing_view_arn : billing_view_arn option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) that uniquely identifies a specific billing view. The ARN \
         is used to specify which particular billing view you want to interact with or retrieve \
         information from when making API calls related to Amazon Web Services Billing and Cost \
         Management features. The BillingViewArn can be retrieved by calling the ListBillingViews \
         API."]
}
[@@ocaml.doc ""]

type nonrec analysis_details = {
  savings_plans_purchase_analysis_details : savings_plans_purchase_analysis_details option;
      [@ocaml.doc "Details about the Savings Plans purchase analysis."]
}
[@@ocaml.doc "Details about the analysis."]

type nonrec get_commitment_purchase_analysis_response = {
  commitment_purchase_analysis_configuration : commitment_purchase_analysis_configuration;
      [@ocaml.doc "The configuration for the commitment purchase analysis."]
  analysis_details : analysis_details option; [@ocaml.doc "Details about the analysis."]
  error_code : error_code option; [@ocaml.doc "The error code used for the analysis."]
  analysis_status : analysis_status; [@ocaml.doc "The status of the analysis."]
  analysis_id : analysis_id;
      [@ocaml.doc "The analysis ID that's associated with the commitment purchase analysis."]
  analysis_started_time : zoned_date_time; [@ocaml.doc "The start time of the analysis."]
  analysis_completion_time : zoned_date_time option;
      [@ocaml.doc "The completion time of the analysis."]
  estimated_completion_time : zoned_date_time;
      [@ocaml.doc "The estimated time for when the analysis will complete."]
}
[@@ocaml.doc ""]

type nonrec get_commitment_purchase_analysis_request = {
  analysis_id : analysis_id;
      [@ocaml.doc "The analysis ID that's associated with the commitment purchase analysis."]
}
[@@ocaml.doc ""]

type nonrec analysis_not_found_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc "The requested analysis can't be found."]

type nonrec approximate_usage_records_per_service = (generic_string * non_negative_long) list
[@@ocaml.doc ""]

type nonrec get_approximate_usage_records_response = {
  lookback_period : date_interval option;
      [@ocaml.doc "The lookback period that's used for the estimation."]
  total_records : non_negative_long option;
      [@ocaml.doc "The total number of usage records for all services in the services list."]
  services : approximate_usage_records_per_service option;
      [@ocaml.doc "The service metadata for the service or services in the response."]
}
[@@ocaml.doc ""]

type nonrec approximation_dimension = RESOURCE [@ocaml.doc ""] | SERVICE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec get_approximate_usage_records_request = {
  approximation_dimension : approximation_dimension;
      [@ocaml.doc
        "The service to evaluate for the usage records. You can choose resource-level data at \
         daily granularity, or hourly granularity with or without resource-level data."]
  services : usage_services option;
      [@ocaml.doc
        "The service metadata for the service or services you want to query. If not specified, all \
         elements are returned."]
  granularity : granularity;
      [@ocaml.doc
        "How granular you want the data to be. You can enable data at hourly or daily granularity."]
}
[@@ocaml.doc ""]

type nonrec anomaly_subscription = {
  threshold_expression : expression option;
      [@ocaml.doc
        "An {{: \
         https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Expression.html \
         }Expression} object used to specify the anomalies that you want to generate alerts for. \
         This supports dimensions and nested expressions. The supported dimensions are \
         [ANOMALY_TOTAL_IMPACT_ABSOLUTE] and [ANOMALY_TOTAL_IMPACT_PERCENTAGE], corresponding to \
         an anomaly\226\128\153s TotalImpact and TotalImpactPercentage, respectively (see {{: \
         https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Impact.html \
         }Impact} for more details). The supported nested expression types are [AND] and [OR]. The \
         match option [GREATER_THAN_OR_EQUAL] is required. Values must be numbers between 0 and \
         10,000,000,000 in string format.\n\n\
        \ One of Threshold or ThresholdExpression is required for this resource. You cannot \
         specify both.\n\n\
        \ The following are examples of valid ThresholdExpressions:\n\n\
        \ \n\
         {ul {- Absolute threshold: [{ \"Dimensions\": { \"Key\": \
         \"ANOMALY_TOTAL_IMPACT_ABSOLUTE\", \"MatchOptions\": \\[ \"GREATER_THAN_OR_EQUAL\" \\], \
         \"Values\": \\[ \"100\" \\] } }]} {- Percentage threshold: [{ \"Dimensions\": { \"Key\": \
         \"ANOMALY_TOTAL_IMPACT_PERCENTAGE\", \"MatchOptions\": \\[ \"GREATER_THAN_OR_EQUAL\" \\], \
         \"Values\": \\[ \"100\" \\] } }]} {- [AND] two thresholds together: [{ \"And\": \\[ { \
         \"Dimensions\": { \"Key\": \"ANOMALY_TOTAL_IMPACT_ABSOLUTE\", \"MatchOptions\": \\[ \
         \"GREATER_THAN_OR_EQUAL\" \\], \"Values\": \\[ \"100\" \\] } }, { \"Dimensions\": { \
         \"Key\": \"ANOMALY_TOTAL_IMPACT_PERCENTAGE\", \"MatchOptions\": \\[ \
         \"GREATER_THAN_OR_EQUAL\" \\], \"Values\": \\[ \"100\" \\] } } \\] }]} {- [OR] two \
         thresholds together: [{ \"Or\": \\[ { \"Dimensions\": { \"Key\": \
         \"ANOMALY_TOTAL_IMPACT_ABSOLUTE\", \"MatchOptions\": \\[ \"GREATER_THAN_OR_EQUAL\" \\], \
         \"Values\": \\[ \"100\" \\] } }, { \"Dimensions\": { \"Key\": \
         \"ANOMALY_TOTAL_IMPACT_PERCENTAGE\", \"MatchOptions\": \\[ \"GREATER_THAN_OR_EQUAL\" \\], \
         \"Values\": \\[ \"100\" \\] } } \\] }]}}"]
  subscription_name : generic_string; [@ocaml.doc "The name for the subscription."]
  frequency : anomaly_subscription_frequency;
      [@ocaml.doc
        "The frequency that anomaly notifications are sent. Notifications are sent either over \
         email (for DAILY and WEEKLY frequencies) or SNS (for IMMEDIATE frequency). For more \
         information, see {{: \
         https://docs.aws.amazon.com/cost-management/latest/userguide/ad-SNS.html }Creating an \
         Amazon SNS topic for anomaly notifications}."]
  threshold : nullable_non_negative_double option;
      [@ocaml.doc
        "(deprecated)\n\n\
        \ An absolute dollar value that must be exceeded by the anomaly's total impact (see {{: \
         https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Impact.html \
         }Impact} for more details) for an anomaly notification to be generated.\n\n\
        \ This field has been deprecated. To specify a threshold, use ThresholdExpression. \
         Continued use of Threshold will be treated as shorthand syntax for a \
         ThresholdExpression.\n\n\
        \ One of Threshold or ThresholdExpression is required for this resource. You cannot \
         specify both."]
  subscribers : subscribers; [@ocaml.doc "A list of subscribers to notify."]
  monitor_arn_list : monitor_arn_list; [@ocaml.doc "A list of cost anomaly monitors."]
  account_id : generic_string option; [@ocaml.doc "Your unique account identifier."]
  subscription_arn : generic_string option;
      [@ocaml.doc "The {!type-anomaly_subscription} Amazon Resource Name (ARN)."]
}
[@@ocaml.doc
  "An {!type-anomaly_subscription} resource (also referred to as an alert subscription) sends \
   notifications about specific anomalies that meet an alerting criteria defined by you.\n\n\
  \ You can specify the frequency of the alerts and the subscribers to notify.\n\n\
  \ Anomaly subscriptions can be associated with one or more {{: \
   https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_AnomalyMonitor.html } \
   [AnomalyMonitor] } resources, and they only send notifications about anomalies detected by \
   those associated monitors. You can also configure a threshold to further control which \
   anomalies are included in the notifications.\n\n\
  \ Anomalies that don\226\128\153t exceed the chosen threshold and therefore don\226\128\153t \
   trigger notifications from an anomaly subscription will still be available on the console and \
   from the {{: \
   https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_GetAnomalies.html } \
   [GetAnomalies] } API."]

type nonrec anomaly_subscriptions = anomaly_subscription list [@@ocaml.doc ""]

type nonrec get_anomaly_subscriptions_response = {
  next_page_token : next_page_token option;
      [@ocaml.doc
        "The token to retrieve the next set of results. Amazon Web Services provides the token \
         when the response from a previous call has more results than the maximum page size."]
  anomaly_subscriptions : anomaly_subscriptions;
      [@ocaml.doc
        "A list of cost anomaly subscriptions that includes the detailed metadata for each one."]
}
[@@ocaml.doc ""]

type nonrec get_anomaly_subscriptions_request = {
  max_results : page_size option;
      [@ocaml.doc "The number of entries a paginated response contains."]
  next_page_token : next_page_token option;
      [@ocaml.doc
        "The token to retrieve the next set of results. Amazon Web Services provides the token \
         when the response from a previous call has more results than the maximum page size."]
  monitor_arn : generic_string option; [@ocaml.doc "Cost anomaly monitor ARNs."]
  subscription_arn_list : values option; [@ocaml.doc "A list of cost anomaly subscription ARNs."]
}
[@@ocaml.doc ""]

type nonrec anomaly_monitor = {
  dimensional_value_count : non_negative_integer option;
      [@ocaml.doc "The value for evaluated dimensions."]
  monitor_specification : expression option;
      [@ocaml.doc
        "An {{: \
         https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Expression.html \
         }Expression} object used to control what costs the monitor analyzes for anomalies.\n\n\
        \ For Amazon Web Services managed monitors:\n\n\
        \ \n\
         {ul {- If MonitorDimension is [SERVICE] or [LINKED_ACCOUNT], do not specify this field} \
         {- If MonitorDimension is [TAG], set this field to [{ \"Tags\": { \"Key\": \"your tag \
         key\" } }]} {- If MonitorDimension is [COST_CATEGORY], set this field to [{ \
         \"CostCategories\": { \"Key\": \"your cost category key\" } }]}}\n\
        \ For customer managed monitors:\n\n\
        \ \n\
         {ul {- To track linked accounts, set this field to [{ \"Dimensions\": { \"Key\": \
         \"LINKED_ACCOUNT\", \"Values\": \\[ \"your list of up to 10 account IDs\" \\] } } ]} {- \
         To track cost allocation tags, set this field to [{ \"Tags\": { \"Key\": \"your tag \
         key\", \"Values\": \\[ \"your list of up to 10 tag values\" \\] } } ]} {- To track cost \
         categories, set this field to[{ \"CostCategories\": { \"Key\": \"your cost category \
         key\", \"Values\": \\[ \"your cost category value\" \\] } } ]}}"]
  monitor_dimension : monitor_dimension option;
      [@ocaml.doc
        "For customer managed monitors, do not specify this field.\n\n\
        \ For Amazon Web Services managed monitors, this field controls which cost dimension is \
         automatically analyzed by the monitor. For [TAG] and [COST_CATEGORY ] dimensions, you \
         must also specify MonitorSpecification to configure the specific tag or cost category key \
         to analyze."]
  monitor_type : monitor_type;
      [@ocaml.doc
        "The type of the monitor. \n\n\
        \ Set this to [DIMENSIONAL] for an Amazon Web Services managed monitor. Amazon Web \
         Services managed monitors automatically track up to the top 5,000 values by cost within a \
         dimension of your choosing. Each dimension value is evaluated independently. If you start \
         incurring cost in a new value of your chosen dimension, it will automatically be analyzed \
         by an Amazon Web Services managed monitor.\n\n\
        \ Set this to [CUSTOM] for a customer managed monitor. Customer managed monitors let you \
         select specific dimension values that get monitored in aggregate. \n\n\
        \ For more information about monitor types, see {{: \
         https://docs.aws.amazon.com/cost-management/latest/userguide/getting-started-ad.html#monitor-type-def \
         }Monitor types} in the {i Billing and Cost Management User Guide}."]
  last_evaluated_date : year_month_day option;
      [@ocaml.doc "The date when the monitor last evaluated for anomalies."]
  last_updated_date : year_month_day option;
      [@ocaml.doc "The date when the monitor was last updated."]
  creation_date : year_month_day option; [@ocaml.doc "The date when the monitor was created."]
  monitor_name : generic_string; [@ocaml.doc "The name of the monitor."]
  monitor_arn : generic_string option; [@ocaml.doc "The Amazon Resource Name (ARN) value."]
}
[@@ocaml.doc
  "This object continuously inspects your account's cost data for anomalies. It's based on \
   {!type-anomaly_monitor.monitor_type} and {!type-anomaly_monitor.monitor_specification}. The \
   content consists of detailed metadata and the current status of the monitor object."]

type nonrec anomaly_monitors = anomaly_monitor list [@@ocaml.doc ""]

type nonrec get_anomaly_monitors_response = {
  next_page_token : next_page_token option;
      [@ocaml.doc
        "The token to retrieve the next set of results. Amazon Web Services provides the token \
         when the response from a previous call has more results than the maximum page size."]
  anomaly_monitors : anomaly_monitors;
      [@ocaml.doc
        "A list of cost anomaly monitors that includes the detailed metadata for each monitor."]
}
[@@ocaml.doc ""]

type nonrec get_anomaly_monitors_request = {
  max_results : page_size option;
      [@ocaml.doc "The number of entries that a paginated response contains."]
  next_page_token : next_page_token option;
      [@ocaml.doc
        "The token to retrieve the next set of results. Amazon Web Services provides the token \
         when the response from a previous call has more results than the maximum page size."]
  monitor_arn_list : values option; [@ocaml.doc "A list of cost anomaly monitor ARNs."]
}
[@@ocaml.doc ""]

type nonrec anomaly_score = {
  current_score : generic_double; [@ocaml.doc "The last observed score."]
  max_score : generic_double;
      [@ocaml.doc "The maximum score that's observed during the {!type-anomaly_date_interval}."]
}
[@@ocaml.doc "Quantifies the anomaly. The higher score means that it's more anomalous."]

type nonrec anomaly = {
  feedback : anomaly_feedback_type option; [@ocaml.doc "The feedback value."]
  monitor_arn : generic_string;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) for the cost monitor that generated this anomaly."]
  impact : impact; [@ocaml.doc "The dollar impact for the anomaly."]
  anomaly_score : anomaly_score; [@ocaml.doc "The latest and maximum score for the anomaly."]
  root_causes : root_causes option;
      [@ocaml.doc "The list of identified root causes for the anomaly."]
  dimension_value : generic_string option;
      [@ocaml.doc
        "The dimension for the anomaly (for example, an Amazon Web Services service in a service \
         monitor)."]
  anomaly_end_date : year_month_day option; [@ocaml.doc "The last day the anomaly is detected."]
  anomaly_start_date : year_month_day option; [@ocaml.doc "The first day the anomaly is detected."]
  anomaly_id : generic_string; [@ocaml.doc "The unique identifier for the anomaly."]
}
[@@ocaml.doc
  "An unusual cost pattern. This consists of the detailed metadata and the current status of the \
   anomaly object."]

type nonrec anomalies = anomaly list [@@ocaml.doc ""]

type nonrec get_anomalies_response = {
  next_page_token : next_page_token option;
      [@ocaml.doc
        "The token to retrieve the next set of results. Amazon Web Services provides the token \
         when the response from a previous call has more results than the maximum page size."]
  anomalies : anomalies; [@ocaml.doc "A list of cost anomalies."]
}
[@@ocaml.doc ""]

type nonrec anomaly_date_interval = {
  end_date : year_month_day option; [@ocaml.doc "The last date an anomaly was observed."]
  start_date : year_month_day; [@ocaml.doc "The first date an anomaly was observed."]
}
[@@ocaml.doc "The time period for an anomaly."]

type nonrec get_anomalies_request = {
  max_results : page_size option;
      [@ocaml.doc "The number of entries a paginated response contains."]
  next_page_token : next_page_token option;
      [@ocaml.doc
        "The token to retrieve the next set of results. Amazon Web Services provides the token \
         when the response from a previous call has more results than the maximum page size."]
  total_impact : total_impact_filter option;
      [@ocaml.doc
        "Filters anomaly results by the total impact field on the anomaly object. For example, you \
         can filter anomalies [GREATER_THAN 200.00] to retrieve anomalies, with an estimated \
         dollar impact greater than 200."]
  feedback : anomaly_feedback_type option;
      [@ocaml.doc "Filters anomaly results by the feedback field on the anomaly object."]
  date_interval : anomaly_date_interval;
      [@ocaml.doc
        "Assigns the start and end dates for retrieving cost anomalies. The returned anomaly \
         object will have an [AnomalyEndDate] in the specified time range."]
  monitor_arn : generic_string option;
      [@ocaml.doc
        "Retrieves all of the cost anomalies detected for a specific cost anomaly monitor Amazon \
         Resource Name (ARN)."]
}
[@@ocaml.doc ""]

type nonrec cost_category = {
  default_value : cost_category_value option; [@ocaml.doc ""]
  processing_status : cost_category_processing_status_list option;
      [@ocaml.doc
        "The list of processing statuses for Cost Management products for a specific cost category."]
  split_charge_rules : cost_category_split_charge_rules_list option;
      [@ocaml.doc
        "The split charge rules that are used to allocate your charges between your cost category \
         values."]
  rules : cost_category_rules_list;
      [@ocaml.doc
        "The rules are processed in order. If there are multiple rules that match the line item, \
         then the first rule to match is used to determine that cost category value."]
  rule_version : cost_category_rule_version; [@ocaml.doc ""]
  name : cost_category_name; [@ocaml.doc ""]
  effective_end : zoned_date_time option;
      [@ocaml.doc "The effective end date of your cost category."]
  effective_start : zoned_date_time; [@ocaml.doc "The effective start date of your cost category."]
  cost_category_arn : arn; [@ocaml.doc "The unique identifier for your cost category."]
}
[@@ocaml.doc
  "The structure of Cost Categories. This includes detailed metadata and the set of rules for the \
   {!type-cost_category} object."]

type nonrec describe_cost_category_definition_response = {
  cost_category : cost_category option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec describe_cost_category_definition_request = {
  effective_on : zoned_date_time option;
      [@ocaml.doc "The date when the cost category was effective."]
  cost_category_arn : arn; [@ocaml.doc "The unique identifier for your cost category."]
}
[@@ocaml.doc ""]

type nonrec delete_cost_category_definition_response = {
  effective_end : zoned_date_time option;
      [@ocaml.doc
        "The effective end date of the cost category as a result of deleting it. No costs after \
         this date is categorized by the deleted cost category."]
  cost_category_arn : arn option; [@ocaml.doc "The unique identifier for your cost category."]
}
[@@ocaml.doc ""]

type nonrec delete_cost_category_definition_request = {
  cost_category_arn : arn; [@ocaml.doc "The unique identifier for your cost category."]
}
[@@ocaml.doc ""]

type nonrec delete_anomaly_subscription_response = unit [@@ocaml.doc ""]

type nonrec delete_anomaly_subscription_request = {
  subscription_arn : generic_string;
      [@ocaml.doc "The unique identifier of the cost anomaly subscription that you want to delete."]
}
[@@ocaml.doc ""]

type nonrec delete_anomaly_monitor_response = unit [@@ocaml.doc ""]

type nonrec delete_anomaly_monitor_request = {
  monitor_arn : generic_string;
      [@ocaml.doc "The unique identifier of the cost anomaly monitor that you want to delete."]
}
[@@ocaml.doc ""]

type nonrec create_cost_category_definition_response = {
  effective_start : zoned_date_time option;
      [@ocaml.doc
        "The cost category's effective start date. It can only be a billing start date (first day \
         of the month)."]
  cost_category_arn : arn option;
      [@ocaml.doc "The unique identifier for your newly created cost category."]
}
[@@ocaml.doc ""]

type nonrec create_cost_category_definition_request = {
  resource_tags : resource_tag_list option;
      [@ocaml.doc
        "An optional list of tags to associate with the specified {{: \
         https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_CostCategory.html \
         } [CostCategory] }. You can use resource tags to control access to your [cost category] \
         using IAM policies.\n\n\
        \ Each tag consists of a key and a value, and each key must be unique for the resource. \
         The following restrictions apply to resource tags:\n\n\
        \ \n\
         {ul {- Although the maximum number of array members is 200, you can assign a maximum of \
         50 user-tags to one resource. The remaining are reserved for Amazon Web Services use} {- \
         The maximum length of a key is 128 characters} {- The maximum length of a value is 256 \
         characters} {- Keys and values can only contain alphanumeric characters, spaces, and any \
         of the following: [_.:/=+@-]} {- Keys and values are case sensitive} {- Keys and values \
         are trimmed for any leading or trailing whitespaces} {- Don\226\128\153t use [aws:] as a \
         prefix for your keys. This prefix is reserved for Amazon Web Services use}}"]
  split_charge_rules : cost_category_split_charge_rules_list option;
      [@ocaml.doc
        "The split charge rules used to allocate your charges between your cost category values."]
  default_value : cost_category_value option; [@ocaml.doc ""]
  rules : cost_category_rules_list;
      [@ocaml.doc
        "The cost category rules used to categorize costs. For more information, see {{: \
         https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_CostCategoryRule.html \
         }CostCategoryRule}."]
  rule_version : cost_category_rule_version; [@ocaml.doc ""]
  effective_start : zoned_date_time option;
      [@ocaml.doc
        "The cost category's effective start date. It can only be a billing start date (first day \
         of the month). If the date isn't provided, it's the first day of the current month. Dates \
         can't be before the previous twelve months, or in the future."]
  name : cost_category_name; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec create_anomaly_subscription_response = {
  subscription_arn : generic_string;
      [@ocaml.doc "The unique identifier of your newly created cost anomaly subscription."]
}
[@@ocaml.doc ""]

type nonrec create_anomaly_subscription_request = {
  resource_tags : resource_tag_list option;
      [@ocaml.doc
        "An optional list of tags to associate with the specified {{: \
         https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_AnomalySubscription.html \
         } [anomaly_subscription] }. You can use resource tags to control access to your \
         [subscription] using IAM policies.\n\n\
        \ Each tag consists of a key and a value, and each key must be unique for the resource. \
         The following restrictions apply to resource tags:\n\n\
        \ \n\
         {ul {- Although the maximum number of array members is 200, you can assign a maximum of \
         50 user-tags to one resource. The remaining are reserved for Amazon Web Services use} {- \
         The maximum length of a key is 128 characters} {- The maximum length of a value is 256 \
         characters} {- Keys and values can only contain alphanumeric characters, spaces, and any \
         of the following: [_.:/=+@-]} {- Keys and values are case sensitive} {- Keys and values \
         are trimmed for any leading or trailing whitespaces} {- Don\226\128\153t use [aws:] as a \
         prefix for your keys. This prefix is reserved for Amazon Web Services use}}"]
  anomaly_subscription : anomaly_subscription;
      [@ocaml.doc "The cost anomaly subscription object that you want to create."]
}
[@@ocaml.doc ""]

type nonrec create_anomaly_monitor_response = {
  monitor_arn : generic_string;
      [@ocaml.doc "The unique identifier of your newly created cost anomaly detection monitor."]
}
[@@ocaml.doc ""]

type nonrec create_anomaly_monitor_request = {
  resource_tags : resource_tag_list option;
      [@ocaml.doc
        "An optional list of tags to associate with the specified {{: \
         https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_AnomalyMonitor.html \
         } [anomaly_monitor] }. You can use resource tags to control access to your [monitor] \
         using IAM policies.\n\n\
        \ Each tag consists of a key and a value, and each key must be unique for the resource. \
         The following restrictions apply to resource tags:\n\n\
        \ \n\
         {ul {- Although the maximum number of array members is 200, you can assign a maximum of \
         50 user-tags to one resource. The remaining are reserved for Amazon Web Services use} {- \
         The maximum length of a key is 128 characters} {- The maximum length of a value is 256 \
         characters} {- Keys and values can only contain alphanumeric characters, spaces, and any \
         of the following: [_.:/=+@-]} {- Keys and values are case sensitive} {- Keys and values \
         are trimmed for any leading or trailing whitespaces} {- Don\226\128\153t use [aws:] as a \
         prefix for your keys. This prefix is reserved for Amazon Web Services use}}"]
  anomaly_monitor : anomaly_monitor;
      [@ocaml.doc "The cost anomaly detection monitor object that you want to create."]
}
[@@ocaml.doc ""]
