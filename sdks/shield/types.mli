type nonrec error_message = string [@@ocaml.doc ""]

type nonrec validation_exception_reason =
  | OTHER [@ocaml.doc ""]
  | FIELD_VALIDATION_FAILED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec string_ = string [@@ocaml.doc ""]

type nonrec validation_exception_field = {
  message : string_; [@ocaml.doc "The message describing why the parameter failed validation."]
  name : string_; [@ocaml.doc "The name of the parameter that failed validation."]
}
[@@ocaml.doc
  "Provides information about a particular parameter passed inside a request that resulted in an \
   exception."]

type nonrec validation_exception_field_list = validation_exception_field list [@@ocaml.doc ""]

type nonrec update_subscription_response = unit [@@ocaml.doc ""]

type nonrec auto_renew = DISABLED [@ocaml.doc ""] | ENABLED [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec update_subscription_request = {
  auto_renew : auto_renew option;
      [@ocaml.doc
        "When you initally create a subscription, {!type-update_subscription_request.auto_renew} \
         is set to [ENABLED]. If [ENABLED], the subscription will be automatically renewed at the \
         end of the existing subscription period. You can change this by submitting an \
         [UpdateSubscription] request. If the [UpdateSubscription] request does not included a \
         value for {!type-update_subscription_request.auto_renew}, the existing value for \
         {!type-update_subscription_request.auto_renew} remains unchanged."]
}
[@@ocaml.doc ""]

type nonrec resource_not_found_exception = {
  resource_type : string_ option; [@ocaml.doc "Type of resource."]
  message : error_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "Exception indicating the specified resource does not exist. If available, this exception \
   includes details in additional properties."]

type nonrec optimistic_lock_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "Exception that indicates that the resource state has been modified by another client. Retrieve \
   the resource and then retry your request."]

type nonrec locked_subscription_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "You are trying to update a subscription that has not yet completed the 1-year commitment. You \
   can change the {!type-auto_renew} parameter during the last 30 days of your subscription. This \
   exception indicates that you are attempting to change {!type-auto_renew} prior to that period."]

type nonrec invalid_parameter_exception = {
  fields : validation_exception_field_list option; [@ocaml.doc "Fields that caused the exception."]
  reason : validation_exception_reason option;
      [@ocaml.doc "Additional information about the exception."]
  message : error_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "Exception that indicates that the parameters passed to the API are invalid. If available, this \
   exception includes details in additional properties."]

type nonrec internal_error_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "Exception that indicates that a problem occurred with the service infrastructure. You can retry \
   the request."]

type nonrec update_protection_group_response = unit [@@ocaml.doc ""]

type nonrec protection_group_id = string [@@ocaml.doc ""]

type nonrec protection_group_aggregation =
  | MAX [@ocaml.doc ""]
  | MEAN [@ocaml.doc ""]
  | SUM [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec protection_group_pattern =
  | BY_RESOURCE_TYPE [@ocaml.doc ""]
  | ARBITRARY [@ocaml.doc ""]
  | ALL [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec protected_resource_type =
  | GLOBAL_ACCELERATOR [@ocaml.doc ""]
  | APPLICATION_LOAD_BALANCER [@ocaml.doc ""]
  | CLASSIC_LOAD_BALANCER [@ocaml.doc ""]
  | ELASTIC_IP_ALLOCATION [@ocaml.doc ""]
  | ROUTE_53_HOSTED_ZONE [@ocaml.doc ""]
  | CLOUDFRONT_DISTRIBUTION [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec resource_arn = string [@@ocaml.doc ""]

type nonrec protection_group_members = resource_arn list [@@ocaml.doc ""]

type nonrec update_protection_group_request = {
  members : protection_group_members option;
      [@ocaml.doc
        "The Amazon Resource Names (ARNs) of the resources to include in the protection group. You \
         must set this when you set {!type-update_protection_group_request.pattern} to [ARBITRARY] \
         and you must not set it for any other {!type-update_protection_group_request.pattern} \
         setting."]
  resource_type : protected_resource_type option;
      [@ocaml.doc
        "The resource type to include in the protection group. All protected resources of this \
         type are included in the protection group. You must set this when you set \
         {!type-update_protection_group_request.pattern} to [BY_RESOURCE_TYPE] and you must not \
         set it for any other {!type-update_protection_group_request.pattern} setting."]
  pattern : protection_group_pattern;
      [@ocaml.doc
        "The criteria to use to choose the protected resources for inclusion in the group. You can \
         include all resources that have protections, provide a list of resource Amazon Resource \
         Names (ARNs), or include all resources of a specified resource type."]
  aggregation : protection_group_aggregation;
      [@ocaml.doc
        "Defines how Shield combines resource data for the group in order to detect, mitigate, and \
         report events.\n\n\
        \ \n\
         {ul {- Sum - Use the total traffic across the group. This is a good choice for most \
         cases. Examples include Elastic IP addresses for EC2 instances that scale manually or \
         automatically.} {- Mean - Use the average of the traffic across the group. This is a good \
         choice for resources that share traffic uniformly. Examples include accelerators and load \
         balancers.} {- Max - Use the highest traffic from each resource. This is useful for \
         resources that don't share traffic and for resources that share that traffic in a \
         non-uniform way. Examples include Amazon CloudFront distributions and origin resources \
         for CloudFront distributions.}}"]
  protection_group_id : protection_group_id;
      [@ocaml.doc
        "The name of the protection group. You use this to identify the protection group in lists \
         and to manage the protection group, for example to update, delete, or describe it."]
}
[@@ocaml.doc ""]

type nonrec update_emergency_contact_settings_response = unit [@@ocaml.doc ""]

type nonrec email_address = string [@@ocaml.doc ""]

type nonrec phone_number = string [@@ocaml.doc ""]

type nonrec contact_notes = string [@@ocaml.doc ""]

type nonrec emergency_contact = {
  contact_notes : contact_notes option; [@ocaml.doc "Additional notes regarding the contact."]
  phone_number : phone_number option; [@ocaml.doc "The phone number for the contact."]
  email_address : email_address; [@ocaml.doc "The email address for the contact."]
}
[@@ocaml.doc
  "Contact information that the SRT can use to contact you if you have proactive engagement \
   enabled, for escalations to the SRT and to initiate proactive customer support."]

type nonrec emergency_contact_list = emergency_contact list [@@ocaml.doc ""]

type nonrec update_emergency_contact_settings_request = {
  emergency_contact_list : emergency_contact_list option;
      [@ocaml.doc
        "A list of email addresses and phone numbers that the Shield Response Team (SRT) can use \
         to contact you if you have proactive engagement enabled, for escalations to the SRT and \
         to initiate proactive customer support.\n\n\
        \ If you have proactive engagement enabled, the contact list must include at least one \
         phone number."]
}
[@@ocaml.doc ""]

type nonrec update_application_layer_automatic_response_response = unit [@@ocaml.doc ""]

type nonrec block_action = unit [@@ocaml.doc ""]

type nonrec count_action = unit [@@ocaml.doc ""]

type nonrec response_action = {
  count : count_action option;
      [@ocaml.doc
        "Specifies that Shield Advanced should configure its WAF rules with the WAF \
         {!type-response_action.count} action. \n\n\
        \ You must specify exactly one action, either {!type-response_action.block} or \
         {!type-response_action.count}."]
  block : block_action option;
      [@ocaml.doc
        "Specifies that Shield Advanced should configure its WAF rules with the WAF \
         {!type-response_action.block} action. \n\n\
        \ You must specify exactly one action, either {!type-response_action.block} or \
         {!type-response_action.count}."]
}
[@@ocaml.doc
  "Specifies the action setting that Shield Advanced should use in the WAF rules that it creates \
   on behalf of the protected resource in response to DDoS attacks. You specify this as part of \
   the configuration for the automatic application layer DDoS mitigation feature, when you enable \
   or update automatic mitigation. Shield Advanced creates the WAF rules in a Shield \
   Advanced-managed rule group, inside the web ACL that you have associated with the resource."]

type nonrec update_application_layer_automatic_response_request = {
  action : response_action;
      [@ocaml.doc
        "Specifies the action setting that Shield Advanced should use in the WAF rules that it \
         creates on behalf of the protected resource in response to DDoS attacks. You specify this \
         as part of the configuration for the automatic application layer DDoS mitigation feature, \
         when you enable or update automatic mitigation. Shield Advanced creates the WAF rules in \
         a Shield Advanced-managed rule group, inside the web ACL that you have associated with \
         the resource."]
  resource_arn : resource_arn; [@ocaml.doc "The ARN (Amazon Resource Name) of the resource."]
}
[@@ocaml.doc ""]

type nonrec invalid_operation_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc "Exception that indicates that the operation would not cause any change to occur."]

type nonrec untag_resource_response = unit [@@ocaml.doc ""]

type nonrec tag_key = string [@@ocaml.doc ""]

type nonrec tag_key_list = tag_key list [@@ocaml.doc ""]

type nonrec untag_resource_request = {
  tag_keys : tag_key_list;
      [@ocaml.doc "The tag key for each tag that you want to remove from the resource."]
  resource_ar_n : resource_arn;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the resource that you want to remove tags from."]
}
[@@ocaml.doc ""]

type nonrec invalid_resource_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "Exception that indicates that the resource is invalid. You might not have access to the \
   resource, or the resource might not exist."]

type nonrec unit_ =
  | REQUESTS [@ocaml.doc ""]
  | PACKETS [@ocaml.doc ""]
  | BYTES [@ocaml.doc ""]
  | BITS [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec long = Smaws_Lib.CoreTypes.Int64.t [@@ocaml.doc ""]

type nonrec contributor = {
  value : long option;
      [@ocaml.doc
        "The contribution of this contributor expressed in {!type-protection} units. For example \
         [10,000]."]
  name : string_ option;
      [@ocaml.doc
        "The name of the contributor. The type of name that you'll find here depends on the \
         {!type-attack_property_identifier} setting in the {!type-attack_property} where this \
         contributor is defined. For example, if the {!type-attack_property_identifier} is \
         [SOURCE_COUNTRY], the {!type-contributor.name} could be [United States]."]
}
[@@ocaml.doc "A contributor to the attack and their contribution."]

type nonrec top_contributors = contributor list [@@ocaml.doc ""]

type nonrec token = string [@@ocaml.doc ""]

type nonrec timestamp = Smaws_Lib.CoreTypes.Timestamp.t [@@ocaml.doc ""]

type nonrec time_range = {
  to_exclusive : timestamp option; [@ocaml.doc "The end time, in Unix time in seconds."]
  from_inclusive : timestamp option; [@ocaml.doc "The start time, in Unix time in seconds."]
}
[@@ocaml.doc "The time range."]

type nonrec tag_value = string [@@ocaml.doc ""]

type nonrec tag_resource_response = unit [@@ocaml.doc ""]

type nonrec tag = {
  value : tag_value option;
      [@ocaml.doc
        "Part of the key:value pair that defines a tag. You can use a tag value to describe a \
         specific value within a category, such as \"companyA\" or \"companyB.\" Tag values are \
         case-sensitive."]
  key : tag_key option;
      [@ocaml.doc
        "Part of the key:value pair that defines a tag. You can use a tag key to describe a \
         category of information, such as \"customer.\" Tag keys are case-sensitive."]
}
[@@ocaml.doc
  "A tag associated with an Amazon Web Services resource. Tags are key:value pairs that you can \
   use to categorize and manage your resources, for purposes like billing or other management. \
   Typically, the tag key represents a category, such as \"environment\", and the tag value \
   represents a specific value within that category, such as \"test,\" \"development,\" or \
   \"production\". Or you might set the tag key to \"customer\" and the value to the customer name \
   or ID. You can specify one or more tags to add to each Amazon Web Services resource, up to 50 \
   tags for a resource."]

type nonrec tag_list = tag list [@@ocaml.doc ""]

type nonrec tag_resource_request = {
  tags : tag_list; [@ocaml.doc "The tags that you want to modify or add to the resource."]
  resource_ar_n : resource_arn;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the resource that you want to add or update tags for."]
}
[@@ocaml.doc ""]

type nonrec double = float [@@ocaml.doc ""]

type nonrec integer = int [@@ocaml.doc ""]

type nonrec summarized_counter = {
  unit_ : string_ option; [@ocaml.doc "The unit of the counters."]
  n : integer option; [@ocaml.doc "The number of counters for a specified time period."]
  sum : double option; [@ocaml.doc "The total of counter values for a specified time period."]
  average : double option;
      [@ocaml.doc "The average value of the counter for a specified time period."]
  max : double option; [@ocaml.doc "The maximum value of the counter for a specified time period."]
  name : string_ option; [@ocaml.doc "The counter name."]
}
[@@ocaml.doc "The counter that describes a DDoS attack."]

type nonrec summarized_counter_list = summarized_counter list [@@ocaml.doc ""]

type nonrec summarized_attack_vector = {
  vector_counters : summarized_counter_list option;
      [@ocaml.doc "The list of counters that describe the details of the attack."]
  vector_type : string_; [@ocaml.doc "The attack type, for example, SNMP reflection or SYN flood."]
}
[@@ocaml.doc "A summary of information about the attack."]

type nonrec summarized_attack_vector_list = summarized_attack_vector list [@@ocaml.doc ""]

type nonrec subscription_state = INACTIVE [@ocaml.doc ""] | ACTIVE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec limit = {
  max : long option;
      [@ocaml.doc
        "The maximum number of protections that can be created for the specified \
         {!type-limit.type_}."]
  type_ : string_ option; [@ocaml.doc "The type of protection."]
}
[@@ocaml.doc "Specifies how many protections of a given type you can create."]

type nonrec limits = limit list [@@ocaml.doc ""]

type nonrec protection_limits = {
  protected_resource_type_limits : limits;
      [@ocaml.doc "The maximum number of resource types that you can specify in a protection."]
}
[@@ocaml.doc "Limits settings on protections for your subscription."]

type nonrec protection_group_arbitrary_pattern_limits = {
  max_members : long;
      [@ocaml.doc
        "The maximum number of resources you can specify for a single arbitrary pattern in a \
         protection group."]
}
[@@ocaml.doc "Limits settings on protection groups with arbitrary pattern type."]

type nonrec protection_group_pattern_type_limits = {
  arbitrary_pattern_limits : protection_group_arbitrary_pattern_limits;
      [@ocaml.doc "Limits settings on protection groups with arbitrary pattern type."]
}
[@@ocaml.doc "Limits settings by pattern type in the protection groups for your subscription."]

type nonrec protection_group_limits = {
  pattern_type_limits : protection_group_pattern_type_limits;
      [@ocaml.doc "Limits settings by pattern type in the protection groups for your subscription."]
  max_protection_groups : long;
      [@ocaml.doc "The maximum number of protection groups that you can have at one time."]
}
[@@ocaml.doc "Limits settings on protection groups for your subscription."]

type nonrec subscription_limits = {
  protection_group_limits : protection_group_limits;
      [@ocaml.doc "Limits settings on protection groups for your subscription."]
  protection_limits : protection_limits;
      [@ocaml.doc "Limits settings on protections for your subscription."]
}
[@@ocaml.doc "Limits settings for your subscription."]

type nonrec duration_in_seconds = Smaws_Lib.CoreTypes.Int64.t [@@ocaml.doc ""]

type nonrec proactive_engagement_status =
  | PENDING [@ocaml.doc ""]
  | DISABLED [@ocaml.doc ""]
  | ENABLED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec subscription = {
  subscription_arn : resource_arn option;
      [@ocaml.doc "The ARN (Amazon Resource Name) of the subscription."]
  subscription_limits : subscription_limits; [@ocaml.doc "Limits settings for your subscription."]
  proactive_engagement_status : proactive_engagement_status option;
      [@ocaml.doc
        "If [ENABLED], the Shield Response Team (SRT) will use email and phone to notify contacts \
         about escalations to the SRT and to initiate proactive customer support.\n\n\
        \ If [PENDING], you have requested proactive engagement and the request is pending. The \
         status changes to [ENABLED] when your request is fully processed.\n\n\
        \ If [DISABLED], the SRT will not proactively notify contacts about escalations or to \
         initiate proactive customer support."]
  limits : limits option;
      [@ocaml.doc "Specifies how many protections of a given type you can create."]
  auto_renew : auto_renew option;
      [@ocaml.doc
        "If [ENABLED], the subscription will be automatically renewed at the end of the existing \
         subscription period.\n\n\
        \ When you initally create a subscription, {!type-subscription.auto_renew} is set to \
         [ENABLED]. You can change this by submitting an [UpdateSubscription] request. If the \
         [UpdateSubscription] request does not included a value for \
         {!type-subscription.auto_renew}, the existing value for {!type-subscription.auto_renew} \
         remains unchanged."]
  time_commitment_in_seconds : duration_in_seconds option;
      [@ocaml.doc "The length, in seconds, of the Shield Advanced subscription for the account."]
  end_time : timestamp option; [@ocaml.doc "The date and time your subscription will end."]
  start_time : timestamp option;
      [@ocaml.doc "The start time of the subscription, in Unix time in seconds."]
}
[@@ocaml.doc "Information about the Shield Advanced subscription for an account."]

type nonrec sub_resource_type = URL [@ocaml.doc ""] | IP [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec sub_resource_summary = {
  counters : summarized_counter_list option;
      [@ocaml.doc "The counters that describe the details of the attack."]
  attack_vectors : summarized_attack_vector_list option;
      [@ocaml.doc "The list of attack types and associated counters."]
  id : string_ option; [@ocaml.doc "The unique identifier (ID) of the [SubResource]."]
  type_ : sub_resource_type option; [@ocaml.doc "The [SubResource] type."]
}
[@@ocaml.doc "The attack information for the specified SubResource."]

type nonrec sub_resource_summary_list = sub_resource_summary list [@@ocaml.doc ""]

type nonrec role_arn = string [@@ocaml.doc ""]

type nonrec resource_arn_list = resource_arn list [@@ocaml.doc ""]

type nonrec resource_arn_filters = resource_arn list [@@ocaml.doc ""]

type nonrec resource_arn_filter_list = resource_arn list [@@ocaml.doc ""]

type nonrec resource_already_exists_exception = {
  resource_type : string_ option; [@ocaml.doc "The type of resource that already exists."]
  message : error_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "Exception indicating the specified resource already exists. If available, this exception \
   includes details in additional properties."]

type nonrec protection_id = string [@@ocaml.doc ""]

type nonrec protection_name = string [@@ocaml.doc ""]

type nonrec health_check_id = string [@@ocaml.doc ""]

type nonrec health_check_ids = health_check_id list [@@ocaml.doc ""]

type nonrec application_layer_automatic_response_status =
  | DISABLED [@ocaml.doc ""]
  | ENABLED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec application_layer_automatic_response_configuration = {
  action : response_action;
      [@ocaml.doc
        "Specifies the action setting that Shield Advanced should use in the WAF rules that it \
         creates on behalf of the protected resource in response to DDoS attacks. You specify this \
         as part of the configuration for the automatic application layer DDoS mitigation feature, \
         when you enable or update automatic mitigation. Shield Advanced creates the WAF rules in \
         a Shield Advanced-managed rule group, inside the web ACL that you have associated with \
         the resource."]
  status : application_layer_automatic_response_status;
      [@ocaml.doc
        "Indicates whether automatic application layer DDoS mitigation is enabled for the \
         protection."]
}
[@@ocaml.doc
  "The automatic application layer DDoS mitigation settings for a {!type-protection}. This \
   configuration determines whether Shield Advanced automatically manages rules in the web ACL in \
   order to respond to application layer events that Shield Advanced determines to be DDoS \
   attacks."]

type nonrec protection = {
  application_layer_automatic_response_configuration :
    application_layer_automatic_response_configuration option;
      [@ocaml.doc
        "The automatic application layer DDoS mitigation settings for the protection. This \
         configuration determines whether Shield Advanced automatically manages rules in the web \
         ACL in order to respond to application layer events that Shield Advanced determines to be \
         DDoS attacks."]
  protection_arn : resource_arn option;
      [@ocaml.doc "The ARN (Amazon Resource Name) of the protection."]
  health_check_ids : health_check_ids option;
      [@ocaml.doc
        "The unique identifier (ID) for the Route\194\16053 health check that's associated with \
         the protection."]
  resource_arn : resource_arn option;
      [@ocaml.doc
        "The ARN (Amazon Resource Name) of the Amazon Web Services resource that is protected."]
  name : protection_name option;
      [@ocaml.doc "The name of the protection. For example, [My CloudFront distributions]."]
  id : protection_id option; [@ocaml.doc "The unique identifier (ID) of the protection."]
}
[@@ocaml.doc "An object that represents a resource that is under DDoS protection."]

type nonrec protections = protection list [@@ocaml.doc ""]

type nonrec protection_name_filters = protection_name list [@@ocaml.doc ""]

type nonrec protection_group = {
  protection_group_arn : resource_arn option;
      [@ocaml.doc "The ARN (Amazon Resource Name) of the protection group."]
  members : protection_group_members;
      [@ocaml.doc
        "The ARNs (Amazon Resource Names) of the resources to include in the protection group. You \
         must set this when you set {!type-protection_group.pattern} to [ARBITRARY] and you must \
         not set it for any other {!type-protection_group.pattern} setting."]
  resource_type : protected_resource_type option;
      [@ocaml.doc
        "The resource type to include in the protection group. All protected resources of this \
         type are included in the protection group. You must set this when you set \
         {!type-protection_group.pattern} to [BY_RESOURCE_TYPE] and you must not set it for any \
         other {!type-protection_group.pattern} setting."]
  pattern : protection_group_pattern;
      [@ocaml.doc
        "The criteria to use to choose the protected resources for inclusion in the group. You can \
         include all resources that have protections, provide a list of resource ARNs (Amazon \
         Resource Names), or include all resources of a specified resource type."]
  aggregation : protection_group_aggregation;
      [@ocaml.doc
        "Defines how Shield combines resource data for the group in order to detect, mitigate, and \
         report events.\n\n\
        \ \n\
         {ul {- Sum - Use the total traffic across the group. This is a good choice for most \
         cases. Examples include Elastic IP addresses for EC2 instances that scale manually or \
         automatically.} {- Mean - Use the average of the traffic across the group. This is a good \
         choice for resources that share traffic uniformly. Examples include accelerators and load \
         balancers.} {- Max - Use the highest traffic from each resource. This is useful for \
         resources that don't share traffic and for resources that share that traffic in a \
         non-uniform way. Examples include Amazon CloudFront distributions and origin resources \
         for CloudFront distributions.}}"]
  protection_group_id : protection_group_id;
      [@ocaml.doc
        "The name of the protection group. You use this to identify the protection group in lists \
         and to manage the protection group, for example to update, delete, or describe it."]
}
[@@ocaml.doc
  "A grouping of protected resources that you and Shield Advanced can monitor as a collective. \
   This resource grouping improves the accuracy of detection and reduces false positives."]

type nonrec protection_groups = protection_group list [@@ocaml.doc ""]

type nonrec protection_group_pattern_filters = protection_group_pattern list [@@ocaml.doc ""]

type nonrec protection_group_id_filters = protection_group_id list [@@ocaml.doc ""]

type nonrec protection_group_aggregation_filters = protection_group_aggregation list
[@@ocaml.doc ""]

type nonrec protected_resource_type_filters = protected_resource_type list [@@ocaml.doc ""]

type nonrec no_associated_role_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc "The ARN of the role that you specified does not exist."]

type nonrec mitigation = {
  mitigation_name : string_ option; [@ocaml.doc "The name of the mitigation taken for this attack."]
}
[@@ocaml.doc "The mitigation applied to a DDoS attack."]

type nonrec mitigation_list = mitigation list [@@ocaml.doc ""]

type nonrec max_results = int [@@ocaml.doc ""]

type nonrec log_bucket = string [@@ocaml.doc ""]

type nonrec log_bucket_list = log_bucket list [@@ocaml.doc ""]

type nonrec list_tags_for_resource_response = {
  tags : tag_list option;
      [@ocaml.doc "A list of tag key and value pairs associated with the specified resource."]
}
[@@ocaml.doc ""]

type nonrec list_tags_for_resource_request = {
  resource_ar_n : resource_arn;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the resource to get tags for."]
}
[@@ocaml.doc ""]

type nonrec list_resources_in_protection_group_response = {
  next_token : token option;
      [@ocaml.doc
        "When you request a list of objects from Shield Advanced, if the response does not include \
         all of the remaining available objects, Shield Advanced includes a \
         {!type-list_resources_in_protection_group_response.next_token} value in the response. You \
         can retrieve the next batch of objects by requesting the list again and providing the \
         token that was returned by the prior call in your request. \n\n\
        \ You can indicate the maximum number of objects that you want Shield Advanced to return \
         for a single call with the {!type-max_results} setting. Shield Advanced will not return \
         more than {!type-max_results} objects, but may return fewer, even if more objects are \
         still available.\n\n\
        \ Whenever more objects remain that Shield Advanced has not yet returned to you, the \
         response will include a {!type-list_resources_in_protection_group_response.next_token} \
         value."]
  resource_arns : resource_arn_list;
      [@ocaml.doc
        "The Amazon Resource Names (ARNs) of the resources that are included in the protection \
         group."]
}
[@@ocaml.doc ""]

type nonrec list_resources_in_protection_group_request = {
  max_results : max_results option;
      [@ocaml.doc
        "The greatest number of objects that you want Shield Advanced to return to the list \
         request. Shield Advanced might return fewer objects than you indicate in this setting, \
         even if more objects are available. If there are more objects remaining, Shield Advanced \
         will always also return a {!type-list_resources_in_protection_group_request.next_token} \
         value in the response.\n\n\
        \ The default setting is 20."]
  next_token : token option;
      [@ocaml.doc
        "When you request a list of objects from Shield Advanced, if the response does not include \
         all of the remaining available objects, Shield Advanced includes a \
         {!type-list_resources_in_protection_group_request.next_token} value in the response. You \
         can retrieve the next batch of objects by requesting the list again and providing the \
         token that was returned by the prior call in your request. \n\n\
        \ You can indicate the maximum number of objects that you want Shield Advanced to return \
         for a single call with the {!type-list_resources_in_protection_group_request.max_results} \
         setting. Shield Advanced will not return more than \
         {!type-list_resources_in_protection_group_request.max_results} objects, but may return \
         fewer, even if more objects are still available.\n\n\
        \ Whenever more objects remain that Shield Advanced has not yet returned to you, the \
         response will include a {!type-list_resources_in_protection_group_request.next_token} \
         value.\n\n\
        \ On your first call to a list operation, leave this setting empty."]
  protection_group_id : protection_group_id;
      [@ocaml.doc
        "The name of the protection group. You use this to identify the protection group in lists \
         and to manage the protection group, for example to update, delete, or describe it."]
}
[@@ocaml.doc ""]

type nonrec invalid_pagination_token_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "Exception that indicates that the [NextToken] specified in the request is invalid. Submit the \
   request using the [NextToken] value that was returned in the prior response."]

type nonrec list_protections_response = {
  next_token : token option;
      [@ocaml.doc
        "When you request a list of objects from Shield Advanced, if the response does not include \
         all of the remaining available objects, Shield Advanced includes a \
         {!type-list_protections_response.next_token} value in the response. You can retrieve the \
         next batch of objects by requesting the list again and providing the token that was \
         returned by the prior call in your request. \n\n\
        \ You can indicate the maximum number of objects that you want Shield Advanced to return \
         for a single call with the {!type-max_results} setting. Shield Advanced will not return \
         more than {!type-max_results} objects, but may return fewer, even if more objects are \
         still available.\n\n\
        \ Whenever more objects remain that Shield Advanced has not yet returned to you, the \
         response will include a {!type-list_protections_response.next_token} value."]
  protections : protections option; [@ocaml.doc "The array of enabled {!type-protection} objects."]
}
[@@ocaml.doc ""]

type nonrec inclusion_protection_filters = {
  resource_types : protected_resource_type_filters option;
      [@ocaml.doc "The type of protected resource whose protections you want to retrieve."]
  protection_names : protection_name_filters option;
      [@ocaml.doc "The name of the protection that you want to retrieve."]
  resource_arns : resource_arn_filters option;
      [@ocaml.doc
        "The ARN (Amazon Resource Name) of the resource whose protection you want to retrieve."]
}
[@@ocaml.doc
  "Narrows the set of protections that the call retrieves. You can retrieve a single protection by \
   providing its name or the ARN (Amazon Resource Name) of its protected resource. You can also \
   retrieve all protections for a specific resource type. You can provide up to one criteria per \
   filter type. Shield Advanced returns protections that exactly match all of the filter criteria \
   that you provide."]

type nonrec list_protections_request = {
  inclusion_filters : inclusion_protection_filters option;
      [@ocaml.doc
        "Narrows the set of protections that the call retrieves. You can retrieve a single \
         protection by providing its name or the ARN (Amazon Resource Name) of its protected \
         resource. You can also retrieve all protections for a specific resource type. You can \
         provide up to one criteria per filter type. Shield Advanced returns protections that \
         exactly match all of the filter criteria that you provide."]
  max_results : max_results option;
      [@ocaml.doc
        "The greatest number of objects that you want Shield Advanced to return to the list \
         request. Shield Advanced might return fewer objects than you indicate in this setting, \
         even if more objects are available. If there are more objects remaining, Shield Advanced \
         will always also return a {!type-list_protections_request.next_token} value in the \
         response.\n\n\
        \ The default setting is 20."]
  next_token : token option;
      [@ocaml.doc
        "When you request a list of objects from Shield Advanced, if the response does not include \
         all of the remaining available objects, Shield Advanced includes a \
         {!type-list_protections_request.next_token} value in the response. You can retrieve the \
         next batch of objects by requesting the list again and providing the token that was \
         returned by the prior call in your request. \n\n\
        \ You can indicate the maximum number of objects that you want Shield Advanced to return \
         for a single call with the {!type-list_protections_request.max_results} setting. Shield \
         Advanced will not return more than {!type-list_protections_request.max_results} objects, \
         but may return fewer, even if more objects are still available.\n\n\
        \ Whenever more objects remain that Shield Advanced has not yet returned to you, the \
         response will include a {!type-list_protections_request.next_token} value.\n\n\
        \ On your first call to a list operation, leave this setting empty."]
}
[@@ocaml.doc ""]

type nonrec list_protection_groups_response = {
  next_token : token option;
      [@ocaml.doc
        "When you request a list of objects from Shield Advanced, if the response does not include \
         all of the remaining available objects, Shield Advanced includes a \
         {!type-list_protection_groups_response.next_token} value in the response. You can \
         retrieve the next batch of objects by requesting the list again and providing the token \
         that was returned by the prior call in your request. \n\n\
        \ You can indicate the maximum number of objects that you want Shield Advanced to return \
         for a single call with the {!type-max_results} setting. Shield Advanced will not return \
         more than {!type-max_results} objects, but may return fewer, even if more objects are \
         still available.\n\n\
        \ Whenever more objects remain that Shield Advanced has not yet returned to you, the \
         response will include a {!type-list_protection_groups_response.next_token} value."]
  protection_groups : protection_groups; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec inclusion_protection_group_filters = {
  aggregations : protection_group_aggregation_filters option;
      [@ocaml.doc "The aggregation setting of the protection groups that you want to retrieve."]
  resource_types : protected_resource_type_filters option;
      [@ocaml.doc
        "The resource type configuration of the protection groups that you want to retrieve. In \
         the protection group configuration, you specify the resource type when you set the \
         group's [Pattern] to [BY_RESOURCE_TYPE]."]
  patterns : protection_group_pattern_filters option;
      [@ocaml.doc "The pattern specification of the protection groups that you want to retrieve."]
  protection_group_ids : protection_group_id_filters option;
      [@ocaml.doc "The ID of the protection group that you want to retrieve."]
}
[@@ocaml.doc
  "Narrows the set of protection groups that the call retrieves. You can retrieve a single \
   protection group by its name and you can retrieve all protection groups that are configured \
   with a specific pattern, aggregation, or resource type. You can provide up to one criteria per \
   filter type. Shield Advanced returns the protection groups that exactly match all of the search \
   criteria that you provide."]

type nonrec list_protection_groups_request = {
  inclusion_filters : inclusion_protection_group_filters option;
      [@ocaml.doc
        "Narrows the set of protection groups that the call retrieves. You can retrieve a single \
         protection group by its name and you can retrieve all protection groups that are \
         configured with specific pattern or aggregation settings. You can provide up to one \
         criteria per filter type. Shield Advanced returns the protection groups that exactly \
         match all of the search criteria that you provide."]
  max_results : max_results option;
      [@ocaml.doc
        "The greatest number of objects that you want Shield Advanced to return to the list \
         request. Shield Advanced might return fewer objects than you indicate in this setting, \
         even if more objects are available. If there are more objects remaining, Shield Advanced \
         will always also return a {!type-list_protection_groups_request.next_token} value in the \
         response.\n\n\
        \ The default setting is 20."]
  next_token : token option;
      [@ocaml.doc
        "When you request a list of objects from Shield Advanced, if the response does not include \
         all of the remaining available objects, Shield Advanced includes a \
         {!type-list_protection_groups_request.next_token} value in the response. You can retrieve \
         the next batch of objects by requesting the list again and providing the token that was \
         returned by the prior call in your request. \n\n\
        \ You can indicate the maximum number of objects that you want Shield Advanced to return \
         for a single call with the {!type-list_protection_groups_request.max_results} setting. \
         Shield Advanced will not return more than \
         {!type-list_protection_groups_request.max_results} objects, but may return fewer, even if \
         more objects are still available.\n\n\
        \ Whenever more objects remain that Shield Advanced has not yet returned to you, the \
         response will include a {!type-list_protection_groups_request.next_token} value.\n\n\
        \ On your first call to a list operation, leave this setting empty."]
}
[@@ocaml.doc ""]

type nonrec attack_timestamp = Smaws_Lib.CoreTypes.Timestamp.t [@@ocaml.doc ""]

type nonrec attack_vector_description = {
  vector_type : string_;
      [@ocaml.doc
        "The attack type. Valid values:\n\n\
        \ \n\
         {ul {- UDP_TRAFFIC} {- UDP_FRAGMENT} {- GENERIC_UDP_REFLECTION} {- DNS_REFLECTION} {- \
         NTP_REFLECTION} {- CHARGEN_REFLECTION} {- SSDP_REFLECTION} {- PORT_MAPPER} {- \
         RIP_REFLECTION} {- SNMP_REFLECTION} {- MSSQL_REFLECTION} {- NET_BIOS_REFLECTION} {- \
         SYN_FLOOD} {- ACK_FLOOD} {- REQUEST_FLOOD} {- HTTP_REFLECTION} {- UDS_REFLECTION} {- \
         MEMCACHED_REFLECTION}}"]
}
[@@ocaml.doc "Describes the attack."]

type nonrec attack_vector_description_list = attack_vector_description list [@@ocaml.doc ""]

type nonrec attack_summary = {
  attack_vectors : attack_vector_description_list option;
      [@ocaml.doc "The list of attacks for a specified time period."]
  end_time : attack_timestamp option;
      [@ocaml.doc "The end time of the attack, in Unix time in seconds."]
  start_time : attack_timestamp option;
      [@ocaml.doc "The start time of the attack, in Unix time in seconds."]
  resource_arn : string_ option;
      [@ocaml.doc "The ARN (Amazon Resource Name) of the resource that was attacked."]
  attack_id : string_ option; [@ocaml.doc "The unique identifier (ID) of the attack."]
}
[@@ocaml.doc "Summarizes all DDoS attacks for a specified time period."]

type nonrec attack_summaries = attack_summary list [@@ocaml.doc ""]

type nonrec list_attacks_response = {
  next_token : token option;
      [@ocaml.doc
        "When you request a list of objects from Shield Advanced, if the response does not include \
         all of the remaining available objects, Shield Advanced includes a \
         {!type-list_attacks_response.next_token} value in the response. You can retrieve the next \
         batch of objects by requesting the list again and providing the token that was returned \
         by the prior call in your request. \n\n\
        \ You can indicate the maximum number of objects that you want Shield Advanced to return \
         for a single call with the {!type-max_results} setting. Shield Advanced will not return \
         more than {!type-max_results} objects, but may return fewer, even if more objects are \
         still available.\n\n\
        \ Whenever more objects remain that Shield Advanced has not yet returned to you, the \
         response will include a {!type-list_attacks_response.next_token} value."]
  attack_summaries : attack_summaries option;
      [@ocaml.doc "The attack information for the specified time range."]
}
[@@ocaml.doc ""]

type nonrec list_attacks_request = {
  max_results : max_results option;
      [@ocaml.doc
        "The greatest number of objects that you want Shield Advanced to return to the list \
         request. Shield Advanced might return fewer objects than you indicate in this setting, \
         even if more objects are available. If there are more objects remaining, Shield Advanced \
         will always also return a {!type-list_attacks_request.next_token} value in the response.\n\n\
        \ The default setting is 20."]
  next_token : token option;
      [@ocaml.doc
        "When you request a list of objects from Shield Advanced, if the response does not include \
         all of the remaining available objects, Shield Advanced includes a \
         {!type-list_attacks_request.next_token} value in the response. You can retrieve the next \
         batch of objects by requesting the list again and providing the token that was returned \
         by the prior call in your request. \n\n\
        \ You can indicate the maximum number of objects that you want Shield Advanced to return \
         for a single call with the {!type-list_attacks_request.max_results} setting. Shield \
         Advanced will not return more than {!type-list_attacks_request.max_results} objects, but \
         may return fewer, even if more objects are still available.\n\n\
        \ Whenever more objects remain that Shield Advanced has not yet returned to you, the \
         response will include a {!type-list_attacks_request.next_token} value.\n\n\
        \ On your first call to a list operation, leave this setting empty."]
  end_time : time_range option;
      [@ocaml.doc
        "The end of the time period for the attacks. This is a [timestamp] type. The request \
         syntax listing for this call indicates a [number] type, but you can provide the time in \
         any valid {{: \
         https://docs.aws.amazon.com/cli/latest/userguide/cli-usage-parameters-types.html#parameter-type-timestamp \
         }timestamp format} setting."]
  start_time : time_range option;
      [@ocaml.doc
        "The start of the time period for the attacks. This is a [timestamp] type. The request \
         syntax listing for this call indicates a [number] type, but you can provide the time in \
         any valid {{: \
         https://docs.aws.amazon.com/cli/latest/userguide/cli-usage-parameters-types.html#parameter-type-timestamp \
         }timestamp format} setting."]
  resource_arns : resource_arn_filter_list option;
      [@ocaml.doc
        "The ARNs (Amazon Resource Names) of the resources that were attacked. If you leave this \
         blank, all applicable resources for this account will be included."]
}
[@@ocaml.doc ""]

type nonrec limit_type = string [@@ocaml.doc ""]

type nonrec limit_number = Smaws_Lib.CoreTypes.Int64.t [@@ocaml.doc ""]

type nonrec limits_exceeded_exception = {
  limit : limit_number option; [@ocaml.doc "The threshold that would be exceeded."]
  type_ : limit_type option; [@ocaml.doc "The type of limit that would be exceeded."]
  message : error_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "Exception that indicates that the operation would exceed a limit."]

type nonrec health_check_arn = string [@@ocaml.doc ""]

type nonrec get_subscription_state_response = {
  subscription_state : subscription_state; [@ocaml.doc "The status of the subscription."]
}
[@@ocaml.doc ""]

type nonrec get_subscription_state_request = unit [@@ocaml.doc ""]

type nonrec enable_proactive_engagement_response = unit [@@ocaml.doc ""]

type nonrec enable_proactive_engagement_request = unit [@@ocaml.doc ""]

type nonrec enable_application_layer_automatic_response_response = unit [@@ocaml.doc ""]

type nonrec enable_application_layer_automatic_response_request = {
  action : response_action;
      [@ocaml.doc
        "Specifies the action setting that Shield Advanced should use in the WAF rules that it \
         creates on behalf of the protected resource in response to DDoS attacks. You specify this \
         as part of the configuration for the automatic application layer DDoS mitigation feature, \
         when you enable or update automatic mitigation. Shield Advanced creates the WAF rules in \
         a Shield Advanced-managed rule group, inside the web ACL that you have associated with \
         the resource."]
  resource_arn : resource_arn;
      [@ocaml.doc "The ARN (Amazon Resource Name) of the protected resource."]
}
[@@ocaml.doc ""]

type nonrec disassociate_health_check_response = unit [@@ocaml.doc ""]

type nonrec disassociate_health_check_request = {
  health_check_arn : health_check_arn;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the health check that is associated with the protection."]
  protection_id : protection_id;
      [@ocaml.doc
        "The unique identifier (ID) for the {!type-protection} object to remove the health check \
         association from."]
}
[@@ocaml.doc ""]

type nonrec disassociate_drt_role_response = unit [@@ocaml.doc ""]

type nonrec disassociate_drt_role_request = unit [@@ocaml.doc ""]

type nonrec disassociate_drt_log_bucket_response = unit [@@ocaml.doc ""]

type nonrec disassociate_drt_log_bucket_request = {
  log_bucket : log_bucket;
      [@ocaml.doc "The Amazon S3 bucket that contains the logs that you want to share."]
}
[@@ocaml.doc ""]

type nonrec access_denied_for_dependency_exception = {
  message : error_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "In order to grant the necessary access to the Shield Response Team (SRT) the user submitting \
   the request must have the [iam:PassRole] permission. This error indicates the user did not have \
   the appropriate permissions. For more information, see {{: \
   https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_use_passrole.html }Granting a User \
   Permissions to Pass a Role to an Amazon Web Services Service}."]

type nonrec disable_proactive_engagement_response = unit [@@ocaml.doc ""]

type nonrec disable_proactive_engagement_request = unit [@@ocaml.doc ""]

type nonrec disable_application_layer_automatic_response_response = unit [@@ocaml.doc ""]

type nonrec disable_application_layer_automatic_response_request = {
  resource_arn : resource_arn;
      [@ocaml.doc "The ARN (Amazon Resource Name) of the protected resource."]
}
[@@ocaml.doc ""]

type nonrec describe_subscription_response = {
  subscription : subscription option;
      [@ocaml.doc "The Shield Advanced subscription details for an account."]
}
[@@ocaml.doc ""]

type nonrec describe_subscription_request = unit [@@ocaml.doc ""]

type nonrec describe_protection_response = {
  protection : protection option;
      [@ocaml.doc "The {!type-describe_protection_response.protection} that you requested."]
}
[@@ocaml.doc ""]

type nonrec describe_protection_request = {
  resource_arn : resource_arn option;
      [@ocaml.doc
        "The ARN (Amazon Resource Name) of the protected Amazon Web Services resource. You must \
         provide either the {!type-describe_protection_request.resource_arn} of the protected \
         resource or the [ProtectionID] of the protection, but not both."]
  protection_id : protection_id option;
      [@ocaml.doc
        "The unique identifier (ID) for the {!type-protection} object to describe. You must \
         provide either the {!type-describe_protection_request.resource_arn} of the protected \
         resource or the [ProtectionID] of the protection, but not both."]
}
[@@ocaml.doc ""]

type nonrec describe_protection_group_response = {
  protection_group : protection_group;
      [@ocaml.doc
        "A grouping of protected resources that you and Shield Advanced can monitor as a \
         collective. This resource grouping improves the accuracy of detection and reduces false \
         positives."]
}
[@@ocaml.doc ""]

type nonrec describe_protection_group_request = {
  protection_group_id : protection_group_id;
      [@ocaml.doc
        "The name of the protection group. You use this to identify the protection group in lists \
         and to manage the protection group, for example to update, delete, or describe it."]
}
[@@ocaml.doc ""]

type nonrec describe_emergency_contact_settings_response = {
  emergency_contact_list : emergency_contact_list option;
      [@ocaml.doc
        "A list of email addresses and phone numbers that the Shield Response Team (SRT) can use \
         to contact you if you have proactive engagement enabled, for escalations to the SRT and \
         to initiate proactive customer support."]
}
[@@ocaml.doc ""]

type nonrec describe_emergency_contact_settings_request = unit [@@ocaml.doc ""]

type nonrec describe_drt_access_response = {
  log_bucket_list : log_bucket_list option;
      [@ocaml.doc "The list of Amazon S3 buckets accessed by the SRT."]
  role_arn : role_arn option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the role the SRT used to access your Amazon Web \
         Services account."]
}
[@@ocaml.doc ""]

type nonrec describe_drt_access_request = unit [@@ocaml.doc ""]

type nonrec attack_volume_statistics = {
  max : double; [@ocaml.doc "The maximum attack volume observed for the given unit."]
}
[@@ocaml.doc "Statistics objects for the various data types in {!type-attack_volume}."]

type nonrec attack_volume = {
  requests_per_second : attack_volume_statistics option;
      [@ocaml.doc
        "A statistics object that uses requests per second as the unit. This is included for \
         application level attacks, and is only available for accounts that are subscribed to \
         Shield Advanced."]
  packets_per_second : attack_volume_statistics option;
      [@ocaml.doc
        "A statistics object that uses packets per second as the unit. This is included for \
         network level attacks."]
  bits_per_second : attack_volume_statistics option;
      [@ocaml.doc
        "A statistics object that uses bits per second as the unit. This is included for network \
         level attacks."]
}
[@@ocaml.doc
  "Information about the volume of attacks during the time period, included in an \
   {!type-attack_statistics_data_item}. If the accompanying [AttackCount] in the statistics object \
   is zero, this setting might be empty."]

type nonrec attack_statistics_data_item = {
  attack_count : long;
      [@ocaml.doc
        "The number of attacks detected during the time period. This is always present, but might \
         be zero."]
  attack_volume : attack_volume option;
      [@ocaml.doc
        "Information about the volume of attacks during the time period. If the accompanying \
         {!type-attack_statistics_data_item.attack_count} is zero, this setting might be empty."]
}
[@@ocaml.doc
  "A single attack statistics data record. This is returned by [DescribeAttackStatistics] along \
   with a time range indicating the time period that the attack statistics apply to."]

type nonrec attack_statistics_data_list = attack_statistics_data_item list [@@ocaml.doc ""]

type nonrec describe_attack_statistics_response = {
  data_items : attack_statistics_data_list;
      [@ocaml.doc "The data that describes the attacks detected during the time period."]
  time_range : time_range; [@ocaml.doc "The time range of the attack."]
}
[@@ocaml.doc ""]

type nonrec describe_attack_statistics_request = unit [@@ocaml.doc ""]

type nonrec attack_id = string [@@ocaml.doc ""]

type nonrec attack_layer = APPLICATION [@ocaml.doc ""] | NETWORK [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec attack_property_identifier =
  | WORDPRESS_PINGBACK_SOURCE [@ocaml.doc ""]
  | WORDPRESS_PINGBACK_REFLECTOR [@ocaml.doc ""]
  | SOURCE_USER_AGENT [@ocaml.doc ""]
  | SOURCE_IP_ADDRESS [@ocaml.doc ""]
  | SOURCE_COUNTRY [@ocaml.doc ""]
  | SOURCE_ASN [@ocaml.doc ""]
  | REFERRER [@ocaml.doc ""]
  | DESTINATION_URL [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec attack_property = {
  total : long option;
      [@ocaml.doc "The total contributions made to this Shield event by all contributors."]
  unit_ : unit_ option; [@ocaml.doc "The unit used for the {!type-contributor} [Value] property."]
  top_contributors : top_contributors option;
      [@ocaml.doc
        "Contributor objects for the top five contributors to a Shield event. A contributor is a \
         source of traffic that Shield Advanced identifies as responsible for some or all of an \
         event."]
  attack_property_identifier : attack_property_identifier option;
      [@ocaml.doc
        "Defines the Shield event property information that is provided. The \
         [WORDPRESS_PINGBACK_REFLECTOR] and [WORDPRESS_PINGBACK_SOURCE] values are valid only for \
         WordPress reflective pingback events."]
  attack_layer : attack_layer option;
      [@ocaml.doc
        "The type of Shield event that was observed. [NETWORK] indicates layer 3 and layer 4 \
         events and [APPLICATION] indicates layer 7 events.\n\n\
        \ For infrastructure layer events (L3 and L4 events), you can view metrics for top \
         contributors in Amazon CloudWatch metrics. For more information, see {{: \
         https://docs.aws.amazon.com/waf/latest/developerguide/monitoring-cloudwatch.html#set-ddos-alarms \
         }Shield metrics and alarms} in the {i WAF Developer Guide}."]
}
[@@ocaml.doc "Details of a Shield event. This is provided as part of an {!type-attack_detail}."]

type nonrec attack_properties = attack_property list [@@ocaml.doc ""]

type nonrec attack_detail = {
  mitigations : mitigation_list option;
      [@ocaml.doc "List of mitigation actions taken for the attack."]
  attack_properties : attack_properties option;
      [@ocaml.doc
        "The array of objects that provide details of the Shield event. \n\n\
        \ For infrastructure layer events (L3 and L4 events), you can view metrics for top \
         contributors in Amazon CloudWatch metrics. For more information, see {{: \
         https://docs.aws.amazon.com/waf/latest/developerguide/monitoring-cloudwatch.html#set-ddos-alarms \
         }Shield metrics and alarms} in the {i WAF Developer Guide}."]
  attack_counters : summarized_counter_list option;
      [@ocaml.doc "List of counters that describe the attack for the specified time period."]
  end_time : attack_timestamp option;
      [@ocaml.doc "The time the attack ended, in Unix time in seconds."]
  start_time : attack_timestamp option;
      [@ocaml.doc "The time the attack started, in Unix time in seconds."]
  sub_resources : sub_resource_summary_list option;
      [@ocaml.doc
        "If applicable, additional detail about the resource being attacked, for example, IP \
         address or URL."]
  resource_arn : resource_arn option;
      [@ocaml.doc "The ARN (Amazon Resource Name) of the resource that was attacked."]
  attack_id : attack_id option; [@ocaml.doc "The unique identifier (ID) of the attack."]
}
[@@ocaml.doc "The details of a DDoS attack."]

type nonrec describe_attack_response = {
  attack : attack_detail option; [@ocaml.doc "The attack that you requested."]
}
[@@ocaml.doc ""]

type nonrec describe_attack_request = {
  attack_id : attack_id; [@ocaml.doc "The unique identifier (ID) for the attack."]
}
[@@ocaml.doc ""]

type nonrec access_denied_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "Exception that indicates the specified {!type-attack_id} does not exist, or the requester does \
   not have the appropriate permissions to access the {!type-attack_id}."]

type nonrec delete_subscription_response = unit [@@ocaml.doc ""]

type nonrec delete_subscription_request = unit [@@ocaml.doc ""]

type nonrec delete_protection_response = unit [@@ocaml.doc ""]

type nonrec delete_protection_request = {
  protection_id : protection_id;
      [@ocaml.doc "The unique identifier (ID) for the {!type-protection} object to be deleted."]
}
[@@ocaml.doc ""]

type nonrec delete_protection_group_response = unit [@@ocaml.doc ""]

type nonrec delete_protection_group_request = {
  protection_group_id : protection_group_id;
      [@ocaml.doc
        "The name of the protection group. You use this to identify the protection group in lists \
         and to manage the protection group, for example to update, delete, or describe it."]
}
[@@ocaml.doc ""]

type nonrec create_subscription_response = unit [@@ocaml.doc ""]

type nonrec create_subscription_request = unit [@@ocaml.doc ""]

type nonrec create_protection_response = {
  protection_id : protection_id option;
      [@ocaml.doc "The unique identifier (ID) for the {!type-protection} object that is created."]
}
[@@ocaml.doc ""]

type nonrec create_protection_request = {
  tags : tag_list option;
      [@ocaml.doc
        "One or more tag key-value pairs for the {!type-protection} object that is created."]
  resource_arn : resource_arn;
      [@ocaml.doc
        "The ARN (Amazon Resource Name) of the resource to be protected.\n\n\
        \ The ARN should be in one of the following formats:\n\n\
        \ \n\
         {ul {- For an Application Load Balancer: \
         [arn:aws:elasticloadbalancing:region:account-id:loadbalancer/app/load-balancer-name/load-balancer-id \
         ]} {- For an Elastic Load Balancer (Classic Load Balancer): \
         [arn:aws:elasticloadbalancing:region:account-id:loadbalancer/load-balancer-name ]} {- For \
         an Amazon CloudFront distribution: \
         [arn:aws:cloudfront::account-id:distribution/distribution-id ]} {- For an Global \
         Accelerator standard accelerator: \
         [arn:aws:globalaccelerator::account-id:accelerator/accelerator-id ]} {- For Amazon \
         Route\194\16053: [arn:aws:route53:::hostedzone/hosted-zone-id ]} {- For an Elastic IP \
         address: [arn:aws:ec2:region:account-id:eip-allocation/allocation-id ]}}"]
  name : protection_name; [@ocaml.doc "Friendly name for the {!type-protection} you are creating."]
}
[@@ocaml.doc ""]

type nonrec create_protection_group_response = unit [@@ocaml.doc ""]

type nonrec create_protection_group_request = {
  tags : tag_list option; [@ocaml.doc "One or more tag key-value pairs for the protection group."]
  members : protection_group_members option;
      [@ocaml.doc
        "The Amazon Resource Names (ARNs) of the resources to include in the protection group. You \
         must set this when you set {!type-create_protection_group_request.pattern} to [ARBITRARY] \
         and you must not set it for any other {!type-create_protection_group_request.pattern} \
         setting."]
  resource_type : protected_resource_type option;
      [@ocaml.doc
        "The resource type to include in the protection group. All protected resources of this \
         type are included in the protection group. Newly protected resources of this type are \
         automatically added to the group. You must set this when you set \
         {!type-create_protection_group_request.pattern} to [BY_RESOURCE_TYPE] and you must not \
         set it for any other {!type-create_protection_group_request.pattern} setting."]
  pattern : protection_group_pattern;
      [@ocaml.doc
        "The criteria to use to choose the protected resources for inclusion in the group. You can \
         include all resources that have protections, provide a list of resource Amazon Resource \
         Names (ARNs), or include all resources of a specified resource type."]
  aggregation : protection_group_aggregation;
      [@ocaml.doc
        "Defines how Shield combines resource data for the group in order to detect, mitigate, and \
         report events.\n\n\
        \ \n\
         {ul {- Sum - Use the total traffic across the group. This is a good choice for most \
         cases. Examples include Elastic IP addresses for EC2 instances that scale manually or \
         automatically.} {- Mean - Use the average of the traffic across the group. This is a good \
         choice for resources that share traffic uniformly. Examples include accelerators and load \
         balancers.} {- Max - Use the highest traffic from each resource. This is useful for \
         resources that don't share traffic and for resources that share that traffic in a \
         non-uniform way. Examples include Amazon CloudFront and origin resources for CloudFront \
         distributions.}}"]
  protection_group_id : protection_group_id;
      [@ocaml.doc
        "The name of the protection group. You use this to identify the protection group in lists \
         and to manage the protection group, for example to update, delete, or describe it."]
}
[@@ocaml.doc ""]

type nonrec associate_proactive_engagement_details_response = unit [@@ocaml.doc ""]

type nonrec associate_proactive_engagement_details_request = {
  emergency_contact_list : emergency_contact_list;
      [@ocaml.doc
        "A list of email addresses and phone numbers that the Shield Response Team (SRT) can use \
         to contact you for escalations to the SRT and to initiate proactive customer support. \n\n\
        \ To enable proactive engagement, the contact list must include at least one phone number.\n\n\
        \  The contacts that you provide here replace any contacts that were already defined. If \
         you already have contacts defined and want to use them, retrieve the list using \
         [DescribeEmergencyContactSettings] and then provide it here."]
}
[@@ocaml.doc ""]

type nonrec associate_health_check_response = unit [@@ocaml.doc ""]

type nonrec associate_health_check_request = {
  health_check_arn : health_check_arn;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the health check to associate with the protection."]
  protection_id : protection_id;
      [@ocaml.doc
        "The unique identifier (ID) for the {!type-protection} object to add the health check \
         association to."]
}
[@@ocaml.doc ""]

type nonrec associate_drt_role_response = unit [@@ocaml.doc ""]

type nonrec associate_drt_role_request = {
  role_arn : role_arn;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the role the SRT will use to access your Amazon Web \
         Services account.\n\n\
        \ Prior to making the [AssociateDRTRole] request, you must attach the {{: \
         https://console.aws.amazon.com/iam/home?#/policies/arn:aws:iam::aws:policy/service-role/AWSShieldDRTAccessPolicy \
         }AWSShieldDRTAccessPolicy} managed policy to this role. For more information see {{: \
         https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_manage-attach-detach.html \
         }Attaching and Detaching IAM Policies}."]
}
[@@ocaml.doc ""]

type nonrec associate_drt_log_bucket_response = unit [@@ocaml.doc ""]

type nonrec associate_drt_log_bucket_request = {
  log_bucket : log_bucket;
      [@ocaml.doc "The Amazon S3 bucket that contains the logs that you want to share."]
}
[@@ocaml.doc ""]
