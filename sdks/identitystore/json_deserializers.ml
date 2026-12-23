open Smaws_Lib.Json.DeserializeHelpers
open Types

let validation_exception_reason_of_yojson (tree : t) path =
  ((match tree with
    | `String "KMS_DISABLED" -> KMS_DISABLED
    | `String "KMS_INVALID_STATE" -> KMS_INVALID_STATE
    | `String "KMS_INVALID_KEY_USAGE" -> KMS_INVALID_KEY_USAGE
    | `String "KMS_INVALID_ARN" -> KMS_INVALID_ARN
    | `String value ->
        raise (deserialize_unknown_enum_value_error path "ValidationExceptionReason" value)
    | _ -> raise (deserialize_wrong_type_error path "ValidationExceptionReason")
     : validation_exception_reason)
    : validation_exception_reason)

let exception_message_of_yojson = string_of_yojson
let request_id_of_yojson = string_of_yojson

let validation_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     reason =
       option_of_yojson (value_for_key validation_exception_reason_of_yojson "Reason") _list path;
     request_id = option_of_yojson (value_for_key request_id_of_yojson "RequestId") _list path;
     message = option_of_yojson (value_for_key exception_message_of_yojson "Message") _list path;
   }
    : validation_exception)

let identity_store_id_of_yojson = string_of_yojson
let resource_id_of_yojson = string_of_yojson
let user_name_of_yojson = string_of_yojson
let external_id_issuer_of_yojson = string_of_yojson
let external_id_identifier_of_yojson = string_of_yojson

let external_id_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     id = value_for_key_or ~default:"" external_id_identifier_of_yojson "Id" _list path;
     issuer = value_for_key_or ~default:"" external_id_issuer_of_yojson "Issuer" _list path;
   }
    : external_id)

let external_ids_of_yojson tree path = list_of_yojson external_id_of_yojson tree path
let sensitive_string_type_of_yojson = string_of_yojson

let name_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     honorific_suffix =
       option_of_yojson (value_for_key sensitive_string_type_of_yojson "HonorificSuffix") _list path;
     honorific_prefix =
       option_of_yojson (value_for_key sensitive_string_type_of_yojson "HonorificPrefix") _list path;
     middle_name =
       option_of_yojson (value_for_key sensitive_string_type_of_yojson "MiddleName") _list path;
     given_name =
       option_of_yojson (value_for_key sensitive_string_type_of_yojson "GivenName") _list path;
     family_name =
       option_of_yojson (value_for_key sensitive_string_type_of_yojson "FamilyName") _list path;
     formatted =
       option_of_yojson (value_for_key sensitive_string_type_of_yojson "Formatted") _list path;
   }
    : name)

let boolean_type_of_yojson = bool_of_yojson

let email_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     primary = Some (value_for_key_or ~default:false boolean_type_of_yojson "Primary" _list path);
     type_ = option_of_yojson (value_for_key sensitive_string_type_of_yojson "Type") _list path;
     value = option_of_yojson (value_for_key sensitive_string_type_of_yojson "Value") _list path;
   }
    : email)

let emails_of_yojson tree path = list_of_yojson email_of_yojson tree path

let address_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     primary = Some (value_for_key_or ~default:false boolean_type_of_yojson "Primary" _list path);
     type_ = option_of_yojson (value_for_key sensitive_string_type_of_yojson "Type") _list path;
     formatted =
       option_of_yojson (value_for_key sensitive_string_type_of_yojson "Formatted") _list path;
     country = option_of_yojson (value_for_key sensitive_string_type_of_yojson "Country") _list path;
     postal_code =
       option_of_yojson (value_for_key sensitive_string_type_of_yojson "PostalCode") _list path;
     region = option_of_yojson (value_for_key sensitive_string_type_of_yojson "Region") _list path;
     locality =
       option_of_yojson (value_for_key sensitive_string_type_of_yojson "Locality") _list path;
     street_address =
       option_of_yojson (value_for_key sensitive_string_type_of_yojson "StreetAddress") _list path;
   }
    : address)

let addresses_of_yojson tree path = list_of_yojson address_of_yojson tree path

let phone_number_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     primary = Some (value_for_key_or ~default:false boolean_type_of_yojson "Primary" _list path);
     type_ = option_of_yojson (value_for_key sensitive_string_type_of_yojson "Type") _list path;
     value = option_of_yojson (value_for_key sensitive_string_type_of_yojson "Value") _list path;
   }
    : phone_number)

let phone_numbers_of_yojson tree path = list_of_yojson phone_number_of_yojson tree path

let user_status_of_yojson (tree : t) path =
  ((match tree with
    | `String "DISABLED" -> DISABLED
    | `String "ENABLED" -> ENABLED
    | `String value -> raise (deserialize_unknown_enum_value_error path "UserStatus" value)
    | _ -> raise (deserialize_wrong_type_error path "UserStatus")
     : user_status)
    : user_status)

let photo_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     primary = Some (value_for_key_or ~default:false boolean_type_of_yojson "Primary" _list path);
     display = option_of_yojson (value_for_key sensitive_string_type_of_yojson "Display") _list path;
     type_ = option_of_yojson (value_for_key sensitive_string_type_of_yojson "Type") _list path;
     value = value_for_key_or ~default:"" sensitive_string_type_of_yojson "Value" _list path;
   }
    : photo)

let photos_of_yojson tree path = list_of_yojson photo_of_yojson tree path

let role_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     primary = Some (value_for_key_or ~default:false boolean_type_of_yojson "Primary" _list path);
     type_ = option_of_yojson (value_for_key sensitive_string_type_of_yojson "Type") _list path;
     value = option_of_yojson (value_for_key sensitive_string_type_of_yojson "Value") _list path;
   }
    : role)

let roles_of_yojson tree path = list_of_yojson role_of_yojson tree path
let date_type_of_yojson = timestamp_epoch_seconds_of_yojson
let string_type_of_yojson = string_of_yojson
let attribute_value_of_yojson = json_of_yojson
let extension_name_of_yojson = string_of_yojson

let extensions_of_yojson tree path =
  map_of_yojson extension_name_of_yojson attribute_value_of_yojson tree path

let user_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     extensions = option_of_yojson (value_for_key extensions_of_yojson "Extensions") _list path;
     updated_by = option_of_yojson (value_for_key string_type_of_yojson "UpdatedBy") _list path;
     updated_at = option_of_yojson (value_for_key date_type_of_yojson "UpdatedAt") _list path;
     created_by = option_of_yojson (value_for_key string_type_of_yojson "CreatedBy") _list path;
     created_at = option_of_yojson (value_for_key date_type_of_yojson "CreatedAt") _list path;
     roles = option_of_yojson (value_for_key roles_of_yojson "Roles") _list path;
     birthdate =
       option_of_yojson (value_for_key sensitive_string_type_of_yojson "Birthdate") _list path;
     website = option_of_yojson (value_for_key sensitive_string_type_of_yojson "Website") _list path;
     photos = option_of_yojson (value_for_key photos_of_yojson "Photos") _list path;
     user_status = option_of_yojson (value_for_key user_status_of_yojson "UserStatus") _list path;
     timezone =
       option_of_yojson (value_for_key sensitive_string_type_of_yojson "Timezone") _list path;
     locale = option_of_yojson (value_for_key sensitive_string_type_of_yojson "Locale") _list path;
     preferred_language =
       option_of_yojson
         (value_for_key sensitive_string_type_of_yojson "PreferredLanguage")
         _list path;
     title = option_of_yojson (value_for_key sensitive_string_type_of_yojson "Title") _list path;
     user_type =
       option_of_yojson (value_for_key sensitive_string_type_of_yojson "UserType") _list path;
     phone_numbers =
       option_of_yojson (value_for_key phone_numbers_of_yojson "PhoneNumbers") _list path;
     addresses = option_of_yojson (value_for_key addresses_of_yojson "Addresses") _list path;
     emails = option_of_yojson (value_for_key emails_of_yojson "Emails") _list path;
     profile_url =
       option_of_yojson (value_for_key sensitive_string_type_of_yojson "ProfileUrl") _list path;
     nick_name =
       option_of_yojson (value_for_key sensitive_string_type_of_yojson "NickName") _list path;
     display_name =
       option_of_yojson (value_for_key sensitive_string_type_of_yojson "DisplayName") _list path;
     name = option_of_yojson (value_for_key name_of_yojson "Name") _list path;
     external_ids = option_of_yojson (value_for_key external_ids_of_yojson "ExternalIds") _list path;
     user_name = option_of_yojson (value_for_key user_name_of_yojson "UserName") _list path;
     user_id = value_for_key_or ~default:"" resource_id_of_yojson "UserId" _list path;
     identity_store_id =
       value_for_key_or ~default:"" identity_store_id_of_yojson "IdentityStoreId" _list path;
   }
    : user)

let users_of_yojson tree path = list_of_yojson user_of_yojson tree path

let update_user_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let attribute_path_of_yojson = string_of_yojson

let attribute_operation_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     attribute_value =
       option_of_yojson (value_for_key attribute_value_of_yojson "AttributeValue") _list path;
     attribute_path =
       value_for_key_or ~default:"" attribute_path_of_yojson "AttributePath" _list path;
   }
    : attribute_operation)

let attribute_operations_of_yojson tree path =
  list_of_yojson attribute_operation_of_yojson tree path

let update_user_request_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     operations =
       value_for_key_or ~default:[] attribute_operations_of_yojson "Operations" _list path;
     user_id = value_for_key_or ~default:"" resource_id_of_yojson "UserId" _list path;
     identity_store_id =
       value_for_key_or ~default:"" identity_store_id_of_yojson "IdentityStoreId" _list path;
   }
    : update_user_request)

let service_quota_exceeded_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     request_id = option_of_yojson (value_for_key request_id_of_yojson "RequestId") _list path;
     message = option_of_yojson (value_for_key exception_message_of_yojson "Message") _list path;
   }
    : service_quota_exceeded_exception)

let resource_type_of_yojson (tree : t) path =
  ((match tree with
    | `String "RESOURCE_POLICY" -> RESOURCE_POLICY
    | `String "GROUP_MEMBERSHIP" -> GROUP_MEMBERSHIP
    | `String "IDENTITY_STORE" -> IDENTITY_STORE
    | `String "USER" -> USER
    | `String "GROUP" -> GROUP
    | `String value -> raise (deserialize_unknown_enum_value_error path "ResourceType" value)
    | _ -> raise (deserialize_wrong_type_error path "ResourceType")
     : resource_type)
    : resource_type)

let resource_not_found_exception_reason_of_yojson (tree : t) path =
  ((match tree with
    | `String "KMS_KEY_NOT_FOUND" -> KMS_KEY_NOT_FOUND
    | `String value ->
        raise (deserialize_unknown_enum_value_error path "ResourceNotFoundExceptionReason" value)
    | _ -> raise (deserialize_wrong_type_error path "ResourceNotFoundExceptionReason")
     : resource_not_found_exception_reason)
    : resource_not_found_exception_reason)

let resource_not_found_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     request_id = option_of_yojson (value_for_key request_id_of_yojson "RequestId") _list path;
     message = option_of_yojson (value_for_key exception_message_of_yojson "Message") _list path;
     reason =
       option_of_yojson
         (value_for_key resource_not_found_exception_reason_of_yojson "Reason")
         _list path;
     resource_id = option_of_yojson (value_for_key resource_id_of_yojson "ResourceId") _list path;
     resource_type =
       option_of_yojson (value_for_key resource_type_of_yojson "ResourceType") _list path;
   }
    : resource_not_found_exception)

let conflict_exception_reason_of_yojson (tree : t) path =
  ((match tree with
    | `String "CONCURRENT_MODIFICATION" -> CONCURRENT_MODIFICATION
    | `String "UNIQUENESS_CONSTRAINT_VIOLATION" -> UNIQUENESS_CONSTRAINT_VIOLATION
    | `String value ->
        raise (deserialize_unknown_enum_value_error path "ConflictExceptionReason" value)
    | _ -> raise (deserialize_wrong_type_error path "ConflictExceptionReason")
     : conflict_exception_reason)
    : conflict_exception_reason)

let conflict_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     reason =
       option_of_yojson (value_for_key conflict_exception_reason_of_yojson "Reason") _list path;
     request_id = option_of_yojson (value_for_key request_id_of_yojson "RequestId") _list path;
     message = option_of_yojson (value_for_key exception_message_of_yojson "Message") _list path;
   }
    : conflict_exception)

let update_group_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let update_group_request_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     operations =
       value_for_key_or ~default:[] attribute_operations_of_yojson "Operations" _list path;
     group_id = value_for_key_or ~default:"" resource_id_of_yojson "GroupId" _list path;
     identity_store_id =
       value_for_key_or ~default:"" identity_store_id_of_yojson "IdentityStoreId" _list path;
   }
    : update_group_request)

let unique_attribute_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     attribute_value =
       value_for_key_or ~default:`Null attribute_value_of_yojson "AttributeValue" _list path;
     attribute_path =
       value_for_key_or ~default:"" attribute_path_of_yojson "AttributePath" _list path;
   }
    : unique_attribute)

let throttling_exception_reason_of_yojson (tree : t) path =
  ((match tree with
    | `String "KMS_THROTTLING" -> KMS_THROTTLING
    | `String value ->
        raise (deserialize_unknown_enum_value_error path "ThrottlingExceptionReason" value)
    | _ -> raise (deserialize_wrong_type_error path "ThrottlingExceptionReason")
     : throttling_exception_reason)
    : throttling_exception_reason)

let retry_after_seconds_of_yojson = int_of_yojson

let throttling_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     reason =
       option_of_yojson (value_for_key throttling_exception_reason_of_yojson "Reason") _list path;
     retry_after_seconds =
       Some
         (value_for_key_or ~default:0 retry_after_seconds_of_yojson "RetryAfterSeconds" _list path);
     request_id = option_of_yojson (value_for_key request_id_of_yojson "RequestId") _list path;
     message = option_of_yojson (value_for_key exception_message_of_yojson "Message") _list path;
   }
    : throttling_exception)

let next_token_of_yojson = string_of_yojson

let member_id_of_yojson (tree : t) path =
  let key, value_ = union_member_of_yojson tree path in
  (match key with
   | "UserId" -> UserId (resource_id_of_yojson value_ path)
   | _ as unknown -> raise (deserialize_unknown_enum_value_error path "MemberId" unknown)
    : member_id)

let max_results_of_yojson = int_of_yojson

let list_users_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_token = option_of_yojson (value_for_key next_token_of_yojson "NextToken") _list path;
     users = value_for_key_or ~default:[] users_of_yojson "Users" _list path;
   }
    : list_users_response)

let extension_names_of_yojson tree path = list_of_yojson extension_name_of_yojson tree path

let filter_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     attribute_value =
       value_for_key_or ~default:"" sensitive_string_type_of_yojson "AttributeValue" _list path;
     attribute_path =
       value_for_key_or ~default:"" attribute_path_of_yojson "AttributePath" _list path;
   }
    : filter)

let filters_of_yojson tree path = list_of_yojson filter_of_yojson tree path

let list_users_request_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     filters = option_of_yojson (value_for_key filters_of_yojson "Filters") _list path;
     next_token = option_of_yojson (value_for_key next_token_of_yojson "NextToken") _list path;
     max_results = option_of_yojson (value_for_key max_results_of_yojson "MaxResults") _list path;
     extensions = option_of_yojson (value_for_key extension_names_of_yojson "Extensions") _list path;
     identity_store_id =
       value_for_key_or ~default:"" identity_store_id_of_yojson "IdentityStoreId" _list path;
   }
    : list_users_request)

let group_display_name_of_yojson = string_of_yojson

let group_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     identity_store_id =
       value_for_key_or ~default:"" identity_store_id_of_yojson "IdentityStoreId" _list path;
     updated_by = option_of_yojson (value_for_key string_type_of_yojson "UpdatedBy") _list path;
     created_by = option_of_yojson (value_for_key string_type_of_yojson "CreatedBy") _list path;
     updated_at = option_of_yojson (value_for_key date_type_of_yojson "UpdatedAt") _list path;
     created_at = option_of_yojson (value_for_key date_type_of_yojson "CreatedAt") _list path;
     description =
       option_of_yojson (value_for_key sensitive_string_type_of_yojson "Description") _list path;
     external_ids = option_of_yojson (value_for_key external_ids_of_yojson "ExternalIds") _list path;
     display_name =
       option_of_yojson (value_for_key group_display_name_of_yojson "DisplayName") _list path;
     group_id = value_for_key_or ~default:"" resource_id_of_yojson "GroupId" _list path;
   }
    : group)

let groups_of_yojson tree path = list_of_yojson group_of_yojson tree path

let list_groups_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_token = option_of_yojson (value_for_key next_token_of_yojson "NextToken") _list path;
     groups = value_for_key_or ~default:[] groups_of_yojson "Groups" _list path;
   }
    : list_groups_response)

let list_groups_request_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     filters = option_of_yojson (value_for_key filters_of_yojson "Filters") _list path;
     next_token = option_of_yojson (value_for_key next_token_of_yojson "NextToken") _list path;
     max_results = option_of_yojson (value_for_key max_results_of_yojson "MaxResults") _list path;
     identity_store_id =
       value_for_key_or ~default:"" identity_store_id_of_yojson "IdentityStoreId" _list path;
   }
    : list_groups_request)

let group_membership_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     updated_by = option_of_yojson (value_for_key string_type_of_yojson "UpdatedBy") _list path;
     created_by = option_of_yojson (value_for_key string_type_of_yojson "CreatedBy") _list path;
     updated_at = option_of_yojson (value_for_key date_type_of_yojson "UpdatedAt") _list path;
     created_at = option_of_yojson (value_for_key date_type_of_yojson "CreatedAt") _list path;
     member_id = option_of_yojson (value_for_key member_id_of_yojson "MemberId") _list path;
     group_id = option_of_yojson (value_for_key resource_id_of_yojson "GroupId") _list path;
     membership_id =
       option_of_yojson (value_for_key resource_id_of_yojson "MembershipId") _list path;
     identity_store_id =
       value_for_key_or ~default:"" identity_store_id_of_yojson "IdentityStoreId" _list path;
   }
    : group_membership)

let group_memberships_of_yojson tree path = list_of_yojson group_membership_of_yojson tree path

let list_group_memberships_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_token = option_of_yojson (value_for_key next_token_of_yojson "NextToken") _list path;
     group_memberships =
       value_for_key_or ~default:[] group_memberships_of_yojson "GroupMemberships" _list path;
   }
    : list_group_memberships_response)

let list_group_memberships_request_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_token = option_of_yojson (value_for_key next_token_of_yojson "NextToken") _list path;
     max_results = option_of_yojson (value_for_key max_results_of_yojson "MaxResults") _list path;
     group_id = value_for_key_or ~default:"" resource_id_of_yojson "GroupId" _list path;
     identity_store_id =
       value_for_key_or ~default:"" identity_store_id_of_yojson "IdentityStoreId" _list path;
   }
    : list_group_memberships_request)

let list_group_memberships_for_member_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_token = option_of_yojson (value_for_key next_token_of_yojson "NextToken") _list path;
     group_memberships =
       value_for_key_or ~default:[] group_memberships_of_yojson "GroupMemberships" _list path;
   }
    : list_group_memberships_for_member_response)

let list_group_memberships_for_member_request_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_token = option_of_yojson (value_for_key next_token_of_yojson "NextToken") _list path;
     max_results = option_of_yojson (value_for_key max_results_of_yojson "MaxResults") _list path;
     member_id = value_for_key member_id_of_yojson "MemberId" _list path;
     identity_store_id =
       value_for_key_or ~default:"" identity_store_id_of_yojson "IdentityStoreId" _list path;
   }
    : list_group_memberships_for_member_request)

let group_membership_existence_result_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     membership_exists =
       Some (value_for_key_or ~default:false boolean_type_of_yojson "MembershipExists" _list path);
     member_id = option_of_yojson (value_for_key member_id_of_yojson "MemberId") _list path;
     group_id = option_of_yojson (value_for_key resource_id_of_yojson "GroupId") _list path;
   }
    : group_membership_existence_result)

let group_membership_existence_results_of_yojson tree path =
  list_of_yojson group_membership_existence_result_of_yojson tree path

let is_member_in_groups_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     results =
       value_for_key_or ~default:[] group_membership_existence_results_of_yojson "Results" _list
         path;
   }
    : is_member_in_groups_response)

let group_ids_of_yojson tree path = list_of_yojson resource_id_of_yojson tree path

let is_member_in_groups_request_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     group_ids = value_for_key_or ~default:[] group_ids_of_yojson "GroupIds" _list path;
     member_id = value_for_key member_id_of_yojson "MemberId" _list path;
     identity_store_id =
       value_for_key_or ~default:"" identity_store_id_of_yojson "IdentityStoreId" _list path;
   }
    : is_member_in_groups_request)

let internal_server_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     retry_after_seconds =
       Some
         (value_for_key_or ~default:0 retry_after_seconds_of_yojson "RetryAfterSeconds" _list path);
     request_id = option_of_yojson (value_for_key request_id_of_yojson "RequestId") _list path;
     message = option_of_yojson (value_for_key exception_message_of_yojson "Message") _list path;
   }
    : internal_server_exception)

let get_user_id_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     user_id = value_for_key_or ~default:"" resource_id_of_yojson "UserId" _list path;
     identity_store_id =
       value_for_key_or ~default:"" identity_store_id_of_yojson "IdentityStoreId" _list path;
   }
    : get_user_id_response)

let alternate_identifier_of_yojson (tree : t) path =
  let key, value_ = union_member_of_yojson tree path in
  (match key with
   | "UniqueAttribute" -> UniqueAttribute (unique_attribute_of_yojson value_ path)
   | "ExternalId" -> ExternalId (external_id_of_yojson value_ path)
   | _ as unknown -> raise (deserialize_unknown_enum_value_error path "AlternateIdentifier" unknown)
    : alternate_identifier)

let get_user_id_request_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     alternate_identifier =
       value_for_key alternate_identifier_of_yojson "AlternateIdentifier" _list path;
     identity_store_id =
       value_for_key_or ~default:"" identity_store_id_of_yojson "IdentityStoreId" _list path;
   }
    : get_user_id_request)

let get_group_membership_id_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     identity_store_id =
       value_for_key_or ~default:"" identity_store_id_of_yojson "IdentityStoreId" _list path;
     membership_id = value_for_key_or ~default:"" resource_id_of_yojson "MembershipId" _list path;
   }
    : get_group_membership_id_response)

let get_group_membership_id_request_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     member_id = value_for_key member_id_of_yojson "MemberId" _list path;
     group_id = value_for_key_or ~default:"" resource_id_of_yojson "GroupId" _list path;
     identity_store_id =
       value_for_key_or ~default:"" identity_store_id_of_yojson "IdentityStoreId" _list path;
   }
    : get_group_membership_id_request)

let get_group_id_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     identity_store_id =
       value_for_key_or ~default:"" identity_store_id_of_yojson "IdentityStoreId" _list path;
     group_id = value_for_key_or ~default:"" resource_id_of_yojson "GroupId" _list path;
   }
    : get_group_id_response)

let get_group_id_request_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     alternate_identifier =
       value_for_key alternate_identifier_of_yojson "AlternateIdentifier" _list path;
     identity_store_id =
       value_for_key_or ~default:"" identity_store_id_of_yojson "IdentityStoreId" _list path;
   }
    : get_group_id_request)

let describe_user_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     extensions = option_of_yojson (value_for_key extensions_of_yojson "Extensions") _list path;
     updated_by = option_of_yojson (value_for_key string_type_of_yojson "UpdatedBy") _list path;
     updated_at = option_of_yojson (value_for_key date_type_of_yojson "UpdatedAt") _list path;
     created_by = option_of_yojson (value_for_key string_type_of_yojson "CreatedBy") _list path;
     created_at = option_of_yojson (value_for_key date_type_of_yojson "CreatedAt") _list path;
     roles = option_of_yojson (value_for_key roles_of_yojson "Roles") _list path;
     birthdate =
       option_of_yojson (value_for_key sensitive_string_type_of_yojson "Birthdate") _list path;
     website = option_of_yojson (value_for_key sensitive_string_type_of_yojson "Website") _list path;
     photos = option_of_yojson (value_for_key photos_of_yojson "Photos") _list path;
     user_status = option_of_yojson (value_for_key user_status_of_yojson "UserStatus") _list path;
     timezone =
       option_of_yojson (value_for_key sensitive_string_type_of_yojson "Timezone") _list path;
     locale = option_of_yojson (value_for_key sensitive_string_type_of_yojson "Locale") _list path;
     preferred_language =
       option_of_yojson
         (value_for_key sensitive_string_type_of_yojson "PreferredLanguage")
         _list path;
     title = option_of_yojson (value_for_key sensitive_string_type_of_yojson "Title") _list path;
     user_type =
       option_of_yojson (value_for_key sensitive_string_type_of_yojson "UserType") _list path;
     phone_numbers =
       option_of_yojson (value_for_key phone_numbers_of_yojson "PhoneNumbers") _list path;
     addresses = option_of_yojson (value_for_key addresses_of_yojson "Addresses") _list path;
     emails = option_of_yojson (value_for_key emails_of_yojson "Emails") _list path;
     profile_url =
       option_of_yojson (value_for_key sensitive_string_type_of_yojson "ProfileUrl") _list path;
     nick_name =
       option_of_yojson (value_for_key sensitive_string_type_of_yojson "NickName") _list path;
     display_name =
       option_of_yojson (value_for_key sensitive_string_type_of_yojson "DisplayName") _list path;
     name = option_of_yojson (value_for_key name_of_yojson "Name") _list path;
     external_ids = option_of_yojson (value_for_key external_ids_of_yojson "ExternalIds") _list path;
     user_name = option_of_yojson (value_for_key user_name_of_yojson "UserName") _list path;
     user_id = value_for_key_or ~default:"" resource_id_of_yojson "UserId" _list path;
     identity_store_id =
       value_for_key_or ~default:"" identity_store_id_of_yojson "IdentityStoreId" _list path;
   }
    : describe_user_response)

let describe_user_request_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     extensions = option_of_yojson (value_for_key extension_names_of_yojson "Extensions") _list path;
     user_id = value_for_key_or ~default:"" resource_id_of_yojson "UserId" _list path;
     identity_store_id =
       value_for_key_or ~default:"" identity_store_id_of_yojson "IdentityStoreId" _list path;
   }
    : describe_user_request)

let describe_group_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     identity_store_id =
       value_for_key_or ~default:"" identity_store_id_of_yojson "IdentityStoreId" _list path;
     updated_by = option_of_yojson (value_for_key string_type_of_yojson "UpdatedBy") _list path;
     created_by = option_of_yojson (value_for_key string_type_of_yojson "CreatedBy") _list path;
     updated_at = option_of_yojson (value_for_key date_type_of_yojson "UpdatedAt") _list path;
     created_at = option_of_yojson (value_for_key date_type_of_yojson "CreatedAt") _list path;
     description =
       option_of_yojson (value_for_key sensitive_string_type_of_yojson "Description") _list path;
     external_ids = option_of_yojson (value_for_key external_ids_of_yojson "ExternalIds") _list path;
     display_name =
       option_of_yojson (value_for_key group_display_name_of_yojson "DisplayName") _list path;
     group_id = value_for_key_or ~default:"" resource_id_of_yojson "GroupId" _list path;
   }
    : describe_group_response)

let describe_group_request_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     group_id = value_for_key_or ~default:"" resource_id_of_yojson "GroupId" _list path;
     identity_store_id =
       value_for_key_or ~default:"" identity_store_id_of_yojson "IdentityStoreId" _list path;
   }
    : describe_group_request)

let describe_group_membership_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     updated_by = option_of_yojson (value_for_key string_type_of_yojson "UpdatedBy") _list path;
     created_by = option_of_yojson (value_for_key string_type_of_yojson "CreatedBy") _list path;
     updated_at = option_of_yojson (value_for_key date_type_of_yojson "UpdatedAt") _list path;
     created_at = option_of_yojson (value_for_key date_type_of_yojson "CreatedAt") _list path;
     member_id = value_for_key member_id_of_yojson "MemberId" _list path;
     group_id = value_for_key_or ~default:"" resource_id_of_yojson "GroupId" _list path;
     membership_id = value_for_key_or ~default:"" resource_id_of_yojson "MembershipId" _list path;
     identity_store_id =
       value_for_key_or ~default:"" identity_store_id_of_yojson "IdentityStoreId" _list path;
   }
    : describe_group_membership_response)

let describe_group_membership_request_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     membership_id = value_for_key_or ~default:"" resource_id_of_yojson "MembershipId" _list path;
     identity_store_id =
       value_for_key_or ~default:"" identity_store_id_of_yojson "IdentityStoreId" _list path;
   }
    : describe_group_membership_request)

let delete_user_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let delete_user_request_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     user_id = value_for_key_or ~default:"" resource_id_of_yojson "UserId" _list path;
     identity_store_id =
       value_for_key_or ~default:"" identity_store_id_of_yojson "IdentityStoreId" _list path;
   }
    : delete_user_request)

let delete_group_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let delete_group_request_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     group_id = value_for_key_or ~default:"" resource_id_of_yojson "GroupId" _list path;
     identity_store_id =
       value_for_key_or ~default:"" identity_store_id_of_yojson "IdentityStoreId" _list path;
   }
    : delete_group_request)

let delete_group_membership_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let delete_group_membership_request_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     membership_id = value_for_key_or ~default:"" resource_id_of_yojson "MembershipId" _list path;
     identity_store_id =
       value_for_key_or ~default:"" identity_store_id_of_yojson "IdentityStoreId" _list path;
   }
    : delete_group_membership_request)

let create_user_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     user_id = value_for_key_or ~default:"" resource_id_of_yojson "UserId" _list path;
     identity_store_id =
       value_for_key_or ~default:"" identity_store_id_of_yojson "IdentityStoreId" _list path;
   }
    : create_user_response)

let create_user_request_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     extensions = option_of_yojson (value_for_key extensions_of_yojson "Extensions") _list path;
     roles = option_of_yojson (value_for_key roles_of_yojson "Roles") _list path;
     birthdate =
       option_of_yojson (value_for_key sensitive_string_type_of_yojson "Birthdate") _list path;
     website = option_of_yojson (value_for_key sensitive_string_type_of_yojson "Website") _list path;
     photos = option_of_yojson (value_for_key photos_of_yojson "Photos") _list path;
     timezone =
       option_of_yojson (value_for_key sensitive_string_type_of_yojson "Timezone") _list path;
     locale = option_of_yojson (value_for_key sensitive_string_type_of_yojson "Locale") _list path;
     preferred_language =
       option_of_yojson
         (value_for_key sensitive_string_type_of_yojson "PreferredLanguage")
         _list path;
     title = option_of_yojson (value_for_key sensitive_string_type_of_yojson "Title") _list path;
     user_type =
       option_of_yojson (value_for_key sensitive_string_type_of_yojson "UserType") _list path;
     phone_numbers =
       option_of_yojson (value_for_key phone_numbers_of_yojson "PhoneNumbers") _list path;
     addresses = option_of_yojson (value_for_key addresses_of_yojson "Addresses") _list path;
     emails = option_of_yojson (value_for_key emails_of_yojson "Emails") _list path;
     profile_url =
       option_of_yojson (value_for_key sensitive_string_type_of_yojson "ProfileUrl") _list path;
     nick_name =
       option_of_yojson (value_for_key sensitive_string_type_of_yojson "NickName") _list path;
     display_name =
       option_of_yojson (value_for_key sensitive_string_type_of_yojson "DisplayName") _list path;
     name = option_of_yojson (value_for_key name_of_yojson "Name") _list path;
     user_name = option_of_yojson (value_for_key user_name_of_yojson "UserName") _list path;
     identity_store_id =
       value_for_key_or ~default:"" identity_store_id_of_yojson "IdentityStoreId" _list path;
   }
    : create_user_request)

let create_group_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     identity_store_id =
       value_for_key_or ~default:"" identity_store_id_of_yojson "IdentityStoreId" _list path;
     group_id = value_for_key_or ~default:"" resource_id_of_yojson "GroupId" _list path;
   }
    : create_group_response)

let create_group_request_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     description =
       option_of_yojson (value_for_key sensitive_string_type_of_yojson "Description") _list path;
     display_name =
       option_of_yojson (value_for_key group_display_name_of_yojson "DisplayName") _list path;
     identity_store_id =
       value_for_key_or ~default:"" identity_store_id_of_yojson "IdentityStoreId" _list path;
   }
    : create_group_request)

let create_group_membership_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     identity_store_id =
       value_for_key_or ~default:"" identity_store_id_of_yojson "IdentityStoreId" _list path;
     membership_id = value_for_key_or ~default:"" resource_id_of_yojson "MembershipId" _list path;
   }
    : create_group_membership_response)

let create_group_membership_request_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     member_id = value_for_key member_id_of_yojson "MemberId" _list path;
     group_id = value_for_key_or ~default:"" resource_id_of_yojson "GroupId" _list path;
     identity_store_id =
       value_for_key_or ~default:"" identity_store_id_of_yojson "IdentityStoreId" _list path;
   }
    : create_group_membership_request)

let access_denied_exception_reason_of_yojson (tree : t) path =
  ((match tree with
    | `String "KMS_ACCESS_DENIED" -> KMS_ACCESS_DENIED
    | `String value ->
        raise (deserialize_unknown_enum_value_error path "AccessDeniedExceptionReason" value)
    | _ -> raise (deserialize_wrong_type_error path "AccessDeniedExceptionReason")
     : access_denied_exception_reason)
    : access_denied_exception_reason)

let access_denied_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     reason =
       option_of_yojson (value_for_key access_denied_exception_reason_of_yojson "Reason") _list path;
     request_id = option_of_yojson (value_for_key request_id_of_yojson "RequestId") _list path;
     message = option_of_yojson (value_for_key exception_message_of_yojson "Message") _list path;
   }
    : access_denied_exception)
