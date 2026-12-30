[@@@ocaml.text
"Organizations is a web service that enables you to consolidate your multiple Amazon Web Services \
 accounts into an {i organization} and centrally manage your accounts and their resources.\n\n\
\ This guide provides descriptions of the Organizations operations. For more information about \
 using this service, see the {{: \
 https://docs.aws.amazon.com/organizations/latest/userguide/orgs_introduction.html }Organizations \
 User Guide}.\n\n\
\  {b Support and feedback for Organizations} \n\n\
\ We welcome your feedback. You can post your feedback and questions in the {{: \
 https://forums.aws.amazon.com/forum.jspa?forumID=219 }Organizations support forum}. For more \
 information about the Amazon Web Services Support forums, see {{: \
 https://forums.aws.amazon.com/help.jspa }Forums Help}.\n\n\
\  {b Endpoint to call When using the CLI or the Amazon Web Services SDK} \n\n\
\ For the current release of Organizations, specify the [us-east-1] region for all Amazon Web \
 Services API and CLI calls made from the commercial Amazon Web Services Regions outside of China. \
 If calling from one of the Amazon Web Services Regions in China, then specify [cn-northwest-1]. \
 You can do this in the CLI by using these parameters and commands:\n\n\
\ \n\
 {ul {- Use the following parameter with each command to specify both the endpoint and its region:\n\n\
\  [--endpoint-url https://organizations.us-east-1.amazonaws.com] {i (from commercial Amazon Web \
 Services Regions outside of China)} \n\n\
\ or\n\n\
\  [--endpoint-url https://organizations.cn-northwest-1.amazonaws.com.cn] {i (from Amazon Web \
 Services Regions in China)}} {- Use the default endpoint, but configure your default region with \
 this command:\n\n\
\  [aws configure set default.region us-east-1] {i (from commercial Amazon Web Services Regions \
 outside of China)} \n\n\
\ or\n\n\
\  [aws configure set default.region cn-northwest-1] {i (from Amazon Web Services Regions in \
 China)}} {- Use the following parameter with each command to specify the endpoint:\n\n\
\  [--region us-east-1] {i (from commercial Amazon Web Services Regions outside of China)} \n\n\
\ or\n\n\
\  [--region cn-northwest-1] {i (from Amazon Web Services Regions in China)}}}\n\
\  {b Recording API Requests} \n\n\
\ Organizations supports CloudTrail, a service that records Amazon Web Services API calls for your \
 Amazon Web Services account and delivers log files to an Amazon S3 bucket. By using information \
 collected by CloudTrail, you can determine which requests the Organizations service received, who \
 made the request and when, and so on. For more about Organizations and its support for \
 CloudTrail, see {{: \
 https://docs.aws.amazon.com/organizations/latest/userguide/orgs_incident-response.html#orgs_cloudtrail-integration \
 }Logging Organizations API calls with CloudTrail} in the {i Organizations User Guide}. To learn \
 more about CloudTrail, including how to turn it on and find your log files, see the {{: \
 https://docs.aws.amazon.com/awscloudtrail/latest/userguide/what_is_cloud_trail_top_level.html \
 }CloudTrail User Guide}.\n\n\
 Organizations client library built on EIO."]

open Types

(** {1:types Types} *)

module Types = Types

(** {1:builders Builders} *)

val make_transfer_participant :
  ?management_account_email:email ->
  ?management_account_id:account_id ->
  unit ->
  transfer_participant

val make_responsibility_transfer :
  ?active_handshake_id:handshake_id ->
  ?end_timestamp:timestamp ->
  ?start_timestamp:timestamp ->
  ?target:transfer_participant ->
  ?source:transfer_participant ->
  ?status:responsibility_transfer_status ->
  ?type_:responsibility_transfer_type ->
  ?id:responsibility_transfer_id ->
  ?name:responsibility_transfer_name ->
  ?arn:responsibility_transfer_arn ->
  unit ->
  responsibility_transfer

val make_update_responsibility_transfer_response :
  ?responsibility_transfer:responsibility_transfer ->
  unit ->
  update_responsibility_transfer_response

val make_update_responsibility_transfer_request :
  name:responsibility_transfer_name ->
  id:responsibility_transfer_id ->
  unit ->
  update_responsibility_transfer_request

val make_policy_summary :
  ?aws_managed:aws_managed_policy ->
  ?type_:policy_type ->
  ?description:policy_description ->
  ?name:policy_name ->
  ?arn:policy_arn ->
  ?id:policy_id ->
  unit ->
  policy_summary

val make_policy : ?content:policy_content -> ?policy_summary:policy_summary -> unit -> policy
val make_update_policy_response : ?policy:policy -> unit -> update_policy_response

val make_update_policy_request :
  ?content:policy_content ->
  ?description:policy_description ->
  ?name:policy_name ->
  policy_id:policy_id ->
  unit ->
  update_policy_request

val make_organizational_unit :
  ?path:path ->
  ?name:organizational_unit_name ->
  ?arn:organizational_unit_arn ->
  ?id:organizational_unit_id ->
  unit ->
  organizational_unit

val make_update_organizational_unit_response :
  ?organizational_unit:organizational_unit -> unit -> update_organizational_unit_response

val make_update_organizational_unit_request :
  ?name:organizational_unit_name ->
  organizational_unit_id:organizational_unit_id ->
  unit ->
  update_organizational_unit_request

val make_untag_resource_request :
  tag_keys:tag_keys -> resource_id:taggable_resource_id -> unit -> untag_resource_request

val make_terminate_responsibility_transfer_response :
  ?responsibility_transfer:responsibility_transfer ->
  unit ->
  terminate_responsibility_transfer_response

val make_terminate_responsibility_transfer_request :
  ?end_timestamp:timestamp ->
  id:responsibility_transfer_id ->
  unit ->
  terminate_responsibility_transfer_request

val make_tag : value:tag_value -> key:tag_key -> unit -> tag

val make_tag_resource_request :
  tags:tags -> resource_id:taggable_resource_id -> unit -> tag_resource_request

val make_policy_type_summary :
  ?status:policy_type_status -> ?type_:policy_type -> unit -> policy_type_summary

val make_root :
  ?policy_types:policy_types -> ?name:root_name -> ?arn:root_arn -> ?id:root_id -> unit -> root

val make_resource_policy_summary :
  ?arn:resource_policy_arn -> ?id:resource_policy_id -> unit -> resource_policy_summary

val make_resource_policy :
  ?content:resource_policy_content ->
  ?resource_policy_summary:resource_policy_summary ->
  unit ->
  resource_policy

val make_remove_account_from_organization_request :
  account_id:account_id -> unit -> remove_account_from_organization_request

val make_register_delegated_administrator_request :
  service_principal:service_principal ->
  account_id:account_id ->
  unit ->
  register_delegated_administrator_request

val make_put_resource_policy_response :
  ?resource_policy:resource_policy -> unit -> put_resource_policy_response

val make_put_resource_policy_request :
  ?tags:tags -> content:resource_policy_content -> unit -> put_resource_policy_request

val make_policy_target_summary :
  ?type_:target_type ->
  ?name:target_name ->
  ?arn:generic_arn ->
  ?target_id:policy_target_id ->
  unit ->
  policy_target_summary

val make_parent : ?type_:parent_type -> ?id:parent_id -> unit -> parent

val make_organization :
  ?available_policy_types:policy_types ->
  ?master_account_email:email ->
  ?master_account_id:account_id ->
  ?master_account_arn:account_arn ->
  ?feature_set:organization_feature_set ->
  ?arn:organization_arn ->
  ?id:organization_id ->
  unit ->
  organization

val make_move_account_request :
  destination_parent_id:parent_id ->
  source_parent_id:parent_id ->
  account_id:account_id ->
  unit ->
  move_account_request

val make_list_targets_for_policy_response :
  ?next_token:next_token -> ?targets:policy_targets -> unit -> list_targets_for_policy_response

val make_list_targets_for_policy_request :
  ?max_results:max_results ->
  ?next_token:next_token ->
  policy_id:policy_id ->
  unit ->
  list_targets_for_policy_request

val make_list_tags_for_resource_response :
  ?next_token:next_token -> ?tags:tags -> unit -> list_tags_for_resource_response

val make_list_tags_for_resource_request :
  ?next_token:next_token ->
  resource_id:taggable_resource_id ->
  unit ->
  list_tags_for_resource_request

val make_list_roots_response : ?next_token:next_token -> ?roots:roots -> unit -> list_roots_response

val make_list_roots_request :
  ?max_results:max_results -> ?next_token:next_token -> unit -> list_roots_request

val make_list_policies_response :
  ?next_token:next_token -> ?policies:policies -> unit -> list_policies_response

val make_list_policies_request :
  ?max_results:max_results ->
  ?next_token:next_token ->
  filter:policy_type ->
  unit ->
  list_policies_request

val make_list_policies_for_target_response :
  ?next_token:next_token -> ?policies:policies -> unit -> list_policies_for_target_response

val make_list_policies_for_target_request :
  ?max_results:max_results ->
  ?next_token:next_token ->
  filter:policy_type ->
  target_id:policy_target_id ->
  unit ->
  list_policies_for_target_request

val make_list_parents_response :
  ?next_token:next_token -> ?parents:parents -> unit -> list_parents_response

val make_list_parents_request :
  ?max_results:max_results ->
  ?next_token:next_token ->
  child_id:child_id ->
  unit ->
  list_parents_request

val make_list_outbound_responsibility_transfers_response :
  ?next_token:next_token ->
  ?responsibility_transfers:responsibility_transfers ->
  unit ->
  list_outbound_responsibility_transfers_response

val make_list_outbound_responsibility_transfers_request :
  ?max_results:max_results ->
  ?next_token:next_token ->
  type_:responsibility_transfer_type ->
  unit ->
  list_outbound_responsibility_transfers_request

val make_list_organizational_units_for_parent_response :
  ?next_token:next_token ->
  ?organizational_units:organizational_units ->
  unit ->
  list_organizational_units_for_parent_response

val make_list_organizational_units_for_parent_request :
  ?max_results:max_results ->
  ?next_token:next_token ->
  parent_id:parent_id ->
  unit ->
  list_organizational_units_for_parent_request

val make_list_inbound_responsibility_transfers_response :
  ?next_token:next_token ->
  ?responsibility_transfers:responsibility_transfers ->
  unit ->
  list_inbound_responsibility_transfers_response

val make_list_inbound_responsibility_transfers_request :
  ?max_results:max_results ->
  ?next_token:next_token ->
  ?id:responsibility_transfer_id ->
  type_:responsibility_transfer_type ->
  unit ->
  list_inbound_responsibility_transfers_request

val make_handshake_party :
  type_:handshake_party_type -> id:handshake_party_id -> unit -> handshake_party

val make_handshake_resource :
  ?resources:handshake_resources ->
  ?type_:handshake_resource_type ->
  ?value:handshake_resource_value ->
  unit ->
  handshake_resource

val make_handshake :
  ?resources:handshake_resources ->
  ?action:action_type ->
  ?expiration_timestamp:timestamp ->
  ?requested_timestamp:timestamp ->
  ?state:handshake_state ->
  ?parties:handshake_parties ->
  ?arn:handshake_arn ->
  ?id:handshake_id ->
  unit ->
  handshake

val make_list_handshakes_for_organization_response :
  ?next_token:next_token ->
  ?handshakes:handshakes ->
  unit ->
  list_handshakes_for_organization_response

val make_handshake_filter :
  ?parent_handshake_id:handshake_id -> ?action_type:action_type -> unit -> handshake_filter

val make_list_handshakes_for_organization_request :
  ?max_results:max_results ->
  ?next_token:next_token ->
  ?filter:handshake_filter ->
  unit ->
  list_handshakes_for_organization_request

val make_list_handshakes_for_account_response :
  ?next_token:next_token -> ?handshakes:handshakes -> unit -> list_handshakes_for_account_response

val make_list_handshakes_for_account_request :
  ?max_results:max_results ->
  ?next_token:next_token ->
  ?filter:handshake_filter ->
  unit ->
  list_handshakes_for_account_request

val make_effective_policy_validation_error :
  ?contributing_policies:policy_ids ->
  ?path_to_error:path_to_error ->
  ?error_message:error_message ->
  ?error_code:error_code ->
  unit ->
  effective_policy_validation_error

val make_list_effective_policy_validation_errors_response :
  ?effective_policy_validation_errors:effective_policy_validation_errors ->
  ?next_token:next_token ->
  ?evaluation_timestamp:timestamp ->
  ?path:path ->
  ?policy_type:effective_policy_type ->
  ?account_id:account_id ->
  unit ->
  list_effective_policy_validation_errors_response

val make_list_effective_policy_validation_errors_request :
  ?max_results:max_results ->
  ?next_token:next_token ->
  policy_type:effective_policy_type ->
  account_id:account_id ->
  unit ->
  list_effective_policy_validation_errors_request

val make_delegated_service :
  ?delegation_enabled_date:timestamp ->
  ?service_principal:service_principal ->
  unit ->
  delegated_service

val make_list_delegated_services_for_account_response :
  ?next_token:next_token ->
  ?delegated_services:delegated_services ->
  unit ->
  list_delegated_services_for_account_response

val make_list_delegated_services_for_account_request :
  ?max_results:max_results ->
  ?next_token:next_token ->
  account_id:account_id ->
  unit ->
  list_delegated_services_for_account_request

val make_delegated_administrator :
  ?delegation_enabled_date:timestamp ->
  ?joined_timestamp:timestamp ->
  ?joined_method:account_joined_method ->
  ?state:account_state ->
  ?status:account_status ->
  ?name:account_name ->
  ?email:email ->
  ?arn:account_arn ->
  ?id:account_id ->
  unit ->
  delegated_administrator

val make_list_delegated_administrators_response :
  ?next_token:next_token ->
  ?delegated_administrators:delegated_administrators ->
  unit ->
  list_delegated_administrators_response

val make_list_delegated_administrators_request :
  ?max_results:max_results ->
  ?next_token:next_token ->
  ?service_principal:service_principal ->
  unit ->
  list_delegated_administrators_request

val make_create_account_status :
  ?failure_reason:create_account_failure_reason ->
  ?gov_cloud_account_id:account_id ->
  ?account_id:account_id ->
  ?completed_timestamp:timestamp ->
  ?requested_timestamp:timestamp ->
  ?state:create_account_state ->
  ?account_name:create_account_name ->
  ?id:create_account_request_id ->
  unit ->
  create_account_status

val make_list_create_account_status_response :
  ?next_token:next_token ->
  ?create_account_statuses:create_account_statuses ->
  unit ->
  list_create_account_status_response

val make_list_create_account_status_request :
  ?max_results:max_results ->
  ?next_token:next_token ->
  ?states:create_account_states ->
  unit ->
  list_create_account_status_request

val make_child : ?type_:child_type -> ?id:child_id -> unit -> child

val make_list_children_response :
  ?next_token:next_token -> ?children:children -> unit -> list_children_response

val make_list_children_request :
  ?max_results:max_results ->
  ?next_token:next_token ->
  child_type:child_type ->
  parent_id:parent_id ->
  unit ->
  list_children_request

val make_account :
  ?joined_timestamp:timestamp ->
  ?joined_method:account_joined_method ->
  ?paths:paths ->
  ?state:account_state ->
  ?status:account_status ->
  ?name:account_name ->
  ?email:email ->
  ?arn:account_arn ->
  ?id:account_id ->
  unit ->
  account

val make_list_accounts_with_invalid_effective_policy_response :
  ?next_token:next_token ->
  ?policy_type:effective_policy_type ->
  ?accounts:accounts ->
  unit ->
  list_accounts_with_invalid_effective_policy_response

val make_list_accounts_with_invalid_effective_policy_request :
  ?max_results:max_results ->
  ?next_token:next_token ->
  policy_type:effective_policy_type ->
  unit ->
  list_accounts_with_invalid_effective_policy_request

val make_list_accounts_response :
  ?next_token:next_token -> ?accounts:accounts -> unit -> list_accounts_response

val make_list_accounts_request :
  ?max_results:max_results -> ?next_token:next_token -> unit -> list_accounts_request

val make_list_accounts_for_parent_response :
  ?next_token:next_token -> ?accounts:accounts -> unit -> list_accounts_for_parent_response

val make_list_accounts_for_parent_request :
  ?max_results:max_results ->
  ?next_token:next_token ->
  parent_id:parent_id ->
  unit ->
  list_accounts_for_parent_request

val make_enabled_service_principal :
  ?date_enabled:timestamp ->
  ?service_principal:service_principal ->
  unit ->
  enabled_service_principal

val make_list_aws_service_access_for_organization_response :
  ?next_token:next_token ->
  ?enabled_service_principals:enabled_service_principals ->
  unit ->
  list_aws_service_access_for_organization_response

val make_list_aws_service_access_for_organization_request :
  ?max_results:max_results ->
  ?next_token:next_token ->
  unit ->
  list_aws_service_access_for_organization_request

val make_invite_organization_to_transfer_responsibility_response :
  ?handshake:handshake -> unit -> invite_organization_to_transfer_responsibility_response

val make_invite_organization_to_transfer_responsibility_request :
  ?tags:tags ->
  ?notes:handshake_notes ->
  source_name:responsibility_transfer_name ->
  start_timestamp:timestamp ->
  target:handshake_party ->
  type_:responsibility_transfer_type ->
  unit ->
  invite_organization_to_transfer_responsibility_request

val make_invite_account_to_organization_response :
  ?handshake:handshake -> unit -> invite_account_to_organization_response

val make_invite_account_to_organization_request :
  ?tags:tags ->
  ?notes:handshake_notes ->
  target:handshake_party ->
  unit ->
  invite_account_to_organization_request

val make_enable_policy_type_response : ?root:root -> unit -> enable_policy_type_response

val make_enable_policy_type_request :
  policy_type:policy_type -> root_id:root_id -> unit -> enable_policy_type_request

val make_enable_all_features_response : ?handshake:handshake -> unit -> enable_all_features_response
val make_enable_all_features_request : unit -> unit

val make_enable_aws_service_access_request :
  service_principal:service_principal -> unit -> enable_aws_service_access_request

val make_effective_policy :
  ?policy_type:effective_policy_type ->
  ?target_id:policy_target_id ->
  ?last_updated_timestamp:timestamp ->
  ?policy_content:policy_content ->
  unit ->
  effective_policy

val make_disable_policy_type_response : ?root:root -> unit -> disable_policy_type_response

val make_disable_policy_type_request :
  policy_type:policy_type -> root_id:root_id -> unit -> disable_policy_type_request

val make_disable_aws_service_access_request :
  service_principal:service_principal -> unit -> disable_aws_service_access_request

val make_detach_policy_request :
  target_id:policy_target_id -> policy_id:policy_id -> unit -> detach_policy_request

val make_describe_responsibility_transfer_response :
  ?responsibility_transfer:responsibility_transfer ->
  unit ->
  describe_responsibility_transfer_response

val make_describe_responsibility_transfer_request :
  id:responsibility_transfer_id -> unit -> describe_responsibility_transfer_request

val make_describe_resource_policy_response :
  ?resource_policy:resource_policy -> unit -> describe_resource_policy_response

val make_describe_policy_response : ?policy:policy -> unit -> describe_policy_response
val make_describe_policy_request : policy_id:policy_id -> unit -> describe_policy_request

val make_describe_organizational_unit_response :
  ?organizational_unit:organizational_unit -> unit -> describe_organizational_unit_response

val make_describe_organizational_unit_request :
  organizational_unit_id:organizational_unit_id -> unit -> describe_organizational_unit_request

val make_describe_organization_response :
  ?organization:organization -> unit -> describe_organization_response

val make_describe_handshake_response : ?handshake:handshake -> unit -> describe_handshake_response

val make_describe_handshake_request :
  handshake_id:handshake_id -> unit -> describe_handshake_request

val make_describe_effective_policy_response :
  ?effective_policy:effective_policy -> unit -> describe_effective_policy_response

val make_describe_effective_policy_request :
  ?target_id:policy_target_id ->
  policy_type:effective_policy_type ->
  unit ->
  describe_effective_policy_request

val make_describe_create_account_status_response :
  ?create_account_status:create_account_status -> unit -> describe_create_account_status_response

val make_describe_create_account_status_request :
  create_account_request_id:create_account_request_id ->
  unit ->
  describe_create_account_status_request

val make_describe_account_response : ?account:account -> unit -> describe_account_response
val make_describe_account_request : account_id:account_id -> unit -> describe_account_request

val make_deregister_delegated_administrator_request :
  service_principal:service_principal ->
  account_id:account_id ->
  unit ->
  deregister_delegated_administrator_request

val make_delete_policy_request : policy_id:policy_id -> unit -> delete_policy_request

val make_delete_organizational_unit_request :
  organizational_unit_id:organizational_unit_id -> unit -> delete_organizational_unit_request

val make_decline_handshake_response : ?handshake:handshake -> unit -> decline_handshake_response
val make_decline_handshake_request : handshake_id:handshake_id -> unit -> decline_handshake_request
val make_create_policy_response : ?policy:policy -> unit -> create_policy_response

val make_create_policy_request :
  ?tags:tags ->
  type_:policy_type ->
  name:policy_name ->
  description:policy_description ->
  content:policy_content ->
  unit ->
  create_policy_request

val make_create_organizational_unit_response :
  ?organizational_unit:organizational_unit -> unit -> create_organizational_unit_response

val make_create_organizational_unit_request :
  ?tags:tags ->
  name:organizational_unit_name ->
  parent_id:parent_id ->
  unit ->
  create_organizational_unit_request

val make_create_organization_response :
  ?organization:organization -> unit -> create_organization_response

val make_create_organization_request :
  ?feature_set:organization_feature_set -> unit -> create_organization_request

val make_create_gov_cloud_account_response :
  ?create_account_status:create_account_status -> unit -> create_gov_cloud_account_response

val make_create_gov_cloud_account_request :
  ?tags:tags ->
  ?iam_user_access_to_billing:iam_user_access_to_billing ->
  ?role_name:role_name ->
  account_name:create_account_name ->
  email:email ->
  unit ->
  create_gov_cloud_account_request

val make_create_account_response :
  ?create_account_status:create_account_status -> unit -> create_account_response

val make_create_account_request :
  ?tags:tags ->
  ?iam_user_access_to_billing:iam_user_access_to_billing ->
  ?role_name:role_name ->
  account_name:create_account_name ->
  email:email ->
  unit ->
  create_account_request

val make_close_account_request : account_id:account_id -> unit -> close_account_request
val make_cancel_handshake_response : ?handshake:handshake -> unit -> cancel_handshake_response
val make_cancel_handshake_request : handshake_id:handshake_id -> unit -> cancel_handshake_request

val make_attach_policy_request :
  target_id:policy_target_id -> policy_id:policy_id -> unit -> attach_policy_request

val make_accept_handshake_response : ?handshake:handshake -> unit -> accept_handshake_response

val make_accept_handshake_request : handshake_id:handshake_id -> unit -> accept_handshake_request
(** {1:operations Operations} *)

module AcceptHandshake : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AccessDeniedForDependencyException of access_denied_for_dependency_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `ConcurrentModificationException of concurrent_modification_exception
    | `ConstraintViolationException of constraint_violation_exception
    | `HandshakeAlreadyInStateException of handshake_already_in_state_exception
    | `HandshakeConstraintViolationException of handshake_constraint_violation_exception
    | `HandshakeNotFoundException of handshake_not_found_exception
    | `InvalidHandshakeTransitionException of invalid_handshake_transition_exception
    | `InvalidInputException of invalid_input_exception
    | `MasterCannotLeaveOrganizationException of master_cannot_leave_organization_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    accept_handshake_request ->
    ( accept_handshake_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AccessDeniedForDependencyException of access_denied_for_dependency_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `HandshakeAlreadyInStateException of handshake_already_in_state_exception
      | `HandshakeConstraintViolationException of handshake_constraint_violation_exception
      | `HandshakeNotFoundException of handshake_not_found_exception
      | `InvalidHandshakeTransitionException of invalid_handshake_transition_exception
      | `InvalidInputException of invalid_input_exception
      | `MasterCannotLeaveOrganizationException of master_cannot_leave_organization_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    accept_handshake_request ->
    ( accept_handshake_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AccessDeniedForDependencyException of access_denied_for_dependency_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `HandshakeAlreadyInStateException of handshake_already_in_state_exception
      | `HandshakeConstraintViolationException of handshake_constraint_violation_exception
      | `HandshakeNotFoundException of handshake_not_found_exception
      | `InvalidHandshakeTransitionException of invalid_handshake_transition_exception
      | `InvalidInputException of invalid_input_exception
      | `MasterCannotLeaveOrganizationException of master_cannot_leave_organization_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Accepts a handshake by sending an [ACCEPTED] response to the sender. You can view accepted \
   handshakes in API responses for 30 days before they are deleted.\n\n\
  \  {b Only the management account can accept the following handshakes}:\n\n\
  \ \n\
   {ul {- Enable all features final confirmation ([APPROVE_ALL_FEATURES])} {- Billing transfer \
   ([TRANSFER_RESPONSIBILITY])}}\n\
  \ For more information, see {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/manage-begin-all-features-standard-migration.html#manage-approve-all-features-invite \
   }Enabling all features} and {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_transfer_billing-respond-invitation.html \
   }Responding to a billing transfer invitation} in the {i Organizations User Guide}.\n\n\
  \  {b Only a member account can accept the following handshakes}:\n\n\
  \ \n\
   {ul {- Invitation to join ([INVITE])} {- Approve all features request ([ENABLE_ALL_FEATURES])}}\n\
  \ For more information, see {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_accounts_accept-decline-invite.html \
   }Responding to invitations} and {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/manage-begin-all-features-standard-migration.html#manage-approve-all-features-invite \
   }Enabling all features} in the {i Organizations User Guide}.\n\n\
  \ When a handshake is accepted, Organizations logs membership events in CloudTrail, available \
   only in the management account's event history. If the account was standalone and joined a new \
   organization, an [AccountJoinedOrganization] event is logged with [joinedMethod:Invited] and \
   [joinedTime] fields. If the account departed one organization and joined another, both an \
   [AccountDepartedOrganization] event with [departedMethod:Left] and [departedTime] and an \
   [AccountJoinedOrganization] event with [joinedMethod:Invited] and [joinedTime] are logged in \
   their respective management accounts."]

module AttachPolicy : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `ConcurrentModificationException of concurrent_modification_exception
    | `ConstraintViolationException of constraint_violation_exception
    | `DuplicatePolicyAttachmentException of duplicate_policy_attachment_exception
    | `InvalidInputException of invalid_input_exception
    | `PolicyChangesInProgressException of policy_changes_in_progress_exception
    | `PolicyNotFoundException of policy_not_found_exception
    | `PolicyTypeNotEnabledException of policy_type_not_enabled_exception
    | `ServiceException of service_exception
    | `TargetNotFoundException of target_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    attach_policy_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `DuplicatePolicyAttachmentException of duplicate_policy_attachment_exception
      | `InvalidInputException of invalid_input_exception
      | `PolicyChangesInProgressException of policy_changes_in_progress_exception
      | `PolicyNotFoundException of policy_not_found_exception
      | `PolicyTypeNotEnabledException of policy_type_not_enabled_exception
      | `ServiceException of service_exception
      | `TargetNotFoundException of target_not_found_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    attach_policy_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `DuplicatePolicyAttachmentException of duplicate_policy_attachment_exception
      | `InvalidInputException of invalid_input_exception
      | `PolicyChangesInProgressException of policy_changes_in_progress_exception
      | `PolicyNotFoundException of policy_not_found_exception
      | `PolicyTypeNotEnabledException of policy_type_not_enabled_exception
      | `ServiceException of service_exception
      | `TargetNotFoundException of target_not_found_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Attaches a policy to a root, an organizational unit (OU), or an individual account. How the \
   policy affects accounts depends on the type of policy. Refer to the {i Organizations User \
   Guide} for information about each policy type:\n\n\
  \ \n\
   {ul {- {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_scp.html \
   }SERVICE_CONTROL_POLICY}} {- {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_rcps.html \
   }RESOURCE_CONTROL_POLICY}} {- {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_declarative.html \
   }DECLARATIVE_POLICY_EC2}} {- {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_backup.html \
   }BACKUP_POLICY}} {- {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_tag-policies.html \
   }TAG_POLICY}} {- {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_chatbot.html \
   }CHATBOT_POLICY}} {- {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_ai-opt-out.html \
   }AISERVICES_OPT_OUT_POLICY}} {- {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_security_hub.html \
   }SECURITYHUB_POLICY}} {- {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_upgrade_rollout.html \
   }UPGRADE_ROLLOUT_POLICY}} {- {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_inspector.html \
   }INSPECTOR_POLICY}} {- {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_bedrock.html \
   }BEDROCK_POLICY}} {- {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_s3.html \
   }S3_POLICY}} {- {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_network_security_director.html \
   }NETWORK_SECURITY_DIRECTOR_POLICY}}}\n\
  \ You can only call this operation from the management account or a member account that is a \
   delegated administrator."]

module CancelHandshake : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConcurrentModificationException of concurrent_modification_exception
    | `HandshakeAlreadyInStateException of handshake_already_in_state_exception
    | `HandshakeNotFoundException of handshake_not_found_exception
    | `InvalidHandshakeTransitionException of invalid_handshake_transition_exception
    | `InvalidInputException of invalid_input_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    cancel_handshake_request ->
    ( cancel_handshake_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `HandshakeAlreadyInStateException of handshake_already_in_state_exception
      | `HandshakeNotFoundException of handshake_not_found_exception
      | `InvalidHandshakeTransitionException of invalid_handshake_transition_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    cancel_handshake_request ->
    ( cancel_handshake_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `HandshakeAlreadyInStateException of handshake_already_in_state_exception
      | `HandshakeNotFoundException of handshake_not_found_exception
      | `InvalidHandshakeTransitionException of invalid_handshake_transition_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Cancels a {!Types.type-cancel_handshake_response.handshake}.\n\n\
  \ Only the account that sent a handshake can call this operation. The recipient of the handshake \
   can't cancel it, but can use {!module-DeclineHandshake} to decline. After a handshake is \
   canceled, the recipient can no longer respond to the handshake.\n\n\
  \ You can view canceled handshakes in API responses for 30 days before they are deleted."]

module CloseAccount : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AccountAlreadyClosedException of account_already_closed_exception
    | `AccountNotFoundException of account_not_found_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `ConcurrentModificationException of concurrent_modification_exception
    | `ConflictException of conflict_exception
    | `ConstraintViolationException of constraint_violation_exception
    | `InvalidInputException of invalid_input_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    close_account_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AccountAlreadyClosedException of account_already_closed_exception
      | `AccountNotFoundException of account_not_found_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConflictException of conflict_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    close_account_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AccountAlreadyClosedException of account_already_closed_exception
      | `AccountNotFoundException of account_not_found_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConflictException of conflict_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Closes an Amazon Web Services member account within an organization. You can close an account \
   when {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html \
   }all features are enabled }. You can't close the management account with this API. This is an \
   asynchronous request that Amazon Web Services performs in the background. Because \
   {!module-CloseAccount} operates asynchronously, it can return a successful completion message \
   even though account closure might still be in progress. You need to wait a few minutes before \
   the account is fully closed. To check the status of the request, do one of the following:\n\n\
  \ \n\
   {ul {- Use the {!Types.type-close_account_request.account_id} that you sent in the \
   {!module-CloseAccount} request to provide as a parameter to the {!module-DescribeAccount} \
   operation. \n\n\
  \ While the close account request is in progress, Account status will indicate PENDING_CLOSURE. \
   When the close account request completes, the status will change to SUSPENDED.} {- Check the \
   CloudTrail log for the [CloseAccountResult] event that gets published after the account closes \
   successfully. For information on using CloudTrail with Organizations, see {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_security_incident-response.html#orgs_cloudtrail-integration \
   }Logging and monitoring in Organizations} in the {i Organizations User Guide}.}}\n\
  \  \n\
   {ul {- Resources remaining within the account after closing will be automatically deleted after \
   90 days. During this 90-day period, the resources won't be available unless you contact Amazon \
   Web Services Support to reopen the account. After 90 days, you can't reopen an account. You \
   might still receive a {{: https://repost.aws/knowledge-center/closed-account-bill }bill after \
   account closure}.} {- Within a rolling 30 day period you can close the higher of either 250 or \
   20% of the member accounts in your organization, up to a maximum of 1,000. This quota is not \
   bound by a calendar month, but starts when you close an account. After you reach this limit, \
   you can't close additional accounts. For more information, see {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_accounts_close.html \
   }Closing a member account in your organization} and {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_reference_limits.html }Quotas \
   for Organizations} in the {i Organizations User Guide}.} {- To reinstate a closed account, \
   contact Amazon Web Services Support within the 90-day grace period while the account is in \
   SUSPENDED status.} {- If the Amazon Web Services account you attempt to close is linked to an \
   Amazon Web Services GovCloud (US) account, the {!module-CloseAccount} request will close both \
   accounts. To learn important pre-closure details, see {{: \
   https://docs.aws.amazon.com/govcloud-us/latest/UserGuide/Closing-govcloud-account.html } \
   Closing an Amazon Web Services GovCloud (US) account} in the {i  Amazon Web Services GovCloud \
   User Guide}.}}\n\
  \  After the permanent termination of the account after the 90-day waiting period, Organizations \
   logs a membership event in CloudTrail. The event is an [AccountDepartedOrganization] event with \
   [departedMethod:Cleaned] and [departedTime]. This event is available only in the management \
   account's event history."]

module CreateAccount : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `ConcurrentModificationException of concurrent_modification_exception
    | `ConstraintViolationException of constraint_violation_exception
    | `FinalizingOrganizationException of finalizing_organization_exception
    | `InvalidInputException of invalid_input_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_account_request ->
    ( create_account_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `FinalizingOrganizationException of finalizing_organization_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_account_request ->
    ( create_account_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `FinalizingOrganizationException of finalizing_organization_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates an Amazon Web Services account that is automatically a member of the organization whose \
   credentials made the request. This is an asynchronous request that Amazon Web Services performs \
   in the background. Because {!module-CreateAccount} operates asynchronously, it can return a \
   successful completion message even though account initialization might still be in progress. \
   You might need to wait a few minutes before you can successfully access the account. To check \
   the status of the request, do one of the following:\n\n\
  \ \n\
   {ul {- Use the [Id] value of the {!Types.type-create_account_response.create_account_status} \
   response element from this operation to provide as a parameter to the \
   {!module-DescribeCreateAccountStatus} operation.} {- Check the CloudTrail log for the \
   [CreateAccountResult] event. For information on using CloudTrail with Organizations, see {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_security_incident-response.html#orgs_cloudtrail-integration \
   }Logging and monitoring in Organizations} in the {i Organizations User Guide}.}}\n\
  \ Additionally, the [AccountJoinedOrganization] event is logged in CloudTrail and is available \
   only in the management account's event history. This event includes [joinedMethod:Created] and \
   [joinedTime] fields to provide context on how and when the account joined the organization.\n\n\
  \ The user who calls the API to create an account must have the [organizations:CreateAccount] \
   permission. If you enabled all features in the organization, Organizations creates the required \
   service-linked role named [AWSServiceRoleForOrganizations]. For more information, see {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html#orgs_integrate_services-using_slrs \
   }Organizations and service-linked roles} in the {i Organizations User Guide}.\n\n\
  \ If the request includes tags, then the requester must have the [organizations:TagResource] \
   permission.\n\n\
  \ Organizations preconfigures the new member account with a role (named \
   [OrganizationAccountAccessRole] by default) that grants users in the management account \
   administrator permissions in the new member account. Principals in the management account can \
   assume the role. Organizations clones the company name and address information for the new \
   account from the organization's management account.\n\n\
  \ You can only call this operation from the management account.\n\n\
  \ For more information about creating accounts, see {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_accounts_create.html \
   }Creating a member account in your organization} in the {i Organizations User Guide}.\n\n\
  \  \n\
   {ul {- When you create an account in an organization using the Organizations console, API, or \
   CLI commands, the information required for the account to operate as a standalone account, such \
   as a payment method is {i not} automatically collected. If you must remove an account from your \
   organization later, you can do so only after you provide the missing information. For more \
   information, see {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_account-before-remove.html \
   }Considerations before removing an account from an organization} in the {i Organizations User \
   Guide}.} {- If you get an exception that indicates that you exceeded your account limits for \
   the organization, contact {{: https://console.aws.amazon.com/support/home#/ }Amazon Web \
   Services Support}.} {- If you get an exception that indicates that the operation failed because \
   your organization is still initializing, wait one hour and then try again. If the error \
   persists, contact {{: https://console.aws.amazon.com/support/home#/ }Amazon Web Services \
   Support}.} {- It isn't recommended to use {!module-CreateAccount} to create multiple temporary \
   accounts, and using the {!module-CreateAccount} API to close accounts is subject to a 30-day \
   usage quota. For information on the requirements and process for closing an account, see {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_accounts_close.html \
   }Closing a member account in your organization} in the {i Organizations User Guide}.}}\n\
  \   When you create a member account with this operation, you can choose whether to create the \
   account with the {b IAM User and Role Access to Billing Information} switch enabled. If you \
   enable it, IAM users and roles that have appropriate permissions can view billing information \
   for the account. If you disable it, only the account root user can access billing information. \
   For information about how to disable this switch for an account, see {{: \
   https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/control-access-billing.html#grantaccess \
   }Granting access to your billing information and tools}."]

module CreateGovCloudAccount : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `ConcurrentModificationException of concurrent_modification_exception
    | `ConstraintViolationException of constraint_violation_exception
    | `FinalizingOrganizationException of finalizing_organization_exception
    | `InvalidInputException of invalid_input_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_gov_cloud_account_request ->
    ( create_gov_cloud_account_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `FinalizingOrganizationException of finalizing_organization_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_gov_cloud_account_request ->
    ( create_gov_cloud_account_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `FinalizingOrganizationException of finalizing_organization_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This action is available if all of the following are true:\n\n\
  \ \n\
   {ul {- You're authorized to create accounts in the Amazon Web Services GovCloud (US) Region. \
   For more information on the Amazon Web Services GovCloud (US) Region, see the {{: \
   https://docs.aws.amazon.com/govcloud-us/latest/UserGuide/welcome.html } {i Amazon Web Services \
   GovCloud User Guide}.}} {- You already have an account in the Amazon Web Services GovCloud (US) \
   Region that is paired with a management account of an organization in the commercial Region.} \
   {- You call this action from the management account of your organization in the commercial \
   Region.} {- You have the [organizations:CreateGovCloudAccount] permission.}}\n\
  \ Organizations automatically creates the required service-linked role named \
   [AWSServiceRoleForOrganizations]. For more information, see {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html#orgs_integrate_services-using_slrs \
   }Organizations and service-linked roles} in the {i Organizations User Guide}.\n\n\
  \ Amazon Web Services automatically enables CloudTrail for Amazon Web Services GovCloud (US) \
   accounts, but you should also do the following:\n\n\
  \ \n\
   {ul {- Verify that CloudTrail is enabled to store logs.} {- Create an Amazon S3 bucket for \
   CloudTrail log storage.\n\n\
  \ For more information, see {{: \
   https://docs.aws.amazon.com/govcloud-us/latest/UserGuide/verifying-cloudtrail.html }Verifying \
   CloudTrail Is Enabled} in the {i Amazon Web Services GovCloud User Guide}.}}\n\
  \ If the request includes tags, then the requester must have the [organizations:TagResource] \
   permission. The tags are attached to the commercial account associated with the GovCloud \
   account, rather than the GovCloud account itself. To add tags to the GovCloud account, call the \
   {!module-TagResource} operation in the GovCloud Region after the new GovCloud account exists.\n\n\
  \ You call this action from the management account of your organization in the commercial Region \
   to create a standalone Amazon Web Services account in the Amazon Web Services GovCloud (US) \
   Region. After the account is created, the management account of an organization in the Amazon \
   Web Services GovCloud (US) Region can invite it to that organization. For more information on \
   inviting standalone accounts in the Amazon Web Services GovCloud (US) to join an organization, \
   see {{: https://docs.aws.amazon.com/govcloud-us/latest/UserGuide/govcloud-organizations.html \
   }Organizations} in the {i Amazon Web Services GovCloud User Guide}.\n\n\
  \ Calling {!module-CreateGovCloudAccount} is an asynchronous request that Amazon Web Services \
   performs in the background. Because {!module-CreateGovCloudAccount} operates asynchronously, it \
   can return a successful completion message even though account initialization might still be in \
   progress. You might need to wait a few minutes before you can successfully access the account. \
   To check the status of the request, do one of the following:\n\n\
  \ \n\
   {ul {- Use the [OperationId] response element from this operation to provide as a parameter to \
   the {!module-DescribeCreateAccountStatus} operation.} {- Check the CloudTrail log for the \
   [CreateAccountResult] event. For information on using CloudTrail with Organizations, see {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_security_incident-response.html \
   }Logging and monitoring in Organizations} in the {i Organizations User Guide}.}}\n\
  \ Additionally, the [AccountJoinedOrganization] event is logged in CloudTrail and is available \
   only in the management account's event history only for the linked commercial account. This \
   event includes [joinedMethod:Created] and [joinedTime] fields to provide context on how and \
   when the account joined the organization.\n\n\
  \ \n\n\
  \ When you call the {!module-CreateGovCloudAccount} action, you create two accounts: a \
   standalone account in the Amazon Web Services GovCloud (US) Region and an associated account in \
   the commercial Region for billing and support purposes. The account in the commercial Region is \
   automatically a member of the organization whose credentials made the request. Both accounts \
   are associated with the same email address.\n\n\
  \ A role is created in the new account in the commercial Region that allows the management \
   account in the organization in the commercial Region to assume it. An Amazon Web Services \
   GovCloud (US) account is then created and associated with the commercial account that you just \
   created. A role is also created in the new Amazon Web Services GovCloud (US) account that can \
   be assumed by the Amazon Web Services GovCloud (US) account that is associated with the \
   management account of the commercial organization. For more information and to view a diagram \
   that explains how account access works, see {{: \
   https://docs.aws.amazon.com/govcloud-us/latest/UserGuide/govcloud-organizations.html \
   }Organizations} in the {i Amazon Web Services GovCloud User Guide}.\n\n\
  \ For more information about creating accounts, see {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_accounts_create.html \
   }Creating a member account in your organization} in the {i Organizations User Guide}.\n\n\
  \  \n\
   {ul {- When you create an account in an organization using the Organizations console, API, or \
   CLI commands, the information required for the account to operate as a standalone account is {i \
   not} automatically collected. This includes a payment method and signing the end user license \
   agreement (EULA). If you must remove an account from your organization later, you can do so \
   only after you provide the missing information. For more information, see {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_account-before-remove.html \
   }Considerations before removing an account from an organization} in the {i Organizations User \
   Guide}.} {- If you get an exception that indicates that you exceeded your account limits for \
   the organization, contact {{: https://console.aws.amazon.com/support/home#/ }Amazon Web \
   Services Support}.} {- If you get an exception that indicates that the operation failed because \
   your organization is still initializing, wait one hour and then try again. If the error \
   persists, contact {{: https://console.aws.amazon.com/support/home#/ }Amazon Web Services \
   Support}.} {- Using {!module-CreateGovCloudAccount} to create multiple temporary accounts isn't \
   recommended. You can only close an account from the Amazon Web Services Billing and Cost \
   Management console, and you must be signed in as the root user. For information on the \
   requirements and process for closing an account, see {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_accounts_close.html \
   }Closing a member account in your organization} in the {i Organizations User Guide}.}}\n\
  \   When you create a member account with this operation, you can choose whether to create the \
   account with the {b IAM User and Role Access to Billing Information} switch enabled. If you \
   enable it, IAM users and roles that have appropriate permissions can view billing information \
   for the account. If you disable it, only the account root user can access billing information. \
   For information about how to disable this switch for an account, see {{: \
   https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/grantaccess.html }Granting access \
   to your billing information and tools}."]

module CreateOrganization : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AccessDeniedForDependencyException of access_denied_for_dependency_exception
    | `AlreadyInOrganizationException of already_in_organization_exception
    | `ConcurrentModificationException of concurrent_modification_exception
    | `ConstraintViolationException of constraint_violation_exception
    | `InvalidInputException of invalid_input_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_organization_request ->
    ( create_organization_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AccessDeniedForDependencyException of access_denied_for_dependency_exception
      | `AlreadyInOrganizationException of already_in_organization_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_organization_request ->
    ( create_organization_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AccessDeniedForDependencyException of access_denied_for_dependency_exception
      | `AlreadyInOrganizationException of already_in_organization_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates an Amazon Web Services organization. The account whose user is calling the \
   {!module-CreateOrganization} operation automatically becomes the {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account \
   }management account} of the new organization.\n\n\
  \ This operation must be called using credentials from the account that is to become the new \
   organization's management account. The principal must also have the relevant IAM permissions.\n\n\
  \ By default (or if you set the {!Types.type-create_organization_request.feature_set} parameter \
   to [ALL]), the new organization is created with all features enabled and service control \
   policies automatically enabled in the root. If you instead choose to create the organization \
   supporting only the consolidated billing features by setting the \
   {!Types.type-create_organization_request.feature_set} parameter to [CONSOLIDATED_BILLING], no \
   policy types are enabled by default and you can't use organization policies.\n\n\
  \ The [AccountJoinedOrganization] event is logged in CloudTrail and is available only in the \
   management account's event history. This event includes [joinedMethod:Invited] and [joinedTime] \
   fields to provide context on how and when the account joined the organization."]

module CreateOrganizationalUnit : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `ConcurrentModificationException of concurrent_modification_exception
    | `ConstraintViolationException of constraint_violation_exception
    | `DuplicateOrganizationalUnitException of duplicate_organizational_unit_exception
    | `InvalidInputException of invalid_input_exception
    | `ParentNotFoundException of parent_not_found_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_organizational_unit_request ->
    ( create_organizational_unit_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `DuplicateOrganizationalUnitException of duplicate_organizational_unit_exception
      | `InvalidInputException of invalid_input_exception
      | `ParentNotFoundException of parent_not_found_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_organizational_unit_request ->
    ( create_organizational_unit_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `DuplicateOrganizationalUnitException of duplicate_organizational_unit_exception
      | `InvalidInputException of invalid_input_exception
      | `ParentNotFoundException of parent_not_found_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates an organizational unit (OU) within a root or parent OU. An OU is a container for \
   accounts that enables you to organize your accounts to apply policies according to your \
   business requirements. The number of levels deep that you can nest OUs is dependent upon the \
   policy types enabled for that root. For service control policies, the limit is five.\n\n\
  \ For more information about OUs, see {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_ous.html }Managing \
   organizational units (OUs)} in the {i Organizations User Guide}.\n\n\
  \ If the request includes tags, then the requester must have the [organizations:TagResource] \
   permission.\n\n\
  \ You can only call this operation from the management account."]

module CreatePolicy : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `ConcurrentModificationException of concurrent_modification_exception
    | `ConstraintViolationException of constraint_violation_exception
    | `DuplicatePolicyException of duplicate_policy_exception
    | `InvalidInputException of invalid_input_exception
    | `MalformedPolicyDocumentException of malformed_policy_document_exception
    | `PolicyTypeNotAvailableForOrganizationException of
      policy_type_not_available_for_organization_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_policy_request ->
    ( create_policy_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `DuplicatePolicyException of duplicate_policy_exception
      | `InvalidInputException of invalid_input_exception
      | `MalformedPolicyDocumentException of malformed_policy_document_exception
      | `PolicyTypeNotAvailableForOrganizationException of
        policy_type_not_available_for_organization_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_policy_request ->
    ( create_policy_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `DuplicatePolicyException of duplicate_policy_exception
      | `InvalidInputException of invalid_input_exception
      | `MalformedPolicyDocumentException of malformed_policy_document_exception
      | `PolicyTypeNotAvailableForOrganizationException of
        policy_type_not_available_for_organization_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates a policy of a specified type that you can attach to a root, an organizational unit \
   (OU), or an individual Amazon Web Services account.\n\n\
  \ For more information about policies and their use, see {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies.html }Managing \
   Organizations policies}.\n\n\
  \ If the request includes tags, then the requester must have the [organizations:TagResource] \
   permission.\n\n\
  \ You can only call this operation from the management account or a member account that is a \
   delegated administrator."]

module DeclineHandshake : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConcurrentModificationException of concurrent_modification_exception
    | `HandshakeAlreadyInStateException of handshake_already_in_state_exception
    | `HandshakeNotFoundException of handshake_not_found_exception
    | `InvalidHandshakeTransitionException of invalid_handshake_transition_exception
    | `InvalidInputException of invalid_input_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    decline_handshake_request ->
    ( decline_handshake_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `HandshakeAlreadyInStateException of handshake_already_in_state_exception
      | `HandshakeNotFoundException of handshake_not_found_exception
      | `InvalidHandshakeTransitionException of invalid_handshake_transition_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    decline_handshake_request ->
    ( decline_handshake_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `HandshakeAlreadyInStateException of handshake_already_in_state_exception
      | `HandshakeNotFoundException of handshake_not_found_exception
      | `InvalidHandshakeTransitionException of invalid_handshake_transition_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Declines a {!Types.type-decline_handshake_response.handshake}.\n\n\
  \ Only the account that receives a handshake can call this operation. The sender of the \
   handshake can use {!module-CancelHandshake} to cancel if the handshake hasn't yet been \
   responded to.\n\n\
  \ You can view canceled handshakes in API responses for 30 days before they are deleted."]

module DeleteOrganization : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `ConcurrentModificationException of concurrent_modification_exception
    | `ConstraintViolationException of constraint_violation_exception
    | `InvalidInputException of invalid_input_exception
    | `OrganizationNotEmptyException of organization_not_empty_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `OrganizationNotEmptyException of organization_not_empty_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `OrganizationNotEmptyException of organization_not_empty_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes the organization. You can delete an organization only by using credentials from the \
   management account. The organization must be empty of member accounts.\n\n\
  \ When an organization is deleted, Organizations logs a membership event in CloudTrail. The \
   event is an [AccountDepartedOrganization] event with [departedMethod:Left] and [departedTime]. \
   This event is available only in the management account's event history."]

module DeleteOrganizationalUnit : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `ConcurrentModificationException of concurrent_modification_exception
    | `InvalidInputException of invalid_input_exception
    | `OrganizationalUnitNotEmptyException of organizational_unit_not_empty_exception
    | `OrganizationalUnitNotFoundException of organizational_unit_not_found_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_organizational_unit_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `InvalidInputException of invalid_input_exception
      | `OrganizationalUnitNotEmptyException of organizational_unit_not_empty_exception
      | `OrganizationalUnitNotFoundException of organizational_unit_not_found_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_organizational_unit_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `InvalidInputException of invalid_input_exception
      | `OrganizationalUnitNotEmptyException of organizational_unit_not_empty_exception
      | `OrganizationalUnitNotFoundException of organizational_unit_not_found_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes an organizational unit (OU) from a root or another OU. You must first remove all \
   accounts and child OUs from the OU that you want to delete.\n\n\
  \ You can only call this operation from the management account."]

module DeletePolicy : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `ConcurrentModificationException of concurrent_modification_exception
    | `InvalidInputException of invalid_input_exception
    | `PolicyInUseException of policy_in_use_exception
    | `PolicyNotFoundException of policy_not_found_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_policy_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `InvalidInputException of invalid_input_exception
      | `PolicyInUseException of policy_in_use_exception
      | `PolicyNotFoundException of policy_not_found_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_policy_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `InvalidInputException of invalid_input_exception
      | `PolicyInUseException of policy_in_use_exception
      | `PolicyNotFoundException of policy_not_found_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes the specified policy from your organization. Before you perform this operation, you \
   must first detach the policy from all organizational units (OUs), roots, and accounts.\n\n\
  \ You can only call this operation from the management account or a member account that is a \
   delegated administrator."]

module DeleteResourcePolicy : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `ConcurrentModificationException of concurrent_modification_exception
    | `ConstraintViolationException of constraint_violation_exception
    | `ResourcePolicyNotFoundException of resource_policy_not_found_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `ResourcePolicyNotFoundException of resource_policy_not_found_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `ResourcePolicyNotFoundException of resource_policy_not_found_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes the resource policy from your organization.\n\n\
  \ You can only call this operation from the management account."]

module DeregisterDelegatedAdministrator : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AccountNotFoundException of account_not_found_exception
    | `AccountNotRegisteredException of account_not_registered_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `ConcurrentModificationException of concurrent_modification_exception
    | `ConstraintViolationException of constraint_violation_exception
    | `InvalidInputException of invalid_input_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    deregister_delegated_administrator_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AccountNotFoundException of account_not_found_exception
      | `AccountNotRegisteredException of account_not_registered_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    deregister_delegated_administrator_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AccountNotFoundException of account_not_found_exception
      | `AccountNotRegisteredException of account_not_registered_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Removes the specified member Amazon Web Services account as a delegated administrator for the \
   specified Amazon Web Services service.\n\n\
  \  Deregistering a delegated administrator can have unintended impacts on the functionality of \
   the enabled Amazon Web Services service. See the documentation for the enabled service before \
   you deregister a delegated administrator so that you understand any potential impacts.\n\n\
  \  You can run this action only for Amazon Web Services services that support this feature. For \
   a current list of services that support it, see the column {i Supports Delegated Administrator} \
   in the table at {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services_list.html \
   }Amazon Web Services Services that you can use with Organizations} in the {i Organizations User \
   Guide.} \n\n\
  \ You can only call this operation from the management account."]

module DescribeAccount : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AccountNotFoundException of account_not_found_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `InvalidInputException of invalid_input_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_account_request ->
    ( describe_account_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AccountNotFoundException of account_not_found_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_account_request ->
    ( describe_account_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AccountNotFoundException of account_not_found_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Retrieves Organizations-related information about the specified account.\n\n\
  \ You can only call this operation from the management account or a member account that is a \
   delegated administrator."]

module DescribeCreateAccountStatus : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `CreateAccountStatusNotFoundException of create_account_status_not_found_exception
    | `InvalidInputException of invalid_input_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_create_account_status_request ->
    ( describe_create_account_status_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `CreateAccountStatusNotFoundException of create_account_status_not_found_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_create_account_status_request ->
    ( describe_create_account_status_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `CreateAccountStatusNotFoundException of create_account_status_not_found_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Retrieves the current status of an asynchronous request to create an account.\n\n\
  \ You can only call this operation from the management account or a member account that is a \
   delegated administrator."]

module DescribeEffectivePolicy : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `ConstraintViolationException of constraint_violation_exception
    | `EffectivePolicyNotFoundException of effective_policy_not_found_exception
    | `InvalidInputException of invalid_input_exception
    | `ServiceException of service_exception
    | `TargetNotFoundException of target_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_effective_policy_request ->
    ( describe_effective_policy_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `EffectivePolicyNotFoundException of effective_policy_not_found_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TargetNotFoundException of target_not_found_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_effective_policy_request ->
    ( describe_effective_policy_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `EffectivePolicyNotFoundException of effective_policy_not_found_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TargetNotFoundException of target_not_found_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns the contents of the effective policy for specified policy type and account. The \
   effective policy is the aggregation of any policies of the specified type that the account \
   inherits, plus any policy of that type that is directly attached to the account.\n\n\
  \ This operation applies only to management policies. It does not apply to authorization \
   policies: service control policies (SCPs) and resource control policies (RCPs).\n\n\
  \ For more information about policy inheritance, see {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_inheritance_mgmt.html \
   }Understanding management policy inheritance} in the {i Organizations User Guide}.\n\n\
  \ You can call this operation from any account in a organization."]

module DescribeHandshake : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConcurrentModificationException of concurrent_modification_exception
    | `HandshakeNotFoundException of handshake_not_found_exception
    | `InvalidInputException of invalid_input_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_handshake_request ->
    ( describe_handshake_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `HandshakeNotFoundException of handshake_not_found_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_handshake_request ->
    ( describe_handshake_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `HandshakeNotFoundException of handshake_not_found_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns details for a handshake. A handshake is the secure exchange of information between two \
   Amazon Web Services accounts: a sender and a recipient.\n\n\
  \ You can view [ACCEPTED], [DECLINED], or [CANCELED] handshakes in API Responses for 30 days \
   before they are deleted.\n\n\
  \ You can call this operation from any account in a organization."]

module DescribeOrganization : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `ConcurrentModificationException of concurrent_modification_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    ( describe_organization_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    ( describe_organization_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Retrieves information about the organization that the user's account belongs to.\n\n\
  \ You can call this operation from any account in a organization.\n\n\
  \  Even if a policy type is shown as available in the organization, you can disable it \
   separately at the root level with {!module-DisablePolicyType}. Use {!module-ListRoots} to see \
   the status of policy types for a specified root."]

module DescribeOrganizationalUnit : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `InvalidInputException of invalid_input_exception
    | `OrganizationalUnitNotFoundException of organizational_unit_not_found_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_organizational_unit_request ->
    ( describe_organizational_unit_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `InvalidInputException of invalid_input_exception
      | `OrganizationalUnitNotFoundException of organizational_unit_not_found_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_organizational_unit_request ->
    ( describe_organizational_unit_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `InvalidInputException of invalid_input_exception
      | `OrganizationalUnitNotFoundException of organizational_unit_not_found_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Retrieves information about an organizational unit (OU).\n\n\
  \ You can only call this operation from the management account or a member account that is a \
   delegated administrator."]

module DescribePolicy : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `InvalidInputException of invalid_input_exception
    | `PolicyNotFoundException of policy_not_found_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_policy_request ->
    ( describe_policy_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `InvalidInputException of invalid_input_exception
      | `PolicyNotFoundException of policy_not_found_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_policy_request ->
    ( describe_policy_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `InvalidInputException of invalid_input_exception
      | `PolicyNotFoundException of policy_not_found_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Retrieves information about a policy.\n\n\
  \ You can only call this operation from the management account or a member account that is a \
   delegated administrator."]

module DescribeResourcePolicy : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `ConstraintViolationException of constraint_violation_exception
    | `ResourcePolicyNotFoundException of resource_policy_not_found_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    ( describe_resource_policy_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `ResourcePolicyNotFoundException of resource_policy_not_found_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    ( describe_resource_policy_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `ResourcePolicyNotFoundException of resource_policy_not_found_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Retrieves information about a resource policy.\n\n\
  \ You can only call this operation from the management account or a member account that is a \
   delegated administrator."]

module DescribeResponsibilityTransfer : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `InvalidInputException of invalid_input_exception
    | `ResponsibilityTransferNotFoundException of responsibility_transfer_not_found_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_responsibility_transfer_request ->
    ( describe_responsibility_transfer_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `InvalidInputException of invalid_input_exception
      | `ResponsibilityTransferNotFoundException of responsibility_transfer_not_found_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_responsibility_transfer_request ->
    ( describe_responsibility_transfer_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `InvalidInputException of invalid_input_exception
      | `ResponsibilityTransferNotFoundException of responsibility_transfer_not_found_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns details for a transfer. A {i transfer} is an arrangement between two management \
   accounts where one account designates the other with specified responsibilities for their \
   organization."]

module DetachPolicy : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `ConcurrentModificationException of concurrent_modification_exception
    | `ConstraintViolationException of constraint_violation_exception
    | `InvalidInputException of invalid_input_exception
    | `PolicyChangesInProgressException of policy_changes_in_progress_exception
    | `PolicyNotAttachedException of policy_not_attached_exception
    | `PolicyNotFoundException of policy_not_found_exception
    | `ServiceException of service_exception
    | `TargetNotFoundException of target_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    detach_policy_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `PolicyChangesInProgressException of policy_changes_in_progress_exception
      | `PolicyNotAttachedException of policy_not_attached_exception
      | `PolicyNotFoundException of policy_not_found_exception
      | `ServiceException of service_exception
      | `TargetNotFoundException of target_not_found_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    detach_policy_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `PolicyChangesInProgressException of policy_changes_in_progress_exception
      | `PolicyNotAttachedException of policy_not_attached_exception
      | `PolicyNotFoundException of policy_not_found_exception
      | `ServiceException of service_exception
      | `TargetNotFoundException of target_not_found_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Detaches a policy from a target root, organizational unit (OU), or account.\n\n\
  \  If the policy being detached is a service control policy (SCP), the changes to permissions \
   for Identity and Access Management (IAM) users and roles in affected accounts are immediate.\n\n\
  \  Every root, OU, and account must have at least one SCP attached. If you want to replace the \
   default [FullAWSAccess] policy with an SCP that limits the permissions that can be delegated, \
   you must attach the replacement SCP before you can remove the default SCP. This is the \
   authorization strategy of an \"{{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/SCP_strategies.html#orgs_policies_allowlist \
   }allow list}\". If you instead attach a second SCP and leave the [FullAWSAccess] SCP still \
   attached, and specify [\"Effect\": \"Deny\"] in the second SCP to override the [\"Effect\": \
   \"Allow\"] in the [FullAWSAccess] policy (or any other attached SCP), you're using the \
   authorization strategy of a \"{{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/SCP_strategies.html#orgs_policies_denylist \
   }deny list}\".\n\n\
  \ You can only call this operation from the management account or a member account that is a \
   delegated administrator."]

module DisableAWSServiceAccess : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `ConcurrentModificationException of concurrent_modification_exception
    | `ConstraintViolationException of constraint_violation_exception
    | `InvalidInputException of invalid_input_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    disable_aws_service_access_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    disable_aws_service_access_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Disables the integration of an Amazon Web Services service (the service that is specified by \
   {!Types.type-disable_aws_service_access_request.service_principal}) with Organizations. When \
   you disable integration, the specified service no longer can create a {{: \
   https://docs.aws.amazon.com/IAM/latest/UserGuide/using-service-linked-roles.html \
   }service-linked role} in {i new} accounts in your organization. This means the service can't \
   perform operations on your behalf on any new accounts in your organization. The service can \
   still perform operations in older accounts until the service completes its clean-up from \
   Organizations.\n\n\
  \  We {b  {i strongly recommend} } that you don't use this command to disable integration \
   between Organizations and the specified Amazon Web Services service. Instead, use the console \
   or commands that are provided by the specified service. This lets the trusted service perform \
   any required initialization when enabling trusted access, such as creating any required \
   resources and any required clean up of resources when disabling trusted access. \n\n\
  \ For information about how to disable trusted service access to your organization using the \
   trusted service, see the {b Learn more} link under the {b Supports Trusted Access} column at \
   {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services_list.html \
   }Amazon Web Services services that you can use with Organizations}. on this page.\n\n\
  \ If you disable access by using this command, it causes the following actions to occur:\n\n\
  \ \n\
   {ul {- The service can no longer create a service-linked role in the accounts in your \
   organization. This means that the service can't perform operations on your behalf on any new \
   accounts in your organization. The service can still perform operations in older accounts until \
   the service completes its clean-up from Organizations.} {- The service can no longer perform \
   tasks in the member accounts in the organization, unless those operations are explicitly \
   permitted by the IAM policies that are attached to your roles. This includes any data \
   aggregation from the member accounts to the management account, or to a delegated administrator \
   account, where relevant.} {- Some services detect this and clean up any remaining data or \
   resources related to the integration, while other services stop accessing the organization but \
   leave any historical data and configuration in place to support a possible re-enabling of the \
   integration.}}\n\
  \ Using the other service's console or commands to disable the integration ensures that the \
   other service is aware that it can clean up any resources that are required only for the \
   integration. How the service cleans up its resources in the organization's accounts depends on \
   that service. For more information, see the documentation for the other Amazon Web Services \
   service. \n\n\
  \  After you perform the {!module-DisableAWSServiceAccess} operation, the specified service can \
   no longer perform operations in your organization's accounts \n\n\
  \ For more information about integrating other services with Organizations, including the list \
   of services that work with Organizations, see {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html }Using \
   Organizations with other Amazon Web Services services} in the {i Organizations User Guide}.\n\n\
  \ You can only call this operation from the management account."]

module DisablePolicyType : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `ConcurrentModificationException of concurrent_modification_exception
    | `ConstraintViolationException of constraint_violation_exception
    | `InvalidInputException of invalid_input_exception
    | `PolicyChangesInProgressException of policy_changes_in_progress_exception
    | `PolicyTypeNotEnabledException of policy_type_not_enabled_exception
    | `RootNotFoundException of root_not_found_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    disable_policy_type_request ->
    ( disable_policy_type_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `PolicyChangesInProgressException of policy_changes_in_progress_exception
      | `PolicyTypeNotEnabledException of policy_type_not_enabled_exception
      | `RootNotFoundException of root_not_found_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    disable_policy_type_request ->
    ( disable_policy_type_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `PolicyChangesInProgressException of policy_changes_in_progress_exception
      | `PolicyTypeNotEnabledException of policy_type_not_enabled_exception
      | `RootNotFoundException of root_not_found_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Disables an organizational policy type in a root. A policy of a certain type can be attached to \
   entities in a root only if that type is enabled in the root. After you perform this operation, \
   you no longer can attach policies of the specified type to that root or to any organizational \
   unit (OU) or account in that root. You can undo this by using the {!module-EnablePolicyType} \
   operation.\n\n\
  \ This is an asynchronous request that Amazon Web Services performs in the background. If you \
   disable a policy type for a root, it still appears enabled for the organization if {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html \
   }all features} are enabled for the organization. Amazon Web Services recommends that you first \
   use {!module-ListRoots} to see the status of policy types for a specified root, and then use \
   this operation.\n\n\
  \ You can only call this operation from the management account or a member account that is a \
   delegated administrator.\n\n\
  \  To view the status of available policy types in the organization, use {!module-ListRoots}."]

module EnableAWSServiceAccess : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `ConcurrentModificationException of concurrent_modification_exception
    | `ConstraintViolationException of constraint_violation_exception
    | `InvalidInputException of invalid_input_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    enable_aws_service_access_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    enable_aws_service_access_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Provides an Amazon Web Services service (the service that is specified by \
   {!Types.type-enable_aws_service_access_request.service_principal}) with permissions to view the \
   structure of an organization, create a {{: \
   https://docs.aws.amazon.com/IAM/latest/UserGuide/using-service-linked-roles.html \
   }service-linked role} in all the accounts in the organization, and allow the service to perform \
   operations on behalf of the organization and its accounts. Establishing these permissions can \
   be a first step in enabling the integration of an Amazon Web Services service with \
   Organizations.\n\n\
  \  We recommend that you enable integration between Organizations and the specified Amazon Web \
   Services service by using the console or commands that are provided by the specified service. \
   Doing so ensures that the service is aware that it can create the resources that are required \
   for the integration. How the service creates those resources in the organization's accounts \
   depends on that service. For more information, see the documentation for the other Amazon Web \
   Services service.\n\n\
  \  For more information about enabling services to integrate with Organizations, see {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html }Using \
   Organizations with other Amazon Web Services services} in the {i Organizations User Guide}.\n\n\
  \ You can only call this operation from the management account."]

module EnableAllFeatures : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `ConcurrentModificationException of concurrent_modification_exception
    | `ConstraintViolationException of constraint_violation_exception
    | `HandshakeConstraintViolationException of handshake_constraint_violation_exception
    | `InvalidInputException of invalid_input_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    enable_all_features_request ->
    ( enable_all_features_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `HandshakeConstraintViolationException of handshake_constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    enable_all_features_request ->
    ( enable_all_features_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `HandshakeConstraintViolationException of handshake_constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Enables all features in an organization. This enables the use of organization policies that can \
   restrict the services and actions that can be called in each account. Until you enable all \
   features, you have access only to consolidated billing, and you can't use any of the advanced \
   account administration features that Organizations supports. For more information, see {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html \
   }Enabling all features in your organization} in the {i Organizations User Guide}.\n\n\
  \  This operation is required only for organizations that were created explicitly with only the \
   consolidated billing features enabled. Calling this operation sends a handshake to every \
   invited account in the organization. The feature set change can be finalized and the additional \
   features enabled only after all administrators in the invited accounts approve the change by \
   accepting the handshake.\n\n\
  \  After you enable all features, you can separately enable or disable individual policy types \
   in a root using {!module-EnablePolicyType} and {!module-DisablePolicyType}. To see the status \
   of policy types in a root, use {!module-ListRoots}.\n\n\
  \ After all invited member accounts accept the handshake, you finalize the feature set change by \
   accepting the handshake that contains [\"Action\": \"ENABLE_ALL_FEATURES\"]. This completes the \
   change.\n\n\
  \ After you enable all features in your organization, the management account in the organization \
   can apply policies on all member accounts. These policies can restrict what users and even \
   administrators in those accounts can do. The management account can apply policies that prevent \
   accounts from leaving the organization. Ensure that your account administrators are aware of \
   this.\n\n\
  \ You can only call this operation from the management account."]

module EnablePolicyType : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `ConcurrentModificationException of concurrent_modification_exception
    | `ConstraintViolationException of constraint_violation_exception
    | `InvalidInputException of invalid_input_exception
    | `PolicyChangesInProgressException of policy_changes_in_progress_exception
    | `PolicyTypeAlreadyEnabledException of policy_type_already_enabled_exception
    | `PolicyTypeNotAvailableForOrganizationException of
      policy_type_not_available_for_organization_exception
    | `RootNotFoundException of root_not_found_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    enable_policy_type_request ->
    ( enable_policy_type_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `PolicyChangesInProgressException of policy_changes_in_progress_exception
      | `PolicyTypeAlreadyEnabledException of policy_type_already_enabled_exception
      | `PolicyTypeNotAvailableForOrganizationException of
        policy_type_not_available_for_organization_exception
      | `RootNotFoundException of root_not_found_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    enable_policy_type_request ->
    ( enable_policy_type_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `PolicyChangesInProgressException of policy_changes_in_progress_exception
      | `PolicyTypeAlreadyEnabledException of policy_type_already_enabled_exception
      | `PolicyTypeNotAvailableForOrganizationException of
        policy_type_not_available_for_organization_exception
      | `RootNotFoundException of root_not_found_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Enables a policy type in a root. After you enable a policy type in a root, you can attach \
   policies of that type to the root, any organizational unit (OU), or account in that root. You \
   can undo this by using the {!module-DisablePolicyType} operation.\n\n\
  \ This is an asynchronous request that Amazon Web Services performs in the background. Amazon \
   Web Services recommends that you first use {!module-ListRoots} to see the status of policy \
   types for a specified root, and then use this operation.\n\n\
  \ You can only call this operation from the management account or a member account that is a \
   delegated administrator.\n\n\
  \ You can enable a policy type in a root only if that policy type is available in the \
   organization. To view the status of available policy types in the organization, use \
   {!module-ListRoots}."]

module InviteAccountToOrganization : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AccountOwnerNotVerifiedException of account_owner_not_verified_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `ConcurrentModificationException of concurrent_modification_exception
    | `ConstraintViolationException of constraint_violation_exception
    | `DuplicateHandshakeException of duplicate_handshake_exception
    | `FinalizingOrganizationException of finalizing_organization_exception
    | `HandshakeConstraintViolationException of handshake_constraint_violation_exception
    | `InvalidInputException of invalid_input_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    invite_account_to_organization_request ->
    ( invite_account_to_organization_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AccountOwnerNotVerifiedException of account_owner_not_verified_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `DuplicateHandshakeException of duplicate_handshake_exception
      | `FinalizingOrganizationException of finalizing_organization_exception
      | `HandshakeConstraintViolationException of handshake_constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    invite_account_to_organization_request ->
    ( invite_account_to_organization_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AccountOwnerNotVerifiedException of account_owner_not_verified_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `DuplicateHandshakeException of duplicate_handshake_exception
      | `FinalizingOrganizationException of finalizing_organization_exception
      | `HandshakeConstraintViolationException of handshake_constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Sends an invitation to another account to join your organization as a member account. \
   Organizations sends email on your behalf to the email address that is associated with the other \
   account's owner. The invitation is implemented as a \
   {!Types.type-invite_account_to_organization_response.handshake} whose details are in the \
   response.\n\n\
  \  If you receive an exception that indicates that you exceeded your account limits for the \
   organization or that the operation failed because your organization is still initializing, wait \
   one hour and then try again. If the error persists after an hour, contact {{: \
   https://console.aws.amazon.com/support/home#/ }Amazon Web Services Support}.\n\n\
  \  If the request includes tags, then the requester must have the [organizations:TagResource] \
   permission.\n\n\
  \ You can only call this operation from the management account."]

module InviteOrganizationToTransferResponsibility : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `ConcurrentModificationException of concurrent_modification_exception
    | `ConstraintViolationException of constraint_violation_exception
    | `DuplicateHandshakeException of duplicate_handshake_exception
    | `HandshakeConstraintViolationException of handshake_constraint_violation_exception
    | `InvalidInputException of invalid_input_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    invite_organization_to_transfer_responsibility_request ->
    ( invite_organization_to_transfer_responsibility_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `DuplicateHandshakeException of duplicate_handshake_exception
      | `HandshakeConstraintViolationException of handshake_constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    invite_organization_to_transfer_responsibility_request ->
    ( invite_organization_to_transfer_responsibility_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `DuplicateHandshakeException of duplicate_handshake_exception
      | `HandshakeConstraintViolationException of handshake_constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Sends an invitation to another organization's management account to designate your account with \
   the specified responsibilities for their organization. The invitation is implemented as a \
   {!Types.type-invite_organization_to_transfer_responsibility_response.handshake} whose details \
   are in the response.\n\n\
  \ You can only call this operation from the management account."]

module LeaveOrganization : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AccountNotFoundException of account_not_found_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `ConcurrentModificationException of concurrent_modification_exception
    | `ConstraintViolationException of constraint_violation_exception
    | `InvalidInputException of invalid_input_exception
    | `MasterCannotLeaveOrganizationException of master_cannot_leave_organization_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AccountNotFoundException of account_not_found_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `MasterCannotLeaveOrganizationException of master_cannot_leave_organization_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AccountNotFoundException of account_not_found_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `MasterCannotLeaveOrganizationException of master_cannot_leave_organization_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Removes a member account from its parent organization. This version of the operation is \
   performed by the account that wants to leave. To remove a member account as a user in the \
   management account, use {!module-RemoveAccountFromOrganization} instead.\n\n\
  \ You can only call from operation from a member account.\n\n\
  \ When an account leaves an organization, Organizations logs a membership event in CloudTrail. \
   The event is an [AccountDepartedOrganization] event with [departedMethod:Left] and \
   [departedTime]. This event is available only in the management account's event history.\n\n\
  \  \n\
   {ul {- The management account in an organization with all features enabled can set service \
   control policies (SCPs) that can restrict what administrators of member accounts can do. This \
   includes preventing them from successfully calling {!module-LeaveOrganization} and leaving the \
   organization.} {- You can leave an organization as a member account only if the account is \
   configured with the information required to operate as a standalone account. When you create an \
   account in an organization using the Organizations console, API, or CLI commands, the \
   information required of standalone accounts is {i not} automatically collected. For each \
   account that you want to make standalone, you must perform the following steps. If any of the \
   steps are already completed for this account, that step doesn't appear.\n\n\
  \ \n\
   {ul {- Choose a support plan} {- Provide and verify the required contact information} {- \
   Provide a current payment method}}\n\
  \ Amazon Web Services uses the payment method to charge for any billable (not free tier) Amazon \
   Web Services activity that occurs while the account isn't attached to an organization. For more \
   information, see {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_account-before-remove.html \
   }Considerations before removing an account from an organization} in the {i Organizations User \
   Guide}.} {- The account that you want to leave must not be a delegated administrator account \
   for any Amazon Web Services service enabled for your organization. If the account is a \
   delegated administrator, you must first change the delegated administrator account to another \
   account that is remaining in the organization.} {- After the account leaves the organization, \
   all tags that were attached to the account object in the organization are deleted. Amazon Web \
   Services accounts outside of an organization do not support tags.} {- A newly created account \
   has a waiting period before it can be removed from its organization. You must wait until at \
   least four days after the account was created. Invited accounts aren't subject to this waiting \
   period.} {- If you are using an organization principal to call {!module-LeaveOrganization} \
   across multiple accounts, you can only do this up to 5 accounts per second in a single \
   organization.}}"]

module ListAWSServiceAccessForOrganization : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `ConstraintViolationException of constraint_violation_exception
    | `InvalidInputException of invalid_input_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_aws_service_access_for_organization_request ->
    ( list_aws_service_access_for_organization_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_aws_service_access_for_organization_request ->
    ( list_aws_service_access_for_organization_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a list of the Amazon Web Services services that you enabled to integrate with your \
   organization. After a service on this list creates the resources that it requires for the \
   integration, it can perform operations on your organization and its accounts.\n\n\
  \ For more information about integrating other services with Organizations, including the list \
   of services that currently work with Organizations, see {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html }Using \
   Organizations with other Amazon Web Services services} in the {i Organizations User Guide}.\n\n\
  \ You can only call this operation from the management account or a member account that is a \
   delegated administrator."]

module ListAccounts : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `InvalidInputException of invalid_input_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_accounts_request ->
    ( list_accounts_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_accounts_request ->
    ( list_accounts_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Lists all the accounts in the organization. To request only the accounts in a specified root or \
   organizational unit (OU), use the {!module-ListAccountsForParent} operation instead.\n\n\
  \  When calling List* operations, always check the \
   {!Types.type-list_accounts_request.next_token} response parameter value, even if you receive an \
   empty result set. These operations can occasionally return an empty set of results even when \
   more results are available. Continue making requests until \
   {!Types.type-list_accounts_request.next_token} returns null. A null \
   {!Types.type-list_accounts_request.next_token} value indicates that you have retrieved all \
   available results.\n\n\
  \  You can only call this operation from the management account or a member account that is a \
   delegated administrator."]

module ListAccountsForParent : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `InvalidInputException of invalid_input_exception
    | `ParentNotFoundException of parent_not_found_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_accounts_for_parent_request ->
    ( list_accounts_for_parent_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `InvalidInputException of invalid_input_exception
      | `ParentNotFoundException of parent_not_found_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_accounts_for_parent_request ->
    ( list_accounts_for_parent_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `InvalidInputException of invalid_input_exception
      | `ParentNotFoundException of parent_not_found_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Lists the accounts in an organization that are contained by the specified target root or \
   organizational unit (OU). If you specify the root, you get a list of all the accounts that \
   aren't in any OU. If you specify an OU, you get a list of all the accounts in only that OU and \
   not in any child OUs. To get a list of all accounts in the organization, use the \
   {!module-ListAccounts} operation.\n\n\
  \  When calling List* operations, always check the \
   {!Types.type-list_accounts_for_parent_request.next_token} response parameter value, even if you \
   receive an empty result set. These operations can occasionally return an empty set of results \
   even when more results are available. Continue making requests until \
   {!Types.type-list_accounts_for_parent_request.next_token} returns null. A null \
   {!Types.type-list_accounts_for_parent_request.next_token} value indicates that you have \
   retrieved all available results.\n\n\
  \  You can only call this operation from the management account or a member account that is a \
   delegated administrator."]

module ListAccountsWithInvalidEffectivePolicy : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `ConstraintViolationException of constraint_violation_exception
    | `EffectivePolicyNotFoundException of effective_policy_not_found_exception
    | `InvalidInputException of invalid_input_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_accounts_with_invalid_effective_policy_request ->
    ( list_accounts_with_invalid_effective_policy_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `EffectivePolicyNotFoundException of effective_policy_not_found_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_accounts_with_invalid_effective_policy_request ->
    ( list_accounts_with_invalid_effective_policy_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `EffectivePolicyNotFoundException of effective_policy_not_found_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Lists all the accounts in an organization that have invalid effective policies. An {i invalid \
   effective policy} is an {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_effective.html \
   }effective policy} that fails validation checks, resulting in the effective policy not being \
   fully enforced on all the intended accounts within an organization.\n\n\
  \ You can only call this operation from the management account or a member account that is a \
   delegated administrator."]

module ListChildren : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `InvalidInputException of invalid_input_exception
    | `ParentNotFoundException of parent_not_found_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_children_request ->
    ( list_children_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `InvalidInputException of invalid_input_exception
      | `ParentNotFoundException of parent_not_found_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_children_request ->
    ( list_children_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `InvalidInputException of invalid_input_exception
      | `ParentNotFoundException of parent_not_found_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Lists all of the organizational units (OUs) or accounts that are contained in the specified \
   parent OU or root. This operation, along with {!module-ListParents} enables you to traverse the \
   tree structure that makes up this root.\n\n\
  \  When calling List* operations, always check the \
   {!Types.type-list_children_request.next_token} response parameter value, even if you receive an \
   empty result set. These operations can occasionally return an empty set of results even when \
   more results are available. Continue making requests until \
   {!Types.type-list_children_request.next_token} returns null. A null \
   {!Types.type-list_children_request.next_token} value indicates that you have retrieved all \
   available results.\n\n\
  \  You can only call this operation from the management account or a member account that is a \
   delegated administrator."]

module ListCreateAccountStatus : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `InvalidInputException of invalid_input_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_create_account_status_request ->
    ( list_create_account_status_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_create_account_status_request ->
    ( list_create_account_status_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Lists the account creation requests that match the specified status that is currently being \
   tracked for the organization.\n\n\
  \  When calling List* operations, always check the \
   {!Types.type-list_create_account_status_request.next_token} response parameter value, even if \
   you receive an empty result set. These operations can occasionally return an empty set of \
   results even when more results are available. Continue making requests until \
   {!Types.type-list_create_account_status_request.next_token} returns null. A null \
   {!Types.type-list_create_account_status_request.next_token} value indicates that you have \
   retrieved all available results.\n\n\
  \  You can only call this operation from the management account or a member account that is a \
   delegated administrator."]

module ListDelegatedAdministrators : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `ConstraintViolationException of constraint_violation_exception
    | `InvalidInputException of invalid_input_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_delegated_administrators_request ->
    ( list_delegated_administrators_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_delegated_administrators_request ->
    ( list_delegated_administrators_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Lists the Amazon Web Services accounts that are designated as delegated administrators in this \
   organization.\n\n\
  \ You can only call this operation from the management account or a member account that is a \
   delegated administrator."]

module ListDelegatedServicesForAccount : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AccountNotFoundException of account_not_found_exception
    | `AccountNotRegisteredException of account_not_registered_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `ConstraintViolationException of constraint_violation_exception
    | `InvalidInputException of invalid_input_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_delegated_services_for_account_request ->
    ( list_delegated_services_for_account_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AccountNotFoundException of account_not_found_exception
      | `AccountNotRegisteredException of account_not_registered_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_delegated_services_for_account_request ->
    ( list_delegated_services_for_account_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AccountNotFoundException of account_not_found_exception
      | `AccountNotRegisteredException of account_not_registered_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "List the Amazon Web Services services for which the specified account is a delegated \
   administrator.\n\n\
  \ You can only call this operation from the management account or a member account that is a \
   delegated administrator."]

module ListEffectivePolicyValidationErrors : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AccountNotFoundException of account_not_found_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `ConstraintViolationException of constraint_violation_exception
    | `EffectivePolicyNotFoundException of effective_policy_not_found_exception
    | `InvalidInputException of invalid_input_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_effective_policy_validation_errors_request ->
    ( list_effective_policy_validation_errors_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AccountNotFoundException of account_not_found_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `EffectivePolicyNotFoundException of effective_policy_not_found_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_effective_policy_validation_errors_request ->
    ( list_effective_policy_validation_errors_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AccountNotFoundException of account_not_found_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `EffectivePolicyNotFoundException of effective_policy_not_found_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Lists all the validation errors on an {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_effective.html \
   }effective policy} for a specified account and policy type.\n\n\
  \ You can only call this operation from the management account or a member account that is a \
   delegated administrator."]

module ListHandshakesForAccount : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConcurrentModificationException of concurrent_modification_exception
    | `InvalidInputException of invalid_input_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_handshakes_for_account_request ->
    ( list_handshakes_for_account_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_handshakes_for_account_request ->
    ( list_handshakes_for_account_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Lists the recent handshakes that you have received.\n\n\
  \ You can view [CANCELED], [ACCEPTED], [DECLINED], or [EXPIRED] handshakes in API responses for \
   30 days before they are deleted.\n\n\
  \ You can call this operation from any account in a organization.\n\n\
  \  When calling List* operations, always check the \
   {!Types.type-list_handshakes_for_account_request.next_token} response parameter value, even if \
   you receive an empty result set. These operations can occasionally return an empty set of \
   results even when more results are available. Continue making requests until \
   {!Types.type-list_handshakes_for_account_request.next_token} returns null. A null \
   {!Types.type-list_handshakes_for_account_request.next_token} value indicates that you have \
   retrieved all available results."]

module ListHandshakesForOrganization : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `ConcurrentModificationException of concurrent_modification_exception
    | `InvalidInputException of invalid_input_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_handshakes_for_organization_request ->
    ( list_handshakes_for_organization_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_handshakes_for_organization_request ->
    ( list_handshakes_for_organization_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Lists the recent handshakes that you have sent.\n\n\
  \ You can view [CANCELED], [ACCEPTED], [DECLINED], or [EXPIRED] handshakes in API responses for \
   30 days before they are deleted.\n\n\
  \ You can only call this operation from the management account or a member account that is a \
   delegated administrator.\n\n\
  \  When calling List* operations, always check the \
   {!Types.type-list_handshakes_for_organization_request.next_token} response parameter value, \
   even if you receive an empty result set. These operations can occasionally return an empty set \
   of results even when more results are available. Continue making requests until \
   {!Types.type-list_handshakes_for_organization_request.next_token} returns null. A null \
   {!Types.type-list_handshakes_for_organization_request.next_token} value indicates that you have \
   retrieved all available results."]

module ListInboundResponsibilityTransfers : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `ConstraintViolationException of constraint_violation_exception
    | `InvalidInputException of invalid_input_exception
    | `ResponsibilityTransferNotFoundException of responsibility_transfer_not_found_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_inbound_responsibility_transfers_request ->
    ( list_inbound_responsibility_transfers_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `ResponsibilityTransferNotFoundException of responsibility_transfer_not_found_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_inbound_responsibility_transfers_request ->
    ( list_inbound_responsibility_transfers_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `ResponsibilityTransferNotFoundException of responsibility_transfer_not_found_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Lists transfers that allow you to manage the specified responsibilities for another \
   organization. This operation returns both transfer invitations and transfers.\n\n\
  \  When calling List* operations, always check the \
   {!Types.type-list_inbound_responsibility_transfers_request.next_token} response parameter \
   value, even if you receive an empty result set. These operations can occasionally return an \
   empty set of results even when more results are available. Continue making requests until \
   {!Types.type-list_inbound_responsibility_transfers_request.next_token} returns null. A null \
   {!Types.type-list_inbound_responsibility_transfers_request.next_token} value indicates that you \
   have retrieved all available results."]

module ListOrganizationalUnitsForParent : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `InvalidInputException of invalid_input_exception
    | `ParentNotFoundException of parent_not_found_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_organizational_units_for_parent_request ->
    ( list_organizational_units_for_parent_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `InvalidInputException of invalid_input_exception
      | `ParentNotFoundException of parent_not_found_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_organizational_units_for_parent_request ->
    ( list_organizational_units_for_parent_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `InvalidInputException of invalid_input_exception
      | `ParentNotFoundException of parent_not_found_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Lists the organizational units (OUs) in a parent organizational unit or root.\n\n\
  \  When calling List* operations, always check the \
   {!Types.type-list_organizational_units_for_parent_request.next_token} response parameter value, \
   even if you receive an empty result set. These operations can occasionally return an empty set \
   of results even when more results are available. Continue making requests until \
   {!Types.type-list_organizational_units_for_parent_request.next_token} returns null. A null \
   {!Types.type-list_organizational_units_for_parent_request.next_token} value indicates that you \
   have retrieved all available results.\n\n\
  \  You can only call this operation from the management account or a member account that is a \
   delegated administrator."]

module ListOutboundResponsibilityTransfers : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `ConstraintViolationException of constraint_violation_exception
    | `InvalidInputException of invalid_input_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_outbound_responsibility_transfers_request ->
    ( list_outbound_responsibility_transfers_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_outbound_responsibility_transfers_request ->
    ( list_outbound_responsibility_transfers_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Lists transfers that allow an account outside your organization to manage the specified \
   responsibilities for your organization. This operation returns both transfer invitations and \
   transfers.\n\n\
  \  When calling List* operations, always check the \
   {!Types.type-list_outbound_responsibility_transfers_request.next_token} response parameter \
   value, even if you receive an empty result set. These operations can occasionally return an \
   empty set of results even when more results are available. Continue making requests until \
   {!Types.type-list_outbound_responsibility_transfers_request.next_token} returns null. A null \
   {!Types.type-list_outbound_responsibility_transfers_request.next_token} value indicates that \
   you have retrieved all available results."]

module ListParents : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `ChildNotFoundException of child_not_found_exception
    | `InvalidInputException of invalid_input_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_parents_request ->
    ( list_parents_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ChildNotFoundException of child_not_found_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_parents_request ->
    ( list_parents_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ChildNotFoundException of child_not_found_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Lists the root or organizational units (OUs) that serve as the immediate parent of the \
   specified child OU or account. This operation, along with {!module-ListChildren} enables you to \
   traverse the tree structure that makes up this root.\n\n\
  \  When calling List* operations, always check the {!Types.type-list_parents_request.next_token} \
   response parameter value, even if you receive an empty result set. These operations can \
   occasionally return an empty set of results even when more results are available. Continue \
   making requests until {!Types.type-list_parents_request.next_token} returns null. A null \
   {!Types.type-list_parents_request.next_token} value indicates that you have retrieved all \
   available results.\n\n\
  \  You can only call this operation from the management account or a member account that is a \
   delegated administrator.\n\n\
  \  In the current release, a child can have only a single parent."]

module ListPolicies : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `InvalidInputException of invalid_input_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_policies_request ->
    ( list_policies_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_policies_request ->
    ( list_policies_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Retrieves the list of all policies in an organization of a specified type.\n\n\
  \  When calling List* operations, always check the \
   {!Types.type-list_policies_request.next_token} response parameter value, even if you receive an \
   empty result set. These operations can occasionally return an empty set of results even when \
   more results are available. Continue making requests until \
   {!Types.type-list_policies_request.next_token} returns null. A null \
   {!Types.type-list_policies_request.next_token} value indicates that you have retrieved all \
   available results.\n\n\
  \  You can only call this operation from the management account or a member account that is a \
   delegated administrator."]

module ListPoliciesForTarget : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `InvalidInputException of invalid_input_exception
    | `ServiceException of service_exception
    | `TargetNotFoundException of target_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_policies_for_target_request ->
    ( list_policies_for_target_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TargetNotFoundException of target_not_found_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_policies_for_target_request ->
    ( list_policies_for_target_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TargetNotFoundException of target_not_found_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Lists the policies that are directly attached to the specified target root, organizational unit \
   (OU), or account. You must specify the policy type that you want included in the returned \
   list.\n\n\
  \  When calling List* operations, always check the \
   {!Types.type-list_policies_for_target_request.next_token} response parameter value, even if you \
   receive an empty result set. These operations can occasionally return an empty set of results \
   even when more results are available. Continue making requests until \
   {!Types.type-list_policies_for_target_request.next_token} returns null. A null \
   {!Types.type-list_policies_for_target_request.next_token} value indicates that you have \
   retrieved all available results.\n\n\
  \  You can only call this operation from the management account or a member account that is a \
   delegated administrator."]

module ListRoots : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `InvalidInputException of invalid_input_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_roots_request ->
    ( list_roots_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_roots_request ->
    ( list_roots_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Lists the roots that are defined in the current organization.\n\n\
  \  When calling List* operations, always check the {!Types.type-list_roots_request.next_token} \
   response parameter value, even if you receive an empty result set. These operations can \
   occasionally return an empty set of results even when more results are available. Continue \
   making requests until {!Types.type-list_roots_request.next_token} returns null. A null \
   {!Types.type-list_roots_request.next_token} value indicates that you have retrieved all \
   available results.\n\n\
  \  You can only call this operation from the management account or a member account that is a \
   delegated administrator.\n\n\
  \  Policy types can be enabled and disabled in roots. This is distinct from whether they're \
   available in the organization. When you enable all features, you make policy types available \
   for use in that organization. Individual policy types can then be enabled and disabled in a \
   root. To see the availability of a policy type in an organization, use \
   {!module-DescribeOrganization}."]

module ListTagsForResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `InvalidInputException of invalid_input_exception
    | `ServiceException of service_exception
    | `TargetNotFoundException of target_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_tags_for_resource_request ->
    ( list_tags_for_resource_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TargetNotFoundException of target_not_found_exception
      | `TooManyRequestsException of too_many_requests_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_tags_for_resource_request ->
    ( list_tags_for_resource_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TargetNotFoundException of target_not_found_exception
      | `TooManyRequestsException of too_many_requests_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Lists tags that are attached to the specified resource.\n\n\
  \ You can attach tags to the following resources in Organizations.\n\n\
  \ \n\
   {ul {- Amazon Web Services account} {- Organization root} {- Organizational unit (OU)} {- \
   Policy (any type)}}\n\
  \ You can only call this operation from the management account or a member account that is a \
   delegated administrator."]

module ListTargetsForPolicy : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `InvalidInputException of invalid_input_exception
    | `PolicyNotFoundException of policy_not_found_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_targets_for_policy_request ->
    ( list_targets_for_policy_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `InvalidInputException of invalid_input_exception
      | `PolicyNotFoundException of policy_not_found_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_targets_for_policy_request ->
    ( list_targets_for_policy_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `InvalidInputException of invalid_input_exception
      | `PolicyNotFoundException of policy_not_found_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Lists all the roots, organizational units (OUs), and accounts that the specified policy is \
   attached to.\n\n\
  \  When calling List* operations, always check the \
   {!Types.type-list_targets_for_policy_request.next_token} response parameter value, even if you \
   receive an empty result set. These operations can occasionally return an empty set of results \
   even when more results are available. Continue making requests until \
   {!Types.type-list_targets_for_policy_request.next_token} returns null. A null \
   {!Types.type-list_targets_for_policy_request.next_token} value indicates that you have \
   retrieved all available results.\n\n\
  \  You can only call this operation from the management account or a member account that is a \
   delegated administrator."]

module MoveAccount : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AccountNotFoundException of account_not_found_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `ConcurrentModificationException of concurrent_modification_exception
    | `DestinationParentNotFoundException of destination_parent_not_found_exception
    | `DuplicateAccountException of duplicate_account_exception
    | `InvalidInputException of invalid_input_exception
    | `ServiceException of service_exception
    | `SourceParentNotFoundException of source_parent_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    move_account_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AccountNotFoundException of account_not_found_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `DestinationParentNotFoundException of destination_parent_not_found_exception
      | `DuplicateAccountException of duplicate_account_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `SourceParentNotFoundException of source_parent_not_found_exception
      | `TooManyRequestsException of too_many_requests_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    move_account_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AccountNotFoundException of account_not_found_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `DestinationParentNotFoundException of destination_parent_not_found_exception
      | `DuplicateAccountException of duplicate_account_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `SourceParentNotFoundException of source_parent_not_found_exception
      | `TooManyRequestsException of too_many_requests_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Moves an account from its current source parent root or organizational unit (OU) to the \
   specified destination parent root or OU.\n\n\
  \ You can only call this operation from the management account."]

module PutResourcePolicy : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `ConcurrentModificationException of concurrent_modification_exception
    | `ConstraintViolationException of constraint_violation_exception
    | `InvalidInputException of invalid_input_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    put_resource_policy_request ->
    ( put_resource_policy_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    put_resource_policy_request ->
    ( put_resource_policy_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates or updates a resource policy.\n\n\
  \ You can only call this operation from the management account.."]

module RegisterDelegatedAdministrator : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AccountAlreadyRegisteredException of account_already_registered_exception
    | `AccountNotFoundException of account_not_found_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `ConcurrentModificationException of concurrent_modification_exception
    | `ConstraintViolationException of constraint_violation_exception
    | `InvalidInputException of invalid_input_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    register_delegated_administrator_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AccountAlreadyRegisteredException of account_already_registered_exception
      | `AccountNotFoundException of account_not_found_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    register_delegated_administrator_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AccountAlreadyRegisteredException of account_already_registered_exception
      | `AccountNotFoundException of account_not_found_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Enables the specified member account to administer the Organizations features of the specified \
   Amazon Web Services service. It grants read-only access to Organizations service data. The \
   account still requires IAM permissions to access and administer the Amazon Web Services \
   service.\n\n\
  \ You can run this action only for Amazon Web Services services that support this feature. For a \
   current list of services that support it, see the column {i Supports Delegated Administrator} \
   in the table at {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services_list.html \
   }Amazon Web Services Services that you can use with Organizations} in the {i Organizations User \
   Guide.} \n\n\
  \ You can only call this operation from the management account."]

module RemoveAccountFromOrganization : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AccountNotFoundException of account_not_found_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `ConcurrentModificationException of concurrent_modification_exception
    | `ConstraintViolationException of constraint_violation_exception
    | `InvalidInputException of invalid_input_exception
    | `MasterCannotLeaveOrganizationException of master_cannot_leave_organization_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    remove_account_from_organization_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AccountNotFoundException of account_not_found_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `MasterCannotLeaveOrganizationException of master_cannot_leave_organization_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    remove_account_from_organization_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AccountNotFoundException of account_not_found_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `MasterCannotLeaveOrganizationException of master_cannot_leave_organization_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Removes the specified account from the organization.\n\n\
  \ The removed account becomes a standalone account that isn't a member of any organization. It's \
   no longer subject to any policies and is responsible for its own bill payments. The \
   organization's management account is no longer charged for any expenses accrued by the member \
   account after it's removed from the organization.\n\n\
  \ You can only call this operation from the management account. Member accounts can remove \
   themselves with {!module-LeaveOrganization} instead.\n\n\
  \ When an account is removed from an organization, Organizations logs a membership event in \
   CloudTrail. The event is an [AccountDepartedOrganization] event with [departedMethod:Removed] \
   and [departedTime]. This event is available only in the management account's event history.\n\n\
  \  \n\
   {ul {- You can remove an account from your organization only if the account is configured with \
   the information required to operate as a standalone account. When you create an account in an \
   organization using the Organizations console, API, or CLI commands, the information required of \
   standalone accounts is {i not} automatically collected. For more information, see {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_account-before-remove.html \
   }Considerations before removing an account from an organization} in the {i Organizations User \
   Guide}.} {- The account that you want to leave must not be a delegated administrator account \
   for any Amazon Web Services service enabled for your organization. If the account is a \
   delegated administrator, you must first change the delegated administrator account to another \
   account that is remaining in the organization.} {- After the account leaves the organization, \
   all tags that were attached to the account object in the organization are deleted. Amazon Web \
   Services accounts outside of an organization do not support tags.}}"]

module TagResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `ConcurrentModificationException of concurrent_modification_exception
    | `ConstraintViolationException of constraint_violation_exception
    | `InvalidInputException of invalid_input_exception
    | `ServiceException of service_exception
    | `TargetNotFoundException of target_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    tag_resource_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TargetNotFoundException of target_not_found_exception
      | `TooManyRequestsException of too_many_requests_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    tag_resource_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TargetNotFoundException of target_not_found_exception
      | `TooManyRequestsException of too_many_requests_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Adds one or more tags to the specified resource.\n\n\
  \ Currently, you can attach tags to the following resources in Organizations.\n\n\
  \ \n\
   {ul {- Amazon Web Services account} {- Organization root} {- Organizational unit (OU)} {- \
   Policy (any type)}}\n\
  \ You can only call this operation from the management account or a member account that is a \
   delegated administrator."]

module TerminateResponsibilityTransfer : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `ConcurrentModificationException of concurrent_modification_exception
    | `ConstraintViolationException of constraint_violation_exception
    | `InvalidInputException of invalid_input_exception
    | `InvalidResponsibilityTransferTransitionException of
      invalid_responsibility_transfer_transition_exception
    | `ResponsibilityTransferAlreadyInStatusException of
      responsibility_transfer_already_in_status_exception
    | `ResponsibilityTransferNotFoundException of responsibility_transfer_not_found_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    terminate_responsibility_transfer_request ->
    ( terminate_responsibility_transfer_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `InvalidResponsibilityTransferTransitionException of
        invalid_responsibility_transfer_transition_exception
      | `ResponsibilityTransferAlreadyInStatusException of
        responsibility_transfer_already_in_status_exception
      | `ResponsibilityTransferNotFoundException of responsibility_transfer_not_found_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    terminate_responsibility_transfer_request ->
    ( terminate_responsibility_transfer_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `InvalidResponsibilityTransferTransitionException of
        invalid_responsibility_transfer_transition_exception
      | `ResponsibilityTransferAlreadyInStatusException of
        responsibility_transfer_already_in_status_exception
      | `ResponsibilityTransferNotFoundException of responsibility_transfer_not_found_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Ends a transfer. A {i transfer} is an arrangement between two management accounts where one \
   account designates the other with specified responsibilities for their organization."]

module UntagResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `ConcurrentModificationException of concurrent_modification_exception
    | `ConstraintViolationException of constraint_violation_exception
    | `InvalidInputException of invalid_input_exception
    | `ServiceException of service_exception
    | `TargetNotFoundException of target_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    untag_resource_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TargetNotFoundException of target_not_found_exception
      | `TooManyRequestsException of too_many_requests_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    untag_resource_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `ServiceException of service_exception
      | `TargetNotFoundException of target_not_found_exception
      | `TooManyRequestsException of too_many_requests_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Removes any tags with the specified keys from the specified resource.\n\n\
  \ You can attach tags to the following resources in Organizations.\n\n\
  \ \n\
   {ul {- Amazon Web Services account} {- Organization root} {- Organizational unit (OU)} {- \
   Policy (any type)}}\n\
  \ You can only call this operation from the management account or a member account that is a \
   delegated administrator."]

module UpdateOrganizationalUnit : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `ConcurrentModificationException of concurrent_modification_exception
    | `DuplicateOrganizationalUnitException of duplicate_organizational_unit_exception
    | `InvalidInputException of invalid_input_exception
    | `OrganizationalUnitNotFoundException of organizational_unit_not_found_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_organizational_unit_request ->
    ( update_organizational_unit_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `DuplicateOrganizationalUnitException of duplicate_organizational_unit_exception
      | `InvalidInputException of invalid_input_exception
      | `OrganizationalUnitNotFoundException of organizational_unit_not_found_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_organizational_unit_request ->
    ( update_organizational_unit_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `DuplicateOrganizationalUnitException of duplicate_organizational_unit_exception
      | `InvalidInputException of invalid_input_exception
      | `OrganizationalUnitNotFoundException of organizational_unit_not_found_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Renames the specified organizational unit (OU). The ID and ARN don't change. The child OUs and \
   accounts remain in place, and any attached policies of the OU remain attached.\n\n\
  \ You can only call this operation from the management account."]

module UpdatePolicy : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `ConcurrentModificationException of concurrent_modification_exception
    | `ConstraintViolationException of constraint_violation_exception
    | `DuplicatePolicyException of duplicate_policy_exception
    | `InvalidInputException of invalid_input_exception
    | `MalformedPolicyDocumentException of malformed_policy_document_exception
    | `PolicyChangesInProgressException of policy_changes_in_progress_exception
    | `PolicyNotFoundException of policy_not_found_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_policy_request ->
    ( update_policy_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `DuplicatePolicyException of duplicate_policy_exception
      | `InvalidInputException of invalid_input_exception
      | `MalformedPolicyDocumentException of malformed_policy_document_exception
      | `PolicyChangesInProgressException of policy_changes_in_progress_exception
      | `PolicyNotFoundException of policy_not_found_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_policy_request ->
    ( update_policy_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConcurrentModificationException of concurrent_modification_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `DuplicatePolicyException of duplicate_policy_exception
      | `InvalidInputException of invalid_input_exception
      | `MalformedPolicyDocumentException of malformed_policy_document_exception
      | `PolicyChangesInProgressException of policy_changes_in_progress_exception
      | `PolicyNotFoundException of policy_not_found_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Updates an existing policy with a new name, description, or content. If you don't supply any \
   parameter, that value remains unchanged. You can't change a policy's type.\n\n\
  \ You can only call this operation from the management account or a member account that is a \
   delegated administrator."]

(** {1:serialization Serialization and Deserialization} *)
module UpdateResponsibilityTransfer : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
    | `ConstraintViolationException of constraint_violation_exception
    | `InvalidInputException of invalid_input_exception
    | `ResponsibilityTransferNotFoundException of responsibility_transfer_not_found_exception
    | `ServiceException of service_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_responsibility_transfer_request ->
    ( update_responsibility_transfer_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `ResponsibilityTransferNotFoundException of responsibility_transfer_not_found_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_responsibility_transfer_request ->
    ( update_responsibility_transfer_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `AWSOrganizationsNotInUseException of aws_organizations_not_in_use_exception
      | `ConstraintViolationException of constraint_violation_exception
      | `InvalidInputException of invalid_input_exception
      | `ResponsibilityTransferNotFoundException of responsibility_transfer_not_found_exception
      | `ServiceException of service_exception
      | `TooManyRequestsException of too_many_requests_exception
      | `UnsupportedAPIEndpointException of unsupported_api_endpoint_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Updates a transfer. A {i transfer} is the arrangement between two management accounts where one \
   account designates the other with specified responsibilities for their organization.\n\n\
  \ You can update the name assigned to a transfer."]

module Json_serializers = Json_serializers
module Json_deserializers = Json_deserializers
