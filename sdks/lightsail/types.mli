type nonrec timestamp = Smaws_Lib.CoreTypes.Timestamp.t [@@ocaml.doc ""]

type nonrec string_ = string [@@ocaml.doc ""]

type nonrec non_empty_string = string [@@ocaml.doc ""]

type nonrec resource_name = string [@@ocaml.doc ""]

type nonrec setup_domain_name = string [@@ocaml.doc ""]

type nonrec setup_domain_name_list = setup_domain_name list [@@ocaml.doc ""]

type nonrec certificate_provider = LetsEncrypt [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec setup_request = {
  certificate_provider : certificate_provider option;
      [@ocaml.doc "The Certificate Authority (CA) that issues the SSL/TLS certificate."]
  domain_names : setup_domain_name_list option;
      [@ocaml.doc "The name of the domain and subdomains that the SSL/TLS certificate secures."]
  instance_name : resource_name option; [@ocaml.doc "The name of the Lightsail instance."]
}
[@@ocaml.doc
  "Returns information that was submitted during the [SetupInstanceHttps] request. Email \
   information is redacted for privacy."]

type nonrec iso_date = Smaws_Lib.CoreTypes.Timestamp.t [@@ocaml.doc ""]

type nonrec region_name =
  | SA_EAST_1 [@ocaml.doc ""]
  | AP_SOUTHEAST_5 [@ocaml.doc ""]
  | AP_SOUTHEAST_3 [@ocaml.doc ""]
  | AP_NORTHEAST_2 [@ocaml.doc ""]
  | AP_NORTHEAST_1 [@ocaml.doc ""]
  | AP_SOUTHEAST_2 [@ocaml.doc ""]
  | AP_SOUTHEAST_1 [@ocaml.doc ""]
  | AP_SOUTH_1 [@ocaml.doc ""]
  | AP_EAST_1 [@ocaml.doc ""]
  | CA_CENTRAL_1 [@ocaml.doc ""]
  | EU_SOUTH_2 [@ocaml.doc ""]
  | EU_NORTH_1 [@ocaml.doc ""]
  | EU_CENTRAL_1 [@ocaml.doc ""]
  | EU_WEST_3 [@ocaml.doc ""]
  | EU_WEST_2 [@ocaml.doc ""]
  | EU_WEST_1 [@ocaml.doc ""]
  | US_WEST_2 [@ocaml.doc ""]
  | US_WEST_1 [@ocaml.doc ""]
  | US_EAST_2 [@ocaml.doc ""]
  | US_EAST_1 [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec resource_location = {
  region_name : region_name option; [@ocaml.doc "The Amazon Web Services Region name."]
  availability_zone : string_ option;
      [@ocaml.doc "The Availability Zone. Follows the format [us-east-2a] (case-sensitive)."]
}
[@@ocaml.doc "Describes the resource location."]

type nonrec resource_type =
  | Bucket [@ocaml.doc ""]
  | Certificate [@ocaml.doc ""]
  | Distribution [@ocaml.doc ""]
  | ContactMethod [@ocaml.doc ""]
  | Alarm [@ocaml.doc ""]
  | CloudFormationStackRecord [@ocaml.doc ""]
  | ExportSnapshotRecord [@ocaml.doc ""]
  | RelationalDatabaseSnapshot [@ocaml.doc ""]
  | RelationalDatabase [@ocaml.doc ""]
  | DiskSnapshot [@ocaml.doc ""]
  | Disk [@ocaml.doc ""]
  | LoadBalancerTlsCertificate [@ocaml.doc ""]
  | LoadBalancer [@ocaml.doc ""]
  | PeeredVpc [@ocaml.doc ""]
  | Domain [@ocaml.doc ""]
  | InstanceSnapshot [@ocaml.doc ""]
  | KeyPair [@ocaml.doc ""]
  | StaticIp [@ocaml.doc ""]
  | Instance [@ocaml.doc ""]
  | ContainerService [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec setup_history_resource = {
  resource_type : resource_type option;
      [@ocaml.doc "The Lightsail resource type. For example, {!type-instance}."]
  location : resource_location option; [@ocaml.doc ""]
  created_at : iso_date option; [@ocaml.doc "The timestamp for when the resource was created."]
  arn : non_empty_string option;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the Lightsail resource."]
  name : resource_name option; [@ocaml.doc "The name of the Lightsail resource."]
}
[@@ocaml.doc "The Lightsail resource that {!type-setup_history} was ran on."]

type nonrec setup_status =
  | InProgress [@ocaml.doc ""]
  | Failed [@ocaml.doc ""]
  | Succeeded [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec setup_execution_details = {
  version : string_ option; [@ocaml.doc "The current version of the script.."]
  standard_output : string_ option; [@ocaml.doc "The text written by the command to stdout."]
  standard_error : string_ option; [@ocaml.doc "The text written by the command to stderr."]
  status : setup_status option; [@ocaml.doc "The status of the [SetupInstanceHttps] request."]
  name : non_empty_string option; [@ocaml.doc "The name of the target resource."]
  date_time : iso_date option; [@ocaml.doc "The timestamp for when the request was run."]
  command : string_ option; [@ocaml.doc "The command that was executed."]
}
[@@ocaml.doc "Returns details about the commands that were run."]

type nonrec setup_execution_details_list = setup_execution_details list [@@ocaml.doc ""]

type nonrec setup_history = {
  status : setup_status option; [@ocaml.doc "The status of the request."]
  execution_details : setup_execution_details_list option;
      [@ocaml.doc "Describes the full details of the request."]
  resource : setup_history_resource option; [@ocaml.doc "The target resource name for the request."]
  request : setup_request option; [@ocaml.doc "Information about the specified request."]
  operation_id : non_empty_string option;
      [@ocaml.doc "A GUID that's used to identify the operation."]
}
[@@ocaml.doc
  "Returns a list of the commands that were ran on the target resource.\n\n\
  \ The status of each command is also returned."]

type nonrec setup_history_list = setup_history list [@@ocaml.doc ""]

type nonrec long = Smaws_Lib.CoreTypes.Int64.t [@@ocaml.doc ""]

type nonrec integer = int [@@ocaml.doc ""]

type nonrec float_ = float [@@ocaml.doc ""]

type nonrec double = float [@@ocaml.doc ""]

type nonrec boolean_ = bool [@@ocaml.doc ""]

type nonrec viewer_minimum_tls_protocol_version_enum =
  | TLSv12_2021 [@ocaml.doc ""]
  | TLSv12_2019 [@ocaml.doc ""]
  | TLSv12_2018 [@ocaml.doc ""]
  | TLSv11_2016 [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec operation_type =
  | SetupInstanceHttps [@ocaml.doc ""]
  | StopGUISession [@ocaml.doc ""]
  | StartGUISession [@ocaml.doc ""]
  | UpdateInstanceMetadataOptions [@ocaml.doc ""]
  | SetResourceAccessForBucket [@ocaml.doc ""]
  | UpdateBucket [@ocaml.doc ""]
  | UpdateBucketBundle [@ocaml.doc ""]
  | DeleteBucketAccessKey [@ocaml.doc ""]
  | CreateBucketAccessKey [@ocaml.doc ""]
  | DeleteBucket [@ocaml.doc ""]
  | CreateBucket [@ocaml.doc ""]
  | DeleteContainerImage [@ocaml.doc ""]
  | RegisterContainerImage [@ocaml.doc ""]
  | CreateContainerServiceRegistryLogin [@ocaml.doc ""]
  | CreateContainerServiceDeployment [@ocaml.doc ""]
  | DeleteContainerService [@ocaml.doc ""]
  | UpdateContainerService [@ocaml.doc ""]
  | CreateContainerService [@ocaml.doc ""]
  | DeleteCertificate [@ocaml.doc ""]
  | CreateCertificate [@ocaml.doc ""]
  | SetIpAddressType [@ocaml.doc ""]
  | UpdateDistributionBundle [@ocaml.doc ""]
  | DetachCertificateFromDistribution [@ocaml.doc ""]
  | AttachCertificateToDistribution [@ocaml.doc ""]
  | ResetDistributionCache [@ocaml.doc ""]
  | DeleteDistribution [@ocaml.doc ""]
  | UpdateDistribution [@ocaml.doc ""]
  | CreateDistribution [@ocaml.doc ""]
  | DeleteContactMethod [@ocaml.doc ""]
  | SendContactMethodVerification [@ocaml.doc ""]
  | GetContactMethods [@ocaml.doc ""]
  | CreateContactMethod [@ocaml.doc ""]
  | TestAlarm [@ocaml.doc ""]
  | DeleteAlarm [@ocaml.doc ""]
  | GetAlarms [@ocaml.doc ""]
  | PutAlarm [@ocaml.doc ""]
  | DisableAddOn [@ocaml.doc ""]
  | EnableAddOn [@ocaml.doc ""]
  | StopRelationalDatabase [@ocaml.doc ""]
  | RebootRelationalDatabase [@ocaml.doc ""]
  | StartRelationalDatabase [@ocaml.doc ""]
  | UpdateRelationalDatabaseParameters [@ocaml.doc ""]
  | DeleteRelationalDatabaseSnapshot [@ocaml.doc ""]
  | CreateRelationalDatabaseSnapshot [@ocaml.doc ""]
  | CreateRelationalDatabaseFromSnapshot [@ocaml.doc ""]
  | DeleteRelationalDatabase [@ocaml.doc ""]
  | UpdateRelationalDatabase [@ocaml.doc ""]
  | CreateRelationalDatabase [@ocaml.doc ""]
  | CreateDiskFromSnapshot [@ocaml.doc ""]
  | DeleteDiskSnapshot [@ocaml.doc ""]
  | CreateDiskSnapshot [@ocaml.doc ""]
  | DetachDisk [@ocaml.doc ""]
  | AttachDisk [@ocaml.doc ""]
  | DeleteDisk [@ocaml.doc ""]
  | CreateDisk [@ocaml.doc ""]
  | AttachLoadBalancerTlsCertificate [@ocaml.doc ""]
  | DeleteLoadBalancerTlsCertificate [@ocaml.doc ""]
  | CreateLoadBalancerTlsCertificate [@ocaml.doc ""]
  | UpdateLoadBalancerAttribute [@ocaml.doc ""]
  | DetachInstancesFromLoadBalancer [@ocaml.doc ""]
  | AttachInstancesToLoadBalancer [@ocaml.doc ""]
  | DeleteLoadBalancer [@ocaml.doc ""]
  | CreateLoadBalancer [@ocaml.doc ""]
  | CreateInstancesFromSnapshot [@ocaml.doc ""]
  | DeleteInstanceSnapshot [@ocaml.doc ""]
  | CreateInstanceSnapshot [@ocaml.doc ""]
  | DeleteDomain [@ocaml.doc ""]
  | CreateDomain [@ocaml.doc ""]
  | DeleteDomainEntry [@ocaml.doc ""]
  | UpdateDomainEntry [@ocaml.doc ""]
  | DetachStaticIp [@ocaml.doc ""]
  | AttachStaticIp [@ocaml.doc ""]
  | ReleaseStaticIp [@ocaml.doc ""]
  | AllocateStaticIp [@ocaml.doc ""]
  | CloseInstancePublicPorts [@ocaml.doc ""]
  | PutInstancePublicPorts [@ocaml.doc ""]
  | OpenInstancePublicPorts [@ocaml.doc ""]
  | RebootInstance [@ocaml.doc ""]
  | StartInstance [@ocaml.doc ""]
  | StopInstance [@ocaml.doc ""]
  | CreateInstance [@ocaml.doc ""]
  | DeleteInstance [@ocaml.doc ""]
  | DeleteKnownHostKeys [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec operation_status =
  | Succeeded [@ocaml.doc ""]
  | Completed [@ocaml.doc ""]
  | Failed [@ocaml.doc ""]
  | Started [@ocaml.doc ""]
  | NotStarted [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec operation = {
  error_details : string_ option; [@ocaml.doc "The error details."]
  error_code : string_ option; [@ocaml.doc "The error code."]
  status_changed_at : iso_date option;
      [@ocaml.doc "The timestamp when the status was changed ([1479816991.349])."]
  status : operation_status option; [@ocaml.doc "The status of the operation."]
  operation_type : operation_type option; [@ocaml.doc "The type of operation."]
  operation_details : string_ option;
      [@ocaml.doc "Details about the operation ([Debian-1GB-Ohio-1])."]
  is_terminal : boolean_ option;
      [@ocaml.doc "A Boolean value indicating whether the operation is terminal."]
  location : resource_location option;
      [@ocaml.doc "The Amazon Web Services Region and Availability Zone."]
  created_at : iso_date option;
      [@ocaml.doc "The timestamp when the operation was initialized ([1479816991.349])."]
  resource_type : resource_type option; [@ocaml.doc "The resource type."]
  resource_name : resource_name option; [@ocaml.doc "The resource name."]
  id : non_empty_string option; [@ocaml.doc "The ID of the operation."]
}
[@@ocaml.doc "Describes the API operation."]

type nonrec operation_list = operation list [@@ocaml.doc ""]

type nonrec update_relational_database_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec sensitive_string = string [@@ocaml.doc ""]

type nonrec update_relational_database_request = {
  relational_database_blueprint_id : string_ option;
      [@ocaml.doc
        "This parameter is used to update the major version of the database. Enter the \
         [blueprintId] for the major version that you want to update to.\n\n\
        \ Use the {{: \
         https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_GetRelationalDatabaseBlueprints.html \
         }GetRelationalDatabaseBlueprints} action to get a list of available blueprint IDs."]
  ca_certificate_identifier : string_ option;
      [@ocaml.doc "Indicates the certificate that needs to be associated with the database."]
  apply_immediately : boolean_ option;
      [@ocaml.doc
        "When [true], applies changes immediately. When [false], applies changes during the \
         preferred maintenance window. Some changes may cause an outage.\n\n\
        \ Default: [false]"]
  publicly_accessible : boolean_ option;
      [@ocaml.doc
        "Specifies the accessibility options for your database. A value of [true] specifies a \
         database that is available to resources outside of your Lightsail account. A value of \
         [false] specifies a database that is available only to your Lightsail resources in the \
         same region as your database."]
  disable_backup_retention : boolean_ option;
      [@ocaml.doc
        "When [true], disables automated backup retention for your database.\n\n\
        \ Disabling backup retention deletes all automated database backups. Before disabling \
         this, you may want to create a snapshot of your database using the [create relational \
         database snapshot] operation.\n\n\
        \ Updates are applied during the next maintenance window because this can result in an \
         outage."]
  enable_backup_retention : boolean_ option;
      [@ocaml.doc
        "When [true], enables automated backup retention for your database.\n\n\
        \ Updates are applied during the next maintenance window because this can result in an \
         outage."]
  preferred_maintenance_window : string_ option;
      [@ocaml.doc
        "The weekly time range during which system maintenance can occur on your database.\n\n\
        \ The default is a 30-minute window selected at random from an 8-hour block of time for \
         each Amazon Web Services Region, occurring on a random day of the week.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be in the [ddd:hh24:mi-ddd:hh24:mi] format.} {- Valid days: Mon, Tue, Wed, \
         Thu, Fri, Sat, Sun.} {- Must be at least 30 minutes.} {- Specified in Coordinated \
         Universal Time (UTC).} {- Example: [Tue:17:00-Tue:17:30]}}"]
  preferred_backup_window : string_ option;
      [@ocaml.doc
        "The daily time range during which automated backups are created for your database if \
         automated backups are enabled.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be in the [hh24:mi-hh24:mi] format.\n\n\
        \ Example: [16:00-16:30]} {- Specified in Coordinated Universal Time (UTC).} {- Must not \
         conflict with the preferred maintenance window.} {- Must be at least 30 minutes.}}"]
  rotate_master_user_password : boolean_ option;
      [@ocaml.doc
        "When [true], the master user password is changed to a new strong password generated by \
         Lightsail.\n\n\
        \ Use the [get relational database master user password] operation to get the new password."]
  master_user_password : sensitive_string option;
      [@ocaml.doc
        "The password for the master user. The password can include any printable ASCII character \
         except \"/\", \"\"\", or \"\\@\".\n\n\
        \ My{b SQL} \n\n\
        \ Constraints: Must contain from 8 to 41 characters.\n\n\
        \  {b PostgreSQL} \n\n\
        \ Constraints: Must contain from 8 to 128 characters."]
  relational_database_name : resource_name;
      [@ocaml.doc "The name of your Lightsail database resource to update."]
}
[@@ocaml.doc ""]

type nonrec update_relational_database_parameters_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec relational_database_parameter = {
  parameter_value : string_ option; [@ocaml.doc "Specifies the value of the parameter."]
  parameter_name : string_ option; [@ocaml.doc "Specifies the name of the parameter."]
  is_modifiable : boolean_ option;
      [@ocaml.doc "A Boolean value indicating whether the parameter can be modified."]
  description : string_ option; [@ocaml.doc "Provides a description of the parameter."]
  data_type : string_ option; [@ocaml.doc "Specifies the valid data type for the parameter."]
  apply_type : string_ option; [@ocaml.doc "Specifies the engine-specific parameter type."]
  apply_method : string_ option;
      [@ocaml.doc
        "Indicates when parameter updates are applied.\n\n Can be [immediate] or [pending-reboot]."]
  allowed_values : string_ option;
      [@ocaml.doc "Specifies the valid range of values for the parameter."]
}
[@@ocaml.doc "Describes the parameters of a database."]

type nonrec relational_database_parameter_list = relational_database_parameter list [@@ocaml.doc ""]

type nonrec update_relational_database_parameters_request = {
  parameters : relational_database_parameter_list; [@ocaml.doc "The database parameters to update."]
  relational_database_name : resource_name;
      [@ocaml.doc "The name of your database for which to update parameters."]
}
[@@ocaml.doc ""]

type nonrec unauthenticated_exception = {
  tip : string_ option; [@ocaml.doc ""]
  message : string_ option; [@ocaml.doc ""]
  docs : string_ option; [@ocaml.doc ""]
  code : string_ option; [@ocaml.doc ""]
}
[@@ocaml.doc "Lightsail throws this exception when the user has not been authenticated."]

type nonrec service_exception = {
  tip : string_ option; [@ocaml.doc ""]
  message : string_ option; [@ocaml.doc ""]
  docs : string_ option; [@ocaml.doc ""]
  code : string_ option; [@ocaml.doc ""]
}
[@@ocaml.doc "A general service exception."]

type nonrec region_setup_in_progress_exception = {
  tip : string_ option;
      [@ocaml.doc
        "Opt-in Regions typically take a few minutes to finish setting up before you can work with \
         them. Wait a few minutes and try again."]
  message : string_ option; [@ocaml.doc ""]
  docs : string_ option;
      [@ocaml.doc
        "{{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/understanding-regions-and-availability-zones-in-amazon-lightsail.html \
         }Regions and Availability Zones for Lightsail}"]
  code : string_ option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "Lightsail throws this exception when an operation is performed on resources in an opt-in Region \
   that is currently being set up."]

type nonrec operation_failure_exception = {
  tip : string_ option; [@ocaml.doc ""]
  message : string_ option; [@ocaml.doc ""]
  docs : string_ option; [@ocaml.doc ""]
  code : string_ option; [@ocaml.doc ""]
}
[@@ocaml.doc "Lightsail throws this exception when an operation fails to execute."]

type nonrec not_found_exception = {
  tip : string_ option; [@ocaml.doc ""]
  message : string_ option; [@ocaml.doc ""]
  docs : string_ option; [@ocaml.doc ""]
  code : string_ option; [@ocaml.doc ""]
}
[@@ocaml.doc "Lightsail throws this exception when it cannot find a resource."]

type nonrec invalid_input_exception = {
  tip : string_ option; [@ocaml.doc ""]
  message : string_ option; [@ocaml.doc ""]
  docs : string_ option; [@ocaml.doc ""]
  code : string_ option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "Lightsail throws this exception when user input does not conform to the validation rules of an \
   input field.\n\n\
  \  Domain and distribution APIs are only available in the N. Virginia ([us-east-1]) Amazon Web \
   Services Region. Please set your Amazon Web Services Region configuration to [us-east-1] to \
   create, view, or edit these resources."]

type nonrec account_setup_in_progress_exception = {
  tip : string_ option; [@ocaml.doc ""]
  message : string_ option; [@ocaml.doc ""]
  docs : string_ option; [@ocaml.doc ""]
  code : string_ option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "Lightsail throws this exception when an account is still in the setup in progress state."]

type nonrec access_denied_exception = {
  tip : string_ option; [@ocaml.doc ""]
  message : string_ option; [@ocaml.doc ""]
  docs : string_ option; [@ocaml.doc ""]
  code : string_ option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "Lightsail throws this exception when the user cannot be authenticated or uses invalid \
   credentials to access a resource."]

type nonrec update_load_balancer_attribute_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec load_balancer_attribute_name =
  | TlsPolicyName [@ocaml.doc ""]
  | HttpsRedirectionEnabled [@ocaml.doc ""]
  | SessionStickiness_LB_CookieDurationSeconds [@ocaml.doc ""]
  | SessionStickinessEnabled [@ocaml.doc ""]
  | HealthCheckPath [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec string_max256 = string [@@ocaml.doc ""]

type nonrec update_load_balancer_attribute_request = {
  attribute_value : string_max256;
      [@ocaml.doc
        "The value that you want to specify for the attribute name.\n\n\
        \ The following values are supported depending on what you specify for the \
         {!type-update_load_balancer_attribute_request.attribute_name} request parameter:\n\n\
        \ \n\
         {ul {- If you specify [HealthCheckPath] for the \
         {!type-update_load_balancer_attribute_request.attribute_name} request parameter, then the \
         {!type-update_load_balancer_attribute_request.attribute_value} request parameter must be \
         the path to ping on the target (for example, [/weather/us/wa/seattle]).} {- If you \
         specify [SessionStickinessEnabled] for the \
         {!type-update_load_balancer_attribute_request.attribute_name} request parameter, then the \
         {!type-update_load_balancer_attribute_request.attribute_value} request parameter must be \
         [true] to activate session stickiness or [false] to deactivate session stickiness.} {- If \
         you specify [SessionStickiness_LB_CookieDurationSeconds] for the \
         {!type-update_load_balancer_attribute_request.attribute_name} request parameter, then the \
         {!type-update_load_balancer_attribute_request.attribute_value} request parameter must be \
         an interger that represents the cookie duration in seconds.} {- If you specify \
         [HttpsRedirectionEnabled] for the \
         {!type-update_load_balancer_attribute_request.attribute_name} request parameter, then the \
         {!type-update_load_balancer_attribute_request.attribute_value} request parameter must be \
         [true] to activate HTTP to HTTPS redirection or [false] to deactivate HTTP to HTTPS \
         redirection.} {- If you specify [TlsPolicyName] for the \
         {!type-update_load_balancer_attribute_request.attribute_name} request parameter, then the \
         {!type-update_load_balancer_attribute_request.attribute_value} request parameter must be \
         the name of the TLS policy.\n\n\
        \ Use the {{: \
         https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_GetLoadBalancerTlsPolicies.html \
         }GetLoadBalancerTlsPolicies} action to get a list of TLS policy names that you can \
         specify.}}"]
  attribute_name : load_balancer_attribute_name;
      [@ocaml.doc "The name of the attribute you want to update."]
  load_balancer_name : resource_name;
      [@ocaml.doc "The name of the load balancer that you want to modify ([my-load-balancer]."]
}
[@@ocaml.doc ""]

type nonrec update_instance_metadata_options_result = {
  operation : operation option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec http_tokens = Required [@ocaml.doc ""] | Optional [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec http_endpoint = Enabled [@ocaml.doc ""] | Disabled [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec http_protocol_ipv6 = Enabled [@ocaml.doc ""] | Disabled [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec update_instance_metadata_options_request = {
  http_protocol_ipv6 : http_protocol_ipv6 option;
      [@ocaml.doc
        "Enables or disables the IPv6 endpoint for the instance metadata service. This setting \
         applies only when the HTTP metadata endpoint is enabled.\n\n\
        \  This parameter is available only for instances in the Europe (Stockholm) Amazon Web \
         Services Region ([eu-north-1])."]
  http_put_response_hop_limit : integer option;
      [@ocaml.doc
        "The desired HTTP PUT response hop limit for instance metadata requests. A larger number \
         means that the instance metadata requests can travel farther. If no parameter is \
         specified, the existing state is maintained."]
  http_endpoint : http_endpoint option;
      [@ocaml.doc
        "Enables or disables the HTTP metadata endpoint on your instances. If this parameter is \
         not specified, the existing state is maintained.\n\n\
        \ If you specify a value of [disabled], you cannot access your instance metadata."]
  http_tokens : http_tokens option;
      [@ocaml.doc
        "The state of token usage for your instance metadata requests. If the parameter is not \
         specified in the request, the default state is [optional].\n\n\
        \ If the state is [optional], you can choose whether to retrieve instance metadata with a \
         signed token header on your request. If you retrieve the IAM role credentials without a \
         token, the version 1.0 role credentials are returned. If you retrieve the IAM role \
         credentials by using a valid signed token, the version 2.0 role credentials are \
         returned.\n\n\
        \ If the state is [required], you must send a signed token header with all instance \
         metadata retrieval requests. In this state, retrieving the IAM role credential always \
         returns the version 2.0 credentials. The version 1.0 credentials are not available."]
  instance_name : resource_name;
      [@ocaml.doc "The name of the instance for which to update metadata parameters."]
}
[@@ocaml.doc ""]

type nonrec update_domain_entry_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec domain_name = string [@@ocaml.doc ""]

type nonrec domain_entry_type = string [@@ocaml.doc ""]

type nonrec domain_entry_options_keys = string [@@ocaml.doc ""]

type nonrec domain_entry_options = (domain_entry_options_keys * string_) list [@@ocaml.doc ""]

type nonrec domain_entry = {
  options : domain_entry_options option;
      [@ocaml.doc
        "(Discontinued) The options for the domain entry.\n\n\
        \  In releases prior to November 29, 2017, this parameter was not included in the API \
         response. It is now discontinued."]
  type_ : domain_entry_type option;
      [@ocaml.doc
        "The type of domain entry, such as address for IPv4 (A), address for IPv6 (AAAA), \
         canonical name (CNAME), mail exchanger (MX), name server (NS), start of authority (SOA), \
         service locator (SRV), or text (TXT).\n\n\
        \ The following domain entry types can be used:\n\n\
        \ \n\
         {ul {- [A]} {- [AAAA]} {- [CNAME]} {- [MX]} {- [NS]} {- [SOA]} {- [SRV]} {- [TXT]}}"]
  is_alias : boolean_ option;
      [@ocaml.doc
        "When [true], specifies whether the domain entry is an alias used by the Lightsail load \
         balancer, Lightsail container service, Lightsail content delivery network (CDN) \
         distribution, or another Amazon Web Services resource. You can include an alias (A type) \
         record in your request, which points to the DNS name of a load balancer, container \
         service, CDN distribution, or other Amazon Web Services resource and routes traffic to \
         that resource."]
  target : string_ option;
      [@ocaml.doc
        "The target IP address ([192.0.2.0]), or AWS name server ([ns-111.awsdns-22.com.]).\n\n\
        \ For Lightsail load balancers, the value looks like \
         [ab1234c56789c6b86aba6fb203d443bc-123456789.us-east-2.elb.amazonaws.com]. For Lightsail \
         distributions, the value looks like [exampled1182ne.cloudfront.net]. For Lightsail \
         container services, the value looks like \
         [container-service-1.example23scljs.us-west-2.cs.amazonlightsail.com]. Be sure to also \
         set {!type-domain_entry.is_alias} to [true] when setting up an A record for a Lightsail \
         load balancer, distribution, or container service."]
  name : domain_name option; [@ocaml.doc "The name of the domain."]
  id : non_empty_string option; [@ocaml.doc "The ID of the domain recordset entry."]
}
[@@ocaml.doc "Describes a domain recordset entry."]

type nonrec update_domain_entry_request = {
  domain_entry : domain_entry;
      [@ocaml.doc "An array of key-value pairs containing information about the domain entry."]
  domain_name : domain_name; [@ocaml.doc "The name of the domain recordset to update."]
}
[@@ocaml.doc ""]

type nonrec update_distribution_result = {
  operation : operation option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec origin_protocol_policy_enum = HTTPSOnly [@ocaml.doc ""] | HTTPOnly [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec origin_ip_address_type_enum =
  | DUALSTACK [@ocaml.doc ""]
  | IPV6 [@ocaml.doc ""]
  | IPV4 [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec input_origin = {
  ip_address_type : origin_ip_address_type_enum option;
      [@ocaml.doc
        "The IP address type that the distribution uses when connecting to the origin.\n\n\
        \ The possible values are [ipv4] for IPv4 only, [ipv6] for IPv6 only, and [dualstack] for \
         IPv4 and IPv6."]
  response_timeout : integer option;
      [@ocaml.doc
        "The amount of time, in seconds, that the distribution waits for a response after \
         forwarding a request to the origin. The minimum timeout is 1 second, the maximum is 60 \
         seconds, and the default (if you don't specify otherwise) is 30 seconds."]
  protocol_policy : origin_protocol_policy_enum option;
      [@ocaml.doc
        "The protocol that your Amazon Lightsail distribution uses when establishing a connection \
         with your origin to pull content."]
  region_name : region_name option; [@ocaml.doc "The AWS Region name of the origin resource."]
  name : resource_name option; [@ocaml.doc "The name of the origin resource."]
}
[@@ocaml.doc
  "Describes the origin resource of an Amazon Lightsail content delivery network (CDN) \
   distribution.\n\n\
  \ An origin can be a Lightsail instance, bucket, container service, or load balancer. A \
   distribution pulls content from an origin, caches it, and serves it to viewers via a worldwide \
   network of edge servers."]

type nonrec behavior_enum = CacheSetting [@ocaml.doc ""] | DontCacheSetting [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec cache_behavior = {
  behavior : behavior_enum option;
      [@ocaml.doc
        "The cache behavior of the distribution.\n\n\
        \ The following cache behaviors can be specified:\n\n\
        \ \n\
         {ul {- {b  [cache] } - This option is best for static sites. When specified, your \
         distribution caches and serves your entire website as static content. This behavior is \
         ideal for websites with static content that doesn't change depending on who views it, or \
         for websites that don't use cookies, headers, or query strings to personalize content.} \
         {- {b  [dont-cache] } - This option is best for sites that serve a mix of static and \
         dynamic content. When specified, your distribution caches and serve only the content that \
         is specified in the distribution's {!type-cache_behavior_per_path} parameter. This \
         behavior is ideal for websites or web applications that use cookies, headers, and query \
         strings to personalize content for individual users.}}"]
}
[@@ocaml.doc
  "Describes the default cache behavior of an Amazon Lightsail content delivery network (CDN) \
   distribution."]

type nonrec forward_values =
  | All [@ocaml.doc ""]
  | AllowList [@ocaml.doc ""]
  | None_ [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec string_list = string_ list [@@ocaml.doc ""]

type nonrec cookie_object = {
  cookies_allow_list : string_list option;
      [@ocaml.doc "The specific cookies to forward to your distribution's origin."]
  option_ : forward_values option;
      [@ocaml.doc
        "Specifies which cookies to forward to the distribution's origin for a cache behavior: \
         [all], [none], or [allow-list] to forward only the cookies specified in the \
         {!type-cookie_object.cookies_allow_list} parameter."]
}
[@@ocaml.doc
  "Describes whether an Amazon Lightsail content delivery network (CDN) distribution forwards \
   cookies to the origin and, if so, which ones.\n\n\
  \ For the cookies that you specify, your distribution caches separate versions of the specified \
   content based on the cookie values in viewer requests."]

type nonrec header_enum =
  | Referer [@ocaml.doc ""]
  | Origin [@ocaml.doc ""]
  | Host [@ocaml.doc ""]
  | CloudFrontViewerCountry [@ocaml.doc ""]
  | CloudFrontIsTabletViewer [@ocaml.doc ""]
  | CloudFrontIsSmartTVViewer [@ocaml.doc ""]
  | CloudFrontIsMobileViewer [@ocaml.doc ""]
  | CloudFrontIsDesktopViewer [@ocaml.doc ""]
  | CloudFrontForwardedProto [@ocaml.doc ""]
  | Authorization [@ocaml.doc ""]
  | AcceptLanguage [@ocaml.doc ""]
  | AcceptEncoding [@ocaml.doc ""]
  | AcceptDatetime [@ocaml.doc ""]
  | AcceptCharset [@ocaml.doc ""]
  | Accept [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec header_forward_list = header_enum list [@@ocaml.doc ""]

type nonrec header_object = {
  headers_allow_list : header_forward_list option;
      [@ocaml.doc "The specific headers to forward to your distribution's origin."]
  option_ : forward_values option;
      [@ocaml.doc
        "The headers that you want your distribution to forward to your origin and base caching \
         on.\n\n\
        \ You can configure your distribution to do one of the following:\n\n\
        \ \n\
         {ul {- {b  [all] } - Forward all headers to your origin.} {- {b  [none] } - Forward only \
         the default headers.} {- {b  [allow-list] } - Forward only the headers you specify using \
         the {!type-header_object.headers_allow_list} parameter.}}"]
}
[@@ocaml.doc
  "Describes the request headers that a Lightsail distribution bases caching on.\n\n\
  \ For the headers that you specify, your distribution caches separate versions of the specified \
   content based on the header values in viewer requests. For example, suppose viewer requests for \
   [logo.jpg] contain a custom [product] header that has a value of either [acme] or [apex], and \
   you configure your distribution to cache your content based on values in the [product] header. \
   Your distribution forwards the [product] header to the origin and caches the response from the \
   origin once for each header value."]

type nonrec query_string_object = {
  query_strings_allow_list : string_list option;
      [@ocaml.doc
        "The specific query strings that the distribution forwards to the origin.\n\n\
        \ Your distribution will cache content based on the specified query strings.\n\n\
        \ If the {!type-query_string_object.option_} parameter is true, then your distribution \
         forwards all query strings, regardless of what you specify using the \
         {!type-query_string_object.query_strings_allow_list} parameter."]
  option_ : boolean_ option;
      [@ocaml.doc "Indicates whether the distribution forwards and caches based on query strings."]
}
[@@ocaml.doc
  "Describes the query string parameters that an Amazon Lightsail content delivery network (CDN) \
   distribution to bases caching on.\n\n\
  \ For the query strings that you specify, your distribution caches separate versions of the \
   specified content based on the query string values in viewer requests."]

type nonrec cache_settings = {
  forwarded_query_strings : query_string_object option;
      [@ocaml.doc
        "An object that describes the query strings that are forwarded to the origin. Your content \
         is cached based on the query strings that are forwarded."]
  forwarded_headers : header_object option;
      [@ocaml.doc
        "An object that describes the headers that are forwarded to the origin. Your content is \
         cached based on the headers that are forwarded."]
  forwarded_cookies : cookie_object option;
      [@ocaml.doc
        "An object that describes the cookies that are forwarded to the origin. Your content is \
         cached based on the cookies that are forwarded."]
  cached_http_methods : non_empty_string option;
      [@ocaml.doc
        "The HTTP method responses that are cached by your distribution.\n\n\
        \ You can specify the following options:\n\n\
        \ \n\
         {ul {- [GET,HEAD] - The distribution caches responses to the [GET] and [HEAD] methods.} \
         {- [GET,HEAD,OPTIONS] - The distribution caches responses to the [GET], [HEAD], and \
         [OPTIONS] methods.}}"]
  allowed_http_methods : non_empty_string option;
      [@ocaml.doc
        "The HTTP methods that are processed and forwarded to the distribution's origin.\n\n\
        \ You can specify the following options:\n\n\
        \ \n\
         {ul {- [GET,HEAD] - The distribution forwards the [GET] and [HEAD] methods.} {- \
         [GET,HEAD,OPTIONS] - The distribution forwards the [GET], [HEAD], and [OPTIONS] methods.} \
         {- [GET,HEAD,OPTIONS,PUT,PATCH,POST,DELETE] - The distribution forwards the [GET], \
         [HEAD], [OPTIONS], [PUT], [PATCH], [POST], and [DELETE] methods.}}\n\
        \ If you specify the third option, you might need to restrict access to your \
         distribution's origin so users can't perform operations that you don't want them to. For \
         example, you might not want users to have permission to delete objects from your origin."]
  maximum_tt_l : long option;
      [@ocaml.doc
        "The maximum amount of time that objects stay in the distribution's cache before the \
         distribution forwards another request to the origin to determine whether the object has \
         been updated.\n\n\
        \ The value specified applies only when the origin adds HTTP headers such as \
         [Cache-Control max-age], [Cache-Control s-maxage], and [Expires] to objects."]
  minimum_tt_l : long option;
      [@ocaml.doc
        "The minimum amount of time that objects stay in the distribution's cache before the \
         distribution forwards another request to the origin to determine whether the object has \
         been updated.\n\n\
        \ A value of [0] must be specified for {!type-cache_settings.minimum_tt_l} if the \
         distribution is configured to forward all headers to the origin."]
  default_tt_l : long option;
      [@ocaml.doc
        "The default amount of time that objects stay in the distribution's cache before the \
         distribution forwards another request to the origin to determine whether the content has \
         been updated.\n\n\
        \  The value specified applies only when the origin does not add HTTP headers such as \
         [Cache-Control max-age], [Cache-Control s-maxage], and [Expires] to objects."]
}
[@@ocaml.doc
  "Describes the cache settings of an Amazon Lightsail content delivery network (CDN) \
   distribution.\n\n\
  \ These settings apply only to your distribution's [cacheBehaviors] (including the \
   [defaultCacheBehavior]) that have a [behavior] of [cache]."]

type nonrec cache_behavior_per_path = {
  behavior : behavior_enum option;
      [@ocaml.doc
        "The cache behavior for the specified path.\n\n\
        \ You can specify one of the following per-path cache behaviors:\n\n\
        \ \n\
         {ul {- {b  [cache] } - This behavior caches the specified path.} {- {b  [dont-cache] } - \
         This behavior doesn't cache the specified path.}}"]
  path : string_ option;
      [@ocaml.doc
        "The path to a directory or file to cached, or not cache. Use an asterisk symbol to \
         specify wildcard directories ([path/to/assets/*]), and file types ([*.html, *jpg, *js]). \
         Directories and file paths are case-sensitive.\n\n\
        \ Examples:\n\n\
        \ \n\
         {ul {- Specify the following to cache all files in the document root of an Apache web \
         server running on a Lightsail instance.\n\n\
        \  [var/www/html/]} {- Specify the following file to cache only the index page in the \
         document root of an Apache web server.\n\n\
        \  [var/www/html/index.html]} {- Specify the following to cache only the .html files in \
         the document root of an Apache web server.\n\n\
        \  [var/www/html/*.html]} {- Specify the following to cache only the .jpg, .png, and .gif \
         files in the images sub-directory of the document root of an Apache web server.\n\n\
        \  [var/www/html/images/*.jpg] \n\n\
        \  [var/www/html/images/*.png] \n\n\
        \  [var/www/html/images/*.gif] \n\n\
        \ Specify the following to cache all files in the images sub-directory of the document \
         root of an Apache web server.\n\n\
        \  [var/www/html/images/]}}"]
}
[@@ocaml.doc
  "Describes the per-path cache behavior of an Amazon Lightsail content delivery network (CDN) \
   distribution.\n\n\
  \ A per-path cache behavior is used to override, or add an exception to, the default cache \
   behavior of a distribution. For example, if the [cacheBehavior] is set to [cache], then a \
   per-path cache behavior can be used to specify a directory, file, or file type that your \
   distribution will cache. Alternately, if the distribution's [cacheBehavior] is [dont-cache], \
   then a per-path cache behavior can be used to specify a directory, file, or file type that your \
   distribution will not cache."]

type nonrec cache_behavior_list = cache_behavior_per_path list [@@ocaml.doc ""]

type nonrec update_distribution_request = {
  use_default_certificate : boolean_ option;
      [@ocaml.doc
        "Indicates whether the default SSL/TLS certificate is attached to the distribution. The \
         default value is [true]. When [true], the distribution uses the default domain name such \
         as [d111111abcdef8.cloudfront.net].\n\n\
        \  Set this value to [false] to attach a new certificate to the distribution."]
  certificate_name : resource_name option;
      [@ocaml.doc
        "The name of the SSL/TLS certificate that you want to attach to the distribution.\n\n\
        \ Only certificates with a status of [ISSUED] can be attached to a distribution.\n\n\
        \ Use the {{: \
         https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_GetCertificates.html \
         }GetCertificates} action to get a list of certificate names that you can specify."]
  viewer_minimum_tls_protocol_version : viewer_minimum_tls_protocol_version_enum option;
      [@ocaml.doc
        "Use this parameter to update the minimum TLS protocol version for the SSL/TLS certificate \
         that's attached to the distribution."]
  is_enabled : boolean_ option; [@ocaml.doc "Indicates whether to enable the distribution."]
  cache_behaviors : cache_behavior_list option;
      [@ocaml.doc
        "An array of objects that describe the per-path cache behavior for the distribution."]
  cache_behavior_settings : cache_settings option;
      [@ocaml.doc
        "An object that describes the cache behavior settings for the distribution.\n\n\
        \  The {!type-update_distribution_request.cache_behavior_settings} specified in your \
         {!type-update_distribution_request} will replace your distribution's existing settings."]
  default_cache_behavior : cache_behavior option;
      [@ocaml.doc "An object that describes the default cache behavior for the distribution."]
  origin : input_origin option;
      [@ocaml.doc
        "An object that describes the origin resource for the distribution, such as a Lightsail \
         instance, bucket, or load balancer.\n\n\
        \ The distribution pulls, caches, and serves content from the origin."]
  distribution_name : resource_name;
      [@ocaml.doc
        "The name of the distribution to update.\n\n\
        \ Use the [GetDistributions] action to get a list of distribution names that you can \
         specify."]
}
[@@ocaml.doc ""]

type nonrec update_distribution_bundle_result = {
  operation : operation option;
      [@ocaml.doc
        "An object that describes the result of the action, such as the status of the request, the \
         timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec update_distribution_bundle_request = {
  bundle_id : string_ option;
      [@ocaml.doc
        "The bundle ID of the new bundle to apply to your distribution.\n\n\
        \ Use the [GetDistributionBundles] action to get a list of distribution bundle IDs that \
         you can specify."]
  distribution_name : resource_name option;
      [@ocaml.doc
        "The name of the distribution for which to update the bundle.\n\n\
        \ Use the [GetDistributions] action to get a list of distribution names that you can \
         specify."]
}
[@@ocaml.doc ""]

type nonrec container_service_name = string [@@ocaml.doc ""]

type nonrec tag_key = string [@@ocaml.doc ""]

type nonrec tag_value = string [@@ocaml.doc ""]

type nonrec tag = {
  value : tag_value option;
      [@ocaml.doc
        "The value of the tag.\n\n\
        \ Constraints: Tag values accept a maximum of 256 letters, numbers, spaces in UTF-8, or \
         the following characters: + - = . _ : / \\@"]
  key : tag_key option;
      [@ocaml.doc
        "The key of the tag.\n\n\
        \ Constraints: Tag keys accept a maximum of 128 letters, numbers, spaces in UTF-8, or the \
         following characters: + - = . _ : / \\@"]
}
[@@ocaml.doc
  "Describes a tag key and optional value assigned to an Amazon Lightsail resource.\n\n\
  \ For more information about tags in Lightsail, see the {{: \
   https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-tags }Amazon Lightsail \
   Developer Guide}."]

type nonrec tag_list = tag list [@@ocaml.doc ""]

type nonrec container_service_power_name =
  | Xlarge [@ocaml.doc ""]
  | Large [@ocaml.doc ""]
  | Medium [@ocaml.doc ""]
  | Small [@ocaml.doc ""]
  | Micro [@ocaml.doc ""]
  | Nano [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec container_service_state =
  | DEPLOYING [@ocaml.doc ""]
  | DISABLED [@ocaml.doc ""]
  | DELETING [@ocaml.doc ""]
  | UPDATING [@ocaml.doc ""]
  | RUNNING [@ocaml.doc ""]
  | READY [@ocaml.doc ""]
  | PENDING [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec container_service_state_detail_code =
  | UNKNOWN_ERROR [@ocaml.doc ""]
  | CERTIFICATE_LIMIT_EXCEEDED [@ocaml.doc ""]
  | ACTIVATING_DEPLOYMENT [@ocaml.doc ""]
  | EVALUATING_HEALTH_CHECK [@ocaml.doc ""]
  | CREATING_DEPLOYMENT [@ocaml.doc ""]
  | PROVISIONING_SERVICE [@ocaml.doc ""]
  | PROVISIONING_CERTIFICATE [@ocaml.doc ""]
  | CREATING_NETWORK_INFRASTRUCTURE [@ocaml.doc ""]
  | CREATING_SYSTEM_RESOURCES [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec container_service_state_detail = {
  message : string_ option;
      [@ocaml.doc
        "A message that provides more information for the state code.\n\n\
        \  The state detail is populated only when a container service is in a [PENDING], \
         [DEPLOYING], or [UPDATING] state."]
  code : container_service_state_detail_code option;
      [@ocaml.doc
        "The state code of the container service.\n\n\
        \ The following state codes are possible:\n\n\
        \ \n\
         {ul {- The following state codes are possible if your container service is in a \
         [DEPLOYING] or [UPDATING] state:\n\n\
        \ \n\
         {ul {- [CREATING_SYSTEM_RESOURCES] - The system resources for your container service are \
         being created.} {- [CREATING_NETWORK_INFRASTRUCTURE] - The network infrastructure for \
         your container service are being created.} {- [PROVISIONING_CERTIFICATE] - The SSL/TLS \
         certificate for your container service is being created.} {- [PROVISIONING_SERVICE] - \
         Your container service is being provisioned.} {- [CREATING_DEPLOYMENT] - Your deployment \
         is being created on your container service.} {- [EVALUATING_HEALTH_CHECK] - The health of \
         your deployment is being evaluated.} {- [ACTIVATING_DEPLOYMENT] - Your deployment is \
         being activated.}}} {- The following state codes are possible if your container service \
         is in a [PENDING] state:\n\n\
        \ \n\
         {ul {- [CERTIFICATE_LIMIT_EXCEEDED] - The SSL/TLS certificate required for your container \
         service exceeds the maximum number of certificates allowed for your account.} {- \
         [UNKNOWN_ERROR] - An error was experienced when your container service was being \
         created.}}}}"]
}
[@@ocaml.doc "Describes the current state of a container service."]

type nonrec container_service_scale = int [@@ocaml.doc ""]

type nonrec container_service_deployment_state =
  | FAILED [@ocaml.doc ""]
  | INACTIVE [@ocaml.doc ""]
  | ACTIVE [@ocaml.doc ""]
  | ACTIVATING [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec environment = (string_ * string_) list [@@ocaml.doc ""]

type nonrec container_service_protocol =
  | UDP [@ocaml.doc ""]
  | TCP [@ocaml.doc ""]
  | HTTPS [@ocaml.doc ""]
  | HTTP [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec port_map = (string_ * container_service_protocol) list [@@ocaml.doc ""]

type nonrec container = {
  ports : port_map option; [@ocaml.doc "The open firewall ports of the container."]
  environment : environment option; [@ocaml.doc "The environment variables of the container."]
  command : string_list option; [@ocaml.doc "The launch command for the container."]
  image : string_ option;
      [@ocaml.doc
        "The name of the image used for the container.\n\n\
        \ Container images sourced from your Lightsail container service, that are registered and \
         stored on your service, start with a colon ([:]). For example, if your container service \
         name is [container-service-1], the container image label is [mystaticsite], and you want \
         to use the third ([3]) version of the registered container image, then you should specify \
         [:container-service-1.mystaticsite.3]. To use the latest version of a container image, \
         specify [latest] instead of a version number (for example, \
         [:container-service-1.mystaticsite.latest]). Lightsail will automatically use the highest \
         numbered version of the registered container image.\n\n\
        \ Container images sourced from a public registry like Docker Hub don't start with a \
         colon. For example, [nginx:latest] or [nginx]."]
}
[@@ocaml.doc
  "Describes the settings of a container that will be launched, or that is launched, to an Amazon \
   Lightsail container service."]

type nonrec container_name = string [@@ocaml.doc ""]

type nonrec container_map = (container_name * container) list [@@ocaml.doc ""]

type nonrec container_service_health_check_config = {
  success_codes : string_ option;
      [@ocaml.doc
        "The HTTP codes to use when checking for a successful response from a container. You can \
         specify values between [200] and [499]. You can specify multiple values (for example, \
         [200,202]) or a range of values (for example, [200-299])."]
  path : string_ option;
      [@ocaml.doc
        "The path on the container on which to perform the health check. The default value is [/]."]
  interval_seconds : integer option;
      [@ocaml.doc
        "The approximate interval, in seconds, between health checks of an individual container. \
         You can specify between 5 and 300 seconds. The default value is [5]."]
  timeout_seconds : integer option;
      [@ocaml.doc
        "The amount of time, in seconds, during which no response means a failed health check. You \
         can specify between 2 and 60 seconds. The default value is [2]."]
  unhealthy_threshold : integer option;
      [@ocaml.doc
        "The number of consecutive health check failures required before moving the container to \
         the [Unhealthy] state. The default value is [2]."]
  healthy_threshold : integer option;
      [@ocaml.doc
        "The number of consecutive health checks successes required before moving the container to \
         the [Healthy] state. The default value is [2]."]
}
[@@ocaml.doc "Describes the health check configuration of an Amazon Lightsail container service."]

type nonrec container_service_endpoint = {
  health_check : container_service_health_check_config option;
      [@ocaml.doc "An object that describes the health check configuration of the container."]
  container_port : integer option;
      [@ocaml.doc "The port of the specified container to which traffic is forwarded to."]
  container_name : string_ option;
      [@ocaml.doc
        "The name of the container entry of the deployment that the endpoint configuration applies \
         to."]
}
[@@ocaml.doc
  "Describes the public endpoint configuration of a deployment of an Amazon Lightsail container \
   service."]

type nonrec container_service_deployment = {
  created_at : iso_date option; [@ocaml.doc "The timestamp when the deployment was created."]
  public_endpoint : container_service_endpoint option;
      [@ocaml.doc "An object that describes the endpoint of the deployment."]
  containers : container_map option;
      [@ocaml.doc
        "An object that describes the configuration for the containers of the deployment."]
  state : container_service_deployment_state option;
      [@ocaml.doc
        "The state of the deployment.\n\n\
        \ A deployment can be in one of the following states:\n\n\
        \ \n\
         {ul {- [ACTIVATING] - The deployment is being created.} {- [ACTIVE] - The deployment was \
         successfully created, and it's currently running on the container service. The container \
         service can have only one deployment in an active state at a time.} {- [INACTIVE] - The \
         deployment was previously successfully created, but it is not currently running on the \
         container service.} {- [FAILED] - The deployment failed. Use the [GetContainerLog] action \
         to view the log events for the containers in the deployment to try to determine the \
         reason for the failure.}}"]
  version : integer option; [@ocaml.doc "The version number of the deployment."]
}
[@@ocaml.doc
  "Describes a container deployment configuration of an Amazon Lightsail container service.\n\n\
  \ A deployment specifies the settings, such as the ports and launch command, of containers that \
   are deployed to your container service."]

type nonrec container_service_public_domains_list = string_ list [@@ocaml.doc ""]

type nonrec container_service_public_domains =
  (string_ * container_service_public_domains_list) list
[@@ocaml.doc ""]

type nonrec container_service_ecr_image_puller_role = {
  principal_arn : string_ option;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the role, if it is activated."]
  is_active : boolean_ option;
      [@ocaml.doc "A Boolean value that indicates whether the role is activated."]
}
[@@ocaml.doc
  "Describes the activation status of the role that you can use to grant an Amazon Lightsail \
   container service access to Amazon Elastic Container Registry (Amazon ECR) private \
   repositories.\n\n\
  \ When activated, Lightsail creates an Identity and Access Management (IAM) role for the \
   specified Lightsail container service. You can use the ARN of the role to create a trust \
   relationship between your Lightsail container service and an Amazon ECR private repository in \
   your Amazon Web Services account. This allows your container service to pull images from Amazon \
   ECR private repositories. For more information, see {{: \
   https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-container-service-ecr-private-repo-access \
   }Configuring access to an Amazon ECR private repository for an Amazon Lightsail container \
   service} in the {i Amazon Lightsail Developer Guide}."]

type nonrec private_registry_access = {
  ecr_image_puller_role : container_service_ecr_image_puller_role option;
      [@ocaml.doc
        "An object that describes the activation status of the role that you can use to grant a \
         Lightsail container service access to Amazon ECR private repositories. If the role is \
         activated, the Amazon Resource Name (ARN) of the role is also listed."]
}
[@@ocaml.doc
  "Describes the configuration for an Amazon Lightsail container service to access private \
   container image repositories, such as Amazon Elastic Container Registry (Amazon ECR) private \
   repositories.\n\n\
  \ For more information, see {{: \
   https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-container-service-ecr-private-repo-access \
   }Configuring access to an Amazon ECR private repository for an Amazon Lightsail container \
   service} in the {i Amazon Lightsail Developer Guide}."]

type nonrec container_service = {
  private_registry_access : private_registry_access option;
      [@ocaml.doc
        "An object that describes the configuration for the container service to access private \
         container image repositories, such as Amazon Elastic Container Registry (Amazon ECR) \
         private repositories.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-container-service-ecr-private-repo-access \
         }Configuring access to an Amazon ECR private repository for an Amazon Lightsail container \
         service} in the {i Amazon Lightsail Developer Guide}."]
  url : string_ option;
      [@ocaml.doc
        "The publicly accessible URL of the container service.\n\n\
        \ If no public endpoint is specified in the {!type-container_service.current_deployment}, \
         this URL returns a 404 response."]
  public_domain_names : container_service_public_domains option;
      [@ocaml.doc
        "The public domain name of the container service, such as [example.com] and \
         [www.example.com].\n\n\
        \ You can specify up to four public domain names for a container service. The domain names \
         that you specify are used when you create a deployment with a container configured as the \
         public endpoint of your container service.\n\n\
        \ If you don't specify public domain names, then you can use the default domain of the \
         container service.\n\n\
        \  You must create and validate an SSL/TLS certificate before you can use public domain \
         names with your container service. Use the [CreateCertificate] action to create a \
         certificate for the public domain names you want to use with your container service.\n\n\
        \  See [CreateContainerService] or [UpdateContainerService] for information about how to \
         specify public domain names for your Lightsail container service."]
  private_domain_name : string_ option;
      [@ocaml.doc
        "The private domain name of the container service.\n\n\
        \ The private domain name is accessible only by other resources within the default virtual \
         private cloud (VPC) of your Lightsail account."]
  principal_arn : string_ option;
      [@ocaml.doc
        "The principal ARN of the container service.\n\n\
        \ The principal ARN can be used to create a trust relationship between your standard \
         Amazon Web Services account and your Lightsail container service. This allows you to give \
         your service permission to access resources in your standard Amazon Web Services account."]
  is_disabled : boolean_ option;
      [@ocaml.doc "A Boolean value indicating whether the container service is disabled."]
  next_deployment : container_service_deployment option;
      [@ocaml.doc
        "An object that describes the next deployment of the container service.\n\n\
        \ This value is [null] when there is no deployment in a [pending] state."]
  current_deployment : container_service_deployment option;
      [@ocaml.doc
        "An object that describes the current container deployment of the container service."]
  scale : container_service_scale option;
      [@ocaml.doc
        "The scale specification of the container service.\n\n\
        \ The scale specifies the allocated compute nodes of the container service."]
  state_detail : container_service_state_detail option;
      [@ocaml.doc
        "An object that describes the current state of the container service.\n\n\
        \  The state detail is populated only when a container service is in a [PENDING], \
         [DEPLOYING], or [UPDATING] state."]
  state : container_service_state option;
      [@ocaml.doc
        "The current state of the container service.\n\n\
        \ The following container service states are possible:\n\n\
        \ \n\
         {ul {- [PENDING] - The container service is being created.} {- [READY] - The container \
         service is running but it does not have an active container deployment.} {- [DEPLOYING] - \
         The container service is launching a container deployment.} {- [RUNNING] - The container \
         service is running and it has an active container deployment.} {- [UPDATING] - The \
         container service capacity or its custom domains are being updated.} {- [DELETING] - The \
         container service is being deleted.} {- [DISABLED] - The container service is disabled, \
         and its active deployment and containers, if any, are shut down.}}"]
  power_id : string_ option; [@ocaml.doc "The ID of the power of the container service."]
  power : container_service_power_name option;
      [@ocaml.doc
        "The power specification of the container service.\n\n\
        \ The power specifies the amount of RAM, the number of vCPUs, and the base price of the \
         container service."]
  tags : tag_list option;
      [@ocaml.doc
        "The tag keys and optional values for the resource. For more information about tags in \
         Lightsail, see the {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-tags }Amazon \
         Lightsail Developer Guide}."]
  resource_type : resource_type option;
      [@ocaml.doc "The Lightsail resource type of the container service."]
  location : resource_location option;
      [@ocaml.doc
        "An object that describes the location of the container service, such as the Amazon Web \
         Services Region and Availability Zone."]
  created_at : iso_date option; [@ocaml.doc "The timestamp when the container service was created."]
  arn : non_empty_string option;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the container service."]
  container_service_name : container_service_name option;
      [@ocaml.doc "The name of the container service."]
}
[@@ocaml.doc "Describes an Amazon Lightsail container service."]

type nonrec update_container_service_result = {
  container_service : container_service option;
      [@ocaml.doc "An object that describes a container service."]
}
[@@ocaml.doc ""]

type nonrec container_service_ecr_image_puller_role_request = {
  is_active : boolean_ option;
      [@ocaml.doc "A Boolean value that indicates whether to activate the role."]
}
[@@ocaml.doc
  "Describes a request to activate or deactivate the role that you can use to grant an Amazon \
   Lightsail container service access to Amazon Elastic Container Registry (Amazon ECR) private \
   repositories.\n\n\
  \ When activated, Lightsail creates an Identity and Access Management (IAM) role for the \
   specified Lightsail container service. You can use the ARN of the role to create a trust \
   relationship between your Lightsail container service and an Amazon ECR private repository in \
   your Amazon Web Services account. This allows your container service to pull images from Amazon \
   ECR private repositories. For more information, see {{: \
   https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-container-service-ecr-private-repo-access \
   }Configuring access to an Amazon ECR private repository for an Amazon Lightsail container \
   service} in the {i Amazon Lightsail Developer Guide}."]

type nonrec private_registry_access_request = {
  ecr_image_puller_role : container_service_ecr_image_puller_role_request option;
      [@ocaml.doc
        "An object to describe a request to activate or deactivate the role that you can use to \
         grant an Amazon Lightsail container service access to Amazon Elastic Container Registry \
         (Amazon ECR) private repositories."]
}
[@@ocaml.doc
  "Describes a request to configure an Amazon Lightsail container service to access private \
   container image repositories, such as Amazon Elastic Container Registry (Amazon ECR) private \
   repositories.\n\n\
  \ For more information, see {{: \
   https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-container-service-ecr-private-repo-access \
   }Configuring access to an Amazon ECR private repository for an Amazon Lightsail container \
   service} in the {i Amazon Lightsail Developer Guide}."]

type nonrec update_container_service_request = {
  private_registry_access : private_registry_access_request option;
      [@ocaml.doc
        "An object to describe the configuration for the container service to access private \
         container image repositories, such as Amazon Elastic Container Registry (Amazon ECR) \
         private repositories.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-container-service-ecr-private-repo-access \
         }Configuring access to an Amazon ECR private repository for an Amazon Lightsail container \
         service} in the {i Amazon Lightsail Developer Guide}."]
  public_domain_names : container_service_public_domains option;
      [@ocaml.doc
        "The public domain names to use with the container service, such as [example.com] and \
         [www.example.com].\n\n\
        \ You can specify up to four public domain names for a container service. The domain names \
         that you specify are used when you create a deployment with a container configured as the \
         public endpoint of your container service.\n\n\
        \ If you don't specify public domain names, then you can use the default domain of the \
         container service.\n\n\
        \  You must create and validate an SSL/TLS certificate before you can use public domain \
         names with your container service. Use the [CreateCertificate] action to create a \
         certificate for the public domain names you want to use with your container service.\n\n\
        \  You can specify public domain names using a string to array map as shown in the example \
         later on this page."]
  is_disabled : boolean_ option;
      [@ocaml.doc "A Boolean value to indicate whether the container service is disabled."]
  scale : container_service_scale option;
      [@ocaml.doc
        "The scale for the container service.\n\n\
        \ The scale specifies the allocated compute nodes of the container service. The \
         {!type-update_container_service_request.power} and \
         {!type-update_container_service_request.scale} of a container service makes up its \
         configured capacity. To determine the monthly price of your container service, multiply \
         the base price of the {!type-update_container_service_request.power} with the \
         {!type-update_container_service_request.scale} (the number of nodes) of the service."]
  power : container_service_power_name option;
      [@ocaml.doc
        "The power for the container service.\n\n\
        \ The power specifies the amount of memory, vCPUs, and base monthly cost of each node of \
         the container service. The {!type-update_container_service_request.power} and \
         {!type-update_container_service_request.scale} of a container service makes up its \
         configured capacity. To determine the monthly price of your container service, multiply \
         the base price of the {!type-update_container_service_request.power} with the \
         {!type-update_container_service_request.scale} (the number of nodes) of the service.\n\n\
        \ Use the [GetContainerServicePowers] action to view the specifications of each power \
         option."]
  service_name : container_service_name; [@ocaml.doc "The name of the container service to update."]
}
[@@ocaml.doc ""]

type nonrec access_type = Private [@ocaml.doc ""] | Public [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec access_rules = {
  allow_public_overrides : boolean_ option;
      [@ocaml.doc
        "A Boolean value that indicates whether the access control list (ACL) permissions that are \
         applied to individual objects override the {!type-access_rules.get_object} option that is \
         currently specified.\n\n\
        \ When this is true, you can use the {{: \
         https://docs.aws.amazon.com/AmazonS3/latest/API/API_PutObjectAcl.html }PutObjectAcl} \
         Amazon S3 API action to set individual objects to public (read-only) using the \
         [public-read] ACL, or to private using the [private] ACL."]
  get_object : access_type option;
      [@ocaml.doc
        "Specifies the anonymous access to all objects in a bucket.\n\n\
        \ The following options can be specified:\n\n\
        \ \n\
         {ul {- [public] - Sets all objects in the bucket to public (read-only), making them \
         readable by anyone in the world.\n\n\
        \ If the {!type-access_rules.get_object} value is set to [public], then all objects in the \
         bucket default to public regardless of the {!type-access_rules.allow_public_overrides} \
         value.} {- [private] - Sets all objects in the bucket to private, making them readable \
         only by you or anyone you give access to.\n\n\
        \ If the {!type-access_rules.get_object} value is set to [private], and the \
         {!type-access_rules.allow_public_overrides} value is set to [true], then all objects in \
         the bucket default to private unless they are configured with a [public-read] ACL. \
         Individual objects with a [public-read] ACL are readable by anyone in the world.}}"]
}
[@@ocaml.doc
  "Describes the anonymous access permissions for an Amazon Lightsail bucket and its objects.\n\n\
  \ For more information about bucket access permissions, see {{: \
   https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-understanding-bucket-permissions \
   }Understanding bucket permissions in Amazon Lightsail} in the \n\n\
  \  {i Amazon Lightsail Developer Guide}."]

type nonrec bucket_name = string [@@ocaml.doc ""]

type nonrec partner_id_list = non_empty_string list [@@ocaml.doc ""]

type nonrec resource_receiving_access = {
  resource_type : non_empty_string option;
      [@ocaml.doc "The Lightsail resource type (for example, {!type-instance})."]
  name : non_empty_string option; [@ocaml.doc "The name of the Lightsail instance."]
}
[@@ocaml.doc "Describes an Amazon Lightsail instance that has access to a Lightsail bucket."]

type nonrec access_receiver_list = resource_receiving_access list [@@ocaml.doc ""]

type nonrec bucket_state = {
  message : string_ option; [@ocaml.doc "A message that describes the state of the bucket."]
  code : non_empty_string option;
      [@ocaml.doc
        "The state code of the bucket.\n\n\
        \ The following codes are possible:\n\n\
        \ \n\
         {ul {- [OK] - The bucket is in a running state.} {- [Unknown] - Creation of the bucket \
         might have timed-out. You might want to delete the bucket and create a new one.}}"]
}
[@@ocaml.doc "Describes the state of an Amazon Lightsail bucket."]

type nonrec bucket_access_log_prefix = string [@@ocaml.doc ""]

type nonrec bucket_access_log_config = {
  prefix : bucket_access_log_prefix option;
      [@ocaml.doc
        "The optional object prefix for the bucket access log.\n\n\
        \ The prefix is an optional addition to the object key that organizes your access log \
         files in the destination bucket. For example, if you specify a [logs/] prefix, then each \
         log object will begin with the [logs/] prefix in its key (for example, \
         [logs/2021-11-01-21-32-16-E568B2907131C0C0]).\n\n\
        \  This parameter can be optionally specified when enabling the access log for a bucket, \
         and should be omitted when disabling the access log."]
  destination : bucket_name option;
      [@ocaml.doc
        "The name of the bucket where the access logs are saved. The destination can be a \
         Lightsail bucket in the same account, and in the same Amazon Web Services Region as the \
         source bucket.\n\n\
        \  This parameter is required when enabling the access log for a bucket, and should be \
         omitted when disabling the access log."]
  enabled : boolean_;
      [@ocaml.doc
        "A Boolean value that indicates whether bucket access logging is enabled for the bucket."]
}
[@@ocaml.doc
  "Describes the access log configuration for a bucket in the Amazon Lightsail object storage \
   service.\n\n\
  \ For more information about bucket access logs, see {{: \
   https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-bucket-access-logs \
   }Logging bucket requests using access logging in Amazon Lightsail} in the {i Amazon Lightsail \
   Developer Guide}."]

type nonrec bucket_cors_rule_id = string [@@ocaml.doc ""]

type nonrec bucket_cors_allowed_method = string [@@ocaml.doc ""]

type nonrec bucket_cors_allowed_methods = bucket_cors_allowed_method list [@@ocaml.doc ""]

type nonrec bucket_cors_allowed_origins = string_ list [@@ocaml.doc ""]

type nonrec bucket_cors_allowed_headers = string_ list [@@ocaml.doc ""]

type nonrec bucket_cors_expose_headers = string_ list [@@ocaml.doc ""]

type nonrec bucket_cors_rule = {
  max_age_seconds : integer option;
      [@ocaml.doc
        "The time in seconds that your browser is to cache the preflight response for the \
         specified resource. A CORS rule can have only one \
         {!type-bucket_cors_rule.max_age_seconds} element."]
  expose_headers : bucket_cors_expose_headers option;
      [@ocaml.doc
        "One or more headers in the response that you want customers to be able to access from \
         their applications (for example, from a JavaScript [XMLHttpRequest] object)."]
  allowed_headers : bucket_cors_allowed_headers option;
      [@ocaml.doc
        "Headers that are specified in the [Access-Control-Request-Headers] header. These headers \
         are allowed in a preflight [OPTIONS] request. In response to any preflight [OPTIONS] \
         request, Amazon S3 returns any requested headers that are allowed."]
  allowed_origins : bucket_cors_allowed_origins;
      [@ocaml.doc
        "One or more origins you want customers to be able to access the bucket from. Each CORS \
         rule must identify at least one origin and one method."]
  allowed_methods : bucket_cors_allowed_methods;
      [@ocaml.doc
        "The HTTP methods that are allowed when accessing the bucket from the specified origin. \
         Each CORS rule must identify at least one origin and one method.\n\n\
        \ You can use the following HTTP methods:\n\n\
        \ \n\
         {ul {- [GET] - Retrieves data from the server, such as downloading files or viewing \
         content.} {- [PUT] - Uploads or replaces data on the server, such as uploading new \
         files.} {- [POST] - Sends data to the server for processing, such as submitting forms or \
         creating new resources.} {- [DELETE] - Removes data from the server, such as deleting \
         files or resources.} {- [HEAD] - Retrieves only the headers from the server without the \
         actual content, useful for checking if a resource exists.}}"]
  id : bucket_cors_rule_id option;
      [@ocaml.doc
        "A unique identifier for the CORS rule. The ID value can be up to 255 characters long. The \
         IDs help you find a rule in the configuration."]
}
[@@ocaml.doc
  "Describes a cross-origin resource sharing (CORS) rule for a Lightsail bucket. CORS rules \
   specify which origins are allowed to access the bucket, which HTTP methods are allowed, and \
   other access control information. For more information, see {{: \
   https://docs.aws.amazon.com/lightsail/latest/userguide/configure-cors.html }Configuring \
   cross-origin resource sharing (CORS)}."]

type nonrec bucket_cors_rules = bucket_cors_rule list [@@ocaml.doc ""]

type nonrec bucket_cors_config = {
  rules : bucket_cors_rules option;
      [@ocaml.doc
        "A set of origins and methods (cross-origin access that you want to allow). You can add up \
         to 20 rules to the configuration. The total size is limited to 64 KB."]
}
[@@ocaml.doc
  "Describes the cross-origin resource sharing (CORS) configuration for a Lightsail bucket. CORS \
   defines a way for client web applications that are loaded in one domain to interact with \
   resources in a different domain. For more information, see {{: \
   https://docs.aws.amazon.com/lightsail/latest/userguide/configure-cors.html }Configuring \
   cross-origin resource sharing (CORS)}."]

type nonrec bucket = {
  cors : bucket_cors_config option;
      [@ocaml.doc
        "An array of cross-origin resource sharing (CORS) rules that identify origins and the HTTP \
         methods that can be executed on your bucket. This field is only included in the response \
         when CORS configuration is requested or when updating CORS configuration. For more \
         information, see {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/configure-cors.html }Configuring \
         cross-origin resource sharing (CORS)}."]
  access_log_config : bucket_access_log_config option;
      [@ocaml.doc "An object that describes the access log configuration for the bucket."]
  state : bucket_state option; [@ocaml.doc "An object that describes the state of the bucket."]
  resources_receiving_access : access_receiver_list option;
      [@ocaml.doc
        "An array of objects that describe Lightsail instances that have access to the bucket.\n\n\
        \ Use the {{: \
         https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_SetResourceAccessForBucket.html \
         }SetResourceAccessForBucket} action to update the instances that have access to a bucket."]
  readonly_access_accounts : partner_id_list option;
      [@ocaml.doc
        "An array of strings that specify the Amazon Web Services account IDs that have read-only \
         access to the bucket."]
  able_to_update_bundle : boolean_ option;
      [@ocaml.doc
        "Indicates whether the bundle that is currently applied to a bucket can be changed to \
         another bundle.\n\n\
        \ You can update a bucket's bundle only one time within a monthly Amazon Web Services \
         billing cycle.\n\n\
        \ Use the {{: \
         https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_UpdateBucketBundle.html \
         }UpdateBucketBundle} action to change a bucket's bundle."]
  object_versioning : non_empty_string option;
      [@ocaml.doc
        "Indicates whether object versioning is enabled for the bucket.\n\n\
        \ The following options can be configured:\n\n\
        \ \n\
         {ul {- [Enabled] - Object versioning is enabled.} {- [Suspended] - Object versioning was \
         previously enabled but is currently suspended. Existing object versions are retained.} {- \
         [NeverEnabled] - Object versioning has never been enabled.}}"]
  tags : tag_list option;
      [@ocaml.doc
        "The tag keys and optional values for the bucket. For more information, see {{: \
         https://lightsail.aws.amazon.com/ls/docs/en/articles/amazon-lightsail-tags }Tags in \
         Amazon Lightsail} in the {i Amazon Lightsail Developer Guide}."]
  support_code : non_empty_string option;
      [@ocaml.doc
        "The support code for a bucket. Include this code in your email to support when you have \
         questions about a Lightsail bucket. This code enables our support team to look up your \
         Lightsail information more easily."]
  name : bucket_name option; [@ocaml.doc "The name of the bucket."]
  location : resource_location option;
      [@ocaml.doc
        "An object that describes the location of the bucket, such as the Amazon Web Services \
         Region and Availability Zone."]
  url : non_empty_string option; [@ocaml.doc "The URL of the bucket."]
  created_at : iso_date option; [@ocaml.doc "The timestamp when the distribution was created."]
  bundle_id : non_empty_string option;
      [@ocaml.doc
        "The ID of the bundle currently applied to the bucket.\n\n\
        \ A bucket bundle specifies the monthly cost, storage space, and data transfer quota for a \
         bucket.\n\n\
        \ Use the {{: \
         https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_UpdateBucketBundle.html \
         }UpdateBucketBundle} action to change the bundle of a bucket."]
  arn : non_empty_string option; [@ocaml.doc "The Amazon Resource Name (ARN) of the bucket."]
  access_rules : access_rules option;
      [@ocaml.doc "An object that describes the access rules of the bucket."]
  resource_type : non_empty_string option; [@ocaml.doc "The Lightsail resource type of the bucket."]
}
[@@ocaml.doc "Describes an Amazon Lightsail bucket."]

type nonrec update_bucket_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
  bucket : bucket option; [@ocaml.doc "An object that describes the bucket that is updated."]
}
[@@ocaml.doc ""]

type nonrec update_bucket_request = {
  cors : bucket_cors_config option;
      [@ocaml.doc
        "Sets the cross-origin resource sharing (CORS) configuration for your bucket. If a CORS \
         configuration exists, it is replaced with the specified configuration. For AWS CLI \
         operations, this parameter can also be passed as a file. For more information, see {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/configure-cors.html }Configuring \
         cross-origin resource sharing (CORS)}.\n\n\
        \  CORS information is only returned in a response when you update the CORS policy."]
  access_log_config : bucket_access_log_config option;
      [@ocaml.doc "An object that describes the access log configuration for the bucket."]
  readonly_access_accounts : partner_id_list option;
      [@ocaml.doc
        "An array of strings to specify the Amazon Web Services account IDs that can access the \
         bucket.\n\n\
        \ You can give a maximum of 10 Amazon Web Services accounts access to a bucket."]
  versioning : non_empty_string option;
      [@ocaml.doc
        "Specifies whether to enable or suspend versioning of objects in the bucket.\n\n\
        \ The following options can be specified:\n\n\
        \ \n\
         {ul {- [Enabled] - Enables versioning of objects in the specified bucket.} {- [Suspended] \
         - Suspends versioning of objects in the specified bucket. Existing object versions are \
         retained.}}"]
  access_rules : access_rules option;
      [@ocaml.doc
        "An object that sets the public accessibility of objects in the specified bucket."]
  bucket_name : bucket_name; [@ocaml.doc "The name of the bucket to update."]
}
[@@ocaml.doc ""]

type nonrec update_bucket_bundle_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec update_bucket_bundle_request = {
  bundle_id : non_empty_string;
      [@ocaml.doc
        "The ID of the new bundle to apply to the bucket.\n\n\
        \ Use the {{: \
         https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_GetBucketBundles.html \
         }GetBucketBundles} action to get a list of bundle IDs that you can specify."]
  bucket_name : bucket_name; [@ocaml.doc "The name of the bucket for which to update the bundle."]
}
[@@ocaml.doc ""]

type nonrec untag_resource_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec resource_arn = string [@@ocaml.doc ""]

type nonrec tag_key_list = tag_key list [@@ocaml.doc ""]

type nonrec untag_resource_request = {
  tag_keys : tag_key_list; [@ocaml.doc "The tag keys to delete from the specified resource."]
  resource_arn : resource_arn option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the resource from which you want to remove a tag."]
  resource_name : resource_name;
      [@ocaml.doc "The name of the resource from which you are removing a tag."]
}
[@@ocaml.doc ""]

type nonrec unpeer_vpc_result = {
  operation : operation option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec unpeer_vpc_request = unit [@@ocaml.doc ""]

type nonrec treat_missing_data =
  | Missing [@ocaml.doc ""]
  | Ignore [@ocaml.doc ""]
  | NotBreaching [@ocaml.doc ""]
  | Breaching [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec time_period = {
  end_ : iso_date option;
      [@ocaml.doc
        "The end of the time period. The end date is exclusive. For example, if \
         {!type-time_period.end_} is [2017-05-01], Lightsail for Research retrieves cost and usage \
         data from the start date up to, but not including, [2017-05-01]."]
  start : iso_date option;
      [@ocaml.doc
        "The beginning of the time period. The start date is inclusive. For example, if \
         {!type-time_period.start} is [2017-01-01], Lightsail for Research retrieves cost and \
         usage data starting at [2017-01-01] up to the end date. The start date must be equal to \
         or no later than the current date to avoid a validation error."]
}
[@@ocaml.doc
  "Sets the start date and end date for retrieving a cost estimate. The start date is inclusive, \
   but the end date is exclusive. For example, if {!type-time_period.start} is [2017-01-01] and \
   {!type-time_period.end_} is [2017-05-01], then the cost and usage data is retrieved from \
   [2017-01-01] up to and including [2017-04-30] but not including [2017-05-01]."]

type nonrec time_of_day = string [@@ocaml.doc ""]

type nonrec test_alarm_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec alarm_state =
  | INSUFFICIENT_DATA [@ocaml.doc ""]
  | ALARM [@ocaml.doc ""]
  | OK [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec test_alarm_request = {
  state : alarm_state;
      [@ocaml.doc
        "The alarm state to test.\n\n\
        \ An alarm has the following possible states that can be tested:\n\n\
        \ \n\
         {ul {- [ALARM] - The metric is outside of the defined threshold.} {- [INSUFFICIENT_DATA] \
         - The alarm has just started, the metric is not available, or not enough data is \
         available for the metric to determine the alarm state.} {- [OK] - The metric is within \
         the defined threshold.}}"]
  alarm_name : resource_name; [@ocaml.doc "The name of the alarm to test."]
}
[@@ocaml.doc ""]

type nonrec tag_resource_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec tag_resource_request = {
  tags : tag_list; [@ocaml.doc "The tag key and optional value."]
  resource_arn : resource_arn option;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the resource to which you want to add a tag."]
  resource_name : resource_name;
      [@ocaml.doc "The name of the resource to which you are adding tags."]
}
[@@ocaml.doc ""]

type nonrec subject_alternative_name_list = domain_name list [@@ocaml.doc ""]

type nonrec stop_relational_database_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec stop_relational_database_request = {
  relational_database_snapshot_name : resource_name option;
      [@ocaml.doc
        "The name of your new database snapshot to be created before stopping your database."]
  relational_database_name : resource_name; [@ocaml.doc "The name of your database to stop."]
}
[@@ocaml.doc ""]

type nonrec stop_instance_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec stop_instance_request = {
  force : boolean_ option;
      [@ocaml.doc
        "When set to [True], forces a Lightsail instance that is stuck in a [stopping] state to \
         stop.\n\n\
        \  Only use the {!type-stop_instance_request.force} parameter if your instance is stuck in \
         the [stopping] state. In any other state, your instance should stop normally without \
         adding this parameter to your API request."]
  instance_name : resource_name;
      [@ocaml.doc "The name of the instance (a virtual private server) to stop."]
}
[@@ocaml.doc ""]

type nonrec stop_instance_on_idle_request = {
  duration : string_ option;
      [@ocaml.doc
        "The amount of idle time in minutes after which your virtual computer will automatically \
         stop."]
  threshold : string_ option; [@ocaml.doc "The value to compare with the duration."]
}
[@@ocaml.doc
  "Describes a request to create or edit the [StopInstanceOnIdle] add-on.\n\n\
  \  This add-on only applies to Lightsail for Research resources."]

type nonrec stop_gui_session_result = {
  operations : operation_list option; [@ocaml.doc "The available API operations."]
}
[@@ocaml.doc ""]

type nonrec stop_gui_session_request = {
  resource_name : resource_name; [@ocaml.doc "The resource name."]
}
[@@ocaml.doc ""]

type nonrec status_type = Inactive [@ocaml.doc ""] | Active [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec status =
  | FailedStoppingGUISession [@ocaml.doc ""]
  | FailedStartingGUISession [@ocaml.doc ""]
  | FailedInstanceCreation [@ocaml.doc ""]
  | SettingUpInstance [@ocaml.doc ""]
  | Stopping [@ocaml.doc ""]
  | Stopped [@ocaml.doc ""]
  | Starting [@ocaml.doc ""]
  | Started [@ocaml.doc ""]
  | NotStarted [@ocaml.doc ""]
  | StartExpired [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec ip_address = string [@@ocaml.doc ""]

type nonrec static_ip = {
  is_attached : boolean_ option;
      [@ocaml.doc "A Boolean value indicating whether the static IP is attached."]
  attached_to : resource_name option;
      [@ocaml.doc "The instance where the static IP is attached ([Amazon_Linux-1GB-Ohio-1])."]
  ip_address : ip_address option; [@ocaml.doc "The static IP address."]
  resource_type : resource_type option;
      [@ocaml.doc "The resource type (usually {!type-static_ip})."]
  location : resource_location option;
      [@ocaml.doc "The region and Availability Zone where the static IP was created."]
  created_at : iso_date option;
      [@ocaml.doc "The timestamp when the static IP was created ([1479735304.222])."]
  support_code : string_ option;
      [@ocaml.doc
        "The support code. Include this code in your email to support when you have questions \
         about an instance or another resource in Lightsail. This code enables our support team to \
         look up your Lightsail information more easily."]
  arn : non_empty_string option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the static IP \
         ([arn:aws:lightsail:us-east-2:123456789101:StaticIp/9cbb4a9e-f8e3-4dfe-b57e-12345EXAMPLE])."]
  name : resource_name option; [@ocaml.doc "The name of the static IP ([StaticIP-Ohio-EXAMPLE])."]
}
[@@ocaml.doc "Describes a static IP."]

type nonrec static_ip_list = static_ip list [@@ocaml.doc ""]

type nonrec start_relational_database_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec start_relational_database_request = {
  relational_database_name : resource_name; [@ocaml.doc "The name of your database to start."]
}
[@@ocaml.doc ""]

type nonrec start_instance_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec start_instance_request = {
  instance_name : resource_name;
      [@ocaml.doc "The name of the instance (a virtual private server) to start."]
}
[@@ocaml.doc ""]

type nonrec start_gui_session_result = {
  operations : operation_list option; [@ocaml.doc "The available API operations."]
}
[@@ocaml.doc ""]

type nonrec start_gui_session_request = {
  resource_name : resource_name; [@ocaml.doc "The resource name."]
}
[@@ocaml.doc ""]

type nonrec setup_instance_https_result = {
  operations : operation_list option;
      [@ocaml.doc "The available API operations for [SetupInstanceHttps]."]
}
[@@ocaml.doc ""]

type nonrec email_address = string [@@ocaml.doc ""]

type nonrec setup_instance_https_request = {
  certificate_provider : certificate_provider;
      [@ocaml.doc "The certificate authority that issues the SSL/TLS certificate."]
  domain_names : setup_domain_name_list;
      [@ocaml.doc
        "The name of the domain and subdomains that were specified for the SSL/TLS certificate."]
  email_address : email_address;
      [@ocaml.doc
        "The contact method for SSL/TLS certificate renewal alerts. You can enter one email \
         address."]
  instance_name : resource_name; [@ocaml.doc "The name of the Lightsail instance."]
}
[@@ocaml.doc ""]

type nonrec setup_history_page_token = string [@@ocaml.doc ""]

type nonrec set_resource_access_for_bucket_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec resource_bucket_access = Deny [@ocaml.doc ""] | Allow [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec set_resource_access_for_bucket_request = {
  access : resource_bucket_access;
      [@ocaml.doc
        "The access setting.\n\n\
        \ The following access settings are available:\n\n\
        \ \n\
         {ul {- [allow] - Allows access to the bucket and its objects.} {- [deny] - Denies access \
         to the bucket and its objects. Use this setting to remove access for a resource \
         previously set to [allow].}}"]
  bucket_name : bucket_name;
      [@ocaml.doc "The name of the bucket for which to set access to another Lightsail resource."]
  resource_name : resource_name;
      [@ocaml.doc
        "The name of the Lightsail instance for which to set bucket access. The instance must be \
         in a running or stopped state."]
}
[@@ocaml.doc ""]

type nonrec set_ip_address_type_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec ip_address_type =
  | IPV6 [@ocaml.doc ""]
  | IPV4 [@ocaml.doc ""]
  | DUALSTACK [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec set_ip_address_type_request = {
  accept_bundle_update : boolean_ option;
      [@ocaml.doc
        "Required parameter to accept the instance bundle update when changing to, and from, \
         IPv6-only.\n\n\
        \  An instance bundle will change when switching from [dual-stack] or [ipv4], to [ipv6]. \
         It also changes when switching from [ipv6], to [dual-stack] or [ipv4].\n\n\
        \ You must include this parameter in the command to update the bundle. For example, if you \
         switch from [dual-stack] to [ipv6], the bundle will be updated, and billing for the \
         IPv6-only instance bundle begins immediately."]
  ip_address_type : ip_address_type;
      [@ocaml.doc
        "The IP address type to set for the specified resource.\n\n\
        \ The possible values are [ipv4] for IPv4 only, [ipv6] for IPv6 only, and [dualstack] for \
         IPv4 and IPv6."]
  resource_name : resource_name;
      [@ocaml.doc "The name of the resource for which to set the IP address type."]
  resource_type : resource_type;
      [@ocaml.doc
        "The resource type.\n\n\
        \ The resource values are [Distribution], {!type-instance}, and {!type-load_balancer}.\n\n\
        \  Distribution-related APIs are available only in the N. Virginia ([us-east-1]) Amazon \
         Web Services Region. Set your Amazon Web Services Region configuration to [us-east-1] to \
         create, view, or edit distributions."]
}
[@@ocaml.doc ""]

type nonrec sensitive_non_empty_string = string [@@ocaml.doc ""]

type nonrec session = {
  is_primary : boolean_ option;
      [@ocaml.doc
        "When true, this Boolean value indicates the primary session for the specified resource."]
  url : sensitive_non_empty_string option; [@ocaml.doc "The session URL."]
  name : non_empty_string option; [@ocaml.doc "The session name."]
}
[@@ocaml.doc
  "Describes a web-based, remote graphical user interface (GUI), Amazon DCV session. The session \
   is used to access a virtual computer\226\128\153s operating system or application."]

type nonrec sessions = session list [@@ocaml.doc ""]

type nonrec serial_number = string [@@ocaml.doc ""]

type nonrec send_contact_method_verification_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec contact_method_verification_protocol = Email [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec send_contact_method_verification_request = {
  protocol : contact_method_verification_protocol;
      [@ocaml.doc "The protocol to verify, such as [Email] or [SMS] (text messaging)."]
}
[@@ocaml.doc ""]

type nonrec revocation_reason = string [@@ocaml.doc ""]

type nonrec pricing_unit =
  | Queries [@ocaml.doc ""]
  | Bundles [@ocaml.doc ""]
  | GBMo [@ocaml.doc ""]
  | Hrs [@ocaml.doc ""]
  | GB [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec currency = USD [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec estimate_by_time = {
  time_period : time_period option;
      [@ocaml.doc
        "The period of time, in days, that an estimate covers. The period has a start date and an \
         end date. The start date must come before the end date."]
  currency : currency option; [@ocaml.doc "The currency of the estimate in USD."]
  unit_ : double option;
      [@ocaml.doc
        "The number of pricing units used to calculate the total number of hours. For example, 1 \
         unit equals 1 hour."]
  pricing_unit : pricing_unit option;
      [@ocaml.doc "The unit of measurement that's used for the cost estimate."]
  usage_cost : double option;
      [@ocaml.doc "The amount of cost or usage that's measured for the cost estimate."]
}
[@@ocaml.doc "An estimate that's associated with a time period."]

type nonrec estimates_by_time = estimate_by_time list [@@ocaml.doc ""]

type nonrec cost_estimate = {
  results_by_time : estimates_by_time option;
      [@ocaml.doc "The cost estimate result that's associated with a time period."]
  usage_type : non_empty_string option;
      [@ocaml.doc
        "The types of usage that are included in the estimate, such as costs, usage, or data \
         transfer."]
}
[@@ocaml.doc "Describes the estimated cost for resources in your Lightsail for Research account."]

type nonrec cost_estimates = cost_estimate list [@@ocaml.doc ""]

type nonrec resource_budget_estimate = {
  end_time : iso_date option; [@ocaml.doc "The estimate end time."]
  start_time : iso_date option; [@ocaml.doc "The estimate start time."]
  cost_estimates : cost_estimates option; [@ocaml.doc "The cost estimate for the specified budget."]
  resource_type : resource_type option; [@ocaml.doc "The type of resource the budget will track."]
  resource_name : resource_name option; [@ocaml.doc "The resource name."]
}
[@@ocaml.doc "Describes the estimated cost or usage that a budget tracks."]

type nonrec resources_budget_estimate = resource_budget_estimate list [@@ocaml.doc ""]

type nonrec resource_record = {
  value : string_ option; [@ocaml.doc "The value for the DNS record."]
  type_ : string_ option; [@ocaml.doc "The DNS record type."]
  name : string_ option; [@ocaml.doc "The name of the record."]
}
[@@ocaml.doc
  "Describes the domain name system (DNS) records to add to your domain's DNS to validate it for \
   an Amazon Lightsail certificate."]

type nonrec resource_name_list = resource_name list [@@ocaml.doc ""]

type nonrec reset_distribution_cache_result = {
  operation : operation option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
  create_time : iso_date option;
      [@ocaml.doc "The timestamp of the reset cache request ([1479734909.17]) in Unix time format."]
  status : string_ option; [@ocaml.doc "The status of the reset cache request."]
}
[@@ocaml.doc ""]

type nonrec reset_distribution_cache_request = {
  distribution_name : resource_name option;
      [@ocaml.doc
        "The name of the distribution for which to reset cache.\n\n\
        \ Use the [GetDistributions] action to get a list of distribution names that you can \
         specify."]
}
[@@ocaml.doc ""]

type nonrec request_failure_reason = string [@@ocaml.doc ""]

type nonrec dns_record_creation_state_code =
  | Failed [@ocaml.doc ""]
  | Started [@ocaml.doc ""]
  | Succeeded [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec dns_record_creation_state = {
  message : string_ option;
      [@ocaml.doc "The message that describes the reason for the status code."]
  code : dns_record_creation_state_code option;
      [@ocaml.doc
        "The status code for the automated DNS record creation.\n\n\
        \ Following are the possible values:\n\n\
        \ \n\
         {ul {- [SUCCEEDED] - The validation records were successfully added to the domain.} {- \
         [STARTED] - The automatic DNS record creation has started.} {- [FAILED] - The validation \
         records failed to be added to the domain.}}"]
}
[@@ocaml.doc
  "Describes the creation state of the canonical name (CNAME) records that are automatically added \
   by Amazon Lightsail to the DNS of a domain to validate domain ownership for an SSL/TLS \
   certificate.\n\n\
  \ When you create an SSL/TLS certificate for a Lightsail resource, you must add a set of CNAME \
   records to the DNS of the domains for the certificate to validate that you own the domains. \
   Lightsail can automatically add the CNAME records to the DNS of the domain if the DNS zone for \
   the domain exists within your Lightsail account. If automatic record addition fails, or if you \
   manage the DNS of your domain using a third-party service, then you must manually add the CNAME \
   records to the DNS of your domain. For more information, see {{: \
   https://docs.aws.amazon.com/lightsail/latest/userguide/verify-tls-ssl-certificate-using-dns-cname-https \
   }Verify an SSL/TLS certificate in Amazon Lightsail} in the {i Amazon Lightsail Developer \
   Guide}."]

type nonrec certificate_domain_validation_status =
  | Success [@ocaml.doc ""]
  | Failed [@ocaml.doc ""]
  | PendingValidation [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec domain_validation_record = {
  validation_status : certificate_domain_validation_status option;
      [@ocaml.doc "The validation status of the record."]
  dns_record_creation_state : dns_record_creation_state option;
      [@ocaml.doc
        "An object that describes the state of the canonical name (CNAME) records that are \
         automatically added by Lightsail to the DNS of the domain to validate domain ownership."]
  resource_record : resource_record option;
      [@ocaml.doc
        "An object that describes the DNS records to add to your domain's DNS to validate it for \
         the certificate."]
  domain_name : domain_name option;
      [@ocaml.doc
        "The domain name of the certificate validation record. For example, [example.com] or \
         [www.example.com]."]
}
[@@ocaml.doc
  "Describes the domain name system (DNS) records that you must add to the DNS of your registered \
   domain to validate ownership for an Amazon Lightsail SSL/TLS certificate."]

type nonrec domain_validation_record_list = domain_validation_record list [@@ocaml.doc ""]

type nonrec renewal_status =
  | Failed [@ocaml.doc ""]
  | Success [@ocaml.doc ""]
  | PendingValidation [@ocaml.doc ""]
  | PendingAutoRenewal [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec renewal_status_reason = string [@@ocaml.doc ""]

type nonrec renewal_summary = {
  updated_at : iso_date option; [@ocaml.doc "The timestamp when the certificate was last updated."]
  renewal_status_reason : renewal_status_reason option;
      [@ocaml.doc "The reason for the renewal status of the certificate."]
  renewal_status : renewal_status option;
      [@ocaml.doc
        "The renewal status of the certificate.\n\n\
        \ The following renewal status are possible:\n\n\
        \ \n\
         {ul {- {b  [PendingAutoRenewal] } - Lightsail is attempting to automatically validate the \
         domain names of the certificate. No further action is required.} {- {b  \
         [PendingValidation] } - Lightsail couldn't automatically validate one or more domain \
         names of the certificate. You must take action to validate these domain names or the \
         certificate won't be renewed. Check to make sure your certificate's domain validation \
         records exist in your domain's DNS, and that your certificate remains in use.} {- {b  \
         [Success] } - All domain names in the certificate are validated, and Lightsail renewed \
         the certificate. No further action is required.} {- {b  [Failed] } - One or more domain \
         names were not validated before the certificate expired, and Lightsail did not renew the \
         certificate. You can request a new certificate using the [CreateCertificate] action.}}"]
  domain_validation_records : domain_validation_record_list option;
      [@ocaml.doc
        "An array of objects that describe the domain validation records of the certificate."]
}
[@@ocaml.doc "Describes the status of a SSL/TLS certificate renewal managed by Amazon Lightsail."]

type nonrec release_static_ip_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec release_static_ip_request = {
  static_ip_name : resource_name; [@ocaml.doc "The name of the static IP to delete."]
}
[@@ocaml.doc ""]

type nonrec relational_database_snapshot = {
  from_relational_database_blueprint_id : string_ option;
      [@ocaml.doc
        "The blueprint ID of the database from which the database snapshot was created. A \
         blueprint describes the major engine version of a database."]
  from_relational_database_bundle_id : string_ option;
      [@ocaml.doc "The bundle ID of the database from which the database snapshot was created."]
  from_relational_database_arn : non_empty_string option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the database from which the database snapshot was \
         created."]
  from_relational_database_name : non_empty_string option;
      [@ocaml.doc "The name of the source database from which the database snapshot was created."]
  state : non_empty_string option; [@ocaml.doc "The state of the database snapshot."]
  size_in_gb : integer option;
      [@ocaml.doc "The size of the disk in GB (for example, [32]) for the database snapshot."]
  engine_version : non_empty_string option;
      [@ocaml.doc "The database engine version for the database snapshot (for example, [5.7.23])."]
  engine : non_empty_string option;
      [@ocaml.doc "The software of the database snapshot (for example, [MySQL])"]
  tags : tag_list option;
      [@ocaml.doc
        "The tag keys and optional values for the resource. For more information about tags in \
         Lightsail, see the {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-tags }Amazon \
         Lightsail Developer Guide}."]
  resource_type : resource_type option; [@ocaml.doc "The Lightsail resource type."]
  location : resource_location option;
      [@ocaml.doc "The Region name and Availability Zone where the database snapshot is located."]
  created_at : iso_date option; [@ocaml.doc "The timestamp when the database snapshot was created."]
  support_code : string_ option;
      [@ocaml.doc
        "The support code for the database snapshot. Include this code in your email to support \
         when you have questions about a database snapshot in Lightsail. This code enables our \
         support team to look up your Lightsail information more easily."]
  arn : non_empty_string option;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the database snapshot."]
  name : resource_name option; [@ocaml.doc "The name of the database snapshot."]
}
[@@ocaml.doc "Describes a database snapshot."]

type nonrec relational_database_snapshot_list = relational_database_snapshot list [@@ocaml.doc ""]

type nonrec relational_database_password_version =
  | PENDING [@ocaml.doc ""]
  | PREVIOUS [@ocaml.doc ""]
  | CURRENT [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec relational_database_metric_name =
  | NetworkTransmitThroughput [@ocaml.doc ""]
  | NetworkReceiveThroughput [@ocaml.doc ""]
  | FreeStorageSpace [@ocaml.doc ""]
  | DiskQueueDepth [@ocaml.doc ""]
  | DatabaseConnections [@ocaml.doc ""]
  | CPUUtilization [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec relational_database_hardware = {
  ram_size_in_gb : float_ option; [@ocaml.doc "The amount of RAM in GB for the database."]
  disk_size_in_gb : integer option; [@ocaml.doc "The size of the disk for the database."]
  cpu_count : integer option; [@ocaml.doc "The number of vCPUs for the database."]
}
[@@ocaml.doc "Describes the hardware of a database."]

type nonrec pending_modified_relational_database_values = {
  backup_retention_enabled : boolean_ option;
      [@ocaml.doc "A Boolean value indicating whether automated backup retention is enabled."]
  engine_version : string_ option; [@ocaml.doc "The database engine version."]
  master_user_password : string_ option;
      [@ocaml.doc "The password for the master user of the database."]
}
[@@ocaml.doc "Describes a pending database value modification."]

type nonrec relational_database_endpoint = {
  address : non_empty_string option; [@ocaml.doc "Specifies the DNS address of the database."]
  port : integer option; [@ocaml.doc "Specifies the port that the database is listening on."]
}
[@@ocaml.doc "Describes an endpoint for a database."]

type nonrec pending_maintenance_action = {
  current_apply_date : iso_date option;
      [@ocaml.doc "The effective date of the pending database maintenance action."]
  description : non_empty_string option;
      [@ocaml.doc "Additional detail about the pending database maintenance action."]
  action : non_empty_string option; [@ocaml.doc "The type of pending database maintenance action."]
}
[@@ocaml.doc "Describes a pending database maintenance action."]

type nonrec pending_maintenance_action_list = pending_maintenance_action list [@@ocaml.doc ""]

type nonrec relational_database = {
  ca_certificate_identifier : string_ option;
      [@ocaml.doc "The certificate associated with the database."]
  pending_maintenance_actions : pending_maintenance_action_list option;
      [@ocaml.doc "Describes the pending maintenance actions for the database."]
  master_endpoint : relational_database_endpoint option;
      [@ocaml.doc "The master endpoint for the database."]
  publicly_accessible : boolean_ option;
      [@ocaml.doc "A Boolean value indicating whether the database is publicly accessible."]
  preferred_maintenance_window : non_empty_string option;
      [@ocaml.doc
        "The weekly time range during which system maintenance can occur on the database.\n\n\
        \ In the format [ddd:hh24:mi-ddd:hh24:mi]. For example, [Tue:17:00-Tue:17:30]."]
  preferred_backup_window : non_empty_string option;
      [@ocaml.doc
        "The daily time range during which automated backups are created for the database (for \
         example, [16:00-16:30])."]
  parameter_apply_status : non_empty_string option;
      [@ocaml.doc "The status of parameter updates for the database."]
  master_username : non_empty_string option; [@ocaml.doc "The master user name of the database."]
  latest_restorable_time : iso_date option;
      [@ocaml.doc
        "The latest point in time to which the database can be restored. Formatted in Unix time."]
  engine_version : non_empty_string option;
      [@ocaml.doc "The database engine version (for example, [5.7.23])."]
  engine : non_empty_string option; [@ocaml.doc "The database software (for example, [MySQL])."]
  pending_modified_values : pending_modified_relational_database_values option;
      [@ocaml.doc "Describes pending database value modifications."]
  backup_retention_enabled : boolean_ option;
      [@ocaml.doc
        "A Boolean value indicating whether automated backup retention is enabled for the database."]
  secondary_availability_zone : string_ option;
      [@ocaml.doc
        "Describes the secondary Availability Zone of a high availability database.\n\n\
        \ The secondary database is used for failover support of a high availability database."]
  state : non_empty_string option; [@ocaml.doc "Describes the current state of the database."]
  hardware : relational_database_hardware option;
      [@ocaml.doc "Describes the hardware of the database."]
  master_database_name : string_ option;
      [@ocaml.doc
        "The name of the master database created when the Lightsail database resource is created."]
  relational_database_bundle_id : non_empty_string option;
      [@ocaml.doc
        "The bundle ID for the database. A bundle describes the performance specifications for \
         your database."]
  relational_database_blueprint_id : non_empty_string option;
      [@ocaml.doc
        "The blueprint ID for the database. A blueprint describes the major engine version of a \
         database."]
  tags : tag_list option;
      [@ocaml.doc
        "The tag keys and optional values for the resource. For more information about tags in \
         Lightsail, see the {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-tags }Amazon \
         Lightsail Developer Guide}."]
  resource_type : resource_type option;
      [@ocaml.doc
        "The Lightsail resource type for the database (for example, {!type-relational_database})."]
  location : resource_location option;
      [@ocaml.doc "The Region name and Availability Zone where the database is located."]
  created_at : iso_date option;
      [@ocaml.doc "The timestamp when the database was created. Formatted in Unix time."]
  support_code : string_ option;
      [@ocaml.doc
        "The support code for the database. Include this code in your email to support when you \
         have questions about a database in Lightsail. This code enables our support team to look \
         up your Lightsail information more easily."]
  arn : non_empty_string option; [@ocaml.doc "The Amazon Resource Name (ARN) of the database."]
  name : resource_name option; [@ocaml.doc "The unique name of the database resource in Lightsail."]
}
[@@ocaml.doc "Describes a database."]

type nonrec relational_database_list = relational_database list [@@ocaml.doc ""]

type nonrec relational_database_event = {
  event_categories : string_list option;
      [@ocaml.doc "The category that the database event belongs to."]
  message : string_ option; [@ocaml.doc "The message of the database event."]
  created_at : iso_date option; [@ocaml.doc "The timestamp when the database event was created."]
  resource : resource_name option; [@ocaml.doc "The database that the database event relates to."]
}
[@@ocaml.doc "Describes an event for a database."]

type nonrec relational_database_event_list = relational_database_event list [@@ocaml.doc ""]

type nonrec relational_database_engine = MYSQL [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec relational_database_bundle = {
  is_active : boolean_ option;
      [@ocaml.doc "A Boolean value indicating whether the database bundle is active."]
  is_encrypted : boolean_ option;
      [@ocaml.doc "A Boolean value indicating whether the database bundle is encrypted."]
  cpu_count : integer option;
      [@ocaml.doc "The number of virtual CPUs (vCPUs) for the database bundle."]
  transfer_per_month_in_gb : integer option;
      [@ocaml.doc "The data transfer rate per month in GB for the database bundle."]
  disk_size_in_gb : integer option; [@ocaml.doc "The size of the disk for the database bundle."]
  ram_size_in_gb : float_ option;
      [@ocaml.doc "The amount of RAM in GB (for example, [2.0]) for the database bundle."]
  price : float_ option; [@ocaml.doc "The cost of the database bundle in US currency."]
  name : string_ option; [@ocaml.doc "The name for the database bundle."]
  bundle_id : string_ option; [@ocaml.doc "The ID for the database bundle."]
}
[@@ocaml.doc
  "Describes a database bundle. A bundle describes the performance specifications of the database."]

type nonrec relational_database_bundle_list = relational_database_bundle list [@@ocaml.doc ""]

type nonrec relational_database_blueprint = {
  is_engine_default : boolean_ option;
      [@ocaml.doc
        "A Boolean value indicating whether the engine version is the default for the database \
         blueprint."]
  engine_version_description : string_ option;
      [@ocaml.doc "The description of the database engine version for the database blueprint."]
  engine_description : string_ option;
      [@ocaml.doc "The description of the database engine for the database blueprint."]
  engine_version : string_ option;
      [@ocaml.doc "The database engine version for the database blueprint (for example, [5.7.23])."]
  engine : relational_database_engine option;
      [@ocaml.doc "The database software of the database blueprint (for example, [MySQL])."]
  blueprint_id : string_ option; [@ocaml.doc "The ID for the database blueprint."]
}
[@@ocaml.doc
  "Describes a database image, or blueprint. A blueprint describes the major engine version of a \
   database."]

type nonrec relational_database_blueprint_list = relational_database_blueprint list [@@ocaml.doc ""]

type nonrec name_servers_update_state_code =
  | Started [@ocaml.doc ""]
  | Failed [@ocaml.doc ""]
  | Pending [@ocaml.doc ""]
  | Succeeded [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec name_servers_update_state = {
  message : string_ option;
      [@ocaml.doc "The message that describes the reason for the status code."]
  code : name_servers_update_state_code option;
      [@ocaml.doc
        "The status code for the name servers update.\n\n\
        \ Following are the possible values:\n\n\
        \ \n\
         {ul {- [SUCCEEDED] - The name server records were successfully updated.} {- [PENDING] - \
         The name server record update is in progress.} {- [FAILED] - The name server record \
         update failed.} {- [STARTED] - The automatic name server record update started.}}"]
}
[@@ocaml.doc
  "Describes the state of the name server records update made by Amazon Lightsail to an Amazon \
   Route\194\16053 registered domain.\n\n\
  \ For more information, see {{: \
   https://docs.aws.amazon.com/lightsail/latest/userguide/understanding-dns-in-amazon-lightsail \
   }DNS in Amazon Lightsail} in the {i Amazon Lightsail Developer Guide}."]

type nonrec r53_hosted_zone_deletion_state_code =
  | Started [@ocaml.doc ""]
  | Failed [@ocaml.doc ""]
  | Pending [@ocaml.doc ""]
  | Succeeded [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec r53_hosted_zone_deletion_state = {
  message : string_ option;
      [@ocaml.doc "The message that describes the reason for the status code."]
  code : r53_hosted_zone_deletion_state_code option;
      [@ocaml.doc
        "The status code for the deletion state.\n\n\
        \ Following are the possible values:\n\n\
        \ \n\
         {ul {- [SUCCEEDED] - The hosted zone was successfully deleted.} {- [PENDING] - The hosted \
         zone deletion is in progress.} {- [FAILED] - The hosted zone deletion failed.} {- \
         [STARTED] - The hosted zone deletion started.}}"]
}
[@@ocaml.doc
  "Describes the deletion state of an Amazon Route\194\16053 hosted zone for a domain that is \
   being automatically delegated to an Amazon Lightsail DNS zone."]

type nonrec registered_domain_delegation_info = {
  r53_hosted_zone_deletion_state : r53_hosted_zone_deletion_state option;
      [@ocaml.doc
        "Describes the deletion state of an Amazon Route\194\16053 hosted zone for a domain that \
         is being automatically delegated to an Amazon Lightsail DNS zone."]
  name_servers_update_state : name_servers_update_state option;
      [@ocaml.doc
        "An object that describes the state of the name server records that are automatically \
         added to the Route\194\16053 domain by Lightsail."]
}
[@@ocaml.doc
  "Describes the delegation state of an Amazon Route\194\16053 registered domain to Amazon \
   Lightsail.\n\n\
  \ When you delegate an Amazon Route\194\16053 registered domain to Lightsail, you can manage the \
   DNS of the domain using a Lightsail DNS zone. You no longer use the Route\194\16053 hosted zone \
   to manage the DNS of the domain. To delegate the domain, Lightsail automatically updates the \
   domain's name servers in Route\194\16053 to the name servers of the Lightsail DNS zone. Then, \
   Lightsail automatically deletes the Route\194\16053 hosted zone for the domain.\n\n\
  \ All of the following conditions must be true for automatic domain delegation to be successful:\n\n\
  \ \n\
   {ul {- The registered domain must be in the same Amazon Web Services account as the Lightsail \
   account making the request.} {- The user or entity making the request must have permission to \
   manage domains in Route\194\16053.} {- The Route\194\16053 hosted zone for the domain must be \
   empty. It cannot contain DNS records other than start of authority (SOA) and name server \
   records.}}\n\
  \ If automatic domain delegation fails, or if you manage the DNS of your domain using a service \
   other than Route\194\16053, then you must manually add the Lightsail DNS zone name servers to \
   your domain in order to delegate management of its DNS to Lightsail. For more information, see \
   {{: https://docs.aws.amazon.com/lightsail/latest/userguide/lightsail-how-to-create-dns-entry \
   }Creating a DNS zone to manage your domain\226\128\153s records in Amazon Lightsail} in the {i \
   Amazon Lightsail Developer Guide}."]

type nonrec container_image = {
  created_at : iso_date option; [@ocaml.doc "The timestamp when the container image was created."]
  digest : string_ option; [@ocaml.doc "The digest of the container image."]
  image : string_ option; [@ocaml.doc "The name of the container image."]
}
[@@ocaml.doc
  "Describes a container image that is registered to an Amazon Lightsail container service."]

type nonrec register_container_image_result = {
  container_image : container_image option;
      [@ocaml.doc
        "An object that describes a container image that is registered to a Lightsail container \
         service"]
}
[@@ocaml.doc ""]

type nonrec container_label = string [@@ocaml.doc ""]

type nonrec register_container_image_request = {
  digest : string_; [@ocaml.doc "The digest of the container image to be registered."]
  label : container_label;
      [@ocaml.doc
        "The label for the container image when it's registered to the container service.\n\n\
        \ Use a descriptive label that you can use to track the different versions of your \
         registered container images.\n\n\
        \ Use the [GetContainerImages] action to return the container images registered to a \
         Lightsail container service. The label is the  portion of the following image name \
         example:\n\n\
        \ \n\
         {ul {- [:container-service-1..1]}}\n\
        \ If the name of your container service is [mycontainerservice], and the label that you \
         specify is [mystaticwebsite], then the name of the registered container image will be \
         [:mycontainerservice.mystaticwebsite.1].\n\n\
        \ The number at the end of these image name examples represents the version of the \
         registered container image. If you push and register another container image to the same \
         Lightsail container service, with the same label, then the version number for the new \
         registered container image will be [2]. If you push and register another container image, \
         the version number will be [3], and so on."]
  service_name : container_service_name;
      [@ocaml.doc "The name of the container service for which to register a container image."]
}
[@@ocaml.doc ""]

type nonrec availability_zone = {
  state : non_empty_string option; [@ocaml.doc "The state of the Availability Zone."]
  zone_name : non_empty_string option;
      [@ocaml.doc "The name of the Availability Zone. The format is [us-east-2a] (case-sensitive)."]
}
[@@ocaml.doc
  "Describes an Availability Zone. This is returned only as part of a [GetRegions] request."]

type nonrec availability_zone_list = availability_zone list [@@ocaml.doc ""]

type nonrec region = {
  relational_database_availability_zones : availability_zone_list option;
      [@ocaml.doc
        "The Availability Zones for databases. Follows the format [us-east-2a] (case-sensitive)."]
  availability_zones : availability_zone_list option;
      [@ocaml.doc "The Availability Zones. Follows the format [us-east-2a] (case-sensitive)."]
  name : region_name option; [@ocaml.doc "The region name ([us-east-2])."]
  display_name : string_ option; [@ocaml.doc "The display name ([Ohio])."]
  description : string_ option;
      [@ocaml.doc
        "The description of the Amazon Web Services Region ([This region is recommended to serve \
         users in the eastern United States and eastern Canada])."]
  continent_code : string_ option; [@ocaml.doc "The continent code ([NA], meaning North America)."]
}
[@@ocaml.doc "Describes the Amazon Web Services Region."]

type nonrec region_list = region list [@@ocaml.doc ""]

type nonrec record_state =
  | Failed [@ocaml.doc ""]
  | Succeeded [@ocaml.doc ""]
  | Started [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec reboot_relational_database_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec reboot_relational_database_request = {
  relational_database_name : resource_name; [@ocaml.doc "The name of your database to reboot."]
}
[@@ocaml.doc ""]

type nonrec reboot_instance_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec reboot_instance_request = {
  instance_name : resource_name; [@ocaml.doc "The name of the instance to reboot."]
}
[@@ocaml.doc ""]

type nonrec put_instance_public_ports_result = {
  operation : operation option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec port = int [@@ocaml.doc ""]

type nonrec network_protocol =
  | ICMPV6 [@ocaml.doc ""]
  | ICMP [@ocaml.doc ""]
  | UDP [@ocaml.doc ""]
  | ALL [@ocaml.doc ""]
  | TCP [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec port_info = {
  cidr_list_aliases : string_list option;
      [@ocaml.doc
        "An alias that defines access for a preconfigured range of IP addresses.\n\n\
        \ The only alias currently supported is [lightsail-connect], which allows IP addresses of \
         the browser-based RDP/SSH client in the Lightsail console to connect to your instance."]
  ipv6_cidrs : string_list option;
      [@ocaml.doc
        "The IPv6 address, or range of IPv6 addresses (in CIDR notation) that are allowed to \
         connect to an instance through the ports, and the protocol. Only devices with an IPv6 \
         address can connect to an instance through IPv6; otherwise, IPv4 should be used.\n\n\
        \  The {!type-port_info.cidrs} parameter lists the IPv4 addresses that are allowed to \
         connect to an instance.\n\n\
        \  For more information about CIDR block notation, see {{: \
         https://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing#CIDR_notation }Classless \
         Inter-Domain Routing} on {i Wikipedia}."]
  cidrs : string_list option;
      [@ocaml.doc
        "The IPv4 address, or range of IPv4 addresses (in CIDR notation) that are allowed to \
         connect to an instance through the ports, and the protocol.\n\n\
        \  The {!type-port_info.ipv6_cidrs} parameter lists the IPv6 addresses that are allowed to \
         connect to an instance.\n\n\
        \  Examples:\n\n\
        \ \n\
         {ul {- To allow the IP address [192.0.2.44], specify [192.0.2.44] or [192.0.2.44/32].} {- \
         To allow the IP addresses [192.0.2.0] to [192.0.2.255], specify [192.0.2.0/24].}}\n\
        \ For more information about CIDR block notation, see {{: \
         https://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing#CIDR_notation }Classless \
         Inter-Domain Routing} on {i Wikipedia}."]
  protocol : network_protocol option;
      [@ocaml.doc
        "The IP protocol name.\n\n\
        \ The name can be one of the following:\n\n\
        \ \n\
         {ul {- [tcp] - Transmission Control Protocol (TCP) provides reliable, ordered, and \
         error-checked delivery of streamed data between applications running on hosts \
         communicating by an IP network. If you have an application that doesn't require reliable \
         data stream service, use UDP instead.} {- [all] - All transport layer protocol types. For \
         more general information, see {{: https://en.wikipedia.org/wiki/Transport_layer \
         }Transport layer} on {i Wikipedia}.} {- [udp] - With User Datagram Protocol (UDP), \
         computer applications can send messages (or datagrams) to other hosts on an Internet \
         Protocol (IP) network. Prior communications are not required to set up transmission \
         channels or data paths. Applications that don't require reliable data stream service can \
         use UDP, which provides a connectionless datagram service that emphasizes reduced latency \
         over reliability. If you do require reliable data stream service, use TCP instead.} {- \
         [icmp] - Internet Control Message Protocol (ICMP) is used to send error messages and \
         operational information indicating success or failure when communicating with an \
         instance. For example, an error is indicated when an instance could not be reached. When \
         you specify [icmp] as the {!type-port_info.protocol}, you must specify the ICMP type \
         using the {!type-port_info.from_port} parameter, and ICMP code using the \
         {!type-port_info.to_port} parameter.} {- [icmp6] - Internet Control Message Protocol \
         (ICMP) for IPv6. When you specify [icmp6] as the {!type-port_info.protocol}, you must \
         specify the ICMP type using the {!type-port_info.from_port} parameter, and ICMP code \
         using the {!type-port_info.to_port} parameter.}}"]
  to_port : port option;
      [@ocaml.doc
        "The last port in a range of open ports on an instance.\n\n\
        \ Allowed ports:\n\n\
        \ \n\
         {ul {- TCP and UDP - [0] to [65535]} {- ICMP - The ICMP code for IPv4 addresses. For \
         example, specify [8] as the {!type-port_info.from_port} (ICMP type), and [-1] as the \
         {!type-port_info.to_port} (ICMP code), to enable ICMP Ping. For more information, see {{: \
         https://en.wikipedia.org/wiki/Internet_Control_Message_Protocol#Control_messages }Control \
         Messages} on {i Wikipedia}.} {- ICMPv6 - The ICMP code for IPv6 addresses. For example, \
         specify [128] as the {!type-port_info.from_port} (ICMPv6 type), and [0] as \
         {!type-port_info.to_port} (ICMPv6 code). For more information, see {{: \
         https://en.wikipedia.org/wiki/Internet_Control_Message_Protocol_for_IPv6 }Internet \
         Control Message Protocol for IPv6}.}}"]
  from_port : port option;
      [@ocaml.doc
        "The first port in a range of open ports on an instance.\n\n\
        \ Allowed ports:\n\n\
        \ \n\
         {ul {- TCP and UDP - [0] to [65535]} {- ICMP - The ICMP type for IPv4 addresses. For \
         example, specify [8] as the {!type-port_info.from_port} (ICMP type), and [-1] as the \
         {!type-port_info.to_port} (ICMP code), to enable ICMP Ping. For more information, see {{: \
         https://en.wikipedia.org/wiki/Internet_Control_Message_Protocol#Control_messages }Control \
         Messages} on {i Wikipedia}.} {- ICMPv6 - The ICMP type for IPv6 addresses. For example, \
         specify [128] as the {!type-port_info.from_port} (ICMPv6 type), and [0] as \
         {!type-port_info.to_port} (ICMPv6 code). For more information, see {{: \
         https://en.wikipedia.org/wiki/Internet_Control_Message_Protocol_for_IPv6 }Internet \
         Control Message Protocol for IPv6}.}}"]
}
[@@ocaml.doc
  "Describes ports to open on an instance, the IP addresses allowed to connect to the instance \
   through the ports, and the protocol."]

type nonrec port_info_list = port_info list [@@ocaml.doc ""]

type nonrec put_instance_public_ports_request = {
  instance_name : resource_name; [@ocaml.doc "The name of the instance for which to open ports."]
  port_infos : port_info_list;
      [@ocaml.doc "An array of objects to describe the ports to open for the specified instance."]
}
[@@ocaml.doc ""]

type nonrec put_alarm_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec metric_name =
  | BurstCapacityPercentage [@ocaml.doc ""]
  | BurstCapacityTime [@ocaml.doc ""]
  | NetworkTransmitThroughput [@ocaml.doc ""]
  | NetworkReceiveThroughput [@ocaml.doc ""]
  | FreeStorageSpace [@ocaml.doc ""]
  | DiskQueueDepth [@ocaml.doc ""]
  | DatabaseConnections [@ocaml.doc ""]
  | RequestCount [@ocaml.doc ""]
  | RejectedConnectionCount [@ocaml.doc ""]
  | InstanceResponseTime [@ocaml.doc ""]
  | HTTPCode_Instance_5XX_Count [@ocaml.doc ""]
  | HTTPCode_Instance_4XX_Count [@ocaml.doc ""]
  | HTTPCode_Instance_3XX_Count [@ocaml.doc ""]
  | HTTPCode_Instance_2XX_Count [@ocaml.doc ""]
  | HTTPCode_LB_5XX_Count [@ocaml.doc ""]
  | HTTPCode_LB_4XX_Count [@ocaml.doc ""]
  | UnhealthyHostCount [@ocaml.doc ""]
  | HealthyHostCount [@ocaml.doc ""]
  | ClientTLSNegotiationErrorCount [@ocaml.doc ""]
  | StatusCheckFailed_System [@ocaml.doc ""]
  | StatusCheckFailed_Instance [@ocaml.doc ""]
  | StatusCheckFailed [@ocaml.doc ""]
  | NetworkOut [@ocaml.doc ""]
  | NetworkIn [@ocaml.doc ""]
  | CPUUtilization [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec comparison_operator =
  | LessThanOrEqualToThreshold [@ocaml.doc ""]
  | LessThanThreshold [@ocaml.doc ""]
  | GreaterThanThreshold [@ocaml.doc ""]
  | GreaterThanOrEqualToThreshold [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec contact_protocol = SMS [@ocaml.doc ""] | Email [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec contact_protocols_list = contact_protocol list [@@ocaml.doc ""]

type nonrec notification_trigger_list = alarm_state list [@@ocaml.doc ""]

type nonrec put_alarm_request = {
  tags : tag_list option;
      [@ocaml.doc
        "The tag keys and optional values to add to the alarm during create.\n\n\
        \ Use the [TagResource] action to tag a resource after it's created."]
  notification_enabled : boolean_ option;
      [@ocaml.doc
        "Indicates whether the alarm is enabled.\n\n\
        \ Notifications are enabled by default if you don't specify this parameter."]
  notification_triggers : notification_trigger_list option;
      [@ocaml.doc
        "The alarm states that trigger a notification.\n\n\
        \ An alarm has the following possible states:\n\n\
        \ \n\
         {ul {- [ALARM] - The metric is outside of the defined threshold.} {- [INSUFFICIENT_DATA] \
         - The alarm has just started, the metric is not available, or not enough data is \
         available for the metric to determine the alarm state.} {- [OK] - The metric is within \
         the defined threshold.}}\n\
        \ When you specify a notification trigger, the [ALARM] state must be specified. The \
         [INSUFFICIENT_DATA] and [OK] states can be specified in addition to the [ALARM] state.\n\n\
        \ \n\
         {ul {- If you specify [OK] as an alarm trigger, a notification is sent when the alarm \
         switches from an [ALARM] or [INSUFFICIENT_DATA] alarm state to an [OK] state. This can be \
         thought of as an {i all clear} alarm notification.} {- If you specify [INSUFFICIENT_DATA] \
         as the alarm trigger, a notification is sent when the alarm switches from an [OK] or \
         [ALARM] alarm state to an [INSUFFICIENT_DATA] state.}}\n\
        \ The notification trigger defaults to [ALARM] if you don't specify this parameter."]
  contact_protocols : contact_protocols_list option;
      [@ocaml.doc
        "The contact protocols to use for the alarm, such as [Email], [SMS] (text messaging), or \
         both.\n\n\
        \ A notification is sent via the specified contact protocol if notifications are enabled \
         for the alarm, and when the alarm is triggered.\n\n\
        \ A notification is not sent if a contact protocol is not specified, if the specified \
         contact protocol is not configured in the Amazon Web Services Region, or if notifications \
         are not enabled for the alarm using the {!type-put_alarm_request.notification_enabled} \
         paramater.\n\n\
        \ Use the [CreateContactMethod] action to configure a contact protocol in an Amazon Web \
         Services Region."]
  treat_missing_data : treat_missing_data option;
      [@ocaml.doc
        "Sets how this alarm will handle missing data points.\n\n\
        \ An alarm can treat missing data in the following ways:\n\n\
        \ \n\
         {ul {- [breaching] - Assume the missing data is not within the threshold. Missing data \
         counts towards the number of times the metric is not within the threshold.} {- \
         [notBreaching] - Assume the missing data is within the threshold. Missing data does not \
         count towards the number of times the metric is not within the threshold.} {- [ignore] - \
         Ignore the missing data. Maintains the current alarm state.} {- [missing] - Missing data \
         is treated as missing.}}\n\
        \ If {!type-put_alarm_request.treat_missing_data} is not specified, the default behavior \
         of [missing] is used."]
  datapoints_to_alarm : integer option;
      [@ocaml.doc
        "The number of data points that must be not within the specified threshold to trigger the \
         alarm. If you are setting an \"M out of N\" alarm, this value \
         ({!type-put_alarm_request.datapoints_to_alarm}) is the M."]
  evaluation_periods : integer;
      [@ocaml.doc
        "The number of most recent periods over which data is compared to the specified threshold. \
         If you are setting an \"M out of N\" alarm, this value \
         ({!type-put_alarm_request.evaluation_periods}) is the N.\n\n\
        \ If you are setting an alarm that requires that a number of consecutive data points be \
         breaching to trigger the alarm, this value specifies the rolling period of time in which \
         data points are evaluated.\n\n\
        \ Each evaluation period is five minutes long. For example, specify an evaluation period \
         of 24 to evaluate a metric over a rolling period of two hours.\n\n\
        \ You can specify a minimum valuation period of 1 (5 minutes), and a maximum evaluation \
         period of 288 (24 hours)."]
  threshold : double; [@ocaml.doc "The value against which the specified statistic is compared."]
  comparison_operator : comparison_operator;
      [@ocaml.doc
        "The arithmetic operation to use when comparing the specified statistic to the threshold. \
         The specified statistic value is used as the first operand."]
  monitored_resource_name : resource_name;
      [@ocaml.doc
        "The name of the Lightsail resource that will be monitored.\n\n\
        \ Instances, load balancers, and relational databases are the only Lightsail resources \
         that can currently be monitored by alarms."]
  metric_name : metric_name;
      [@ocaml.doc
        "The name of the metric to associate with the alarm.\n\n\
        \ You can configure up to two alarms per metric.\n\n\
        \ The following metrics are available for each resource type:\n\n\
        \ \n\
         {ul {- {b Instances}: [BurstCapacityPercentage], [BurstCapacityTime], [CPUUtilization], \
         [NetworkIn], [NetworkOut], [StatusCheckFailed], [StatusCheckFailed_Instance], and \
         [StatusCheckFailed_System].} {- {b Load balancers}: [ClientTLSNegotiationErrorCount], \
         [HealthyHostCount], [UnhealthyHostCount], [HTTPCode_LB_4XX_Count], \
         [HTTPCode_LB_5XX_Count], [HTTPCode_Instance_2XX_Count], [HTTPCode_Instance_3XX_Count], \
         [HTTPCode_Instance_4XX_Count], [HTTPCode_Instance_5XX_Count], [InstanceResponseTime], \
         [RejectedConnectionCount], and [RequestCount].} {- {b Relational databases}: \
         [CPUUtilization], [DatabaseConnections], [DiskQueueDepth], [FreeStorageSpace], \
         [NetworkReceiveThroughput], and [NetworkTransmitThroughput].}}\n\
        \ For more information about these metrics, see {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-resource-health-metrics#available-metrics \
         }Metrics available in Lightsail}."]
  alarm_name : resource_name;
      [@ocaml.doc
        "The name for the alarm. Specify the name of an existing alarm to update, and overwrite \
         the previous configuration of the alarm."]
}
[@@ocaml.doc ""]

type nonrec port_state = Closed [@ocaml.doc ""] | Open [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec port_list = port list [@@ocaml.doc ""]

type nonrec port_info_source_type =
  | Closed [@ocaml.doc ""]
  | None_ [@ocaml.doc ""]
  | Instance [@ocaml.doc ""]
  | Default [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec port_access_type = Private [@ocaml.doc ""] | Public [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec peer_vpc_result = {
  operation : operation option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec peer_vpc_request = unit [@@ocaml.doc ""]

type nonrec password_data = {
  key_pair_name : resource_name option;
      [@ocaml.doc
        "The name of the key pair that you used when creating your instance. If no key pair name \
         was specified when creating the instance, Lightsail uses the default key pair \
         ([LightsailDefaultKeyPair]).\n\n\
        \ If you are using a custom key pair, you need to use your own means of decrypting your \
         password using the {!type-password_data.ciphertext}. Lightsail creates the ciphertext by \
         encrypting your password with the public key part of this key pair."]
  ciphertext : string_ option;
      [@ocaml.doc
        "The encrypted password. Ciphertext will be an empty string if access to your new instance \
         is not ready yet. When you create an instance, it can take up to 15 minutes for the \
         instance to be ready.\n\n\
        \  If you use the default key pair ([LightsailDefaultKeyPair]), the decrypted password \
         will be available in the password field.\n\n\
        \ If you are using a custom key pair, you need to use your own means of decryption.\n\n\
        \ If you change the Administrator password on the instance, Lightsail will continue to \
         return the original ciphertext value. When accessing the instance using RDP, you need to \
         manually enter the Administrator password after changing it from the default."]
}
[@@ocaml.doc
  "The password data for the Windows Server-based instance, including the ciphertext and the key \
   pair name."]

type nonrec origin = {
  ip_address_type : origin_ip_address_type_enum option;
      [@ocaml.doc
        "The IP address type that the distribution uses when connecting to the origin.\n\n\
        \ The possible values are [ipv4] for IPv4 only, [ipv6] for IPv6 only, and [dualstack] for \
         IPv4 and IPv6."]
  response_timeout : integer option;
      [@ocaml.doc
        "The amount of time, in seconds, that the distribution waits for a response after \
         forwarding a request to the origin. The minimum timeout is 1 second, the maximum is 60 \
         seconds, and the default (if you don't specify otherwise) is 30 seconds."]
  protocol_policy : origin_protocol_policy_enum option;
      [@ocaml.doc
        "The protocol that your Amazon Lightsail distribution uses when establishing a connection \
         with your origin to pull content."]
  region_name : region_name option; [@ocaml.doc "The AWS Region name of the origin resource."]
  resource_type : resource_type option;
      [@ocaml.doc "The resource type of the origin resource ({i Instance})."]
  name : resource_name option; [@ocaml.doc "The name of the origin resource."]
}
[@@ocaml.doc
  "Describes the origin resource of an Amazon Lightsail content delivery network (CDN) \
   distribution.\n\n\
  \ An origin can be a Lightsail instance, bucket, or load balancer. A distribution pulls content \
   from an origin, caches it, and serves it to viewers via a worldwide network of edge servers."]

type nonrec open_instance_public_ports_result = {
  operation : operation option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec open_instance_public_ports_request = {
  instance_name : resource_name; [@ocaml.doc "The name of the instance for which to open ports."]
  port_info : port_info;
      [@ocaml.doc "An object to describe the ports to open for the specified instance."]
}
[@@ocaml.doc ""]

type nonrec monthly_transfer = {
  gb_per_month_allocated : integer option; [@ocaml.doc "The amount allocated per month (in GB)."]
}
[@@ocaml.doc
  "Describes the monthly data transfer in and out of your virtual private server (or {i instance})."]

type nonrec monitored_resource_info = {
  resource_type : resource_type option;
      [@ocaml.doc
        "The Lightsail resource type of the resource being monitored.\n\n\
        \ Instances, load balancers, and relational databases are the only Lightsail resources \
         that can currently be monitored by alarms."]
  name : resource_name option; [@ocaml.doc "The name of the Lightsail resource being monitored."]
  arn : resource_arn option;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the resource being monitored."]
}
[@@ocaml.doc
  "Describes resource being monitored by an alarm.\n\n\
  \ An alarm is a way to monitor your Amazon Lightsail resource metrics. For more information, see \
   {{: https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-alarms }Alarms in \
   Amazon Lightsail}."]

type nonrec metric_unit =
  | None_ [@ocaml.doc ""]
  | CountSecond [@ocaml.doc ""]
  | TerabitsSecond [@ocaml.doc ""]
  | GigabitsSecond [@ocaml.doc ""]
  | MegabitsSecond [@ocaml.doc ""]
  | KilobitsSecond [@ocaml.doc ""]
  | BitsSecond [@ocaml.doc ""]
  | TerabytesSecond [@ocaml.doc ""]
  | GigabytesSecond [@ocaml.doc ""]
  | MegabytesSecond [@ocaml.doc ""]
  | KilobytesSecond [@ocaml.doc ""]
  | BytesSecond [@ocaml.doc ""]
  | Count [@ocaml.doc ""]
  | Percent [@ocaml.doc ""]
  | Terabits [@ocaml.doc ""]
  | Gigabits [@ocaml.doc ""]
  | Megabits [@ocaml.doc ""]
  | Kilobits [@ocaml.doc ""]
  | Bits [@ocaml.doc ""]
  | Terabytes [@ocaml.doc ""]
  | Gigabytes [@ocaml.doc ""]
  | Megabytes [@ocaml.doc ""]
  | Kilobytes [@ocaml.doc ""]
  | Bytes [@ocaml.doc ""]
  | Milliseconds [@ocaml.doc ""]
  | Microseconds [@ocaml.doc ""]
  | Seconds [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec metric_statistic =
  | SampleCount [@ocaml.doc ""]
  | Average [@ocaml.doc ""]
  | Sum [@ocaml.doc ""]
  | Maximum [@ocaml.doc ""]
  | Minimum [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec metric_statistic_list = metric_statistic list [@@ocaml.doc ""]

type nonrec metric_period = int [@@ocaml.doc ""]

type nonrec metric_datapoint = {
  unit_ : metric_unit option; [@ocaml.doc "The unit."]
  timestamp : timestamp option; [@ocaml.doc "The timestamp ([1479816991.349])."]
  sum : double option; [@ocaml.doc "The sum."]
  sample_count : double option; [@ocaml.doc "The sample count."]
  minimum : double option; [@ocaml.doc "The minimum."]
  maximum : double option; [@ocaml.doc "The maximum."]
  average : double option; [@ocaml.doc "The average."]
}
[@@ocaml.doc "Describes the metric data point."]

type nonrec metric_datapoint_list = metric_datapoint list [@@ocaml.doc ""]

type nonrec log_event = {
  message : string_ option; [@ocaml.doc "The message of the database log event."]
  created_at : iso_date option; [@ocaml.doc "The timestamp when the database log event was created."]
}
[@@ocaml.doc "Describes a database log event."]

type nonrec log_event_list = log_event list [@@ocaml.doc ""]

type nonrec load_balancer_tls_policy = {
  ciphers : string_list option;
      [@ocaml.doc
        "The ciphers used by the TLS security policy.\n\n\
        \ The ciphers are listed in order of preference."]
  protocols : string_list option; [@ocaml.doc "The protocols used in a given TLS security policy."]
  description : string_ option; [@ocaml.doc "The description of the TLS security policy."]
  is_default : boolean_ option;
      [@ocaml.doc "A Boolean value that indicates whether the TLS security policy is the default."]
  name : resource_name option; [@ocaml.doc "The name of the TLS security policy."]
}
[@@ocaml.doc
  "Describes the TLS security policies that are available for Lightsail load balancers.\n\n\
  \ For more information about load balancer TLS security policies, see {{: \
   https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-configure-load-balancer-tls-security-policy \
   }Configuring TLS security policies on your Amazon Lightsail load balancers} in the {i Amazon \
   Lightsail Developer Guide}."]

type nonrec load_balancer_tls_policy_list = load_balancer_tls_policy list [@@ocaml.doc ""]

type nonrec load_balancer_tls_certificate_summary = {
  is_attached : boolean_ option;
      [@ocaml.doc
        "When [true], the SSL/TLS certificate is attached to the Lightsail load balancer."]
  name : resource_name option; [@ocaml.doc "The name of the SSL/TLS certificate."]
}
[@@ocaml.doc "Provides a summary of SSL/TLS certificate metadata."]

type nonrec load_balancer_tls_certificate_summary_list = load_balancer_tls_certificate_summary list
[@@ocaml.doc ""]

type nonrec load_balancer_tls_certificate_status =
  | Unknown [@ocaml.doc ""]
  | Failed [@ocaml.doc ""]
  | Revoked [@ocaml.doc ""]
  | ValidationTimedOut [@ocaml.doc ""]
  | Expired [@ocaml.doc ""]
  | Inactive [@ocaml.doc ""]
  | Issued [@ocaml.doc ""]
  | PendingValidation [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec load_balancer_tls_certificate_revocation_reason =
  | AACompromise [@ocaml.doc ""]
  | PrivilegeWithdrawn [@ocaml.doc ""]
  | RemoveFromCrl [@ocaml.doc ""]
  | CertificateHold [@ocaml.doc ""]
  | CessationOfOperation [@ocaml.doc ""]
  | Superceded [@ocaml.doc ""]
  | AffiliationChanged [@ocaml.doc ""]
  | CaCompromise [@ocaml.doc ""]
  | KeyCompromise [@ocaml.doc ""]
  | Unspecified [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec load_balancer_tls_certificate_renewal_status =
  | Failed [@ocaml.doc ""]
  | Success [@ocaml.doc ""]
  | PendingValidation [@ocaml.doc ""]
  | PendingAutoRenewal [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec load_balancer_tls_certificate_domain_status =
  | Success [@ocaml.doc ""]
  | Failed [@ocaml.doc ""]
  | PendingValidation [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec load_balancer_tls_certificate_domain_validation_option = {
  validation_status : load_balancer_tls_certificate_domain_status option;
      [@ocaml.doc "The status of the domain validation. Valid values are listed below."]
  domain_name : domain_name option;
      [@ocaml.doc "The fully qualified domain name in the certificate request."]
}
[@@ocaml.doc
  "Contains information about the domain names on an SSL/TLS certificate that you will use to \
   validate domain ownership."]

type nonrec load_balancer_tls_certificate_domain_validation_option_list =
  load_balancer_tls_certificate_domain_validation_option list
[@@ocaml.doc ""]

type nonrec load_balancer_tls_certificate_renewal_summary = {
  domain_validation_options : load_balancer_tls_certificate_domain_validation_option_list option;
      [@ocaml.doc
        "Contains information about the validation of each domain name in the certificate, as it \
         pertains to Lightsail's managed renewal. This is different from the initial validation \
         that occurs as a result of the RequestCertificate request."]
  renewal_status : load_balancer_tls_certificate_renewal_status option;
      [@ocaml.doc
        "The renewal status of the certificate.\n\n\
        \ The following renewal status are possible:\n\n\
        \ \n\
         {ul {- {b  [PendingAutoRenewal] } - Lightsail is attempting to automatically validate the \
         domain names of the certificate. No further action is required.} {- {b  \
         [PendingValidation] } - Lightsail couldn't automatically validate one or more domain \
         names of the certificate. You must take action to validate these domain names or the \
         certificate won't be renewed. Check to make sure your certificate's domain validation \
         records exist in your domain's DNS, and that your certificate remains in use.} {- {b  \
         [Success] } - All domain names in the certificate are validated, and Lightsail renewed \
         the certificate. No further action is required.} {- {b  [Failed] } - One or more domain \
         names were not validated before the certificate expired, and Lightsail did not renew the \
         certificate. You can request a new certificate using the [CreateCertificate] action.}}"]
}
[@@ocaml.doc
  "Contains information about the status of Lightsail's managed renewal for the certificate.\n\n\
  \ The renewal status of the certificate.\n\n\
  \ The following renewal status are possible:\n\n\
  \ \n\
   {ul {- {b  [PendingAutoRenewal] } - Lightsail is attempting to automatically validate the \
   domain names in the certificate. No further action is required.} {- {b  [PendingValidation] } - \
   Lightsail couldn't automatically validate one or more domain names in the certificate. You must \
   take action to validate these domain names or the certificate won't be renewed. If you used DNS \
   validation, check to make sure your certificate's domain validation records exist in your \
   domain's DNS, and that your certificate remains in use.} {- {b  [Success] } - All domain names \
   in the certificate are validated, and Lightsail renewed the certificate. No further action is \
   required.} {- {b  [Failed] } - One or more domain names were not validated before the \
   certificate expired, and Lightsail did not renew the certificate. You can request a new \
   certificate using the [CreateCertificate] action.}}"]

type nonrec load_balancer_tls_certificate_dns_record_creation_state_code =
  | Failed [@ocaml.doc ""]
  | Started [@ocaml.doc ""]
  | Succeeded [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec load_balancer_tls_certificate_dns_record_creation_state = {
  message : string_ option;
      [@ocaml.doc "The message that describes the reason for the status code."]
  code : load_balancer_tls_certificate_dns_record_creation_state_code option;
      [@ocaml.doc
        "The status code for the automated DNS record creation.\n\n\
        \ Following are the possible values:\n\n\
        \ \n\
         {ul {- [SUCCEEDED] - The validation records were successfully added.} {- [STARTED] - The \
         automatic DNS record creation has started.} {- [FAILED] - The validation record addition \
         failed.}}"]
}
[@@ocaml.doc
  "An object that describes the state of the canonical name (CNAME) records that are automatically \
   added by Lightsail to the DNS of the domain to validate domain ownership."]

type nonrec load_balancer_tls_certificate_domain_validation_record = {
  dns_record_creation_state : load_balancer_tls_certificate_dns_record_creation_state option;
      [@ocaml.doc
        "An object that describes the state of the canonical name (CNAME) records that are \
         automatically added by Lightsail to the DNS of a domain to validate domain ownership."]
  domain_name : domain_name option;
      [@ocaml.doc "The domain name against which your SSL/TLS certificate was validated."]
  validation_status : load_balancer_tls_certificate_domain_status option;
      [@ocaml.doc "The validation status. Valid values are listed below."]
  value : non_empty_string option; [@ocaml.doc "The value for that type."]
  type_ : non_empty_string option;
      [@ocaml.doc "The type of validation record. For example, [CNAME] for domain validation."]
  name : non_empty_string option;
      [@ocaml.doc "A fully qualified domain name in the certificate. For example, [example.com]."]
}
[@@ocaml.doc "Describes the validation record of each domain name in the SSL/TLS certificate."]

type nonrec load_balancer_tls_certificate_domain_validation_record_list =
  load_balancer_tls_certificate_domain_validation_record list
[@@ocaml.doc ""]

type nonrec load_balancer_tls_certificate_failure_reason =
  | Other [@ocaml.doc ""]
  | InvalidPublicDomain [@ocaml.doc ""]
  | DomainNotAllowed [@ocaml.doc ""]
  | AdditionalVerificationRequired [@ocaml.doc ""]
  | NoAvailableContacts [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec load_balancer_tls_certificate = {
  subject_alternative_names : string_list option;
      [@ocaml.doc
        "An array of strings that specify the alternate domains ([example2.com]) and subdomains \
         ([blog.example.com]) for the certificate."]
  subject : non_empty_string option;
      [@ocaml.doc
        "The name of the entity that is associated with the public key contained in the \
         certificate."]
  signature_algorithm : non_empty_string option;
      [@ocaml.doc "The algorithm that was used to sign the certificate."]
  serial : non_empty_string option; [@ocaml.doc "The serial number of the certificate."]
  revoked_at : iso_date option;
      [@ocaml.doc
        "The timestamp when the certificate was revoked. This value is present only when the \
         certificate status is [REVOKED]."]
  revocation_reason : load_balancer_tls_certificate_revocation_reason option;
      [@ocaml.doc
        "The reason the certificate was revoked. This value is present only when the certificate \
         status is [REVOKED]."]
  renewal_summary : load_balancer_tls_certificate_renewal_summary option;
      [@ocaml.doc
        "An object that describes the status of the certificate renewal managed by Lightsail."]
  not_before : iso_date option;
      [@ocaml.doc "The timestamp when the SSL/TLS certificate is first valid."]
  not_after : iso_date option; [@ocaml.doc "The timestamp when the SSL/TLS certificate expires."]
  key_algorithm : non_empty_string option;
      [@ocaml.doc "The algorithm used to generate the key pair (the public and private key)."]
  issuer : non_empty_string option; [@ocaml.doc "The issuer of the certificate."]
  issued_at : iso_date option; [@ocaml.doc "The time when the SSL/TLS certificate was issued."]
  failure_reason : load_balancer_tls_certificate_failure_reason option;
      [@ocaml.doc
        "The validation failure reason, if any, of the certificate.\n\n\
        \ The following failure reasons are possible:\n\n\
        \ \n\
         {ul {- {b  [NO_AVAILABLE_CONTACTS] } - This failure applies to email validation, which is \
         not available for Lightsail certificates.} {- {b  [ADDITIONAL_VERIFICATION_REQUIRED] } - \
         Lightsail requires additional information to process this certificate request. This can \
         happen as a fraud-protection measure, such as when the domain ranks within the Alexa top \
         1000 websites. To provide the required information, use the {{: \
         https://console.aws.amazon.com/support/home }AWS Support Center} to contact AWS Support.\n\n\
        \  You cannot request a certificate for Amazon-owned domain names such as those ending in \
         amazonaws.com, cloudfront.net, or elasticbeanstalk.com.} {- {b  [DOMAIN_NOT_ALLOWED] } - \
         One or more of the domain names in the certificate request was reported as an unsafe \
         domain by {{: https://www.virustotal.com/gui/home/url }VirusTotal}. To correct the \
         problem, search for your domain name on the {{: https://www.virustotal.com/gui/home/url \
         }VirusTotal} website. If your domain is reported as suspicious, see {{: \
         https://developers.google.com/web/fundamentals/security/hacked }Google Help for Hacked \
         Websites} to learn what you can do.\n\n\
        \ If you believe that the result is a false positive, notify the organization that is \
         reporting the domain. VirusTotal is an aggregate of several antivirus and URL scanners \
         and cannot remove your domain from a block list itself. After you correct the problem and \
         the VirusTotal registry has been updated, request a new certificate.\n\n\
        \ If you see this error and your domain is not included in the VirusTotal list, visit the \
         {{: https://console.aws.amazon.com/support/home }AWS Support Center} and create a case.} \
         {- {b  [INVALID_PUBLIC_DOMAIN] } - One or more of the domain names in the certificate \
         request is not valid. Typically, this is because a domain name in the request is not a \
         valid top-level domain. Try to request a certificate again, correcting any spelling \
         errors or typos that were in the failed request, and ensure that all domain names in the \
         request are for valid top-level domains. For example, you cannot request a certificate \
         for [example.invalidpublicdomain] because [invalidpublicdomain] is not a valid top-level \
         domain.} {- {b  [OTHER] } - Typically, this failure occurs when there is a typographical \
         error in one or more of the domain names in the certificate request. Try to request a \
         certificate again, correcting any spelling errors or typos that were in the failed \
         request.}}"]
  domain_validation_records : load_balancer_tls_certificate_domain_validation_record_list option;
      [@ocaml.doc
        "An array of LoadBalancerTlsCertificateDomainValidationRecord objects describing the \
         records."]
  domain_name : domain_name option; [@ocaml.doc "The domain name for your SSL/TLS certificate."]
  status : load_balancer_tls_certificate_status option;
      [@ocaml.doc "The validation status of the SSL/TLS certificate. Valid values are below."]
  is_attached : boolean_ option;
      [@ocaml.doc
        "When [true], the SSL/TLS certificate is attached to the Lightsail load balancer."]
  load_balancer_name : resource_name option;
      [@ocaml.doc "The load balancer name where your SSL/TLS certificate is attached."]
  tags : tag_list option;
      [@ocaml.doc
        "The tag keys and optional values for the resource. For more information about tags in \
         Lightsail, see the {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-tags }Amazon \
         Lightsail Developer Guide}."]
  resource_type : resource_type option;
      [@ocaml.doc
        "The resource type ({!type-load_balancer_tls_certificate}).\n\n\
        \ \n\
         {ul {- {b  {!type-instance} } - A Lightsail instance (a virtual private server)} {- {b  \
         {!type-static_ip} } - A static IP address} {- {b  {!type-key_pair} } - The key pair used \
         to connect to a Lightsail instance} {- {b  {!type-instance_snapshot} } - A Lightsail \
         instance snapshot} {- {b  {!type-domain} } - A DNS zone} {- {b  [PeeredVpc] } - A peered \
         VPC} {- {b  {!type-load_balancer} } - A Lightsail load balancer} {- {b  \
         {!type-load_balancer_tls_certificate} } - An SSL/TLS certificate associated with a \
         Lightsail load balancer} {- {b  {!type-disk} } - A Lightsail block storage disk} {- {b  \
         {!type-disk_snapshot} } - A block storage disk snapshot}}"]
  location : resource_location option;
      [@ocaml.doc
        "The Amazon Web Services Region and Availability Zone where you created your certificate."]
  created_at : iso_date option; [@ocaml.doc "The time when you created your SSL/TLS certificate."]
  support_code : string_ option;
      [@ocaml.doc
        "The support code. Include this code in your email to support when you have questions \
         about your Lightsail load balancer or SSL/TLS certificate. This code enables our support \
         team to look up your Lightsail information more easily."]
  arn : non_empty_string option;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the SSL/TLS certificate."]
  name : resource_name option; [@ocaml.doc "The name of the SSL/TLS certificate ([my-certificate])."]
}
[@@ocaml.doc
  "Describes a load balancer SSL/TLS certificate.\n\n\
  \ TLS is just an updated, more secure version of Secure Socket Layer (SSL)."]

type nonrec load_balancer_tls_certificate_list = load_balancer_tls_certificate list [@@ocaml.doc ""]

type nonrec load_balancer_state =
  | Unknown [@ocaml.doc ""]
  | Failed [@ocaml.doc ""]
  | ActiveImpaired [@ocaml.doc ""]
  | Provisioning [@ocaml.doc ""]
  | Active [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec load_balancer_protocol = HTTP [@ocaml.doc ""] | HTTP_HTTPS [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec load_balancer_metric_name =
  | RequestCount [@ocaml.doc ""]
  | RejectedConnectionCount [@ocaml.doc ""]
  | InstanceResponseTime [@ocaml.doc ""]
  | HTTPCode_Instance_5XX_Count [@ocaml.doc ""]
  | HTTPCode_Instance_4XX_Count [@ocaml.doc ""]
  | HTTPCode_Instance_3XX_Count [@ocaml.doc ""]
  | HTTPCode_Instance_2XX_Count [@ocaml.doc ""]
  | HTTPCode_LB_5XX_Count [@ocaml.doc ""]
  | HTTPCode_LB_4XX_Count [@ocaml.doc ""]
  | UnhealthyHostCount [@ocaml.doc ""]
  | HealthyHostCount [@ocaml.doc ""]
  | ClientTLSNegotiationErrorCount [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec instance_health_state =
  | Unavailable [@ocaml.doc ""]
  | Draining [@ocaml.doc ""]
  | Unused [@ocaml.doc ""]
  | Unhealthy [@ocaml.doc ""]
  | Healthy [@ocaml.doc ""]
  | Initial [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec instance_health_reason =
  | InstanceIpUnusable [@ocaml.doc ""]
  | InstanceInvalidState [@ocaml.doc ""]
  | InstanceDeregistrationInProgress [@ocaml.doc ""]
  | InstanceNotInUse [@ocaml.doc ""]
  | InstanceNotRegistered [@ocaml.doc ""]
  | InstanceFailedHealthChecks [@ocaml.doc ""]
  | InstanceTimeout [@ocaml.doc ""]
  | InstanceResponseCodeMismatch [@ocaml.doc ""]
  | LbInternalError [@ocaml.doc ""]
  | LbInitialHealthChecking [@ocaml.doc ""]
  | LbRegistrationInProgress [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec instance_health_summary = {
  instance_health_reason : instance_health_reason option;
      [@ocaml.doc
        "More information about the instance health. If the \
         {!type-instance_health_summary.instance_health} is [healthy], then an \
         {!type-instance_health_summary.instance_health_reason} value is not provided.\n\n\
        \ If {b  {!type-instance_health_summary.instance_health} } is [initial], the {b  \
         {!type-instance_health_summary.instance_health_reason} } value can be one of the \
         following:\n\n\
        \ \n\
         {ul {- {b  [Lb.RegistrationInProgress] } - The target instance is in the process of being \
         registered with the load balancer.} {- {b  [Lb.InitialHealthChecking] } - The Lightsail \
         load balancer is still sending the target instance the minimum number of health checks \
         required to determine its health status.}}\n\
        \ If {b  {!type-instance_health_summary.instance_health} } is [unhealthy], the {b  \
         {!type-instance_health_summary.instance_health_reason} } value can be one of the \
         following:\n\n\
        \ \n\
         {ul {- {b  [Instance.ResponseCodeMismatch] } - The health checks did not return an \
         expected HTTP code.} {- {b  [Instance.Timeout] } - The health check requests timed out.} \
         {- {b  [Instance.FailedHealthChecks] } - The health checks failed because the connection \
         to the target instance timed out, the target instance response was malformed, or the \
         target instance failed the health check for an unknown reason.} {- {b  [Lb.InternalError] \
         } - The health checks failed due to an internal error.}}\n\
        \ If {b  {!type-instance_health_summary.instance_health} } is [unused], the {b  \
         {!type-instance_health_summary.instance_health_reason} } value can be one of the \
         following:\n\n\
        \ \n\
         {ul {- {b  [Instance.NotRegistered] } - The target instance is not registered with the \
         target group.} {- {b  [Instance.NotInUse] } - The target group is not used by any load \
         balancer, or the target instance is in an Availability Zone that is not enabled for its \
         load balancer.} {- {b  [Instance.IpUnusable] } - The target IP address is reserved for \
         use by a Lightsail load balancer.} {- {b  [Instance.InvalidState] } - The target is in \
         the stopped or terminated state.}}\n\
        \ If {b  {!type-instance_health_summary.instance_health} } is [draining], the {b  \
         {!type-instance_health_summary.instance_health_reason} } value can be one of the \
         following:\n\n\
        \ \n\
         {ul {- {b  [Instance.DeregistrationInProgress] } - The target instance is in the process \
         of being deregistered and the deregistration delay period has not expired.}}"]
  instance_health : instance_health_state option;
      [@ocaml.doc "Describes the overall instance health. Valid values are below."]
  instance_name : resource_name option;
      [@ocaml.doc
        "The name of the Lightsail instance for which you are requesting health check data."]
}
[@@ocaml.doc "Describes information about the health of the instance."]

type nonrec instance_health_summary_list = instance_health_summary list [@@ocaml.doc ""]

type nonrec load_balancer_configuration_options = (load_balancer_attribute_name * string_) list
[@@ocaml.doc ""]

type nonrec load_balancer = {
  tls_policy_name : resource_name option;
      [@ocaml.doc "The name of the TLS security policy for the load balancer."]
  https_redirection_enabled : boolean_ option;
      [@ocaml.doc
        "A Boolean value that indicates whether HTTPS redirection is enabled for the load balancer."]
  ip_address_type : ip_address_type option;
      [@ocaml.doc
        "The IP address type of the load balancer.\n\n\
        \ The possible values are [ipv4] for IPv4 only, [ipv6] for IPv6 only, and [dualstack] for \
         IPv4 and IPv6."]
  configuration_options : load_balancer_configuration_options option;
      [@ocaml.doc
        "A string to string map of the configuration options for your load balancer. Valid values \
         are listed below."]
  tls_certificate_summaries : load_balancer_tls_certificate_summary_list option;
      [@ocaml.doc
        "An array of LoadBalancerTlsCertificateSummary objects that provide additional information \
         about the SSL/TLS certificates. For example, if [true], the certificate is attached to \
         the load balancer."]
  instance_health_summary : instance_health_summary_list option;
      [@ocaml.doc
        "An array of InstanceHealthSummary objects describing the health of the load balancer."]
  instance_port : integer option;
      [@ocaml.doc
        "The port where the load balancer will direct traffic to your Lightsail instances. For \
         HTTP traffic, it's port 80. For HTTPS traffic, it's port 443."]
  health_check_path : non_empty_string option;
      [@ocaml.doc
        "The path you specified to perform your health checks. If no path is specified, the load \
         balancer tries to make a request to the default (root) page."]
  public_ports : port_list option;
      [@ocaml.doc
        "An array of public port settings for your load balancer. For HTTP, use port 80. For \
         HTTPS, use port 443."]
  protocol : load_balancer_protocol option;
      [@ocaml.doc
        "The protocol you have enabled for your load balancer. Valid values are below.\n\n\
        \ You can't just have [HTTP_HTTPS], but you can have just [HTTP]."]
  state : load_balancer_state option;
      [@ocaml.doc "The status of your load balancer. Valid values are below."]
  dns_name : non_empty_string option; [@ocaml.doc "The DNS name of your Lightsail load balancer."]
  tags : tag_list option;
      [@ocaml.doc
        "The tag keys and optional values for the resource. For more information about tags in \
         Lightsail, see the {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-tags }Amazon \
         Lightsail Developer Guide}."]
  resource_type : resource_type option; [@ocaml.doc "The resource type ({!type-load_balancer}."]
  location : resource_location option;
      [@ocaml.doc
        "The AWS Region where your load balancer was created ([us-east-2a]). Lightsail \
         automatically creates your load balancer across Availability Zones."]
  created_at : iso_date option; [@ocaml.doc "The date when your load balancer was created."]
  support_code : string_ option;
      [@ocaml.doc
        "The support code. Include this code in your email to support when you have questions \
         about your Lightsail load balancer. This code enables our support team to look up your \
         Lightsail information more easily."]
  arn : non_empty_string option; [@ocaml.doc "The Amazon Resource Name (ARN) of the load balancer."]
  name : resource_name option; [@ocaml.doc "The name of the load balancer ([my-load-balancer])."]
}
[@@ocaml.doc "Describes a load balancer."]

type nonrec load_balancer_list = load_balancer list [@@ocaml.doc ""]

type nonrec is_vpc_peered_result = {
  is_peered : boolean_ option;
      [@ocaml.doc "Returns [true] if the Lightsail VPC is peered; otherwise, [false]."]
}
[@@ocaml.doc ""]

type nonrec is_vpc_peered_request = unit [@@ocaml.doc ""]

type nonrec import_key_pair_result = {
  operation : operation option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec base64 = string [@@ocaml.doc ""]

type nonrec import_key_pair_request = {
  public_key_base64 : base64; [@ocaml.doc "A base64-encoded public key of the [ssh-rsa] type."]
  key_pair_name : resource_name;
      [@ocaml.doc "The name of the key pair for which you want to import the public key."]
}
[@@ocaml.doc ""]

type nonrec get_static_ips_result = {
  next_page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ A next page token is not returned if there are no more results to display.\n\n\
        \ To get the next page of results, perform another [GetStaticIps] request and specify the \
         next page token using the [pageToken] parameter."]
  static_ips : static_ip_list option;
      [@ocaml.doc
        "An array of key-value pairs containing information about your get static IPs request."]
}
[@@ocaml.doc ""]

type nonrec get_static_ips_request = {
  page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ To get a page token, perform an initial [GetStaticIps] request. If your results are \
         paginated, the response will return a next page token that you can specify as the page \
         token in a subsequent request."]
}
[@@ocaml.doc ""]

type nonrec get_static_ip_result = {
  static_ip : static_ip option;
      [@ocaml.doc
        "An array of key-value pairs containing information about the requested static IP."]
}
[@@ocaml.doc ""]

type nonrec get_static_ip_request = {
  static_ip_name : resource_name; [@ocaml.doc "The name of the static IP in Lightsail."]
}
[@@ocaml.doc ""]

type nonrec get_setup_history_result = {
  next_page_token : setup_history_page_token option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ A next page token is not returned if there are no more results to display.\n\n\
        \ To get the next page of results, perform another [GetSetupHistory] request and specify \
         the next page token using the pageToken parameter."]
  setup_history : setup_history_list option;
      [@ocaml.doc "The historical information that's returned."]
}
[@@ocaml.doc ""]

type nonrec get_setup_history_request = {
  page_token : setup_history_page_token option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ To get a page token, perform an initial [GetSetupHistory] request. If your results are \
         paginated, the response will return a next page token that you can specify as the page \
         token in a subsequent request."]
  resource_name : resource_name;
      [@ocaml.doc "The name of the resource for which you are requesting information."]
}
[@@ocaml.doc ""]

type nonrec get_relational_database_snapshots_result = {
  next_page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ A next page token is not returned if there are no more results to display.\n\n\
        \ To get the next page of results, perform another [GetRelationalDatabaseSnapshots] \
         request and specify the next page token using the [pageToken] parameter."]
  relational_database_snapshots : relational_database_snapshot_list option;
      [@ocaml.doc
        "An object describing the result of your get relational database snapshots request."]
}
[@@ocaml.doc ""]

type nonrec get_relational_database_snapshots_request = {
  page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ To get a page token, perform an initial [GetRelationalDatabaseSnapshots] request. If \
         your results are paginated, the response will return a next page token that you can \
         specify as the page token in a subsequent request."]
}
[@@ocaml.doc ""]

type nonrec get_relational_database_snapshot_result = {
  relational_database_snapshot : relational_database_snapshot option;
      [@ocaml.doc "An object describing the specified database snapshot."]
}
[@@ocaml.doc ""]

type nonrec get_relational_database_snapshot_request = {
  relational_database_snapshot_name : resource_name;
      [@ocaml.doc "The name of the database snapshot for which to get information."]
}
[@@ocaml.doc ""]

type nonrec get_relational_databases_result = {
  next_page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ A next page token is not returned if there are no more results to display.\n\n\
        \ To get the next page of results, perform another [GetRelationalDatabases] request and \
         specify the next page token using the [pageToken] parameter."]
  relational_databases : relational_database_list option;
      [@ocaml.doc "An object describing the result of your get relational databases request."]
}
[@@ocaml.doc ""]

type nonrec get_relational_databases_request = {
  page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ To get a page token, perform an initial [GetRelationalDatabases] request. If your \
         results are paginated, the response will return a next page token that you can specify as \
         the page token in a subsequent request."]
}
[@@ocaml.doc ""]

type nonrec get_relational_database_parameters_result = {
  next_page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ A next page token is not returned if there are no more results to display.\n\n\
        \ To get the next page of results, perform another [GetRelationalDatabaseParameters] \
         request and specify the next page token using the [pageToken] parameter."]
  parameters : relational_database_parameter_list option;
      [@ocaml.doc
        "An object describing the result of your get relational database parameters request."]
}
[@@ocaml.doc ""]

type nonrec get_relational_database_parameters_request = {
  page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ To get a page token, perform an initial [GetRelationalDatabaseParameters] request. If \
         your results are paginated, the response will return a next page token that you can \
         specify as the page token in a subsequent request."]
  relational_database_name : resource_name;
      [@ocaml.doc "The name of your database for which to get parameters."]
}
[@@ocaml.doc ""]

type nonrec get_relational_database_metric_data_result = {
  metric_data : metric_datapoint_list option;
      [@ocaml.doc "An array of objects that describe the metric data returned."]
  metric_name : relational_database_metric_name option;
      [@ocaml.doc "The name of the metric returned."]
}
[@@ocaml.doc ""]

type nonrec get_relational_database_metric_data_request = {
  statistics : metric_statistic_list;
      [@ocaml.doc
        "The statistic for the metric.\n\n\
        \ The following statistics are available:\n\n\
        \ \n\
         {ul {- [Minimum] - The lowest value observed during the specified period. Use this value \
         to determine low volumes of activity for your application.} {- [Maximum] - The highest \
         value observed during the specified period. Use this value to determine high volumes of \
         activity for your application.} {- [Sum] - All values submitted for the matching metric \
         added together. You can use this statistic to determine the total volume of a metric.} {- \
         [Average] - The value of Sum / SampleCount during the specified period. By comparing this \
         statistic with the Minimum and Maximum values, you can determine the full scope of a \
         metric and how close the average use is to the Minimum and Maximum values. This \
         comparison helps you to know when to increase or decrease your resources.} {- \
         [SampleCount] - The count, or number, of data points used for the statistical \
         calculation.}}"]
  unit_ : metric_unit;
      [@ocaml.doc
        "The unit for the metric data request. Valid units depend on the metric data being \
         requested. For the valid units with each available metric, see the \
         {!type-get_relational_database_metric_data_request.metric_name} parameter."]
  end_time : iso_date;
      [@ocaml.doc
        "The end of the time interval from which to get metric data.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Specified in Coordinated Universal Time (UTC).} {- Specified in the Unix time \
         format.\n\n\
        \ For example, if you wish to use an end time of October 1, 2018, at 8 PM UTC, then you \
         input [1538424000] as the end time.}}"]
  start_time : iso_date;
      [@ocaml.doc
        "The start of the time interval from which to get metric data.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Specified in Coordinated Universal Time (UTC).} {- Specified in the Unix time \
         format.\n\n\
        \ For example, if you wish to use a start time of October 1, 2018, at 8 PM UTC, then you \
         input [1538424000] as the start time.}}"]
  period : metric_period;
      [@ocaml.doc
        "The granularity, in seconds, of the returned data points.\n\n\
        \ All relational database metric data is available in 1-minute (60 seconds) granularity."]
  metric_name : relational_database_metric_name;
      [@ocaml.doc
        "The metric for which you want to return information.\n\n\
        \ Valid relational database metric names are listed below, along with the most useful \
         {!type-get_relational_database_metric_data_request.statistics} to include in your \
         request, and the published {!type-get_relational_database_metric_data_request.unit_} \
         value. All relational database metric data is available in 1-minute (60 seconds) \
         granularity.\n\n\
        \ \n\
         {ul {- {b  [CPUUtilization] } - The percentage of CPU utilization currently in use on the \
         database.\n\n\
        \  [Statistics]: The most useful statistics are [Maximum] and [Average].\n\n\
        \  [Unit]: The published unit is [Percent].} {- {b  [DatabaseConnections] } - The number \
         of database connections in use.\n\n\
        \  [Statistics]: The most useful statistics are [Maximum] and [Sum].\n\n\
        \  [Unit]: The published unit is [Count].} {- {b  [DiskQueueDepth] } - The number of \
         outstanding IOs (read/write requests) that are waiting to access the disk.\n\n\
        \  [Statistics]: The most useful statistic is [Sum].\n\n\
        \  [Unit]: The published unit is [Count].} {- {b  [FreeStorageSpace] } - The amount of \
         available storage space.\n\n\
        \  [Statistics]: The most useful statistic is [Sum].\n\n\
        \  [Unit]: The published unit is [Bytes].} {- {b  [NetworkReceiveThroughput] } - The \
         incoming (Receive) network traffic on the database, including both customer database \
         traffic and AWS traffic used for monitoring and replication.\n\n\
        \  [Statistics]: The most useful statistic is [Average].\n\n\
        \  [Unit]: The published unit is [Bytes/Second].} {- {b  [NetworkTransmitThroughput] } - \
         The outgoing (Transmit) network traffic on the database, including both customer database \
         traffic and AWS traffic used for monitoring and replication.\n\n\
        \  [Statistics]: The most useful statistic is [Average].\n\n\
        \  [Unit]: The published unit is [Bytes/Second].}}"]
  relational_database_name : resource_name;
      [@ocaml.doc "The name of your database from which to get metric data."]
}
[@@ocaml.doc ""]

type nonrec get_relational_database_master_user_password_result = {
  created_at : iso_date option;
      [@ocaml.doc
        "The timestamp when the specified version of the master user password was created."]
  master_user_password : sensitive_string option;
      [@ocaml.doc "The master user password for the [password version] specified."]
}
[@@ocaml.doc ""]

type nonrec get_relational_database_master_user_password_request = {
  password_version : relational_database_password_version option;
      [@ocaml.doc
        "The password version to return.\n\n\
        \ Specifying [CURRENT] or [PREVIOUS] returns the current or previous passwords \
         respectively. Specifying [PENDING] returns the newest version of the password that will \
         rotate to [CURRENT]. After the [PENDING] password rotates to [CURRENT], the [PENDING] \
         password is no longer available.\n\n\
        \ Default: [CURRENT]"]
  relational_database_name : resource_name;
      [@ocaml.doc "The name of your database for which to get the master user password."]
}
[@@ocaml.doc ""]

type nonrec get_relational_database_log_streams_result = {
  log_streams : string_list option;
      [@ocaml.doc
        "An object describing the result of your get relational database log streams request."]
}
[@@ocaml.doc ""]

type nonrec get_relational_database_log_streams_request = {
  relational_database_name : resource_name;
      [@ocaml.doc "The name of your database for which to get log streams."]
}
[@@ocaml.doc ""]

type nonrec get_relational_database_log_events_result = {
  next_forward_token : string_ option;
      [@ocaml.doc
        "A token used for advancing to the next page of results from your get relational database \
         log events request."]
  next_backward_token : string_ option;
      [@ocaml.doc
        "A token used for advancing to the previous page of results from your get relational \
         database log events request."]
  resource_log_events : log_event_list option;
      [@ocaml.doc
        "An object describing the result of your get relational database log events request."]
}
[@@ocaml.doc ""]

type nonrec get_relational_database_log_events_request = {
  page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next or previous page of results from your request.\n\n\
        \ To get a page token, perform an initial [GetRelationalDatabaseLogEvents] request. If \
         your results are paginated, the response will return a next forward token and/or next \
         backward token that you can specify as the page token in a subsequent request."]
  start_from_head : boolean_ option;
      [@ocaml.doc
        "Parameter to specify if the log should start from head or tail. If [true] is specified, \
         the log event starts from the head of the log. If [false] is specified, the log event \
         starts from the tail of the log.\n\n\
        \  For PostgreSQL, the default value of [false] is the only option available."]
  end_time : iso_date option;
      [@ocaml.doc
        "The end of the time interval from which to get log events.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Specified in Coordinated Universal Time (UTC).} {- Specified in the Unix time \
         format.\n\n\
        \ For example, if you wish to use an end time of October 1, 2018, at 8 PM UTC, then you \
         input [1538424000] as the end time.}}"]
  start_time : iso_date option;
      [@ocaml.doc
        "The start of the time interval from which to get log events.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Specified in Coordinated Universal Time (UTC).} {- Specified in the Unix time \
         format.\n\n\
        \ For example, if you wish to use a start time of October 1, 2018, at 8 PM UTC, then you \
         input [1538424000] as the start time.}}"]
  log_stream_name : string_;
      [@ocaml.doc
        "The name of the log stream.\n\n\
        \ Use the [get relational database log streams] operation to get a list of available log \
         streams."]
  relational_database_name : resource_name;
      [@ocaml.doc "The name of your database for which to get log events."]
}
[@@ocaml.doc ""]

type nonrec get_relational_database_events_result = {
  next_page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ A next page token is not returned if there are no more results to display.\n\n\
        \ To get the next page of results, perform another [GetRelationalDatabaseEvents] request \
         and specify the next page token using the [pageToken] parameter."]
  relational_database_events : relational_database_event_list option;
      [@ocaml.doc "An object describing the result of your get relational database events request."]
}
[@@ocaml.doc ""]

type nonrec get_relational_database_events_request = {
  page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ To get a page token, perform an initial [GetRelationalDatabaseEvents] request. If your \
         results are paginated, the response will return a next page token that you can specify as \
         the page token in a subsequent request."]
  duration_in_minutes : integer option;
      [@ocaml.doc
        "The number of minutes in the past from which to retrieve events. For example, to get all \
         events from the past 2 hours, enter 120.\n\n\
        \ Default: [60] \n\n\
        \ The minimum is 1 and the maximum is 14 days (20160 minutes)."]
  relational_database_name : resource_name;
      [@ocaml.doc "The name of the database from which to get events."]
}
[@@ocaml.doc ""]

type nonrec get_relational_database_bundles_result = {
  next_page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ A next page token is not returned if there are no more results to display.\n\n\
        \ To get the next page of results, perform another [GetRelationalDatabaseBundles] request \
         and specify the next page token using the [pageToken] parameter."]
  bundles : relational_database_bundle_list option;
      [@ocaml.doc
        "An object describing the result of your get relational database bundles request."]
}
[@@ocaml.doc ""]

type nonrec get_relational_database_bundles_request = {
  include_inactive : boolean_ option;
      [@ocaml.doc
        "A Boolean value that indicates whether to include inactive (unavailable) bundles in the \
         response of your request."]
  page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ To get a page token, perform an initial [GetRelationalDatabaseBundles] request. If your \
         results are paginated, the response will return a next page token that you can specify as \
         the page token in a subsequent request."]
}
[@@ocaml.doc ""]

type nonrec get_relational_database_blueprints_result = {
  next_page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ A next page token is not returned if there are no more results to display.\n\n\
        \ To get the next page of results, perform another [GetRelationalDatabaseBlueprints] \
         request and specify the next page token using the [pageToken] parameter."]
  blueprints : relational_database_blueprint_list option;
      [@ocaml.doc
        "An object describing the result of your get relational database blueprints request."]
}
[@@ocaml.doc ""]

type nonrec get_relational_database_blueprints_request = {
  page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ To get a page token, perform an initial [GetRelationalDatabaseBlueprints] request. If \
         your results are paginated, the response will return a next page token that you can \
         specify as the page token in a subsequent request."]
}
[@@ocaml.doc ""]

type nonrec get_relational_database_result = {
  relational_database : relational_database option;
      [@ocaml.doc "An object describing the specified database."]
}
[@@ocaml.doc ""]

type nonrec get_relational_database_request = {
  relational_database_name : resource_name;
      [@ocaml.doc "The name of the database that you are looking up."]
}
[@@ocaml.doc ""]

type nonrec get_regions_result = {
  regions : region_list option;
      [@ocaml.doc
        "An array of key-value pairs containing information about your get regions request."]
}
[@@ocaml.doc ""]

type nonrec get_regions_request = {
  include_relational_database_availability_zones : boolean_ option;
      [@ocaml.doc
        "A Boolean value indicating whether to also include Availability Zones for databases in \
         your get regions request. Availability Zones are indicated with a letter ([us-east-2a])."]
  include_availability_zones : boolean_ option;
      [@ocaml.doc
        "A Boolean value indicating whether to also include Availability Zones in your get regions \
         request. Availability Zones are indicated with a letter: [us-east-2a]."]
}
[@@ocaml.doc ""]

type nonrec get_operations_for_resource_result = {
  next_page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ A next page token is not returned if there are no more results to display.\n\n\
        \ To get the next page of results, perform another [GetOperationsForResource] request and \
         specify the next page token using the [pageToken] parameter."]
  next_page_count : string_ option;
      [@ocaml.doc
        "(Discontinued) Returns the number of pages of results that remain.\n\n\
        \  In releases prior to June 12, 2017, this parameter returned [null] by the API. It is \
         now discontinued, and the API returns the [next page token] parameter instead."]
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec get_operations_for_resource_request = {
  page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ To get a page token, perform an initial [GetOperationsForResource] request. If your \
         results are paginated, the response will return a next page token that you can specify as \
         the page token in a subsequent request."]
  resource_name : resource_name;
      [@ocaml.doc "The name of the resource for which you are requesting information."]
}
[@@ocaml.doc ""]

type nonrec get_operations_result = {
  next_page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ A next page token is not returned if there are no more results to display.\n\n\
        \ To get the next page of results, perform another [GetOperations] request and specify the \
         next page token using the [pageToken] parameter."]
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec get_operations_request = {
  page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ To get a page token, perform an initial [GetOperations] request. If your results are \
         paginated, the response will return a next page token that you can specify as the page \
         token in a subsequent request."]
}
[@@ocaml.doc ""]

type nonrec get_operation_result = {
  operation : operation option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec get_operation_request = {
  operation_id : non_empty_string; [@ocaml.doc "A GUID used to identify the operation."]
}
[@@ocaml.doc ""]

type nonrec get_load_balancer_tls_policies_result = {
  next_page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ A next page token is not returned if there are no more results to display.\n\n\
        \ To get the next page of results, perform another [GetLoadBalancerTlsPolicies] request \
         and specify the next page token using the [pageToken] parameter."]
  tls_policies : load_balancer_tls_policy_list option;
      [@ocaml.doc "An array of objects that describe the TLS security policies that are available."]
}
[@@ocaml.doc ""]

type nonrec get_load_balancer_tls_policies_request = {
  page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ To get a page token, perform an initial [GetLoadBalancerTlsPolicies] request. If your \
         results are paginated, the response will return a next page token that you can specify as \
         the page token in a subsequent request."]
}
[@@ocaml.doc ""]

type nonrec get_load_balancer_tls_certificates_result = {
  tls_certificates : load_balancer_tls_certificate_list option;
      [@ocaml.doc
        "An array of LoadBalancerTlsCertificate objects describing your SSL/TLS certificates."]
}
[@@ocaml.doc ""]

type nonrec get_load_balancer_tls_certificates_request = {
  load_balancer_name : resource_name;
      [@ocaml.doc "The name of the load balancer you associated with your SSL/TLS certificate."]
}
[@@ocaml.doc ""]

type nonrec get_load_balancers_result = {
  next_page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ A next page token is not returned if there are no more results to display.\n\n\
        \ To get the next page of results, perform another [GetLoadBalancers] request and specify \
         the next page token using the [pageToken] parameter."]
  load_balancers : load_balancer_list option;
      [@ocaml.doc "An array of LoadBalancer objects describing your load balancers."]
}
[@@ocaml.doc ""]

type nonrec get_load_balancers_request = {
  page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ To get a page token, perform an initial [GetLoadBalancers] request. If your results are \
         paginated, the response will return a next page token that you can specify as the page \
         token in a subsequent request."]
}
[@@ocaml.doc ""]

type nonrec get_load_balancer_metric_data_result = {
  metric_data : metric_datapoint_list option;
      [@ocaml.doc "An array of objects that describe the metric data returned."]
  metric_name : load_balancer_metric_name option; [@ocaml.doc "The name of the metric returned."]
}
[@@ocaml.doc ""]

type nonrec get_load_balancer_metric_data_request = {
  statistics : metric_statistic_list;
      [@ocaml.doc
        "The statistic for the metric.\n\n\
        \ The following statistics are available:\n\n\
        \ \n\
         {ul {- [Minimum] - The lowest value observed during the specified period. Use this value \
         to determine low volumes of activity for your application.} {- [Maximum] - The highest \
         value observed during the specified period. Use this value to determine high volumes of \
         activity for your application.} {- [Sum] - All values submitted for the matching metric \
         added together. You can use this statistic to determine the total volume of a metric.} {- \
         [Average] - The value of Sum / SampleCount during the specified period. By comparing this \
         statistic with the Minimum and Maximum values, you can determine the full scope of a \
         metric and how close the average use is to the Minimum and Maximum values. This \
         comparison helps you to know when to increase or decrease your resources.} {- \
         [SampleCount] - The count, or number, of data points used for the statistical \
         calculation.}}"]
  unit_ : metric_unit;
      [@ocaml.doc
        "The unit for the metric data request. Valid units depend on the metric data being \
         requested. For the valid units with each available metric, see the \
         {!type-get_load_balancer_metric_data_request.metric_name} parameter."]
  end_time : timestamp; [@ocaml.doc "The end time of the period."]
  start_time : timestamp; [@ocaml.doc "The start time of the period."]
  period : metric_period; [@ocaml.doc "The granularity, in seconds, of the returned data points."]
  metric_name : load_balancer_metric_name;
      [@ocaml.doc
        "The metric for which you want to return information.\n\n\
        \ Valid load balancer metric names are listed below, along with the most useful \
         {!type-get_load_balancer_metric_data_request.statistics} to include in your request, and \
         the published {!type-get_load_balancer_metric_data_request.unit_} value.\n\n\
        \ \n\
         {ul {- {b  [ClientTLSNegotiationErrorCount] } - The number of TLS connections initiated \
         by the client that did not establish a session with the load balancer due to a TLS error \
         generated by the load balancer. Possible causes include a mismatch of ciphers or \
         protocols.\n\n\
        \  [Statistics]: The most useful statistic is [Sum].\n\n\
        \  [Unit]: The published unit is [Count].} {- {b  [HealthyHostCount] } - The number of \
         target instances that are considered healthy.\n\n\
        \  [Statistics]: The most useful statistic are [Average], [Minimum], and [Maximum].\n\n\
        \  [Unit]: The published unit is [Count].} {- {b  [HTTPCode_Instance_2XX_Count] } - The \
         number of HTTP 2XX response codes generated by the target instances. This does not \
         include any response codes generated by the load balancer.\n\n\
        \  [Statistics]: The most useful statistic is [Sum]. Note that [Minimum], [Maximum], and \
         [Average] all return [1].\n\n\
        \  [Unit]: The published unit is [Count].} {- {b  [HTTPCode_Instance_3XX_Count] } - The \
         number of HTTP 3XX response codes generated by the target instances. This does not \
         include any response codes generated by the load balancer.\n\n\
        \  [Statistics]: The most useful statistic is [Sum]. Note that [Minimum], [Maximum], and \
         [Average] all return [1].\n\n\
        \  [Unit]: The published unit is [Count].} {- {b  [HTTPCode_Instance_4XX_Count] } - The \
         number of HTTP 4XX response codes generated by the target instances. This does not \
         include any response codes generated by the load balancer.\n\n\
        \  [Statistics]: The most useful statistic is [Sum]. Note that [Minimum], [Maximum], and \
         [Average] all return [1].\n\n\
        \  [Unit]: The published unit is [Count].} {- {b  [HTTPCode_Instance_5XX_Count] } - The \
         number of HTTP 5XX response codes generated by the target instances. This does not \
         include any response codes generated by the load balancer.\n\n\
        \  [Statistics]: The most useful statistic is [Sum]. Note that [Minimum], [Maximum], and \
         [Average] all return [1].\n\n\
        \  [Unit]: The published unit is [Count].} {- {b  [HTTPCode_LB_4XX_Count] } - The number \
         of HTTP 4XX client error codes that originated from the load balancer. Client errors are \
         generated when requests are malformed or incomplete. These requests were not received by \
         the target instance. This count does not include response codes generated by the target \
         instances.\n\n\
        \  [Statistics]: The most useful statistic is [Sum]. Note that [Minimum], [Maximum], and \
         [Average] all return [1].\n\n\
        \  [Unit]: The published unit is [Count].} {- {b  [HTTPCode_LB_5XX_Count] } - The number \
         of HTTP 5XX server error codes that originated from the load balancer. This does not \
         include any response codes generated by the target instance. This metric is reported if \
         there are no healthy instances attached to the load balancer, or if the request rate \
         exceeds the capacity of the instances (spillover) or the load balancer.\n\n\
        \  [Statistics]: The most useful statistic is [Sum]. Note that [Minimum], [Maximum], and \
         [Average] all return [1].\n\n\
        \  [Unit]: The published unit is [Count].} {- {b  [InstanceResponseTime] } - The time \
         elapsed, in seconds, after the request leaves the load balancer until a response from the \
         target instance is received.\n\n\
        \  [Statistics]: The most useful statistic is [Average].\n\n\
        \  [Unit]: The published unit is [Seconds].} {- {b  [RejectedConnectionCount] } - The \
         number of connections that were rejected because the load balancer had reached its \
         maximum number of connections.\n\n\
        \  [Statistics]: The most useful statistic is [Sum].\n\n\
        \  [Unit]: The published unit is [Count].} {- {b  [RequestCount] } - The number of \
         requests processed over IPv4. This count includes only the requests with a response \
         generated by a target instance of the load balancer.\n\n\
        \  [Statistics]: The most useful statistic is [Sum]. Note that [Minimum], [Maximum], and \
         [Average] all return [1].\n\n\
        \  [Unit]: The published unit is [Count].} {- {b  [UnhealthyHostCount] } - The number of \
         target instances that are considered unhealthy.\n\n\
        \  [Statistics]: The most useful statistic are [Average], [Minimum], and [Maximum].\n\n\
        \  [Unit]: The published unit is [Count].}}"]
  load_balancer_name : resource_name; [@ocaml.doc "The name of the load balancer."]
}
[@@ocaml.doc ""]

type nonrec get_load_balancer_result = {
  load_balancer : load_balancer option;
      [@ocaml.doc "An object containing information about your load balancer."]
}
[@@ocaml.doc ""]

type nonrec get_load_balancer_request = {
  load_balancer_name : resource_name; [@ocaml.doc "The name of the load balancer."]
}
[@@ocaml.doc ""]

type nonrec key_pair = {
  fingerprint : base64 option; [@ocaml.doc "The RSA fingerprint of the key pair."]
  tags : tag_list option;
      [@ocaml.doc
        "The tag keys and optional values for the resource. For more information about tags in \
         Lightsail, see the {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-tags }Amazon \
         Lightsail Developer Guide}."]
  resource_type : resource_type option; [@ocaml.doc "The resource type (usually {!type-key_pair})."]
  location : resource_location option;
      [@ocaml.doc "The region name and Availability Zone where the key pair was created."]
  created_at : iso_date option;
      [@ocaml.doc "The timestamp when the key pair was created ([1479816991.349])."]
  support_code : string_ option;
      [@ocaml.doc
        "The support code. Include this code in your email to support when you have questions \
         about an instance or another resource in Lightsail. This code enables our support team to \
         look up your Lightsail information more easily."]
  arn : non_empty_string option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the key pair \
         ([arn:aws:lightsail:us-east-2:123456789101:KeyPair/05859e3d-331d-48ba-9034-12345EXAMPLE])."]
  name : resource_name option; [@ocaml.doc "The friendly name of the SSH key pair."]
}
[@@ocaml.doc "Describes an SSH key pair."]

type nonrec key_pair_list = key_pair list [@@ocaml.doc ""]

type nonrec get_key_pairs_result = {
  next_page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ A next page token is not returned if there are no more results to display.\n\n\
        \ To get the next page of results, perform another [GetKeyPairs] request and specify the \
         next page token using the [pageToken] parameter."]
  key_pairs : key_pair_list option;
      [@ocaml.doc "An array of key-value pairs containing information about the key pairs."]
}
[@@ocaml.doc ""]

type nonrec get_key_pairs_request = {
  include_default_key_pair : boolean_ option;
      [@ocaml.doc
        "A Boolean value that indicates whether to include the default key pair in the response of \
         your request."]
  page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ To get a page token, perform an initial [GetKeyPairs] request. If your results are \
         paginated, the response will return a next page token that you can specify as the page \
         token in a subsequent request."]
}
[@@ocaml.doc ""]

type nonrec get_key_pair_result = {
  key_pair : key_pair option;
      [@ocaml.doc "An array of key-value pairs containing information about the key pair."]
}
[@@ocaml.doc ""]

type nonrec get_key_pair_request = {
  key_pair_name : resource_name;
      [@ocaml.doc "The name of the key pair for which you are requesting information."]
}
[@@ocaml.doc ""]

type nonrec instance_state = {
  name : string_ option; [@ocaml.doc "The state of the instance ([running] or [pending])."]
  code : integer option; [@ocaml.doc "The status code for the instance."]
}
[@@ocaml.doc "Describes the virtual private server (or {i instance}) status."]

type nonrec get_instance_state_result = {
  state : instance_state option; [@ocaml.doc "The state of the instance."]
}
[@@ocaml.doc ""]

type nonrec get_instance_state_request = {
  instance_name : resource_name;
      [@ocaml.doc "The name of the instance to get state information about."]
}
[@@ocaml.doc ""]

type nonrec instance_snapshot_state =
  | Available [@ocaml.doc ""]
  | Error_ [@ocaml.doc ""]
  | Pending [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec add_on = {
  duration : string_ option;
      [@ocaml.doc
        "The amount of idle time in minutes after which your virtual computer will automatically \
         stop.\n\n\
        \  This add-on only applies to Lightsail for Research resources."]
  threshold : string_ option;
      [@ocaml.doc
        "The trigger threshold of the action.\n\n\
        \  This add-on only applies to Lightsail for Research resources."]
  next_snapshot_time_of_day : time_of_day option;
      [@ocaml.doc
        "The next daily time an automatic snapshot will be created.\n\n\
        \ The time shown is in [HH:00] format, and in Coordinated Universal Time (UTC).\n\n\
        \ The snapshot is automatically created between the time shown and up to 45 minutes after."]
  snapshot_time_of_day : time_of_day option;
      [@ocaml.doc
        "The daily time when an automatic snapshot is created.\n\n\
        \ The time shown is in [HH:00] format, and in Coordinated Universal Time (UTC).\n\n\
        \ The snapshot is automatically created between the time shown and up to 45 minutes after."]
  status : string_ option; [@ocaml.doc "The status of the add-on."]
  name : string_ option; [@ocaml.doc "The name of the add-on."]
}
[@@ocaml.doc "Describes an add-on that is enabled for an Amazon Lightsail resource."]

type nonrec add_on_list = add_on list [@@ocaml.doc ""]

type nonrec disk_state =
  | Unknown [@ocaml.doc ""]
  | InUse [@ocaml.doc ""]
  | Available [@ocaml.doc ""]
  | Error_ [@ocaml.doc ""]
  | Pending [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec auto_mount_status =
  | NotMounted [@ocaml.doc ""]
  | Mounted [@ocaml.doc ""]
  | Pending [@ocaml.doc ""]
  | Failed [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec disk = {
  auto_mount_status : auto_mount_status option;
      [@ocaml.doc
        "The status of automatically mounting a storage disk to a virtual computer.\n\n\
        \  This parameter only applies to Lightsail for Research resources."]
  gb_in_use : integer option;
      [@ocaml.doc
        "(Discontinued) The number of GB in use by the disk.\n\n\
        \  In releases prior to November 14, 2017, this parameter was not included in the API \
         response. It is now discontinued."]
  attachment_state : string_ option;
      [@ocaml.doc
        "(Discontinued) The attachment state of the disk.\n\n\
        \  In releases prior to November 14, 2017, this parameter returned [attached] for system \
         disks in the API response. It is now discontinued, but still included in the response. \
         Use {!type-disk.is_attached} instead."]
  is_attached : boolean_ option;
      [@ocaml.doc "A Boolean value indicating whether the disk is attached."]
  attached_to : resource_name option; [@ocaml.doc "The resources to which the disk is attached."]
  state : disk_state option; [@ocaml.doc "Describes the status of the disk."]
  path : string_ option; [@ocaml.doc "The disk path."]
  iops : integer option; [@ocaml.doc "The input/output operations per second (IOPS) of the disk."]
  is_system_disk : boolean_ option;
      [@ocaml.doc
        "A Boolean value indicating whether this disk is a system disk (has an operating system \
         loaded on it)."]
  size_in_gb : integer option; [@ocaml.doc "The size of the disk in GB."]
  add_ons : add_on_list option;
      [@ocaml.doc "An array of objects representing the add-ons enabled on the disk."]
  tags : tag_list option;
      [@ocaml.doc
        "The tag keys and optional values for the resource. For more information about tags in \
         Lightsail, see the {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-tags }Amazon \
         Lightsail Developer Guide}."]
  resource_type : resource_type option; [@ocaml.doc "The Lightsail resource type ({!type-disk})."]
  location : resource_location option;
      [@ocaml.doc "The AWS Region and Availability Zone where the disk is located."]
  created_at : iso_date option; [@ocaml.doc "The date when the disk was created."]
  support_code : string_ option;
      [@ocaml.doc
        "The support code. Include this code in your email to support when you have questions \
         about an instance or another resource in Lightsail. This code enables our support team to \
         look up your Lightsail information more easily."]
  arn : non_empty_string option; [@ocaml.doc "The Amazon Resource Name (ARN) of the disk."]
  name : resource_name option; [@ocaml.doc "The unique name of the disk."]
}
[@@ocaml.doc "Describes a block storage disk."]

type nonrec disk_list = disk list [@@ocaml.doc ""]

type nonrec instance_snapshot = {
  size_in_gb : integer option; [@ocaml.doc "The size in GB of the SSD."]
  is_from_auto_snapshot : boolean_ option;
      [@ocaml.doc
        "A Boolean value indicating whether the snapshot was created from an automatic snapshot."]
  from_bundle_id : string_ option;
      [@ocaml.doc "The bundle ID from which you created the snapshot ([micro_x_x])."]
  from_blueprint_id : string_ option;
      [@ocaml.doc
        "The blueprint ID from which you created the snapshot ([amazon_linux_2023]). A blueprint \
         is a virtual private server (or {i instance}) image used to create instances quickly."]
  from_instance_arn : non_empty_string option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the instance from which the snapshot was created \
         ([arn:aws:lightsail:us-east-2:123456789101:Instance/64b8404c-ccb1-430b-8daf-12345EXAMPLE])."]
  from_instance_name : resource_name option;
      [@ocaml.doc "The instance from which the snapshot was created."]
  from_attached_disks : disk_list option;
      [@ocaml.doc "An array of disk objects containing information about all block storage disks."]
  progress : string_ option;
      [@ocaml.doc
        "The progress of the snapshot.\n\n\
        \  This is populated only for disk snapshots, and is [null] for instance snapshots."]
  state : instance_snapshot_state option; [@ocaml.doc "The state the snapshot is in."]
  tags : tag_list option;
      [@ocaml.doc
        "The tag keys and optional values for the resource. For more information about tags in \
         Lightsail, see the {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-tags }Amazon \
         Lightsail Developer Guide}."]
  resource_type : resource_type option;
      [@ocaml.doc "The type of resource (usually {!type-instance_snapshot})."]
  location : resource_location option;
      [@ocaml.doc "The region name and Availability Zone where you created the snapshot."]
  created_at : iso_date option;
      [@ocaml.doc "The timestamp when the snapshot was created ([1479907467.024])."]
  support_code : string_ option;
      [@ocaml.doc
        "The support code. Include this code in your email to support when you have questions \
         about an instance or another resource in Lightsail. This code enables our support team to \
         look up your Lightsail information more easily."]
  arn : non_empty_string option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the snapshot \
         ([arn:aws:lightsail:us-east-2:123456789101:InstanceSnapshot/d23b5706-3322-4d83-81e5-12345EXAMPLE])."]
  name : resource_name option; [@ocaml.doc "The name of the snapshot."]
}
[@@ocaml.doc "Describes an instance snapshot."]

type nonrec instance_snapshot_list = instance_snapshot list [@@ocaml.doc ""]

type nonrec get_instance_snapshots_result = {
  next_page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ A next page token is not returned if there are no more results to display.\n\n\
        \ To get the next page of results, perform another [GetInstanceSnapshots] request and \
         specify the next page token using the [pageToken] parameter."]
  instance_snapshots : instance_snapshot_list option;
      [@ocaml.doc
        "An array of key-value pairs containing information about the results of your get instance \
         snapshots request."]
}
[@@ocaml.doc ""]

type nonrec get_instance_snapshots_request = {
  page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ To get a page token, perform an initial [GetInstanceSnapshots] request. If your results \
         are paginated, the response will return a next page token that you can specify as the \
         page token in a subsequent request."]
}
[@@ocaml.doc ""]

type nonrec get_instance_snapshot_result = {
  instance_snapshot : instance_snapshot option;
      [@ocaml.doc
        "An array of key-value pairs containing information about the results of your get instance \
         snapshot request."]
}
[@@ocaml.doc ""]

type nonrec get_instance_snapshot_request = {
  instance_snapshot_name : resource_name;
      [@ocaml.doc "The name of the snapshot for which you are requesting information."]
}
[@@ocaml.doc ""]

type nonrec ipv6_address = string [@@ocaml.doc ""]

type nonrec ipv6_address_list = ipv6_address list [@@ocaml.doc ""]

type nonrec instance_hardware = {
  ram_size_in_gb : float_ option; [@ocaml.doc "The amount of RAM in GB on the instance ([1.0])."]
  disks : disk_list option; [@ocaml.doc "The disks attached to the instance."]
  cpu_count : integer option; [@ocaml.doc "The number of vCPUs the instance has."]
}
[@@ocaml.doc "Describes the hardware for the instance."]

type nonrec access_direction = Outbound [@ocaml.doc ""] | Inbound [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec instance_port_info = {
  cidr_list_aliases : string_list option;
      [@ocaml.doc
        "An alias that defines access for a preconfigured range of IP addresses.\n\n\
        \ The only alias currently supported is [lightsail-connect], which allows IP addresses of \
         the browser-based RDP/SSH client in the Lightsail console to connect to your instance."]
  ipv6_cidrs : string_list option;
      [@ocaml.doc
        "The IPv6 address, or range of IPv6 addresses (in CIDR notation) that are allowed to \
         connect to an instance through the ports, and the protocol. Only devices with an IPv6 \
         address can connect to an instance through IPv6; otherwise, IPv4 should be used.\n\n\
        \  The {!type-instance_port_info.cidrs} parameter lists the IPv4 addresses that are \
         allowed to connect to an instance.\n\n\
        \  For more information about CIDR block notation, see {{: \
         https://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing#CIDR_notation }Classless \
         Inter-Domain Routing} on {i Wikipedia}."]
  cidrs : string_list option;
      [@ocaml.doc
        "The IPv4 address, or range of IPv4 addresses (in CIDR notation) that are allowed to \
         connect to an instance through the ports, and the protocol.\n\n\
        \  The {!type-instance_port_info.ipv6_cidrs} parameter lists the IPv6 addresses that are \
         allowed to connect to an instance.\n\n\
        \  For more information about CIDR block notation, see {{: \
         https://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing#CIDR_notation }Classless \
         Inter-Domain Routing} on {i Wikipedia}."]
  access_direction : access_direction option;
      [@ocaml.doc
        "The access direction ([inbound] or [outbound]).\n\n\
        \  Lightsail currently supports only [inbound] access direction."]
  common_name : string_ option; [@ocaml.doc "The common name of the port information."]
  access_type : port_access_type option; [@ocaml.doc "The type of access ([Public] or [Private])."]
  access_from : string_ option;
      [@ocaml.doc
        "The location from which access is allowed. For example, [Anywhere (0.0.0.0/0)], or \
         [Custom] if a specific IP address or range of IP addresses is allowed."]
  protocol : network_protocol option;
      [@ocaml.doc
        "The IP protocol name.\n\n\
        \ The name can be one of the following:\n\n\
        \ \n\
         {ul {- [tcp] - Transmission Control Protocol (TCP) provides reliable, ordered, and \
         error-checked delivery of streamed data between applications running on hosts \
         communicating by an IP network. If you have an application that doesn't require reliable \
         data stream service, use UDP instead.} {- [all] - All transport layer protocol types. For \
         more general information, see {{: https://en.wikipedia.org/wiki/Transport_layer \
         }Transport layer} on {i Wikipedia}.} {- [udp] - With User Datagram Protocol (UDP), \
         computer applications can send messages (or datagrams) to other hosts on an Internet \
         Protocol (IP) network. Prior communications are not required to set up transmission \
         channels or data paths. Applications that don't require reliable data stream service can \
         use UDP, which provides a connectionless datagram service that emphasizes reduced latency \
         over reliability. If you do require reliable data stream service, use TCP instead.} {- \
         [icmp] - Internet Control Message Protocol (ICMP) is used to send error messages and \
         operational information indicating success or failure when communicating with an \
         instance. For example, an error is indicated when an instance could not be reached. When \
         you specify [icmp] as the {!type-instance_port_info.protocol}, you must specify the ICMP \
         type using the {!type-instance_port_info.from_port} parameter, and ICMP code using the \
         {!type-instance_port_info.to_port} parameter.} {- [icmp6] - Internet Control Message \
         Protocol (ICMP) for IPv6. When you specify [icmp6] as the \
         {!type-instance_port_info.protocol}, you must specify the ICMP type using the \
         {!type-instance_port_info.from_port} parameter, and ICMP code using the \
         {!type-instance_port_info.to_port} parameter.}}"]
  to_port : port option;
      [@ocaml.doc
        "The last port in a range of open ports on an instance.\n\n\
        \ Allowed ports:\n\n\
        \ \n\
         {ul {- TCP and UDP - [0] to [65535]} {- ICMP - The ICMP code for IPv4 addresses. For \
         example, specify [8] as the {!type-instance_port_info.from_port} (ICMP type), and [-1] as \
         the {!type-instance_port_info.to_port} (ICMP code), to enable ICMP Ping. For more \
         information, see {{: \
         https://en.wikipedia.org/wiki/Internet_Control_Message_Protocol#Control_messages }Control \
         Messages} on {i Wikipedia}.} {- ICMPv6 - The ICMP code for IPv6 addresses. For example, \
         specify [128] as the {!type-instance_port_info.from_port} (ICMPv6 type), and [0] as \
         {!type-instance_port_info.to_port} (ICMPv6 code). For more information, see {{: \
         https://en.wikipedia.org/wiki/Internet_Control_Message_Protocol_for_IPv6 }Internet \
         Control Message Protocol for IPv6}.}}"]
  from_port : port option;
      [@ocaml.doc
        "The first port in a range of open ports on an instance.\n\n\
        \ Allowed ports:\n\n\
        \ \n\
         {ul {- TCP and UDP - [0] to [65535]} {- ICMP - The ICMP type for IPv4 addresses. For \
         example, specify [8] as the {!type-instance_port_info.from_port} (ICMP type), and [-1] as \
         the {!type-instance_port_info.to_port} (ICMP code), to enable ICMP Ping. For more \
         information, see {{: \
         https://en.wikipedia.org/wiki/Internet_Control_Message_Protocol#Control_messages }Control \
         Messages} on {i Wikipedia}.} {- ICMPv6 - The ICMP type for IPv6 addresses. For example, \
         specify [128] as the {!type-instance_port_info.from_port} (ICMPv6 type), and [0] as \
         {!type-instance_port_info.to_port} (ICMPv6 code). For more information, see {{: \
         https://en.wikipedia.org/wiki/Internet_Control_Message_Protocol_for_IPv6 }Internet \
         Control Message Protocol for IPv6}.}}"]
}
[@@ocaml.doc "Describes information about ports for an Amazon Lightsail instance."]

type nonrec instance_port_info_list = instance_port_info list [@@ocaml.doc ""]

type nonrec instance_networking = {
  ports : instance_port_info_list option;
      [@ocaml.doc
        "An array of key-value pairs containing information about the ports on the instance."]
  monthly_transfer : monthly_transfer option;
      [@ocaml.doc "The amount of data in GB allocated for monthly data transfers."]
}
[@@ocaml.doc "Describes monthly data transfer rates and port information for an instance."]

type nonrec instance_metadata_state = Applied [@ocaml.doc ""] | Pending [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec instance_metadata_options = {
  http_protocol_ipv6 : http_protocol_ipv6 option;
      [@ocaml.doc
        "Indicates whether the IPv6 endpoint for the instance metadata service is enabled or \
         disabled."]
  http_put_response_hop_limit : integer option;
      [@ocaml.doc
        "The desired HTTP PUT response hop limit for instance metadata requests. A larger number \
         means that the instance metadata requests can travel farther."]
  http_endpoint : http_endpoint option;
      [@ocaml.doc
        "Indicates whether the HTTP metadata endpoint on your instances is enabled or disabled.\n\n\
        \ If the value is [disabled], you cannot access your instance metadata."]
  http_tokens : http_tokens option;
      [@ocaml.doc
        "The state of token usage for your instance metadata requests.\n\n\
        \ If the state is [optional], you can choose whether to retrieve instance metadata with a \
         signed token header on your request. If you retrieve the IAM role credentials without a \
         token, the version 1.0 role credentials are returned. If you retrieve the IAM role \
         credentials by using a valid signed token, the version 2.0 role credentials are \
         returned.\n\n\
        \ If the state is [required], you must send a signed token header with all instance \
         metadata retrieval requests. In this state, retrieving the IAM role credential always \
         returns the version 2.0 credentials. The version 1.0 credentials are not available.\n\n\
        \  Not all instance blueprints in Lightsail support version 2.0 credentials. Use the \
         [MetadataNoToken] instance metric to track the number of calls to the instance metadata \
         service that are using version 1.0 credentials. For more information, see {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-viewing-instance-health-metrics \
         }Viewing instance metrics in Amazon Lightsail} in the {i Amazon Lightsail Developer \
         Guide}."]
  state : instance_metadata_state option;
      [@ocaml.doc
        "The state of the metadata option changes.\n\n\
        \ The following states are possible:\n\n\
        \ \n\
         {ul {- [pending] - The metadata options are being updated. The instance is not yet ready \
         to process metadata traffic with the new selection.} {- [applied] - The metadata options \
         have been successfully applied to the instance.}}"]
}
[@@ocaml.doc "The metadata options for the instance."]

type nonrec instance = {
  metadata_options : instance_metadata_options option;
      [@ocaml.doc "The metadata options for the Amazon Lightsail instance."]
  ssh_key_name : resource_name option;
      [@ocaml.doc
        "The name of the SSH key being used to connect to the instance ([LightsailDefaultKeyPair])."]
  username : non_empty_string option;
      [@ocaml.doc "The user name for connecting to the instance ([ec2-user])."]
  state : instance_state option;
      [@ocaml.doc "The status code and the state ([running]) for the instance."]
  networking : instance_networking option;
      [@ocaml.doc
        "Information about the public ports and monthly data transfer rates for the instance."]
  hardware : instance_hardware option;
      [@ocaml.doc "The size of the vCPU and the amount of RAM for the instance."]
  ip_address_type : ip_address_type option;
      [@ocaml.doc
        "The IP address type of the instance.\n\n\
        \ The possible values are [ipv4] for IPv4 only, [ipv6] for IPv6 only, and [dualstack] for \
         IPv4 and IPv6."]
  ipv6_addresses : ipv6_address_list option; [@ocaml.doc "The IPv6 addresses of the instance."]
  public_ip_address : ip_address option; [@ocaml.doc "The public IP address of the instance."]
  private_ip_address : ip_address option; [@ocaml.doc "The private IP address of the instance."]
  is_static_ip : boolean_ option;
      [@ocaml.doc
        "A Boolean value indicating whether this instance has a static IP assigned to it."]
  add_ons : add_on_list option;
      [@ocaml.doc "An array of objects representing the add-ons enabled on the instance."]
  bundle_id : non_empty_string option; [@ocaml.doc "The bundle for the instance ([micro_x_x])."]
  blueprint_name : non_empty_string option;
      [@ocaml.doc "The friendly name of the blueprint ([Amazon Linux 2023])."]
  blueprint_id : non_empty_string option; [@ocaml.doc "The blueprint ID ([amazon_linux_2023])."]
  tags : tag_list option;
      [@ocaml.doc
        "The tag keys and optional values for the resource. For more information about tags in \
         Lightsail, see the {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-tags }Amazon \
         Lightsail Developer Guide}."]
  resource_type : resource_type option;
      [@ocaml.doc "The type of resource (usually {!type-instance})."]
  location : resource_location option;
      [@ocaml.doc "The region name and Availability Zone where the instance is located."]
  created_at : iso_date option;
      [@ocaml.doc
        "The timestamp when the instance was created ([1479734909.17]) in Unix time format."]
  support_code : string_ option;
      [@ocaml.doc
        "The support code. Include this code in your email to support when you have questions \
         about an instance or another resource in Lightsail. This code enables our support team to \
         look up your Lightsail information more easily."]
  arn : non_empty_string option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the instance \
         ([arn:aws:lightsail:us-east-2:123456789101:Instance/244ad76f-8aad-4741-809f-12345EXAMPLE])."]
  name : resource_name option;
      [@ocaml.doc "The name the user gave the instance ([Amazon_Linux_2023-1])."]
}
[@@ocaml.doc "Describes an instance (a virtual private server)."]

type nonrec instance_list = instance list [@@ocaml.doc ""]

type nonrec get_instances_result = {
  next_page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ A next page token is not returned if there are no more results to display.\n\n\
        \ To get the next page of results, perform another [GetInstances] request and specify the \
         next page token using the [pageToken] parameter."]
  instances : instance_list option;
      [@ocaml.doc "An array of key-value pairs containing information about your instances."]
}
[@@ocaml.doc ""]

type nonrec get_instances_request = {
  page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ To get a page token, perform an initial [GetInstances] request. If your results are \
         paginated, the response will return a next page token that you can specify as the page \
         token in a subsequent request."]
}
[@@ocaml.doc ""]

type nonrec instance_port_state = {
  cidr_list_aliases : string_list option;
      [@ocaml.doc
        "An alias that defines access for a preconfigured range of IP addresses.\n\n\
        \ The only alias currently supported is [lightsail-connect], which allows IP addresses of \
         the browser-based RDP/SSH client in the Lightsail console to connect to your instance."]
  ipv6_cidrs : string_list option;
      [@ocaml.doc
        "The IPv6 address, or range of IPv6 addresses (in CIDR notation) that are allowed to \
         connect to an instance through the ports, and the protocol. Only devices with an IPv6 \
         address can connect to an instance through IPv6; otherwise, IPv4 should be used.\n\n\
        \  The {!type-instance_port_state.cidrs} parameter lists the IPv4 addresses that are \
         allowed to connect to an instance.\n\n\
        \  For more information about CIDR block notation, see {{: \
         https://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing#CIDR_notation }Classless \
         Inter-Domain Routing} on {i Wikipedia}."]
  cidrs : string_list option;
      [@ocaml.doc
        "The IPv4 address, or range of IPv4 addresses (in CIDR notation) that are allowed to \
         connect to an instance through the ports, and the protocol.\n\n\
        \  The {!type-instance_port_state.ipv6_cidrs} parameter lists the IPv6 addresses that are \
         allowed to connect to an instance.\n\n\
        \  For more information about CIDR block notation, see {{: \
         https://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing#CIDR_notation }Classless \
         Inter-Domain Routing} on {i Wikipedia}."]
  state : port_state option;
      [@ocaml.doc
        "Specifies whether the instance port is [open] or [closed].\n\n\
        \  The port state for Lightsail instances is always [open]."]
  protocol : network_protocol option;
      [@ocaml.doc
        "The IP protocol name.\n\n\
        \ The name can be one of the following:\n\n\
        \ \n\
         {ul {- [tcp] - Transmission Control Protocol (TCP) provides reliable, ordered, and \
         error-checked delivery of streamed data between applications running on hosts \
         communicating by an IP network. If you have an application that doesn't require reliable \
         data stream service, use UDP instead.} {- [all] - All transport layer protocol types. For \
         more general information, see {{: https://en.wikipedia.org/wiki/Transport_layer \
         }Transport layer} on {i Wikipedia}.} {- [udp] - With User Datagram Protocol (UDP), \
         computer applications can send messages (or datagrams) to other hosts on an Internet \
         Protocol (IP) network. Prior communications are not required to set up transmission \
         channels or data paths. Applications that don't require reliable data stream service can \
         use UDP, which provides a connectionless datagram service that emphasizes reduced latency \
         over reliability. If you do require reliable data stream service, use TCP instead.} {- \
         [icmp] - Internet Control Message Protocol (ICMP) is used to send error messages and \
         operational information indicating success or failure when communicating with an \
         instance. For example, an error is indicated when an instance could not be reached. When \
         you specify [icmp] as the {!type-instance_port_state.protocol}, you must specify the ICMP \
         type using the {!type-instance_port_state.from_port} parameter, and ICMP code using the \
         {!type-instance_port_state.to_port} parameter.} {- [icmp6] - Internet Control Message \
         Protocol (ICMP) for IPv6. When you specify [icmp6] as the \
         {!type-instance_port_state.protocol}, you must specify the ICMP type using the \
         {!type-instance_port_state.from_port} parameter, and ICMP code using the \
         {!type-instance_port_state.to_port} parameter.}}"]
  to_port : port option;
      [@ocaml.doc
        "The last port in a range of open ports on an instance.\n\n\
        \ Allowed ports:\n\n\
        \ \n\
         {ul {- TCP and UDP - [0] to [65535]} {- ICMP - The ICMP code for IPv4 addresses. For \
         example, specify [8] as the {!type-instance_port_state.from_port} (ICMP type), and [-1] \
         as the {!type-instance_port_state.to_port} (ICMP code), to enable ICMP Ping. For more \
         information, see {{: \
         https://en.wikipedia.org/wiki/Internet_Control_Message_Protocol#Control_messages }Control \
         Messages} on {i Wikipedia}.} {- ICMPv6 - The ICMP code for IPv6 addresses. For example, \
         specify [128] as the {!type-instance_port_state.from_port} (ICMPv6 type), and [0] as \
         {!type-instance_port_state.to_port} (ICMPv6 code). For more information, see {{: \
         https://en.wikipedia.org/wiki/Internet_Control_Message_Protocol_for_IPv6 }Internet \
         Control Message Protocol for IPv6}.}}"]
  from_port : port option;
      [@ocaml.doc
        "The first port in a range of open ports on an instance.\n\n\
        \ Allowed ports:\n\n\
        \ \n\
         {ul {- TCP and UDP - [0] to [65535]} {- ICMP - The ICMP type for IPv4 addresses. For \
         example, specify [8] as the {!type-instance_port_state.from_port} (ICMP type), and [-1] \
         as the {!type-instance_port_state.to_port} (ICMP code), to enable ICMP Ping. For more \
         information, see {{: \
         https://en.wikipedia.org/wiki/Internet_Control_Message_Protocol#Control_messages }Control \
         Messages} on {i Wikipedia}.} {- ICMPv6 - The ICMP type for IPv6 addresses. For example, \
         specify [128] as the {!type-instance_port_state.from_port} (ICMPv6 type), and [0] as \
         {!type-instance_port_state.to_port} (ICMPv6 code). For more information, see {{: \
         https://en.wikipedia.org/wiki/Internet_Control_Message_Protocol_for_IPv6 }Internet \
         Control Message Protocol for IPv6}.}}"]
}
[@@ocaml.doc
  "Describes open ports on an instance, the IP addresses allowed to connect to the instance \
   through the ports, and the protocol."]

type nonrec instance_port_state_list = instance_port_state list [@@ocaml.doc ""]

type nonrec get_instance_port_states_result = {
  port_states : instance_port_state_list option;
      [@ocaml.doc
        "An array of objects that describe the firewall port states for the specified instance."]
}
[@@ocaml.doc ""]

type nonrec get_instance_port_states_request = {
  instance_name : resource_name;
      [@ocaml.doc "The name of the instance for which to return firewall port states."]
}
[@@ocaml.doc ""]

type nonrec instance_metric_name =
  | MetadataNoToken [@ocaml.doc ""]
  | BurstCapacityPercentage [@ocaml.doc ""]
  | BurstCapacityTime [@ocaml.doc ""]
  | StatusCheckFailed_System [@ocaml.doc ""]
  | StatusCheckFailed_Instance [@ocaml.doc ""]
  | StatusCheckFailed [@ocaml.doc ""]
  | NetworkOut [@ocaml.doc ""]
  | NetworkIn [@ocaml.doc ""]
  | CPUUtilization [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec get_instance_metric_data_result = {
  metric_data : metric_datapoint_list option;
      [@ocaml.doc "An array of objects that describe the metric data returned."]
  metric_name : instance_metric_name option; [@ocaml.doc "The name of the metric returned."]
}
[@@ocaml.doc ""]

type nonrec get_instance_metric_data_request = {
  statistics : metric_statistic_list;
      [@ocaml.doc
        "The statistic for the metric.\n\n\
        \ The following statistics are available:\n\n\
        \ \n\
         {ul {- [Minimum] - The lowest value observed during the specified period. Use this value \
         to determine low volumes of activity for your application.} {- [Maximum] - The highest \
         value observed during the specified period. Use this value to determine high volumes of \
         activity for your application.} {- [Sum] - All values submitted for the matching metric \
         added together. You can use this statistic to determine the total volume of a metric.} {- \
         [Average] - The value of Sum / SampleCount during the specified period. By comparing this \
         statistic with the Minimum and Maximum values, you can determine the full scope of a \
         metric and how close the average use is to the Minimum and Maximum values. This \
         comparison helps you to know when to increase or decrease your resources.} {- \
         [SampleCount] - The count, or number, of data points used for the statistical \
         calculation.}}"]
  unit_ : metric_unit;
      [@ocaml.doc
        "The unit for the metric data request. Valid units depend on the metric data being \
         requested. For the valid units to specify with each available metric, see the \
         {!type-get_instance_metric_data_request.metric_name} parameter."]
  end_time : timestamp; [@ocaml.doc "The end time of the time period."]
  start_time : timestamp; [@ocaml.doc "The start time of the time period."]
  period : metric_period;
      [@ocaml.doc
        "The granularity, in seconds, of the returned data points.\n\n\
        \ The [StatusCheckFailed], [StatusCheckFailed_Instance], and [StatusCheckFailed_System] \
         instance metric data is available in 1-minute (60 seconds) granularity. All other \
         instance metric data is available in 5-minute (300 seconds) granularity."]
  metric_name : instance_metric_name;
      [@ocaml.doc
        "The metric for which you want to return information.\n\n\
        \ Valid instance metric names are listed below, along with the most useful \
         {!type-get_instance_metric_data_request.statistics} to include in your request, and the \
         published {!type-get_instance_metric_data_request.unit_} value.\n\n\
        \ \n\
         {ul {- {b  [BurstCapacityPercentage] } - The percentage of CPU performance available for \
         your instance to burst above its baseline. Your instance continuously accrues and \
         consumes burst capacity. Burst capacity stops accruing when your instance's \
         [BurstCapacityPercentage] reaches 100%. For more information, see {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-viewing-instance-burst-capacity \
         }Viewing instance burst capacity in Amazon Lightsail}.\n\n\
        \  [Statistics]: The most useful statistics are [Maximum] and [Average].\n\n\
        \  [Unit]: The published unit is [Percent].} {- {b  [BurstCapacityTime] } - The available \
         amount of time for your instance to burst at 100% CPU utilization. Your instance \
         continuously accrues and consumes burst capacity. Burst capacity time stops accruing when \
         your instance's [BurstCapacityPercentage] metric reaches 100%.\n\n\
        \ Burst capacity time is consumed at the full rate only when your instance operates at \
         100% CPU utilization. For example, if your instance operates at 50% CPU utilization in \
         the burstable zone for a 5-minute period, then it consumes CPU burst capacity minutes at \
         a 50% rate in that period. Your instance consumed 2 minutes and 30 seconds of CPU burst \
         capacity minutes in the 5-minute period. For more information, see {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-viewing-instance-burst-capacity \
         }Viewing instance burst capacity in Amazon Lightsail}.\n\n\
        \  [Statistics]: The most useful statistics are [Maximum] and [Average].\n\n\
        \  [Unit]: The published unit is [Seconds].} {- {b  [CPUUtilization] } - The percentage of \
         allocated compute units that are currently in use on the instance. This metric identifies \
         the processing power to run the applications on the instance. Tools in your operating \
         system can show a lower percentage than Lightsail when the instance is not allocated a \
         full processor core.\n\n\
        \  [Statistics]: The most useful statistics are [Maximum] and [Average].\n\n\
        \  [Unit]: The published unit is [Percent].} {- {b  [NetworkIn] } - The number of bytes \
         received on all network interfaces by the instance. This metric identifies the volume of \
         incoming network traffic to the instance. The number reported is the number of bytes \
         received during the period. Because this metric is reported in 5-minute intervals, divide \
         the reported number by 300 to find Bytes/second.\n\n\
        \  [Statistics]: The most useful statistic is [Sum].\n\n\
        \  [Unit]: The published unit is [Bytes].} {- {b  [NetworkOut] } - The number of bytes \
         sent out on all network interfaces by the instance. This metric identifies the volume of \
         outgoing network traffic from the instance. The number reported is the number of bytes \
         sent during the period. Because this metric is reported in 5-minute intervals, divide the \
         reported number by 300 to find Bytes/second.\n\n\
        \  [Statistics]: The most useful statistic is [Sum].\n\n\
        \  [Unit]: The published unit is [Bytes].} {- {b  [StatusCheckFailed] } - Reports whether \
         the instance passed or failed both the instance status check and the system status check. \
         This metric can be either 0 (passed) or 1 (failed). This metric data is available in \
         1-minute (60 seconds) granularity.\n\n\
        \  [Statistics]: The most useful statistic is [Sum].\n\n\
        \  [Unit]: The published unit is [Count].} {- {b  [StatusCheckFailed_Instance] } - Reports \
         whether the instance passed or failed the instance status check. This metric can be \
         either 0 (passed) or 1 (failed). This metric data is available in 1-minute (60 seconds) \
         granularity.\n\n\
        \  [Statistics]: The most useful statistic is [Sum].\n\n\
        \  [Unit]: The published unit is [Count].} {- {b  [StatusCheckFailed_System] } - Reports \
         whether the instance passed or failed the system status check. This metric can be either \
         0 (passed) or 1 (failed). This metric data is available in 1-minute (60 seconds) \
         granularity.\n\n\
        \  [Statistics]: The most useful statistic is [Sum].\n\n\
        \  [Unit]: The published unit is [Count].} {- {b  [MetadataNoToken] } - Reports the number \
         of times that the instance metadata service was successfully accessed without a token. \
         This metric determines if there are any processes accessing instance metadata by using \
         Instance Metadata Service Version 1, which doesn't use a token. If all requests use \
         token-backed sessions, such as Instance Metadata Service Version 2, then the value is 0.\n\n\
        \  [Statistics]: The most useful statistic is [Sum].\n\n\
        \  [Unit]: The published unit is [Count].}}"]
  instance_name : resource_name;
      [@ocaml.doc "The name of the instance for which you want to get metrics data."]
}
[@@ocaml.doc ""]

type nonrec instance_access_protocol = Rdp [@ocaml.doc ""] | Ssh [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec host_key_attributes = {
  not_valid_after : iso_date option;
      [@ocaml.doc
        "The returned RDP certificate is not valid after this point in time.\n\n\
        \ This value is listed only for RDP certificates."]
  not_valid_before : iso_date option;
      [@ocaml.doc
        "The returned RDP certificate is valid after this point in time.\n\n\
        \ This value is listed only for RDP certificates."]
  fingerprint_sh_a256 : string_ option;
      [@ocaml.doc
        "The SHA-256 fingerprint of the returned SSH host key or RDP certificate.\n\n\
        \ \n\
         {ul {- Example of an SHA-256 SSH fingerprint:\n\n\
        \  [SHA256:KTsMnRBh1IhD17HpdfsbzeGA4jOijm5tyXsMjKVbB8o]} {- Example of an SHA-256 RDP \
         fingerprint:\n\n\
        \  \
         [03:9b:36:9f:4b:de:4e:61:70:fc:7c:c9:78:e7:d2:1a:1c:25:a8:0c:91:f6:7c:e4:d6:a0:85:c8:b4:53:99:68]}}"]
  fingerprint_sh_a1 : string_ option;
      [@ocaml.doc
        "The SHA-1 fingerprint of the returned SSH host key or RDP certificate.\n\n\
        \ \n\
         {ul {- Example of an SHA-1 SSH fingerprint:\n\n\
        \  [SHA1:1CHH6FaAaXjtFOsR/t83vf91SR0]} {- Example of an SHA-1 RDP fingerprint:\n\n\
        \  [af:34:51:fe:09:f0:e0:da:b8:4e:56:ca:60:c2:10:ff:38:06:db:45]}}"]
  witnessed_at : iso_date option;
      [@ocaml.doc "The time that the SSH host key or RDP certificate was recorded by Lightsail."]
  public_key : string_ option; [@ocaml.doc "The public SSH host key or the RDP certificate."]
  algorithm : string_ option;
      [@ocaml.doc
        "The SSH host key algorithm or the RDP certificate format.\n\n\
        \ For SSH host keys, the algorithm may be [ssh-rsa], [ecdsa-sha2-nistp256], [ssh-ed25519], \
         etc. For RDP certificates, the algorithm is always [x509-cert]."]
}
[@@ocaml.doc "Describes the public SSH host keys or the RDP certificate."]

type nonrec host_keys_list = host_key_attributes list [@@ocaml.doc ""]

type nonrec instance_access_details = {
  host_keys : host_keys_list option;
      [@ocaml.doc "Describes the public SSH host keys or the RDP certificate."]
  username : string_ option;
      [@ocaml.doc "The user name to use when logging in to the Amazon Lightsail instance."]
  instance_name : resource_name option; [@ocaml.doc "The name of this Amazon Lightsail instance."]
  protocol : instance_access_protocol option;
      [@ocaml.doc "The protocol for these Amazon Lightsail instance access details."]
  private_key : string_ option;
      [@ocaml.doc
        "For SSH access, the temporary private key. For OpenSSH clients (command line SSH), you \
         should save this value to [tempkey])."]
  password_data : password_data option;
      [@ocaml.doc
        "For a Windows Server-based instance, an object with the data you can use to retrieve your \
         password. This is only needed if {!type-instance_access_details.password} is empty and \
         the instance is not new (and therefore the password is not ready yet). When you create an \
         instance, it can take up to 15 minutes for the instance to be ready."]
  password : string_ option;
      [@ocaml.doc
        "For RDP access, the password for your Amazon Lightsail instance. Password will be an \
         empty string if the password for your new instance is not ready yet. When you create an \
         instance, it can take up to 15 minutes for the instance to be ready.\n\n\
        \  If you create an instance using any key pair other than the default \
         ([LightsailDefaultKeyPair]), {!type-instance_access_details.password} will always be an \
         empty string.\n\n\
        \ If you change the Administrator password on the instance, Lightsail will continue to \
         return the original password value. When accessing the instance using RDP, you need to \
         manually enter the Administrator password after changing it from the default."]
  ipv6_addresses : ipv6_address_list option;
      [@ocaml.doc "The IPv6 address of the Amazon Lightsail instance."]
  ip_address : ip_address option;
      [@ocaml.doc "The public IP address of the Amazon Lightsail instance."]
  expires_at : iso_date option;
      [@ocaml.doc "For SSH access, the date on which the temporary keys expire."]
  cert_key : string_ option;
      [@ocaml.doc
        "For SSH access, the public key to use when accessing your instance For OpenSSH clients \
         (command line SSH), you should save this value to [tempkey-cert.pub]."]
}
[@@ocaml.doc
  "The parameters for gaining temporary access to one of your Amazon Lightsail instances."]

type nonrec get_instance_access_details_result = {
  access_details : instance_access_details option;
      [@ocaml.doc
        "An array of key-value pairs containing information about a get instance access request."]
}
[@@ocaml.doc ""]

type nonrec get_instance_access_details_request = {
  protocol : instance_access_protocol option;
      [@ocaml.doc "The protocol to use to connect to your instance. Defaults to [ssh]."]
  instance_name : resource_name; [@ocaml.doc "The name of the instance to access."]
}
[@@ocaml.doc ""]

type nonrec get_instance_result = {
  instance : instance option;
      [@ocaml.doc
        "An array of key-value pairs containing information about the specified instance."]
}
[@@ocaml.doc ""]

type nonrec get_instance_request = {
  instance_name : resource_name; [@ocaml.doc "The name of the instance."]
}
[@@ocaml.doc ""]

type nonrec export_snapshot_record_source_type =
  | DiskSnapshot [@ocaml.doc ""]
  | InstanceSnapshot [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec disk_info = {
  is_system_disk : boolean_ option;
      [@ocaml.doc
        "A Boolean value indicating whether this disk is a system disk (has an operating system \
         loaded on it)."]
  size_in_gb : integer option; [@ocaml.doc "The size of the disk in GB ([32])."]
  path : non_empty_string option; [@ocaml.doc "The disk path."]
  name : string_ option; [@ocaml.doc "The disk name."]
}
[@@ocaml.doc "Describes a disk."]

type nonrec disk_info_list = disk_info list [@@ocaml.doc ""]

type nonrec instance_snapshot_info = {
  from_disk_info : disk_info_list option;
      [@ocaml.doc
        "A list of objects describing the disks that were attached to the source instance."]
  from_blueprint_id : non_empty_string option;
      [@ocaml.doc "The blueprint ID from which the source instance ([amazon_linux_2023])."]
  from_bundle_id : non_empty_string option;
      [@ocaml.doc "The bundle ID from which the source instance was created ([micro_x_x])."]
}
[@@ocaml.doc "Describes an instance snapshot."]

type nonrec disk_snapshot_info = {
  size_in_gb : integer option; [@ocaml.doc "The size of the disk in GB ([32])."]
}
[@@ocaml.doc "Describes a disk snapshot."]

type nonrec export_snapshot_record_source_info = {
  disk_snapshot_info : disk_snapshot_info option;
      [@ocaml.doc "A list of objects describing a disk snapshot."]
  instance_snapshot_info : instance_snapshot_info option;
      [@ocaml.doc "A list of objects describing an instance snapshot."]
  from_resource_arn : non_empty_string option;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the snapshot's source instance or disk."]
  from_resource_name : non_empty_string option;
      [@ocaml.doc "The name of the snapshot's source instance or disk."]
  arn : non_empty_string option;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the source instance or disk snapshot."]
  name : non_empty_string option; [@ocaml.doc "The name of the source instance or disk snapshot."]
  created_at : iso_date option;
      [@ocaml.doc "The date when the source instance or disk snapshot was created."]
  resource_type : export_snapshot_record_source_type option;
      [@ocaml.doc
        "The Lightsail resource type ({!type-instance_snapshot} or {!type-disk_snapshot})."]
}
[@@ocaml.doc "Describes the source of an export snapshot record."]

type nonrec destination_info = {
  service : non_empty_string option; [@ocaml.doc "The destination service of the record."]
  id : non_empty_string option; [@ocaml.doc "The ID of the resource created at the destination."]
}
[@@ocaml.doc "Describes the destination of a record."]

type nonrec export_snapshot_record = {
  destination_info : destination_info option;
      [@ocaml.doc "A list of objects describing the destination of the export snapshot record."]
  source_info : export_snapshot_record_source_info option;
      [@ocaml.doc "A list of objects describing the source of the export snapshot record."]
  state : record_state option; [@ocaml.doc "The state of the export snapshot record."]
  resource_type : resource_type option;
      [@ocaml.doc "The Lightsail resource type ({!type-export_snapshot_record})."]
  location : resource_location option;
      [@ocaml.doc
        "The AWS Region and Availability Zone where the export snapshot record is located."]
  created_at : iso_date option; [@ocaml.doc "The date when the export snapshot record was created."]
  arn : non_empty_string option;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the export snapshot record."]
  name : resource_name option; [@ocaml.doc "The export snapshot record name."]
}
[@@ocaml.doc "Describes an export snapshot record."]

type nonrec export_snapshot_record_list = export_snapshot_record list [@@ocaml.doc ""]

type nonrec get_export_snapshot_records_result = {
  next_page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ A next page token is not returned if there are no more results to display.\n\n\
        \ To get the next page of results, perform another [GetExportSnapshotRecords] request and \
         specify the next page token using the [pageToken] parameter."]
  export_snapshot_records : export_snapshot_record_list option;
      [@ocaml.doc "A list of objects describing the export snapshot records."]
}
[@@ocaml.doc ""]

type nonrec get_export_snapshot_records_request = {
  page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ To get a page token, perform an initial [GetExportSnapshotRecords] request. If your \
         results are paginated, the response will return a next page token that you can specify as \
         the page token in a subsequent request."]
}
[@@ocaml.doc ""]

type nonrec domain_entry_list = domain_entry list [@@ocaml.doc ""]

type nonrec domain = {
  registered_domain_delegation_info : registered_domain_delegation_info option;
      [@ocaml.doc
        "An object that describes the state of the Route\194\16053 domain delegation to a \
         Lightsail DNS zone."]
  domain_entries : domain_entry_list option;
      [@ocaml.doc "An array of key-value pairs containing information about the domain entries."]
  tags : tag_list option;
      [@ocaml.doc
        "The tag keys and optional values for the resource. For more information about tags in \
         Lightsail, see the {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-tags }Amazon \
         Lightsail Developer Guide}."]
  resource_type : resource_type option; [@ocaml.doc "The resource type."]
  location : resource_location option;
      [@ocaml.doc "The AWS Region and Availability Zones where the domain recordset was created."]
  created_at : iso_date option; [@ocaml.doc "The date when the domain recordset was created."]
  support_code : string_ option;
      [@ocaml.doc
        "The support code. Include this code in your email to support when you have questions \
         about an instance or another resource in Lightsail. This code enables our support team to \
         look up your Lightsail information more easily."]
  arn : non_empty_string option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the domain recordset \
         ([arn:aws:lightsail:global:123456789101:Domain/824cede0-abc7-4f84-8dbc-12345EXAMPLE])."]
  name : resource_name option; [@ocaml.doc "The name of the domain."]
}
[@@ocaml.doc "Describes a domain where you are storing recordsets."]

type nonrec domain_list = domain list [@@ocaml.doc ""]

type nonrec get_domains_result = {
  next_page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ A next page token is not returned if there are no more results to display.\n\n\
        \ To get the next page of results, perform another [GetDomains] request and specify the \
         next page token using the [pageToken] parameter."]
  domains : domain_list option;
      [@ocaml.doc
        "An array of key-value pairs containing information about each of the domain entries in \
         the user's account."]
}
[@@ocaml.doc ""]

type nonrec get_domains_request = {
  page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ To get a page token, perform an initial [GetDomains] request. If your results are \
         paginated, the response will return a next page token that you can specify as the page \
         token in a subsequent request."]
}
[@@ocaml.doc ""]

type nonrec get_domain_result = {
  domain : domain option;
      [@ocaml.doc
        "An array of key-value pairs containing information about your get domain request."]
}
[@@ocaml.doc ""]

type nonrec get_domain_request = {
  domain_name : domain_name;
      [@ocaml.doc "The domain name for which your want to return information about."]
}
[@@ocaml.doc ""]

type nonrec lightsail_distribution = {
  viewer_minimum_tls_protocol_version : string_ option;
      [@ocaml.doc
        "The minimum TLS protocol version that the distribution can use to communicate with \
         viewers."]
  tags : tag_list option;
      [@ocaml.doc
        "The tag keys and optional values for the resource. For more information about tags in \
         Lightsail, see the {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-tags }Amazon \
         Lightsail Developer Guide}."]
  ip_address_type : ip_address_type option;
      [@ocaml.doc
        "The IP address type of the distribution.\n\n\
        \ The possible values are [ipv4] for IPv4 only, and [dualstack] for IPv4 and IPv6."]
  able_to_update_bundle : boolean_ option;
      [@ocaml.doc
        "Indicates whether the bundle that is currently applied to your distribution, specified \
         using the [distributionName] parameter, can be changed to another bundle.\n\n\
        \ Use the [UpdateDistributionBundle] action to change your distribution's bundle."]
  cache_behaviors : cache_behavior_list option;
      [@ocaml.doc
        "An array of objects that describe the per-path cache behavior of the distribution."]
  cache_behavior_settings : cache_settings option;
      [@ocaml.doc "An object that describes the cache behavior settings of the distribution."]
  default_cache_behavior : cache_behavior option;
      [@ocaml.doc "An object that describes the default cache behavior of the distribution."]
  origin_public_dn_s : string_ option; [@ocaml.doc "The public DNS of the origin."]
  origin : origin option;
      [@ocaml.doc
        "An object that describes the origin resource of the distribution, such as a Lightsail \
         instance, bucket, or load balancer.\n\n\
        \ The distribution pulls, caches, and serves content from the origin."]
  certificate_name : resource_name option;
      [@ocaml.doc "The name of the SSL/TLS certificate attached to the distribution, if any."]
  bundle_id : string_ option;
      [@ocaml.doc "The ID of the bundle currently applied to the distribution."]
  domain_name : string_ option; [@ocaml.doc "The domain name of the distribution."]
  is_enabled : boolean_ option; [@ocaml.doc "Indicates whether the distribution is enabled."]
  status : string_ option; [@ocaml.doc "The status of the distribution."]
  alternative_domain_names : string_list option;
      [@ocaml.doc "The alternate domain names of the distribution."]
  resource_type : resource_type option; [@ocaml.doc "The Lightsail resource type ([Distribution])."]
  location : resource_location option;
      [@ocaml.doc
        "An object that describes the location of the distribution, such as the Amazon Web \
         Services Region and Availability Zone.\n\n\
        \  Lightsail distributions are global resources that can reference an origin in any Amazon \
         Web Services Region, and distribute its content globally. However, all distributions are \
         located in the [us-east-1] Region."]
  created_at : iso_date option; [@ocaml.doc "The timestamp when the distribution was created."]
  support_code : string_ option;
      [@ocaml.doc
        "The support code. Include this code in your email to support when you have questions \
         about your Lightsail distribution. This code enables our support team to look up your \
         Lightsail information more easily."]
  arn : non_empty_string option; [@ocaml.doc "The Amazon Resource Name (ARN) of the distribution."]
  name : resource_name option; [@ocaml.doc "The name of the distribution."]
}
[@@ocaml.doc "Describes an Amazon Lightsail content delivery network (CDN) distribution."]

type nonrec distribution_list = lightsail_distribution list [@@ocaml.doc ""]

type nonrec get_distributions_result = {
  next_page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ A next page token is not returned if there are no more results to display.\n\n\
        \ To get the next page of results, perform another [GetDistributions] request and specify \
         the next page token using the [pageToken] parameter."]
  distributions : distribution_list option;
      [@ocaml.doc "An array of objects that describe your distributions."]
}
[@@ocaml.doc ""]

type nonrec get_distributions_request = {
  page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ To get a page token, perform an initial [GetDistributions] request. If your results are \
         paginated, the response will return a next page token that you can specify as the page \
         token in a subsequent request."]
  distribution_name : resource_name option;
      [@ocaml.doc
        "The name of the distribution for which to return information.\n\n\
        \ When omitted, the response includes all of your distributions in the Amazon Web Services \
         Region where the request is made."]
}
[@@ocaml.doc ""]

type nonrec distribution_metric_name =
  | Http5xxErrorRate [@ocaml.doc ""]
  | Http4xxErrorRate [@ocaml.doc ""]
  | TotalErrorRate [@ocaml.doc ""]
  | BytesUploaded [@ocaml.doc ""]
  | BytesDownloaded [@ocaml.doc ""]
  | Requests [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec get_distribution_metric_data_result = {
  metric_data : metric_datapoint_list option;
      [@ocaml.doc "An array of objects that describe the metric data returned."]
  metric_name : distribution_metric_name option; [@ocaml.doc "The name of the metric returned."]
}
[@@ocaml.doc ""]

type nonrec get_distribution_metric_data_request = {
  statistics : metric_statistic_list;
      [@ocaml.doc
        "The statistic for the metric.\n\n\
        \ The following statistics are available:\n\n\
        \ \n\
         {ul {- [Minimum] - The lowest value observed during the specified period. Use this value \
         to determine low volumes of activity for your application.} {- [Maximum] - The highest \
         value observed during the specified period. Use this value to determine high volumes of \
         activity for your application.} {- [Sum] - All values submitted for the matching metric \
         added together. You can use this statistic to determine the total volume of a metric.} {- \
         [Average] - The value of Sum / SampleCount during the specified period. By comparing this \
         statistic with the Minimum and Maximum values, you can determine the full scope of a \
         metric and how close the average use is to the Minimum and Maximum values. This \
         comparison helps you to know when to increase or decrease your resources.} {- \
         [SampleCount] - The count, or number, of data points used for the statistical \
         calculation.}}"]
  unit_ : metric_unit;
      [@ocaml.doc
        "The unit for the metric data request.\n\n\
        \ Valid units depend on the metric data being requested. For the valid units with each \
         available metric, see the {!type-get_distribution_metric_data_request.metric_name} \
         parameter."]
  period : metric_period;
      [@ocaml.doc "The granularity, in seconds, for the metric data points that will be returned."]
  end_time : timestamp;
      [@ocaml.doc
        "The end of the time interval for which to get metric data.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Specified in Coordinated Universal Time (UTC).} {- Specified in the Unix time \
         format.\n\n\
        \ For example, if you wish to use an end time of October 1, 2018, at 9 PM UTC, specify \
         [1538427600] as the end time.}}\n\
        \ You can convert a human-friendly time to Unix time format using a converter like {{: \
         https://www.epochconverter.com/ }Epoch converter}."]
  start_time : timestamp;
      [@ocaml.doc
        "The start of the time interval for which to get metric data.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Specified in Coordinated Universal Time (UTC).} {- Specified in the Unix time \
         format.\n\n\
        \ For example, if you wish to use a start time of October 1, 2018, at 8 PM UTC, specify \
         [1538424000] as the start time.}}\n\
        \ You can convert a human-friendly time to Unix time format using a converter like {{: \
         https://www.epochconverter.com/ }Epoch converter}."]
  metric_name : distribution_metric_name;
      [@ocaml.doc
        "The metric for which you want to return information.\n\n\
        \ Valid distribution metric names are listed below, along with the most useful \
         {!type-get_distribution_metric_data_request.statistics} to include in your request, and \
         the published {!type-get_distribution_metric_data_request.unit_} value.\n\n\
        \ \n\
         {ul {- {b  [Requests] } - The total number of viewer requests received by your Lightsail \
         distribution, for all HTTP methods, and for both HTTP and HTTPS requests.\n\n\
        \  [Statistics]: The most useful statistic is [Sum].\n\n\
        \  [Unit]: The published unit is [None].} {- {b  [BytesDownloaded] } - The number of bytes \
         downloaded by viewers for GET, HEAD, and OPTIONS requests.\n\n\
        \  [Statistics]: The most useful statistic is [Sum].\n\n\
        \  [Unit]: The published unit is [None].} {- {b  [BytesUploaded ] } - The number of bytes \
         uploaded to your origin by your Lightsail distribution, using POST and PUT requests.\n\n\
        \  [Statistics]: The most useful statistic is [Sum].\n\n\
        \  [Unit]: The published unit is [None].} {- {b  [TotalErrorRate] } - The percentage of \
         all viewer requests for which the response's HTTP status code was 4xx or 5xx.\n\n\
        \  [Statistics]: The most useful statistic is [Average].\n\n\
        \  [Unit]: The published unit is [Percent].} {- {b  [4xxErrorRate] } - The percentage of \
         all viewer requests for which the response's HTTP status cod was 4xx. In these cases, the \
         client or client viewer may have made an error. For example, a status code of 404 (Not \
         Found) means that the client requested an object that could not be found.\n\n\
        \  [Statistics]: The most useful statistic is [Average].\n\n\
        \  [Unit]: The published unit is [Percent].} {- {b  [5xxErrorRate] } - The percentage of \
         all viewer requests for which the response's HTTP status code was 5xx. In these cases, \
         the origin server did not satisfy the requests. For example, a status code of 503 \
         (Service Unavailable) means that the origin server is currently unavailable.\n\n\
        \  [Statistics]: The most useful statistic is [Average].\n\n\
        \  [Unit]: The published unit is [Percent].}}"]
  distribution_name : resource_name;
      [@ocaml.doc
        "The name of the distribution for which to get metric data.\n\n\
        \ Use the [GetDistributions] action to get a list of distribution names that you can \
         specify."]
}
[@@ocaml.doc ""]

type nonrec get_distribution_latest_cache_reset_result = {
  create_time : iso_date option;
      [@ocaml.doc "The timestamp of the last cache reset ([1479734909.17]) in Unix time format."]
  status : string_ option; [@ocaml.doc "The status of the last cache reset."]
}
[@@ocaml.doc ""]

type nonrec get_distribution_latest_cache_reset_request = {
  distribution_name : resource_name option;
      [@ocaml.doc
        "The name of the distribution for which to return the timestamp of the last cache reset.\n\n\
        \ Use the [GetDistributions] action to get a list of distribution names that you can \
         specify.\n\n\
        \ When omitted, the response includes the latest cache reset timestamp of all your \
         distributions."]
}
[@@ocaml.doc ""]

type nonrec distribution_bundle = {
  is_active : boolean_ option;
      [@ocaml.doc
        "Indicates whether the bundle is active, and can be specified for a new or existing \
         distribution."]
  transfer_per_month_in_gb : integer option;
      [@ocaml.doc "The monthly network transfer quota of the bundle."]
  price : float_ option; [@ocaml.doc "The monthly price, in US dollars, of the bundle."]
  name : string_ option; [@ocaml.doc "The name of the distribution bundle."]
  bundle_id : string_ option; [@ocaml.doc "The ID of the bundle."]
}
[@@ocaml.doc "Describes the specifications of a distribution bundle."]

type nonrec distribution_bundle_list = distribution_bundle list [@@ocaml.doc ""]

type nonrec get_distribution_bundles_result = {
  bundles : distribution_bundle_list option;
      [@ocaml.doc "An object that describes a distribution bundle."]
}
[@@ocaml.doc ""]

type nonrec get_distribution_bundles_request = unit [@@ocaml.doc ""]

type nonrec disk_snapshot_state =
  | Unknown [@ocaml.doc ""]
  | Error_ [@ocaml.doc ""]
  | Completed [@ocaml.doc ""]
  | Pending [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec disk_snapshot = {
  is_from_auto_snapshot : boolean_ option;
      [@ocaml.doc
        "A Boolean value indicating whether the snapshot was created from an automatic snapshot."]
  from_instance_arn : non_empty_string option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the source instance from which the disk (system volume) \
         snapshot was created."]
  from_instance_name : resource_name option;
      [@ocaml.doc
        "The unique name of the source instance from which the disk (system volume) snapshot was \
         created."]
  from_disk_arn : non_empty_string option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the source disk from which the disk snapshot was \
         created."]
  from_disk_name : resource_name option;
      [@ocaml.doc "The unique name of the source disk from which the disk snapshot was created."]
  progress : string_ option; [@ocaml.doc "The progress of the snapshot."]
  state : disk_snapshot_state option; [@ocaml.doc "The status of the disk snapshot operation."]
  size_in_gb : integer option; [@ocaml.doc "The size of the disk in GB."]
  tags : tag_list option;
      [@ocaml.doc
        "The tag keys and optional values for the resource. For more information about tags in \
         Lightsail, see the {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-tags }Amazon \
         Lightsail Developer Guide}."]
  resource_type : resource_type option;
      [@ocaml.doc "The Lightsail resource type ({!type-disk_snapshot})."]
  location : resource_location option;
      [@ocaml.doc "The AWS Region and Availability Zone where the disk snapshot was created."]
  created_at : iso_date option; [@ocaml.doc "The date when the disk snapshot was created."]
  support_code : string_ option;
      [@ocaml.doc
        "The support code. Include this code in your email to support when you have questions \
         about an instance or another resource in Lightsail. This code enables our support team to \
         look up your Lightsail information more easily."]
  arn : non_empty_string option; [@ocaml.doc "The Amazon Resource Name (ARN) of the disk snapshot."]
  name : resource_name option; [@ocaml.doc "The name of the disk snapshot ([my-disk-snapshot])."]
}
[@@ocaml.doc "Describes a block storage disk snapshot."]

type nonrec disk_snapshot_list = disk_snapshot list [@@ocaml.doc ""]

type nonrec get_disk_snapshots_result = {
  next_page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ A next page token is not returned if there are no more results to display.\n\n\
        \ To get the next page of results, perform another [GetDiskSnapshots] request and specify \
         the next page token using the [pageToken] parameter."]
  disk_snapshots : disk_snapshot_list option;
      [@ocaml.doc
        "An array of objects containing information about all block storage disk snapshots."]
}
[@@ocaml.doc ""]

type nonrec get_disk_snapshots_request = {
  page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ To get a page token, perform an initial [GetDiskSnapshots] request. If your results are \
         paginated, the response will return a next page token that you can specify as the page \
         token in a subsequent request."]
}
[@@ocaml.doc ""]

type nonrec get_disk_snapshot_result = {
  disk_snapshot : disk_snapshot option;
      [@ocaml.doc "An object containing information about the disk snapshot."]
}
[@@ocaml.doc ""]

type nonrec get_disk_snapshot_request = {
  disk_snapshot_name : resource_name;
      [@ocaml.doc "The name of the disk snapshot ([my-disk-snapshot])."]
}
[@@ocaml.doc ""]

type nonrec get_disks_result = {
  next_page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ A next page token is not returned if there are no more results to display.\n\n\
        \ To get the next page of results, perform another [GetDisks] request and specify the next \
         page token using the [pageToken] parameter."]
  disks : disk_list option;
      [@ocaml.doc "An array of objects containing information about all block storage disks."]
}
[@@ocaml.doc ""]

type nonrec get_disks_request = {
  page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ To get a page token, perform an initial [GetDisks] request. If your results are \
         paginated, the response will return a next page token that you can specify as the page \
         token in a subsequent request."]
}
[@@ocaml.doc ""]

type nonrec get_disk_result = {
  disk : disk option; [@ocaml.doc "An object containing information about the disk."]
}
[@@ocaml.doc ""]

type nonrec get_disk_request = {
  disk_name : resource_name; [@ocaml.doc "The name of the disk ([my-disk])."]
}
[@@ocaml.doc ""]

type nonrec get_cost_estimate_result = {
  resources_budget_estimate : resources_budget_estimate option;
      [@ocaml.doc "Returns the estimate's forecasted cost or usage."]
}
[@@ocaml.doc ""]

type nonrec get_cost_estimate_request = {
  end_time : iso_date;
      [@ocaml.doc
        "The cost estimate end time.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Specified in Coordinated Universal Time (UTC).} {- Specified in the Unix time \
         format.\n\n\
        \ For example, if you want to use an end time of October 1, 2018, at 9 PM UTC, specify \
         [1538427600] as the end time.}}\n\
        \ You can convert a human-friendly time to Unix time format using a converter like {{: \
         https://www.epochconverter.com/ }Epoch converter}."]
  start_time : iso_date;
      [@ocaml.doc
        "The cost estimate start time.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Specified in Coordinated Universal Time (UTC).} {- Specified in the Unix time \
         format.\n\n\
        \ For example, if you want to use a start time of October 1, 2018, at 8 PM UTC, specify \
         [1538424000] as the start time.}}\n\
        \ You can convert a human-friendly time to Unix time format using a converter like {{: \
         https://www.epochconverter.com/ }Epoch converter}."]
  resource_name : resource_name; [@ocaml.doc "The resource name."]
}
[@@ocaml.doc ""]

type nonrec container_service_list = container_service list [@@ocaml.doc ""]

type nonrec container_services_list_result = {
  container_services : container_service_list option;
      [@ocaml.doc "An array of objects that describe one or more container services."]
}
[@@ocaml.doc ""]

type nonrec get_container_services_request = {
  service_name : container_service_name option;
      [@ocaml.doc
        "The name of the container service for which to return information.\n\n\
        \ When omitted, the response includes all of your container services in the Amazon Web \
         Services Region where the request is made."]
}
[@@ocaml.doc ""]

type nonrec container_service_power = {
  is_active : boolean_ option;
      [@ocaml.doc
        "A Boolean value indicating whether the power is active and can be specified for container \
         services."]
  name : string_ option; [@ocaml.doc "The friendly name of the power ([nano])."]
  ram_size_in_gb : float_ option; [@ocaml.doc "The amount of RAM (in GB) of the power."]
  cpu_count : float_ option; [@ocaml.doc "The number of vCPUs included in the power."]
  price : float_ option; [@ocaml.doc "The monthly price of the power in USD."]
  power_id : string_ option; [@ocaml.doc "The ID of the power ([nano-1])."]
}
[@@ocaml.doc
  "Describes the powers that can be specified for an Amazon Lightsail container service.\n\n\
  \ The power specifies the amount of RAM, the number of vCPUs, and the base price of the \
   container service."]

type nonrec container_service_power_list = container_service_power list [@@ocaml.doc ""]

type nonrec get_container_service_powers_result = {
  powers : container_service_power_list option;
      [@ocaml.doc
        "An array of objects that describe the powers that can be specified for a container \
         service."]
}
[@@ocaml.doc ""]

type nonrec get_container_service_powers_request = unit [@@ocaml.doc ""]

type nonrec container_service_metric_name =
  | MemoryUtilization [@ocaml.doc ""]
  | CPUUtilization [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec get_container_service_metric_data_result = {
  metric_data : metric_datapoint_list option;
      [@ocaml.doc "An array of objects that describe the metric data returned."]
  metric_name : container_service_metric_name option; [@ocaml.doc "The name of the metric returned."]
}
[@@ocaml.doc ""]

type nonrec get_container_service_metric_data_request = {
  statistics : metric_statistic_list;
      [@ocaml.doc
        "The statistic for the metric.\n\n\
        \ The following statistics are available:\n\n\
        \ \n\
         {ul {- [Minimum] - The lowest value observed during the specified period. Use this value \
         to determine low volumes of activity for your application.} {- [Maximum] - The highest \
         value observed during the specified period. Use this value to determine high volumes of \
         activity for your application.} {- [Sum] - All values submitted for the matching metric \
         added together. You can use this statistic to determine the total volume of a metric.} {- \
         [Average] - The value of [Sum] / [SampleCount] during the specified period. By comparing \
         this statistic with the [Minimum] and [Maximum] values, you can determine the full scope \
         of a metric and how close the average use is to the [Minimum] and [Maximum] values. This \
         comparison helps you to know when to increase or decrease your resources.} {- \
         [SampleCount] - The count, or number, of data points used for the statistical \
         calculation.}}"]
  period : metric_period;
      [@ocaml.doc
        "The granularity, in seconds, of the returned data points.\n\n\
        \ All container service metric data is available in 5-minute (300 seconds) granularity."]
  end_time : iso_date; [@ocaml.doc "The end time of the time period."]
  start_time : iso_date; [@ocaml.doc "The start time of the time period."]
  metric_name : container_service_metric_name;
      [@ocaml.doc
        "The metric for which you want to return information.\n\n\
        \ Valid container service metric names are listed below, along with the most useful \
         statistics to include in your request, and the published unit value.\n\n\
        \ \n\
         {ul {- [CPUUtilization] - The average percentage of compute units that are currently in \
         use across all nodes of the container service. This metric identifies the processing \
         power required to run containers on each node of the container service.\n\n\
        \ Statistics: The most useful statistics are [Maximum] and [Average].\n\n\
        \ Unit: The published unit is [Percent].} {- [MemoryUtilization] - The average percentage \
         of available memory that is currently in use across all nodes of the container service. \
         This metric identifies the memory required to run containers on each node of the \
         container service.\n\n\
        \ Statistics: The most useful statistics are [Maximum] and [Average].\n\n\
        \ Unit: The published unit is [Percent].}}"]
  service_name : container_service_name;
      [@ocaml.doc "The name of the container service for which to get metric data."]
}
[@@ocaml.doc ""]

type nonrec container_service_deployment_list = container_service_deployment list [@@ocaml.doc ""]

type nonrec get_container_service_deployments_result = {
  deployments : container_service_deployment_list option;
      [@ocaml.doc "An array of objects that describe deployments for a container service."]
}
[@@ocaml.doc ""]

type nonrec get_container_service_deployments_request = {
  service_name : container_service_name;
      [@ocaml.doc "The name of the container service for which to return deployments."]
}
[@@ocaml.doc ""]

type nonrec container_service_log_event = {
  message : string_ option; [@ocaml.doc "The message of the container service log event."]
  created_at : iso_date option;
      [@ocaml.doc "The timestamp when the container service log event was created."]
}
[@@ocaml.doc "Describes the log events of a container of an Amazon Lightsail container service."]

type nonrec container_service_log_event_list = container_service_log_event list [@@ocaml.doc ""]

type nonrec get_container_log_result = {
  next_page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ A next page token is not returned if there are no more results to display.\n\n\
        \ To get the next page of results, perform another [GetContainerLog] request and specify \
         the next page token using the [pageToken] parameter."]
  log_events : container_service_log_event_list option;
      [@ocaml.doc "An array of objects that describe the log events of a container."]
}
[@@ocaml.doc ""]

type nonrec get_container_log_request = {
  page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ To get a page token, perform an initial [GetContainerLog] request. If your results are \
         paginated, the response will return a next page token that you can specify as the page \
         token in a subsequent request."]
  filter_pattern : string_ option;
      [@ocaml.doc
        "The pattern to use to filter the returned log events to a specific term.\n\n\
        \ The following are a few examples of filter patterns that you can specify:\n\n\
        \ \n\
         {ul {- To return all log events, specify a filter pattern of [\"\"].} {- To exclude log \
         events that contain the [ERROR] term, and return all other log events, specify a filter \
         pattern of [\"-ERROR\"].} {- To return log events that contain the [ERROR] term, specify \
         a filter pattern of [\"ERROR\"].} {- To return log events that contain both the [ERROR] \
         and [Exception] terms, specify a filter pattern of [\"ERROR Exception\"].} {- To return \
         log events that contain the [ERROR] {i or} the [Exception] term, specify a filter pattern \
         of [\"?ERROR ?Exception\"].}}"]
  end_time : iso_date option;
      [@ocaml.doc
        "The end of the time interval for which to get log data.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Specified in Coordinated Universal Time (UTC).} {- Specified in the Unix time \
         format.\n\n\
        \ For example, if you wish to use an end time of October 1, 2018, at 9 PM UTC, specify \
         [1538427600] as the end time.}}\n\
        \ You can convert a human-friendly time to Unix time format using a converter like {{: \
         https://www.epochconverter.com/ }Epoch converter}."]
  start_time : iso_date option;
      [@ocaml.doc
        "The start of the time interval for which to get log data.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Specified in Coordinated Universal Time (UTC).} {- Specified in the Unix time \
         format.\n\n\
        \ For example, if you wish to use a start time of October 1, 2018, at 8 PM UTC, specify \
         [1538424000] as the start time.}}\n\
        \ You can convert a human-friendly time to Unix time format using a converter like {{: \
         https://www.epochconverter.com/ }Epoch converter}."]
  container_name : string_;
      [@ocaml.doc
        "The name of the container that is either running or previously ran on the container \
         service for which to return a log."]
  service_name : container_service_name;
      [@ocaml.doc "The name of the container service for which to get a container log."]
}
[@@ocaml.doc ""]

type nonrec container_image_list = container_image list [@@ocaml.doc ""]

type nonrec get_container_images_result = {
  container_images : container_image_list option;
      [@ocaml.doc
        "An array of objects that describe container images that are registered to the container \
         service."]
}
[@@ocaml.doc ""]

type nonrec get_container_images_request = {
  service_name : container_service_name;
      [@ocaml.doc
        "The name of the container service for which to return registered container images."]
}
[@@ocaml.doc ""]

type nonrec container_service_metadata_entry = (string_ * string_) list [@@ocaml.doc ""]

type nonrec container_service_metadata_entry_list = container_service_metadata_entry list
[@@ocaml.doc ""]

type nonrec get_container_api_metadata_result = {
  metadata : container_service_metadata_entry_list option;
      [@ocaml.doc
        "Metadata about Lightsail containers, such as the current version of the Lightsail Control \
         (lightsailctl) plugin."]
}
[@@ocaml.doc ""]

type nonrec get_container_api_metadata_request = unit [@@ocaml.doc ""]

type nonrec contact_method_status =
  | Invalid [@ocaml.doc ""]
  | Valid [@ocaml.doc ""]
  | PendingVerification [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec contact_method = {
  tags : tag_list option;
      [@ocaml.doc
        "The tag keys and optional values for the resource. For more information about tags in \
         Lightsail, see the {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-tags }Amazon \
         Lightsail Developer Guide}."]
  support_code : string_ option;
      [@ocaml.doc
        "The support code. Include this code in your email to support when you have questions \
         about your Lightsail contact method. This code enables our support team to look up your \
         Lightsail information more easily."]
  resource_type : resource_type option;
      [@ocaml.doc "The Lightsail resource type of the contact method."]
  location : resource_location option;
      [@ocaml.doc
        "An object that describes the location of the contact method, such as the Amazon Web \
         Services Region and Availability Zone."]
  created_at : iso_date option; [@ocaml.doc "The timestamp when the contact method was created."]
  arn : non_empty_string option;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the contact method."]
  name : resource_name option; [@ocaml.doc "The name of the contact method."]
  protocol : contact_protocol option;
      [@ocaml.doc "The protocol of the contact method, such as email or SMS (text messaging)."]
  status : contact_method_status option;
      [@ocaml.doc
        "The current status of the contact method.\n\n\
        \ A contact method has the following possible status:\n\n\
        \ \n\
         {ul {- [PendingVerification] - The contact method has not yet been verified, and the \
         verification has not yet expired.} {- [Valid] - The contact method has been verified.} {- \
         [InValid] - An attempt was made to verify the contact method, but the verification has \
         expired.}}"]
  contact_endpoint : non_empty_string option;
      [@ocaml.doc
        "The destination of the contact method, such as an email address or a mobile phone number."]
}
[@@ocaml.doc
  "Describes a contact method.\n\n\
  \ A contact method is a way to send you notifications. For more information, see {{: \
   https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-notifications \
   }Notifications in Amazon Lightsail}."]

type nonrec contact_methods_list = contact_method list [@@ocaml.doc ""]

type nonrec get_contact_methods_result = {
  contact_methods : contact_methods_list option;
      [@ocaml.doc "An array of objects that describe the contact methods."]
}
[@@ocaml.doc ""]

type nonrec get_contact_methods_request = {
  protocols : contact_protocols_list option;
      [@ocaml.doc
        "The protocols used to send notifications, such as [Email], or [SMS] (text messaging).\n\n\
        \ Specify a protocol in your request to return information about a specific contact method \
         protocol."]
}
[@@ocaml.doc ""]

type nonrec cloud_formation_stack_record_source_type = ExportSnapshotRecord [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec cloud_formation_stack_record_source_info = {
  arn : non_empty_string option;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the export snapshot record."]
  name : non_empty_string option; [@ocaml.doc "The name of the record."]
  resource_type : cloud_formation_stack_record_source_type option;
      [@ocaml.doc "The Lightsail resource type ({!type-export_snapshot_record})."]
}
[@@ocaml.doc
  "Describes the source of a CloudFormation stack record (i.e., the export snapshot record)."]

type nonrec cloud_formation_stack_record_source_info_list =
  cloud_formation_stack_record_source_info list
[@@ocaml.doc ""]

type nonrec cloud_formation_stack_record = {
  destination_info : destination_info option;
      [@ocaml.doc
        "A list of objects describing the destination service, which is AWS CloudFormation, and \
         the Amazon Resource Name (ARN) of the AWS CloudFormation stack."]
  source_info : cloud_formation_stack_record_source_info_list option;
      [@ocaml.doc "A list of objects describing the source of the CloudFormation stack record."]
  state : record_state option; [@ocaml.doc "The current state of the CloudFormation stack record."]
  resource_type : resource_type option;
      [@ocaml.doc "The Lightsail resource type ({!type-cloud_formation_stack_record})."]
  location : resource_location option;
      [@ocaml.doc
        "A list of objects describing the Availability Zone and Amazon Web Services Region of the \
         CloudFormation stack record."]
  created_at : iso_date option;
      [@ocaml.doc "The date when the CloudFormation stack record was created."]
  arn : non_empty_string option;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the CloudFormation stack record."]
  name : resource_name option;
      [@ocaml.doc
        "The name of the CloudFormation stack record. It starts with \
         {!type-cloud_formation_stack_record} followed by a GUID."]
}
[@@ocaml.doc
  "Describes a CloudFormation stack record created as a result of the [create cloud formation \
   stack] action.\n\n\
  \ A CloudFormation stack record provides information about the AWS CloudFormation stack used to \
   create a new Amazon Elastic Compute Cloud instance from an exported Lightsail instance \
   snapshot."]

type nonrec cloud_formation_stack_record_list = cloud_formation_stack_record list [@@ocaml.doc ""]

type nonrec get_cloud_formation_stack_records_result = {
  next_page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ A next page token is not returned if there are no more results to display.\n\n\
        \ To get the next page of results, perform another [GetCloudFormationStackRecords] request \
         and specify the next page token using the [pageToken] parameter."]
  cloud_formation_stack_records : cloud_formation_stack_record_list option;
      [@ocaml.doc "A list of objects describing the CloudFormation stack records."]
}
[@@ocaml.doc ""]

type nonrec get_cloud_formation_stack_records_request = {
  page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ To get a page token, perform an initial [GetClouFormationStackRecords] request. If your \
         results are paginated, the response will return a next page token that you can specify as \
         the page token in a subsequent request."]
}
[@@ocaml.doc ""]

type nonrec certificate_name = string [@@ocaml.doc ""]

type nonrec certificate_status =
  | Failed [@ocaml.doc ""]
  | Revoked [@ocaml.doc ""]
  | ValidationTimedOut [@ocaml.doc ""]
  | Expired [@ocaml.doc ""]
  | Inactive [@ocaml.doc ""]
  | Issued [@ocaml.doc ""]
  | PendingValidation [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec in_use_resource_count = int [@@ocaml.doc ""]

type nonrec key_algorithm = string [@@ocaml.doc ""]

type nonrec issuer_c_a = string [@@ocaml.doc ""]

type nonrec eligible_to_renew = string [@@ocaml.doc ""]

type nonrec certificate = {
  support_code : string_ option;
      [@ocaml.doc
        "The support code. Include this code in your email to support when you have questions \
         about your Lightsail certificate. This code enables our support team to look up your \
         Lightsail information more easily."]
  tags : tag_list option;
      [@ocaml.doc
        "The tag keys and optional values for the resource. For more information about tags in \
         Lightsail, see the {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-tags }Amazon \
         Lightsail Developer Guide}."]
  revocation_reason : revocation_reason option;
      [@ocaml.doc
        "The reason the certificate was revoked. This value is present only when the certificate \
         status is [REVOKED]."]
  revoked_at : iso_date option;
      [@ocaml.doc
        "The timestamp when the certificate was revoked. This value is present only when the \
         certificate status is [REVOKED]."]
  renewal_summary : renewal_summary option;
      [@ocaml.doc
        "An object that describes the status of the certificate renewal managed by Lightsail."]
  eligible_to_renew : eligible_to_renew option;
      [@ocaml.doc "The renewal eligibility of the certificate."]
  not_after : iso_date option; [@ocaml.doc "The timestamp when the certificate expires."]
  not_before : iso_date option; [@ocaml.doc "The timestamp when the certificate is first valid."]
  issuer_c_a : issuer_c_a option;
      [@ocaml.doc "The certificate authority that issued the certificate."]
  issued_at : iso_date option; [@ocaml.doc "The timestamp when the certificate was issued."]
  created_at : iso_date option; [@ocaml.doc "The timestamp when the certificate was created."]
  key_algorithm : key_algorithm option;
      [@ocaml.doc
        "The algorithm used to generate the key pair (the public and private key) of the \
         certificate."]
  in_use_resource_count : in_use_resource_count option;
      [@ocaml.doc "The number of Lightsail resources that the certificate is attached to."]
  request_failure_reason : request_failure_reason option;
      [@ocaml.doc
        "The validation failure reason, if any, of the certificate.\n\n\
        \ The following failure reasons are possible:\n\n\
        \ \n\
         {ul {- {b  [NO_AVAILABLE_CONTACTS] } - This failure applies to email validation, which is \
         not available for Lightsail certificates.} {- {b  [ADDITIONAL_VERIFICATION_REQUIRED] } - \
         Lightsail requires additional information to process this certificate request. This can \
         happen as a fraud-protection measure, such as when the domain ranks within the Alexa top \
         1000 websites. To provide the required information, use the {{: \
         https://console.aws.amazon.com/support/home }Amazon Web Services Support Center} to \
         contact Amazon Web Services Support.\n\n\
        \  You cannot request a certificate for Amazon-owned domain names such as those ending in \
         amazonaws.com, cloudfront.net, or elasticbeanstalk.com.} {- {b  [DOMAIN_NOT_ALLOWED] } - \
         One or more of the domain names in the certificate request was reported as an unsafe \
         domain by {{: https://www.virustotal.com/gui/home/url }VirusTotal}. To correct the \
         problem, search for your domain name on the {{: https://www.virustotal.com/gui/home/url \
         }VirusTotal} website. If your domain is reported as suspicious, see {{: \
         https://developers.google.com/web/fundamentals/security/hacked }Google Help for Hacked \
         Websites} to learn what you can do.\n\n\
        \ If you believe that the result is a false positive, notify the organization that is \
         reporting the domain. VirusTotal is an aggregate of several antivirus and URL scanners \
         and cannot remove your domain from a block list itself. After you correct the problem and \
         the VirusTotal registry has been updated, request a new certificate.\n\n\
        \ If you see this error and your domain is not included in the VirusTotal list, visit the \
         {{: https://console.aws.amazon.com/support/home }Amazon Web Services Support Center} and \
         create a case.} {- {b  [INVALID_PUBLIC_DOMAIN] } - One or more of the domain names in the \
         certificate request is not valid. Typically, this is because a domain name in the request \
         is not a valid top-level domain. Try to request a certificate again, correcting any \
         spelling errors or typos that were in the failed request, and ensure that all domain \
         names in the request are for valid top-level domains. For example, you cannot request a \
         certificate for [example.invalidpublicdomain] because [invalidpublicdomain] is not a \
         valid top-level domain.} {- {b  [OTHER] } - Typically, this failure occurs when there is \
         a typographical error in one or more of the domain names in the certificate request. Try \
         to request a certificate again, correcting any spelling errors or typos that were in the \
         failed request.}}"]
  domain_validation_records : domain_validation_record_list option;
      [@ocaml.doc
        "An array of objects that describe the domain validation records of the certificate."]
  subject_alternative_names : subject_alternative_name_list option;
      [@ocaml.doc
        "An array of strings that specify the alternate domains ([example2.com]) and subdomains \
         ([blog.example.com]) of the certificate."]
  serial_number : serial_number option; [@ocaml.doc "The serial number of the certificate."]
  status : certificate_status option; [@ocaml.doc "The validation status of the certificate."]
  domain_name : domain_name option; [@ocaml.doc "The domain name of the certificate."]
  name : certificate_name option; [@ocaml.doc "The name of the certificate ([my-certificate])."]
  arn : non_empty_string option; [@ocaml.doc "The Amazon Resource Name (ARN) of the certificate."]
}
[@@ocaml.doc
  "Describes the full details of an Amazon Lightsail SSL/TLS certificate.\n\n\
  \  To get a summary of a certificate, use the [GetCertificates] action and omit \
   [includeCertificateDetails] from your request. The response will include only the certificate \
   Amazon Resource Name (ARN), certificate name, domain name, and tags."]

type nonrec certificate_summary = {
  tags : tag_list option;
      [@ocaml.doc
        "The tag keys and optional values for the resource. For more information about tags in \
         Lightsail, see the {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-tags }Amazon \
         Lightsail Developer Guide}."]
  certificate_detail : certificate option;
      [@ocaml.doc "An object that describes a certificate in detail."]
  domain_name : domain_name option; [@ocaml.doc "The domain name of the certificate."]
  certificate_name : certificate_name option; [@ocaml.doc "The name of the certificate."]
  certificate_arn : non_empty_string option;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the certificate."]
}
[@@ocaml.doc "Describes an Amazon Lightsail SSL/TLS certificate."]

type nonrec certificate_summary_list = certificate_summary list [@@ocaml.doc ""]

type nonrec get_certificates_result = {
  next_page_token : string_ option;
      [@ocaml.doc
        "If [NextPageToken] is returned there are more results available. The value of \
         [NextPageToken] is a unique pagination token for each page. Make the call again using the \
         returned token to retrieve the next page. Keep all other arguments unchanged."]
  certificates : certificate_summary_list option;
      [@ocaml.doc "An object that describes certificates."]
}
[@@ocaml.doc ""]

type nonrec certificate_status_list = certificate_status list [@@ocaml.doc ""]

type nonrec include_certificate_details = bool [@@ocaml.doc ""]

type nonrec get_certificates_request = {
  page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ To get a page token, perform an initial [GetCertificates] request. If your results are \
         paginated, the response will return a next page token that you can specify as the page \
         token in a subsequent request."]
  certificate_name : certificate_name option;
      [@ocaml.doc
        "The name for the certificate for which to return information.\n\n\
        \ When omitted, the response includes all of your certificates in the Amazon Web Services \
         Region where the request is made."]
  include_certificate_details : include_certificate_details option;
      [@ocaml.doc
        "Indicates whether to include detailed information about the certificates in the response.\n\n\
        \ When omitted, the response includes only the certificate names, Amazon Resource Names \
         (ARNs), domain names, and tags."]
  certificate_statuses : certificate_status_list option;
      [@ocaml.doc
        "The status of the certificates for which to return information.\n\n\
        \ For example, specify [ISSUED] to return only certificates with an [ISSUED] status.\n\n\
        \ When omitted, the response includes all of your certificates in the Amazon Web Services \
         Region where the request is made, regardless of their current status."]
}
[@@ocaml.doc ""]

type nonrec instance_platform = Windows [@ocaml.doc ""] | LinuxUnix [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec instance_platform_list = instance_platform list [@@ocaml.doc ""]

type nonrec app_category = LfR [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec app_category_list = app_category list [@@ocaml.doc ""]

type nonrec bundle = {
  public_ipv4_address_count : integer option;
      [@ocaml.doc
        "An integer that indicates the public ipv4 address count included in the bundle, the value \
         is either 0 or 1."]
  supported_app_categories : app_category_list option;
      [@ocaml.doc
        "Virtual computer blueprints that are supported by a Lightsail for Research bundle.\n\n\
        \  This parameter only applies to Lightsail for Research resources."]
  supported_platforms : instance_platform_list option;
      [@ocaml.doc
        "The operating system platform (Linux/Unix-based or Windows Server-based) that the bundle \
         supports. You can only launch a [WINDOWS] bundle on a blueprint that supports the \
         [WINDOWS] platform. [LINUX_UNIX] blueprints require a [LINUX_UNIX] bundle."]
  transfer_per_month_in_gb : integer option;
      [@ocaml.doc "The data transfer rate per month in GB ([2000])."]
  ram_size_in_gb : float_ option; [@ocaml.doc "The amount of RAM in GB ([2.0])."]
  power : integer option;
      [@ocaml.doc
        "A numeric value that represents the power of the bundle ([500]). You can use the bundle's \
         power value in conjunction with a blueprint's minimum power value to determine whether \
         the blueprint will run on the bundle. For example, you need a bundle with a power value \
         of 500 or more to create an instance that uses a blueprint with a minimum power value of \
         500."]
  name : string_ option; [@ocaml.doc "A friendly name for the bundle ([Micro])."]
  is_active : boolean_ option;
      [@ocaml.doc "A Boolean value indicating whether the bundle is active."]
  instance_type : string_ option; [@ocaml.doc "The instance type ([micro])."]
  bundle_id : non_empty_string option; [@ocaml.doc "The bundle ID ([micro_x_x])."]
  disk_size_in_gb : integer option; [@ocaml.doc "The size of the SSD ([30])."]
  cpu_count : integer option; [@ocaml.doc "The number of vCPUs included in the bundle ([2])."]
  price : float_ option; [@ocaml.doc "The price in US dollars ([5.0]) of the bundle."]
}
[@@ocaml.doc
  "Describes a bundle, which is a set of specs describing your virtual private server (or {i \
   instance})."]

type nonrec bundle_list = bundle list [@@ocaml.doc ""]

type nonrec get_bundles_result = {
  next_page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ A next page token is not returned if there are no more results to display.\n\n\
        \ To get the next page of results, perform another [GetBundles] request and specify the \
         next page token using the [pageToken] parameter."]
  bundles : bundle_list option;
      [@ocaml.doc
        "An array of key-value pairs that contains information about the available bundles."]
}
[@@ocaml.doc ""]

type nonrec get_bundles_request = {
  app_category : app_category option;
      [@ocaml.doc
        "Returns a list of bundles that are specific to Lightsail for Research.\n\n\
        \  You must use this parameter to view Lightsail for Research bundles."]
  page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ To get a page token, perform an initial [GetBundles] request. If your results are \
         paginated, the response will return a next page token that you can specify as the page \
         token in a subsequent request."]
  include_inactive : boolean_ option;
      [@ocaml.doc
        "A Boolean value that indicates whether to include inactive (unavailable) bundles in the \
         response of your request."]
}
[@@ocaml.doc ""]

type nonrec bucket_list = bucket list [@@ocaml.doc ""]

type nonrec account_level_bpa_sync_status =
  | Defaulted [@ocaml.doc ""]
  | NeverSynced [@ocaml.doc ""]
  | Failed [@ocaml.doc ""]
  | InSync [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec bpa_status_message =
  | Unknown [@ocaml.doc ""]
  | DEFAULTED_FOR_SLR_MISSING_ON_HOLD [@ocaml.doc ""]
  | SYNC_ON_HOLD [@ocaml.doc ""]
  | DEFAULTED_FOR_SLR_MISSING [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec account_level_bpa_sync = {
  bpa_impacts_lightsail : boolean_ option;
      [@ocaml.doc
        "A Boolean value that indicates whether account-level block public access is affecting \
         your Lightsail buckets."]
  message : bpa_status_message option;
      [@ocaml.doc
        "A message that provides a reason for a [Failed] or [Defaulted] synchronization status.\n\n\
        \ The following messages are possible:\n\n\
        \ \n\
         {ul {- [SYNC_ON_HOLD] - The synchronization has not yet happened. This status message \
         occurs immediately after you create your first Lightsail bucket. This status message \
         should change after the first synchronization happens, approximately 1 hour after the \
         first bucket is created.} {- [DEFAULTED_FOR_SLR_MISSING] - The synchronization failed \
         because the required service-linked role is missing from your Amazon Web Services \
         account. The account-level BPA configuration for your Lightsail buckets is defaulted to \
         {i active} until the synchronization can occur. This means that all your buckets are \
         private and not publicly accessible. For more information about how to create the \
         required service-linked role to allow synchronization, see {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-using-service-linked-roles \
         }Using Service-Linked Roles for Amazon Lightsail} in the {i Amazon Lightsail Developer \
         Guide}.} {- [DEFAULTED_FOR_SLR_MISSING_ON_HOLD] - The synchronization failed because the \
         required service-linked role is missing from your Amazon Web Services account. \
         Account-level BPA is not yet configured for your Lightsail buckets. Therefore, only the \
         bucket access permissions and individual object access permissions apply to your \
         Lightsail buckets. For more information about how to create the required service-linked \
         role to allow synchronization, see {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-using-service-linked-roles \
         }Using Service-Linked Roles for Amazon Lightsail} in the {i Amazon Lightsail Developer \
         Guide}.} {- [Unknown] - The reason that synchronization failed is unknown. Contact Amazon \
         Web Services Support for more information.}}"]
  last_synced_at : iso_date option;
      [@ocaml.doc
        "The timestamp of when the account-level BPA configuration was last synchronized. This \
         value is null when the account-level BPA configuration has not been synchronized."]
  status : account_level_bpa_sync_status option;
      [@ocaml.doc
        "The status of the account-level BPA synchronization.\n\n\
        \ The following statuses are possible:\n\n\
        \ \n\
         {ul {- [InSync] - Account-level BPA is synchronized. The Amazon S3 account-level BPA \
         configuration applies to your Lightsail buckets.} {- [NeverSynced] - Synchronization has \
         not yet happened. The Amazon S3 account-level BPA configuration does not apply to your \
         Lightsail buckets.} {- [Failed] - Synchronization failed. The Amazon S3 account-level BPA \
         configuration does not apply to your Lightsail buckets.} {- [Defaulted] - Synchronization \
         failed and account-level BPA for your Lightsail buckets is defaulted to {i active}.}}\n\
        \  You might need to complete further actions if the status is [Failed] or [Defaulted]. \
         The {!type-account_level_bpa_sync.message} parameter provides more information for those \
         statuses."]
}
[@@ocaml.doc
  "Describes the synchronization status of the Amazon Simple Storage Service (Amazon S3) \
   account-level block public access (BPA) feature for your Lightsail buckets.\n\n\
  \ The account-level BPA feature of Amazon S3 provides centralized controls to limit public \
   access to all Amazon S3 buckets in an account. BPA can make all Amazon S3 buckets in an Amazon \
   Web Services account private regardless of the individual bucket and object permissions that \
   are configured. Lightsail buckets take into account the Amazon S3 account-level BPA \
   configuration when allowing or denying public access. To do this, Lightsail periodically \
   fetches the account-level BPA configuration from Amazon S3. When the account-level BPA status \
   is [InSync], the Amazon S3 account-level BPA configuration is synchronized and it applies to \
   your Lightsail buckets. For more information about Amazon Simple Storage Service account-level \
   BPA and how it affects Lightsail buckets, see {{: \
   https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-block-public-access-for-buckets \
   }Block public access for buckets in Amazon Lightsail} in the {i Amazon Lightsail Developer \
   Guide}."]

type nonrec get_buckets_result = {
  account_level_bpa_sync : account_level_bpa_sync option;
      [@ocaml.doc
        "An object that describes the synchronization status of the Amazon S3 account-level block \
         public access feature for your Lightsail buckets.\n\n\
        \ For more information about this feature and how it affects Lightsail buckets, see {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-block-public-access-for-buckets \
         }Block public access for buckets in Amazon Lightsail}."]
  next_page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ A next page token is not returned if there are no more results to display.\n\n\
        \ To get the next page of results, perform another [GetBuckets] request and specify the \
         next page token using the [pageToken] parameter."]
  buckets : bucket_list option; [@ocaml.doc "An array of objects that describe buckets."]
}
[@@ocaml.doc ""]

type nonrec get_buckets_request = {
  include_cors : boolean_ option;
      [@ocaml.doc
        "A Boolean value that indicates whether to include Lightsail bucket CORS configuration in \
         the response. For more information, see {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/configure-cors.html }Configuring \
         cross-origin resource sharing (CORS)}.\n\n\
        \  This parameter is only supported when getting a single bucket with \
         {!type-get_buckets_request.bucket_name} specified. The default value for this parameter \
         is [False]."]
  include_connected_resources : boolean_ option;
      [@ocaml.doc
        "A Boolean value that indicates whether to include Lightsail instances that were given \
         access to the bucket using the {{: \
         https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_SetResourceAccessForBucket.html \
         }SetResourceAccessForBucket} action."]
  page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ To get a page token, perform an initial [GetBuckets] request. If your results are \
         paginated, the response will return a next page token that you can specify as the page \
         token in a subsequent request."]
  bucket_name : bucket_name option;
      [@ocaml.doc
        "The name of the bucket for which to return information.\n\n\
        \ When omitted, the response includes all of your buckets in the Amazon Web Services \
         Region where the request is made."]
}
[@@ocaml.doc ""]

type nonrec bucket_metric_name = NumberOfObjects [@ocaml.doc ""] | BucketSizeBytes [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec get_bucket_metric_data_result = {
  metric_data : metric_datapoint_list option;
      [@ocaml.doc "An array of objects that describe the metric data returned."]
  metric_name : bucket_metric_name option; [@ocaml.doc "The name of the metric returned."]
}
[@@ocaml.doc ""]

type nonrec get_bucket_metric_data_request = {
  unit_ : metric_unit;
      [@ocaml.doc
        "The unit for the metric data request.\n\n\
        \ Valid units depend on the metric data being requested. For the valid units with each \
         available metric, see the {!type-get_bucket_metric_data_request.metric_name} parameter."]
  statistics : metric_statistic_list;
      [@ocaml.doc
        "The statistic for the metric.\n\n\
        \ The following statistics are available:\n\n\
        \ \n\
         {ul {- [Minimum] - The lowest value observed during the specified period. Use this value \
         to determine low volumes of activity for your application.} {- [Maximum] - The highest \
         value observed during the specified period. Use this value to determine high volumes of \
         activity for your application.} {- [Sum] - The sum of all values submitted for the \
         matching metric. You can use this statistic to determine the total volume of a metric.} \
         {- [Average] - The value of [Sum] / [SampleCount] during the specified period. By \
         comparing this statistic with the [Minimum] and [Maximum] values, you can determine the \
         full scope of a metric and how close the average use is to the [Minimum] and [Maximum] \
         values. This comparison helps you to know when to increase or decrease your resources.} \
         {- [SampleCount] - The count, or number, of data points used for the statistical \
         calculation.}}"]
  period : metric_period;
      [@ocaml.doc
        "The granularity, in seconds, of the returned data points.\n\n\
        \  Bucket storage metrics are reported once per day. Therefore, you should specify a \
         period of 86400 seconds, which is the number of seconds in a day."]
  end_time : iso_date; [@ocaml.doc "The timestamp indicating the latest data to be returned."]
  start_time : iso_date; [@ocaml.doc "The timestamp indicating the earliest data to be returned."]
  metric_name : bucket_metric_name;
      [@ocaml.doc
        "The metric for which you want to return information.\n\n\
        \ Valid bucket metric names are listed below, along with the most useful statistics to \
         include in your request, and the published unit value.\n\n\
        \  These bucket metrics are reported once per day.\n\n\
        \  \n\
         {ul {- {b  [BucketSizeBytes] } - The amount of data in bytes stored in a bucket. This \
         value is calculated by summing the size of all objects in the bucket (including object \
         versions), including the size of all parts for all incomplete multipart uploads to the \
         bucket.\n\n\
        \ Statistics: The most useful statistic is [Maximum].\n\n\
        \ Unit: The published unit is [Bytes].} {- {b  [NumberOfObjects] } - The total number of \
         objects stored in a bucket. This value is calculated by counting all objects in the \
         bucket (including object versions) and the total number of parts for all incomplete \
         multipart uploads to the bucket.\n\n\
        \ Statistics: The most useful statistic is [Average].\n\n\
        \ Unit: The published unit is [Count].}}"]
  bucket_name : bucket_name; [@ocaml.doc "The name of the bucket for which to get metric data."]
}
[@@ocaml.doc ""]

type nonrec bucket_bundle = {
  is_active : boolean_ option;
      [@ocaml.doc "Indicates whether the bundle is active. Use for a new or existing bucket."]
  transfer_per_month_in_gb : integer option;
      [@ocaml.doc "The monthly network transfer quota of the bundle."]
  storage_per_month_in_gb : integer option; [@ocaml.doc "The storage size of the bundle, in GB."]
  price : float_ option; [@ocaml.doc "The monthly price of the bundle, in US dollars."]
  name : non_empty_string option; [@ocaml.doc "The name of the bundle."]
  bundle_id : non_empty_string option; [@ocaml.doc "The ID of the bundle."]
}
[@@ocaml.doc
  "Describes the specifications of a bundle that can be applied to an Amazon Lightsail bucket.\n\n\
  \ A bucket bundle specifies the monthly cost, storage space, and data transfer quota for a \
   bucket."]

type nonrec bucket_bundle_list = bucket_bundle list [@@ocaml.doc ""]

type nonrec get_bucket_bundles_result = {
  bundles : bucket_bundle_list option; [@ocaml.doc "An object that describes bucket bundles."]
}
[@@ocaml.doc ""]

type nonrec get_bucket_bundles_request = {
  include_inactive : boolean_ option;
      [@ocaml.doc
        "A Boolean value that indicates whether to include inactive (unavailable) bundles in the \
         response of your request."]
}
[@@ocaml.doc ""]

type nonrec iam_access_key_id = string [@@ocaml.doc ""]

type nonrec access_key_last_used = {
  service_name : string_ option;
      [@ocaml.doc
        "The name of the Amazon Web Services service with which this access key was most recently \
         used.\n\n\
        \ This value is [N/A] if the access key has not been used."]
  region : string_ option;
      [@ocaml.doc
        "The Amazon Web Services Region where this access key was most recently used.\n\n\
        \ This value is [N/A] if the access key has not been used."]
  last_used_date : iso_date option;
      [@ocaml.doc
        "The date and time when the access key was most recently used.\n\n\
        \ This value is null if the access key has not been used."]
}
[@@ocaml.doc
  "Describes the last time an access key was used.\n\n\
  \  This object does not include data in the response of a {{: \
   https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_CreateBucketAccessKey.html \
   }CreateBucketAccessKey} action."]

type nonrec access_key = {
  last_used : access_key_last_used option;
      [@ocaml.doc
        "An object that describes the last time the access key was used.\n\n\
        \  This object does not include data in the response of a {{: \
         https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_CreateBucketAccessKey.html \
         }CreateBucketAccessKey} action. If the access key has not been used, the [region] and \
         [serviceName] values are [N/A], and the [lastUsedDate] value is null."]
  created_at : iso_date option; [@ocaml.doc "The timestamp when the access key was created."]
  status : status_type option;
      [@ocaml.doc
        "The status of the access key.\n\n\
        \ A status of [Active] means that the key is valid, while [Inactive] means it is not."]
  secret_access_key : non_empty_string option;
      [@ocaml.doc
        "The secret access key used to sign requests.\n\n\
        \ You should store the secret access key in a safe location. We recommend that you delete \
         the access key if the secret access key is compromised."]
  access_key_id : iam_access_key_id option; [@ocaml.doc "The ID of the access key."]
}
[@@ocaml.doc
  "Describes an access key for an Amazon Lightsail bucket.\n\n\
  \ Access keys grant full programmatic access to the specified bucket and its objects. You can \
   have a maximum of two access keys per bucket. Use the {{: \
   https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_CreateBucketAccessKey.html \
   }CreateBucketAccessKey} action to create an access key for a specific bucket. For more \
   information about access keys, see {{: \
   https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-creating-bucket-access-keys \
   }Creating access keys for a bucket in Amazon Lightsail} in the {i Amazon Lightsail Developer \
   Guide}.\n\n\
  \  The {!type-access_key.secret_access_key} value is returned only in response to the \
   [CreateBucketAccessKey] action. You can get a secret access key only when you first create an \
   access key; you cannot get the secret access key later. If you lose the secret access key, you \
   must create a new access key."]

type nonrec access_key_list = access_key list [@@ocaml.doc ""]

type nonrec get_bucket_access_keys_result = {
  access_keys : access_key_list option;
      [@ocaml.doc "An object that describes the access keys for the specified bucket."]
}
[@@ocaml.doc ""]

type nonrec get_bucket_access_keys_request = {
  bucket_name : bucket_name; [@ocaml.doc "The name of the bucket for which to return access keys."]
}
[@@ocaml.doc ""]

type nonrec blueprint_type = App [@ocaml.doc ""] | Os [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec blueprint = {
  app_category : app_category option;
      [@ocaml.doc
        "Virtual computer blueprints that are supported by Lightsail for Research.\n\n\
        \  This parameter only applies to Lightsail for Research resources."]
  platform : instance_platform option;
      [@ocaml.doc
        "The operating system platform (either Linux/Unix-based or Windows Server-based) of the \
         blueprint."]
  license_url : string_ option;
      [@ocaml.doc "The end-user license agreement URL for the image or blueprint."]
  product_url : string_ option;
      [@ocaml.doc "The product URL to learn more about the image or blueprint."]
  version_code : string_ option; [@ocaml.doc "The version code."]
  version : string_ option;
      [@ocaml.doc
        "The version number of the operating system, application, or stack ( [2016.03.0])."]
  min_power : integer option;
      [@ocaml.doc
        "The minimum bundle power required to run this blueprint. For example, you need a bundle \
         with a power value of 500 or more to create an instance that uses a blueprint with a \
         minimum power value of 500. [0] indicates that the blueprint runs on all instance sizes."]
  is_active : boolean_ option;
      [@ocaml.doc
        "A Boolean value indicating whether the blueprint is active. Inactive blueprints are \
         listed to support customers with existing instances but are not necessarily available for \
         launch of new instances. Blueprints are marked inactive when they become outdated due to \
         operating system updates or new application releases."]
  description : string_ option; [@ocaml.doc "The description of the blueprint."]
  type_ : blueprint_type option; [@ocaml.doc "The type of the blueprint ([os] or [app])."]
  group : non_empty_string option; [@ocaml.doc "The group name of the blueprint ([amazon-linux])."]
  name : resource_name option; [@ocaml.doc "The friendly name of the blueprint ([Amazon Linux])."]
  blueprint_id : non_empty_string option;
      [@ocaml.doc
        "The ID for the virtual private server image ([app_wordpress_x_x] or [app_lamp_x_x])."]
}
[@@ocaml.doc "Describes a blueprint (a virtual private server image)."]

type nonrec blueprint_list = blueprint list [@@ocaml.doc ""]

type nonrec get_blueprints_result = {
  next_page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ A next page token is not returned if there are no more results to display.\n\n\
        \ To get the next page of results, perform another [GetBlueprints] request and specify the \
         next page token using the [pageToken] parameter."]
  blueprints : blueprint_list option;
      [@ocaml.doc
        "An array of key-value pairs that contains information about the available blueprints."]
}
[@@ocaml.doc ""]

type nonrec get_blueprints_request = {
  app_category : app_category option;
      [@ocaml.doc
        "Returns a list of blueprints that are specific to Lightsail for Research.\n\n\
        \  You must use this parameter to view Lightsail for Research blueprints."]
  page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ To get a page token, perform an initial [GetBlueprints] request. If your results are \
         paginated, the response will return a next page token that you can specify as the page \
         token in a subsequent request."]
  include_inactive : boolean_ option;
      [@ocaml.doc
        "A Boolean value that indicates whether to include inactive (unavailable) blueprints in \
         the response of your request."]
}
[@@ocaml.doc ""]

type nonrec auto_snapshot_status =
  | NOT_FOUND [@ocaml.doc ""]
  | IN_PROGRESS [@ocaml.doc ""]
  | FAILED [@ocaml.doc ""]
  | SUCCESS [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec attached_disk = {
  size_in_gb : integer option; [@ocaml.doc "The size of the disk in GB."]
  path : string_ option; [@ocaml.doc "The path of the disk ([/dev/xvdf])."]
}
[@@ocaml.doc
  "Describes a block storage disk that is attached to an instance, and is included in an automatic \
   snapshot."]

type nonrec attached_disk_list = attached_disk list [@@ocaml.doc ""]

type nonrec auto_snapshot_details = {
  from_attached_disks : attached_disk_list option;
      [@ocaml.doc
        "An array of objects that describe the block storage disks attached to the instance when \
         the automatic snapshot was created."]
  status : auto_snapshot_status option; [@ocaml.doc "The status of the automatic snapshot."]
  created_at : iso_date option;
      [@ocaml.doc "The timestamp when the automatic snapshot was created."]
  date : string_ option; [@ocaml.doc "The date of the automatic snapshot in [YYYY-MM-DD] format."]
}
[@@ocaml.doc "Describes an automatic snapshot."]

type nonrec auto_snapshot_details_list = auto_snapshot_details list [@@ocaml.doc ""]

type nonrec get_auto_snapshots_result = {
  auto_snapshots : auto_snapshot_details_list option;
      [@ocaml.doc
        "An array of objects that describe the automatic snapshots that are available for the \
         specified source instance or disk."]
  resource_type : resource_type option;
      [@ocaml.doc
        "The resource type of the automatic snapshot. The possible values are {!type-instance}, \
         and {!type-disk}."]
  resource_name : resource_name option;
      [@ocaml.doc "The name of the source instance or disk for the automatic snapshots."]
}
[@@ocaml.doc ""]

type nonrec get_auto_snapshots_request = {
  resource_name : resource_name;
      [@ocaml.doc
        "The name of the source instance or disk from which to get automatic snapshot information."]
}
[@@ocaml.doc ""]

type nonrec alarm = {
  tags : tag_list option;
      [@ocaml.doc
        "The tag keys and optional values for the resource. For more information about tags in \
         Lightsail, see the {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-tags }Amazon \
         Lightsail Developer Guide}."]
  notification_enabled : boolean_ option; [@ocaml.doc "Indicates whether the alarm is enabled."]
  notification_triggers : notification_trigger_list option;
      [@ocaml.doc "The alarm states that trigger a notification."]
  contact_protocols : contact_protocols_list option;
      [@ocaml.doc
        "The contact protocols for the alarm, such as [Email], [SMS] (text messaging), or both."]
  unit_ : metric_unit option; [@ocaml.doc "The unit of the metric associated with the alarm."]
  state : alarm_state option;
      [@ocaml.doc
        "The current state of the alarm.\n\n\
        \ An alarm has the following possible states:\n\n\
        \ \n\
         {ul {- [ALARM] - The metric is outside of the defined threshold.} {- [INSUFFICIENT_DATA] \
         - The alarm has just started, the metric is not available, or not enough data is \
         available for the metric to determine the alarm state.} {- [OK] - The metric is within \
         the defined threshold.}}"]
  metric_name : metric_name option; [@ocaml.doc "The name of the metric associated with the alarm."]
  statistic : metric_statistic option;
      [@ocaml.doc
        "The statistic for the metric associated with the alarm.\n\n\
        \ The following statistics are available:\n\n\
        \ \n\
         {ul {- [Minimum] - The lowest value observed during the specified period. Use this value \
         to determine low volumes of activity for your application.} {- [Maximum] - The highest \
         value observed during the specified period. Use this value to determine high volumes of \
         activity for your application.} {- [Sum] - All values submitted for the matching metric \
         added together. You can use this statistic to determine the total volume of a metric.} {- \
         [Average] - The value of Sum / SampleCount during the specified period. By comparing this \
         statistic with the Minimum and Maximum values, you can determine the full scope of a \
         metric and how close the average use is to the Minimum and Maximum values. This \
         comparison helps you to know when to increase or decrease your resources.} {- \
         [SampleCount] - The count, or number, of data points used for the statistical \
         calculation.}}"]
  treat_missing_data : treat_missing_data option;
      [@ocaml.doc
        "Specifies how the alarm handles missing data points.\n\n\
        \ An alarm can treat missing data in the following ways:\n\n\
        \ \n\
         {ul {- [breaching] - Assume the missing data is not within the threshold. Missing data \
         counts towards the number of times the metric is not within the threshold.} {- \
         [notBreaching] - Assume the missing data is within the threshold. Missing data does not \
         count towards the number of times the metric is not within the threshold.} {- [ignore] - \
         Ignore the missing data. Maintains the current alarm state.} {- [missing] - Missing data \
         is treated as missing.}}"]
  datapoints_to_alarm : integer option;
      [@ocaml.doc
        "The number of data points that must not within the specified threshold to trigger the \
         alarm."]
  threshold : double option;
      [@ocaml.doc "The value against which the specified statistic is compared."]
  period : metric_period option;
      [@ocaml.doc "The period, in seconds, over which the statistic is applied."]
  evaluation_periods : integer option;
      [@ocaml.doc "The number of periods over which data is compared to the specified threshold."]
  comparison_operator : comparison_operator option;
      [@ocaml.doc
        "The arithmetic operation used when comparing the specified statistic and threshold."]
  monitored_resource_info : monitored_resource_info option;
      [@ocaml.doc "An object that lists information about the resource monitored by the alarm."]
  support_code : string_ option;
      [@ocaml.doc
        "The support code. Include this code in your email to support when you have questions \
         about your Lightsail alarm. This code enables our support team to look up your Lightsail \
         information more easily."]
  resource_type : resource_type option; [@ocaml.doc "The Lightsail resource type of the alarm."]
  location : resource_location option;
      [@ocaml.doc "An object that lists information about the location of the alarm."]
  created_at : iso_date option; [@ocaml.doc "The timestamp when the alarm was created."]
  arn : non_empty_string option; [@ocaml.doc "The Amazon Resource Name (ARN) of the alarm."]
  name : resource_name option; [@ocaml.doc "The name of the alarm."]
}
[@@ocaml.doc
  "Describes an alarm.\n\n\
  \ An alarm is a way to monitor your Lightsail resource metrics. For more information, see {{: \
   https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-alarms }Alarms in \
   Amazon Lightsail}."]

type nonrec alarms_list = alarm list [@@ocaml.doc ""]

type nonrec get_alarms_result = {
  next_page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ A next page token is not returned if there are no more results to display.\n\n\
        \ To get the next page of results, perform another [GetAlarms] request and specify the \
         next page token using the [pageToken] parameter."]
  alarms : alarms_list option; [@ocaml.doc "An array of objects that describe the alarms."]
}
[@@ocaml.doc ""]

type nonrec get_alarms_request = {
  monitored_resource_name : resource_name option;
      [@ocaml.doc
        "The name of the Lightsail resource being monitored by the alarm.\n\n\
        \ Specify a monitored resource name to return information about all alarms for a specific \
         resource."]
  page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ To get a page token, perform an initial [GetAlarms] request. If your results are \
         paginated, the response will return a next page token that you can specify as the page \
         token in a subsequent request."]
  alarm_name : resource_name option;
      [@ocaml.doc
        "The name of the alarm.\n\n\
        \ Specify an alarm name to return information about a specific alarm."]
}
[@@ocaml.doc ""]

type nonrec get_active_names_result = {
  next_page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ A next page token is not returned if there are no more results to display.\n\n\
        \ To get the next page of results, perform another [GetActiveNames] request and specify \
         the next page token using the [pageToken] parameter."]
  active_names : string_list option;
      [@ocaml.doc "The list of active names returned by the get active names request."]
}
[@@ocaml.doc ""]

type nonrec get_active_names_request = {
  page_token : string_ option;
      [@ocaml.doc
        "The token to advance to the next page of results from your request.\n\n\
        \ To get a page token, perform an initial [GetActiveNames] request. If your results are \
         paginated, the response will return a next page token that you can specify as the page \
         token in a subsequent request."]
}
[@@ocaml.doc ""]

type nonrec export_snapshot_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec export_snapshot_request = {
  source_snapshot_name : resource_name;
      [@ocaml.doc "The name of the instance or disk snapshot to be exported to Amazon EC2."]
}
[@@ocaml.doc ""]

type nonrec enable_add_on_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec add_on_type = StopInstanceOnIdle [@ocaml.doc ""] | AutoSnapshot [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec auto_snapshot_add_on_request = {
  snapshot_time_of_day : time_of_day option;
      [@ocaml.doc
        "The daily time when an automatic snapshot will be created.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be in [HH:00] format, and in an hourly increment.} {- Specified in \
         Coordinated Universal Time (UTC).} {- The snapshot will be automatically created between \
         the time specified and up to 45 minutes after.}}"]
}
[@@ocaml.doc
  "Describes a request to enable or modify the automatic snapshot add-on for an Amazon Lightsail \
   instance or disk.\n\n\
  \ When you modify the automatic snapshot time for a resource, it is typically effective \
   immediately except under the following conditions:\n\n\
  \ \n\
   {ul {- If an automatic snapshot has been created for the current day, and you change the \
   snapshot time to a later time of day, then the new snapshot time will be effective the \
   following day. This ensures that two snapshots are not created for the current day.} {- If an \
   automatic snapshot has not yet been created for the current day, and you change the snapshot \
   time to an earlier time of day, then the new snapshot time will be effective the following day \
   and a snapshot is automatically created at the previously set time for the current day. This \
   ensures that a snapshot is created for the current day.} {- If an automatic snapshot has not \
   yet been created for the current day, and you change the snapshot time to a time that is within \
   30 minutes from your current time, then the new snapshot time will be effective the following \
   day and a snapshot is automatically created at the previously set time for the current day. \
   This ensures that a snapshot is created for the current day, because 30 minutes is required \
   between your current time and the new snapshot time that you specify.} {- If an automatic \
   snapshot is scheduled to be created within 30 minutes from your current time and you change the \
   snapshot time, then the new snapshot time will be effective the following day and a snapshot is \
   automatically created at the previously set time for the current day. This ensures that a \
   snapshot is created for the current day, because 30 minutes is required between your current \
   time and the new snapshot time that you specify.}}"]

type nonrec add_on_request = {
  stop_instance_on_idle_request : stop_instance_on_idle_request option;
      [@ocaml.doc
        "An object that represents additional parameters when enabling or modifying the \
         [StopInstanceOnIdle] add-on.\n\n\
        \  This object only applies to Lightsail for Research resources."]
  auto_snapshot_add_on_request : auto_snapshot_add_on_request option;
      [@ocaml.doc
        "An object that represents additional parameters when enabling or modifying the automatic \
         snapshot add-on."]
  add_on_type : add_on_type; [@ocaml.doc "The add-on type."]
}
[@@ocaml.doc
  "Describes a request to enable, modify, or disable an add-on for an Amazon Lightsail resource.\n\n\
  \  An additional cost may be associated with enabling add-ons. For more information, see the {{: \
   https://aws.amazon.com/lightsail/pricing/ }Lightsail pricing page}."]

type nonrec enable_add_on_request = {
  add_on_request : add_on_request;
      [@ocaml.doc "An array of strings representing the add-on to enable or modify."]
  resource_name : resource_name;
      [@ocaml.doc "The name of the source resource for which to enable or modify the add-on."]
}
[@@ocaml.doc ""]

type nonrec download_default_key_pair_result = {
  created_at : iso_date option; [@ocaml.doc "The timestamp when the default key pair was created."]
  private_key_base64 : base64 option; [@ocaml.doc "A base64-encoded RSA private key."]
  public_key_base64 : base64 option;
      [@ocaml.doc "A base64-encoded public key of the [ssh-rsa] type."]
}
[@@ocaml.doc ""]

type nonrec download_default_key_pair_request = unit [@@ocaml.doc ""]

type nonrec disable_add_on_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec disable_add_on_request = {
  resource_name : resource_name;
      [@ocaml.doc "The name of the source resource for which to disable the add-on."]
  add_on_type : add_on_type; [@ocaml.doc "The add-on type to disable."]
}
[@@ocaml.doc ""]

type nonrec detach_static_ip_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec detach_static_ip_request = {
  static_ip_name : resource_name;
      [@ocaml.doc "The name of the static IP to detach from the instance."]
}
[@@ocaml.doc ""]

type nonrec detach_instances_from_load_balancer_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec detach_instances_from_load_balancer_request = {
  instance_names : resource_name_list;
      [@ocaml.doc
        "An array of strings containing the names of the instances you want to detach from the \
         load balancer."]
  load_balancer_name : resource_name; [@ocaml.doc "The name of the Lightsail load balancer."]
}
[@@ocaml.doc ""]

type nonrec detach_disk_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec detach_disk_request = {
  disk_name : resource_name;
      [@ocaml.doc "The unique name of the disk you want to detach from your instance ([my-disk])."]
}
[@@ocaml.doc ""]

type nonrec detach_certificate_from_distribution_result = {
  operation : operation option;
      [@ocaml.doc
        "An object that describes the result of the action, such as the status of the request, the \
         timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec detach_certificate_from_distribution_request = {
  distribution_name : resource_name;
      [@ocaml.doc
        "The name of the distribution from which to detach the certificate.\n\n\
        \ Use the [GetDistributions] action to get a list of distribution names that you can \
         specify."]
}
[@@ocaml.doc ""]

type nonrec delete_relational_database_snapshot_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec delete_relational_database_snapshot_request = {
  relational_database_snapshot_name : resource_name;
      [@ocaml.doc "The name of the database snapshot that you are deleting."]
}
[@@ocaml.doc ""]

type nonrec delete_relational_database_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec delete_relational_database_request = {
  final_relational_database_snapshot_name : resource_name option;
      [@ocaml.doc
        "The name of the database snapshot created if [skip final snapshot] is [false], which is \
         the default value for that parameter.\n\n\
        \  Specifying this parameter and also specifying the [skip final snapshot] parameter to \
         [true] results in an error.\n\n\
        \  Constraints:\n\n\
        \ \n\
         {ul {- Must contain from 2 to 255 alphanumeric characters, or hyphens.} {- The first and \
         last character must be a letter or number.}}"]
  skip_final_snapshot : boolean_ option;
      [@ocaml.doc
        "Determines whether a final database snapshot is created before your database is deleted. \
         If [true] is specified, no database snapshot is created. If [false] is specified, a \
         database snapshot is created before your database is deleted.\n\n\
        \ You must specify the [final relational database snapshot name] parameter if the [skip \
         final snapshot] parameter is [false].\n\n\
        \ Default: [false]"]
  relational_database_name : resource_name;
      [@ocaml.doc "The name of the database that you are deleting."]
}
[@@ocaml.doc ""]

type nonrec delete_load_balancer_tls_certificate_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec delete_load_balancer_tls_certificate_request = {
  force : boolean_ option;
      [@ocaml.doc
        "When [true], forces the deletion of an SSL/TLS certificate.\n\n\
        \ There can be two certificates associated with a Lightsail load balancer: the primary and \
         the backup. The {!type-delete_load_balancer_tls_certificate_request.force} parameter is \
         required when the primary SSL/TLS certificate is in use by an instance attached to the \
         load balancer."]
  certificate_name : resource_name; [@ocaml.doc "The SSL/TLS certificate name."]
  load_balancer_name : resource_name; [@ocaml.doc "The load balancer name."]
}
[@@ocaml.doc ""]

type nonrec delete_load_balancer_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec delete_load_balancer_request = {
  load_balancer_name : resource_name;
      [@ocaml.doc "The name of the load balancer you want to delete."]
}
[@@ocaml.doc ""]

type nonrec delete_known_host_keys_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec delete_known_host_keys_request = {
  instance_name : resource_name;
      [@ocaml.doc
        "The name of the instance for which you want to reset the host key or certificate."]
}
[@@ocaml.doc ""]

type nonrec delete_key_pair_result = {
  operation : operation option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec delete_key_pair_request = {
  expected_fingerprint : string_ option;
      [@ocaml.doc
        "The RSA fingerprint of the Lightsail default key pair to delete.\n\n\
        \  The {!type-delete_key_pair_request.expected_fingerprint} parameter is required only \
         when specifying to delete a Lightsail default key pair."]
  key_pair_name : resource_name; [@ocaml.doc "The name of the key pair to delete."]
}
[@@ocaml.doc ""]

type nonrec delete_instance_snapshot_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec delete_instance_snapshot_request = {
  instance_snapshot_name : resource_name; [@ocaml.doc "The name of the snapshot to delete."]
}
[@@ocaml.doc ""]

type nonrec delete_instance_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec delete_instance_request = {
  force_delete_add_ons : boolean_ option;
      [@ocaml.doc "A Boolean value to indicate whether to delete all add-ons for the instance."]
  instance_name : resource_name; [@ocaml.doc "The name of the instance to delete."]
}
[@@ocaml.doc ""]

type nonrec delete_domain_entry_result = {
  operation : operation option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec delete_domain_entry_request = {
  domain_entry : domain_entry;
      [@ocaml.doc "An array of key-value pairs containing information about your domain entries."]
  domain_name : domain_name; [@ocaml.doc "The name of the domain entry to delete."]
}
[@@ocaml.doc ""]

type nonrec delete_domain_result = {
  operation : operation option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec delete_domain_request = {
  domain_name : domain_name; [@ocaml.doc "The specific domain name to delete."]
}
[@@ocaml.doc ""]

type nonrec delete_distribution_result = {
  operation : operation option;
      [@ocaml.doc
        "An object that describes the result of the action, such as the status of the request, the \
         timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec delete_distribution_request = {
  distribution_name : resource_name option;
      [@ocaml.doc
        "The name of the distribution to delete.\n\n\
        \ Use the [GetDistributions] action to get a list of distribution names that you can \
         specify."]
}
[@@ocaml.doc ""]

type nonrec delete_disk_snapshot_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec delete_disk_snapshot_request = {
  disk_snapshot_name : resource_name;
      [@ocaml.doc "The name of the disk snapshot you want to delete ([my-disk-snapshot])."]
}
[@@ocaml.doc ""]

type nonrec delete_disk_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec delete_disk_request = {
  force_delete_add_ons : boolean_ option;
      [@ocaml.doc "A Boolean value to indicate whether to delete all add-ons for the disk."]
  disk_name : resource_name;
      [@ocaml.doc "The unique name of the disk you want to delete ([my-disk])."]
}
[@@ocaml.doc ""]

type nonrec delete_container_service_result = unit [@@ocaml.doc ""]

type nonrec delete_container_service_request = {
  service_name : container_service_name; [@ocaml.doc "The name of the container service to delete."]
}
[@@ocaml.doc ""]

type nonrec delete_container_image_result = unit [@@ocaml.doc ""]

type nonrec delete_container_image_request = {
  image : string_;
      [@ocaml.doc
        "The name of the container image to delete from the container service.\n\n\
        \ Use the [GetContainerImages] action to get the name of the container images that are \
         registered to a container service.\n\n\
        \  Container images sourced from your Lightsail container service, that are registered and \
         stored on your service, start with a colon ([:]). For example, \
         [:container-service-1.mystaticwebsite.1]. Container images sourced from a public registry \
         like Docker Hub don't start with a colon. For example, [nginx:latest] or [nginx]."]
  service_name : container_service_name;
      [@ocaml.doc
        "The name of the container service for which to delete a registered container image."]
}
[@@ocaml.doc ""]

type nonrec delete_contact_method_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec delete_contact_method_request = {
  protocol : contact_protocol;
      [@ocaml.doc
        "The protocol that will be deleted, such as [Email] or [SMS] (text messaging).\n\n\
        \  To delete an [Email] and an [SMS] contact method if you added both, you must run \
         separate [DeleteContactMethod] actions to delete each protocol."]
}
[@@ocaml.doc ""]

type nonrec delete_certificate_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec delete_certificate_request = {
  certificate_name : certificate_name;
      [@ocaml.doc
        "The name of the certificate to delete.\n\n\
        \ Use the [GetCertificates] action to get a list of certificate names that you can specify."]
}
[@@ocaml.doc ""]

type nonrec delete_bucket_access_key_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec delete_bucket_access_key_request = {
  access_key_id : non_empty_string;
      [@ocaml.doc
        "The ID of the access key to delete.\n\n\
        \ Use the {{: \
         https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_GetBucketAccessKeys.html \
         }GetBucketAccessKeys} action to get a list of access key IDs that you can specify."]
  bucket_name : bucket_name; [@ocaml.doc "The name of the bucket that the access key belongs to."]
}
[@@ocaml.doc ""]

type nonrec delete_bucket_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec delete_bucket_request = {
  force_delete : boolean_ option;
      [@ocaml.doc
        "A Boolean value that indicates whether to force delete the bucket.\n\n\
        \ You must force delete the bucket if it has one of the following conditions:\n\n\
        \ \n\
         {ul {- The bucket is the origin of a distribution.} {- The bucket has instances that were \
         granted access to it using the {{: \
         https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_SetResourceAccessForBucket.html \
         }SetResourceAccessForBucket} action.} {- The bucket has objects.} {- The bucket has \
         access keys.}}\n\
        \  Force deleting a bucket might impact other resources that rely on the bucket, such as \
         instances, distributions, or software that use the issued access keys."]
  bucket_name : bucket_name;
      [@ocaml.doc
        "The name of the bucket to delete.\n\n\
        \ Use the {{: \
         https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_GetBuckets.html \
         }GetBuckets} action to get a list of bucket names that you can specify."]
}
[@@ocaml.doc ""]

type nonrec delete_auto_snapshot_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec auto_snapshot_date = string [@@ocaml.doc ""]

type nonrec delete_auto_snapshot_request = {
  date : auto_snapshot_date;
      [@ocaml.doc
        "The date of the automatic snapshot to delete in [YYYY-MM-DD] format. Use the [get auto \
         snapshots] operation to get the available automatic snapshots for a resource."]
  resource_name : resource_name;
      [@ocaml.doc
        "The name of the source instance or disk from which to delete the automatic snapshot."]
}
[@@ocaml.doc ""]

type nonrec delete_alarm_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec delete_alarm_request = {
  alarm_name : resource_name; [@ocaml.doc "The name of the alarm to delete."]
}
[@@ocaml.doc ""]

type nonrec create_relational_database_snapshot_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec create_relational_database_snapshot_request = {
  tags : tag_list option;
      [@ocaml.doc
        "The tag keys and optional values to add to the resource during create.\n\n\
        \ Use the [TagResource] action to tag a resource after it's created."]
  relational_database_snapshot_name : resource_name;
      [@ocaml.doc
        "The name for your new database snapshot.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must contain from 2 to 255 alphanumeric characters, or hyphens.} {- The first and \
         last character must be a letter or number.}}"]
  relational_database_name : resource_name;
      [@ocaml.doc "The name of the database on which to base your new snapshot."]
}
[@@ocaml.doc ""]

type nonrec create_relational_database_from_snapshot_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec create_relational_database_from_snapshot_request = {
  tags : tag_list option;
      [@ocaml.doc
        "The tag keys and optional values to add to the resource during create.\n\n\
        \ Use the [TagResource] action to tag a resource after it's created."]
  use_latest_restorable_time : boolean_ option;
      [@ocaml.doc
        "Specifies whether your database is restored from the latest backup time. A value of \
         [true] restores from the latest backup time. \n\n\
        \ Default: [false] \n\n\
        \ Constraints: Cannot be specified if the [restore time] parameter is provided."]
  restore_time : iso_date option;
      [@ocaml.doc
        "The date and time to restore your database from.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be before the latest restorable time for the database.} {- Cannot be \
         specified if the [use latest restorable time] parameter is [true].} {- Specified in \
         Coordinated Universal Time (UTC).} {- Specified in the Unix time format.\n\n\
        \ For example, if you wish to use a restore time of October 1, 2018, at 8 PM UTC, then you \
         input [1538424000] as the restore time.}}"]
  source_relational_database_name : resource_name option;
      [@ocaml.doc "The name of the source database."]
  relational_database_bundle_id : string_ option;
      [@ocaml.doc
        "The bundle ID for your new database. A bundle describes the performance specifications \
         for your database.\n\n\
        \ You can get a list of database bundle IDs by using the [get relational database bundles] \
         operation.\n\n\
        \ When creating a new database from a snapshot, you cannot choose a bundle that is smaller \
         than the bundle of the source database."]
  relational_database_snapshot_name : resource_name option;
      [@ocaml.doc "The name of the database snapshot from which to create your new database."]
  publicly_accessible : boolean_ option;
      [@ocaml.doc
        "Specifies the accessibility options for your new database. A value of [true] specifies a \
         database that is available to resources outside of your Lightsail account. A value of \
         [false] specifies a database that is available only to your Lightsail resources in the \
         same region as your database."]
  availability_zone : string_ option;
      [@ocaml.doc
        "The Availability Zone in which to create your new database. Use the [us-east-2a] \
         case-sensitive format.\n\n\
        \ You can get a list of Availability Zones by using the [get regions] operation. Be sure \
         to add the [include relational database Availability Zones] parameter to your request."]
  relational_database_name : resource_name;
      [@ocaml.doc
        "The name to use for your new Lightsail database resource.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must contain from 2 to 255 alphanumeric characters, or hyphens.} {- The first and \
         last character must be a letter or number.}}"]
}
[@@ocaml.doc ""]

type nonrec create_relational_database_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec create_relational_database_request = {
  tags : tag_list option;
      [@ocaml.doc
        "The tag keys and optional values to add to the resource during create.\n\n\
        \ Use the [TagResource] action to tag a resource after it's created."]
  publicly_accessible : boolean_ option;
      [@ocaml.doc
        "Specifies the accessibility options for your new database. A value of [true] specifies a \
         database that is available to resources outside of your Lightsail account. A value of \
         [false] specifies a database that is available only to your Lightsail resources in the \
         same region as your database."]
  preferred_maintenance_window : string_ option;
      [@ocaml.doc
        "The weekly time range during which system maintenance can occur on your new database.\n\n\
        \ The default is a 30-minute window selected at random from an 8-hour block of time for \
         each AWS Region, occurring on a random day of the week.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be in the [ddd:hh24:mi-ddd:hh24:mi] format.} {- Valid days: Mon, Tue, Wed, \
         Thu, Fri, Sat, Sun.} {- Must be at least 30 minutes.} {- Specified in Coordinated \
         Universal Time (UTC).} {- Example: [Tue:17:00-Tue:17:30]}}"]
  preferred_backup_window : string_ option;
      [@ocaml.doc
        "The daily time range during which automated backups are created for your new database if \
         automated backups are enabled.\n\n\
        \ The default is a 30-minute window selected at random from an 8-hour block of time for \
         each AWS Region. For more information about the preferred backup window time blocks for \
         each region, see the {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_WorkingWithAutomatedBackups.html#USER_WorkingWithAutomatedBackups.BackupWindow \
         }Working With Backups} guide in the Amazon Relational Database Service documentation.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be in the [hh24:mi-hh24:mi] format.\n\n\
        \ Example: [16:00-16:30]} {- Specified in Coordinated Universal Time (UTC).} {- Must not \
         conflict with the preferred maintenance window.} {- Must be at least 30 minutes.}}"]
  master_user_password : sensitive_string option;
      [@ocaml.doc
        "The password for the master user. The password can include any printable ASCII character \
         except \"/\", \"\"\", or \"\\@\". It cannot contain spaces.\n\n\
        \  {b MySQL} \n\n\
        \ Constraints: Must contain from 8 to 41 characters.\n\n\
        \  {b PostgreSQL} \n\n\
        \ Constraints: Must contain from 8 to 128 characters."]
  master_username : string_;
      [@ocaml.doc
        "The name for the master user.\n\n\
        \  {b MySQL} \n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Required for MySQL.} {- Must be 1 to 16 letters or numbers. Can contain \
         underscores.} {- First character must be a letter.} {- Can't be a reserved word for the \
         chosen database engine.\n\n\
        \ For more information about reserved words in MySQL 5.6 or 5.7, see the Keywords and \
         Reserved Words articles for {{: https://dev.mysql.com/doc/refman/5.6/en/keywords.html \
         }MySQL 5.6}, {{: https://dev.mysql.com/doc/refman/5.7/en/keywords.html }MySQL 5.7}, or \
         {{: https://dev.mysql.com/doc/refman/8.0/en/keywords.html }MySQL 8.0}.}}\n\
        \  {b PostgreSQL} \n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Required for PostgreSQL.} {- Must be 1 to 63 letters or numbers. Can contain \
         underscores.} {- First character must be a letter.} {- Can't be a reserved word for the \
         chosen database engine.\n\n\
        \ For more information about reserved words in MySQL 5.6 or 5.7, see the Keywords and \
         Reserved Words articles for {{: \
         https://www.postgresql.org/docs/9.6/sql-keywords-appendix.html }PostgreSQL 9.6}, {{: \
         https://www.postgresql.org/docs/10/sql-keywords-appendix.html }PostgreSQL 10}, {{: \
         https://www.postgresql.org/docs/11/sql-keywords-appendix.html }PostgreSQL 11}, and {{: \
         https://www.postgresql.org/docs/12/sql-keywords-appendix.html }PostgreSQL 12}.}}"]
  master_database_name : string_;
      [@ocaml.doc
        "The meaning of this parameter differs according to the database engine you use.\n\n\
        \  {b MySQL} \n\n\
        \ The name of the database to create when the Lightsail database resource is created. If \
         this parameter isn't specified, no database is created in the database resource.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must contain 1 to 64 letters or numbers.} {- Must begin with a letter. Subsequent \
         characters can be letters, underscores, or digits (0- 9).} {- Can't be a word reserved by \
         the specified database engine.\n\n\
        \ For more information about reserved words in MySQL, see the Keywords and Reserved Words \
         articles for {{: https://dev.mysql.com/doc/refman/5.6/en/keywords.html }MySQL 5.6}, {{: \
         https://dev.mysql.com/doc/refman/5.7/en/keywords.html }MySQL 5.7}, and {{: \
         https://dev.mysql.com/doc/refman/8.0/en/keywords.html }MySQL 8.0}.}}\n\
        \  {b PostgreSQL} \n\n\
        \ The name of the database to create when the Lightsail database resource is created. If \
         this parameter isn't specified, a database named [postgres] is created in the database \
         resource.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must contain 1 to 63 letters or numbers.} {- Must begin with a letter. Subsequent \
         characters can be letters, underscores, or digits (0- 9).} {- Can't be a word reserved by \
         the specified database engine.\n\n\
        \ For more information about reserved words in PostgreSQL, see the SQL Key Words articles \
         for {{: https://www.postgresql.org/docs/9.6/sql-keywords-appendix.html }PostgreSQL 9.6}, \
         {{: https://www.postgresql.org/docs/10/sql-keywords-appendix.html }PostgreSQL 10}, {{: \
         https://www.postgresql.org/docs/11/sql-keywords-appendix.html }PostgreSQL 11}, and {{: \
         https://www.postgresql.org/docs/12/sql-keywords-appendix.html }PostgreSQL 12}.}}"]
  relational_database_bundle_id : string_;
      [@ocaml.doc
        "The bundle ID for your new database. A bundle describes the performance specifications \
         for your database.\n\n\
        \ You can get a list of database bundle IDs by using the [get relational database bundles] \
         operation."]
  relational_database_blueprint_id : string_;
      [@ocaml.doc
        "The blueprint ID for your new database. A blueprint describes the major engine version of \
         a database.\n\n\
        \ You can get a list of database blueprints IDs by using the [get relational database \
         blueprints] operation."]
  availability_zone : string_ option;
      [@ocaml.doc
        "The Availability Zone in which to create your new database. Use the [us-east-2a] \
         case-sensitive format.\n\n\
        \ You can get a list of Availability Zones by using the [get regions] operation. Be sure \
         to add the [include relational database Availability Zones] parameter to your request."]
  relational_database_name : resource_name;
      [@ocaml.doc
        "The name to use for your new Lightsail database resource.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must contain from 2 to 255 alphanumeric characters, or hyphens.} {- The first and \
         last character must be a letter or number.}}"]
}
[@@ocaml.doc ""]

type nonrec create_load_balancer_tls_certificate_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec domain_name_list = domain_name list [@@ocaml.doc ""]

type nonrec create_load_balancer_tls_certificate_request = {
  tags : tag_list option;
      [@ocaml.doc
        "The tag keys and optional values to add to the resource during create.\n\n\
        \ Use the [TagResource] action to tag a resource after it's created."]
  certificate_alternative_names : domain_name_list option;
      [@ocaml.doc
        "An array of strings listing alternative domains and subdomains for your SSL/TLS \
         certificate. Lightsail will de-dupe the names for you. You can have a maximum of 9 \
         alternative names (in addition to the 1 primary domain). We do not support wildcards \
         ([*.example.com])."]
  certificate_domain_name : domain_name;
      [@ocaml.doc "The domain name ([example.com]) for your SSL/TLS certificate."]
  certificate_name : resource_name;
      [@ocaml.doc
        "The SSL/TLS certificate name.\n\n\
        \ You can have up to 10 certificates in your account at one time. Each Lightsail load \
         balancer can have up to 2 certificates associated with it at one time. There is also an \
         overall limit to the number of certificates that can be issue in a 365-day period. For \
         more information, see {{: http://docs.aws.amazon.com/acm/latest/userguide/acm-limits.html \
         }Limits}."]
  load_balancer_name : resource_name;
      [@ocaml.doc "The load balancer name where you want to create the SSL/TLS certificate."]
}
[@@ocaml.doc ""]

type nonrec create_load_balancer_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec create_load_balancer_request = {
  tls_policy_name : string_ option;
      [@ocaml.doc
        "The name of the TLS policy to apply to the load balancer.\n\n\
        \ Use the {{: \
         https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_GetLoadBalancerTlsPolicies.html \
         }GetLoadBalancerTlsPolicies} action to get a list of TLS policy names that you can \
         specify.\n\n\
        \ For more information about load balancer TLS policies, see {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-configure-load-balancer-tls-security-policy \
         }Configuring TLS security policies on your Amazon Lightsail load balancers} in the {i \
         Amazon Lightsail Developer Guide}."]
  ip_address_type : ip_address_type option;
      [@ocaml.doc
        "The IP address type for the load balancer.\n\n\
        \ The possible values are [ipv4] for IPv4 only, [ipv6] for IPv6 only, and [dualstack] for \
         IPv4 and IPv6.\n\n\
        \ The default value is [dualstack]."]
  tags : tag_list option;
      [@ocaml.doc
        "The tag keys and optional values to add to the resource during create.\n\n\
        \ Use the [TagResource] action to tag a resource after it's created."]
  certificate_alternative_names : domain_name_list option;
      [@ocaml.doc
        "The optional alternative domains and subdomains to use with your SSL/TLS certificate \
         ([www.example.com], [example.com], [m.example.com], [blog.example.com])."]
  certificate_domain_name : domain_name option;
      [@ocaml.doc
        "The domain name with which your certificate is associated ([example.com]).\n\n\
        \ If you specify {!type-create_load_balancer_request.certificate_domain_name}, then \
         {!type-create_load_balancer_request.certificate_name} is required (and vice-versa)."]
  certificate_name : resource_name option;
      [@ocaml.doc
        "The name of the SSL/TLS certificate.\n\n\
        \ If you specify {!type-create_load_balancer_request.certificate_name}, then \
         {!type-create_load_balancer_request.certificate_domain_name} is required (and \
         vice-versa)."]
  health_check_path : string_ option;
      [@ocaml.doc
        "The path you provided to perform the load balancer health check. If you didn't specify a \
         health check path, Lightsail uses the root path of your website ([\"/\"]).\n\n\
        \ You may want to specify a custom health check path other than the root of your \
         application if your home page loads slowly or has a lot of media or scripting on it."]
  instance_port : port; [@ocaml.doc "The instance port where you're creating your load balancer."]
  load_balancer_name : resource_name; [@ocaml.doc "The name of your load balancer."]
}
[@@ocaml.doc ""]

type nonrec create_key_pair_result = {
  operation : operation option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
  private_key_base64 : base64 option; [@ocaml.doc "A base64-encoded RSA private key."]
  public_key_base64 : base64 option;
      [@ocaml.doc "A base64-encoded public key of the [ssh-rsa] type."]
  key_pair : key_pair option;
      [@ocaml.doc
        "An array of key-value pairs containing information about the new key pair you just \
         created."]
}
[@@ocaml.doc ""]

type nonrec create_key_pair_request = {
  tags : tag_list option;
      [@ocaml.doc
        "The tag keys and optional values to add to the resource during create.\n\n\
        \ Use the [TagResource] action to tag a resource after it's created."]
  key_pair_name : resource_name; [@ocaml.doc "The name for your new key pair."]
}
[@@ocaml.doc ""]

type nonrec create_instance_snapshot_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec create_instance_snapshot_request = {
  tags : tag_list option;
      [@ocaml.doc
        "The tag keys and optional values to add to the resource during create.\n\n\
        \ Use the [TagResource] action to tag a resource after it's created."]
  instance_name : resource_name;
      [@ocaml.doc "The Lightsail instance on which to base your snapshot."]
  instance_snapshot_name : resource_name; [@ocaml.doc "The name for your new snapshot."]
}
[@@ocaml.doc ""]

type nonrec create_instances_from_snapshot_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec disk_map = {
  new_disk_name : resource_name option; [@ocaml.doc "The new disk name ([my-new-disk])."]
  original_disk_path : non_empty_string option;
      [@ocaml.doc "The original disk path exposed to the instance (for example, [/dev/sdh])."]
}
[@@ocaml.doc "Describes a block storage disk mapping."]

type nonrec disk_map_list = disk_map list [@@ocaml.doc ""]

type nonrec attached_disk_map = (resource_name * disk_map_list) list [@@ocaml.doc ""]

type nonrec add_on_request_list = add_on_request list [@@ocaml.doc ""]

type nonrec create_instances_from_snapshot_request = {
  use_latest_restorable_auto_snapshot : boolean_ option;
      [@ocaml.doc
        "A Boolean value to indicate whether to use the latest available automatic snapshot.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- This parameter cannot be defined together with the [restore date] parameter. The \
         [use latest restorable auto snapshot] and [restore date] parameters are mutually \
         exclusive.} {- Define this parameter only when creating a new instance from an automatic \
         snapshot. For more information, see the {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-configuring-automatic-snapshots \
         }Amazon Lightsail Developer Guide}.}}"]
  restore_date : string_ option;
      [@ocaml.doc
        "The date of the automatic snapshot to use for the new instance. Use the [get auto \
         snapshots] operation to identify the dates of the available automatic snapshots.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be specified in [YYYY-MM-DD] format.} {- This parameter cannot be defined \
         together with the [use latest restorable auto snapshot] parameter. The [restore date] and \
         [use latest restorable auto snapshot] parameters are mutually exclusive.} {- Define this \
         parameter only when creating a new instance from an automatic snapshot. For more \
         information, see the {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-configuring-automatic-snapshots \
         }Amazon Lightsail Developer Guide}.}}"]
  source_instance_name : string_ option;
      [@ocaml.doc
        "The name of the source instance from which the source automatic snapshot was created.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- This parameter cannot be defined together with the [instance snapshot name] \
         parameter. The [source instance name] and [instance snapshot name] parameters are \
         mutually exclusive.} {- Define this parameter only when creating a new instance from an \
         automatic snapshot. For more information, see the {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-configuring-automatic-snapshots \
         }Amazon Lightsail Developer Guide}.}}"]
  ip_address_type : ip_address_type option;
      [@ocaml.doc
        "The IP address type for the instance.\n\n\
        \ The possible values are [ipv4] for IPv4 only, [ipv6] for IPv6 only, and [dualstack] for \
         IPv4 and IPv6.\n\n\
        \ The default value is [dualstack]."]
  add_ons : add_on_request_list option;
      [@ocaml.doc "An array of objects representing the add-ons to enable for the new instance."]
  tags : tag_list option;
      [@ocaml.doc
        "The tag keys and optional values to add to the resource during create.\n\n\
        \ Use the [TagResource] action to tag a resource after it's created."]
  key_pair_name : resource_name option; [@ocaml.doc "The name for your key pair."]
  user_data : string_ option;
      [@ocaml.doc
        "You can create a launch script that configures a server with additional user data. For \
         example, [apt-get -y update].\n\n\
        \  Depending on the machine image you choose, the command to get software on your instance \
         varies. Amazon Linux and CentOS use [yum], Debian and Ubuntu use [apt-get], and FreeBSD \
         uses [pkg]. For a complete list, see the {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/compare-options-choose-lightsail-instance-image \
         }Amazon Lightsail Developer Guide}."]
  bundle_id : non_empty_string;
      [@ocaml.doc
        "The bundle of specification information for your virtual private server (or {i \
         instance}), including the pricing plan ([micro_x_x])."]
  instance_snapshot_name : resource_name option;
      [@ocaml.doc
        "The name of the instance snapshot on which you are basing your new instances. Use the get \
         instance snapshots operation to return information about your existing snapshots.\n\n\
        \ Constraint:\n\n\
        \ \n\
         {ul {- This parameter cannot be defined together with the [source instance name] \
         parameter. The [instance snapshot name] and [source instance name] parameters are \
         mutually exclusive.}}"]
  availability_zone : string_;
      [@ocaml.doc
        "The Availability Zone where you want to create your instances. Use the following \
         formatting: [us-east-2a] (case sensitive). You can get a list of Availability Zones by \
         using the {{: \
         http://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_GetRegions.html }get \
         regions} operation. Be sure to add the [include Availability Zones] parameter to your \
         request."]
  attached_disk_mapping : attached_disk_map option;
      [@ocaml.doc "An object containing information about one or more disk mappings."]
  instance_names : string_list; [@ocaml.doc "The names for your new instances."]
}
[@@ocaml.doc ""]

type nonrec create_instances_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec create_instances_request = {
  ip_address_type : ip_address_type option;
      [@ocaml.doc
        "The IP address type for the instance.\n\n\
        \ The possible values are [ipv4] for IPv4 only, [ipv6] for IPv6 only, and [dualstack] for \
         IPv4 and IPv6.\n\n\
        \ The default value is [dualstack]."]
  add_ons : add_on_request_list option;
      [@ocaml.doc "An array of objects representing the add-ons to enable for the new instance."]
  tags : tag_list option;
      [@ocaml.doc
        "The tag keys and optional values to add to the resource during create.\n\n\
        \ Use the [TagResource] action to tag a resource after it's created."]
  key_pair_name : resource_name option; [@ocaml.doc "The name of your key pair."]
  user_data : string_ option;
      [@ocaml.doc
        "A launch script you can create that configures a server with additional user data. For \
         example, you might want to run [apt-get -y update].\n\n\
        \  Depending on the machine image you choose, the command to get software on your instance \
         varies. Amazon Linux and CentOS use [yum], Debian and Ubuntu use [apt-get], and FreeBSD \
         uses [pkg]. For a complete list, see the {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/compare-options-choose-lightsail-instance-image \
         }Amazon Lightsail Developer Guide}."]
  bundle_id : non_empty_string;
      [@ocaml.doc
        "The bundle of specification information for your virtual private server (or {i \
         instance}), including the pricing plan ([medium_x_x])."]
  blueprint_id : non_empty_string;
      [@ocaml.doc
        "The ID for a virtual private server image ([app_wordpress_x_x] or [app_lamp_x_x]). Use \
         the [get blueprints] operation to return a list of available images (or {i blueprints}).\n\n\
        \  Use active blueprints when creating new instances. Inactive blueprints are listed to \
         support customers with existing instances and are not necessarily available to create new \
         instances. Blueprints are marked inactive when they become outdated due to operating \
         system updates or new application releases."]
  custom_image_name : resource_name option;
      [@ocaml.doc
        "(Discontinued) The name for your custom image.\n\n\
        \  In releases prior to June 12, 2017, this parameter was ignored by the API. It is now \
         discontinued."]
  availability_zone : string_;
      [@ocaml.doc
        "The Availability Zone in which to create your instance. Use the following format: \
         [us-east-2a] (case sensitive). You can get a list of Availability Zones by using the {{: \
         http://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_GetRegions.html }get \
         regions} operation. Be sure to add the [include Availability Zones] parameter to your \
         request."]
  instance_names : string_list;
      [@ocaml.doc
        "The names to use for your new Lightsail instances. Separate multiple values using \
         quotation marks and commas, for example: [\\[\"MyFirstInstance\",\"MySecondInstance\"\\]]"]
}
[@@ocaml.doc ""]

type nonrec create_gui_session_access_details_result = {
  sessions : sessions option;
      [@ocaml.doc "Returns information about the specified Amazon DCV GUI session."]
  failure_reason : string_ option; [@ocaml.doc "The reason the operation failed."]
  percentage_complete : integer option;
      [@ocaml.doc "The percentage of completion for the operation."]
  status : status option; [@ocaml.doc "The status of the operation."]
  resource_name : resource_name option; [@ocaml.doc "The resource name."]
}
[@@ocaml.doc ""]

type nonrec create_gui_session_access_details_request = {
  resource_name : resource_name; [@ocaml.doc "The resource name."]
}
[@@ocaml.doc ""]

type nonrec create_domain_entry_result = {
  operation : operation option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec create_domain_entry_request = {
  domain_entry : domain_entry;
      [@ocaml.doc
        "An array of key-value pairs containing information about the domain entry request."]
  domain_name : domain_name;
      [@ocaml.doc "The domain name ([example.com]) for which you want to create the domain entry."]
}
[@@ocaml.doc ""]

type nonrec create_domain_result = {
  operation : operation option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec create_domain_request = {
  tags : tag_list option;
      [@ocaml.doc
        "The tag keys and optional values to add to the resource during create.\n\n\
        \ Use the [TagResource] action to tag a resource after it's created."]
  domain_name : domain_name; [@ocaml.doc "The domain name to manage ([example.com])."]
}
[@@ocaml.doc ""]

type nonrec create_distribution_result = {
  operation : operation option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
  distribution : lightsail_distribution option;
      [@ocaml.doc "An object that describes the distribution created."]
}
[@@ocaml.doc ""]

type nonrec create_distribution_request = {
  viewer_minimum_tls_protocol_version : viewer_minimum_tls_protocol_version_enum option;
      [@ocaml.doc "The minimum TLS protocol version for the SSL/TLS certificate."]
  certificate_name : resource_name option;
      [@ocaml.doc
        "The name of the SSL/TLS certificate that you want to attach to the distribution.\n\n\
        \ Use the {{: \
         https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_GetCertificates.html \
         }GetCertificates} action to get a list of certificate names that you can specify."]
  tags : tag_list option;
      [@ocaml.doc
        "The tag keys and optional values to add to the distribution during create.\n\n\
        \ Use the [TagResource] action to tag a resource after it's created."]
  ip_address_type : ip_address_type option;
      [@ocaml.doc
        "The IP address type for the distribution.\n\n\
        \ The possible values are [ipv4] for IPv4 only, and [dualstack] for IPv4 and IPv6.\n\n\
        \ The default value is [dualstack]."]
  bundle_id : string_;
      [@ocaml.doc
        "The bundle ID to use for the distribution.\n\n\
        \ A distribution bundle describes the specifications of your distribution, such as the \
         monthly cost and monthly network transfer quota.\n\n\
        \ Use the [GetDistributionBundles] action to get a list of distribution bundle IDs that \
         you can specify."]
  cache_behaviors : cache_behavior_list option;
      [@ocaml.doc
        "An array of objects that describe the per-path cache behavior for the distribution."]
  cache_behavior_settings : cache_settings option;
      [@ocaml.doc "An object that describes the cache behavior settings for the distribution."]
  default_cache_behavior : cache_behavior;
      [@ocaml.doc "An object that describes the default cache behavior for the distribution."]
  origin : input_origin;
      [@ocaml.doc
        "An object that describes the origin resource for the distribution, such as a Lightsail \
         instance, bucket, or load balancer.\n\n\
        \ The distribution pulls, caches, and serves content from the origin."]
  distribution_name : resource_name; [@ocaml.doc "The name for the distribution."]
}
[@@ocaml.doc ""]

type nonrec create_disk_snapshot_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec create_disk_snapshot_request = {
  tags : tag_list option;
      [@ocaml.doc
        "The tag keys and optional values to add to the resource during create.\n\n\
        \ Use the [TagResource] action to tag a resource after it's created."]
  instance_name : resource_name option;
      [@ocaml.doc
        "The unique name of the source instance ([Amazon_Linux-512MB-Virginia-1]). When this is \
         defined, a snapshot of the instance's system volume is created.\n\n\
        \  This parameter cannot be defined together with the [disk name] parameter. The [instance \
         name] and [disk name] parameters are mutually exclusive."]
  disk_snapshot_name : resource_name;
      [@ocaml.doc
        "The name of the destination disk snapshot ([my-disk-snapshot]) based on the source disk."]
  disk_name : resource_name option;
      [@ocaml.doc
        "The unique name of the source disk ([Disk-Virginia-1]).\n\n\
        \  This parameter cannot be defined together with the [instance name] parameter. The [disk \
         name] and [instance name] parameters are mutually exclusive."]
}
[@@ocaml.doc ""]

type nonrec create_disk_from_snapshot_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec create_disk_from_snapshot_request = {
  use_latest_restorable_auto_snapshot : boolean_ option;
      [@ocaml.doc
        "A Boolean value to indicate whether to use the latest available automatic snapshot.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- This parameter cannot be defined together with the [restore date] parameter. The \
         [use latest restorable auto snapshot] and [restore date] parameters are mutually \
         exclusive.} {- Define this parameter only when creating a new disk from an automatic \
         snapshot. For more information, see the {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-configuring-automatic-snapshots \
         }Amazon Lightsail Developer Guide}.}}"]
  restore_date : string_ option;
      [@ocaml.doc
        "The date of the automatic snapshot to use for the new disk. Use the [get auto snapshots] \
         operation to identify the dates of the available automatic snapshots.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be specified in [YYYY-MM-DD] format.} {- This parameter cannot be defined \
         together with the [use latest restorable auto snapshot] parameter. The [restore date] and \
         [use latest restorable auto snapshot] parameters are mutually exclusive.} {- Define this \
         parameter only when creating a new disk from an automatic snapshot. For more information, \
         see the {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-configuring-automatic-snapshots \
         }Amazon Lightsail Developer Guide}.}}"]
  source_disk_name : string_ option;
      [@ocaml.doc
        "The name of the source disk from which the source automatic snapshot was created.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- This parameter cannot be defined together with the [disk snapshot name] parameter. \
         The [source disk name] and [disk snapshot name] parameters are mutually exclusive.} {- \
         Define this parameter only when creating a new disk from an automatic snapshot. For more \
         information, see the {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-configuring-automatic-snapshots \
         }Amazon Lightsail Developer Guide}.}}"]
  add_ons : add_on_request_list option;
      [@ocaml.doc "An array of objects that represent the add-ons to enable for the new disk."]
  tags : tag_list option;
      [@ocaml.doc
        "The tag keys and optional values to add to the resource during create.\n\n\
        \ Use the [TagResource] action to tag a resource after it's created."]
  size_in_gb : integer; [@ocaml.doc "The size of the disk in GB ([32])."]
  availability_zone : non_empty_string;
      [@ocaml.doc
        "The Availability Zone where you want to create the disk ([us-east-2a]). Choose the same \
         Availability Zone as the Lightsail instance where you want to create the disk.\n\n\
        \ Use the GetRegions operation to list the Availability Zones where Lightsail is currently \
         available."]
  disk_snapshot_name : resource_name option;
      [@ocaml.doc
        "The name of the disk snapshot ([my-snapshot]) from which to create the new storage disk.\n\n\
        \ Constraint:\n\n\
        \ \n\
         {ul {- This parameter cannot be defined together with the [source disk name] parameter. \
         The [disk snapshot name] and [source disk name] parameters are mutually exclusive.}}"]
  disk_name : resource_name; [@ocaml.doc "The unique Lightsail disk name ([my-disk])."]
}
[@@ocaml.doc ""]

type nonrec create_disk_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec create_disk_request = {
  add_ons : add_on_request_list option;
      [@ocaml.doc "An array of objects that represent the add-ons to enable for the new disk."]
  tags : tag_list option;
      [@ocaml.doc
        "The tag keys and optional values to add to the resource during create.\n\n\
        \ Use the [TagResource] action to tag a resource after it's created."]
  size_in_gb : integer; [@ocaml.doc "The size of the disk in GB ([32])."]
  availability_zone : non_empty_string;
      [@ocaml.doc
        "The Availability Zone where you want to create the disk ([us-east-2a]). Use the same \
         Availability Zone as the Lightsail instance to which you want to attach the disk.\n\n\
        \ Use the [get regions] operation to list the Availability Zones where Lightsail is \
         currently available."]
  disk_name : resource_name; [@ocaml.doc "The unique Lightsail disk name ([my-disk])."]
}
[@@ocaml.doc ""]

type nonrec container_service_registry_login = {
  registry : string_ option;
      [@ocaml.doc
        "The address to use to push container images to the container image registry of a \
         Lightsail account."]
  expires_at : iso_date option;
      [@ocaml.doc
        "The timestamp of when the container image registry sign-in credentials expire.\n\n\
        \ The log in credentials expire 12 hours after they are created, at which point you will \
         need to create a new set of log in credentials using the \
         [CreateContainerServiceRegistryLogin] action."]
  password : string_ option;
      [@ocaml.doc
        "The container service registry password to use to push container images to the container \
         image registry of a Lightsail account"]
  username : string_ option;
      [@ocaml.doc
        "The container service registry username to use to push container images to the container \
         image registry of a Lightsail account."]
}
[@@ocaml.doc
  "Describes the sign-in credentials for the container image registry of an Amazon Lightsail \
   account."]

type nonrec create_container_service_registry_login_result = {
  registry_login : container_service_registry_login option;
      [@ocaml.doc
        "An object that describes the log in information for the container service registry of \
         your Lightsail account."]
}
[@@ocaml.doc ""]

type nonrec create_container_service_registry_login_request = unit [@@ocaml.doc ""]

type nonrec create_container_service_deployment_result = {
  container_service : container_service option;
      [@ocaml.doc "An object that describes a container service."]
}
[@@ocaml.doc ""]

type nonrec endpoint_request = {
  health_check : container_service_health_check_config option;
      [@ocaml.doc "An object that describes the health check configuration of the container."]
  container_port : integer;
      [@ocaml.doc "The port of the container to which traffic is forwarded to."]
  container_name : string_; [@ocaml.doc "The name of the container for the endpoint."]
}
[@@ocaml.doc
  "Describes the settings of a public endpoint for an Amazon Lightsail container service."]

type nonrec create_container_service_deployment_request = {
  public_endpoint : endpoint_request option;
      [@ocaml.doc
        "An object that describes the settings of the public endpoint for the container service."]
  containers : container_map option;
      [@ocaml.doc
        "An object that describes the settings of the containers that will be launched on the \
         container service."]
  service_name : container_service_name;
      [@ocaml.doc "The name of the container service for which to create the deployment."]
}
[@@ocaml.doc ""]

type nonrec create_container_service_result = {
  container_service : container_service option;
      [@ocaml.doc "An object that describes a container service."]
}
[@@ocaml.doc ""]

type nonrec container_service_deployment_request = {
  public_endpoint : endpoint_request option;
      [@ocaml.doc "An object that describes the endpoint of the deployment."]
  containers : container_map option;
      [@ocaml.doc
        "An object that describes the configuration for the containers of the deployment."]
}
[@@ocaml.doc
  "Describes a container deployment configuration of an Amazon Lightsail container service.\n\n\
  \ A deployment specifies the settings, such as the ports and launch command, of containers that \
   are deployed to your container service."]

type nonrec create_container_service_request = {
  private_registry_access : private_registry_access_request option;
      [@ocaml.doc
        "An object to describe the configuration for the container service to access private \
         container image repositories, such as Amazon Elastic Container Registry (Amazon ECR) \
         private repositories.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-container-service-ecr-private-repo-access \
         }Configuring access to an Amazon ECR private repository for an Amazon Lightsail container \
         service} in the {i Amazon Lightsail Developer Guide}."]
  deployment : container_service_deployment_request option;
      [@ocaml.doc
        "An object that describes a deployment for the container service.\n\n\
        \ A deployment specifies the containers that will be launched on the container service and \
         their settings, such as the ports to open, the environment variables to apply, and the \
         launch command to run. It also specifies the container that will serve as the public \
         endpoint of the deployment and its settings, such as the HTTP or HTTPS port to use, and \
         the health check configuration."]
  public_domain_names : container_service_public_domains option;
      [@ocaml.doc
        "The public domain names to use with the container service, such as [example.com] and \
         [www.example.com].\n\n\
        \ You can specify up to four public domain names for a container service. The domain names \
         that you specify are used when you create a deployment with a container configured as the \
         public endpoint of your container service.\n\n\
        \ If you don't specify public domain names, then you can use the default domain of the \
         container service.\n\n\
        \  You must create and validate an SSL/TLS certificate before you can use public domain \
         names with your container service. Use the [CreateCertificate] action to create a \
         certificate for the public domain names you want to use with your container service.\n\n\
        \  You can specify public domain names using a string to array map as shown in the example \
         later on this page."]
  tags : tag_list option;
      [@ocaml.doc
        "The tag keys and optional values to add to the container service during create.\n\n\
        \ Use the [TagResource] action to tag a resource after it's created.\n\n\
        \ For more information about tags in Lightsail, see the {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-tags }Amazon \
         Lightsail Developer Guide}."]
  scale : container_service_scale;
      [@ocaml.doc
        "The scale specification for the container service.\n\n\
        \ The scale specifies the allocated compute nodes of the container service. The \
         {!type-create_container_service_request.power} and \
         {!type-create_container_service_request.scale} of a container service makes up its \
         configured capacity. To determine the monthly price of your container service, multiply \
         the base price of the {!type-create_container_service_request.power} with the \
         {!type-create_container_service_request.scale} (the number of nodes) of the service."]
  power : container_service_power_name;
      [@ocaml.doc
        "The power specification for the container service.\n\n\
        \ The power specifies the amount of memory, vCPUs, and base monthly cost of each node of \
         the container service. The {!type-create_container_service_request.power} and \
         {!type-create_container_service_request.scale} of a container service makes up its \
         configured capacity. To determine the monthly price of your container service, multiply \
         the base price of the {!type-create_container_service_request.power} with the \
         {!type-create_container_service_request.scale} (the number of nodes) of the service.\n\n\
        \ Use the [GetContainerServicePowers] action to get a list of power options that you can \
         specify using this parameter, and their base monthly cost."]
  service_name : container_service_name;
      [@ocaml.doc
        "The name for the container service.\n\n\
        \ The name that you specify for your container service will make up part of its default \
         domain. The default domain of a container service is typically \
         [https://...cs.amazonlightsail.com]. If the name of your container service is \
         [container-service-1], and it's located in the US East (Ohio) Amazon Web Services Region \
         ([us-east-2]), then the domain for your container service will be like the following \
         example: [https://container-service-1.ur4EXAMPLE2uq.us-east-2.cs.amazonlightsail.com] \n\n\
        \ The following are the requirements for container service names:\n\n\
        \ \n\
         {ul {- Must be unique within each Amazon Web Services Region in your Lightsail account.} \
         {- Must contain 1 to 63 characters.} {- Must contain only alphanumeric characters and \
         hyphens.} {- A hyphen (-) can separate words but cannot be at the start or end of the \
         name.}}"]
}
[@@ocaml.doc ""]

type nonrec create_contact_method_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec create_contact_method_request = {
  tags : tag_list option;
      [@ocaml.doc
        "The tag keys and optional values to add to the contact method during create.\n\n\
        \ Use the [TagResource] action to tag a resource after it's created."]
  contact_endpoint : string_max256;
      [@ocaml.doc
        "The destination of the contact method, such as an email address or a mobile phone number.\n\n\
        \ Use the E.164 format when specifying a mobile phone number. E.164 is a standard for the \
         phone number structure used for international telecommunication. Phone numbers that \
         follow this format can have a maximum of 15 digits, and they are prefixed with the plus \
         character (+) and the country code. For example, a U.S. phone number in E.164 format \
         would be specified as +1XXX5550100. For more information, see {{: \
         https://en.wikipedia.org/wiki/E.164 }E.164} on {i Wikipedia}."]
  protocol : contact_protocol;
      [@ocaml.doc
        "The protocol of the contact method, such as [Email] or [SMS] (text messaging).\n\n\
        \ The [SMS] protocol is supported only in the following Amazon Web Services Regions.\n\n\
        \ \n\
         {ul {- US East (N. Virginia) ([us-east-1])} {- US West (Oregon) ([us-west-2])} {- Europe \
         (Ireland) ([eu-west-1])} {- Asia Pacific (Tokyo) ([ap-northeast-1])} {- Asia Pacific \
         (Singapore) ([ap-southeast-1])} {- Asia Pacific (Sydney) ([ap-southeast-2])}}\n\
        \ For a list of countries/regions where SMS text messages can be sent, and the latest \
         Amazon Web Services Regions where SMS text messaging is supported, see {{: \
         https://docs.aws.amazon.com/sns/latest/dg/sns-supported-regions-countries.html }Supported \
         Regions and Countries} in the {i Amazon SNS Developer Guide}.\n\n\
        \ For more information about notifications in Amazon Lightsail, see {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-notifications \
         }Notifications in Amazon Lightsail}."]
}
[@@ocaml.doc ""]

type nonrec create_cloud_formation_stack_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec instance_entry = {
  availability_zone : string_; [@ocaml.doc "The Availability Zone for the new Amazon EC2 instance."]
  user_data : string_ option;
      [@ocaml.doc
        "A launch script you can create that configures a server with additional user data. For \
         example, you might want to run [apt-get -y update].\n\n\
        \  Depending on the machine image you choose, the command to get software on your instance \
         varies. Amazon Linux and CentOS use [yum], Debian and Ubuntu use [apt-get], and FreeBSD \
         uses [pkg]."]
  port_info_source : port_info_source_type;
      [@ocaml.doc
        "The port configuration to use for the new Amazon EC2 instance.\n\n\
        \ The following configuration options are available:\n\n\
        \ \n\
         {ul {- [DEFAULT] - Use the default firewall settings from the Lightsail instance \
         blueprint. If this is specified, then IPv4 and IPv6 will be configured for the new \
         instance that is created in Amazon EC2.} {- [INSTANCE] - Use the configured firewall \
         settings from the source Lightsail instance. If this is specified, the new instance that \
         is created in Amazon EC2 will be configured to match the configuration of the source \
         Lightsail instance. For example, if the source instance is configured for dual-stack \
         (IPv4 and IPv6), then IPv4 and IPv6 will be configured for the new instance that is \
         created in Amazon EC2. If the source instance is configured for IPv4 only, then only IPv4 \
         will be configured for the new instance that is created in Amazon EC2.} {- [NONE] - Use \
         the default Amazon EC2 security group. If this is specified, then only IPv4 will be \
         configured for the new instance that is created in Amazon EC2.} {- [CLOSED] - All ports \
         closed. If this is specified, then only IPv4 will be configured for the new instance that \
         is created in Amazon EC2.}}\n\
        \  If you configured [lightsail-connect] as a [cidrListAliases] on your instance, or if \
         you chose to allow the Lightsail browser-based SSH or RDP clients to connect to your \
         instance, that configuration is not carried over to your new Amazon EC2 instance."]
  instance_type : non_empty_string;
      [@ocaml.doc "The instance type ([t2.micro]) to use for the new Amazon EC2 instance."]
  source_name : resource_name;
      [@ocaml.doc
        "The name of the export snapshot record, which contains the exported Lightsail instance \
         snapshot that will be used as the source of the new Amazon EC2 instance.\n\n\
        \ Use the [get export snapshot records] operation to get a list of export snapshot records \
         that you can use to create a CloudFormation stack."]
}
[@@ocaml.doc
  "Describes the Amazon Elastic Compute Cloud instance and related resources to be created using \
   the [create cloud formation stack] operation."]

type nonrec instance_entry_list = instance_entry list [@@ocaml.doc ""]

type nonrec create_cloud_formation_stack_request = {
  instances : instance_entry_list;
      [@ocaml.doc
        "An array of parameters that will be used to create the new Amazon EC2 instance. You can \
         only pass one instance entry at a time in this array. You will get an invalid parameter \
         error if you pass more than one instance entry in this array."]
}
[@@ocaml.doc ""]

type nonrec create_certificate_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
  certificate : certificate_summary option;
      [@ocaml.doc "An object that describes the certificate created."]
}
[@@ocaml.doc ""]

type nonrec create_certificate_request = {
  tags : tag_list option;
      [@ocaml.doc
        "The tag keys and optional values to add to the certificate during create.\n\n\
        \ Use the [TagResource] action to tag a resource after it's created."]
  subject_alternative_names : subject_alternative_name_list option;
      [@ocaml.doc
        "An array of strings that specify the alternate domains ([example2.com]) and subdomains \
         ([blog.example.com]) for the certificate.\n\n\
        \ You can specify a maximum of nine alternate domains (in addition to the primary domain \
         name).\n\n\
        \ Wildcard domain entries ([*.example.com]) are not supported."]
  domain_name : domain_name; [@ocaml.doc "The domain name ([example.com]) for the certificate."]
  certificate_name : certificate_name; [@ocaml.doc "The name for the certificate."]
}
[@@ocaml.doc ""]

type nonrec create_bucket_access_key_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
  access_key : access_key option;
      [@ocaml.doc "An object that describes the access key that is created."]
}
[@@ocaml.doc ""]

type nonrec create_bucket_access_key_request = {
  bucket_name : bucket_name;
      [@ocaml.doc
        "The name of the bucket that the new access key will belong to, and grant access to."]
}
[@@ocaml.doc ""]

type nonrec create_bucket_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
  bucket : bucket option; [@ocaml.doc "An object that describes the bucket that is created."]
}
[@@ocaml.doc ""]

type nonrec create_bucket_request = {
  enable_object_versioning : boolean_ option;
      [@ocaml.doc
        "A Boolean value that indicates whether to enable versioning of objects in the bucket.\n\n\
        \ For more information about versioning, see {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-managing-bucket-object-versioning \
         }Enabling and suspending object versioning in a bucket in Amazon Lightsail} in the {i \
         Amazon Lightsail Developer Guide}."]
  tags : tag_list option;
      [@ocaml.doc
        "The tag keys and optional values to add to the bucket during creation.\n\n\
        \ Use the {{: \
         https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_TagResource.html \
         }TagResource} action to tag the bucket after it's created."]
  bundle_id : non_empty_string;
      [@ocaml.doc
        "The ID of the bundle to use for the bucket.\n\n\
        \ A bucket bundle specifies the monthly cost, storage space, and data transfer quota for a \
         bucket.\n\n\
        \ Use the {{: \
         https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_GetBucketBundles.html \
         }GetBucketBundles} action to get a list of bundle IDs that you can specify.\n\n\
        \ Use the {{: \
         https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_UpdateBucketBundle.html \
         }UpdateBucketBundle} action to change the bundle after the bucket is created."]
  bucket_name : bucket_name;
      [@ocaml.doc
        "The name for the bucket.\n\n\
        \ For more information about bucket names, see {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/bucket-naming-rules-in-amazon-lightsail \
         }Bucket naming rules in Amazon Lightsail} in the {i Amazon Lightsail Developer Guide}."]
}
[@@ocaml.doc ""]

type nonrec copy_snapshot_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec copy_snapshot_request = {
  source_region : region_name;
      [@ocaml.doc
        "The Amazon Web Services Region where the source manual or automatic snapshot is located."]
  target_snapshot_name : resource_name;
      [@ocaml.doc "The name of the new manual snapshot to be created as a copy."]
  use_latest_restorable_auto_snapshot : boolean_ option;
      [@ocaml.doc
        "A Boolean value to indicate whether to use the latest available automatic snapshot of the \
         specified source instance or disk.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- This parameter cannot be defined together with the [restore date] parameter. The \
         [use latest restorable auto snapshot] and [restore date] parameters are mutually \
         exclusive.} {- Define this parameter only when copying an automatic snapshot as a manual \
         snapshot. For more information, see the {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-keeping-automatic-snapshots \
         }Amazon Lightsail Developer Guide}.}}"]
  restore_date : string_ option;
      [@ocaml.doc
        "The date of the source automatic snapshot to copy. Use the [get auto snapshots] operation \
         to identify the dates of the available automatic snapshots.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be specified in [YYYY-MM-DD] format.} {- This parameter cannot be defined \
         together with the [use latest restorable auto snapshot] parameter. The [restore date] and \
         [use latest restorable auto snapshot] parameters are mutually exclusive.} {- Define this \
         parameter only when copying an automatic snapshot as a manual snapshot. For more \
         information, see the {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-keeping-automatic-snapshots \
         }Amazon Lightsail Developer Guide}.}}"]
  source_resource_name : string_ option;
      [@ocaml.doc
        "The name of the source instance or disk from which the source automatic snapshot was \
         created.\n\n\
        \ Constraint:\n\n\
        \ \n\
         {ul {- Define this parameter only when copying an automatic snapshot as a manual \
         snapshot. For more information, see the {{: \
         https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-keeping-automatic-snapshots \
         }Amazon Lightsail Developer Guide}.}}"]
  source_snapshot_name : resource_name option;
      [@ocaml.doc
        "The name of the source manual snapshot to copy.\n\n\
        \ Constraint:\n\n\
        \ \n\
         {ul {- Define this parameter only when copying a manual snapshot as another manual \
         snapshot.}}"]
}
[@@ocaml.doc ""]

type nonrec close_instance_public_ports_result = {
  operation : operation option;
      [@ocaml.doc
        "An object that describes the result of the action, such as the status of the request, the \
         timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec close_instance_public_ports_request = {
  instance_name : resource_name; [@ocaml.doc "The name of the instance for which to close ports."]
  port_info : port_info;
      [@ocaml.doc "An object to describe the ports to close for the specified instance."]
}
[@@ocaml.doc ""]

type nonrec attach_static_ip_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec attach_static_ip_request = {
  instance_name : resource_name;
      [@ocaml.doc "The instance name to which you want to attach the static IP address."]
  static_ip_name : resource_name; [@ocaml.doc "The name of the static IP."]
}
[@@ocaml.doc ""]

type nonrec attach_load_balancer_tls_certificate_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request.\n\n\
        \ These SSL/TLS certificates are only usable by Lightsail load balancers. You can't get \
         the certificate and use it for another purpose."]
}
[@@ocaml.doc ""]

type nonrec attach_load_balancer_tls_certificate_request = {
  certificate_name : resource_name; [@ocaml.doc "The name of your SSL/TLS certificate."]
  load_balancer_name : resource_name;
      [@ocaml.doc
        "The name of the load balancer to which you want to associate the SSL/TLS certificate."]
}
[@@ocaml.doc ""]

type nonrec attach_instances_to_load_balancer_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec attach_instances_to_load_balancer_request = {
  instance_names : resource_name_list;
      [@ocaml.doc
        "An array of strings representing the instance name(s) you want to attach to your load \
         balancer.\n\n\
        \ An instance must be [running] before you can attach it to your load balancer.\n\n\
        \ There are no additional limits on the number of instances you can attach to your load \
         balancer, aside from the limit of Lightsail instances you can create in your account \
         (20)."]
  load_balancer_name : resource_name; [@ocaml.doc "The name of the load balancer."]
}
[@@ocaml.doc ""]

type nonrec attach_disk_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec attach_disk_request = {
  auto_mounting : boolean_ option;
      [@ocaml.doc
        "A Boolean value used to determine the automatic mounting of a storage volume to a virtual \
         computer. The default value is [False].\n\n\
        \  This value only applies to Lightsail for Research resources."]
  disk_path : non_empty_string;
      [@ocaml.doc "The disk path to expose to the instance ([/dev/xvdf])."]
  instance_name : resource_name;
      [@ocaml.doc "The name of the Lightsail instance where you want to utilize the storage disk."]
  disk_name : resource_name; [@ocaml.doc "The unique Lightsail disk name ([my-disk])."]
}
[@@ocaml.doc ""]

type nonrec attach_certificate_to_distribution_result = {
  operation : operation option;
      [@ocaml.doc
        "An object that describes the result of the action, such as the status of the request, the \
         timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec attach_certificate_to_distribution_request = {
  certificate_name : resource_name;
      [@ocaml.doc
        "The name of the certificate to attach to a distribution.\n\n\
        \ Only certificates with a status of [ISSUED] can be attached to a distribution.\n\n\
        \ Use the [GetCertificates] action to get a list of certificate names that you can \
         specify.\n\n\
        \  This is the name of the certificate resource type and is used only to reference the \
         certificate in other API actions. It can be different than the domain name of the \
         certificate. For example, your certificate name might be [WordPress-Blog-Certificate] and \
         the domain name of the certificate might be [example.com]."]
  distribution_name : resource_name;
      [@ocaml.doc
        "The name of the distribution that the certificate will be attached to.\n\n\
        \ Use the [GetDistributions] action to get a list of distribution names that you can \
         specify."]
}
[@@ocaml.doc ""]

type nonrec allocate_static_ip_result = {
  operations : operation_list option;
      [@ocaml.doc
        "An array of objects that describe the result of the action, such as the status of the \
         request, the timestamp of the request, and the resources affected by the request."]
}
[@@ocaml.doc ""]

type nonrec allocate_static_ip_request = {
  static_ip_name : resource_name; [@ocaml.doc "The name of the static IP address."]
}
[@@ocaml.doc ""]
