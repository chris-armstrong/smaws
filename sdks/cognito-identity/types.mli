type nonrec use_defaults = bool [@@ocaml.doc ""]

type nonrec string_ = string [@@ocaml.doc ""]

type nonrec too_many_requests_exception = {
  message : string_ option; [@ocaml.doc "Message returned by a TooManyRequestsException"]
}
[@@ocaml.doc "Thrown when a request is throttled."]

type nonrec resource_not_found_exception = {
  message : string_ option; [@ocaml.doc "The message returned by a ResourceNotFoundException."]
}
[@@ocaml.doc
  "Thrown when the requested resource (for example, a dataset or record) does not exist."]

type nonrec resource_conflict_exception = {
  message : string_ option; [@ocaml.doc "The message returned by a ResourceConflictException."]
}
[@@ocaml.doc "Thrown when a user tries to use a login which is already linked to another account."]

type nonrec not_authorized_exception = {
  message : string_ option; [@ocaml.doc "The message returned by a NotAuthorizedException"]
}
[@@ocaml.doc "Thrown when a user is not authorized to access the requested resource."]

type nonrec limit_exceeded_exception = {
  message : string_ option; [@ocaml.doc "The message returned by a LimitExceededException."]
}
[@@ocaml.doc "Thrown when the total number of user pools has exceeded a preset limit."]

type nonrec invalid_parameter_exception = {
  message : string_ option; [@ocaml.doc "The message returned by an InvalidParameterException."]
}
[@@ocaml.doc "Thrown for missing or bad input parameter(s)."]

type nonrec internal_error_exception = {
  message : string_ option; [@ocaml.doc "The message returned by an InternalErrorException."]
}
[@@ocaml.doc "Thrown when the service encounters an error during processing the request."]

type nonrec concurrent_modification_exception = {
  message : string_ option; [@ocaml.doc "The message returned by a ConcurrentModificationException."]
}
[@@ocaml.doc "Thrown if there are parallel requests to modify a resource."]

type nonrec identity_pool_id = string [@@ocaml.doc ""]

type nonrec identity_pool_name = string [@@ocaml.doc ""]

type nonrec identity_pool_unauthenticated = bool [@@ocaml.doc ""]

type nonrec classic_flow = bool [@@ocaml.doc ""]

type nonrec identity_provider_id = string [@@ocaml.doc ""]

type nonrec identity_provider_name = string [@@ocaml.doc ""]

type nonrec identity_providers = (identity_provider_name * identity_provider_id) list
[@@ocaml.doc ""]

type nonrec developer_provider_name = string [@@ocaml.doc ""]

type nonrec arn_string = string [@@ocaml.doc ""]

type nonrec oidc_provider_list = arn_string list [@@ocaml.doc ""]

type nonrec cognito_identity_provider_name = string [@@ocaml.doc ""]

type nonrec cognito_identity_provider_client_id = string [@@ocaml.doc ""]

type nonrec cognito_identity_provider_token_check = bool [@@ocaml.doc ""]

type nonrec cognito_identity_provider = {
  server_side_token_check : cognito_identity_provider_token_check option;
      [@ocaml.doc
        "TRUE if server-side token validation is enabled for the identity provider\226\128\153s \
         token.\n\n\
        \ Once you set {!type-cognito_identity_provider.server_side_token_check} to TRUE for an \
         identity pool, that identity pool will check with the integrated user pools to make sure \
         that the user has not been globally signed out or deleted before the identity pool \
         provides an OIDC token or Amazon Web Services credentials for the user.\n\n\
        \ If the user is signed out or deleted, the identity pool will return a 400 Not Authorized \
         error."]
  client_id : cognito_identity_provider_client_id option;
      [@ocaml.doc "The client ID for the Amazon Cognito user pool."]
  provider_name : cognito_identity_provider_name option;
      [@ocaml.doc
        "The provider name for an Amazon Cognito user pool. For example, \
         [cognito-idp.us-east-1.amazonaws.com/us-east-1_123456789]."]
}
[@@ocaml.doc "A provider representing an Amazon Cognito user pool and its client ID."]

type nonrec cognito_identity_provider_list = cognito_identity_provider list [@@ocaml.doc ""]

type nonrec saml_provider_list = arn_string list [@@ocaml.doc ""]

type nonrec tag_value_type = string [@@ocaml.doc ""]

type nonrec tag_keys_type = string [@@ocaml.doc ""]

type nonrec identity_pool_tags_type = (tag_keys_type * tag_value_type) list [@@ocaml.doc ""]

type nonrec identity_pool = {
  identity_pool_tags : identity_pool_tags_type option;
      [@ocaml.doc
        "The tags that are assigned to the identity pool. A tag is a label that you can apply to \
         identity pools to categorize and manage them in different ways, such as by purpose, \
         owner, environment, or other criteria."]
  saml_provider_ar_ns : saml_provider_list option;
      [@ocaml.doc
        "An array of Amazon Resource Names (ARNs) of the SAML provider for your identity pool."]
  cognito_identity_providers : cognito_identity_provider_list option;
      [@ocaml.doc "A list representing an Amazon Cognito user pool and its client ID."]
  open_id_connect_provider_ar_ns : oidc_provider_list option;
      [@ocaml.doc "The ARNs of the OpenID Connect providers."]
  developer_provider_name : developer_provider_name option;
      [@ocaml.doc "The \"domain\" by which Cognito will refer to your users."]
  supported_login_providers : identity_providers option;
      [@ocaml.doc "Optional key:value pairs mapping provider names to provider app IDs."]
  allow_classic_flow : classic_flow option;
      [@ocaml.doc
        "Enables or disables the Basic (Classic) authentication flow. For more information, see \
         {{: https://docs.aws.amazon.com/cognito/latest/developerguide/authentication-flow.html \
         }Identity Pools (Federated Identities) Authentication Flow} in the {i Amazon Cognito \
         Developer Guide}."]
  allow_unauthenticated_identities : identity_pool_unauthenticated;
      [@ocaml.doc "TRUE if the identity pool supports unauthenticated logins."]
  identity_pool_name : identity_pool_name; [@ocaml.doc "A string that you provide."]
  identity_pool_id : identity_pool_id; [@ocaml.doc "An identity pool ID in the format REGION:GUID."]
}
[@@ocaml.doc "An object representing an Amazon Cognito identity pool."]

type nonrec untag_resource_response = unit [@@ocaml.doc ""]

type nonrec identity_pool_tags_list_type = tag_keys_type list [@@ocaml.doc ""]

type nonrec untag_resource_input = {
  tag_keys : identity_pool_tags_list_type;
      [@ocaml.doc "The keys of the tags to remove from the user pool."]
  resource_arn : arn_string; [@ocaml.doc "The Amazon Resource Name (ARN) of the identity pool."]
}
[@@ocaml.doc ""]

type nonrec identity_id = string [@@ocaml.doc ""]

type nonrec error_code = INTERNAL_SERVER_ERROR [@ocaml.doc ""] | ACCESS_DENIED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec unprocessed_identity_id = {
  error_code : error_code option;
      [@ocaml.doc "The error code indicating the type of error that occurred."]
  identity_id : identity_id option; [@ocaml.doc "A unique identifier in the format REGION:GUID."]
}
[@@ocaml.doc
  "An array of UnprocessedIdentityId objects, each of which contains an ErrorCode and IdentityId."]

type nonrec unprocessed_identity_id_list = unprocessed_identity_id list [@@ocaml.doc ""]

type nonrec identity_provider_token = string [@@ocaml.doc ""]

type nonrec logins_map = (identity_provider_name * identity_provider_token) list [@@ocaml.doc ""]

type nonrec logins_list = identity_provider_name list [@@ocaml.doc ""]

type nonrec unlink_identity_input = {
  logins_to_remove : logins_list; [@ocaml.doc "Provider names to unlink from this identity."]
  logins : logins_map;
      [@ocaml.doc "A set of optional name-value pairs that map provider names to provider tokens."]
  identity_id : identity_id; [@ocaml.doc "A unique identifier in the format REGION:GUID."]
}
[@@ocaml.doc "Input to the UnlinkIdentity action."]

type nonrec external_service_exception = {
  message : string_ option; [@ocaml.doc "The message returned by an ExternalServiceException"]
}
[@@ocaml.doc
  "An exception thrown when a dependent service such as Facebook or Twitter is not responding"]

type nonrec developer_user_identifier = string [@@ocaml.doc ""]

type nonrec unlink_developer_identity_input = {
  developer_user_identifier : developer_user_identifier;
      [@ocaml.doc "A unique ID used by your backend authentication process to identify a user."]
  developer_provider_name : developer_provider_name;
      [@ocaml.doc "The \"domain\" by which Cognito will refer to your users."]
  identity_pool_id : identity_pool_id; [@ocaml.doc "An identity pool ID in the format REGION:GUID."]
  identity_id : identity_id; [@ocaml.doc "A unique identifier in the format REGION:GUID."]
}
[@@ocaml.doc "Input to the [UnlinkDeveloperIdentity] action."]

type nonrec token_duration = Smaws_Lib.CoreTypes.Int64.t [@@ocaml.doc ""]

type nonrec tag_resource_response = unit [@@ocaml.doc ""]

type nonrec tag_resource_input = {
  tags : identity_pool_tags_type; [@ocaml.doc "The tags to assign to the identity pool."]
  resource_arn : arn_string; [@ocaml.doc "The Amazon Resource Name (ARN) of the identity pool."]
}
[@@ocaml.doc ""]

type nonrec principal_tag_value = string [@@ocaml.doc ""]

type nonrec principal_tag_i_d = string [@@ocaml.doc ""]

type nonrec principal_tags = (principal_tag_i_d * principal_tag_value) list [@@ocaml.doc ""]

type nonrec set_principal_tag_attribute_map_response = {
  principal_tags : principal_tags option;
      [@ocaml.doc
        "You can use this operation to add principal tags. The \
         {!type-set_principal_tag_attribute_map_response.principal_tags}operation enables you to \
         reference user attributes in your IAM permissions policy."]
  use_defaults : use_defaults option;
      [@ocaml.doc
        "You can use this operation to select default (username and clientID) attribute mappings."]
  identity_provider_name : identity_provider_name option;
      [@ocaml.doc "The provider name you want to use for attribute mappings."]
  identity_pool_id : identity_pool_id option;
      [@ocaml.doc "The ID of the Identity Pool you want to set attribute mappings for."]
}
[@@ocaml.doc ""]

type nonrec set_principal_tag_attribute_map_input = {
  principal_tags : principal_tags option;
      [@ocaml.doc "You can use this operation to add principal tags."]
  use_defaults : use_defaults option;
      [@ocaml.doc
        "You can use this operation to use default (username and clientID) attribute mappings."]
  identity_provider_name : identity_provider_name;
      [@ocaml.doc "The provider name you want to use for attribute mappings."]
  identity_pool_id : identity_pool_id;
      [@ocaml.doc "The ID of the Identity Pool you want to set attribute mappings for."]
}
[@@ocaml.doc ""]

type nonrec role_type = string [@@ocaml.doc ""]

type nonrec roles_map = (role_type * arn_string) list [@@ocaml.doc ""]

type nonrec role_mapping_type = RULES [@ocaml.doc ""] | TOKEN [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec ambiguous_role_resolution_type =
  | DENY [@ocaml.doc ""]
  | AUTHENTICATED_ROLE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec claim_name = string [@@ocaml.doc ""]

type nonrec mapping_rule_match_type =
  | NOT_EQUAL [@ocaml.doc ""]
  | STARTS_WITH [@ocaml.doc ""]
  | CONTAINS [@ocaml.doc ""]
  | EQUALS [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec claim_value = string [@@ocaml.doc ""]

type nonrec mapping_rule = {
  role_ar_n : arn_string; [@ocaml.doc "The role ARN."]
  value : claim_value;
      [@ocaml.doc "A brief string that the claim must match, for example, \"paid\" or \"yes\"."]
  match_type : mapping_rule_match_type;
      [@ocaml.doc
        "The match condition that specifies how closely the claim value in the IdP token must \
         match {!type-mapping_rule.value}."]
  claim : claim_name;
      [@ocaml.doc
        "The claim name that must be present in the token, for example, \"isAdmin\" or \"paid\"."]
}
[@@ocaml.doc "A rule that maps a claim name, a claim value, and a match type to a role ARN."]

type nonrec mapping_rules_list = mapping_rule list [@@ocaml.doc ""]

type nonrec rules_configuration_type = {
  rules : mapping_rules_list;
      [@ocaml.doc
        "An array of rules. You can specify up to 25 rules per identity provider.\n\n\
        \ Rules are evaluated in order. The first one to match specifies the role."]
}
[@@ocaml.doc "A container for rules."]

type nonrec role_mapping = {
  rules_configuration : rules_configuration_type option;
      [@ocaml.doc
        "The rules to be used for mapping users to roles.\n\n\
        \ If you specify Rules as the role mapping type, {!type-role_mapping.rules_configuration} \
         is required."]
  ambiguous_role_resolution : ambiguous_role_resolution_type option;
      [@ocaml.doc
        "If you specify Token or Rules as the {!type-role_mapping.type_}, \
         {!type-role_mapping.ambiguous_role_resolution} is required.\n\n\
        \ Specifies the action to be taken if either no rules match the claim value for the \
         [Rules] type, or there is no [cognito:preferred_role] claim and there are multiple \
         [cognito:roles] matches for the [Token] type."]
  type_ : role_mapping_type;
      [@ocaml.doc
        "The role mapping type. Token will use [cognito:roles] and [cognito:preferred_role] claims \
         from the Cognito identity provider token to map groups to roles. Rules will attempt to \
         match claims from the token to map to a role."]
}
[@@ocaml.doc "A role mapping."]

type nonrec role_mapping_map = (identity_provider_name * role_mapping) list [@@ocaml.doc ""]

type nonrec set_identity_pool_roles_input = {
  role_mappings : role_mapping_map option;
      [@ocaml.doc
        "How users for a specific identity provider are to mapped to roles. This is a string to \
         {!type-role_mapping} object map. The string identifies the identity provider, for \
         example, [graph.facebook.com] or \
         [cognito-idp.us-east-1.amazonaws.com/us-east-1_abcdefghi:app_client_id].\n\n\
        \ Up to 25 rules can be specified per identity provider."]
  roles : roles_map;
      [@ocaml.doc
        "The map of roles associated with this pool. For a given role, the key will be either \
         \"authenticated\" or \"unauthenticated\" and the value will be the Role ARN."]
  identity_pool_id : identity_pool_id; [@ocaml.doc "An identity pool ID in the format REGION:GUID."]
}
[@@ocaml.doc "Input to the [SetIdentityPoolRoles] action."]

type nonrec session_token_string = string [@@ocaml.doc ""]

type nonrec secret_key_string = string [@@ocaml.doc ""]

type nonrec query_limit = int [@@ocaml.doc ""]

type nonrec pagination_key = string [@@ocaml.doc ""]

type nonrec oidc_token = string [@@ocaml.doc ""]

type nonrec merge_developer_identities_response = {
  identity_id : identity_id option; [@ocaml.doc "A unique identifier in the format REGION:GUID."]
}
[@@ocaml.doc "Returned in response to a successful [MergeDeveloperIdentities] action."]

type nonrec merge_developer_identities_input = {
  identity_pool_id : identity_pool_id; [@ocaml.doc "An identity pool ID in the format REGION:GUID."]
  developer_provider_name : developer_provider_name;
      [@ocaml.doc
        "The \"domain\" by which Cognito will refer to your users. This is a (pseudo) domain name \
         that you provide while creating an identity pool. This name acts as a placeholder that \
         allows your backend and the Cognito service to communicate about the developer provider. \
         For the {!type-merge_developer_identities_input.developer_provider_name}, you can use \
         letters as well as period (.), underscore (_), and dash (-)."]
  destination_user_identifier : developer_user_identifier;
      [@ocaml.doc
        "User identifier for the destination user. The value should be a \
         {!type-developer_user_identifier}."]
  source_user_identifier : developer_user_identifier;
      [@ocaml.doc
        "User identifier for the source user. The value should be a \
         {!type-developer_user_identifier}."]
}
[@@ocaml.doc "Input to the [MergeDeveloperIdentities] action."]

type nonrec developer_user_identifier_list = developer_user_identifier list [@@ocaml.doc ""]

type nonrec lookup_developer_identity_response = {
  next_token : pagination_key option;
      [@ocaml.doc
        "A pagination token. The first call you make will have \
         {!type-lookup_developer_identity_response.next_token} set to null. After that the service \
         will return {!type-lookup_developer_identity_response.next_token} values as needed. For \
         example, let's say you make a request with [MaxResults] set to 10, and there are 20 \
         matches in the database. The service will return a pagination token as a part of the \
         response. This token can be used to call the API again and get results starting from the \
         11th match."]
  developer_user_identifier_list : developer_user_identifier_list option;
      [@ocaml.doc
        "This is the list of developer user identifiers associated with an identity ID. Cognito \
         supports the association of multiple developer user identifiers with an identity ID."]
  identity_id : identity_id option; [@ocaml.doc "A unique identifier in the format REGION:GUID."]
}
[@@ocaml.doc "Returned in response to a successful [LookupDeveloperIdentity] action."]

type nonrec lookup_developer_identity_input = {
  next_token : pagination_key option;
      [@ocaml.doc
        "A pagination token. The first call you make will have \
         {!type-lookup_developer_identity_input.next_token} set to null. After that the service \
         will return {!type-lookup_developer_identity_input.next_token} values as needed. For \
         example, let's say you make a request with \
         {!type-lookup_developer_identity_input.max_results} set to 10, and there are 20 matches \
         in the database. The service will return a pagination token as a part of the response. \
         This token can be used to call the API again and get results starting from the 11th \
         match."]
  max_results : query_limit option; [@ocaml.doc "The maximum number of identities to return."]
  developer_user_identifier : developer_user_identifier option;
      [@ocaml.doc
        "A unique ID used by your backend authentication process to identify a user. Typically, a \
         developer identity provider would issue many developer user identifiers, in keeping with \
         the number of users."]
  identity_id : identity_id option; [@ocaml.doc "A unique identifier in the format REGION:GUID."]
  identity_pool_id : identity_pool_id; [@ocaml.doc "An identity pool ID in the format REGION:GUID."]
}
[@@ocaml.doc "Input to the {!type-lookup_developer_identity_input} action."]

type nonrec list_tags_for_resource_response = {
  tags : identity_pool_tags_type option;
      [@ocaml.doc "The tags that are assigned to the identity pool."]
}
[@@ocaml.doc ""]

type nonrec list_tags_for_resource_input = {
  resource_arn : arn_string;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the identity pool that the tags are assigned to."]
}
[@@ocaml.doc ""]

type nonrec identity_pool_short_description = {
  identity_pool_name : identity_pool_name option; [@ocaml.doc "A string that you provide."]
  identity_pool_id : identity_pool_id option;
      [@ocaml.doc "An identity pool ID in the format REGION:GUID."]
}
[@@ocaml.doc "A description of the identity pool."]

type nonrec identity_pools_list = identity_pool_short_description list [@@ocaml.doc ""]

type nonrec list_identity_pools_response = {
  next_token : pagination_key option; [@ocaml.doc "A pagination token."]
  identity_pools : identity_pools_list option;
      [@ocaml.doc "The identity pools returned by the ListIdentityPools action."]
}
[@@ocaml.doc "The result of a successful ListIdentityPools action."]

type nonrec list_identity_pools_input = {
  next_token : pagination_key option; [@ocaml.doc "A pagination token."]
  max_results : query_limit; [@ocaml.doc "The maximum number of identities to return."]
}
[@@ocaml.doc "Input to the ListIdentityPools action."]

type nonrec date_type = Smaws_Lib.CoreTypes.Timestamp.t [@@ocaml.doc ""]

type nonrec identity_description = {
  last_modified_date : date_type option;
      [@ocaml.doc "Date on which the identity was last modified."]
  creation_date : date_type option; [@ocaml.doc "Date on which the identity was created."]
  logins : logins_list option; [@ocaml.doc "The provider names."]
  identity_id : identity_id option; [@ocaml.doc "A unique identifier in the format REGION:GUID."]
}
[@@ocaml.doc "A description of the identity."]

type nonrec identities_list = identity_description list [@@ocaml.doc ""]

type nonrec list_identities_response = {
  next_token : pagination_key option; [@ocaml.doc "A pagination token."]
  identities : identities_list option;
      [@ocaml.doc "An object containing a set of identities and associated mappings."]
  identity_pool_id : identity_pool_id option;
      [@ocaml.doc "An identity pool ID in the format REGION:GUID."]
}
[@@ocaml.doc "The response to a ListIdentities request."]

type nonrec hide_disabled = bool [@@ocaml.doc ""]

type nonrec list_identities_input = {
  hide_disabled : hide_disabled option;
      [@ocaml.doc
        "An optional boolean parameter that allows you to hide disabled identities. If omitted, \
         the ListIdentities API will include disabled identities in the response."]
  next_token : pagination_key option; [@ocaml.doc "A pagination token."]
  max_results : query_limit; [@ocaml.doc "The maximum number of identities to return."]
  identity_pool_id : identity_pool_id; [@ocaml.doc "An identity pool ID in the format REGION:GUID."]
}
[@@ocaml.doc "Input to the ListIdentities action."]

type nonrec invalid_identity_pool_configuration_exception = {
  message : string_ option;
      [@ocaml.doc
        "The message returned for an {!type-invalid_identity_pool_configuration_exception}"]
}
[@@ocaml.doc
  "If you provided authentication information in the request, the identity pool has no \
   authenticated role configured, or STS returned an error response to the request to assume the \
   authenticated role from the identity pool. If you provided no authentication information in the \
   request, the identity pool has no unauthenticated role configured, or STS returned an error \
   response to the request to assume the unauthenticated role from the identity pool.\n\n\
  \ Your role trust policy must grant [AssumeRoleWithWebIdentity] permissions to \
   [cognito-identity.amazonaws.com]."]

type nonrec identity_id_list = identity_id list [@@ocaml.doc ""]

type nonrec get_principal_tag_attribute_map_response = {
  principal_tags : principal_tags option;
      [@ocaml.doc
        "You can use this operation to add principal tags. The \
         {!type-get_principal_tag_attribute_map_response.principal_tags}operation enables you to \
         reference user attributes in your IAM permissions policy."]
  use_defaults : use_defaults option; [@ocaml.doc "You can use this operation to list"]
  identity_provider_name : identity_provider_name option;
      [@ocaml.doc "You can use this operation to get the provider name."]
  identity_pool_id : identity_pool_id option;
      [@ocaml.doc
        "You can use this operation to get the ID of the Identity Pool you setup attribute \
         mappings for."]
}
[@@ocaml.doc ""]

type nonrec get_principal_tag_attribute_map_input = {
  identity_provider_name : identity_provider_name;
      [@ocaml.doc "You can use this operation to get the provider name."]
  identity_pool_id : identity_pool_id;
      [@ocaml.doc
        "You can use this operation to get the ID of the Identity Pool you setup attribute \
         mappings for."]
}
[@@ocaml.doc ""]

type nonrec get_open_id_token_response = {
  token : oidc_token option; [@ocaml.doc "An OpenID token, valid for 10 minutes."]
  identity_id : identity_id option;
      [@ocaml.doc
        "A unique identifier in the format REGION:GUID. Note that the IdentityId returned may not \
         match the one passed on input."]
}
[@@ocaml.doc "Returned in response to a successful GetOpenIdToken request."]

type nonrec get_open_id_token_input = {
  logins : logins_map option;
      [@ocaml.doc
        "A set of optional name-value pairs that map provider names to provider tokens. When using \
         graph.facebook.com and www.amazon.com, supply the access_token returned from the \
         provider's authflow. For accounts.google.com, an Amazon Cognito user pool provider, or \
         any other OpenID Connect provider, always include the [id_token]."]
  identity_id : identity_id; [@ocaml.doc "A unique identifier in the format REGION:GUID."]
}
[@@ocaml.doc "Input to the GetOpenIdToken action."]

type nonrec get_open_id_token_for_developer_identity_response = {
  token : oidc_token option; [@ocaml.doc "An OpenID token."]
  identity_id : identity_id option; [@ocaml.doc "A unique identifier in the format REGION:GUID."]
}
[@@ocaml.doc "Returned in response to a successful [GetOpenIdTokenForDeveloperIdentity] request."]

type nonrec get_open_id_token_for_developer_identity_input = {
  token_duration : token_duration option;
      [@ocaml.doc
        "The expiration time of the token, in seconds. You can specify a custom expiration time \
         for the token so that you can cache it. If you don't provide an expiration time, the \
         token is valid for 15 minutes. You can exchange the token with Amazon STS for temporary \
         Amazon Web Services credentials, which are valid for a maximum of one hour. The maximum \
         token duration you can set is 24 hours. You should take care in setting the expiration \
         time for a token, as there are significant security implications: an attacker could use a \
         leaked token to access your Amazon Web Services resources for the token's duration.\n\n\
        \  Please provide for a small grace period, usually no more than 5 minutes, to account for \
         clock skew."]
  principal_tags : principal_tags option;
      [@ocaml.doc "Use this operation to configure attribute mappings for custom providers."]
  logins : logins_map;
      [@ocaml.doc
        "A set of optional name-value pairs that map provider names to provider tokens. Each \
         name-value pair represents a user from a public provider or developer provider. If the \
         user is from a developer provider, the name-value pair will follow the syntax \
         [\"developer_provider_name\": \"developer_user_identifier\"]. The developer provider is \
         the \"domain\" by which Cognito will refer to your users; you provided this domain while \
         creating/updating the identity pool. The developer user identifier is an identifier from \
         your backend that uniquely identifies a user. When you create an identity pool, you can \
         specify the supported logins."]
  identity_id : identity_id option; [@ocaml.doc "A unique identifier in the format REGION:GUID."]
  identity_pool_id : identity_pool_id; [@ocaml.doc "An identity pool ID in the format REGION:GUID."]
}
[@@ocaml.doc "Input to the [GetOpenIdTokenForDeveloperIdentity] action."]

type nonrec developer_user_already_registered_exception = {
  message : string_ option;
      [@ocaml.doc "This developer user identifier is already registered with Cognito."]
}
[@@ocaml.doc
  "The provided developer user identifier is already registered with Cognito under a different \
   identity ID."]

type nonrec get_identity_pool_roles_response = {
  role_mappings : role_mapping_map option;
      [@ocaml.doc
        "How users for a specific identity provider are to mapped to roles. This is a \
         String-to-{!type-role_mapping} object map. The string identifies the identity provider, \
         for example, [graph.facebook.com] or \
         [cognito-idp.us-east-1.amazonaws.com/us-east-1_abcdefghi:app_client_id]."]
  roles : roles_map option;
      [@ocaml.doc
        "The map of roles associated with this pool. Currently only authenticated and \
         unauthenticated roles are supported."]
  identity_pool_id : identity_pool_id option;
      [@ocaml.doc "An identity pool ID in the format REGION:GUID."]
}
[@@ocaml.doc "Returned in response to a successful [GetIdentityPoolRoles] operation."]

type nonrec get_identity_pool_roles_input = {
  identity_pool_id : identity_pool_id; [@ocaml.doc "An identity pool ID in the format REGION:GUID."]
}
[@@ocaml.doc "Input to the [GetIdentityPoolRoles] action."]

type nonrec get_id_response = {
  identity_id : identity_id option; [@ocaml.doc "A unique identifier in the format REGION:GUID."]
}
[@@ocaml.doc "Returned in response to a GetId request."]

type nonrec account_id = string [@@ocaml.doc ""]

type nonrec get_id_input = {
  logins : logins_map option;
      [@ocaml.doc
        "A set of optional name-value pairs that map provider names to provider tokens. The \
         available provider names for {!type-get_id_input.logins} are as follows:\n\n\
        \ \n\
         {ul {- Facebook: [graph.facebook.com]} {- Amazon Cognito user pool: \
         [cognito-idp..amazonaws.com/], for example, \
         [cognito-idp.us-east-1.amazonaws.com/us-east-1_123456789].} {- Google: \
         [accounts.google.com]} {- Amazon: [www.amazon.com]} {- Twitter: [api.twitter.com]} {- \
         Digits: [www.digits.com]}}"]
  identity_pool_id : identity_pool_id; [@ocaml.doc "An identity pool ID in the format REGION:GUID."]
  account_id : account_id option;
      [@ocaml.doc "A standard Amazon Web Services account ID (9+ digits)."]
}
[@@ocaml.doc "Input to the GetId action."]

type nonrec access_key_string = string [@@ocaml.doc ""]

type nonrec credentials = {
  expiration : date_type option; [@ocaml.doc "The date at which these credentials will expire."]
  session_token : session_token_string option;
      [@ocaml.doc "The Session Token portion of the credentials"]
  secret_key : secret_key_string option;
      [@ocaml.doc "The Secret Access Key portion of the credentials"]
  access_key_id : access_key_string option; [@ocaml.doc "The Access Key portion of the credentials."]
}
[@@ocaml.doc "Credentials for the provided identity ID."]

type nonrec get_credentials_for_identity_response = {
  credentials : credentials option; [@ocaml.doc "Credentials for the provided identity ID."]
  identity_id : identity_id option; [@ocaml.doc "A unique identifier in the format REGION:GUID."]
}
[@@ocaml.doc "Returned in response to a successful [GetCredentialsForIdentity] operation."]

type nonrec get_credentials_for_identity_input = {
  custom_role_arn : arn_string option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the role to be assumed when multiple roles were \
         received in the token from the identity provider. For example, a SAML-based identity \
         provider. This parameter is optional for identity providers that do not support role \
         customization."]
  logins : logins_map option;
      [@ocaml.doc
        "A set of optional name-value pairs that map provider names to provider tokens. The \
         name-value pair will follow the syntax \"provider_name\": \"provider_user_identifier\".\n\n\
        \ Logins should not be specified when trying to get credentials for an unauthenticated \
         identity.\n\n\
        \ The Logins parameter is required when using identities associated with external identity \
         providers such as Facebook. For examples of \
         {!type-get_credentials_for_identity_input.logins} maps, see the code examples in the {{: \
         https://docs.aws.amazon.com/cognito/latest/developerguide/external-identity-providers.html \
         }External Identity Providers} section of the Amazon Cognito Developer Guide."]
  identity_id : identity_id; [@ocaml.doc "A unique identifier in the format REGION:GUID."]
}
[@@ocaml.doc "Input to the [GetCredentialsForIdentity] action."]

type nonrec describe_identity_pool_input = {
  identity_pool_id : identity_pool_id; [@ocaml.doc "An identity pool ID in the format REGION:GUID."]
}
[@@ocaml.doc "Input to the DescribeIdentityPool action."]

type nonrec describe_identity_input = {
  identity_id : identity_id; [@ocaml.doc "A unique identifier in the format REGION:GUID."]
}
[@@ocaml.doc "Input to the [DescribeIdentity] action."]

type nonrec delete_identity_pool_input = {
  identity_pool_id : identity_pool_id; [@ocaml.doc "An identity pool ID in the format REGION:GUID."]
}
[@@ocaml.doc "Input to the DeleteIdentityPool action."]

type nonrec delete_identities_response = {
  unprocessed_identity_ids : unprocessed_identity_id_list option;
      [@ocaml.doc
        "An array of UnprocessedIdentityId objects, each of which contains an ErrorCode and \
         IdentityId."]
}
[@@ocaml.doc "Returned in response to a successful [DeleteIdentities] operation."]

type nonrec delete_identities_input = {
  identity_ids_to_delete : identity_id_list;
      [@ocaml.doc "A list of 1-60 identities that you want to delete."]
}
[@@ocaml.doc "Input to the [DeleteIdentities] action."]

type nonrec create_identity_pool_input = {
  identity_pool_tags : identity_pool_tags_type option;
      [@ocaml.doc
        "Tags to assign to the identity pool. A tag is a label that you can apply to identity \
         pools to categorize and manage them in different ways, such as by purpose, owner, \
         environment, or other criteria."]
  saml_provider_ar_ns : saml_provider_list option;
      [@ocaml.doc
        "An array of Amazon Resource Names (ARNs) of the SAML provider for your identity pool."]
  cognito_identity_providers : cognito_identity_provider_list option;
      [@ocaml.doc "An array of Amazon Cognito user pools and their client IDs."]
  open_id_connect_provider_ar_ns : oidc_provider_list option;
      [@ocaml.doc "The Amazon Resource Names (ARN) of the OpenID Connect providers."]
  developer_provider_name : developer_provider_name option;
      [@ocaml.doc
        "The \"domain\" by which Cognito will refer to your users. This name acts as a placeholder \
         that allows your backend and the Cognito service to communicate about the developer \
         provider. For the {!type-create_identity_pool_input.developer_provider_name}, you can use \
         letters as well as period ([.]), underscore ([_]), and dash ([-]).\n\n\
        \ Once you have set a developer provider name, you cannot change it. Please take care in \
         setting this parameter."]
  supported_login_providers : identity_providers option;
      [@ocaml.doc "Optional key:value pairs mapping provider names to provider app IDs."]
  allow_classic_flow : classic_flow option;
      [@ocaml.doc
        "Enables or disables the Basic (Classic) authentication flow. For more information, see \
         {{: https://docs.aws.amazon.com/cognito/latest/developerguide/authentication-flow.html \
         }Identity Pools (Federated Identities) Authentication Flow} in the {i Amazon Cognito \
         Developer Guide}."]
  allow_unauthenticated_identities : identity_pool_unauthenticated;
      [@ocaml.doc "TRUE if the identity pool supports unauthenticated logins."]
  identity_pool_name : identity_pool_name; [@ocaml.doc "A string that you provide."]
}
[@@ocaml.doc "Input to the CreateIdentityPool action."]
