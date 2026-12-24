type nonrec word = string [@@ocaml.doc ""]

type nonrec error_code = string [@@ocaml.doc ""]

type nonrec error_message = string [@@ocaml.doc ""]

type nonrec validation_exception = {
  message : error_message option; [@ocaml.doc ""]
  code : error_code option; [@ocaml.doc ""]
}
[@@ocaml.doc "The request was rejected because it has invalid parameters."]

type nonrec update_timestamp = Smaws_Lib.CoreTypes.Timestamp.t [@@ocaml.doc ""]

type nonrec policy_document = string [@@ocaml.doc ""]

type nonrec u_int_value = int [@@ocaml.doc ""]

type nonrec option_state =
  | FailedToValidate [@ocaml.doc ""]
  | Active [@ocaml.doc ""]
  | Processing [@ocaml.doc ""]
  | RequiresIndexDocuments [@ocaml.doc ""]
[@@ocaml.doc
  "The state of processing a change to an option. One of:\n\n\
  \ \n\
   {ul {- RequiresIndexDocuments: The option's latest value will not be deployed until \
   [IndexDocuments] has been called and indexing is complete.} {- Processing: The option's latest \
   value is in the process of being activated.} {- Active: The option's latest value is fully \
   deployed.} {- FailedToValidate: The option value is not compatible with the domain's data and \
   cannot be used to index the data. You must either modify the option value or update or remove \
   the incompatible documents.}}"]

type nonrec boolean_ = bool [@@ocaml.doc ""]

type nonrec option_status = {
  pending_deletion : boolean_ option;
      [@ocaml.doc "Indicates that the option will be deleted once processing is complete."]
  state : option_state;
      [@ocaml.doc
        "The state of processing a change to an option. Possible values:\n\n\n\
         {ul {- [RequiresIndexDocuments]: the option's latest value will not be deployed until \
         [IndexDocuments] has been called and indexing is complete.} {- [Processing]: the option's \
         latest value is in the process of being activated.} {- [Active]: the option's latest \
         value is completely deployed.} {- [FailedToValidate]: the option value is not compatible \
         with the domain's data and cannot be used to index the data. You must either modify the \
         option value or update or remove the incompatible documents.}}"]
  update_version : u_int_value option;
      [@ocaml.doc "A unique integer that indicates when this option was last updated."]
  update_date : update_timestamp; [@ocaml.doc "A timestamp for when this option was last updated."]
  creation_date : update_timestamp; [@ocaml.doc "A timestamp for when this option was created."]
}
[@@ocaml.doc "The status of domain configuration option."]

type nonrec access_policies_status = {
  status : option_status; [@ocaml.doc ""]
  options : policy_document; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The configured access rules for the domain's document and search endpoints, and the current \
   status of those rules."]

type nonrec update_service_access_policies_response = {
  access_policies : access_policies_status;
      [@ocaml.doc "The access rules configured for the domain."]
}
[@@ocaml.doc
  "The result of an [UpdateServiceAccessPolicies] request. Contains the new access policies."]

type nonrec domain_name = string [@@ocaml.doc ""]

type nonrec update_service_access_policies_request = {
  access_policies : policy_document;
      [@ocaml.doc "The access rules you want to configure. These rules replace any existing rules."]
  domain_name : domain_name; [@ocaml.doc ""]
}
[@@ocaml.doc
  "Container for the parameters to the [UpdateServiceAccessPolicies] operation. Specifies the name \
   of the domain you want to update and the access rules you want to configure."]

type nonrec resource_not_found_exception = {
  message : error_message option; [@ocaml.doc ""]
  code : error_code option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The request was rejected because it attempted to reference a resource that does not exist."]

type nonrec limit_exceeded_exception = {
  message : error_message option; [@ocaml.doc ""]
  code : error_code option; [@ocaml.doc ""]
}
[@@ocaml.doc "The request was rejected because a resource limit has already been met."]

type nonrec invalid_type_exception = {
  message : error_message option; [@ocaml.doc ""]
  code : error_code option; [@ocaml.doc ""]
}
[@@ocaml.doc "The request was rejected because it specified an invalid type definition."]

type nonrec internal_exception = {
  message : error_message option; [@ocaml.doc ""]
  code : error_code option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "An internal error occurred while processing the request. If this problem persists, report an \
   issue from the {{: http://status.aws.amazon.com/ }Service Health Dashboard}."]

type nonrec base_exception = {
  message : error_message option; [@ocaml.doc ""]
  code : error_code option; [@ocaml.doc ""]
}
[@@ocaml.doc "An error occurred while processing the request."]

type nonrec partition_instance_type =
  | Search_previousgeneration_2xlarge [@ocaml.doc ""]
  | Search_previousgeneration_xlarge [@ocaml.doc ""]
  | Search_previousgeneration_large [@ocaml.doc ""]
  | Search_previousgeneration_small [@ocaml.doc ""]
  | Search_2xlarge [@ocaml.doc ""]
  | Search_xlarge [@ocaml.doc ""]
  | Search_large [@ocaml.doc ""]
  | Search_medium [@ocaml.doc ""]
  | Search_small [@ocaml.doc ""]
  | Search_m3_2xlarge [@ocaml.doc ""]
  | Search_m3_xlarge [@ocaml.doc ""]
  | Search_m3_large [@ocaml.doc ""]
  | Search_m3_medium [@ocaml.doc ""]
  | Search_m2_2xlarge [@ocaml.doc ""]
  | Search_m2_xlarge [@ocaml.doc ""]
  | Search_m1_large [@ocaml.doc ""]
  | Search_m1_small [@ocaml.doc ""]
[@@ocaml.doc "The instance type (such as [search.m1.small]) on which an index partition is hosted."]

type nonrec scaling_parameters = {
  desired_partition_count : u_int_value option;
      [@ocaml.doc
        "The number of partitions you want to preconfigure for your domain. Only valid when you \
         select [m2.2xlarge] as the desired instance type."]
  desired_replication_count : u_int_value option;
      [@ocaml.doc "The number of replicas you want to preconfigure for each index partition."]
  desired_instance_type : partition_instance_type option;
      [@ocaml.doc
        "The instance type that you want to preconfigure for your domain. For example, \
         [search.m1.small]."]
}
[@@ocaml.doc "The desired instance type and desired number of replicas of each index partition."]

type nonrec scaling_parameters_status = {
  status : option_status; [@ocaml.doc ""]
  options : scaling_parameters; [@ocaml.doc ""]
}
[@@ocaml.doc "The status and configuration of a search domain's scaling parameters."]

type nonrec update_scaling_parameters_response = {
  scaling_parameters : scaling_parameters_status; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The result of a [UpdateScalingParameters] request. Contains the status of the newly-configured \
   scaling parameters."]

type nonrec update_scaling_parameters_request = {
  scaling_parameters : scaling_parameters; [@ocaml.doc ""]
  domain_name : domain_name; [@ocaml.doc ""]
}
[@@ocaml.doc
  "Container for the parameters to the [UpdateScalingParameters] operation. Specifies the name of \
   the domain you want to update and the scaling parameters you want to configure."]

type nonrec tls_security_policy =
  | POLICY_MIN_TLS_1_2_2019_07 [@ocaml.doc ""]
  | POLICY_MIN_TLS_1_0_2019_07 [@ocaml.doc ""]
[@@ocaml.doc "The minimum required TLS version."]

type nonrec domain_endpoint_options = {
  tls_security_policy : tls_security_policy option; [@ocaml.doc "The minimum required TLS version"]
  enforce_http_s : boolean_ option; [@ocaml.doc "Whether the domain is HTTPS only enabled."]
}
[@@ocaml.doc "The domain's endpoint options."]

type nonrec domain_endpoint_options_status = {
  status : option_status; [@ocaml.doc "The status of the configured domain endpoint options."]
  options : domain_endpoint_options;
      [@ocaml.doc "The domain endpoint options configured for the domain."]
}
[@@ocaml.doc "The configuration and status of the domain's endpoint options."]

type nonrec update_domain_endpoint_options_response = {
  domain_endpoint_options : domain_endpoint_options_status option;
      [@ocaml.doc "The newly-configured domain endpoint options."]
}
[@@ocaml.doc
  "The result of a [UpdateDomainEndpointOptions] request. Contains the configuration and status of \
   the domain's endpoint options."]

type nonrec update_domain_endpoint_options_request = {
  domain_endpoint_options : domain_endpoint_options;
      [@ocaml.doc
        "Whether to require that all requests to the domain arrive over HTTPS. We recommend \
         Policy-Min-TLS-1-2-2019-07 for TLSSecurityPolicy. For compatibility with older clients, \
         the default is Policy-Min-TLS-1-0-2019-07."]
  domain_name : domain_name; [@ocaml.doc "A string that represents the name of a domain."]
}
[@@ocaml.doc
  "Container for the parameters to the [UpdateDomainEndpointOptions] operation. Specifies the name \
   of the domain you want to update and the domain endpoint options."]

type nonrec disabled_operation_exception = {
  message : error_message option; [@ocaml.doc ""]
  code : error_code option; [@ocaml.doc ""]
}
[@@ocaml.doc "The request was rejected because it attempted an operation which is not enabled."]

type nonrec multi_a_z = bool [@@ocaml.doc ""]

type nonrec availability_options_status = {
  status : option_status; [@ocaml.doc ""]
  options : multi_a_z; [@ocaml.doc "The availability options configured for the domain."]
}
[@@ocaml.doc "The status and configuration of the domain's availability options."]

type nonrec update_availability_options_response = {
  availability_options : availability_options_status option;
      [@ocaml.doc
        "The newly-configured availability options. Indicates whether Multi-AZ is enabled for the \
         domain."]
}
[@@ocaml.doc
  "The result of a [UpdateAvailabilityOptions] request. Contains the status of the domain's \
   availability options."]

type nonrec update_availability_options_request = {
  multi_a_z : boolean_;
      [@ocaml.doc
        "You expand an existing search domain to a second Availability Zone by setting the \
         Multi-AZ option to true. Similarly, you can turn off the Multi-AZ option to downgrade the \
         domain to a single Availability Zone by setting the Multi-AZ option to [false]."]
  domain_name : domain_name; [@ocaml.doc ""]
}
[@@ocaml.doc
  "Container for the parameters to the [UpdateAvailabilityOptions] operation. Specifies the name \
   of the domain you want to update and the Multi-AZ availability option."]

type nonrec field_value = string [@@ocaml.doc ""]

type nonrec field_name = string [@@ocaml.doc ""]

type nonrec text_options = {
  analysis_scheme : word option; [@ocaml.doc "The name of an analysis scheme for a [text] field."]
  highlight_enabled : boolean_ option;
      [@ocaml.doc "Whether highlights can be returned for the field."]
  sort_enabled : boolean_ option;
      [@ocaml.doc "Whether the field can be used to sort the search results."]
  return_enabled : boolean_ option;
      [@ocaml.doc "Whether the contents of the field can be returned in the search results."]
  source_field : field_name option; [@ocaml.doc ""]
  default_value : field_value option;
      [@ocaml.doc "A value to use for the field if the field isn't specified for a document."]
}
[@@ocaml.doc
  "Options for text field. Present if {!type-index_field_type} specifies the field is of type \
   [text]. A [text] field is always searchable. All options are enabled by default."]

type nonrec field_name_comma_list = string [@@ocaml.doc ""]

type nonrec text_array_options = {
  analysis_scheme : word option;
      [@ocaml.doc "The name of an analysis scheme for a [text-array] field."]
  highlight_enabled : boolean_ option;
      [@ocaml.doc "Whether highlights can be returned for the field."]
  return_enabled : boolean_ option;
      [@ocaml.doc "Whether the contents of the field can be returned in the search results."]
  source_fields : field_name_comma_list option;
      [@ocaml.doc "A list of source fields to map to the field."]
  default_value : field_value option;
      [@ocaml.doc "A value to use for the field if the field isn't specified for a document."]
}
[@@ocaml.doc
  "Options for a field that contains an array of text strings. Present if {!type-index_field_type} \
   specifies the field is of type [text-array]. A [text-array] field is always searchable. All \
   options are enabled by default."]

type nonrec standard_name = string [@@ocaml.doc ""]

type nonrec suggester_fuzzy_matching =
  | High [@ocaml.doc ""]
  | Low [@ocaml.doc ""]
  | None_ [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec string_ = string [@@ocaml.doc ""]

type nonrec document_suggester_options = {
  sort_expression : string_ option;
      [@ocaml.doc
        "An expression that computes a score for each suggestion to control how they are sorted. \
         The scores are rounded to the nearest integer, with a floor of 0 and a ceiling of 2^31-1. \
         A document's relevance score is not computed for suggestions, so sort expressions cannot \
         reference the [_score] value. To sort suggestions using a numeric field or existing \
         expression, simply specify the name of the field or expression. If no expression is \
         configured for the suggester, the suggestions are sorted with the closest matches listed \
         first."]
  fuzzy_matching : suggester_fuzzy_matching option;
      [@ocaml.doc
        "The level of fuzziness allowed when suggesting matches for a string: [none], [low], or \
         [high]. With none, the specified string is treated as an exact prefix. With low, \
         suggestions must differ from the specified string by no more than one character. With \
         high, suggestions can differ by up to two characters. The default is none."]
  source_field : field_name;
      [@ocaml.doc "The name of the index field you want to use for suggestions."]
}
[@@ocaml.doc "Options for a search suggester."]

type nonrec suggester = {
  document_suggester_options : document_suggester_options; [@ocaml.doc ""]
  suggester_name : standard_name; [@ocaml.doc ""]
}
[@@ocaml.doc
  "Configuration information for a search suggester. Each suggester has a unique name and \
   specifies the text field you want to use for suggestions. The following options can be \
   configured for a suggester: [FuzzyMatching], [SortExpression]."]

type nonrec suggester_status = {
  status : option_status; [@ocaml.doc ""]
  options : suggester; [@ocaml.doc ""]
}
[@@ocaml.doc "The value of a {!type-suggester} and its current status."]

type nonrec suggester_status_list = suggester_status list [@@ocaml.doc ""]

type nonrec standard_name_list = standard_name list [@@ocaml.doc ""]

type nonrec service_url = string [@@ocaml.doc ""]

type nonrec service_endpoint = { endpoint : service_url option [@ocaml.doc ""] }
[@@ocaml.doc "The endpoint to which service requests can be submitted."]

type nonrec search_instance_type = string [@@ocaml.doc ""]

type nonrec resource_already_exists_exception = {
  message : error_message option; [@ocaml.doc ""]
  code : error_code option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The request was rejected because it attempted to create a resource that already exists."]

type nonrec partition_count = int [@@ocaml.doc ""]

type nonrec maximum_replication_count = int [@@ocaml.doc ""]

type nonrec maximum_partition_count = int [@@ocaml.doc ""]

type nonrec long = Smaws_Lib.CoreTypes.Int64.t [@@ocaml.doc ""]

type nonrec literal_options = {
  sort_enabled : boolean_ option;
      [@ocaml.doc "Whether the field can be used to sort the search results."]
  return_enabled : boolean_ option;
      [@ocaml.doc "Whether the contents of the field can be returned in the search results."]
  search_enabled : boolean_ option; [@ocaml.doc "Whether the contents of the field are searchable."]
  facet_enabled : boolean_ option;
      [@ocaml.doc "Whether facet information can be returned for the field."]
  source_field : field_name option; [@ocaml.doc ""]
  default_value : field_value option;
      [@ocaml.doc "A value to use for the field if the field isn't specified for a document."]
}
[@@ocaml.doc
  "Options for literal field. Present if {!type-index_field_type} specifies the field is of type \
   [literal]. All options are enabled by default."]

type nonrec literal_array_options = {
  return_enabled : boolean_ option;
      [@ocaml.doc "Whether the contents of the field can be returned in the search results."]
  search_enabled : boolean_ option; [@ocaml.doc "Whether the contents of the field are searchable."]
  facet_enabled : boolean_ option;
      [@ocaml.doc "Whether facet information can be returned for the field."]
  source_fields : field_name_comma_list option;
      [@ocaml.doc "A list of source fields to map to the field."]
  default_value : field_value option;
      [@ocaml.doc "A value to use for the field if the field isn't specified for a document."]
}
[@@ocaml.doc
  "Options for a field that contains an array of literal strings. Present if \
   {!type-index_field_type} specifies the field is of type [literal-array]. All options are \
   enabled by default."]

type nonrec api_version = string [@@ocaml.doc ""]

type nonrec domain_name_map = (domain_name * api_version) list
[@@ocaml.doc "A collection of domain names."]

type nonrec list_domain_names_response = {
  domain_names : domain_name_map option;
      [@ocaml.doc "The names of the search domains owned by an account."]
}
[@@ocaml.doc
  "The result of a [ListDomainNames] request. Contains a list of the domains owned by an account."]

type nonrec limits = {
  maximum_partition_count : maximum_partition_count; [@ocaml.doc ""]
  maximum_replication_count : maximum_replication_count; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec lat_lon_options = {
  sort_enabled : boolean_ option;
      [@ocaml.doc "Whether the field can be used to sort the search results."]
  return_enabled : boolean_ option;
      [@ocaml.doc "Whether the contents of the field can be returned in the search results."]
  search_enabled : boolean_ option; [@ocaml.doc "Whether the contents of the field are searchable."]
  facet_enabled : boolean_ option;
      [@ocaml.doc "Whether facet information can be returned for the field."]
  source_field : field_name option; [@ocaml.doc ""]
  default_value : field_value option;
      [@ocaml.doc "A value to use for the field if the field isn't specified for a document."]
}
[@@ocaml.doc
  "Options for a latlon field. A latlon field contains a location stored as a latitude and \
   longitude value pair. Present if {!type-index_field_type} specifies the field is of type \
   [latlon]. All options are enabled by default."]

type nonrec int_options = {
  sort_enabled : boolean_ option;
      [@ocaml.doc "Whether the field can be used to sort the search results."]
  return_enabled : boolean_ option;
      [@ocaml.doc "Whether the contents of the field can be returned in the search results."]
  search_enabled : boolean_ option; [@ocaml.doc "Whether the contents of the field are searchable."]
  facet_enabled : boolean_ option;
      [@ocaml.doc "Whether facet information can be returned for the field."]
  source_field : field_name option; [@ocaml.doc "The name of the source field to map to the field."]
  default_value : long option;
      [@ocaml.doc
        "A value to use for the field if the field isn't specified for a document. This can be \
         important if you are using the field in an expression and that field is not present in \
         every document."]
}
[@@ocaml.doc
  "Options for a 64-bit signed integer field. Present if {!type-index_field_type} specifies the \
   field is of type [int]. All options are enabled by default."]

type nonrec int_array_options = {
  return_enabled : boolean_ option;
      [@ocaml.doc "Whether the contents of the field can be returned in the search results."]
  search_enabled : boolean_ option; [@ocaml.doc "Whether the contents of the field are searchable."]
  facet_enabled : boolean_ option;
      [@ocaml.doc "Whether facet information can be returned for the field."]
  source_fields : field_name_comma_list option;
      [@ocaml.doc "A list of source fields to map to the field."]
  default_value : long option;
      [@ocaml.doc "A value to use for the field if the field isn't specified for a document."]
}
[@@ocaml.doc
  "Options for a field that contains an array of 64-bit signed integers. Present if \
   {!type-index_field_type} specifies the field is of type [int-array]. All options are enabled by \
   default."]

type nonrec instance_count = int [@@ocaml.doc ""]

type nonrec index_field_type =
  | Date_array [@ocaml.doc ""]
  | Text_array [@ocaml.doc ""]
  | Literal_array [@ocaml.doc ""]
  | Double_array [@ocaml.doc ""]
  | Int_array [@ocaml.doc ""]
  | Latlon [@ocaml.doc ""]
  | Date [@ocaml.doc ""]
  | Text [@ocaml.doc ""]
  | Literal [@ocaml.doc ""]
  | Double [@ocaml.doc ""]
  | Int [@ocaml.doc ""]
[@@ocaml.doc
  "The type of field. The valid options for a field depend on the field type. For more information \
   about the supported field types, see {{: \
   http://docs.aws.amazon.com/cloudsearch/latest/developerguide/configuring-index-fields.html \
   }Configuring Index Fields} in the {i Amazon CloudSearch Developer Guide}."]

type nonrec dynamic_field_name = string [@@ocaml.doc ""]

type nonrec double = float [@@ocaml.doc ""]

type nonrec double_options = {
  sort_enabled : boolean_ option;
      [@ocaml.doc "Whether the field can be used to sort the search results."]
  return_enabled : boolean_ option;
      [@ocaml.doc "Whether the contents of the field can be returned in the search results."]
  search_enabled : boolean_ option; [@ocaml.doc "Whether the contents of the field are searchable."]
  facet_enabled : boolean_ option;
      [@ocaml.doc "Whether facet information can be returned for the field."]
  source_field : field_name option; [@ocaml.doc "The name of the source field to map to the field."]
  default_value : double option;
      [@ocaml.doc
        "A value to use for the field if the field isn't specified for a document. This can be \
         important if you are using the field in an expression and that field is not present in \
         every document."]
}
[@@ocaml.doc
  "Options for a double-precision 64-bit floating point field. Present if {!type-index_field_type} \
   specifies the field is of type [double]. All options are enabled by default."]

type nonrec date_options = {
  sort_enabled : boolean_ option;
      [@ocaml.doc "Whether the field can be used to sort the search results."]
  return_enabled : boolean_ option;
      [@ocaml.doc "Whether the contents of the field can be returned in the search results."]
  search_enabled : boolean_ option; [@ocaml.doc "Whether the contents of the field are searchable."]
  facet_enabled : boolean_ option;
      [@ocaml.doc "Whether facet information can be returned for the field."]
  source_field : field_name option; [@ocaml.doc ""]
  default_value : field_value option;
      [@ocaml.doc "A value to use for the field if the field isn't specified for a document."]
}
[@@ocaml.doc
  "Options for a date field. Dates and times are specified in UTC (Coordinated Universal Time) \
   according to IETF RFC3339: yyyy-mm-ddT00:00:00Z. Present if {!type-index_field_type} specifies \
   the field is of type [date]. All options are enabled by default."]

type nonrec double_array_options = {
  return_enabled : boolean_ option;
      [@ocaml.doc "Whether the contents of the field can be returned in the search results."]
  search_enabled : boolean_ option; [@ocaml.doc "Whether the contents of the field are searchable."]
  facet_enabled : boolean_ option;
      [@ocaml.doc "Whether facet information can be returned for the field."]
  source_fields : field_name_comma_list option;
      [@ocaml.doc "A list of source fields to map to the field."]
  default_value : double option;
      [@ocaml.doc "A value to use for the field if the field isn't specified for a document."]
}
[@@ocaml.doc
  "Options for a field that contains an array of double-precision 64-bit floating point values. \
   Present if {!type-index_field_type} specifies the field is of type [double-array]. All options \
   are enabled by default."]

type nonrec date_array_options = {
  return_enabled : boolean_ option;
      [@ocaml.doc "Whether the contents of the field can be returned in the search results."]
  search_enabled : boolean_ option; [@ocaml.doc "Whether the contents of the field are searchable."]
  facet_enabled : boolean_ option;
      [@ocaml.doc "Whether facet information can be returned for the field."]
  source_fields : field_name_comma_list option;
      [@ocaml.doc "A list of source fields to map to the field."]
  default_value : field_value option;
      [@ocaml.doc "A value to use for the field if the field isn't specified for a document."]
}
[@@ocaml.doc
  "Options for a field that contains an array of dates. Present if {!type-index_field_type} \
   specifies the field is of type [date-array]. All options are enabled by default."]

type nonrec index_field = {
  date_array_options : date_array_options option; [@ocaml.doc ""]
  text_array_options : text_array_options option; [@ocaml.doc ""]
  literal_array_options : literal_array_options option; [@ocaml.doc ""]
  double_array_options : double_array_options option; [@ocaml.doc ""]
  int_array_options : int_array_options option; [@ocaml.doc ""]
  lat_lon_options : lat_lon_options option; [@ocaml.doc ""]
  date_options : date_options option; [@ocaml.doc ""]
  text_options : text_options option; [@ocaml.doc ""]
  literal_options : literal_options option; [@ocaml.doc ""]
  double_options : double_options option; [@ocaml.doc ""]
  int_options : int_options option; [@ocaml.doc ""]
  index_field_type : index_field_type; [@ocaml.doc ""]
  index_field_name : dynamic_field_name;
      [@ocaml.doc
        "A string that represents the name of an index field. CloudSearch supports regular index \
         fields as well as dynamic fields. A dynamic field's name defines a pattern that begins or \
         ends with a wildcard. Any document fields that don't map to a regular index field but do \
         match a dynamic field's pattern are configured with the dynamic field's indexing options. \
         \n\n\
        \ Regular field names begin with a letter and can contain the following characters: a-z \
         (lowercase), 0-9, and _ (underscore). Dynamic field names must begin or end with a \
         wildcard (*). The wildcard can also be the only character in a dynamic field name. \
         Multiple wildcards, and wildcards embedded within a string are not supported. \n\n\
        \ The name [score] is reserved and cannot be used as a field name. To reference a \
         document's ID, you can use the name [_id]."]
}
[@@ocaml.doc
  "Configuration information for a field in the index, including its name, type, and options. The \
   supported options depend on the {!type-index_field.index_field_type}."]

type nonrec index_field_status = {
  status : option_status; [@ocaml.doc ""]
  options : index_field; [@ocaml.doc ""]
}
[@@ocaml.doc "The value of an {!type-index_field} and its current status."]

type nonrec index_field_status_list = index_field_status list [@@ocaml.doc ""]

type nonrec field_name_list = field_name list [@@ocaml.doc ""]

type nonrec index_documents_response = {
  field_names : field_name_list option;
      [@ocaml.doc "The names of the fields that are currently being indexed."]
}
[@@ocaml.doc
  "The result of an [IndexDocuments] request. Contains the status of the indexing operation, \
   including the fields being indexed."]

type nonrec index_documents_request = { domain_name : domain_name [@ocaml.doc ""] }
[@@ocaml.doc
  "Container for the parameters to the [IndexDocuments] operation. Specifies the name of the \
   domain you want to re-index."]

type nonrec expression_value = string [@@ocaml.doc ""]

type nonrec expression = {
  expression_value : expression_value; [@ocaml.doc ""]
  expression_name : standard_name; [@ocaml.doc ""]
}
[@@ocaml.doc
  "A named expression that can be evaluated at search time. Can be used to sort the search \
   results, define other expressions, or return computed information in the search results."]

type nonrec expression_status = {
  status : option_status; [@ocaml.doc ""]
  options : expression;
      [@ocaml.doc "The expression that is evaluated for sorting while processing a search request."]
}
[@@ocaml.doc "The value of an {!type-expression} and its current status."]

type nonrec expression_status_list = expression_status list [@@ocaml.doc ""]

type nonrec dynamic_field_name_list = dynamic_field_name list [@@ocaml.doc ""]

type nonrec domain_id = string [@@ocaml.doc ""]

type nonrec ar_n = string [@@ocaml.doc ""]

type nonrec domain_status = {
  limits : limits option; [@ocaml.doc ""]
  search_instance_count : instance_count option;
      [@ocaml.doc "The number of search instances that are available to process search requests."]
  search_partition_count : partition_count option;
      [@ocaml.doc "The number of partitions across which the search index is spread."]
  search_instance_type : search_instance_type option;
      [@ocaml.doc "The instance type that is being used to process search requests."]
  processing : boolean_ option;
      [@ocaml.doc "True if processing is being done to activate the current domain configuration."]
  requires_index_documents : boolean_;
      [@ocaml.doc
        "True if [IndexDocuments] needs to be called to activate the current domain configuration."]
  search_service : service_endpoint option;
      [@ocaml.doc "The service endpoint for requesting search results from a search domain."]
  doc_service : service_endpoint option;
      [@ocaml.doc "The service endpoint for updating documents in a search domain."]
  deleted : boolean_ option;
      [@ocaml.doc
        "True if the search domain has been deleted. The system must clean up resources dedicated \
         to the search domain when [DeleteDomain] is called. Newly deleted search domains are \
         returned from [DescribeDomains] with a true value for IsDeleted for several minutes until \
         resource cleanup is complete."]
  created : boolean_ option;
      [@ocaml.doc
        "True if the search domain is created. It can take several minutes to initialize a domain \
         when [CreateDomain] is called. Newly created search domains are returned from \
         [DescribeDomains] with a false value for Created until domain creation is complete."]
  ar_n : ar_n option; [@ocaml.doc ""]
  domain_name : domain_name; [@ocaml.doc ""]
  domain_id : domain_id; [@ocaml.doc ""]
}
[@@ocaml.doc "The current status of the search domain."]

type nonrec domain_status_list = domain_status list [@@ocaml.doc ""]

type nonrec domain_name_list = domain_name list [@@ocaml.doc ""]

type nonrec describe_suggesters_response = {
  suggesters : suggester_status_list;
      [@ocaml.doc "The suggesters configured for the domain specified in the request."]
}
[@@ocaml.doc "The result of a [DescribeSuggesters] request."]

type nonrec describe_suggesters_request = {
  deployed : boolean_ option;
      [@ocaml.doc
        "Whether to display the deployed configuration ([true]) or include any pending changes \
         ([false]). Defaults to [false]."]
  suggester_names : standard_name_list option; [@ocaml.doc "The suggesters you want to describe."]
  domain_name : domain_name; [@ocaml.doc "The name of the domain you want to describe."]
}
[@@ocaml.doc
  "Container for the parameters to the [DescribeSuggester] operation. Specifies the name of the \
   domain you want to describe. To restrict the response to particular suggesters, specify the \
   names of the suggesters you want to describe. To show the active configuration and exclude any \
   pending changes, set the {!type-describe_suggesters_request.deployed} option to [true]."]

type nonrec describe_service_access_policies_response = {
  access_policies : access_policies_status;
      [@ocaml.doc "The access rules configured for the domain specified in the request."]
}
[@@ocaml.doc "The result of a [DescribeServiceAccessPolicies] request."]

type nonrec describe_service_access_policies_request = {
  deployed : boolean_ option;
      [@ocaml.doc
        "Whether to display the deployed configuration ([true]) or include any pending changes \
         ([false]). Defaults to [false]."]
  domain_name : domain_name; [@ocaml.doc "The name of the domain you want to describe."]
}
[@@ocaml.doc
  "Container for the parameters to the [DescribeServiceAccessPolicies] operation. Specifies the \
   name of the domain you want to describe. To show the active configuration and exclude any \
   pending changes, set the {!type-describe_service_access_policies_request.deployed} option to \
   [true]."]

type nonrec describe_scaling_parameters_response = {
  scaling_parameters : scaling_parameters_status; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The result of a [DescribeScalingParameters] request. Contains the scaling parameters configured \
   for the domain specified in the request."]

type nonrec describe_scaling_parameters_request = { domain_name : domain_name [@ocaml.doc ""] }
[@@ocaml.doc
  "Container for the parameters to the [DescribeScalingParameters] operation. Specifies the name \
   of the domain you want to describe."]

type nonrec describe_index_fields_response = {
  index_fields : index_field_status_list; [@ocaml.doc "The index fields configured for the domain."]
}
[@@ocaml.doc
  "The result of a [DescribeIndexFields] request. Contains the index fields configured for the \
   domain specified in the request."]

type nonrec describe_index_fields_request = {
  deployed : boolean_ option;
      [@ocaml.doc
        "Whether to display the deployed configuration ([true]) or include any pending changes \
         ([false]). Defaults to [false]."]
  field_names : dynamic_field_name_list option;
      [@ocaml.doc
        "A list of the index fields you want to describe. If not specified, information is \
         returned for all configured index fields."]
  domain_name : domain_name; [@ocaml.doc "The name of the domain you want to describe."]
}
[@@ocaml.doc
  "Container for the parameters to the [DescribeIndexFields] operation. Specifies the name of the \
   domain you want to describe. To restrict the response to particular index fields, specify the \
   names of the index fields you want to describe. To show the active configuration and exclude \
   any pending changes, set the {!type-describe_index_fields_request.deployed} option to [true]."]

type nonrec describe_expressions_response = {
  expressions : expression_status_list; [@ocaml.doc "The expressions configured for the domain."]
}
[@@ocaml.doc
  "The result of a [DescribeExpressions] request. Contains the expressions configured for the \
   domain specified in the request."]

type nonrec describe_expressions_request = {
  deployed : boolean_ option;
      [@ocaml.doc
        "Whether to display the deployed configuration ([true]) or include any pending changes \
         ([false]). Defaults to [false]."]
  expression_names : standard_name_list option;
      [@ocaml.doc
        "Limits the [DescribeExpressions] response to the specified expressions. If not specified, \
         all expressions are shown."]
  domain_name : domain_name; [@ocaml.doc "The name of the domain you want to describe."]
}
[@@ocaml.doc
  "Container for the parameters to the [DescribeDomains] operation. Specifies the name of the \
   domain you want to describe. To restrict the response to particular expressions, specify the \
   names of the expressions you want to describe. To show the active configuration and exclude any \
   pending changes, set the {!type-describe_expressions_request.deployed} option to [true]."]

type nonrec describe_domains_response = { domain_status_list : domain_status_list [@ocaml.doc ""] }
[@@ocaml.doc
  "The result of a [DescribeDomains] request. Contains the status of the domains specified in the \
   request or all domains owned by the account."]

type nonrec describe_domains_request = {
  domain_names : domain_name_list option;
      [@ocaml.doc "The names of the domains you want to include in the response."]
}
[@@ocaml.doc
  "Container for the parameters to the [DescribeDomains] operation. By default shows the status of \
   all domains. To restrict the response to particular domains, specify the names of the domains \
   you want to describe."]

type nonrec describe_domain_endpoint_options_response = {
  domain_endpoint_options : domain_endpoint_options_status option;
      [@ocaml.doc "The status and configuration of a search domain's endpoint options."]
}
[@@ocaml.doc
  "The result of a [DescribeDomainEndpointOptions] request. Contains the status and configuration \
   of a search domain's endpoint options."]

type nonrec describe_domain_endpoint_options_request = {
  deployed : boolean_ option;
      [@ocaml.doc
        "Whether to retrieve the latest configuration (which might be in a Processing state) or \
         the current, active configuration. Defaults to [false]."]
  domain_name : domain_name; [@ocaml.doc "A string that represents the name of a domain."]
}
[@@ocaml.doc
  "Container for the parameters to the [DescribeDomainEndpointOptions] operation. Specify the name \
   of the domain you want to describe. To show the active configuration and exclude any pending \
   changes, set the Deployed option to [true]."]

type nonrec describe_availability_options_response = {
  availability_options : availability_options_status option;
      [@ocaml.doc
        "The availability options configured for the domain. Indicates whether Multi-AZ is enabled \
         for the domain."]
}
[@@ocaml.doc
  "The result of a [DescribeAvailabilityOptions] request. Indicates whether or not the Multi-AZ \
   option is enabled for the domain specified in the request."]

type nonrec describe_availability_options_request = {
  deployed : boolean_ option;
      [@ocaml.doc
        "Whether to display the deployed configuration ([true]) or include any pending changes \
         ([false]). Defaults to [false]."]
  domain_name : domain_name; [@ocaml.doc "The name of the domain you want to describe."]
}
[@@ocaml.doc
  "Container for the parameters to the [DescribeAvailabilityOptions] operation. Specifies the name \
   of the domain you want to describe. To show the active configuration and exclude any pending \
   changes, set the Deployed option to [true]."]

type nonrec analysis_scheme_language =
  | Zh_Hant [@ocaml.doc ""]
  | Zh_Hans [@ocaml.doc ""]
  | Tr [@ocaml.doc ""]
  | Th [@ocaml.doc ""]
  | Sv [@ocaml.doc ""]
  | Ru [@ocaml.doc ""]
  | Ro [@ocaml.doc ""]
  | Pt [@ocaml.doc ""]
  | No [@ocaml.doc ""]
  | Nl [@ocaml.doc ""]
  | Mul [@ocaml.doc ""]
  | Lv [@ocaml.doc ""]
  | Ko [@ocaml.doc ""]
  | Ja [@ocaml.doc ""]
  | It [@ocaml.doc ""]
  | Id [@ocaml.doc ""]
  | Hy [@ocaml.doc ""]
  | Hu [@ocaml.doc ""]
  | Hi [@ocaml.doc ""]
  | He [@ocaml.doc ""]
  | Gl [@ocaml.doc ""]
  | Ga [@ocaml.doc ""]
  | Fr [@ocaml.doc ""]
  | Fi [@ocaml.doc ""]
  | Fa [@ocaml.doc ""]
  | Eu [@ocaml.doc ""]
  | Es [@ocaml.doc ""]
  | En [@ocaml.doc ""]
  | El [@ocaml.doc ""]
  | De [@ocaml.doc ""]
  | Da [@ocaml.doc ""]
  | Cs [@ocaml.doc ""]
  | Ca [@ocaml.doc ""]
  | Bg [@ocaml.doc ""]
  | Ar [@ocaml.doc ""]
[@@ocaml.doc
  "An {{: http://tools.ietf.org/html/rfc4646 }IETF RFC 4646} language code or [mul] for multiple \
   languages."]

type nonrec algorithmic_stemming =
  | Full [@ocaml.doc ""]
  | Light [@ocaml.doc ""]
  | Minimal [@ocaml.doc ""]
  | None_ [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec analysis_options = {
  algorithmic_stemming : algorithmic_stemming option;
      [@ocaml.doc
        "The level of algorithmic stemming to perform: [none], [minimal], [light], or [full]. The \
         available levels vary depending on the language. For more information, see {{: \
         http://docs.aws.amazon.com/cloudsearch/latest/developerguide/text-processing.html#text-processing-settings \
         }Language Specific Text Processing Settings} in the {i Amazon CloudSearch Developer \
         Guide}"]
  japanese_tokenization_dictionary : string_ option;
      [@ocaml.doc
        "A JSON array that contains a collection of terms, tokens, readings and part of speech for \
         Japanese Tokenizaiton. The Japanese tokenization dictionary enables you to override the \
         default tokenization for selected terms. This is only valid for Japanese language fields."]
  stemming_dictionary : string_ option;
      [@ocaml.doc
        "A JSON object that contains a collection of string:value pairs that each map a term to \
         its stem. For example, [{\"term1\": \"stem1\", \"term2\": \"stem2\", \"term3\": \
         \"stem3\"}]. The stemming dictionary is applied in addition to any algorithmic stemming. \
         This enables you to override the results of the algorithmic stemming to correct specific \
         cases of overstemming or understemming. The maximum size of a stemming dictionary is 500 \
         KB."]
  stopwords : string_ option;
      [@ocaml.doc
        "A JSON array of terms to ignore during indexing and searching. For example, [\\[\"a\", \
         \"an\", \"the\", \"of\"\\]]. The stopwords dictionary must explicitly list each word you \
         want to ignore. Wildcards and regular expressions are not supported."]
  synonyms : string_ option;
      [@ocaml.doc
        "A JSON object that defines synonym groups and aliases. A synonym group is an array of \
         arrays, where each sub-array is a group of terms where each term in the group is \
         considered a synonym of every other term in the group. The aliases value is an object \
         that contains a collection of string:value pairs where the string specifies a term and \
         the array of values specifies each of the aliases for that term. An alias is considered a \
         synonym of the specified term, but the term is not considered a synonym of the alias. For \
         more information about specifying synonyms, see {{: \
         http://docs.aws.amazon.com/cloudsearch/latest/developerguide/configuring-analysis-schemes.html#synonyms \
         }Synonyms} in the {i Amazon CloudSearch Developer Guide}."]
}
[@@ocaml.doc
  "Synonyms, stopwords, and stemming options for an analysis scheme. Includes tokenization \
   dictionary for Japanese."]

type nonrec analysis_scheme = {
  analysis_options : analysis_options option; [@ocaml.doc ""]
  analysis_scheme_language : analysis_scheme_language; [@ocaml.doc ""]
  analysis_scheme_name : standard_name; [@ocaml.doc ""]
}
[@@ocaml.doc
  "Configuration information for an analysis scheme. Each analysis scheme has a unique name and \
   specifies the language of the text to be processed. The following options can be configured for \
   an analysis scheme: [Synonyms], [Stopwords], [StemmingDictionary], \
   [JapaneseTokenizationDictionary] and {!type-algorithmic_stemming}."]

type nonrec analysis_scheme_status = {
  status : option_status; [@ocaml.doc ""]
  options : analysis_scheme; [@ocaml.doc ""]
}
[@@ocaml.doc "The status and configuration of an {!type-analysis_scheme}."]

type nonrec analysis_scheme_status_list = analysis_scheme_status list [@@ocaml.doc ""]

type nonrec describe_analysis_schemes_response = {
  analysis_schemes : analysis_scheme_status_list; [@ocaml.doc "The analysis scheme descriptions."]
}
[@@ocaml.doc
  "The result of a [DescribeAnalysisSchemes] request. Contains the analysis schemes configured for \
   the domain specified in the request."]

type nonrec describe_analysis_schemes_request = {
  deployed : boolean_ option;
      [@ocaml.doc
        "Whether to display the deployed configuration ([true]) or include any pending changes \
         ([false]). Defaults to [false]."]
  analysis_scheme_names : standard_name_list option;
      [@ocaml.doc "The analysis schemes you want to describe."]
  domain_name : domain_name; [@ocaml.doc "The name of the domain you want to describe."]
}
[@@ocaml.doc
  "Container for the parameters to the [DescribeAnalysisSchemes] operation. Specifies the name of \
   the domain you want to describe. To limit the response to particular analysis schemes, specify \
   the names of the analysis schemes you want to describe. To show the active configuration and \
   exclude any pending changes, set the {!type-describe_analysis_schemes_request.deployed} option \
   to [true]."]

type nonrec delete_suggester_response = {
  suggester : suggester_status; [@ocaml.doc "The status of the suggester being deleted."]
}
[@@ocaml.doc
  "The result of a [DeleteSuggester] request. Contains the status of the deleted suggester."]

type nonrec delete_suggester_request = {
  suggester_name : standard_name;
      [@ocaml.doc "Specifies the name of the suggester you want to delete."]
  domain_name : domain_name; [@ocaml.doc ""]
}
[@@ocaml.doc
  "Container for the parameters to the [DeleteSuggester] operation. Specifies the name of the \
   domain you want to update and name of the suggester you want to delete."]

type nonrec delete_index_field_response = {
  index_field : index_field_status; [@ocaml.doc "The status of the index field being deleted."]
}
[@@ocaml.doc "The result of a [DeleteIndexField] request."]

type nonrec delete_index_field_request = {
  index_field_name : dynamic_field_name;
      [@ocaml.doc
        "The name of the index field your want to remove from the domain's indexing options."]
  domain_name : domain_name; [@ocaml.doc ""]
}
[@@ocaml.doc
  "Container for the parameters to the [DeleteIndexField] operation. Specifies the name of the \
   domain you want to update and the name of the index field you want to delete."]

type nonrec delete_expression_response = {
  expression : expression_status; [@ocaml.doc "The status of the expression being deleted."]
}
[@@ocaml.doc "The result of a [DeleteExpression] request. Specifies the expression being deleted."]

type nonrec delete_expression_request = {
  expression_name : standard_name; [@ocaml.doc "The name of the {!type-expression} to delete."]
  domain_name : domain_name; [@ocaml.doc ""]
}
[@@ocaml.doc
  "Container for the parameters to the [DeleteExpression] operation. Specifies the name of the \
   domain you want to update and the name of the expression you want to delete."]

type nonrec delete_domain_response = { domain_status : domain_status option [@ocaml.doc ""] }
[@@ocaml.doc
  "The result of a [DeleteDomain] request. Contains the status of a newly deleted domain, or no \
   status if the domain has already been completely deleted."]

type nonrec delete_domain_request = {
  domain_name : domain_name; [@ocaml.doc "The name of the domain you want to permanently delete."]
}
[@@ocaml.doc
  "Container for the parameters to the [DeleteDomain] operation. Specifies the name of the domain \
   you want to delete."]

type nonrec delete_analysis_scheme_response = {
  analysis_scheme : analysis_scheme_status;
      [@ocaml.doc "The status of the analysis scheme being deleted."]
}
[@@ocaml.doc
  "The result of a [DeleteAnalysisScheme] request. Contains the status of the deleted analysis \
   scheme."]

type nonrec delete_analysis_scheme_request = {
  analysis_scheme_name : standard_name;
      [@ocaml.doc "The name of the analysis scheme you want to delete."]
  domain_name : domain_name; [@ocaml.doc ""]
}
[@@ocaml.doc
  "Container for the parameters to the [DeleteAnalysisScheme] operation. Specifies the name of the \
   domain you want to update and the analysis scheme you want to delete."]

type nonrec define_suggester_response = { suggester : suggester_status [@ocaml.doc ""] }
[@@ocaml.doc
  "The result of a [DefineSuggester] request. Contains the status of the newly-configured \
   suggester."]

type nonrec define_suggester_request = {
  suggester : suggester; [@ocaml.doc ""]
  domain_name : domain_name; [@ocaml.doc ""]
}
[@@ocaml.doc
  "Container for the parameters to the [DefineSuggester] operation. Specifies the name of the \
   domain you want to update and the suggester configuration."]

type nonrec define_index_field_response = { index_field : index_field_status [@ocaml.doc ""] }
[@@ocaml.doc
  "The result of a [DefineIndexField] request. Contains the status of the newly-configured index \
   field."]

type nonrec define_index_field_request = {
  index_field : index_field; [@ocaml.doc "The index field and field options you want to configure."]
  domain_name : domain_name; [@ocaml.doc ""]
}
[@@ocaml.doc
  "Container for the parameters to the [DefineIndexField] operation. Specifies the name of the \
   domain you want to update and the index field configuration."]

type nonrec define_expression_response = { expression : expression_status [@ocaml.doc ""] }
[@@ocaml.doc
  "The result of a [DefineExpression] request. Contains the status of the newly-configured \
   expression."]

type nonrec define_expression_request = {
  expression : expression; [@ocaml.doc ""]
  domain_name : domain_name; [@ocaml.doc ""]
}
[@@ocaml.doc
  "Container for the parameters to the [DefineExpression] operation. Specifies the name of the \
   domain you want to update and the expression you want to configure."]

type nonrec define_analysis_scheme_response = {
  analysis_scheme : analysis_scheme_status; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The result of a [DefineAnalysisScheme] request. Contains the status of the newly-configured \
   analysis scheme."]

type nonrec define_analysis_scheme_request = {
  analysis_scheme : analysis_scheme; [@ocaml.doc ""]
  domain_name : domain_name; [@ocaml.doc ""]
}
[@@ocaml.doc
  "Container for the parameters to the [DefineAnalysisScheme] operation. Specifies the name of the \
   domain you want to update and the analysis scheme configuration."]

type nonrec create_domain_response = { domain_status : domain_status option [@ocaml.doc ""] }
[@@ocaml.doc
  "The result of a {!type-create_domain_request}. Contains the status of a newly created domain."]

type nonrec create_domain_request = {
  domain_name : domain_name;
      [@ocaml.doc
        "A name for the domain you are creating. Allowed characters are a-z (lower-case letters), \
         0-9, and hyphen (-). Domain names must start with a letter or number and be at least 3 \
         and no more than 28 characters long."]
}
[@@ocaml.doc
  "Container for the parameters to the [CreateDomain] operation. Specifies a name for the new \
   search domain."]

type nonrec build_suggesters_response = { field_names : field_name_list option [@ocaml.doc ""] }
[@@ocaml.doc
  "The result of a [BuildSuggester] request. Contains a list of the fields used for suggestions."]

type nonrec build_suggesters_request = { domain_name : domain_name [@ocaml.doc ""] }
[@@ocaml.doc
  "Container for the parameters to the [BuildSuggester] operation. Specifies the name of the \
   domain you want to update."]
