(** KMS client library built on EIO. *)

open Types

(** {1:types Types} *)

module Types = Types

(** {1:builders Builders} *)

val make_xks_proxy_configuration_type :
  ?vpc_endpoint_service_owner:account_id_type ->
  ?vpc_endpoint_service_name:xks_proxy_vpc_endpoint_service_name_type ->
  ?uri_path:xks_proxy_uri_path_type ->
  ?uri_endpoint:xks_proxy_uri_endpoint_type ->
  ?access_key_id:xks_proxy_authentication_access_key_id_type ->
  ?connectivity:xks_proxy_connectivity_type ->
  unit ->
  xks_proxy_configuration_type

val make_xks_proxy_authentication_credential_type :
  raw_secret_access_key:xks_proxy_authentication_raw_secret_access_key_type ->
  access_key_id:xks_proxy_authentication_access_key_id_type ->
  unit ->
  xks_proxy_authentication_credential_type

val make_xks_key_configuration_type : ?id:xks_key_id_type -> unit -> xks_key_configuration_type

val make_verify_response :
  ?signing_algorithm:signing_algorithm_spec ->
  ?signature_valid:boolean_type ->
  ?key_id:key_id_type ->
  unit ->
  verify_response

val make_verify_request :
  ?dry_run:nullable_boolean_type ->
  ?grant_tokens:grant_token_list ->
  ?message_type:message_type ->
  signing_algorithm:signing_algorithm_spec ->
  signature:ciphertext_type ->
  message:plaintext_type ->
  key_id:key_id_type ->
  unit ->
  verify_request

val make_verify_mac_response :
  ?mac_algorithm:mac_algorithm_spec ->
  ?mac_valid:boolean_type ->
  ?key_id:key_id_type ->
  unit ->
  verify_mac_response

val make_verify_mac_request :
  ?dry_run:nullable_boolean_type ->
  ?grant_tokens:grant_token_list ->
  mac:ciphertext_type ->
  mac_algorithm:mac_algorithm_spec ->
  key_id:key_id_type ->
  message:plaintext_type ->
  unit ->
  verify_mac_request

val make_update_primary_region_request :
  primary_region:region_type -> key_id:key_id_type -> unit -> update_primary_region_request

val make_update_key_description_request :
  description:description_type -> key_id:key_id_type -> unit -> update_key_description_request

val make_update_custom_key_store_response : unit -> unit

val make_update_custom_key_store_request :
  ?xks_proxy_connectivity:xks_proxy_connectivity_type ->
  ?xks_proxy_authentication_credential:xks_proxy_authentication_credential_type ->
  ?xks_proxy_vpc_endpoint_service_owner:account_id_type ->
  ?xks_proxy_vpc_endpoint_service_name:xks_proxy_vpc_endpoint_service_name_type ->
  ?xks_proxy_uri_path:xks_proxy_uri_path_type ->
  ?xks_proxy_uri_endpoint:xks_proxy_uri_endpoint_type ->
  ?cloud_hsm_cluster_id:cloud_hsm_cluster_id_type ->
  ?key_store_password:key_store_password_type ->
  ?new_custom_key_store_name:custom_key_store_name_type ->
  custom_key_store_id:custom_key_store_id_type ->
  unit ->
  update_custom_key_store_request

val make_update_alias_request :
  target_key_id:key_id_type -> alias_name:alias_name_type -> unit -> update_alias_request

val make_untag_resource_request :
  tag_keys:tag_key_list -> key_id:key_id_type -> unit -> untag_resource_request

val make_tag : tag_value:tag_value_type -> tag_key:tag_key_type -> unit -> tag
val make_tag_resource_request : tags:tag_list -> key_id:key_id_type -> unit -> tag_resource_request

val make_sign_response :
  ?signing_algorithm:signing_algorithm_spec ->
  ?signature:ciphertext_type ->
  ?key_id:key_id_type ->
  unit ->
  sign_response

val make_sign_request :
  ?dry_run:nullable_boolean_type ->
  ?grant_tokens:grant_token_list ->
  ?message_type:message_type ->
  signing_algorithm:signing_algorithm_spec ->
  message:plaintext_type ->
  key_id:key_id_type ->
  unit ->
  sign_request

val make_schedule_key_deletion_response :
  ?pending_window_in_days:pending_window_in_days_type ->
  ?key_state:key_state ->
  ?deletion_date:date_type ->
  ?key_id:key_id_type ->
  unit ->
  schedule_key_deletion_response

val make_schedule_key_deletion_request :
  ?pending_window_in_days:pending_window_in_days_type ->
  key_id:key_id_type ->
  unit ->
  schedule_key_deletion_request

val make_rotate_key_on_demand_response :
  ?key_id:key_id_type -> unit -> rotate_key_on_demand_response

val make_rotate_key_on_demand_request : key_id:key_id_type -> unit -> rotate_key_on_demand_request

val make_revoke_grant_request :
  ?dry_run:nullable_boolean_type ->
  grant_id:grant_id_type ->
  key_id:key_id_type ->
  unit ->
  revoke_grant_request

val make_retire_grant_request :
  ?dry_run:nullable_boolean_type ->
  ?grant_id:grant_id_type ->
  ?key_id:key_id_type ->
  ?grant_token:grant_token_type ->
  unit ->
  retire_grant_request

val make_multi_region_key : ?region:region_type -> ?arn:arn_type -> unit -> multi_region_key

val make_multi_region_configuration :
  ?replica_keys:multi_region_key_list ->
  ?primary_key:multi_region_key ->
  ?multi_region_key_type:multi_region_key_type ->
  unit ->
  multi_region_configuration

val make_key_metadata :
  ?current_key_material_id:backing_key_id_type ->
  ?xks_key_configuration:xks_key_configuration_type ->
  ?mac_algorithms:mac_algorithm_spec_list ->
  ?pending_deletion_window_in_days:pending_window_in_days_type ->
  ?multi_region_configuration:multi_region_configuration ->
  ?multi_region:nullable_boolean_type ->
  ?key_agreement_algorithms:key_agreement_algorithm_spec_list ->
  ?signing_algorithms:signing_algorithm_spec_list ->
  ?encryption_algorithms:encryption_algorithm_spec_list ->
  ?key_spec:key_spec ->
  ?customer_master_key_spec:customer_master_key_spec ->
  ?key_manager:key_manager_type ->
  ?expiration_model:expiration_model_type ->
  ?cloud_hsm_cluster_id:cloud_hsm_cluster_id_type ->
  ?custom_key_store_id:custom_key_store_id_type ->
  ?origin:origin_type ->
  ?valid_to:date_type ->
  ?deletion_date:date_type ->
  ?key_state:key_state ->
  ?key_usage:key_usage_type ->
  ?description:description_type ->
  ?enabled:boolean_type ->
  ?creation_date:date_type ->
  ?arn:arn_type ->
  ?aws_account_id:aws_account_id_type ->
  key_id:key_id_type ->
  unit ->
  key_metadata

val make_replicate_key_response :
  ?replica_tags:tag_list ->
  ?replica_policy:policy_type ->
  ?replica_key_metadata:key_metadata ->
  unit ->
  replicate_key_response

val make_replicate_key_request :
  ?tags:tag_list ->
  ?description:description_type ->
  ?bypass_policy_lockout_safety_check:boolean_type ->
  ?policy:policy_type ->
  replica_region:region_type ->
  key_id:key_id_type ->
  unit ->
  replicate_key_request

val make_re_encrypt_response :
  ?destination_key_material_id:backing_key_id_type ->
  ?source_key_material_id:backing_key_id_type ->
  ?destination_encryption_algorithm:encryption_algorithm_spec ->
  ?source_encryption_algorithm:encryption_algorithm_spec ->
  ?key_id:key_id_type ->
  ?source_key_id:key_id_type ->
  ?ciphertext_blob:ciphertext_type ->
  unit ->
  re_encrypt_response

val make_re_encrypt_request :
  ?dry_run_modifiers:dry_run_modifier_list ->
  ?dry_run:nullable_boolean_type ->
  ?grant_tokens:grant_token_list ->
  ?destination_encryption_algorithm:encryption_algorithm_spec ->
  ?source_encryption_algorithm:encryption_algorithm_spec ->
  ?destination_encryption_context:encryption_context_type ->
  ?source_key_id:key_id_type ->
  ?source_encryption_context:encryption_context_type ->
  ?ciphertext_blob:ciphertext_type ->
  destination_key_id:key_id_type ->
  unit ->
  re_encrypt_request

val make_put_key_policy_request :
  ?bypass_policy_lockout_safety_check:boolean_type ->
  ?policy_name:policy_name_type ->
  policy:policy_type ->
  key_id:key_id_type ->
  unit ->
  put_key_policy_request

val make_grant_constraints :
  ?source_arn:grant_constraint_source_arn_type ->
  ?encryption_context_equals:encryption_context_type ->
  ?encryption_context_subset:encryption_context_type ->
  unit ->
  grant_constraints

val make_grant_list_entry :
  ?retiring_service_principal:service_principal_type ->
  ?grantee_service_principal:service_principal_type ->
  ?constraints:grant_constraints ->
  ?operations:grant_operation_list ->
  ?issuing_account:principal_id_type ->
  ?retiring_principal:principal_id_type ->
  ?grantee_principal:principal_id_type ->
  ?creation_date:date_type ->
  ?name:grant_name_type ->
  ?grant_id:grant_id_type ->
  ?key_id:key_id_type ->
  unit ->
  grant_list_entry

val make_list_grants_response :
  ?truncated:boolean_type ->
  ?next_marker:marker_type ->
  ?grants:grant_list ->
  unit ->
  list_grants_response

val make_list_retirable_grants_request :
  ?retiring_service_principal:service_principal_type ->
  ?retiring_principal:principal_id_type ->
  ?marker:marker_type ->
  ?limit:limit_type ->
  unit ->
  list_retirable_grants_request

val make_list_resource_tags_response :
  ?truncated:boolean_type ->
  ?next_marker:marker_type ->
  ?tags:tag_list ->
  unit ->
  list_resource_tags_response

val make_list_resource_tags_request :
  ?marker:marker_type ->
  ?limit:limit_type ->
  key_id:key_id_type ->
  unit ->
  list_resource_tags_request

val make_key_list_entry : ?key_arn:arn_type -> ?key_id:key_id_type -> unit -> key_list_entry

val make_list_keys_response :
  ?truncated:boolean_type ->
  ?next_marker:marker_type ->
  ?keys:key_list ->
  unit ->
  list_keys_response

val make_list_keys_request : ?marker:marker_type -> ?limit:limit_type -> unit -> list_keys_request

val make_rotations_list_entry :
  ?rotation_type:rotation_type ->
  ?rotation_date:date_type ->
  ?valid_to:date_type ->
  ?expiration_model:expiration_model_type ->
  ?key_material_state:key_material_state ->
  ?import_state:import_state ->
  ?key_material_description:key_material_description_type ->
  ?key_material_id:backing_key_id_type ->
  ?key_id:key_id_type ->
  unit ->
  rotations_list_entry

val make_list_key_rotations_response :
  ?truncated:boolean_type ->
  ?next_marker:marker_type ->
  ?rotations:rotations_list ->
  unit ->
  list_key_rotations_response

val make_list_key_rotations_request :
  ?marker:marker_type ->
  ?limit:limit_type ->
  ?include_key_material:include_key_material ->
  key_id:key_id_type ->
  unit ->
  list_key_rotations_request

val make_list_key_policies_response :
  ?truncated:boolean_type ->
  ?next_marker:marker_type ->
  ?policy_names:policy_name_list ->
  unit ->
  list_key_policies_response

val make_list_key_policies_request :
  ?marker:marker_type ->
  ?limit:limit_type ->
  key_id:key_id_type ->
  unit ->
  list_key_policies_request

val make_list_grants_request :
  ?grantee_service_principal:service_principal_type ->
  ?grantee_principal:principal_id_type ->
  ?grant_id:grant_id_type ->
  ?marker:marker_type ->
  ?limit:limit_type ->
  key_id:key_id_type ->
  unit ->
  list_grants_request

val make_alias_list_entry :
  ?last_updated_date:date_type ->
  ?creation_date:date_type ->
  ?target_key_id:key_id_type ->
  ?alias_arn:arn_type ->
  ?alias_name:alias_name_type ->
  unit ->
  alias_list_entry

val make_list_aliases_response :
  ?truncated:boolean_type ->
  ?next_marker:marker_type ->
  ?aliases:alias_list ->
  unit ->
  list_aliases_response

val make_list_aliases_request :
  ?marker:marker_type -> ?limit:limit_type -> ?key_id:key_id_type -> unit -> list_aliases_request

val make_import_key_material_response :
  ?key_material_id:backing_key_id_type ->
  ?key_id:key_id_type ->
  unit ->
  import_key_material_response

val make_import_key_material_request :
  ?key_material_id:backing_key_id_type ->
  ?key_material_description:key_material_description_type ->
  ?import_type:import_type ->
  ?expiration_model:expiration_model_type ->
  ?valid_to:date_type ->
  encrypted_key_material:ciphertext_type ->
  import_token:ciphertext_type ->
  key_id:key_id_type ->
  unit ->
  import_key_material_request

val make_get_public_key_response :
  ?key_agreement_algorithms:key_agreement_algorithm_spec_list ->
  ?signing_algorithms:signing_algorithm_spec_list ->
  ?encryption_algorithms:encryption_algorithm_spec_list ->
  ?key_usage:key_usage_type ->
  ?key_spec:key_spec ->
  ?customer_master_key_spec:customer_master_key_spec ->
  ?public_key:public_key_type ->
  ?key_id:key_id_type ->
  unit ->
  get_public_key_response

val make_get_public_key_request :
  ?grant_tokens:grant_token_list -> key_id:key_id_type -> unit -> get_public_key_request

val make_get_parameters_for_import_response :
  ?parameters_valid_to:date_type ->
  ?public_key:plaintext_type ->
  ?import_token:ciphertext_type ->
  ?key_id:key_id_type ->
  unit ->
  get_parameters_for_import_response

val make_get_parameters_for_import_request :
  wrapping_key_spec:wrapping_key_spec ->
  wrapping_algorithm:algorithm_spec ->
  key_id:key_id_type ->
  unit ->
  get_parameters_for_import_request

val make_get_key_rotation_status_response :
  ?on_demand_rotation_start_date:date_type ->
  ?next_rotation_date:date_type ->
  ?rotation_period_in_days:rotation_period_in_days_type ->
  ?key_id:key_id_type ->
  ?key_rotation_enabled:boolean_type ->
  unit ->
  get_key_rotation_status_response

val make_get_key_rotation_status_request :
  key_id:key_id_type -> unit -> get_key_rotation_status_request

val make_get_key_policy_response :
  ?policy_name:policy_name_type -> ?policy:policy_type -> unit -> get_key_policy_response

val make_get_key_policy_request :
  ?policy_name:policy_name_type -> key_id:key_id_type -> unit -> get_key_policy_request

val make_key_last_usage_data :
  ?kms_request_id:kms_request_id_type ->
  ?cloud_trail_event_id:cloud_trail_event_id_type ->
  ?timestamp:date_type ->
  ?operation:key_last_usage_tracking_operation ->
  unit ->
  key_last_usage_data

val make_get_key_last_usage_response :
  ?key_creation_date:date_type ->
  ?tracking_start_date:date_type ->
  ?key_last_usage:key_last_usage_data ->
  ?key_id:key_id_type ->
  unit ->
  get_key_last_usage_response

val make_get_key_last_usage_request : key_id:key_id_type -> unit -> get_key_last_usage_request

val make_generate_random_response :
  ?ciphertext_for_recipient:ciphertext_type ->
  ?plaintext:plaintext_type ->
  unit ->
  generate_random_response

val make_recipient_info :
  ?attestation_document:attestation_document_type ->
  ?key_encryption_algorithm:key_encryption_mechanism ->
  unit ->
  recipient_info

val make_generate_random_request :
  ?recipient:recipient_info ->
  ?custom_key_store_id:custom_key_store_id_type ->
  ?number_of_bytes:number_of_bytes_type ->
  unit ->
  generate_random_request

val make_generate_mac_response :
  ?key_id:key_id_type ->
  ?mac_algorithm:mac_algorithm_spec ->
  ?mac:ciphertext_type ->
  unit ->
  generate_mac_response

val make_generate_mac_request :
  ?dry_run:nullable_boolean_type ->
  ?grant_tokens:grant_token_list ->
  mac_algorithm:mac_algorithm_spec ->
  key_id:key_id_type ->
  message:plaintext_type ->
  unit ->
  generate_mac_request

val make_generate_data_key_without_plaintext_response :
  ?key_material_id:backing_key_id_type ->
  ?key_id:key_id_type ->
  ?ciphertext_blob:ciphertext_type ->
  unit ->
  generate_data_key_without_plaintext_response

val make_generate_data_key_without_plaintext_request :
  ?dry_run:nullable_boolean_type ->
  ?grant_tokens:grant_token_list ->
  ?number_of_bytes:number_of_bytes_type ->
  ?key_spec:data_key_spec ->
  ?encryption_context:encryption_context_type ->
  key_id:key_id_type ->
  unit ->
  generate_data_key_without_plaintext_request

val make_generate_data_key_pair_without_plaintext_response :
  ?key_material_id:backing_key_id_type ->
  ?key_pair_spec:data_key_pair_spec ->
  ?key_id:key_id_type ->
  ?public_key:public_key_type ->
  ?private_key_ciphertext_blob:ciphertext_type ->
  unit ->
  generate_data_key_pair_without_plaintext_response

val make_generate_data_key_pair_without_plaintext_request :
  ?dry_run:nullable_boolean_type ->
  ?grant_tokens:grant_token_list ->
  ?encryption_context:encryption_context_type ->
  key_pair_spec:data_key_pair_spec ->
  key_id:key_id_type ->
  unit ->
  generate_data_key_pair_without_plaintext_request

val make_generate_data_key_pair_response :
  ?key_material_id:backing_key_id_type ->
  ?ciphertext_for_recipient:ciphertext_type ->
  ?key_pair_spec:data_key_pair_spec ->
  ?key_id:key_id_type ->
  ?public_key:public_key_type ->
  ?private_key_plaintext:plaintext_type ->
  ?private_key_ciphertext_blob:ciphertext_type ->
  unit ->
  generate_data_key_pair_response

val make_generate_data_key_pair_request :
  ?dry_run:nullable_boolean_type ->
  ?recipient:recipient_info ->
  ?grant_tokens:grant_token_list ->
  ?encryption_context:encryption_context_type ->
  key_pair_spec:data_key_pair_spec ->
  key_id:key_id_type ->
  unit ->
  generate_data_key_pair_request

val make_generate_data_key_response :
  ?key_material_id:backing_key_id_type ->
  ?ciphertext_for_recipient:ciphertext_type ->
  ?key_id:key_id_type ->
  ?plaintext:plaintext_type ->
  ?ciphertext_blob:ciphertext_type ->
  unit ->
  generate_data_key_response

val make_generate_data_key_request :
  ?dry_run:nullable_boolean_type ->
  ?recipient:recipient_info ->
  ?grant_tokens:grant_token_list ->
  ?key_spec:data_key_spec ->
  ?number_of_bytes:number_of_bytes_type ->
  ?encryption_context:encryption_context_type ->
  key_id:key_id_type ->
  unit ->
  generate_data_key_request

val make_encrypt_response :
  ?encryption_algorithm:encryption_algorithm_spec ->
  ?key_id:key_id_type ->
  ?ciphertext_blob:ciphertext_type ->
  unit ->
  encrypt_response

val make_encrypt_request :
  ?dry_run:nullable_boolean_type ->
  ?encryption_algorithm:encryption_algorithm_spec ->
  ?grant_tokens:grant_token_list ->
  ?encryption_context:encryption_context_type ->
  plaintext:plaintext_type ->
  key_id:key_id_type ->
  unit ->
  encrypt_request

val make_enable_key_rotation_request :
  ?rotation_period_in_days:rotation_period_in_days_type ->
  key_id:key_id_type ->
  unit ->
  enable_key_rotation_request

val make_enable_key_request : key_id:key_id_type -> unit -> enable_key_request
val make_disconnect_custom_key_store_response : unit -> unit

val make_disconnect_custom_key_store_request :
  custom_key_store_id:custom_key_store_id_type -> unit -> disconnect_custom_key_store_request

val make_disable_key_rotation_request : key_id:key_id_type -> unit -> disable_key_rotation_request
val make_disable_key_request : key_id:key_id_type -> unit -> disable_key_request
val make_describe_key_response : ?key_metadata:key_metadata -> unit -> describe_key_response

val make_describe_key_request :
  ?grant_tokens:grant_token_list -> key_id:key_id_type -> unit -> describe_key_request

val make_custom_key_stores_list_entry :
  ?xks_proxy_configuration:xks_proxy_configuration_type ->
  ?custom_key_store_type:custom_key_store_type ->
  ?creation_date:date_type ->
  ?connection_error_code:connection_error_code_type ->
  ?connection_state:connection_state_type ->
  ?trust_anchor_certificate:trust_anchor_certificate_type ->
  ?cloud_hsm_cluster_id:cloud_hsm_cluster_id_type ->
  ?custom_key_store_name:custom_key_store_name_type ->
  ?custom_key_store_id:custom_key_store_id_type ->
  unit ->
  custom_key_stores_list_entry

val make_describe_custom_key_stores_response :
  ?truncated:boolean_type ->
  ?next_marker:marker_type ->
  ?custom_key_stores:custom_key_stores_list ->
  unit ->
  describe_custom_key_stores_response

val make_describe_custom_key_stores_request :
  ?marker:marker_type ->
  ?limit:limit_type ->
  ?custom_key_store_name:custom_key_store_name_type ->
  ?custom_key_store_id:custom_key_store_id_type ->
  unit ->
  describe_custom_key_stores_request

val make_derive_shared_secret_response :
  ?key_origin:origin_type ->
  ?key_agreement_algorithm:key_agreement_algorithm_spec ->
  ?ciphertext_for_recipient:ciphertext_type ->
  ?shared_secret:plaintext_type ->
  ?key_id:key_id_type ->
  unit ->
  derive_shared_secret_response

val make_derive_shared_secret_request :
  ?recipient:recipient_info ->
  ?dry_run:nullable_boolean_type ->
  ?grant_tokens:grant_token_list ->
  public_key:public_key_type ->
  key_agreement_algorithm:key_agreement_algorithm_spec ->
  key_id:key_id_type ->
  unit ->
  derive_shared_secret_request

val make_delete_imported_key_material_response :
  ?key_material_id:backing_key_id_response_type ->
  ?key_id:key_id_type ->
  unit ->
  delete_imported_key_material_response

val make_delete_imported_key_material_request :
  ?key_material_id:backing_key_id_type ->
  key_id:key_id_type ->
  unit ->
  delete_imported_key_material_request

val make_delete_custom_key_store_response : unit -> unit

val make_delete_custom_key_store_request :
  custom_key_store_id:custom_key_store_id_type -> unit -> delete_custom_key_store_request

val make_delete_alias_request : alias_name:alias_name_type -> unit -> delete_alias_request

val make_decrypt_response :
  ?key_material_id:backing_key_id_type ->
  ?ciphertext_for_recipient:ciphertext_type ->
  ?encryption_algorithm:encryption_algorithm_spec ->
  ?plaintext:plaintext_type ->
  ?key_id:key_id_type ->
  unit ->
  decrypt_response

val make_decrypt_request :
  ?dry_run_modifiers:dry_run_modifier_list ->
  ?dry_run:nullable_boolean_type ->
  ?recipient:recipient_info ->
  ?encryption_algorithm:encryption_algorithm_spec ->
  ?key_id:key_id_type ->
  ?grant_tokens:grant_token_list ->
  ?encryption_context:encryption_context_type ->
  ?ciphertext_blob:ciphertext_type ->
  unit ->
  decrypt_request

val make_create_key_response : ?key_metadata:key_metadata -> unit -> create_key_response

val make_create_key_request :
  ?xks_key_id:xks_key_id_type ->
  ?multi_region:nullable_boolean_type ->
  ?tags:tag_list ->
  ?bypass_policy_lockout_safety_check:boolean_type ->
  ?custom_key_store_id:custom_key_store_id_type ->
  ?origin:origin_type ->
  ?key_spec:key_spec ->
  ?customer_master_key_spec:customer_master_key_spec ->
  ?key_usage:key_usage_type ->
  ?description:description_type ->
  ?policy:policy_type ->
  unit ->
  create_key_request

val make_create_grant_response :
  ?grant_id:grant_id_type -> ?grant_token:grant_token_type -> unit -> create_grant_response

val make_create_grant_request :
  ?retiring_service_principal:service_principal_type ->
  ?grantee_service_principal:service_principal_type ->
  ?dry_run:nullable_boolean_type ->
  ?name:grant_name_type ->
  ?grant_tokens:grant_token_list ->
  ?constraints:grant_constraints ->
  ?retiring_principal:principal_id_type ->
  ?grantee_principal:principal_id_type ->
  operations:grant_operation_list ->
  key_id:key_id_type ->
  unit ->
  create_grant_request

val make_create_custom_key_store_response :
  ?custom_key_store_id:custom_key_store_id_type -> unit -> create_custom_key_store_response

val make_create_custom_key_store_request :
  ?xks_proxy_connectivity:xks_proxy_connectivity_type ->
  ?xks_proxy_authentication_credential:xks_proxy_authentication_credential_type ->
  ?xks_proxy_vpc_endpoint_service_owner:account_id_type ->
  ?xks_proxy_vpc_endpoint_service_name:xks_proxy_vpc_endpoint_service_name_type ->
  ?xks_proxy_uri_path:xks_proxy_uri_path_type ->
  ?xks_proxy_uri_endpoint:xks_proxy_uri_endpoint_type ->
  ?custom_key_store_type:custom_key_store_type ->
  ?key_store_password:key_store_password_type ->
  ?trust_anchor_certificate:trust_anchor_certificate_type ->
  ?cloud_hsm_cluster_id:cloud_hsm_cluster_id_type ->
  custom_key_store_name:custom_key_store_name_type ->
  unit ->
  create_custom_key_store_request

val make_create_alias_request :
  target_key_id:key_id_type -> alias_name:alias_name_type -> unit -> create_alias_request

val make_connect_custom_key_store_response : unit -> unit

val make_connect_custom_key_store_request :
  custom_key_store_id:custom_key_store_id_type -> unit -> connect_custom_key_store_request

val make_cancel_key_deletion_response : ?key_id:key_id_type -> unit -> cancel_key_deletion_response

val make_cancel_key_deletion_request : key_id:key_id_type -> unit -> cancel_key_deletion_request
(** {1:operations Operations} *)

module CancelKeyDeletion : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DependencyTimeoutException of dependency_timeout_exception
    | `InvalidArnException of invalid_arn_exception
    | `KMSInternalException of kms_internal_exception
    | `KMSInvalidStateException of kms_invalid_state_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    cancel_key_deletion_request ->
    ( cancel_key_deletion_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `InvalidArnException of invalid_arn_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    cancel_key_deletion_request ->
    ( cancel_key_deletion_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `InvalidArnException of invalid_arn_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Cancels the deletion of a KMS key. When this operation succeeds, the key state of the KMS key \
   is [Disabled]. To enable the KMS key, use [EnableKey]. \n\n\
  \ For more information about scheduling and canceling deletion of a KMS key, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/deleting-keys.html}Deleting KMS keys} \
   in the {i Key Management Service Developer Guide}.\n\
  \ \n\
  \  The KMS key that you use for this operation must be in a compatible key state. For details, \
   see {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html}Key states of KMS \
   keys} in the {i Key Management Service Developer Guide}.\n\
  \  \n\
  \    {b Cross-account use}: No. You cannot perform this operation on a KMS key in a different \
   Amazon Web Services account.\n\
  \   \n\
  \     {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:CancelKeyDeletion} \
   (key policy)\n\
  \    \n\
  \      {b Related operations}: [ScheduleKeyDeletion] \n\
  \     \n\
  \       {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \      "]

module ConnectCustomKeyStore : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CloudHsmClusterInvalidConfigurationException of
      cloud_hsm_cluster_invalid_configuration_exception
    | `CloudHsmClusterNotActiveException of cloud_hsm_cluster_not_active_exception
    | `CustomKeyStoreInvalidStateException of custom_key_store_invalid_state_exception
    | `CustomKeyStoreNotFoundException of custom_key_store_not_found_exception
    | `KMSInternalException of kms_internal_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    connect_custom_key_store_request ->
    ( connect_custom_key_store_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `CloudHsmClusterInvalidConfigurationException of
        cloud_hsm_cluster_invalid_configuration_exception
      | `CloudHsmClusterNotActiveException of cloud_hsm_cluster_not_active_exception
      | `CustomKeyStoreInvalidStateException of custom_key_store_invalid_state_exception
      | `CustomKeyStoreNotFoundException of custom_key_store_not_found_exception
      | `KMSInternalException of kms_internal_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    connect_custom_key_store_request ->
    ( connect_custom_key_store_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `CloudHsmClusterInvalidConfigurationException of
        cloud_hsm_cluster_invalid_configuration_exception
      | `CloudHsmClusterNotActiveException of cloud_hsm_cluster_not_active_exception
      | `CustomKeyStoreInvalidStateException of custom_key_store_invalid_state_exception
      | `CustomKeyStoreNotFoundException of custom_key_store_not_found_exception
      | `KMSInternalException of kms_internal_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Connects or reconnects a \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-store-overview.html}custom key \
   store} to its backing key store. For an CloudHSM key store, [ConnectCustomKeyStore] connects \
   the key store to its associated CloudHSM cluster. For an external key store, \
   [ConnectCustomKeyStore] connects the key store to the external key store proxy that \
   communicates with your external key manager.\n\n\
  \ The custom key store must be connected before you can create KMS keys in the key store or use \
   the KMS keys it contains. You can disconnect and reconnect a custom key store at any time.\n\
  \ \n\
  \  The connection process for a custom key store can take an extended amount of time to \
   complete. This operation starts the connection process, but it does not wait for it to \
   complete. When it succeeds, this operation quickly returns an HTTP 200 response and a JSON \
   object with no properties. However, this response does not indicate that the custom key store \
   is connected. To get the connection state of the custom key store, use the \
   [DescribeCustomKeyStores] operation.\n\
  \  \n\
  \    This operation is part of the custom key stores feature in KMS, which combines the \
   convenience and extensive integration of KMS with the isolation and control of a key store that \
   you own and manage.\n\
  \   \n\
  \    The [ConnectCustomKeyStore] operation might fail for various reasons. To find the reason, \
   use the [DescribeCustomKeyStores] operation and see the [ConnectionErrorCode] in the response. \
   For help interpreting the [ConnectionErrorCode], see [CustomKeyStoresListEntry].\n\
  \    \n\
  \     To fix the failure, use the [DisconnectCustomKeyStore] operation to disconnect the custom \
   key store, correct the error, use the [UpdateCustomKeyStore] operation if necessary, and then \
   use [ConnectCustomKeyStore] again.\n\
  \     \n\
  \       {b CloudHSM key store} \n\
  \      \n\
  \       During the connection process for an CloudHSM key store, KMS finds the CloudHSM cluster \
   that is associated with the custom key store, creates the connection infrastructure, connects \
   to the cluster, logs into the CloudHSM client as the [kmsuser] CU, and rotates its password.\n\
  \       \n\
  \        To connect an CloudHSM key store, its associated CloudHSM cluster must have at least \
   one active HSM. To get the number of active HSMs in a cluster, use the \
   {{:https://docs.aws.amazon.com/cloudhsm/latest/APIReference/API_DescribeClusters.html}DescribeClusters} \
   operation. To add HSMs to the cluster, use the \
   {{:https://docs.aws.amazon.com/cloudhsm/latest/APIReference/API_CreateHsm.html}CreateHsm} \
   operation. Also, the \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/keystore-cloudhsm.html#concept-kmsuser} \
   [kmsuser] crypto user} (CU) must not be logged into the cluster. This prevents KMS from using \
   this account to log in.\n\
  \        \n\
  \         If you are having trouble connecting or disconnecting a CloudHSM key store, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/fix-keystore.html}Troubleshooting an \
   CloudHSM key store} in the {i Key Management Service Developer Guide}.\n\
  \         \n\
  \           {b External key store} \n\
  \          \n\
  \           When you connect an external key store that uses public endpoint connectivity, KMS \
   tests its ability to communicate with your external key manager by sending a request via the \
   external key store proxy.\n\
  \           \n\
  \            When you connect to an external key store that uses VPC endpoint service \
   connectivity, KMS establishes the networking elements that it needs to communicate with your \
   external key manager via the external key store proxy. This includes creating an interface \
   endpoint to the VPC endpoint service and a private hosted zone for traffic between KMS and the \
   VPC endpoint service.\n\
  \            \n\
  \             To connect an external key store, KMS must be able to connect to the external key \
   store proxy, the external key store proxy must be able to communicate with your external key \
   manager, and the external key manager must be available for cryptographic operations.\n\
  \             \n\
  \              If you are having trouble connecting or disconnecting an external key store, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/xks-troubleshooting.html}Troubleshooting \
   an external key store} in the {i Key Management Service Developer Guide}.\n\
  \              \n\
  \                {b Cross-account use}: No. You cannot perform this operation on a custom key \
   store in a different Amazon Web Services account.\n\
  \               \n\
  \                 {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:ConnectCustomKeyStore} \
   (IAM policy)\n\
  \                \n\
  \                  {b Related operations} \n\
  \                 \n\
  \                  {ul\n\
  \                        {-   [CreateCustomKeyStore] \n\
  \                            \n\
  \                             }\n\
  \                        {-   [DeleteCustomKeyStore] \n\
  \                            \n\
  \                             }\n\
  \                        {-   [DescribeCustomKeyStores] \n\
  \                            \n\
  \                             }\n\
  \                        {-   [DisconnectCustomKeyStore] \n\
  \                            \n\
  \                             }\n\
  \                        {-   [UpdateCustomKeyStore] \n\
  \                            \n\
  \                             }\n\
  \                        }\n\
  \    {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \   "]

module CreateAlias : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AlreadyExistsException of already_exists_exception
    | `DependencyTimeoutException of dependency_timeout_exception
    | `InvalidAliasNameException of invalid_alias_name_exception
    | `KMSInternalException of kms_internal_exception
    | `KMSInvalidStateException of kms_invalid_state_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_alias_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AlreadyExistsException of already_exists_exception
      | `DependencyTimeoutException of dependency_timeout_exception
      | `InvalidAliasNameException of invalid_alias_name_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_alias_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AlreadyExistsException of already_exists_exception
      | `DependencyTimeoutException of dependency_timeout_exception
      | `InvalidAliasNameException of invalid_alias_name_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates a friendly name for a KMS key. \n\n\
  \  Adding, deleting, or updating an alias can allow or deny permission to the KMS key. For \
   details, see {{:https://docs.aws.amazon.com/kms/latest/developerguide/abac.html}ABAC for KMS} \
   in the {i Key Management Service Developer Guide}.\n\
  \  \n\
  \    You can use an alias to identify a KMS key in the KMS console, in the [DescribeKey] \
   operation and in \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-cryptography.html#cryptographic-operations}cryptographic \
   operations}, such as [Encrypt] and [GenerateDataKey]. You can also change the KMS key that's \
   associated with the alias ([UpdateAlias]) or delete the alias ([DeleteAlias]) at any time. \
   These operations don't affect the underlying KMS key. \n\
  \    \n\
  \     You can associate the alias with any customer managed key in the same Amazon Web Services \
   Region. Each alias is associated with only one KMS key at a time, but a KMS key can have \
   multiple aliases. A valid KMS key is required. You can't create an alias without a KMS key.\n\
  \     \n\
  \      The alias must be unique in the account and Region, but you can have aliases with the \
   same name in different Regions. For detailed information about aliases, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-alias.html}Aliases in KMS} in the \
   {i Key Management Service Developer Guide}.\n\
  \      \n\
  \       This operation does not return a response. To get the alias that you created, use the \
   [ListAliases] operation.\n\
  \       \n\
  \        The KMS key that you use for this operation must be in a compatible key state. For \
   details, see {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html}Key states \
   of KMS keys} in the {i Key Management Service Developer Guide}.\n\
  \        \n\
  \          {b Cross-account use}: No. You cannot perform this operation on an alias in a \
   different Amazon Web Services account.\n\
  \         \n\
  \           {b Required permissions} \n\
  \          \n\
  \           {ul\n\
  \                 {-   \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:CreateAlias} \
   on the alias (IAM policy).\n\
  \                     \n\
  \                      }\n\
  \                 {-   \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:CreateAlias} \
   on the KMS key (key policy).\n\
  \                     \n\
  \                      }\n\
  \                 }\n\
  \   For details, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/alias-access.html}Controlling access \
   to aliases} in the {i Key Management Service Developer Guide}.\n\
  \   \n\
  \     {b Related operations:} \n\
  \    \n\
  \     {ul\n\
  \           {-   [DeleteAlias] \n\
  \               \n\
  \                }\n\
  \           {-   [ListAliases] \n\
  \               \n\
  \                }\n\
  \           {-   [UpdateAlias] \n\
  \               \n\
  \                }\n\
  \           }\n\
  \    {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \   "]

module CreateCustomKeyStore : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CloudHsmClusterInUseException of cloud_hsm_cluster_in_use_exception
    | `CloudHsmClusterInvalidConfigurationException of
      cloud_hsm_cluster_invalid_configuration_exception
    | `CloudHsmClusterNotActiveException of cloud_hsm_cluster_not_active_exception
    | `CloudHsmClusterNotFoundException of cloud_hsm_cluster_not_found_exception
    | `CustomKeyStoreNameInUseException of custom_key_store_name_in_use_exception
    | `IncorrectTrustAnchorException of incorrect_trust_anchor_exception
    | `KMSInternalException of kms_internal_exception
    | `LimitExceededException of limit_exceeded_exception
    | `XksProxyIncorrectAuthenticationCredentialException of
      xks_proxy_incorrect_authentication_credential_exception
    | `XksProxyInvalidConfigurationException of xks_proxy_invalid_configuration_exception
    | `XksProxyInvalidResponseException of xks_proxy_invalid_response_exception
    | `XksProxyUriEndpointInUseException of xks_proxy_uri_endpoint_in_use_exception
    | `XksProxyUriInUseException of xks_proxy_uri_in_use_exception
    | `XksProxyUriUnreachableException of xks_proxy_uri_unreachable_exception
    | `XksProxyVpcEndpointServiceInUseException of xks_proxy_vpc_endpoint_service_in_use_exception
    | `XksProxyVpcEndpointServiceInvalidConfigurationException of
      xks_proxy_vpc_endpoint_service_invalid_configuration_exception
    | `XksProxyVpcEndpointServiceNotFoundException of
      xks_proxy_vpc_endpoint_service_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_custom_key_store_request ->
    ( create_custom_key_store_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `CloudHsmClusterInUseException of cloud_hsm_cluster_in_use_exception
      | `CloudHsmClusterInvalidConfigurationException of
        cloud_hsm_cluster_invalid_configuration_exception
      | `CloudHsmClusterNotActiveException of cloud_hsm_cluster_not_active_exception
      | `CloudHsmClusterNotFoundException of cloud_hsm_cluster_not_found_exception
      | `CustomKeyStoreNameInUseException of custom_key_store_name_in_use_exception
      | `IncorrectTrustAnchorException of incorrect_trust_anchor_exception
      | `KMSInternalException of kms_internal_exception
      | `LimitExceededException of limit_exceeded_exception
      | `XksProxyIncorrectAuthenticationCredentialException of
        xks_proxy_incorrect_authentication_credential_exception
      | `XksProxyInvalidConfigurationException of xks_proxy_invalid_configuration_exception
      | `XksProxyInvalidResponseException of xks_proxy_invalid_response_exception
      | `XksProxyUriEndpointInUseException of xks_proxy_uri_endpoint_in_use_exception
      | `XksProxyUriInUseException of xks_proxy_uri_in_use_exception
      | `XksProxyUriUnreachableException of xks_proxy_uri_unreachable_exception
      | `XksProxyVpcEndpointServiceInUseException of xks_proxy_vpc_endpoint_service_in_use_exception
      | `XksProxyVpcEndpointServiceInvalidConfigurationException of
        xks_proxy_vpc_endpoint_service_invalid_configuration_exception
      | `XksProxyVpcEndpointServiceNotFoundException of
        xks_proxy_vpc_endpoint_service_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_custom_key_store_request ->
    ( create_custom_key_store_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `CloudHsmClusterInUseException of cloud_hsm_cluster_in_use_exception
      | `CloudHsmClusterInvalidConfigurationException of
        cloud_hsm_cluster_invalid_configuration_exception
      | `CloudHsmClusterNotActiveException of cloud_hsm_cluster_not_active_exception
      | `CloudHsmClusterNotFoundException of cloud_hsm_cluster_not_found_exception
      | `CustomKeyStoreNameInUseException of custom_key_store_name_in_use_exception
      | `IncorrectTrustAnchorException of incorrect_trust_anchor_exception
      | `KMSInternalException of kms_internal_exception
      | `LimitExceededException of limit_exceeded_exception
      | `XksProxyIncorrectAuthenticationCredentialException of
        xks_proxy_incorrect_authentication_credential_exception
      | `XksProxyInvalidConfigurationException of xks_proxy_invalid_configuration_exception
      | `XksProxyInvalidResponseException of xks_proxy_invalid_response_exception
      | `XksProxyUriEndpointInUseException of xks_proxy_uri_endpoint_in_use_exception
      | `XksProxyUriInUseException of xks_proxy_uri_in_use_exception
      | `XksProxyUriUnreachableException of xks_proxy_uri_unreachable_exception
      | `XksProxyVpcEndpointServiceInUseException of xks_proxy_vpc_endpoint_service_in_use_exception
      | `XksProxyVpcEndpointServiceInvalidConfigurationException of
        xks_proxy_vpc_endpoint_service_invalid_configuration_exception
      | `XksProxyVpcEndpointServiceNotFoundException of
        xks_proxy_vpc_endpoint_service_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates a \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-store-overview.html}custom key \
   store} backed by a key store that you own and manage. When you use a KMS key in a custom key \
   store for a cryptographic operation, the cryptographic operation is actually performed in your \
   key store using your keys. KMS supports \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/keystore-cloudhsm.html}CloudHSM key \
   stores} backed by an \
   {{:https://docs.aws.amazon.com/cloudhsm/latest/userguide/clusters.html}CloudHSM cluster} and \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/keystore-external.html}external key \
   stores} backed by an external key store proxy and external key manager outside of Amazon Web \
   Services.\n\n\
  \  This operation is part of the custom key stores feature in KMS, which combines the \
   convenience and extensive integration of KMS with the isolation and control of a key store that \
   you own and manage.\n\
  \ \n\
  \  Before you create the custom key store, the required elements must be in place and \
   operational. We recommend that you use the test tools that KMS provides to verify the \
   configuration your external key store proxy. For details about the required elements and \
   verification tests, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/create-keystore.html#before-keystore}Assemble \
   the prerequisites (for CloudHSM key stores)} or \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/create-xks-keystore.html#xks-requirements}Assemble \
   the prerequisites (for external key stores)} in the {i Key Management Service Developer Guide}.\n\
  \  \n\
  \   To create a custom key store, use the following parameters.\n\
  \   \n\
  \    {ul\n\
  \          {-  To create an CloudHSM key store, specify the [CustomKeyStoreName], \
   [CloudHsmClusterId], [KeyStorePassword], and [TrustAnchorCertificate]. The [CustomKeyStoreType] \
   parameter is optional for CloudHSM key stores. If you include it, set it to the default value, \
   [AWS_CLOUDHSM]. For help with failures, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/fix-keystore.html}Troubleshooting an \
   CloudHSM key store} in the {i Key Management Service Developer Guide}.\n\
  \              \n\
  \               }\n\
  \          {-  To create an external key store, specify the [CustomKeyStoreName] and a \
   [CustomKeyStoreType] of [EXTERNAL_KEY_STORE]. Also, specify values for [XksProxyConnectivity], \
   [XksProxyAuthenticationCredential], [XksProxyUriEndpoint], and [XksProxyUriPath]. If your \
   [XksProxyConnectivity] value is [VPC_ENDPOINT_SERVICE], specify the \
   [XksProxyVpcEndpointServiceName] parameter. For help with failures, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/xks-troubleshooting.html}Troubleshooting \
   an external key store} in the {i Key Management Service Developer Guide}.\n\
  \              \n\
  \               }\n\
  \          }\n\
  \    For external key stores:\n\
  \    \n\
  \     Some external key managers provide a simpler method for creating an external key store. \
   For details, see your external key manager documentation.\n\
  \     \n\
  \      When creating an external key store in the KMS console, you can upload a JSON-based proxy \
   configuration file with the desired values. You cannot use a proxy configuration with the \
   [CreateCustomKeyStore] operation. However, you can use the values in the file to help you \
   determine the correct values for the [CreateCustomKeyStore] parameters.\n\
  \      \n\
  \        When the operation completes successfully, it returns the ID of the new custom key \
   store. Before you can use your new custom key store, you need to use the \
   [ConnectCustomKeyStore] operation to connect a new CloudHSM key store to its CloudHSM cluster, \
   or to connect a new external key store to the external key store proxy for your external key \
   manager. Even if you are not going to use your custom key store immediately, you might want to \
   connect it to verify that all settings are correct and then disconnect it until you are ready \
   to use it.\n\
  \        \n\
  \          {b Cross-account use}: No. You cannot perform this operation on a custom key store in \
   a different Amazon Web Services account.\n\
  \         \n\
  \           {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:CreateCustomKeyStore} \
   (IAM policy).\n\
  \          \n\
  \            {b Related operations:} \n\
  \           \n\
  \            {ul\n\
  \                  {-   [ConnectCustomKeyStore] \n\
  \                      \n\
  \                       }\n\
  \                  {-   [DeleteCustomKeyStore] \n\
  \                      \n\
  \                       }\n\
  \                  {-   [DescribeCustomKeyStores] \n\
  \                      \n\
  \                       }\n\
  \                  {-   [DisconnectCustomKeyStore] \n\
  \                      \n\
  \                       }\n\
  \                  {-   [UpdateCustomKeyStore] \n\
  \                      \n\
  \                       }\n\
  \                  }\n\
  \    {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \   "]

module CreateGrant : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DependencyTimeoutException of dependency_timeout_exception
    | `DisabledException of disabled_exception
    | `DryRunOperationException of dry_run_operation_exception
    | `InvalidArnException of invalid_arn_exception
    | `InvalidGrantTokenException of invalid_grant_token_exception
    | `KMSInternalException of kms_internal_exception
    | `KMSInvalidStateException of kms_invalid_state_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_grant_request ->
    ( create_grant_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `DisabledException of disabled_exception
      | `DryRunOperationException of dry_run_operation_exception
      | `InvalidArnException of invalid_arn_exception
      | `InvalidGrantTokenException of invalid_grant_token_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_grant_request ->
    ( create_grant_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `DisabledException of disabled_exception
      | `DryRunOperationException of dry_run_operation_exception
      | `InvalidArnException of invalid_arn_exception
      | `InvalidGrantTokenException of invalid_grant_token_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Adds a grant to a KMS key. \n\n\
  \ A {i grant} is a policy instrument that allows Amazon Web Services principals to use KMS keys \
   in cryptographic operations. It also can allow them to view a KMS key ([DescribeKey]) and \
   create and manage grants. When authorizing access to a KMS key, grants are considered along \
   with key policies and IAM policies. Grants are often used for temporary permissions because you \
   can create one, use its permissions, and delete it without changing your key policies or IAM \
   policies. \n\
  \ \n\
  \  You can create a grant for an Amazon Web Services principal (IAM user, IAM role, or Amazon \
   Web Services account) by specifying the [GranteePrincipal] parameter. You can also create a \
   grant for an Amazon Web Services service principal by specifying the [GranteeServicePrincipal] \
   parameter.\n\
  \  \n\
  \   For detailed information about grants, including grant terminology, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/grants.html}Grants in KMS} in the {i  \
   {i Key Management Service Developer Guide} }. For examples of creating grants in several \
   programming languages, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/example_kms_CreateGrant_section.html}Use \
   CreateGrant with an Amazon Web Services SDK or CLI}. \n\
  \   \n\
  \    The [CreateGrant] operation returns a [GrantToken] and a [GrantId].\n\
  \    \n\
  \     {ul\n\
  \           {-  When you create, retire, or revoke a grant, there might be a brief delay, \
   usually less than five minutes, until the grant is available throughout KMS. This state is \
   known as {i eventual consistency}. Once the grant has achieved eventual consistency, the \
   grantee principal can use the permissions in the grant without identifying the grant. \n\
  \               \n\
  \                However, to use the permissions in the grant immediately, use the [GrantToken] \
   that [CreateGrant] returns. For details, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/using-grant-token.html}Using a grant \
   token} in the {i  {i Key Management Service Developer Guide} }.\n\
  \                \n\
  \                 }\n\
  \           {-  The [CreateGrant] operation also returns a [GrantId]. You can use the [GrantId] \
   and a key identifier to identify the grant in the [RetireGrant] and [RevokeGrant] operations. \
   To find the grant ID, use the [ListGrants] or [ListRetirableGrants] operations.\n\
  \               \n\
  \                }\n\
  \           }\n\
  \   The KMS key that you use for this operation must be in a compatible key state. For details, \
   see {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html}Key states of KMS \
   keys} in the {i Key Management Service Developer Guide}.\n\
  \   \n\
  \     {b Cross-account use}: Yes. To perform this operation on a KMS key in a different Amazon \
   Web Services account, specify the key ARN in the value of the [KeyId] parameter. \n\
  \    \n\
  \      {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:CreateGrant} \
   (key policy)\n\
  \     \n\
  \       {b Related operations:} \n\
  \      \n\
  \       {ul\n\
  \             {-   [ListGrants] \n\
  \                 \n\
  \                  }\n\
  \             {-   [ListRetirableGrants] \n\
  \                 \n\
  \                  }\n\
  \             {-   [RetireGrant] \n\
  \                 \n\
  \                  }\n\
  \             {-   [RevokeGrant] \n\
  \                 \n\
  \                  }\n\
  \             }\n\
  \    {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \   "]

module CreateKey : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CloudHsmClusterInvalidConfigurationException of
      cloud_hsm_cluster_invalid_configuration_exception
    | `CustomKeyStoreInvalidStateException of custom_key_store_invalid_state_exception
    | `CustomKeyStoreNotFoundException of custom_key_store_not_found_exception
    | `DependencyTimeoutException of dependency_timeout_exception
    | `InvalidArnException of invalid_arn_exception
    | `KMSInternalException of kms_internal_exception
    | `LimitExceededException of limit_exceeded_exception
    | `MalformedPolicyDocumentException of malformed_policy_document_exception
    | `TagException of tag_exception
    | `UnsupportedOperationException of unsupported_operation_exception
    | `XksKeyAlreadyInUseException of xks_key_already_in_use_exception
    | `XksKeyInvalidConfigurationException of xks_key_invalid_configuration_exception
    | `XksKeyNotFoundException of xks_key_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_key_request ->
    ( create_key_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `CloudHsmClusterInvalidConfigurationException of
        cloud_hsm_cluster_invalid_configuration_exception
      | `CustomKeyStoreInvalidStateException of custom_key_store_invalid_state_exception
      | `CustomKeyStoreNotFoundException of custom_key_store_not_found_exception
      | `DependencyTimeoutException of dependency_timeout_exception
      | `InvalidArnException of invalid_arn_exception
      | `KMSInternalException of kms_internal_exception
      | `LimitExceededException of limit_exceeded_exception
      | `MalformedPolicyDocumentException of malformed_policy_document_exception
      | `TagException of tag_exception
      | `UnsupportedOperationException of unsupported_operation_exception
      | `XksKeyAlreadyInUseException of xks_key_already_in_use_exception
      | `XksKeyInvalidConfigurationException of xks_key_invalid_configuration_exception
      | `XksKeyNotFoundException of xks_key_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_key_request ->
    ( create_key_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `CloudHsmClusterInvalidConfigurationException of
        cloud_hsm_cluster_invalid_configuration_exception
      | `CustomKeyStoreInvalidStateException of custom_key_store_invalid_state_exception
      | `CustomKeyStoreNotFoundException of custom_key_store_not_found_exception
      | `DependencyTimeoutException of dependency_timeout_exception
      | `InvalidArnException of invalid_arn_exception
      | `KMSInternalException of kms_internal_exception
      | `LimitExceededException of limit_exceeded_exception
      | `MalformedPolicyDocumentException of malformed_policy_document_exception
      | `TagException of tag_exception
      | `UnsupportedOperationException of unsupported_operation_exception
      | `XksKeyAlreadyInUseException of xks_key_already_in_use_exception
      | `XksKeyInvalidConfigurationException of xks_key_invalid_configuration_exception
      | `XksKeyNotFoundException of xks_key_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates a unique customer managed \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#kms-keys}KMS key} in \
   your Amazon Web Services account and Region. You can use a KMS key in cryptographic operations, \
   such as encryption and signing. Some Amazon Web Services services let you use KMS keys that you \
   create and manage to protect your service resources.\n\n\
  \ A KMS key is a logical representation of a cryptographic key. In addition to the key material \
   used in cryptographic operations, a KMS key includes metadata, such as the key ID, key policy, \
   creation date, description, and key state. \n\
  \ \n\
  \  Use the parameters of [CreateKey] to specify the type of KMS key, the source of its key \
   material, its key policy, description, tags, and other properties.\n\
  \  \n\
  \    KMS has replaced the term {i customer master key (CMK)} with {i Key Management Service key} \
   and {i KMS key}. The concept has not changed. To prevent breaking changes, KMS is keeping some \
   variations of this term.\n\
  \    \n\
  \      To create different types of KMS keys, use the following guidance:\n\
  \      \n\
  \        Symmetric encryption KMS key  By default, [CreateKey] creates a symmetric encryption \
   KMS key with key material that KMS generates. This is the basic and most widely used type of \
   KMS key, and provides the best performance.\n\
  \                                      \n\
  \                                       To create a symmetric encryption KMS key, you don't need \
   to specify any parameters. The default value for [KeySpec], [SYMMETRIC_DEFAULT], the default \
   value for [KeyUsage], [ENCRYPT_DECRYPT], and the default value for [Origin], [AWS_KMS], create \
   a symmetric encryption KMS key with KMS key material.\n\
  \                                       \n\
  \                                        If you need a key for basic encryption and decryption \
   or you are creating a KMS key to protect your resources in an Amazon Web Services service, \
   create a symmetric encryption KMS key. The key material in a symmetric encryption key never \
   leaves KMS unencrypted. You can use a symmetric encryption KMS key to encrypt and decrypt data \
   up to 4,096 bytes, but they are typically used to generate data keys and data keys pairs. For \
   details, see [GenerateDataKey] and [GenerateDataKeyPair].\n\
  \                                        \n\
  \                                          \n\
  \                                         \n\
  \                                           Asymmetric KMS keys  To create an asymmetric KMS \
   key, use the [KeySpec] parameter to specify the type of key material in the KMS key. Then, use \
   the [KeyUsage] parameter to determine whether the KMS key will be used to encrypt and decrypt \
   or sign and verify. You can't change these properties after the KMS key is created.\n\
  \                                                                \n\
  \                                                                 Asymmetric KMS keys contain an \
   RSA key pair, Elliptic Curve (ECC) key pair, ML-DSA key pair or an SM2 key pair (China Regions \
   only). The private key in an asymmetric KMS key never leaves KMS unencrypted. However, you can \
   use the [GetPublicKey] operation to download the public key so it can be used outside of KMS. \
   Each KMS key can have only one key usage. KMS keys with RSA key pairs can be used to encrypt \
   and decrypt data or sign and verify messages (but not both). KMS keys with NIST-standard ECC \
   key pairs can be used to sign and verify messages or derive shared secrets (but not both). KMS \
   keys with [ECC_SECG_P256K1] can be used only to sign and verify messages. KMS keys with ML-DSA \
   key pairs can be used to sign and verify messages. KMS keys with SM2 key pairs (China Regions \
   only) can be used to either encrypt and decrypt data, sign and verify messages, or derive \
   shared secrets (you must choose one key usage type). For information about asymmetric KMS keys, \
   see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/symmetric-asymmetric.html}Asymmetric \
   KMS keys} in the {i Key Management Service Developer Guide}.\n\
  \                                                                 \n\
  \                                                                   \n\
  \                                                                  \n\
  \                                                                    HMAC KMS key  \n\
   To create an HMAC KMS key, set the [KeySpec] parameter to a key spec value for HMAC KMS keys. \
   Then set the [KeyUsage] parameter to [GENERATE_VERIFY_MAC]. You must set the key usage even \
   though [GENERATE_VERIFY_MAC] is the only valid key usage value for HMAC KMS keys. You can't \
   change these properties after the KMS key is created.\n\n\
  \ HMAC KMS keys are symmetric keys that never leave KMS unencrypted. You can use HMAC keys to \
   generate ([GenerateMac]) and verify ([VerifyMac]) HMAC codes for messages up to 4096 bytes.\n\
  \ \n\
  \   \n\
  \  \n\
  \    Multi-Region primary keys  To create a multi-Region {i primary key} in the local Amazon Web \
   Services Region, use the [MultiRegion] parameter with a value of [True]. To create a \
   multi-Region {i replica key}, that is, a KMS key with the same key ID and key material as a \
   primary key, but in a different Amazon Web Services Region, use the [ReplicateKey] operation. \
   To change a replica key to a primary key, and its primary key to a replica key, use the \
   [UpdatePrimaryRegion] operation.\n\
  \                               \n\
  \                                You can create multi-Region KMS keys for all supported KMS key \
   types: symmetric encryption KMS keys, HMAC KMS keys, asymmetric encryption KMS keys, and \
   asymmetric signing KMS keys. You can also create multi-Region keys with imported key material. \
   However, you can't create multi-Region keys in a custom key store.\n\
  \                                \n\
  \                                 This operation supports {i multi-Region keys}, an KMS feature \
   that lets you create multiple interoperable KMS keys in different Amazon Web Services Regions. \
   Because these KMS keys have the same key ID, key material, and other metadata, you can use them \
   interchangeably to encrypt data in one Amazon Web Services Region and decrypt it in a different \
   Amazon Web Services Region without re-encrypting the data or making a cross-Region call. For \
   more information about multi-Region keys, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/multi-region-keys-overview.html}Multi-Region \
   keys in KMS} in the {i Key Management Service Developer Guide}.\n\
  \                                 \n\
  \                                   \n\
  \                                  \n\
  \                                    Imported key material  To import your own key material into \
   a KMS key, begin by creating a KMS key with no key material. To do this, use the [Origin] \
   parameter of [CreateKey] with a value of [EXTERNAL]. Next, use [GetParametersForImport] \
   operation to get a public key and import token. Use the wrapping public key to encrypt your key \
   material. Then, use [ImportKeyMaterial] with your import token to import the key material. For \
   step-by-step instructions, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/importing-keys.html}Importing Key \
   Material} in the {i  {i Key Management Service Developer Guide} }.\n\
  \                                                           \n\
  \                                                            You can import key material into \
   KMS keys of all supported KMS key types: symmetric encryption KMS keys, HMAC KMS keys, \
   asymmetric encryption KMS keys, and asymmetric signing KMS keys. You can also create \
   multi-Region keys with imported key material. However, you can't import key material into a KMS \
   key in a custom key store.\n\
  \                                                            \n\
  \                                                             To create a multi-Region primary \
   key with imported key material, use the [Origin] parameter of [CreateKey] with a value of \
   [EXTERNAL] and the [MultiRegion] parameter with a value of [True]. To create replicas of the \
   multi-Region primary key, use the [ReplicateKey] operation. For instructions, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/importing-keys-create-cmk.html \
   }Importing key material step 1}. For more information about multi-Region keys, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/multi-region-keys-overview.html}Multi-Region \
   keys in KMS} in the {i Key Management Service Developer Guide}.\n\
  \                                                             \n\
  \                                                               \n\
  \                                                              \n\
  \                                                                Custom key store  \n\
   A {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-store-overview.html}custom key \
   store} lets you protect your Amazon Web Services resources using keys in a backing key store \
   that you own and manage. When you request a cryptographic operation with a KMS key in a custom \
   key store, the operation is performed in the backing key store using its cryptographic keys.\n\n\
  \ KMS supports \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/keystore-cloudhsm.html}CloudHSM key \
   stores} backed by an CloudHSM cluster and \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/keystore-external.html}external key \
   stores} backed by an external key manager outside of Amazon Web Services. When you create a KMS \
   key in an CloudHSM key store, KMS generates an encryption key in the CloudHSM cluster and \
   associates it with the KMS key. When you create a KMS key in an external key store, you specify \
   an existing encryption key in the external key manager.\n\
  \ \n\
  \   Some external key managers provide a simpler method for creating a KMS key in an external \
   key store. For details, see your external key manager documentation.\n\
  \   \n\
  \     Before you create a KMS key in a custom key store, the [ConnectionState] of the key store \
   must be [CONNECTED]. To connect the custom key store, use the [ConnectCustomKeyStore] \
   operation. To find the [ConnectionState], use the [DescribeCustomKeyStores] operation.\n\
  \     \n\
  \      To create a KMS key in a custom key store, use the [CustomKeyStoreId]. Use the default \
   [KeySpec] value, [SYMMETRIC_DEFAULT], and the default [KeyUsage] value, [ENCRYPT_DECRYPT] to \
   create a symmetric encryption key. No other key type is supported in a custom key store.\n\
  \      \n\
  \       To create a KMS key in an \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/create-cmk-keystore.html}CloudHSM key \
   store}, use the [Origin] parameter with a value of [AWS_CLOUDHSM]. The CloudHSM cluster that is \
   associated with the custom key store must have at least two active HSMs in different \
   Availability Zones in the Amazon Web Services Region.\n\
  \       \n\
  \        To create a KMS key in an \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/create-xks-keys.html}external key \
   store}, use the [Origin] parameter with a value of [EXTERNAL_KEY_STORE] and an [XksKeyId] \
   parameter that identifies an existing external key.\n\
  \        \n\
  \          Some external key managers provide a simpler method for creating a KMS key in an \
   external key store. For details, see your external key manager documentation.\n\
  \          \n\
  \               {b Cross-account use}: No. You cannot use this operation to create a KMS key in \
   a different Amazon Web Services account.\n\
  \              \n\
  \                {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:CreateKey} \
   (IAM policy). To use the [Tags] parameter, \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:TagResource} \
   (IAM policy). For examples and information about related permissions, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/customer-managed-policies.html#iam-policy-example-create-key}Allow \
   a user to create KMS keys} in the {i Key Management Service Developer Guide}.\n\
  \               \n\
  \                 {b Related operations:} \n\
  \                \n\
  \                 {ul\n\
  \                       {-   [DescribeKey] \n\
  \                           \n\
  \                            }\n\
  \                       {-   [ListKeys] \n\
  \                           \n\
  \                            }\n\
  \                       {-   [ScheduleKeyDeletion] \n\
  \                           \n\
  \                            }\n\
  \                       }\n\
  \    {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \   "]

module Decrypt : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DependencyTimeoutException of dependency_timeout_exception
    | `DisabledException of disabled_exception
    | `DryRunOperationException of dry_run_operation_exception
    | `IncorrectKeyException of incorrect_key_exception
    | `InvalidCiphertextException of invalid_ciphertext_exception
    | `InvalidGrantTokenException of invalid_grant_token_exception
    | `InvalidKeyUsageException of invalid_key_usage_exception
    | `KeyUnavailableException of key_unavailable_exception
    | `KMSInternalException of kms_internal_exception
    | `KMSInvalidStateException of kms_invalid_state_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    decrypt_request ->
    ( decrypt_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `DisabledException of disabled_exception
      | `DryRunOperationException of dry_run_operation_exception
      | `IncorrectKeyException of incorrect_key_exception
      | `InvalidCiphertextException of invalid_ciphertext_exception
      | `InvalidGrantTokenException of invalid_grant_token_exception
      | `InvalidKeyUsageException of invalid_key_usage_exception
      | `KeyUnavailableException of key_unavailable_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    decrypt_request ->
    ( decrypt_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `DisabledException of disabled_exception
      | `DryRunOperationException of dry_run_operation_exception
      | `IncorrectKeyException of incorrect_key_exception
      | `InvalidCiphertextException of invalid_ciphertext_exception
      | `InvalidGrantTokenException of invalid_grant_token_exception
      | `InvalidKeyUsageException of invalid_key_usage_exception
      | `KeyUnavailableException of key_unavailable_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Decrypts ciphertext that was encrypted by a KMS key using any of the following operations:\n\n\
  \ {ul\n\
  \       {-   [Encrypt] \n\
  \           \n\
  \            }\n\
  \       {-   [GenerateDataKey] \n\
  \           \n\
  \            }\n\
  \       {-   [GenerateDataKeyPair] \n\
  \           \n\
  \            }\n\
  \       {-   [GenerateDataKeyWithoutPlaintext] \n\
  \           \n\
  \            }\n\
  \       {-   [GenerateDataKeyPairWithoutPlaintext] \n\
  \           \n\
  \            }\n\
  \       }\n\
  \   You can use this operation to decrypt ciphertext that was encrypted under a symmetric \
   encryption KMS key or an asymmetric encryption KMS key. When the KMS key is asymmetric, you \
   must specify the KMS key and the encryption algorithm that was used to encrypt the ciphertext. \
   For information about asymmetric KMS keys, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/symmetric-asymmetric.html}Asymmetric \
   KMS keys} in the {i Key Management Service Developer Guide}.\n\
  \   \n\
  \    The [Decrypt] operation also decrypts ciphertext that was encrypted outside of KMS by the \
   public key in an KMS asymmetric KMS key. However, it cannot decrypt symmetric ciphertext \
   produced by other libraries, such as the \
   {{:https://docs.aws.amazon.com/encryption-sdk/latest/developer-guide/}Amazon Web Services \
   Encryption SDK} or \
   {{:https://docs.aws.amazon.com/AmazonS3/latest/dev/UsingClientSideEncryption.html}Amazon S3 \
   client-side encryption}. These libraries return a ciphertext format that is incompatible with \
   KMS.\n\
  \    \n\
  \     If the ciphertext was encrypted under a symmetric encryption KMS key, the [KeyId] \
   parameter is optional. KMS can get this information from metadata that it adds to the symmetric \
   ciphertext blob. This feature adds durability to your implementation by ensuring that \
   authorized users can decrypt ciphertext decades after it was encrypted, even if they've lost \
   track of the key ID. However, specifying the KMS key is always recommended as a best practice. \
   When you use the [KeyId] parameter to specify a KMS key, KMS only uses the KMS key you specify. \
   If the ciphertext was encrypted under a different KMS key, the [Decrypt] operation fails. This \
   practice ensures that you use the KMS key that you intend.\n\
  \     \n\
  \      Whenever possible, use key policies to give users permission to call the [Decrypt] \
   operation on a particular KMS key, instead of using IAM policies. Otherwise, you might create \
   an IAM policy that gives the user [Decrypt] permission on all KMS keys. This user could decrypt \
   ciphertext that was encrypted by KMS keys in other accounts if the key policy for the \
   cross-account KMS key permits it. If you must use an IAM policy for [Decrypt] permissions, \
   limit the user to particular KMS keys or particular trusted accounts. For details, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/iam-policies.html#iam-policies-best-practices}Best \
   practices for IAM policies} in the {i Key Management Service Developer Guide}.\n\
  \      \n\
  \        [Decrypt] also supports \
   {{:https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/nitro-enclave.html}Amazon Web Services \
   Nitro Enclaves} and NitroTPM, which provide attested environments in Amazon EC2. To call \
   [Decrypt] for a Nitro enclave or NitroTPM, use the \
   {{:https://docs.aws.amazon.com/enclaves/latest/user/developing-applications.html#sdk}Amazon Web \
   Services Nitro Enclaves SDK} or any Amazon Web Services SDK. Use the [Recipient] parameter to \
   provide the attestation document for the attested environment. Instead of the plaintext data, \
   the response includes the plaintext data encrypted with the public key from the attestation \
   document ([CiphertextForRecipient]). For information about the interaction between KMS and \
   Amazon Web Services Nitro Enclaves or Amazon Web Services NitroTPM, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/cryptographic-attestation.html}Cryptographic \
   attestation support in KMS} in the {i Key Management Service Developer Guide}.\n\
  \       \n\
  \        The KMS key that you use for this operation must be in a compatible key state. For \
   details, see {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html}Key states \
   of KMS keys} in the {i Key Management Service Developer Guide}.\n\
  \        \n\
  \          {b Cross-account use}: Yes. To specify a KMS key in a different Amazon Web Services \
   account, use the \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-ARN}key ARN} \
   or \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-alias-ARN}alias \
   ARN}. A short \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-id}key ID} is \
   also acceptable when decrypting symmetric ciphertexts, though using a full key ARN is \
   recommended to be more explicit about the intended KMS key.\n\
  \         \n\
  \           {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:Decrypt} \
   (key policy)\n\
  \          \n\
  \            {b Related operations:} \n\
  \           \n\
  \            {ul\n\
  \                  {-   [Encrypt] \n\
  \                      \n\
  \                       }\n\
  \                  {-   [GenerateDataKey] \n\
  \                      \n\
  \                       }\n\
  \                  {-   [GenerateDataKeyPair] \n\
  \                      \n\
  \                       }\n\
  \                  {-   [ReEncrypt] \n\
  \                      \n\
  \                       }\n\
  \                  }\n\
  \    {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \   "]

module DeleteAlias : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DependencyTimeoutException of dependency_timeout_exception
    | `KMSInternalException of kms_internal_exception
    | `KMSInvalidStateException of kms_invalid_state_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_alias_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_alias_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes the specified alias. \n\n\
  \  Adding, deleting, or updating an alias can allow or deny permission to the KMS key. For \
   details, see {{:https://docs.aws.amazon.com/kms/latest/developerguide/abac.html}ABAC for KMS} \
   in the {i Key Management Service Developer Guide}.\n\
  \  \n\
  \    Because an alias is not a property of a KMS key, you can delete and change the aliases of a \
   KMS key without affecting the KMS key. Also, aliases do not appear in the response from the \
   [DescribeKey] operation. To get the aliases of all KMS keys, use the [ListAliases] operation. \n\
  \    \n\
  \     Each KMS key can have multiple aliases. To change the alias of a KMS key, use \
   [DeleteAlias] to delete the current alias and [CreateAlias] to create a new alias. To associate \
   an existing alias with a different KMS key, call [UpdateAlias].\n\
  \     \n\
  \       {b Cross-account use}: No. You cannot perform this operation on an alias in a different \
   Amazon Web Services account.\n\
  \      \n\
  \        {b Required permissions} \n\
  \       \n\
  \        {ul\n\
  \              {-   \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:DeleteAlias} \
   on the alias (IAM policy).\n\
  \                  \n\
  \                   }\n\
  \              {-   \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:DeleteAlias} \
   on the KMS key (key policy).\n\
  \                  \n\
  \                   }\n\
  \              }\n\
  \   For details, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-alias.html#alias-access}Controlling \
   access to aliases} in the {i Key Management Service Developer Guide}.\n\
  \   \n\
  \     {b Related operations:} \n\
  \    \n\
  \     {ul\n\
  \           {-   [CreateAlias] \n\
  \               \n\
  \                }\n\
  \           {-   [ListAliases] \n\
  \               \n\
  \                }\n\
  \           {-   [UpdateAlias] \n\
  \               \n\
  \                }\n\
  \           }\n\
  \    {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \   "]

module DeleteCustomKeyStore : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CustomKeyStoreHasCMKsException of custom_key_store_has_cm_ks_exception
    | `CustomKeyStoreInvalidStateException of custom_key_store_invalid_state_exception
    | `CustomKeyStoreNotFoundException of custom_key_store_not_found_exception
    | `KMSInternalException of kms_internal_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_custom_key_store_request ->
    ( delete_custom_key_store_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `CustomKeyStoreHasCMKsException of custom_key_store_has_cm_ks_exception
      | `CustomKeyStoreInvalidStateException of custom_key_store_invalid_state_exception
      | `CustomKeyStoreNotFoundException of custom_key_store_not_found_exception
      | `KMSInternalException of kms_internal_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_custom_key_store_request ->
    ( delete_custom_key_store_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `CustomKeyStoreHasCMKsException of custom_key_store_has_cm_ks_exception
      | `CustomKeyStoreInvalidStateException of custom_key_store_invalid_state_exception
      | `CustomKeyStoreNotFoundException of custom_key_store_not_found_exception
      | `KMSInternalException of kms_internal_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes a \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-store-overview.html}custom key \
   store}. This operation does not affect any backing elements of the custom key store. It does \
   not delete the CloudHSM cluster that is associated with an CloudHSM key store, or affect any \
   users or keys in the cluster. For an external key store, it does not affect the external key \
   store proxy, external key manager, or any external keys.\n\n\
  \  This operation is part of the custom key stores feature in KMS, which combines the \
   convenience and extensive integration of KMS with the isolation and control of a key store that \
   you own and manage.\n\
  \ \n\
  \  The custom key store that you delete cannot contain any \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#kms_keys}KMS keys}. \
   Before deleting the key store, verify that you will never need to use any of the KMS keys in \
   the key store for any \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-cryptography.html#cryptographic-operations}cryptographic \
   operations}. Then, use [ScheduleKeyDeletion] to delete the KMS keys from the key store. After \
   the required waiting period expires and all KMS keys are deleted from the custom key store, use \
   [DisconnectCustomKeyStore] to disconnect the key store from KMS. Then, you can delete the \
   custom key store.\n\
  \  \n\
  \   For keys in an CloudHSM key store, the [ScheduleKeyDeletion] operation makes a best effort \
   to delete the key material from the associated cluster. However, you might need to manually \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/fix-keystore.html#fix-keystore-orphaned-key}delete \
   the orphaned key material} from the cluster and its backups. KMS never creates, manages, or \
   deletes cryptographic keys in the external key manager associated with an external key store. \
   You must manage them using your external key manager tools.\n\
  \   \n\
  \    Instead of deleting the custom key store, consider using the [DisconnectCustomKeyStore] \
   operation to disconnect the custom key store from its backing key store. While the key store is \
   disconnected, you cannot create or use the KMS keys in the key store. But, you do not need to \
   delete KMS keys and you can reconnect a disconnected custom key store at any time.\n\
  \    \n\
  \     If the operation succeeds, it returns a JSON object with no properties.\n\
  \     \n\
  \       {b Cross-account use}: No. You cannot perform this operation on a custom key store in a \
   different Amazon Web Services account.\n\
  \      \n\
  \        {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:DeleteCustomKeyStore} \
   (IAM policy)\n\
  \       \n\
  \         {b Related operations:} \n\
  \        \n\
  \         {ul\n\
  \               {-   [ConnectCustomKeyStore] \n\
  \                   \n\
  \                    }\n\
  \               {-   [CreateCustomKeyStore] \n\
  \                   \n\
  \                    }\n\
  \               {-   [DescribeCustomKeyStores] \n\
  \                   \n\
  \                    }\n\
  \               {-   [DisconnectCustomKeyStore] \n\
  \                   \n\
  \                    }\n\
  \               {-   [UpdateCustomKeyStore] \n\
  \                   \n\
  \                    }\n\
  \               }\n\
  \    {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \   "]

module DeleteImportedKeyMaterial : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DependencyTimeoutException of dependency_timeout_exception
    | `InvalidArnException of invalid_arn_exception
    | `KMSInternalException of kms_internal_exception
    | `KMSInvalidStateException of kms_invalid_state_exception
    | `NotFoundException of not_found_exception
    | `UnsupportedOperationException of unsupported_operation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_imported_key_material_request ->
    ( delete_imported_key_material_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `InvalidArnException of invalid_arn_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception
      | `UnsupportedOperationException of unsupported_operation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_imported_key_material_request ->
    ( delete_imported_key_material_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `InvalidArnException of invalid_arn_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception
      | `UnsupportedOperationException of unsupported_operation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes key material that was previously imported. This operation makes the specified KMS key \
   temporarily unusable. To restore the usability of the KMS key, reimport the same key material. \
   For more information about importing key material into KMS, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/importing-keys.html}Importing Key \
   Material} in the {i Key Management Service Developer Guide}.\n\n\
  \ When the specified KMS key is in the [PendingDeletion] state, this operation does not change \
   the KMS key's state. Otherwise, it changes the KMS key's state to [PendingImport].\n\
  \ \n\
  \   {b Considerations for multi-Region symmetric encryption keys} \n\
  \  \n\
  \   {ul\n\
  \         {-  When you delete the key material of a primary Region key that is in \
   [PENDING_ROTATION] or [PENDING_MULTI_REGION_IMPORT_AND_ROTATION]state, you'll also be deleting \
   the key materials for the replica Region keys.\n\
  \             \n\
  \              }\n\
  \         {-  If you delete any key material of a replica Region key, the primary Region key and \
   other replica Region keys remain unchanged.\n\
  \             \n\
  \              }\n\
  \         }\n\
  \   The KMS key that you use for this operation must be in a compatible key state. For details, \
   see {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html}Key states of KMS \
   keys} in the {i Key Management Service Developer Guide}.\n\
  \   \n\
  \     {b Cross-account use}: No. You cannot perform this operation on a KMS key in a different \
   Amazon Web Services account.\n\
  \    \n\
  \      {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:DeleteImportedKeyMaterial} \
   (key policy)\n\
  \     \n\
  \       {b Related operations:} \n\
  \      \n\
  \       {ul\n\
  \             {-   [GetParametersForImport] \n\
  \                 \n\
  \                  }\n\
  \             {-   [ListKeyRotations] \n\
  \                 \n\
  \                  }\n\
  \             {-   [ImportKeyMaterial] \n\
  \                 \n\
  \                  }\n\
  \             }\n\
  \    {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \   "]

module DeriveSharedSecret : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DependencyTimeoutException of dependency_timeout_exception
    | `DisabledException of disabled_exception
    | `DryRunOperationException of dry_run_operation_exception
    | `InvalidGrantTokenException of invalid_grant_token_exception
    | `InvalidKeyUsageException of invalid_key_usage_exception
    | `KeyUnavailableException of key_unavailable_exception
    | `KMSInternalException of kms_internal_exception
    | `KMSInvalidStateException of kms_invalid_state_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    derive_shared_secret_request ->
    ( derive_shared_secret_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `DisabledException of disabled_exception
      | `DryRunOperationException of dry_run_operation_exception
      | `InvalidGrantTokenException of invalid_grant_token_exception
      | `InvalidKeyUsageException of invalid_key_usage_exception
      | `KeyUnavailableException of key_unavailable_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    derive_shared_secret_request ->
    ( derive_shared_secret_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `DisabledException of disabled_exception
      | `DryRunOperationException of dry_run_operation_exception
      | `InvalidGrantTokenException of invalid_grant_token_exception
      | `InvalidKeyUsageException of invalid_key_usage_exception
      | `KeyUnavailableException of key_unavailable_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Derives a shared secret using a key agreement algorithm.\n\n\
  \  You must use an asymmetric NIST-standard elliptic curve (ECC) or SM2 (China Regions only) KMS \
   key pair with a [KeyUsage] value of [KEY_AGREEMENT] to call DeriveSharedSecret.\n\
  \  \n\
  \    DeriveSharedSecret uses the \
   {{:https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-56Ar3.pdf#page=60}Elliptic \
   Curve Cryptography Cofactor Diffie-Hellman Primitive} (ECDH) to establish a key agreement \
   between two peers by deriving a shared secret from their elliptic curve public-private key \
   pairs. You can use the raw shared secret that DeriveSharedSecret returns to derive a symmetric \
   key that can encrypt and decrypt data that is sent between the two peers, or that can generate \
   and verify HMACs. KMS recommends that you follow \
   {{:https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-56Cr2.pdf}NIST \
   recommendations for key derivation} when using the raw shared secret to derive a symmetric key.\n\
  \    \n\
  \     The following workflow demonstrates how to establish key agreement over an insecure \
   communication channel using DeriveSharedSecret.\n\
  \     \n\
  \      {ol\n\
  \            {-   {b Alice} calls [CreateKey] to create an asymmetric KMS key pair with a \
   [KeyUsage] value of [KEY_AGREEMENT].\n\
  \                \n\
  \                 The asymmetric KMS key must use a NIST-standard elliptic curve (ECC) or SM2 \
   (China Regions only) key spec.\n\
  \                 \n\
  \                  }\n\
  \            {-   {b Bob} creates an elliptic curve key pair.\n\
  \                \n\
  \                 Bob can call [CreateKey] to create an asymmetric KMS key pair or generate a \
   key pair outside of KMS. Bob's key pair must use the same NIST-standard elliptic curve (ECC) or \
   SM2 (China Regions ony) curve as Alice.\n\
  \                 \n\
  \                  }\n\
  \            {-  Alice and Bob {b exchange their public keys} through an insecure communication \
   channel (like the internet).\n\
  \                \n\
  \                 Use [GetPublicKey] to download the public key of your asymmetric KMS key pair.\n\
  \                 \n\
  \                   KMS strongly recommends verifying that the public key you receive came from \
   the expected party before using it to derive a shared secret.\n\
  \                   \n\
  \                     }\n\
  \            {-   {b Alice} calls DeriveSharedSecret.\n\
  \                \n\
  \                 KMS uses the private key from the KMS key pair generated in {b Step 1}, Bob's \
   public key, and the Elliptic Curve Cryptography Cofactor Diffie-Hellman Primitive to derive the \
   shared secret. The private key in your KMS key pair never leaves KMS unencrypted. \
   DeriveSharedSecret returns the raw shared secret.\n\
  \                 \n\
  \                  }\n\
  \            {-   {b Bob} uses the Elliptic Curve Cryptography Cofactor Diffie-Hellman Primitive \
   to calculate the same raw secret using his private key and Alice's public key.\n\
  \                \n\
  \                 }\n\
  \            }\n\
  \   To derive a shared secret you must provide a key agreement algorithm, the private key of the \
   caller's asymmetric NIST-standard elliptic curve or SM2 (China Regions only) KMS key pair, and \
   the public key from your peer's NIST-standard elliptic curve or SM2 (China Regions only) key \
   pair. The public key can be from another asymmetric KMS key pair or from a key pair generated \
   outside of KMS, but both key pairs must be on the same elliptic curve.\n\
  \   \n\
  \    The KMS key that you use for this operation must be in a compatible key state. For details, \
   see {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html}Key states of KMS \
   keys} in the {i Key Management Service Developer Guide}.\n\
  \    \n\
  \      {b Cross-account use}: Yes. To perform this operation with a KMS key in a different \
   Amazon Web Services account, specify the key ARN or alias ARN in the value of the [KeyId] \
   parameter.\n\
  \     \n\
  \       {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:DeriveSharedSecret} \
   (key policy)\n\
  \      \n\
  \        {b Related operations:} \n\
  \       \n\
  \        {ul\n\
  \              {-   [CreateKey] \n\
  \                  \n\
  \                   }\n\
  \              {-   [GetPublicKey] \n\
  \                  \n\
  \                   }\n\
  \              {-   [DescribeKey] \n\
  \                  \n\
  \                   }\n\
  \              }\n\
  \    {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \   "]

module DescribeCustomKeyStores : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CustomKeyStoreNotFoundException of custom_key_store_not_found_exception
    | `InvalidMarkerException of invalid_marker_exception
    | `KMSInternalException of kms_internal_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_custom_key_stores_request ->
    ( describe_custom_key_stores_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `CustomKeyStoreNotFoundException of custom_key_store_not_found_exception
      | `InvalidMarkerException of invalid_marker_exception
      | `KMSInternalException of kms_internal_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_custom_key_stores_request ->
    ( describe_custom_key_stores_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `CustomKeyStoreNotFoundException of custom_key_store_not_found_exception
      | `InvalidMarkerException of invalid_marker_exception
      | `KMSInternalException of kms_internal_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Gets information about \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-store-overview.html}custom key \
   stores} in the account and Region.\n\n\
  \  This operation is part of the custom key stores feature in KMS, which combines the \
   convenience and extensive integration of KMS with the isolation and control of a key store that \
   you own and manage.\n\
  \ \n\
  \  By default, this operation returns information about all custom key stores in the account and \
   Region. To get only information about a particular custom key store, use either the \
   [CustomKeyStoreName] or [CustomKeyStoreId] parameter (but not both).\n\
  \  \n\
  \   To determine whether the custom key store is connected to its CloudHSM cluster or external \
   key store proxy, use the [ConnectionState] element in the response. If an attempt to connect \
   the custom key store failed, the [ConnectionState] value is [FAILED] and the \
   [ConnectionErrorCode] element in the response indicates the cause of the failure. For help \
   interpreting the [ConnectionErrorCode], see [CustomKeyStoresListEntry].\n\
  \   \n\
  \    Custom key stores have a [DISCONNECTED] connection state if the key store has never been \
   connected or you used the [DisconnectCustomKeyStore] operation to disconnect it. Otherwise, the \
   connection state is CONNECTED. If your custom key store connection state is [CONNECTED] but you \
   are having trouble using it, verify that the backing store is active and available. For an \
   CloudHSM key store, verify that the associated CloudHSM cluster is active and contains the \
   minimum number of HSMs required for the operation, if any. For an external key store, verify \
   that the external key store proxy and its associated external key manager are reachable and \
   enabled.\n\
  \    \n\
  \      For help repairing your CloudHSM key store, see the \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/fix-keystore.html}Troubleshooting \
   CloudHSM key stores}. For help repairing your external key store, see the \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/xks-troubleshooting.html}Troubleshooting \
   external key stores}. Both topics are in the {i Key Management Service Developer Guide}.\n\
  \     \n\
  \       {b Cross-account use}: No. You cannot perform this operation on a custom key store in a \
   different Amazon Web Services account.\n\
  \      \n\
  \        {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:DescribeCustomKeyStores} \
   (IAM policy)\n\
  \       \n\
  \         {b Related operations:} \n\
  \        \n\
  \         {ul\n\
  \               {-   [ConnectCustomKeyStore] \n\
  \                   \n\
  \                    }\n\
  \               {-   [CreateCustomKeyStore] \n\
  \                   \n\
  \                    }\n\
  \               {-   [DeleteCustomKeyStore] \n\
  \                   \n\
  \                    }\n\
  \               {-   [DisconnectCustomKeyStore] \n\
  \                   \n\
  \                    }\n\
  \               {-   [UpdateCustomKeyStore] \n\
  \                   \n\
  \                    }\n\
  \               }\n\
  \    {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \   "]

module DescribeKey : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DependencyTimeoutException of dependency_timeout_exception
    | `InvalidArnException of invalid_arn_exception
    | `KMSInternalException of kms_internal_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_key_request ->
    ( describe_key_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `InvalidArnException of invalid_arn_exception
      | `KMSInternalException of kms_internal_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_key_request ->
    ( describe_key_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `InvalidArnException of invalid_arn_exception
      | `KMSInternalException of kms_internal_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Provides detailed information about a KMS key. You can run [DescribeKey] on a \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#customer-mgn-key}customer \
   managed key} or an \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#aws-managed-key}Amazon \
   Web Services managed key}.\n\n\
  \ This detailed information includes the key ARN, creation date (and deletion date, if \
   applicable), the key state, and the origin and expiration date (if any) of the key material. It \
   includes fields, like [KeySpec], that help you distinguish different types of KMS keys. It also \
   displays the key usage (encryption, signing, or generating and verifying MACs) and the \
   algorithms that the KMS key supports. \n\
  \ \n\
  \  For \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/multi-region-keys-overview.html}multi-Region \
   keys}, [DescribeKey] displays the primary key and all related replica keys. For KMS keys in \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/keystore-cloudhsm.html}CloudHSM key \
   stores}, it includes information about the key store, such as the key store ID and the CloudHSM \
   cluster ID. For KMS keys in \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/keystore-external.html}external key \
   stores}, it includes the custom key store ID and the ID of the external key.\n\
  \  \n\
  \    [DescribeKey] does not return the following information:\n\
  \   \n\
  \    {ul\n\
  \          {-  Aliases associated with the KMS key. To get this information, use [ListAliases].\n\
  \              \n\
  \               }\n\
  \          {-  Whether automatic key rotation is enabled on the KMS key. To get this \
   information, use [GetKeyRotationStatus]. Also, some key states prevent a KMS key from being \
   automatically rotated. For details, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/rotate-keys.html#rotate-keys-how-it-works}How \
   key rotation works} in the {i Key Management Service Developer Guide}.\n\
  \              \n\
  \               }\n\
  \          {-  Tags on the KMS key. To get this information, use [ListResourceTags].\n\
  \              \n\
  \               }\n\
  \          {-  Key policies and grants on the KMS key. To get this information, use \
   [GetKeyPolicy] and [ListGrants].\n\
  \              \n\
  \               }\n\
  \          }\n\
  \   In general, [DescribeKey] is a non-mutating operation. It returns data about KMS keys, but \
   doesn't change them. However, Amazon Web Services services use [DescribeKey] to create \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#aws-managed-key}Amazon \
   Web Services managed keys} from a {i predefined Amazon Web Services alias} with no key ID.\n\
  \   \n\
  \     {b Cross-account use}: Yes. To perform this operation with a KMS key in a different Amazon \
   Web Services account, specify the key ARN or alias ARN in the value of the [KeyId] parameter.\n\
  \    \n\
  \      {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:DescribeKey} \
   (key policy)\n\
  \     \n\
  \       {b Related operations:} \n\
  \      \n\
  \       {ul\n\
  \             {-   [GetKeyPolicy] \n\
  \                 \n\
  \                  }\n\
  \             {-   [GetKeyRotationStatus] \n\
  \                 \n\
  \                  }\n\
  \             {-   [ListAliases] \n\
  \                 \n\
  \                  }\n\
  \             {-   [ListGrants] \n\
  \                 \n\
  \                  }\n\
  \             {-   [ListKeys] \n\
  \                 \n\
  \                  }\n\
  \             {-   [ListResourceTags] \n\
  \                 \n\
  \                  }\n\
  \             {-   [ListRetirableGrants] \n\
  \                 \n\
  \                  }\n\
  \             }\n\
  \    {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \   "]

module DisableKey : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DependencyTimeoutException of dependency_timeout_exception
    | `InvalidArnException of invalid_arn_exception
    | `KMSInternalException of kms_internal_exception
    | `KMSInvalidStateException of kms_invalid_state_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    disable_key_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `InvalidArnException of invalid_arn_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    disable_key_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `InvalidArnException of invalid_arn_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Sets the state of a KMS key to disabled. This change temporarily prevents use of the KMS key \
   for \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-cryptography.html#cryptographic-operations}cryptographic \
   operations}. \n\n\
  \ The KMS key that you use for this operation must be in a compatible key state. For more \
   information about how key state affects the use of a KMS key, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html}Key states of KMS keys} \
   in the {i  {i Key Management Service Developer Guide} }.\n\
  \ \n\
  \   {b Cross-account use}: No. You cannot perform this operation on a KMS key in a different \
   Amazon Web Services account.\n\
  \  \n\
  \    {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:DisableKey} \
   (key policy)\n\
  \   \n\
  \     {b Related operations}: [EnableKey] \n\
  \    \n\
  \      {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \     "]

module DisableKeyRotation : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DependencyTimeoutException of dependency_timeout_exception
    | `DisabledException of disabled_exception
    | `InvalidArnException of invalid_arn_exception
    | `KMSInternalException of kms_internal_exception
    | `KMSInvalidStateException of kms_invalid_state_exception
    | `NotFoundException of not_found_exception
    | `UnsupportedOperationException of unsupported_operation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    disable_key_rotation_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `DisabledException of disabled_exception
      | `InvalidArnException of invalid_arn_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception
      | `UnsupportedOperationException of unsupported_operation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    disable_key_rotation_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `DisabledException of disabled_exception
      | `InvalidArnException of invalid_arn_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception
      | `UnsupportedOperationException of unsupported_operation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Disables \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/rotating-keys-enable-disable.html}automatic \
   rotation of the key material} of the specified symmetric encryption KMS key.\n\n\
  \ Automatic key rotation is supported only on symmetric encryption KMS keys. You cannot enable \
   automatic rotation of \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/symmetric-asymmetric.html}asymmetric \
   KMS keys}, {{:https://docs.aws.amazon.com/kms/latest/developerguide/hmac.html}HMAC KMS keys}, \
   KMS keys with \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/importing-keys.html}imported key \
   material}, or KMS keys in a \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-store-overview.html}custom key \
   store}. To enable or disable automatic rotation of a set of related \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/rotate-keys.html#multi-region-rotate}multi-Region \
   keys}, set the property on the primary key.\n\
  \ \n\
  \  You can enable ([EnableKeyRotation]) and disable automatic rotation of the key material in \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#customer-mgn-key}customer \
   managed KMS keys}. Key material rotation of \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#aws-managed-key}Amazon \
   Web Services managed KMS keys} is not configurable. KMS always rotates the key material for \
   every year. Rotation of \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#aws-owned-key}Amazon Web \
   Services owned KMS keys} varies.\n\
  \  \n\
  \    In May 2022, KMS changed the rotation schedule for Amazon Web Services managed keys from \
   every three years to every year. For details, see [EnableKeyRotation].\n\
  \    \n\
  \      The KMS key that you use for this operation must be in a compatible key state. For \
   details, see {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html}Key states \
   of KMS keys} in the {i Key Management Service Developer Guide}.\n\
  \      \n\
  \        {b Cross-account use}: No. You cannot perform this operation on a KMS key in a \
   different Amazon Web Services account.\n\
  \       \n\
  \         {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:DisableKeyRotation} \
   (key policy)\n\
  \        \n\
  \          {b Related operations:} \n\
  \         \n\
  \          {ul\n\
  \                {-   [EnableKeyRotation] \n\
  \                    \n\
  \                     }\n\
  \                {-   [GetKeyRotationStatus] \n\
  \                    \n\
  \                     }\n\
  \                {-   [ListKeyRotations] \n\
  \                    \n\
  \                     }\n\
  \                {-   [RotateKeyOnDemand] \n\
  \                    \n\
  \                     }\n\
  \                }\n\
  \    {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \   "]

module DisconnectCustomKeyStore : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CustomKeyStoreInvalidStateException of custom_key_store_invalid_state_exception
    | `CustomKeyStoreNotFoundException of custom_key_store_not_found_exception
    | `KMSInternalException of kms_internal_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    disconnect_custom_key_store_request ->
    ( disconnect_custom_key_store_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `CustomKeyStoreInvalidStateException of custom_key_store_invalid_state_exception
      | `CustomKeyStoreNotFoundException of custom_key_store_not_found_exception
      | `KMSInternalException of kms_internal_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    disconnect_custom_key_store_request ->
    ( disconnect_custom_key_store_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `CustomKeyStoreInvalidStateException of custom_key_store_invalid_state_exception
      | `CustomKeyStoreNotFoundException of custom_key_store_not_found_exception
      | `KMSInternalException of kms_internal_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Disconnects the \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-store-overview.html}custom key \
   store} from its backing key store. This operation disconnects an CloudHSM key store from its \
   associated CloudHSM cluster or disconnects an external key store from the external key store \
   proxy that communicates with your external key manager.\n\n\
  \  This operation is part of the custom key stores feature in KMS, which combines the \
   convenience and extensive integration of KMS with the isolation and control of a key store that \
   you own and manage.\n\
  \ \n\
  \  While a custom key store is disconnected, you can manage the custom key store and its KMS \
   keys, but you cannot create or use its KMS keys. You can reconnect the custom key store at any \
   time.\n\
  \  \n\
  \    While a custom key store is disconnected, all attempts to create KMS keys in the custom key \
   store or to use existing KMS keys in \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-cryptography.html#cryptographic-operations}cryptographic \
   operations} will fail. This action can prevent users from storing and accessing sensitive data.\n\
  \    \n\
  \      When you disconnect a custom key store, its [ConnectionState] changes to [Disconnected]. \
   To find the connection state of a custom key store, use the [DescribeCustomKeyStores] \
   operation. To reconnect a custom key store, use the [ConnectCustomKeyStore] operation.\n\
  \      \n\
  \       If the operation succeeds, it returns a JSON object with no properties.\n\
  \       \n\
  \         {b Cross-account use}: No. You cannot perform this operation on a custom key store in \
   a different Amazon Web Services account.\n\
  \        \n\
  \          {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:DisconnectCustomKeyStore} \
   (IAM policy)\n\
  \         \n\
  \           {b Related operations:} \n\
  \          \n\
  \           {ul\n\
  \                 {-   [ConnectCustomKeyStore] \n\
  \                     \n\
  \                      }\n\
  \                 {-   [CreateCustomKeyStore] \n\
  \                     \n\
  \                      }\n\
  \                 {-   [DeleteCustomKeyStore] \n\
  \                     \n\
  \                      }\n\
  \                 {-   [DescribeCustomKeyStores] \n\
  \                     \n\
  \                      }\n\
  \                 {-   [UpdateCustomKeyStore] \n\
  \                     \n\
  \                      }\n\
  \                 }\n\
  \    {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \   "]

module EnableKey : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DependencyTimeoutException of dependency_timeout_exception
    | `InvalidArnException of invalid_arn_exception
    | `KMSInternalException of kms_internal_exception
    | `KMSInvalidStateException of kms_invalid_state_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    enable_key_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `InvalidArnException of invalid_arn_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    enable_key_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `InvalidArnException of invalid_arn_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Sets the key state of a KMS key to enabled. This allows you to use the KMS key for \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-cryptography.html#cryptographic-operations}cryptographic \
   operations}. \n\n\
  \ The KMS key that you use for this operation must be in a compatible key state. For details, \
   see {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html}Key states of KMS \
   keys} in the {i Key Management Service Developer Guide}.\n\
  \ \n\
  \   {b Cross-account use}: No. You cannot perform this operation on a KMS key in a different \
   Amazon Web Services account.\n\
  \  \n\
  \    {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:EnableKey} \
   (key policy)\n\
  \   \n\
  \     {b Related operations}: [DisableKey] \n\
  \    \n\
  \      {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \     "]

module EnableKeyRotation : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DependencyTimeoutException of dependency_timeout_exception
    | `DisabledException of disabled_exception
    | `InvalidArnException of invalid_arn_exception
    | `KMSInternalException of kms_internal_exception
    | `KMSInvalidStateException of kms_invalid_state_exception
    | `NotFoundException of not_found_exception
    | `UnsupportedOperationException of unsupported_operation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    enable_key_rotation_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `DisabledException of disabled_exception
      | `InvalidArnException of invalid_arn_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception
      | `UnsupportedOperationException of unsupported_operation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    enable_key_rotation_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `DisabledException of disabled_exception
      | `InvalidArnException of invalid_arn_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception
      | `UnsupportedOperationException of unsupported_operation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Enables \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/rotating-keys-enable-disable.html}automatic \
   rotation of the key material} of the specified symmetric encryption KMS key. \n\n\
  \ By default, when you enable automatic rotation of a \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#customer-mgn-key}customer \
   managed KMS key}, KMS rotates the key material of the KMS key one year (approximately 365 days) \
   from the enable date and every year thereafter. You can use the optional [RotationPeriodInDays] \
   parameter to specify a custom rotation period when you enable key rotation, or you can use \
   [RotationPeriodInDays] to modify the rotation period of a key that you previously enabled \
   automatic key rotation on.\n\
  \ \n\
  \  You can monitor rotation of the key material for your KMS keys in CloudTrail and Amazon \
   CloudWatch. To disable rotation of the key material in a customer managed KMS key, use the \
   [DisableKeyRotation] operation. You can use the [GetKeyRotationStatus] operation to identify \
   any in progress rotations. You can use the [ListKeyRotations] operation to view the details of \
   completed rotations.\n\
  \  \n\
  \   Automatic key rotation is supported only on symmetric encryption KMS keys. You cannot enable \
   automatic rotation of \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/symmetric-asymmetric.html}asymmetric \
   KMS keys}, {{:https://docs.aws.amazon.com/kms/latest/developerguide/hmac.html}HMAC KMS keys}, \
   KMS keys with \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/importing-keys.html}imported key \
   material}, or KMS keys in a \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-store-overview.html}custom key \
   store}. To enable or disable automatic rotation of a set of related \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/rotate-keys.html#multi-region-rotate}multi-Region \
   keys}, set the property on the primary key. \n\
  \   \n\
  \    You cannot enable or disable automatic rotation of \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#aws-managed-key}Amazon \
   Web Services managed KMS keys}. KMS always rotates the key material of Amazon Web Services \
   managed keys every year. Rotation of \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#aws-owned-key}Amazon Web \
   Services owned KMS keys} is managed by the Amazon Web Services service that owns the key.\n\
  \    \n\
  \      In May 2022, KMS changed the rotation schedule for Amazon Web Services managed keys from \
   every three years (approximately 1,095 days) to every year (approximately 365 days).\n\
  \      \n\
  \       New Amazon Web Services managed keys are automatically rotated one year after they are \
   created, and approximately every year thereafter. \n\
  \       \n\
  \        Existing Amazon Web Services managed keys are automatically rotated one year after \
   their most recent rotation, and every year thereafter.\n\
  \        \n\
  \          The KMS key that you use for this operation must be in a compatible key state. For \
   details, see {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html}Key states \
   of KMS keys} in the {i Key Management Service Developer Guide}.\n\
  \          \n\
  \            {b Cross-account use}: No. You cannot perform this operation on a KMS key in a \
   different Amazon Web Services account.\n\
  \           \n\
  \             {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:EnableKeyRotation} \
   (key policy)\n\
  \            \n\
  \              {b Related operations:} \n\
  \             \n\
  \              {ul\n\
  \                    {-   [DisableKeyRotation] \n\
  \                        \n\
  \                         }\n\
  \                    {-   [GetKeyRotationStatus] \n\
  \                        \n\
  \                         }\n\
  \                    {-   [ListKeyRotations] \n\
  \                        \n\
  \                         }\n\
  \                    {-   [RotateKeyOnDemand] \n\
  \                        \n\
  \                          You can perform on-demand ([RotateKeyOnDemand]) rotation of the key \
   material in customer managed KMS keys, regardless of whether or not automatic key rotation is \
   enabled.\n\
  \                          \n\
  \                            }\n\
  \                    }\n\
  \    {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \   "]

module Encrypt : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DependencyTimeoutException of dependency_timeout_exception
    | `DisabledException of disabled_exception
    | `DryRunOperationException of dry_run_operation_exception
    | `InvalidGrantTokenException of invalid_grant_token_exception
    | `InvalidKeyUsageException of invalid_key_usage_exception
    | `KeyUnavailableException of key_unavailable_exception
    | `KMSInternalException of kms_internal_exception
    | `KMSInvalidStateException of kms_invalid_state_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    encrypt_request ->
    ( encrypt_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `DisabledException of disabled_exception
      | `DryRunOperationException of dry_run_operation_exception
      | `InvalidGrantTokenException of invalid_grant_token_exception
      | `InvalidKeyUsageException of invalid_key_usage_exception
      | `KeyUnavailableException of key_unavailable_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    encrypt_request ->
    ( encrypt_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `DisabledException of disabled_exception
      | `DryRunOperationException of dry_run_operation_exception
      | `InvalidGrantTokenException of invalid_grant_token_exception
      | `InvalidKeyUsageException of invalid_key_usage_exception
      | `KeyUnavailableException of key_unavailable_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Encrypts plaintext of up to 4,096 bytes using a KMS key. You can use a symmetric or asymmetric \
   KMS key with a [KeyUsage] of [ENCRYPT_DECRYPT].\n\n\
  \ You can use this operation to encrypt small amounts of arbitrary data, such as a personal \
   identifier or database password, or other sensitive information. You don't need to use the \
   [Encrypt] operation to encrypt a data key. The [GenerateDataKey] and [GenerateDataKeyPair] \
   operations return a plaintext data key and an encrypted copy of that data key.\n\
  \ \n\
  \  If you use a symmetric encryption KMS key, you can use an encryption context to add \
   additional security to your encryption operation. If you specify an [EncryptionContext] when \
   encrypting data, you must specify the same encryption context (a case-sensitive exact match) \
   when decrypting the data. Otherwise, the request to decrypt fails with an \
   [InvalidCiphertextException]. For more information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/encrypt_context.html}Encryption \
   Context} in the {i Key Management Service Developer Guide}.\n\
  \  \n\
  \   If you specify an asymmetric KMS key, you must also specify the encryption algorithm. The \
   algorithm must be compatible with the KMS key spec.\n\
  \   \n\
  \     When you use an asymmetric KMS key to encrypt or reencrypt data, be sure to record the KMS \
   key and encryption algorithm that you choose. You will be required to provide the same KMS key \
   and encryption algorithm when you decrypt the data. If the KMS key and algorithm do not match \
   the values used to encrypt the data, the decrypt operation fails.\n\
  \     \n\
  \      You are not required to supply the key ID and encryption algorithm when you decrypt with \
   symmetric encryption KMS keys because KMS stores this information in the ciphertext blob. KMS \
   cannot store metadata in ciphertext generated with asymmetric keys. The standard format for \
   asymmetric key ciphertext does not include configurable fields.\n\
  \      \n\
  \        The maximum size of the data that you can encrypt varies with the type of KMS key and \
   the encryption algorithm that you choose.\n\
  \        \n\
  \         {ul\n\
  \               {-  Symmetric encryption KMS keys\n\
  \                   \n\
  \                    {ul\n\
  \                          {-   [SYMMETRIC_DEFAULT]: 4096 bytes\n\
  \                              \n\
  \                               }\n\
  \                          \n\
  \                }\n\
  \                 }\n\
  \               {-   [RSA_2048] \n\
  \                   \n\
  \                    {ul\n\
  \                          {-   [RSAES_OAEP_SHA_1]: 214 bytes\n\
  \                              \n\
  \                               }\n\
  \                          {-   [RSAES_OAEP_SHA_256]: 190 bytes\n\
  \                              \n\
  \                               }\n\
  \                          \n\
  \                }\n\
  \                 }\n\
  \               {-   [RSA_3072] \n\
  \                   \n\
  \                    {ul\n\
  \                          {-   [RSAES_OAEP_SHA_1]: 342 bytes\n\
  \                              \n\
  \                               }\n\
  \                          {-   [RSAES_OAEP_SHA_256]: 318 bytes\n\
  \                              \n\
  \                               }\n\
  \                          \n\
  \                }\n\
  \                 }\n\
  \               {-   [RSA_4096] \n\
  \                   \n\
  \                    {ul\n\
  \                          {-   [RSAES_OAEP_SHA_1]: 470 bytes\n\
  \                              \n\
  \                               }\n\
  \                          {-   [RSAES_OAEP_SHA_256]: 446 bytes\n\
  \                              \n\
  \                               }\n\
  \                          \n\
  \                }\n\
  \                 }\n\
  \               {-   [SM2PKE]: 1024 bytes (China Regions only)\n\
  \                   \n\
  \                    }\n\
  \               }\n\
  \   The KMS key that you use for this operation must be in a compatible key state. For details, \
   see {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html}Key states of KMS \
   keys} in the {i Key Management Service Developer Guide}.\n\
  \   \n\
  \     {b Cross-account use}: Yes. To perform this operation with a KMS key in a different Amazon \
   Web Services account, specify the key ARN or alias ARN in the value of the [KeyId] parameter.\n\
  \    \n\
  \      {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:Encrypt} \
   (key policy)\n\
  \     \n\
  \       {b Related operations:} \n\
  \      \n\
  \       {ul\n\
  \             {-   [Decrypt] \n\
  \                 \n\
  \                  }\n\
  \             {-   [GenerateDataKey] \n\
  \                 \n\
  \                  }\n\
  \             {-   [GenerateDataKeyPair] \n\
  \                 \n\
  \                  }\n\
  \             }\n\
  \    {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \   "]

module GenerateDataKey : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DependencyTimeoutException of dependency_timeout_exception
    | `DisabledException of disabled_exception
    | `DryRunOperationException of dry_run_operation_exception
    | `InvalidGrantTokenException of invalid_grant_token_exception
    | `InvalidKeyUsageException of invalid_key_usage_exception
    | `KeyUnavailableException of key_unavailable_exception
    | `KMSInternalException of kms_internal_exception
    | `KMSInvalidStateException of kms_invalid_state_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    generate_data_key_request ->
    ( generate_data_key_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `DisabledException of disabled_exception
      | `DryRunOperationException of dry_run_operation_exception
      | `InvalidGrantTokenException of invalid_grant_token_exception
      | `InvalidKeyUsageException of invalid_key_usage_exception
      | `KeyUnavailableException of key_unavailable_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    generate_data_key_request ->
    ( generate_data_key_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `DisabledException of disabled_exception
      | `DryRunOperationException of dry_run_operation_exception
      | `InvalidGrantTokenException of invalid_grant_token_exception
      | `InvalidKeyUsageException of invalid_key_usage_exception
      | `KeyUnavailableException of key_unavailable_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a unique symmetric data key for use outside of KMS. This operation returns a plaintext \
   copy of the data key and a copy that is encrypted under a symmetric encryption KMS key that you \
   specify. The bytes in the plaintext key are random; they are not related to the caller or the \
   KMS key. You can use the plaintext key to encrypt your data outside of KMS and store the \
   encrypted data key with the encrypted data.\n\n\
  \ To generate a data key, specify the symmetric encryption KMS key that will be used to encrypt \
   the data key. You cannot use an asymmetric KMS key to encrypt data keys. To get the type of \
   your KMS key, use the [DescribeKey] operation.\n\
  \ \n\
  \  You must also specify the length of the data key. Use either the [KeySpec] or [NumberOfBytes] \
   parameters (but not both). For 128-bit and 256-bit data keys, use the [KeySpec] parameter.\n\
  \  \n\
  \   To generate a 128-bit SM4 data key (China Regions only), specify a [KeySpec] value of \
   [AES_128] or a [NumberOfBytes] value of [16]. The symmetric encryption key used in China \
   Regions to encrypt your data key is an SM4 encryption key.\n\
  \   \n\
  \    To get only an encrypted copy of the data key, use [GenerateDataKeyWithoutPlaintext]. To \
   generate an asymmetric data key pair, use the [GenerateDataKeyPair] or \
   [GenerateDataKeyPairWithoutPlaintext] operation. To get a cryptographically secure random byte \
   string, use [GenerateRandom].\n\
  \    \n\
  \     You can use an optional encryption context to add additional security to the encryption \
   operation. If you specify an [EncryptionContext], you must specify the same encryption context \
   (a case-sensitive exact match) when decrypting the encrypted data key. Otherwise, the request \
   to decrypt fails with an [InvalidCiphertextException]. For more information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/encrypt_context.html}Encryption \
   Context} in the {i Key Management Service Developer Guide}.\n\
  \     \n\
  \       [GenerateDataKey] also supports \
   {{:https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/nitro-enclave.html}Amazon Web Services \
   Nitro Enclaves}, which provide an isolated compute environment in Amazon EC2. To call \
   [GenerateDataKey] for an Amazon Web Services Nitro enclave or NitroTPM, use the \
   {{:https://docs.aws.amazon.com/enclaves/latest/user/developing-applications.html#sdk}Amazon Web \
   Services Nitro Enclaves SDK} or any Amazon Web Services SDK. Use the [Recipient] parameter to \
   provide the attestation document for the attested environment. [GenerateDataKey] returns a copy \
   of the data key encrypted under the specified KMS key, as usual. But instead of a plaintext \
   copy of the data key, the response includes a copy of the data key encrypted under the public \
   key from the attestation document ([CiphertextForRecipient]). For information about the \
   interaction between KMS and Amazon Web Services Nitro Enclaves or Amazon Web Services NitroTPM, \
   see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/cryptographic-attestation.html}Cryptographic \
   attestation support in KMS} in the {i Key Management Service Developer Guide}.\n\
  \      \n\
  \       The KMS key that you use for this operation must be in a compatible key state. For \
   details, see {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html}Key states \
   of KMS keys} in the {i Key Management Service Developer Guide}.\n\
  \       \n\
  \         {b How to use your data key} \n\
  \        \n\
  \         We recommend that you use the following pattern to encrypt data locally in your \
   application. You can write your own code or use a client-side encryption library, such as the \
   {{:https://docs.aws.amazon.com/encryption-sdk/latest/developer-guide/}Amazon Web Services \
   Encryption SDK}, the \
   {{:https://docs.aws.amazon.com/dynamodb-encryption-client/latest/devguide/}Amazon DynamoDB \
   Encryption Client}, or \
   {{:https://docs.aws.amazon.com/AmazonS3/latest/dev/UsingClientSideEncryption.html}Amazon S3 \
   client-side encryption} to do these tasks for you.\n\
  \         \n\
  \          To encrypt data outside of KMS:\n\
  \          \n\
  \           {ol\n\
  \                 {-  Use the [GenerateDataKey] operation to get a data key.\n\
  \                     \n\
  \                      }\n\
  \                 {-  Use the plaintext data key (in the [Plaintext] field of the response) to \
   encrypt your data outside of KMS. Then erase the plaintext data key from memory.\n\
  \                     \n\
  \                      }\n\
  \                 {-  Store the encrypted data key (in the [CiphertextBlob] field of the \
   response) with the encrypted data.\n\
  \                     \n\
  \                      }\n\
  \                 }\n\
  \   To decrypt data outside of KMS:\n\
  \   \n\
  \    {ol\n\
  \          {-  Use the [Decrypt] operation to decrypt the encrypted data key. The operation \
   returns a plaintext copy of the data key.\n\
  \              \n\
  \               }\n\
  \          {-  Use the plaintext data key to decrypt data outside of KMS, then erase the \
   plaintext data key from memory.\n\
  \              \n\
  \               }\n\
  \          }\n\
  \    {b Cross-account use}: Yes. To perform this operation with a KMS key in a different Amazon \
   Web Services account, specify the key ARN or alias ARN in the value of the [KeyId] parameter.\n\
  \   \n\
  \     {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:GenerateDataKey} \
   (key policy)\n\
  \    \n\
  \      {b Related operations:} \n\
  \     \n\
  \      {ul\n\
  \            {-   [Decrypt] \n\
  \                \n\
  \                 }\n\
  \            {-   [Encrypt] \n\
  \                \n\
  \                 }\n\
  \            {-   [GenerateDataKeyPair] \n\
  \                \n\
  \                 }\n\
  \            {-   [GenerateDataKeyPairWithoutPlaintext] \n\
  \                \n\
  \                 }\n\
  \            {-   [GenerateDataKeyWithoutPlaintext] \n\
  \                \n\
  \                 }\n\
  \            }\n\
  \    {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \   "]

module GenerateDataKeyPair : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DependencyTimeoutException of dependency_timeout_exception
    | `DisabledException of disabled_exception
    | `DryRunOperationException of dry_run_operation_exception
    | `InvalidGrantTokenException of invalid_grant_token_exception
    | `InvalidKeyUsageException of invalid_key_usage_exception
    | `KeyUnavailableException of key_unavailable_exception
    | `KMSInternalException of kms_internal_exception
    | `KMSInvalidStateException of kms_invalid_state_exception
    | `NotFoundException of not_found_exception
    | `UnsupportedOperationException of unsupported_operation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    generate_data_key_pair_request ->
    ( generate_data_key_pair_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `DisabledException of disabled_exception
      | `DryRunOperationException of dry_run_operation_exception
      | `InvalidGrantTokenException of invalid_grant_token_exception
      | `InvalidKeyUsageException of invalid_key_usage_exception
      | `KeyUnavailableException of key_unavailable_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception
      | `UnsupportedOperationException of unsupported_operation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    generate_data_key_pair_request ->
    ( generate_data_key_pair_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `DisabledException of disabled_exception
      | `DryRunOperationException of dry_run_operation_exception
      | `InvalidGrantTokenException of invalid_grant_token_exception
      | `InvalidKeyUsageException of invalid_key_usage_exception
      | `KeyUnavailableException of key_unavailable_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception
      | `UnsupportedOperationException of unsupported_operation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a unique asymmetric data key pair for use outside of KMS. This operation returns a \
   plaintext public key, a plaintext private key, and a copy of the private key that is encrypted \
   under the symmetric encryption KMS key you specify. You can use the data key pair to perform \
   asymmetric cryptography and implement digital signatures outside of KMS. The bytes in the keys \
   are random; they are not related to the caller or to the KMS key that is used to encrypt the \
   private key. \n\n\
  \ You can use the public key that [GenerateDataKeyPair] returns to encrypt data or verify a \
   signature outside of KMS. Then, store the encrypted private key with the data. When you are \
   ready to decrypt data or sign a message, you can use the [Decrypt] operation to decrypt the \
   encrypted private key.\n\
  \ \n\
  \  To generate a data key pair, you must specify a symmetric encryption KMS key to encrypt the \
   private key in a data key pair. You cannot use an asymmetric KMS key or a KMS key in a custom \
   key store. To get the type and origin of your KMS key, use the [DescribeKey] operation. \n\
  \  \n\
  \   Use the [KeyPairSpec] parameter to choose an RSA or Elliptic Curve (ECC) data key pair. In \
   China Regions, you can also choose an SM2 data key pair. KMS recommends that you use ECC key \
   pairs for signing, and use RSA and SM2 key pairs for either encryption or signing, but not \
   both. However, KMS cannot enforce any restrictions on the use of data key pairs outside of KMS.\n\
  \   \n\
  \    If you are using the data key pair to encrypt data, or for any operation where you don't \
   immediately need a private key, consider using the [GenerateDataKeyPairWithoutPlaintext] \
   operation. [GenerateDataKeyPairWithoutPlaintext] returns a plaintext public key and an \
   encrypted private key, but omits the plaintext private key that you need only to decrypt \
   ciphertext or sign a message. Later, when you need to decrypt the data or sign a message, use \
   the [Decrypt] operation to decrypt the encrypted private key in the data key pair.\n\
  \    \n\
  \      [GenerateDataKeyPair] returns a unique data key pair for each request. The bytes in the \
   keys are random; they are not related to the caller or the KMS key that is used to encrypt the \
   private key. The public key is a DER-encoded X.509 SubjectPublicKeyInfo, as specified in \
   {{:https://tools.ietf.org/html/rfc5280}RFC 5280}. The private key is a DER-encoded PKCS8 \
   PrivateKeyInfo, as specified in {{:https://tools.ietf.org/html/rfc5958}RFC 5958}.\n\
  \     \n\
  \       [GenerateDataKeyPair] also supports \
   {{:https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/nitro-enclave.html}Amazon Web Services \
   Nitro Enclaves}, which provide an isolated compute environment in Amazon EC2. To call \
   [GenerateDataKeyPair] for an Amazon Web Services Nitro enclave or NitroTPM, use the \
   {{:https://docs.aws.amazon.com/enclaves/latest/user/developing-applications.html#sdk}Amazon Web \
   Services Nitro Enclaves SDK} or any Amazon Web Services SDK. Use the [Recipient] parameter to \
   provide the attestation document for the attested environment. [GenerateDataKeyPair] returns \
   the public data key and a copy of the private data key encrypted under the specified KMS key, \
   as usual. But instead of a plaintext copy of the private data key ([PrivateKeyPlaintext]), the \
   response includes a copy of the private data key encrypted under the public key from the \
   attestation document ([CiphertextForRecipient]). For information about the interaction between \
   KMS and Amazon Web Services Nitro Enclaves or Amazon Web Services NitroTPM, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/cryptographic-attestation.html}Cryptographic \
   attestation support in KMS} in the {i Key Management Service Developer Guide}.\n\
  \      \n\
  \       You can use an optional encryption context to add additional security to the encryption \
   operation. If you specify an [EncryptionContext], you must specify the same encryption context \
   (a case-sensitive exact match) when decrypting the encrypted data key. Otherwise, the request \
   to decrypt fails with an [InvalidCiphertextException]. For more information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/encrypt_context.html}Encryption \
   Context} in the {i Key Management Service Developer Guide}.\n\
  \       \n\
  \        The KMS key that you use for this operation must be in a compatible key state. For \
   details, see {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html}Key states \
   of KMS keys} in the {i Key Management Service Developer Guide}.\n\
  \        \n\
  \          {b Cross-account use}: Yes. To perform this operation with a KMS key in a different \
   Amazon Web Services account, specify the key ARN or alias ARN in the value of the [KeyId] \
   parameter.\n\
  \         \n\
  \           {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:GenerateDataKeyPair} \
   (key policy)\n\
  \          \n\
  \            {b Related operations:} \n\
  \           \n\
  \            {ul\n\
  \                  {-   [Decrypt] \n\
  \                      \n\
  \                       }\n\
  \                  {-   [Encrypt] \n\
  \                      \n\
  \                       }\n\
  \                  {-   [GenerateDataKey] \n\
  \                      \n\
  \                       }\n\
  \                  {-   [GenerateDataKeyPairWithoutPlaintext] \n\
  \                      \n\
  \                       }\n\
  \                  {-   [GenerateDataKeyWithoutPlaintext] \n\
  \                      \n\
  \                       }\n\
  \                  }\n\
  \    {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \   "]

module GenerateDataKeyPairWithoutPlaintext : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DependencyTimeoutException of dependency_timeout_exception
    | `DisabledException of disabled_exception
    | `DryRunOperationException of dry_run_operation_exception
    | `InvalidGrantTokenException of invalid_grant_token_exception
    | `InvalidKeyUsageException of invalid_key_usage_exception
    | `KeyUnavailableException of key_unavailable_exception
    | `KMSInternalException of kms_internal_exception
    | `KMSInvalidStateException of kms_invalid_state_exception
    | `NotFoundException of not_found_exception
    | `UnsupportedOperationException of unsupported_operation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    generate_data_key_pair_without_plaintext_request ->
    ( generate_data_key_pair_without_plaintext_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `DisabledException of disabled_exception
      | `DryRunOperationException of dry_run_operation_exception
      | `InvalidGrantTokenException of invalid_grant_token_exception
      | `InvalidKeyUsageException of invalid_key_usage_exception
      | `KeyUnavailableException of key_unavailable_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception
      | `UnsupportedOperationException of unsupported_operation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    generate_data_key_pair_without_plaintext_request ->
    ( generate_data_key_pair_without_plaintext_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `DisabledException of disabled_exception
      | `DryRunOperationException of dry_run_operation_exception
      | `InvalidGrantTokenException of invalid_grant_token_exception
      | `InvalidKeyUsageException of invalid_key_usage_exception
      | `KeyUnavailableException of key_unavailable_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception
      | `UnsupportedOperationException of unsupported_operation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a unique asymmetric data key pair for use outside of KMS. This operation returns a \
   plaintext public key and a copy of the private key that is encrypted under the symmetric \
   encryption KMS key you specify. Unlike [GenerateDataKeyPair], this operation does not return a \
   plaintext private key. The bytes in the keys are random; they are not related to the caller or \
   to the KMS key that is used to encrypt the private key. \n\n\
  \ You can use the public key that [GenerateDataKeyPairWithoutPlaintext] returns to encrypt data \
   or verify a signature outside of KMS. Then, store the encrypted private key with the data. When \
   you are ready to decrypt data or sign a message, you can use the [Decrypt] operation to decrypt \
   the encrypted private key.\n\
  \ \n\
  \  To generate a data key pair, you must specify a symmetric encryption KMS key to encrypt the \
   private key in a data key pair. You cannot use an asymmetric KMS key or a KMS key in a custom \
   key store. To get the type and origin of your KMS key, use the [DescribeKey] operation. \n\
  \  \n\
  \   Use the [KeyPairSpec] parameter to choose an RSA or Elliptic Curve (ECC) data key pair. In \
   China Regions, you can also choose an SM2 data key pair. KMS recommends that you use ECC key \
   pairs for signing, and use RSA and SM2 key pairs for either encryption or signing, but not \
   both. However, KMS cannot enforce any restrictions on the use of data key pairs outside of KMS.\n\
  \   \n\
  \     [GenerateDataKeyPairWithoutPlaintext] returns a unique data key pair for each request. The \
   bytes in the key are not related to the caller or KMS key that is used to encrypt the private \
   key. The public key is a DER-encoded X.509 SubjectPublicKeyInfo, as specified in \
   {{:https://tools.ietf.org/html/rfc5280}RFC 5280}.\n\
  \    \n\
  \     You can use an optional encryption context to add additional security to the encryption \
   operation. If you specify an [EncryptionContext], you must specify the same encryption context \
   (a case-sensitive exact match) when decrypting the encrypted data key. Otherwise, the request \
   to decrypt fails with an [InvalidCiphertextException]. For more information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/encrypt_context.html}Encryption \
   Context} in the {i Key Management Service Developer Guide}.\n\
  \     \n\
  \      The KMS key that you use for this operation must be in a compatible key state. For \
   details, see {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html}Key states \
   of KMS keys} in the {i Key Management Service Developer Guide}.\n\
  \      \n\
  \        {b Cross-account use}: Yes. To perform this operation with a KMS key in a different \
   Amazon Web Services account, specify the key ARN or alias ARN in the value of the [KeyId] \
   parameter.\n\
  \       \n\
  \         {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:GenerateDataKeyPairWithoutPlaintext} \
   (key policy)\n\
  \        \n\
  \          {b Related operations:} \n\
  \         \n\
  \          {ul\n\
  \                {-   [Decrypt] \n\
  \                    \n\
  \                     }\n\
  \                {-   [Encrypt] \n\
  \                    \n\
  \                     }\n\
  \                {-   [GenerateDataKey] \n\
  \                    \n\
  \                     }\n\
  \                {-   [GenerateDataKeyPair] \n\
  \                    \n\
  \                     }\n\
  \                {-   [GenerateDataKeyWithoutPlaintext] \n\
  \                    \n\
  \                     }\n\
  \                }\n\
  \    {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \   "]

module GenerateDataKeyWithoutPlaintext : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DependencyTimeoutException of dependency_timeout_exception
    | `DisabledException of disabled_exception
    | `DryRunOperationException of dry_run_operation_exception
    | `InvalidGrantTokenException of invalid_grant_token_exception
    | `InvalidKeyUsageException of invalid_key_usage_exception
    | `KeyUnavailableException of key_unavailable_exception
    | `KMSInternalException of kms_internal_exception
    | `KMSInvalidStateException of kms_invalid_state_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    generate_data_key_without_plaintext_request ->
    ( generate_data_key_without_plaintext_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `DisabledException of disabled_exception
      | `DryRunOperationException of dry_run_operation_exception
      | `InvalidGrantTokenException of invalid_grant_token_exception
      | `InvalidKeyUsageException of invalid_key_usage_exception
      | `KeyUnavailableException of key_unavailable_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    generate_data_key_without_plaintext_request ->
    ( generate_data_key_without_plaintext_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `DisabledException of disabled_exception
      | `DryRunOperationException of dry_run_operation_exception
      | `InvalidGrantTokenException of invalid_grant_token_exception
      | `InvalidKeyUsageException of invalid_key_usage_exception
      | `KeyUnavailableException of key_unavailable_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a unique symmetric data key for use outside of KMS. This operation returns a data key \
   that is encrypted under a symmetric encryption KMS key that you specify. The bytes in the key \
   are random; they are not related to the caller or to the KMS key.\n\n\
  \  [GenerateDataKeyWithoutPlaintext] is identical to the [GenerateDataKey] operation except that \
   it does not return a plaintext copy of the data key. \n\
  \ \n\
  \  This operation is useful for systems that need to encrypt data at some point, but not \
   immediately. When you need to encrypt the data, you call the [Decrypt] operation on the \
   encrypted copy of the key.\n\
  \  \n\
  \   It's also useful in distributed systems with different levels of trust. For example, you \
   might store encrypted data in containers. One component of your system creates new containers \
   and stores an encrypted data key with each container. Then, a different component puts the data \
   into the containers. That component first decrypts the data key, uses the plaintext data key to \
   encrypt data, puts the encrypted data into the container, and then destroys the plaintext data \
   key. In this system, the component that creates the containers never sees the plaintext data \
   key.\n\
  \   \n\
  \    To request an asymmetric data key pair, use the [GenerateDataKeyPair] or \
   [GenerateDataKeyPairWithoutPlaintext] operations.\n\
  \    \n\
  \     To generate a data key, you must specify the symmetric encryption KMS key that is used to \
   encrypt the data key. You cannot use an asymmetric KMS key or a key in a custom key store to \
   generate a data key. To get the type of your KMS key, use the [DescribeKey] operation.\n\
  \     \n\
  \      You must also specify the length of the data key. Use either the [KeySpec] or \
   [NumberOfBytes] parameters (but not both). For 128-bit and 256-bit data keys, use the [KeySpec] \
   parameter.\n\
  \      \n\
  \       To generate an SM4 data key (China Regions only), specify a [KeySpec] value of [AES_128] \
   or [NumberOfBytes] value of [16]. The symmetric encryption key used in China Regions to encrypt \
   your data key is an SM4 encryption key.\n\
  \       \n\
  \        If the operation succeeds, you will find the encrypted copy of the data key in the \
   [CiphertextBlob] field.\n\
  \        \n\
  \         You can use an optional encryption context to add additional security to the \
   encryption operation. If you specify an [EncryptionContext], you must specify the same \
   encryption context (a case-sensitive exact match) when decrypting the encrypted data key. \
   Otherwise, the request to decrypt fails with an [InvalidCiphertextException]. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/encrypt_context.html}Encryption \
   Context} in the {i Key Management Service Developer Guide}.\n\
  \         \n\
  \          The KMS key that you use for this operation must be in a compatible key state. For \
   details, see {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html}Key states \
   of KMS keys} in the {i Key Management Service Developer Guide}.\n\
  \          \n\
  \            {b Cross-account use}: Yes. To perform this operation with a KMS key in a different \
   Amazon Web Services account, specify the key ARN or alias ARN in the value of the [KeyId] \
   parameter.\n\
  \           \n\
  \             {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:GenerateDataKeyWithoutPlaintext} \
   (key policy)\n\
  \            \n\
  \              {b Related operations:} \n\
  \             \n\
  \              {ul\n\
  \                    {-   [Decrypt] \n\
  \                        \n\
  \                         }\n\
  \                    {-   [Encrypt] \n\
  \                        \n\
  \                         }\n\
  \                    {-   [GenerateDataKey] \n\
  \                        \n\
  \                         }\n\
  \                    {-   [GenerateDataKeyPair] \n\
  \                        \n\
  \                         }\n\
  \                    {-   [GenerateDataKeyPairWithoutPlaintext] \n\
  \                        \n\
  \                         }\n\
  \                    }\n\
  \    {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \   "]

module GenerateMac : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DisabledException of disabled_exception
    | `DryRunOperationException of dry_run_operation_exception
    | `InvalidGrantTokenException of invalid_grant_token_exception
    | `InvalidKeyUsageException of invalid_key_usage_exception
    | `KeyUnavailableException of key_unavailable_exception
    | `KMSInternalException of kms_internal_exception
    | `KMSInvalidStateException of kms_invalid_state_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    generate_mac_request ->
    ( generate_mac_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DisabledException of disabled_exception
      | `DryRunOperationException of dry_run_operation_exception
      | `InvalidGrantTokenException of invalid_grant_token_exception
      | `InvalidKeyUsageException of invalid_key_usage_exception
      | `KeyUnavailableException of key_unavailable_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    generate_mac_request ->
    ( generate_mac_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DisabledException of disabled_exception
      | `DryRunOperationException of dry_run_operation_exception
      | `InvalidGrantTokenException of invalid_grant_token_exception
      | `InvalidKeyUsageException of invalid_key_usage_exception
      | `KeyUnavailableException of key_unavailable_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Generates a hash-based message authentication code (HMAC) for a message using an HMAC KMS key \
   and a MAC algorithm that the key supports. HMAC KMS keys and the HMAC algorithms that KMS uses \
   conform to industry standards defined in {{:https://datatracker.ietf.org/doc/html/rfc2104}RFC \
   2104}.\n\n\
  \ You can use value that GenerateMac returns in the [VerifyMac] operation to demonstrate that \
   the original message has not changed. Also, because a secret key is used to create the hash, \
   you can verify that the party that generated the hash has the required secret key. You can also \
   use the raw result to implement HMAC-based algorithms such as key derivation functions. This \
   operation is part of KMS support for HMAC KMS keys. For details, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/hmac.html}HMAC keys in KMS} in the {i  \
   {i Key Management Service Developer Guide} }.\n\
  \ \n\
  \   Best practices recommend that you limit the time during which any signing mechanism, \
   including an HMAC, is effective. This deters an attack where the actor uses a signed message to \
   establish validity repeatedly or long after the message is superseded. HMAC tags do not include \
   a timestamp, but you can include a timestamp in the token or message to help you detect when \
   its time to refresh the HMAC. \n\
  \   \n\
  \     The KMS key that you use for this operation must be in a compatible key state. For \
   details, see {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html}Key states \
   of KMS keys} in the {i Key Management Service Developer Guide}.\n\
  \     \n\
  \       {b Cross-account use}: Yes. To perform this operation with a KMS key in a different \
   Amazon Web Services account, specify the key ARN or alias ARN in the value of the [KeyId] \
   parameter. \n\
  \      \n\
  \        {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:GenerateMac} \
   (key policy)\n\
  \       \n\
  \         {b Related operations}: [VerifyMac] \n\
  \        \n\
  \          {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \         "]

module GenerateRandom : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CustomKeyStoreInvalidStateException of custom_key_store_invalid_state_exception
    | `CustomKeyStoreNotFoundException of custom_key_store_not_found_exception
    | `DependencyTimeoutException of dependency_timeout_exception
    | `KMSInternalException of kms_internal_exception
    | `UnsupportedOperationException of unsupported_operation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    generate_random_request ->
    ( generate_random_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `CustomKeyStoreInvalidStateException of custom_key_store_invalid_state_exception
      | `CustomKeyStoreNotFoundException of custom_key_store_not_found_exception
      | `DependencyTimeoutException of dependency_timeout_exception
      | `KMSInternalException of kms_internal_exception
      | `UnsupportedOperationException of unsupported_operation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    generate_random_request ->
    ( generate_random_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `CustomKeyStoreInvalidStateException of custom_key_store_invalid_state_exception
      | `CustomKeyStoreNotFoundException of custom_key_store_not_found_exception
      | `DependencyTimeoutException of dependency_timeout_exception
      | `KMSInternalException of kms_internal_exception
      | `UnsupportedOperationException of unsupported_operation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a random byte string that is cryptographically secure.\n\n\
  \ You must use the [NumberOfBytes] parameter to specify the length of the random byte string. \
   There is no default value for string length.\n\
  \ \n\
  \  By default, the random byte string is generated in KMS. To generate the byte string in the \
   CloudHSM cluster associated with an CloudHSM key store, use the [CustomKeyStoreId] parameter.\n\
  \  \n\
  \    [GenerateRandom] also supports \
   {{:https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/nitro-enclave.html}Amazon Web Services \
   Nitro Enclaves}, which provide an isolated compute environment in Amazon EC2. To call \
   [GenerateRandom] for a Nitro enclave or NitroTPM, use the \
   {{:https://docs.aws.amazon.com/enclaves/latest/user/developing-applications.html#sdk}Amazon Web \
   Services Nitro Enclaves SDK} or any Amazon Web Services SDK. Use the [Recipient] parameter to \
   provide the attestation document for the attested environment. Instead of plaintext bytes, the \
   response includes the plaintext bytes encrypted under the public key from the attestation \
   document ([CiphertextForRecipient]). For information about the interaction between KMS and \
   Amazon Web Services Nitro Enclaves or Amazon Web Services NitroTPM, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/cryptographic-attestation.html}Cryptographic \
   attestation support in KMS} in the {i Key Management Service Developer Guide}.\n\
  \   \n\
  \    For more information about entropy and random number generation, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-cryptography.html#entropy-and-random-numbers}Entropy \
   and random number generation} in the {i Key Management Service Developer Guide}.\n\
  \    \n\
  \      {b Cross-account use}: Not applicable. [GenerateRandom] does not use any account-specific \
   resources, such as KMS keys.\n\
  \     \n\
  \       {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:GenerateRandom} \
   (IAM policy)\n\
  \      \n\
  \        {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \       "]

module GetKeyLastUsage : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DependencyTimeoutException of dependency_timeout_exception
    | `InvalidArnException of invalid_arn_exception
    | `KMSInternalException of kms_internal_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_key_last_usage_request ->
    ( get_key_last_usage_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `InvalidArnException of invalid_arn_exception
      | `KMSInternalException of kms_internal_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_key_last_usage_request ->
    ( get_key_last_usage_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `InvalidArnException of invalid_arn_exception
      | `KMSInternalException of kms_internal_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns usage information about the last successful cryptographic operation performed with a \
   specified KMS key, including the operation type, timestamp, and associated CloudTrail event \
   ID.\n\n\
  \ The [TrackingStartDate] in the [GetKeyLastUsage] response indicates the date from which KMS \
   began recording cryptographic activity for a given key. Use this value together with \
   [KeyCreationDate] to understand the key's usage history:\n\
  \ \n\
  \  {ul\n\
  \        {-  If the [KeyLastUsage] response element is {i present}, the key has been used for a \
   successful cryptographic operation since the [TrackingStartDate]. The response includes the \
   operation type, timestamp, and associated CloudTrail event ID.\n\
  \            \n\
  \             }\n\
  \        {-  If the [KeyLastUsage] response element is {i empty} and [KeyCreationDate] is on or \
   after [TrackingStartDate], the key has not been used for a successful cryptographic operation \
   since it was created.\n\
  \            \n\
  \             }\n\
  \        {-  If the [KeyLastUsage] response element is {i empty} and [KeyCreationDate] is before \
   [TrackingStartDate], there is no record of the key being used for a successful cryptographic \
   operation since the [TrackingStartDate]. However, the key may have been used before tracking \
   began. To determine whether the key was used before the [TrackingStartDate], examine your past \
   CloudTrail logs.\n\
  \            \n\
  \             }\n\
  \        }\n\
  \   For multi-Region KMS keys, primary and replica keys track last usage independently. Each key \
   in a multi-Region key set maintains its own usage information.\n\
  \   \n\
  \    The [ReEncrypt] operation uses two keys: a source key for decryption and a destination key \
   for encryption. Usage information is recorded for both keys independently, each with the \
   CloudTrail event ID from the respective key owner's account.\n\
  \    \n\
  \      Do not use [GetKeyLastUsage] as the sole indicator when scheduling a key for deletion. \
   Instead, first \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/enabling-keys.html}disable the key} \
   and monitor CloudTrail for [DisabledException] entries, as there could be infrequent workflows \
   that are dependent on the key. By looking for this exception, you can identify potential \
   dependencies and workload failures before they occur.\n\
  \      \n\
  \         {b Cross-account use}: No. You cannot perform this operation on a KMS key in a \
   different Amazon Web Services account.\n\
  \        \n\
  \          {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:GetKeyLastUsage} \
   (key policy)\n\
  \         \n\
  \           {b Related operations:} \n\
  \          \n\
  \           {ul\n\
  \                 {-   [DescribeKey] \n\
  \                     \n\
  \                      }\n\
  \                 {-   [DisableKey] \n\
  \                     \n\
  \                      }\n\
  \                 {-   [ScheduleKeyDeletion] \n\
  \                     \n\
  \                      }\n\
  \                 }\n\
  \    {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \   "]

module GetKeyPolicy : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DependencyTimeoutException of dependency_timeout_exception
    | `InvalidArnException of invalid_arn_exception
    | `KMSInternalException of kms_internal_exception
    | `KMSInvalidStateException of kms_invalid_state_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_key_policy_request ->
    ( get_key_policy_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `InvalidArnException of invalid_arn_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_key_policy_request ->
    ( get_key_policy_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `InvalidArnException of invalid_arn_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Gets a key policy attached to the specified KMS key.\n\n\
  \  {b Cross-account use}: No. You cannot perform this operation on a KMS key in a different \
   Amazon Web Services account.\n\
  \ \n\
  \   {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:GetKeyPolicy} \
   (key policy)\n\
  \  \n\
  \    {b Related operations}: \
   {{:https://docs.aws.amazon.com/kms/latest/APIReference/API_PutKeyPolicy.html}PutKeyPolicy} \n\
  \   \n\
  \     {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \    "]

module GetKeyRotationStatus : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DependencyTimeoutException of dependency_timeout_exception
    | `InvalidArnException of invalid_arn_exception
    | `KMSInternalException of kms_internal_exception
    | `KMSInvalidStateException of kms_invalid_state_exception
    | `NotFoundException of not_found_exception
    | `UnsupportedOperationException of unsupported_operation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_key_rotation_status_request ->
    ( get_key_rotation_status_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `InvalidArnException of invalid_arn_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception
      | `UnsupportedOperationException of unsupported_operation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_key_rotation_status_request ->
    ( get_key_rotation_status_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `InvalidArnException of invalid_arn_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception
      | `UnsupportedOperationException of unsupported_operation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Provides detailed information about the rotation status for a KMS key, including whether \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/rotating-keys-enable-disable.html}automatic \
   rotation of the key material} is enabled for the specified KMS key, the \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/rotate-keys.html#rotation-period}rotation \
   period}, and the next scheduled rotation date.\n\n\
  \ Automatic key rotation is supported only on symmetric encryption KMS keys. You cannot enable \
   automatic rotation of \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/symmetric-asymmetric.html}asymmetric \
   KMS keys}, {{:https://docs.aws.amazon.com/kms/latest/developerguide/hmac.html}HMAC KMS keys}, \
   KMS keys with \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/importing-keys.html}imported key \
   material}, or KMS keys in a \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-store-overview.html}custom key \
   store}. To enable or disable automatic rotation of a set of related \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/rotate-keys.html#multi-region-rotate}multi-Region \
   keys}, set the property on the primary key.\n\
  \ \n\
  \  You can enable ([EnableKeyRotation]) and disable automatic rotation ([DisableKeyRotation]) of \
   the key material in customer managed KMS keys. Key material rotation of \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#aws-managed-key}Amazon \
   Web Services managed KMS keys} is not configurable. KMS always rotates the key material in \
   Amazon Web Services managed KMS keys every year. The key rotation status for Amazon Web \
   Services managed KMS keys is always [true].\n\
  \  \n\
  \   You can perform on-demand ([RotateKeyOnDemand]) rotation of the key material in customer \
   managed KMS keys, regardless of whether or not automatic key rotation is enabled. You can use \
   GetKeyRotationStatus to identify the date and time that an in progress on-demand rotation was \
   initiated. You can use [ListKeyRotations] to view the details of completed rotations.\n\
  \   \n\
  \     In May 2022, KMS changed the rotation schedule for Amazon Web Services managed keys from \
   every three years to every year. For details, see [EnableKeyRotation].\n\
  \     \n\
  \       The KMS key that you use for this operation must be in a compatible key state. For \
   details, see {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html}Key states \
   of KMS keys} in the {i Key Management Service Developer Guide}.\n\
  \       \n\
  \        {ul\n\
  \              {-  Disabled: The key rotation status does not change when you disable a KMS key. \
   However, while the KMS key is disabled, KMS does not rotate the key material. When you \
   re-enable the KMS key, rotation resumes. If the key material in the re-enabled KMS key hasn't \
   been rotated in one year, KMS rotates it immediately, and every year thereafter. If it's been \
   less than a year since the key material in the re-enabled KMS key was rotated, the KMS key \
   resumes its prior rotation schedule.\n\
  \                  \n\
  \                   }\n\
  \              {-  Pending deletion: While a KMS key is pending deletion, its key rotation \
   status is [false] and KMS does not rotate the key material. If you cancel the deletion, the \
   original key rotation status returns to [true].\n\
  \                  \n\
  \                   }\n\
  \              }\n\
  \    {b Cross-account use}: Yes. To perform this operation on a KMS key in a different Amazon \
   Web Services account, specify the key ARN in the value of the [KeyId] parameter.\n\
  \   \n\
  \     {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:GetKeyRotationStatus} \
   (key policy)\n\
  \    \n\
  \      {b Related operations:} \n\
  \     \n\
  \      {ul\n\
  \            {-   [DisableKeyRotation] \n\
  \                \n\
  \                 }\n\
  \            {-   [EnableKeyRotation] \n\
  \                \n\
  \                 }\n\
  \            {-   [ListKeyRotations] \n\
  \                \n\
  \                 }\n\
  \            {-   [RotateKeyOnDemand] \n\
  \                \n\
  \                 }\n\
  \            }\n\
  \    {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \   "]

module GetParametersForImport : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DependencyTimeoutException of dependency_timeout_exception
    | `InvalidArnException of invalid_arn_exception
    | `KMSInternalException of kms_internal_exception
    | `KMSInvalidStateException of kms_invalid_state_exception
    | `NotFoundException of not_found_exception
    | `UnsupportedOperationException of unsupported_operation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_parameters_for_import_request ->
    ( get_parameters_for_import_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `InvalidArnException of invalid_arn_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception
      | `UnsupportedOperationException of unsupported_operation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_parameters_for_import_request ->
    ( get_parameters_for_import_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `InvalidArnException of invalid_arn_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception
      | `UnsupportedOperationException of unsupported_operation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns the public key and an import token you need to import or reimport key material for a \
   KMS key. \n\n\
  \ By default, KMS keys are created with key material that KMS generates. This operation supports \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/importing-keys.html}Importing key \
   material}, an advanced feature that lets you generate and import the cryptographic key material \
   for a KMS key.\n\
  \ \n\
  \  Before calling [GetParametersForImport], use the [CreateKey] operation with an [Origin] value \
   of [EXTERNAL] to create a KMS key with no key material. You can import key material for a \
   symmetric encryption KMS key, HMAC KMS key, asymmetric encryption KMS key, or asymmetric \
   signing KMS key. You can also import key material into a \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/multi-region-keys-overview.html}multi-Region \
   key} of any supported type. However, you can't import key material into a KMS key in a \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-store-overview.html}custom key \
   store}. You can also use [GetParametersForImport] to get a public key and import token to \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/importing-keys-import-key-material.html#reimport-key-material}reimport \
   the original key material} into a KMS key whose key material expired or was deleted.\n\
  \  \n\
  \    [GetParametersForImport] returns the items that you need to import your key material.\n\
  \   \n\
  \    {ul\n\
  \          {-  The public key (or \"wrapping key\") of an RSA key pair that KMS generates.\n\
  \              \n\
  \               You will use this public key to encrypt (\"wrap\") your key material while it's \
   in transit to KMS. \n\
  \               \n\
  \                }\n\
  \          {-  A import token that ensures that KMS can decrypt your key material and associate \
   it with the correct KMS key.\n\
  \              \n\
  \               }\n\
  \          }\n\
  \   The public key and its import token are permanently linked and must be used together. Each \
   public key and import token set is valid for 24 hours. The expiration date and time appear in \
   the [ParametersValidTo] field in the [GetParametersForImport] response. You cannot use an \
   expired public key or import token in an [ImportKeyMaterial] request. If your key and token \
   expire, send another [GetParametersForImport] request.\n\
  \   \n\
  \     [GetParametersForImport] requires the following information:\n\
  \    \n\
  \     {ul\n\
  \           {-  The key ID of the KMS key for which you are importing the key material.\n\
  \               \n\
  \                }\n\
  \           {-  The key spec of the public key (\"wrapping key\") that you will use to encrypt \
   your key material during import.\n\
  \               \n\
  \                }\n\
  \           {-  The wrapping algorithm that you will use with the public key to encrypt your key \
   material.\n\
  \               \n\
  \                }\n\
  \           }\n\
  \   You can use the same or a different public key spec and wrapping algorithm each time you \
   import or reimport the same key material. \n\
  \   \n\
  \    The KMS key that you use for this operation must be in a compatible key state. For details, \
   see {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html}Key states of KMS \
   keys} in the {i Key Management Service Developer Guide}.\n\
  \    \n\
  \      {b Cross-account use}: No. You cannot perform this operation on a KMS key in a different \
   Amazon Web Services account.\n\
  \     \n\
  \       {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:GetParametersForImport} \
   (key policy)\n\
  \      \n\
  \        {b Related operations:} \n\
  \       \n\
  \        {ul\n\
  \              {-   [ImportKeyMaterial] \n\
  \                  \n\
  \                   }\n\
  \              {-   [DeleteImportedKeyMaterial] \n\
  \                  \n\
  \                   }\n\
  \              }\n\
  \    {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \   "]

module GetPublicKey : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DependencyTimeoutException of dependency_timeout_exception
    | `DisabledException of disabled_exception
    | `InvalidArnException of invalid_arn_exception
    | `InvalidGrantTokenException of invalid_grant_token_exception
    | `InvalidKeyUsageException of invalid_key_usage_exception
    | `KeyUnavailableException of key_unavailable_exception
    | `KMSInternalException of kms_internal_exception
    | `KMSInvalidStateException of kms_invalid_state_exception
    | `NotFoundException of not_found_exception
    | `UnsupportedOperationException of unsupported_operation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_public_key_request ->
    ( get_public_key_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `DisabledException of disabled_exception
      | `InvalidArnException of invalid_arn_exception
      | `InvalidGrantTokenException of invalid_grant_token_exception
      | `InvalidKeyUsageException of invalid_key_usage_exception
      | `KeyUnavailableException of key_unavailable_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception
      | `UnsupportedOperationException of unsupported_operation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_public_key_request ->
    ( get_public_key_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `DisabledException of disabled_exception
      | `InvalidArnException of invalid_arn_exception
      | `InvalidGrantTokenException of invalid_grant_token_exception
      | `InvalidKeyUsageException of invalid_key_usage_exception
      | `KeyUnavailableException of key_unavailable_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception
      | `UnsupportedOperationException of unsupported_operation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns the public key of an asymmetric KMS key. Unlike the private key of a asymmetric KMS \
   key, which never leaves KMS unencrypted, callers with [kms:GetPublicKey] permission can \
   download the public key of an asymmetric KMS key. You can share the public key to allow others \
   to encrypt messages and verify signatures outside of KMS. For information about asymmetric KMS \
   keys, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/symmetric-asymmetric.html}Asymmetric \
   KMS keys} in the {i Key Management Service Developer Guide}.\n\n\
  \ You do not need to download the public key. Instead, you can use the public key within KMS by \
   calling the [Encrypt], [ReEncrypt], or [Verify] operations with the identifier of an asymmetric \
   KMS key. When you use the public key within KMS, you benefit from the authentication, \
   authorization, and logging that are part of every KMS operation. You also reduce of risk of \
   encrypting data that cannot be decrypted. These features are not effective outside of KMS.\n\
  \ \n\
  \  To help you use the public key safely outside of KMS, [GetPublicKey] returns important \
   information about the public key in the response, including:\n\
  \  \n\
  \   {ul\n\
  \         {-   \
   {{:https://docs.aws.amazon.com/kms/latest/APIReference/API_GetPublicKey.html#KMS-GetPublicKey-response-KeySpec}KeySpec}: \
   The type of key material in the public key, such as [RSA_4096] or [ECC_NIST_P521].\n\
  \             \n\
  \              }\n\
  \         {-   \
   {{:https://docs.aws.amazon.com/kms/latest/APIReference/API_GetPublicKey.html#KMS-GetPublicKey-response-KeyUsage}KeyUsage}: \
   Whether the key is used for encryption, signing, or deriving a shared secret.\n\
  \             \n\
  \              }\n\
  \         {-   \
   {{:https://docs.aws.amazon.com/kms/latest/APIReference/API_GetPublicKey.html#KMS-GetPublicKey-response-EncryptionAlgorithms}EncryptionAlgorithms}, \
   {{:https://docs.aws.amazon.com/kms/latest/APIReference/API_GetPublicKey.html#KMS-GetPublicKey-response-KeyAgreementAlgorithms}KeyAgreementAlgorithms}, \
   or \
   {{:https://docs.aws.amazon.com/kms/latest/APIReference/API_GetPublicKey.html#KMS-GetPublicKey-response-SigningAlgorithms}SigningAlgorithms}: \
   A list of the encryption algorithms, key agreement algorithms, or signing algorithms for the \
   key.\n\
  \             \n\
  \              }\n\
  \         }\n\
  \   Although KMS cannot enforce these restrictions on external operations, it is crucial that \
   you use this information to prevent the public key from being used improperly. For example, you \
   can prevent a public signing key from being used encrypt data, or prevent a public key from \
   being used with an encryption algorithm that is not supported by KMS. You can also avoid \
   errors, such as using the wrong signing algorithm in a verification operation.\n\
  \   \n\
  \    To verify a signature outside of KMS with an SM2 public key (China Regions only), you must \
   specify the distinguishing ID. By default, KMS uses [1234567812345678] as the distinguishing \
   ID. For more information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/offline-operations.html#key-spec-sm-offline-verification}Offline \
   verification with SM2 key pairs}.\n\
  \    \n\
  \     The KMS key that you use for this operation must be in a compatible key state. For \
   details, see {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html}Key states \
   of KMS keys} in the {i Key Management Service Developer Guide}.\n\
  \     \n\
  \       {b Cross-account use}: Yes. To perform this operation with a KMS key in a different \
   Amazon Web Services account, specify the key ARN or alias ARN in the value of the [KeyId] \
   parameter.\n\
  \      \n\
  \        {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:GetPublicKey} \
   (key policy)\n\
  \       \n\
  \         {b Related operations}: [CreateKey] \n\
  \        \n\
  \          {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \         "]

module ImportKeyMaterial : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DependencyTimeoutException of dependency_timeout_exception
    | `ExpiredImportTokenException of expired_import_token_exception
    | `IncorrectKeyMaterialException of incorrect_key_material_exception
    | `InvalidArnException of invalid_arn_exception
    | `InvalidCiphertextException of invalid_ciphertext_exception
    | `InvalidImportTokenException of invalid_import_token_exception
    | `KMSInternalException of kms_internal_exception
    | `KMSInvalidStateException of kms_invalid_state_exception
    | `NotFoundException of not_found_exception
    | `UnsupportedOperationException of unsupported_operation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    import_key_material_request ->
    ( import_key_material_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `ExpiredImportTokenException of expired_import_token_exception
      | `IncorrectKeyMaterialException of incorrect_key_material_exception
      | `InvalidArnException of invalid_arn_exception
      | `InvalidCiphertextException of invalid_ciphertext_exception
      | `InvalidImportTokenException of invalid_import_token_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception
      | `UnsupportedOperationException of unsupported_operation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    import_key_material_request ->
    ( import_key_material_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `ExpiredImportTokenException of expired_import_token_exception
      | `IncorrectKeyMaterialException of incorrect_key_material_exception
      | `InvalidArnException of invalid_arn_exception
      | `InvalidCiphertextException of invalid_ciphertext_exception
      | `InvalidImportTokenException of invalid_import_token_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception
      | `UnsupportedOperationException of unsupported_operation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Imports or reimports key material into an existing KMS key that was created without key \
   material. You can also use this operation to set or update the expiration model and expiration \
   date of the imported key material.\n\n\
  \ By default, KMS creates KMS keys with key material that it generates. You can also generate \
   and import your own key material. For more information about importing key material, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/importing-keys.html}Importing key \
   material}.\n\
  \ \n\
  \  For asymmetric and HMAC keys, you cannot change the key material after the initial import. \
   You can import multiple key materials into symmetric encryption keys and rotate the key \
   material on demand using [RotateKeyOnDemand].\n\
  \  \n\
  \   You can import new key materials into multi-Region symmetric encryption keys. To do so, you \
   must import the new key material into the primary Region key. Then you can import the same key \
   materials into the replica Region keys. You cannot directly import new key material into the \
   replica Region keys.\n\
  \   \n\
  \    To import new key material for a multi-Region symmetric key, you\226\128\153ll need to \
   complete the following:\n\
  \    \n\
  \     {ol\n\
  \           {-  Call [ImportKeyMaterial] on the primary Region key with the [ImportType]set to \
   [NEW_KEY_MATERIAL].\n\
  \               \n\
  \                }\n\
  \           {-  Call [ImportKeyMaterial] on the replica Region key with the [ImportType] set to \
   [EXISTING_KEY_MATERIAL] using the same key material imported to the primary Region key. You \
   must do this for every replica Region key before you can perform the [RotateKeyOnDemand] \
   operation on the primary Region key.\n\
  \               \n\
  \                }\n\
  \           }\n\
  \   After you import key material, you can \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/importing-keys-import-key-material.html#reimport-key-material}reimport \
   the same key material} into that KMS key or, if the key supports on-demand rotation, import new \
   key material. You can use the [ImportType] parameter to indicate whether you are importing new \
   key material or re-importing previously imported key material. You might reimport key material \
   to replace key material that expired or key material that you deleted. You might also reimport \
   key material to change the expiration model or expiration date of the key material.\n\
  \   \n\
  \    Each time you import key material into KMS, you can determine whether ([ExpirationModel]) \
   and when ([ValidTo]) the key material expires. To change the expiration of your key material, \
   you must import it again, either by calling [ImportKeyMaterial] or using the \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/importing-keys-import-key-material.html#importing-keys-import-key-material-console}import \
   features} of the KMS console.\n\
  \    \n\
  \     Before you call [ImportKeyMaterial], complete these steps:\n\
  \     \n\
  \      {ul\n\
  \            {-  Create or identify a KMS key with [EXTERNAL] origin, which indicates that the \
   KMS key is designed for imported key material. \n\
  \                \n\
  \                 To create a new KMS key for imported key material, call the [CreateKey] \
   operation with an [Origin] value of [EXTERNAL]. You can create a symmetric encryption KMS key, \
   HMAC KMS key, asymmetric encryption KMS key, asymmetric key agreement key, or asymmetric \
   signing KMS key. You can also import key material into a \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/multi-region-keys-overview.html}multi-Region \
   key} of any supported type. However, you can't import key material into a KMS key in a \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-store-overview.html}custom key \
   store}.\n\
  \                 \n\
  \                  }\n\
  \            {-  Call the [GetParametersForImport] operation to get a public key and import \
   token set for importing key material. \n\
  \                \n\
  \                 }\n\
  \            {-  Use the public key in the [GetParametersForImport] response to encrypt your key \
   material.\n\
  \                \n\
  \                 }\n\
  \            }\n\
  \   Then, in an [ImportKeyMaterial] request, you submit your encrypted key material and import \
   token. When calling this operation, you must specify the following values:\n\
  \   \n\
  \    {ul\n\
  \          {-  The key ID or key ARN of the KMS key to associate with the imported key material. \
   Its [Origin] must be [EXTERNAL] and its [KeyState] must be [PendingImport] or [Enabled]. You \
   cannot perform this operation on a KMS key in a \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-store-overview.html}custom key \
   store}, or on a KMS key in a different Amazon Web Services account. To get the [Origin] and \
   [KeyState] of a KMS key, call [DescribeKey].\n\
  \              \n\
  \               }\n\
  \          {-  The encrypted key material. \n\
  \              \n\
  \               }\n\
  \          {-  The import token that [GetParametersForImport] returned. You must use a public \
   key and token from the same [GetParametersForImport] response.\n\
  \              \n\
  \               }\n\
  \          {-  Whether the key material expires ([ExpirationModel]) and, if so, when \
   ([ValidTo]). For help with this choice, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/importing-keys-import-key-material.html#importing-keys-expiration}Setting \
   an expiration time} in the {i Key Management Service Developer Guide}.\n\
  \              \n\
  \               If you set an expiration date, KMS deletes the key material from the KMS key on \
   the specified date, making the KMS key unusable. To use the KMS key in cryptographic operations \
   again, you must reimport the same key material. However, you can delete and reimport the key \
   material at any time, including before the key material expires. Each time you reimport, you \
   can eliminate or reset the expiration time.\n\
  \               \n\
  \                }\n\
  \          }\n\
  \   When this operation is successful, the state of the KMS key changes to [Enabled], and you \
   can use the KMS key in cryptographic operations. For symmetric encryption keys, you will need \
   to import all of the key materials associated with the KMS key to change its state to \
   [Enabled]. Use the [ListKeyRotations] operation to list the ID and import state of each key \
   material associated with a KMS key.\n\
  \   \n\
  \    If this operation fails, use the exception to help determine the problem. If the error is \
   related to the key material, the import token, or wrapping key, use [GetParametersForImport] to \
   get a new public key and import token for the KMS key and repeat the import procedure. For \
   help, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/importing-keys-conceptual.html}Create \
   a KMS key with imported key material} in the {i Key Management Service Developer Guide}.\n\
  \    \n\
  \     The KMS key that you use for this operation must be in a compatible key state. For \
   details, see {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html}Key states \
   of KMS keys} in the {i Key Management Service Developer Guide}.\n\
  \     \n\
  \       {b Cross-account use}: No. You cannot perform this operation on a KMS key in a different \
   Amazon Web Services account.\n\
  \      \n\
  \        {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:ImportKeyMaterial} \
   (key policy)\n\
  \       \n\
  \         {b Related operations:} \n\
  \        \n\
  \         {ul\n\
  \               {-   [DeleteImportedKeyMaterial] \n\
  \                   \n\
  \                    }\n\
  \               {-   [GetParametersForImport] \n\
  \                   \n\
  \                    }\n\
  \               {-   [ListKeyRotations] \n\
  \                   \n\
  \                    }\n\
  \               {-   [RotateKeyOnDemand] \n\
  \                   \n\
  \                    }\n\
  \               }\n\
  \    {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \   "]

module ListAliases : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DependencyTimeoutException of dependency_timeout_exception
    | `InvalidArnException of invalid_arn_exception
    | `InvalidMarkerException of invalid_marker_exception
    | `KMSInternalException of kms_internal_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_aliases_request ->
    ( list_aliases_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `InvalidArnException of invalid_arn_exception
      | `InvalidMarkerException of invalid_marker_exception
      | `KMSInternalException of kms_internal_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_aliases_request ->
    ( list_aliases_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `InvalidArnException of invalid_arn_exception
      | `InvalidMarkerException of invalid_marker_exception
      | `KMSInternalException of kms_internal_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Gets a list of aliases in the caller's Amazon Web Services account and region. For more \
   information about aliases, see [CreateAlias].\n\n\
  \ By default, the [ListAliases] operation returns all aliases in the account and region. To get \
   only the aliases associated with a particular KMS key, use the [KeyId] parameter.\n\
  \ \n\
  \  The [ListAliases] response can include aliases that you created and associated with your \
   customer managed keys, and aliases that Amazon Web Services created and associated with Amazon \
   Web Services managed keys in your account. You can recognize Amazon Web Services aliases \
   because their names have the format \n\
  \  {[\n\
  \  aws/\n\
  \  ]}\n\
  \  , such as [aws/dynamodb].\n\
  \  \n\
  \   The response might also include aliases that have no [TargetKeyId] field. These are \
   predefined aliases that Amazon Web Services has created but has not yet associated with a KMS \
   key. Aliases that Amazon Web Services creates in your account, including predefined aliases, do \
   not count against your \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/resource-limits.html#aliases-per-key}KMS \
   aliases quota}.\n\
  \   \n\
  \     {b Cross-account use}: No. [ListAliases] does not return aliases in other Amazon Web \
   Services accounts.\n\
  \    \n\
  \      {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:ListAliases} \
   (IAM policy)\n\
  \     \n\
  \      For details, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/alias-access.html}Controlling access \
   to aliases} in the {i Key Management Service Developer Guide}.\n\
  \      \n\
  \        {b Related operations:} \n\
  \       \n\
  \        {ul\n\
  \              {-   [CreateAlias] \n\
  \                  \n\
  \                   }\n\
  \              {-   [DeleteAlias] \n\
  \                  \n\
  \                   }\n\
  \              {-   [UpdateAlias] \n\
  \                  \n\
  \                   }\n\
  \              }\n\
  \    {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \   "]

module ListGrants : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DependencyTimeoutException of dependency_timeout_exception
    | `InvalidArnException of invalid_arn_exception
    | `InvalidGrantIdException of invalid_grant_id_exception
    | `InvalidMarkerException of invalid_marker_exception
    | `KMSInternalException of kms_internal_exception
    | `KMSInvalidStateException of kms_invalid_state_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_grants_request ->
    ( list_grants_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `InvalidArnException of invalid_arn_exception
      | `InvalidGrantIdException of invalid_grant_id_exception
      | `InvalidMarkerException of invalid_marker_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_grants_request ->
    ( list_grants_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `InvalidArnException of invalid_arn_exception
      | `InvalidGrantIdException of invalid_grant_id_exception
      | `InvalidMarkerException of invalid_marker_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Gets a list of all grants for the specified KMS key. \n\n\
  \ You must specify the KMS key in all requests. You can filter the grant list by grant ID, \
   grantee principal, or grantee service principal.\n\
  \ \n\
  \  For detailed information about grants, including grant terminology, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/grants.html}Grants in KMS} in the {i  \
   {i Key Management Service Developer Guide} }. For examples of creating grants in several \
   programming languages, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/example_kms_CreateGrant_section.html}Use \
   CreateGrant with an Amazon Web Services SDK or CLI}. \n\
  \  \n\
  \    When a grant is created with the [GranteePrincipal] field, the [ListGrants] response \
   usually contains the user or role designated as the grantee principal in the grant. However, if \
   the grantee principal is an Amazon Web Services service, the [GranteePrincipal] field contains \
   an Amazon Web Services \
   {{:https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_elements_principal.html#principal-services}service \
   principal}, which might correspond to several different grantee principals, such as an IAM \
   user, IAM role, or Amazon Web Services account.\n\
  \    \n\
  \     When a grant is created with the [GranteeServicePrincipal] field, the [ListGrants] \
   response always includes a [GranteeServicePrincipal] that indicates the grantee is actually an \
   Amazon Web Services \
   {{:https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_elements_principal.html#principal-services}service \
   principal}.\n\
  \     \n\
  \        {b Cross-account use}: Yes. To perform this operation on a KMS key in a different \
   Amazon Web Services account, specify the key ARN in the value of the [KeyId] parameter.\n\
  \       \n\
  \         {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:ListGrants} \
   (key policy)\n\
  \        \n\
  \          {b Related operations:} \n\
  \         \n\
  \          {ul\n\
  \                {-   [CreateGrant] \n\
  \                    \n\
  \                     }\n\
  \                {-   [ListRetirableGrants] \n\
  \                    \n\
  \                     }\n\
  \                {-   [RetireGrant] \n\
  \                    \n\
  \                     }\n\
  \                {-   [RevokeGrant] \n\
  \                    \n\
  \                     }\n\
  \                }\n\
  \    {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \   "]

module ListKeyPolicies : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DependencyTimeoutException of dependency_timeout_exception
    | `InvalidArnException of invalid_arn_exception
    | `KMSInternalException of kms_internal_exception
    | `KMSInvalidStateException of kms_invalid_state_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_key_policies_request ->
    ( list_key_policies_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `InvalidArnException of invalid_arn_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_key_policies_request ->
    ( list_key_policies_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `InvalidArnException of invalid_arn_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Gets the names of the key policies that are attached to a KMS key. This operation is designed \
   to get policy names that you can use in a [GetKeyPolicy] operation. However, the only valid \
   policy name is [default]. \n\n\
  \  {b Cross-account use}: No. You cannot perform this operation on a KMS key in a different \
   Amazon Web Services account.\n\
  \ \n\
  \   {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:ListKeyPolicies} \
   (key policy)\n\
  \  \n\
  \    {b Related operations:} \n\
  \   \n\
  \    {ul\n\
  \          {-   [GetKeyPolicy] \n\
  \              \n\
  \               }\n\
  \          {-   \
   {{:https://docs.aws.amazon.com/kms/latest/APIReference/API_PutKeyPolicy.html}PutKeyPolicy} \n\
  \              \n\
  \               }\n\
  \          }\n\
  \    {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \   "]

module ListKeyRotations : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidArnException of invalid_arn_exception
    | `InvalidMarkerException of invalid_marker_exception
    | `KMSInternalException of kms_internal_exception
    | `KMSInvalidStateException of kms_invalid_state_exception
    | `NotFoundException of not_found_exception
    | `UnsupportedOperationException of unsupported_operation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_key_rotations_request ->
    ( list_key_rotations_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidArnException of invalid_arn_exception
      | `InvalidMarkerException of invalid_marker_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception
      | `UnsupportedOperationException of unsupported_operation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_key_rotations_request ->
    ( list_key_rotations_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidArnException of invalid_arn_exception
      | `InvalidMarkerException of invalid_marker_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception
      | `UnsupportedOperationException of unsupported_operation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns information about the key materials associated with the specified KMS key. You can use \
   the optional [IncludeKeyMaterial] parameter to control which key materials are included in the \
   response.\n\n\
  \ You must specify the KMS key in all requests. You can refine the key rotations list by \
   limiting the number of rotations returned.\n\
  \ \n\
  \  For detailed information about automatic and on-demand key rotations, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/rotate-keys.html}Rotate KMS keys} in \
   the {i Key Management Service Developer Guide}.\n\
  \  \n\
  \    {b Cross-account use}: No. You cannot perform this operation on a KMS key in a different \
   Amazon Web Services account.\n\
  \   \n\
  \     {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:ListKeyRotations} \
   (key policy)\n\
  \    \n\
  \      {b Related operations:} \n\
  \     \n\
  \      {ul\n\
  \            {-   [EnableKeyRotation] \n\
  \                \n\
  \                 }\n\
  \            {-   [DeleteImportedKeyMaterial] \n\
  \                \n\
  \                 }\n\
  \            {-   [DisableKeyRotation] \n\
  \                \n\
  \                 }\n\
  \            {-   [GetKeyRotationStatus] \n\
  \                \n\
  \                 }\n\
  \            {-   [ImportKeyMaterial] \n\
  \                \n\
  \                 }\n\
  \            {-   [RotateKeyOnDemand] \n\
  \                \n\
  \                 }\n\
  \            }\n\
  \    {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \   "]

module ListKeys : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DependencyTimeoutException of dependency_timeout_exception
    | `InvalidMarkerException of invalid_marker_exception
    | `KMSInternalException of kms_internal_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_keys_request ->
    ( list_keys_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `InvalidMarkerException of invalid_marker_exception
      | `KMSInternalException of kms_internal_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_keys_request ->
    ( list_keys_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `InvalidMarkerException of invalid_marker_exception
      | `KMSInternalException of kms_internal_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Gets a list of all KMS keys in the caller's Amazon Web Services account and Region.\n\n\
  \  {b Cross-account use}: No. You cannot perform this operation on a KMS key in a different \
   Amazon Web Services account.\n\
  \ \n\
  \   {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:ListKeys} \
   (IAM policy)\n\
  \  \n\
  \    {b Related operations:} \n\
  \   \n\
  \    {ul\n\
  \          {-   [CreateKey] \n\
  \              \n\
  \               }\n\
  \          {-   [DescribeKey] \n\
  \              \n\
  \               }\n\
  \          {-   [ListAliases] \n\
  \              \n\
  \               }\n\
  \          {-   [ListResourceTags] \n\
  \              \n\
  \               }\n\
  \          }\n\
  \    {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \   "]

module ListResourceTags : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidArnException of invalid_arn_exception
    | `InvalidMarkerException of invalid_marker_exception
    | `KMSInternalException of kms_internal_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_resource_tags_request ->
    ( list_resource_tags_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidArnException of invalid_arn_exception
      | `InvalidMarkerException of invalid_marker_exception
      | `KMSInternalException of kms_internal_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_resource_tags_request ->
    ( list_resource_tags_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidArnException of invalid_arn_exception
      | `InvalidMarkerException of invalid_marker_exception
      | `KMSInternalException of kms_internal_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns all tags on the specified KMS key.\n\n\
  \ For general information about tags, including the format and syntax, see \
   {{:https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html}Tagging Amazon Web Services \
   resources} in the {i Amazon Web Services General Reference}. For information about using tags \
   in KMS, see {{:https://docs.aws.amazon.com/kms/latest/developerguide/tagging-keys.html}Tags in \
   KMS}.\n\
  \ \n\
  \   {b Cross-account use}: No. You cannot perform this operation on a KMS key in a different \
   Amazon Web Services account.\n\
  \  \n\
  \    {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:ListResourceTags} \
   (key policy)\n\
  \   \n\
  \     {b Related operations:} \n\
  \    \n\
  \     {ul\n\
  \           {-   [CreateKey] \n\
  \               \n\
  \                }\n\
  \           {-   [ReplicateKey] \n\
  \               \n\
  \                }\n\
  \           {-   [TagResource] \n\
  \               \n\
  \                }\n\
  \           {-   [UntagResource] \n\
  \               \n\
  \                }\n\
  \           }\n\
  \    {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \   "]

module ListRetirableGrants : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DependencyTimeoutException of dependency_timeout_exception
    | `InvalidArnException of invalid_arn_exception
    | `InvalidMarkerException of invalid_marker_exception
    | `KMSInternalException of kms_internal_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_retirable_grants_request ->
    ( list_grants_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `InvalidArnException of invalid_arn_exception
      | `InvalidMarkerException of invalid_marker_exception
      | `KMSInternalException of kms_internal_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_retirable_grants_request ->
    ( list_grants_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `InvalidArnException of invalid_arn_exception
      | `InvalidMarkerException of invalid_marker_exception
      | `KMSInternalException of kms_internal_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns information about all grants in the Amazon Web Services account and Region that have \
   the specified retiring principal or retiring service principal. \n\n\
  \ You can specify any principal in your Amazon Web Services account. The grants that are \
   returned include grants for KMS keys in your Amazon Web Services account and other Amazon Web \
   Services accounts. You might use this operation to determine which grants you may retire. To \
   retire a grant, use the [RetireGrant] operation.\n\
  \ \n\
  \  For detailed information about grants, including grant terminology, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/grants.html}Grants in KMS} in the {i  \
   {i Key Management Service Developer Guide} }. For examples of creating grants in several \
   programming languages, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/example_kms_CreateGrant_section.html}Use \
   CreateGrant with an Amazon Web Services SDK or CLI}. \n\
  \  \n\
  \    {b Cross-account use}: You must specify a principal in your Amazon Web Services account. \
   This operation returns a list of grants where the retiring principal specified in the \
   [ListRetirableGrants] request is the same retiring principal on the grant. This can include \
   grants on KMS keys owned by other Amazon Web Services accounts, but you do not need \
   [kms:ListRetirableGrants] permission (or any other additional permission) in any Amazon Web \
   Services account other than your own.\n\
  \   \n\
  \     {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:ListRetirableGrants} \
   (IAM policy) in your Amazon Web Services account.\n\
  \    \n\
  \      When listing retirable grants by [RetiringPrincipal], KMS authorizes \
   [ListRetirableGrants] requests by evaluating the caller account's kms:ListRetirableGrants \
   permissions. The authorized resource in [ListRetirableGrants] calls is the retiring principal \
   specified in the request. KMS does not evaluate the caller's permissions to verify their access \
   to any KMS keys or grants that might be returned by the [ListRetirableGrants] call.\n\
  \      \n\
  \       The [RetiringServicePrincipal] filter is only usable by callers in a service principal.\n\
  \       \n\
  \          {b Related operations:} \n\
  \         \n\
  \          {ul\n\
  \                {-   [CreateGrant] \n\
  \                    \n\
  \                     }\n\
  \                {-   [ListGrants] \n\
  \                    \n\
  \                     }\n\
  \                {-   [RetireGrant] \n\
  \                    \n\
  \                     }\n\
  \                {-   [RevokeGrant] \n\
  \                    \n\
  \                     }\n\
  \                }\n\
  \    {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \   "]

module PutKeyPolicy : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DependencyTimeoutException of dependency_timeout_exception
    | `InvalidArnException of invalid_arn_exception
    | `KMSInternalException of kms_internal_exception
    | `KMSInvalidStateException of kms_invalid_state_exception
    | `LimitExceededException of limit_exceeded_exception
    | `MalformedPolicyDocumentException of malformed_policy_document_exception
    | `NotFoundException of not_found_exception
    | `UnsupportedOperationException of unsupported_operation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    put_key_policy_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `InvalidArnException of invalid_arn_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `LimitExceededException of limit_exceeded_exception
      | `MalformedPolicyDocumentException of malformed_policy_document_exception
      | `NotFoundException of not_found_exception
      | `UnsupportedOperationException of unsupported_operation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    put_key_policy_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `InvalidArnException of invalid_arn_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `LimitExceededException of limit_exceeded_exception
      | `MalformedPolicyDocumentException of malformed_policy_document_exception
      | `NotFoundException of not_found_exception
      | `UnsupportedOperationException of unsupported_operation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Attaches a key policy to the specified KMS key. \n\n\
  \ For more information about key policies, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-policies.html}Key Policies} in the \
   {i Key Management Service Developer Guide}. For help writing and formatting a JSON policy \
   document, see the \
   {{:https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies.html}IAM JSON Policy \
   Reference} in the {i  {i Identity and Access Management User Guide} }. For examples of adding a \
   key policy in multiple programming languages, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/example_kms_PutKeyPolicy_section.html}Use \
   PutKeyPolicy with an Amazon Web Services SDK or CLI} in the {i Key Management Service Developer \
   Guide}.\n\
  \ \n\
  \   {b Cross-account use}: No. You cannot perform this operation on a KMS key in a different \
   Amazon Web Services account.\n\
  \  \n\
  \    {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:PutKeyPolicy} \
   (key policy)\n\
  \   \n\
  \     {b Related operations}: [GetKeyPolicy] \n\
  \    \n\
  \      {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \     "]

module ReEncrypt : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DependencyTimeoutException of dependency_timeout_exception
    | `DisabledException of disabled_exception
    | `DryRunOperationException of dry_run_operation_exception
    | `IncorrectKeyException of incorrect_key_exception
    | `InvalidCiphertextException of invalid_ciphertext_exception
    | `InvalidGrantTokenException of invalid_grant_token_exception
    | `InvalidKeyUsageException of invalid_key_usage_exception
    | `KeyUnavailableException of key_unavailable_exception
    | `KMSInternalException of kms_internal_exception
    | `KMSInvalidStateException of kms_invalid_state_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    re_encrypt_request ->
    ( re_encrypt_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `DisabledException of disabled_exception
      | `DryRunOperationException of dry_run_operation_exception
      | `IncorrectKeyException of incorrect_key_exception
      | `InvalidCiphertextException of invalid_ciphertext_exception
      | `InvalidGrantTokenException of invalid_grant_token_exception
      | `InvalidKeyUsageException of invalid_key_usage_exception
      | `KeyUnavailableException of key_unavailable_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    re_encrypt_request ->
    ( re_encrypt_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `DisabledException of disabled_exception
      | `DryRunOperationException of dry_run_operation_exception
      | `IncorrectKeyException of incorrect_key_exception
      | `InvalidCiphertextException of invalid_ciphertext_exception
      | `InvalidGrantTokenException of invalid_grant_token_exception
      | `InvalidKeyUsageException of invalid_key_usage_exception
      | `KeyUnavailableException of key_unavailable_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Decrypts ciphertext and then reencrypts it entirely within KMS. You can use this operation to \
   change the KMS key under which data is encrypted, such as when you \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/rotate-keys-manually.html}manually \
   rotate} a KMS key or change the KMS key that protects a ciphertext. You can also use it to \
   reencrypt ciphertext under the same KMS key, such as to change the \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/encrypt_context.html}encryption \
   context} of a ciphertext.\n\n\
  \ The [ReEncrypt] operation can decrypt ciphertext that was encrypted by using a KMS key in an \
   KMS operation, such as [Encrypt] or [GenerateDataKey]. It can also decrypt ciphertext that was \
   encrypted by using the public key of an \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/symmetric-asymmetric.html}asymmetric \
   KMS key} outside of KMS. However, it cannot decrypt ciphertext produced by other libraries, \
   such as the {{:https://docs.aws.amazon.com/encryption-sdk/latest/developer-guide/}Amazon Web \
   Services Encryption SDK} or \
   {{:https://docs.aws.amazon.com/AmazonS3/latest/dev/UsingClientSideEncryption.html}Amazon S3 \
   client-side encryption}. These libraries return a ciphertext format that is incompatible with \
   KMS.\n\
  \ \n\
  \  When you use the [ReEncrypt] operation, you need to provide information for the decrypt \
   operation and the subsequent encrypt operation.\n\
  \  \n\
  \   {ul\n\
  \         {-  If your ciphertext was encrypted under an asymmetric KMS key, you must use the \
   [SourceKeyId] parameter to identify the KMS key that encrypted the ciphertext. You must also \
   supply the encryption algorithm that was used. This information is required to decrypt the data.\n\
  \             \n\
  \              }\n\
  \         {-  If your ciphertext was encrypted under a symmetric encryption KMS key, the \
   [SourceKeyId] parameter is optional. KMS can get this information from metadata that it adds to \
   the symmetric ciphertext blob. This feature adds durability to your implementation by ensuring \
   that authorized users can decrypt ciphertext decades after it was encrypted, even if they've \
   lost track of the key ID. However, specifying the source KMS key is always recommended as a \
   best practice. When you use the [SourceKeyId] parameter to specify a KMS key, KMS uses only the \
   KMS key you specify. If the ciphertext was encrypted under a different KMS key, the [ReEncrypt] \
   operation fails. This practice ensures that you use the KMS key that you intend.\n\
  \             \n\
  \              }\n\
  \         {-  To reencrypt the data, you must use the [DestinationKeyId] parameter to specify \
   the KMS key that re-encrypts the data after it is decrypted. If the destination KMS key is an \
   asymmetric KMS key, you must also provide the encryption algorithm. The algorithm that you \
   choose must be compatible with the KMS key.\n\
  \             \n\
  \               When you use an asymmetric KMS key to encrypt or reencrypt data, be sure to \
   record the KMS key and encryption algorithm that you choose. You will be required to provide \
   the same KMS key and encryption algorithm when you decrypt the data. If the KMS key and \
   algorithm do not match the values used to encrypt the data, the decrypt operation fails.\n\
  \               \n\
  \                You are not required to supply the key ID and encryption algorithm when you \
   decrypt with symmetric encryption KMS keys because KMS stores this information in the \
   ciphertext blob. KMS cannot store metadata in ciphertext generated with asymmetric keys. The \
   standard format for asymmetric key ciphertext does not include configurable fields.\n\
  \                \n\
  \                  }\n\
  \         }\n\
  \   The KMS key that you use for this operation must be in a compatible key state. For details, \
   see {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html}Key states of KMS \
   keys} in the {i Key Management Service Developer Guide}.\n\
  \   \n\
  \     When using grants with [SourceArn] constraints for [ReEncrypt] operations, the grants on \
   both the source KMS key (for [ReEncryptFrom]) and the destination KMS key (for [ReEncryptTo]) \
   must specify the same [SourceArn] value. \n\
  \     \n\
  \        {b Cross-account use}: Yes. The source KMS key and destination KMS key can be in \
   different Amazon Web Services accounts. Either or both KMS keys can be in a different account \
   than the caller. To specify a KMS key in a different account, use the \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-ARN}key ARN} \
   or \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-alias-ARN}alias \
   ARN}. A short \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-id}key ID} is \
   also acceptable for the source key when decrypting symmetric ciphertexts, though using a full \
   key ARN is recommended to be more explicit about the intended KMS key.\n\
  \       \n\
  \         {b Required permissions}:\n\
  \        \n\
  \         {ul\n\
  \               {-   \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:ReEncryptFrom} \
   permission on the source KMS key (key policy)\n\
  \                   \n\
  \                    }\n\
  \               {-   \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:ReEncryptTo} \
   permission on the destination KMS key (key policy)\n\
  \                   \n\
  \                    }\n\
  \               }\n\
  \   To permit reencryption from or to a KMS key, include the [\"kms:ReEncrypt*\"] permission in \
   your {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-policies.html}key policy}. \
   This permission is automatically included in the key policy when you use the console to create \
   a KMS key. But you must include it manually when you create a KMS key programmatically or when \
   you use the [PutKeyPolicy] operation to set a key policy.\n\
  \   \n\
  \     {b Related operations:} \n\
  \    \n\
  \     {ul\n\
  \           {-   [Decrypt] \n\
  \               \n\
  \                }\n\
  \           {-   [Encrypt] \n\
  \               \n\
  \                }\n\
  \           {-   [GenerateDataKey] \n\
  \               \n\
  \                }\n\
  \           {-   [GenerateDataKeyPair] \n\
  \               \n\
  \                }\n\
  \           }\n\
  \    {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \   "]

module ReplicateKey : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AlreadyExistsException of already_exists_exception
    | `DisabledException of disabled_exception
    | `InvalidArnException of invalid_arn_exception
    | `KMSInternalException of kms_internal_exception
    | `KMSInvalidStateException of kms_invalid_state_exception
    | `LimitExceededException of limit_exceeded_exception
    | `MalformedPolicyDocumentException of malformed_policy_document_exception
    | `NotFoundException of not_found_exception
    | `TagException of tag_exception
    | `UnsupportedOperationException of unsupported_operation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    replicate_key_request ->
    ( replicate_key_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AlreadyExistsException of already_exists_exception
      | `DisabledException of disabled_exception
      | `InvalidArnException of invalid_arn_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `LimitExceededException of limit_exceeded_exception
      | `MalformedPolicyDocumentException of malformed_policy_document_exception
      | `NotFoundException of not_found_exception
      | `TagException of tag_exception
      | `UnsupportedOperationException of unsupported_operation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    replicate_key_request ->
    ( replicate_key_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AlreadyExistsException of already_exists_exception
      | `DisabledException of disabled_exception
      | `InvalidArnException of invalid_arn_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `LimitExceededException of limit_exceeded_exception
      | `MalformedPolicyDocumentException of malformed_policy_document_exception
      | `NotFoundException of not_found_exception
      | `TagException of tag_exception
      | `UnsupportedOperationException of unsupported_operation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Replicates a multi-Region key into the specified Region. This operation creates a multi-Region \
   replica key based on a multi-Region primary key in a different Region of the same Amazon Web \
   Services partition. You can create multiple replicas of a primary key, but each must be in a \
   different Region. To create a multi-Region primary key, use the [CreateKey] operation.\n\n\
  \ This operation supports {i multi-Region keys}, an KMS feature that lets you create multiple \
   interoperable KMS keys in different Amazon Web Services Regions. Because these KMS keys have \
   the same key ID, key material, and other metadata, you can use them interchangeably to encrypt \
   data in one Amazon Web Services Region and decrypt it in a different Amazon Web Services Region \
   without re-encrypting the data or making a cross-Region call. For more information about \
   multi-Region keys, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/multi-region-keys-overview.html}Multi-Region \
   keys in KMS} in the {i Key Management Service Developer Guide}.\n\
  \ \n\
  \  A {i replica key} is a fully-functional KMS key that can be used independently of its primary \
   and peer replica keys. A primary key and its replica keys share properties that make them \
   interoperable. They have the same \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-id}key ID} \
   and key material. They also have the same key spec, key usage, key material origin, and \
   automatic key rotation status. KMS automatically synchronizes these shared properties among \
   related multi-Region keys. All other properties of a replica key can differ, including its \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-policies.html}key policy}, \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/tagging-keys.html}tags}, \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-alias.html}aliases}, and \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html}key state}. KMS pricing \
   and quotas for KMS keys apply to each primary key and replica key.\n\
  \  \n\
  \   When this operation completes, the new replica key has a transient key state of [Creating]. \
   This key state changes to [Enabled] (or [PendingImport]) after a few seconds when the process \
   of creating the new replica key is complete. While the key state is [Creating], you can manage \
   key, but you cannot yet use it in cryptographic operations. If you are creating and using the \
   replica key programmatically, retry on [KMSInvalidStateException] or call [DescribeKey] to \
   check its [KeyState] value before using it. For details about the [Creating] key state, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html}Key states of KMS keys} \
   in the {i Key Management Service Developer Guide}.\n\
  \   \n\
  \    You cannot create more than one replica of a primary key in any Region. If the Region \
   already includes a replica of the key you're trying to replicate, [ReplicateKey] returns an \
   [AlreadyExistsException] error. If the key state of the existing replica is [PendingDeletion], \
   you can cancel the scheduled key deletion ([CancelKeyDeletion]) or wait for the key to be \
   deleted. The new replica key you create will have the same \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/multi-region-keys-overview.html#mrk-sync-properties}shared \
   properties} as the original replica key.\n\
  \    \n\
  \     The CloudTrail log of a [ReplicateKey] operation records a [ReplicateKey] operation in the \
   primary key's Region and a [CreateKey] operation in the replica key's Region.\n\
  \     \n\
  \      If you replicate a multi-Region primary key with imported key material, the replica key \
   is created with no key material. You must import the same key material that you imported into \
   the primary key.\n\
  \      \n\
  \       To convert a replica key to a primary key, use the [UpdatePrimaryRegion] operation.\n\
  \       \n\
  \          [ReplicateKey] uses different default values for the [KeyPolicy] and [Tags] \
   parameters than those used in the KMS console. For details, see the parameter descriptions.\n\
  \         \n\
  \            {b Cross-account use}: No. You cannot use this operation to create a replica key in \
   a different Amazon Web Services account. \n\
  \           \n\
  \             {b Required permissions}: \n\
  \            \n\
  \             {ul\n\
  \                   {-   [kms:ReplicateKey] on the primary key (in the primary key's Region). \
   Include this permission in the primary key's key policy.\n\
  \                       \n\
  \                        }\n\
  \                   {-   [kms:CreateKey] in an IAM policy in the replica Region.\n\
  \                       \n\
  \                        }\n\
  \                   {-  To use the [Tags] parameter, [kms:TagResource] in an IAM policy in the \
   replica Region.\n\
  \                       \n\
  \                        }\n\
  \                   }\n\
  \    {b Related operations} \n\
  \   \n\
  \    {ul\n\
  \          {-   [CreateKey] \n\
  \              \n\
  \               }\n\
  \          {-   [UpdatePrimaryRegion] \n\
  \              \n\
  \               }\n\
  \          }\n\
  \    {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \   "]

module RetireGrant : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DependencyTimeoutException of dependency_timeout_exception
    | `DryRunOperationException of dry_run_operation_exception
    | `InvalidArnException of invalid_arn_exception
    | `InvalidGrantIdException of invalid_grant_id_exception
    | `InvalidGrantTokenException of invalid_grant_token_exception
    | `KMSInternalException of kms_internal_exception
    | `KMSInvalidStateException of kms_invalid_state_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    retire_grant_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `DryRunOperationException of dry_run_operation_exception
      | `InvalidArnException of invalid_arn_exception
      | `InvalidGrantIdException of invalid_grant_id_exception
      | `InvalidGrantTokenException of invalid_grant_token_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    retire_grant_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `DryRunOperationException of dry_run_operation_exception
      | `InvalidArnException of invalid_arn_exception
      | `InvalidGrantIdException of invalid_grant_id_exception
      | `InvalidGrantTokenException of invalid_grant_token_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes a grant. Typically, you retire a grant when you no longer need its permissions. To \
   identify the grant to retire, use a \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/grants.html#grant_token}grant token}, \
   or both the grant ID and a key identifier (key ID or key ARN) of the KMS key. The [CreateGrant] \
   operation returns both values.\n\n\
  \ This operation can be called by the {i retiring principal} for a grant, by the {i grantee \
   principal} if the grant allows the [RetireGrant] operation, and by the Amazon Web Services \
   account in which the grant is created. It can also be called by principals to whom permission \
   for retiring a grant is delegated.\n\
  \ \n\
  \  For detailed information about grants, including grant terminology, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/grants.html}Grants in KMS} in the {i  \
   {i Key Management Service Developer Guide} }. For examples of creating grants in several \
   programming languages, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/example_kms_CreateGrant_section.html}Use \
   CreateGrant with an Amazon Web Services SDK or CLI}. \n\
  \  \n\
  \    {b Cross-account use}: Yes. You can retire a grant on a KMS key in a different Amazon Web \
   Services account.\n\
  \   \n\
  \     {b Required permissions}: Permission to retire a grant is determined primarily by the \
   grant. For details, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/grant-delete.html}Retiring and \
   revoking grants} in the {i Key Management Service Developer Guide}.\n\
  \    \n\
  \      {b Related operations:} \n\
  \     \n\
  \      {ul\n\
  \            {-   [CreateGrant] \n\
  \                \n\
  \                 }\n\
  \            {-   [ListGrants] \n\
  \                \n\
  \                 }\n\
  \            {-   [ListRetirableGrants] \n\
  \                \n\
  \                 }\n\
  \            {-   [RevokeGrant] \n\
  \                \n\
  \                 }\n\
  \            }\n\
  \    {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \   "]

module RevokeGrant : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DependencyTimeoutException of dependency_timeout_exception
    | `DryRunOperationException of dry_run_operation_exception
    | `InvalidArnException of invalid_arn_exception
    | `InvalidGrantIdException of invalid_grant_id_exception
    | `KMSInternalException of kms_internal_exception
    | `KMSInvalidStateException of kms_invalid_state_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    revoke_grant_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `DryRunOperationException of dry_run_operation_exception
      | `InvalidArnException of invalid_arn_exception
      | `InvalidGrantIdException of invalid_grant_id_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    revoke_grant_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `DryRunOperationException of dry_run_operation_exception
      | `InvalidArnException of invalid_arn_exception
      | `InvalidGrantIdException of invalid_grant_id_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes the specified grant. You revoke a grant to terminate the permissions that the grant \
   allows. For more information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/grant-delete.html}Retiring and \
   revoking grants} in the {i  {i Key Management Service Developer Guide} }.\n\n\
  \ When you create, retire, or revoke a grant, there might be a brief delay, usually less than \
   five minutes, until the grant is available throughout KMS. This state is known as {i eventual \
   consistency}. For details, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/grants.html#terms-eventual-consistency}Eventual \
   consistency} in the {i  {i Key Management Service Developer Guide} }. \n\
  \ \n\
  \  For detailed information about grants, including grant terminology, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/grants.html}Grants in KMS} in the {i  \
   {i Key Management Service Developer Guide} }. For examples of creating grants in several \
   programming languages, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/example_kms_CreateGrant_section.html}Use \
   CreateGrant with an Amazon Web Services SDK or CLI}. \n\
  \  \n\
  \    {b Cross-account use}: Yes. To perform this operation on a KMS key in a different Amazon \
   Web Services account, specify the key ARN in the value of the [KeyId] parameter.\n\
  \   \n\
  \     {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:RevokeGrant} \
   (key policy).\n\
  \    \n\
  \      {b Related operations:} \n\
  \     \n\
  \      {ul\n\
  \            {-   [CreateGrant] \n\
  \                \n\
  \                 }\n\
  \            {-   [ListGrants] \n\
  \                \n\
  \                 }\n\
  \            {-   [ListRetirableGrants] \n\
  \                \n\
  \                 }\n\
  \            {-   [RetireGrant] \n\
  \                \n\
  \                 }\n\
  \            }\n\
  \    {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \   "]

module RotateKeyOnDemand : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConflictException of conflict_exception
    | `DependencyTimeoutException of dependency_timeout_exception
    | `DisabledException of disabled_exception
    | `InvalidArnException of invalid_arn_exception
    | `KMSInternalException of kms_internal_exception
    | `KMSInvalidStateException of kms_invalid_state_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotFoundException of not_found_exception
    | `UnsupportedOperationException of unsupported_operation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    rotate_key_on_demand_request ->
    ( rotate_key_on_demand_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConflictException of conflict_exception
      | `DependencyTimeoutException of dependency_timeout_exception
      | `DisabledException of disabled_exception
      | `InvalidArnException of invalid_arn_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception
      | `UnsupportedOperationException of unsupported_operation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    rotate_key_on_demand_request ->
    ( rotate_key_on_demand_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConflictException of conflict_exception
      | `DependencyTimeoutException of dependency_timeout_exception
      | `DisabledException of disabled_exception
      | `InvalidArnException of invalid_arn_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception
      | `UnsupportedOperationException of unsupported_operation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Immediately initiates rotation of the key material of the specified symmetric encryption KMS \
   key.\n\n\
  \ You can perform \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/rotating-keys-on-demand.html}on-demand \
   rotation} of the key material in customer managed KMS keys, regardless of whether or not \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/rotating-keys-enable-disable.html}automatic \
   key rotation} is enabled. On-demand rotations do not change existing automatic rotation \
   schedules. For example, consider a KMS key that has automatic key rotation enabled with a \
   rotation period of 730 days. If the key is scheduled to automatically rotate on April 14, 2024, \
   and you perform an on-demand rotation on April 10, 2024, the key will automatically rotate, as \
   scheduled, on April 14, 2024 and every 730 days thereafter.\n\
  \ \n\
  \   You can perform on-demand key rotation a {b maximum of 25 times} per KMS key. You can use \
   the KMS console to view the number of remaining on-demand rotations available for a KMS key.\n\
  \   \n\
  \     You can use [GetKeyRotationStatus] to identify any in progress on-demand rotations. You \
   can use [ListKeyRotations] to identify the date that completed on-demand rotations were \
   performed. You can monitor rotation of the key material for your KMS keys in CloudTrail and \
   Amazon CloudWatch.\n\
  \     \n\
  \      On-demand key rotation is supported only on symmetric encryption KMS keys. You cannot \
   perform on-demand rotation of \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/symmetric-asymmetric.html}asymmetric \
   KMS keys}, {{:https://docs.aws.amazon.com/kms/latest/developerguide/hmac.html}HMAC KMS keys}, \
   or KMS keys in a \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-store-overview.html}custom key \
   store}. When you initiate on-demand key rotation on a symmetric encryption KMS key with \
   imported key material, you must have already imported \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/importing-keys-import-key-material.html}new \
   key material} and that key material's state should be [PENDING_ROTATION]. Use the \
   [ListKeyRotations] operation to check the state of all key materials associated with a KMS key. \
   To perform on-demand rotation of a set of related \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/rotate-keys.html#multi-region-rotate}multi-Region \
   keys}, import new key material in the primary Region key, import the same key material in each \
   replica Region key, and invoke the on-demand rotation on the primary Region key.\n\
  \      \n\
  \       You cannot initiate on-demand rotation of \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#aws-managed-key}Amazon \
   Web Services managed KMS keys}. KMS always rotates the key material of Amazon Web Services \
   managed keys every year. Rotation of \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#aws-owned-key}Amazon Web \
   Services owned KMS keys} is managed by the Amazon Web Services service that owns the key.\n\
  \       \n\
  \        The KMS key that you use for this operation must be in a compatible key state. For \
   details, see {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html}Key states \
   of KMS keys} in the {i Key Management Service Developer Guide}.\n\
  \        \n\
  \          {b Cross-account use}: No. You cannot perform this operation on a KMS key in a \
   different Amazon Web Services account.\n\
  \         \n\
  \           {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:RotateKeyOnDemand} \
   (key policy)\n\
  \          \n\
  \            {b Related operations:} \n\
  \           \n\
  \            {ul\n\
  \                  {-   [EnableKeyRotation] \n\
  \                      \n\
  \                       }\n\
  \                  {-   [DisableKeyRotation] \n\
  \                      \n\
  \                       }\n\
  \                  {-   [GetKeyRotationStatus] \n\
  \                      \n\
  \                       }\n\
  \                  {-   [ImportKeyMaterial] \n\
  \                      \n\
  \                       }\n\
  \                  {-   [ListKeyRotations] \n\
  \                      \n\
  \                       }\n\
  \                  }\n\
  \    {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \   "]

module ScheduleKeyDeletion : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DependencyTimeoutException of dependency_timeout_exception
    | `InvalidArnException of invalid_arn_exception
    | `KMSInternalException of kms_internal_exception
    | `KMSInvalidStateException of kms_invalid_state_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    schedule_key_deletion_request ->
    ( schedule_key_deletion_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `InvalidArnException of invalid_arn_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    schedule_key_deletion_request ->
    ( schedule_key_deletion_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `InvalidArnException of invalid_arn_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Schedules the deletion of a KMS key. By default, KMS applies a waiting period of 30 days, but \
   you can specify a waiting period of 7-30 days. When this operation is successful, the key state \
   of the KMS key changes to [PendingDeletion] and the key can't be used in any cryptographic \
   operations. It remains in this state for the duration of the waiting period. Before the waiting \
   period ends, you can use [CancelKeyDeletion] to cancel the deletion of the KMS key. After the \
   waiting period ends, KMS deletes the KMS key, its key material, and all KMS data associated \
   with it, including all aliases that refer to it.\n\n\
  \  Deleting a KMS key is a destructive and potentially dangerous operation. When a KMS key is \
   deleted, all data that was encrypted under the KMS key is unrecoverable. (The only exception is \
   a \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/multi-region-keys-delete.html}multi-Region \
   replica key}, or an \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/deleting-keys.html#import-delete-key}asymmetric \
   or HMAC KMS key with imported key material}.) To prevent the use of a KMS key without deleting \
   it, use [DisableKey]. \n\
  \  \n\
  \    You can schedule the deletion of a multi-Region primary key and its replica keys at any \
   time. However, KMS will not delete a multi-Region primary key with existing replica keys. If \
   you schedule the deletion of a primary key with replicas, its key state changes to \
   [PendingReplicaDeletion] and it cannot be replicated or used in cryptographic operations. This \
   status can continue indefinitely. When the last of its replicas keys is deleted (not just \
   scheduled), the key state of the primary key changes to [PendingDeletion] and its waiting \
   period ([PendingWindowInDays]) begins. For details, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/deleting-keys.html#deleting-mrks}Deleting \
   multi-Region keys} in the {i Key Management Service Developer Guide}.\n\
  \    \n\
  \     When KMS \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/deleting-keys.html#delete-cmk-keystore}deletes \
   a KMS key from an CloudHSM key store}, it makes a best effort to delete the associated key \
   material from the associated CloudHSM cluster. However, you might need to manually \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/fix-keystore.html#fix-keystore-orphaned-key}delete \
   the orphaned key material} from the cluster and its backups. \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/deleting-keys.html#delete-xks-key}Deleting \
   a KMS key from an external key store} has no effect on the associated external key. However, \
   for both types of custom key stores, deleting a KMS key is destructive and irreversible. You \
   cannot decrypt ciphertext encrypted under the KMS key by using only its associated external key \
   or CloudHSM key. Also, you cannot recreate a KMS key in an external key store by creating a new \
   KMS key with the same key material.\n\
  \     \n\
  \      For more information about scheduling a KMS key for deletion, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/deleting-keys.html}Deleting KMS keys} \
   in the {i Key Management Service Developer Guide}.\n\
  \      \n\
  \       The KMS key that you use for this operation must be in a compatible key state. For \
   details, see {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html}Key states \
   of KMS keys} in the {i Key Management Service Developer Guide}.\n\
  \       \n\
  \         {b Cross-account use}: No. You cannot perform this operation on a KMS key in a \
   different Amazon Web Services account.\n\
  \        \n\
  \          {b Required permissions}: kms:ScheduleKeyDeletion (key policy)\n\
  \         \n\
  \           {b Related operations} \n\
  \          \n\
  \           {ul\n\
  \                 {-   [CancelKeyDeletion] \n\
  \                     \n\
  \                      }\n\
  \                 {-   [DisableKey] \n\
  \                     \n\
  \                      }\n\
  \                 }\n\
  \    {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \   "]

module Sign : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DependencyTimeoutException of dependency_timeout_exception
    | `DisabledException of disabled_exception
    | `DryRunOperationException of dry_run_operation_exception
    | `InvalidGrantTokenException of invalid_grant_token_exception
    | `InvalidKeyUsageException of invalid_key_usage_exception
    | `KeyUnavailableException of key_unavailable_exception
    | `KMSInternalException of kms_internal_exception
    | `KMSInvalidStateException of kms_invalid_state_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    sign_request ->
    ( sign_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `DisabledException of disabled_exception
      | `DryRunOperationException of dry_run_operation_exception
      | `InvalidGrantTokenException of invalid_grant_token_exception
      | `InvalidKeyUsageException of invalid_key_usage_exception
      | `KeyUnavailableException of key_unavailable_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    sign_request ->
    ( sign_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `DisabledException of disabled_exception
      | `DryRunOperationException of dry_run_operation_exception
      | `InvalidGrantTokenException of invalid_grant_token_exception
      | `InvalidKeyUsageException of invalid_key_usage_exception
      | `KeyUnavailableException of key_unavailable_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates a {{:https://en.wikipedia.org/wiki/Digital_signature}digital signature} for a message \
   or message digest by using the private key in an asymmetric signing KMS key. To verify the \
   signature, use the [Verify] operation, or use the public key in the same asymmetric KMS key \
   outside of KMS. For information about asymmetric KMS keys, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/symmetric-asymmetric.html}Asymmetric \
   KMS keys} in the {i Key Management Service Developer Guide}.\n\n\
  \ Digital signatures are generated and verified by using asymmetric key pair, such as an RSA, \
   ECC, or ML-DSA pair that is represented by an asymmetric KMS key. The key owner (or an \
   authorized user) uses their private key to sign a message. Anyone with the public key can \
   verify that the message was signed with that particular private key and that the message hasn't \
   changed since it was signed. \n\
  \ \n\
  \  To use the [Sign] operation, provide the following information:\n\
  \  \n\
  \   {ul\n\
  \         {-  Use the [KeyId] parameter to identify an asymmetric KMS key with a [KeyUsage] \
   value of [SIGN_VERIFY]. To get the [KeyUsage] value of a KMS key, use the [DescribeKey] \
   operation. The caller must have [kms:Sign] permission on the KMS key.\n\
  \             \n\
  \              }\n\
  \         {-  Use the [Message] parameter to specify the message or message digest to sign. You \
   can submit messages of up to 4096 bytes. To sign a larger message, generate a hash digest of \
   the message, and then provide the hash digest in the [Message] parameter. To indicate whether \
   the message is a full message, a digest, or an ML-DSA EXTERNAL_MU, use the [MessageType] \
   parameter.\n\
  \             \n\
  \              }\n\
  \         {-  Choose a signing algorithm that is compatible with the KMS key. \n\
  \             \n\
  \              }\n\
  \         }\n\
  \    When signing a message, be sure to record the KMS key and the signing algorithm. This \
   information is required to verify the signature.\n\
  \    \n\
  \       Best practices recommend that you limit the time during which any signature is \
   effective. This deters an attack where the actor uses a signed message to establish validity \
   repeatedly or long after the message is superseded. Signatures do not include a timestamp, but \
   you can include a timestamp in the signed message to help you detect when its time to refresh \
   the signature. \n\
  \       \n\
  \         To verify the signature that this operation generates, use the [Verify] operation. Or \
   use the [GetPublicKey] operation to download the public key and then use the public key to \
   verify the signature outside of KMS. \n\
  \         \n\
  \          The KMS key that you use for this operation must be in a compatible key state. For \
   details, see {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html}Key states \
   of KMS keys} in the {i Key Management Service Developer Guide}.\n\
  \          \n\
  \            {b Cross-account use}: Yes. To perform this operation with a KMS key in a different \
   Amazon Web Services account, specify the key ARN or alias ARN in the value of the [KeyId] \
   parameter.\n\
  \           \n\
  \             {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:Sign} \
   (key policy)\n\
  \            \n\
  \              {b Related operations}: [Verify] \n\
  \             \n\
  \               {b Eventual consistency}: The KMS API follows an eventual consistency model. For \
   more information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \              "]

module TagResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidArnException of invalid_arn_exception
    | `KMSInternalException of kms_internal_exception
    | `KMSInvalidStateException of kms_invalid_state_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotFoundException of not_found_exception
    | `TagException of tag_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    tag_resource_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidArnException of invalid_arn_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception
      | `TagException of tag_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    tag_resource_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidArnException of invalid_arn_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception
      | `TagException of tag_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Adds or edits tags on a \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#customer-mgn-key}customer \
   managed key}.\n\n\
  \  Tagging or untagging a KMS key can allow or deny permission to the KMS key. For details, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/abac.html}ABAC for KMS} in the {i Key \
   Management Service Developer Guide}.\n\
  \  \n\
  \    Each tag consists of a tag key and a tag value, both of which are case-sensitive strings. \
   The tag value can be an empty (null) string. To add a tag, specify a new tag key and a tag \
   value. To edit a tag, specify an existing tag key and a new tag value.\n\
  \    \n\
  \     You can use this operation to tag a \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#customer-mgn-key}customer \
   managed key}, but you cannot tag an \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#aws-managed-key}Amazon \
   Web Services managed key}, an \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#aws-owned-key}Amazon Web \
   Services owned key}, a \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-store-overview.html}custom key \
   store}, or an {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-alias.html}alias}.\n\
  \     \n\
  \      You can also add tags to a KMS key while creating it ([CreateKey]) or replicating it \
   ([ReplicateKey]).\n\
  \      \n\
  \       For information about using tags in KMS, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/tagging-keys.html}Tagging keys}. For \
   general information about tags, including the format and syntax, see \
   {{:https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html}Tagging Amazon Web Services \
   resources} in the {i Amazon Web Services General Reference}. \n\
  \       \n\
  \        The KMS key that you use for this operation must be in a compatible key state. For \
   details, see {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html}Key states \
   of KMS keys} in the {i Key Management Service Developer Guide}.\n\
  \        \n\
  \          {b Cross-account use}: No. You cannot perform this operation on a KMS key in a \
   different Amazon Web Services account. \n\
  \         \n\
  \           {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:TagResource} \
   (key policy)\n\
  \          \n\
  \            {b Related operations} \n\
  \           \n\
  \            {ul\n\
  \                  {-   [CreateKey] \n\
  \                      \n\
  \                       }\n\
  \                  {-   [ListResourceTags] \n\
  \                      \n\
  \                       }\n\
  \                  {-   [ReplicateKey] \n\
  \                      \n\
  \                       }\n\
  \                  {-   [UntagResource] \n\
  \                      \n\
  \                       }\n\
  \                  }\n\
  \    {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \   "]

module UntagResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidArnException of invalid_arn_exception
    | `KMSInternalException of kms_internal_exception
    | `KMSInvalidStateException of kms_invalid_state_exception
    | `NotFoundException of not_found_exception
    | `TagException of tag_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    untag_resource_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidArnException of invalid_arn_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception
      | `TagException of tag_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    untag_resource_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidArnException of invalid_arn_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception
      | `TagException of tag_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes tags from a \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#customer-mgn-key}customer \
   managed key}. To delete a tag, specify the tag key and the KMS key.\n\n\
  \  Tagging or untagging a KMS key can allow or deny permission to the KMS key. For details, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/abac.html}ABAC for KMS} in the {i Key \
   Management Service Developer Guide}.\n\
  \  \n\
  \    When it succeeds, the [UntagResource] operation doesn't return any output. Also, if the \
   specified tag key isn't found on the KMS key, it doesn't throw an exception or return a \
   response. To confirm that the operation worked, use the [ListResourceTags] operation.\n\
  \    \n\
  \     For information about using tags in KMS, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/tagging-keys.html}Tagging keys}. For \
   general information about tags, including the format and syntax, see \
   {{:https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html}Tagging Amazon Web Services \
   resources} in the {i Amazon Web Services General Reference}. \n\
  \     \n\
  \      The KMS key that you use for this operation must be in a compatible key state. For \
   details, see {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html}Key states \
   of KMS keys} in the {i Key Management Service Developer Guide}.\n\
  \      \n\
  \        {b Cross-account use}: No. You cannot perform this operation on a KMS key in a \
   different Amazon Web Services account.\n\
  \       \n\
  \         {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:UntagResource} \
   (key policy)\n\
  \        \n\
  \          {b Related operations} \n\
  \         \n\
  \          {ul\n\
  \                {-   [CreateKey] \n\
  \                    \n\
  \                     }\n\
  \                {-   [ListResourceTags] \n\
  \                    \n\
  \                     }\n\
  \                {-   [ReplicateKey] \n\
  \                    \n\
  \                     }\n\
  \                {-   [TagResource] \n\
  \                    \n\
  \                     }\n\
  \                }\n\
  \    {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \   "]

module UpdateAlias : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DependencyTimeoutException of dependency_timeout_exception
    | `KMSInternalException of kms_internal_exception
    | `KMSInvalidStateException of kms_invalid_state_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_alias_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_alias_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Associates an existing KMS alias with a different KMS key. Each alias is associated with only \
   one KMS key at a time, although a KMS key can have multiple aliases. The alias and the KMS key \
   must be in the same Amazon Web Services account and Region.\n\n\
  \  Adding, deleting, or updating an alias can allow or deny permission to the KMS key. For \
   details, see {{:https://docs.aws.amazon.com/kms/latest/developerguide/abac.html}ABAC for KMS} \
   in the {i Key Management Service Developer Guide}.\n\
  \  \n\
  \    The current and new KMS key must be the same type (both symmetric or both asymmetric or \
   both HMAC), and they must have the same key usage. This restriction prevents errors in code \
   that uses aliases. If you must assign an alias to a different type of KMS key, use \
   [DeleteAlias] to delete the old alias and [CreateAlias] to create a new alias.\n\
  \    \n\
  \     You cannot use [UpdateAlias] to change an alias name. To change an alias name, use \
   [DeleteAlias] to delete the old alias and [CreateAlias] to create a new alias.\n\
  \     \n\
  \      Because an alias is not a property of a KMS key, you can create, update, and delete the \
   aliases of a KMS key without affecting the KMS key. Also, aliases do not appear in the response \
   from the [DescribeKey] operation. To get the aliases of all KMS keys in the account, use the \
   [ListAliases] operation. \n\
  \      \n\
  \       The KMS key that you use for this operation must be in a compatible key state. For \
   details, see {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html}Key states \
   of KMS keys} in the {i Key Management Service Developer Guide}.\n\
  \       \n\
  \         {b Cross-account use}: No. You cannot perform this operation on a KMS key in a \
   different Amazon Web Services account. \n\
  \        \n\
  \          {b Required permissions} \n\
  \         \n\
  \          {ul\n\
  \                {-   \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:UpdateAlias} \
   on the alias (IAM policy).\n\
  \                    \n\
  \                     }\n\
  \                {-   \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:UpdateAlias} \
   on the current KMS key (key policy).\n\
  \                    \n\
  \                     }\n\
  \                {-   \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:UpdateAlias} \
   on the new KMS key (key policy).\n\
  \                    \n\
  \                     }\n\
  \                }\n\
  \   For details, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-alias.html#alias-access}Controlling \
   access to aliases} in the {i Key Management Service Developer Guide}.\n\
  \   \n\
  \     {b Related operations:} \n\
  \    \n\
  \     {ul\n\
  \           {-   [CreateAlias] \n\
  \               \n\
  \                }\n\
  \           {-   [DeleteAlias] \n\
  \               \n\
  \                }\n\
  \           {-   [ListAliases] \n\
  \               \n\
  \                }\n\
  \           }\n\
  \    {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \   "]

module UpdateCustomKeyStore : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CloudHsmClusterInvalidConfigurationException of
      cloud_hsm_cluster_invalid_configuration_exception
    | `CloudHsmClusterNotActiveException of cloud_hsm_cluster_not_active_exception
    | `CloudHsmClusterNotFoundException of cloud_hsm_cluster_not_found_exception
    | `CloudHsmClusterNotRelatedException of cloud_hsm_cluster_not_related_exception
    | `CustomKeyStoreInvalidStateException of custom_key_store_invalid_state_exception
    | `CustomKeyStoreNameInUseException of custom_key_store_name_in_use_exception
    | `CustomKeyStoreNotFoundException of custom_key_store_not_found_exception
    | `KMSInternalException of kms_internal_exception
    | `XksProxyIncorrectAuthenticationCredentialException of
      xks_proxy_incorrect_authentication_credential_exception
    | `XksProxyInvalidConfigurationException of xks_proxy_invalid_configuration_exception
    | `XksProxyInvalidResponseException of xks_proxy_invalid_response_exception
    | `XksProxyUriEndpointInUseException of xks_proxy_uri_endpoint_in_use_exception
    | `XksProxyUriInUseException of xks_proxy_uri_in_use_exception
    | `XksProxyUriUnreachableException of xks_proxy_uri_unreachable_exception
    | `XksProxyVpcEndpointServiceInUseException of xks_proxy_vpc_endpoint_service_in_use_exception
    | `XksProxyVpcEndpointServiceInvalidConfigurationException of
      xks_proxy_vpc_endpoint_service_invalid_configuration_exception
    | `XksProxyVpcEndpointServiceNotFoundException of
      xks_proxy_vpc_endpoint_service_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_custom_key_store_request ->
    ( update_custom_key_store_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `CloudHsmClusterInvalidConfigurationException of
        cloud_hsm_cluster_invalid_configuration_exception
      | `CloudHsmClusterNotActiveException of cloud_hsm_cluster_not_active_exception
      | `CloudHsmClusterNotFoundException of cloud_hsm_cluster_not_found_exception
      | `CloudHsmClusterNotRelatedException of cloud_hsm_cluster_not_related_exception
      | `CustomKeyStoreInvalidStateException of custom_key_store_invalid_state_exception
      | `CustomKeyStoreNameInUseException of custom_key_store_name_in_use_exception
      | `CustomKeyStoreNotFoundException of custom_key_store_not_found_exception
      | `KMSInternalException of kms_internal_exception
      | `XksProxyIncorrectAuthenticationCredentialException of
        xks_proxy_incorrect_authentication_credential_exception
      | `XksProxyInvalidConfigurationException of xks_proxy_invalid_configuration_exception
      | `XksProxyInvalidResponseException of xks_proxy_invalid_response_exception
      | `XksProxyUriEndpointInUseException of xks_proxy_uri_endpoint_in_use_exception
      | `XksProxyUriInUseException of xks_proxy_uri_in_use_exception
      | `XksProxyUriUnreachableException of xks_proxy_uri_unreachable_exception
      | `XksProxyVpcEndpointServiceInUseException of xks_proxy_vpc_endpoint_service_in_use_exception
      | `XksProxyVpcEndpointServiceInvalidConfigurationException of
        xks_proxy_vpc_endpoint_service_invalid_configuration_exception
      | `XksProxyVpcEndpointServiceNotFoundException of
        xks_proxy_vpc_endpoint_service_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_custom_key_store_request ->
    ( update_custom_key_store_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `CloudHsmClusterInvalidConfigurationException of
        cloud_hsm_cluster_invalid_configuration_exception
      | `CloudHsmClusterNotActiveException of cloud_hsm_cluster_not_active_exception
      | `CloudHsmClusterNotFoundException of cloud_hsm_cluster_not_found_exception
      | `CloudHsmClusterNotRelatedException of cloud_hsm_cluster_not_related_exception
      | `CustomKeyStoreInvalidStateException of custom_key_store_invalid_state_exception
      | `CustomKeyStoreNameInUseException of custom_key_store_name_in_use_exception
      | `CustomKeyStoreNotFoundException of custom_key_store_not_found_exception
      | `KMSInternalException of kms_internal_exception
      | `XksProxyIncorrectAuthenticationCredentialException of
        xks_proxy_incorrect_authentication_credential_exception
      | `XksProxyInvalidConfigurationException of xks_proxy_invalid_configuration_exception
      | `XksProxyInvalidResponseException of xks_proxy_invalid_response_exception
      | `XksProxyUriEndpointInUseException of xks_proxy_uri_endpoint_in_use_exception
      | `XksProxyUriInUseException of xks_proxy_uri_in_use_exception
      | `XksProxyUriUnreachableException of xks_proxy_uri_unreachable_exception
      | `XksProxyVpcEndpointServiceInUseException of xks_proxy_vpc_endpoint_service_in_use_exception
      | `XksProxyVpcEndpointServiceInvalidConfigurationException of
        xks_proxy_vpc_endpoint_service_invalid_configuration_exception
      | `XksProxyVpcEndpointServiceNotFoundException of
        xks_proxy_vpc_endpoint_service_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Changes the properties of a custom key store. You can use this operation to change the \
   properties of an CloudHSM key store or an external key store.\n\n\
  \ Use the required [CustomKeyStoreId] parameter to identify the custom key store. Use the \
   remaining optional parameters to change its properties. This operation does not return any \
   property values. To verify the updated property values, use the [DescribeCustomKeyStores] \
   operation.\n\
  \ \n\
  \   This operation is part of the custom key stores feature in KMS, which combines the \
   convenience and extensive integration of KMS with the isolation and control of a key store that \
   you own and manage.\n\
  \  \n\
  \    When updating the properties of an external key store, verify that the updated settings \
   connect your key store, via the external key store proxy, to the same external key manager as \
   the previous settings, or to a backup or snapshot of the external key manager with the same \
   cryptographic keys. If the updated connection settings fail, you can fix them and retry, \
   although an extended delay might disrupt Amazon Web Services services. However, if KMS \
   permanently loses its access to cryptographic keys, ciphertext encrypted under those keys is \
   unrecoverable.\n\
  \    \n\
  \       For external key stores:\n\
  \       \n\
  \        Some external key managers provide a simpler method for updating an external key store. \
   For details, see your external key manager documentation.\n\
  \        \n\
  \         When updating an external key store in the KMS console, you can upload a JSON-based \
   proxy configuration file with the desired values. You cannot upload the proxy configuration \
   file to the [UpdateCustomKeyStore] operation. However, you can use the file to help you \
   determine the correct values for the [UpdateCustomKeyStore] parameters.\n\
  \         \n\
  \           For an CloudHSM key store, you can use this operation to change the custom key store \
   friendly name ([NewCustomKeyStoreName]), to tell KMS about a change to the [kmsuser] crypto \
   user password ([KeyStorePassword]), or to associate the custom key store with a different, but \
   related, CloudHSM cluster ([CloudHsmClusterId]). To update most properties of an CloudHSM key \
   store, the [ConnectionState] of the CloudHSM key store must be [DISCONNECTED]. However, you can \
   update the [CustomKeyStoreName] of an AWS CloudHSM key store when it is in the [CONNECTED] or \
   [DISCONNECTED] state.\n\
  \           \n\
  \            For an external key store, you can use this operation to change the custom key \
   store friendly name ([NewCustomKeyStoreName]), or to tell KMS about a change to the external \
   key store proxy authentication credentials ([XksProxyAuthenticationCredential]), connection \
   method ([XksProxyConnectivity]), external proxy endpoint ([XksProxyUriEndpoint]) and path \
   ([XksProxyUriPath]). For external key stores with an [XksProxyConnectivity] of \
   [VPC_ENDPOINT_SERVICE], you can also update the Amazon VPC endpoint service name \
   ([XksProxyVpcEndpointServiceName]). To update most properties of an external key store, the \
   [ConnectionState] of the external key store must be [DISCONNECTED]. However, you can update the \
   [CustomKeyStoreName], [XksProxyAuthenticationCredential], and [XksProxyUriPath] of an external \
   key store when it is in the CONNECTED or DISCONNECTED state. \n\
  \            \n\
  \             If your update requires a [DISCONNECTED] state, before using \
   [UpdateCustomKeyStore], use the [DisconnectCustomKeyStore] operation to disconnect the custom \
   key store. After the [UpdateCustomKeyStore] operation completes, use the \
   [ConnectCustomKeyStore] to reconnect the custom key store. To find the [ConnectionState] of the \
   custom key store, use the [DescribeCustomKeyStores] operation. \n\
  \             \n\
  \               \n\
  \              \n\
  \               Before updating the custom key store, verify that the new values allow KMS to \
   connect the custom key store to its backing key store. For example, before you change the \
   [XksProxyUriPath] value, verify that the external key store proxy is reachable at the new path.\n\
  \               \n\
  \                If the operation succeeds, it returns a JSON object with no properties.\n\
  \                \n\
  \                  {b Cross-account use}: No. You cannot perform this operation on a custom key \
   store in a different Amazon Web Services account.\n\
  \                 \n\
  \                   {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:UpdateCustomKeyStore} \
   (IAM policy)\n\
  \                  \n\
  \                    {b Related operations:} \n\
  \                   \n\
  \                    {ul\n\
  \                          {-   [ConnectCustomKeyStore] \n\
  \                              \n\
  \                               }\n\
  \                          {-   [CreateCustomKeyStore] \n\
  \                              \n\
  \                               }\n\
  \                          {-   [DeleteCustomKeyStore] \n\
  \                              \n\
  \                               }\n\
  \                          {-   [DescribeCustomKeyStores] \n\
  \                              \n\
  \                               }\n\
  \                          {-   [DisconnectCustomKeyStore] \n\
  \                              \n\
  \                               }\n\
  \                          }\n\
  \    {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \   "]

module UpdateKeyDescription : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DependencyTimeoutException of dependency_timeout_exception
    | `InvalidArnException of invalid_arn_exception
    | `KMSInternalException of kms_internal_exception
    | `KMSInvalidStateException of kms_invalid_state_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_key_description_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `InvalidArnException of invalid_arn_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_key_description_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `InvalidArnException of invalid_arn_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Updates the description of a KMS key. To see the description of a KMS key, use [DescribeKey]. \n\n\
  \ The KMS key that you use for this operation must be in a compatible key state. For details, \
   see {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html}Key states of KMS \
   keys} in the {i Key Management Service Developer Guide}.\n\
  \ \n\
  \   {b Cross-account use}: No. You cannot perform this operation on a KMS key in a different \
   Amazon Web Services account. \n\
  \  \n\
  \    {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:UpdateKeyDescription} \
   (key policy)\n\
  \   \n\
  \     {b Related operations} \n\
  \    \n\
  \     {ul\n\
  \           {-   [CreateKey] \n\
  \               \n\
  \                }\n\
  \           {-   [DescribeKey] \n\
  \               \n\
  \                }\n\
  \           }\n\
  \    {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \   "]

module UpdatePrimaryRegion : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DisabledException of disabled_exception
    | `InvalidArnException of invalid_arn_exception
    | `KMSInternalException of kms_internal_exception
    | `KMSInvalidStateException of kms_invalid_state_exception
    | `NotFoundException of not_found_exception
    | `UnsupportedOperationException of unsupported_operation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_primary_region_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DisabledException of disabled_exception
      | `InvalidArnException of invalid_arn_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception
      | `UnsupportedOperationException of unsupported_operation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_primary_region_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DisabledException of disabled_exception
      | `InvalidArnException of invalid_arn_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception
      | `UnsupportedOperationException of unsupported_operation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Changes the primary key of a multi-Region key. \n\n\
  \ This operation changes the replica key in the specified Region to a primary key and changes \
   the former primary key to a replica key. For example, suppose you have a primary key in \
   [us-east-1] and a replica key in [eu-west-2]. If you run [UpdatePrimaryRegion] with a \
   [PrimaryRegion] value of [eu-west-2], the primary key is now the key in [eu-west-2], and the \
   key in [us-east-1] becomes a replica key. For details, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/multi-region-update.html}Change the \
   primary key in a set of multi-Region keys} in the {i Key Management Service Developer Guide}.\n\
  \ \n\
  \  This operation supports {i multi-Region keys}, an KMS feature that lets you create multiple \
   interoperable KMS keys in different Amazon Web Services Regions. Because these KMS keys have \
   the same key ID, key material, and other metadata, you can use them interchangeably to encrypt \
   data in one Amazon Web Services Region and decrypt it in a different Amazon Web Services Region \
   without re-encrypting the data or making a cross-Region call. For more information about \
   multi-Region keys, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/multi-region-keys-overview.html}Multi-Region \
   keys in KMS} in the {i Key Management Service Developer Guide}.\n\
  \  \n\
  \   The {i primary key} of a multi-Region key is the source for properties that are always \
   shared by primary and replica keys, including the key material, \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-id}key ID}, \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-spec}key spec}, \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-usage}key usage}, \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-origin}key material \
   origin}, and \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/rotate-keys.html}automatic key \
   rotation}. It's the only key that can be replicated. You cannot \
   {{:https://docs.aws.amazon.com/kms/latest/APIReference/API_ScheduleKeyDeletion.html}delete the \
   primary key} until all replica keys are deleted.\n\
  \   \n\
  \    The key ID and primary Region that you specify uniquely identify the replica key that will \
   become the primary key. The primary Region must already have a replica key. This operation does \
   not create a KMS key in the specified Region. To find the replica keys, use the [DescribeKey] \
   operation on the primary key or any replica key. To create a replica key, use the \
   [ReplicateKey] operation.\n\
  \    \n\
  \     You can run this operation while using the affected multi-Region keys in cryptographic \
   operations. This operation should not delay, interrupt, or cause failures in cryptographic \
   operations. \n\
  \     \n\
  \      Even after this operation completes, the process of updating the primary Region might \
   still be in progress for a few more seconds. Operations such as [DescribeKey] might display \
   both the old and new primary keys as replicas. The old and new primary keys have a transient \
   key state of [Updating]. The original key state is restored when the update is complete. While \
   the key state is [Updating], you can use the keys in cryptographic operations, but you cannot \
   replicate the new primary key or perform certain management operations, such as enabling or \
   disabling these keys. For details about the [Updating] key state, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html}Key states of KMS keys} \
   in the {i Key Management Service Developer Guide}.\n\
  \      \n\
  \       This operation does not return any output. To verify that primary key is changed, use \
   the [DescribeKey] operation.\n\
  \       \n\
  \         {b Cross-account use}: No. You cannot use this operation in a different Amazon Web \
   Services account. \n\
  \        \n\
  \          {b Required permissions}: \n\
  \         \n\
  \          {ul\n\
  \                {-   [kms:UpdatePrimaryRegion] on the current primary key (in the primary key's \
   Region). Include this permission primary key's key policy.\n\
  \                    \n\
  \                     }\n\
  \                {-   [kms:UpdatePrimaryRegion] on the current replica key (in the replica key's \
   Region). Include this permission in the replica key's key policy.\n\
  \                    \n\
  \                     }\n\
  \                }  {b Related operations} \n\
  \                  \n\
  \                   {ul\n\
  \                         {-   [CreateKey] \n\
  \                             \n\
  \                              }\n\
  \                         {-   [ReplicateKey] \n\
  \                             \n\
  \                              }\n\
  \                         }\n\
  \    {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \   "]

module Verify : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DependencyTimeoutException of dependency_timeout_exception
    | `DisabledException of disabled_exception
    | `DryRunOperationException of dry_run_operation_exception
    | `InvalidGrantTokenException of invalid_grant_token_exception
    | `InvalidKeyUsageException of invalid_key_usage_exception
    | `KeyUnavailableException of key_unavailable_exception
    | `KMSInternalException of kms_internal_exception
    | `KMSInvalidSignatureException of kms_invalid_signature_exception
    | `KMSInvalidStateException of kms_invalid_state_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    verify_request ->
    ( verify_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `DisabledException of disabled_exception
      | `DryRunOperationException of dry_run_operation_exception
      | `InvalidGrantTokenException of invalid_grant_token_exception
      | `InvalidKeyUsageException of invalid_key_usage_exception
      | `KeyUnavailableException of key_unavailable_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidSignatureException of kms_invalid_signature_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    verify_request ->
    ( verify_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DependencyTimeoutException of dependency_timeout_exception
      | `DisabledException of disabled_exception
      | `DryRunOperationException of dry_run_operation_exception
      | `InvalidGrantTokenException of invalid_grant_token_exception
      | `InvalidKeyUsageException of invalid_key_usage_exception
      | `KeyUnavailableException of key_unavailable_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidSignatureException of kms_invalid_signature_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Verifies a digital signature that was generated by the [Sign] operation. \n\n\
  \ \n\
  \ \n\
  \  Verification confirms that an authorized user signed the message with the specified KMS key \
   and signing algorithm, and the message hasn't changed since it was signed. If the signature is \
   verified, the value of the [SignatureValid] field in the response is [True]. If the signature \
   verification fails, the [Verify] operation fails with an [KMSInvalidSignatureException] \
   exception.\n\
  \  \n\
  \   A digital signature is generated by using the private key in an asymmetric KMS key. The \
   signature is verified by using the public key in the same asymmetric KMS key. For information \
   about asymmetric KMS keys, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/symmetric-asymmetric.html}Asymmetric \
   KMS keys} in the {i Key Management Service Developer Guide}.\n\
  \   \n\
  \    To use the [Verify] operation, specify the same asymmetric KMS key, message, and signing \
   algorithm that were used to produce the signature. The message type does not need to be the \
   same as the one used for signing, but it must indicate whether the value of the [Message] \
   parameter should be hashed as part of the verification process.\n\
  \    \n\
  \     You can also verify the digital signature by using the public key of the KMS key outside \
   of KMS. Use the [GetPublicKey] operation to download the public key in the asymmetric KMS key \
   and then use the public key to verify the signature outside of KMS. The advantage of using the \
   [Verify] operation is that it is performed within KMS. As a result, it's easy to call, the \
   operation is performed within the FIPS boundary, it is logged in CloudTrail, and you can use \
   key policy and IAM policy to determine who is authorized to use the KMS key to verify \
   signatures.\n\
  \     \n\
  \      To verify a signature outside of KMS with an SM2 public key (China Regions only), you \
   must specify the distinguishing ID. By default, KMS uses [1234567812345678] as the \
   distinguishing ID. For more information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/offline-operations.html#key-spec-sm-offline-verification}Offline \
   verification with SM2 key pairs}.\n\
  \      \n\
  \       The KMS key that you use for this operation must be in a compatible key state. For \
   details, see {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html}Key states \
   of KMS keys} in the {i Key Management Service Developer Guide}.\n\
  \       \n\
  \         {b Cross-account use}: Yes. To perform this operation with a KMS key in a different \
   Amazon Web Services account, specify the key ARN or alias ARN in the value of the [KeyId] \
   parameter. \n\
  \        \n\
  \          {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:Verify} \
   (key policy)\n\
  \         \n\
  \           {b Related operations}: [Sign] \n\
  \          \n\
  \            {b Eventual consistency}: The KMS API follows an eventual consistency model. For \
   more information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \           "]

(** {1:service Service metadata and endpoint resolution} *)
module VerifyMac : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DisabledException of disabled_exception
    | `DryRunOperationException of dry_run_operation_exception
    | `InvalidGrantTokenException of invalid_grant_token_exception
    | `InvalidKeyUsageException of invalid_key_usage_exception
    | `KeyUnavailableException of key_unavailable_exception
    | `KMSInternalException of kms_internal_exception
    | `KMSInvalidMacException of kms_invalid_mac_exception
    | `KMSInvalidStateException of kms_invalid_state_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    verify_mac_request ->
    ( verify_mac_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DisabledException of disabled_exception
      | `DryRunOperationException of dry_run_operation_exception
      | `InvalidGrantTokenException of invalid_grant_token_exception
      | `InvalidKeyUsageException of invalid_key_usage_exception
      | `KeyUnavailableException of key_unavailable_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidMacException of kms_invalid_mac_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    verify_mac_request ->
    ( verify_mac_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `DisabledException of disabled_exception
      | `DryRunOperationException of dry_run_operation_exception
      | `InvalidGrantTokenException of invalid_grant_token_exception
      | `InvalidKeyUsageException of invalid_key_usage_exception
      | `KeyUnavailableException of key_unavailable_exception
      | `KMSInternalException of kms_internal_exception
      | `KMSInvalidMacException of kms_invalid_mac_exception
      | `KMSInvalidStateException of kms_invalid_state_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Verifies the hash-based message authentication code (HMAC) for a specified message, HMAC KMS \
   key, and MAC algorithm. To verify the HMAC, [VerifyMac] computes an HMAC using the message, \
   HMAC KMS key, and MAC algorithm that you specify, and compares the computed HMAC to the HMAC \
   that you specify. If the HMACs are identical, the verification succeeds; otherwise, it fails. \
   Verification indicates that the message hasn't changed since the HMAC was calculated, and the \
   specified key was used to generate and verify the HMAC.\n\n\
  \ HMAC KMS keys and the HMAC algorithms that KMS uses conform to industry standards defined in \
   {{:https://datatracker.ietf.org/doc/html/rfc2104}RFC 2104}.\n\
  \ \n\
  \  This operation is part of KMS support for HMAC KMS keys. For details, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/hmac.html}HMAC keys in KMS} in the {i \
   Key Management Service Developer Guide}.\n\
  \  \n\
  \   The KMS key that you use for this operation must be in a compatible key state. For details, \
   see {{:https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html}Key states of KMS \
   keys} in the {i Key Management Service Developer Guide}.\n\
  \   \n\
  \     {b Cross-account use}: Yes. To perform this operation with a KMS key in a different Amazon \
   Web Services account, specify the key ARN or alias ARN in the value of the [KeyId] parameter. \n\
  \    \n\
  \      {b Required permissions}: \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html}kms:VerifyMac} \
   (key policy)\n\
  \     \n\
  \       {b Related operations}: [GenerateMac] \n\
  \      \n\
  \        {b Eventual consistency}: The KMS API follows an eventual consistency model. For more \
   information, see \
   {{:https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency}KMS \
   eventual consistency}.\n\
  \       "]

module Service_metadata = Service_metadata

(** {1:Serialization and Deserialization} *)

module Json_serializers = Json_serializers
module Json_deserializers = Json_deserializers
