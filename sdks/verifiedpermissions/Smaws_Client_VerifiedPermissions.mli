[@@@ocaml.text
"Amazon Verified Permissions is a permissions management service from Amazon Web Services. You can \
 use Verified Permissions to manage permissions for your application, and authorize user access \
 based on those permissions. Using Verified Permissions, application developers can grant access \
 based on information about the users, resources, and requested actions. You can also evaluate \
 additional information like group membership, attributes of the resources, and session context, \
 such as time of request and IP addresses. Verified Permissions manages these permissions by \
 letting you create and store authorization policies for your applications, such as \
 consumer-facing web sites and enterprise business systems.\n\n\
\ Verified Permissions uses Cedar as the policy language to express your permission requirements. \
 Cedar supports both role-based access control (RBAC) and attribute-based access control (ABAC) \
 authorization models.\n\n\
\ For more information about configuring, administering, and using Amazon Verified Permissions in \
 your applications, see the {{: https://docs.aws.amazon.com/verifiedpermissions/latest/userguide/ \
 }Amazon Verified Permissions User Guide}.\n\n\
\ For more information about the Cedar policy language, see the {{: https://docs.cedarpolicy.com/ \
 }Cedar Policy Language Guide}.\n\n\
\  When you write Cedar policies that reference principals, resources and actions, you can define \
 the unique identifiers used for each of those elements. We strongly recommend that you follow \
 these best practices:\n\n\
\ \n\
 {ul {- {b Use values like universally unique identifiers (UUIDs) for all principal and resource \
 identifiers.} \n\n\
\ For example, if user [jane] leaves the company, and you later let someone else use the name \
 [jane], then that new user automatically gets access to everything granted by policies that still \
 reference [User::\"jane\"]. Cedar can\226\128\153t distinguish between the new user and the old. \
 This applies to both principal and resource identifiers. Always use identifiers that are \
 guaranteed unique and never reused to ensure that you don\226\128\153t unintentionally grant \
 access because of the presence of an old identifier in a policy.\n\n\
\ Where you use a UUID for an entity, we recommend that you follow it with the // comment \
 specifier and the \226\128\152friendly\226\128\153 name of your entity. This helps to make your \
 policies easier to understand. For example: principal == \
 User::\"a1b2c3d4-e5f6-a1b2-c3d4-EXAMPLE11111\", // alice} {- {b Do not include personally \
 identifying, confidential, or sensitive information as part of the unique identifier for your \
 principals or resources.} These identifiers are included in log entries shared in CloudTrail \
 trails.}}\n\
\  Several operations return structures that appear similar, but have different purposes. As new \
 functionality is added to the product, the structure used in a parameter of one operation might \
 need to change in a way that wouldn't make sense for the same parameter in a different operation. \
 To help you understand the purpose of each, the following naming convention is used for the \
 structures:\n\n\
\ \n\
 {ul {- Parameter type structures that end in [Detail] are used in [Get] operations.} {- Parameter \
 type structures that end in [Item] are used in [List] operations.} {- Parameter type structures \
 that use neither suffix are used in the mutating (create and update) operations.}}\n\n\
 VerifiedPermissions client library built on EIO."]

open Types

(** {1:types Types} *)

module Types = Types

(** {1:builders Builders} *)

val make_untag_resource_output : unit -> unit

val make_untag_resource_input :
  tag_keys:tag_key_list -> resource_arn:amazon_resource_name -> unit -> untag_resource_input

val make_tag_resource_output : unit -> unit

val make_tag_resource_input :
  tags:tag_map -> resource_arn:amazon_resource_name -> unit -> tag_resource_input

val make_list_tags_for_resource_output : ?tags:tag_map -> unit -> list_tags_for_resource_output

val make_list_tags_for_resource_input :
  resource_arn:amazon_resource_name -> unit -> list_tags_for_resource_input

val make_validation_settings : mode:validation_mode -> unit -> validation_settings

val make_validation_exception_field :
  message:Smaws_Lib.Smithy_api.Types.string_ ->
  path:Smaws_Lib.Smithy_api.Types.string_ ->
  unit ->
  validation_exception_field

val make_update_static_policy_definition :
  ?description:static_policy_description ->
  statement:policy_statement ->
  unit ->
  update_static_policy_definition

val make_update_policy_template_output :
  last_updated_date:timestamp_format ->
  created_date:timestamp_format ->
  policy_template_id:policy_template_id ->
  policy_store_id:policy_store_id ->
  unit ->
  update_policy_template_output

val make_update_policy_template_input :
  ?name:policy_template_name ->
  ?description:policy_template_description ->
  statement:policy_statement ->
  policy_template_id:policy_template_id ->
  policy_store_id:policy_store_id ->
  unit ->
  update_policy_template_input

val make_resource_conflict :
  resource_type:resource_type ->
  resource_id:Smaws_Lib.Smithy_api.Types.string_ ->
  unit ->
  resource_conflict

val make_update_policy_store_output :
  last_updated_date:timestamp_format ->
  created_date:timestamp_format ->
  arn:resource_arn ->
  policy_store_id:policy_store_id ->
  unit ->
  update_policy_store_output

val make_update_policy_store_input :
  ?description:policy_store_description ->
  ?deletion_protection:deletion_protection ->
  validation_settings:validation_settings ->
  policy_store_id:policy_store_id ->
  unit ->
  update_policy_store_input

val make_entity_identifier :
  entity_id:entity_id -> entity_type:entity_type -> unit -> entity_identifier

val make_action_identifier :
  action_id:action_id -> action_type:action_type -> unit -> action_identifier

val make_update_policy_output :
  ?effect_:policy_effect ->
  ?actions:action_identifier_list ->
  ?resource:entity_identifier ->
  ?principal:entity_identifier ->
  last_updated_date:timestamp_format ->
  created_date:timestamp_format ->
  policy_type:policy_type ->
  policy_id:policy_id ->
  policy_store_id:policy_store_id ->
  unit ->
  update_policy_output

val make_update_policy_input :
  ?name:policy_name ->
  ?definition:update_policy_definition ->
  policy_id:policy_id ->
  policy_store_id:policy_store_id ->
  unit ->
  update_policy_input

val make_update_open_id_connect_access_token_configuration :
  ?audiences:audiences ->
  ?principal_id_claim:claim ->
  unit ->
  update_open_id_connect_access_token_configuration

val make_update_open_id_connect_identity_token_configuration :
  ?client_ids:client_ids ->
  ?principal_id_claim:claim ->
  unit ->
  update_open_id_connect_identity_token_configuration

val make_update_open_id_connect_group_configuration :
  group_entity_type:group_entity_type ->
  group_claim:claim ->
  unit ->
  update_open_id_connect_group_configuration

val make_update_open_id_connect_configuration :
  ?group_configuration:update_open_id_connect_group_configuration ->
  ?entity_id_prefix:entity_id_prefix ->
  token_selection:update_open_id_connect_token_selection ->
  issuer:issuer ->
  unit ->
  update_open_id_connect_configuration

val make_update_identity_source_output :
  policy_store_id:policy_store_id ->
  last_updated_date:timestamp_format ->
  identity_source_id:identity_source_id ->
  created_date:timestamp_format ->
  unit ->
  update_identity_source_output

val make_update_cognito_group_configuration :
  group_entity_type:group_entity_type -> unit -> update_cognito_group_configuration

val make_update_cognito_user_pool_configuration :
  ?group_configuration:update_cognito_group_configuration ->
  ?client_ids:client_ids ->
  user_pool_arn:user_pool_arn ->
  unit ->
  update_cognito_user_pool_configuration

val make_update_identity_source_input :
  ?principal_entity_type:principal_entity_type ->
  update_configuration:update_configuration ->
  identity_source_id:identity_source_id ->
  policy_store_id:policy_store_id ->
  unit ->
  update_identity_source_input

val make_template_linked_policy_definition_item :
  ?resource:entity_identifier ->
  ?principal:entity_identifier ->
  policy_template_id:policy_template_id ->
  unit ->
  template_linked_policy_definition_item

val make_template_linked_policy_definition_detail :
  ?resource:entity_identifier ->
  ?principal:entity_identifier ->
  policy_template_id:policy_template_id ->
  unit ->
  template_linked_policy_definition_detail

val make_template_linked_policy_definition :
  ?resource:entity_identifier ->
  ?principal:entity_identifier ->
  policy_template_id:policy_template_id ->
  unit ->
  template_linked_policy_definition

val make_static_policy_definition_item :
  ?description:static_policy_description -> unit -> static_policy_definition_item

val make_static_policy_definition_detail :
  ?description:static_policy_description ->
  statement:policy_statement ->
  unit ->
  static_policy_definition_detail

val make_static_policy_definition :
  ?description:static_policy_description ->
  statement:policy_statement ->
  unit ->
  static_policy_definition

val make_put_schema_output :
  last_updated_date:timestamp_format ->
  created_date:timestamp_format ->
  namespaces:namespace_list ->
  policy_store_id:policy_store_id ->
  unit ->
  put_schema_output

val make_put_schema_input :
  definition:schema_definition -> policy_store_id:policy_store_id -> unit -> put_schema_input

val make_policy_template_item :
  ?name:policy_template_name ->
  ?description:policy_template_description ->
  last_updated_date:timestamp_format ->
  created_date:timestamp_format ->
  policy_template_id:policy_template_id ->
  policy_store_id:policy_store_id ->
  unit ->
  policy_template_item

val make_policy_store_item :
  ?description:policy_store_description ->
  ?last_updated_date:timestamp_format ->
  created_date:timestamp_format ->
  arn:resource_arn ->
  policy_store_id:policy_store_id ->
  unit ->
  policy_store_item

val make_policy_store_alias_item :
  state:alias_state ->
  created_at:timestamp_format ->
  alias_arn:resource_arn ->
  policy_store_id:policy_store_id ->
  alias_name:alias ->
  unit ->
  policy_store_alias_item

val make_policy_store_alias_filter :
  ?policy_store_id:policy_store_id -> unit -> policy_store_alias_filter

val make_policy_item :
  ?name:policy_name ->
  ?effect_:policy_effect ->
  ?actions:action_identifier_list ->
  ?resource:entity_identifier ->
  ?principal:entity_identifier ->
  last_updated_date:timestamp_format ->
  created_date:timestamp_format ->
  definition:policy_definition_item ->
  policy_type:policy_type ->
  policy_id:policy_id ->
  policy_store_id:policy_store_id ->
  unit ->
  policy_item

val make_policy_filter :
  ?policy_template_id:policy_template_id ->
  ?policy_type:policy_type ->
  ?resource:entity_reference ->
  ?principal:entity_reference ->
  unit ->
  policy_filter

val make_open_id_connect_access_token_configuration_item :
  ?audiences:audiences ->
  ?principal_id_claim:claim ->
  unit ->
  open_id_connect_access_token_configuration_item

val make_open_id_connect_identity_token_configuration_item :
  ?client_ids:client_ids ->
  ?principal_id_claim:claim ->
  unit ->
  open_id_connect_identity_token_configuration_item

val make_open_id_connect_access_token_configuration_detail :
  ?audiences:audiences ->
  ?principal_id_claim:claim ->
  unit ->
  open_id_connect_access_token_configuration_detail

val make_open_id_connect_identity_token_configuration_detail :
  ?client_ids:client_ids ->
  ?principal_id_claim:claim ->
  unit ->
  open_id_connect_identity_token_configuration_detail

val make_open_id_connect_access_token_configuration :
  ?audiences:audiences ->
  ?principal_id_claim:claim ->
  unit ->
  open_id_connect_access_token_configuration

val make_open_id_connect_identity_token_configuration :
  ?client_ids:client_ids ->
  ?principal_id_claim:claim ->
  unit ->
  open_id_connect_identity_token_configuration

val make_open_id_connect_group_configuration_item :
  group_entity_type:group_entity_type ->
  group_claim:claim ->
  unit ->
  open_id_connect_group_configuration_item

val make_open_id_connect_group_configuration_detail :
  group_entity_type:group_entity_type ->
  group_claim:claim ->
  unit ->
  open_id_connect_group_configuration_detail

val make_open_id_connect_group_configuration :
  group_entity_type:group_entity_type ->
  group_claim:claim ->
  unit ->
  open_id_connect_group_configuration

val make_open_id_connect_configuration_item :
  ?group_configuration:open_id_connect_group_configuration_item ->
  ?entity_id_prefix:entity_id_prefix ->
  token_selection:open_id_connect_token_selection_item ->
  issuer:issuer ->
  unit ->
  open_id_connect_configuration_item

val make_open_id_connect_configuration_detail :
  ?group_configuration:open_id_connect_group_configuration_detail ->
  ?entity_id_prefix:entity_id_prefix ->
  token_selection:open_id_connect_token_selection_detail ->
  issuer:issuer ->
  unit ->
  open_id_connect_configuration_detail

val make_open_id_connect_configuration :
  ?group_configuration:open_id_connect_group_configuration ->
  ?entity_id_prefix:entity_id_prefix ->
  token_selection:open_id_connect_token_selection ->
  issuer:issuer ->
  unit ->
  open_id_connect_configuration

val make_list_policy_templates_output :
  ?next_token:next_token ->
  policy_templates:policy_templates_list ->
  unit ->
  list_policy_templates_output

val make_list_policy_templates_input :
  ?max_results:max_results ->
  ?next_token:next_token ->
  policy_store_id:policy_store_id ->
  unit ->
  list_policy_templates_input

val make_list_policy_stores_output :
  ?next_token:next_token -> policy_stores:policy_store_list -> unit -> list_policy_stores_output

val make_list_policy_stores_input :
  ?max_results:max_results -> ?next_token:next_token -> unit -> list_policy_stores_input

val make_list_policy_store_aliases_output :
  ?next_token:next_token ->
  policy_store_aliases:policy_store_alias_list ->
  unit ->
  list_policy_store_aliases_output

val make_list_policy_store_aliases_input :
  ?filter:policy_store_alias_filter ->
  ?max_results:max_results ->
  ?next_token:next_token ->
  unit ->
  list_policy_store_aliases_input

val make_list_policies_output :
  ?next_token:next_token -> policies:policy_list -> unit -> list_policies_output

val make_list_policies_input :
  ?filter:policy_filter ->
  ?max_results:max_results ->
  ?next_token:next_token ->
  policy_store_id:policy_store_id ->
  unit ->
  list_policies_input

val make_identity_source_item_details :
  ?open_id_issuer:open_id_issuer ->
  ?discovery_url:discovery_url ->
  ?user_pool_arn:user_pool_arn ->
  ?client_ids:client_ids ->
  unit ->
  identity_source_item_details

val make_cognito_group_configuration_item :
  ?group_entity_type:group_entity_type -> unit -> cognito_group_configuration_item

val make_cognito_user_pool_configuration_item :
  ?group_configuration:cognito_group_configuration_item ->
  issuer:issuer ->
  client_ids:client_ids ->
  user_pool_arn:user_pool_arn ->
  unit ->
  cognito_user_pool_configuration_item

val make_identity_source_item :
  ?configuration:configuration_item ->
  ?details:identity_source_item_details ->
  principal_entity_type:principal_entity_type ->
  policy_store_id:policy_store_id ->
  last_updated_date:timestamp_format ->
  identity_source_id:identity_source_id ->
  created_date:timestamp_format ->
  unit ->
  identity_source_item

val make_list_identity_sources_output :
  ?next_token:next_token ->
  identity_sources:identity_sources ->
  unit ->
  list_identity_sources_output

val make_identity_source_filter :
  ?principal_entity_type:principal_entity_type -> unit -> identity_source_filter

val make_list_identity_sources_input :
  ?filters:identity_source_filters ->
  ?max_results:list_identity_sources_max_results ->
  ?next_token:next_token ->
  policy_store_id:policy_store_id ->
  unit ->
  list_identity_sources_input

val make_kms_encryption_state :
  encryption_context:encryption_context -> key:kms_key -> unit -> kms_encryption_state

val make_kms_encryption_settings :
  ?encryption_context:encryption_context -> key:kms_key -> unit -> kms_encryption_settings

val make_determining_policy_item : policy_id:policy_id -> unit -> determining_policy_item

val make_evaluation_error_item :
  error_description:Smaws_Lib.Smithy_api.Types.string_ -> unit -> evaluation_error_item

val make_is_authorized_with_token_output :
  ?principal:entity_identifier ->
  errors:evaluation_error_list ->
  determining_policies:determining_policy_list ->
  decision:decision ->
  unit ->
  is_authorized_with_token_output

val make_entity_item :
  ?tags:entity_cedar_tags ->
  ?parents:parent_list ->
  ?attributes:entity_attributes ->
  identifier:entity_identifier ->
  unit ->
  entity_item

val make_is_authorized_with_token_input :
  ?entities:entities_definition ->
  ?context:context_definition ->
  ?resource:entity_identifier ->
  ?action:action_identifier ->
  ?access_token:token ->
  ?identity_token:token ->
  policy_store_id:policy_store_id ->
  unit ->
  is_authorized_with_token_input

val make_is_authorized_output :
  errors:evaluation_error_list ->
  determining_policies:determining_policy_list ->
  decision:decision ->
  unit ->
  is_authorized_output

val make_is_authorized_input :
  ?entities:entities_definition ->
  ?context:context_definition ->
  ?resource:entity_identifier ->
  ?action:action_identifier ->
  ?principal:entity_identifier ->
  policy_store_id:policy_store_id ->
  unit ->
  is_authorized_input

val make_identity_source_details :
  ?open_id_issuer:open_id_issuer ->
  ?discovery_url:discovery_url ->
  ?user_pool_arn:user_pool_arn ->
  ?client_ids:client_ids ->
  unit ->
  identity_source_details

val make_get_schema_output :
  ?namespaces:namespace_list ->
  last_updated_date:timestamp_format ->
  created_date:timestamp_format ->
  schema:schema_json ->
  policy_store_id:policy_store_id ->
  unit ->
  get_schema_output

val make_get_schema_input : policy_store_id:policy_store_id -> unit -> get_schema_input

val make_get_policy_template_output :
  ?name:policy_template_name ->
  ?description:policy_template_description ->
  last_updated_date:timestamp_format ->
  created_date:timestamp_format ->
  statement:policy_statement ->
  policy_template_id:policy_template_id ->
  policy_store_id:policy_store_id ->
  unit ->
  get_policy_template_output

val make_get_policy_template_input :
  policy_template_id:policy_template_id ->
  policy_store_id:policy_store_id ->
  unit ->
  get_policy_template_input

val make_get_policy_store_output :
  ?tags:tag_map ->
  ?cedar_version:cedar_version ->
  ?encryption_state:encryption_state ->
  ?deletion_protection:deletion_protection ->
  ?description:policy_store_description ->
  last_updated_date:timestamp_format ->
  created_date:timestamp_format ->
  validation_settings:validation_settings ->
  arn:resource_arn ->
  policy_store_id:policy_store_id ->
  unit ->
  get_policy_store_output

val make_get_policy_store_input :
  ?tags:Smaws_Lib.Smithy_api.Types.boolean_ ->
  policy_store_id:policy_store_id ->
  unit ->
  get_policy_store_input

val make_get_policy_store_alias_output :
  state:alias_state ->
  created_at:timestamp_format ->
  alias_arn:resource_arn ->
  policy_store_id:policy_store_id ->
  alias_name:alias ->
  unit ->
  get_policy_store_alias_output

val make_get_policy_store_alias_input : alias_name:alias -> unit -> get_policy_store_alias_input

val make_get_policy_output :
  ?name:policy_name ->
  ?effect_:policy_effect ->
  ?actions:action_identifier_list ->
  ?resource:entity_identifier ->
  ?principal:entity_identifier ->
  last_updated_date:timestamp_format ->
  created_date:timestamp_format ->
  definition:policy_definition_detail ->
  policy_type:policy_type ->
  policy_id:policy_id ->
  policy_store_id:policy_store_id ->
  unit ->
  get_policy_output

val make_get_policy_input :
  policy_id:policy_id -> policy_store_id:policy_store_id -> unit -> get_policy_input

val make_cognito_group_configuration_detail :
  ?group_entity_type:group_entity_type -> unit -> cognito_group_configuration_detail

val make_cognito_user_pool_configuration_detail :
  ?group_configuration:cognito_group_configuration_detail ->
  issuer:issuer ->
  client_ids:client_ids ->
  user_pool_arn:user_pool_arn ->
  unit ->
  cognito_user_pool_configuration_detail

val make_get_identity_source_output :
  ?configuration:configuration_detail ->
  ?details:identity_source_details ->
  principal_entity_type:principal_entity_type ->
  policy_store_id:policy_store_id ->
  last_updated_date:timestamp_format ->
  identity_source_id:identity_source_id ->
  created_date:timestamp_format ->
  unit ->
  get_identity_source_output

val make_get_identity_source_input :
  identity_source_id:identity_source_id ->
  policy_store_id:policy_store_id ->
  unit ->
  get_identity_source_input

val make_delete_policy_template_output : unit -> unit

val make_delete_policy_template_input :
  policy_template_id:policy_template_id ->
  policy_store_id:policy_store_id ->
  unit ->
  delete_policy_template_input

val make_delete_policy_store_output : unit -> unit

val make_delete_policy_store_input :
  policy_store_id:policy_store_id -> unit -> delete_policy_store_input

val make_delete_policy_store_alias_output : unit -> unit

val make_delete_policy_store_alias_input :
  ?deletion_mode:deletion_mode -> alias_name:alias -> unit -> delete_policy_store_alias_input

val make_delete_policy_output : unit -> unit

val make_delete_policy_input :
  policy_id:policy_id -> policy_store_id:policy_store_id -> unit -> delete_policy_input

val make_delete_identity_source_output : unit -> unit

val make_delete_identity_source_input :
  identity_source_id:identity_source_id ->
  policy_store_id:policy_store_id ->
  unit ->
  delete_identity_source_input

val make_create_policy_template_output :
  last_updated_date:timestamp_format ->
  created_date:timestamp_format ->
  policy_template_id:policy_template_id ->
  policy_store_id:policy_store_id ->
  unit ->
  create_policy_template_output

val make_create_policy_template_input :
  ?name:policy_template_name ->
  ?description:policy_template_description ->
  ?client_token:idempotency_token ->
  statement:policy_statement ->
  policy_store_id:policy_store_id ->
  unit ->
  create_policy_template_input

val make_create_policy_store_output :
  last_updated_date:timestamp_format ->
  created_date:timestamp_format ->
  arn:resource_arn ->
  policy_store_id:policy_store_id ->
  unit ->
  create_policy_store_output

val make_create_policy_store_input :
  ?tags:tag_map ->
  ?encryption_settings:encryption_settings ->
  ?deletion_protection:deletion_protection ->
  ?description:policy_store_description ->
  ?client_token:idempotency_token ->
  validation_settings:validation_settings ->
  unit ->
  create_policy_store_input

val make_create_policy_store_alias_output :
  created_at:timestamp_format ->
  alias_arn:resource_arn ->
  policy_store_id:policy_store_id ->
  alias_name:alias ->
  unit ->
  create_policy_store_alias_output

val make_create_policy_store_alias_input :
  policy_store_id:policy_store_id -> alias_name:alias -> unit -> create_policy_store_alias_input

val make_create_policy_output :
  ?effect_:policy_effect ->
  ?actions:action_identifier_list ->
  ?resource:entity_identifier ->
  ?principal:entity_identifier ->
  last_updated_date:timestamp_format ->
  created_date:timestamp_format ->
  policy_type:policy_type ->
  policy_id:policy_id ->
  policy_store_id:policy_store_id ->
  unit ->
  create_policy_output

val make_create_policy_input :
  ?name:policy_name ->
  ?client_token:idempotency_token ->
  definition:policy_definition ->
  policy_store_id:policy_store_id ->
  unit ->
  create_policy_input

val make_create_identity_source_output :
  policy_store_id:policy_store_id ->
  last_updated_date:timestamp_format ->
  identity_source_id:identity_source_id ->
  created_date:timestamp_format ->
  unit ->
  create_identity_source_output

val make_cognito_group_configuration :
  group_entity_type:group_entity_type -> unit -> cognito_group_configuration

val make_cognito_user_pool_configuration :
  ?group_configuration:cognito_group_configuration ->
  ?client_ids:client_ids ->
  user_pool_arn:user_pool_arn ->
  unit ->
  cognito_user_pool_configuration

val make_create_identity_source_input :
  ?principal_entity_type:principal_entity_type ->
  ?client_token:idempotency_token ->
  configuration:configuration ->
  policy_store_id:policy_store_id ->
  unit ->
  create_identity_source_input

val make_batch_is_authorized_with_token_input_item :
  ?context:context_definition ->
  ?resource:entity_identifier ->
  ?action:action_identifier ->
  unit ->
  batch_is_authorized_with_token_input_item

val make_batch_is_authorized_with_token_output_item :
  errors:evaluation_error_list ->
  determining_policies:determining_policy_list ->
  decision:decision ->
  request:batch_is_authorized_with_token_input_item ->
  unit ->
  batch_is_authorized_with_token_output_item

val make_batch_is_authorized_with_token_output :
  ?principal:entity_identifier ->
  results:batch_is_authorized_with_token_output_list ->
  unit ->
  batch_is_authorized_with_token_output

val make_batch_is_authorized_with_token_input :
  ?entities:entities_definition ->
  ?access_token:token ->
  ?identity_token:token ->
  requests:batch_is_authorized_with_token_input_list ->
  policy_store_id:policy_store_id ->
  unit ->
  batch_is_authorized_with_token_input

val make_batch_is_authorized_input_item :
  ?context:context_definition ->
  ?resource:entity_identifier ->
  ?action:action_identifier ->
  ?principal:entity_identifier ->
  unit ->
  batch_is_authorized_input_item

val make_batch_is_authorized_output_item :
  errors:evaluation_error_list ->
  determining_policies:determining_policy_list ->
  decision:decision ->
  request:batch_is_authorized_input_item ->
  unit ->
  batch_is_authorized_output_item

val make_batch_is_authorized_output :
  results:batch_is_authorized_output_list -> unit -> batch_is_authorized_output

val make_batch_is_authorized_input :
  ?entities:entities_definition ->
  requests:batch_is_authorized_input_list ->
  policy_store_id:policy_store_id ->
  unit ->
  batch_is_authorized_input

val make_batch_get_policy_output_item :
  ?name:policy_name ->
  last_updated_date:timestamp_format ->
  created_date:timestamp_format ->
  definition:policy_definition_detail ->
  policy_type:policy_type ->
  policy_id:policy_id ->
  policy_store_id:policy_store_id ->
  unit ->
  batch_get_policy_output_item

val make_batch_get_policy_error_item :
  message:Smaws_Lib.Smithy_api.Types.string_ ->
  policy_id:Smaws_Lib.Smithy_api.Types.string_ ->
  policy_store_id:Smaws_Lib.Smithy_api.Types.string_ ->
  code:batch_get_policy_error_code ->
  unit ->
  batch_get_policy_error_item

val make_batch_get_policy_output :
  errors:batch_get_policy_error_list ->
  results:batch_get_policy_output_list ->
  unit ->
  batch_get_policy_output

val make_batch_get_policy_input_item :
  policy_id:policy_id -> policy_store_id:policy_store_id -> unit -> batch_get_policy_input_item

val make_batch_get_policy_input :
  requests:batch_get_policy_input_list -> unit -> batch_get_policy_input
(** {1:operations Operations} *)

module ListTagsForResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_tags_for_resource_input ->
    ( list_tags_for_resource_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_tags_for_resource_input ->
    ( list_tags_for_resource_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns the tags associated with the specified Amazon Verified Permissions resource. In \
   Verified Permissions, policy stores can be tagged."]

module TagResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `TooManyTagsException of too_many_tags_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    tag_resource_input ->
    ( tag_resource_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `TooManyTagsException of too_many_tags_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    tag_resource_input ->
    ( tag_resource_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `TooManyTagsException of too_many_tags_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Assigns one or more tags (key-value pairs) to the specified Amazon Verified Permissions \
   resource. Tags can help you organize and categorize your resources. You can also use them to \
   scope user permissions by granting a user permission to access or change only resources with \
   certain tag values. In Verified Permissions, policy stores can be tagged.\n\n\
  \ Tags don't have any semantic meaning to Amazon Web Services and are interpreted strictly as \
   strings of characters.\n\n\
  \ You can use the TagResource action with a resource that already has tags. If you specify a new \
   tag key, this tag is appended to the list of tags associated with the resource. If you specify \
   a tag key that is already associated with the resource, the new tag value that you specify \
   replaces the previous value for that tag.\n\n\
  \ You can associate as many as 50 tags with a resource."]

module UntagResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    untag_resource_input ->
    ( untag_resource_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    untag_resource_input ->
    ( untag_resource_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Removes one or more tags from the specified Amazon Verified Permissions resource. In Verified \
   Permissions, policy stores can be tagged."]

[@@@ocaml.text "{2:resource-policystore PolicyStore}"]

module BatchGetPolicy : sig
  val error_to_string : [ | Smaws_Lib.Protocols.AwsJson.error ] -> string

  val request :
    'http_type Smaws_Lib.Context.t ->
    batch_get_policy_input ->
    (batch_get_policy_output, [> Smaws_Lib.Protocols.AwsJson.error ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    batch_get_policy_input ->
    ( batch_get_policy_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Retrieves information about a group (batch) of policies.\n\n\
  \  The {!module-BatchGetPolicy} operation doesn't have its own IAM permission. To authorize this \
   operation for Amazon Web Services principals, include the permission \
   [verifiedpermissions:GetPolicy] in their IAM policies."]

module BatchIsAuthorized : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    batch_is_authorized_input ->
    ( batch_is_authorized_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    batch_is_authorized_input ->
    ( batch_is_authorized_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Makes a series of decisions about multiple authorization requests for one principal or \
   resource. Each request contains the equivalent content of an {!module-IsAuthorized} request: \
   principal, action, resource, and context. Either the [principal] or the [resource] parameter \
   must be identical across all requests. For example, Verified Permissions won't evaluate a pair \
   of requests where [bob] views [photo1] and [alice] views [photo2]. Authorization of [bob] to \
   view [photo1] and [photo2], or [bob] and [alice] to view [photo1], are valid batches. \n\n\
  \ The request is evaluated against all policies in the specified policy store that match the \
   entities that you declare. The result of the decisions is a series of [Allow] or [Deny] \
   responses, along with the IDs of the policies that produced each decision.\n\n\
  \ The {!Types.type-batch_is_authorized_input.entities} of a {!module-BatchIsAuthorized} API \
   request can contain up to 100 principals and up to 100 resources. The \
   {!Types.type-batch_is_authorized_input.requests} of a {!module-BatchIsAuthorized} API request \
   can contain up to 30 requests.\n\n\
  \  The {!module-BatchIsAuthorized} operation doesn't have its own IAM permission. To authorize \
   this operation for Amazon Web Services principals, include the permission \
   [verifiedpermissions:IsAuthorized] in their IAM policies."]

module BatchIsAuthorizedWithToken : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    batch_is_authorized_with_token_input ->
    ( batch_is_authorized_with_token_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    batch_is_authorized_with_token_input ->
    ( batch_is_authorized_with_token_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Makes a series of decisions about multiple authorization requests for one token. The principal \
   in this request comes from an external identity source in the form of an identity or access \
   token, formatted as a {{: https://wikipedia.org/wiki/JSON_Web_Token }JSON web token (JWT)}. The \
   information in the parameters can also define additional context that Verified Permissions can \
   include in the evaluations.\n\n\
  \ The request is evaluated against all policies in the specified policy store that match the \
   entities that you provide in the entities declaration and in the token. The result of the \
   decisions is a series of [Allow] or [Deny] responses, along with the IDs of the policies that \
   produced each decision.\n\n\
  \ The {!Types.type-batch_is_authorized_with_token_input.entities} of a \
   {!module-BatchIsAuthorizedWithToken} API request can contain up to 100 resources and up to 99 \
   user groups. The {!Types.type-batch_is_authorized_with_token_input.requests} of a \
   {!module-BatchIsAuthorizedWithToken} API request can contain up to 30 requests.\n\n\
  \  The {!module-BatchIsAuthorizedWithToken} operation doesn't have its own IAM permission. To \
   authorize this operation for Amazon Web Services principals, include the permission \
   [verifiedpermissions:IsAuthorizedWithToken] in their IAM policies."]

module CreatePolicyStore : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_policy_store_input ->
    ( create_policy_store_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConflictException of conflict_exception
      | `ServiceQuotaExceededException of service_quota_exceeded_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_policy_store_input ->
    ( create_policy_store_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConflictException of conflict_exception
      | `ServiceQuotaExceededException of service_quota_exceeded_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates a policy store. A policy store is a container for policy resources.\n\n\
  \  As of May 2026, Verified Permissions has aligned with Cedar and now supports multiple \
   namespaces.\n\n\
  \   Verified Permissions is {i  {{: https://wikipedia.org/wiki/Eventual_consistency }eventually \
   consistent} }. It can take a few seconds for a new or changed element to propagate through the \
   service and be visible in the results of other Verified Permissions operations."]

module DeletePolicyStore : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error | `InvalidStateException of invalid_state_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_policy_store_input ->
    ( delete_policy_store_output,
      [> Smaws_Lib.Protocols.AwsJson.error | `InvalidStateException of invalid_state_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_policy_store_input ->
    ( delete_policy_store_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error | `InvalidStateException of invalid_state_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes the specified policy store.\n\n\
  \ This operation is idempotent. If you specify a policy store that does not exist, the request \
   response will still return a successful HTTP 200 status code."]

module GetPolicyStore : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_policy_store_input ->
    ( get_policy_store_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_policy_store_input ->
    ( get_policy_store_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Retrieves details about a policy store."]

module GetSchema : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_schema_input ->
    ( get_schema_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_schema_input ->
    ( get_schema_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Retrieve the details for the specified schema in the specified policy store."]

module IsAuthorized : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    is_authorized_input ->
    ( is_authorized_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    is_authorized_input ->
    ( is_authorized_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Makes an authorization decision about a service request described in the parameters. The \
   information in the parameters can also define additional context that Verified Permissions can \
   include in the evaluation. The request is evaluated against all matching policies in the \
   specified policy store. The result of the decision is either [Allow] or [Deny], along with a \
   list of the policies that resulted in the decision."]

module IsAuthorizedWithToken : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    is_authorized_with_token_input ->
    ( is_authorized_with_token_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    is_authorized_with_token_input ->
    ( is_authorized_with_token_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Makes an authorization decision about a service request described in the parameters. The \
   principal in this request comes from an external identity source in the form of an identity \
   token formatted as a {{: https://wikipedia.org/wiki/JSON_Web_Token }JSON web token (JWT)}. The \
   information in the parameters can also define additional context that Verified Permissions can \
   include in the evaluation. The request is evaluated against all matching policies in the \
   specified policy store. The result of the decision is either [Allow] or [Deny], along with a \
   list of the policies that resulted in the decision.\n\n\
  \ Verified Permissions validates each token that is specified in a request by checking its \
   expiration date and its signature.\n\n\
  \  Tokens from an identity source user continue to be usable until they expire. Token revocation \
   and resource deletion have no effect on the validity of a token in your policy store"]

module ListPolicyStores : sig
  val error_to_string : [ | Smaws_Lib.Protocols.AwsJson.error ] -> string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_policy_stores_input ->
    (list_policy_stores_output, [> Smaws_Lib.Protocols.AwsJson.error ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_policy_stores_input ->
    ( list_policy_stores_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a paginated list of all policy stores in the calling Amazon Web Services account."]

module PutSchema : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    put_schema_input ->
    ( put_schema_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConflictException of conflict_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceQuotaExceededException of service_quota_exceeded_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    put_schema_input ->
    ( put_schema_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConflictException of conflict_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceQuotaExceededException of service_quota_exceeded_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates or updates the policy schema in the specified policy store. The schema is used to \
   validate any Cedar policies and policy templates submitted to the policy store. Any changes to \
   the schema validate only policies and templates submitted after the schema change. Existing \
   policies and templates are not re-evaluated against the changed schema. If you later update a \
   policy, then it is evaluated against the new schema at that time.\n\n\
  \  Verified Permissions is {i  {{: https://wikipedia.org/wiki/Eventual_consistency }eventually \
   consistent} }. It can take a few seconds for a new or changed element to propagate through the \
   service and be visible in the results of other Verified Permissions operations."]

module UpdatePolicyStore : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_policy_store_input ->
    ( update_policy_store_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConflictException of conflict_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_policy_store_input ->
    ( update_policy_store_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConflictException of conflict_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Modifies the validation setting for a policy store.\n\n\
  \  Verified Permissions is {i  {{: https://wikipedia.org/wiki/Eventual_consistency }eventually \
   consistent} }. It can take a few seconds for a new or changed element to propagate through the \
   service and be visible in the results of other Verified Permissions operations."]

[@@@ocaml.text "{2:resource-identitysource IdentitySource}"]

module CreateIdentitySource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_identity_source_input ->
    ( create_identity_source_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConflictException of conflict_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceQuotaExceededException of service_quota_exceeded_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_identity_source_input ->
    ( create_identity_source_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConflictException of conflict_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceQuotaExceededException of service_quota_exceeded_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Adds an identity source to a policy store\226\128\147an Amazon Cognito user pool or OpenID \
   Connect (OIDC) identity provider (IdP). \n\n\
  \ After you create an identity source, you can use the identities provided by the IdP as proxies \
   for the principal in authorization queries that use the {{: \
   https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_IsAuthorizedWithToken.html \
   }IsAuthorizedWithToken} or {{: \
   https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_BatchIsAuthorizedWithToken.html \
   }BatchIsAuthorizedWithToken} API operations. These identities take the form of tokens that \
   contain claims about the user, such as IDs, attributes and group memberships. Identity sources \
   provide identity (ID) tokens and access tokens. Verified Permissions derives information about \
   your user and session from token claims. Access tokens provide action [context] to your \
   policies, and ID tokens provide principal [Attributes].\n\n\
  \  Tokens from an identity source user continue to be usable until they expire. Token revocation \
   and resource deletion have no effect on the validity of a token in your policy store\n\n\
  \   To reference a user from this identity source in your Cedar policies, refer to the following \
   syntax examples.\n\n\
  \ \n\
   {ul {- Amazon Cognito user pool: [Namespace::\\[Entity type\\]::\\[User pool ID\\]|\\[user \
   principal attribute\\]], for example \
   [MyCorp::User::us-east-1_EXAMPLE|a1b2c3d4-5678-90ab-cdef-EXAMPLE11111].} {- OpenID Connect \
   (OIDC) provider: [Namespace::\\[Entity type\\]::\\[entityIdPrefix\\]|\\[user principal \
   attribute\\]], for example \
   [MyCorp::User::MyOIDCProvider|a1b2c3d4-5678-90ab-cdef-EXAMPLE22222].}}\n\
  \   Verified Permissions is {i  {{: https://wikipedia.org/wiki/Eventual_consistency }eventually \
   consistent} }. It can take a few seconds for a new or changed element to propagate through the \
   service and be visible in the results of other Verified Permissions operations."]

module DeleteIdentitySource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_identity_source_input ->
    ( delete_identity_source_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConflictException of conflict_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_identity_source_input ->
    ( delete_identity_source_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConflictException of conflict_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes an identity source that references an identity provider (IdP) such as Amazon Cognito. \
   After you delete the identity source, you can no longer use tokens for identities from that \
   identity source to represent principals in authorization queries made using {{: \
   https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_IsAuthorizedWithToken.html \
   }IsAuthorizedWithToken}. operations."]

module GetIdentitySource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_identity_source_input ->
    ( get_identity_source_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_identity_source_input ->
    ( get_identity_source_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Retrieves the details about the specified identity source."]

module ListIdentitySources : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_identity_sources_input ->
    ( list_identity_sources_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_identity_sources_input ->
    ( list_identity_sources_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a paginated list of all of the identity sources defined in the specified policy store."]

module UpdateIdentitySource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_identity_source_input ->
    ( update_identity_source_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConflictException of conflict_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_identity_source_input ->
    ( update_identity_source_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConflictException of conflict_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Updates the specified identity source to use a new identity provider (IdP), or to change the \
   mapping of identities from the IdP to a different principal entity type.\n\n\
  \  Verified Permissions is {i  {{: https://wikipedia.org/wiki/Eventual_consistency }eventually \
   consistent} }. It can take a few seconds for a new or changed element to propagate through the \
   service and be visible in the results of other Verified Permissions operations."]

[@@@ocaml.text "{2:resource-policy Policy}"]

module CreatePolicy : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_policy_input ->
    ( create_policy_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConflictException of conflict_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceQuotaExceededException of service_quota_exceeded_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_policy_input ->
    ( create_policy_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConflictException of conflict_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceQuotaExceededException of service_quota_exceeded_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates a Cedar policy and saves it in the specified policy store. You can create either a \
   static policy or a policy linked to a policy template.\n\n\
  \ \n\
   {ul {- To create a static policy, provide the Cedar policy text in the [StaticPolicy] section \
   of the {!Types.type-policy_definition}.} {- To create a policy that is dynamically linked to a \
   policy template, specify the policy template ID and the principal and resource to associate \
   with this policy in the [templateLinked] section of the {!Types.type-policy_definition}. If the \
   policy template is ever updated, any policies linked to the policy template automatically use \
   the updated template.}}\n\
  \  Creating a policy causes it to be validated against the schema in the policy store. If the \
   policy doesn't pass validation, the operation fails and the policy isn't stored.\n\n\
  \   Verified Permissions is {i  {{: https://wikipedia.org/wiki/Eventual_consistency }eventually \
   consistent} }. It can take a few seconds for a new or changed element to propagate through the \
   service and be visible in the results of other Verified Permissions operations."]

module DeletePolicy : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_policy_input ->
    ( delete_policy_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConflictException of conflict_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_policy_input ->
    ( delete_policy_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConflictException of conflict_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes the specified policy from the policy store.\n\n\
  \ This operation is idempotent; if you specify a policy that doesn't exist, the request response \
   returns a successful [HTTP 200] status code."]

module GetPolicy : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_policy_input ->
    ( get_policy_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_policy_input ->
    ( get_policy_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Retrieves information about the specified policy."]

module ListPolicies : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_policies_input ->
    ( list_policies_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_policies_input ->
    ( list_policies_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Returns a paginated list of all policies stored in the specified policy store."]

module UpdatePolicy : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_policy_input ->
    ( update_policy_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConflictException of conflict_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceQuotaExceededException of service_quota_exceeded_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_policy_input ->
    ( update_policy_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConflictException of conflict_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceQuotaExceededException of service_quota_exceeded_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Modifies a Cedar static policy in the specified policy store. You can change only certain \
   elements of the {{: \
   https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_UpdatePolicyInput.html#amazonverifiedpermissions-UpdatePolicy-request-UpdatePolicyDefinition \
   }UpdatePolicyDefinition} parameter. You can directly update only static policies. To change a \
   template-linked policy, you must update the template instead, using {{: \
   https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_UpdatePolicyTemplate.html \
   }UpdatePolicyTemplate}.\n\n\
  \  \n\
   {ul {- If policy validation is enabled in the policy store, then updating a static policy \
   causes Verified Permissions to validate the policy against the schema in the policy store. If \
   the updated static policy doesn't pass validation, the operation fails and the update isn't \
   stored.} {- When you edit a static policy, you can change only certain elements of a static \
   policy:\n\n\
  \ \n\
   {ul {- The action referenced by the policy.} {- A condition clause, such as when and unless.}}\n\
  \ You can't change these elements of a static policy: \n\n\
  \ \n\
   {ul {- Changing a policy from a static policy to a template-linked policy.} {- Changing the \
   effect of a static policy from permit or forbid.} {- The principal referenced by a static \
   policy.} {- The resource referenced by a static policy.}}} {- To update a template-linked \
   policy, you must update the template instead.}}\n\
  \   Verified Permissions is {i  {{: https://wikipedia.org/wiki/Eventual_consistency }eventually \
   consistent} }. It can take a few seconds for a new or changed element to propagate through the \
   service and be visible in the results of other Verified Permissions operations."]

[@@@ocaml.text "{2:resource-policytemplate PolicyTemplate}"]

module CreatePolicyTemplate : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_policy_template_input ->
    ( create_policy_template_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConflictException of conflict_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceQuotaExceededException of service_quota_exceeded_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_policy_template_input ->
    ( create_policy_template_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConflictException of conflict_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceQuotaExceededException of service_quota_exceeded_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates a policy template. A template can use placeholders for the principal and resource. A \
   template must be instantiated into a policy by associating it with specific principals and \
   resources to use for the placeholders. That instantiated policy can then be considered in \
   authorization decisions. The instantiated policy works identically to any other policy, except \
   that it is dynamically linked to the template. If the template changes, then any policies that \
   are linked to that template are immediately updated as well.\n\n\
  \  Verified Permissions is {i  {{: https://wikipedia.org/wiki/Eventual_consistency }eventually \
   consistent} }. It can take a few seconds for a new or changed element to propagate through the \
   service and be visible in the results of other Verified Permissions operations."]

module DeletePolicyTemplate : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_policy_template_input ->
    ( delete_policy_template_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConflictException of conflict_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_policy_template_input ->
    ( delete_policy_template_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConflictException of conflict_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes the specified policy template from the policy store.\n\n\
  \  This operation also deletes any policies that were created from the specified policy \
   template. Those policies are immediately removed from all future API responses, and are \
   asynchronously deleted from the policy store."]

module GetPolicyTemplate : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_policy_template_input ->
    ( get_policy_template_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_policy_template_input ->
    ( get_policy_template_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Retrieve the details for the specified policy template in the specified policy store."]

module ListPolicyTemplates : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_policy_templates_input ->
    ( list_policy_templates_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_policy_templates_input ->
    ( list_policy_templates_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Returns a paginated list of all policy templates in the specified policy store."]

module UpdatePolicyTemplate : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_policy_template_input ->
    ( update_policy_template_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConflictException of conflict_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_policy_template_input ->
    ( update_policy_template_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConflictException of conflict_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Updates the specified policy template. You can update only the description and the some \
   elements of the {{: \
   https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_UpdatePolicyTemplate.html#amazonverifiedpermissions-UpdatePolicyTemplate-request-policyBody \
   }policyBody}. \n\n\
  \  Changes you make to the policy template content are immediately (within the constraints of \
   eventual consistency) reflected in authorization decisions that involve all template-linked \
   policies instantiated from this template.\n\n\
  \   Verified Permissions is {i  {{: https://wikipedia.org/wiki/Eventual_consistency }eventually \
   consistent} }. It can take a few seconds for a new or changed element to propagate through the \
   service and be visible in the results of other Verified Permissions operations."]

[@@@ocaml.text "{2:resource-policystorealias PolicyStoreAlias}"]

module CreatePolicyStoreAlias : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_policy_store_alias_input ->
    ( create_policy_store_alias_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConflictException of conflict_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceQuotaExceededException of service_quota_exceeded_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_policy_store_alias_input ->
    ( create_policy_store_alias_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConflictException of conflict_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceQuotaExceededException of service_quota_exceeded_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates a policy store alias for the specified policy store. A policy store alias is an \
   alternative identifier that you can use to reference a policy store in API operations.\n\n\
  \ This operation is idempotent. If multiple CreatePolicyStoreAlias requests are made where the \
   {!Types.type-create_policy_store_alias_input.alias_name} and \
   {!Types.type-create_policy_store_alias_input.policy_store_id} fields are the same between the \
   requests, subsequent requests will be ignored. For each duplicate CreatePolicyStoreAlias \
   request, a Success response will be returned and a new policy store alias will not be created.\n\n\
  \  Verified Permissions is {i  {{: https://wikipedia.org/wiki/Eventual_consistency }eventually \
   consistent} }. It can take a few seconds for a new or changed element to propagate through the \
   service and be visible in the results of other Verified Permissions operations."]

module DeletePolicyStoreAlias : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error | `InvalidStateException of invalid_state_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_policy_store_alias_input ->
    ( delete_policy_store_alias_output,
      [> Smaws_Lib.Protocols.AwsJson.error | `InvalidStateException of invalid_state_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_policy_store_alias_input ->
    ( delete_policy_store_alias_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error | `InvalidStateException of invalid_state_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes the specified policy store alias.\n\n\
  \ This operation is idempotent. If you specify a policy store alias that does not exist, the \
   request response will still return a successful HTTP 200 status code.\n\n\
  \ By default, when a policy store alias is deleted, it enters the [PendingDeletion] state. When \
   a policy store alias is in the [PendingDeletion] state, new policy store aliases cannot be \
   created with the same name. If the policy store alias is used in an API that has a \
   [policyStoreId] field, the operation will fail with a [ResourceNotFound] exception.\n\n\
  \ To immediately delete a policy store alias and bypass the [PendingDeletion] state, set the \
   {!Types.type-delete_policy_store_alias_input.deletion_mode} parameter to [HardDelete].\n\n\
  \  Verified Permissions is eventually consistent. If you hard delete a policy store alias and \
   then immediately recreate it to be associated with a different policy store, requests that \
   reference this alias may continue to be evaluated against the previously associated policy \
   store for a short period of time."]

module GetPolicyStoreAlias : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_policy_store_alias_input ->
    ( get_policy_store_alias_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_policy_store_alias_input ->
    ( get_policy_store_alias_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Retrieves details about the specified policy store alias."]

(** {1:serialization Serialization and Deserialization} *)
module ListPolicyStoreAliases : sig
  val error_to_string : [ | Smaws_Lib.Protocols.AwsJson.error ] -> string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_policy_store_aliases_input ->
    (list_policy_store_aliases_output, [> Smaws_Lib.Protocols.AwsJson.error ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_policy_store_aliases_input ->
    ( list_policy_store_aliases_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a paginated list of all policy store aliases in the calling Amazon Web Services account."]

module Json_serializers = Json_serializers
module Json_deserializers = Json_deserializers
