type nonrec connection_id = string [@@ocaml.doc ""]

type nonrec amazon_resource_name = string [@@ocaml.doc ""]

type nonrec connection_description = string [@@ocaml.doc ""]

type nonrec connection_bandwidth = string [@@ocaml.doc ""]

type nonrec direct_connect_gateway_attach_point = string [@@ocaml.doc ""]

type nonrec attach_point =
  | Arn of amazon_resource_name [@ocaml.doc "Identifies an attach point by full ARN."]
  | DirectConnectGateway of direct_connect_gateway_attach_point
      [@ocaml.doc "Identifies an DirectConnect Gateway attach point by DirectConnectGatewayID."]
[@@ocaml.doc "Identifies an attach point to use with a Connection."]

type nonrec environment_id = string [@@ocaml.doc ""]

type nonrec cloud_service_provider = string [@@ocaml.doc ""]

type nonrec last_mile_provider = string [@@ocaml.doc ""]

type nonrec provider =
  | LastMileProvider of last_mile_provider
      [@ocaml.doc
        "The provider's name. Specifically, connections to/from this Last Mile Provider will be \
         considered LastMile connections."]
  | CloudServiceProvider of cloud_service_provider
      [@ocaml.doc
        "The provider's name. Specifically, connections to/from this Cloud Service Provider will \
         be considered Multicloud connections."]
[@@ocaml.doc "Describes the respective AWS Interconnect Partner organization."]

type nonrec location = string [@@ocaml.doc ""]

type nonrec product_type = string [@@ocaml.doc ""]

type nonrec connection_state =
  | UPDATING [@ocaml.doc ""]
  | FAILED [@ocaml.doc ""]
  | DELETED [@ocaml.doc ""]
  | DELETING [@ocaml.doc ""]
  | DOWN [@ocaml.doc ""]
  | PENDING [@ocaml.doc ""]
  | REQUESTED [@ocaml.doc ""]
  | AVAILABLE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec connection_shared_id = string [@@ocaml.doc ""]

type nonrec billing_tier = int [@@ocaml.doc ""]

type nonrec owner_account_id = string [@@ocaml.doc ""]

type nonrec activation_key = string [@@ocaml.doc ""]

type nonrec tag_value = string [@@ocaml.doc ""]

type nonrec tag_key = string [@@ocaml.doc ""]

type nonrec tag_map = (tag_key * tag_value) list [@@ocaml.doc ""]

type nonrec connection = {
  tags : tag_map option; [@ocaml.doc "The tags on the {!type-connection}"]
  activation_key : activation_key; [@ocaml.doc "The Activation Key associated to this connection."]
  owner_account : owner_account_id; [@ocaml.doc "The account that owns this {!type-connection}"]
  billing_tier : billing_tier option;
      [@ocaml.doc "The billing tier this connection is currently assigned."]
  shared_id : connection_shared_id;
      [@ocaml.doc
        "An identifier used by both AWS and the remote partner to identify the specific connection."]
  state : connection_state;
      [@ocaml.doc
        "{ul {- [requested]: The initial state of a connection. The state will remain here until \
         the Connection is accepted on the Partner portal.} {- [pending]: The connection has been \
         accepted and is being provisioned between AWS and the Partner.} {- [available]: The \
         connection has been fully provisioned between AWS and the Partner.} {- [deleting]: The \
         connection is being deleted.} {- [deleted]: The connection has been deleted.} {- \
         [failed]: The connection has failed to be created.} {- [updating]: The connection is \
         being updated.}}"]
  type_ : product_type; [@ocaml.doc "The specific product type of this {!type-connection}."]
  location : location;
      [@ocaml.doc "The provider specific location on the remote side of this {!type-connection}"]
  provider : provider; [@ocaml.doc "The provider on the remote side of this {!type-connection}."]
  environment_id : environment_id;
      [@ocaml.doc "The specific {!type-environment} this connection is placed upon."]
  attach_point : attach_point;
      [@ocaml.doc "The Attach Point to which the connection should be associated.\""]
  bandwidth : connection_bandwidth;
      [@ocaml.doc "The specific selected bandwidth of this connection."]
  description : connection_description; [@ocaml.doc "A descriptive name for the connection."]
  arn : amazon_resource_name; [@ocaml.doc "An ARN of a {!type-connection} object."]
  id : connection_id; [@ocaml.doc "The short identifier of the connection object."]
}
[@@ocaml.doc
  "The object describing the provided connectivity from the AWS region to the partner location."]

type nonrec update_connection_response = {
  connection : connection option; [@ocaml.doc "The resulting updated {!type-connection}"]
}
[@@ocaml.doc ""]

type nonrec update_connection_request = {
  client_token : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "Idempotency token used for the request."]
  bandwidth : connection_bandwidth option;
      [@ocaml.doc
        "Request a new bandwidth size on the given {!type-connection}.\n\n\
        \ Note that changes to the size may be subject to additional policy, and does require the \
         remote partner provider to acknowledge and permit this new bandwidth size."]
  description : connection_description option;
      [@ocaml.doc "An updated description to apply to the {!type-connection}"]
  identifier : connection_id;
      [@ocaml.doc "The identifier of the {!type-connection} that should be updated."]
}
[@@ocaml.doc ""]

type nonrec untag_resource_response = unit [@@ocaml.doc ""]

type nonrec tag_key_list = tag_key list [@@ocaml.doc ""]

type nonrec untag_resource_request = {
  tag_keys : tag_key_list;
      [@ocaml.doc "The list of tag keys that should be removed from the resource."]
  arn : amazon_resource_name;
      [@ocaml.doc "The ARN of the resource from which the specified tags should be removed."]
}
[@@ocaml.doc ""]

type nonrec throttling_exception = {
  message : Smaws_Lib.Smithy_api.Types.string_ option; [@ocaml.doc ""]
}
[@@ocaml.doc "The request was denied due to request throttling."]

type nonrec tag_resource_response = unit [@@ocaml.doc ""]

type nonrec tag_resource_request = {
  tags : tag_map; [@ocaml.doc "A map of tags to apply to the specified resource."]
  arn : amazon_resource_name;
      [@ocaml.doc "The ARN of the resource that should receive the new tags."]
}
[@@ocaml.doc ""]

type nonrec service_quota_exceeded_exception = {
  message : Smaws_Lib.Smithy_api.Types.string_ option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The requested operation would result in the calling principal exceeding their allotted quota."]

type nonrec resource_not_found_exception = {
  message : Smaws_Lib.Smithy_api.Types.string_ option; [@ocaml.doc ""]
}
[@@ocaml.doc "The request specifies a resource that does not exist on the server."]

type nonrec remote_owner_account = string [@@ocaml.doc ""]

type nonrec remote_account_identifier_type = EMAIL [@ocaml.doc ""] | ACCOUNT [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec remote_account_identifier =
  | Identifier of remote_owner_account
      [@ocaml.doc
        "A generic bit of identifying information. Can be used in place of any of the more \
         specific types."]
[@@ocaml.doc "The types of identifiers that may be needed for remote account specification."]

type nonrec next_token = string [@@ocaml.doc ""]

type nonrec max_results = int [@@ocaml.doc ""]

type nonrec list_tags_for_resource_response = {
  tags : tag_map option; [@ocaml.doc "The tags on the specified ARN."]
}
[@@ocaml.doc ""]

type nonrec list_tags_for_resource_request = {
  arn : amazon_resource_name; [@ocaml.doc "The resource ARN for which to list tags."]
}
[@@ocaml.doc ""]

type nonrec environment_state =
  | UNAVAILABLE [@ocaml.doc ""]
  | LIMITED [@ocaml.doc ""]
  | AVAILABLE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec bandwidth_list = connection_bandwidth list [@@ocaml.doc ""]

type nonrec bandwidths = {
  supported : bandwidth_list option;
      [@ocaml.doc "The list of all bandwidths that this environment plans to support"]
  available : bandwidth_list option; [@ocaml.doc "The list of currently available bandwidths."]
}
[@@ocaml.doc "Contains the details about the available and supported bandwidths."]

type nonrec environment = {
  remote_identifier_type : remote_account_identifier_type option;
      [@ocaml.doc
        "The type of identifying information that should be supplied to the [remoteAccount] \
         parameter of a [CreateConnection] call for this specific Environment."]
  activation_page_url : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc
        "An HTTPS URL on the remote partner portal where the Activation Key should be brought to \
         complete the creation process."]
  type_ : product_type;
      [@ocaml.doc
        "The specific product type of {!type-connection} objects provided by this \
         {!type-environment}."]
  bandwidths : bandwidths;
      [@ocaml.doc "The sets of bandwidths that are available and supported on this environment."]
  state : environment_state;
      [@ocaml.doc
        "The state of the {!type-environment}. Possible values:\n\n\
        \ \n\
         {ul {- [available]: The environment is available and new {!type-connection} objects can \
         be requested.} {- [limited]: The environment is available, but overall capacity is \
         limited. The set of available bandwidths} {- [unavailable]: The environment is currently \
         unavailable.}}"]
  environment_id : environment_id; [@ocaml.doc "The identifier of this {!type-environment}"]
  location : location;
      [@ocaml.doc "The provider specific location on the remote side of this {!type-connection}."]
  provider : provider; [@ocaml.doc "The provider on the remote side of this {!type-connection}."]
}
[@@ocaml.doc
  "Defines the logical topology that an AWS Interconnect Connection is created upon.\n\n\
  \ Specifically, an Environment defines the partner The remote Cloud Service Provider of this \
   resource. or The remote Last Mile Provider of this resource. and the region or location \
   specification to which an AWS Interconnect Connection can be made."]

type nonrec environment_list = environment list [@@ocaml.doc ""]

type nonrec list_environments_response = {
  next_token : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc
        "A pagination token for use in subsequent calls to fetch the next page of results."]
  environments : environment_list; [@ocaml.doc "The list of matching {!type-environment} objects."]
}
[@@ocaml.doc ""]

type nonrec list_environments_request = {
  location : location option;
      [@ocaml.doc
        "Filter results to only include {!type-environment} objects that connect to a given \
         location distiguisher."]
  provider : provider option;
      [@ocaml.doc
        "Filter results to only include {!type-environment} objects that connect to the \
         {!type-provider}."]
  next_token : next_token option;
      [@ocaml.doc
        "A pagination token from a previous paginated response indicating you wish to get the next \
         page of results."]
  max_results : max_results option;
      [@ocaml.doc "The max number of list results in a single paginated response."]
}
[@@ocaml.doc ""]

type nonrec connection_summary = {
  billing_tier : billing_tier option;
      [@ocaml.doc "The billing tier this connection is currently assigned."]
  shared_id : connection_shared_id;
      [@ocaml.doc
        "An identifier used by both AWS and the remote partner to identify the specific connection."]
  state : connection_state;
      [@ocaml.doc
        "{ul {- [requested]: The initial state of a connection. The state will remain here until \
         the Connection is accepted on the Partner portal.} {- [pending]: The connection has been \
         accepted and is being provisioned between AWS and the Partner.} {- [available]: The \
         connection has been fully provisioned between AWS and the Partner.} {- [deleting]: The \
         connection is being deleted.} {- [deleted]: The connection has been deleted.} {- \
         [failed]: The connection has failed to be created.} {- [updating]: The connection is \
         being updated.}}"]
  type_ : product_type; [@ocaml.doc "The product variant supplied by this resource."]
  location : location;
      [@ocaml.doc "The provider specific location at the remote end of this {!type-connection}"]
  provider : provider; [@ocaml.doc "The provider on the remote end of this {!type-connection}"]
  environment_id : environment_id;
      [@ocaml.doc "The {!type-environment} that this {!type-connection} is created on."]
  attach_point : attach_point;
      [@ocaml.doc "The Attach Point to which the connection should be associated."]
  bandwidth : connection_bandwidth; [@ocaml.doc "The bandwidth of the {!type-connection}"]
  description : connection_description; [@ocaml.doc "A descriptive name of the {!type-connection}"]
  arn : amazon_resource_name; [@ocaml.doc "The ARN of the {!type-connection}"]
  id : connection_id; [@ocaml.doc "The identifier of the requested {!type-connection}"]
}
[@@ocaml.doc "Summarized view of a Connection object."]

type nonrec connection_summaries_list = connection_summary list [@@ocaml.doc ""]

type nonrec list_connections_response = {
  next_token : next_token option;
      [@ocaml.doc
        "A pagination token for use in subsequent calls to fetch the next page of results."]
  connections : connection_summaries_list option;
      [@ocaml.doc "The resulting list of {!type-connection} objects."]
}
[@@ocaml.doc ""]

type nonrec list_connections_request = {
  attach_point : attach_point option;
      [@ocaml.doc
        "Filter results to only include {!type-connection} objects attached to the given \
         {!type-attach_point}."]
  provider : provider option;
      [@ocaml.doc
        "Filter the results to only include {!type-connection} objects to the given \
         {!type-provider}."]
  environment_id : environment_id option;
      [@ocaml.doc
        "Filter the results to only include {!type-connection} objects on the given \
         {!type-environment}."]
  state : connection_state option;
      [@ocaml.doc
        "Filter the results to only include {!type-connection} objects in the given \
         [Connection$state]."]
  next_token : next_token option;
      [@ocaml.doc
        "A pagination token from a previous paginated response indicating you wish to get the next \
         page of results."]
  max_results : max_results option;
      [@ocaml.doc "The max number of list results in a single paginated response."]
}
[@@ocaml.doc ""]

type nonrec attach_point_type = DirectConnectGateway [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec attach_point_descriptor = {
  name : Smaws_Lib.Smithy_api.Types.string_;
      [@ocaml.doc "The descriptive name of the identifier attach point."]
  identifier : Smaws_Lib.Smithy_api.Types.string_;
      [@ocaml.doc "The identifier for the specific type of the AttachPoint."]
  type_ : attach_point_type;
      [@ocaml.doc
        "The type of this AttachPoint, which will dictate the syntax of the identifier.\n\n\
        \ Current types include:\n\n\
        \ \n\
         {ul {- ARN} {- DirectConnect Gateway}}"]
}
[@@ocaml.doc "Describes a possible Attach Point for a Connection."]

type nonrec attach_point_descriptor_list = attach_point_descriptor list [@@ocaml.doc ""]

type nonrec list_attach_points_response = {
  next_token : next_token option;
      [@ocaml.doc "A pagination token indicating that there are more results that can be fetched."]
  attach_points : attach_point_descriptor_list; [@ocaml.doc "The valid {!type-attach_point}"]
}
[@@ocaml.doc ""]

type nonrec list_attach_points_request = {
  next_token : next_token option;
      [@ocaml.doc
        "A pagination token from a previous paginated response indicating you wish to get the next \
         page."]
  max_results : max_results option;
      [@ocaml.doc "The max number of list results in a single paginated response."]
  environment_id : environment_id;
      [@ocaml.doc
        "The identifier of the {!type-environment} for which to list valid Attach Points."]
}
[@@ocaml.doc ""]

type nonrec interconnect_validation_exception = {
  message : Smaws_Lib.Smithy_api.Types.string_; [@ocaml.doc ""]
}
[@@ocaml.doc "The input fails to satisfy the constraints specified."]

type nonrec interconnect_server_exception = {
  message : Smaws_Lib.Smithy_api.Types.string_; [@ocaml.doc ""]
}
[@@ocaml.doc "The request resulted in an exception internal to the service."]

type nonrec interconnect_client_exception = {
  message : Smaws_Lib.Smithy_api.Types.string_; [@ocaml.doc ""]
}
[@@ocaml.doc "The request was denied due to incorrect client supplied parameters."]

type nonrec describe_connection_proposal_response = {
  location : location;
      [@ocaml.doc
        "The partner specific location distinguisher of the specific {!type-environment} of the \
         proposal."]
  provider : provider;
      [@ocaml.doc "The partner provider of the specific {!type-environment} of the proposal."]
  environment_id : environment_id;
      [@ocaml.doc
        "The identifier of the {!type-environment} upon which the {!type-connection} would be \
         placed if this proposal were accepted."]
  bandwidth : connection_bandwidth; [@ocaml.doc "The bandwidth of the proposed {!type-connection}."]
}
[@@ocaml.doc ""]

type nonrec describe_connection_proposal_request = {
  activation_key : activation_key;
      [@ocaml.doc
        "An Activation Key that was generated on a supported partner's portal. This key captures \
         the desired parameters from the initial creation request."]
}
[@@ocaml.doc ""]

type nonrec accept_connection_proposal_response = {
  connection : connection option; [@ocaml.doc "The created {!type-connection} object."]
}
[@@ocaml.doc ""]

type nonrec accept_connection_proposal_request = {
  client_token : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "Idempotency token used for the request."]
  tags : tag_map option; [@ocaml.doc "The tags to associate with the resulting {!type-connection}."]
  description : connection_description option;
      [@ocaml.doc "A description to distinguish this {!type-connection}."]
  activation_key : activation_key;
      [@ocaml.doc
        "An Activation Key that was generated on a supported partner's portal. This key captures \
         the desired parameters from the initial creation request.\n\n\
        \ The details of this request can be described using with [DescribeConnectionProposal]."]
  attach_point : attach_point;
      [@ocaml.doc "The Attach Point to which the connection should be associated."]
}
[@@ocaml.doc ""]

type nonrec get_environment_response = {
  environment : environment; [@ocaml.doc "The requested {!type-environment} structure."]
}
[@@ocaml.doc ""]

type nonrec get_environment_request = {
  id : environment_id; [@ocaml.doc "The identifier of the specific {!type-environment} to describe."]
}
[@@ocaml.doc ""]

type nonrec get_connection_response = {
  connection : connection option; [@ocaml.doc "The existing {!type-connection} resource."]
}
[@@ocaml.doc ""]

type nonrec get_connection_request = {
  identifier : connection_id; [@ocaml.doc "The identifier of the requested {!type-connection}"]
}
[@@ocaml.doc ""]

type nonrec environment_resource = Smaws_Lib.CoreTypes.Resource.t [@@ocaml.doc ""]

type nonrec delete_connection_response = {
  connection : connection;
      [@ocaml.doc "The {!type-connection} object that has been marked for deletion."]
}
[@@ocaml.doc ""]

type nonrec delete_connection_request = {
  client_token : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "Idempotency token used for the request."]
  identifier : connection_id; [@ocaml.doc "The identifier of the {!type-connection} to be deleted."]
}
[@@ocaml.doc ""]

type nonrec create_connection_response = {
  connection : connection option; [@ocaml.doc "The resulting {!type-connection}."]
}
[@@ocaml.doc ""]

type nonrec create_connection_request = {
  client_token : Smaws_Lib.Smithy_api.Types.string_ option;
      [@ocaml.doc "Idempotency token used for the request."]
  tags : tag_map option; [@ocaml.doc "The tag to associate with the resulting {!type-connection}."]
  remote_account : remote_account_identifier option;
      [@ocaml.doc
        "Account and/or principal identifying information that can be verified by the partner of \
         this specific Environment."]
  environment_id : environment_id;
      [@ocaml.doc
        "The identifier of the {!type-environment} across which this {!type-connection} should be \
         created.\n\n\
        \ The available {!type-environment} objects can be determined using [ListEnvironments]."]
  attach_point : attach_point;
      [@ocaml.doc "The Attach Point to which the connection should be associated.\""]
  bandwidth : connection_bandwidth;
      [@ocaml.doc "The desired bandwidth of the requested {!type-connection}"]
  description : connection_description option;
      [@ocaml.doc "A description to distinguish this {!type-connection}."]
}
[@@ocaml.doc ""]

type nonrec connection_resource = Smaws_Lib.CoreTypes.Resource.t [@@ocaml.doc ""]

type nonrec access_denied_exception = {
  message : Smaws_Lib.Smithy_api.Types.string_ option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The calling principal is not allowed to access the specified resource, or the resource does not \
   exist."]
