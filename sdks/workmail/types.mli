type nonrec string_ = string [@@ocaml.doc ""]

type nonrec unsupported_operation_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc "You can't perform a write operation against a read-only directory."]

type nonrec organization_state_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc
  "The organization must have a valid state to perform certain operations on the organization or \
   its members."]

type nonrec organization_not_found_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc
  "An operation received a valid organization identifier that either doesn't belong or exist in \
   the system."]

type nonrec invalid_parameter_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc "One or more of the input parameters don't match the service's restrictions."]

type nonrec entity_state_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc
  "You are performing an operation on a user, group, or resource that isn't in the expected state, \
   such as trying to delete an active user."]

type nonrec entity_not_found_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc
  "The identifier supplied for the user, group, or resource does not exist in your organization."]

type nonrec directory_unavailable_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc "The directory is unavailable. It might be located in another Region or deleted."]

type nonrec directory_service_authentication_failed_exception = {
  message : string_ option; [@ocaml.doc ""]
}
[@@ocaml.doc "The directory service doesn't recognize the credentials supplied by WorkMail."]

type nonrec update_user_response = unit [@@ocaml.doc ""]

type nonrec organization_id = string [@@ocaml.doc ""]

type nonrec entity_identifier = string [@@ocaml.doc ""]

type nonrec user_role =
  | REMOTE_USER [@ocaml.doc ""]
  | SYSTEM_USER [@ocaml.doc ""]
  | RESOURCE [@ocaml.doc ""]
  | USER [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec user_attribute = string [@@ocaml.doc ""]

type nonrec boolean_object = bool [@@ocaml.doc ""]

type nonrec identity_provider_user_id_for_update = string [@@ocaml.doc ""]

type nonrec update_user_request = {
  identity_provider_user_id : identity_provider_user_id_for_update option;
      [@ocaml.doc
        "User ID from the IAM Identity Center. If this parameter is empty it will be updated \
         automatically when the user logs in for the first time to the mailbox associated with \
         WorkMail."]
  office : user_attribute option; [@ocaml.doc "Updates the user's office."]
  country : user_attribute option; [@ocaml.doc "Updates the user's country."]
  department : user_attribute option; [@ocaml.doc "Updates the user's department."]
  zip_code : user_attribute option; [@ocaml.doc "Updates the user's zip code."]
  company : user_attribute option; [@ocaml.doc "Updates the user's company."]
  city : user_attribute option; [@ocaml.doc "Updates the user's city."]
  job_title : user_attribute option; [@ocaml.doc "Updates the user's job title."]
  street : user_attribute option; [@ocaml.doc "Updates the user's street address."]
  telephone : user_attribute option; [@ocaml.doc "Updates the user's contact details."]
  initials : user_attribute option; [@ocaml.doc "Updates the user's initials."]
  hidden_from_global_address_list : boolean_object option;
      [@ocaml.doc "If enabled, the user is hidden from the global address list."]
  last_name : user_attribute option; [@ocaml.doc "Updates the user's last name."]
  first_name : user_attribute option; [@ocaml.doc "Updates the user's first name."]
  display_name : user_attribute option; [@ocaml.doc "Updates the display name of the user."]
  role : user_role option;
      [@ocaml.doc "Updates the user role.\n\n You cannot pass {i SYSTEM_USER} or {i RESOURCE}."]
  user_id : entity_identifier;
      [@ocaml.doc
        "The identifier for the user to be updated.\n\n\
        \ The identifier can be the {i UserId}, {i Username}, or {i email}. The following identity \
         formats are available:\n\n\
        \ \n\
         {ul {- User ID: 12345678-1234-1234-1234-123456789012 or \
         S-1-1-12-1234567890-123456789-123456789-1234} {- Email address: user\\@domain.tld} {- \
         User name: user}}"]
  organization_id : organization_id;
      [@ocaml.doc "The identifier for the organization under which the user exists."]
}
[@@ocaml.doc ""]

type nonrec name_availability_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc "The user, group, or resource name isn't unique in WorkMail."]

type nonrec mail_domain_state_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc
  "After a domain has been added to the organization, it must be verified. The domain is not yet \
   verified."]

type nonrec mail_domain_not_found_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc "The domain specified is not found in your organization."]

type nonrec invalid_configuration_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc
  "The configuration for a resource isn't valid. A resource must either be able to auto-respond to \
   requests or have at least one delegate associated that can do so on its behalf."]

type nonrec email_address_in_use_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc
  "The email address that you're trying to assign is already created for a different user, group, \
   or resource."]

type nonrec update_resource_response = unit [@@ocaml.doc ""]

type nonrec resource_name = string [@@ocaml.doc ""]

type nonrec boolean_ = bool [@@ocaml.doc ""]

type nonrec booking_options = {
  auto_decline_conflicting_requests : boolean_ option;
      [@ocaml.doc "The resource's ability to automatically decline any conflicting requests."]
  auto_decline_recurring_requests : boolean_ option;
      [@ocaml.doc "The resource's ability to automatically decline any recurring requests."]
  auto_accept_requests : boolean_ option;
      [@ocaml.doc
        "The resource's ability to automatically reply to requests. If disabled, delegates must be \
         associated to the resource."]
}
[@@ocaml.doc
  "At least one delegate must be associated to the resource to disable automatic replies from the \
   resource."]

type nonrec new_resource_description = string [@@ocaml.doc ""]

type nonrec resource_type = EQUIPMENT [@ocaml.doc ""] | ROOM [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec update_resource_request = {
  hidden_from_global_address_list : boolean_object option;
      [@ocaml.doc "If enabled, the resource is hidden from the global address list."]
  type_ : resource_type option; [@ocaml.doc "Updates the resource type."]
  description : new_resource_description option; [@ocaml.doc "Updates the resource description."]
  booking_options : booking_options option;
      [@ocaml.doc "The resource's booking options to be updated."]
  name : resource_name option; [@ocaml.doc "The name of the resource to be updated."]
  resource_id : entity_identifier;
      [@ocaml.doc
        "The identifier of the resource to be updated.\n\n\
        \ The identifier can accept {i ResourceId}, {i Resourcename}, or {i email}. The following \
         identity formats are available:\n\n\
        \ \n\
         {ul {- Resource ID: r-0123456789a0123456789b0123456789} {- Email address: \
         resource\\@domain.tld} {- Resource name: resource}}"]
  organization_id : organization_id;
      [@ocaml.doc
        "The identifier associated with the organization for which the resource is updated."]
}
[@@ocaml.doc ""]

type nonrec update_primary_email_address_response = unit [@@ocaml.doc ""]

type nonrec email_address = string [@@ocaml.doc ""]

type nonrec update_primary_email_address_request = {
  email : email_address; [@ocaml.doc "The value of the email to be updated as primary."]
  entity_id : entity_identifier;
      [@ocaml.doc
        "The user, group, or resource to update.\n\n\
        \ The identifier can accept {i UseriD, ResourceId, or GroupId}, {i Username, Resourcename, \
         or Groupname}, or {i email}. The following identity formats are available:\n\n\
        \ \n\
         {ul {- Entity ID: 12345678-1234-1234-1234-123456789012, \
         r-0123456789a0123456789b0123456789, or S-1-1-12-1234567890-123456789-123456789-1234} {- \
         Email address: entity\\@domain.tld} {- Entity name: entity}}"]
  organization_id : organization_id;
      [@ocaml.doc "The organization that contains the user, group, or resource to update."]
}
[@@ocaml.doc ""]

type nonrec update_mobile_device_access_rule_response = unit [@@ocaml.doc ""]

type nonrec mobile_device_access_rule_id = string [@@ocaml.doc ""]

type nonrec mobile_device_access_rule_name = string [@@ocaml.doc ""]

type nonrec mobile_device_access_rule_description = string [@@ocaml.doc ""]

type nonrec mobile_device_access_rule_effect = DENY [@ocaml.doc ""] | ALLOW [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec device_type = string [@@ocaml.doc ""]

type nonrec device_type_list = device_type list [@@ocaml.doc ""]

type nonrec device_model = string [@@ocaml.doc ""]

type nonrec device_model_list = device_model list [@@ocaml.doc ""]

type nonrec device_operating_system = string [@@ocaml.doc ""]

type nonrec device_operating_system_list = device_operating_system list [@@ocaml.doc ""]

type nonrec device_user_agent = string [@@ocaml.doc ""]

type nonrec device_user_agent_list = device_user_agent list [@@ocaml.doc ""]

type nonrec update_mobile_device_access_rule_request = {
  not_device_user_agents : device_user_agent_list option;
      [@ocaml.doc
        "User agents that the updated rule {b will not} match. All other user agents will match."]
  device_user_agents : device_user_agent_list option;
      [@ocaml.doc "User agents that the updated rule will match."]
  not_device_operating_systems : device_operating_system_list option;
      [@ocaml.doc
        "Device operating systems that the updated rule {b will not} match. All other device \
         operating systems will match."]
  device_operating_systems : device_operating_system_list option;
      [@ocaml.doc "Device operating systems that the updated rule will match."]
  not_device_models : device_model_list option;
      [@ocaml.doc
        "Device models that the updated rule {b will not} match. All other device models will \
         match."]
  device_models : device_model_list option;
      [@ocaml.doc "Device models that the updated rule will match."]
  not_device_types : device_type_list option;
      [@ocaml.doc
        "Device types that the updated rule {b will not} match. All other device types will match."]
  device_types : device_type_list option;
      [@ocaml.doc "Device types that the updated rule will match."]
  effect_ : mobile_device_access_rule_effect;
      [@ocaml.doc "The effect of the rule when it matches. Allowed values are [ALLOW] or [DENY]."]
  description : mobile_device_access_rule_description option;
      [@ocaml.doc "The updated rule description."]
  name : mobile_device_access_rule_name; [@ocaml.doc "The updated rule name."]
  mobile_device_access_rule_id : mobile_device_access_rule_id;
      [@ocaml.doc "The identifier of the rule to be updated."]
  organization_id : organization_id;
      [@ocaml.doc "The WorkMail organization under which the rule will be updated."]
}
[@@ocaml.doc ""]

type nonrec update_mailbox_quota_response = unit [@@ocaml.doc ""]

type nonrec mailbox_quota = int [@@ocaml.doc ""]

type nonrec update_mailbox_quota_request = {
  mailbox_quota : mailbox_quota;
      [@ocaml.doc "The updated mailbox quota, in MB, for the specified user."]
  user_id : entity_identifier;
      [@ocaml.doc
        "The identifer for the user for whom to update the mailbox quota.\n\n\
        \ The identifier can be the {i UserId}, {i Username}, or {i email}. The following identity \
         formats are available:\n\n\
        \ \n\
         {ul {- User ID: 12345678-1234-1234-1234-123456789012 or \
         S-1-1-12-1234567890-123456789-123456789-1234} {- Email address: user\\@domain.tld} {- \
         User name: user}}"]
  organization_id : organization_id;
      [@ocaml.doc
        "The identifier for the organization that contains the user for whom to update the mailbox \
         quota."]
}
[@@ocaml.doc ""]

type nonrec resource_not_found_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc "The resource cannot be found."]

type nonrec limit_exceeded_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc "The request exceeds the limit of the resource."]

type nonrec update_impersonation_role_response = unit [@@ocaml.doc ""]

type nonrec impersonation_role_id = string [@@ocaml.doc ""]

type nonrec impersonation_role_name = string [@@ocaml.doc ""]

type nonrec impersonation_role_type = READ_ONLY [@ocaml.doc ""] | FULL_ACCESS [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec impersonation_role_description = string [@@ocaml.doc ""]

type nonrec impersonation_rule_id = string [@@ocaml.doc ""]

type nonrec impersonation_rule_name = string [@@ocaml.doc ""]

type nonrec impersonation_rule_description = string [@@ocaml.doc ""]

type nonrec access_effect = DENY [@ocaml.doc ""] | ALLOW [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec target_users = entity_identifier list [@@ocaml.doc ""]

type nonrec impersonation_rule = {
  not_target_users : target_users option;
      [@ocaml.doc "A list of user IDs that don't match the rule."]
  target_users : target_users option; [@ocaml.doc "A list of user IDs that match the rule."]
  effect_ : access_effect;
      [@ocaml.doc
        "The effect of the rule when it matches the input. Allowed effect values are [ALLOW] or \
         [DENY]."]
  description : impersonation_rule_description option; [@ocaml.doc "The rule description."]
  name : impersonation_rule_name option; [@ocaml.doc "The rule name."]
  impersonation_rule_id : impersonation_rule_id; [@ocaml.doc "The identifier of the rule."]
}
[@@ocaml.doc "The rules for the given impersonation role."]

type nonrec impersonation_rule_list = impersonation_rule list [@@ocaml.doc ""]

type nonrec update_impersonation_role_request = {
  rules : impersonation_rule_list; [@ocaml.doc "The updated list of rules."]
  description : impersonation_role_description option;
      [@ocaml.doc "The updated impersonation role description."]
  type_ : impersonation_role_type; [@ocaml.doc "The updated impersonation role type."]
  name : impersonation_role_name; [@ocaml.doc "The updated impersonation role name."]
  impersonation_role_id : impersonation_role_id;
      [@ocaml.doc "The ID of the impersonation role to update."]
  organization_id : organization_id;
      [@ocaml.doc "The WorkMail organization that contains the impersonation role to update."]
}
[@@ocaml.doc ""]

type nonrec update_group_response = unit [@@ocaml.doc ""]

type nonrec update_group_request = {
  hidden_from_global_address_list : boolean_object option;
      [@ocaml.doc "If enabled, the group is hidden from the global address list."]
  group_id : entity_identifier;
      [@ocaml.doc
        "The identifier for the group to be updated.\n\n\
        \ The identifier can accept {i GroupId}, {i Groupname}, or {i email}. The following \
         identity formats are available:\n\n\
        \ \n\
         {ul {- Group ID: 12345678-1234-1234-1234-123456789012 or \
         S-1-1-12-1234567890-123456789-123456789-1234} {- Email address: group\\@domain.tld} {- \
         Group name: group}}"]
  organization_id : organization_id;
      [@ocaml.doc "The identifier for the organization under which the group exists."]
}
[@@ocaml.doc ""]

type nonrec update_default_mail_domain_response = unit [@@ocaml.doc ""]

type nonrec work_mail_domain_name = string [@@ocaml.doc ""]

type nonrec update_default_mail_domain_request = {
  domain_name : work_mail_domain_name;
      [@ocaml.doc "The domain name that will become the default domain."]
  organization_id : organization_id;
      [@ocaml.doc "The WorkMail organization for which to list domains."]
}
[@@ocaml.doc ""]

type nonrec update_availability_configuration_response = unit [@@ocaml.doc ""]

type nonrec domain_name = string [@@ocaml.doc ""]

type nonrec url = string [@@ocaml.doc ""]

type nonrec external_user_name = string [@@ocaml.doc ""]

type nonrec password = string [@@ocaml.doc ""]

type nonrec ews_availability_provider = {
  ews_password : password; [@ocaml.doc "The password used to authenticate the remote EWS server."]
  ews_username : external_user_name;
      [@ocaml.doc "The username used to authenticate the remote EWS server."]
  ews_endpoint : url; [@ocaml.doc "The endpoint of the remote EWS server."]
}
[@@ocaml.doc
  "Describes an EWS based availability provider. This is only used as input to the service."]

type nonrec lambda_arn = string [@@ocaml.doc ""]

type nonrec lambda_availability_provider = {
  lambda_arn : lambda_arn;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the Lambda that acts as the availability provider."]
}
[@@ocaml.doc "Describes a Lambda based availability provider."]

type nonrec update_availability_configuration_request = {
  lambda_provider : lambda_availability_provider option;
      [@ocaml.doc
        "The Lambda availability provider definition. The request must contain exactly one \
         provider definition, either \
         {!type-update_availability_configuration_request.ews_provider} or \
         {!type-update_availability_configuration_request.lambda_provider}. The previously stored \
         provider will be overridden by the one provided."]
  ews_provider : ews_availability_provider option;
      [@ocaml.doc
        "The EWS availability provider definition. The request must contain exactly one provider \
         definition, either {!type-update_availability_configuration_request.ews_provider} or \
         {!type-update_availability_configuration_request.lambda_provider}. The previously stored \
         provider will be overridden by the one provided."]
  domain_name : domain_name;
      [@ocaml.doc "The domain to which the provider applies the availability configuration."]
  organization_id : organization_id;
      [@ocaml.doc
        "The WorkMail organization for which the {!type-availability_configuration} will be \
         updated."]
}
[@@ocaml.doc ""]

type nonrec untag_resource_response = unit [@@ocaml.doc ""]

type nonrec amazon_resource_name = string [@@ocaml.doc ""]

type nonrec tag_key = string [@@ocaml.doc ""]

type nonrec tag_key_list = tag_key list [@@ocaml.doc ""]

type nonrec untag_resource_request = {
  tag_keys : tag_key_list; [@ocaml.doc "The tag keys."]
  resource_ar_n : amazon_resource_name; [@ocaml.doc "The resource ARN."]
}
[@@ocaml.doc ""]

type nonrec test_availability_configuration_response = {
  failure_reason : string_ option;
      [@ocaml.doc
        "String containing the reason for a failed test if \
         {!type-test_availability_configuration_response.test_passed} is false."]
  test_passed : boolean_ option; [@ocaml.doc "Boolean indicating whether the test passed or failed."]
}
[@@ocaml.doc ""]

type nonrec test_availability_configuration_request = {
  lambda_provider : lambda_availability_provider option; [@ocaml.doc ""]
  ews_provider : ews_availability_provider option; [@ocaml.doc ""]
  domain_name : domain_name option;
      [@ocaml.doc
        "The domain to which the provider applies. If this field is provided, a stored \
         availability provider associated to this domain name will be tested."]
  organization_id : organization_id;
      [@ocaml.doc "The WorkMail organization where the availability provider will be tested."]
}
[@@ocaml.doc ""]

type nonrec too_many_tags_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc "The resource can have up to 50 user-applied tags."]

type nonrec tag_resource_response = unit [@@ocaml.doc ""]

type nonrec tag_value = string [@@ocaml.doc ""]

type nonrec tag = {
  value : tag_value; [@ocaml.doc "The value of the tag."]
  key : tag_key; [@ocaml.doc "The key of the tag."]
}
[@@ocaml.doc "Describes a tag applied to a resource."]

type nonrec tag_list = tag list [@@ocaml.doc ""]

type nonrec tag_resource_request = {
  tags : tag_list; [@ocaml.doc "The tag key-value pairs."]
  resource_ar_n : amazon_resource_name; [@ocaml.doc "The resource ARN."]
}
[@@ocaml.doc ""]

type nonrec mailbox_export_job_id = string [@@ocaml.doc ""]

type nonrec start_mailbox_export_job_response = {
  job_id : mailbox_export_job_id option; [@ocaml.doc "The job ID."]
}
[@@ocaml.doc ""]

type nonrec idempotency_client_token = string [@@ocaml.doc ""]

type nonrec description = string [@@ocaml.doc ""]

type nonrec role_arn = string [@@ocaml.doc ""]

type nonrec kms_key_arn = string [@@ocaml.doc ""]

type nonrec s3_bucket_name = string [@@ocaml.doc ""]

type nonrec s3_object_key = string [@@ocaml.doc ""]

type nonrec start_mailbox_export_job_request = {
  s3_prefix : s3_object_key; [@ocaml.doc "The S3 bucket prefix."]
  s3_bucket_name : s3_bucket_name; [@ocaml.doc "The name of the S3 bucket."]
  kms_key_arn : kms_key_arn;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the symmetric AWS Key Management Service (AWS KMS) key \
         that encrypts the exported mailbox content."]
  role_arn : role_arn;
      [@ocaml.doc
        "The ARN of the AWS Identity and Access Management (IAM) role that grants write permission \
         to the S3 bucket."]
  description : description option; [@ocaml.doc "The mailbox export job description."]
  entity_id : entity_identifier;
      [@ocaml.doc
        "The identifier of the user or resource associated with the mailbox.\n\n\
        \ The identifier can accept {i UserId or ResourceId}, {i Username or Resourcename}, or {i \
         email}. The following identity formats are available:\n\n\
        \ \n\
         {ul {- Entity ID: 12345678-1234-1234-1234-123456789012, \
         r-0123456789a0123456789b0123456789 , or S-1-1-12-1234567890-123456789-123456789-1234} {- \
         Email address: entity\\@domain.tld} {- Entity name: entity}}"]
  organization_id : organization_id; [@ocaml.doc "The identifier associated with the organization."]
  client_token : idempotency_client_token;
      [@ocaml.doc "The idempotency token for the client request."]
}
[@@ocaml.doc ""]

type nonrec invalid_password_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc
  "The supplied password doesn't match the minimum security constraints, such as length or use of \
   special characters."]

type nonrec reset_password_response = unit [@@ocaml.doc ""]

type nonrec work_mail_identifier = string [@@ocaml.doc ""]

type nonrec reset_password_request = {
  password : password; [@ocaml.doc "The new password for the user."]
  user_id : work_mail_identifier;
      [@ocaml.doc "The identifier of the user for whom the password is reset."]
  organization_id : organization_id;
      [@ocaml.doc
        "The identifier of the organization that contains the user for which the password is reset."]
}
[@@ocaml.doc ""]

type nonrec entity_already_registered_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc "The user, group, or resource that you're trying to register is already registered."]

type nonrec register_to_work_mail_response = unit [@@ocaml.doc ""]

type nonrec register_to_work_mail_request = {
  email : email_address; [@ocaml.doc "The email for the user, group, or resource to be updated."]
  entity_id : entity_identifier;
      [@ocaml.doc
        "The identifier for the user, group, or resource to be updated.\n\n\
        \ The identifier can accept {i UserId, ResourceId, or GroupId}, or {i Username, \
         Resourcename, or Groupname}. The following identity formats are available:\n\n\
        \ \n\
         {ul {- Entity ID: 12345678-1234-1234-1234-123456789012, \
         r-0123456789a0123456789b0123456789, or S-1-1-12-1234567890-123456789-123456789-1234} {- \
         Entity name: entity}}"]
  organization_id : organization_id;
      [@ocaml.doc
        "The identifier for the organization under which the user, group, or resource exists."]
}
[@@ocaml.doc ""]

type nonrec mail_domain_in_use_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc
  "The domain you're trying to change is in use by another user or organization in your account. \
   See the error message for details."]

type nonrec register_mail_domain_response = unit [@@ocaml.doc ""]

type nonrec register_mail_domain_request = {
  domain_name : work_mail_domain_name;
      [@ocaml.doc "The name of the mail domain to create in WorkMail and SES."]
  organization_id : organization_id;
      [@ocaml.doc "The WorkMail organization under which you're creating the domain."]
  client_token : idempotency_client_token option;
      [@ocaml.doc "Idempotency token used when retrying requests."]
}
[@@ocaml.doc ""]

type nonrec put_retention_policy_response = unit [@@ocaml.doc ""]

type nonrec short_string = string [@@ocaml.doc ""]

type nonrec policy_description = string [@@ocaml.doc ""]

type nonrec folder_name =
  | JUNK_EMAIL [@ocaml.doc ""]
  | DRAFTS [@ocaml.doc ""]
  | SENT_ITEMS [@ocaml.doc ""]
  | DELETED_ITEMS [@ocaml.doc ""]
  | INBOX [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec retention_action =
  | PERMANENTLY_DELETE [@ocaml.doc ""]
  | DELETE [@ocaml.doc ""]
  | NONE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec retention_period = int [@@ocaml.doc ""]

type nonrec folder_configuration = {
  period : retention_period option;
      [@ocaml.doc "The number of days for which the folder-configuration action applies."]
  action : retention_action;
      [@ocaml.doc
        "The action to take on the folder contents at the end of the folder configuration period."]
  name : folder_name; [@ocaml.doc "The folder name."]
}
[@@ocaml.doc "The configuration applied to an organization's folders by its retention policy."]

type nonrec folder_configurations = folder_configuration list [@@ocaml.doc ""]

type nonrec put_retention_policy_request = {
  folder_configurations : folder_configurations;
      [@ocaml.doc "The retention policy folder configurations."]
  description : policy_description option; [@ocaml.doc "The retention policy description."]
  name : short_string; [@ocaml.doc "The retention policy name."]
  id : short_string option; [@ocaml.doc "The retention policy ID."]
  organization_id : organization_id; [@ocaml.doc "The organization ID."]
}
[@@ocaml.doc ""]

type nonrec put_mobile_device_access_override_response = unit [@@ocaml.doc ""]

type nonrec device_id = string [@@ocaml.doc ""]

type nonrec put_mobile_device_access_override_request = {
  description : mobile_device_access_rule_description option;
      [@ocaml.doc "A description of the override."]
  effect_ : mobile_device_access_rule_effect;
      [@ocaml.doc "The effect of the override, [ALLOW] or [DENY]."]
  device_id : device_id;
      [@ocaml.doc
        "The mobile device for which you create the override. \
         {!type-put_mobile_device_access_override_request.device_id} is case insensitive."]
  user_id : entity_identifier;
      [@ocaml.doc
        "The WorkMail user for which you create the override. Accepts the following types of user \
         identities:\n\n\
        \ \n\
         {ul {- User ID: [12345678-1234-1234-1234-123456789012] or \
         [S-1-1-12-1234567890-123456789-123456789-1234]} {- Email address: [user@domain.tld]} {- \
         User name: [user]}}"]
  organization_id : organization_id;
      [@ocaml.doc "Identifies the WorkMail organization for which you create the override."]
}
[@@ocaml.doc ""]

type nonrec put_mailbox_permissions_response = unit [@@ocaml.doc ""]

type nonrec permission_type =
  | SEND_ON_BEHALF [@ocaml.doc ""]
  | SEND_AS [@ocaml.doc ""]
  | FULL_ACCESS [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec permission_values = permission_type list [@@ocaml.doc ""]

type nonrec put_mailbox_permissions_request = {
  permission_values : permission_values;
      [@ocaml.doc
        "The permissions granted to the grantee. SEND_AS allows the grantee to send email as the \
         owner of the mailbox (the grantee is not mentioned on these emails). SEND_ON_BEHALF \
         allows the grantee to send email on behalf of the owner of the mailbox (the grantee is \
         not mentioned as the physical sender of these emails). FULL_ACCESS allows the grantee \
         full access to the mailbox, irrespective of other folder-level permissions set on the \
         mailbox."]
  grantee_id : entity_identifier;
      [@ocaml.doc
        "The identifier of the user, group, or resource to which to grant the permissions.\n\n\
        \ The identifier can be {i UserId, ResourceID, or Group Id}, {i Username, Resourcename, or \
         Groupname}, or {i email}.\n\n\
        \ \n\
         {ul {- Grantee ID: 12345678-1234-1234-1234-123456789012, \
         r-0123456789a0123456789b0123456789, or S-1-1-12-1234567890-123456789-123456789-1234} {- \
         Email address: grantee\\@domain.tld} {- Grantee name: grantee}}"]
  entity_id : entity_identifier;
      [@ocaml.doc
        "The identifier of the user or resource for which to update mailbox permissions.\n\n\
        \ The identifier can be {i UserId, ResourceID, or Group Id}, {i Username, Resourcename, or \
         Groupname}, or {i email}.\n\n\
        \ \n\
         {ul {- Entity ID: 12345678-1234-1234-1234-123456789012, \
         r-0123456789a0123456789b0123456789, or S-1-1-12-1234567890-123456789-123456789-1234} {- \
         Email address: entity\\@domain.tld} {- Entity name: entity}}"]
  organization_id : organization_id;
      [@ocaml.doc
        "The identifier of the organization under which the user, group, or resource exists."]
}
[@@ocaml.doc ""]

type nonrec put_inbound_dmarc_settings_response = unit [@@ocaml.doc ""]

type nonrec put_inbound_dmarc_settings_request = {
  enforced : boolean_object; [@ocaml.doc "Enforces or suspends a policy after it's applied."]
  organization_id : organization_id;
      [@ocaml.doc "The ID of the organization that you are applying the DMARC policy to."]
}
[@@ocaml.doc ""]

type nonrec put_identity_provider_configuration_response = unit [@@ocaml.doc ""]

type nonrec identity_provider_authentication_mode =
  | IDENTITY_PROVIDER_AND_DIRECTORY [@ocaml.doc ""]
  | IDENTITY_PROVIDER_ONLY [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec instance_arn = string [@@ocaml.doc ""]

type nonrec application_arn = string [@@ocaml.doc ""]

type nonrec identity_center_configuration = {
  application_arn : application_arn;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of IAMIdentity Center Application for WorkMail. Must be \
         created by the WorkMail API, see CreateIdentityCenterApplication."]
  instance_arn : instance_arn;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the of IAM Identity Center instance. Must be in the \
         same AWS account and region as WorkMail organization."]
}
[@@ocaml.doc "The IAM Identity Center configuration."]

type nonrec personal_access_token_configuration_status =
  | INACTIVE [@ocaml.doc ""]
  | ACTIVE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec personal_access_token_lifetime_in_days = int [@@ocaml.doc ""]

type nonrec personal_access_token_configuration = {
  lifetime_in_days : personal_access_token_lifetime_in_days option;
      [@ocaml.doc "The validity of the Personal Access Token status in days."]
  status : personal_access_token_configuration_status;
      [@ocaml.doc
        "The status of the Personal Access Token allowed for the organization. \n\n\
        \ \n\
         {ul {- {i Active} - Mailbox users can login to the web application and choose {i \
         Settings} to see the new {i Personal Access Tokens} page to create and delete the \
         Personal Access Tokens. Mailbox users can use the Personal Access Tokens to set up \
         mailbox connection from desktop or mobile email clients.} {- {i Inactive} - Personal \
         Access Tokens are disabled for your organization. Mailbox users can\226\128\153t create, \
         list, or delete Personal Access Tokens and can\226\128\153t use them to connect to their \
         mailboxes from desktop or mobile email clients.}}"]
}
[@@ocaml.doc "Displays the Personal Access Token status."]

type nonrec put_identity_provider_configuration_request = {
  personal_access_token_configuration : personal_access_token_configuration;
      [@ocaml.doc "The details of the Personal Access Token configuration."]
  identity_center_configuration : identity_center_configuration;
      [@ocaml.doc "The details of the IAM Identity Center configuration."]
  authentication_mode : identity_provider_authentication_mode;
      [@ocaml.doc "The authentication mode used in WorkMail."]
  organization_id : organization_id; [@ocaml.doc "The ID of the WorkMail Organization."]
}
[@@ocaml.doc ""]

type nonrec put_email_monitoring_configuration_response = unit [@@ocaml.doc ""]

type nonrec log_group_arn = string [@@ocaml.doc ""]

type nonrec put_email_monitoring_configuration_request = {
  log_group_arn : log_group_arn;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the CloudWatch Log group associated with the email \
         monitoring configuration."]
  role_arn : role_arn option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the IAM Role associated with the email monitoring \
         configuration. If absent, the IAM Role Arn of AWSServiceRoleForAmazonWorkMailEvents will \
         be used."]
  organization_id : organization_id;
      [@ocaml.doc "The ID of the organization for which the email monitoring configuration is set."]
}
[@@ocaml.doc ""]

type nonrec put_access_control_rule_response = unit [@@ocaml.doc ""]

type nonrec access_control_rule_name = string [@@ocaml.doc ""]

type nonrec access_control_rule_effect = DENY [@ocaml.doc ""] | ALLOW [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec access_control_rule_description = string [@@ocaml.doc ""]

type nonrec ip_range = string [@@ocaml.doc ""]

type nonrec ip_range_list = ip_range list [@@ocaml.doc ""]

type nonrec access_control_rule_action = string [@@ocaml.doc ""]

type nonrec actions_list = access_control_rule_action list [@@ocaml.doc ""]

type nonrec user_id_list = work_mail_identifier list [@@ocaml.doc ""]

type nonrec impersonation_role_id_list = impersonation_role_id list [@@ocaml.doc ""]

type nonrec put_access_control_rule_request = {
  not_impersonation_role_ids : impersonation_role_id_list option;
      [@ocaml.doc "Impersonation role IDs to exclude from the rule."]
  impersonation_role_ids : impersonation_role_id_list option;
      [@ocaml.doc "Impersonation role IDs to include in the rule."]
  organization_id : organization_id; [@ocaml.doc "The identifier of the organization."]
  not_user_ids : user_id_list option; [@ocaml.doc "User IDs to exclude from the rule."]
  user_ids : user_id_list option; [@ocaml.doc "User IDs to include in the rule."]
  not_actions : actions_list option;
      [@ocaml.doc
        "Access protocol actions to exclude from the rule. Valid values include [ActiveSync], \
         [AutoDiscover], [EWS], [IMAP], [SMTP], [WindowsOutlook], and [WebMail]."]
  actions : actions_list option;
      [@ocaml.doc
        "Access protocol actions to include in the rule. Valid values include [ActiveSync], \
         [AutoDiscover], [EWS], [IMAP], [SMTP], [WindowsOutlook], and [WebMail]."]
  not_ip_ranges : ip_range_list option; [@ocaml.doc "IPv4 CIDR ranges to exclude from the rule."]
  ip_ranges : ip_range_list option; [@ocaml.doc "IPv4 CIDR ranges to include in the rule."]
  description : access_control_rule_description; [@ocaml.doc "The rule description."]
  effect_ : access_control_rule_effect; [@ocaml.doc "The rule effect."]
  name : access_control_rule_name; [@ocaml.doc "The rule name."]
}
[@@ocaml.doc ""]

type nonrec user_name = string [@@ocaml.doc ""]

type nonrec entity_state =
  | DELETED [@ocaml.doc ""]
  | DISABLED [@ocaml.doc ""]
  | ENABLED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec timestamp = Smaws_Lib.CoreTypes.Timestamp.t [@@ocaml.doc ""]

type nonrec identity_provider_user_id = string [@@ocaml.doc ""]

type nonrec identity_provider_identity_store_id = string [@@ocaml.doc ""]

type nonrec user = {
  identity_provider_identity_store_id : identity_provider_identity_store_id option;
      [@ocaml.doc
        "Identity store ID from the IAM Identity Center. If this parameter is empty it will be \
         updated automatically when the user logs in for the first time to the mailbox associated \
         with WorkMail."]
  identity_provider_user_id : identity_provider_user_id option;
      [@ocaml.doc
        "User ID from the IAM Identity Center. If this parameter is empty it will be updated \
         automatically when the user logs in for the first time to the mailbox associated with \
         WorkMail."]
  disabled_date : timestamp option;
      [@ocaml.doc "The date indicating when the user was disabled from WorkMail use."]
  enabled_date : timestamp option;
      [@ocaml.doc "The date indicating when the user was enabled for WorkMail use."]
  user_role : user_role option; [@ocaml.doc "The role of the user."]
  state : entity_state option;
      [@ocaml.doc "The state of the user, which can be ENABLED, DISABLED, or DELETED."]
  display_name : string_ option; [@ocaml.doc "The display name of the user."]
  name : user_name option; [@ocaml.doc "The name of the user."]
  email : email_address option; [@ocaml.doc "The email of the user."]
  id : work_mail_identifier option; [@ocaml.doc "The identifier of the user."]
}
[@@ocaml.doc "The representation of an WorkMail user."]

type nonrec users = user list [@@ocaml.doc ""]

type nonrec next_token = string [@@ocaml.doc ""]

type nonrec list_users_response = {
  next_token : next_token option;
      [@ocaml.doc
        "The token to use to retrieve the next page of results. This value is `null` when there \
         are no more results to return."]
  users : users option; [@ocaml.doc "The overview of users for an organization."]
}
[@@ocaml.doc ""]

type nonrec max_results = int [@@ocaml.doc ""]

type nonrec identity_provider_user_id_prefix = string [@@ocaml.doc ""]

type nonrec list_users_filters = {
  identity_provider_user_id_prefix : identity_provider_user_id_prefix option;
      [@ocaml.doc "Filters only users with the ID from the IAM Identity Center."]
  state : entity_state option; [@ocaml.doc "Filters only users with the provided state."]
  primary_email_prefix : string_ option;
      [@ocaml.doc "Filters only users with the provided email prefix."]
  display_name_prefix : user_attribute option;
      [@ocaml.doc "Filters only users with the provided display name prefix."]
  username_prefix : string_ option;
      [@ocaml.doc "Filters only users with the provided username prefix."]
}
[@@ocaml.doc
  "Filtering options for {i ListUsers} operation. This is only used as input to Operation."]

type nonrec list_users_request = {
  filters : list_users_filters option;
      [@ocaml.doc
        "Limit the user search results based on the filter criteria. You can only use one filter \
         per request."]
  max_results : max_results option;
      [@ocaml.doc "The maximum number of results to return in a single call."]
  next_token : next_token option;
      [@ocaml.doc
        "The token to use to retrieve the next page of results. The first call does not contain \
         any tokens."]
  organization_id : organization_id;
      [@ocaml.doc "The identifier for the organization under which the users exist."]
}
[@@ocaml.doc ""]

type nonrec list_tags_for_resource_response = {
  tags : tag_list option; [@ocaml.doc "A list of tag key-value pairs."]
}
[@@ocaml.doc ""]

type nonrec list_tags_for_resource_request = {
  resource_ar_n : amazon_resource_name; [@ocaml.doc "The resource ARN."]
}
[@@ocaml.doc ""]

type nonrec resource_description = string [@@ocaml.doc ""]

type nonrec resource = {
  description : resource_description option; [@ocaml.doc "Resource description."]
  disabled_date : timestamp option;
      [@ocaml.doc "The date indicating when the resource was disabled from WorkMail use."]
  enabled_date : timestamp option;
      [@ocaml.doc "The date indicating when the resource was enabled for WorkMail use."]
  state : entity_state option;
      [@ocaml.doc "The state of the resource, which can be ENABLED, DISABLED, or DELETED."]
  type_ : resource_type option; [@ocaml.doc "The type of the resource: equipment or room."]
  name : resource_name option; [@ocaml.doc "The name of the resource."]
  email : email_address option; [@ocaml.doc "The email of the resource."]
  id : work_mail_identifier option; [@ocaml.doc "The identifier of the resource."]
}
[@@ocaml.doc "The representation of a resource."]

type nonrec resources = resource list [@@ocaml.doc ""]

type nonrec list_resources_response = {
  next_token : next_token option;
      [@ocaml.doc
        "The token used to paginate through all the organization's resources. While results are \
         still available, it has an associated value. When the last page is reached, the token is \
         empty."]
  resources : resources option;
      [@ocaml.doc "One page of the organization's resource representation."]
}
[@@ocaml.doc ""]

type nonrec list_resources_filters = {
  state : entity_state option; [@ocaml.doc "Filters only resource with the provided state."]
  primary_email_prefix : string_ option;
      [@ocaml.doc "Filters only resource with the provided primary email prefix."]
  name_prefix : string_ option;
      [@ocaml.doc "Filters only resource that start with the entered name prefix ."]
}
[@@ocaml.doc
  "Filtering options for {i ListResources} operation. This is only used as input to Operation."]

type nonrec list_resources_request = {
  filters : list_resources_filters option;
      [@ocaml.doc
        "Limit the resource search results based on the filter criteria. You can only use one \
         filter per request."]
  max_results : max_results option;
      [@ocaml.doc "The maximum number of results to return in a single call."]
  next_token : next_token option;
      [@ocaml.doc
        "The token to use to retrieve the next page of results. The first call does not contain \
         any tokens."]
  organization_id : organization_id;
      [@ocaml.doc "The identifier for the organization under which the resources exist."]
}
[@@ocaml.doc ""]

type nonrec member_type = USER [@ocaml.doc ""] | GROUP [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec delegate = {
  type_ : member_type; [@ocaml.doc "The type of the delegate: user or group."]
  id : string_;
      [@ocaml.doc "The identifier for the user or group associated as the resource's delegate."]
}
[@@ocaml.doc
  "The name of the attribute, which is one of the values defined in the UserAttribute enumeration."]

type nonrec resource_delegates = delegate list [@@ocaml.doc ""]

type nonrec list_resource_delegates_response = {
  next_token : next_token option;
      [@ocaml.doc
        "The token used to paginate through the delegates associated with a resource. While \
         results are still available, it has an associated value. When the last page is reached, \
         the token is empty."]
  delegates : resource_delegates option; [@ocaml.doc "One page of the resource's delegates."]
}
[@@ocaml.doc ""]

type nonrec list_resource_delegates_request = {
  max_results : max_results option; [@ocaml.doc "The number of maximum results in a page."]
  next_token : next_token option;
      [@ocaml.doc "The token used to paginate through the delegates associated with a resource."]
  resource_id : entity_identifier;
      [@ocaml.doc
        "The identifier for the resource whose delegates are listed.\n\n\
        \ The identifier can accept {i ResourceId}, {i Resourcename}, or {i email}. The following \
         identity formats are available:\n\n\
        \ \n\
         {ul {- Resource ID: r-0123456789a0123456789b0123456789} {- Email address: \
         resource\\@domain.tld} {- Resource name: resource}}"]
  organization_id : organization_id;
      [@ocaml.doc
        "The identifier for the organization that contains the resource for which delegates are \
         listed."]
}
[@@ocaml.doc ""]

type nonrec personal_access_token_id = string [@@ocaml.doc ""]

type nonrec personal_access_token_name = string [@@ocaml.doc ""]

type nonrec personal_access_token_scope = string [@@ocaml.doc ""]

type nonrec personal_access_token_scope_list = personal_access_token_scope list [@@ocaml.doc ""]

type nonrec personal_access_token_summary = {
  scopes : personal_access_token_scope_list option;
      [@ocaml.doc "Lists all the Personal Access Token permissions for a mailbox."]
  expires_time : timestamp option;
      [@ocaml.doc "The date when the Personal Access Token will expire."]
  date_last_used : timestamp option;
      [@ocaml.doc "The date when the Personal Access Token was last used."]
  date_created : timestamp option;
      [@ocaml.doc "The date when the Personal Access Token was created."]
  name : personal_access_token_name option; [@ocaml.doc "The name of the Personal Access Token."]
  user_id : work_mail_identifier option;
      [@ocaml.doc "The user ID of the WorkMail user associated with the Personal Access Token."]
  personal_access_token_id : personal_access_token_id option;
      [@ocaml.doc "The ID of the Personal Access Token."]
}
[@@ocaml.doc "The summary of the Personal Access Token."]

type nonrec personal_access_token_summary_list = personal_access_token_summary list [@@ocaml.doc ""]

type nonrec list_personal_access_tokens_response = {
  personal_access_token_summaries : personal_access_token_summary_list option;
      [@ocaml.doc
        "Lists all the personal tokens in an organization or user, if user ID is provided."]
  next_token : next_token option;
      [@ocaml.doc "The token from the previous response to query the next page."]
}
[@@ocaml.doc ""]

type nonrec list_personal_access_tokens_request = {
  max_results : max_results option;
      [@ocaml.doc "The maximum amount of items that should be returned in a response."]
  next_token : next_token option;
      [@ocaml.doc "The token from the previous response to query the next page."]
  user_id : entity_identifier option; [@ocaml.doc "The WorkMail User ID."]
  organization_id : organization_id; [@ocaml.doc "The Organization ID."]
}
[@@ocaml.doc ""]

type nonrec organization_name = string [@@ocaml.doc ""]

type nonrec organization_summary = {
  state : string_ option; [@ocaml.doc "The state associated with the organization."]
  error_message : string_ option;
      [@ocaml.doc
        "The error message associated with the organization. It is only present if unexpected \
         behavior has occurred with regards to the organization. It provides insight or solutions \
         regarding unexpected behavior."]
  default_mail_domain : domain_name option;
      [@ocaml.doc "The default email domain associated with the organization."]
  alias : organization_name option; [@ocaml.doc "The alias associated with the organization."]
  organization_id : organization_id option;
      [@ocaml.doc "The identifier associated with the organization."]
}
[@@ocaml.doc "The representation of an organization."]

type nonrec organization_summaries = organization_summary list [@@ocaml.doc ""]

type nonrec list_organizations_response = {
  next_token : next_token option;
      [@ocaml.doc
        "The token to use to retrieve the next page of results. The value is \"null\" when there \
         are no more results to return."]
  organization_summaries : organization_summaries option;
      [@ocaml.doc
        "The overview of owned organizations presented as a list of organization summaries."]
}
[@@ocaml.doc ""]

type nonrec list_organizations_request = {
  max_results : max_results option;
      [@ocaml.doc "The maximum number of results to return in a single call."]
  next_token : next_token option;
      [@ocaml.doc
        "The token to use to retrieve the next page of results. The first call does not contain \
         any tokens."]
}
[@@ocaml.doc ""]

type nonrec mobile_device_access_rule = {
  date_modified : timestamp option;
      [@ocaml.doc "The date and time at which an access rule was modified."]
  date_created : timestamp option;
      [@ocaml.doc "The date and time at which an access rule was created."]
  not_device_user_agents : device_user_agent_list option;
      [@ocaml.doc
        "Device user agents that a rule {b will not} match. All other device user agents will \
         match."]
  device_user_agents : device_user_agent_list option;
      [@ocaml.doc "Device user agents that a rule will match."]
  not_device_operating_systems : device_operating_system_list option;
      [@ocaml.doc
        "Device operating systems that a rule {b will not} match. All other device types will \
         match."]
  device_operating_systems : device_operating_system_list option;
      [@ocaml.doc "Device operating systems that a rule will match."]
  not_device_models : device_model_list option;
      [@ocaml.doc
        "Device models that a rule {b will not} match. All other device models will match."]
  device_models : device_model_list option; [@ocaml.doc "Device models that a rule will match."]
  not_device_types : device_type_list option;
      [@ocaml.doc "Device types that a rule {b will not} match. All other device types will match."]
  device_types : device_type_list option; [@ocaml.doc "Device types that a rule will match."]
  effect_ : mobile_device_access_rule_effect option;
      [@ocaml.doc "The effect of the rule when it matches. Allowed values are [ALLOW] or [DENY]."]
  description : mobile_device_access_rule_description option;
      [@ocaml.doc "The description of a mobile access rule."]
  name : mobile_device_access_rule_name option; [@ocaml.doc "The name of a mobile access rule."]
  mobile_device_access_rule_id : mobile_device_access_rule_id option;
      [@ocaml.doc "The ID assigned to a mobile access rule."]
}
[@@ocaml.doc "A rule that controls access to mobile devices for an WorkMail group."]

type nonrec mobile_device_access_rules_list = mobile_device_access_rule list [@@ocaml.doc ""]

type nonrec list_mobile_device_access_rules_response = {
  rules : mobile_device_access_rules_list option;
      [@ocaml.doc
        "The list of mobile device access rules that exist under the specified WorkMail \
         organization."]
}
[@@ocaml.doc ""]

type nonrec list_mobile_device_access_rules_request = {
  organization_id : organization_id;
      [@ocaml.doc "The WorkMail organization for which to list the rules."]
}
[@@ocaml.doc ""]

type nonrec mobile_device_access_override = {
  date_modified : timestamp option; [@ocaml.doc "The date the override was last modified."]
  date_created : timestamp option; [@ocaml.doc "The date the override was first created."]
  description : mobile_device_access_rule_description option;
      [@ocaml.doc "A description of the override."]
  effect_ : mobile_device_access_rule_effect option;
      [@ocaml.doc "The effect of the override, [ALLOW] or [DENY]."]
  device_id : device_id option; [@ocaml.doc "The device to which the override applies."]
  user_id : work_mail_identifier option;
      [@ocaml.doc "The WorkMail user to which the access override applies."]
}
[@@ocaml.doc "The override object."]

type nonrec mobile_device_access_overrides_list = mobile_device_access_override list
[@@ocaml.doc ""]

type nonrec list_mobile_device_access_overrides_response = {
  next_token : next_token option;
      [@ocaml.doc
        "The token to use to retrieve the next page of results. The value is \
         \226\128\156null\226\128\157 when there are no more results to return."]
  overrides : mobile_device_access_overrides_list option;
      [@ocaml.doc
        "The list of mobile device access overrides that exist for the specified WorkMail \
         organization and user."]
}
[@@ocaml.doc ""]

type nonrec list_mobile_device_access_overrides_request = {
  max_results : max_results option;
      [@ocaml.doc "The maximum number of results to return in a single call."]
  next_token : next_token option;
      [@ocaml.doc
        "The token to use to retrieve the next page of results. The first call does not require a \
         token."]
  device_id : device_id option;
      [@ocaml.doc "The mobile device to which the access override applies."]
  user_id : entity_identifier option;
      [@ocaml.doc
        "The WorkMail user under which you list the mobile device access overrides. Accepts the \
         following types of user identities:\n\n\
        \ \n\
         {ul {- User ID: [12345678-1234-1234-1234-123456789012] or \
         [S-1-1-12-1234567890-123456789-123456789-1234]} {- Email address: [user@domain.tld]} {- \
         User name: [user]}}"]
  organization_id : organization_id;
      [@ocaml.doc "The WorkMail organization under which to list mobile device access overrides."]
}
[@@ocaml.doc ""]

type nonrec mail_domain_summary = {
  default_domain : boolean_ option; [@ocaml.doc "Whether the domain is default or not."]
  domain_name : domain_name option; [@ocaml.doc "The domain name."]
}
[@@ocaml.doc "The data for a given domain."]

type nonrec mail_domains = mail_domain_summary list [@@ocaml.doc ""]

type nonrec list_mail_domains_response = {
  next_token : next_token option;
      [@ocaml.doc
        "The token to use to retrieve the next page of results. The value becomes [null] when \
         there are no more results to return."]
  mail_domains : mail_domains option;
      [@ocaml.doc
        "The list of mail domain summaries, specifying domains that exist in the specified \
         WorkMail organization, along with the information about whether the domain is or isn't \
         the default."]
}
[@@ocaml.doc ""]

type nonrec list_mail_domains_request = {
  next_token : next_token option;
      [@ocaml.doc
        "The token to use to retrieve the next page of results. The first call does not require a \
         token."]
  max_results : max_results option;
      [@ocaml.doc "The maximum number of results to return in a single call."]
  organization_id : organization_id;
      [@ocaml.doc "The WorkMail organization for which to list domains."]
}
[@@ocaml.doc ""]

type nonrec permission = {
  permission_values : permission_values;
      [@ocaml.doc
        "The permissions granted to the grantee. SEND_AS allows the grantee to send email as the \
         owner of the mailbox (the grantee is not mentioned on these emails). SEND_ON_BEHALF \
         allows the grantee to send email on behalf of the owner of the mailbox (the grantee is \
         not mentioned as the physical sender of these emails). FULL_ACCESS allows the grantee \
         full access to the mailbox, irrespective of other folder-level permissions set on the \
         mailbox."]
  grantee_type : member_type;
      [@ocaml.doc "The type of user, group, or resource referred to in GranteeId."]
  grantee_id : work_mail_identifier;
      [@ocaml.doc
        "The identifier of the user, group, or resource to which the permissions are granted."]
}
[@@ocaml.doc
  "Permission granted to a user, group, or resource to access a certain aspect of another user, \
   group, or resource mailbox."]

type nonrec permissions = permission list [@@ocaml.doc ""]

type nonrec list_mailbox_permissions_response = {
  next_token : next_token option;
      [@ocaml.doc
        "The token to use to retrieve the next page of results. The value is \"null\" when there \
         are no more results to return."]
  permissions : permissions option;
      [@ocaml.doc "One page of the user, group, or resource mailbox permissions."]
}
[@@ocaml.doc ""]

type nonrec list_mailbox_permissions_request = {
  max_results : max_results option;
      [@ocaml.doc "The maximum number of results to return in a single call."]
  next_token : next_token option;
      [@ocaml.doc
        "The token to use to retrieve the next page of results. The first call does not contain \
         any tokens."]
  entity_id : entity_identifier;
      [@ocaml.doc
        "The identifier of the user, or resource for which to list mailbox permissions.\n\n\
        \ The entity ID can accept {i UserId or ResourceId}, {i Username or Resourcename}, or {i \
         email}.\n\n\
        \ \n\
         {ul {- Entity ID: 12345678-1234-1234-1234-123456789012, or \
         r-0123456789a0123456789b0123456789} {- Email address: entity\\@domain.tld} {- Entity \
         name: entity}}"]
  organization_id : organization_id;
      [@ocaml.doc
        "The identifier of the organization under which the user, group, or resource exists."]
}
[@@ocaml.doc ""]

type nonrec percentage = int [@@ocaml.doc ""]

type nonrec mailbox_export_job_state =
  | CANCELLED [@ocaml.doc ""]
  | FAILED [@ocaml.doc ""]
  | COMPLETED [@ocaml.doc ""]
  | RUNNING [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec mailbox_export_job = {
  end_time : timestamp option; [@ocaml.doc "The mailbox export job end timestamp."]
  start_time : timestamp option; [@ocaml.doc "The mailbox export job start timestamp."]
  state : mailbox_export_job_state option; [@ocaml.doc "The state of the mailbox export job."]
  estimated_progress : percentage option;
      [@ocaml.doc "The estimated progress of the mailbox export job, in percentage points."]
  s3_path : s3_object_key option;
      [@ocaml.doc "The path to the S3 bucket and file that the mailbox export job exports to."]
  s3_bucket_name : s3_bucket_name option; [@ocaml.doc "The name of the S3 bucket."]
  description : description option; [@ocaml.doc "The mailbox export job description."]
  entity_id : work_mail_identifier option;
      [@ocaml.doc "The identifier of the user or resource associated with the mailbox."]
  job_id : mailbox_export_job_id option; [@ocaml.doc "The identifier of the mailbox export job."]
}
[@@ocaml.doc
  "The details of a mailbox export job, including the user or resource ID associated with the \
   mailbox and the S3 bucket that the mailbox contents are exported to."]

type nonrec jobs = mailbox_export_job list [@@ocaml.doc ""]

type nonrec list_mailbox_export_jobs_response = {
  next_token : next_token option;
      [@ocaml.doc "The token to use to retrieve the next page of results."]
  jobs : jobs option; [@ocaml.doc "The mailbox export job details."]
}
[@@ocaml.doc ""]

type nonrec list_mailbox_export_jobs_request = {
  max_results : max_results option;
      [@ocaml.doc "The maximum number of results to return in a single call."]
  next_token : next_token option;
      [@ocaml.doc "The token to use to retrieve the next page of results."]
  organization_id : organization_id; [@ocaml.doc "The organization ID."]
}
[@@ocaml.doc ""]

type nonrec impersonation_role = {
  date_modified : timestamp option;
      [@ocaml.doc "The date when the impersonation role was last modified."]
  date_created : timestamp option; [@ocaml.doc "The date when the impersonation role was created."]
  type_ : impersonation_role_type option; [@ocaml.doc "The impersonation role type."]
  name : impersonation_role_name option; [@ocaml.doc "The impersonation role name."]
  impersonation_role_id : impersonation_role_id option;
      [@ocaml.doc "The identifier of the impersonation role."]
}
[@@ocaml.doc "An impersonation role for the given WorkMail organization."]

type nonrec impersonation_role_list = impersonation_role list [@@ocaml.doc ""]

type nonrec list_impersonation_roles_response = {
  next_token : next_token option;
      [@ocaml.doc
        "The token to retrieve the next page of results. The value is [null] when there are no \
         results to return."]
  roles : impersonation_role_list option;
      [@ocaml.doc "The list of impersonation roles under the given WorkMail organization."]
}
[@@ocaml.doc ""]

type nonrec list_impersonation_roles_request = {
  max_results : max_results option;
      [@ocaml.doc "The maximum number of results returned in a single call."]
  next_token : next_token option;
      [@ocaml.doc
        "The token used to retrieve the next page of results. The first call doesn't require a \
         token."]
  organization_id : organization_id;
      [@ocaml.doc "The WorkMail organization to which the listed impersonation roles belong."]
}
[@@ocaml.doc ""]

type nonrec group_name = string [@@ocaml.doc ""]

type nonrec group_identifier = {
  group_name : group_name option; [@ocaml.doc "Group name that matched the group."]
  group_id : work_mail_identifier option; [@ocaml.doc "Group ID that matched the group."]
}
[@@ocaml.doc "The identifier that contains the Group ID and name of a group."]

type nonrec group_identifiers = group_identifier list [@@ocaml.doc ""]

type nonrec list_groups_for_entity_response = {
  next_token : next_token option;
      [@ocaml.doc
        "The token to use to retrieve the next page of results. This value is `null` when there \
         are no more results to return."]
  groups : group_identifiers option; [@ocaml.doc "The overview of groups in an organization."]
}
[@@ocaml.doc ""]

type nonrec list_groups_for_entity_filters = {
  group_name_prefix : string_ option;
      [@ocaml.doc "Filters only group names that start with the provided name prefix."]
}
[@@ocaml.doc
  "Filtering options for {i ListGroupsForEntity} operation. This is only used as input to \
   Operation."]

type nonrec list_groups_for_entity_request = {
  max_results : max_results option;
      [@ocaml.doc "The maximum number of results to return in a single call."]
  next_token : next_token option;
      [@ocaml.doc
        "The token to use to retrieve the next page of results. The first call does not contain \
         any tokens."]
  filters : list_groups_for_entity_filters option;
      [@ocaml.doc "Limit the search results based on the filter criteria."]
  entity_id : entity_identifier;
      [@ocaml.doc
        "The identifier for the entity.\n\n\
        \ The entity ID can accept {i UserId or GroupID}, {i Username or Groupname}, or {i email}.\n\n\
        \ \n\
         {ul {- Entity ID: 12345678-1234-1234-1234-123456789012 or \
         S-1-1-12-1234567890-123456789-123456789-1234} {- Email address: entity\\@domain.tld} {- \
         Entity name: entity}}"]
  organization_id : organization_id;
      [@ocaml.doc "The identifier for the organization under which the entity exists."]
}
[@@ocaml.doc ""]

type nonrec group = {
  disabled_date : timestamp option;
      [@ocaml.doc "The date indicating when the group was disabled from WorkMail use."]
  enabled_date : timestamp option;
      [@ocaml.doc "The date indicating when the group was enabled for WorkMail use."]
  state : entity_state option;
      [@ocaml.doc "The state of the group, which can be ENABLED, DISABLED, or DELETED."]
  name : group_name option; [@ocaml.doc "The name of the group."]
  email : email_address option; [@ocaml.doc "The email of the group."]
  id : work_mail_identifier option; [@ocaml.doc "The identifier of the group."]
}
[@@ocaml.doc "The representation of an WorkMail group."]

type nonrec groups = group list [@@ocaml.doc ""]

type nonrec list_groups_response = {
  next_token : next_token option;
      [@ocaml.doc
        "The token to use to retrieve the next page of results. The value is \"null\" when there \
         are no more results to return."]
  groups : groups option; [@ocaml.doc "The overview of groups for an organization."]
}
[@@ocaml.doc ""]

type nonrec list_groups_filters = {
  state : entity_state option; [@ocaml.doc "Filters only groups with the provided state."]
  primary_email_prefix : string_ option;
      [@ocaml.doc "Filters only groups with the provided primary email prefix."]
  name_prefix : string_ option; [@ocaml.doc "Filters only groups with the provided name prefix."]
}
[@@ocaml.doc
  "Filtering options for {i ListGroups} operation. This is only used as input to Operation."]

type nonrec list_groups_request = {
  filters : list_groups_filters option;
      [@ocaml.doc
        "Limit the search results based on the filter criteria. Only one filter per request is \
         supported."]
  max_results : max_results option;
      [@ocaml.doc "The maximum number of results to return in a single call."]
  next_token : next_token option;
      [@ocaml.doc
        "The token to use to retrieve the next page of results. The first call does not contain \
         any tokens."]
  organization_id : organization_id;
      [@ocaml.doc "The identifier for the organization under which the groups exist."]
}
[@@ocaml.doc ""]

type nonrec member = {
  disabled_date : timestamp option;
      [@ocaml.doc "The date indicating when the member was disabled from WorkMail use."]
  enabled_date : timestamp option;
      [@ocaml.doc "The date indicating when the member was enabled for WorkMail use."]
  state : entity_state option;
      [@ocaml.doc "The state of the member, which can be ENABLED, DISABLED, or DELETED."]
  type_ : member_type option; [@ocaml.doc "A member can be a user or group."]
  name : string_ option; [@ocaml.doc "The name of the member."]
  id : string_ option; [@ocaml.doc "The identifier of the member."]
}
[@@ocaml.doc "The representation of a user or group."]

type nonrec members = member list [@@ocaml.doc ""]

type nonrec list_group_members_response = {
  next_token : next_token option;
      [@ocaml.doc
        "The token to use to retrieve the next page of results. The first call does not contain \
         any tokens."]
  members : members option; [@ocaml.doc "The members associated to the group."]
}
[@@ocaml.doc ""]

type nonrec list_group_members_request = {
  max_results : max_results option;
      [@ocaml.doc "The maximum number of results to return in a single call."]
  next_token : next_token option;
      [@ocaml.doc
        "The token to use to retrieve the next page of results. The first call does not contain \
         any tokens."]
  group_id : entity_identifier;
      [@ocaml.doc
        "The identifier for the group to which the members (users or groups) are associated.\n\n\
        \ The identifier can accept {i GroupId}, {i Groupname}, or {i email}. The following \
         identity formats are available:\n\n\
        \ \n\
         {ul {- Group ID: 12345678-1234-1234-1234-123456789012 or \
         S-1-1-12-1234567890-123456789-123456789-1234} {- Email address: group\\@domain.tld} {- \
         Group name: group}}"]
  organization_id : organization_id;
      [@ocaml.doc "The identifier for the organization under which the group exists."]
}
[@@ocaml.doc ""]

type nonrec availability_provider_type = LAMBDA [@ocaml.doc ""] | EWS [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec redacted_ews_availability_provider = {
  ews_username : external_user_name option;
      [@ocaml.doc "The username used to authenticate the remote EWS server."]
  ews_endpoint : url option; [@ocaml.doc "The endpoint of the remote EWS server."]
}
[@@ocaml.doc
  "Describes an EWS based availability provider when returned from the service. It does not \
   contain the password of the endpoint."]

type nonrec availability_configuration = {
  date_modified : timestamp option;
      [@ocaml.doc "The date and time at which the availability configuration was last modified."]
  date_created : timestamp option;
      [@ocaml.doc "The date and time at which the availability configuration was created."]
  lambda_provider : lambda_availability_provider option;
      [@ocaml.doc
        "If ProviderType is [LAMBDA] then this field contains \
         {!type-lambda_availability_provider}. Otherwise, it is not required."]
  ews_provider : redacted_ews_availability_provider option;
      [@ocaml.doc
        "If {!type-availability_configuration.provider_type} is [EWS], then this field contains \
         {!type-redacted_ews_availability_provider}. Otherwise, it is not required."]
  provider_type : availability_provider_type option;
      [@ocaml.doc "Displays the provider type that applies to this domain."]
  domain_name : domain_name option; [@ocaml.doc "Displays the domain to which the provider applies."]
}
[@@ocaml.doc
  "List all the {!type-availability_configuration}'s for the given WorkMail organization."]

type nonrec availability_configuration_list = availability_configuration list [@@ocaml.doc ""]

type nonrec list_availability_configurations_response = {
  next_token : next_token option;
      [@ocaml.doc
        "The token to use to retrieve the next page of results. The value is [null] when there are \
         no further results to return."]
  availability_configurations : availability_configuration_list option;
      [@ocaml.doc
        "The list of {!type-availability_configuration}'s that exist for the specified WorkMail \
         organization."]
}
[@@ocaml.doc ""]

type nonrec list_availability_configurations_request = {
  next_token : next_token option;
      [@ocaml.doc
        "The token to use to retrieve the next page of results. The first call does not require a \
         token."]
  max_results : max_results option;
      [@ocaml.doc "The maximum number of results to return in a single call."]
  organization_id : organization_id;
      [@ocaml.doc
        "The WorkMail organization for which the {!type-availability_configuration}'s will be \
         listed."]
}
[@@ocaml.doc ""]

type nonrec aliases = email_address list [@@ocaml.doc ""]

type nonrec list_aliases_response = {
  next_token : next_token option;
      [@ocaml.doc
        "The token to use to retrieve the next page of results. The value is \"null\" when there \
         are no more results to return."]
  aliases : aliases option; [@ocaml.doc "The entity's paginated aliases."]
}
[@@ocaml.doc ""]

type nonrec list_aliases_request = {
  max_results : max_results option;
      [@ocaml.doc "The maximum number of results to return in a single call."]
  next_token : next_token option;
      [@ocaml.doc
        "The token to use to retrieve the next page of results. The first call does not contain \
         any tokens."]
  entity_id : work_mail_identifier;
      [@ocaml.doc "The identifier for the entity for which to list the aliases."]
  organization_id : organization_id;
      [@ocaml.doc "The identifier for the organization under which the entity exists."]
}
[@@ocaml.doc ""]

type nonrec access_control_rule = {
  not_impersonation_role_ids : impersonation_role_id_list option;
      [@ocaml.doc "Impersonation role IDs to exclude from the rule."]
  impersonation_role_ids : impersonation_role_id_list option;
      [@ocaml.doc "Impersonation role IDs to include in the rule."]
  date_modified : timestamp option; [@ocaml.doc "The date that the rule was modified."]
  date_created : timestamp option; [@ocaml.doc "The date that the rule was created."]
  not_user_ids : user_id_list option; [@ocaml.doc "User IDs to exclude from the rule."]
  user_ids : user_id_list option; [@ocaml.doc "User IDs to include in the rule."]
  not_actions : actions_list option;
      [@ocaml.doc
        "Access protocol actions to exclude from the rule. Valid values include [ActiveSync], \
         [AutoDiscover], [EWS], [IMAP], [SMTP], [WindowsOutlook], and [WebMail]."]
  actions : actions_list option;
      [@ocaml.doc
        "Access protocol actions to include in the rule. Valid values include [ActiveSync], \
         [AutoDiscover], [EWS], [IMAP], [SMTP], [WindowsOutlook], and [WebMail]."]
  not_ip_ranges : ip_range_list option; [@ocaml.doc "IPv4 CIDR ranges to exclude from the rule."]
  ip_ranges : ip_range_list option; [@ocaml.doc "IPv4 CIDR ranges to include in the rule."]
  description : access_control_rule_description option; [@ocaml.doc "The rule description."]
  effect_ : access_control_rule_effect option; [@ocaml.doc "The rule effect."]
  name : access_control_rule_name option; [@ocaml.doc "The rule name."]
}
[@@ocaml.doc "A rule that controls access to an WorkMail organization."]

type nonrec access_control_rules_list = access_control_rule list [@@ocaml.doc ""]

type nonrec list_access_control_rules_response = {
  rules : access_control_rules_list option; [@ocaml.doc "The access control rules."]
}
[@@ocaml.doc ""]

type nonrec list_access_control_rules_request = {
  organization_id : organization_id; [@ocaml.doc "The identifier for the organization."]
}
[@@ocaml.doc ""]

type nonrec get_personal_access_token_metadata_response = {
  scopes : personal_access_token_scope_list option;
      [@ocaml.doc "Lists all the Personal Access Token permissions for a mailbox."]
  expires_time : timestamp option;
      [@ocaml.doc "The time when the Personal Access Token ID will expire."]
  date_last_used : timestamp option;
      [@ocaml.doc "The date when the Personal Access Token ID was last used."]
  date_created : timestamp option;
      [@ocaml.doc "The date when the Personal Access Token ID was created."]
  name : personal_access_token_name option; [@ocaml.doc "The Personal Access Token name."]
  user_id : work_mail_identifier option; [@ocaml.doc "The WorkMail User ID."]
  personal_access_token_id : personal_access_token_id option;
      [@ocaml.doc "The Personal Access Token ID."]
}
[@@ocaml.doc ""]

type nonrec get_personal_access_token_metadata_request = {
  personal_access_token_id : personal_access_token_id; [@ocaml.doc "The Personal Access Token ID."]
  organization_id : organization_id; [@ocaml.doc "The Organization ID."]
}
[@@ocaml.doc ""]

type nonrec get_mobile_device_access_override_response = {
  date_modified : timestamp option; [@ocaml.doc "The date the description was last modified."]
  date_created : timestamp option; [@ocaml.doc "The date the override was first created."]
  description : mobile_device_access_rule_description option;
      [@ocaml.doc "A description of the override."]
  effect_ : mobile_device_access_rule_effect option;
      [@ocaml.doc "The effect of the override, [ALLOW] or [DENY]."]
  device_id : device_id option; [@ocaml.doc "The device to which the access override applies."]
  user_id : work_mail_identifier option;
      [@ocaml.doc "The WorkMail user to which the access override applies."]
}
[@@ocaml.doc ""]

type nonrec get_mobile_device_access_override_request = {
  device_id : device_id;
      [@ocaml.doc
        "The mobile device to which the override applies. \
         {!type-get_mobile_device_access_override_request.device_id} is case insensitive."]
  user_id : entity_identifier;
      [@ocaml.doc
        "Identifies the WorkMail user for the override. Accepts the following types of user \
         identities: \n\n\
        \ \n\
         {ul {- User ID: [12345678-1234-1234-1234-123456789012] or \
         [S-1-1-12-1234567890-123456789-123456789-1234]} {- Email address: [user@domain.tld]} {- \
         User name: [user]}}"]
  organization_id : organization_id;
      [@ocaml.doc "The WorkMail organization to which you want to apply the override."]
}
[@@ocaml.doc ""]

type nonrec mobile_device_access_matched_rule = {
  name : mobile_device_access_rule_name option;
      [@ocaml.doc "Name of a rule that a simulated user matches."]
  mobile_device_access_rule_id : mobile_device_access_rule_id option;
      [@ocaml.doc "Identifier of the rule that a simulated user matches."]
}
[@@ocaml.doc "The rule that a simulated user matches."]

type nonrec mobile_device_access_matched_rule_list = mobile_device_access_matched_rule list
[@@ocaml.doc ""]

type nonrec get_mobile_device_access_effect_response = {
  matched_rules : mobile_device_access_matched_rule_list option;
      [@ocaml.doc
        "A list of the rules which matched the simulated user input and produced the effect."]
  effect_ : mobile_device_access_rule_effect option;
      [@ocaml.doc
        "The effect of the simulated access, [ALLOW] or [DENY], after evaluating mobile device \
         access rules in the WorkMail organization for the simulated user parameters."]
}
[@@ocaml.doc ""]

type nonrec get_mobile_device_access_effect_request = {
  device_user_agent : device_user_agent option;
      [@ocaml.doc "Device user agent the simulated user will report."]
  device_operating_system : device_operating_system option;
      [@ocaml.doc "Device operating system the simulated user will report."]
  device_model : device_model option; [@ocaml.doc "Device model the simulated user will report."]
  device_type : device_type option; [@ocaml.doc "Device type the simulated user will report."]
  organization_id : organization_id;
      [@ocaml.doc "The WorkMail organization to simulate the access effect for."]
}
[@@ocaml.doc ""]

type nonrec dns_record = {
  value : string_ option;
      [@ocaml.doc "The value returned by the DNS for a query to that hostname and record type."]
  hostname : string_ option; [@ocaml.doc "The DNS hostname.- For example, [domain.example.com]."]
  type_ : string_ option;
      [@ocaml.doc "The RFC 1035 record type. Possible values: [CNAME], [A], [MX]."]
}
[@@ocaml.doc "A DNS record uploaded to your DNS provider."]

type nonrec dns_records = dns_record list [@@ocaml.doc ""]

type nonrec dns_record_verification_status =
  | FAILED [@ocaml.doc ""]
  | VERIFIED [@ocaml.doc ""]
  | PENDING [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec get_mail_domain_response = {
  dkim_verification_status : dns_record_verification_status option;
      [@ocaml.doc "Indicates the status of a DKIM verification."]
  ownership_verification_status : dns_record_verification_status option;
      [@ocaml.doc "Indicates the status of the domain ownership verification."]
  is_default : boolean_ option;
      [@ocaml.doc "Specifies whether the domain is the default domain for your organization."]
  is_test_domain : boolean_ option;
      [@ocaml.doc
        "Specifies whether the domain is a test domain provided by WorkMail, or a custom domain."]
  records : dns_records option;
      [@ocaml.doc
        "A list of the DNS records that WorkMail recommends adding in your DNS provider for the \
         best user experience. The records configure your domain with DMARC, SPF, DKIM, and direct \
         incoming email traffic to SES. See admin guide for more details."]
}
[@@ocaml.doc ""]

type nonrec get_mail_domain_request = {
  domain_name : work_mail_domain_name;
      [@ocaml.doc "The domain from which you want to retrieve details."]
  organization_id : organization_id;
      [@ocaml.doc "The WorkMail organization for which the domain is retrieved."]
}
[@@ocaml.doc ""]

type nonrec mailbox_size = float [@@ocaml.doc ""]

type nonrec get_mailbox_details_response = {
  mailbox_size : mailbox_size option;
      [@ocaml.doc "The current mailbox size, in MB, for the specified user."]
  mailbox_quota : mailbox_quota option;
      [@ocaml.doc "The maximum allowed mailbox size, in MB, for the specified user."]
}
[@@ocaml.doc ""]

type nonrec get_mailbox_details_request = {
  user_id : entity_identifier;
      [@ocaml.doc
        "The identifier for the user whose mailbox details are being requested.\n\n\
        \ The identifier can be the {i UserId}, {i Username}, or {i email}. The following identity \
         formats are available:\n\n\
        \ \n\
         {ul {- User ID: 12345678-1234-1234-1234-123456789012 or \
         S-1-1-12-1234567890-123456789-123456789-1234} {- Email address: user\\@domain.tld} {- \
         User name: user}}"]
  organization_id : organization_id;
      [@ocaml.doc
        "The identifier for the organization that contains the user whose mailbox details are \
         being requested."]
}
[@@ocaml.doc ""]

type nonrec impersonation_matched_rule = {
  name : impersonation_rule_name option; [@ocaml.doc "The name of the rule that matched the input."]
  impersonation_rule_id : impersonation_rule_id option;
      [@ocaml.doc "The ID of the rule that matched the input"]
}
[@@ocaml.doc "The impersonation rule that matched the input."]

type nonrec impersonation_matched_rule_list = impersonation_matched_rule list [@@ocaml.doc ""]

type nonrec get_impersonation_role_effect_response = {
  matched_rules : impersonation_matched_rule_list option;
      [@ocaml.doc "A list of the rules that match the input and produce the configured effect."]
  effect_ : access_effect option;
      [@ocaml.doc
        "Effect of the impersonation role on the target user based on its rules. Available effects \
         are [ALLOW] or [DENY]."]
  type_ : impersonation_role_type option; [@ocaml.doc "The impersonation role type."]
}
[@@ocaml.doc ""]

type nonrec get_impersonation_role_effect_request = {
  target_user : entity_identifier;
      [@ocaml.doc
        "The WorkMail organization user chosen to test the impersonation role. The following \
         identity formats are available:\n\n\
        \ \n\
         {ul {- User ID: [12345678-1234-1234-1234-123456789012] or \
         [S-1-1-12-1234567890-123456789-123456789-1234]} {- Email address: [user@domain.tld]} {- \
         User name: [user]}}"]
  impersonation_role_id : impersonation_role_id; [@ocaml.doc "The impersonation role ID to test."]
  organization_id : organization_id;
      [@ocaml.doc "The WorkMail organization where the impersonation role is defined."]
}
[@@ocaml.doc ""]

type nonrec get_impersonation_role_response = {
  date_modified : timestamp option;
      [@ocaml.doc "The date when the impersonation role was last modified."]
  date_created : timestamp option; [@ocaml.doc "The date when the impersonation role was created."]
  rules : impersonation_rule_list option;
      [@ocaml.doc "The list of rules for the given impersonation role."]
  description : impersonation_role_description option;
      [@ocaml.doc "The impersonation role description."]
  type_ : impersonation_role_type option; [@ocaml.doc "The impersonation role type."]
  name : impersonation_role_name option; [@ocaml.doc "The impersonation role name."]
  impersonation_role_id : impersonation_role_id option; [@ocaml.doc "The impersonation role ID."]
}
[@@ocaml.doc ""]

type nonrec get_impersonation_role_request = {
  impersonation_role_id : impersonation_role_id;
      [@ocaml.doc "The impersonation role ID to retrieve."]
  organization_id : organization_id;
      [@ocaml.doc "The WorkMail organization from which to retrieve the impersonation role."]
}
[@@ocaml.doc ""]

type nonrec get_default_retention_policy_response = {
  folder_configurations : folder_configurations option;
      [@ocaml.doc "The retention policy folder configurations."]
  description : string_ option; [@ocaml.doc "The retention policy description."]
  name : short_string option; [@ocaml.doc "The retention policy name."]
  id : short_string option; [@ocaml.doc "The retention policy ID."]
}
[@@ocaml.doc ""]

type nonrec get_default_retention_policy_request = {
  organization_id : organization_id; [@ocaml.doc "The organization ID."]
}
[@@ocaml.doc ""]

type nonrec access_control_rule_name_list = access_control_rule_name list [@@ocaml.doc ""]

type nonrec get_access_control_effect_response = {
  matched_rules : access_control_rule_name_list option;
      [@ocaml.doc "The rules that match the given parameters, resulting in an effect."]
  effect_ : access_control_rule_effect option; [@ocaml.doc "The rule effect."]
}
[@@ocaml.doc ""]

type nonrec ip_address = string [@@ocaml.doc ""]

type nonrec get_access_control_effect_request = {
  impersonation_role_id : impersonation_role_id option; [@ocaml.doc "The impersonation role ID."]
  user_id : work_mail_identifier option; [@ocaml.doc "The user ID."]
  action : access_control_rule_action;
      [@ocaml.doc
        "The access protocol action. Valid values include [ActiveSync], [AutoDiscover], [EWS], \
         [IMAP], [SMTP], [WindowsOutlook], and [WebMail]."]
  ip_address : ip_address; [@ocaml.doc "The IPv4 address."]
  organization_id : organization_id; [@ocaml.doc "The identifier for the organization."]
}
[@@ocaml.doc ""]

type nonrec disassociate_member_from_group_response = unit [@@ocaml.doc ""]

type nonrec disassociate_member_from_group_request = {
  member_id : entity_identifier;
      [@ocaml.doc
        "The identifier for the member to be removed from the group.\n\n\
        \ The member ID can accept {i UserID or GroupId}, {i Username or Groupname}, or {i email}.\n\n\
        \ \n\
         {ul {- Member ID: 12345678-1234-1234-1234-123456789012 or \
         S-1-1-12-1234567890-123456789-123456789-1234} {- Email address: member\\@domain.tld} {- \
         Member name: member}}"]
  group_id : entity_identifier;
      [@ocaml.doc
        "The identifier for the group from which members are removed.\n\n\
        \ The identifier can accept {i GroupId}, {i Groupname}, or {i email}. The following \
         identity formats are available:\n\n\
        \ \n\
         {ul {- Group ID: 12345678-1234-1234-1234-123456789012 or \
         S-1-1-12-1234567890-123456789-123456789-1234} {- Email address: group\\@domain.tld} {- \
         Group name: group}}"]
  organization_id : organization_id;
      [@ocaml.doc "The identifier for the organization under which the group exists."]
}
[@@ocaml.doc ""]

type nonrec disassociate_delegate_from_resource_response = unit [@@ocaml.doc ""]

type nonrec disassociate_delegate_from_resource_request = {
  entity_id : entity_identifier;
      [@ocaml.doc
        "The identifier for the member (user, group) to be removed from the resource's delegates.\n\n\
        \ The entity ID can accept {i UserId or GroupID}, {i Username or Groupname}, or {i email}.\n\n\
        \ \n\
         {ul {- Entity: 12345678-1234-1234-1234-123456789012 or \
         S-1-1-12-1234567890-123456789-123456789-1234} {- Email address: entity\\@domain.tld} {- \
         Entity: entity}}"]
  resource_id : entity_identifier;
      [@ocaml.doc
        "The identifier of the resource from which delegates' set members are removed. \n\n\
        \ The identifier can accept {i ResourceId}, {i Resourcename}, or {i email}. The following \
         identity formats are available:\n\n\
        \ \n\
         {ul {- Resource ID: r-0123456789a0123456789b0123456789} {- Email address: \
         resource\\@domain.tld} {- Resource name: resource}}"]
  organization_id : organization_id;
      [@ocaml.doc "The identifier for the organization under which the resource exists."]
}
[@@ocaml.doc ""]

type nonrec describe_user_response = {
  identity_provider_identity_store_id : identity_provider_identity_store_id option;
      [@ocaml.doc
        "Identity Store ID from the IAM Identity Center. If this parameter is empty it will be \
         updated automatically when the user logs in for the first time to the mailbox associated \
         with WorkMail."]
  identity_provider_user_id : identity_provider_user_id option;
      [@ocaml.doc
        "User ID from the IAM Identity Center. If this parameter is empty it will be updated \
         automatically when the user logs in for the first time to the mailbox associated with \
         WorkMail."]
  office : user_attribute option; [@ocaml.doc "Office where the user is located."]
  country : user_attribute option; [@ocaml.doc "Country where the user is located."]
  department : user_attribute option; [@ocaml.doc "Department of the user."]
  zip_code : user_attribute option; [@ocaml.doc "Zip code of the user."]
  company : user_attribute option; [@ocaml.doc "Company of the user."]
  city : user_attribute option; [@ocaml.doc "City where the user is located."]
  job_title : user_attribute option; [@ocaml.doc "Job title of the user."]
  street : user_attribute option; [@ocaml.doc "Street where the user is located."]
  telephone : user_attribute option; [@ocaml.doc "User's contact number."]
  initials : user_attribute option; [@ocaml.doc "Initials of the user."]
  hidden_from_global_address_list : boolean_ option;
      [@ocaml.doc "If enabled, the user is hidden from the global address list."]
  last_name : user_attribute option; [@ocaml.doc "Last name of the user."]
  first_name : user_attribute option; [@ocaml.doc "First name of the user."]
  mailbox_deprovisioned_date : timestamp option;
      [@ocaml.doc "The date when the mailbox was removed for the user."]
  mailbox_provisioned_date : timestamp option;
      [@ocaml.doc "The date when the mailbox was created for the user."]
  disabled_date : timestamp option;
      [@ocaml.doc
        "The date and time at which the user was disabled for WorkMail usage, in UNIX epoch time \
         format."]
  enabled_date : timestamp option;
      [@ocaml.doc
        "The date and time at which the user was enabled for WorkMailusage, in UNIX epoch time \
         format."]
  user_role : user_role option;
      [@ocaml.doc
        "In certain cases, other entities are modeled as users. If interoperability is enabled, \
         resources are imported into WorkMail as users. Because different WorkMail organizations \
         rely on different directory types, administrators can distinguish between an unregistered \
         user (account is disabled and has a user role) and the directory administrators. The \
         values are USER, RESOURCE, SYSTEM_USER, and REMOTE_USER."]
  state : entity_state option;
      [@ocaml.doc
        "The state of a user: enabled (registered to WorkMail) or disabled (deregistered or never \
         registered to WorkMail)."]
  display_name : user_attribute option; [@ocaml.doc "The display name of the user."]
  email : email_address option; [@ocaml.doc "The email of the user."]
  name : user_name option; [@ocaml.doc "The name for the user."]
  user_id : work_mail_identifier option; [@ocaml.doc "The identifier for the described user."]
}
[@@ocaml.doc ""]

type nonrec describe_user_request = {
  user_id : entity_identifier;
      [@ocaml.doc
        "The identifier for the user to be described.\n\n\
        \ The identifier can be the {i UserId}, {i Username}, or {i email}. The following identity \
         formats are available:\n\n\
        \ \n\
         {ul {- User ID: 12345678-1234-1234-1234-123456789012 or \
         S-1-1-12-1234567890-123456789-123456789-1234} {- Email address: user\\@domain.tld} {- \
         User name: user}}"]
  organization_id : organization_id;
      [@ocaml.doc "The identifier for the organization under which the user exists."]
}
[@@ocaml.doc ""]

type nonrec resource_id = string [@@ocaml.doc ""]

type nonrec describe_resource_response = {
  hidden_from_global_address_list : boolean_ option;
      [@ocaml.doc "If enabled, the resource is hidden from the global address list."]
  description : resource_description option; [@ocaml.doc "Description of the resource."]
  disabled_date : timestamp option;
      [@ocaml.doc
        "The date and time when a resource was disabled from WorkMail, in UNIX epoch time format."]
  enabled_date : timestamp option;
      [@ocaml.doc
        "The date and time when a resource was enabled for WorkMail, in UNIX epoch time format."]
  state : entity_state option;
      [@ocaml.doc
        "The state of the resource: enabled (registered to WorkMail), disabled (deregistered or \
         never registered to WorkMail), or deleted."]
  booking_options : booking_options option;
      [@ocaml.doc "The booking options for the described resource."]
  type_ : resource_type option; [@ocaml.doc "The type of the described resource."]
  name : resource_name option; [@ocaml.doc "The name of the described resource."]
  email : email_address option; [@ocaml.doc "The email of the described resource."]
  resource_id : resource_id option; [@ocaml.doc "The identifier of the described resource."]
}
[@@ocaml.doc ""]

type nonrec describe_resource_request = {
  resource_id : entity_identifier;
      [@ocaml.doc
        "The identifier of the resource to be described.\n\n\
        \ The identifier can accept {i ResourceId}, {i Resourcename}, or {i email}. The following \
         identity formats are available:\n\n\
        \ \n\
         {ul {- Resource ID: r-0123456789a0123456789b0123456789} {- Email address: \
         resource\\@domain.tld} {- Resource name: resource}}"]
  organization_id : organization_id;
      [@ocaml.doc
        "The identifier associated with the organization for which the resource is described."]
}
[@@ocaml.doc ""]

type nonrec describe_organization_response = {
  interoperability_enabled : boolean_ option;
      [@ocaml.doc "Indicates if interoperability is enabled for this organization."]
  migration_admin : work_mail_identifier option;
      [@ocaml.doc
        "The user ID of the migration admin if migration is enabled for the organization."]
  ar_n : amazon_resource_name option;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the organization."]
  error_message : string_ option;
      [@ocaml.doc
        "(Optional) The error message indicating if unexpected behavior was encountered with \
         regards to the organization."]
  completed_date : timestamp option;
      [@ocaml.doc
        "The date at which the organization became usable in the WorkMail context, in UNIX epoch \
         time format."]
  default_mail_domain : string_ option;
      [@ocaml.doc "The default mail domain associated with the organization."]
  directory_type : string_ option;
      [@ocaml.doc "The type of directory associated with the WorkMail organization."]
  directory_id : string_ option;
      [@ocaml.doc "The identifier for the directory associated with an WorkMail organization."]
  state : string_ option; [@ocaml.doc "The state of an organization."]
  alias : organization_name option; [@ocaml.doc "The alias for an organization."]
  organization_id : organization_id option; [@ocaml.doc "The identifier of an organization."]
}
[@@ocaml.doc ""]

type nonrec describe_organization_request = {
  organization_id : organization_id;
      [@ocaml.doc "The identifier for the organization to be described."]
}
[@@ocaml.doc ""]

type nonrec mailbox_export_error_info = string [@@ocaml.doc ""]

type nonrec describe_mailbox_export_job_response = {
  end_time : timestamp option; [@ocaml.doc "The mailbox export job end timestamp."]
  start_time : timestamp option; [@ocaml.doc "The mailbox export job start timestamp."]
  error_info : mailbox_export_error_info option;
      [@ocaml.doc "Error information for failed mailbox export jobs."]
  state : mailbox_export_job_state option; [@ocaml.doc "The state of the mailbox export job."]
  estimated_progress : percentage option;
      [@ocaml.doc "The estimated progress of the mailbox export job, in percentage points."]
  s3_path : s3_object_key option;
      [@ocaml.doc "The path to the S3 bucket and file that the mailbox export job is exporting to."]
  s3_prefix : s3_object_key option; [@ocaml.doc "The S3 bucket prefix."]
  s3_bucket_name : s3_bucket_name option; [@ocaml.doc "The name of the S3 bucket."]
  kms_key_arn : kms_key_arn option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the symmetric AWS Key Management Service (AWS KMS) key \
         that encrypts the exported mailbox content."]
  role_arn : role_arn option;
      [@ocaml.doc
        "The ARN of the AWS Identity and Access Management (IAM) role that grants write permission \
         to the Amazon Simple Storage Service (Amazon S3) bucket."]
  description : description option; [@ocaml.doc "The mailbox export job description."]
  entity_id : work_mail_identifier option;
      [@ocaml.doc "The identifier of the user or resource associated with the mailbox."]
}
[@@ocaml.doc ""]

type nonrec describe_mailbox_export_job_request = {
  organization_id : organization_id; [@ocaml.doc "The organization ID."]
  job_id : mailbox_export_job_id; [@ocaml.doc "The mailbox export job ID."]
}
[@@ocaml.doc ""]

type nonrec describe_inbound_dmarc_settings_response = {
  enforced : boolean_ option; [@ocaml.doc "Lists the enforcement setting of the applied policy."]
}
[@@ocaml.doc ""]

type nonrec describe_inbound_dmarc_settings_request = {
  organization_id : organization_id; [@ocaml.doc "Lists the ID of the given organization."]
}
[@@ocaml.doc ""]

type nonrec describe_identity_provider_configuration_response = {
  personal_access_token_configuration : personal_access_token_configuration option;
      [@ocaml.doc "The details of the Personal Access Token configuration."]
  identity_center_configuration : identity_center_configuration option;
      [@ocaml.doc "The details of the IAM Identity Center configuration."]
  authentication_mode : identity_provider_authentication_mode option;
      [@ocaml.doc "The authentication mode used in WorkMail."]
}
[@@ocaml.doc ""]

type nonrec describe_identity_provider_configuration_request = {
  organization_id : organization_id; [@ocaml.doc "The Organization ID."]
}
[@@ocaml.doc ""]

type nonrec describe_group_response = {
  hidden_from_global_address_list : boolean_ option;
      [@ocaml.doc "If the value is set to {i true}, the group is hidden from the address book."]
  disabled_date : timestamp option;
      [@ocaml.doc
        "The date and time when a user was deregistered from WorkMail, in UNIX epoch time format."]
  enabled_date : timestamp option;
      [@ocaml.doc
        "The date and time when a user was registered to WorkMail, in UNIX epoch time format."]
  state : entity_state option;
      [@ocaml.doc
        "The state of the user: enabled (registered to WorkMail) or disabled (deregistered or \
         never registered to WorkMail)."]
  email : email_address option; [@ocaml.doc "The email of the described group."]
  name : group_name option; [@ocaml.doc "The name of the described group."]
  group_id : work_mail_identifier option; [@ocaml.doc "The identifier of the described group."]
}
[@@ocaml.doc ""]

type nonrec describe_group_request = {
  group_id : entity_identifier;
      [@ocaml.doc
        "The identifier for the group to be described.\n\n\
        \ The identifier can accept {i GroupId}, {i Groupname}, or {i email}. The following \
         identity formats are available:\n\n\
        \ \n\
         {ul {- Group ID: 12345678-1234-1234-1234-123456789012 or \
         S-1-1-12-1234567890-123456789-123456789-1234} {- Email address: group\\@domain.tld} {- \
         Group name: group}}"]
  organization_id : organization_id;
      [@ocaml.doc "The identifier for the organization under which the group exists."]
}
[@@ocaml.doc ""]

type nonrec entity_type = RESOURCE [@ocaml.doc ""] | USER [@ocaml.doc ""] | GROUP [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec describe_entity_response = {
  type_ : entity_type option; [@ocaml.doc "Entity type."]
  name : string_ option; [@ocaml.doc "Username, GroupName, or ResourceName based on entity type."]
  entity_id : work_mail_identifier option;
      [@ocaml.doc "The entity ID under which the entity exists."]
}
[@@ocaml.doc ""]

type nonrec describe_entity_request = {
  email : email_address; [@ocaml.doc "The email under which the entity exists."]
  organization_id : organization_id;
      [@ocaml.doc "The identifier for the organization under which the entity exists."]
}
[@@ocaml.doc ""]

type nonrec describe_email_monitoring_configuration_response = {
  log_group_arn : log_group_arn option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the CloudWatch Log group associated with the email \
         monitoring configuration."]
  role_arn : role_arn option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the IAM Role associated with the email monitoring \
         configuration."]
}
[@@ocaml.doc ""]

type nonrec describe_email_monitoring_configuration_request = {
  organization_id : organization_id;
      [@ocaml.doc
        "The ID of the organization for which the email monitoring configuration is described."]
}
[@@ocaml.doc ""]

type nonrec invalid_custom_ses_configuration_exception = {
  message : string_ option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "You SES configuration has customizations that WorkMail cannot save. The error message lists the \
   invalid setting. For examples of invalid settings, refer to {{: \
   https://docs.aws.amazon.com/ses/latest/APIReference/API_CreateReceiptRule.html \
   }CreateReceiptRule}."]

type nonrec deregister_mail_domain_response = unit [@@ocaml.doc ""]

type nonrec deregister_mail_domain_request = {
  domain_name : work_mail_domain_name; [@ocaml.doc "The domain to deregister in WorkMail and SES."]
  organization_id : organization_id;
      [@ocaml.doc "The WorkMail organization for which the domain will be deregistered."]
}
[@@ocaml.doc ""]

type nonrec deregister_from_work_mail_response = unit [@@ocaml.doc ""]

type nonrec deregister_from_work_mail_request = {
  entity_id : entity_identifier;
      [@ocaml.doc
        "The identifier for the member to be updated.\n\n\
        \ The identifier can be {i UserId, ResourceId, or Group Id}, {i Username, Resourcename, or \
         Groupname}, or {i email}.\n\n\
        \ \n\
         {ul {- Entity ID: 12345678-1234-1234-1234-123456789012, \
         r-0123456789a0123456789b0123456789, or S-1-1-12-1234567890-123456789-123456789-1234} {- \
         Email address: entity\\@domain.tld} {- Entity name: entity}}"]
  organization_id : organization_id;
      [@ocaml.doc "The identifier for the organization under which the WorkMail entity exists."]
}
[@@ocaml.doc ""]

type nonrec delete_user_response = unit [@@ocaml.doc ""]

type nonrec delete_user_request = {
  user_id : entity_identifier;
      [@ocaml.doc
        "The identifier of the user to be deleted.\n\n\
        \ The identifier can be the {i UserId} or {i Username}. The following identity formats are \
         available:\n\n\
        \ \n\
         {ul {- User ID: 12345678-1234-1234-1234-123456789012 or \
         S-1-1-12-1234567890-123456789-123456789-1234} {- User name: user}}"]
  organization_id : organization_id;
      [@ocaml.doc "The organization that contains the user to be deleted."]
}
[@@ocaml.doc ""]

type nonrec delete_retention_policy_response = unit [@@ocaml.doc ""]

type nonrec delete_retention_policy_request = {
  id : short_string; [@ocaml.doc "The retention policy ID."]
  organization_id : organization_id; [@ocaml.doc "The organization ID."]
}
[@@ocaml.doc ""]

type nonrec delete_resource_response = unit [@@ocaml.doc ""]

type nonrec delete_resource_request = {
  resource_id : entity_identifier;
      [@ocaml.doc
        "The identifier of the resource to be deleted.\n\n\
        \ The identifier can accept {i ResourceId}, or {i Resourcename}. The following identity \
         formats are available:\n\n\
        \ \n\
         {ul {- Resource ID: r-0123456789a0123456789b0123456789} {- Resource name: resource}}"]
  organization_id : organization_id;
      [@ocaml.doc
        "The identifier associated with the organization from which the resource is deleted."]
}
[@@ocaml.doc ""]

type nonrec delete_personal_access_token_response = unit [@@ocaml.doc ""]

type nonrec delete_personal_access_token_request = {
  personal_access_token_id : personal_access_token_id; [@ocaml.doc "The Personal Access Token ID."]
  organization_id : organization_id; [@ocaml.doc "The Organization ID."]
}
[@@ocaml.doc ""]

type nonrec delete_organization_response = {
  state : string_ option; [@ocaml.doc "The state of the organization."]
  organization_id : organization_id option; [@ocaml.doc "The organization ID."]
}
[@@ocaml.doc ""]

type nonrec delete_organization_request = {
  delete_identity_center_application : boolean_ option;
      [@ocaml.doc
        "Deletes IAM Identity Center application for WorkMail. This action does not affect \
         authentication settings for any organization."]
  force_delete : boolean_ option;
      [@ocaml.doc "Deletes a WorkMail organization even if the organization has enabled users."]
  delete_directory : boolean_;
      [@ocaml.doc
        "If true, deletes the AWS Directory Service directory associated with the organization."]
  organization_id : organization_id; [@ocaml.doc "The organization ID."]
  client_token : idempotency_client_token option;
      [@ocaml.doc "The idempotency token associated with the request."]
}
[@@ocaml.doc ""]

type nonrec delete_mobile_device_access_rule_response = unit [@@ocaml.doc ""]

type nonrec delete_mobile_device_access_rule_request = {
  mobile_device_access_rule_id : mobile_device_access_rule_id;
      [@ocaml.doc "The identifier of the rule to be deleted."]
  organization_id : organization_id;
      [@ocaml.doc "The WorkMail organization under which the rule will be deleted."]
}
[@@ocaml.doc ""]

type nonrec delete_mobile_device_access_override_response = unit [@@ocaml.doc ""]

type nonrec delete_mobile_device_access_override_request = {
  device_id : device_id;
      [@ocaml.doc
        "The mobile device for which you delete the override. \
         {!type-delete_mobile_device_access_override_request.device_id} is case insensitive."]
  user_id : entity_identifier;
      [@ocaml.doc
        "The WorkMail user for which you want to delete the override. Accepts the following types \
         of user identities:\n\n\
        \ \n\
         {ul {- User ID: [12345678-1234-1234-1234-123456789012] or \
         [S-1-1-12-1234567890-123456789-123456789-1234]} {- Email address: [user@domain.tld]} {- \
         User name: [user]}}"]
  organization_id : organization_id;
      [@ocaml.doc "The WorkMail organization for which the access override will be deleted."]
}
[@@ocaml.doc ""]

type nonrec delete_mailbox_permissions_response = unit [@@ocaml.doc ""]

type nonrec delete_mailbox_permissions_request = {
  grantee_id : entity_identifier;
      [@ocaml.doc
        "The identifier of the entity for which to delete granted permissions.\n\n\
        \ The identifier can be {i UserId, ResourceID, or Group Id}, {i Username or Groupname}, or \
         {i email}.\n\n\
        \ \n\
         {ul {- Grantee ID: \
         12345678-1234-1234-1234-123456789012,r-0123456789a0123456789b0123456789, or \
         S-1-1-12-1234567890-123456789-123456789-1234} {- Email address: grantee\\@domain.tld} {- \
         Grantee name: grantee}}"]
  entity_id : entity_identifier;
      [@ocaml.doc
        "The identifier of the entity that owns the mailbox.\n\n\
        \ The identifier can be {i UserId or Group Id}, {i Username or Groupname}, or {i email}.\n\n\
        \ \n\
         {ul {- Entity ID: 12345678-1234-1234-1234-123456789012, \
         r-0123456789a0123456789b0123456789, or S-1-1-12-1234567890-123456789-123456789-1234} {- \
         Email address: entity\\@domain.tld} {- Entity name: entity}}"]
  organization_id : organization_id;
      [@ocaml.doc
        "The identifier of the organization under which the member (user or group) exists."]
}
[@@ocaml.doc ""]

type nonrec delete_impersonation_role_response = unit [@@ocaml.doc ""]

type nonrec delete_impersonation_role_request = {
  impersonation_role_id : impersonation_role_id;
      [@ocaml.doc "The ID of the impersonation role to delete."]
  organization_id : organization_id;
      [@ocaml.doc "The WorkMail organization from which to delete the impersonation role."]
}
[@@ocaml.doc ""]

type nonrec delete_identity_provider_configuration_response = unit [@@ocaml.doc ""]

type nonrec delete_identity_provider_configuration_request = {
  organization_id : organization_id; [@ocaml.doc "The Organization ID."]
}
[@@ocaml.doc ""]

type nonrec delete_identity_center_application_response = unit [@@ocaml.doc ""]

type nonrec delete_identity_center_application_request = {
  application_arn : application_arn;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the application."]
}
[@@ocaml.doc ""]

type nonrec delete_group_response = unit [@@ocaml.doc ""]

type nonrec delete_group_request = {
  group_id : entity_identifier;
      [@ocaml.doc
        "The identifier of the group to be deleted.\n\n\
        \ The identifier can be the {i GroupId}, or {i Groupname}. The following identity formats \
         are available:\n\n\
        \ \n\
         {ul {- Group ID: 12345678-1234-1234-1234-123456789012 or \
         S-1-1-12-1234567890-123456789-123456789-1234} {- Group name: group}}"]
  organization_id : organization_id; [@ocaml.doc "The organization that contains the group."]
}
[@@ocaml.doc ""]

type nonrec delete_email_monitoring_configuration_response = unit [@@ocaml.doc ""]

type nonrec delete_email_monitoring_configuration_request = {
  organization_id : organization_id;
      [@ocaml.doc
        "The ID of the organization from which the email monitoring configuration is deleted."]
}
[@@ocaml.doc ""]

type nonrec delete_availability_configuration_response = unit [@@ocaml.doc ""]

type nonrec delete_availability_configuration_request = {
  domain_name : domain_name;
      [@ocaml.doc "The domain for which the {!type-availability_configuration} will be deleted."]
  organization_id : organization_id;
      [@ocaml.doc
        "The WorkMail organization for which the {!type-availability_configuration} will be \
         deleted."]
}
[@@ocaml.doc ""]

type nonrec delete_alias_response = unit [@@ocaml.doc ""]

type nonrec delete_alias_request = {
  alias : email_address;
      [@ocaml.doc
        "The aliases to be removed from the user's set of aliases. Duplicate entries in the list \
         are collapsed into single entries (the list is transformed into a set)."]
  entity_id : work_mail_identifier;
      [@ocaml.doc
        "The identifier for the member (user or group) from which to have the aliases removed."]
  organization_id : organization_id;
      [@ocaml.doc "The identifier for the organization under which the user exists."]
}
[@@ocaml.doc ""]

type nonrec delete_access_control_rule_response = unit [@@ocaml.doc ""]

type nonrec delete_access_control_rule_request = {
  name : access_control_rule_name; [@ocaml.doc "The name of the access control rule."]
  organization_id : organization_id; [@ocaml.doc "The identifier for the organization."]
}
[@@ocaml.doc ""]

type nonrec reserved_name_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc "This user, group, or resource name is not allowed in WorkMail."]

type nonrec create_user_response = {
  user_id : work_mail_identifier option; [@ocaml.doc "The identifier for the new user."]
}
[@@ocaml.doc ""]

type nonrec create_user_request = {
  identity_provider_user_id : identity_provider_user_id option;
      [@ocaml.doc
        "User ID from the IAM Identity Center. If this parameter is empty it will be updated \
         automatically when the user logs in for the first time to the mailbox associated with \
         WorkMail."]
  hidden_from_global_address_list : boolean_ option;
      [@ocaml.doc "If this parameter is enabled, the user will be hidden from the address book."]
  last_name : user_attribute option; [@ocaml.doc "The last name of the new user."]
  first_name : user_attribute option; [@ocaml.doc "The first name of the new user."]
  role : user_role option;
      [@ocaml.doc
        "The role of the new user.\n\n\
        \ You cannot pass {i SYSTEM_USER} or {i RESOURCE} role in a single request. When a user \
         role is not selected, the default role of {i USER} is selected."]
  password : password option; [@ocaml.doc "The password for the new user."]
  display_name : user_attribute; [@ocaml.doc "The display name for the new user."]
  name : user_name;
      [@ocaml.doc
        "The name for the new user. WorkMail directory user names have a maximum length of 64. All \
         others have a maximum length of 20."]
  organization_id : organization_id;
      [@ocaml.doc "The identifier of the organization for which the user is created."]
}
[@@ocaml.doc ""]

type nonrec create_resource_response = {
  resource_id : resource_id option; [@ocaml.doc "The identifier of the new resource."]
}
[@@ocaml.doc ""]

type nonrec create_resource_request = {
  hidden_from_global_address_list : boolean_ option;
      [@ocaml.doc
        "If this parameter is enabled, the resource will be hidden from the address book."]
  description : resource_description option; [@ocaml.doc "Resource description."]
  type_ : resource_type;
      [@ocaml.doc "The type of the new resource. The available types are [equipment] and [room]."]
  name : resource_name; [@ocaml.doc "The name of the new resource."]
  organization_id : organization_id;
      [@ocaml.doc
        "The identifier associated with the organization for which the resource is created."]
}
[@@ocaml.doc ""]

type nonrec directory_in_use_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc
  "The directory is already in use by another WorkMail organization in the same account and Region."]

type nonrec create_organization_response = {
  organization_id : organization_id option; [@ocaml.doc "The organization ID."]
}
[@@ocaml.doc ""]

type nonrec directory_id = string [@@ocaml.doc ""]

type nonrec hosted_zone_id = string [@@ocaml.doc ""]

type nonrec domain = {
  hosted_zone_id : hosted_zone_id option;
      [@ocaml.doc
        "The hosted zone ID for a domain hosted in Route 53. Required when configuring a domain \
         hosted in Route 53."]
  domain_name : domain_name; [@ocaml.doc "The fully qualified domain name."]
}
[@@ocaml.doc
  "The domain to associate with an WorkMail organization.\n\n\
  \ When you configure a domain hosted in Amazon Route 53 (Route 53), all recommended DNS records \
   are added to the organization when you create it. For more information, see {{: \
   https://docs.aws.amazon.com/workmail/latest/adminguide/add_domain.html }Adding a domain} in the \
   {i WorkMail Administrator Guide}."]

type nonrec domains = domain list [@@ocaml.doc ""]

type nonrec create_organization_request = {
  enable_interoperability : boolean_ option;
      [@ocaml.doc
        "When [true], allows organization interoperability between WorkMail and Microsoft \
         Exchange. If [true], you must include a AD Connector directory ID in the request."]
  kms_key_arn : kms_key_arn option;
      [@ocaml.doc "The Amazon Resource Name (ARN) of a customer managed key from AWS KMS."]
  domains : domains option; [@ocaml.doc "The email domains to associate with the organization."]
  client_token : idempotency_client_token option;
      [@ocaml.doc "The idempotency token associated with the request."]
  alias : organization_name; [@ocaml.doc "The organization alias."]
  directory_id : directory_id option; [@ocaml.doc "The AWS Directory Service directory ID."]
}
[@@ocaml.doc ""]

type nonrec create_mobile_device_access_rule_response = {
  mobile_device_access_rule_id : mobile_device_access_rule_id option;
      [@ocaml.doc "The identifier for the newly created mobile device access rule."]
}
[@@ocaml.doc ""]

type nonrec create_mobile_device_access_rule_request = {
  not_device_user_agents : device_user_agent_list option;
      [@ocaml.doc
        "Device user agents that the rule {b will not} match. All other device user agents will \
         match."]
  device_user_agents : device_user_agent_list option;
      [@ocaml.doc "Device user agents that the rule will match."]
  not_device_operating_systems : device_operating_system_list option;
      [@ocaml.doc
        "Device operating systems that the rule {b will not} match. All other device operating \
         systems will match."]
  device_operating_systems : device_operating_system_list option;
      [@ocaml.doc "Device operating systems that the rule will match."]
  not_device_models : device_model_list option;
      [@ocaml.doc
        "Device models that the rule {b will not} match. All other device models will match."]
  device_models : device_model_list option; [@ocaml.doc "Device models that the rule will match."]
  not_device_types : device_type_list option;
      [@ocaml.doc
        "Device types that the rule {b will not} match. All other device types will match."]
  device_types : device_type_list option; [@ocaml.doc "Device types that the rule will match."]
  effect_ : mobile_device_access_rule_effect;
      [@ocaml.doc "The effect of the rule when it matches. Allowed values are [ALLOW] or [DENY]."]
  description : mobile_device_access_rule_description option; [@ocaml.doc "The rule description."]
  name : mobile_device_access_rule_name; [@ocaml.doc "The rule name."]
  client_token : idempotency_client_token option;
      [@ocaml.doc "The idempotency token for the client request."]
  organization_id : organization_id;
      [@ocaml.doc "The WorkMail organization under which the rule will be created."]
}
[@@ocaml.doc ""]

type nonrec create_impersonation_role_response = {
  impersonation_role_id : impersonation_role_id option; [@ocaml.doc "The new impersonation role ID."]
}
[@@ocaml.doc ""]

type nonrec create_impersonation_role_request = {
  rules : impersonation_rule_list; [@ocaml.doc "The list of rules for the impersonation role."]
  description : impersonation_role_description option;
      [@ocaml.doc "The description of the new impersonation role."]
  type_ : impersonation_role_type;
      [@ocaml.doc
        "The impersonation role's type. The available impersonation role types are [READ_ONLY] or \
         [FULL_ACCESS]."]
  name : impersonation_role_name; [@ocaml.doc "The name of the new impersonation role."]
  organization_id : organization_id;
      [@ocaml.doc "The WorkMail organization to create the new impersonation role within."]
  client_token : idempotency_client_token option;
      [@ocaml.doc "The idempotency token for the client request."]
}
[@@ocaml.doc ""]

type nonrec create_identity_center_application_response = {
  application_arn : application_arn option;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the application."]
}
[@@ocaml.doc ""]

type nonrec identity_center_application_name = string [@@ocaml.doc ""]

type nonrec create_identity_center_application_request = {
  client_token : idempotency_client_token option;
      [@ocaml.doc "The idempotency token associated with the request."]
  instance_arn : instance_arn; [@ocaml.doc "The Amazon Resource Name (ARN) of the instance."]
  name : identity_center_application_name;
      [@ocaml.doc "The name of the IAM Identity Center application."]
}
[@@ocaml.doc ""]

type nonrec create_group_response = {
  group_id : work_mail_identifier option; [@ocaml.doc "The identifier of the group."]
}
[@@ocaml.doc ""]

type nonrec create_group_request = {
  hidden_from_global_address_list : boolean_ option;
      [@ocaml.doc "If this parameter is enabled, the group will be hidden from the address book."]
  name : group_name; [@ocaml.doc "The name of the group."]
  organization_id : organization_id;
      [@ocaml.doc "The organization under which the group is to be created."]
}
[@@ocaml.doc ""]

type nonrec create_availability_configuration_response = unit [@@ocaml.doc ""]

type nonrec create_availability_configuration_request = {
  lambda_provider : lambda_availability_provider option;
      [@ocaml.doc
        "Lambda availability provider definition. The request must contain exactly one provider \
         definition, either {!type-create_availability_configuration_request.ews_provider} or \
         {!type-create_availability_configuration_request.lambda_provider}."]
  ews_provider : ews_availability_provider option;
      [@ocaml.doc
        "Exchange Web Services (EWS) availability provider definition. The request must contain \
         exactly one provider definition, either \
         {!type-create_availability_configuration_request.ews_provider} or \
         {!type-create_availability_configuration_request.lambda_provider}."]
  domain_name : domain_name; [@ocaml.doc "The domain to which the provider applies."]
  organization_id : organization_id;
      [@ocaml.doc
        "The WorkMail organization for which the {!type-availability_configuration} will be \
         created."]
  client_token : idempotency_client_token option;
      [@ocaml.doc "An idempotent token that ensures that an API request is executed only once."]
}
[@@ocaml.doc ""]

type nonrec create_alias_response = unit [@@ocaml.doc ""]

type nonrec create_alias_request = {
  alias : email_address; [@ocaml.doc "The alias to add to the member set."]
  entity_id : work_mail_identifier;
      [@ocaml.doc "The member (user or group) to which this alias is added."]
  organization_id : organization_id;
      [@ocaml.doc "The organization under which the member (user or group) exists."]
}
[@@ocaml.doc ""]

type nonrec cancel_mailbox_export_job_response = unit [@@ocaml.doc ""]

type nonrec cancel_mailbox_export_job_request = {
  organization_id : organization_id; [@ocaml.doc "The organization ID."]
  job_id : mailbox_export_job_id; [@ocaml.doc "The job ID."]
  client_token : idempotency_client_token;
      [@ocaml.doc "The idempotency token for the client request."]
}
[@@ocaml.doc ""]

type nonrec impersonation_token = string [@@ocaml.doc ""]

type nonrec expires_in = Smaws_Lib.CoreTypes.Int64.t [@@ocaml.doc ""]

type nonrec assume_impersonation_role_response = {
  expires_in : expires_in option; [@ocaml.doc "The authentication token's validity, in seconds."]
  token : impersonation_token option;
      [@ocaml.doc "The authentication token for the impersonation role."]
}
[@@ocaml.doc ""]

type nonrec assume_impersonation_role_request = {
  impersonation_role_id : impersonation_role_id; [@ocaml.doc "The impersonation role ID to assume."]
  organization_id : organization_id;
      [@ocaml.doc "The WorkMail organization under which the impersonation role will be assumed."]
}
[@@ocaml.doc ""]

type nonrec associate_member_to_group_response = unit [@@ocaml.doc ""]

type nonrec associate_member_to_group_request = {
  member_id : entity_identifier;
      [@ocaml.doc
        "The member (user or group) to associate to the group.\n\n\
        \ The member ID can accept {i UserID or GroupId}, {i Username or Groupname}, or {i email}.\n\n\
        \ \n\
         {ul {- Member: 12345678-1234-1234-1234-123456789012 or \
         S-1-1-12-1234567890-123456789-123456789-1234} {- Email address: member\\@domain.tld} {- \
         Member name: member}}"]
  group_id : entity_identifier;
      [@ocaml.doc
        "The group to which the member (user or group) is associated.\n\n\
        \ The identifier can accept {i GroupId}, {i Groupname}, or {i email}. The following \
         identity formats are available:\n\n\
        \ \n\
         {ul {- Group ID: 12345678-1234-1234-1234-123456789012 or \
         S-1-1-12-1234567890-123456789-123456789-1234} {- Email address: group\\@domain.tld} {- \
         Group name: group}}"]
  organization_id : organization_id; [@ocaml.doc "The organization under which the group exists."]
}
[@@ocaml.doc ""]

type nonrec associate_delegate_to_resource_response = unit [@@ocaml.doc ""]

type nonrec associate_delegate_to_resource_request = {
  entity_id : entity_identifier;
      [@ocaml.doc
        "The member (user or group) to associate to the resource.\n\n\
        \ The entity ID can accept {i UserId or GroupID}, {i Username or Groupname}, or {i email}.\n\n\
        \ \n\
         {ul {- Entity: 12345678-1234-1234-1234-123456789012 or \
         S-1-1-12-1234567890-123456789-123456789-1234} {- Email address: entity\\@domain.tld} {- \
         Entity: entity}}"]
  resource_id : entity_identifier;
      [@ocaml.doc
        "The resource for which members (users or groups) are associated.\n\n\
        \ The identifier can accept {i ResourceId}, {i Resourcename}, or {i email}. The following \
         identity formats are available:\n\n\
        \ \n\
         {ul {- Resource ID: r-0123456789a0123456789b0123456789} {- Email address: \
         resource\\@domain.tld} {- Resource name: resource}}"]
  organization_id : organization_id; [@ocaml.doc "The organization under which the resource exists."]
}
[@@ocaml.doc ""]
