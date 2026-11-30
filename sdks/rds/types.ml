type nonrec write_forwarding_status =
  | UNKNOWN [@ocaml.doc ""]
  | DISABLING [@ocaml.doc ""]
  | ENABLING [@ocaml.doc ""]
  | DISABLED [@ocaml.doc ""]
  | ENABLED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec string_ = string [@@ocaml.doc ""]

type nonrec vpc_security_group_membership = {
  status : string_ option;
      [@ocaml.doc
        "The membership status of the VPC security group.\n\n\
        \ Currently, the only valid status is [active]."]
  vpc_security_group_id : string_ option; [@ocaml.doc "The name of the VPC security group."]
}
[@@ocaml.doc
  "This data type is used as a response element for queries on VPC security group membership."]

type nonrec vpc_security_group_membership_list = vpc_security_group_membership list [@@ocaml.doc ""]

type nonrec vpc_security_group_id_list = string_ list [@@ocaml.doc ""]

type nonrec exception_message = string [@@ocaml.doc ""]

type nonrec vpc_encryption_control_violation_exception = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The operation violates VPC encryption control settings. Make sure that your DB instance type \
   supports the Nitro encryption-in-transit capability, or modify your VPC's encryption controls \
   to not enforce encryption-in-transit."]

type nonrec integer = int [@@ocaml.doc ""]

type nonrec integer_optional = int [@@ocaml.doc ""]

type nonrec range = {
  step : integer_optional option;
      [@ocaml.doc
        "The step value for the range. For example, if you have a range of 5,000 to 10,000, with a \
         step value of 1,000, the valid values start at 5,000 and step up by 1,000. Even though \
         7,500 is within the range, it isn't a valid value for the range. The valid values are \
         5,000, 6,000, 7,000, 8,000..."]
  to_ : integer option; [@ocaml.doc "The maximum value in the range."]
  from_ : integer option; [@ocaml.doc "The minimum value in the range."]
}
[@@ocaml.doc "A range of integer values."]

type nonrec range_list = range list [@@ocaml.doc ""]

type nonrec double = float [@@ocaml.doc ""]

type nonrec double_range = {
  to_ : double option; [@ocaml.doc "The maximum value in the range."]
  from_ : double option; [@ocaml.doc "The minimum value in the range."]
}
[@@ocaml.doc "A range of double values."]

type nonrec double_range_list = double_range list [@@ocaml.doc ""]

type nonrec boolean_ = bool [@@ocaml.doc ""]

type nonrec valid_storage_options = {
  supports_storage_autoscaling : boolean_ option;
      [@ocaml.doc
        "Indicates whether or not Amazon RDS can automatically scale storage for DB instances that \
         use the new instance class."]
  storage_throughput_to_iops_ratio : double_range_list option;
      [@ocaml.doc
        "The valid range of storage throughput to provisioned IOPS ratios. For example, 0-0.25."]
  provisioned_storage_throughput : range_list option;
      [@ocaml.doc
        "The valid range of provisioned storage throughput. For example, 500-4,000 mebibytes per \
         second (MiBps)."]
  iops_to_storage_ratio : double_range_list option;
      [@ocaml.doc
        "The valid range of Provisioned IOPS to gibibytes of storage multiplier. For example, \
         3-10, which means that provisioned IOPS can be between 3 and 10 times storage."]
  provisioned_iops : range_list option;
      [@ocaml.doc "The valid range of provisioned IOPS. For example, 1000-256,000."]
  storage_size : range_list option;
      [@ocaml.doc "The valid range of storage in gibibytes (GiB). For example, 100 to 16,384."]
  storage_type : string_ option;
      [@ocaml.doc "The valid storage types for your DB instance. For example: gp2, gp3, io1, io2."]
}
[@@ocaml.doc
  "Information about valid modifications that you can make to your DB instance. Contains the \
   result of a successful call to the [DescribeValidDBInstanceModifications] action."]

type nonrec valid_storage_options_list = valid_storage_options list [@@ocaml.doc ""]

type nonrec valid_volume_options = {
  storage : valid_storage_options_list option;
      [@ocaml.doc "The valid storage options for the additional storage volume."]
  volume_name : string_ option; [@ocaml.doc "The name of the additional storage volume."]
}
[@@ocaml.doc "Contains the valid options for an additional storage volume."]

type nonrec valid_volume_options_list = valid_volume_options list [@@ocaml.doc ""]

type nonrec engine_mode_list = string_ list [@@ocaml.doc ""]

type nonrec boolean_optional = bool [@@ocaml.doc ""]

type nonrec upgrade_target = {
  supports_integrations : boolean_optional option;
      [@ocaml.doc
        "Indicates whether the DB engine version supports zero-ETL integrations with Amazon \
         Redshift."]
  supports_local_write_forwarding : boolean_optional option;
      [@ocaml.doc
        "Indicates whether the target engine version supports forwarding write operations from \
         reader DB instances to the writer DB instance in the DB cluster. By default, write \
         operations aren't allowed on reader DB instances.\n\n\
        \ Valid for: Aurora DB clusters only"]
  supports_limitless_database : boolean_optional option;
      [@ocaml.doc "Indicates whether the DB engine version supports Aurora Limitless Database."]
  supports_babelfish : boolean_optional option;
      [@ocaml.doc
        "Indicates whether you can use Babelfish for Aurora PostgreSQL with the target engine \
         version."]
  supports_global_databases : boolean_optional option;
      [@ocaml.doc
        "Indicates whether you can use Aurora global databases with the target engine version."]
  supports_parallel_query : boolean_optional option;
      [@ocaml.doc
        "Indicates whether you can use Aurora parallel query with the target engine version."]
  supported_engine_modes : engine_mode_list option;
      [@ocaml.doc "A list of the supported DB engine modes for the target engine version."]
  is_major_version_upgrade : boolean_ option;
      [@ocaml.doc
        "Indicates whether upgrading to the target version requires upgrading the major version of \
         the database engine."]
  auto_upgrade : boolean_ option;
      [@ocaml.doc
        "Indicates whether the target version is applied to any source DB instances that have \
         [AutoMinorVersionUpgrade] set to true.\n\n\
        \ This parameter is dynamic, and is set by RDS."]
  description : string_ option;
      [@ocaml.doc "The version of the database engine that a DB instance can be upgraded to."]
  engine_version : string_ option;
      [@ocaml.doc "The version number of the upgrade target database engine."]
  engine : string_ option; [@ocaml.doc "The name of the upgrade target database engine."]
}
[@@ocaml.doc "The version of the database engine that a DB instance can be upgraded to."]

type nonrec valid_upgrade_target_list = upgrade_target list [@@ocaml.doc ""]

type nonrec available_processor_feature = {
  allowed_values : string_ option;
      [@ocaml.doc "The allowed values for the processor feature of the DB instance class."]
  default_value : string_ option;
      [@ocaml.doc "The default value for the processor feature of the DB instance class."]
  name : string_ option;
      [@ocaml.doc
        "The name of the processor feature. Valid names are [coreCount] and [threadsPerCore]."]
}
[@@ocaml.doc
  "Contains the available processor feature information for the DB instance class of a DB \
   instance.\n\n\
  \ For more information, see {{: \
   https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Concepts.DBInstanceClass.html#USER_ConfigureProcessor \
   }Configuring the Processor of the DB Instance Class} in the {i Amazon RDS User Guide. }"]

type nonrec available_processor_feature_list = available_processor_feature list [@@ocaml.doc ""]

type nonrec valid_additional_storage_options = {
  volumes : valid_volume_options_list option;
      [@ocaml.doc "The valid additional storage volume options for the DB instance."]
  supports_additional_storage_volumes : boolean_ option;
      [@ocaml.doc "Indicates whether the DB instance supports additional storage volumes."]
}
[@@ocaml.doc "Contains the valid options for additional storage volumes for a DB instance."]

type nonrec valid_db_instance_modifications_message = {
  additional_storage : valid_additional_storage_options option;
      [@ocaml.doc "The valid additional storage options for the DB instance."]
  supports_dedicated_log_volume : boolean_ option;
      [@ocaml.doc "Indicates whether a DB instance supports using a dedicated log volume (DLV)."]
  valid_processor_features : available_processor_feature_list option;
      [@ocaml.doc "Valid processor features for your DB instance."]
  storage : valid_storage_options_list option;
      [@ocaml.doc "Valid storage options for your DB instance."]
}
[@@ocaml.doc
  "Information about valid modifications that you can make to your DB instance. Contains the \
   result of a successful call to the [DescribeValidDBInstanceModifications] action. You can use \
   this information when you call [ModifyDBInstance]."]

type nonrec description = string [@@ocaml.doc ""]

type nonrec auth_user_name = string [@@ocaml.doc ""]

type nonrec auth_scheme = SECRETS [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec arn = string [@@ocaml.doc ""]

type nonrec iam_auth_mode =
  | ENABLED [@ocaml.doc ""]
  | REQUIRED [@ocaml.doc ""]
  | DISABLED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec client_password_auth_type =
  | SQL_SERVER_AUTHENTICATION [@ocaml.doc ""]
  | POSTGRES_MD5 [@ocaml.doc ""]
  | POSTGRES_SCRAM_SHA_256 [@ocaml.doc ""]
  | MYSQL_CACHING_SHA2_PASSWORD [@ocaml.doc ""]
  | MYSQL_NATIVE_PASSWORD [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec user_auth_config = {
  client_password_auth_type : client_password_auth_type option;
      [@ocaml.doc
        "The type of authentication the proxy uses for connections from clients. The following \
         values are defaults for the corresponding engines:\n\n\
        \ \n\
         {ul {- RDS for MySQL: [MYSQL_CACHING_SHA2_PASSWORD]} {- RDS for SQL Server: \
         [SQL_SERVER_AUTHENTICATION]} {- RDS for PostgreSQL: [POSTGRES_SCRAM_SHA2_256]}}"]
  iam_auth : iam_auth_mode option;
      [@ocaml.doc
        "A value that indicates whether to require or disallow Amazon Web Services Identity and \
         Access Management (IAM) authentication for connections to the proxy. The [ENABLED] value \
         is valid only for proxies with RDS for Microsoft SQL Server."]
  secret_arn : arn option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) representing the secret that the proxy uses to \
         authenticate to the RDS DB instance or Aurora DB cluster. These secrets are stored within \
         Amazon Secrets Manager."]
  auth_scheme : auth_scheme option;
      [@ocaml.doc
        "The type of authentication that the proxy uses for connections from the proxy to the \
         underlying database."]
  user_name : auth_user_name option;
      [@ocaml.doc "The name of the database user to which the proxy connects."]
  description : description option;
      [@ocaml.doc
        "A user-specified description about the authentication used by a proxy to log in as a \
         specific database user."]
}
[@@ocaml.doc
  "Specifies the details of authentication used by a proxy to log in as a specific database user."]

type nonrec user_auth_config_list = user_auth_config list [@@ocaml.doc ""]

type nonrec user_auth_config_info = {
  client_password_auth_type : client_password_auth_type option;
      [@ocaml.doc "The type of authentication the proxy uses for connections from clients."]
  iam_auth : iam_auth_mode option;
      [@ocaml.doc
        "Whether to require or disallow Amazon Web Services Identity and Access Management (IAM) \
         authentication for connections to the proxy."]
  secret_arn : string_ option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) representing the secret that the proxy uses to \
         authenticate to the RDS DB instance or Aurora DB cluster. These secrets are stored within \
         Amazon Secrets Manager."]
  auth_scheme : auth_scheme option;
      [@ocaml.doc
        "The type of authentication that the proxy uses for connections from the proxy to the \
         underlying database."]
  user_name : string_ option;
      [@ocaml.doc "The name of the database user to which the proxy connects."]
  description : string_ option;
      [@ocaml.doc
        "A user-specified description about the authentication used by a proxy to log in as a \
         specific database user."]
}
[@@ocaml.doc
  "Returns the details of authentication used by a proxy to log in as a specific database user."]

type nonrec user_auth_config_info_list = user_auth_config_info list [@@ocaml.doc ""]

type nonrec upgrade_rollout_order =
  | LAST [@ocaml.doc ""]
  | SECOND [@ocaml.doc ""]
  | FIRST [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec unsupported_db_engine_version_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The specified DB engine version isn't supported for Aurora Limitless Database."]

type nonrec timezone = { timezone_name : string_ option [@ocaml.doc "The name of the time zone."] }
[@@ocaml.doc
  "A time zone associated with a {!type-db_instance} or a {!type-db_snapshot}. This data type is \
   an element in the response to the [DescribeDBInstances], the [DescribeDBSnapshots], and the \
   [DescribeDBEngineVersions] actions."]

type nonrec t_stamp = Smaws_Lib.CoreTypes.Timestamp.t [@@ocaml.doc ""]

type nonrec sensitive_string = string [@@ocaml.doc ""]

type nonrec tenant_database_pending_modified_values = {
  tenant_db_name : string_ option; [@ocaml.doc "The name of the tenant database."]
  master_user_password : sensitive_string option;
      [@ocaml.doc "The master password for the tenant database."]
}
[@@ocaml.doc
  "A response element in the [ModifyTenantDatabase] operation that describes changes that will be \
   applied. Specific changes are identified by subelements."]

type nonrec master_user_secret = {
  kms_key_id : string_ option;
      [@ocaml.doc "The Amazon Web Services KMS key identifier that is used to encrypt the secret."]
  secret_status : string_ option;
      [@ocaml.doc
        "The status of the secret.\n\n\
        \ The possible status values include the following:\n\n\
        \ \n\
         {ul {- [creating] - The secret is being created.} {- [active] - The secret is available \
         for normal use and rotation.} {- [rotating] - The secret is being rotated.} {- [impaired] \
         - The secret can be used to access database credentials, but it can't be rotated. A \
         secret might have this status if, for example, permissions are changed so that RDS can no \
         longer access either the secret or the KMS key for the secret.\n\n\
        \ When a secret has this status, you can correct the condition that caused the status. \
         Alternatively, modify the DB instance to turn off automatic management of database \
         credentials, and then modify the DB instance again to turn on automatic management of \
         database credentials.}}"]
  secret_arn : string_ option; [@ocaml.doc "The Amazon Resource Name (ARN) of the secret."]
}
[@@ocaml.doc
  "Contains the secret managed by RDS in Amazon Web Services Secrets Manager for the master user \
   password.\n\n\
  \ For more information, see {{: \
   https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/rds-secrets-manager.html }Password \
   management with Amazon Web Services Secrets Manager} in the {i Amazon RDS User Guide} and {{: \
   https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/rds-secrets-manager.html }Password \
   management with Amazon Web Services Secrets Manager} in the {i Amazon Aurora User Guide.}"]

type nonrec tag = {
  value : string_ option;
      [@ocaml.doc
        "A value is the optional value of the tag. The string value can be from 1 to 256 Unicode \
         characters in length and can't be prefixed with [aws:] or [rds:]. The string can only \
         contain only the set of Unicode letters, digits, white-space, '_', '.', ':', '/', '=', \
         '+', '-', '\\@' (Java regex: \
         \"^(\\[\\\\p\\{L\\}\\\\p\\{Z\\}\\\\p\\{N\\}_.:/=+\\\\-\\@\\]*)$\")."]
  key : string_ option;
      [@ocaml.doc
        "A key is the required name of the tag. The string value can be from 1 to 128 Unicode \
         characters in length and can't be prefixed with [aws:] or [rds:]. The string can only \
         contain only the set of Unicode letters, digits, white-space, '_', '.', ':', '/', '=', \
         '+', '-', '\\@' (Java regex: \
         \"^(\\[\\\\p\\{L\\}\\\\p\\{Z\\}\\\\p\\{N\\}_.:/=+\\\\-\\@\\]*)$\")."]
}
[@@ocaml.doc
  "Metadata assigned to an Amazon RDS resource consisting of a key-value pair.\n\n\
  \ For more information, see {{: \
   https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_Tagging.html }Tagging Amazon RDS \
   resources} in the {i Amazon RDS User Guide} or {{: \
   https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/USER_Tagging.html }Tagging Amazon \
   Aurora and Amazon RDS resources} in the {i Amazon Aurora User Guide}."]

type nonrec tag_list = tag list [@@ocaml.doc ""]

type nonrec tenant_database = {
  tag_list : tag_list option; [@ocaml.doc ""]
  master_user_secret : master_user_secret option; [@ocaml.doc ""]
  pending_modified_values : tenant_database_pending_modified_values option;
      [@ocaml.doc "Information about pending changes for a tenant database."]
  deletion_protection : boolean_ option;
      [@ocaml.doc "Specifies whether deletion protection is enabled for the DB instance."]
  nchar_character_set_name : string_ option;
      [@ocaml.doc "The [NCHAR] character set name of the tenant database."]
  character_set_name : string_ option; [@ocaml.doc "The character set of the tenant database."]
  tenant_database_ar_n : string_ option;
      [@ocaml.doc "The Amazon Resource Name (ARN) for the tenant database."]
  tenant_database_resource_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services Region-unique, immutable identifier for the tenant database."]
  dbi_resource_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services Region-unique, immutable identifier for the DB instance."]
  master_username : string_ option; [@ocaml.doc "The master username of the tenant database."]
  status : string_ option; [@ocaml.doc "The status of the tenant database."]
  tenant_db_name : string_ option; [@ocaml.doc "The database name of the tenant database."]
  db_instance_identifier : string_ option;
      [@ocaml.doc "The ID of the DB instance that contains the tenant database."]
  tenant_database_create_time : t_stamp option;
      [@ocaml.doc "The creation time of the tenant database."]
}
[@@ocaml.doc
  "A tenant database in the DB instance. This data type is an element in the response to the \
   [DescribeTenantDatabases] action."]

type nonrec tenant_databases_list = tenant_database list [@@ocaml.doc ""]

type nonrec tenant_databases_message = {
  tenant_databases : tenant_databases_list option;
      [@ocaml.doc
        "An array of the tenant databases requested by the [DescribeTenantDatabases] operation."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous [DescribeTenantDatabases] request. If \
         this parameter is specified, the response includes only records beyond the marker, up to \
         the value specified by {!type-max_records}."]
}
[@@ocaml.doc ""]

type nonrec tenant_database_quota_exceeded_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "You attempted to create more tenant databases than are permitted in your Amazon Web Services \
   account."]

type nonrec tenant_database_not_found_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The specified tenant database wasn't found in the DB instance."]

type nonrec tenant_database_already_exists_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "You attempted to either create a tenant database that already exists or modify a tenant \
   database to use the name of an existing tenant database."]

type nonrec target_type =
  | TRACKED_CLUSTER [@ocaml.doc ""]
  | RDS_SERVERLESS_ENDPOINT [@ocaml.doc ""]
  | RDS_INSTANCE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec target_storage_type = string [@@ocaml.doc ""]

type nonrec target_state =
  | Unused [@ocaml.doc ""]
  | Unavailable [@ocaml.doc ""]
  | Available [@ocaml.doc ""]
  | Registering [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec target_role =
  | UNKNOWN [@ocaml.doc ""]
  | READ_ONLY [@ocaml.doc ""]
  | READ_WRITE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec target_health_reason =
  | PROMOTED [@ocaml.doc ""]
  | INVALID_REPLICATION_STATE [@ocaml.doc ""]
  | PENDING_PROXY_CAPACITY [@ocaml.doc ""]
  | AUTH_FAILURE [@ocaml.doc ""]
  | CONNECTION_FAILED [@ocaml.doc ""]
  | UNREACHABLE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec target_health = {
  description : string_ option;
      [@ocaml.doc
        "A description of the health of the RDS Proxy target. If the {!type-target_health.state} \
         is [AVAILABLE], a description is not included."]
  reason : target_health_reason option;
      [@ocaml.doc
        "The reason for the current health {!type-target_health.state} of the RDS Proxy target."]
  state : target_state option;
      [@ocaml.doc
        "The current state of the connection health lifecycle for the RDS Proxy target. The \
         following is a typical lifecycle example for the states of an RDS Proxy target:\n\n\
        \  [registering] > [unavailable] > [available] > [unavailable] > [available]"]
}
[@@ocaml.doc "Information about the connection health of an RDS Proxy target."]

type nonrec db_proxy_target = {
  target_health : target_health option;
      [@ocaml.doc "Information about the connection health of the RDS Proxy target."]
  role : target_role option;
      [@ocaml.doc
        "A value that indicates whether the target of the proxy can be used for read/write or \
         read-only operations."]
  type_ : target_type option;
      [@ocaml.doc
        "Specifies the kind of database, such as an RDS DB instance or an Aurora DB cluster, that \
         the target represents."]
  port : integer option;
      [@ocaml.doc
        "The port that the RDS Proxy uses to connect to the target RDS DB instance or Aurora DB \
         cluster."]
  rds_resource_id : string_ option;
      [@ocaml.doc
        "The identifier representing the target. It can be the instance identifier for an RDS DB \
         instance, or the cluster identifier for an Aurora DB cluster."]
  tracked_cluster_id : string_ option;
      [@ocaml.doc
        "The DB cluster identifier when the target represents an Aurora DB cluster. This field is \
         blank when the target represents an RDS DB instance."]
  endpoint : string_ option;
      [@ocaml.doc "The writer endpoint for the RDS DB instance or Aurora DB cluster."]
  target_arn : string_ option;
      [@ocaml.doc "The Amazon Resource Name (ARN) for the RDS DB instance or Aurora DB cluster."]
}
[@@ocaml.doc
  "Contains the details for an RDS Proxy target. It represents an RDS DB instance or Aurora DB \
   cluster that the proxy can connect to. One or more targets are associated with an RDS Proxy \
   target group.\n\n\
  \ This data type is used as a response element in the [DescribeDBProxyTargets] action."]

type nonrec target_list = db_proxy_target list [@@ocaml.doc ""]

type nonrec string_list = string_ list [@@ocaml.doc ""]

type nonrec operator_sensitive_string = string [@@ocaml.doc ""]

type nonrec connection_pool_configuration_info = {
  init_query : operator_sensitive_string option;
      [@ocaml.doc
        "One or more SQL statements for the proxy to run when opening each new database \
         connection. The setting is typically used with [SET] statements to make sure that each \
         connection has identical settings. The query added here must be valid. For including \
         multiple variables in a single SET statement, use a comma separator. This is an optional \
         field.\n\n\
        \ For example: [SET variable1=value1, variable2=value2] \n\n\
        \  Since you can access initialization query as part of target group configuration, it is \
         not protected by authentication or cryptographic methods. Anyone with access to view or \
         manage your proxy target group configuration can view the initialization query. You \
         should not add sensitive data, such as passwords or long-lived encryption keys, to this \
         option."]
  session_pinning_filters : string_list option;
      [@ocaml.doc
        "Each item in the list represents a class of SQL operations that normally cause all later \
         statements in a session using a proxy to be pinned to the same underlying database \
         connection. Including an item in the list exempts that class of SQL operations from the \
         pinning behavior. This setting is only supported for MySQL engine family databases. \
         Currently, the only allowed value is [EXCLUDE_VARIABLE_SETS]."]
  connection_borrow_timeout : integer option;
      [@ocaml.doc
        "The number of seconds for a proxy to wait for a connection to become available in the \
         connection pool. Only applies when the proxy has opened its maximum number of connections \
         and all connections are busy with client sessions."]
  max_idle_connections_percent : integer option;
      [@ocaml.doc
        "Controls how actively the proxy closes idle database connections in the connection pool. \
         The value is expressed as a percentage of the [max_connections] setting for the RDS DB \
         instance or Aurora DB cluster used by the target group. With a high value, the proxy \
         leaves a high percentage of idle database connections open. A low value causes the proxy \
         to close more idle connections and return them to the database."]
  max_connections_percent : integer option;
      [@ocaml.doc
        "The maximum size of the connection pool for each target in a target group. The value is \
         expressed as a percentage of the [max_connections] setting for the RDS DB instance or \
         Aurora DB cluster used by the target group."]
}
[@@ocaml.doc
  "Displays the settings that control the size and behavior of the connection pool associated with \
   a {!type-db_proxy_target}."]

type nonrec db_proxy_target_group = {
  updated_date : t_stamp option;
      [@ocaml.doc "The date and time when the target group was last updated."]
  created_date : t_stamp option;
      [@ocaml.doc "The date and time when the target group was first created."]
  connection_pool_config : connection_pool_configuration_info option;
      [@ocaml.doc
        "The settings that determine the size and behavior of the connection pool for the target \
         group."]
  status : string_ option;
      [@ocaml.doc
        "The current status of this target group. A status of [available] means the target group \
         is correctly associated with a database. Other values indicate that you must wait for the \
         target group to be ready, or take some action to resolve an issue."]
  is_default : boolean_ option;
      [@ocaml.doc
        "Indicates whether this target group is the first one used for connection requests by the \
         associated proxy. Because each proxy is currently associated with a single target group, \
         currently this setting is always [true]."]
  target_group_arn : string_ option;
      [@ocaml.doc "The Amazon Resource Name (ARN) representing the target group."]
  target_group_name : string_ option;
      [@ocaml.doc
        "The identifier for the target group. This name must be unique for all target groups owned \
         by your Amazon Web Services account in the specified Amazon Web Services Region."]
  db_proxy_name : string_ option;
      [@ocaml.doc "The identifier for the RDS proxy associated with this target group."]
}
[@@ocaml.doc
  "Represents a set of RDS DB instances, Aurora DB clusters, or both that a proxy can connect to. \
   Currently, each target group is associated with exactly one RDS DB instance or Aurora DB \
   cluster.\n\n\
  \ This data type is used as a response element in the [DescribeDBProxyTargetGroups] action."]

type nonrec target_group_list = db_proxy_target_group list [@@ocaml.doc ""]

type nonrec target_engine_version = string [@@ocaml.doc ""]

type nonrec target_db_parameter_group_name = string [@@ocaml.doc ""]

type nonrec target_db_instance_class = string [@@ocaml.doc ""]

type nonrec target_db_cluster_parameter_group_name = string [@@ocaml.doc ""]

type nonrec target_connection_network_type = IPV6 [@ocaml.doc ""] | IPV4 [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec tag_specification = {
  tags : tag_list option; [@ocaml.doc ""]
  resource_type : string_ option;
      [@ocaml.doc
        "The type of resource to tag on creation.\n\n\
        \ Valid Values: \n\n\
        \ \n\
         {ul {- [auto-backup] - The DB instance's automated backup.} {- [cluster-auto-backup] - \
         The DB cluster's automated backup.}}"]
}
[@@ocaml.doc
  "The tags to apply to resources when creating or modifying a DB instance or DB cluster. When you \
   specify a tag, you must specify the resource type to tag, otherwise the request will fail."]

type nonrec tag_specification_list = tag_specification list [@@ocaml.doc ""]

type nonrec tag_list_message = {
  tag_list : tag_list option;
      [@ocaml.doc "List of tags returned by the [ListTagsForResource] operation."]
}
[@@ocaml.doc ""]

type nonrec switchover_timeout = int [@@ocaml.doc ""]

type nonrec endpoint = {
  hosted_zone_id : string_ option;
      [@ocaml.doc "Specifies the ID that Amazon Route 53 assigns when you create a hosted zone."]
  port : integer option; [@ocaml.doc "Specifies the port that the database engine is listening on."]
  address : string_ option; [@ocaml.doc "Specifies the DNS address of the DB instance."]
}
[@@ocaml.doc
  "This data type represents the information you need to connect to an Amazon RDS DB instance. \
   This data type is used as a response element in the following actions:\n\n\
  \ \n\
   {ul {- [CreateDBInstance]} {- [DescribeDBInstances]} {- [DeleteDBInstance]}}\n\
  \ For the data structure that represents Amazon Aurora DB cluster endpoints, see \
   {!type-db_cluster_endpoint}."]

type nonrec db_security_group_membership = {
  status : string_ option; [@ocaml.doc "The status of the DB security group."]
  db_security_group_name : string_ option; [@ocaml.doc "The name of the DB security group."]
}
[@@ocaml.doc
  "This data type is used as a response element in the following actions:\n\n\
  \ \n\
   {ul {- [ModifyDBInstance]} {- [RebootDBInstance]} {- [RestoreDBInstanceFromDBSnapshot]} {- \
   [RestoreDBInstanceToPointInTime]}}"]

type nonrec db_security_group_membership_list = db_security_group_membership list [@@ocaml.doc ""]

type nonrec db_parameter_group_status = {
  parameter_apply_status : string_ option;
      [@ocaml.doc
        "The status of parameter updates. Valid values are:\n\n\
        \ \n\
         {ul {- [applying]: The parameter group change is being applied to the database.} {- \
         [failed-to-apply]: The parameter group is in an invalid state.} {- [in-sync]: The \
         parameter group change is synchronized with the database.} {- [pending-database-upgrade]: \
         The parameter group change will be applied after the DB instance is upgraded.} {- \
         [pending-reboot]: The parameter group change will be applied after the DB instance \
         reboots.}}"]
  db_parameter_group_name : string_ option; [@ocaml.doc "The name of the DB parameter group."]
}
[@@ocaml.doc
  "The status of the DB parameter group.\n\n\
  \ This data type is used as a response element in the following actions:\n\n\
  \ \n\
   {ul {- [CreateDBInstance]} {- [CreateDBInstanceReadReplica]} {- [DeleteDBInstance]} {- \
   [ModifyDBInstance]} {- [RebootDBInstance]} {- [RestoreDBInstanceFromDBSnapshot]}}"]

type nonrec db_parameter_group_status_list = db_parameter_group_status list [@@ocaml.doc ""]

type nonrec availability_zone = {
  name : string_ option; [@ocaml.doc "The name of the Availability Zone."]
}
[@@ocaml.doc
  "Contains Availability Zone information.\n\n\
  \ This data type is used as an element in the {!type-orderable_db_instance_option} data type."]

type nonrec outpost = {
  arn : string_ option; [@ocaml.doc "The Amazon Resource Name (ARN) of the Outpost."]
}
[@@ocaml.doc
  "A data type that represents an Outpost.\n\n\
  \ For more information about RDS on Outposts, see {{: \
   https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/rds-on-outposts.html }Amazon RDS on \
   Amazon Web Services Outposts} in the {i Amazon RDS User Guide.}"]

type nonrec subnet = {
  subnet_status : string_ option; [@ocaml.doc "The status of the subnet."]
  subnet_outpost : outpost option;
      [@ocaml.doc
        "If the subnet is associated with an Outpost, this value specifies the Outpost.\n\n\
        \ For more information about RDS on Outposts, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/rds-on-outposts.html }Amazon RDS \
         on Amazon Web Services Outposts} in the {i Amazon RDS User Guide.}"]
  subnet_availability_zone : availability_zone option; [@ocaml.doc ""]
  subnet_identifier : string_ option; [@ocaml.doc "The identifier of the subnet."]
}
[@@ocaml.doc
  "This data type is used as a response element for the [DescribeDBSubnetGroups] operation."]

type nonrec subnet_list = subnet list [@@ocaml.doc ""]

type nonrec db_subnet_group = {
  supported_network_types : string_list option;
      [@ocaml.doc
        "The network type of the DB subnet group.\n\n\
        \ Valid values:\n\n\
        \ \n\
         {ul {- [IPV4]} {- [DUAL]}}\n\
        \ A {!type-db_subnet_group} can support only the IPv4 protocol or the IPv4 and the IPv6 \
         protocols ([DUAL]).\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_VPC.WorkingWithRDSInstanceinaVPC.html \
         } Working with a DB instance in a VPC} in the {i Amazon RDS User Guide.}"]
  db_subnet_group_arn : string_ option;
      [@ocaml.doc "The Amazon Resource Name (ARN) for the DB subnet group."]
  subnets : subnet_list option;
      [@ocaml.doc
        "Contains a list of {!type-subnet} elements. The list of subnets shown here might not \
         reflect the current state of your VPC. For the most up-to-date information, we recommend \
         checking your VPC configuration directly."]
  subnet_group_status : string_ option; [@ocaml.doc "Provides the status of the DB subnet group."]
  vpc_id : string_ option; [@ocaml.doc "Provides the VpcId of the DB subnet group."]
  db_subnet_group_description : string_ option;
      [@ocaml.doc "Provides the description of the DB subnet group."]
  db_subnet_group_name : string_ option; [@ocaml.doc "The name of the DB subnet group."]
}
[@@ocaml.doc
  "Contains the details of an Amazon RDS DB subnet group.\n\n\
  \ This data type is used as a response element in the [DescribeDBSubnetGroups] action."]

type nonrec log_type_list = string_ list [@@ocaml.doc ""]

type nonrec pending_cloudwatch_logs_exports = {
  log_types_to_disable : log_type_list option;
      [@ocaml.doc
        "Log types that are in the process of being enabled. After they are enabled, these log \
         types are exported to CloudWatch Logs."]
  log_types_to_enable : log_type_list option;
      [@ocaml.doc
        "Log types that are in the process of being deactivated. After they are deactivated, these \
         log types aren't exported to CloudWatch Logs."]
}
[@@ocaml.doc
  "A list of the log types whose configuration is still pending. In other words, these log types \
   are in the process of being activated or deactivated."]

type nonrec processor_feature = {
  value : string_ option; [@ocaml.doc "The value of a processor feature."]
  name : string_ option;
      [@ocaml.doc
        "The name of the processor feature. Valid names are [coreCount] and [threadsPerCore]."]
}
[@@ocaml.doc
  "Contains the processor features of a DB instance class.\n\n\
  \ To specify the number of CPU cores, use the [coreCount] feature name for the \
   {!type-processor_feature.name} parameter. To specify the number of threads per core, use the \
   [threadsPerCore] feature name for the {!type-processor_feature.name} parameter.\n\n\
  \ You can set the processor features of the DB instance class for a DB instance when you call \
   one of the following actions:\n\n\
  \ \n\
   {ul {- [CreateDBInstance]} {- [ModifyDBInstance]} {- [RestoreDBInstanceFromDBSnapshot]} {- \
   [RestoreDBInstanceFromS3]} {- [RestoreDBInstanceToPointInTime]}}\n\
  \ You can view the valid processor values for a particular instance class by calling the \
   [DescribeOrderableDBInstanceOptions] action and specifying the instance class for the \
   [DBInstanceClass] parameter.\n\n\
  \ In addition, you can use the following actions for DB instance class processor information:\n\n\
  \ \n\
   {ul {- [DescribeDBInstances]} {- [DescribeDBSnapshots]} {- \
   [DescribeValidDBInstanceModifications]}}\n\
  \ If you call [DescribeDBInstances], {!type-processor_feature} returns non-null values only if \
   the following conditions are met:\n\n\
  \ \n\
   {ul {- You are accessing an Oracle or SQL Server DB instance.} {- Your Oracle or SQL Server DB \
   instance class supports configuring the number of CPU cores and threads per core.} {- The \
   current number CPU cores and threads is set to a non-default value.}}\n\
  \ For more information, see {{: \
   https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Concepts.DBInstanceClass.html#USER_ConfigureProcessor \
   } Configuring the processor for a DB instance class in RDS for Oracle}, {{: \
   https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/SQLServer.Concepts.General.OptimizeCPU.html \
   } Optimizing your RDS for SQL Server CPU}, and {{: \
   https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Concepts.DBInstanceClass.html }DB \
   instance classes} in the {i Amazon RDS User Guide. }"]

type nonrec processor_feature_list = processor_feature list [@@ocaml.doc ""]

type nonrec automation_mode = ALL_PAUSED [@ocaml.doc ""] | FULL [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec additional_storage_volume = {
  storage_type : string_ option;
      [@ocaml.doc
        "The storage type for the additional storage volume.\n\n Valid Values: [GP3 | IO2]"]
  storage_throughput : integer_optional option;
      [@ocaml.doc
        "The storage throughput value for the additional storage volume, in mebibytes per second \
         (MiBps). This setting applies only to the General Purpose SSD ([gp3]) storage type."]
  max_allocated_storage : integer_optional option;
      [@ocaml.doc
        "The upper limit in gibibytes (GiB) to which RDS can automatically scale the storage of \
         the additional storage volume."]
  iop_s : integer_optional option;
      [@ocaml.doc
        "The number of I/O operations per second (IOPS) provisioned for the additional storage \
         volume."]
  allocated_storage : integer_optional option;
      [@ocaml.doc
        "The amount of storage allocated for the additional storage volume, in gibibytes (GiB). \
         The minimum is 20 GiB. The maximum is 65,536 GiB (64 TiB)."]
  volume_name : string_;
      [@ocaml.doc
        "The name of the additional storage volume.\n\n\
        \ Valid Values: [RDSDBDATA2 | RDSDBDATA3 | RDSDBDATA4]"]
}
[@@ocaml.doc
  "Contains details about an additional storage volume for a DB instance. RDS support additional \
   storage volumes for RDS for Oracle and RDS for SQL Server."]

type nonrec additional_storage_volumes_list = additional_storage_volume list [@@ocaml.doc ""]

type nonrec pending_modified_values = {
  additional_storage_volumes : additional_storage_volumes_list option;
      [@ocaml.doc
        "The additional storage volume modifications that are pending for the DB instance."]
  engine : string_ option; [@ocaml.doc "The database engine of the DB instance."]
  dedicated_log_volume : boolean_optional option;
      [@ocaml.doc "Indicates whether the DB instance has a dedicated log volume (DLV) enabled.>"]
  iam_database_authentication_enabled : boolean_optional option;
      [@ocaml.doc
        "Indicates whether mapping of Amazon Web Services Identity and Access Management (IAM) \
         accounts to database accounts is enabled."]
  multi_tenant : boolean_optional option;
      [@ocaml.doc
        "Indicates whether the DB instance will change to the multi-tenant configuration (TRUE) or \
         the single-tenant configuration (FALSE)."]
  resume_full_automation_mode_time : t_stamp option;
      [@ocaml.doc
        "The number of minutes to pause the automation. When the time period ends, RDS Custom \
         resumes full automation. The minimum value is 60 (default). The maximum value is 1,440."]
  automation_mode : automation_mode option;
      [@ocaml.doc
        "The automation mode of the RDS Custom DB instance: [full] or [all-paused]. If [full], the \
         DB instance automates monitoring and instance recovery. If [all-paused], the instance \
         pauses automation for the duration set by [--resume-full-automation-mode-minutes]."]
  processor_features : processor_feature_list option;
      [@ocaml.doc
        "The number of CPU cores and the number of threads per core for the DB instance class of \
         the DB instance."]
  pending_cloudwatch_logs_exports : pending_cloudwatch_logs_exports option; [@ocaml.doc ""]
  db_subnet_group_name : string_ option; [@ocaml.doc "The DB subnet group for the DB instance."]
  ca_certificate_identifier : string_ option;
      [@ocaml.doc
        "The identifier of the CA certificate for the DB instance.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/UsingWithRDS.SSL.html }Using \
         SSL/TLS to encrypt a connection to a DB instance} in the {i Amazon RDS User Guide} and \
         {{: https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/UsingWithRDS.SSL.html } \
         Using SSL/TLS to encrypt a connection to a DB cluster} in the {i Amazon Aurora User \
         Guide}."]
  storage_type : string_ option; [@ocaml.doc "The storage type of the DB instance."]
  db_instance_identifier : string_ option;
      [@ocaml.doc "The database identifier for the DB instance."]
  storage_throughput : integer_optional option;
      [@ocaml.doc "The storage throughput of the DB instance."]
  iops : integer_optional option; [@ocaml.doc "The Provisioned IOPS value for the DB instance."]
  license_model : string_ option;
      [@ocaml.doc
        "The license model for the DB instance.\n\n\
        \ Valid values: [license-included] | [bring-your-own-license] | [general-public-license] | \
         [bring-your-own-media]"]
  engine_version : string_ option; [@ocaml.doc "The database engine version."]
  multi_a_z : boolean_optional option;
      [@ocaml.doc
        "Indicates whether the Single-AZ DB instance will change to a Multi-AZ deployment."]
  backup_retention_period : integer_optional option;
      [@ocaml.doc "The number of days for which automated backups are retained."]
  port : integer_optional option; [@ocaml.doc "The port for the DB instance."]
  master_user_password : sensitive_string option;
      [@ocaml.doc "The master credentials for the DB instance."]
  allocated_storage : integer_optional option;
      [@ocaml.doc "The allocated storage size for the DB instance specified in gibibytes (GiB)."]
  db_instance_class : string_ option;
      [@ocaml.doc "The name of the compute and memory capacity class for the DB instance."]
}
[@@ocaml.doc
  "This data type is used as a response element in the [ModifyDBInstance] operation and contains \
   changes that will be applied during the next maintenance window."]

type nonrec read_replica_db_instance_identifier_list = string_ list [@@ocaml.doc ""]

type nonrec read_replica_db_cluster_identifier_list = string_ list [@@ocaml.doc ""]

type nonrec replica_mode = MOUNTED [@ocaml.doc ""] | OPEN_READ_ONLY [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec option_group_membership = {
  status : string_ option;
      [@ocaml.doc
        "The status of the DB instance's option group membership. Valid values are: [in-sync], \
         [pending-apply], [pending-removal], [pending-maintenance-apply], \
         [pending-maintenance-removal], [applying], [removing], and [failed]."]
  option_group_name : string_ option;
      [@ocaml.doc "The name of the option group that the instance belongs to."]
}
[@@ocaml.doc "Provides information on the option groups the DB instance is a member of."]

type nonrec option_group_membership_list = option_group_membership list [@@ocaml.doc ""]

type nonrec db_instance_status_info = {
  message : string_ option;
      [@ocaml.doc
        "Details of the error if there is an error for the instance. If the instance isn't in an \
         error state, this value is blank."]
  status : string_ option;
      [@ocaml.doc
        "The status of the DB instance. For a StatusType of read replica, the values can be \
         replicating, replication stop point set, replication stop point reached, error, stopped, \
         or terminated."]
  normal : boolean_ option;
      [@ocaml.doc
        "Indicates whether the instance is operating normally (TRUE) or is in an error state \
         (FALSE)."]
  status_type : string_ option; [@ocaml.doc "This value is currently \"read replication.\""]
}
[@@ocaml.doc "Provides a list of status information for a DB instance."]

type nonrec db_instance_status_info_list = db_instance_status_info list [@@ocaml.doc ""]

type nonrec storage_encryption_type =
  | SSE [@ocaml.doc ""]
  | CMK [@ocaml.doc ""]
  | UNENCRYPTED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec domain_membership = {
  dns_ips : string_list option;
      [@ocaml.doc
        "The IPv4 DNS IP addresses of the primary and secondary Active Directory domain \
         controllers."]
  auth_secret_arn : string_ option;
      [@ocaml.doc
        "The ARN for the Secrets Manager secret with the credentials for the user that's a member \
         of the domain."]
  o_u : string_ option;
      [@ocaml.doc "The Active Directory organizational unit for the DB instance or cluster."]
  iam_role_name : string_ option;
      [@ocaml.doc "The name of the IAM role used when making API calls to the Directory Service."]
  fqd_n : string_ option;
      [@ocaml.doc "The fully qualified domain name (FQDN) of the Active Directory Domain."]
  status : string_ option;
      [@ocaml.doc
        "The status of the Active Directory Domain membership for the DB instance or cluster. \
         Values include [joined], [pending-join], [failed], and so on."]
  domain : string_ option; [@ocaml.doc "The identifier of the Active Directory Domain."]
}
[@@ocaml.doc
  "An Active Directory Domain membership record associated with the DB instance or cluster."]

type nonrec domain_membership_list = domain_membership list [@@ocaml.doc ""]

type nonrec database_insights_mode = ADVANCED [@ocaml.doc ""] | STANDARD [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec db_instance_role = {
  status : string_ option;
      [@ocaml.doc
        "Information about the state of association between the IAM role and the DB instance. The \
         Status property returns one of the following values:\n\n\
        \ \n\
         {ul {- [ACTIVE] - the IAM role ARN is associated with the DB instance and can be used to \
         access other Amazon Web Services services on your behalf.} {- [PENDING] - the IAM role \
         ARN is being associated with the DB instance.} {- [INVALID] - the IAM role ARN is \
         associated with the DB instance, but the DB instance is unable to assume the IAM role in \
         order to access other Amazon Web Services services on your behalf.}}"]
  feature_name : string_ option;
      [@ocaml.doc
        "The name of the feature associated with the Amazon Web Services Identity and Access \
         Management (IAM) role. For information about supported feature names, see \
         {!type-db_engine_version}."]
  role_arn : string_ option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the IAM role that is associated with the DB instance."]
}
[@@ocaml.doc
  "Information about an Amazon Web Services Identity and Access Management (IAM) role that is \
   associated with a DB instance."]

type nonrec db_instance_roles = db_instance_role list [@@ocaml.doc ""]

type nonrec activity_stream_status =
  | Stopping [@ocaml.doc ""]
  | Started [@ocaml.doc ""]
  | Starting [@ocaml.doc ""]
  | Stopped [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec activity_stream_mode = Async [@ocaml.doc ""] | Sync [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec db_instance_automated_backups_replication = {
  db_instance_automated_backups_arn : string_ option;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the replicated automated backups."]
}
[@@ocaml.doc
  "Automated backups of a DB instance replicated to another Amazon Web Services Region. They \
   consist of system backups, transaction logs, and database instance properties."]

type nonrec db_instance_automated_backups_replication_list =
  db_instance_automated_backups_replication list
[@@ocaml.doc ""]

type nonrec activity_stream_policy_status =
  | Unlocking_policy [@ocaml.doc ""]
  | Locking_policy [@ocaml.doc ""]
  | Unlocked [@ocaml.doc ""]
  | Locked [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec certificate_details = {
  valid_till : t_stamp option;
      [@ocaml.doc "The expiration date of the DB instance\226\128\153s server certificate."]
  ca_identifier : string_ option;
      [@ocaml.doc
        "The CA identifier of the CA certificate used for the DB instance's server certificate."]
}
[@@ocaml.doc
  "The details of the DB instance\226\128\153s server certificate.\n\n\
  \ For more information, see {{: \
   https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/UsingWithRDS.SSL.html }Using SSL/TLS to \
   encrypt a connection to a DB instance} in the {i Amazon RDS User Guide} and {{: \
   https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/UsingWithRDS.SSL.html } Using \
   SSL/TLS to encrypt a connection to a DB cluster} in the {i Amazon Aurora User Guide}."]

type nonrec additional_storage_volume_output = {
  storage_type : string_ option;
      [@ocaml.doc
        "The storage type for the additional storage volume.\n\n Valid Values: [GP3 | IO2]"]
  storage_throughput : integer_optional option;
      [@ocaml.doc
        "The storage throughput value for the additional storage volume, in mebibytes per second \
         (MiBps)."]
  max_allocated_storage : integer_optional option;
      [@ocaml.doc
        "The upper limit in gibibytes (GiB) to which RDS can automatically scale the storage of \
         the additional storage volume."]
  iop_s : integer_optional option;
      [@ocaml.doc
        "The number of I/O operations per second (IOPS) provisioned for the additional storage \
         volume."]
  allocated_storage : integer option;
      [@ocaml.doc
        "The amount of storage allocated for the additional storage volume, in gibibytes (GiB). \
         The minimum is 20 GiB. The maximum is 65,536 GiB (64 TiB)."]
  storage_volume_status : string_ option;
      [@ocaml.doc
        "The status of the additional storage volume.\n\n\
        \ Valid Values: [ACTIVE | CREATING | DELETING | MODIFYING | NOT-IN-USE | \
         STORAGE-OPTIMIZATION | VOLUME-FULL]"]
  volume_name : string_ option; [@ocaml.doc "The name of the additional storage volume."]
}
[@@ocaml.doc "Contains information about an additional storage volume for a DB instance."]

type nonrec additional_storage_volumes_output_list = additional_storage_volume_output list
[@@ocaml.doc ""]

type nonrec db_instance = {
  storage_volume_status : string_ option;
      [@ocaml.doc
        "The detailed status information for storage volumes associated with the DB instance. This \
         information helps identify which specific volume is causing the instance to be in a \
         storage-full state."]
  additional_storage_volumes : additional_storage_volumes_output_list option;
      [@ocaml.doc
        "The additional storage volumes associated with the DB instance. RDS supports additional \
         storage volumes for RDS for Oracle and RDS for SQL Server."]
  engine_lifecycle_support : string_ option;
      [@ocaml.doc
        "The lifecycle type for the DB instance.\n\n For more information, see CreateDBInstance."]
  is_storage_config_upgrade_available : boolean_optional option;
      [@ocaml.doc
        "Indicates whether an upgrade is recommended for the storage file system configuration on \
         the DB instance. To migrate to the preferred configuration, you can either create a \
         blue/green deployment, or create a read replica from the DB instance. For more \
         information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_PIOPS.StorageTypes.html#USER_PIOPS.UpgradeFileSystem \
         }Upgrading the storage file system for a DB instance}."]
  dedicated_log_volume : boolean_ option;
      [@ocaml.doc "Indicates whether the DB instance has a dedicated log volume (DLV) enabled."]
  multi_tenant : boolean_optional option;
      [@ocaml.doc
        "Specifies whether the DB instance is in the multi-tenant configuration (TRUE) or the \
         single-tenant configuration (FALSE)."]
  percent_progress : string_ option;
      [@ocaml.doc "The progress of the storage optimization operation as a percentage."]
  read_replica_source_db_cluster_identifier : string_ option;
      [@ocaml.doc "The identifier of the source DB cluster if this DB instance is a read replica."]
  master_user_secret : master_user_secret option;
      [@ocaml.doc
        "The secret managed by RDS in Amazon Web Services Secrets Manager for the master user \
         password.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/rds-secrets-manager.html }Password \
         management with Amazon Web Services Secrets Manager} in the {i Amazon RDS User Guide.}"]
  db_system_id : string_ option;
      [@ocaml.doc
        "The Oracle system ID (Oracle SID) for a container database (CDB). The Oracle SID is also \
         the name of the CDB. This setting is only valid for RDS Custom DB instances."]
  certificate_details : certificate_details option;
      [@ocaml.doc "The details of the DB instance's server certificate."]
  activity_stream_policy_status : activity_stream_policy_status option;
      [@ocaml.doc "The status of the policy state of the activity stream."]
  custom_iam_instance_profile : string_ option;
      [@ocaml.doc
        "The instance profile associated with the underlying Amazon EC2 instance of an RDS Custom \
         DB instance. The instance profile must meet the following requirements:\n\n\
        \ \n\
         {ul {- The profile must exist in your account.} {- The profile must have an IAM role that \
         Amazon EC2 has permissions to assume.} {- The instance profile name and the associated \
         IAM role name must start with the prefix [AWSRDSCustom].}}\n\
        \ For the list of permissions required for the IAM role, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/custom-setup-orcl.html#custom-setup-orcl.iam-vpc \
         } Configure IAM and your VPC} in the {i Amazon RDS User Guide}."]
  automatic_restart_time : t_stamp option;
      [@ocaml.doc "The time when a stopped DB instance is restarted automatically."]
  backup_target : string_ option;
      [@ocaml.doc
        "The location where automated backups and manual snapshots are stored: Dedicated Local \
         Zones, Amazon Web Services Outposts or the Amazon Web Services Region."]
  db_instance_automated_backups_replications :
    db_instance_automated_backups_replication_list option;
      [@ocaml.doc "The list of replicated automated backups associated with the DB instance."]
  aws_backup_recovery_point_arn : string_ option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the recovery point in Amazon Web Services Backup."]
  activity_stream_engine_native_audit_fields_included : boolean_optional option;
      [@ocaml.doc
        "Indicates whether engine-native audit fields are included in the database activity stream."]
  activity_stream_mode : activity_stream_mode option;
      [@ocaml.doc
        "The mode of the database activity stream. Database events such as a change or access \
         generate an activity stream event. RDS for Oracle always handles these events \
         asynchronously."]
  activity_stream_kinesis_stream_name : string_ option;
      [@ocaml.doc
        "The name of the Amazon Kinesis data stream used for the database activity stream."]
  activity_stream_kms_key_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services KMS key identifier used for encrypting messages in the database \
         activity stream. The Amazon Web Services KMS key identifier is the key ARN, key ID, alias \
         ARN, or alias name for the KMS key."]
  activity_stream_status : activity_stream_status option;
      [@ocaml.doc "The status of the database activity stream."]
  network_type : string_ option;
      [@ocaml.doc
        "The network type of the DB instance.\n\n\
        \ The network type is determined by the {!type-db_instance.db_subnet_group} specified for \
         the DB instance. A {!type-db_instance.db_subnet_group} can support only the IPv4 protocol \
         or the IPv4 and the IPv6 protocols ([DUAL]).\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_VPC.WorkingWithRDSInstanceinaVPC.html \
         } Working with a DB instance in a VPC} in the {i Amazon RDS User Guide} and {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/USER_VPC.WorkingWithRDSInstanceinaVPC.html \
         } Working with a DB instance in a VPC} in the {i Amazon Aurora User Guide.} \n\n\
        \ Valid Values: [IPV4 | DUAL]"]
  customer_owned_ip_enabled : boolean_optional option;
      [@ocaml.doc
        "Indicates whether a customer-owned IP address (CoIP) is enabled for an RDS on Outposts DB \
         instance.\n\n\
        \ A {i CoIP }provides local or external connectivity to resources in your Outpost subnets \
         through your on-premises network. For some use cases, a CoIP can provide lower latency \
         for connections to the DB instance from outside of its virtual private cloud (VPC) on \
         your local network.\n\n\
        \ For more information about RDS on Outposts, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/rds-on-outposts.html }Working with \
         Amazon RDS on Amazon Web Services Outposts} in the {i Amazon RDS User Guide}.\n\n\
        \ For more information about CoIPs, see {{: \
         https://docs.aws.amazon.com/outposts/latest/userguide/routing.html#ip-addressing \
         }Customer-owned IP addresses} in the {i Amazon Web Services Outposts User Guide}."]
  resume_full_automation_mode_time : t_stamp option;
      [@ocaml.doc
        "The number of minutes to pause the automation. When the time period ends, RDS Custom \
         resumes full automation. The minimum value is 60 (default). The maximum value is 1,440."]
  automation_mode : automation_mode option;
      [@ocaml.doc
        "The automation mode of the RDS Custom DB instance: [full] or [all paused]. If [full], the \
         DB instance automates monitoring and instance recovery. If [all paused], the instance \
         pauses automation for the duration set by [--resume-full-automation-mode-minutes]."]
  tag_list : tag_list option; [@ocaml.doc ""]
  max_allocated_storage : integer_optional option;
      [@ocaml.doc
        "The upper limit in gibibytes (GiB) to which Amazon RDS can automatically scale the \
         storage of the DB instance."]
  listener_endpoint : endpoint option;
      [@ocaml.doc "The listener connection endpoint for SQL Server Always On."]
  associated_roles : db_instance_roles option;
      [@ocaml.doc
        "The Amazon Web Services Identity and Access Management (IAM) roles associated with the DB \
         instance."]
  deletion_protection : boolean_ option;
      [@ocaml.doc
        "Indicates whether the DB instance has deletion protection enabled. The database can't be \
         deleted when deletion protection is enabled. For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_DeleteInstance.html } \
         Deleting a DB Instance}."]
  processor_features : processor_feature_list option;
      [@ocaml.doc
        "The number of CPU cores and the number of threads per core for the DB instance class of \
         the DB instance."]
  enabled_cloudwatch_logs_exports : log_type_list option;
      [@ocaml.doc
        "A list of log types that this DB instance is configured to export to CloudWatch Logs.\n\n\
        \ Log types vary by DB engine. For information about the log types for each DB engine, see \
         {{: https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_LogAccess.html \
         }Monitoring Amazon RDS log files} in the {i Amazon RDS User Guide.}"]
  performance_insights_retention_period : integer_optional option;
      [@ocaml.doc
        "The number of days to retain Performance Insights data.\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- [7]} {- {i month} * 31, where {i month} is a number of months from 1-23. Examples: \
         [93] (3 months * 31), [341] (11 months * 31), [589] (19 months * 31)} {- [731]}}\n\
        \ Default: [7] days"]
  performance_insights_kms_key_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services KMS key identifier for encryption of Performance Insights data.\n\n\
        \ The Amazon Web Services KMS key identifier is the key ARN, key ID, alias ARN, or alias \
         name for the KMS key."]
  performance_insights_enabled : boolean_optional option;
      [@ocaml.doc "Indicates whether Performance Insights is enabled for the DB instance."]
  database_insights_mode : database_insights_mode option;
      [@ocaml.doc "The mode of Database Insights that is enabled for the instance."]
  iam_database_authentication_enabled : boolean_ option;
      [@ocaml.doc
        "Indicates whether mapping of Amazon Web Services Identity and Access Management (IAM) \
         accounts to database accounts is enabled for the DB instance.\n\n\
        \ For a list of engine versions that support IAM database authentication, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Concepts.RDS_Fea_Regions_DB-eng.Feature.IamDatabaseAuthentication.html \
         }IAM database authentication} in the {i Amazon RDS User Guide} and {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/Concepts.Aurora_Fea_Regions_DB-eng.Feature.IAMdbauth.html \
         }IAM database authentication in Aurora} in the {i Amazon Aurora User Guide}."]
  timezone : string_ option;
      [@ocaml.doc
        "The time zone of the DB instance. In most cases, the {!type-db_instance.timezone} element \
         is empty. {!type-db_instance.timezone} content appears only for RDS for Db2 and RDS for \
         SQL Server DB instances that were created with a time zone specified."]
  db_instance_arn : string_ option;
      [@ocaml.doc "The Amazon Resource Name (ARN) for the DB instance."]
  promotion_tier : integer_optional option;
      [@ocaml.doc
        "The order of priority in which an Aurora Replica is promoted to the primary instance \
         after a failure of the existing primary instance. For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/Concepts.AuroraHighAvailability.html#Aurora.Managing.FaultTolerance \
         } Fault Tolerance for an Aurora DB Cluster} in the {i Amazon Aurora User Guide}."]
  monitoring_role_arn : string_ option;
      [@ocaml.doc
        "The ARN for the IAM role that permits RDS to send Enhanced Monitoring metrics to Amazon \
         CloudWatch Logs."]
  enhanced_monitoring_resource_arn : string_ option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the Amazon CloudWatch Logs log stream that receives the \
         Enhanced Monitoring metrics data for the DB instance."]
  monitoring_interval : integer_optional option;
      [@ocaml.doc
        "The interval, in seconds, between points when Enhanced Monitoring metrics are collected \
         for the DB instance."]
  copy_tags_to_snapshot : boolean_ option;
      [@ocaml.doc
        "Indicates whether tags are copied from the DB instance to snapshots of the DB instance.\n\n\
        \ This setting doesn't apply to Amazon Aurora DB instances. Copying tags to snapshots is \
         managed by the DB cluster. Setting this value for an Aurora DB instance has no effect on \
         the DB cluster setting. For more information, see {!type-db_cluster}."]
  domain_memberships : domain_membership_list option;
      [@ocaml.doc "The Active Directory Domain membership records associated with the DB instance."]
  ca_certificate_identifier : string_ option;
      [@ocaml.doc
        "The identifier of the CA certificate for this DB instance.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/UsingWithRDS.SSL.html }Using \
         SSL/TLS to encrypt a connection to a DB instance} in the {i Amazon RDS User Guide} and \
         {{: https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/UsingWithRDS.SSL.html } \
         Using SSL/TLS to encrypt a connection to a DB cluster} in the {i Amazon Aurora User \
         Guide}."]
  dbi_resource_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services Region-unique, immutable identifier for the DB instance. This \
         identifier is found in Amazon Web Services CloudTrail log entries whenever the Amazon Web \
         Services KMS key for the DB instance is accessed."]
  kms_key_id : string_ option;
      [@ocaml.doc
        "If {!type-db_instance.storage_encrypted} is enabled, the Amazon Web Services KMS key \
         identifier for the encrypted DB instance.\n\n\
        \ The Amazon Web Services KMS key identifier is the key ARN, key ID, alias ARN, or alias \
         name for the KMS key."]
  storage_encrypted : boolean_ option;
      [@ocaml.doc "Indicates whether the DB instance is encrypted."]
  db_cluster_identifier : string_ option;
      [@ocaml.doc
        "If the DB instance is a member of a DB cluster, indicates the name of the DB cluster that \
         the DB instance is a member of."]
  db_instance_port : integer option;
      [@ocaml.doc
        "The port that the DB instance listens on. If the DB instance is part of a DB cluster, \
         this can be a different port than the DB cluster port."]
  tde_credential_arn : string_ option;
      [@ocaml.doc
        "The ARN from the key store with which the instance is associated for TDE encryption."]
  storage_encryption_type : storage_encryption_type option;
      [@ocaml.doc
        "The type of encryption used to protect data at rest in the DB instance. Possible values:\n\n\
        \ \n\
         {ul {- [none] - The DB instance is not encrypted.} {- [sse-rds] - The DB instance is \
         encrypted using an Amazon Web Services owned KMS key.} {- [sse-kms] - The DB instance is \
         encrypted using a customer managed KMS key or Amazon Web Services managed KMS key.}}"]
  storage_type : string_ option; [@ocaml.doc "The storage type associated with the DB instance."]
  status_infos : db_instance_status_info_list option;
      [@ocaml.doc
        "The status of a read replica. If the DB instance isn't a read replica, the value is blank."]
  publicly_accessible : boolean_ option;
      [@ocaml.doc
        "Indicates whether the DB instance is publicly accessible.\n\n\
        \ When the DB instance is publicly accessible and you connect from outside of the DB \
         instance's virtual private cloud (VPC), its Domain Name System (DNS) endpoint resolves to \
         the public IP address. When you connect from within the same VPC as the DB instance, the \
         endpoint resolves to the private IP address. Access to the DB cluster is ultimately \
         controlled by the security group it uses. That public access isn't permitted if the \
         security group assigned to the DB cluster doesn't permit it.\n\n\
        \ When the DB instance isn't publicly accessible, it is an internal DB instance with a DNS \
         name that resolves to a private IP address.\n\n\
        \ For more information, see [CreateDBInstance]."]
  secondary_availability_zone : string_ option;
      [@ocaml.doc
        "If present, specifies the name of the secondary Availability Zone for a DB instance with \
         multi-AZ support."]
  nchar_character_set_name : string_ option;
      [@ocaml.doc
        "The name of the NCHAR character set for the Oracle DB instance. This character set \
         specifies the Unicode encoding for data stored in table columns of type NCHAR, NCLOB, or \
         NVARCHAR2."]
  character_set_name : string_ option;
      [@ocaml.doc
        "If present, specifies the name of the character set that this instance is associated with."]
  option_group_memberships : option_group_membership_list option;
      [@ocaml.doc "The list of option group memberships for this DB instance."]
  storage_throughput : integer_optional option;
      [@ocaml.doc
        "The storage throughput for the DB instance.\n\n\
        \ This setting applies only to the [gp3] storage type."]
  iops : integer_optional option;
      [@ocaml.doc "The Provisioned IOPS (I/O operations per second) value for the DB instance."]
  license_model : string_ option;
      [@ocaml.doc
        "The license model information for this DB instance. This setting doesn't apply to Amazon \
         Aurora or RDS Custom DB instances."]
  replica_mode : replica_mode option;
      [@ocaml.doc
        "The open mode of a Db2 or an Oracle read replica. The default is [open-read-only]. For \
         more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/db2-replication.html }Working with \
         replicas for Amazon RDS for Db2} and {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/oracle-read-replicas.html }Working \
         with read replicas for Amazon RDS for Oracle} in the {i Amazon RDS User Guide}. \n\n\
        \  This attribute is only supported in RDS for Db2, RDS for Oracle, and RDS Custom for \
         Oracle."]
  read_replica_db_cluster_identifiers : read_replica_db_cluster_identifier_list option;
      [@ocaml.doc
        "The identifiers of Aurora DB clusters to which the RDS DB instance is replicated as a \
         read replica. For example, when you create an Aurora read replica of an RDS for MySQL DB \
         instance, the Aurora MySQL DB cluster for the Aurora read replica is shown. This output \
         doesn't contain information about cross-Region Aurora read replicas.\n\n\
        \  Currently, each RDS DB instance can have only one Aurora read replica."]
  read_replica_db_instance_identifiers : read_replica_db_instance_identifier_list option;
      [@ocaml.doc "The identifiers of the read replicas associated with this DB instance."]
  read_replica_source_db_instance_identifier : string_ option;
      [@ocaml.doc "The identifier of the source DB instance if this DB instance is a read replica."]
  auto_minor_version_upgrade : boolean_ option;
      [@ocaml.doc
        "Indicates whether minor version patches are applied automatically.\n\n\
        \ For more information about automatic minor version upgrades, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_UpgradeDBInstance.Upgrading.html#USER_UpgradeDBInstance.Upgrading.AutoMinorVersionUpgrades \
         }Automatically upgrading the minor engine version}."]
  engine_version : string_ option; [@ocaml.doc "The version of the database engine."]
  multi_a_z : boolean_ option;
      [@ocaml.doc
        "Indicates whether the DB instance is a Multi-AZ deployment. This setting doesn't apply to \
         RDS Custom DB instances."]
  latest_restorable_time : t_stamp option;
      [@ocaml.doc
        "The latest time to which a database in this DB instance can be restored with \
         point-in-time restore."]
  pending_modified_values : pending_modified_values option;
      [@ocaml.doc
        "Information about pending changes to the DB instance. This information is returned only \
         when there are pending changes. Specific changes are identified by subelements."]
  upgrade_rollout_order : upgrade_rollout_order option;
      [@ocaml.doc
        "This data type represents the order in which the instances are upgraded.\n\n\
        \ \n\
         {ul {- \\[first\\] - Typically used for development or testing environments.} {- \
         \\[second\\] - Default order for resources not specifically configured.} {- \\[last\\] - \
         Usually reserved for production environments.}}"]
  preferred_maintenance_window : string_ option;
      [@ocaml.doc
        "The weekly time range during which system maintenance can occur, in Universal Coordinated \
         Time (UTC)."]
  db_subnet_group : db_subnet_group option;
      [@ocaml.doc
        "Information about the subnet group associated with the DB instance, including the name, \
         description, and subnets in the subnet group."]
  availability_zone : string_ option;
      [@ocaml.doc "The name of the Availability Zone where the DB instance is located."]
  db_parameter_groups : db_parameter_group_status_list option;
      [@ocaml.doc "The list of DB parameter groups applied to this DB instance."]
  vpc_security_groups : vpc_security_group_membership_list option;
      [@ocaml.doc "The list of Amazon EC2 VPC security groups that the DB instance belongs to."]
  db_security_groups : db_security_group_membership_list option;
      [@ocaml.doc
        "A list of DB security group elements containing [DBSecurityGroup.Name] and \
         [DBSecurityGroup.Status] subelements."]
  backup_retention_period : integer option;
      [@ocaml.doc "The number of days for which automatic DB snapshots are retained."]
  preferred_backup_window : string_ option;
      [@ocaml.doc
        "The daily time range during which automated backups are created if automated backups are \
         enabled, as determined by the {!type-db_instance.backup_retention_period}."]
  instance_create_time : t_stamp option;
      [@ocaml.doc "The date and time when the DB instance was created."]
  allocated_storage : integer option;
      [@ocaml.doc "The amount of storage in gibibytes (GiB) allocated for the DB instance."]
  endpoint : endpoint option;
      [@ocaml.doc
        "The connection endpoint for the DB instance.\n\n\
        \  The endpoint might not be shown for instances with the status of [creating]."]
  db_name : string_ option;
      [@ocaml.doc
        "The initial database name that you provided (if required) when you created the DB \
         instance. This name is returned for the life of your DB instance. For an RDS for Oracle \
         CDB instance, the name identifies the PDB rather than the CDB."]
  master_username : string_ option; [@ocaml.doc "The master username for the DB instance."]
  db_instance_status : string_ option;
      [@ocaml.doc
        "The current state of this database.\n\n\
        \ For information about DB instance statuses, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/accessing-monitoring.html#Overview.DBInstance.Status \
         }Viewing DB instance status} in the {i Amazon RDS User Guide.}"]
  engine : string_ option; [@ocaml.doc "The database engine used for this DB instance."]
  db_instance_class : string_ option;
      [@ocaml.doc "The name of the compute and memory capacity class of the DB instance."]
  db_instance_identifier : string_ option;
      [@ocaml.doc
        "The user-supplied database identifier. This identifier is the unique key that identifies \
         a DB instance."]
}
[@@ocaml.doc
  "Contains the details of an Amazon RDS DB instance.\n\n\
  \ This data type is used as a response element in the operations [CreateDBInstance], \
   [CreateDBInstanceReadReplica], [DeleteDBInstance], [DescribeDBInstances], [ModifyDBInstance], \
   [PromoteReadReplica], [RebootDBInstance], [RestoreDBInstanceFromDBSnapshot], \
   [RestoreDBInstanceFromS3], [RestoreDBInstanceToPointInTime], [StartDBInstance], and \
   [StopDBInstance]."]

type nonrec switchover_read_replica_result = { db_instance : db_instance option [@ocaml.doc ""] }
[@@ocaml.doc ""]

type nonrec switchover_read_replica_message = {
  db_instance_identifier : string_;
      [@ocaml.doc
        "The DB instance identifier of the current standby database. This value is stored as a \
         lowercase string.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match the identi\239\172\129er of an existing Oracle read replica DB \
         instance.}}"]
}
[@@ocaml.doc ""]

type nonrec invalid_db_instance_state_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The DB instance isn't in a valid state."]

type nonrec db_instance_not_found_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "[DBInstanceIdentifier] doesn't refer to an existing DB instance."]

type nonrec global_cluster_identifier = string [@@ocaml.doc ""]

type nonrec readers_arn_list = string_ list [@@ocaml.doc ""]

type nonrec global_cluster_member_synchronization_status =
  | PENDING_RESYNC [@ocaml.doc ""]
  | CONNECTED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec global_cluster_member = {
  synchronization_status : global_cluster_member_synchronization_status option;
      [@ocaml.doc "The status of synchronization of each Aurora DB cluster in the global cluster."]
  global_write_forwarding_status : write_forwarding_status option;
      [@ocaml.doc "The status of write forwarding for a secondary cluster in the global cluster."]
  is_writer : boolean_ option;
      [@ocaml.doc
        "Indicates whether the Aurora DB cluster is the primary cluster (that is, has read-write \
         capability) for the global cluster with which it is associated."]
  readers : readers_arn_list option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) for each read-only secondary cluster associated with the \
         global cluster."]
  db_cluster_arn : string_ option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) for each Aurora DB cluster in the global cluster."]
}
[@@ocaml.doc
  "A data structure with information about any primary and secondary clusters associated with a \
   global cluster (Aurora global database)."]

type nonrec global_cluster_member_list = global_cluster_member list [@@ocaml.doc ""]

type nonrec failover_status =
  | CANCELLING [@ocaml.doc ""]
  | FAILING_OVER [@ocaml.doc ""]
  | PENDING [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec failover_state = {
  is_data_loss_allowed : boolean_ option;
      [@ocaml.doc
        "Indicates whether the operation is a global switchover or a global failover. If data loss \
         is allowed, then the operation is a global failover. Otherwise, it's a switchover."]
  to_db_cluster_arn : string_ option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the Aurora DB cluster that is currently being promoted, \
         and which is associated with this state."]
  from_db_cluster_arn : string_ option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the Aurora DB cluster that is currently being demoted, \
         and which is associated with this state."]
  status : failover_status option;
      [@ocaml.doc
        "The current status of the global cluster. Possible values are as follows:\n\n\
        \ \n\
         {ul {- pending \226\128\147 The service received a request to switch over or fail over \
         the global cluster. The global cluster's primary DB cluster and the specified secondary \
         DB cluster are being verified before the operation starts.} {- failing-over \226\128\147 \
         Aurora is promoting the chosen secondary Aurora DB cluster to become the new primary DB \
         cluster to fail over the global cluster.} {- cancelling \226\128\147 The request to \
         switch over or fail over the global cluster was cancelled and the primary Aurora DB \
         cluster and the selected secondary Aurora DB cluster are returning to their previous \
         states.} {- switching-over \226\128\147 This status covers the range of Aurora internal \
         operations that take place during the switchover process, such as demoting the primary \
         Aurora DB cluster, promoting the secondary Aurora DB cluster, and synchronizing \
         replicas.}}"]
}
[@@ocaml.doc
  "Contains the state of scheduled or in-process operations on a global cluster (Aurora global \
   database). This data type is empty unless a switchover or failover operation is scheduled or is \
   in progress on the Aurora global database."]

type nonrec global_cluster = {
  tag_list : tag_list option; [@ocaml.doc ""]
  failover_state : failover_state option;
      [@ocaml.doc
        "A data object containing all properties for the current state of an in-process or pending \
         switchover or failover process for this global cluster (Aurora global database). This \
         object is empty unless the [SwitchoverGlobalCluster] or [FailoverGlobalCluster] operation \
         was called on this global cluster."]
  endpoint : string_ option;
      [@ocaml.doc
        "The writer endpoint for the new global database cluster. This endpoint always points to \
         the writer DB instance in the current primary cluster."]
  global_cluster_members : global_cluster_member_list option;
      [@ocaml.doc "The list of primary and secondary clusters within the global database cluster."]
  deletion_protection : boolean_optional option;
      [@ocaml.doc "The deletion protection setting for the new global database cluster."]
  storage_encryption_type : storage_encryption_type option;
      [@ocaml.doc
        "The type of encryption used to protect data at rest in the global database cluster. \
         Possible values:\n\n\
        \ \n\
         {ul {- [none] - The global database cluster is not encrypted.} {- [sse-rds] - The global \
         database cluster is encrypted using an Amazon Web Services owned KMS key.} {- [sse-kms] - \
         The global database cluster is encrypted using a customer managed KMS key or Amazon Web \
         Services managed KMS key.}}"]
  storage_encrypted : boolean_optional option;
      [@ocaml.doc "The storage encryption setting for the global database cluster."]
  database_name : string_ option;
      [@ocaml.doc "The default database name within the new global database cluster."]
  engine_lifecycle_support : string_ option;
      [@ocaml.doc
        "The lifecycle type for the global cluster.\n\n\
        \ For more information, see CreateGlobalCluster."]
  engine_version : string_ option; [@ocaml.doc "Indicates the database engine version."]
  engine : string_ option;
      [@ocaml.doc "The Aurora database engine used by the global database cluster."]
  status : string_ option;
      [@ocaml.doc "Specifies the current state of this global database cluster."]
  global_cluster_arn : string_ option;
      [@ocaml.doc "The Amazon Resource Name (ARN) for the global database cluster."]
  global_cluster_resource_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services {{: \
         https://docs.aws.amazon.com/glossary/latest/reference/glos-chap.html?id=docs_gateway#partition \
         }partition}-unique, immutable identifier for the global database cluster. This identifier \
         is found in Amazon Web Services CloudTrail log entries whenever the Amazon Web Services \
         KMS key for the DB cluster is accessed."]
  global_cluster_identifier : global_cluster_identifier option;
      [@ocaml.doc
        "Contains a user-supplied global database cluster identifier. This identifier is the \
         unique key that identifies a global database cluster."]
}
[@@ocaml.doc "A data type representing an Aurora global database."]

type nonrec switchover_global_cluster_result = {
  global_cluster : global_cluster option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec db_cluster_identifier = string [@@ocaml.doc ""]

type nonrec switchover_global_cluster_message = {
  target_db_cluster_identifier : db_cluster_identifier;
      [@ocaml.doc
        "The identifier of the secondary Aurora DB cluster to promote to the new primary for the \
         global database cluster. Use the Amazon Resource Name (ARN) for the identifier so that \
         Aurora can locate the cluster in its Amazon Web Services Region."]
  global_cluster_identifier : global_cluster_identifier;
      [@ocaml.doc
        "The identifier of the global database cluster to switch over. This parameter isn't \
         case-sensitive.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match the identifier of an existing global database cluster (Aurora global \
         database).}}"]
}
[@@ocaml.doc ""]

type nonrec invalid_global_cluster_state_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The global cluster is in an invalid state and can't perform the requested operation."]

type nonrec invalid_db_cluster_state_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The requested operation can't be performed while the cluster is in this state."]

type nonrec global_cluster_not_found_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "The {!type-global_cluster_identifier} doesn't refer to an existing global database cluster."]

type nonrec db_cluster_not_found_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "{!type-db_cluster_identifier} doesn't refer to an existing DB cluster."]

type nonrec switchover_detail_status = string [@@ocaml.doc ""]

type nonrec database_arn = string [@@ocaml.doc ""]

type nonrec switchover_detail = {
  status : switchover_detail_status option;
      [@ocaml.doc
        "The switchover status of a resource in a blue/green deployment.\n\n\
        \ Values:\n\n\
        \ \n\
         {ul {- [PROVISIONING] - The resource is being prepared to switch over.} {- [AVAILABLE] - \
         The resource is ready to switch over.} {- [SWITCHOVER_IN_PROGRESS] - The resource is \
         being switched over.} {- [SWITCHOVER_COMPLETED] - The resource has been switched over.} \
         {- [SWITCHOVER_FAILED] - The resource attempted to switch over but failed.} {- \
         [MISSING_SOURCE] - The source resource has been deleted.} {- [MISSING_TARGET] - The \
         target resource has been deleted.}}"]
  target_member : database_arn option;
      [@ocaml.doc "The Amazon Resource Name (ARN) of a resource in the green environment."]
  source_member : database_arn option;
      [@ocaml.doc "The Amazon Resource Name (ARN) of a resource in the blue environment."]
}
[@@ocaml.doc
  "Contains the details about a blue/green deployment.\n\n\
  \ For more information, see {{: \
   https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/blue-green-deployments.html }Using \
   Amazon RDS Blue/Green Deployments for database updates} in the {i Amazon RDS User Guide} and \
   {{: https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/blue-green-deployments.html \
   }Using Amazon RDS Blue/Green Deployments for database updates} in the {i Amazon Aurora User \
   Guide}."]

type nonrec switchover_detail_list = switchover_detail list [@@ocaml.doc ""]

type nonrec blue_green_deployment_identifier = string [@@ocaml.doc ""]

type nonrec blue_green_deployment_name = string [@@ocaml.doc ""]

type nonrec blue_green_deployment_task_name = string [@@ocaml.doc ""]

type nonrec blue_green_deployment_task_status = string [@@ocaml.doc ""]

type nonrec blue_green_deployment_task = {
  status : blue_green_deployment_task_status option;
      [@ocaml.doc
        "The status of the blue/green deployment task.\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- [PENDING] - The resource is being prepared for deployment.} {- [IN_PROGRESS] - The \
         resource is being deployed.} {- [COMPLETED] - The resource has been deployed.} {- \
         [FAILED] - Deployment of the resource failed.}}"]
  name : blue_green_deployment_task_name option;
      [@ocaml.doc "The name of the blue/green deployment task."]
}
[@@ocaml.doc
  "Details about a task for a blue/green deployment.\n\n\
  \ For more information, see {{: \
   https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/blue-green-deployments.html }Using \
   Amazon RDS Blue/Green Deployments for database updates} in the {i Amazon RDS User Guide} and \
   {{: https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/blue-green-deployments.html \
   }Using Amazon RDS Blue/Green Deployments for database updates} in the {i Amazon Aurora User \
   Guide}."]

type nonrec blue_green_deployment_task_list = blue_green_deployment_task list [@@ocaml.doc ""]

type nonrec blue_green_deployment_status = string [@@ocaml.doc ""]

type nonrec blue_green_deployment_status_details = string [@@ocaml.doc ""]

type nonrec blue_green_deployment = {
  tag_list : tag_list option; [@ocaml.doc ""]
  delete_time : t_stamp option;
      [@ocaml.doc
        "The time when the blue/green deployment was deleted, in Universal Coordinated Time (UTC)."]
  create_time : t_stamp option;
      [@ocaml.doc
        "The time when the blue/green deployment was created, in Universal Coordinated Time (UTC)."]
  status_details : blue_green_deployment_status_details option;
      [@ocaml.doc "Additional information about the status of the blue/green deployment."]
  status : blue_green_deployment_status option;
      [@ocaml.doc
        "The status of the blue/green deployment.\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- [PROVISIONING] - Resources are being created in the green environment.} {- \
         [AVAILABLE] - Resources are available in the green environment.} {- \
         [SWITCHOVER_IN_PROGRESS] - The deployment is being switched from the blue environment to \
         the green environment.} {- [SWITCHOVER_COMPLETED] - Switchover from the blue environment \
         to the green environment is complete.} {- [INVALID_CONFIGURATION] - Resources in the \
         green environment are invalid, so switchover isn't possible.} {- [SWITCHOVER_FAILED] - \
         Switchover was attempted but failed.} {- [DELETING] - The blue/green deployment is being \
         deleted.}}"]
  tasks : blue_green_deployment_task_list option;
      [@ocaml.doc
        "Either tasks to be performed or tasks that have been completed on the target database \
         before switchover."]
  switchover_details : switchover_detail_list option;
      [@ocaml.doc "The details about each source and target resource in the blue/green deployment."]
  target : database_arn option;
      [@ocaml.doc
        "The target database for the blue/green deployment.\n\n\
        \ Before switchover, the target database is the clone database in the green environment."]
  source : database_arn option;
      [@ocaml.doc
        "The source database for the blue/green deployment.\n\n\
        \ Before switchover, the source database is the production database in the blue \
         environment."]
  blue_green_deployment_name : blue_green_deployment_name option;
      [@ocaml.doc "The user-supplied name of the blue/green deployment."]
  blue_green_deployment_identifier : blue_green_deployment_identifier option;
      [@ocaml.doc "The unique identifier of the blue/green deployment."]
}
[@@ocaml.doc
  "Details about a blue/green deployment.\n\n\
  \ For more information, see {{: \
   https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/blue-green-deployments.html }Using \
   Amazon RDS Blue/Green Deployments for database updates} in the {i Amazon RDS User Guide} and \
   {{: https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/blue-green-deployments.html \
   }Using Amazon RDS Blue/Green Deployments for database updates} in the {i Amazon Aurora User \
   Guide}."]

type nonrec switchover_blue_green_deployment_response = {
  blue_green_deployment : blue_green_deployment option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec switchover_blue_green_deployment_request = {
  switchover_timeout : switchover_timeout option;
      [@ocaml.doc
        "The amount of time, in seconds, for the switchover to complete.\n\n\
        \ Default: 300\n\n\
        \ If the switchover takes longer than the specified duration, then any changes are rolled \
         back, and no changes are made to the environments."]
  blue_green_deployment_identifier : blue_green_deployment_identifier;
      [@ocaml.doc
        "The resource ID of the blue/green deployment.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match an existing blue/green deployment resource ID.}}"]
}
[@@ocaml.doc ""]

type nonrec invalid_blue_green_deployment_state_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The blue/green deployment can't be switched over or deleted because there is an invalid \
   configuration in the green environment."]

type nonrec blue_green_deployment_not_found_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "{!type-blue_green_deployment_identifier} doesn't refer to an existing blue/green deployment."]

type nonrec supported_timezones_list = timezone list [@@ocaml.doc ""]

type nonrec lifecycle_support_name =
  | OPEN_SOURCE_RDS_EXTENDED_SUPPORT [@ocaml.doc ""]
  | OPEN_SOURCE_RDS_STANDARD_SUPPORT [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec supported_engine_lifecycle = {
  lifecycle_support_end_date : t_stamp;
      [@ocaml.doc
        "The end date for the type of support returned by \
         {!type-supported_engine_lifecycle.lifecycle_support_name}."]
  lifecycle_support_start_date : t_stamp;
      [@ocaml.doc
        "The start date for the type of support returned by \
         {!type-supported_engine_lifecycle.lifecycle_support_name}."]
  lifecycle_support_name : lifecycle_support_name;
      [@ocaml.doc
        "The type of lifecycle support that the engine version is in.\n\n\
        \ This parameter returns the following values:\n\n\
        \ \n\
         {ul {- [open-source-rds-standard-support] - Indicates RDS standard support or Aurora \
         standard support.} {- [open-source-rds-extended-support] - Indicates Amazon RDS Extended \
         Support.}}\n\
        \ For Amazon RDS for MySQL, Amazon RDS for PostgreSQL, Aurora MySQL, and Aurora \
         PostgreSQL, this parameter returns both [open-source-rds-standard-support] and \
         [open-source-rds-extended-support].\n\n\
        \ For Amazon RDS for MariaDB, this parameter only returns the value \
         [open-source-rds-standard-support].\n\n\
        \ For information about Amazon RDS Extended Support, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/extended-support.html }Amazon RDS \
         Extended Support with Amazon RDS} in the {i Amazon RDS User Guide} and {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/extended-support.html \
         }Amazon RDS Extended Support with Amazon Aurora} in the {i Amazon Aurora User Guide}."]
}
[@@ocaml.doc
  "This data type is used as a response element in the operation [DescribeDBMajorEngineVersions].\n\n\
  \ You can use the information that this data type returns to plan for upgrades.\n\n\
  \ This data type only returns information for the open source engines Amazon RDS for MariaDB, \
   Amazon RDS for MySQL, Amazon RDS for PostgreSQL, Aurora MySQL, and Aurora PostgreSQL."]

type nonrec supported_engine_lifecycle_list = supported_engine_lifecycle list [@@ocaml.doc ""]

type nonrec character_set = {
  character_set_description : string_ option; [@ocaml.doc "The description of the character set."]
  character_set_name : string_ option; [@ocaml.doc "The name of the character set."]
}
[@@ocaml.doc
  "This data type is used as a response element in the action [DescribeDBEngineVersions]."]

type nonrec supported_character_sets_list = character_set list [@@ocaml.doc ""]

type nonrec subscription_not_found_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The subscription name does not exist."]

type nonrec subscription_category_not_found_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The supplied category does not exist."]

type nonrec subscription_already_exist_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The supplied subscription name already exists."]

type nonrec subnet_identifier_list = string_ list [@@ocaml.doc ""]

type nonrec subnet_already_in_use = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The DB subnet is already in use in the Availability Zone."]

type nonrec string255 = string [@@ocaml.doc ""]

type nonrec storage_type_not_supported_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The specified [StorageType] can't be associated with the DB instance."]

type nonrec storage_type_not_available_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The [aurora-iopt1] storage type isn't available, because you modified the DB cluster to use \
   this storage type less than one month ago."]

type nonrec storage_quota_exceeded_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "The request would result in the user exceeding the allowed amount of storage available across \
   all DB instances."]

type nonrec stop_db_instance_result = { db_instance : db_instance option [@ocaml.doc ""] }
[@@ocaml.doc ""]

type nonrec stop_db_instance_message = {
  db_snapshot_identifier : string_ option;
      [@ocaml.doc
        "The user-supplied instance identifier of the DB Snapshot created immediately before the \
         DB instance is stopped."]
  db_instance_identifier : string_; [@ocaml.doc "The user-supplied instance identifier."]
}
[@@ocaml.doc ""]

type nonrec restore_window = {
  latest_time : t_stamp option; [@ocaml.doc "The latest time you can restore an instance to."]
  earliest_time : t_stamp option; [@ocaml.doc "The earliest time you can restore an instance to."]
}
[@@ocaml.doc "Earliest and latest time an instance can be restored to:"]

type nonrec db_instance_automated_backup = {
  additional_storage_volumes : additional_storage_volumes_list option;
      [@ocaml.doc
        "The additional storage volumes associated with the automated backup.\n\n\
        \ Valid Values: [GP3 | IO2]"]
  dedicated_log_volume : boolean_optional option;
      [@ocaml.doc "Indicates whether the DB instance has a dedicated log volume (DLV) enabled."]
  tag_list : tag_list option; [@ocaml.doc ""]
  aws_backup_recovery_point_arn : string_ option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the recovery point in Amazon Web Services Backup."]
  multi_tenant : boolean_optional option;
      [@ocaml.doc
        "Specifies whether the automatic backup is for a DB instance in the multi-tenant \
         configuration (TRUE) or the single-tenant configuration (FALSE)."]
  backup_target : string_ option;
      [@ocaml.doc
        "The location where automated backups are stored: Dedicated Local Zones, Amazon Web \
         Services Outposts or the Amazon Web Services Region."]
  db_instance_automated_backups_replications :
    db_instance_automated_backups_replication_list option;
      [@ocaml.doc
        "The list of replications to different Amazon Web Services Regions associated with the \
         automated backup."]
  db_instance_automated_backups_arn : string_ option;
      [@ocaml.doc "The Amazon Resource Name (ARN) for the replicated automated backups."]
  preferred_backup_window : string_ option;
      [@ocaml.doc
        "The daily time range during which automated backups are created if automated backups are \
         enabled, as determined by the \
         {!type-db_instance_automated_backup.backup_retention_period}."]
  backup_retention_period : integer_optional option;
      [@ocaml.doc "The retention period for the automated backups."]
  iam_database_authentication_enabled : boolean_ option;
      [@ocaml.doc
        "True if mapping of Amazon Web Services Identity and Access Management (IAM) accounts to \
         database accounts is enabled, and otherwise false."]
  timezone : string_ option;
      [@ocaml.doc
        "The time zone of the automated backup. In most cases, the \
         {!type-db_instance_automated_backup.timezone} element is empty. \
         {!type-db_instance_automated_backup.timezone} content appears only for Microsoft SQL \
         Server DB instances that were created with a time zone specified."]
  kms_key_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services KMS key ID for an automated backup.\n\n\
        \ The Amazon Web Services KMS key identifier is the key ARN, key ID, alias ARN, or alias \
         name for the KMS key."]
  storage_type : string_ option;
      [@ocaml.doc "The storage type associated with the automated backup."]
  storage_encryption_type : storage_encryption_type option;
      [@ocaml.doc
        "The type of encryption used to protect data at rest in the automated backup. Possible \
         values:\n\n\
        \ \n\
         {ul {- [none] - The automated backup is not encrypted.} {- [sse-rds] - The automated \
         backup is encrypted using an Amazon Web Services owned KMS key.} {- [sse-kms] - The \
         automated backup is encrypted using a customer managed KMS key or Amazon Web Services \
         managed KMS key.}}"]
  encrypted : boolean_ option; [@ocaml.doc "Indicates whether the automated backup is encrypted."]
  tde_credential_arn : string_ option;
      [@ocaml.doc
        "The ARN from the key store with which the automated backup is associated for TDE \
         encryption."]
  option_group_name : string_ option;
      [@ocaml.doc
        "The option group the automated backup is associated with. If omitted, the default option \
         group for the engine specified is used."]
  storage_throughput : integer_optional option;
      [@ocaml.doc "The storage throughput for the automated backup."]
  iops : integer_optional option;
      [@ocaml.doc "The IOPS (I/O operations per second) value for the automated backup."]
  license_model : string_ option;
      [@ocaml.doc "The license model information for the automated backup."]
  engine_version : string_ option;
      [@ocaml.doc "The version of the database engine for the automated backup."]
  engine : string_ option; [@ocaml.doc "The name of the database engine for this automated backup."]
  master_username : string_ option; [@ocaml.doc "The master user name of an automated backup."]
  instance_create_time : t_stamp option;
      [@ocaml.doc "The date and time when the DB instance was created."]
  vpc_id : string_ option; [@ocaml.doc "The VPC ID associated with the DB instance."]
  availability_zone : string_ option;
      [@ocaml.doc
        "The Availability Zone that the automated backup was created in. For information on Amazon \
         Web Services Regions and Availability Zones, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Concepts.RegionsAndAvailabilityZones.html \
         }Regions and Availability Zones}."]
  port : integer option;
      [@ocaml.doc
        "The port number that the automated backup used for connections.\n\n\
        \ Default: Inherits from the source DB instance\n\n\
        \ Valid Values: [1150-65535]"]
  status : string_ option;
      [@ocaml.doc
        "A list of status information for an automated backup:\n\n\
        \ \n\
         {ul {- [active] - Automated backups for current instances.} {- [retained] - Automated \
         backups for deleted instances.} {- [creating] - Automated backups that are waiting for \
         the first automated snapshot to be available.}}"]
  allocated_storage : integer option;
      [@ocaml.doc "The allocated storage size for the automated backup in gibibytes (GiB)."]
  restore_window : restore_window option;
      [@ocaml.doc "The earliest and latest time a DB instance can be restored to."]
  db_instance_identifier : string_ option;
      [@ocaml.doc
        "The identifier for the source DB instance, which can't be changed and which is unique to \
         an Amazon Web Services Region."]
  region : string_ option;
      [@ocaml.doc "The Amazon Web Services Region associated with the automated backup."]
  dbi_resource_id : string_ option;
      [@ocaml.doc
        "The resource ID for the source DB instance, which can't be changed and which is unique to \
         an Amazon Web Services Region."]
  db_instance_arn : string_ option;
      [@ocaml.doc "The Amazon Resource Name (ARN) for the automated backups."]
}
[@@ocaml.doc
  "An automated backup of a DB instance. It consists of system backups, transaction logs, and the \
   database instance properties that existed at the time you deleted the source instance."]

type nonrec stop_db_instance_automated_backups_replication_result = {
  db_instance_automated_backup : db_instance_automated_backup option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec stop_db_instance_automated_backups_replication_message = {
  source_db_instance_arn : string_;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the source DB instance for which to stop replicating \
         automate backups, for example, [arn:aws:rds:us-west-2:123456789012:db:mydatabase]."]
}
[@@ocaml.doc ""]

type nonrec snapshot_quota_exceeded_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The request would result in the user exceeding the allowed number of DB snapshots."]

type nonrec db_snapshot_already_exists_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "[DBSnapshotIdentifier] is already used by an existing snapshot."]

type nonrec availability_zones = string_ list [@@ocaml.doc ""]

type nonrec db_cluster_option_group_status = {
  status : string_ option; [@ocaml.doc "Specifies the status of the DB cluster option group."]
  db_cluster_option_group_name : string_ option;
      [@ocaml.doc "Specifies the name of the DB cluster option group."]
}
[@@ocaml.doc "Contains status information for a DB cluster option group."]

type nonrec db_cluster_option_group_memberships = db_cluster_option_group_status list
[@@ocaml.doc ""]

type nonrec read_replica_identifier_list = string_ list [@@ocaml.doc ""]

type nonrec db_cluster_status_info = {
  message : string_ option; [@ocaml.doc "Reserved for future use."]
  status : string_ option; [@ocaml.doc "Reserved for future use."]
  normal : boolean_ option; [@ocaml.doc "Reserved for future use."]
  status_type : string_ option; [@ocaml.doc "Reserved for future use."]
}
[@@ocaml.doc "Reserved for future use."]

type nonrec db_cluster_status_info_list = db_cluster_status_info list [@@ocaml.doc ""]

type nonrec db_cluster_member = {
  promotion_tier : integer_optional option;
      [@ocaml.doc
        "A value that specifies the order in which an Aurora Replica is promoted to the primary \
         instance after a failure of the existing primary instance. For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/Aurora.Managing.Backups.html#Aurora.Managing.FaultTolerance \
         } Fault Tolerance for an Aurora DB Cluster} in the {i Amazon Aurora User Guide}."]
  db_cluster_parameter_group_status : string_ option;
      [@ocaml.doc
        "Specifies the status of the DB cluster parameter group for this member of the DB cluster."]
  is_cluster_writer : boolean_ option;
      [@ocaml.doc
        "Indicates whether the cluster member is the primary DB instance for the DB cluster."]
  db_instance_identifier : string_ option;
      [@ocaml.doc "Specifies the instance identifier for this member of the DB cluster."]
}
[@@ocaml.doc "Contains information about an instance that is part of a DB cluster."]

type nonrec db_cluster_member_list = db_cluster_member list [@@ocaml.doc ""]

type nonrec db_cluster_role = {
  feature_name : string_ option;
      [@ocaml.doc
        "The name of the feature associated with the Amazon Web Services Identity and Access \
         Management (IAM) role. For information about supported feature names, see \
         {!type-db_engine_version}."]
  status : string_ option;
      [@ocaml.doc
        "Describes the state of association between the IAM role and the DB cluster. The Status \
         property returns one of the following values:\n\n\
        \ \n\
         {ul {- [ACTIVE] - the IAM role ARN is associated with the DB cluster and can be used to \
         access other Amazon Web Services on your behalf.} {- [PENDING] - the IAM role ARN is \
         being associated with the DB cluster.} {- [INVALID] - the IAM role ARN is associated with \
         the DB cluster, but the DB cluster is unable to assume the IAM role in order to access \
         other Amazon Web Services on your behalf.}}"]
  role_arn : string_ option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the IAM role that is associated with the DB cluster."]
}
[@@ocaml.doc
  "Describes an Amazon Web Services Identity and Access Management (IAM) role that is associated \
   with a DB cluster."]

type nonrec db_cluster_roles = db_cluster_role list [@@ocaml.doc ""]

type nonrec long_optional = Smaws_Lib.CoreTypes.Int64.t [@@ocaml.doc ""]

type nonrec rds_custom_cluster_configuration = {
  replica_mode : replica_mode option; [@ocaml.doc "Reserved for future use."]
  transit_gateway_multicast_domain_id : string_ option; [@ocaml.doc "Reserved for future use."]
  interconnect_subnet_id : string_ option; [@ocaml.doc "Reserved for future use."]
}
[@@ocaml.doc "Reserved for future use."]

type nonrec cluster_pending_modified_values = {
  certificate_details : certificate_details option; [@ocaml.doc ""]
  iops : integer_optional option;
      [@ocaml.doc
        "The Provisioned IOPS (I/O operations per second) value. This setting is only for \
         non-Aurora Multi-AZ DB clusters."]
  rds_custom_cluster_configuration : rds_custom_cluster_configuration option;
      [@ocaml.doc "Reserved for future use."]
  allocated_storage : integer_optional option;
      [@ocaml.doc
        "The allocated storage size in gibibytes (GiB) for all database engines except Amazon \
         Aurora. For Aurora, {!type-cluster_pending_modified_values.allocated_storage} always \
         returns 1, because Aurora DB cluster storage size isn't fixed, but instead automatically \
         adjusts as needed."]
  storage_type : string_ option; [@ocaml.doc "The storage type for the DB cluster."]
  backup_retention_period : integer_optional option;
      [@ocaml.doc "The number of days for which automatic DB snapshots are retained."]
  engine_version : string_ option; [@ocaml.doc "The database engine version."]
  iam_database_authentication_enabled : boolean_optional option;
      [@ocaml.doc
        "Indicates whether mapping of Amazon Web Services Identity and Access Management (IAM) \
         accounts to database accounts is enabled."]
  master_user_password : sensitive_string option;
      [@ocaml.doc "The master credentials for the DB cluster."]
  db_cluster_identifier : string_ option;
      [@ocaml.doc "The DBClusterIdentifier value for the DB cluster."]
  pending_cloudwatch_logs_exports : pending_cloudwatch_logs_exports option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "This data type is used as a response element in the [ModifyDBCluster] operation and contains \
   changes that will be applied during the next maintenance window."]

type nonrec scaling_configuration_info = {
  seconds_before_timeout : integer_optional option;
      [@ocaml.doc
        "The number of seconds before scaling times out. What happens when an attempted scaling \
         action times out is determined by the {!type-scaling_configuration_info.timeout_action} \
         setting."]
  timeout_action : string_ option;
      [@ocaml.doc
        "The action that occurs when Aurora times out while attempting to change the capacity of \
         an Aurora Serverless v1 cluster. The value is either [ForceApplyCapacityChange] or \
         [RollbackCapacityChange].\n\n\
        \  [ForceApplyCapacityChange], the default, sets the capacity to the specified value as \
         soon as possible.\n\n\
        \  [RollbackCapacityChange] ignores the capacity change if a scaling point isn't found in \
         the timeout period."]
  seconds_until_auto_pause : integer_optional option;
      [@ocaml.doc
        "The remaining amount of time, in seconds, before the Aurora DB cluster in [serverless] \
         mode is paused. A DB cluster can be paused only when it's idle (it has no connections)."]
  auto_pause : boolean_optional option;
      [@ocaml.doc
        "Indicates whether automatic pause is allowed for the Aurora DB cluster in [serverless] DB \
         engine mode.\n\n\
        \ When the value is set to false for an Aurora Serverless v1 DB cluster, the DB cluster \
         automatically resumes."]
  max_capacity : integer_optional option;
      [@ocaml.doc "The maximum capacity for an Aurora DB cluster in [serverless] DB engine mode."]
  min_capacity : integer_optional option;
      [@ocaml.doc "The minimum capacity for an Aurora DB cluster in [serverless] DB engine mode."]
}
[@@ocaml.doc
  "The scaling configuration for an Aurora DB cluster in [serverless] DB engine mode.\n\n\
  \ For more information, see {{: \
   https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/aurora-serverless.html }Using \
   Amazon Aurora Serverless v1} in the {i Amazon Aurora User Guide}."]

type nonrec double_optional = float [@@ocaml.doc ""]

type nonrec serverless_v2_scaling_configuration_info = {
  seconds_until_auto_pause : integer_optional option;
      [@ocaml.doc
        "The number of seconds an Aurora Serverless v2 DB instance must be idle before Aurora \
         attempts to automatically pause it. This property is only shown when the minimum capacity \
         for the cluster is set to 0 ACUs. Changing the minimum capacity to a nonzero value \
         removes this property. If you later change the minimum capacity back to 0 ACUs, this \
         property is reset to its default value unless you specify it again. \n\n\
        \ This value ranges between 300 seconds (five minutes) and 86,400 seconds (one day). The \
         default is 300 seconds."]
  max_capacity : double_optional option;
      [@ocaml.doc
        "The maximum number of Aurora capacity units (ACUs) for a DB instance in an Aurora \
         Serverless v2 cluster. You can specify ACU values in half-step increments, such as 32, \
         32.5, 33, and so on. The largest value that you can use is 256 for recent Aurora \
         versions, or 128 for older versions. You can check the attributes of your engine version \
         or platform version to determine the specific maximum capacity supported."]
  min_capacity : double_optional option;
      [@ocaml.doc
        "The minimum number of Aurora capacity units (ACUs) for a DB instance in an Aurora \
         Serverless v2 cluster. You can specify ACU values in half-step increments, such as 8, \
         8.5, 9, and so on. For Aurora versions that support the Aurora Serverless v2 auto-pause \
         feature, the smallest value that you can use is 0. For versions that don't support Aurora \
         Serverless v2 auto-pause, the smallest value that you can use is 0.5."]
}
[@@ocaml.doc
  "The scaling configuration for an Aurora Serverless v2 DB cluster.\n\n\
  \ For more information, see {{: \
   https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/aurora-serverless-v2.html }Using \
   Amazon Aurora Serverless v2} in the {i Amazon Aurora User Guide}."]

type nonrec local_write_forwarding_status =
  | REQUESTED [@ocaml.doc ""]
  | DISABLING [@ocaml.doc ""]
  | ENABLING [@ocaml.doc ""]
  | DISABLED [@ocaml.doc ""]
  | ENABLED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec limitless_database_status =
  | ERROR [@ocaml.doc ""]
  | MODIFYING_MAX_CAPACITY [@ocaml.doc ""]
  | DISABLING [@ocaml.doc ""]
  | ENABLING [@ocaml.doc ""]
  | DISABLED [@ocaml.doc ""]
  | ENABLED [@ocaml.doc ""]
  | NOT_IN_USE [@ocaml.doc ""]
  | ACTIVE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec limitless_database = {
  min_required_ac_u : double_optional option;
      [@ocaml.doc
        "The minimum required capacity for Aurora Limitless Database in Aurora capacity units \
         (ACUs)."]
  status : limitless_database_status option; [@ocaml.doc "The status of Aurora Limitless Database."]
}
[@@ocaml.doc "Contains details for Aurora Limitless Database."]

type nonrec cluster_scalability_type = LIMITLESS [@ocaml.doc ""] | STANDARD [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec db_cluster = {
  internet_access_gateway_enabled : boolean_optional option;
      [@ocaml.doc
        "Indicates whether the DB cluster has internet-based connectivity enabled through an \
         internet access gateway.\n\n\
        \ This setting is applicable only for Aurora PostgreSQL clusters created through express \
         configuration."]
  vpc_networking_enabled : boolean_optional option;
      [@ocaml.doc
        "Indicates whether the DB cluster uses VPC-based networking.\n\n\
        \ This setting is applicable only for Aurora PostgreSQL clusters created through express \
         configuration."]
  engine_lifecycle_support : string_ option;
      [@ocaml.doc
        "The lifecycle type for the DB cluster.\n\n For more information, see CreateDBCluster."]
  certificate_details : certificate_details option; [@ocaml.doc ""]
  cluster_scalability_type : cluster_scalability_type option;
      [@ocaml.doc
        "The scalability mode of the Aurora DB cluster. When set to [limitless], the cluster \
         operates as an Aurora Limitless Database. When set to [standard] (the default), the \
         cluster uses normal DB instance creation."]
  limitless_database : limitless_database option;
      [@ocaml.doc "The details for Aurora Limitless Database."]
  aws_backup_recovery_point_arn : string_ option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the recovery point in Amazon Web Services Backup."]
  local_write_forwarding_status : local_write_forwarding_status option;
      [@ocaml.doc
        "Indicates whether an Aurora DB cluster has in-cluster write forwarding enabled, not \
         enabled, requested, or is in the process of enabling it."]
  master_user_secret : master_user_secret option;
      [@ocaml.doc
        "The secret managed by RDS in Amazon Web Services Secrets Manager for the master user \
         password.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/rds-secrets-manager.html }Password \
         management with Amazon Web Services Secrets Manager} in the {i Amazon RDS User Guide} and \
         {{: https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/rds-secrets-manager.html \
         }Password management with Amazon Web Services Secrets Manager} in the {i Amazon Aurora \
         User Guide.}"]
  db_system_id : string_ option; [@ocaml.doc "Reserved for future use."]
  performance_insights_retention_period : integer_optional option;
      [@ocaml.doc
        "The number of days to retain Performance Insights data.\n\n\
        \ This setting is only for Aurora DB clusters and Multi-AZ DB clusters.\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- [7]} {- {i month} * 31, where {i month} is a number of months from 1-23. Examples: \
         [93] (3 months * 31), [341] (11 months * 31), [589] (19 months * 31)} {- [731]}}\n\
        \ Default: [7] days"]
  performance_insights_kms_key_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services KMS key identifier for encryption of Performance Insights data.\n\n\
        \ The Amazon Web Services KMS key identifier is the key ARN, key ID, alias ARN, or alias \
         name for the KMS key.\n\n\
        \ This setting is only for Aurora DB clusters and Multi-AZ DB clusters."]
  performance_insights_enabled : boolean_optional option;
      [@ocaml.doc
        "Indicates whether Performance Insights is enabled for the DB cluster.\n\n\
        \ This setting is only for Aurora DB clusters and Multi-AZ DB clusters."]
  database_insights_mode : database_insights_mode option;
      [@ocaml.doc "The mode of Database Insights that is enabled for the DB cluster."]
  monitoring_role_arn : string_ option;
      [@ocaml.doc
        "The ARN for the IAM role that permits RDS to send Enhanced Monitoring metrics to Amazon \
         CloudWatch Logs.\n\n\
        \ This setting is only for Aurora DB clusters and Multi-AZ DB clusters."]
  monitoring_interval : integer_optional option;
      [@ocaml.doc
        "The interval, in seconds, between points when Enhanced Monitoring metrics are collected \
         for the DB cluster.\n\n\
        \ This setting is only for -Aurora DB clusters and Multi-AZ DB clusters."]
  serverless_v2_platform_version : string_ option;
      [@ocaml.doc
        "The version of the Aurora Serverless V2 platform used by the DB cluster. For more \
         information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/aurora-serverless-v2.html \
         }Using Aurora Serverless v2} in the {i Amazon Aurora User Guide}."]
  serverless_v2_scaling_configuration : serverless_v2_scaling_configuration_info option;
      [@ocaml.doc ""]
  automatic_restart_time : t_stamp option;
      [@ocaml.doc "The time when a stopped DB cluster is restarted automatically."]
  network_type : string_ option;
      [@ocaml.doc
        "The network type of the DB instance.\n\n\
        \ The network type is determined by the {!type-db_cluster.db_subnet_group} specified for \
         the DB cluster. A {!type-db_cluster.db_subnet_group} can support only the IPv4 protocol \
         or the IPv4 and the IPv6 protocols ([DUAL]).\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/USER_VPC.WorkingWithRDSInstanceinaVPC.html \
         } Working with a DB instance in a VPC} in the {i Amazon Aurora User Guide.} \n\n\
        \ This setting is only for Aurora DB clusters.\n\n\
        \ Valid Values: [IPV4 | DUAL]"]
  global_write_forwarding_requested : boolean_optional option;
      [@ocaml.doc
        "Indicates whether write forwarding is enabled for a secondary cluster in an Aurora global \
         database. Because write forwarding takes time to enable, check the value of \
         {!type-db_cluster.global_write_forwarding_status} to confirm that the request has \
         completed before using the write forwarding feature for this cluster."]
  global_write_forwarding_status : write_forwarding_status option;
      [@ocaml.doc
        "The status of write forwarding for a secondary cluster in an Aurora global database."]
  global_cluster_identifier : global_cluster_identifier option;
      [@ocaml.doc
        "Contains a user-supplied global database cluster identifier. This identifier is the \
         unique key that identifies a global database cluster."]
  tag_list : tag_list option; [@ocaml.doc ""]
  domain_memberships : domain_membership_list option;
      [@ocaml.doc "The Active Directory Domain membership records associated with the DB cluster."]
  cross_account_clone : boolean_optional option;
      [@ocaml.doc
        "Indicates whether the DB cluster is a clone of a DB cluster owned by a different Amazon \
         Web Services account."]
  copy_tags_to_snapshot : boolean_optional option;
      [@ocaml.doc
        "Indicates whether tags are copied from the DB cluster to snapshots of the DB cluster."]
  activity_stream_kinesis_stream_name : string_ option;
      [@ocaml.doc
        "The name of the Amazon Kinesis data stream used for the database activity stream."]
  activity_stream_kms_key_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services KMS key identifier used for encrypting messages in the database \
         activity stream.\n\n\
        \ The Amazon Web Services KMS key identifier is the key ARN, key ID, alias ARN, or alias \
         name for the KMS key."]
  activity_stream_status : activity_stream_status option;
      [@ocaml.doc "The status of the database activity stream."]
  activity_stream_mode : activity_stream_mode option;
      [@ocaml.doc
        "The mode of the database activity stream. Database events such as a change or access \
         generate an activity stream event. The database session can handle these events either \
         synchronously or asynchronously."]
  http_endpoint_enabled : boolean_optional option;
      [@ocaml.doc
        "Indicates whether the HTTP endpoint is enabled for an Aurora DB cluster.\n\n\
        \ When enabled, the HTTP endpoint provides a connectionless web service API (RDS Data API) \
         for running SQL queries on the DB cluster. You can also query your database from inside \
         the RDS console with the RDS query editor.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/data-api.html }Using RDS \
         Data API} in the {i Amazon Aurora User Guide}."]
  deletion_protection : boolean_optional option;
      [@ocaml.doc
        "Indicates whether the DB cluster has deletion protection enabled. The database can't be \
         deleted when deletion protection is enabled."]
  auto_minor_version_upgrade : boolean_ option;
      [@ocaml.doc
        "Indicates whether minor version patches are applied automatically.\n\n\
        \ This setting is for Aurora DB clusters and Multi-AZ DB clusters.\n\n\
        \ For more information about automatic minor version upgrades, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_UpgradeDBInstance.Upgrading.html#USER_UpgradeDBInstance.Upgrading.AutoMinorVersionUpgrades \
         }Automatically upgrading the minor engine version}."]
  publicly_accessible : boolean_optional option;
      [@ocaml.doc
        "Indicates whether the DB cluster is publicly accessible.\n\n\
        \ When the DB cluster is publicly accessible and you connect from outside of the DB \
         cluster's virtual private cloud (VPC), its Domain Name System (DNS) endpoint resolves to \
         the public IP address. When you connect from within the same VPC as the DB cluster, the \
         endpoint resolves to the private IP address. Access to the DB cluster is ultimately \
         controlled by the security group it uses. That public access isn't permitted if the \
         security group assigned to the DB cluster doesn't permit it.\n\n\
        \ When the DB cluster isn't publicly accessible, it is an internal DB cluster with a DNS \
         name that resolves to a private IP address.\n\n\
        \ For more information, see [CreateDBCluster].\n\n\
        \ This setting is only for non-Aurora Multi-AZ DB clusters."]
  io_optimized_next_allowed_modification_time : t_stamp option;
      [@ocaml.doc
        "The next time you can modify the DB cluster to use the [aurora-iopt1] storage type.\n\n\
        \ This setting is only for Aurora DB clusters."]
  storage_throughput : integer_optional option;
      [@ocaml.doc
        "The storage throughput for the DB cluster. The throughput is automatically set based on \
         the IOPS that you provision, and is not configurable.\n\n\
        \ This setting is only for non-Aurora Multi-AZ DB clusters."]
  iops : integer_optional option;
      [@ocaml.doc
        "The Provisioned IOPS (I/O operations per second) value.\n\n\
        \ This setting is only for non-Aurora Multi-AZ DB clusters."]
  storage_type : string_ option; [@ocaml.doc "The storage type associated with the DB cluster."]
  db_cluster_instance_class : string_ option;
      [@ocaml.doc
        "The name of the compute and memory capacity class of the DB instance.\n\n\
        \ This setting is only for non-Aurora Multi-AZ DB clusters."]
  rds_custom_cluster_configuration : rds_custom_cluster_configuration option;
      [@ocaml.doc "Reserved for future use."]
  scaling_configuration_info : scaling_configuration_info option; [@ocaml.doc ""]
  engine_mode : string_ option;
      [@ocaml.doc
        "The DB engine mode of the DB cluster, either [provisioned] or [serverless].\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/APIReference/API_CreateDBCluster.html } \
         CreateDBCluster}."]
  pending_modified_values : cluster_pending_modified_values option;
      [@ocaml.doc
        "Information about pending changes to the DB cluster. This information is returned only \
         when there are pending changes. Specific changes are identified by subelements."]
  capacity : integer_optional option;
      [@ocaml.doc
        "The current capacity of an Aurora Serverless v1 DB cluster. The capacity is [0] (zero) \
         when the cluster is paused.\n\n\
        \ For more information about Aurora Serverless v1, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/aurora-serverless.html \
         }Using Amazon Aurora Serverless v1} in the {i Amazon Aurora User Guide}."]
  enabled_cloudwatch_logs_exports : log_type_list option;
      [@ocaml.doc
        "A list of log types that this DB cluster is configured to export to CloudWatch Logs.\n\n\
        \ Log types vary by DB engine. For information about the log types for each DB engine, see \
         {{: https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/USER_LogAccess.html \
         }Amazon RDS Database Log Files} in the {i Amazon Aurora User Guide.}"]
  backtrack_consumed_change_records : long_optional option;
      [@ocaml.doc "The number of change records stored for Backtrack."]
  backtrack_window : long_optional option;
      [@ocaml.doc
        "The target backtrack window, in seconds. If this value is set to [0], backtracking is \
         disabled for the DB cluster. Otherwise, backtracking is enabled."]
  earliest_backtrack_time : t_stamp option;
      [@ocaml.doc "The earliest time to which a DB cluster can be backtracked."]
  cluster_create_time : t_stamp option;
      [@ocaml.doc "The time when the DB cluster was created, in Universal Coordinated Time (UTC)."]
  clone_group_id : string_ option;
      [@ocaml.doc
        "The ID of the clone group with which the DB cluster is associated. For newly created \
         clusters, the ID is typically null. \n\n\
        \ If you clone a DB cluster when the ID is null, the operation populates the ID value for \
         the source cluster and the clone because both clusters become part of the same clone \
         group. Even if you delete the clone cluster, the clone group ID remains for the lifetime \
         of the source cluster to show that it was used in a cloning operation.\n\n\
        \ For PITR, the clone group ID is inherited from the source cluster. For snapshot restore \
         operations, the clone group ID isn't inherited from the source cluster."]
  iam_database_authentication_enabled : boolean_optional option;
      [@ocaml.doc
        "Indicates whether the mapping of Amazon Web Services Identity and Access Management (IAM) \
         accounts to database accounts is enabled."]
  associated_roles : db_cluster_roles option;
      [@ocaml.doc
        "A list of the Amazon Web Services Identity and Access Management (IAM) roles that are \
         associated with the DB cluster. IAM roles that are associated with a DB cluster grant \
         permission for the DB cluster to access other Amazon Web Services on your behalf."]
  db_cluster_arn : string_ option; [@ocaml.doc "The Amazon Resource Name (ARN) for the DB cluster."]
  db_cluster_resource_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services Region-unique, immutable identifier for the DB cluster. This \
         identifier is found in Amazon Web Services CloudTrail log entries whenever the KMS key \
         for the DB cluster is accessed."]
  kms_key_id : string_ option;
      [@ocaml.doc
        "If {!type-db_cluster.storage_encrypted} is enabled, the Amazon Web Services KMS key \
         identifier for the encrypted DB cluster.\n\n\
        \ The Amazon Web Services KMS key identifier is the key ARN, key ID, alias ARN, or alias \
         name for the KMS key."]
  storage_encryption_type : storage_encryption_type option;
      [@ocaml.doc
        "The type of encryption used to protect data at rest in the DB cluster. Possible values:\n\n\
        \ \n\
         {ul {- [none] - The DB cluster is not encrypted.} {- [sse-rds] - The DB cluster is \
         encrypted using an Amazon Web Services owned KMS key.} {- [sse-kms] - The DB cluster is \
         encrypted using a customer managed KMS key or Amazon Web Services managed KMS key.}}"]
  storage_encrypted : boolean_ option; [@ocaml.doc "Indicates whether the DB cluster is encrypted."]
  hosted_zone_id : string_ option;
      [@ocaml.doc "The ID that Amazon Route 53 assigns when you create a hosted zone."]
  vpc_security_groups : vpc_security_group_membership_list option;
      [@ocaml.doc "The list of VPC security groups that the DB cluster belongs to."]
  db_cluster_members : db_cluster_member_list option;
      [@ocaml.doc "The list of DB instances that make up the DB cluster."]
  status_infos : db_cluster_status_info_list option; [@ocaml.doc "Reserved for future use."]
  read_replica_identifiers : read_replica_identifier_list option;
      [@ocaml.doc
        "Contains one or more identifiers of the read replicas associated with this DB cluster."]
  replication_source_identifier : string_ option;
      [@ocaml.doc "The identifier of the source DB cluster if this DB cluster is a read replica."]
  upgrade_rollout_order : upgrade_rollout_order option;
      [@ocaml.doc
        "This data type represents the order in which the clusters are upgraded.\n\n\
        \ \n\
         {ul {- \\[first\\] - Typically used for development or testing environments.} {- \
         \\[second\\] - Default order for resources not specifically configured.} {- \\[last\\] - \
         Usually reserved for production environments.}}"]
  preferred_maintenance_window : string_ option;
      [@ocaml.doc
        "The weekly time range during which system maintenance can occur, in Universal Coordinated \
         Time (UTC)."]
  preferred_backup_window : string_ option;
      [@ocaml.doc
        "The daily time range during which automated backups are created if automated backups are \
         enabled, as determined by the {!type-db_cluster.backup_retention_period}."]
  db_cluster_option_group_memberships : db_cluster_option_group_memberships option;
      [@ocaml.doc "The list of option group memberships for this DB cluster."]
  master_username : string_ option; [@ocaml.doc "The master username for the DB cluster."]
  port : integer_optional option; [@ocaml.doc "The port that the database engine is listening on."]
  latest_restorable_time : t_stamp option;
      [@ocaml.doc "The latest time to which a database can be restored with point-in-time restore."]
  engine_version : string_ option; [@ocaml.doc "The version of the database engine."]
  engine : string_ option; [@ocaml.doc "The database engine used for this DB cluster."]
  multi_a_z : boolean_optional option;
      [@ocaml.doc "Indicates whether the DB cluster has instances in multiple Availability Zones."]
  custom_endpoints : string_list option;
      [@ocaml.doc "The custom endpoints associated with the DB cluster."]
  reader_endpoint : string_ option;
      [@ocaml.doc
        "The reader endpoint for the DB cluster. The reader endpoint for a DB cluster \
         load-balances connections across the Aurora Replicas that are available in a DB cluster. \
         As clients request new connections to the reader endpoint, Aurora distributes the \
         connection requests among the Aurora Replicas in the DB cluster. This functionality can \
         help balance your read workload across multiple Aurora Replicas in your DB cluster.\n\n\
        \ If a failover occurs, and the Aurora Replica that you are connected to is promoted to be \
         the primary instance, your connection is dropped. To continue sending your read workload \
         to other Aurora Replicas in the cluster, you can then reconnect to the reader endpoint."]
  endpoint : string_ option;
      [@ocaml.doc "The connection endpoint for the primary instance of the DB cluster."]
  earliest_restorable_time : t_stamp option;
      [@ocaml.doc
        "The earliest time to which a database can be restored with point-in-time restore."]
  percent_progress : string_ option; [@ocaml.doc "The progress of the operation as a percentage."]
  status : string_ option; [@ocaml.doc "The current state of this DB cluster."]
  db_subnet_group : string_ option;
      [@ocaml.doc
        "Information about the subnet group associated with the DB cluster, including the name, \
         description, and subnets in the subnet group."]
  db_cluster_parameter_group : string_ option;
      [@ocaml.doc "The name of the DB cluster parameter group for the DB cluster."]
  db_cluster_identifier : string_ option;
      [@ocaml.doc
        "The user-supplied identifier for the DB cluster. This identifier is the unique key that \
         identifies a DB cluster."]
  database_name : string_ option;
      [@ocaml.doc
        "The name of the initial database that was specified for the DB cluster when it was \
         created, if one was provided. This same name is returned for the life of the DB cluster."]
  character_set_name : string_ option;
      [@ocaml.doc
        "If present, specifies the name of the character set that this cluster is associated with."]
  backup_retention_period : integer_optional option;
      [@ocaml.doc "The number of days for which automatic DB snapshots are retained."]
  availability_zones : availability_zones option;
      [@ocaml.doc
        "The list of Availability Zones (AZs) where instances in the DB cluster can be created."]
  allocated_storage : integer_optional option;
      [@ocaml.doc
        "{!type-db_cluster.allocated_storage} specifies the allocated storage size in gibibytes \
         (GiB). For Aurora, {!type-db_cluster.allocated_storage} can vary because Aurora DB \
         cluster storage size adjusts as needed."]
}
[@@ocaml.doc
  "Contains the details of an Amazon Aurora DB cluster or Multi-AZ DB cluster. \n\n\
  \ For an Amazon Aurora DB cluster, this data type is used as a response element in the \
   operations [CreateDBCluster], [DeleteDBCluster], [DescribeDBClusters], [FailoverDBCluster], \
   [ModifyDBCluster], [PromoteReadReplicaDBCluster], [RestoreDBClusterFromS3], \
   [RestoreDBClusterFromSnapshot], [RestoreDBClusterToPointInTime], [StartDBCluster], and \
   [StopDBCluster].\n\n\
  \ For a Multi-AZ DB cluster, this data type is used as a response element in the operations \
   [CreateDBCluster], [DeleteDBCluster], [DescribeDBClusters], [FailoverDBCluster], \
   [ModifyDBCluster], [RebootDBCluster], [RestoreDBClusterFromSnapshot], and \
   [RestoreDBClusterToPointInTime].\n\n\
  \ For more information on Amazon Aurora DB clusters, see {{: \
   https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/CHAP_AuroraOverview.html } What is \
   Amazon Aurora?} in the {i Amazon Aurora User Guide.} \n\n\
  \ For more information on Multi-AZ DB clusters, see {{: \
   https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/multi-az-db-clusters-concepts.html } \
   Multi-AZ deployments with two readable standby DB instances} in the {i Amazon RDS User Guide.}"]

type nonrec stop_db_cluster_result = { db_cluster : db_cluster option [@ocaml.doc ""] }
[@@ocaml.doc ""]

type nonrec stop_db_cluster_message = {
  db_cluster_identifier : string_;
      [@ocaml.doc
        "The DB cluster identifier of the Amazon Aurora DB cluster to be stopped. This parameter \
         is stored as a lowercase string."]
}
[@@ocaml.doc ""]

type nonrec invalid_db_shard_group_state_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The DB shard group must be in the available state."]

type nonrec stop_activity_stream_response = {
  status : activity_stream_status option; [@ocaml.doc "The status of the database activity stream."]
  kinesis_stream_name : string_ option;
      [@ocaml.doc
        "The name of the Amazon Kinesis data stream used for the database activity stream."]
  kms_key_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services KMS key identifier used for encrypting messages in the database \
         activity stream.\n\n\
        \ The Amazon Web Services KMS key identifier is the key ARN, key ID, alias ARN, or alias \
         name for the KMS key."]
}
[@@ocaml.doc ""]

type nonrec stop_activity_stream_request = {
  apply_immediately : boolean_optional option;
      [@ocaml.doc
        "Specifies whether or not the database activity stream is to stop as soon as possible, \
         regardless of the maintenance window for the database."]
  resource_arn : string_;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the DB cluster for the database activity stream. For \
         example, [arn:aws:rds:us-east-1:12345667890:cluster:das-cluster]."]
}
[@@ocaml.doc ""]

type nonrec resource_not_found_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The specified resource ID was not found."]

type nonrec start_export_task_message = {
  export_only : string_list option;
      [@ocaml.doc
        "The data to be exported from the snapshot or cluster. If this parameter isn't provided, \
         all of the data is exported.\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- [database] - Export all the data from a specified database.} {- [database.table] \
         {i table-name} - Export a table of the snapshot or cluster. This format is valid only for \
         RDS for MySQL, RDS for MariaDB, and Aurora MySQL.} {- [database.schema] {i schema-name} - \
         Export a database schema of the snapshot or cluster. This format is valid only for RDS \
         for PostgreSQL and Aurora PostgreSQL.} {- [database.schema.table] {i table-name} - Export \
         a table of the database schema. This format is valid only for RDS for PostgreSQL and \
         Aurora PostgreSQL.}}"]
  s3_prefix : string_ option;
      [@ocaml.doc
        "The Amazon S3 bucket prefix to use as the file name and path of the exported data."]
  kms_key_id : string_;
      [@ocaml.doc
        "The ID of the Amazon Web Services KMS key to use to encrypt the data exported to Amazon \
         S3. The Amazon Web Services KMS key identifier is the key ARN, key ID, alias ARN, or \
         alias name for the KMS key. The caller of this operation must be authorized to run the \
         following operations. These can be set in the Amazon Web Services KMS key policy:\n\n\
        \ \n\
         {ul {- kms:CreateGrant} {- kms:DescribeKey}}"]
  iam_role_arn : string_;
      [@ocaml.doc
        "The name of the IAM role to use for writing to the Amazon S3 bucket when exporting a \
         snapshot or cluster.\n\n\
        \ In the IAM policy attached to your IAM role, include the following required actions to \
         allow the transfer of files from Amazon RDS or Amazon Aurora to an S3 bucket:\n\n\
        \ \n\
         {ul {- s3:PutObject*} {- s3:GetObject*} {- s3:ListBucket} {- s3:DeleteObject*} {- \
         s3:GetBucketLocation}}\n\
        \ In the policy, include the resources to identify the S3 bucket and objects in the \
         bucket. The following list of resources shows the Amazon Resource Name (ARN) format for \
         accessing S3:\n\n\
        \ \n\
         {ul {- [arn:aws:s3:::your-s3-bucket ]} {- [arn:aws:s3:::your-s3-bucket/*]}}"]
  s3_bucket_name : string_;
      [@ocaml.doc "The name of the Amazon S3 bucket to export the snapshot or cluster data to."]
  source_arn : string_;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the snapshot or cluster to export to Amazon S3."]
  export_task_identifier : string_;
      [@ocaml.doc
        "A unique identifier for the export task. This ID isn't an identifier for the Amazon S3 \
         bucket where the data is to be exported."]
}
[@@ocaml.doc ""]

type nonrec kms_key_not_accessible_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "An error occurred accessing an Amazon Web Services KMS key."]

type nonrec invalid_s3_bucket_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "The specified Amazon S3 bucket name can't be found or Amazon RDS isn't authorized to access the \
   specified Amazon S3 bucket. Verify the {b SourceS3BucketName} and {b S3IngestionRoleArn} values \
   and try again."]

type nonrec invalid_export_source_state_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The state of the export snapshot is invalid for exporting to an Amazon S3 bucket."]

type nonrec invalid_export_only_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The export is invalid for exporting to an Amazon S3 bucket."]

type nonrec iam_role_not_found_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The IAM role is missing for exporting to an Amazon S3 bucket."]

type nonrec iam_role_missing_permissions_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The IAM role requires additional permissions to export to an Amazon S3 bucket."]

type nonrec export_task_already_exists_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "You can't start an export task that's already running."]

type nonrec db_snapshot_not_found_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "[DBSnapshotIdentifier] doesn't refer to an existing DB snapshot."]

type nonrec db_cluster_snapshot_not_found_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "[DBClusterSnapshotIdentifier] doesn't refer to an existing DB cluster snapshot."]

type nonrec export_source_type = CLUSTER [@ocaml.doc ""] | SNAPSHOT [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec export_task = {
  source_type : export_source_type option; [@ocaml.doc "The type of source for the export."]
  warning_message : string_ option;
      [@ocaml.doc "A warning about the snapshot or cluster export task."]
  failure_cause : string_ option; [@ocaml.doc "The reason the export failed, if it failed."]
  total_extracted_data_in_g_b : integer option;
      [@ocaml.doc "The total amount of data exported, in gigabytes."]
  percent_progress : integer option;
      [@ocaml.doc "The progress of the snapshot or cluster export task as a percentage."]
  status : string_ option;
      [@ocaml.doc
        "The progress status of the export task. The status can be one of the following:\n\n\
        \ \n\
         {ul {- [CANCELED]} {- [CANCELING]} {- [COMPLETE]} {- [FAILED]} {- [IN_PROGRESS]} {- \
         [STARTING]}}"]
  kms_key_id : string_ option;
      [@ocaml.doc
        "The key identifier of the Amazon Web Services KMS key that is used to encrypt the data \
         when it's exported to Amazon S3. The KMS key identifier is its key ARN, key ID, alias \
         ARN, or alias name. The IAM role used for the export must have encryption and decryption \
         permissions to use this KMS key."]
  iam_role_arn : string_ option;
      [@ocaml.doc
        "The name of the IAM role that is used to write to Amazon S3 when exporting a snapshot or \
         cluster."]
  s3_prefix : string_ option;
      [@ocaml.doc
        "The Amazon S3 bucket prefix that is the file name and path of the exported data."]
  s3_bucket : string_ option;
      [@ocaml.doc "The Amazon S3 bucket where the snapshot or cluster is exported to."]
  task_end_time : t_stamp option;
      [@ocaml.doc "The time when the snapshot or cluster export task ended."]
  task_start_time : t_stamp option;
      [@ocaml.doc "The time when the snapshot or cluster export task started."]
  snapshot_time : t_stamp option; [@ocaml.doc "The time when the snapshot was created."]
  export_only : string_list option;
      [@ocaml.doc
        "The data exported from the snapshot or cluster.\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- [database] - Export all the data from a specified database.} {- [database.table] \
         {i table-name} - Export a table of the snapshot or cluster. This format is valid only for \
         RDS for MySQL, RDS for MariaDB, and Aurora MySQL.} {- [database.schema] {i schema-name} - \
         Export a database schema of the snapshot or cluster. This format is valid only for RDS \
         for PostgreSQL and Aurora PostgreSQL.} {- [database.schema.table] {i table-name} - Export \
         a table of the database schema. This format is valid only for RDS for PostgreSQL and \
         Aurora PostgreSQL.}}"]
  source_arn : string_ option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the snapshot or cluster exported to Amazon S3."]
  export_task_identifier : string_ option;
      [@ocaml.doc
        "A unique identifier for the snapshot or cluster export task. This ID isn't an identifier \
         for the Amazon S3 bucket where the data is exported."]
}
[@@ocaml.doc
  "Contains the details of a snapshot or cluster export to Amazon S3.\n\n\
  \ This data type is used as a response element in the [DescribeExportTasks] operation."]

type nonrec start_db_instance_result = { db_instance : db_instance option [@ocaml.doc ""] }
[@@ocaml.doc ""]

type nonrec start_db_instance_message = {
  db_instance_identifier : string_; [@ocaml.doc "The user-supplied instance identifier."]
}
[@@ocaml.doc ""]

type nonrec start_db_instance_automated_backups_replication_result = {
  db_instance_automated_backup : db_instance_automated_backup option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec start_db_instance_automated_backups_replication_message = {
  tags : tag_list option;
      [@ocaml.doc "A list of tags to associate with the replicated automated backups."]
  pre_signed_url : sensitive_string option;
      [@ocaml.doc
        "In an Amazon Web Services GovCloud (US) Region, an URL that contains a Signature Version \
         4 signed request for the [StartDBInstanceAutomatedBackupsReplication] operation to call \
         in the Amazon Web Services Region of the source DB instance. The presigned URL must be a \
         valid request for the [StartDBInstanceAutomatedBackupsReplication] API operation that can \
         run in the Amazon Web Services Region that contains the source DB instance.\n\n\
        \ This setting applies only to Amazon Web Services GovCloud (US) Regions. It's ignored in \
         other Amazon Web Services Regions.\n\n\
        \ To learn how to generate a Signature Version 4 signed request, see {{: \
         https://docs.aws.amazon.com/AmazonS3/latest/API/sigv4-query-string-auth.html } \
         Authenticating Requests: Using Query Parameters (Amazon Web Services Signature Version \
         4)} and {{: https://docs.aws.amazon.com/general/latest/gr/signature-version-4.html } \
         Signature Version 4 Signing Process}.\n\n\
        \  If you are using an Amazon Web Services SDK tool or the CLI, you can specify \
         {!type-source_region} (or [--source-region] for the CLI) instead of specifying \
         {!type-start_db_instance_automated_backups_replication_message.pre_signed_url} manually. \
         Specifying {!type-source_region} autogenerates a presigned URL that is a valid request \
         for the operation that can run in the source Amazon Web Services Region."]
  kms_key_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services KMS key identifier for encryption of the replicated automated \
         backups. The KMS key ID is the Amazon Resource Name (ARN) for the KMS encryption key in \
         the destination Amazon Web Services Region, for example, \
         [arn:aws:kms:us-east-1:123456789012:key/AKIAIOSFODNN7EXAMPLE]."]
  backup_retention_period : integer_optional option;
      [@ocaml.doc "The retention period for the replicated automated backups."]
  source_db_instance_arn : string_;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the source DB instance for the replicated automated \
         backups, for example, [arn:aws:rds:us-west-2:123456789012:db:mydatabase]."]
}
[@@ocaml.doc ""]

type nonrec invalid_db_instance_automated_backup_state_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The automated backup is in an invalid state. For example, this automated backup is associated \
   with an active instance."]

type nonrec db_instance_automated_backup_quota_exceeded_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The quota for retained automated backups was exceeded. This prevents you from retaining any \
   additional automated backups. The retained automated backups quota is the same as your DB \
   instance quota."]

type nonrec invalid_vpc_network_state_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "The DB subnet group doesn't cover all Availability Zones after it's created because of users' \
   change."]

type nonrec invalid_subnet = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "The requested subnet is invalid, or multiple subnets were requested that are not all in a \
   common VPC."]

type nonrec insufficient_db_instance_capacity_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The specified DB instance class isn't available in the specified Availability Zone."]

type nonrec db_subnet_group_not_found_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "[DBSubnetGroupName] doesn't refer to an existing DB subnet group."]

type nonrec db_subnet_group_does_not_cover_enough_a_zs = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "Subnets in the DB subnet group should cover at least two Availability Zones unless there is \
   only one Availability Zone."]

type nonrec authorization_not_found_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "The specified CIDR IP range or Amazon EC2 security group might not be authorized for the \
   specified DB security group.\n\n\
  \ Or, RDS might not be authorized to perform necessary actions using IAM on your behalf."]

type nonrec start_db_cluster_result = { db_cluster : db_cluster option [@ocaml.doc ""] }
[@@ocaml.doc ""]

type nonrec start_db_cluster_message = {
  db_cluster_identifier : string_;
      [@ocaml.doc
        "The DB cluster identifier of the Amazon Aurora DB cluster to be started. This parameter \
         is stored as a lowercase string."]
}
[@@ocaml.doc ""]

type nonrec start_activity_stream_response = {
  apply_immediately : boolean_ option;
      [@ocaml.doc
        "Indicates whether or not the database activity stream will start as soon as possible, \
         regardless of the maintenance window for the database."]
  engine_native_audit_fields_included : boolean_optional option;
      [@ocaml.doc
        "Indicates whether engine-native audit fields are included in the database activity stream."]
  mode : activity_stream_mode option; [@ocaml.doc "The mode of the database activity stream."]
  status : activity_stream_status option; [@ocaml.doc "The status of the database activity stream."]
  kinesis_stream_name : string_ option;
      [@ocaml.doc
        "The name of the Amazon Kinesis data stream to be used for the database activity stream."]
  kms_key_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services KMS key identifier for encryption of messages in the database \
         activity stream."]
}
[@@ocaml.doc ""]

type nonrec start_activity_stream_request = {
  engine_native_audit_fields_included : boolean_optional option;
      [@ocaml.doc
        "Specifies whether the database activity stream includes engine-native audit fields. This \
         option applies to an Oracle or Microsoft SQL Server DB instance. By default, no \
         engine-native audit fields are included."]
  apply_immediately : boolean_optional option;
      [@ocaml.doc
        "Specifies whether or not the database activity stream is to start as soon as possible, \
         regardless of the maintenance window for the database."]
  kms_key_id : string_;
      [@ocaml.doc
        "The Amazon Web Services KMS key identifier for encrypting messages in the database \
         activity stream. The Amazon Web Services KMS key identifier is the key ARN, key ID, alias \
         ARN, or alias name for the KMS key."]
  mode : activity_stream_mode;
      [@ocaml.doc
        "Specifies the mode of the database activity stream. Database events such as a change or \
         access generate an activity stream event. The database session can handle these events \
         either synchronously or asynchronously."]
  resource_arn : string_;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the DB cluster, for example, \
         [arn:aws:rds:us-east-1:12345667890:cluster:das-cluster]."]
}
[@@ocaml.doc ""]

type nonrec source_type =
  | Zero_etl [@ocaml.doc ""]
  | Db_shard_group [@ocaml.doc ""]
  | Blue_green_deployment [@ocaml.doc ""]
  | Db_proxy [@ocaml.doc ""]
  | Custom_engine_version [@ocaml.doc ""]
  | Db_cluster_snapshot [@ocaml.doc ""]
  | Db_cluster [@ocaml.doc ""]
  | Db_snapshot [@ocaml.doc ""]
  | Db_security_group [@ocaml.doc ""]
  | Db_parameter_group [@ocaml.doc ""]
  | Db_instance [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec source_region = {
  supports_db_instance_automated_backups_replication : boolean_ option;
      [@ocaml.doc
        "Indicates whether the source Amazon Web Services Region supports replicating automated \
         backups to the current Amazon Web Services Region."]
  status : string_ option; [@ocaml.doc "The status of the source Amazon Web Services Region."]
  endpoint : string_ option;
      [@ocaml.doc "The endpoint for the source Amazon Web Services Region endpoint."]
  region_name : string_ option; [@ocaml.doc "The name of the source Amazon Web Services Region."]
}
[@@ocaml.doc
  "Contains an Amazon Web Services Region name as the result of a successful call to the \
   [DescribeSourceRegions] action."]

type nonrec source_region_list = source_region list [@@ocaml.doc ""]

type nonrec source_region_message = {
  source_regions : source_region_list option;
      [@ocaml.doc
        "A list of {!type-source_region} instances that contains each source Amazon Web Services \
         Region that the current Amazon Web Services Region can get a read replica or a DB \
         snapshot from."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by {!type-max_records}."]
}
[@@ocaml.doc
  "Contains the result of a successful invocation of the [DescribeSourceRegions] action."]

type nonrec source_not_found_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The requested source could not be found."]

type nonrec source_ids_list = string_ list [@@ocaml.doc ""]

type nonrec source_database_not_supported_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The source DB instance isn't supported for a blue/green deployment."]

type nonrec source_cluster_not_supported_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The source DB cluster isn't supported for a blue/green deployment."]

type nonrec source_arn = string [@@ocaml.doc ""]

type nonrec shared_snapshot_quota_exceeded_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "You have exceeded the maximum number of accounts that you can share a manual DB snapshot with."]

type nonrec serverless_v2_scaling_configuration = {
  seconds_until_auto_pause : integer_optional option;
      [@ocaml.doc
        "Specifies the number of seconds an Aurora Serverless v2 DB instance must be idle before \
         Aurora attempts to automatically pause it. \n\n\
        \ Specify a value between 300 seconds (five minutes) and 86,400 seconds (one day). The \
         default is 300 seconds."]
  max_capacity : double_optional option;
      [@ocaml.doc
        "The maximum number of Aurora capacity units (ACUs) for a DB instance in an Aurora \
         Serverless v2 cluster. You can specify ACU values in half-step increments, such as 32, \
         32.5, 33, and so on. The largest value that you can use is 256 for recent Aurora \
         versions, or 128 for older versions. You can check the attributes of your engine version \
         or platform version to determine the specific maximum capacity supported."]
  min_capacity : double_optional option;
      [@ocaml.doc
        "The minimum number of Aurora capacity units (ACUs) for a DB instance in an Aurora \
         Serverless v2 cluster. You can specify ACU values in half-step increments, such as 8, \
         8.5, 9, and so on. For Aurora versions that support the Aurora Serverless v2 auto-pause \
         feature, the smallest value that you can use is 0. For versions that don't support Aurora \
         Serverless v2 auto-pause, the smallest value that you can use is 0.5."]
}
[@@ocaml.doc
  "Contains the scaling configuration of an Aurora Serverless v2 DB cluster.\n\n\
  \ For more information, see {{: \
   https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/aurora-serverless-v2.html }Using \
   Amazon Aurora Serverless v2} in the {i Amazon Aurora User Guide}."]

type nonrec serverless_v2_features_support = {
  max_capacity : double_optional option;
      [@ocaml.doc
        "Specifies the upper Aurora Serverless v2 capacity limit for a particular engine version \
         or platform version. Depending on the engine version, the maximum capacity for an Aurora \
         Serverless v2 cluster might be [256] or [128]."]
  min_capacity : double_optional option;
      [@ocaml.doc
        "If the minimum capacity is 0 ACUs, the engine version or platform version supports the \
         automatic pause/resume feature of Aurora Serverless v2."]
}
[@@ocaml.doc
  "Specifies any Aurora Serverless v2 properties or limits that differ between Aurora engine \
   versions and platform versions. You can test the values of this attribute when deciding which \
   Aurora version to use in a new or upgraded DB cluster. You can also retrieve the version of an \
   existing DB cluster and check whether that version supports certain Aurora Serverless v2 \
   features before you attempt to use those features."]

type nonrec serverless_v2_platform_version_info = {
  is_default : boolean_ option;
      [@ocaml.doc
        "Indicates whether this platform version is the default version for the engine. The \
         default platform version is the version used for new DB clusters."]
  status : string_ option;
      [@ocaml.doc
        "The status of the serverless platform. Valid statuses are the following:\n\n\
        \ \n\
         {ul {- [enabled] - The platform version is in use.} {- [disabled] - The platform version \
         is not in use.}}"]
  serverless_v2_features_support : serverless_v2_features_support option;
      [@ocaml.doc
        "Specifies any Aurora Serverless v2 properties or limits that differ between Aurora \
         Serverless v2 platform versions. You can retrieve the platform version of an existing DB \
         cluster and check whether that version supports certain Aurora Serverless v2 features \
         before you attempt to use those features."]
  engine : string_ option; [@ocaml.doc "The name of the database engine."]
  serverless_v2_platform_version_description : string_ option;
      [@ocaml.doc "The description of the serverless platform."]
  serverless_v2_platform_version : string_ option;
      [@ocaml.doc "The version number of the serverless platform."]
}
[@@ocaml.doc
  "This data type is used as a response element in the action \
   [DescribeServerlessV2PlatformVersions]."]

type nonrec serverless_v2_platform_version_list = serverless_v2_platform_version_info list
[@@ocaml.doc ""]

type nonrec serverless_v2_platform_versions_message = {
  serverless_v2_platform_versions : serverless_v2_platform_version_list option;
      [@ocaml.doc "A list of {!type-serverless_v2_platform_version_info} elements."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by {!type-max_records}."]
}
[@@ocaml.doc
  "Contains the result of a successful invocation of the [DescribeServerlessV2PlatformVersions] \
   action."]

type nonrec scaling_configuration = {
  seconds_before_timeout : integer_optional option;
      [@ocaml.doc
        "The amount of time, in seconds, that Aurora Serverless v1 tries to find a scaling point \
         to perform seamless scaling before enforcing the timeout action. The default is 300.\n\n\
        \ Specify a value between 60 and 600 seconds."]
  timeout_action : string_ option;
      [@ocaml.doc
        "The action to take when the timeout is reached, either [ForceApplyCapacityChange] or \
         [RollbackCapacityChange].\n\n\
        \  [ForceApplyCapacityChange] sets the capacity to the specified value as soon as \
         possible.\n\n\
        \  [RollbackCapacityChange], the default, ignores the capacity change if a scaling point \
         isn't found in the timeout period.\n\n\
        \  If you specify [ForceApplyCapacityChange], connections that prevent Aurora Serverless \
         v1 from finding a scaling point might be dropped.\n\n\
        \  For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/aurora-serverless.how-it-works.html#aurora-serverless.how-it-works.auto-scaling \
         } Autoscaling for Aurora Serverless v1} in the {i Amazon Aurora User Guide}."]
  seconds_until_auto_pause : integer_optional option;
      [@ocaml.doc
        "The time, in seconds, before an Aurora DB cluster in [serverless] mode is paused.\n\n\
        \ Specify a value between 300 and 86,400 seconds."]
  auto_pause : boolean_optional option;
      [@ocaml.doc
        "Indicates whether to allow or disallow automatic pause for an Aurora DB cluster in \
         [serverless] DB engine mode. A DB cluster can be paused only when it's idle (it has no \
         connections).\n\n\
        \  If a DB cluster is paused for more than seven days, the DB cluster might be backed up \
         with a snapshot. In this case, the DB cluster is restored when there is a request to \
         connect to it."]
  max_capacity : integer_optional option;
      [@ocaml.doc
        "The maximum capacity for an Aurora DB cluster in [serverless] DB engine mode.\n\n\
        \ For Aurora MySQL, valid capacity values are [1], [2], [4], [8], [16], [32], [64], [128], \
         and [256].\n\n\
        \ For Aurora PostgreSQL, valid capacity values are [2], [4], [8], [16], [32], [64], [192], \
         and [384].\n\n\
        \ The maximum capacity must be greater than or equal to the minimum capacity."]
  min_capacity : integer_optional option;
      [@ocaml.doc
        "The minimum capacity for an Aurora DB cluster in [serverless] DB engine mode.\n\n\
        \ For Aurora MySQL, valid capacity values are [1], [2], [4], [8], [16], [32], [64], [128], \
         and [256].\n\n\
        \ For Aurora PostgreSQL, valid capacity values are [2], [4], [8], [16], [32], [64], [192], \
         and [384].\n\n\
        \ The minimum capacity must be less than or equal to the maximum capacity."]
}
[@@ocaml.doc
  "Contains the scaling configuration of an Aurora Serverless v1 DB cluster.\n\n\
  \ For more information, see {{: \
   https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/aurora-serverless.html }Using \
   Amazon Aurora Serverless v1} in the {i Amazon Aurora User Guide}."]

type nonrec scalar_reference_details = {
  value : double option; [@ocaml.doc "The value of a scalar reference."]
}
[@@ocaml.doc "The metric reference details when the reference is a scalar."]

type nonrec sns_topic_arn_not_found_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The SNS topic ARN does not exist."]

type nonrec sns_no_authorization_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "You do not have permission to publish to the SNS topic ARN."]

type nonrec sns_invalid_topic_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "SNS has responded that there is a problem with the SNS topic specified."]

type nonrec ec2_security_group = {
  ec2_security_group_owner_id : string_ option;
      [@ocaml.doc
        "Specifies the Amazon Web Services ID of the owner of the EC2 security group specified in \
         the {!type-ec2_security_group.ec2_security_group_name} field."]
  ec2_security_group_id : string_ option; [@ocaml.doc "Specifies the id of the EC2 security group."]
  ec2_security_group_name : string_ option;
      [@ocaml.doc "Specifies the name of the EC2 security group."]
  status : string_ option;
      [@ocaml.doc
        "Provides the status of the EC2 security group. Status can be \"authorizing\", \
         \"authorized\", \"revoking\", and \"revoked\"."]
}
[@@ocaml.doc
  "This data type is used as a response element in the following actions:\n\n\
  \ \n\
   {ul {- [AuthorizeDBSecurityGroupIngress]} {- [DescribeDBSecurityGroups]} {- \
   [RevokeDBSecurityGroupIngress]}}"]

type nonrec ec2_security_group_list = ec2_security_group list [@@ocaml.doc ""]

type nonrec ip_range = {
  cidri_p : string_ option; [@ocaml.doc "The IP range."]
  status : string_ option;
      [@ocaml.doc
        "The status of the IP range. Status can be \"authorizing\", \"authorized\", \"revoking\", \
         and \"revoked\"."]
}
[@@ocaml.doc
  "This data type is used as a response element in the [DescribeDBSecurityGroups] action."]

type nonrec ip_range_list = ip_range list [@@ocaml.doc ""]

type nonrec db_security_group = {
  db_security_group_arn : string_ option;
      [@ocaml.doc "The Amazon Resource Name (ARN) for the DB security group."]
  ip_ranges : ip_range_list option; [@ocaml.doc "Contains a list of {!type-ip_range} elements."]
  ec2_security_groups : ec2_security_group_list option;
      [@ocaml.doc "Contains a list of {!type-ec2_security_group} elements."]
  vpc_id : string_ option; [@ocaml.doc "Provides the VpcId of the DB security group."]
  db_security_group_description : string_ option;
      [@ocaml.doc "Provides the description of the DB security group."]
  db_security_group_name : string_ option;
      [@ocaml.doc "Specifies the name of the DB security group."]
  owner_id : string_ option;
      [@ocaml.doc
        "Provides the Amazon Web Services ID of the owner of a specific DB security group."]
}
[@@ocaml.doc
  "Contains the details for an Amazon RDS DB security group.\n\n\
  \ This data type is used as a response element in the [DescribeDBSecurityGroups] action."]

type nonrec revoke_db_security_group_ingress_result = {
  db_security_group : db_security_group option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec revoke_db_security_group_ingress_message = {
  ec2_security_group_owner_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services account number of the owner of the EC2 security group specified \
         in the {!type-revoke_db_security_group_ingress_message.ec2_security_group_name} \
         parameter. The Amazon Web Services access key ID isn't an acceptable value. For VPC DB \
         security groups, {!type-revoke_db_security_group_ingress_message.ec2_security_group_id} \
         must be provided. Otherwise, EC2SecurityGroupOwnerId and either \
         {!type-revoke_db_security_group_ingress_message.ec2_security_group_name} or \
         {!type-revoke_db_security_group_ingress_message.ec2_security_group_id} must be provided."]
  ec2_security_group_id : string_ option;
      [@ocaml.doc
        "The id of the EC2 security group to revoke access from. For VPC DB security groups, \
         {!type-revoke_db_security_group_ingress_message.ec2_security_group_id} must be provided. \
         Otherwise, EC2SecurityGroupOwnerId and either \
         {!type-revoke_db_security_group_ingress_message.ec2_security_group_name} or \
         {!type-revoke_db_security_group_ingress_message.ec2_security_group_id} must be provided."]
  ec2_security_group_name : string_ option;
      [@ocaml.doc
        "The name of the EC2 security group to revoke access from. For VPC DB security groups, \
         {!type-revoke_db_security_group_ingress_message.ec2_security_group_id} must be provided. \
         Otherwise, EC2SecurityGroupOwnerId and either \
         {!type-revoke_db_security_group_ingress_message.ec2_security_group_name} or \
         {!type-revoke_db_security_group_ingress_message.ec2_security_group_id} must be provided."]
  cidri_p : string_ option;
      [@ocaml.doc
        "The IP range to revoke access from. Must be a valid CIDR range. If \
         {!type-revoke_db_security_group_ingress_message.cidri_p} is specified, \
         {!type-revoke_db_security_group_ingress_message.ec2_security_group_name}, \
         {!type-revoke_db_security_group_ingress_message.ec2_security_group_id} and \
         {!type-revoke_db_security_group_ingress_message.ec2_security_group_owner_id} can't be \
         provided."]
  db_security_group_name : string_;
      [@ocaml.doc "The name of the DB security group to revoke ingress from."]
}
[@@ocaml.doc ""]

type nonrec invalid_db_security_group_state_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The state of the DB security group doesn't allow deletion."]

type nonrec db_security_group_not_found_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "[DBSecurityGroupName] doesn't refer to an existing DB security group."]

type nonrec restore_db_instance_to_point_in_time_result = {
  db_instance : db_instance option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec restore_db_instance_to_point_in_time_message = {
  master_user_secret_kms_key_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services KMS key identifier to encrypt a secret that is automatically \
         generated and managed in Amazon Web Services Secrets Manager.\n\n\
        \ This setting is valid only if the master user password is managed by RDS in Amazon Web \
         Services Secrets Manager for the DB instance.\n\n\
        \ The Amazon Web Services KMS key identifier is the key ARN, key ID, alias ARN, or alias \
         name for the KMS key. To use a KMS key in a different Amazon Web Services account, \
         specify the key ARN or alias ARN.\n\n\
        \ If you don't specify \
         {!type-restore_db_instance_to_point_in_time_message.master_user_secret_kms_key_id}, then \
         the [aws/secretsmanager] KMS key is used to encrypt the secret. If the secret is in a \
         different Amazon Web Services account, then you can't use the [aws/secretsmanager] KMS \
         key to encrypt the secret, and you must use a customer managed KMS key.\n\n\
        \ There is a default KMS key for your Amazon Web Services account. Your Amazon Web \
         Services account has a different default KMS key for each Amazon Web Services Region."]
  manage_master_user_password : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to manage the master user password with Amazon Web Services Secrets \
         Manager in the restored DB instance.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/rds-secrets-manager.html }Password \
         management with Amazon Web Services Secrets Manager} in the {i Amazon RDS User Guide}.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Applies to RDS for Oracle only.}}"]
  tag_specifications : tag_specification_list option;
      [@ocaml.doc
        "Tags to assign to resources associated with the DB instance.\n\n\
        \ Valid Values: \n\n\
        \ \n\
         {ul {- [auto-backup] - The DB instance's automated backup.}}"]
  additional_storage_volumes : additional_storage_volumes_list option;
      [@ocaml.doc
        "A list of additional storage volumes to restore to the DB instance. You can restore up to \
         three additional storage volumes using the names [rdsdbdata2], [rdsdbdata3], and \
         [rdsdbdata4]. Additional storage volumes are supported for RDS for Oracle and RDS for SQL \
         Server DB instances only."]
  engine_lifecycle_support : string_ option;
      [@ocaml.doc
        "The life cycle type for this DB instance.\n\n\
        \  By default, this value is set to [open-source-rds-extended-support], which enrolls your \
         DB instance into Amazon RDS Extended Support. At the end of standard support, you can \
         avoid charges for Extended Support by setting the value to \
         [open-source-rds-extended-support-disabled]. In this case, RDS automatically upgrades \
         your restored DB instance to a higher engine version, if the major engine version is past \
         its end of standard support date.\n\n\
        \  You can use this setting to enroll your DB instance into Amazon RDS Extended Support. \
         With RDS Extended Support, you can run the selected major engine version on your DB \
         instance past the end of standard support for that engine version. For more information, \
         see {{: https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/extended-support.html \
         }Amazon RDS Extended Support with Amazon RDS} in the {i Amazon RDS User Guide}.\n\n\
        \ This setting applies only to RDS for MySQL and RDS for PostgreSQL. For Amazon Aurora DB \
         instances, the life cycle type is managed by the DB cluster.\n\n\
        \ Valid Values: [open-source-rds-extended-support | \
         open-source-rds-extended-support-disabled] \n\n\
        \ Default: [open-source-rds-extended-support]"]
  ca_certificate_identifier : string_ option;
      [@ocaml.doc
        "The CA certificate identifier to use for the DB instance's server certificate.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/UsingWithRDS.SSL.html }Using \
         SSL/TLS to encrypt a connection to a DB instance} in the {i Amazon RDS User Guide} and \
         {{: https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/UsingWithRDS.SSL.html } \
         Using SSL/TLS to encrypt a connection to a DB cluster} in the {i Amazon Aurora User \
         Guide}."]
  dedicated_log_volume : boolean_optional option;
      [@ocaml.doc "Specifies whether to enable a dedicated log volume (DLV) for the DB instance."]
  preferred_backup_window : string_ option;
      [@ocaml.doc
        "The daily time range during which automated backups are created if automated backups are \
         enabled, as determined by the \
         {!type-restore_db_instance_to_point_in_time_message.backup_retention_period} parameter. \
         Changing this parameter doesn't result in an outage and the change is asynchronously \
         applied as soon as possible. The default is a 30-minute window selected at random from an \
         8-hour block of time for each Amazon Web Services Region. For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_WorkingWithAutomatedBackups.html#USER_WorkingWithAutomatedBackups.BackupWindow \
         }Backup window} in the {i Amazon RDS User Guide}.\n\n\
        \ This setting doesn't apply to Amazon Aurora DB instances. The daily time range for \
         creating automated backups is managed by the DB cluster. For more information, see \
         [ModifyDBCluster].\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be in the format [hh24:mi-hh24:mi].} {- Must be in Universal Coordinated Time \
         (UTC).} {- Must not conflict with the preferred maintenance window.} {- Must be at least \
         30 minutes.}}"]
  backup_retention_period : integer_optional option;
      [@ocaml.doc
        "The number of days to retain automated backups. Setting this parameter to a positive \
         number enables backups. Setting this parameter to 0 disables automated backups.\n\n\
        \  Enabling and disabling backups can result in a brief I/O suspension that lasts from a \
         few seconds to a few minutes, depending on the size and class of your DB instance.\n\n\
        \  This setting doesn't apply to Amazon Aurora DB instances. The retention period for \
         automated backups is managed by the DB cluster. For more information, see \
         [ModifyDBCluster].\n\n\
        \ Default: Uses existing setting\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be a value from 0 to 35.} {- Can't be set to 0 if the DB instance is a source \
         to read replicas.} {- Can't be set to 0 for an RDS Custom for Oracle DB instance.}}"]
  allocated_storage : integer_optional option;
      [@ocaml.doc
        "The amount of storage (in gibibytes) to allocate initially for the DB instance. Follow \
         the allocation rules specified in [CreateDBInstance].\n\n\
        \ This setting isn't valid for RDS for SQL Server.\n\n\
        \  Be sure to allocate enough storage for your new DB instance so that the restore \
         operation can succeed. You can also allocate additional storage for future growth."]
  custom_iam_instance_profile : string_ option;
      [@ocaml.doc
        "The instance profile associated with the underlying Amazon EC2 instance of an RDS Custom \
         DB instance. The instance profile must meet the following requirements:\n\n\
        \ \n\
         {ul {- The profile must exist in your account.} {- The profile must have an IAM role that \
         Amazon EC2 has permissions to assume.} {- The instance profile name and the associated \
         IAM role name must start with the prefix [AWSRDSCustom].}}\n\
        \ For the list of permissions required for the IAM role, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/custom-setup-orcl.html#custom-setup-orcl.iam-vpc \
         } Configure IAM and your VPC} in the {i Amazon RDS User Guide}.\n\n\
        \ This setting is required for RDS Custom."]
  backup_target : string_ option;
      [@ocaml.doc
        "The location for storing automated backups and manual snapshots for the restored DB \
         instance.\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- [local] (Dedicated Local Zone)} {- [outposts] (Amazon Web Services Outposts)} {- \
         [region] (Amazon Web Services Region)}}\n\
        \ Default: [region] \n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/rds-on-outposts.html }Working with \
         Amazon RDS on Amazon Web Services Outposts} in the {i Amazon RDS User Guide}."]
  source_db_instance_automated_backups_arn : string_ option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the replicated automated backups from which to restore, \
         for example, \
         [arn:aws:rds:us-east-1:123456789012:auto-backup:ab-L2IJCEXJP7XQ7HOJ4SIEXAMPLE].\n\n\
        \ This setting doesn't apply to RDS Custom."]
  network_type : string_ option;
      [@ocaml.doc
        "The network type of the DB instance.\n\n\
        \ The network type is determined by the {!type-db_subnet_group} specified for the DB \
         instance. A {!type-db_subnet_group} can support only the IPv4 protocol or the IPv4 and \
         the IPv6 protocols ([DUAL]).\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_VPC.WorkingWithRDSInstanceinaVPC.html \
         } Working with a DB instance in a VPC} in the {i Amazon RDS User Guide.} \n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- [IPV4]} {- [DUAL]}}"]
  enable_customer_owned_ip : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to enable a customer-owned IP address (CoIP) for an RDS on Outposts DB \
         instance.\n\n\
        \ A {i CoIP} provides local or external connectivity to resources in your Outpost subnets \
         through your on-premises network. For some use cases, a CoIP can provide lower latency \
         for connections to the DB instance from outside of its virtual private cloud (VPC) on \
         your local network.\n\n\
        \ This setting doesn't apply to RDS Custom.\n\n\
        \ For more information about RDS on Outposts, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/rds-on-outposts.html }Working with \
         Amazon RDS on Amazon Web Services Outposts} in the {i Amazon RDS User Guide}.\n\n\
        \ For more information about CoIPs, see {{: \
         https://docs.aws.amazon.com/outposts/latest/userguide/routing.html#ip-addressing \
         }Customer-owned IP addresses} in the {i Amazon Web Services Outposts User Guide}."]
  max_allocated_storage : integer_optional option;
      [@ocaml.doc
        "The upper limit in gibibytes (GiB) to which Amazon RDS can automatically scale the \
         storage of the DB instance.\n\n\
        \ For more information about this setting, including limitations that apply to it, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_PIOPS.StorageTypes.html#USER_PIOPS.Autoscaling \
         } Managing capacity automatically with Amazon RDS storage autoscaling} in the {i Amazon \
         RDS User Guide}.\n\n\
        \ This setting doesn't apply to RDS Custom."]
  source_dbi_resource_id : string_ option;
      [@ocaml.doc "The resource ID of the source DB instance from which to restore."]
  deletion_protection : boolean_optional option;
      [@ocaml.doc
        "Specifies whether the DB instance has deletion protection enabled. The database can't be \
         deleted when deletion protection is enabled. By default, deletion protection isn't \
         enabled. For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_DeleteInstance.html } \
         Deleting a DB Instance}."]
  db_parameter_group_name : string_ option;
      [@ocaml.doc
        "The name of the DB parameter group to associate with this DB instance.\n\n\
        \ If you do not specify a value for \
         {!type-restore_db_instance_to_point_in_time_message.db_parameter_group_name}, then the \
         default {!type-db_parameter_group} for the specified DB engine is used.\n\n\
        \ This setting doesn't apply to RDS Custom.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If supplied, must match the name of an existing DB parameter group.} {- Must be 1 \
         to 255 letters, numbers, or hyphens.} {- First character must be a letter.} {- Can't end \
         with a hyphen or contain two consecutive hyphens.}}"]
  use_default_processor_features : boolean_optional option;
      [@ocaml.doc
        "Specifies whether the DB instance class of the DB instance uses its default processor \
         features.\n\n\
        \ This setting doesn't apply to RDS Custom."]
  processor_features : processor_feature_list option;
      [@ocaml.doc
        "The number of CPU cores and the number of threads per core for the DB instance class of \
         the DB instance.\n\n\
        \ This setting doesn't apply to RDS Custom."]
  enable_cloudwatch_logs_exports : log_type_list option;
      [@ocaml.doc
        "The list of logs that the restored DB instance is to export to CloudWatch Logs. The \
         values in the list depend on the DB engine being used. For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_LogAccess.html#USER_LogAccess.Procedural.UploadtoCloudWatch \
         }Publishing Database Logs to Amazon CloudWatch Logs} in the {i Amazon RDS User Guide}.\n\n\
        \ This setting doesn't apply to RDS Custom."]
  enable_iam_database_authentication : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to enable mapping of Amazon Web Services Identity and Access Management \
         (IAM) accounts to database accounts. By default, mapping isn't enabled.\n\n\
        \ This setting doesn't apply to RDS Custom.\n\n\
        \ For more information about IAM database authentication, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/UsingWithRDS.IAMDBAuth.html } IAM \
         Database Authentication for MySQL and PostgreSQL} in the {i Amazon RDS User Guide.}"]
  domain_dns_ips : string_list option;
      [@ocaml.doc
        "The IPv4 DNS IP addresses of your primary and secondary Active Directory domain \
         controllers.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Two IP addresses must be provided. If there isn't a secondary domain controller, \
         use the IP address of the primary domain controller for both entries in the list.}}\n\
        \ Example: [123.124.125.126,234.235.236.237]"]
  domain_auth_secret_arn : string_ option;
      [@ocaml.doc
        "The ARN for the Secrets Manager secret with the credentials for the user joining the \
         domain.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Can't be longer than 64 characters.}}\n\
        \ Example: \
         [arn:aws:secretsmanager:region:account-number:secret:myselfmanagedADtestsecret-123456]"]
  domain_ou : string_ option;
      [@ocaml.doc
        "The Active Directory organizational unit for your DB instance to join.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be in the distinguished name format.} {- Can't be longer than 64 characters.}}\n\
        \ Example: [OU=mymanagedADtestOU,DC=mymanagedADtest,DC=mymanagedAD,DC=mydomain]"]
  domain_fqdn : string_ option;
      [@ocaml.doc
        "The fully qualified domain name (FQDN) of an Active Directory domain.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Can't be longer than 64 characters.}}\n\
        \ Example: [mymanagedADtest.mymanagedAD.mydomain]"]
  domain_iam_role_name : string_ option;
      [@ocaml.doc
        "The name of the IAM role to use when making API calls to the Directory Service.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances."]
  domain : string_ option;
      [@ocaml.doc
        "The Active Directory directory ID to restore the DB instance in. Create the domain before \
         running this command. Currently, you can create only the MySQL, Microsoft SQL Server, \
         Oracle, and PostgreSQL DB instances in an Active Directory Domain.\n\n\
        \ This setting doesn't apply to RDS Custom.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/kerberos-authentication.html } \
         Kerberos Authentication} in the {i Amazon RDS User Guide}."]
  vpc_security_group_ids : vpc_security_group_id_list option;
      [@ocaml.doc
        "A list of EC2 VPC security groups to associate with this DB instance.\n\n\
        \ Default: The default EC2 VPC security group for the DB subnet group's VPC."]
  tde_credential_password : sensitive_string option;
      [@ocaml.doc
        "The password for the given ARN from the key store in order to access the device.\n\n\
        \ This setting doesn't apply to RDS Custom."]
  tde_credential_arn : string_ option;
      [@ocaml.doc
        "The ARN from the key store with which to associate the instance for TDE encryption.\n\n\
        \ This setting doesn't apply to RDS Custom."]
  storage_type : string_ option;
      [@ocaml.doc
        "The storage type to associate with the DB instance.\n\n\
        \ Valid Values: [gp2 | gp3 | io1 | io2 | standard] \n\n\
        \ Default: [io1], if the {!type-restore_db_instance_to_point_in_time_message.iops} \
         parameter is specified. Otherwise, [gp3].\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If you specify [io1], [io2], or [gp3], you must also include a value for the \
         {!type-restore_db_instance_to_point_in_time_message.iops} parameter.}}"]
  tags : tag_list option; [@ocaml.doc ""]
  copy_tags_to_snapshot : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to copy all tags from the restored DB instance to snapshots of the DB \
         instance. By default, tags are not copied."]
  option_group_name : string_ option;
      [@ocaml.doc
        "The name of the option group to use for the restored DB instance.\n\n\
        \ Permanent options, such as the TDE option for Oracle Advanced Security TDE, can't be \
         removed from an option group, and that option group can't be removed from a DB instance \
         after it is associated with a DB instance\n\n\
        \ This setting doesn't apply to RDS Custom."]
  storage_throughput : integer_optional option;
      [@ocaml.doc
        "The storage throughput value for the DB instance.\n\n\
        \ This setting doesn't apply to RDS Custom or Amazon Aurora."]
  iops : integer_optional option;
      [@ocaml.doc
        "The amount of Provisioned IOPS (input/output operations per second) to initially allocate \
         for the DB instance.\n\n\
        \ This setting doesn't apply to SQL Server.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be an integer greater than 1000.}}"]
  engine : string_ option;
      [@ocaml.doc
        "The database engine to use for the new instance.\n\n\
        \ This setting doesn't apply to RDS Custom.\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- [db2-ae]} {- [db2-ce]} {- [db2-se]} {- [mariadb]} {- [mysql]} {- [oracle-ee]} {- \
         [oracle-ee-cdb]} {- [oracle-se2]} {- [oracle-se2-cdb]} {- [postgres]} {- [sqlserver-ee]} \
         {- [sqlserver-se]} {- [sqlserver-ex]} {- [sqlserver-web]}}\n\
        \ Default: The same as source\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be compatible with the engine of the source.}}"]
  db_name : string_ option;
      [@ocaml.doc
        "The database name for the restored DB instance.\n\n\
        \ This parameter doesn't apply to the following DB instances:\n\n\
        \ \n\
         {ul {- RDS Custom} {- RDS for Db2} {- RDS for MariaDB} {- RDS for MySQL}}"]
  license_model : string_ option;
      [@ocaml.doc
        "The license model information for the restored DB instance.\n\n\
        \  License models for RDS for Db2 require additional configuration. The bring your own \
         license (BYOL) model requires a custom parameter group and an Amazon Web Services License \
         Manager self-managed license. The Db2 license through Amazon Web Services Marketplace \
         model requires an Amazon Web Services Marketplace subscription. For more information, see \
         {{: https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/db2-licensing.html }Amazon RDS \
         for Db2 licensing options} in the {i Amazon RDS User Guide}.\n\n\
        \  This setting doesn't apply to Amazon Aurora or RDS Custom DB instances.\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- RDS for Db2 - [bring-your-own-license | marketplace-license]} {- RDS for MariaDB - \
         [general-public-license]} {- RDS for Microsoft SQL Server - [license-included | \
         bring-your-own-media]} {- RDS for MySQL - [general-public-license]} {- RDS for Oracle - \
         [bring-your-own-license | license-included]} {- RDS for PostgreSQL - \
         [postgresql-license]}}\n\
        \ Default: Same as the source."]
  auto_minor_version_upgrade : boolean_optional option;
      [@ocaml.doc
        "Specifies whether minor version upgrades are applied automatically to the DB instance \
         during the maintenance window.\n\n\
        \ This setting doesn't apply to RDS Custom.\n\n\
        \ For more information about automatic minor version upgrades, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_UpgradeDBInstance.Upgrading.html#USER_UpgradeDBInstance.Upgrading.AutoMinorVersionUpgrades \
         }Automatically upgrading the minor engine version}."]
  publicly_accessible : boolean_optional option;
      [@ocaml.doc
        "Specifies whether the DB instance is publicly accessible.\n\n\
        \ When the DB cluster is publicly accessible, its Domain Name System (DNS) endpoint \
         resolves to the private IP address from within the DB cluster's virtual private cloud \
         (VPC). It resolves to the public IP address from outside of the DB cluster's VPC. Access \
         to the DB cluster is ultimately controlled by the security group it uses. That public \
         access isn't permitted if the security group assigned to the DB cluster doesn't permit \
         it.\n\n\
        \ When the DB instance isn't publicly accessible, it is an internal DB instance with a DNS \
         name that resolves to a private IP address.\n\n\
        \ For more information, see [CreateDBInstance]."]
  multi_a_z : boolean_optional option;
      [@ocaml.doc
        "Secifies whether the DB instance is a Multi-AZ deployment.\n\n\
        \ This setting doesn't apply to RDS Custom.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- You can't specify the \
         {!type-restore_db_instance_to_point_in_time_message.availability_zone} parameter if the \
         DB instance is a Multi-AZ deployment.}}"]
  db_subnet_group_name : string_ option;
      [@ocaml.doc
        "The DB subnet group name to use for the new instance.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If supplied, must match the name of an existing DB subnet group.}}\n\
        \ Example: [mydbsubnetgroup]"]
  availability_zone : string_ option;
      [@ocaml.doc
        "The Availability Zone (AZ) where the DB instance will be created.\n\n\
        \ Default: A random, system-chosen Availability Zone.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- You can't specify the \
         {!type-restore_db_instance_to_point_in_time_message.availability_zone} parameter if the \
         DB instance is a Multi-AZ deployment.}}\n\
        \ Example: [us-east-1a]"]
  port : integer_optional option;
      [@ocaml.doc
        "The port number on which the database accepts connections.\n\n\
        \ Default: The same port as the original DB instance.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- The value must be [1150-65535].}}"]
  db_instance_class : string_ option;
      [@ocaml.doc
        "The compute and memory capacity of the Amazon RDS DB instance, for example db.m4.large. \
         Not all DB instance classes are available in all Amazon Web Services Regions, or for all \
         database engines. For the full list of DB instance classes, and availability for your \
         engine, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Concepts.DBInstanceClass.html }DB \
         Instance Class} in the {i Amazon RDS User Guide}.\n\n\
        \ Default: The same DB instance class as the original DB instance."]
  use_latest_restorable_time : boolean_ option;
      [@ocaml.doc
        "Specifies whether the DB instance is restored from the latest backup time. By default, \
         the DB instance isn't restored from the latest backup time.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Can't be specified if the \
         {!type-restore_db_instance_to_point_in_time_message.restore_time} parameter is \
         provided.}}"]
  restore_time : t_stamp option;
      [@ocaml.doc
        "The date and time to restore from.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be a time in Universal Coordinated Time (UTC) format.} {- Must be before the \
         latest restorable time for the DB instance.} {- Can't be specified if the \
         {!type-restore_db_instance_to_point_in_time_message.use_latest_restorable_time} parameter \
         is enabled.}}\n\
        \ Example: [2009-09-07T23:45:00Z]"]
  target_db_instance_identifier : string_;
      [@ocaml.doc
        "The name of the new DB instance to create.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must contain from 1 to 63 letters, numbers, or hyphens.} {- First character must \
         be a letter.} {- Can't end with a hyphen or contain two consecutive hyphens.}}"]
  source_db_instance_identifier : string_ option;
      [@ocaml.doc
        "The identifier of the source DB instance from which to restore.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match the identifier of an existing DB instance.}}"]
}
[@@ocaml.doc ""]

type nonrec provisioned_iops_not_available_in_az_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "Provisioned IOPS not available in the specified Availability Zone."]

type nonrec point_in_time_restore_not_enabled_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "[SourceDBInstanceIdentifier] refers to a DB instance with [BackupRetentionPeriod] equal to 0."]

type nonrec option_group_not_found_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The specified option group could not be found."]

type nonrec network_type_not_supported = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "The network type is invalid for the DB instance. Valid nework type values are [IPV4] and [DUAL]."]

type nonrec invalid_restore_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "Cannot restore from VPC backup to non-VPC DB instance."]

type nonrec instance_quota_exceeded_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The request would result in the user exceeding the allowed number of DB instances."]

type nonrec domain_not_found_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "[Domain] doesn't refer to an existing Active Directory domain."]

type nonrec db_parameter_group_not_found_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "[DBParameterGroupName] doesn't refer to an existing DB parameter group."]

type nonrec db_instance_automated_backup_not_found_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "No automated backup for this DB instance was found."]

type nonrec db_instance_already_exists_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The user already has a DB instance with the given identifier."]

type nonrec certificate_not_found_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "[CertificateIdentifier] doesn't refer to an existing certificate."]

type nonrec backup_policy_not_found_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc ""]

type nonrec restore_db_instance_from_s3_result = {
  db_instance : db_instance option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec db_security_group_name_list = string_ list [@@ocaml.doc ""]

type nonrec restore_db_instance_from_s3_message = {
  tag_specifications : tag_specification_list option;
      [@ocaml.doc
        "Tags to assign to resources associated with the DB instance.\n\n\
        \ Valid Values: \n\n\
        \ \n\
         {ul {- [auto-backup] - The DB instance's automated backup.}}"]
  additional_storage_volumes : additional_storage_volumes_list option;
      [@ocaml.doc
        "A list of additional storage volumes to modify or delete for the DB instance. You can \
         modify or delete up to three additional storage volumes using the names [rdsdbdata2], \
         [rdsdbdata3], and [rdsdbdata4]. Additional storage volumes are supported for RDS for \
         Oracle and RDS for SQL Server DB instances only."]
  engine_lifecycle_support : string_ option;
      [@ocaml.doc
        "The life cycle type for this DB instance.\n\n\
        \  By default, this value is set to [open-source-rds-extended-support], which enrolls your \
         DB instance into Amazon RDS Extended Support. At the end of standard support, you can \
         avoid charges for Extended Support by setting the value to \
         [open-source-rds-extended-support-disabled]. In this case, RDS automatically upgrades \
         your restored DB instance to a higher engine version, if the major engine version is past \
         its end of standard support date.\n\n\
        \  You can use this setting to enroll your DB instance into Amazon RDS Extended Support. \
         With RDS Extended Support, you can run the selected major engine version on your DB \
         instance past the end of standard support for that engine version. For more information, \
         see {{: https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/extended-support.html \
         }Amazon RDS Extended Support Amazon RDS} in the {i Amazon RDS User Guide}.\n\n\
        \ This setting applies only to RDS for MySQL and RDS for PostgreSQL. For Amazon Aurora DB \
         instances, the life cycle type is managed by the DB cluster.\n\n\
        \ Valid Values: [open-source-rds-extended-support | \
         open-source-rds-extended-support-disabled] \n\n\
        \ Default: [open-source-rds-extended-support]"]
  ca_certificate_identifier : string_ option;
      [@ocaml.doc
        "The CA certificate identifier to use for the DB instance's server certificate.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/UsingWithRDS.SSL.html }Using \
         SSL/TLS to encrypt a connection to a DB instance} in the {i Amazon RDS User Guide} and \
         {{: https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/UsingWithRDS.SSL.html } \
         Using SSL/TLS to encrypt a connection to a DB cluster} in the {i Amazon Aurora User \
         Guide}."]
  dedicated_log_volume : boolean_optional option;
      [@ocaml.doc "Specifies whether to enable a dedicated log volume (DLV) for the DB instance."]
  master_user_secret_kms_key_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services KMS key identifier to encrypt a secret that is automatically \
         generated and managed in Amazon Web Services Secrets Manager.\n\n\
        \ This setting is valid only if the master user password is managed by RDS in Amazon Web \
         Services Secrets Manager for the DB instance.\n\n\
        \ The Amazon Web Services KMS key identifier is the key ARN, key ID, alias ARN, or alias \
         name for the KMS key. To use a KMS key in a different Amazon Web Services account, \
         specify the key ARN or alias ARN.\n\n\
        \ If you don't specify \
         {!type-restore_db_instance_from_s3_message.master_user_secret_kms_key_id}, then the \
         [aws/secretsmanager] KMS key is used to encrypt the secret. If the secret is in a \
         different Amazon Web Services account, then you can't use the [aws/secretsmanager] KMS \
         key to encrypt the secret, and you must use a customer managed KMS key.\n\n\
        \ There is a default KMS key for your Amazon Web Services account. Your Amazon Web \
         Services account has a different default KMS key for each Amazon Web Services Region."]
  manage_master_user_password : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to manage the master user password with Amazon Web Services Secrets \
         Manager.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/rds-secrets-manager.html }Password \
         management with Amazon Web Services Secrets Manager} in the {i Amazon RDS User Guide.} \n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Can't manage the master user password with Amazon Web Services Secrets Manager if \
         {!type-restore_db_instance_from_s3_message.master_user_password} is specified.}}"]
  network_type : string_ option;
      [@ocaml.doc
        "The network type of the DB instance.\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- [IPV4]} {- [DUAL]}}\n\
        \ The network type is determined by the {!type-db_subnet_group} specified for the DB \
         instance. A {!type-db_subnet_group} can support only the IPv4 protocol or the IPv4 and \
         the IPv6 protocols ([DUAL]).\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_VPC.WorkingWithRDSInstanceinaVPC.html \
         } Working with a DB instance in a VPC} in the {i Amazon RDS User Guide.}"]
  max_allocated_storage : integer_optional option;
      [@ocaml.doc
        "The upper limit in gibibytes (GiB) to which Amazon RDS can automatically scale the \
         storage of the DB instance.\n\n\
        \ For more information about this setting, including limitations that apply to it, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_PIOPS.StorageTypes.html#USER_PIOPS.Autoscaling \
         } Managing capacity automatically with Amazon RDS storage autoscaling} in the {i Amazon \
         RDS User Guide}."]
  deletion_protection : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to enable deletion protection for the DB instance. The database can't \
         be deleted when deletion protection is enabled. By default, deletion protection isn't \
         enabled. For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_DeleteInstance.html } \
         Deleting a DB Instance}."]
  use_default_processor_features : boolean_optional option;
      [@ocaml.doc
        "Specifies whether the DB instance class of the DB instance uses its default processor \
         features."]
  processor_features : processor_feature_list option;
      [@ocaml.doc
        "The number of CPU cores and the number of threads per core for the DB instance class of \
         the DB instance."]
  enable_cloudwatch_logs_exports : log_type_list option;
      [@ocaml.doc
        "The list of logs that the restored DB instance is to export to CloudWatch Logs. The \
         values in the list depend on the DB engine being used. For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_LogAccess.html#USER_LogAccess.Procedural.UploadtoCloudWatch \
         }Publishing Database Logs to Amazon CloudWatch Logs} in the {i Amazon RDS User Guide}."]
  performance_insights_retention_period : integer_optional option;
      [@ocaml.doc
        "The number of days to retain Performance Insights data. The default is 7 days. The \
         following values are valid:\n\n\
        \ \n\
         {ul {- 7} {- {i month} * 31, where {i month} is a number of months from 1-23} {- 731}}\n\
        \ For example, the following values are valid:\n\n\
        \ \n\
         {ul {- 93 (3 months * 31)} {- 341 (11 months * 31)} {- 589 (19 months * 31)} {- 731}}\n\
        \ If you specify a retention period such as 94, which isn't a valid value, RDS issues an \
         error."]
  performance_insights_kms_key_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services KMS key identifier for encryption of Performance Insights data.\n\n\
        \ The Amazon Web Services KMS key identifier is the key ARN, key ID, alias ARN, or alias \
         name for the KMS key.\n\n\
        \ If you do not specify a value for \
         {!type-restore_db_instance_from_s3_message.performance_insights_kms_key_id}, then Amazon \
         RDS uses your default KMS key. There is a default KMS key for your Amazon Web Services \
         account. Your Amazon Web Services account has a different default KMS key for each Amazon \
         Web Services Region."]
  enable_performance_insights : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to enable Performance Insights for the DB instance.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_PerfInsights.html }Using \
         Amazon Performance Insights} in the {i Amazon RDS User Guide}."]
  database_insights_mode : database_insights_mode option;
      [@ocaml.doc
        "Specifies the mode of Database Insights to enable for the DB instance.\n\n\
        \  Aurora DB instances inherit this value from the DB cluster, so you can't change this \
         value."]
  s3_ingestion_role_arn : string_;
      [@ocaml.doc
        "An Amazon Web Services Identity and Access Management (IAM) role with a trust policy and \
         a permissions policy that allows Amazon RDS to access your Amazon S3 bucket. For \
         information about this role, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/MySQL.Procedural.Importing.html#MySQL.Procedural.Importing.Enabling.IAM \
         } Creating an IAM role manually} in the {i Amazon RDS User Guide.}"]
  s3_prefix : string_ option; [@ocaml.doc "The prefix of your Amazon S3 bucket."]
  s3_bucket_name : string_;
      [@ocaml.doc "The name of your Amazon S3 bucket that contains your database backup file."]
  source_engine_version : string_;
      [@ocaml.doc
        "The version of the database that the backup files were created from.\n\n\
        \ MySQL versions 5.6 and 5.7 are supported.\n\n\
        \ Example: [5.6.40]"]
  source_engine : string_;
      [@ocaml.doc "The name of the engine of your source database.\n\n Valid Values: [mysql]"]
  enable_iam_database_authentication : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to enable mapping of Amazon Web Services Identity and Access Management \
         (IAM) accounts to database accounts. By default, mapping isn't enabled.\n\n\
        \ For more information about IAM database authentication, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/UsingWithRDS.IAMDBAuth.html } IAM \
         Database Authentication for MySQL and PostgreSQL} in the {i Amazon RDS User Guide.}"]
  monitoring_role_arn : string_ option;
      [@ocaml.doc
        "The ARN for the IAM role that permits RDS to send enhanced monitoring metrics to Amazon \
         CloudWatch Logs. For example, [arn:aws:iam:123456789012:role/emaccess]. For information \
         on creating a monitoring role, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_Monitoring.OS.html#USER_Monitoring.OS.Enabling \
         }Setting Up and Enabling Enhanced Monitoring} in the {i Amazon RDS User Guide.} \n\n\
        \ If {!type-restore_db_instance_from_s3_message.monitoring_interval} is set to a value \
         other than 0, then you must supply a \
         {!type-restore_db_instance_from_s3_message.monitoring_role_arn} value."]
  monitoring_interval : integer_optional option;
      [@ocaml.doc
        "The interval, in seconds, between points when Enhanced Monitoring metrics are collected \
         for the DB instance. To disable collecting Enhanced Monitoring metrics, specify 0.\n\n\
        \ If {!type-restore_db_instance_from_s3_message.monitoring_role_arn} is specified, then \
         you must also set {!type-restore_db_instance_from_s3_message.monitoring_interval} to a \
         value other than 0.\n\n\
        \ Valid Values: 0, 1, 5, 10, 15, 30, 60\n\n\
        \ Default: [0]"]
  copy_tags_to_snapshot : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to copy all tags from the DB instance to snapshots of the DB instance. \
         By default, tags are not copied."]
  kms_key_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services KMS key identifier for an encrypted DB instance.\n\n\
        \ The Amazon Web Services KMS key identifier is the key ARN, key ID, alias ARN, or alias \
         name for the KMS key. To use a KMS key in a different Amazon Web Services account, \
         specify the key ARN or alias ARN.\n\n\
        \ If the {!type-restore_db_instance_from_s3_message.storage_encrypted} parameter is \
         enabled, and you do not specify a value for the \
         {!type-restore_db_instance_from_s3_message.kms_key_id} parameter, then Amazon RDS will \
         use your default KMS key. There is a default KMS key for your Amazon Web Services \
         account. Your Amazon Web Services account has a different default KMS key for each Amazon \
         Web Services Region."]
  storage_encrypted : boolean_optional option;
      [@ocaml.doc "Specifies whether the new DB instance is encrypted or not."]
  storage_type : string_ option;
      [@ocaml.doc
        "Specifies the storage type to be associated with the DB instance.\n\n\
        \ Valid Values: [gp2 | gp3 | io1 | io2 | standard] \n\n\
        \ If you specify [io1], [io2], or [gp3], you must also include a value for the \
         {!type-restore_db_instance_from_s3_message.iops} parameter.\n\n\
        \ Default: [io1] if the {!type-restore_db_instance_from_s3_message.iops} parameter is \
         specified; otherwise [gp2]"]
  tags : tag_list option;
      [@ocaml.doc
        "A list of tags to associate with this DB instance. For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_Tagging.html }Tagging Amazon \
         RDS Resources} in the {i Amazon RDS User Guide.}"]
  publicly_accessible : boolean_optional option;
      [@ocaml.doc
        "Specifies whether the DB instance is publicly accessible.\n\n\
        \ When the DB instance is publicly accessible, its Domain Name System (DNS) endpoint \
         resolves to the private IP address from within the DB instance's virtual private cloud \
         (VPC). It resolves to the public IP address from outside of the DB instance's VPC. Access \
         to the DB instance is ultimately controlled by the security group it uses. That public \
         access is not permitted if the security group assigned to the DB instance doesn't permit \
         it.\n\n\
        \ When the DB instance isn't publicly accessible, it is an internal DB instance with a DNS \
         name that resolves to a private IP address.\n\n\
        \ For more information, see [CreateDBInstance]."]
  option_group_name : string_ option;
      [@ocaml.doc
        "The name of the option group to associate with this DB instance. If this argument is \
         omitted, the default option group for the specified engine is used."]
  storage_throughput : integer_optional option;
      [@ocaml.doc
        "Specifies the storage throughput value for the DB instance.\n\n\
        \ This setting doesn't apply to RDS Custom or Amazon Aurora."]
  iops : integer_optional option;
      [@ocaml.doc
        "The amount of Provisioned IOPS (input/output operations per second) to allocate initially \
         for the DB instance. For information about valid IOPS values, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/CHAP_Storage.html#USER_PIOPS \
         }Amazon RDS Provisioned IOPS storage} in the {i Amazon RDS User Guide.}"]
  license_model : string_ option;
      [@ocaml.doc "The license model for this DB instance. Use [general-public-license]."]
  auto_minor_version_upgrade : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to automatically apply minor engine upgrades to the DB instance during \
         the maintenance window. By default, minor engine upgrades are not applied automatically.\n\n\
        \ For more information about automatic minor version upgrades, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_UpgradeDBInstance.Upgrading.html#USER_UpgradeDBInstance.Upgrading.AutoMinorVersionUpgrades \
         }Automatically upgrading the minor engine version}."]
  engine_version : string_ option;
      [@ocaml.doc
        "The version number of the database engine to use. Choose the latest minor version of your \
         database engine. For information about engine versions, see [CreateDBInstance], or call \
         [DescribeDBEngineVersions]."]
  multi_a_z : boolean_optional option;
      [@ocaml.doc
        "Specifies whether the DB instance is a Multi-AZ deployment. If the DB instance is a \
         Multi-AZ deployment, you can't set the \
         {!type-restore_db_instance_from_s3_message.availability_zone} parameter."]
  port : integer_optional option;
      [@ocaml.doc
        "The port number on which the database accepts connections.\n\n\
        \ Type: Integer\n\n\
        \ Valid Values: [1150]-[65535] \n\n\
        \ Default: [3306]"]
  preferred_backup_window : string_ option;
      [@ocaml.doc
        "The time range each day during which automated backups are created if automated backups \
         are enabled. For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_WorkingWithAutomatedBackups.html#USER_WorkingWithAutomatedBackups.BackupWindow \
         }Backup window} in the {i Amazon RDS User Guide.} \n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be in the format [hh24:mi-hh24:mi].} {- Must be in Universal Coordinated Time \
         (UTC).} {- Must not conflict with the preferred maintenance window.} {- Must be at least \
         30 minutes.}}"]
  backup_retention_period : integer_optional option;
      [@ocaml.doc
        "The number of days for which automated backups are retained. Setting this parameter to a \
         positive number enables backups. For more information, see [CreateDBInstance]."]
  db_parameter_group_name : string_ option;
      [@ocaml.doc
        "The name of the DB parameter group to associate with this DB instance.\n\n\
        \ If you do not specify a value for \
         {!type-restore_db_instance_from_s3_message.db_parameter_group_name}, then the default \
         {!type-db_parameter_group} for the specified DB engine is used."]
  preferred_maintenance_window : string_ option;
      [@ocaml.doc
        "The time range each week during which system maintenance can occur, in Universal \
         Coordinated Time (UTC). For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_UpgradeDBInstance.Maintenance.html#Concepts.DBMaintenance \
         }Amazon RDS Maintenance Window} in the {i Amazon RDS User Guide.} \n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be in the format [ddd:hh24:mi-ddd:hh24:mi].} {- Valid Days: Mon, Tue, Wed, \
         Thu, Fri, Sat, Sun.} {- Must be in Universal Coordinated Time (UTC).} {- Must not \
         conflict with the preferred backup window.} {- Must be at least 30 minutes.}}"]
  db_subnet_group_name : string_ option;
      [@ocaml.doc
        "A DB subnet group to associate with this DB instance.\n\n\
        \ Constraints: If supplied, must match the name of an existing DBSubnetGroup.\n\n\
        \ Example: [mydbsubnetgroup]"]
  availability_zone : string_ option;
      [@ocaml.doc
        "The Availability Zone that the DB instance is created in. For information about Amazon \
         Web Services Regions and Availability Zones, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Concepts.RegionsAndAvailabilityZones.html \
         }Regions and Availability Zones} in the {i Amazon RDS User Guide.} \n\n\
        \ Default: A random, system-chosen Availability Zone in the endpoint's Amazon Web Services \
         Region.\n\n\
        \ Example: [us-east-1d] \n\n\
        \ Constraint: The {!type-restore_db_instance_from_s3_message.availability_zone} parameter \
         can't be specified if the DB instance is a Multi-AZ deployment. The specified \
         Availability Zone must be in the same Amazon Web Services Region as the current endpoint."]
  vpc_security_group_ids : vpc_security_group_id_list option;
      [@ocaml.doc "A list of VPC security groups to associate with this DB instance."]
  db_security_groups : db_security_group_name_list option;
      [@ocaml.doc
        "A list of DB security groups to associate with this DB instance.\n\n\
        \ Default: The default DB security group for the database engine."]
  master_user_password : sensitive_string option;
      [@ocaml.doc
        "The password for the master user.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Can't be specified if \
         {!type-restore_db_instance_from_s3_message.manage_master_user_password} is turned on.} {- \
         Can include any printable ASCII character except \"/\", \"\"\", or \"\\@\". For RDS for \
         Oracle, can't include the \"&\" (ampersand) or the \"'\" (single quotes) character.}}\n\
        \ Length Constraints:\n\n\
        \ \n\
         {ul {- RDS for Db2 - Must contain from 8 to 128 characters.} {- RDS for MariaDB - Must \
         contain from 8 to 41 characters.} {- RDS for Microsoft SQL Server - Must contain from 8 \
         to 128 characters.} {- RDS for MySQL - Must contain from 8 to 41 characters.} {- RDS for \
         Oracle - Must contain from 8 to 30 characters.} {- RDS for PostgreSQL - Must contain from \
         8 to 128 characters.}}"]
  master_username : string_ option;
      [@ocaml.doc
        "The name for the master user.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be 1 to 16 letters or numbers.} {- First character must be a letter.} {- \
         Can't be a reserved word for the chosen database engine.}}"]
  engine : string_;
      [@ocaml.doc
        "The name of the database engine to be used for this instance.\n\n Valid Values: [mysql]"]
  db_instance_class : string_;
      [@ocaml.doc
        "The compute and memory capacity of the DB instance, for example db.m4.large. Not all DB \
         instance classes are available in all Amazon Web Services Regions, or for all database \
         engines. For the full list of DB instance classes, and availability for your engine, see \
         {{: https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Concepts.DBInstanceClass.html \
         }DB Instance Class} in the {i Amazon RDS User Guide.} \n\n\
        \ Importing from Amazon S3 isn't supported on the db.t2.micro DB instance class."]
  allocated_storage : integer_optional option;
      [@ocaml.doc
        "The amount of storage (in gibibytes) to allocate initially for the DB instance. Follow \
         the allocation rules specified in [CreateDBInstance].\n\n\
        \ This setting isn't valid for RDS for SQL Server.\n\n\
        \  Be sure to allocate enough storage for your new DB instance so that the restore \
         operation can succeed. You can also allocate additional storage for future growth."]
  db_instance_identifier : string_;
      [@ocaml.doc
        "The DB instance identifier. This parameter is stored as a lowercase string.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must contain from 1 to 63 letters, numbers, or hyphens.} {- First character must \
         be a letter.} {- Can't end with a hyphen or contain two consecutive hyphens.}}\n\
        \ Example: [mydbinstance]"]
  db_name : string_ option;
      [@ocaml.doc
        "The name of the database to create when the DB instance is created. Follow the naming \
         rules specified in [CreateDBInstance]."]
}
[@@ocaml.doc ""]

type nonrec restore_db_instance_from_db_snapshot_result = {
  db_instance : db_instance option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec restore_db_instance_from_db_snapshot_message = {
  master_user_secret_kms_key_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services KMS key identifier to encrypt a secret that is automatically \
         generated and managed in Amazon Web Services Secrets Manager.\n\n\
        \ This setting is valid only if the master user password is managed by RDS in Amazon Web \
         Services Secrets Manager for the DB instance.\n\n\
        \ The Amazon Web Services KMS key identifier is the key ARN, key ID, alias ARN, or alias \
         name for the KMS key. To use a KMS key in a different Amazon Web Services account, \
         specify the key ARN or alias ARN.\n\n\
        \ If you don't specify \
         {!type-restore_db_instance_from_db_snapshot_message.master_user_secret_kms_key_id}, then \
         the [aws/secretsmanager] KMS key is used to encrypt the secret. If the secret is in a \
         different Amazon Web Services account, then you can't use the [aws/secretsmanager] KMS \
         key to encrypt the secret, and you must use a customer managed KMS key.\n\n\
        \ There is a default KMS key for your Amazon Web Services account. Your Amazon Web \
         Services account has a different default KMS key for each Amazon Web Services Region."]
  manage_master_user_password : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to manage the master user password with Amazon Web Services Secrets \
         Manager in the restored DB instance.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/rds-secrets-manager.html }Password \
         management with Amazon Web Services Secrets Manager} in the {i Amazon RDS User Guide}.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Applies to RDS for Oracle only.}}"]
  tag_specifications : tag_specification_list option;
      [@ocaml.doc
        "Tags to assign to resources associated with the DB instance.\n\n\
        \ Valid Values: \n\n\
        \ \n\
         {ul {- [auto-backup] - The DB instance's automated backup.}}"]
  additional_storage_volumes : additional_storage_volumes_list option;
      [@ocaml.doc
        "A list of additional storage volumes to create for the DB instance. You can create up to \
         three additional storage volumes using the names [rdsdbdata2], [rdsdbdata3], and \
         [rdsdbdata4]. Additional storage volumes are supported for RDS for Oracle and RDS for SQL \
         Server DB instances only."]
  engine_lifecycle_support : string_ option;
      [@ocaml.doc
        "The life cycle type for this DB instance.\n\n\
        \  By default, this value is set to [open-source-rds-extended-support], which enrolls your \
         DB instance into Amazon RDS Extended Support. At the end of standard support, you can \
         avoid charges for Extended Support by setting the value to \
         [open-source-rds-extended-support-disabled]. In this case, RDS automatically upgrades \
         your restored DB instance to a higher engine version, if the major engine version is past \
         its end of standard support date.\n\n\
        \  You can use this setting to enroll your DB instance into Amazon RDS Extended Support. \
         With RDS Extended Support, you can run the selected major engine version on your DB \
         instance past the end of standard support for that engine version. For more information, \
         see {{: https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/extended-support.html \
         }Amazon RDS Extended Support with Amazon RDS} in the {i Amazon RDS User Guide}.\n\n\
        \ This setting applies only to RDS for MySQL and RDS for PostgreSQL. For Amazon Aurora DB \
         instances, the life cycle type is managed by the DB cluster.\n\n\
        \ Valid Values: [open-source-rds-extended-support | \
         open-source-rds-extended-support-disabled] \n\n\
        \ Default: [open-source-rds-extended-support]"]
  ca_certificate_identifier : string_ option;
      [@ocaml.doc
        "The CA certificate identifier to use for the DB instance's server certificate.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/UsingWithRDS.SSL.html }Using \
         SSL/TLS to encrypt a connection to a DB instance} in the {i Amazon RDS User Guide} and \
         {{: https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/UsingWithRDS.SSL.html } \
         Using SSL/TLS to encrypt a connection to a DB cluster} in the {i Amazon Aurora User \
         Guide}."]
  dedicated_log_volume : boolean_optional option;
      [@ocaml.doc "Specifies whether to enable a dedicated log volume (DLV) for the DB instance."]
  preferred_backup_window : string_ option;
      [@ocaml.doc
        "The daily time range during which automated backups are created if automated backups are \
         enabled, as determined by the \
         {!type-restore_db_instance_from_db_snapshot_message.backup_retention_period} parameter. \
         Changing this parameter doesn't result in an outage and the change is asynchronously \
         applied as soon as possible. The default is a 30-minute window selected at random from an \
         8-hour block of time for each Amazon Web Services Region. For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_WorkingWithAutomatedBackups.html#USER_WorkingWithAutomatedBackups.BackupWindow \
         }Backup window} in the {i Amazon RDS User Guide}.\n\n\
        \ This setting doesn't apply to Amazon Aurora DB instances. The daily time range for \
         creating automated backups is managed by the DB cluster. For more information, see \
         [ModifyDBCluster].\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be in the format [hh24:mi-hh24:mi].} {- Must be in Universal Coordinated Time \
         (UTC).} {- Must not conflict with the preferred maintenance window.} {- Must be at least \
         30 minutes.}}"]
  backup_retention_period : integer_optional option;
      [@ocaml.doc
        "The number of days to retain automated backups. Setting this parameter to a positive \
         number enables backups. Setting this parameter to 0 disables automated backups.\n\n\
        \  Enabling and disabling backups can result in a brief I/O suspension that lasts from a \
         few seconds to a few minutes, depending on the size and class of your DB instance.\n\n\
        \  This setting doesn't apply to Amazon Aurora DB instances. The retention period for \
         automated backups is managed by the DB cluster. For more information, see \
         [ModifyDBCluster].\n\n\
        \ Default: Uses existing setting\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be a value from 0 to 35.} {- Can't be set to 0 if the DB instance is a source \
         to read replicas.} {- Can't be set to 0 for an RDS Custom for Oracle DB instance.}}"]
  db_cluster_snapshot_identifier : string_ option;
      [@ocaml.doc
        "The identifier for the Multi-AZ DB cluster snapshot to restore from.\n\n\
        \ For more information on Multi-AZ DB clusters, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/multi-az-db-clusters-concepts.html \
         } Multi-AZ DB cluster deployments} in the {i Amazon RDS User Guide}.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match the identifier of an existing Multi-AZ DB cluster snapshot.} {- Can't \
         be specified when \
         {!type-restore_db_instance_from_db_snapshot_message.db_snapshot_identifier} is \
         specified.} {- Must be specified when \
         {!type-restore_db_instance_from_db_snapshot_message.db_snapshot_identifier} isn't \
         specified.} {- If you are restoring from a shared manual Multi-AZ DB cluster snapshot, \
         the {!type-restore_db_instance_from_db_snapshot_message.db_cluster_snapshot_identifier} \
         must be the ARN of the shared snapshot.} {- Can't be the identifier of an Aurora DB \
         cluster snapshot.}}"]
  allocated_storage : integer_optional option;
      [@ocaml.doc
        "The amount of storage (in gibibytes) to allocate initially for the DB instance. Follow \
         the allocation rules specified in CreateDBInstance.\n\n\
        \ This setting isn't valid for RDS for SQL Server.\n\n\
        \  Be sure to allocate enough storage for your new DB instance so that the restore \
         operation can succeed. You can also allocate additional storage for future growth."]
  custom_iam_instance_profile : string_ option;
      [@ocaml.doc
        "The instance profile associated with the underlying Amazon EC2 instance of an RDS Custom \
         DB instance. The instance profile must meet the following requirements:\n\n\
        \ \n\
         {ul {- The profile must exist in your account.} {- The profile must have an IAM role that \
         Amazon EC2 has permissions to assume.} {- The instance profile name and the associated \
         IAM role name must start with the prefix [AWSRDSCustom].}}\n\
        \ For the list of permissions required for the IAM role, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/custom-setup-orcl.html#custom-setup-orcl.iam-vpc \
         } Configure IAM and your VPC} in the {i Amazon RDS User Guide}.\n\n\
        \ This setting is required for RDS Custom."]
  backup_target : string_ option;
      [@ocaml.doc
        "Specifies where automated backups and manual snapshots are stored for the restored DB \
         instance.\n\n\
        \ Possible values are [local] (Dedicated Local Zone), [outposts] (Amazon Web Services \
         Outposts), and [region] (Amazon Web Services Region). The default is [region].\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/rds-on-outposts.html }Working with \
         Amazon RDS on Amazon Web Services Outposts} in the {i Amazon RDS User Guide}."]
  network_type : string_ option;
      [@ocaml.doc
        "The network type of the DB instance.\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- [IPV4]} {- [DUAL]}}\n\
        \ The network type is determined by the {!type-db_subnet_group} specified for the DB \
         instance. A {!type-db_subnet_group} can support only the IPv4 protocol or the IPv4 and \
         the IPv6 protocols ([DUAL]).\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_VPC.WorkingWithRDSInstanceinaVPC.html \
         } Working with a DB instance in a VPC} in the {i Amazon RDS User Guide.}"]
  enable_customer_owned_ip : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to enable a customer-owned IP address (CoIP) for an RDS on Outposts DB \
         instance.\n\n\
        \ A {i CoIP} provides local or external connectivity to resources in your Outpost subnets \
         through your on-premises network. For some use cases, a CoIP can provide lower latency \
         for connections to the DB instance from outside of its virtual private cloud (VPC) on \
         your local network.\n\n\
        \ This setting doesn't apply to RDS Custom.\n\n\
        \ For more information about RDS on Outposts, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/rds-on-outposts.html }Working with \
         Amazon RDS on Amazon Web Services Outposts} in the {i Amazon RDS User Guide}.\n\n\
        \ For more information about CoIPs, see {{: \
         https://docs.aws.amazon.com/outposts/latest/userguide/routing.html#ip-addressing \
         }Customer-owned IP addresses} in the {i Amazon Web Services Outposts User Guide}."]
  deletion_protection : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to enable deletion protection for the DB instance. The database can't \
         be deleted when deletion protection is enabled. By default, deletion protection isn't \
         enabled. For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_DeleteInstance.html } \
         Deleting a DB Instance}."]
  db_parameter_group_name : string_ option;
      [@ocaml.doc
        "The name of the DB parameter group to associate with this DB instance.\n\n\
        \ If you don't specify a value for \
         {!type-restore_db_instance_from_db_snapshot_message.db_parameter_group_name}, then RDS \
         uses the default {!type-db_parameter_group} for the specified DB engine.\n\n\
        \ This setting doesn't apply to RDS Custom.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If supplied, must match the name of an existing DB parameter group.} {- Must be 1 \
         to 255 letters, numbers, or hyphens.} {- First character must be a letter.} {- Can't end \
         with a hyphen or contain two consecutive hyphens.}}"]
  use_default_processor_features : boolean_optional option;
      [@ocaml.doc
        "Specifies whether the DB instance class of the DB instance uses its default processor \
         features.\n\n\
        \ This setting doesn't apply to RDS Custom."]
  processor_features : processor_feature_list option;
      [@ocaml.doc
        "The number of CPU cores and the number of threads per core for the DB instance class of \
         the DB instance.\n\n\
        \ This setting doesn't apply to RDS Custom."]
  enable_cloudwatch_logs_exports : log_type_list option;
      [@ocaml.doc
        "The list of logs for the restored DB instance to export to CloudWatch Logs. The values in \
         the list depend on the DB engine. For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_LogAccess.html#USER_LogAccess.Procedural.UploadtoCloudWatch \
         }Publishing Database Logs to Amazon CloudWatch Logs} in the {i Amazon RDS User Guide}.\n\n\
        \ This setting doesn't apply to RDS Custom."]
  enable_iam_database_authentication : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to enable mapping of Amazon Web Services Identity and Access Management \
         (IAM) accounts to database accounts. By default, mapping is disabled.\n\n\
        \ For more information about IAM database authentication, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/UsingWithRDS.IAMDBAuth.html } IAM \
         Database Authentication for MySQL and PostgreSQL} in the {i Amazon RDS User Guide.} \n\n\
        \ This setting doesn't apply to RDS Custom."]
  domain_iam_role_name : string_ option;
      [@ocaml.doc
        "The name of the IAM role to use when making API calls to the Directory Service.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances."]
  copy_tags_to_snapshot : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to copy all tags from the restored DB instance to snapshots of the DB \
         instance.\n\n\
        \ In most cases, tags aren't copied by default. However, when you restore a DB instance \
         from a DB snapshot, RDS checks whether you specify new tags. If yes, the new tags are \
         added to the restored DB instance. If there are no new tags, RDS looks for the tags from \
         the source DB instance for the DB snapshot, and then adds those tags to the restored DB \
         instance.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_Tagging.html#USER_Tagging.CopyTags \
         } Copying tags to DB instance snapshots} in the {i Amazon RDS User Guide}."]
  domain_dns_ips : string_list option;
      [@ocaml.doc
        "The IPv4 DNS IP addresses of your primary and secondary Active Directory domain \
         controllers.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Two IP addresses must be provided. If there isn't a secondary domain controller, \
         use the IP address of the primary domain controller for both entries in the list.}}\n\
        \ Example: [123.124.125.126,234.235.236.237]"]
  domain_auth_secret_arn : string_ option;
      [@ocaml.doc
        "The ARN for the Secrets Manager secret with the credentials for the user joining the \
         domain.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Can't be longer than 64 characters.}}\n\
        \ Example: \
         [arn:aws:secretsmanager:region:account-number:secret:myselfmanagedADtestsecret-123456]"]
  domain_ou : string_ option;
      [@ocaml.doc
        "The Active Directory organizational unit for your DB instance to join.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be in the distinguished name format.} {- Can't be longer than 64 characters.}}\n\
        \ Example: [OU=mymanagedADtestOU,DC=mymanagedADtest,DC=mymanagedAD,DC=mydomain]"]
  domain_fqdn : string_ option;
      [@ocaml.doc
        "The fully qualified domain name (FQDN) of an Active Directory domain.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Can't be longer than 64 characters.}}\n\
        \ Example: [mymanagedADtest.mymanagedAD.mydomain]"]
  domain : string_ option;
      [@ocaml.doc
        "The Active Directory directory ID to restore the DB instance in. The domain/ must be \
         created prior to this operation. Currently, you can create only Db2, MySQL, Microsoft SQL \
         Server, Oracle, and PostgreSQL DB instances in an Active Directory Domain.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/kerberos-authentication.html } \
         Kerberos Authentication} in the {i Amazon RDS User Guide}.\n\n\
        \ This setting doesn't apply to RDS Custom."]
  vpc_security_group_ids : vpc_security_group_id_list option;
      [@ocaml.doc
        "A list of EC2 VPC security groups to associate with this DB instance.\n\n\
        \ Default: The default EC2 VPC security group for the DB subnet group's VPC."]
  tde_credential_password : sensitive_string option;
      [@ocaml.doc
        "The password for the given ARN from the key store in order to access the device.\n\n\
        \ This setting doesn't apply to RDS Custom."]
  tde_credential_arn : string_ option;
      [@ocaml.doc
        "The ARN from the key store with which to associate the instance for TDE encryption.\n\n\
        \ This setting doesn't apply to RDS Custom."]
  storage_type : string_ option;
      [@ocaml.doc
        "Specifies the storage type to be associated with the DB instance.\n\n\
        \ Valid Values: [gp2 | gp3 | io1 | io2 | standard] \n\n\
        \ If you specify [io1], [io2], or [gp3], you must also include a value for the \
         {!type-restore_db_instance_from_db_snapshot_message.iops} parameter.\n\n\
        \ Default: [io1] if the {!type-restore_db_instance_from_db_snapshot_message.iops} \
         parameter is specified, otherwise [gp3]"]
  tags : tag_list option; [@ocaml.doc ""]
  option_group_name : string_ option;
      [@ocaml.doc
        "The name of the option group to be used for the restored DB instance.\n\n\
        \ Permanent options, such as the TDE option for Oracle Advanced Security TDE, can't be \
         removed from an option group, and that option group can't be removed from a DB instance \
         after it is associated with a DB instance.\n\n\
        \ This setting doesn't apply to RDS Custom."]
  storage_throughput : integer_optional option;
      [@ocaml.doc
        "Specifies the storage throughput value for the DB instance.\n\n\
        \ This setting doesn't apply to RDS Custom or Amazon Aurora."]
  iops : integer_optional option;
      [@ocaml.doc
        "Specifies the amount of provisioned IOPS for the DB instance, expressed in I/O operations \
         per second. If this parameter isn't specified, the IOPS value is taken from the backup. \
         If this parameter is set to 0, the new instance is converted to a non-PIOPS instance. The \
         conversion takes additional time, though your DB instance is available for connections \
         before the conversion starts.\n\n\
        \ The provisioned IOPS value must follow the requirements for your database engine. For \
         more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/CHAP_Storage.html#USER_PIOPS \
         }Amazon RDS Provisioned IOPS storage} in the {i Amazon RDS User Guide.} \n\n\
        \ Constraints: Must be an integer greater than 1000."]
  engine : string_ option;
      [@ocaml.doc
        "The database engine to use for the new instance.\n\n\
        \ This setting doesn't apply to RDS Custom.\n\n\
        \ Default: The same as source\n\n\
        \ Constraint: Must be compatible with the engine of the source. For example, you can \
         restore a MariaDB 10.1 DB instance from a MySQL 5.6 snapshot.\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- [db2-ae]} {- [db2-ce]} {- [db2-se]} {- [mariadb]} {- [mysql]} {- [oracle-ee]} {- \
         [oracle-ee-cdb]} {- [oracle-se2]} {- [oracle-se2-cdb]} {- [postgres]} {- [sqlserver-ee]} \
         {- [sqlserver-se]} {- [sqlserver-ex]} {- [sqlserver-web]}}"]
  db_name : string_ option;
      [@ocaml.doc
        "The name of the database for the restored DB instance.\n\n\
        \ This parameter only applies to RDS for Oracle and RDS for SQL Server DB instances. It \
         doesn't apply to the other engines or to RDS Custom DB instances."]
  license_model : string_ option;
      [@ocaml.doc
        "License model information for the restored DB instance.\n\n\
        \  License models for RDS for Db2 require additional configuration. The bring your own \
         license (BYOL) model requires a custom parameter group and an Amazon Web Services License \
         Manager self-managed license. The Db2 license through Amazon Web Services Marketplace \
         model requires an Amazon Web Services Marketplace subscription. For more information, see \
         {{: https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/db2-licensing.html }Amazon RDS \
         for Db2 licensing options} in the {i Amazon RDS User Guide}.\n\n\
        \  This setting doesn't apply to Amazon Aurora or RDS Custom DB instances.\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- RDS for Db2 - [bring-your-own-license | marketplace-license]} {- RDS for MariaDB - \
         [general-public-license]} {- RDS for Microsoft SQL Server - [license-included | \
         bring-your-own-media]} {- RDS for MySQL - [general-public-license]} {- RDS for Oracle - \
         [bring-your-own-license | license-included]} {- RDS for PostgreSQL - \
         [postgresql-license]}}\n\
        \ Default: Same as the source."]
  auto_minor_version_upgrade : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to automatically apply minor version upgrades to the DB instance during \
         the maintenance window.\n\n\
        \ If you restore an RDS Custom DB instance, you must disable this parameter.\n\n\
        \ For more information about automatic minor version upgrades, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_UpgradeDBInstance.Upgrading.html#USER_UpgradeDBInstance.Upgrading.AutoMinorVersionUpgrades \
         }Automatically upgrading the minor engine version}."]
  publicly_accessible : boolean_optional option;
      [@ocaml.doc
        "Specifies whether the DB instance is publicly accessible.\n\n\
        \ When the DB instance is publicly accessible, its Domain Name System (DNS) endpoint \
         resolves to the private IP address from within the DB instance's virtual private cloud \
         (VPC). It resolves to the public IP address from outside of the DB instance's VPC. Access \
         to the DB instance is ultimately controlled by the security group it uses. That public \
         access is not permitted if the security group assigned to the DB instance doesn't permit \
         it.\n\n\
        \ When the DB instance isn't publicly accessible, it is an internal DB instance with a DNS \
         name that resolves to a private IP address.\n\n\
        \ For more information, see [CreateDBInstance]."]
  multi_a_z : boolean_optional option;
      [@ocaml.doc
        "Specifies whether the DB instance is a Multi-AZ deployment.\n\n\
        \ This setting doesn't apply to RDS Custom.\n\n\
        \ Constraint: You can't specify the \
         {!type-restore_db_instance_from_db_snapshot_message.availability_zone} parameter if the \
         DB instance is a Multi-AZ deployment."]
  db_subnet_group_name : string_ option;
      [@ocaml.doc
        "The name of the DB subnet group to use for the new instance.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If supplied, must match the name of an existing DB subnet group.}}\n\
        \ Example: [mydbsubnetgroup]"]
  availability_zone : string_ option;
      [@ocaml.doc
        "The Availability Zone (AZ) where the DB instance will be created.\n\n\
        \ Default: A random, system-chosen Availability Zone.\n\n\
        \ Constraint: You can't specify the \
         {!type-restore_db_instance_from_db_snapshot_message.availability_zone} parameter if the \
         DB instance is a Multi-AZ deployment.\n\n\
        \ Example: [us-east-1a]"]
  port : integer_optional option;
      [@ocaml.doc
        "The port number on which the database accepts connections.\n\n\
        \ Default: The same port as the original DB instance\n\n\
        \ Constraints: Value must be [1150-65535]"]
  db_instance_class : string_ option;
      [@ocaml.doc
        "The compute and memory capacity of the Amazon RDS DB instance, for example db.m4.large. \
         Not all DB instance classes are available in all Amazon Web Services Regions, or for all \
         database engines. For the full list of DB instance classes, and availability for your \
         engine, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Concepts.DBInstanceClass.html }DB \
         Instance Class} in the {i Amazon RDS User Guide.} \n\n\
        \ Default: The same DBInstanceClass as the original DB instance."]
  db_snapshot_identifier : string_ option;
      [@ocaml.doc
        "The identifier for the DB snapshot to restore from.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match the identifier of an existing DB snapshot.} {- Can't be specified when \
         {!type-restore_db_instance_from_db_snapshot_message.db_cluster_snapshot_identifier} is \
         specified.} {- Must be specified when \
         {!type-restore_db_instance_from_db_snapshot_message.db_cluster_snapshot_identifier} isn't \
         specified.} {- If you are restoring from a shared manual DB snapshot, the \
         {!type-restore_db_instance_from_db_snapshot_message.db_snapshot_identifier} must be the \
         ARN of the shared DB snapshot.}}"]
  db_instance_identifier : string_;
      [@ocaml.doc
        "The name of the DB instance to create from the DB snapshot. This parameter isn't \
         case-sensitive.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must contain from 1 to 63 numbers, letters, or hyphens.} {- First character must \
         be a letter.} {- Can't end with a hyphen or contain two consecutive hyphens.}}\n\
        \ Example: [my-snapshot-id]"]
}
[@@ocaml.doc ""]

type nonrec invalid_db_snapshot_state_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The state of the DB snapshot doesn't allow deletion."]

type nonrec restore_db_cluster_to_point_in_time_result = {
  db_cluster : db_cluster option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec restore_db_cluster_to_point_in_time_message = {
  enable_internet_access_gateway : boolean_optional option;
      [@ocaml.doc
        "Specifies that the restored DB cluster should use internet-based connectivity through an \
         internet access gateway. This allows clients to connect to the cluster over the internet \
         without requiring a VPC.\n\n\
        \ This parameter must be used together with \
         {!type-restore_db_cluster_to_point_in_time_message.enable_vpc_networking} set to [false]. \
         When both parameters are specified, IAM database authentication is required. You must \
         also specify \
         {!type-restore_db_cluster_to_point_in_time_message.enable_iam_database_authentication}.\n\n\
        \ Valid for Cluster Type: Aurora PostgreSQL clusters"]
  enable_vpc_networking : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to enable VPC networking for the restored DB cluster. Set this \
         parameter to [false] to create a cluster without the VPC network interface (ENI).\n\n\
        \ This parameter must be used together with \
         {!type-restore_db_cluster_to_point_in_time_message.enable_internet_access_gateway}. When \
         both parameters are specified, IAM database authentication is required. You must also \
         specify \
         {!type-restore_db_cluster_to_point_in_time_message.enable_iam_database_authentication}.\n\n\
        \ Valid for Cluster Type: Aurora PostgreSQL clusters"]
  tag_specifications : tag_specification_list option;
      [@ocaml.doc
        "Tags to assign to resources associated with the DB cluster.\n\n\
        \ Valid Values: \n\n\
        \ \n\
         {ul {- [cluster-auto-backup] - The DB cluster's automated backup.}}"]
  engine_lifecycle_support : string_ option;
      [@ocaml.doc
        "The life cycle type for this DB cluster.\n\n\
        \  By default, this value is set to [open-source-rds-extended-support], which enrolls your \
         DB cluster into Amazon RDS Extended Support. At the end of standard support, you can \
         avoid charges for Extended Support by setting the value to \
         [open-source-rds-extended-support-disabled]. In this case, RDS automatically upgrades \
         your restored DB cluster to a higher engine version, if the major engine version is past \
         its end of standard support date.\n\n\
        \  You can use this setting to enroll your DB cluster into Amazon RDS Extended Support. \
         With RDS Extended Support, you can run the selected major engine version on your DB \
         cluster past the end of standard support for that engine version. For more information, \
         see the following sections:\n\n\
        \ \n\
         {ul {- Amazon Aurora - {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/extended-support.html \
         }Amazon RDS Extended Support with Amazon Aurora} in the {i Amazon Aurora User Guide}} {- \
         Amazon RDS - {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/extended-support.html }Amazon RDS \
         Extended Support with Amazon RDS} in the {i Amazon RDS User Guide}}}\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters\n\n\
        \ Valid Values: [open-source-rds-extended-support | \
         open-source-rds-extended-support-disabled] \n\n\
        \ Default: [open-source-rds-extended-support]"]
  preferred_backup_window : string_ option;
      [@ocaml.doc
        "The daily time range during which automated backups are created if automated backups are \
         enabled, using the \
         {!type-restore_db_cluster_to_point_in_time_message.backup_retention_period} parameter.\n\n\
        \ The default is a 30-minute window selected at random from an 8-hour block of time for \
         each Amazon Web Services Region. To view the time blocks available, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/Aurora.Managing.Backups.html#Aurora.Managing.Backups.BackupWindow \
         } Backup window} in the {i Amazon Aurora User Guide}.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be in the format [hh24:mi-hh24:mi].} {- Must be in Universal Coordinated Time \
         (UTC).} {- Must not conflict with the preferred maintenance window.} {- Must be at least \
         30 minutes.}}"]
  backup_retention_period : integer_optional option;
      [@ocaml.doc
        "The number of days for which automated backups are retained. Specify a minimum value of \
         [1].\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters\n\n\
        \ Default: Uses existing setting\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be a value from 1 to 35.}}"]
  performance_insights_retention_period : integer_optional option;
      [@ocaml.doc
        "The number of days to retain Performance Insights data.\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- [7]} {- {i month} * 31, where {i month} is a number of months from 1-23. Examples: \
         [93] (3 months * 31), [341] (11 months * 31), [589] (19 months * 31)} {- [731]}}\n\
        \ Default: [7] days\n\n\
        \ If you specify a retention period that isn't valid, such as [94], Amazon RDS issues an \
         error."]
  performance_insights_kms_key_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services KMS key identifier for encryption of Performance Insights data.\n\n\
        \ The Amazon Web Services KMS key identifier is the key ARN, key ID, alias ARN, or alias \
         name for the KMS key.\n\n\
        \ If you don't specify a value for \
         {!type-restore_db_cluster_to_point_in_time_message.performance_insights_kms_key_id}, then \
         Amazon RDS uses your default KMS key. There is a default KMS key for your Amazon Web \
         Services account. Your Amazon Web Services account has a different default KMS key for \
         each Amazon Web Services Region."]
  enable_performance_insights : boolean_optional option;
      [@ocaml.doc "Specifies whether to turn on Performance Insights for the DB cluster."]
  monitoring_role_arn : string_ option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) for the IAM role that permits RDS to send Enhanced \
         Monitoring metrics to Amazon CloudWatch Logs. An example is \
         [arn:aws:iam:123456789012:role/emaccess].\n\n\
        \ If {!type-restore_db_cluster_to_point_in_time_message.monitoring_interval} is set to a \
         value other than [0], supply a \
         {!type-restore_db_cluster_to_point_in_time_message.monitoring_role_arn} value."]
  monitoring_interval : integer_optional option;
      [@ocaml.doc
        "The interval, in seconds, between points when Enhanced Monitoring metrics are collected \
         for the DB cluster. To turn off collecting Enhanced Monitoring metrics, specify [0].\n\n\
        \ If {!type-restore_db_cluster_to_point_in_time_message.monitoring_role_arn} is specified, \
         also set {!type-restore_db_cluster_to_point_in_time_message.monitoring_interval} to a \
         value other than [0].\n\n\
        \ Valid Values: [0 | 1 | 5 | 10 | 15 | 30 | 60] \n\n\
        \ Default: [0]"]
  rds_custom_cluster_configuration : rds_custom_cluster_configuration option;
      [@ocaml.doc "Reserved for future use."]
  engine_mode : string_ option;
      [@ocaml.doc
        "The engine mode of the new cluster. Specify [provisioned] or [serverless], depending on \
         the type of the cluster you are creating. You can create an Aurora Serverless v1 clone \
         from a provisioned cluster, or a provisioned clone from an Aurora Serverless v1 cluster. \
         To create a clone that is an Aurora Serverless v1 cluster, the original cluster must be \
         an Aurora Serverless v1 cluster or an encrypted provisioned cluster. To create a full \
         copy that is an Aurora Serverless v1 cluster, specify the engine mode [serverless].\n\n\
        \ Valid for: Aurora DB clusters only"]
  scaling_configuration : scaling_configuration option;
      [@ocaml.doc
        "For DB clusters in [serverless] DB engine mode, the scaling properties of the DB cluster.\n\n\
        \ Valid for: Aurora DB clusters only"]
  serverless_v2_scaling_configuration : serverless_v2_scaling_configuration option; [@ocaml.doc ""]
  source_db_cluster_resource_id : string_ option;
      [@ocaml.doc "The resource ID of the source DB cluster from which to restore."]
  network_type : string_ option;
      [@ocaml.doc
        "The network type of the DB cluster.\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- [IPV4]} {- [DUAL]}}\n\
        \ The network type is determined by the {!type-db_subnet_group} specified for the DB \
         cluster. A {!type-db_subnet_group} can support only the IPv4 protocol or the IPv4 and the \
         IPv6 protocols ([DUAL]).\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/USER_VPC.WorkingWithRDSInstanceinaVPC.html \
         } Working with a DB instance in a VPC} in the {i Amazon Aurora User Guide.} \n\n\
        \ Valid for: Aurora DB clusters only"]
  iops : integer_optional option;
      [@ocaml.doc
        "The amount of Provisioned IOPS (input/output operations per second) to be initially \
         allocated for each DB instance in the Multi-AZ DB cluster.\n\n\
        \ For information about valid IOPS values, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/CHAP_Storage.html#USER_PIOPS \
         }Amazon RDS Provisioned IOPS storage} in the {i Amazon RDS User Guide}.\n\n\
        \ Constraints: Must be a multiple between .5 and 50 of the storage amount for the DB \
         instance.\n\n\
        \ Valid for: Multi-AZ DB clusters only"]
  publicly_accessible : boolean_optional option;
      [@ocaml.doc
        "Specifies whether the DB cluster is publicly accessible.\n\n\
        \ When the DB cluster is publicly accessible, its Domain Name System (DNS) endpoint \
         resolves to the private IP address from within the DB cluster's virtual private cloud \
         (VPC). It resolves to the public IP address from outside of the DB cluster's VPC. Access \
         to the DB cluster is ultimately controlled by the security group it uses. That public \
         access is not permitted if the security group assigned to the DB cluster doesn't permit \
         it.\n\n\
        \ When the DB cluster isn't publicly accessible, it is an internal DB cluster with a DNS \
         name that resolves to a private IP address.\n\n\
        \ Default: The default behavior varies depending on whether \
         {!type-restore_db_cluster_to_point_in_time_message.db_subnet_group_name} is specified.\n\n\
        \ If {!type-restore_db_cluster_to_point_in_time_message.db_subnet_group_name} isn't \
         specified, and {!type-restore_db_cluster_to_point_in_time_message.publicly_accessible} \
         isn't specified, the following applies:\n\n\
        \ \n\
         {ul {- If the default VPC in the target Region doesn\226\128\153t have an internet \
         gateway attached to it, the DB cluster is private.} {- If the default VPC in the target \
         Region has an internet gateway attached to it, the DB cluster is public.}}\n\
        \ If {!type-restore_db_cluster_to_point_in_time_message.db_subnet_group_name} is \
         specified, and {!type-restore_db_cluster_to_point_in_time_message.publicly_accessible} \
         isn't specified, the following applies:\n\n\
        \ \n\
         {ul {- If the subnets are part of a VPC that doesn\226\128\153t have an internet gateway \
         attached to it, the DB cluster is private.} {- If the subnets are part of a VPC that has \
         an internet gateway attached to it, the DB cluster is public.}}\n\
        \ Valid for: Multi-AZ DB clusters only"]
  storage_type : string_ option;
      [@ocaml.doc
        "Specifies the storage type to be associated with the DB cluster.\n\n\
        \ When specified for a Multi-AZ DB cluster, a value for the \
         {!type-restore_db_cluster_to_point_in_time_message.iops} parameter is required.\n\n\
        \ Valid Values: [aurora], [aurora-iopt1] (Aurora DB clusters); [io1] (Multi-AZ DB \
         clusters)\n\n\
        \ Default: [aurora] (Aurora DB clusters); [io1] (Multi-AZ DB clusters)\n\n\
        \ Valid for: Aurora DB clusters and Multi-AZ DB clusters"]
  db_cluster_instance_class : string_ option;
      [@ocaml.doc
        "The compute and memory capacity of the each DB instance in the Multi-AZ DB cluster, for \
         example db.m6gd.xlarge. Not all DB instance classes are available in all Amazon Web \
         Services Regions, or for all database engines.\n\n\
        \ For the full list of DB instance classes, and availability for your engine, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Concepts.DBInstanceClass.html }DB \
         instance class} in the {i Amazon RDS User Guide}.\n\n\
        \ Valid for: Multi-AZ DB clusters only"]
  domain_iam_role_name : string_ option;
      [@ocaml.doc
        "The name of the IAM role to be used when making API calls to the Directory Service.\n\n\
        \ Valid for: Aurora DB clusters only"]
  domain : string_ option;
      [@ocaml.doc
        "The Active Directory directory ID to restore the DB cluster in. The domain must be \
         created prior to this operation.\n\n\
        \ For Amazon Aurora DB clusters, Amazon RDS can use Kerberos Authentication to \
         authenticate users that connect to the DB cluster. For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/kerberos-authentication.html \
         }Kerberos Authentication} in the {i Amazon Aurora User Guide}.\n\n\
        \ Valid for: Aurora DB clusters only"]
  copy_tags_to_snapshot : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to copy all tags from the restored DB cluster to snapshots of the \
         restored DB cluster. The default is not to copy them.\n\n\
        \ Valid for: Aurora DB clusters and Multi-AZ DB clusters"]
  deletion_protection : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to enable deletion protection for the DB cluster. The database can't be \
         deleted when deletion protection is enabled. By default, deletion protection isn't \
         enabled.\n\n\
        \ Valid for: Aurora DB clusters and Multi-AZ DB clusters"]
  db_cluster_parameter_group_name : string_ option;
      [@ocaml.doc
        "The name of the custom DB cluster parameter group to associate with this DB cluster.\n\n\
        \ If the \
         {!type-restore_db_cluster_to_point_in_time_message.db_cluster_parameter_group_name} \
         parameter is omitted, the default DB cluster parameter group for the specified engine is \
         used.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If supplied, must match the name of an existing DB cluster parameter group.} {- \
         Must be 1 to 255 letters, numbers, or hyphens.} {- First character must be a letter.} {- \
         Can't end with a hyphen or contain two consecutive hyphens.}}\n\
        \ Valid for: Aurora DB clusters and Multi-AZ DB clusters"]
  enable_cloudwatch_logs_exports : log_type_list option;
      [@ocaml.doc
        "The list of logs that the restored DB cluster is to export to CloudWatch Logs. The values \
         in the list depend on the DB engine being used.\n\n\
        \  {b RDS for MySQL} \n\n\
        \ Possible values are [error], [general], [slowquery], and [iam-db-auth-error].\n\n\
        \  {b RDS for PostgreSQL} \n\n\
        \ Possible values are [postgresql], [upgrade], and [iam-db-auth-error].\n\n\
        \  {b Aurora MySQL} \n\n\
        \ Possible values are [audit], [error], [general], [instance], [slowquery], and \
         [iam-db-auth-error].\n\n\
        \  {b Aurora PostgreSQL} \n\n\
        \ Possible value are [instance], [postgresql], and [iam-db-auth-error].\n\n\
        \ For more information about exporting CloudWatch Logs for Amazon RDS, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_LogAccess.html#USER_LogAccess.Procedural.UploadtoCloudWatch \
         }Publishing Database Logs to Amazon CloudWatch Logs} in the {i Amazon RDS User Guide}.\n\n\
        \ For more information about exporting CloudWatch Logs for Amazon Aurora, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/USER_LogAccess.html#USER_LogAccess.Procedural.UploadtoCloudWatch \
         }Publishing Database Logs to Amazon CloudWatch Logs} in the {i Amazon Aurora User \
         Guide}.\n\n\
        \ Valid for: Aurora DB clusters and Multi-AZ DB clusters"]
  backtrack_window : long_optional option;
      [@ocaml.doc
        "The target backtrack window, in seconds. To disable backtracking, set this value to 0.\n\n\
        \ Default: 0\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If specified, this value must be set to a number from 0 to 259,200 (72 hours).}}\n\
        \ Valid for: Aurora MySQL DB clusters only"]
  enable_iam_database_authentication : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to enable mapping of Amazon Web Services Identity and Access Management \
         (IAM) accounts to database accounts. By default, mapping isn't enabled.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/UsingWithRDS.IAMDBAuth.html \
         } IAM Database Authentication} in the {i Amazon Aurora User Guide} or {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/UsingWithRDS.IAMDBAuth.html } IAM \
         database authentication for MariaDB, MySQL, and PostgreSQL} in the {i Amazon RDS User \
         Guide}.\n\n\
        \ Valid for: Aurora DB clusters and Multi-AZ DB clusters"]
  kms_key_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services KMS key identifier to use when restoring an encrypted DB cluster \
         from an encrypted DB cluster.\n\n\
        \ The Amazon Web Services KMS key identifier is the key ARN, key ID, alias ARN, or alias \
         name for the KMS key. To use a KMS key in a different Amazon Web Services account, \
         specify the key ARN or alias ARN.\n\n\
        \ You can restore to a new DB cluster and encrypt the new DB cluster with a KMS key that \
         is different from the KMS key used to encrypt the source DB cluster. The new DB cluster \
         is encrypted with the KMS key identified by the \
         {!type-restore_db_cluster_to_point_in_time_message.kms_key_id} parameter.\n\n\
        \ If you don't specify a value for the \
         {!type-restore_db_cluster_to_point_in_time_message.kms_key_id} parameter, then the \
         following occurs:\n\n\
        \ \n\
         {ul {- If the DB cluster is encrypted, then the restored DB cluster is encrypted using \
         the KMS key that was used to encrypt the source DB cluster.} {- If the DB cluster isn't \
         encrypted, then the restored DB cluster isn't encrypted.}}\n\
        \ If {!type-restore_db_cluster_to_point_in_time_message.db_cluster_identifier} refers to a \
         DB cluster that isn't encrypted, then the restore request is rejected.\n\n\
        \ Valid for: Aurora DB clusters and Multi-AZ DB clusters"]
  tags : tag_list option; [@ocaml.doc ""]
  vpc_security_group_ids : vpc_security_group_id_list option;
      [@ocaml.doc
        "A list of VPC security groups that the new DB cluster belongs to.\n\n\
        \ Valid for: Aurora DB clusters and Multi-AZ DB clusters"]
  option_group_name : string_ option;
      [@ocaml.doc
        "The name of the option group for the new DB cluster.\n\n\
        \ DB clusters are associated with a default option group that can't be modified."]
  db_subnet_group_name : string_ option;
      [@ocaml.doc
        "The DB subnet group name to use for the new DB cluster.\n\n\
        \ Constraints: If supplied, must match the name of an existing DBSubnetGroup.\n\n\
        \ Example: [mydbsubnetgroup] \n\n\
        \ Valid for: Aurora DB clusters and Multi-AZ DB clusters"]
  port : integer_optional option;
      [@ocaml.doc
        "The port number on which the new DB cluster accepts connections.\n\n\
        \ Constraints: A value from [1150-65535].\n\n\
        \ Default: The default port for the engine.\n\n\
        \ Valid for: Aurora DB clusters and Multi-AZ DB clusters"]
  use_latest_restorable_time : boolean_ option;
      [@ocaml.doc
        "Specifies whether to restore the DB cluster to the latest restorable backup time. By \
         default, the DB cluster isn't restored to the latest restorable backup time.\n\n\
        \ Constraints: Can't be specified if \
         {!type-restore_db_cluster_to_point_in_time_message.restore_to_time} parameter is \
         provided.\n\n\
        \ Valid for: Aurora DB clusters and Multi-AZ DB clusters"]
  restore_to_time : t_stamp option;
      [@ocaml.doc
        "The date and time to restore the DB cluster to.\n\n\
        \ Valid Values: Value must be a time in Universal Coordinated Time (UTC) format\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be before the latest restorable time for the DB instance} {- Must be \
         specified if \
         {!type-restore_db_cluster_to_point_in_time_message.use_latest_restorable_time} parameter \
         isn't provided} {- Can't be specified if the \
         {!type-restore_db_cluster_to_point_in_time_message.use_latest_restorable_time} parameter \
         is enabled} {- Can't be specified if the \
         {!type-restore_db_cluster_to_point_in_time_message.restore_type} parameter is \
         [copy-on-write]}}\n\
        \ Example: [2015-03-07T23:45:00Z] \n\n\
        \ Valid for: Aurora DB clusters and Multi-AZ DB clusters"]
  source_db_cluster_identifier : string_ option;
      [@ocaml.doc
        "The identifier of the source DB cluster from which to restore.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match the identifier of an existing DBCluster.}}\n\
        \ Valid for: Aurora DB clusters and Multi-AZ DB clusters"]
  restore_type : string_ option;
      [@ocaml.doc
        "The type of restore to be performed. You can specify one of the following values:\n\n\
        \ \n\
         {ul {- [full-copy] - The new DB cluster is restored as a full copy of the source DB \
         cluster.} {- [copy-on-write] - The new DB cluster is restored as a clone of the source DB \
         cluster.}}\n\
        \ If you don't specify a {!type-restore_db_cluster_to_point_in_time_message.restore_type} \
         value, then the new DB cluster is restored as a full copy of the source DB cluster.\n\n\
        \ Valid for: Aurora DB clusters and Multi-AZ DB clusters"]
  db_cluster_identifier : string_;
      [@ocaml.doc
        "The name of the new DB cluster to be created.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must contain from 1 to 63 letters, numbers, or hyphens} {- First character must be \
         a letter} {- Can't end with a hyphen or contain two consecutive hyphens}}\n\
        \ Valid for: Aurora DB clusters and Multi-AZ DB clusters"]
}
[@@ocaml.doc ""]

type nonrec invalid_db_cluster_snapshot_state_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The supplied value isn't a valid DB cluster snapshot state."]

type nonrec insufficient_storage_cluster_capacity_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "There is insufficient storage available for the current action. You might be able to resolve \
   this error by updating your subnet group to use different Availability Zones that have more \
   storage available."]

type nonrec insufficient_db_cluster_capacity_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The DB cluster doesn't have enough capacity for the current operation."]

type nonrec db_cluster_quota_exceeded_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "The user attempted to create a new DB cluster and the user has already reached the maximum \
   allowed DB cluster quota."]

type nonrec db_cluster_parameter_group_not_found_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "[DBClusterParameterGroupName] doesn't refer to an existing DB cluster parameter group."]

type nonrec db_cluster_automated_backup_not_found_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "No automated backup for this DB cluster was found."]

type nonrec db_cluster_already_exists_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The user already has a DB cluster with the given identifier."]

type nonrec restore_db_cluster_from_snapshot_result = {
  db_cluster : db_cluster option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec restore_db_cluster_from_snapshot_message = {
  enable_internet_access_gateway : boolean_optional option;
      [@ocaml.doc
        "Specifies that the restored DB cluster should use internet-based connectivity through an \
         internet access gateway. This allows clients to connect to the cluster over the internet \
         without requiring a VPC.\n\n\
        \ This parameter must be used together with \
         {!type-restore_db_cluster_from_snapshot_message.enable_vpc_networking} set to [false]. \
         When both parameters are specified, IAM database authentication is required. You must \
         also specify \
         {!type-restore_db_cluster_from_snapshot_message.enable_iam_database_authentication}.\n\n\
        \ Valid for Cluster Type: Aurora PostgreSQL clusters"]
  enable_vpc_networking : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to enable VPC networking for the restored DB cluster. Set this \
         parameter to [false] to create a cluster without the VPC network interface (ENI).\n\n\
        \ This parameter must be used together with \
         {!type-restore_db_cluster_from_snapshot_message.enable_internet_access_gateway}. When \
         both parameters are specified, IAM database authentication is required. You must also \
         specify \
         {!type-restore_db_cluster_from_snapshot_message.enable_iam_database_authentication}.\n\n\
        \ Valid for Cluster Type: Aurora PostgreSQL clusters"]
  tag_specifications : tag_specification_list option;
      [@ocaml.doc
        "Tags to assign to resources associated with the DB cluster.\n\n\
        \ Valid Values: \n\n\
        \ \n\
         {ul {- [cluster-auto-backup] - The DB cluster's automated backup.}}"]
  engine_lifecycle_support : string_ option;
      [@ocaml.doc
        "The life cycle type for this DB cluster.\n\n\
        \  By default, this value is set to [open-source-rds-extended-support], which enrolls your \
         DB cluster into Amazon RDS Extended Support. At the end of standard support, you can \
         avoid charges for Extended Support by setting the value to \
         [open-source-rds-extended-support-disabled]. In this case, RDS automatically upgrades \
         your restored DB cluster to a higher engine version, if the major engine version is past \
         its end of standard support date.\n\n\
        \  You can use this setting to enroll your DB cluster into Amazon RDS Extended Support. \
         With RDS Extended Support, you can run the selected major engine version on your DB \
         cluster past the end of standard support for that engine version. For more information, \
         see the following sections:\n\n\
        \ \n\
         {ul {- Amazon Aurora - {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/extended-support.html \
         }Amazon RDS Extended Support with Amazon Aurora} in the {i Amazon Aurora User Guide}} {- \
         Amazon RDS - {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/extended-support.html }Amazon RDS \
         Extended Support with Amazon RDS} in the {i Amazon RDS User Guide}}}\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters\n\n\
        \ Valid Values: [open-source-rds-extended-support | \
         open-source-rds-extended-support-disabled] \n\n\
        \ Default: [open-source-rds-extended-support]"]
  preferred_backup_window : string_ option;
      [@ocaml.doc
        "The daily time range during which automated backups are created if automated backups are \
         enabled, using the \
         {!type-restore_db_cluster_from_snapshot_message.backup_retention_period} parameter.\n\n\
        \ The default is a 30-minute window selected at random from an 8-hour block of time for \
         each Amazon Web Services Region. To view the time blocks available, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/Aurora.Managing.Backups.html#Aurora.Managing.Backups.BackupWindow \
         } Backup window} in the {i Amazon Aurora User Guide}.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be in the format [hh24:mi-hh24:mi].} {- Must be in Universal Coordinated Time \
         (UTC).} {- Must not conflict with the preferred maintenance window.} {- Must be at least \
         30 minutes.}}"]
  backup_retention_period : integer_optional option;
      [@ocaml.doc
        "The number of days for which automated backups are retained. Specify a minimum value of \
         [1].\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters\n\n\
        \ Default: Uses existing setting\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be a value from 1 to 35.}}"]
  performance_insights_retention_period : integer_optional option;
      [@ocaml.doc
        "The number of days to retain Performance Insights data.\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- [7]} {- {i month} * 31, where {i month} is a number of months from 1-23. Examples: \
         [93] (3 months * 31), [341] (11 months * 31), [589] (19 months * 31)} {- [731]}}\n\
        \ Default: [7] days\n\n\
        \ If you specify a retention period that isn't valid, such as [94], Amazon RDS issues an \
         error."]
  performance_insights_kms_key_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services KMS key identifier for encryption of Performance Insights data.\n\n\
        \ The Amazon Web Services KMS key identifier is the key ARN, key ID, alias ARN, or alias \
         name for the KMS key.\n\n\
        \ If you don't specify a value for \
         {!type-restore_db_cluster_from_snapshot_message.performance_insights_kms_key_id}, then \
         Amazon RDS uses your default KMS key. There is a default KMS key for your Amazon Web \
         Services account. Your Amazon Web Services account has a different default KMS key for \
         each Amazon Web Services Region."]
  enable_performance_insights : boolean_optional option;
      [@ocaml.doc "Specifies whether to turn on Performance Insights for the DB cluster."]
  monitoring_role_arn : string_ option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) for the IAM role that permits RDS to send Enhanced \
         Monitoring metrics to Amazon CloudWatch Logs. An example is \
         [arn:aws:iam:123456789012:role/emaccess].\n\n\
        \ If {!type-restore_db_cluster_from_snapshot_message.monitoring_interval} is set to a \
         value other than [0], supply a \
         {!type-restore_db_cluster_from_snapshot_message.monitoring_role_arn} value."]
  monitoring_interval : integer_optional option;
      [@ocaml.doc
        "The interval, in seconds, between points when Enhanced Monitoring metrics are collected \
         for the DB cluster. To turn off collecting Enhanced Monitoring metrics, specify [0].\n\n\
        \ If {!type-restore_db_cluster_from_snapshot_message.monitoring_role_arn} is specified, \
         also set {!type-restore_db_cluster_from_snapshot_message.monitoring_interval} to a value \
         other than [0].\n\n\
        \ Valid Values: [0 | 1 | 5 | 10 | 15 | 30 | 60] \n\n\
        \ Default: [0]"]
  rds_custom_cluster_configuration : rds_custom_cluster_configuration option;
      [@ocaml.doc "Reserved for future use."]
  serverless_v2_scaling_configuration : serverless_v2_scaling_configuration option; [@ocaml.doc ""]
  network_type : string_ option;
      [@ocaml.doc
        "The network type of the DB cluster.\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- [IPV4]} {- [DUAL]}}\n\
        \ The network type is determined by the {!type-db_subnet_group} specified for the DB \
         cluster. A {!type-db_subnet_group} can support only the IPv4 protocol or the IPv4 and the \
         IPv6 protocols ([DUAL]).\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/USER_VPC.WorkingWithRDSInstanceinaVPC.html \
         } Working with a DB instance in a VPC} in the {i Amazon Aurora User Guide.} \n\n\
        \ Valid for: Aurora DB clusters only"]
  publicly_accessible : boolean_optional option;
      [@ocaml.doc
        "Specifies whether the DB cluster is publicly accessible.\n\n\
        \ When the DB cluster is publicly accessible, its Domain Name System (DNS) endpoint \
         resolves to the private IP address from within the DB cluster's virtual private cloud \
         (VPC). It resolves to the public IP address from outside of the DB cluster's VPC. Access \
         to the DB cluster is ultimately controlled by the security group it uses. That public \
         access is not permitted if the security group assigned to the DB cluster doesn't permit \
         it.\n\n\
        \ When the DB cluster isn't publicly accessible, it is an internal DB cluster with a DNS \
         name that resolves to a private IP address.\n\n\
        \ Default: The default behavior varies depending on whether \
         {!type-restore_db_cluster_from_snapshot_message.db_subnet_group_name} is specified.\n\n\
        \ If {!type-restore_db_cluster_from_snapshot_message.db_subnet_group_name} isn't \
         specified, and {!type-restore_db_cluster_from_snapshot_message.publicly_accessible} isn't \
         specified, the following applies:\n\n\
        \ \n\
         {ul {- If the default VPC in the target Region doesn\226\128\153t have an internet \
         gateway attached to it, the DB cluster is private.} {- If the default VPC in the target \
         Region has an internet gateway attached to it, the DB cluster is public.}}\n\
        \ If {!type-restore_db_cluster_from_snapshot_message.db_subnet_group_name} is specified, \
         and {!type-restore_db_cluster_from_snapshot_message.publicly_accessible} isn't specified, \
         the following applies:\n\n\
        \ \n\
         {ul {- If the subnets are part of a VPC that doesn\226\128\153t have an internet gateway \
         attached to it, the DB cluster is private.} {- If the subnets are part of a VPC that has \
         an internet gateway attached to it, the DB cluster is public.}}\n\
        \ Valid for: Aurora DB clusters and Multi-AZ DB clusters"]
  iops : integer_optional option;
      [@ocaml.doc
        "The amount of Provisioned IOPS (input/output operations per second) to be initially \
         allocated for each DB instance in the Multi-AZ DB cluster.\n\n\
        \ For information about valid IOPS values, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/CHAP_Storage.html#USER_PIOPS \
         }Amazon RDS Provisioned IOPS storage} in the {i Amazon RDS User Guide}.\n\n\
        \ Constraints: Must be a multiple between .5 and 50 of the storage amount for the DB \
         instance.\n\n\
        \ Valid for: Aurora DB clusters and Multi-AZ DB clusters"]
  storage_type : string_ option;
      [@ocaml.doc
        "Specifies the storage type to be associated with the DB cluster.\n\n\
        \ When specified for a Multi-AZ DB cluster, a value for the \
         {!type-restore_db_cluster_from_snapshot_message.iops} parameter is required.\n\n\
        \ Valid Values: [aurora], [aurora-iopt1] (Aurora DB clusters); [io1] (Multi-AZ DB \
         clusters)\n\n\
        \ Default: [aurora] (Aurora DB clusters); [io1] (Multi-AZ DB clusters)\n\n\
        \ Valid for: Aurora DB clusters and Multi-AZ DB clusters"]
  db_cluster_instance_class : string_ option;
      [@ocaml.doc
        "The compute and memory capacity of the each DB instance in the Multi-AZ DB cluster, for \
         example db.m6gd.xlarge. Not all DB instance classes are available in all Amazon Web \
         Services Regions, or for all database engines.\n\n\
        \ For the full list of DB instance classes, and availability for your engine, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Concepts.DBInstanceClass.html }DB \
         Instance Class} in the {i Amazon RDS User Guide.} \n\n\
        \ Valid for: Multi-AZ DB clusters only"]
  domain_iam_role_name : string_ option;
      [@ocaml.doc
        "The name of the IAM role to be used when making API calls to the Directory Service.\n\n\
        \ Valid for: Aurora DB clusters only"]
  domain : string_ option;
      [@ocaml.doc
        "The Active Directory directory ID to restore the DB cluster in. The domain must be \
         created prior to this operation. Currently, only MySQL, Microsoft SQL Server, Oracle, and \
         PostgreSQL DB instances can be created in an Active Directory Domain.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/kerberos-authentication.html } \
         Kerberos Authentication} in the {i Amazon RDS User Guide}.\n\n\
        \ Valid for: Aurora DB clusters only"]
  copy_tags_to_snapshot : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to copy all tags from the restored DB cluster to snapshots of the \
         restored DB cluster. The default is not to copy them.\n\n\
        \ Valid for: Aurora DB clusters and Multi-AZ DB clusters"]
  deletion_protection : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to enable deletion protection for the DB cluster. The database can't be \
         deleted when deletion protection is enabled. By default, deletion protection isn't \
         enabled.\n\n\
        \ Valid for: Aurora DB clusters and Multi-AZ DB clusters"]
  db_cluster_parameter_group_name : string_ option;
      [@ocaml.doc
        "The name of the DB cluster parameter group to associate with this DB cluster. If this \
         argument is omitted, the default DB cluster parameter group for the specified engine is \
         used.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If supplied, must match the name of an existing default DB cluster parameter \
         group.} {- Must be 1 to 255 letters, numbers, or hyphens.} {- First character must be a \
         letter.} {- Can't end with a hyphen or contain two consecutive hyphens.}}\n\
        \ Valid for: Aurora DB clusters and Multi-AZ DB clusters"]
  scaling_configuration : scaling_configuration option;
      [@ocaml.doc
        "For DB clusters in [serverless] DB engine mode, the scaling properties of the DB cluster.\n\n\
        \ Valid for: Aurora DB clusters only"]
  engine_mode : string_ option;
      [@ocaml.doc
        "The DB engine mode of the DB cluster, either [provisioned] or [serverless].\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/APIReference/API_CreateDBCluster.html } \
         CreateDBCluster}.\n\n\
        \ Valid for: Aurora DB clusters only"]
  enable_cloudwatch_logs_exports : log_type_list option;
      [@ocaml.doc
        "The list of logs that the restored DB cluster is to export to Amazon CloudWatch Logs. The \
         values in the list depend on the DB engine being used.\n\n\
        \  {b RDS for MySQL} \n\n\
        \ Possible values are [error], [general], [slowquery], and [iam-db-auth-error].\n\n\
        \  {b RDS for PostgreSQL} \n\n\
        \ Possible values are [postgresql], [upgrade], and [iam-db-auth-error].\n\n\
        \  {b Aurora MySQL} \n\n\
        \ Possible values are [audit], [error], [general], [instance], [slowquery], and \
         [iam-db-auth-error].\n\n\
        \  {b Aurora PostgreSQL} \n\n\
        \ Possible value are [instance], [postgresql], and [iam-db-auth-error].\n\n\
        \ For more information about exporting CloudWatch Logs for Amazon RDS, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_LogAccess.html#USER_LogAccess.Procedural.UploadtoCloudWatch \
         }Publishing Database Logs to Amazon CloudWatch Logs} in the {i Amazon RDS User Guide}.\n\n\
        \ For more information about exporting CloudWatch Logs for Amazon Aurora, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/USER_LogAccess.html#USER_LogAccess.Procedural.UploadtoCloudWatch \
         }Publishing Database Logs to Amazon CloudWatch Logs} in the {i Amazon Aurora User \
         Guide}.\n\n\
        \ Valid for: Aurora DB clusters and Multi-AZ DB clusters"]
  backtrack_window : long_optional option;
      [@ocaml.doc
        "The target backtrack window, in seconds. To disable backtracking, set this value to 0.\n\n\
        \  Currently, Backtrack is only supported for Aurora MySQL DB clusters.\n\n\
        \  Default: 0\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If specified, this value must be set to a number from 0 to 259,200 (72 hours).}}\n\
        \ Valid for: Aurora DB clusters only"]
  enable_iam_database_authentication : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to enable mapping of Amazon Web Services Identity and Access Management \
         (IAM) accounts to database accounts. By default, mapping isn't enabled.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/UsingWithRDS.IAMDBAuth.html \
         } IAM Database Authentication} in the {i Amazon Aurora User Guide} or {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/UsingWithRDS.IAMDBAuth.html } IAM \
         database authentication for MariaDB, MySQL, and PostgreSQL} in the {i Amazon RDS User \
         Guide}.\n\n\
        \ Valid for: Aurora DB clusters and Multi-AZ DB clusters"]
  kms_key_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services KMS key identifier to use when restoring an encrypted DB cluster \
         from a DB snapshot or DB cluster snapshot.\n\n\
        \ The Amazon Web Services KMS key identifier is the key ARN, key ID, alias ARN, or alias \
         name for the KMS key. To use a KMS key in a different Amazon Web Services account, \
         specify the key ARN or alias ARN.\n\n\
        \ When you don't specify a value for the \
         {!type-restore_db_cluster_from_snapshot_message.kms_key_id} parameter, then the following \
         occurs:\n\n\
        \ \n\
         {ul {- If the DB snapshot or DB cluster snapshot in \
         {!type-restore_db_cluster_from_snapshot_message.snapshot_identifier} is encrypted, then \
         the restored DB cluster is encrypted using the KMS key that was used to encrypt the DB \
         snapshot or DB cluster snapshot.} {- If the DB snapshot or DB cluster snapshot in \
         {!type-restore_db_cluster_from_snapshot_message.snapshot_identifier} isn't encrypted, \
         then the restored DB cluster isn't encrypted.}}\n\
        \ Valid for: Aurora DB clusters and Multi-AZ DB clusters"]
  tags : tag_list option;
      [@ocaml.doc
        "The tags to be assigned to the restored DB cluster.\n\n\
        \ Valid for: Aurora DB clusters and Multi-AZ DB clusters"]
  vpc_security_group_ids : vpc_security_group_id_list option;
      [@ocaml.doc
        "A list of VPC security groups that the new DB cluster will belong to.\n\n\
        \ Valid for: Aurora DB clusters and Multi-AZ DB clusters"]
  option_group_name : string_ option;
      [@ocaml.doc
        "The name of the option group to use for the restored DB cluster.\n\n\
        \ DB clusters are associated with a default option group that can't be modified."]
  database_name : string_ option;
      [@ocaml.doc
        "The database name for the restored DB cluster.\n\n\
        \ Valid for: Aurora DB clusters and Multi-AZ DB clusters"]
  db_subnet_group_name : string_ option;
      [@ocaml.doc
        "The name of the DB subnet group to use for the new DB cluster.\n\n\
        \ Constraints: If supplied, must match the name of an existing DB subnet group.\n\n\
        \ Example: [mydbsubnetgroup] \n\n\
        \ Valid for: Aurora DB clusters and Multi-AZ DB clusters"]
  port : integer_optional option;
      [@ocaml.doc
        "The port number on which the new DB cluster accepts connections.\n\n\
        \ Constraints: This value must be [1150-65535] \n\n\
        \ Default: The same port as the original DB cluster.\n\n\
        \ Valid for: Aurora DB clusters and Multi-AZ DB clusters"]
  engine_version : string_ option;
      [@ocaml.doc
        "The version of the database engine to use for the new DB cluster. If you don't specify an \
         engine version, the default version for the database engine in the Amazon Web Services \
         Region is used.\n\n\
        \ To list all of the available engine versions for Aurora MySQL, use the following \
         command:\n\n\
        \  [aws rds describe-db-engine-versions --engine aurora-mysql --query \
         \"DBEngineVersions\\[\\].EngineVersion\"] \n\n\
        \ To list all of the available engine versions for Aurora PostgreSQL, use the following \
         command:\n\n\
        \  [aws rds describe-db-engine-versions --engine aurora-postgresql --query \
         \"DBEngineVersions\\[\\].EngineVersion\"] \n\n\
        \ To list all of the available engine versions for RDS for MySQL, use the following \
         command:\n\n\
        \  [aws rds describe-db-engine-versions --engine mysql --query \
         \"DBEngineVersions\\[\\].EngineVersion\"] \n\n\
        \ To list all of the available engine versions for RDS for PostgreSQL, use the following \
         command:\n\n\
        \  [aws rds describe-db-engine-versions --engine postgres --query \
         \"DBEngineVersions\\[\\].EngineVersion\"] \n\n\
        \  {b Aurora MySQL} \n\n\
        \ See {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/AuroraMySQL.Updates.html \
         }Database engine updates for Amazon Aurora MySQL} in the {i Amazon Aurora User Guide}.\n\n\
        \  {b Aurora PostgreSQL} \n\n\
        \ See {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/AuroraPostgreSQL.Updates.20180305.html \
         }Amazon Aurora PostgreSQL releases and engine versions} in the {i Amazon Aurora User \
         Guide}.\n\n\
        \  {b MySQL} \n\n\
        \ See {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/CHAP_MySQL.html#MySQL.Concepts.VersionMgmt \
         }Amazon RDS for MySQL} in the {i Amazon RDS User Guide.} \n\n\
        \  {b PostgreSQL} \n\n\
        \ See {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/CHAP_PostgreSQL.html#PostgreSQL.Concepts \
         }Amazon RDS for PostgreSQL versions and extensions} in the {i Amazon RDS User Guide.} \n\n\
        \ Valid for: Aurora DB clusters and Multi-AZ DB clusters"]
  engine : string_;
      [@ocaml.doc
        "The database engine to use for the new DB cluster.\n\n\
        \ Default: The same as source\n\n\
        \ Constraint: Must be compatible with the engine of the source\n\n\
        \ Valid for: Aurora DB clusters and Multi-AZ DB clusters"]
  snapshot_identifier : string_;
      [@ocaml.doc
        "The identifier for the DB snapshot or DB cluster snapshot to restore from.\n\n\
        \ You can use either the name or the Amazon Resource Name (ARN) to specify a DB cluster \
         snapshot. However, you can use only the ARN to specify a DB snapshot.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match the identifier of an existing Snapshot.}}\n\
        \ Valid for: Aurora DB clusters and Multi-AZ DB clusters"]
  db_cluster_identifier : string_;
      [@ocaml.doc
        "The name of the DB cluster to create from the DB snapshot or DB cluster snapshot. This \
         parameter isn't case-sensitive.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must contain from 1 to 63 letters, numbers, or hyphens} {- First character must be \
         a letter} {- Can't end with a hyphen or contain two consecutive hyphens}}\n\
        \ Example: [my-snapshot-id] \n\n\
        \ Valid for: Aurora DB clusters and Multi-AZ DB clusters"]
  availability_zones : availability_zones option;
      [@ocaml.doc
        "Provides the list of Availability Zones (AZs) where instances in the restored DB cluster \
         can be created.\n\n\
        \ Valid for: Aurora DB clusters only"]
}
[@@ocaml.doc ""]

type nonrec restore_db_cluster_from_s3_result = { db_cluster : db_cluster option [@ocaml.doc ""] }
[@@ocaml.doc ""]

type nonrec restore_db_cluster_from_s3_message = {
  tag_specifications : tag_specification_list option;
      [@ocaml.doc
        "Tags to assign to resources associated with the DB cluster.\n\n\
        \ Valid Values: \n\n\
        \ \n\
         {ul {- [cluster-auto-backup] - The DB cluster's automated backup.}}"]
  engine_lifecycle_support : string_ option;
      [@ocaml.doc
        "The life cycle type for this DB cluster.\n\n\
        \  By default, this value is set to [open-source-rds-extended-support], which enrolls your \
         DB cluster into Amazon RDS Extended Support. At the end of standard support, you can \
         avoid charges for Extended Support by setting the value to \
         [open-source-rds-extended-support-disabled]. In this case, RDS automatically upgrades \
         your restored DB cluster to a higher engine version, if the major engine version is past \
         its end of standard support date.\n\n\
        \  You can use this setting to enroll your DB cluster into Amazon RDS Extended Support. \
         With RDS Extended Support, you can run the selected major engine version on your DB \
         cluster past the end of standard support for that engine version. For more information, \
         see the following sections:\n\n\
        \ \n\
         {ul {- Amazon Aurora - {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/extended-support.html \
         }Amazon RDS Extended Support with Amazon Aurora} in the {i Amazon Aurora User Guide}} {- \
         Amazon RDS - {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/extended-support.html }Amazon RDS \
         Extended Support with Amazon RDS} in the {i Amazon RDS User Guide}}}\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters\n\n\
        \ Valid Values: [open-source-rds-extended-support | \
         open-source-rds-extended-support-disabled] \n\n\
        \ Default: [open-source-rds-extended-support]"]
  master_user_secret_kms_key_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services KMS key identifier to encrypt a secret that is automatically \
         generated and managed in Amazon Web Services Secrets Manager.\n\n\
        \ This setting is valid only if the master user password is managed by RDS in Amazon Web \
         Services Secrets Manager for the DB cluster.\n\n\
        \ The Amazon Web Services KMS key identifier is the key ARN, key ID, alias ARN, or alias \
         name for the KMS key. To use a KMS key in a different Amazon Web Services account, \
         specify the key ARN or alias ARN.\n\n\
        \ If you don't specify \
         {!type-restore_db_cluster_from_s3_message.master_user_secret_kms_key_id}, then the \
         [aws/secretsmanager] KMS key is used to encrypt the secret. If the secret is in a \
         different Amazon Web Services account, then you can't use the [aws/secretsmanager] KMS \
         key to encrypt the secret, and you must use a customer managed KMS key.\n\n\
        \ There is a default KMS key for your Amazon Web Services account. Your Amazon Web \
         Services account has a different default KMS key for each Amazon Web Services Region."]
  manage_master_user_password : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to manage the master user password with Amazon Web Services Secrets \
         Manager.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/rds-secrets-manager.html }Password \
         management with Amazon Web Services Secrets Manager} in the {i Amazon RDS User Guide} and \
         {{: https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/rds-secrets-manager.html \
         }Password management with Amazon Web Services Secrets Manager} in the {i Amazon Aurora \
         User Guide.} \n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Can't manage the master user password with Amazon Web Services Secrets Manager if \
         {!type-restore_db_cluster_from_s3_message.master_user_password} is specified.}}"]
  serverless_v2_scaling_configuration : serverless_v2_scaling_configuration option; [@ocaml.doc ""]
  network_type : string_ option;
      [@ocaml.doc
        "The network type of the DB cluster.\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- [IPV4]} {- [DUAL]}}\n\
        \ The network type is determined by the {!type-db_subnet_group} specified for the DB \
         cluster. A {!type-db_subnet_group} can support only the IPv4 protocol or the IPv4 and the \
         IPv6 protocols ([DUAL]).\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/USER_VPC.WorkingWithRDSInstanceinaVPC.html \
         } Working with a DB instance in a VPC} in the {i Amazon Aurora User Guide.}"]
  storage_type : string_ option;
      [@ocaml.doc
        "Specifies the storage type to be associated with the DB cluster.\n\n\
        \ Valid Values: [aurora], [aurora-iopt1] \n\n\
        \ Default: [aurora] \n\n\
        \ Valid for: Aurora DB clusters only"]
  domain_iam_role_name : string_ option;
      [@ocaml.doc
        "Specify the name of the IAM role to be used when making API calls to the Directory \
         Service."]
  domain : string_ option;
      [@ocaml.doc
        "Specify the Active Directory directory ID to restore the DB cluster in. The domain must \
         be created prior to this operation.\n\n\
        \ For Amazon Aurora DB clusters, Amazon RDS can use Kerberos Authentication to \
         authenticate users that connect to the DB cluster. For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/kerberos-authentication.html \
         }Kerberos Authentication} in the {i Amazon Aurora User Guide}."]
  copy_tags_to_snapshot : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to copy all tags from the restored DB cluster to snapshots of the \
         restored DB cluster. The default is not to copy them."]
  deletion_protection : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to enable deletion protection for the DB cluster. The database can't be \
         deleted when deletion protection is enabled. By default, deletion protection isn't \
         enabled."]
  enable_cloudwatch_logs_exports : log_type_list option;
      [@ocaml.doc
        "The list of logs that the restored DB cluster is to export to CloudWatch Logs. The values \
         in the list depend on the DB engine being used.\n\n\
        \  {b Aurora MySQL} \n\n\
        \ Possible values are [audit], [error], [general], [instance], [slowquery], and \
         [iam-db-auth-error].\n\n\
        \  {b Aurora PostgreSQL} \n\n\
        \ Possible value are [instance], [postgresql], and [iam-db-auth-error].\n\n\
        \ For more information about exporting CloudWatch Logs for Amazon RDS, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_LogAccess.html#USER_LogAccess.Procedural.UploadtoCloudWatch \
         }Publishing Database Logs to Amazon CloudWatch Logs} in the {i Amazon RDS User Guide}.\n\n\
        \ For more information about exporting CloudWatch Logs for Amazon Aurora, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/USER_LogAccess.html#USER_LogAccess.Procedural.UploadtoCloudWatch \
         }Publishing Database Logs to Amazon CloudWatch Logs} in the {i Amazon Aurora User Guide}."]
  backtrack_window : long_optional option;
      [@ocaml.doc
        "The target backtrack window, in seconds. To disable backtracking, set this value to 0.\n\n\
        \  Currently, Backtrack is only supported for Aurora MySQL DB clusters.\n\n\
        \  Default: 0\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If specified, this value must be set to a number from 0 to 259,200 (72 hours).}}"]
  s3_ingestion_role_arn : string_;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the Amazon Web Services Identity and Access Management \
         (IAM) role that authorizes Amazon RDS to access the Amazon S3 bucket on your behalf."]
  s3_prefix : string_ option;
      [@ocaml.doc
        "The prefix for all of the file names that contain the data used to create the Amazon \
         Aurora DB cluster. If you do not specify a {b SourceS3Prefix} value, then the Amazon \
         Aurora DB cluster is created by using all of the files in the Amazon S3 bucket."]
  s3_bucket_name : string_;
      [@ocaml.doc
        "The name of the Amazon S3 bucket that contains the data used to create the Amazon Aurora \
         DB cluster."]
  source_engine_version : string_;
      [@ocaml.doc
        "The version of the database that the backup files were created from.\n\n\
        \ MySQL versions 5.7 and 8.0 are supported.\n\n\
        \ Example: [5.7.40], [8.0.28]"]
  source_engine : string_;
      [@ocaml.doc
        "The identifier for the database engine that was backed up to create the files stored in \
         the Amazon S3 bucket.\n\n\
        \ Valid Values: [mysql]"]
  enable_iam_database_authentication : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to enable mapping of Amazon Web Services Identity and Access Management \
         (IAM) accounts to database accounts. By default, mapping isn't enabled.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/UsingWithRDS.IAMDBAuth.html \
         } IAM Database Authentication} in the {i Amazon Aurora User Guide}."]
  kms_key_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services KMS key identifier for an encrypted DB cluster.\n\n\
        \ The Amazon Web Services KMS key identifier is the key ARN, key ID, alias ARN, or alias \
         name for the KMS key. To use a KMS key in a different Amazon Web Services account, \
         specify the key ARN or alias ARN.\n\n\
        \ If the StorageEncrypted parameter is enabled, and you do not specify a value for the \
         {!type-restore_db_cluster_from_s3_message.kms_key_id} parameter, then Amazon RDS will use \
         your default KMS key. There is a default KMS key for your Amazon Web Services account. \
         Your Amazon Web Services account has a different default KMS key for each Amazon Web \
         Services Region."]
  storage_encrypted : boolean_optional option;
      [@ocaml.doc "Specifies whether the restored DB cluster is encrypted."]
  tags : tag_list option; [@ocaml.doc ""]
  preferred_maintenance_window : string_ option;
      [@ocaml.doc
        "The weekly time range during which system maintenance can occur, in Universal Coordinated \
         Time (UTC).\n\n\
        \ Format: [ddd:hh24:mi-ddd:hh24:mi] \n\n\
        \ The default is a 30-minute window selected at random from an 8-hour block of time for \
         each Amazon Web Services Region, occurring on a random day of the week. To see the time \
         blocks available, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/USER_UpgradeDBInstance.Maintenance.html#AdjustingTheMaintenanceWindow.Aurora \
         } Adjusting the Preferred Maintenance Window} in the {i Amazon Aurora User Guide}.\n\n\
        \ Valid Days: Mon, Tue, Wed, Thu, Fri, Sat, Sun.\n\n\
        \ Constraints: Minimum 30-minute window."]
  preferred_backup_window : string_ option;
      [@ocaml.doc
        "The daily time range during which automated backups are created if automated backups are \
         enabled using the {!type-restore_db_cluster_from_s3_message.backup_retention_period} \
         parameter.\n\n\
        \ The default is a 30-minute window selected at random from an 8-hour block of time for \
         each Amazon Web Services Region. To view the time blocks available, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/Aurora.Managing.Backups.html#Aurora.Managing.Backups.BackupWindow \
         } Backup window} in the {i Amazon Aurora User Guide}.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be in the format [hh24:mi-hh24:mi].} {- Must be in Universal Coordinated Time \
         (UTC).} {- Must not conflict with the preferred maintenance window.} {- Must be at least \
         30 minutes.}}"]
  option_group_name : string_ option;
      [@ocaml.doc
        "A value that indicates that the restored DB cluster should be associated with the \
         specified option group.\n\n\
        \ Permanent options can't be removed from an option group. An option group can't be \
         removed from a DB cluster once it is associated with a DB cluster."]
  master_user_password : sensitive_string option;
      [@ocaml.doc
        "The password for the master database user. This password can contain any printable ASCII \
         character except \"/\", \"\"\", or \"\\@\".\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must contain from 8 to 41 characters.} {- Can't be specified if \
         {!type-restore_db_cluster_from_s3_message.manage_master_user_password} is turned on.}}"]
  master_username : string_;
      [@ocaml.doc
        "The name of the master user for the restored DB cluster.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be 1 to 16 letters or numbers.} {- First character must be a letter.} {- \
         Can't be a reserved word for the chosen database engine.}}"]
  port : integer_optional option;
      [@ocaml.doc
        "The port number on which the instances in the restored DB cluster accept connections.\n\n\
        \ Default: [3306]"]
  engine_version : string_ option;
      [@ocaml.doc
        "The version number of the database engine to use.\n\n\
        \ To list all of the available engine versions for [aurora-mysql] (Aurora MySQL), use the \
         following command:\n\n\
        \  [aws rds describe-db-engine-versions --engine aurora-mysql --query \
         \"DBEngineVersions\\[\\].EngineVersion\"] \n\n\
        \  {b Aurora MySQL} \n\n\
        \ Examples: [5.7.mysql_aurora.2.12.0], [8.0.mysql_aurora.3.04.0]"]
  engine : string_;
      [@ocaml.doc
        "The name of the database engine to be used for this DB cluster.\n\n\
        \ Valid Values: [aurora-mysql] (for Aurora MySQL)"]
  db_subnet_group_name : string_ option;
      [@ocaml.doc
        "A DB subnet group to associate with the restored DB cluster.\n\n\
        \ Constraints: If supplied, must match the name of an existing DBSubnetGroup.\n\n\
        \ Example: [mydbsubnetgroup]"]
  vpc_security_group_ids : vpc_security_group_id_list option;
      [@ocaml.doc "A list of EC2 VPC security groups to associate with the restored DB cluster."]
  db_cluster_parameter_group_name : string_ option;
      [@ocaml.doc
        "The name of the DB cluster parameter group to associate with the restored DB cluster. If \
         this argument is omitted, the default parameter group for the engine version is used.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If supplied, must match the name of an existing DBClusterParameterGroup.}}"]
  db_cluster_identifier : string_;
      [@ocaml.doc
        "The name of the DB cluster to create from the source data in the Amazon S3 bucket. This \
         parameter isn't case-sensitive.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must contain from 1 to 63 letters, numbers, or hyphens.} {- First character must \
         be a letter.} {- Can't end with a hyphen or contain two consecutive hyphens.}}\n\
        \ Example: [my-cluster1]"]
  database_name : string_ option; [@ocaml.doc "The database name for the restored DB cluster."]
  character_set_name : string_ option;
      [@ocaml.doc
        "A value that indicates that the restored DB cluster should be associated with the \
         specified CharacterSet."]
  backup_retention_period : integer_optional option;
      [@ocaml.doc
        "The number of days for which automated backups of the restored DB cluster are retained. \
         You must specify a minimum value of 1.\n\n\
        \ Default: 1\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be a value from 1 to 35}}"]
  availability_zones : availability_zones option;
      [@ocaml.doc
        "A list of Availability Zones (AZs) where instances in the restored DB cluster can be \
         created."]
}
[@@ocaml.doc ""]

type nonrec invalid_db_subnet_group_state_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The DB subnet group cannot be deleted because it's in use."]

type nonrec pending_maintenance_action = {
  description : string_ option;
      [@ocaml.doc "A description providing more detail about the maintenance action."]
  current_apply_date : t_stamp option;
      [@ocaml.doc
        "The effective date when the pending maintenance action is applied to the resource. This \
         date takes into account opt-in requests received from the [ApplyPendingMaintenanceAction] \
         API, the {!type-pending_maintenance_action.auto_applied_after_date}, and the \
         {!type-pending_maintenance_action.forced_apply_date}. This value is blank if an opt-in \
         request has not been received and nothing has been specified as \
         {!type-pending_maintenance_action.auto_applied_after_date} or \
         {!type-pending_maintenance_action.forced_apply_date}."]
  opt_in_status : string_ option;
      [@ocaml.doc "Indicates the type of opt-in request that has been received for the resource."]
  forced_apply_date : t_stamp option;
      [@ocaml.doc
        "The date when the maintenance action is automatically applied.\n\n\
        \ On this date, the maintenance action is applied to the resource as soon as possible, \
         regardless of the maintenance window for the resource. There might be a delay of one or \
         more days from this date before the maintenance action is applied."]
  auto_applied_after_date : t_stamp option;
      [@ocaml.doc
        "The date of the maintenance window when the action is applied. The maintenance action is \
         applied to the resource during its first maintenance window after this date."]
  action : string_ option;
      [@ocaml.doc
        "The type of pending maintenance action that is available for the resource. \n\n\
        \ For more information about maintenance actions, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_UpgradeDBInstance.Maintenance.html \
         }Maintaining a DB instance}.\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- [ca-certificate-rotation]} {- [db-upgrade]} {- [hardware-maintenance]} {- \
         [os-upgrade]} {- [serverless-platform-version-update]} {- [system-update]}}\n\
        \ For more information about these actions, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/USER_UpgradeDBInstance.Maintenance.html#maintenance-actions-aurora \
         }Maintenance actions for Amazon Aurora} or {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_UpgradeDBInstance.Maintenance.html#maintenance-actions-rds \
         }Maintenance actions for Amazon RDS}."]
}
[@@ocaml.doc "Provides information about a pending maintenance action for a resource."]

type nonrec pending_maintenance_action_details = pending_maintenance_action list [@@ocaml.doc ""]

type nonrec resource_pending_maintenance_actions = {
  pending_maintenance_action_details : pending_maintenance_action_details option;
      [@ocaml.doc
        "A list that provides details about the pending maintenance actions for the resource."]
  resource_identifier : string_ option;
      [@ocaml.doc "The ARN of the resource that has pending maintenance actions."]
}
[@@ocaml.doc "Describes the pending maintenance actions for a resource."]

type nonrec potentially_sensitive_parameter_value = string [@@ocaml.doc ""]

type nonrec apply_method = Pending_reboot [@ocaml.doc ""] | Immediate [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec parameter = {
  supported_engine_modes : engine_mode_list option; [@ocaml.doc "The valid DB engine modes."]
  apply_method : apply_method option; [@ocaml.doc "Indicates when to apply parameter updates."]
  minimum_engine_version : string_ option;
      [@ocaml.doc "The earliest engine version to which the parameter can apply."]
  is_modifiable : boolean_ option;
      [@ocaml.doc
        "Indicates whether ([true]) or not ([false]) the parameter can be modified. Some \
         parameters have security or operational implications that prevent them from being \
         changed."]
  allowed_values : string_ option;
      [@ocaml.doc "Specifies the valid range of values for the parameter."]
  data_type : string_ option; [@ocaml.doc "Specifies the valid data type for the parameter."]
  apply_type : string_ option; [@ocaml.doc "Specifies the engine specific parameters type."]
  source : string_ option; [@ocaml.doc "The source of the parameter value."]
  description : string_ option; [@ocaml.doc "Provides a description of the parameter."]
  parameter_value : potentially_sensitive_parameter_value option;
      [@ocaml.doc "The value of the parameter."]
  parameter_name : string_ option; [@ocaml.doc "The name of the parameter."]
}
[@@ocaml.doc
  "This data type is used as a request parameter in the [ModifyDBParameterGroup] and \
   [ResetDBParameterGroup] actions.\n\n\
  \ This data type is used as a response element in the [DescribeEngineDefaultParameters] and \
   [DescribeDBParameters] actions."]

type nonrec parameters_list = parameter list [@@ocaml.doc ""]

type nonrec reset_db_parameter_group_message = {
  parameters : parameters_list option;
      [@ocaml.doc
        "To reset the entire DB parameter group, specify the {!type-db_parameter_group} name and \
         {!type-reset_db_parameter_group_message.reset_all_parameters} parameters. To reset \
         specific parameters, provide a list of the following: [ParameterName] and \
         {!type-apply_method}. A maximum of 20 parameters can be modified in a single request.\n\n\
        \  {b MySQL} \n\n\
        \ Valid Values (for Apply method): [immediate] | [pending-reboot] \n\n\
        \ You can use the immediate value with dynamic parameters only. You can use the \
         [pending-reboot] value for both dynamic and static parameters, and changes are applied \
         when DB instance reboots.\n\n\
        \  {b MariaDB} \n\n\
        \ Valid Values (for Apply method): [immediate] | [pending-reboot] \n\n\
        \ You can use the immediate value with dynamic parameters only. You can use the \
         [pending-reboot] value for both dynamic and static parameters, and changes are applied \
         when DB instance reboots.\n\n\
        \  {b Oracle} \n\n\
        \ Valid Values (for Apply method): [pending-reboot]"]
  reset_all_parameters : boolean_ option;
      [@ocaml.doc
        "Specifies whether to reset all parameters in the DB parameter group to default values. By \
         default, all parameters in the DB parameter group are reset to default values."]
  db_parameter_group_name : string_;
      [@ocaml.doc
        "The name of the DB parameter group.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match the name of an existing {!type-db_parameter_group}.}}"]
}
[@@ocaml.doc ""]

type nonrec invalid_db_parameter_group_state_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The DB parameter group is in use or is in an invalid state. If you are attempting to delete the \
   parameter group, you can't delete it when the parameter group is in this state."]

type nonrec db_parameter_group_name_message = {
  db_parameter_group_name : string_ option; [@ocaml.doc "The name of the DB parameter group."]
}
[@@ocaml.doc
  "Contains the result of a successful invocation of the [ModifyDBParameterGroup] or \
   [ResetDBParameterGroup] operation."]

type nonrec reset_db_cluster_parameter_group_message = {
  parameters : parameters_list option;
      [@ocaml.doc
        "A list of parameter names in the DB cluster parameter group to reset to the default \
         values. You can't use this parameter if the \
         {!type-reset_db_cluster_parameter_group_message.reset_all_parameters} parameter is \
         enabled."]
  reset_all_parameters : boolean_ option;
      [@ocaml.doc
        "Specifies whether to reset all parameters in the DB cluster parameter group to their \
         default values. You can't use this parameter if there is a list of parameter names \
         specified for the {!type-reset_db_cluster_parameter_group_message.parameters} parameter."]
  db_cluster_parameter_group_name : string_;
      [@ocaml.doc "The name of the DB cluster parameter group to reset."]
}
[@@ocaml.doc ""]

type nonrec db_cluster_parameter_group_name_message = {
  db_cluster_parameter_group_name : string_ option;
      [@ocaml.doc
        "The name of the DB cluster parameter group.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be 1 to 255 letters or numbers.} {- First character must be a letter} {- \
         Can't end with a hyphen or contain two consecutive hyphens}}\n\
        \  This value is stored as a lowercase string."]
}
[@@ocaml.doc ""]

type nonrec reserved_db_instances_offering_not_found_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "Specified offering does not exist."]

type nonrec recurring_charge = {
  recurring_charge_frequency : string_ option; [@ocaml.doc "The frequency of the recurring charge."]
  recurring_charge_amount : double option; [@ocaml.doc "The amount of the recurring charge."]
}
[@@ocaml.doc
  "This data type is used as a response element in the [DescribeReservedDBInstances] and \
   [DescribeReservedDBInstancesOfferings] actions."]

type nonrec recurring_charge_list = recurring_charge list [@@ocaml.doc ""]

type nonrec reserved_db_instances_offering = {
  recurring_charges : recurring_charge_list option;
      [@ocaml.doc "The recurring price charged to run this reserved DB instance."]
  multi_a_z : boolean_ option;
      [@ocaml.doc "Indicates whether the offering applies to Multi-AZ deployments."]
  offering_type : string_ option; [@ocaml.doc "The offering type."]
  product_description : string_ option; [@ocaml.doc "The database engine used by the offering."]
  currency_code : string_ option;
      [@ocaml.doc "The currency code for the reserved DB instance offering."]
  usage_price : double option; [@ocaml.doc "The hourly price charged for this offering."]
  fixed_price : double option; [@ocaml.doc "The fixed price charged for this offering."]
  duration : integer option; [@ocaml.doc "The duration of the offering in seconds."]
  db_instance_class : string_ option;
      [@ocaml.doc "The DB instance class for the reserved DB instance."]
  reserved_db_instances_offering_id : string_ option; [@ocaml.doc "The offering identifier."]
}
[@@ocaml.doc
  "This data type is used as a response element in the [DescribeReservedDBInstancesOfferings] \
   action."]

type nonrec reserved_db_instances_offering_list = reserved_db_instances_offering list
[@@ocaml.doc ""]

type nonrec reserved_db_instances_offering_message = {
  reserved_db_instances_offerings : reserved_db_instances_offering_list option;
      [@ocaml.doc "A list of reserved DB instance offerings."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by {!type-max_records}."]
}
[@@ocaml.doc
  "Contains the result of a successful invocation of the [DescribeReservedDBInstancesOfferings] \
   action."]

type nonrec reserved_db_instance_quota_exceeded_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "Request would exceed the user's DB Instance quota."]

type nonrec reserved_db_instance_not_found_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The specified reserved DB Instance not found."]

type nonrec reserved_db_instance = {
  lease_id : string_ option;
      [@ocaml.doc
        "The unique identifier for the lease associated with the reserved DB instance.\n\n\
        \  Amazon Web Services Support might request the lease ID for an issue related to a \
         reserved DB instance."]
  reserved_db_instance_arn : string_ option;
      [@ocaml.doc "The Amazon Resource Name (ARN) for the reserved DB instance."]
  recurring_charges : recurring_charge_list option;
      [@ocaml.doc "The recurring price charged to run this reserved DB instance."]
  state : string_ option; [@ocaml.doc "The state of the reserved DB instance."]
  multi_a_z : boolean_ option;
      [@ocaml.doc "Indicates whether the reservation applies to Multi-AZ deployments."]
  offering_type : string_ option; [@ocaml.doc "The offering type of this reserved DB instance."]
  product_description : string_ option; [@ocaml.doc "The description of the reserved DB instance."]
  db_instance_count : integer option; [@ocaml.doc "The number of reserved DB instances."]
  currency_code : string_ option; [@ocaml.doc "The currency code for the reserved DB instance."]
  usage_price : double option;
      [@ocaml.doc "The hourly price charged for this reserved DB instance."]
  fixed_price : double option; [@ocaml.doc "The fixed price charged for this reserved DB instance."]
  duration : integer option; [@ocaml.doc "The duration of the reservation in seconds."]
  start_time : t_stamp option; [@ocaml.doc "The time the reservation started."]
  db_instance_class : string_ option;
      [@ocaml.doc "The DB instance class for the reserved DB instance."]
  reserved_db_instances_offering_id : string_ option; [@ocaml.doc "The offering identifier."]
  reserved_db_instance_id : string_ option; [@ocaml.doc "The unique identifier for the reservation."]
}
[@@ocaml.doc
  "This data type is used as a response element in the [DescribeReservedDBInstances] and \
   [PurchaseReservedDBInstancesOffering] actions."]

type nonrec reserved_db_instance_list = reserved_db_instance list [@@ocaml.doc ""]

type nonrec reserved_db_instance_message = {
  reserved_db_instances : reserved_db_instance_list option;
      [@ocaml.doc "A list of reserved DB instances."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by {!type-max_records}."]
}
[@@ocaml.doc
  "Contains the result of a successful invocation of the [DescribeReservedDBInstances] action."]

type nonrec reserved_db_instance_already_exists_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "User already has a reservation with the given identifier."]

type nonrec key_list = string_ list [@@ocaml.doc ""]

type nonrec remove_tags_from_resource_message = {
  tag_keys : key_list; [@ocaml.doc "The tag key (name) of the tag to be removed."]
  resource_name : string_;
      [@ocaml.doc
        "The Amazon RDS resource that the tags are removed from. This value is an Amazon Resource \
         Name (ARN). For information about creating an ARN, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_Tagging.ARN.html#USER_Tagging.ARN.Constructing \
         } Constructing an ARN for Amazon RDS} in the {i Amazon RDS User Guide.}"]
}
[@@ocaml.doc ""]

type nonrec invalid_db_cluster_endpoint_state_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The requested operation can't be performed on the endpoint while the endpoint is in this state."]

type nonrec integration_not_found_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The specified integration could not be found."]

type nonrec db_snapshot_tenant_database_not_found_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The specified snapshot tenant database wasn't found."]

type nonrec db_shard_group_not_found_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The specified DB shard group name wasn't found."]

type nonrec db_proxy_target_group_not_found_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The specified target group isn't available for a proxy owned by your Amazon Web Services \
   account in the specified Amazon Web Services Region."]

type nonrec db_proxy_not_found_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "The specified proxy name doesn't correspond to a proxy owned by your Amazon Web Services \
   account in the specified Amazon Web Services Region."]

type nonrec db_proxy_endpoint_not_found_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The DB proxy endpoint doesn't exist."]

type nonrec event_categories_list = string_ list [@@ocaml.doc ""]

type nonrec event_subscription = {
  event_subscription_arn : string_ option;
      [@ocaml.doc "The Amazon Resource Name (ARN) for the event subscription."]
  enabled : boolean_ option;
      [@ocaml.doc
        "Specifies whether the subscription is enabled. True indicates the subscription is enabled."]
  event_categories_list : event_categories_list option;
      [@ocaml.doc "A list of event categories for the RDS event notification subscription."]
  source_ids_list : source_ids_list option;
      [@ocaml.doc "A list of source IDs for the RDS event notification subscription."]
  source_type : string_ option;
      [@ocaml.doc "The source type for the RDS event notification subscription."]
  subscription_creation_time : string_ option;
      [@ocaml.doc "The time the RDS event notification subscription was created."]
  status : string_ option;
      [@ocaml.doc
        "The status of the RDS event notification subscription.\n\n\
        \ Constraints:\n\n\
        \ Can be one of the following: creating | modifying | deleting | active | no-permission | \
         topic-not-exist\n\n\
        \ The status \"no-permission\" indicates that RDS no longer has permission to post to the \
         SNS topic. The status \"topic-not-exist\" indicates that the topic was deleted after the \
         subscription was created."]
  sns_topic_arn : string_ option;
      [@ocaml.doc "The topic ARN of the RDS event notification subscription."]
  cust_subscription_id : string_ option; [@ocaml.doc "The RDS event notification subscription Id."]
  customer_aws_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services customer account associated with the RDS event notification \
         subscription."]
}
[@@ocaml.doc
  "Contains the results of a successful invocation of the [DescribeEventSubscriptions] action."]

type nonrec remove_source_identifier_from_subscription_result = {
  event_subscription : event_subscription option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec remove_source_identifier_from_subscription_message = {
  source_identifier : string_;
      [@ocaml.doc
        "The source identifier to be removed from the subscription, such as the {b DB instance \
         identifier} for a DB instance or the name of a security group."]
  subscription_name : string_;
      [@ocaml.doc
        "The name of the RDS event notification subscription you want to remove a source \
         identifier from."]
}
[@@ocaml.doc ""]

type nonrec remove_role_from_db_instance_message = {
  feature_name : string_;
      [@ocaml.doc
        "The name of the feature for the DB instance that the IAM role is to be disassociated \
         from. For information about supported feature names, see {!type-db_engine_version}."]
  role_arn : string_;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the IAM role to disassociate from the DB instance, for \
         example, [arn:aws:iam::123456789012:role/AccessRole]."]
  db_instance_identifier : string_;
      [@ocaml.doc "The name of the DB instance to disassociate the IAM role from."]
}
[@@ocaml.doc ""]

type nonrec db_instance_role_not_found_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The specified [RoleArn] value doesn't match the specified feature for the DB instance."]

type nonrec remove_role_from_db_cluster_message = {
  feature_name : string_ option;
      [@ocaml.doc
        "The name of the feature for the DB cluster that the IAM role is to be disassociated from. \
         For information about supported feature names, see {!type-db_engine_version}."]
  role_arn : string_;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the IAM role to disassociate from the Aurora DB \
         cluster, for example [arn:aws:iam::123456789012:role/AuroraAccessRole]."]
  db_cluster_identifier : string_;
      [@ocaml.doc "The name of the DB cluster to disassociate the IAM role from."]
}
[@@ocaml.doc ""]

type nonrec db_cluster_role_not_found_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "The specified IAM role Amazon Resource Name (ARN) isn't associated with the specified DB \
   cluster."]

type nonrec remove_from_global_cluster_result = {
  global_cluster : global_cluster option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec remove_from_global_cluster_message = {
  db_cluster_identifier : string_;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) identifying the cluster that was detached from the Aurora \
         global database cluster."]
  global_cluster_identifier : global_cluster_identifier;
      [@ocaml.doc "The cluster identifier to detach from the Aurora global database cluster."]
}
[@@ocaml.doc ""]

type nonrec register_db_proxy_targets_response = {
  db_proxy_targets : target_list option;
      [@ocaml.doc
        "One or more {!type-db_proxy_target} objects that are created when you register targets \
         with a target group."]
}
[@@ocaml.doc ""]

type nonrec db_proxy_name = string [@@ocaml.doc ""]

type nonrec db_proxy_target_group_name = string [@@ocaml.doc ""]

type nonrec register_db_proxy_targets_request = {
  db_cluster_identifiers : string_list option; [@ocaml.doc "One or more DB cluster identifiers."]
  db_instance_identifiers : string_list option; [@ocaml.doc "One or more DB instance identifiers."]
  target_group_name : db_proxy_target_group_name option;
      [@ocaml.doc "The identifier of the {!type-db_proxy_target_group}."]
  db_proxy_name : db_proxy_name;
      [@ocaml.doc
        "The identifier of the {!type-db_proxy} that is associated with the \
         {!type-db_proxy_target_group}."]
}
[@@ocaml.doc ""]

type nonrec invalid_db_proxy_state_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The requested operation can't be performed while the proxy is in this state."]

type nonrec insufficient_available_i_ps_in_subnet_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The requested operation can't be performed because there aren't enough available IP addresses \
   in the proxy's subnets. Add more CIDR blocks to the VPC or remove IP address that aren't \
   required from the subnets."]

type nonrec db_proxy_target_already_registered_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The proxy is already associated with the specified RDS DB instance or Aurora DB cluster."]

type nonrec reference_details = {
  scalar_reference_details : scalar_reference_details option;
      [@ocaml.doc "The metric reference details when the reference is a scalar."]
}
[@@ocaml.doc "The reference details of a metric."]

type nonrec recommended_action_update = {
  status : string_;
      [@ocaml.doc
        "The status of the updated recommendation action.\n\n \n{ul {- [applied]} {- [scheduled]}}"]
  action_id : string_; [@ocaml.doc "A unique identifier of the updated recommendation action."]
}
[@@ocaml.doc "The recommended status to update for the specified recommendation action ID."]

type nonrec recommended_action_update_list = recommended_action_update list [@@ocaml.doc ""]

type nonrec recommended_action_parameter = {
  value : string_ option;
      [@ocaml.doc
        "The value of the parameter to use with the {!type-recommended_action} API operation."]
  key : string_ option;
      [@ocaml.doc
        "The key of the parameter to use with the {!type-recommended_action} API operation."]
}
[@@ocaml.doc
  "A single parameter to use with the {!type-recommended_action} API operation to apply the action."]

type nonrec recommended_action_parameter_list = recommended_action_parameter list [@@ocaml.doc ""]

type nonrec metric_reference = {
  reference_details : reference_details option; [@ocaml.doc "The details of a performance issue."]
  name : string_ option; [@ocaml.doc "The name of the metric reference."]
}
[@@ocaml.doc "The reference (threshold) for a metric."]

type nonrec metric_reference_list = metric_reference list [@@ocaml.doc ""]

type nonrec performance_insights_metric_dimension_group = {
  limit : integer option;
      [@ocaml.doc "The maximum number of items to fetch for this dimension group."]
  group : string_ option;
      [@ocaml.doc "The available dimension groups for Performance Insights metric type."]
  dimensions : string_list option;
      [@ocaml.doc
        "A list of specific dimensions from a dimension group. If this list isn't included, then \
         all of the dimensions in the group were requested, or are present in the response."]
}
[@@ocaml.doc
  "A logical grouping of Performance Insights metrics for a related subject area. For example, the \
   [db.sql] dimension group consists of the following dimensions: \n\n\
  \ \n\
   {ul {- [db.sql.id] - The hash of a running SQL statement, generated by Performance Insights.} \
   {- [db.sql.db_id] - Either the SQL ID generated by the database engine, or a value generated by \
   Performance Insights that begins with [pi-].} {- [db.sql.statement] - The full text of the SQL \
   statement that is running, for example, [SELECT * FROM employees].} {- [db.sql_tokenized.id] - \
   The hash of the SQL digest generated by Performance Insights.}}\n\
  \  Each response element returns a maximum of 500 bytes. For larger elements, such as SQL \
   statements, only the first 500 bytes are returned."]

type nonrec performance_insights_metric_query = {
  metric : string_ option;
      [@ocaml.doc
        "The name of a Performance Insights metric to be measured.\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- [db.load.avg] - A scaled representation of the number of active sessions for the \
         database engine.} {- [db.sampledload.avg] - The raw number of active sessions for the \
         database engine.} {- The counter metrics listed in {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/USER_PerfInsights_Counters.html#USER_PerfInsights_Counters.OS \
         }Performance Insights operating system counters} in the {i Amazon Aurora User Guide}.}}\n\
        \ If the number of active sessions is less than an internal Performance Insights \
         threshold, [db.load.avg] and [db.sampledload.avg] are the same value. If the number of \
         active sessions is greater than the internal threshold, Performance Insights samples the \
         active sessions, with [db.load.avg] showing the scaled values, [db.sampledload.avg] \
         showing the raw values, and [db.sampledload.avg] less than [db.load.avg]. For most use \
         cases, you can query [db.load.avg] only."]
  group_by : performance_insights_metric_dimension_group option;
      [@ocaml.doc
        "A specification for how to aggregate the data points from a query result. You must \
         specify a valid dimension group. Performance Insights will return all of the dimensions \
         within that group, unless you provide the names of specific dimensions within that group. \
         You can also request that Performance Insights return a limited number of values for a \
         dimension."]
}
[@@ocaml.doc
  "A single Performance Insights metric query to process. You must provide the metric to the \
   query. If other parameters aren't specified, Performance Insights returns all data points for \
   the specified metric. Optionally, you can request the data points to be aggregated by dimension \
   group ({!type-performance_insights_metric_query.group_by}) and return only those data points \
   that match your criteria ({!type-filter}).\n\n\
  \ Constraints:\n\n\
  \ \n\
   {ul {- Must be a valid Performance Insights query.}}"]

type nonrec metric_query = {
  performance_insights_metric_query : performance_insights_metric_query option;
      [@ocaml.doc
        "The Performance Insights query that you can use to retrieve Performance Insights metric \
         data points."]
}
[@@ocaml.doc "The query to retrieve metric data points."]

type nonrec metric = {
  metric_query : metric_query option; [@ocaml.doc "The query to retrieve metric data points."]
  statistics_details : string_ option;
      [@ocaml.doc
        "The details of different statistics for a metric. The description might contain markdown."]
  references : metric_reference_list option;
      [@ocaml.doc "A list of metric references (thresholds)."]
  name : string_ option; [@ocaml.doc "The name of a metric."]
}
[@@ocaml.doc "The representation of a metric."]

type nonrec metric_list = metric list [@@ocaml.doc ""]

type nonrec performance_issue_details = {
  analysis : string_ option;
      [@ocaml.doc "The analysis of the performance issue. The information might contain markdown."]
  metrics : metric_list option;
      [@ocaml.doc "The metrics that are relevant to the performance issue."]
  end_time : t_stamp option; [@ocaml.doc "The time when the performance issue stopped."]
  start_time : t_stamp option; [@ocaml.doc "The time when the performance issue started."]
}
[@@ocaml.doc "Details of the performance issue."]

type nonrec issue_details = {
  performance_issue_details : performance_issue_details option;
      [@ocaml.doc
        "A detailed description of the issue when the recommendation category is [performance]."]
}
[@@ocaml.doc
  "The details of an issue with your DB instances, DB clusters, and DB parameter groups."]

type nonrec context_attribute = {
  value : string_ option; [@ocaml.doc "The value of {!type-context_attribute}."]
  key : string_ option; [@ocaml.doc "The key of {!type-context_attribute}."]
}
[@@ocaml.doc "The additional attributes of {!type-recommended_action} data type."]

type nonrec context_attribute_list = context_attribute list [@@ocaml.doc ""]

type nonrec recommended_action = {
  context_attributes : context_attribute_list option;
      [@ocaml.doc "The supporting attributes to explain the recommended action."]
  issue_details : issue_details option; [@ocaml.doc "The details of the issue."]
  status : string_ option;
      [@ocaml.doc
        "The status of the action.\n\n\
        \ \n\
         {ul {- [ready]} {- [applied]} {- [scheduled]} {- [resolved]}}"]
  apply_modes : string_list option;
      [@ocaml.doc
        "The methods to apply the recommended action.\n\n\
        \ Valid values:\n\n\
        \ \n\
         {ul {- [manual] - The action requires you to resolve the recommendation manually.} {- \
         [immediately] - The action is applied immediately.} {- [next-maintainance-window] - The \
         action is applied during the next scheduled maintainance.}}"]
  parameters : recommended_action_parameter_list option;
      [@ocaml.doc "The parameters for the API operation."]
  operation : string_ option; [@ocaml.doc "An API operation for the action."]
  description : string_ option;
      [@ocaml.doc "A detailed description of the action. The description might contain markdown."]
  title : string_ option;
      [@ocaml.doc
        "A short description to summarize the action. The description might contain markdown."]
  action_id : string_ option; [@ocaml.doc "The unique identifier of the recommended action."]
}
[@@ocaml.doc
  "The recommended actions to apply to resolve the issues associated with your DB instances, DB \
   clusters, and DB parameter groups."]

type nonrec recommended_action_list = recommended_action list [@@ocaml.doc ""]

type nonrec db_shard_group_identifier = string [@@ocaml.doc ""]

type nonrec reboot_db_shard_group_message = {
  db_shard_group_identifier : db_shard_group_identifier;
      [@ocaml.doc "The name of the DB shard group to reboot."]
}
[@@ocaml.doc ""]

type nonrec db_shard_group = {
  tag_list : tag_list option; [@ocaml.doc ""]
  db_shard_group_arn : string_ option;
      [@ocaml.doc "The Amazon Resource Name (ARN) for the DB shard group."]
  endpoint : string_ option; [@ocaml.doc "The connection endpoint for the DB shard group."]
  publicly_accessible : boolean_optional option;
      [@ocaml.doc
        "Indicates whether the DB shard group is publicly accessible.\n\n\
        \ When the DB shard group is publicly accessible, its Domain Name System (DNS) endpoint \
         resolves to the private IP address from within the DB shard group's virtual private cloud \
         (VPC). It resolves to the public IP address from outside of the DB shard group's VPC. \
         Access to the DB shard group is ultimately controlled by the security group it uses. That \
         public access isn't permitted if the security group assigned to the DB shard group \
         doesn't permit it.\n\n\
        \ When the DB shard group isn't publicly accessible, it is an internal DB shard group with \
         a DNS name that resolves to a private IP address.\n\n\
        \ For more information, see [CreateDBShardGroup].\n\n\
        \ This setting is only for Aurora Limitless Database."]
  status : string_ option; [@ocaml.doc "The status of the DB shard group."]
  compute_redundancy : integer_optional option;
      [@ocaml.doc
        "Specifies whether to create standby DB shard groups for the DB shard group. Valid values \
         are the following:\n\n\
        \ \n\
         {ul {- 0 - Creates a DB shard group without a standby DB shard group. This is the default \
         value.} {- 1 - Creates a DB shard group with a standby DB shard group in a different \
         Availability Zone (AZ).} {- 2 - Creates a DB shard group with two standby DB shard groups \
         in two different AZs.}}"]
  min_ac_u : double_optional option;
      [@ocaml.doc "The minimum capacity of the DB shard group in Aurora capacity units (ACUs)."]
  max_ac_u : double_optional option;
      [@ocaml.doc "The maximum capacity of the DB shard group in Aurora capacity units (ACUs)."]
  db_cluster_identifier : string_ option;
      [@ocaml.doc "The name of the primary DB cluster for the DB shard group."]
  db_shard_group_identifier : db_shard_group_identifier option;
      [@ocaml.doc "The name of the DB shard group."]
  db_shard_group_resource_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services Region-unique, immutable identifier for the DB shard group."]
}
[@@ocaml.doc "Contains the details for an Amazon RDS DB shard group."]

type nonrec reboot_db_instance_result = { db_instance : db_instance option [@ocaml.doc ""] }
[@@ocaml.doc ""]

type nonrec reboot_db_instance_message = {
  force_failover : boolean_optional option;
      [@ocaml.doc
        "Specifies whether the reboot is conducted through a Multi-AZ failover.\n\n\
        \ Constraint: You can't enable force failover if the instance isn't configured for \
         Multi-AZ."]
  db_instance_identifier : string_;
      [@ocaml.doc
        "The DB instance identifier. This parameter is stored as a lowercase string.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match the identifier of an existing DBInstance.}}"]
}
[@@ocaml.doc ""]

type nonrec reboot_db_cluster_result = { db_cluster : db_cluster option [@ocaml.doc ""] }
[@@ocaml.doc ""]

type nonrec reboot_db_cluster_message = {
  db_cluster_identifier : string_;
      [@ocaml.doc
        "The DB cluster identifier. This parameter is stored as a lowercase string.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match the identifier of an existing DBCluster.}}"]
}
[@@ocaml.doc ""]

type nonrec purchase_reserved_db_instances_offering_result = {
  reserved_db_instance : reserved_db_instance option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec purchase_reserved_db_instances_offering_message = {
  tags : tag_list option; [@ocaml.doc ""]
  db_instance_count : integer_optional option;
      [@ocaml.doc "The number of instances to reserve.\n\n Default: [1]"]
  reserved_db_instance_id : string_ option;
      [@ocaml.doc
        "Customer-specified identifier to track this reservation.\n\n Example: myreservationID"]
  reserved_db_instances_offering_id : string_;
      [@ocaml.doc
        "The ID of the Reserved DB instance offering to purchase.\n\n\
        \ Example: 438012d3-4052-4cc7-b2e3-8d3372e0e706"]
}
[@@ocaml.doc ""]

type nonrec promote_read_replica_result = { db_instance : db_instance option [@ocaml.doc ""] }
[@@ocaml.doc ""]

type nonrec promote_read_replica_message = {
  tag_specifications : tag_specification_list option;
      [@ocaml.doc
        "Tags to assign to resources associated with the DB instance.\n\n\
        \ Valid Values: \n\n\
        \ \n\
         {ul {- [auto-backup] - The DB instance's automated backup.}}"]
  preferred_backup_window : string_ option;
      [@ocaml.doc
        "The daily time range during which automated backups are created if automated backups are \
         enabled, using the {!type-promote_read_replica_message.backup_retention_period} \
         parameter.\n\n\
        \ The default is a 30-minute window selected at random from an 8-hour block of time for \
         each Amazon Web Services Region. To see the time blocks available, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/AdjustingTheMaintenanceWindow.html \
         } Adjusting the Preferred Maintenance Window} in the {i Amazon RDS User Guide.} \n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be in the format [hh24:mi-hh24:mi].} {- Must be in Universal Coordinated Time \
         (UTC).} {- Must not conflict with the preferred maintenance window.} {- Must be at least \
         30 minutes.}}"]
  backup_retention_period : integer_optional option;
      [@ocaml.doc
        "The number of days for which automated backups are retained. Setting this parameter to a \
         positive number enables backups. Setting this parameter to 0 disables automated backups.\n\n\
        \ Default: 1\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be a value from 0 to 35.} {- Can't be set to 0 if the DB instance is a source \
         to read replicas.}}"]
  db_instance_identifier : string_;
      [@ocaml.doc
        "The DB instance identifier. This value is stored as a lowercase string.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match the identifier of an existing read replica DB instance.}}\n\
        \ Example: [mydbinstance]"]
}
[@@ocaml.doc ""]

type nonrec promote_read_replica_db_cluster_result = {
  db_cluster : db_cluster option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec promote_read_replica_db_cluster_message = {
  db_cluster_identifier : string_;
      [@ocaml.doc
        "The identifier of the DB cluster read replica to promote. This parameter isn't \
         case-sensitive.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match the identifier of an existing DB cluster read replica.}}\n\
        \ Example: [my-cluster-replica1]"]
}
[@@ocaml.doc ""]

type nonrec potentially_sensitive_option_setting_value = string [@@ocaml.doc ""]

type nonrec pending_maintenance_actions = resource_pending_maintenance_actions list [@@ocaml.doc ""]

type nonrec pending_maintenance_actions_message = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous [DescribePendingMaintenanceActions] \
         request. If this parameter is specified, the response includes only records beyond the \
         marker, up to a number of records specified by {!type-max_records}."]
  pending_maintenance_actions : pending_maintenance_actions option;
      [@ocaml.doc "A list of the pending maintenance actions for the resource."]
}
[@@ocaml.doc "Data returned from the {b DescribePendingMaintenanceActions} action."]

type nonrec availability_zone_list = availability_zone list [@@ocaml.doc ""]

type nonrec activity_stream_mode_list = string_ list [@@ocaml.doc ""]

type nonrec available_additional_storage_volumes_option = {
  max_storage_throughput : integer_optional option;
      [@ocaml.doc
        "The maximum storage throughput that the additional storage volume supports, in mebibytes \
         per second (MiBps)."]
  min_storage_throughput : integer_optional option;
      [@ocaml.doc
        "The minimum storage throughput that the additional storage volume supports, in mebibytes \
         per second (MiBps)."]
  max_iops_per_gib : double_optional option;
      [@ocaml.doc
        "The maximum ratio of I/O operations per second (IOPS) to gibibytes (GiB) of storage for \
         the additional storage volume."]
  min_iops_per_gib : double_optional option;
      [@ocaml.doc
        "The minimum ratio of I/O operations per second (IOPS) to gibibytes (GiB) of storage for \
         the additional storage volume."]
  max_iops : integer_optional option;
      [@ocaml.doc
        "The maximum number of I/O operations per second (IOPS) that the additional storage volume \
         supports."]
  min_iops : integer_optional option;
      [@ocaml.doc
        "The minimum number of I/O operations per second (IOPS) that the additional storage volume \
         supports."]
  max_storage_size : integer_optional option;
      [@ocaml.doc
        "The maximum amount of storage that you can allocate for the additional storage volume, in \
         gibibytes (GiB)."]
  min_storage_size : integer_optional option;
      [@ocaml.doc
        "The minimum amount of storage that you can allocate for the additional storage volume, in \
         gibibytes (GiB)."]
  storage_type : string_ option;
      [@ocaml.doc
        "The storage type for the additional storage volume.\n\n Valid Values: [GP3 | IO2]"]
  supports_iops : boolean_ option;
      [@ocaml.doc "Indicates whether the additional storage volume supports provisioned IOPS."]
  supports_storage_throughput : boolean_ option;
      [@ocaml.doc
        "Indicates whether the additional storage volume supports configurable storage throughput."]
  supports_storage_autoscaling : boolean_ option;
      [@ocaml.doc "Indicates whether the additional storage volume supports storage autoscaling."]
}
[@@ocaml.doc
  "Contains the available options for additional storage volumes for a DB instance class."]

type nonrec available_additional_storage_volumes_option_list =
  available_additional_storage_volumes_option list
[@@ocaml.doc ""]

type nonrec orderable_db_instance_option = {
  available_additional_storage_volumes_options :
    available_additional_storage_volumes_option_list option;
      [@ocaml.doc "The available options for additional storage volumes for the DB instance class."]
  supports_http_endpoint : boolean_ option;
      [@ocaml.doc "Indicates whether a DB instance supports HTTP endpoints."]
  supports_additional_storage_volumes : boolean_optional option;
      [@ocaml.doc "Indicates whether the DB instance class supports additional storage volumes."]
  supports_dedicated_log_volume : boolean_ option;
      [@ocaml.doc "Indicates whether a DB instance supports using a dedicated log volume (DLV)."]
  supports_clusters : boolean_ option;
      [@ocaml.doc
        "Indicates whether DB instances can be configured as a Multi-AZ DB cluster.\n\n\
        \ For more information on Multi-AZ DB clusters, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/multi-az-db-clusters-concepts.html \
         } Multi-AZ deployments with two readable standby DB instances} in the {i Amazon RDS User \
         Guide.}"]
  supported_network_types : string_list option;
      [@ocaml.doc
        "The network types supported by the DB instance ([IPV4] or [DUAL]).\n\n\
        \ A DB instance can support only the IPv4 protocol or the IPv4 and the IPv6 protocols \
         ([DUAL]).\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_VPC.WorkingWithRDSInstanceinaVPC.html \
         } Working with a DB instance in a VPC} in the {i Amazon RDS User Guide.}"]
  supports_global_databases : boolean_ option;
      [@ocaml.doc
        "Indicates whether you can use Aurora global databases with a specific combination of \
         other DB engine attributes."]
  supported_activity_stream_modes : activity_stream_mode_list option;
      [@ocaml.doc
        "The list of supported modes for Database Activity Streams. Aurora PostgreSQL returns the \
         value [\\[sync, async\\]]. Aurora MySQL and RDS for Oracle return [\\[async\\]] only. If \
         Database Activity Streams isn't supported, the return value is an empty list."]
  outpost_capable : boolean_ option;
      [@ocaml.doc
        "Indicates whether a DB instance supports RDS on Outposts.\n\n\
        \ For more information about RDS on Outposts, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/rds-on-outposts.html }Amazon RDS \
         on Amazon Web Services Outposts} in the {i Amazon RDS User Guide.}"]
  supports_kerberos_authentication : boolean_optional option;
      [@ocaml.doc "Indicates whether a DB instance supports Kerberos Authentication."]
  supports_storage_autoscaling : boolean_optional option;
      [@ocaml.doc
        "Indicates whether Amazon RDS can automatically scale storage for DB instances that use \
         the specified DB instance class."]
  supported_engine_modes : engine_mode_list option;
      [@ocaml.doc "A list of the supported DB engine modes."]
  available_processor_features : available_processor_feature_list option;
      [@ocaml.doc
        "A list of the available processor features for the DB instance class of a DB instance."]
  max_storage_throughput_per_iops : double_optional option;
      [@ocaml.doc "Maximum storage throughput to provisioned IOPS ratio for a DB instance."]
  min_storage_throughput_per_iops : double_optional option;
      [@ocaml.doc "Minimum storage throughput to provisioned IOPS ratio for a DB instance."]
  max_storage_throughput_per_db_instance : integer_optional option;
      [@ocaml.doc "Maximum storage throughput for a DB instance."]
  min_storage_throughput_per_db_instance : integer_optional option;
      [@ocaml.doc "Minimum storage throughput for a DB instance."]
  max_iops_per_gib : double_optional option;
      [@ocaml.doc "Maximum provisioned IOPS per GiB for a DB instance."]
  min_iops_per_gib : double_optional option;
      [@ocaml.doc "Minimum provisioned IOPS per GiB for a DB instance."]
  max_iops_per_db_instance : integer_optional option;
      [@ocaml.doc "Maximum total provisioned IOPS for a DB instance."]
  min_iops_per_db_instance : integer_optional option;
      [@ocaml.doc "Minimum total provisioned IOPS for a DB instance."]
  max_storage_size : integer_optional option; [@ocaml.doc "Maximum storage size for a DB instance."]
  min_storage_size : integer_optional option; [@ocaml.doc "Minimum storage size for a DB instance."]
  supports_performance_insights : boolean_ option;
      [@ocaml.doc "Indicates whether a DB instance supports Performance Insights."]
  supports_iam_database_authentication : boolean_ option;
      [@ocaml.doc "Indicates whether a DB instance supports IAM database authentication."]
  supports_enhanced_monitoring : boolean_ option;
      [@ocaml.doc
        "Indicates whether a DB instance supports Enhanced Monitoring at intervals from 1 to 60 \
         seconds."]
  supports_storage_throughput : boolean_ option;
      [@ocaml.doc "Indicates whether a DB instance supports storage throughput."]
  supports_iops : boolean_ option;
      [@ocaml.doc "Indicates whether a DB instance supports provisioned IOPS."]
  storage_type : string_ option; [@ocaml.doc "The storage type for a DB instance."]
  supports_storage_encryption : boolean_ option;
      [@ocaml.doc "Indicates whether a DB instance supports encrypted storage."]
  vpc : boolean_ option; [@ocaml.doc "Indicates whether a DB instance is in a VPC."]
  read_replica_capable : boolean_ option;
      [@ocaml.doc "Indicates whether a DB instance can have a read replica."]
  multi_az_capable : boolean_ option;
      [@ocaml.doc "Indicates whether a DB instance is Multi-AZ capable."]
  availability_zones : availability_zone_list option;
      [@ocaml.doc "A list of Availability Zones for a DB instance."]
  availability_zone_group : string_ option;
      [@ocaml.doc "The Availability Zone group for a DB instance."]
  license_model : string_ option; [@ocaml.doc "The license model for a DB instance."]
  db_instance_class : string_ option; [@ocaml.doc "The DB instance class for a DB instance."]
  engine_version : string_ option; [@ocaml.doc "The engine version of a DB instance."]
  engine : string_ option; [@ocaml.doc "The engine type of a DB instance."]
}
[@@ocaml.doc
  "Contains a list of available options for a DB instance.\n\n\
  \ This data type is used as a response element in the [DescribeOrderableDBInstanceOptions] \
   action."]

type nonrec orderable_db_instance_options_list = orderable_db_instance_option list [@@ocaml.doc ""]

type nonrec orderable_db_instance_options_message = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous OrderableDBInstanceOptions request. \
         If this parameter is specified, the response includes only records beyond the marker, up \
         to the value specified by {!type-max_records}."]
  orderable_db_instance_options : orderable_db_instance_options_list option;
      [@ocaml.doc
        "An {!type-orderable_db_instance_option} structure containing information about orderable \
         options for the DB instance."]
}
[@@ocaml.doc
  "Contains the result of a successful invocation of the [DescribeOrderableDBInstanceOptions] \
   action."]

type nonrec option_setting = {
  is_collection : boolean_ option;
      [@ocaml.doc "Indicates whether the option setting is part of a collection."]
  is_modifiable : boolean_ option;
      [@ocaml.doc "Indicates whether the option setting can be modified from the default."]
  allowed_values : string_ option; [@ocaml.doc "The allowed values of the option setting."]
  data_type : string_ option; [@ocaml.doc "The data type of the option setting."]
  apply_type : string_ option; [@ocaml.doc "The DB engine specific parameter type."]
  description : string_ option; [@ocaml.doc "The description of the option setting."]
  default_value : string_ option; [@ocaml.doc "The default value of the option setting."]
  value : potentially_sensitive_option_setting_value option;
      [@ocaml.doc "The current value of the option setting."]
  name : string_ option; [@ocaml.doc "The name of the option that has settings that you can set."]
}
[@@ocaml.doc
  "Option settings are the actual settings being applied or configured for that option. It is used \
   when you modify an option group or describe option groups. For example, the \
   NATIVE_NETWORK_ENCRYPTION option has a setting called SQLNET.ENCRYPTION_SERVER that can have \
   several different values."]

type nonrec option_setting_configuration_list = option_setting list [@@ocaml.doc ""]

type nonrec option_ = {
  vpc_security_group_memberships : vpc_security_group_membership_list option;
      [@ocaml.doc
        "If the option requires access to a port, then this VPC security group allows access to \
         the port."]
  db_security_group_memberships : db_security_group_membership_list option;
      [@ocaml.doc
        "If the option requires access to a port, then this DB security group allows access to the \
         port."]
  option_settings : option_setting_configuration_list option;
      [@ocaml.doc "The option settings for this option."]
  option_version : string_ option; [@ocaml.doc "The version of the option."]
  port : integer_optional option;
      [@ocaml.doc "If required, the port configured for this option to use."]
  permanent : boolean_ option; [@ocaml.doc "Indicates whether this option is permanent."]
  persistent : boolean_ option; [@ocaml.doc "Indicates whether this option is persistent."]
  option_description : string_ option; [@ocaml.doc "The description of the option."]
  option_name : string_ option; [@ocaml.doc "The name of the option."]
}
[@@ocaml.doc "The details of an option."]

type nonrec options_list = option_ list [@@ocaml.doc ""]

type nonrec options_depended_on = string_ list [@@ocaml.doc ""]

type nonrec options_conflicts_with = string_ list [@@ocaml.doc ""]

type nonrec option_version = {
  is_default : boolean_ option;
      [@ocaml.doc "Indicates whether the version is the default version of the option."]
  version : string_ option; [@ocaml.doc "The version of the option."]
}
[@@ocaml.doc
  "The version for an option. Option group option versions are returned by the \
   [DescribeOptionGroupOptions] action."]

type nonrec option_settings_list = option_setting list [@@ocaml.doc ""]

type nonrec option_names_list = string_ list [@@ocaml.doc ""]

type nonrec option_group = {
  copy_timestamp : t_stamp option; [@ocaml.doc "Indicates when the option group was copied."]
  source_account_id : string_ option;
      [@ocaml.doc
        "Specifies the Amazon Web Services account ID for the option group from which this option \
         group is copied."]
  source_option_group : string_ option;
      [@ocaml.doc "Specifies the name of the option group from which this option group is copied."]
  option_group_arn : string_ option;
      [@ocaml.doc "Specifies the Amazon Resource Name (ARN) for the option group."]
  vpc_id : string_ option;
      [@ocaml.doc
        "If {b AllowsVpcAndNonVpcInstanceMemberships} is [false], this field is blank. If {b \
         AllowsVpcAndNonVpcInstanceMemberships} is [true] and this field is blank, then this \
         option group can be applied to both VPC and non-VPC instances. If this field contains a \
         value, then this option group can only be applied to instances that are in the VPC \
         indicated by this field."]
  allows_vpc_and_non_vpc_instance_memberships : boolean_ option;
      [@ocaml.doc
        "Indicates whether this option group can be applied to both VPC and non-VPC instances. The \
         value [true] indicates the option group can be applied to both VPC and non-VPC instances."]
  options : options_list option;
      [@ocaml.doc "Indicates what options are available in the option group."]
  major_engine_version : string_ option;
      [@ocaml.doc "Indicates the major engine version associated with this option group."]
  engine_name : string_ option;
      [@ocaml.doc "Indicates the name of the engine that this option group can be applied to."]
  option_group_description : string_ option;
      [@ocaml.doc "Provides a description of the option group."]
  option_group_name : string_ option; [@ocaml.doc "Specifies the name of the option group."]
}
[@@ocaml.doc ""]

type nonrec option_groups_list = option_group list [@@ocaml.doc ""]

type nonrec option_groups = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by {!type-max_records}."]
  option_groups_list : option_groups_list option; [@ocaml.doc "List of option groups."]
}
[@@ocaml.doc "List of option groups."]

type nonrec option_group_quota_exceeded_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The quota of 20 option groups was exceeded for this Amazon Web Services account."]

type nonrec minimum_engine_version_per_allowed_value = {
  minimum_engine_version : string_ option;
      [@ocaml.doc "The minimum DB engine version required for the allowed value."]
  allowed_value : string_ option; [@ocaml.doc "The allowed value for an option setting."]
}
[@@ocaml.doc
  "The minimum DB engine version required for each corresponding allowed value for an option \
   setting."]

type nonrec minimum_engine_version_per_allowed_value_list =
  minimum_engine_version_per_allowed_value list
[@@ocaml.doc ""]

type nonrec option_group_option_setting = {
  minimum_engine_version_per_allowed_value : minimum_engine_version_per_allowed_value_list option;
      [@ocaml.doc
        "The minimum DB engine version required for the corresponding allowed value for this \
         option setting."]
  is_required : boolean_ option;
      [@ocaml.doc
        "Indicates whether a value must be specified for this option setting of the option group \
         option."]
  is_modifiable : boolean_ option;
      [@ocaml.doc
        "Indicates whether this option group option can be changed from the default value."]
  allowed_values : string_ option;
      [@ocaml.doc "Indicates the acceptable values for the option group option."]
  apply_type : string_ option;
      [@ocaml.doc "The DB engine specific parameter type for the option group option."]
  default_value : string_ option; [@ocaml.doc "The default value for the option group option."]
  setting_description : string_ option; [@ocaml.doc "The description of the option group option."]
  setting_name : string_ option; [@ocaml.doc "The name of the option group option."]
}
[@@ocaml.doc
  "Option group option settings are used to display settings available for each option with their \
   default values and other information. These values are used with the DescribeOptionGroupOptions \
   action."]

type nonrec option_group_option_settings_list = option_group_option_setting list [@@ocaml.doc ""]

type nonrec option_group_option_versions_list = option_version list [@@ocaml.doc ""]

type nonrec option_group_option = {
  copyable_cross_account : boolean_optional option;
      [@ocaml.doc "Indicates whether the option can be copied across Amazon Web Services accounts."]
  option_group_option_versions : option_group_option_versions_list option;
      [@ocaml.doc "The versions that are available for the option."]
  option_group_option_settings : option_group_option_settings_list option;
      [@ocaml.doc
        "The option settings that are available (and the default value) for each option in an \
         option group."]
  supports_option_version_downgrade : boolean_optional option;
      [@ocaml.doc
        "If true, you can change the option to an earlier version of the option. This only applies \
         to options that have different versions available."]
  vpc_only : boolean_ option;
      [@ocaml.doc "If true, you can only use this option with a DB instance that is in a VPC."]
  requires_auto_minor_engine_version_upgrade : boolean_ option;
      [@ocaml.doc
        "If true, you must enable the Auto Minor Version Upgrade setting for your DB instance \
         before you can use this option. You can enable Auto Minor Version Upgrade when you first \
         create your DB instance, or by modifying your DB instance later."]
  permanent : boolean_ option;
      [@ocaml.doc
        "Permanent options can never be removed from an option group. An option group containing a \
         permanent option can't be removed from a DB instance."]
  persistent : boolean_ option;
      [@ocaml.doc
        "Persistent options can't be removed from an option group while DB instances are \
         associated with the option group. If you disassociate all DB instances from the option \
         group, your can remove the persistent option from the option group."]
  options_conflicts_with : options_conflicts_with option;
      [@ocaml.doc "The options that conflict with this option."]
  options_depended_on : options_depended_on option;
      [@ocaml.doc "The options that are prerequisites for this option."]
  default_port : integer_optional option;
      [@ocaml.doc "If the option requires a port, specifies the default port for the option."]
  port_required : boolean_ option; [@ocaml.doc "Indicates whether the option requires a port."]
  minimum_required_minor_engine_version : string_ option;
      [@ocaml.doc "The minimum required engine version for the option to be applied."]
  major_engine_version : string_ option;
      [@ocaml.doc "Indicates the major engine version that the option is available for."]
  engine_name : string_ option;
      [@ocaml.doc "The name of the engine that this option can be applied to."]
  description : string_ option; [@ocaml.doc "The description of the option."]
  name : string_ option; [@ocaml.doc "The name of the option."]
}
[@@ocaml.doc "Available option."]

type nonrec option_group_options_list = option_group_option list [@@ocaml.doc ""]

type nonrec option_group_options_message = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by {!type-max_records}."]
  option_group_options : option_group_options_list option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec option_group_already_exists_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The option group you are trying to create already exists."]

type nonrec option_configuration = {
  option_settings : option_settings_list option;
      [@ocaml.doc "The option settings to include in an option group."]
  vpc_security_group_memberships : vpc_security_group_id_list option;
      [@ocaml.doc "A list of VPC security group names used for this option."]
  db_security_group_memberships : db_security_group_name_list option;
      [@ocaml.doc "A list of DB security groups used for this option."]
  option_version : string_ option; [@ocaml.doc "The version for the option."]
  port : integer_optional option; [@ocaml.doc "The optional port for the option."]
  option_name : string_; [@ocaml.doc "The configuration of options to include in a group."]
}
[@@ocaml.doc "A list of all available options for an option group."]

type nonrec option_configuration_list = option_configuration list [@@ocaml.doc ""]

type nonrec modify_tenant_database_result = {
  tenant_database : tenant_database option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec modify_tenant_database_message = {
  master_user_secret_kms_key_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services KMS key identifier to encrypt a secret that is automatically \
         generated and managed in Amazon Web Services Secrets Manager.\n\n\
        \ This setting is valid only if both of the following conditions are met:\n\n\
        \ \n\
         {ul {- The tenant database doesn't manage the master user password in Amazon Web Services \
         Secrets Manager.\n\n\
        \ If the tenant database already manages the master user password in Amazon Web Services \
         Secrets Manager, you can't change the KMS key used to encrypt the secret.} {- You're \
         turning on {!type-modify_tenant_database_message.manage_master_user_password} to manage \
         the master user password in Amazon Web Services Secrets Manager.\n\n\
        \ If you're turning on {!type-modify_tenant_database_message.manage_master_user_password} \
         and don't specify {!type-modify_tenant_database_message.master_user_secret_kms_key_id}, \
         then the [aws/secretsmanager] KMS key is used to encrypt the secret. If the secret is in \
         a different Amazon Web Services account, then you can't use the [aws/secretsmanager] KMS \
         key to encrypt the secret, and you must use a self-managed KMS key.}}\n\
        \ The Amazon Web Services KMS key identifier is any of the following:\n\n\
        \ \n\
         {ul {- Key ARN} {- Key ID} {- Alias ARN} {- Alias name for the KMS key}}\n\
        \ To use a KMS key in a different Amazon Web Services account, specify the key ARN or \
         alias ARN.\n\n\
        \ A default KMS key exists for your Amazon Web Services account. Your Amazon Web Services \
         account has a different default KMS key for each Amazon Web Services Region."]
  rotate_master_user_password : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to rotate the secret managed by Amazon Web Services Secrets Manager for \
         the master user password.\n\n\
        \ This setting is valid only if the master user password is managed by RDS in Amazon Web \
         Services Secrets Manager for the DB instance. The secret value contains the updated \
         password.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/rds-secrets-manager.html }Password \
         management with Amazon Web Services Secrets Manager} in the {i Amazon RDS User Guide.} \n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- You must apply the change immediately when rotating the master user password.}}"]
  manage_master_user_password : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to manage the master user password with Amazon Web Services Secrets \
         Manager.\n\n\
        \ If the tenant database doesn't manage the master user password with Amazon Web Services \
         Secrets Manager, you can turn on this management. In this case, you can't specify \
         {!type-modify_tenant_database_message.master_user_password}.\n\n\
        \ If the tenant database already manages the master user password with Amazon Web Services \
         Secrets Manager, and you specify that the master user password is not managed with Amazon \
         Web Services Secrets Manager, then you must specify \
         {!type-modify_tenant_database_message.master_user_password}. In this case, Amazon RDS \
         deletes the secret and uses the new password for the master user specified by \
         {!type-modify_tenant_database_message.master_user_password}.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/rds-secrets-manager.html }Password \
         management with Amazon Web Services Secrets Manager} in the {i Amazon RDS User Guide.} \n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Can't manage the master user password with Amazon Web Services Secrets Manager if \
         {!type-modify_tenant_database_message.master_user_password} is specified.}}"]
  new_tenant_db_name : string_ option;
      [@ocaml.doc
        "The new name of the tenant database when renaming a tenant database. This parameter \
         isn\226\128\153t case-sensitive.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Can't be the string null or any other reserved word.} {- Can't be longer than 8 \
         characters.}}"]
  master_user_password : sensitive_string option;
      [@ocaml.doc
        "The new password for the master user of the specified tenant database in your DB \
         instance.\n\n\
        \  Amazon RDS operations never return the password, so this action provides a way to \
         regain access to a tenant database user if the password is lost. This includes restoring \
         privileges that might have been accidentally revoked.\n\n\
        \  Constraints:\n\n\
        \ \n\
         {ul {- Can include any printable ASCII character except [/], [\"] (double quote), [@], \
         [&] (ampersand), and ['] (single quote).}}\n\
        \ Length constraints:\n\n\
        \ \n\
         {ul {- Must contain between 8 and 30 characters.}}"]
  tenant_db_name : string_;
      [@ocaml.doc
        "The user-supplied name of the tenant database that you want to modify. This parameter \
         isn\226\128\153t case-sensitive.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match the identifier of an existing tenant database.}}"]
  db_instance_identifier : string_;
      [@ocaml.doc
        "The identifier of the DB instance that contains the tenant database that you are \
         modifying. This parameter isn't case-sensitive.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match the identifier of an existing DB instance.}}"]
}
[@@ocaml.doc ""]

type nonrec modify_option_group_result = { option_group : option_group option [@ocaml.doc ""] }
[@@ocaml.doc ""]

type nonrec modify_option_group_message = {
  apply_immediately : boolean_ option;
      [@ocaml.doc
        "Specifies whether to apply the change immediately or during the next maintenance window \
         for each instance associated with the option group."]
  options_to_remove : option_names_list option;
      [@ocaml.doc "Options in this list are removed from the option group."]
  options_to_include : option_configuration_list option;
      [@ocaml.doc
        "Options in this list are added to the option group or, if already present, the specified \
         configuration is used to update the existing configuration."]
  option_group_name : string_;
      [@ocaml.doc
        "The name of the option group to be modified.\n\n\
        \ Permanent options, such as the TDE option for Oracle Advanced Security TDE, can't be \
         removed from an option group, and that option group can't be removed from a DB instance \
         once it is associated with a DB instance"]
}
[@@ocaml.doc ""]

type nonrec invalid_option_group_state_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The option group isn't in the {i available} state."]

type nonrec integration_identifier = string [@@ocaml.doc ""]

type nonrec integration_name = string [@@ocaml.doc ""]

type nonrec data_filter = string [@@ocaml.doc ""]

type nonrec integration_description = string [@@ocaml.doc ""]

type nonrec modify_integration_message = {
  description : integration_description option;
      [@ocaml.doc "A new description for the integration."]
  data_filter : data_filter option;
      [@ocaml.doc
        "A new data filter for the integration. For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/USER_Zero_ETL_Filtering.html \
         }Data filtering for Aurora zero-ETL integrations with Amazon Redshift} or {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/zero-etl.filtering.html }Data \
         filtering for Amazon RDS zero-ETL integrations with Amazon Redshift}."]
  integration_name : integration_name option; [@ocaml.doc "A new name for the integration."]
  integration_identifier : integration_identifier;
      [@ocaml.doc "The unique identifier of the integration to modify."]
}
[@@ocaml.doc ""]

type nonrec invalid_integration_state_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The integration is in an invalid state and can't perform the requested operation."]

type nonrec integration_conflict_operation_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "A conflicting conditional operation is currently in progress against this resource. Typically \
   occurs when there are multiple requests being made to the same resource at the same time, and \
   these requests conflict with each other."]

type nonrec integration_arn = string [@@ocaml.doc ""]

type nonrec encryption_context_map = (string_ * string_) list [@@ocaml.doc ""]

type nonrec integration_status =
  | NEEDS_ATTENTION [@ocaml.doc ""]
  | SYNCING [@ocaml.doc ""]
  | DELETING [@ocaml.doc ""]
  | FAILED [@ocaml.doc ""]
  | MODIFYING [@ocaml.doc ""]
  | ACTIVE [@ocaml.doc ""]
  | CREATING [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec integration_error = {
  error_message : string_ option; [@ocaml.doc "A message explaining the error."]
  error_code : string_; [@ocaml.doc "The error code associated with the integration."]
}
[@@ocaml.doc "An error associated with a zero-ETL integration with Amazon Redshift."]

type nonrec integration_error_list = integration_error list [@@ocaml.doc ""]

type nonrec integration = {
  errors : integration_error_list option; [@ocaml.doc "Any errors associated with the integration."]
  create_time : t_stamp option;
      [@ocaml.doc "The time when the integration was created, in Universal Coordinated Time (UTC)."]
  description : integration_description option; [@ocaml.doc "A description of the integration."]
  data_filter : data_filter option;
      [@ocaml.doc
        "Data filters for the integration. These filters determine which tables from the source \
         database are sent to the target Amazon Redshift data warehouse."]
  tags : tag_list option; [@ocaml.doc ""]
  status : integration_status option; [@ocaml.doc "The current status of the integration."]
  additional_encryption_context : encryption_context_map option;
      [@ocaml.doc
        "The encryption context for the integration. For more information, see {{: \
         https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#encrypt_context \
         }Encryption context} in the {i Amazon Web Services Key Management Service Developer \
         Guide}."]
  kms_key_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services Key Management System (Amazon Web Services KMS) key identifier \
         for the key used to to encrypt the integration."]
  integration_arn : integration_arn option; [@ocaml.doc "The ARN of the integration."]
  integration_name : integration_name option; [@ocaml.doc "The name of the integration."]
  target_arn : arn option;
      [@ocaml.doc "The ARN of the Redshift data warehouse used as the target for replication."]
  source_arn : source_arn option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the database used as the source for replication."]
}
[@@ocaml.doc "A zero-ETL integration with Amazon Redshift."]

type nonrec modify_global_cluster_result = {
  global_cluster : global_cluster option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec modify_global_cluster_message = {
  allow_major_version_upgrade : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to allow major version upgrades.\n\n\
        \ Constraints: Must be enabled if you specify a value for the \
         {!type-modify_global_cluster_message.engine_version} parameter that's a different major \
         version than the global cluster's current version.\n\n\
        \ If you upgrade the major version of a global database, the cluster and DB instance \
         parameter groups are set to the default parameter groups for the new version. Apply any \
         custom parameter groups after completing the upgrade."]
  engine_version : string_ option;
      [@ocaml.doc
        "The version number of the database engine to which you want to upgrade. \n\n\
        \ To list all of the available engine versions for [aurora-mysql] (for MySQL-based Aurora \
         global databases), use the following command:\n\n\
        \  [aws rds describe-db-engine-versions --engine aurora-mysql --query \
         '*\\[\\]|\\[?SupportsGlobalDatabases == `true`\\].\\[EngineVersion\\]'] \n\n\
        \ To list all of the available engine versions for [aurora-postgresql] (for \
         PostgreSQL-based Aurora global databases), use the following command:\n\n\
        \  [aws rds describe-db-engine-versions --engine aurora-postgresql --query \
         '*\\[\\]|\\[?SupportsGlobalDatabases == `true`\\].\\[EngineVersion\\]']"]
  deletion_protection : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to enable deletion protection for the global database cluster. The \
         global database cluster can't be deleted when deletion protection is enabled."]
  new_global_cluster_identifier : global_cluster_identifier option;
      [@ocaml.doc
        "The new cluster identifier for the global database cluster. This value is stored as a \
         lowercase string.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must contain from 1 to 63 letters, numbers, or hyphens.} {- The first character \
         must be a letter.} {- Can't end with a hyphen or contain two consecutive hyphens.}}\n\
        \ Example: [my-cluster2]"]
  global_cluster_identifier : global_cluster_identifier;
      [@ocaml.doc
        "The cluster identifier for the global cluster to modify. This parameter isn't \
         case-sensitive.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match the identifier of an existing global database cluster.}}"]
}
[@@ocaml.doc ""]

type nonrec global_cluster_already_exists_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The {!type-global_cluster_identifier} already exists. Specify a new global database identifier \
   (unique name) to create a new global database cluster or to rename an existing one."]

type nonrec modify_event_subscription_result = {
  event_subscription : event_subscription option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec modify_event_subscription_message = {
  enabled : boolean_optional option; [@ocaml.doc "Specifies whether to activate the subscription."]
  event_categories : event_categories_list option;
      [@ocaml.doc
        "A list of event categories for a source type \
         ({!type-modify_event_subscription_message.source_type}) that you want to subscribe to. \
         You can see a list of the categories for a given source type in {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_Events.html }Events} in the \
         {i Amazon RDS User Guide} or by using the [DescribeEventCategories] operation."]
  source_type : string_ option;
      [@ocaml.doc
        "The type of source that is generating the events. For example, if you want to be notified \
         of events generated by a DB instance, you would set this parameter to db-instance. For \
         RDS Proxy events, specify [db-proxy]. If this value isn't specified, all events are \
         returned.\n\n\
        \ Valid Values:[ db-instance | db-cluster | db-parameter-group | db-security-group | \
         db-snapshot | db-cluster-snapshot | db-proxy | zero-etl | custom-engine-version | \
         blue-green-deployment ]"]
  sns_topic_arn : string_ option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the SNS topic created for event notification. The ARN \
         is created by Amazon SNS when you create a topic and subscribe to it."]
  subscription_name : string_; [@ocaml.doc "The name of the RDS event notification subscription."]
}
[@@ocaml.doc ""]

type nonrec event_subscription_quota_exceeded_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "You have reached the maximum number of event subscriptions."]

type nonrec modify_db_subnet_group_result = {
  db_subnet_group : db_subnet_group option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec modify_db_subnet_group_message = {
  subnet_ids : subnet_identifier_list; [@ocaml.doc "The EC2 subnet IDs for the DB subnet group."]
  db_subnet_group_description : string_ option;
      [@ocaml.doc "The description for the DB subnet group."]
  db_subnet_group_name : string_;
      [@ocaml.doc
        "The name for the DB subnet group. This value is stored as a lowercase string. You can't \
         modify the default subnet group.\n\n\
        \ Constraints: Must match the name of an existing DBSubnetGroup. Must not be default.\n\n\
        \ Example: [mydbsubnetgroup]"]
}
[@@ocaml.doc ""]

type nonrec db_subnet_quota_exceeded_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "The request would result in the user exceeding the allowed number of subnets in a DB subnet \
   groups."]

type nonrec db_snapshot = {
  snapshot_availability_zone : string_ option;
      [@ocaml.doc
        "Specifies the name of the Availability Zone where RDS stores the DB snapshot. This value \
         is valid only for snapshots that RDS stores on a Dedicated Local Zone."]
  additional_storage_volumes : additional_storage_volumes_list option;
      [@ocaml.doc
        "The additional storage volumes associated with the DB snapshot. RDS supports additional \
         storage volumes for RDS for Oracle and RDS for SQL Server."]
  dedicated_log_volume : boolean_ option;
      [@ocaml.doc "Indicates whether the DB instance has a dedicated log volume (DLV) enabled."]
  multi_tenant : boolean_optional option;
      [@ocaml.doc
        "Indicates whether the snapshot is of a DB instance using the multi-tenant configuration \
         (TRUE) or the single-tenant configuration (FALSE)."]
  db_system_id : string_ option;
      [@ocaml.doc
        "The Oracle system identifier (SID), which is the name of the Oracle database instance \
         that manages your database files. The Oracle SID is also the name of your CDB."]
  snapshot_database_time : t_stamp option;
      [@ocaml.doc
        "The timestamp of the most recent transaction applied to the database that you're backing \
         up. Thus, if you restore a snapshot, SnapshotDatabaseTime is the most recent transaction \
         in the restored DB instance. In contrast, originalSnapshotCreateTime specifies the system \
         time that the snapshot completed.\n\n\
        \ If you back up a read replica, you can determine the replica lag by comparing \
         SnapshotDatabaseTime with originalSnapshotCreateTime. For example, if \
         originalSnapshotCreateTime is two hours later than SnapshotDatabaseTime, then the replica \
         lag is two hours."]
  original_snapshot_create_time : t_stamp option;
      [@ocaml.doc
        "Specifies the time of the CreateDBSnapshot operation in Coordinated Universal Time (UTC). \
         Doesn't change when the snapshot is copied."]
  snapshot_target : string_ option;
      [@ocaml.doc
        "Specifies where manual snapshots are stored: Dedicated Local Zones, Amazon Web Services \
         Outposts or the Amazon Web Services Region."]
  tag_list : tag_list option; [@ocaml.doc ""]
  dbi_resource_id : string_ option;
      [@ocaml.doc
        "The identifier for the source DB instance, which can't be changed and which is unique to \
         an Amazon Web Services Region."]
  processor_features : processor_feature_list option;
      [@ocaml.doc
        "The number of CPU cores and the number of threads per core for the DB instance class of \
         the DB instance when the DB snapshot was created."]
  iam_database_authentication_enabled : boolean_ option;
      [@ocaml.doc
        "Indicates whether mapping of Amazon Web Services Identity and Access Management (IAM) \
         accounts to database accounts is enabled."]
  timezone : string_ option;
      [@ocaml.doc
        "The time zone of the DB snapshot. In most cases, the {!type-db_snapshot.timezone} element \
         is empty. {!type-db_snapshot.timezone} content appears only for snapshots taken from \
         Microsoft SQL Server DB instances that were created with a time zone specified."]
  db_snapshot_arn : string_ option;
      [@ocaml.doc "The Amazon Resource Name (ARN) for the DB snapshot."]
  kms_key_id : string_ option;
      [@ocaml.doc
        "If {!type-db_snapshot.encrypted} is true, the Amazon Web Services KMS key identifier for \
         the encrypted DB snapshot.\n\n\
        \ The Amazon Web Services KMS key identifier is the key ARN, key ID, alias ARN, or alias \
         name for the KMS key."]
  preferred_backup_window : string_ option;
      [@ocaml.doc
        "The daily time range during which automated backups are created if automated backups are \
         enabled, as determined by the {!type-db_snapshot.backup_retention_period}."]
  backup_retention_period : integer_optional option;
      [@ocaml.doc "The number of days for which automatic DB snapshots are retained."]
  storage_encryption_type : storage_encryption_type option;
      [@ocaml.doc
        "The type of encryption used to protect data at rest in the DB snapshot. Possible values:\n\n\
        \ \n\
         {ul {- [none] - The DB snapshot is not encrypted.} {- [sse-rds] - The DB snapshot is \
         encrypted using an Amazon Web Services owned KMS key.} {- [sse-kms] - The DB snapshot is \
         encrypted using a customer managed KMS key or Amazon Web Services managed KMS key.}}"]
  encrypted : boolean_ option; [@ocaml.doc "Indicates whether the DB snapshot is encrypted."]
  tde_credential_arn : string_ option;
      [@ocaml.doc
        "The ARN from the key store with which to associate the instance for TDE encryption."]
  storage_type : string_ option;
      [@ocaml.doc "Specifies the storage type associated with DB snapshot."]
  source_db_snapshot_identifier : string_ option;
      [@ocaml.doc
        "The DB snapshot Amazon Resource Name (ARN) that the DB snapshot was copied from. It only \
         has a value in the case of a cross-account or cross-Region copy."]
  source_region : string_ option;
      [@ocaml.doc
        "The Amazon Web Services Region that the DB snapshot was created in or copied from."]
  percent_progress : integer option;
      [@ocaml.doc "The percentage of the estimated data that has been transferred."]
  option_group_name : string_ option;
      [@ocaml.doc "Provides the option group name for the DB snapshot."]
  storage_throughput : integer_optional option;
      [@ocaml.doc "Specifies the storage throughput for the DB snapshot."]
  iops : integer_optional option;
      [@ocaml.doc
        "Specifies the Provisioned IOPS (I/O operations per second) value of the DB instance at \
         the time of the snapshot."]
  snapshot_type : string_ option; [@ocaml.doc "Provides the type of the DB snapshot."]
  license_model : string_ option;
      [@ocaml.doc "License model information for the restored DB instance."]
  engine_version : string_ option; [@ocaml.doc "Specifies the version of the database engine."]
  master_username : string_ option; [@ocaml.doc "Provides the master username for the DB snapshot."]
  instance_create_time : t_stamp option;
      [@ocaml.doc
        "Specifies the time in Coordinated Universal Time (UTC) when the DB instance, from which \
         the snapshot was taken, was created."]
  vpc_id : string_ option; [@ocaml.doc "Provides the VPC ID associated with the DB snapshot."]
  availability_zone : string_ option;
      [@ocaml.doc
        "Specifies the name of the Availability Zone the DB instance was located in at the time of \
         the DB snapshot."]
  port : integer option;
      [@ocaml.doc
        "Specifies the port that the database engine was listening on at the time of the snapshot."]
  status : string_ option; [@ocaml.doc "Specifies the status of this DB snapshot."]
  allocated_storage : integer option;
      [@ocaml.doc "Specifies the allocated storage size in gibibytes (GiB)."]
  engine : string_ option; [@ocaml.doc "Specifies the name of the database engine."]
  snapshot_create_time : t_stamp option;
      [@ocaml.doc
        "Specifies when the snapshot was taken in Coordinated Universal Time (UTC). Changes for \
         the copy when the snapshot is copied."]
  db_instance_identifier : string_ option;
      [@ocaml.doc
        "Specifies the DB instance identifier of the DB instance this DB snapshot was created from."]
  db_snapshot_identifier : string_ option;
      [@ocaml.doc "Specifies the identifier for the DB snapshot."]
}
[@@ocaml.doc
  "Contains the details of an Amazon RDS DB snapshot.\n\n\
  \ This data type is used as a response element in the [DescribeDBSnapshots] action."]

type nonrec modify_db_snapshot_result = { db_snapshot : db_snapshot option [@ocaml.doc ""] }
[@@ocaml.doc ""]

type nonrec modify_db_snapshot_message = {
  option_group_name : string_ option;
      [@ocaml.doc
        "The option group to identify with the upgraded DB snapshot.\n\n\
        \ You can specify this parameter when you upgrade an Oracle DB snapshot. The same option \
         group considerations apply when upgrading a DB snapshot as when upgrading a DB instance. \
         For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_UpgradeDBInstance.Oracle.html#USER_UpgradeDBInstance.Oracle.OGPG.OG \
         }Option group considerations} in the {i Amazon RDS User Guide.}"]
  engine_version : string_ option;
      [@ocaml.doc
        "The engine version to upgrade the DB snapshot to.\n\n\
        \ The following are the database engines and engine versions that are available when you \
         upgrade a DB snapshot.\n\n\
        \  {b MariaDB} \n\n\
        \ For the list of engine versions that are available for upgrading a DB snapshot, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/mariadb-upgrade-snapshot.html } \
         Upgrading a MariaDB DB snapshot engine version} in the {i Amazon RDS User Guide.} \n\n\
        \  {b MySQL} \n\n\
        \ For the list of engine versions that are available for upgrading a DB snapshot, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/mysql-upgrade-snapshot.html } \
         Upgrading a MySQL DB snapshot engine version} in the {i Amazon RDS User Guide.} \n\n\
        \  {b Oracle} \n\n\
        \ \n\
         {ul {- [21.0.0.0.ru-2025-04.rur-2025-04.r1] (supported for \
         21.0.0.0.ru-2022-01.rur-2022-01.r1, 21.0.0.0.ru-2022-04.rur-2022-04.r1, \
         21.0.0.0.ru-2022-07.rur-2022-07.r1, 21.0.0.0.ru-2022-10.rur-2022-10.r1, \
         21.0.0.0.ru-2023-01.rur-2023-01.r1 and 21.0.0.0.ru-2023-01.rur-2023-01.r2 DB snapshots)} \
         {- [19.0.0.0.ru-2025-04.rur-2025-04.r1] (supported for \
         19.0.0.0.ru-2019-07.rur-2019-07.r1, 19.0.0.0.ru-2019-10.rur-2019-10.r1 and \
         0.0.0.ru-2020-01.rur-2020-01.r1 DB snapshots)} {- [19.0.0.0.ru-2022-01.rur-2022-01.r1] \
         (supported for 12.2.0.1 DB snapshots)} {- [19.0.0.0.ru-2022-07.rur-2022-07.r1] (supported \
         for 12.1.0.2 DB snapshots)} {- [12.1.0.2.v8] (supported for 12.1.0.1 DB snapshots)} {- \
         [11.2.0.4.v12] (supported for 11.2.0.2 DB snapshots)} {- [11.2.0.4.v11] (supported for \
         11.2.0.3 DB snapshots)}}\n\
        \  {b PostgreSQL} \n\n\
        \ For the list of engine versions that are available for upgrading a DB snapshot, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_UpgradeDBSnapshot.PostgreSQL.html \
         } Upgrading a PostgreSQL DB snapshot engine version} in the {i Amazon RDS User Guide.}"]
  db_snapshot_identifier : string_; [@ocaml.doc "The identifier of the DB snapshot to modify."]
}
[@@ocaml.doc ""]

type nonrec attribute_value_list = string_ list [@@ocaml.doc ""]

type nonrec db_snapshot_attribute = {
  attribute_values : attribute_value_list option;
      [@ocaml.doc
        "The value or values for the manual DB snapshot attribute.\n\n\
        \ If the {!type-db_snapshot_attribute.attribute_name} field is set to [restore], then this \
         element returns a list of IDs of the Amazon Web Services accounts that are authorized to \
         copy or restore the manual DB snapshot. If a value of [all] is in the list, then the \
         manual DB snapshot is public and available for any Amazon Web Services account to copy or \
         restore."]
  attribute_name : string_ option;
      [@ocaml.doc
        "The name of the manual DB snapshot attribute.\n\n\
        \ The attribute named [restore] refers to the list of Amazon Web Services accounts that \
         have permission to copy or restore the manual DB cluster snapshot. For more information, \
         see the [ModifyDBSnapshotAttribute] API action."]
}
[@@ocaml.doc
  "Contains the name and values of a manual DB snapshot attribute\n\n\
  \ Manual DB snapshot attributes are used to authorize other Amazon Web Services accounts to \
   restore a manual DB snapshot. For more information, see the [ModifyDBSnapshotAttribute] API."]

type nonrec db_snapshot_attribute_list = db_snapshot_attribute list [@@ocaml.doc ""]

type nonrec db_snapshot_attributes_result = {
  db_snapshot_attributes : db_snapshot_attribute_list option;
      [@ocaml.doc "The list of attributes and values for the manual DB snapshot."]
  db_snapshot_identifier : string_ option;
      [@ocaml.doc "The identifier of the manual DB snapshot that the attributes apply to."]
}
[@@ocaml.doc
  "Contains the results of a successful call to the [DescribeDBSnapshotAttributes] API action.\n\n\
  \ Manual DB snapshot attributes are used to authorize other Amazon Web Services accounts to copy \
   or restore a manual DB snapshot. For more information, see the [ModifyDBSnapshotAttribute] API \
   action."]

type nonrec modify_db_snapshot_attribute_result = {
  db_snapshot_attributes_result : db_snapshot_attributes_result option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec modify_db_snapshot_attribute_message = {
  values_to_remove : attribute_value_list option;
      [@ocaml.doc
        "A list of DB snapshot attributes to remove from the attribute specified by \
         {!type-modify_db_snapshot_attribute_message.attribute_name}.\n\n\
        \ To remove authorization for other Amazon Web Services accounts to copy or restore a \
         manual snapshot, set this list to include one or more Amazon Web Services account \
         identifiers, or [all] to remove authorization for any Amazon Web Services account to copy \
         or restore the DB snapshot. If you specify [all], an Amazon Web Services account whose \
         account ID is explicitly added to the [restore] attribute can still copy or restore the \
         manual DB snapshot."]
  values_to_add : attribute_value_list option;
      [@ocaml.doc
        "A list of DB snapshot attributes to add to the attribute specified by \
         {!type-modify_db_snapshot_attribute_message.attribute_name}.\n\n\
        \ To authorize other Amazon Web Services accounts to copy or restore a manual snapshot, \
         set this list to include one or more Amazon Web Services account IDs, or [all] to make \
         the manual DB snapshot restorable by any Amazon Web Services account. Do not add the \
         [all] value for any manual DB snapshots that contain private information that you don't \
         want available to all Amazon Web Services accounts."]
  attribute_name : string_;
      [@ocaml.doc
        "The name of the DB snapshot attribute to modify.\n\n\
        \ To manage authorization for other Amazon Web Services accounts to copy or restore a \
         manual DB snapshot, set this value to [restore].\n\n\
        \  To view the list of attributes available to modify, use the \
         [DescribeDBSnapshotAttributes] API operation."]
  db_snapshot_identifier : string_;
      [@ocaml.doc "The identifier for the DB snapshot to modify the attributes for."]
}
[@@ocaml.doc ""]

type nonrec modify_db_shard_group_message = {
  compute_redundancy : integer_optional option;
      [@ocaml.doc
        "Specifies whether to create standby DB shard groups for the DB shard group. Valid values \
         are the following:\n\n\
        \ \n\
         {ul {- 0 - Creates a DB shard group without a standby DB shard group. This is the default \
         value.} {- 1 - Creates a DB shard group with a standby DB shard group in a different \
         Availability Zone (AZ).} {- 2 - Creates a DB shard group with two standby DB shard groups \
         in two different AZs.}}"]
  min_ac_u : double_optional option;
      [@ocaml.doc "The minimum capacity of the DB shard group in Aurora capacity units (ACUs)."]
  max_ac_u : double_optional option;
      [@ocaml.doc "The maximum capacity of the DB shard group in Aurora capacity units (ACUs)."]
  db_shard_group_identifier : db_shard_group_identifier;
      [@ocaml.doc "The name of the DB shard group to modify."]
}
[@@ocaml.doc ""]

type nonrec db_shard_group_already_exists_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The specified DB shard group name must be unique in your Amazon Web Services account in the \
   specified Amazon Web Services Region."]

type nonrec modify_db_recommendation_message = {
  recommended_action_updates : recommended_action_update_list option;
      [@ocaml.doc
        "The list of recommended action status to update. You can update multiple recommended \
         actions at one time."]
  status : string_ option;
      [@ocaml.doc
        "The recommendation status to update.\n\n Valid values:\n\n \n{ul {- active} {- dismissed}}"]
  locale : string_ option; [@ocaml.doc "The language of the modified recommendation."]
  recommendation_id : string_; [@ocaml.doc "The identifier of the recommendation to update."]
}
[@@ocaml.doc ""]

type nonrec doc_link = {
  url : string_ option; [@ocaml.doc "The URL for the documentation for the recommendation."]
  text : string_ option;
      [@ocaml.doc "The text with the link to documentation for the recommendation."]
}
[@@ocaml.doc "A link to documentation that provides additional information for a recommendation."]

type nonrec doc_link_list = doc_link list [@@ocaml.doc ""]

type nonrec db_recommendation = {
  issue_details : issue_details option;
      [@ocaml.doc "Details of the issue that caused the recommendation."]
  links : doc_link_list option;
      [@ocaml.doc
        "A link to documentation that provides additional information about the recommendation."]
  additional_info : string_ option;
      [@ocaml.doc
        "Additional information about the recommendation. The information might contain markdown."]
  impact : string_ option;
      [@ocaml.doc "A short description that explains the possible impact of an issue."]
  type_recommendation : string_ option;
      [@ocaml.doc
        "A short description that summarizes the recommendation to fix all the issues of the \
         recommendation type. The description might contain markdown."]
  type_detection : string_ option;
      [@ocaml.doc
        "A short description of the recommendation type. The description might contain markdown."]
  source : string_ option;
      [@ocaml.doc "The Amazon Web Services service that generated the recommendations."]
  category : string_ option;
      [@ocaml.doc
        "The category of the recommendation.\n\n\
        \ Valid values:\n\n\
        \ \n\
         {ul {- [performance efficiency]} {- [security]} {- [reliability]} {- [cost optimization]} \
         {- [operational excellence]} {- [sustainability]}}"]
  recommended_actions : recommended_action_list option;
      [@ocaml.doc "A list of recommended actions."]
  reason : string_ option;
      [@ocaml.doc
        "The reason why this recommendation was created. The information might contain markdown."]
  description : string_ option;
      [@ocaml.doc
        "A detailed description of the recommendation. The description might contain markdown."]
  recommendation : string_ option;
      [@ocaml.doc
        "A short description of the recommendation to resolve an issue. The description might \
         contain markdown."]
  detection : string_ option;
      [@ocaml.doc
        "A short description of the issue identified for this recommendation. The description \
         might contain markdown."]
  updated_time : t_stamp option; [@ocaml.doc "The time when the recommendation was last updated."]
  created_time : t_stamp option;
      [@ocaml.doc
        "The time when the recommendation was created. For example, \
         [2023-09-28T01:13:53.931000+00:00]."]
  status : string_ option;
      [@ocaml.doc
        "The current status of the recommendation.\n\n\
        \ Valid values:\n\n\
        \ \n\
         {ul {- [active] - The recommendations which are ready for you to apply.} {- [pending] - \
         The applied or scheduled recommendations which are in progress.} {- [resolved] - The \
         recommendations which are completed.} {- [dismissed] - The recommendations that you \
         dismissed.}}"]
  resource_arn : string_ option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the RDS resource associated with the recommendation."]
  severity : string_ option;
      [@ocaml.doc
        "The severity level of the recommendation. The severity level can help you decide the \
         urgency with which to address the recommendation.\n\n\
        \ Valid values:\n\n\
        \ \n\
         {ul {- [high]} {- [medium]} {- [low]} {- [informational]}}"]
  type_id : string_ option;
      [@ocaml.doc
        "A value that indicates the type of recommendation. This value determines how the \
         description is rendered."]
  recommendation_id : string_ option; [@ocaml.doc "The unique identifier of the recommendation."]
}
[@@ocaml.doc "The recommendation for your DB instances, DB clusters, and DB parameter groups."]

type nonrec db_recommendation_message = {
  db_recommendation : db_recommendation option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec modify_db_proxy_target_group_response = {
  db_proxy_target_group : db_proxy_target_group option;
      [@ocaml.doc "The settings of the modified {!type-db_proxy_target}."]
}
[@@ocaml.doc ""]

type nonrec connection_pool_configuration = {
  init_query : operator_sensitive_string option;
      [@ocaml.doc
        "Add an initialization query, or modify the current one. You can specify one or more SQL \
         statements for the proxy to run when opening each new database connection. The setting is \
         typically used with [SET] statements to make sure that each connection has identical \
         settings. Make sure the query added here is valid. This is an optional field, so you can \
         choose to leave it empty. For including multiple variables in a single SET statement, use \
         a comma separator.\n\n\
        \ For example: [SET variable1=value1, variable2=value2] \n\n\
        \ Default: no initialization query\n\n\
        \  Since you can access initialization query as part of target group configuration, it is \
         not protected by authentication or cryptographic methods. Anyone with access to view or \
         manage your proxy target group configuration can view the initialization query. You \
         should not add sensitive data, such as passwords or long-lived encryption keys, to this \
         option."]
  session_pinning_filters : string_list option;
      [@ocaml.doc
        "Each item in the list represents a class of SQL operations that normally cause all later \
         statements in a session using a proxy to be pinned to the same underlying database \
         connection. Including an item in the list exempts that class of SQL operations from the \
         pinning behavior.\n\n\
        \ Default: no session pinning filters"]
  connection_borrow_timeout : integer_optional option;
      [@ocaml.doc
        "The number of seconds for a proxy to wait for a connection to become available in the \
         connection pool. This setting only applies when the proxy has opened its maximum number \
         of connections and all connections are busy with client sessions.\n\n\
        \ Default: [120] \n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be between 0 and 300.}}"]
  max_idle_connections_percent : integer_optional option;
      [@ocaml.doc
        "A value that controls how actively the proxy closes idle database connections in the \
         connection pool. The value is expressed as a percentage of the [max_connections] setting \
         for the RDS DB instance or Aurora DB cluster used by the target group. With a high value, \
         the proxy leaves a high percentage of idle database connections open. A low value causes \
         the proxy to close more idle connections and return them to the database.\n\n\
        \ If you specify this parameter, then you must also include a value for \
         {!type-connection_pool_configuration.max_connections_percent}.\n\n\
        \ Default: The default value is half of the value of \
         {!type-connection_pool_configuration.max_connections_percent}. For example, if \
         {!type-connection_pool_configuration.max_connections_percent} is 80, then the default \
         value of {!type-connection_pool_configuration.max_idle_connections_percent} is 40. If the \
         value of {!type-connection_pool_configuration.max_connections_percent} isn't specified, \
         then for SQL Server, {!type-connection_pool_configuration.max_idle_connections_percent} \
         is [5], and for all other engines, the default is [50].\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be between 0 and the value of \
         {!type-connection_pool_configuration.max_connections_percent}.}}"]
  max_connections_percent : integer_optional option;
      [@ocaml.doc
        "The maximum size of the connection pool for each target in a target group. The value is \
         expressed as a percentage of the [max_connections] setting for the RDS DB instance or \
         Aurora DB cluster used by the target group.\n\n\
        \ If you specify {!type-connection_pool_configuration.max_idle_connections_percent}, then \
         you must also include a value for this parameter.\n\n\
        \ Default: [10] for RDS for Microsoft SQL Server, and [100] for all other engines\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be between 1 and 100.}}"]
}
[@@ocaml.doc
  "Specifies the settings that control the size and behavior of the connection pool associated \
   with a {!type-db_proxy_target_group}."]

type nonrec modify_db_proxy_target_group_request = {
  new_name : string_ option;
      [@ocaml.doc
        "The new name for the modified {!type-db_proxy_target}. An identifier must begin with a \
         letter and must contain only ASCII letters, digits, and hyphens; it can't end with a \
         hyphen or contain two consecutive hyphens.\n\n\
        \ You can't rename the [default] target group."]
  connection_pool_config : connection_pool_configuration option;
      [@ocaml.doc
        "The settings that determine the size and behavior of the connection pool for the target \
         group."]
  db_proxy_name : db_proxy_name; [@ocaml.doc "The name of the proxy."]
  target_group_name : db_proxy_target_group_name;
      [@ocaml.doc "The name of the target group to modify."]
}
[@@ocaml.doc ""]

type nonrec db_proxy_status =
  | REACTIVATING [@ocaml.doc ""]
  | SUSPENDING [@ocaml.doc ""]
  | SUSPENDED [@ocaml.doc ""]
  | DELETING [@ocaml.doc ""]
  | CREATING [@ocaml.doc ""]
  | INSUFFICIENT_RESOURCE_LIMITS [@ocaml.doc ""]
  | INCOMPATIBLE_NETWORK [@ocaml.doc ""]
  | MODIFYING [@ocaml.doc ""]
  | AVAILABLE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec endpoint_network_type =
  | DUAL [@ocaml.doc ""]
  | IPV6 [@ocaml.doc ""]
  | IPV4 [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec db_proxy = {
  target_connection_network_type : target_connection_network_type option;
      [@ocaml.doc
        "The network type that the proxy uses to connect to the target database. The network type \
         determines the IP version that the proxy uses for connections to the database.\n\n\
        \ Valid values:\n\n\
        \ \n\
         {ul {- [IPV4] - The proxy connects to the database using IPv4 only.} {- [IPV6] - The \
         proxy connects to the database using IPv6 only.}}"]
  endpoint_network_type : endpoint_network_type option;
      [@ocaml.doc
        "The network type of the DB proxy endpoint. The network type determines the IP version \
         that the proxy endpoint supports.\n\n\
        \ Valid values:\n\n\
        \ \n\
         {ul {- [IPV4] - The proxy endpoint supports IPv4 only.} {- [IPV6] - The proxy endpoint \
         supports IPv6 only.} {- [DUAL] - The proxy endpoint supports both IPv4 and IPv6.}}"]
  updated_date : t_stamp option; [@ocaml.doc "The date and time when the proxy was last updated."]
  created_date : t_stamp option; [@ocaml.doc "The date and time when the proxy was first created."]
  debug_logging : boolean_ option;
      [@ocaml.doc
        "Specifies whether the proxy logs detailed connection and query information. When you \
         enable {!type-db_proxy.debug_logging}, the proxy captures connection details and \
         connection pool behavior from your queries. Debug logging increases CloudWatch costs and \
         can impact proxy performance. Enable this option only when you need to troubleshoot \
         connection or performance issues."]
  idle_client_timeout : integer option;
      [@ocaml.doc
        "The number of seconds a connection to the proxy can have no activity before the proxy \
         drops the client connection. The proxy keeps the underlying database connection open and \
         puts it back into the connection pool for reuse by later connection requests.\n\n\
        \ Default: 1800 (30 minutes)\n\n\
        \ Constraints: 1 to 28,800"]
  require_tl_s : boolean_ option;
      [@ocaml.doc
        "Indicates whether Transport Layer Security (TLS) encryption is required for connections \
         to the proxy."]
  endpoint : string_ option;
      [@ocaml.doc
        "The endpoint that you can use to connect to the DB proxy. You include the endpoint value \
         in the connection string for a database client application."]
  role_arn : string_ option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) for the IAM role that the proxy uses to access Amazon \
         Secrets Manager."]
  auth : user_auth_config_info_list option;
      [@ocaml.doc
        "One or more data structures specifying the authorization mechanism to connect to the \
         associated RDS DB instance or Aurora DB cluster."]
  default_auth_scheme : string_ option;
      [@ocaml.doc
        "The default authentication scheme that the proxy uses for client connections to the proxy \
         and connections from the proxy to the underlying database. Valid values are [NONE] and \
         [IAM_AUTH]. When set to [IAM_AUTH], the proxy uses end-to-end IAM authentication to \
         connect to the database."]
  vpc_subnet_ids : string_list option; [@ocaml.doc "The EC2 subnet IDs for the proxy."]
  vpc_security_group_ids : string_list option;
      [@ocaml.doc "Provides a list of VPC security groups that the proxy belongs to."]
  vpc_id : string_ option; [@ocaml.doc "Provides the VPC ID of the DB proxy."]
  engine_family : string_ option;
      [@ocaml.doc
        "The kinds of databases that the proxy can connect to. This value determines which \
         database network protocol the proxy recognizes when it interprets network traffic to and \
         from the database. [MYSQL] supports Aurora MySQL, RDS for MariaDB, and RDS for MySQL \
         databases. [POSTGRESQL] supports Aurora PostgreSQL and RDS for PostgreSQL databases. \
         [SQLSERVER] supports RDS for Microsoft SQL Server databases."]
  status : db_proxy_status option;
      [@ocaml.doc
        "The current status of this proxy. A status of [available] means the proxy is ready to \
         handle requests. Other values indicate that you must wait for the proxy to be ready, or \
         take some action to resolve an issue."]
  db_proxy_arn : string_ option; [@ocaml.doc "The Amazon Resource Name (ARN) for the proxy."]
  db_proxy_name : string_ option;
      [@ocaml.doc
        "The identifier for the proxy. This name must be unique for all proxies owned by your \
         Amazon Web Services account in the specified Amazon Web Services Region."]
}
[@@ocaml.doc
  "The data structure representing a proxy managed by the RDS Proxy.\n\n\
  \ This data type is used as a response element in the [DescribeDBProxies] action."]

type nonrec modify_db_proxy_response = {
  db_proxy : db_proxy option;
      [@ocaml.doc
        "The {!type-modify_db_proxy_response.db_proxy} object representing the new settings for \
         the proxy."]
}
[@@ocaml.doc ""]

type nonrec default_auth_scheme = NONE [@ocaml.doc ""] | IAM_AUTH [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec modify_db_proxy_request = {
  security_groups : string_list option;
      [@ocaml.doc "The new list of security groups for the {!type-db_proxy}."]
  role_arn : arn option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the IAM role that the proxy uses to access secrets in \
         Amazon Web Services Secrets Manager."]
  debug_logging : boolean_optional option;
      [@ocaml.doc
        "Specifies whether the proxy logs detailed connection and query information. When you \
         enable {!type-modify_db_proxy_request.debug_logging}, the proxy captures connection \
         details and connection pool behavior from your queries. Debug logging increases \
         CloudWatch costs and can impact proxy performance. Enable this option only when you need \
         to troubleshoot connection or performance issues."]
  idle_client_timeout : integer_optional option;
      [@ocaml.doc
        "The number of seconds that a connection to the proxy can be inactive before the proxy \
         disconnects it. You can set this value higher or lower than the connection timeout limit \
         for the associated database."]
  require_tl_s : boolean_optional option;
      [@ocaml.doc
        "Whether Transport Layer Security (TLS) encryption is required for connections to the \
         proxy. By enabling this setting, you can enforce encrypted TLS connections to the proxy, \
         even if the associated database doesn't use TLS."]
  auth : user_auth_config_list option;
      [@ocaml.doc "The new authentication settings for the {!type-db_proxy}."]
  default_auth_scheme : default_auth_scheme option;
      [@ocaml.doc
        "The default authentication scheme that the proxy uses for client connections to the proxy \
         and connections from the proxy to the underlying database. Valid values are [NONE] and \
         [IAM_AUTH]. When set to [IAM_AUTH], the proxy uses end-to-end IAM authentication to \
         connect to the database."]
  new_db_proxy_name : db_proxy_name option;
      [@ocaml.doc
        "The new identifier for the {!type-db_proxy}. An identifier must begin with a letter and \
         must contain only ASCII letters, digits, and hyphens; it can't end with a hyphen or \
         contain two consecutive hyphens."]
  db_proxy_name : db_proxy_name; [@ocaml.doc "The identifier for the {!type-db_proxy} to modify."]
}
[@@ocaml.doc ""]

type nonrec db_proxy_endpoint_status =
  | DELETING [@ocaml.doc ""]
  | CREATING [@ocaml.doc ""]
  | INSUFFICIENT_RESOURCE_LIMITS [@ocaml.doc ""]
  | INCOMPATIBLE_NETWORK [@ocaml.doc ""]
  | MODIFYING [@ocaml.doc ""]
  | AVAILABLE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec db_proxy_endpoint_target_role = READ_ONLY [@ocaml.doc ""] | READ_WRITE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec db_proxy_endpoint = {
  endpoint_network_type : endpoint_network_type option;
      [@ocaml.doc
        "The network type of the DB proxy endpoint. The network type determines the IP version \
         that the proxy endpoint supports.\n\n\
        \ Valid values:\n\n\
        \ \n\
         {ul {- [IPV4] - The proxy endpoint supports IPv4 only.} {- [IPV6] - The proxy endpoint \
         supports IPv6 only.} {- [DUAL] - The proxy endpoint supports both IPv4 and IPv6.}}"]
  is_default : boolean_ option;
      [@ocaml.doc
        "Indicates whether this endpoint is the default endpoint for the associated DB proxy. \
         Default DB proxy endpoints always have read/write capability. Other endpoints that you \
         associate with the DB proxy can be either read/write or read-only."]
  target_role : db_proxy_endpoint_target_role option;
      [@ocaml.doc
        "A value that indicates whether the DB proxy endpoint can be used for read/write or \
         read-only operations."]
  created_date : t_stamp option;
      [@ocaml.doc "The date and time when the DB proxy endpoint was first created."]
  endpoint : string_ option;
      [@ocaml.doc
        "The endpoint that you can use to connect to the DB proxy. You include the endpoint value \
         in the connection string for a database client application."]
  vpc_subnet_ids : string_list option; [@ocaml.doc "The EC2 subnet IDs for the DB proxy endpoint."]
  vpc_security_group_ids : string_list option;
      [@ocaml.doc "Provides a list of VPC security groups that the DB proxy endpoint belongs to."]
  vpc_id : string_ option; [@ocaml.doc "Provides the VPC ID of the DB proxy endpoint."]
  status : db_proxy_endpoint_status option;
      [@ocaml.doc
        "The current status of this DB proxy endpoint. A status of [available] means the endpoint \
         is ready to handle requests. Other values indicate that you must wait for the endpoint to \
         be ready, or take some action to resolve an issue."]
  db_proxy_name : string_ option;
      [@ocaml.doc "The identifier for the DB proxy that is associated with this DB proxy endpoint."]
  db_proxy_endpoint_arn : string_ option;
      [@ocaml.doc "The Amazon Resource Name (ARN) for the DB proxy endpoint."]
  db_proxy_endpoint_name : string_ option;
      [@ocaml.doc
        "The name for the DB proxy endpoint. An identifier must begin with a letter and must \
         contain only ASCII letters, digits, and hyphens; it can't end with a hyphen or contain \
         two consecutive hyphens."]
}
[@@ocaml.doc
  "The data structure representing an endpoint associated with a DB proxy. RDS automatically \
   creates one endpoint for each DB proxy. For Aurora DB clusters, you can associate additional \
   endpoints with the same DB proxy. These endpoints can be read/write or read-only. They can also \
   reside in different VPCs than the associated DB proxy.\n\n\
  \ This data type is used as a response element in the [DescribeDBProxyEndpoints] operation."]

type nonrec modify_db_proxy_endpoint_response = {
  db_proxy_endpoint : db_proxy_endpoint option;
      [@ocaml.doc
        "The {!type-modify_db_proxy_endpoint_response.db_proxy_endpoint} object representing the \
         new settings for the DB proxy endpoint."]
}
[@@ocaml.doc ""]

type nonrec db_proxy_endpoint_name = string [@@ocaml.doc ""]

type nonrec modify_db_proxy_endpoint_request = {
  vpc_security_group_ids : string_list option;
      [@ocaml.doc
        "The VPC security group IDs for the DB proxy endpoint. When the DB proxy endpoint uses a \
         different VPC than the original proxy, you also specify a different set of security group \
         IDs than for the original proxy."]
  new_db_proxy_endpoint_name : db_proxy_endpoint_name option;
      [@ocaml.doc
        "The new identifier for the {!type-db_proxy_endpoint}. An identifier must begin with a \
         letter and must contain only ASCII letters, digits, and hyphens; it can't end with a \
         hyphen or contain two consecutive hyphens."]
  db_proxy_endpoint_name : db_proxy_endpoint_name;
      [@ocaml.doc
        "The name of the DB proxy sociated with the DB proxy endpoint that you want to modify."]
}
[@@ocaml.doc ""]

type nonrec invalid_db_proxy_endpoint_state_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "You can't perform this operation while the DB proxy endpoint is in a particular state."]

type nonrec db_proxy_endpoint_already_exists_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The specified DB proxy endpoint name must be unique for all DB proxy endpoints owned by your \
   Amazon Web Services account in the specified Amazon Web Services Region."]

type nonrec db_proxy_already_exists_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "The specified proxy name must be unique for all proxies owned by your Amazon Web Services \
   account in the specified Amazon Web Services Region."]

type nonrec modify_db_parameter_group_message = {
  parameters : parameters_list;
      [@ocaml.doc
        "An array of parameter names, values, and the application methods for the parameter \
         update. At least one parameter name, value, and application method must be supplied; \
         later arguments are optional. A maximum of 20 parameters can be modified in a single \
         request.\n\n\
        \ Valid Values (for the application method): [immediate | pending-reboot] \n\n\
        \ You can use the [immediate] value with dynamic parameters only. You can use the \
         [pending-reboot] value for both dynamic and static parameters.\n\n\
        \ When the application method is [immediate], changes to dynamic parameters are applied \
         immediately to the DB instances associated with the parameter group.\n\n\
        \ When the application method is [pending-reboot], changes to dynamic and static \
         parameters are applied after a reboot without failover to the DB instances associated \
         with the parameter group.\n\n\
        \  You can't use [pending-reboot] with dynamic parameters on RDS for SQL Server DB \
         instances. Use [immediate].\n\n\
        \  For more information on modifying DB parameters, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_WorkingWithParamGroups.html \
         }Working with DB parameter groups} in the {i Amazon RDS User Guide}."]
  db_parameter_group_name : string_;
      [@ocaml.doc
        "The name of the DB parameter group.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If supplied, must match the name of an existing {!type-db_parameter_group}.}}"]
}
[@@ocaml.doc ""]

type nonrec modify_db_instance_result = { db_instance : db_instance option [@ocaml.doc ""] }
[@@ocaml.doc ""]

type nonrec cloudwatch_logs_export_configuration = {
  disable_log_types : log_type_list option;
      [@ocaml.doc
        "The list of log types to disable.\n\n\
        \ The following values are valid for each DB engine:\n\n\
        \ \n\
         {ul {- Aurora MySQL - [audit | error | general | slowquery]} {- Aurora PostgreSQL - \
         [postgresql]} {- RDS for MySQL - [error | general | slowquery]} {- RDS for PostgreSQL - \
         [postgresql | upgrade]}}"]
  enable_log_types : log_type_list option;
      [@ocaml.doc
        "The list of log types to enable.\n\n\
        \ The following values are valid for each DB engine:\n\n\
        \ \n\
         {ul {- Aurora MySQL - [audit | error | general | slowquery]} {- Aurora PostgreSQL - \
         [postgresql]} {- RDS for MySQL - [error | general | slowquery]} {- RDS for PostgreSQL - \
         [postgresql | upgrade]}}"]
}
[@@ocaml.doc
  "The configuration setting for the log types to be enabled for export to CloudWatch Logs for a \
   specific DB instance or DB cluster.\n\n\
  \ The {!type-cloudwatch_logs_export_configuration.enable_log_types} and \
   {!type-cloudwatch_logs_export_configuration.disable_log_types} arrays determine which logs will \
   be exported (or not exported) to CloudWatch Logs. The values within these arrays depend on the \
   DB engine being used.\n\n\
  \ For more information about exporting CloudWatch Logs for Amazon RDS DB instances, see {{: \
   https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_LogAccess.html#USER_LogAccess.Procedural.UploadtoCloudWatch \
   }Publishing Database Logs to Amazon CloudWatch Logs } in the {i Amazon RDS User Guide}.\n\n\
  \ For more information about exporting CloudWatch Logs for Amazon Aurora DB clusters, see {{: \
   https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/USER_LogAccess.html#USER_LogAccess.Procedural.UploadtoCloudWatch \
   }Publishing Database Logs to Amazon CloudWatch Logs} in the {i Amazon Aurora User Guide}."]

type nonrec aws_backup_recovery_point_arn = string [@@ocaml.doc ""]

type nonrec modify_additional_storage_volume = {
  set_for_delete : boolean_optional option;
      [@ocaml.doc
        "Indicates whether to delete the additional storage volume. The value [true] schedules the \
         volume for deletion. You can delete an additional storage volume only when it doesn't \
         contain database files or other data."]
  storage_type : string_ option;
      [@ocaml.doc
        "The new storage type for the additional storage volume.\n\n Valid Values: [GP3 | IO2]"]
  storage_throughput : integer_optional option;
      [@ocaml.doc
        "The storage throughput value for the additional storage volume, in mebibytes per second \
         (MiBps). This setting applies only to the General Purpose SSD ([gp3]) storage type."]
  max_allocated_storage : integer_optional option;
      [@ocaml.doc
        "The upper limit in gibibytes (GiB) to which RDS can automatically scale the storage of \
         the additional storage volume. You must provide a value greater than or equal to \
         {!type-modify_additional_storage_volume.allocated_storage}."]
  iop_s : integer_optional option;
      [@ocaml.doc
        "The number of I/O operations per second (IOPS) provisioned for the additional storage \
         volume. This setting is only supported for Provisioned IOPS SSD ([io1] and [io2]) storage \
         types."]
  allocated_storage : integer_optional option;
      [@ocaml.doc
        "The amount of storage allocated for the additional storage volume, in gibibytes (GiB). \
         The minimum is 20 GiB. The maximum is 65,536 GiB (64 TiB)."]
  volume_name : string_;
      [@ocaml.doc
        "The name of the additional storage volume that you want to modify.\n\n\
        \ Valid Values: [RDSDBDATA2 | RDSDBDATA3 | RDSDBDATA4]"]
}
[@@ocaml.doc "Contains details about the modification of an additional storage volume."]

type nonrec modify_additional_storage_volumes_list = modify_additional_storage_volume list
[@@ocaml.doc ""]

type nonrec master_user_authentication_type =
  | IAM_DB_AUTH [@ocaml.doc ""]
  | PASSWORD [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec modify_db_instance_message = {
  master_user_authentication_type : master_user_authentication_type option;
      [@ocaml.doc
        "Specifies the authentication type for the master user. With IAM master user \
         authentication, you can change the master DB user to use IAM database authentication.\n\n\
        \ You can specify one of the following values:\n\n\
        \ \n\
         {ul {- [password] - Use standard database authentication with a password.} {- \
         [iam-db-auth] - Use IAM database authentication for the master user.}}\n\
        \ This option is only valid for RDS for PostgreSQL and Aurora PostgreSQL engines."]
  tag_specifications : tag_specification_list option;
      [@ocaml.doc
        "Tags to assign to resources associated with the DB instance.\n\n\
        \ Valid Values: \n\n\
        \ \n\
         {ul {- [auto-backup] - The DB instance's automated backup.}}"]
  additional_storage_volumes : modify_additional_storage_volumes_list option;
      [@ocaml.doc
        "A list of additional storage volumes to modify or delete for the DB instance. You can \
         create up to 3 additional storage volumes. Additional storage volumes are supported for \
         RDS for Oracle and RDS for SQL Server DB instances only."]
  engine : string_ option;
      [@ocaml.doc
        "The target Oracle DB engine when you convert a non-CDB to a CDB. This intermediate step \
         is necessary to upgrade an Oracle Database 19c non-CDB to an Oracle Database 21c CDB.\n\n\
        \ Note the following requirements:\n\n\
        \ \n\
         {ul {- Make sure that you specify [oracle-ee-cdb] or [oracle-se2-cdb].} {- Make sure that \
         your DB engine runs Oracle Database 19c with an April 2021 or later RU.}}\n\
        \ Note the following limitations:\n\n\
        \ \n\
         {ul {- You can't convert a CDB to a non-CDB.} {- You can't convert a replica database.} \
         {- You can't convert a non-CDB to a CDB and upgrade the engine version in the same \
         command.} {- You can't convert the existing custom parameter or option group when it has \
         options or parameters that are permanent or persistent. In this situation, the DB \
         instance reverts to the default option and parameter group. To avoid reverting to the \
         default, specify a new parameter group with [--db-parameter-group-name] and a new option \
         group with [--option-group-name].}}"]
  dedicated_log_volume : boolean_optional option;
      [@ocaml.doc "Indicates whether the DB instance has a dedicated log volume (DLV) enabled."]
  multi_tenant : boolean_optional option;
      [@ocaml.doc
        "Specifies whether the to convert your DB instance from the single-tenant \
         con\239\172\129guration to the multi-tenant con\239\172\129guration. This parameter is \
         supported only for RDS for Oracle CDB instances.\n\n\
        \ During the conversion, RDS creates an initial tenant database and associates the DB \
         name, master user name, character set, and national character set metadata with this \
         database. The tags associated with the instance also propagate to the initial tenant \
         database. You can add more tenant databases to your DB instance by using the \
         [CreateTenantDatabase] operation.\n\n\
        \  The conversion to the multi-tenant configuration is permanent and irreversible, so you \
         can't later convert back to the single-tenant configuration. When you specify this \
         parameter, you must also specify {!type-modify_db_instance_message.apply_immediately}."]
  master_user_secret_kms_key_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services KMS key identifier to encrypt a secret that is automatically \
         generated and managed in Amazon Web Services Secrets Manager.\n\n\
        \ This setting is valid only if both of the following conditions are met:\n\n\
        \ \n\
         {ul {- The DB instance doesn't manage the master user password in Amazon Web Services \
         Secrets Manager.\n\n\
        \ If the DB instance already manages the master user password in Amazon Web Services \
         Secrets Manager, you can't change the KMS key used to encrypt the secret.} {- You are \
         turning on {!type-modify_db_instance_message.manage_master_user_password} to manage the \
         master user password in Amazon Web Services Secrets Manager.\n\n\
        \ If you are turning on {!type-modify_db_instance_message.manage_master_user_password} and \
         don't specify {!type-modify_db_instance_message.master_user_secret_kms_key_id}, then the \
         [aws/secretsmanager] KMS key is used to encrypt the secret. If the secret is in a \
         different Amazon Web Services account, then you can't use the [aws/secretsmanager] KMS \
         key to encrypt the secret, and you must use a customer managed KMS key.}}\n\
        \ The Amazon Web Services KMS key identifier is the key ARN, key ID, alias ARN, or alias \
         name for the KMS key. To use a KMS key in a different Amazon Web Services account, \
         specify the key ARN or alias ARN.\n\n\
        \ There is a default KMS key for your Amazon Web Services account. Your Amazon Web \
         Services account has a different default KMS key for each Amazon Web Services Region."]
  rotate_master_user_password : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to rotate the secret managed by Amazon Web Services Secrets Manager for \
         the master user password.\n\n\
        \ This setting is valid only if the master user password is managed by RDS in Amazon Web \
         Services Secrets Manager for the DB instance. The secret value contains the updated \
         password.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/rds-secrets-manager.html }Password \
         management with Amazon Web Services Secrets Manager} in the {i Amazon RDS User Guide.} \n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- You must apply the change immediately when rotating the master user password.}}"]
  manage_master_user_password : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to manage the master user password with Amazon Web Services Secrets \
         Manager.\n\n\
        \ If the DB instance doesn't manage the master user password with Amazon Web Services \
         Secrets Manager, you can turn on this management. In this case, you can't specify \
         {!type-modify_db_instance_message.master_user_password}.\n\n\
        \ If the DB instance already manages the master user password with Amazon Web Services \
         Secrets Manager, and you specify that the master user password is not managed with Amazon \
         Web Services Secrets Manager, then you must specify \
         {!type-modify_db_instance_message.master_user_password}. In this case, Amazon RDS deletes \
         the secret and uses the new password for the master user specified by \
         {!type-modify_db_instance_message.master_user_password}.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/rds-secrets-manager.html }Password \
         management with Amazon Web Services Secrets Manager} in the {i Amazon RDS User Guide.} \n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Can't manage the master user password with Amazon Web Services Secrets Manager if \
         {!type-modify_db_instance_message.master_user_password} is specified.} {- Can't specify \
         for RDS for Oracle CDB instances in the multi-tenant configuration. Use \
         [ModifyTenantDatabase] instead.} {- Can't specify the parameters \
         {!type-modify_db_instance_message.manage_master_user_password} and \
         {!type-modify_db_instance_message.multi_tenant} in the same operation.}}"]
  aws_backup_recovery_point_arn : aws_backup_recovery_point_arn option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the recovery point in Amazon Web Services Backup.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances."]
  network_type : string_ option;
      [@ocaml.doc
        "The network type of the DB instance.\n\n\
        \ The network type is determined by the {!type-db_subnet_group} specified for the DB \
         instance. A {!type-db_subnet_group} can support only the IPv4 protocol or the IPv4 and \
         the IPv6 protocols ([DUAL]).\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_VPC.WorkingWithRDSInstanceinaVPC.html \
         } Working with a DB instance in a VPC} in the {i Amazon RDS User Guide.} \n\n\
        \ Valid Values: [IPV4 | DUAL]"]
  enable_customer_owned_ip : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to enable a customer-owned IP address (CoIP) for an RDS on Outposts DB \
         instance.\n\n\
        \ A {i CoIP} provides local or external connectivity to resources in your Outpost subnets \
         through your on-premises network. For some use cases, a CoIP can provide lower latency \
         for connections to the DB instance from outside of its virtual private cloud (VPC) on \
         your local network.\n\n\
        \ For more information about RDS on Outposts, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/rds-on-outposts.html }Working with \
         Amazon RDS on Amazon Web Services Outposts} in the {i Amazon RDS User Guide}.\n\n\
        \ For more information about CoIPs, see {{: \
         https://docs.aws.amazon.com/outposts/latest/userguide/routing.html#ip-addressing \
         }Customer-owned IP addresses} in the {i Amazon Web Services Outposts User Guide}."]
  resume_full_automation_mode_minutes : integer_optional option;
      [@ocaml.doc
        "The number of minutes to pause the automation. When the time period ends, RDS Custom \
         resumes full automation.\n\n\
        \ Default: [60] \n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be at least 60.} {- Must be no more than 1,440.}}"]
  automation_mode : automation_mode option;
      [@ocaml.doc
        "The automation mode of the RDS Custom DB instance. If [full], the DB instance automates \
         monitoring and instance recovery. If [all paused], the instance pauses automation for the \
         duration set by {!type-modify_db_instance_message.resume_full_automation_mode_minutes}."]
  replica_mode : replica_mode option;
      [@ocaml.doc
        "The open mode of a replica database.\n\n\
        \ This parameter is only supported for Db2 DB instances and Oracle DB instances.\n\n\
        \ \n\
         {ul {- {b Db2} Standby DB replicas are included in Db2 Advanced Edition (AE), Db2 \
         Community Edition (CE), and Db2 Standard Edition (SE). The main use case for standby \
         replicas is cross-Region disaster recovery. Because it doesn't accept user connections, a \
         standby replica can't serve a read-only workload.\n\n\
        \ You can create a combination of standby and read-only DB replicas for the same primary \
         DB instance. For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/db2-replication.html }Working with \
         replicas for Amazon RDS for Db2} in the {i Amazon RDS User Guide}.\n\n\
        \ To create standby DB replicas for RDS for Db2, set this parameter to [mounted].} {- {b \
         Oracle} Mounted DB replicas are included in Oracle Database Enterprise Edition. The main \
         use case for mounted replicas is cross-Region disaster recovery. The primary database \
         doesn't use Active Data Guard to transmit information to the mounted replica. Because it \
         doesn't accept user connections, a mounted replica can't serve a read-only workload.\n\n\
        \ You can create a combination of mounted and read-only DB replicas for the same primary \
         DB instance. For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/oracle-read-replicas.html }Working \
         with read replicas for Amazon RDS for Oracle} in the {i Amazon RDS User Guide}.\n\n\
        \ For RDS Custom, you must specify this parameter and set it to [mounted]. The value won't \
         be set by default. After replica creation, you can manage the open mode manually.}}"]
  certificate_rotation_restart : boolean_optional option;
      [@ocaml.doc
        "Specifies whether the DB instance is restarted when you rotate your SSL/TLS certificate.\n\n\
        \ By default, the DB instance is restarted when you rotate your SSL/TLS certificate. The \
         certificate is not updated until the DB instance is restarted.\n\n\
        \  Set this parameter only if you are {i not} using SSL/TLS to connect to the DB instance.\n\n\
        \  If you are using SSL/TLS to connect to the DB instance, follow the appropriate \
         instructions for your DB engine to rotate your SSL/TLS certificate:\n\n\
        \ \n\
         {ul {- For more information about rotating your SSL/TLS certificate for RDS DB engines, \
         see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/UsingWithRDS.SSL-certificate-rotation.html \
         } Rotating Your SSL/TLS Certificate.} in the {i Amazon RDS User Guide.}} {- For more \
         information about rotating your SSL/TLS certificate for Aurora DB engines, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/UsingWithRDS.SSL-certificate-rotation.html \
         } Rotating Your SSL/TLS Certificate} in the {i Amazon Aurora User Guide}.}}\n\
        \ This setting doesn't apply to RDS Custom DB instances."]
  max_allocated_storage : integer_optional option;
      [@ocaml.doc
        "The upper limit in gibibytes (GiB) to which Amazon RDS can automatically scale the \
         storage of the DB instance.\n\n\
        \ For more information about this setting, including limitations that apply to it, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_PIOPS.StorageTypes.html#USER_PIOPS.Autoscaling \
         } Managing capacity automatically with Amazon RDS storage autoscaling} in the {i Amazon \
         RDS User Guide}.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances."]
  deletion_protection : boolean_optional option;
      [@ocaml.doc
        "Specifies whether the DB instance has deletion protection enabled. The database can't be \
         deleted when deletion protection is enabled. By default, deletion protection isn't \
         enabled. For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_DeleteInstance.html } \
         Deleting a DB Instance}.\n\n\
        \ This setting doesn't apply to Amazon Aurora DB instances. You can enable or disable \
         deletion protection for the DB cluster. For more information, see [ModifyDBCluster]. DB \
         instances in a DB cluster can be deleted even when deletion protection is enabled for the \
         DB cluster."]
  use_default_processor_features : boolean_optional option;
      [@ocaml.doc
        "Specifies whether the DB instance class of the DB instance uses its default processor \
         features.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances."]
  processor_features : processor_feature_list option;
      [@ocaml.doc
        "The number of CPU cores and the number of threads per core for the DB instance class of \
         the DB instance.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances."]
  cloudwatch_logs_export_configuration : cloudwatch_logs_export_configuration option;
      [@ocaml.doc
        "The log types to be enabled for export to CloudWatch Logs for a specific DB instance.\n\n\
        \ A change to the {!type-modify_db_instance_message.cloudwatch_logs_export_configuration} \
         parameter is always applied to the DB instance immediately. Therefore, the \
         {!type-modify_db_instance_message.apply_immediately} parameter has no effect.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances.\n\n\
        \ The following values are valid for each DB engine:\n\n\
        \ \n\
         {ul {- Aurora MySQL - [audit | error | general | slowquery | iam-db-auth-error]} {- \
         Aurora PostgreSQL - [postgresql | iam-db-auth-error]} {- RDS for MySQL - [error | general \
         | slowquery | iam-db-auth-error]} {- RDS for PostgreSQL - [postgresql | upgrade | \
         iam-db-auth-error]}}\n\
        \ For more information about exporting CloudWatch Logs for Amazon RDS, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_LogAccess.html#USER_LogAccess.Procedural.UploadtoCloudWatch \
         } Publishing Database Logs to Amazon CloudWatch Logs} in the {i Amazon RDS User Guide}.\n\n\
        \ For more information about exporting CloudWatch Logs for Amazon Aurora, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/USER_LogAccess.html#USER_LogAccess.Procedural.UploadtoCloudWatch \
         }Publishing Database Logs to Amazon CloudWatch Logs} in the {i Amazon Aurora User Guide}."]
  performance_insights_retention_period : integer_optional option;
      [@ocaml.doc
        "The number of days to retain Performance Insights data.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances.\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- [7]} {- {i month} * 31, where {i month} is a number of months from 1-23. Examples: \
         [93] (3 months * 31), [341] (11 months * 31), [589] (19 months * 31)} {- [731]}}\n\
        \ Default: [7] days\n\n\
        \ If you specify a retention period that isn't valid, such as [94], Amazon RDS returns an \
         error."]
  performance_insights_kms_key_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services KMS key identifier for encryption of Performance Insights data.\n\n\
        \ The Amazon Web Services KMS key identifier is the key ARN, key ID, alias ARN, or alias \
         name for the KMS key.\n\n\
        \ If you don't specify a value for \
         {!type-modify_db_instance_message.performance_insights_kms_key_id}, then Amazon RDS uses \
         your default KMS key. There is a default KMS key for your Amazon Web Services account. \
         Your Amazon Web Services account has a different default KMS key for each Amazon Web \
         Services Region.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances."]
  enable_performance_insights : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to enable Performance Insights for the DB instance.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_PerfInsights.html }Using \
         Amazon Performance Insights} in the {i Amazon RDS User Guide}.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances."]
  database_insights_mode : database_insights_mode option;
      [@ocaml.doc
        "Specifies the mode of Database Insights to enable for the DB instance.\n\n\
        \  Aurora DB instances inherit this value from the DB cluster, so you can't change this \
         value."]
  enable_iam_database_authentication : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to enable mapping of Amazon Web Services Identity and Access Management \
         (IAM) accounts to database accounts. By default, mapping isn't enabled.\n\n\
        \ This setting doesn't apply to Amazon Aurora. Mapping Amazon Web Services IAM accounts to \
         database accounts is managed by the DB cluster.\n\n\
        \ For more information about IAM database authentication, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/UsingWithRDS.IAMDBAuth.html } IAM \
         Database Authentication for MySQL and PostgreSQL} in the {i Amazon RDS User Guide.} \n\n\
        \ This setting doesn't apply to RDS Custom DB instances."]
  promotion_tier : integer_optional option;
      [@ocaml.doc
        "The order of priority in which an Aurora Replica is promoted to the primary instance \
         after a failure of the existing primary instance. For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/Concepts.AuroraHighAvailability.html#Aurora.Managing.FaultTolerance \
         } Fault Tolerance for an Aurora DB Cluster} in the {i Amazon Aurora User Guide}.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances.\n\n\
        \ Default: [1] \n\n\
        \ Valid Values: [0 - 15]"]
  domain_iam_role_name : string_ option;
      [@ocaml.doc
        "The name of the IAM role to use when making API calls to the Directory Service.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances."]
  monitoring_role_arn : string_ option;
      [@ocaml.doc
        "The ARN for the IAM role that permits RDS to send enhanced monitoring metrics to Amazon \
         CloudWatch Logs. For example, [arn:aws:iam:123456789012:role/emaccess]. For information \
         on creating a monitoring role, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_Monitoring.html#USER_Monitoring.OS.IAMRole \
         }To create an IAM role for Amazon RDS Enhanced Monitoring} in the {i Amazon RDS User \
         Guide.} \n\n\
        \ If {!type-modify_db_instance_message.monitoring_interval} is set to a value other than \
         [0], supply a {!type-modify_db_instance_message.monitoring_role_arn} value.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances."]
  publicly_accessible : boolean_optional option;
      [@ocaml.doc
        "Specifies whether the DB instance is publicly accessible.\n\n\
        \ When the DB instance is publicly accessible and you connect from outside of the DB \
         instance's virtual private cloud (VPC), its Domain Name System (DNS) endpoint resolves to \
         the public IP address. When you connect from within the same VPC as the DB instance, the \
         endpoint resolves to the private IP address. Access to the DB instance is ultimately \
         controlled by the security group it uses. That public access isn't permitted if the \
         security group assigned to the DB instance doesn't permit it.\n\n\
        \ When the DB instance isn't publicly accessible, it is an internal DB instance with a DNS \
         name that resolves to a private IP address.\n\n\
        \  {!type-modify_db_instance_message.publicly_accessible} only applies to DB instances in \
         a VPC. The DB instance must be part of a public subnet and \
         {!type-modify_db_instance_message.publicly_accessible} must be enabled for it to be \
         publicly accessible.\n\n\
        \ Changes to the {!type-modify_db_instance_message.publicly_accessible} parameter are \
         applied immediately regardless of the value of the \
         {!type-modify_db_instance_message.apply_immediately} parameter."]
  db_port_number : integer_optional option;
      [@ocaml.doc
        "The port number on which the database accepts connections.\n\n\
        \ The value of the {!type-modify_db_instance_message.db_port_number} parameter must not \
         match any of the port values specified for options in the option group for the DB \
         instance.\n\n\
        \ If you change the {!type-modify_db_instance_message.db_port_number} value, your database \
         restarts regardless of the value of the \
         {!type-modify_db_instance_message.apply_immediately} parameter.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances.\n\n\
        \ Valid Values: [1150-65535] \n\n\
        \ Default:\n\n\
        \ \n\
         {ul {- Amazon Aurora - [3306]} {- RDS for Db2 - [50000]} {- RDS for MariaDB - [3306]} {- \
         RDS for Microsoft SQL Server - [1433]} {- RDS for MySQL - [3306]} {- RDS for Oracle - \
         [1521]} {- RDS for PostgreSQL - [5432]}}\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- For RDS for Microsoft SQL Server, the value can't be [1234], [1434], [3260], \
         [3343], [3389], [47001], or [49152-49156].}}"]
  monitoring_interval : integer_optional option;
      [@ocaml.doc
        "The interval, in seconds, between points when Enhanced Monitoring metrics are collected \
         for the DB instance. To disable collection of Enhanced Monitoring metrics, specify [0].\n\n\
        \ If {!type-modify_db_instance_message.monitoring_role_arn} is specified, set \
         {!type-modify_db_instance_message.monitoring_interval} to a value other than [0].\n\n\
        \ This setting doesn't apply to RDS Custom DB instances.\n\n\
        \ Valid Values: [0 | 1 | 5 | 10 | 15 | 30 | 60] \n\n\
        \ Default: [0]"]
  copy_tags_to_snapshot : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to copy all tags from the DB instance to snapshots of the DB instance. \
         By default, tags aren't copied.\n\n\
        \ This setting doesn't apply to Amazon Aurora DB instances. Copying tags to snapshots is \
         managed by the DB cluster. Setting this value for an Aurora DB instance has no effect on \
         the DB cluster setting. For more information, see [ModifyDBCluster]."]
  disable_domain : boolean_optional option;
      [@ocaml.doc "Specifies whether to remove the DB instance from the Active Directory domain."]
  domain_dns_ips : string_list option;
      [@ocaml.doc
        "The IPv4 DNS IP addresses of your primary and secondary Active Directory domain \
         controllers.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Two IP addresses must be provided. If there isn't a secondary domain controller, \
         use the IP address of the primary domain controller for both entries in the list.}}\n\
        \ Example: [123.124.125.126,234.235.236.237]"]
  domain_auth_secret_arn : string_ option;
      [@ocaml.doc
        "The ARN for the Secrets Manager secret with the credentials for the user joining the \
         domain.\n\n\
        \ Example: \
         [arn:aws:secretsmanager:region:account-number:secret:myselfmanagedADtestsecret-123456]"]
  domain_ou : string_ option;
      [@ocaml.doc
        "The Active Directory organizational unit for your DB instance to join.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be in the distinguished name format.}}\n\
        \ Example: [OU=mymanagedADtestOU,DC=mymanagedADtest,DC=mymanagedAD,DC=mydomain]"]
  domain_fqdn : string_ option;
      [@ocaml.doc
        "The fully qualified domain name (FQDN) of an Active Directory domain.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Can't be longer than 64 characters.}}\n\
        \ Example: [mymanagedADtest.mymanagedAD.mydomain]"]
  domain : string_ option;
      [@ocaml.doc
        "The Active Directory directory ID to move the DB instance to. Specify [none] to remove \
         the instance from its current domain. You must create the domain before this operation. \
         Currently, you can create only Db2, MySQL, Microsoft SQL Server, Oracle, and PostgreSQL \
         DB instances in an Active Directory Domain.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/kerberos-authentication.html } \
         Kerberos Authentication} in the {i Amazon RDS User Guide}.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances."]
  ca_certificate_identifier : string_ option;
      [@ocaml.doc
        "The CA certificate identifier to use for the DB instance's server certificate.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/UsingWithRDS.SSL.html }Using \
         SSL/TLS to encrypt a connection to a DB instance} in the {i Amazon RDS User Guide} and \
         {{: https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/UsingWithRDS.SSL.html } \
         Using SSL/TLS to encrypt a connection to a DB cluster} in the {i Amazon Aurora User \
         Guide}."]
  tde_credential_password : sensitive_string option;
      [@ocaml.doc
        "The password for the given ARN from the key store in order to access the device.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances."]
  tde_credential_arn : string_ option;
      [@ocaml.doc
        "The ARN from the key store with which to associate the instance for TDE encryption.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances."]
  storage_type : string_ option;
      [@ocaml.doc
        "The storage type to associate with the DB instance.\n\n\
        \ If you specify [io1], [io2], or [gp3] you must also include a value for the \
         {!type-modify_db_instance_message.iops} parameter.\n\n\
        \ If you choose to migrate your DB instance from using standard storage to gp2 (General \
         Purpose SSD), gp3, or Provisioned IOPS (io1), or from these storage types to standard \
         storage, the process can take time. The duration of the migration depends on several \
         factors such as database load, storage size, storage type (standard or Provisioned IOPS), \
         amount of IOPS provisioned (if any), and the number of prior scale storage operations. \
         Typical migration times are under 24 hours, but the process can take up to several days \
         in some cases. During the migration, the DB instance is available for use, but might \
         experience performance degradation. While the migration takes place, nightly backups for \
         the instance are suspended. No other Amazon RDS operations can take place for the \
         instance, including modifying the instance, rebooting the instance, deleting the \
         instance, creating a read replica for the instance, and creating a DB snapshot of the \
         instance.\n\n\
        \ Valid Values: [gp2 | gp3 | io1 | io2 | standard] \n\n\
        \ Default: [io1], if the {!type-modify_db_instance_message.iops} parameter is specified. \
         Otherwise, [gp2]."]
  new_db_instance_identifier : string_ option;
      [@ocaml.doc
        "The new identifier for the DB instance when renaming a DB instance. When you change the \
         DB instance identifier, an instance reboot occurs immediately if you enable \
         {!type-modify_db_instance_message.apply_immediately}, or will occur during the next \
         maintenance window if you disable {!type-modify_db_instance_message.apply_immediately}. \
         This value is stored as a lowercase string.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must contain from 1 to 63 letters, numbers, or hyphens.} {- The first character \
         must be a letter.} {- Can't end with a hyphen or contain two consecutive hyphens.}}\n\
        \ Example: [mydbinstance]"]
  option_group_name : string_ option;
      [@ocaml.doc
        "The option group to associate the DB instance with.\n\n\
        \ Changing this parameter doesn't result in an outage, with one exception. If the \
         parameter change results in an option group that enables OEM, it can cause a brief \
         period, lasting less than a second, during which new connections are rejected but \
         existing connections aren't interrupted.\n\n\
        \ The change is applied during the next maintenance window unless the \
         {!type-modify_db_instance_message.apply_immediately} parameter is enabled for this \
         request.\n\n\
        \ Permanent options, such as the TDE option for Oracle Advanced Security TDE, can't be \
         removed from an option group, and that option group can't be removed from a DB instance \
         after it is associated with a DB instance.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances."]
  storage_throughput : integer_optional option;
      [@ocaml.doc
        "The storage throughput value for the DB instance.\n\n\
        \ This setting applies only to the [gp3] storage type.\n\n\
        \ This setting doesn't apply to Amazon Aurora or RDS Custom DB instances."]
  iops : integer_optional option;
      [@ocaml.doc
        "The new Provisioned IOPS (I/O operations per second) value for the RDS instance.\n\n\
        \ Changing this setting doesn't result in an outage and the change is applied during the \
         next maintenance window unless the {!type-modify_db_instance_message.apply_immediately} \
         parameter is enabled for this request. If you are migrating from Provisioned IOPS to \
         standard storage, set this value to 0. The DB instance will require a reboot for the \
         change in storage type to take effect.\n\n\
        \ If you choose to migrate your DB instance from using standard storage to Provisioned \
         IOPS (io1), or from Provisioned IOPS to standard storage, the process can take time. The \
         duration of the migration depends on several factors such as database load, storage size, \
         storage type (standard or Provisioned IOPS), amount of IOPS provisioned (if any), and the \
         number of prior scale storage operations. Typical migration times are under 24 hours, but \
         the process can take up to several days in some cases. During the migration, the DB \
         instance is available for use, but might experience performance degradation. While the \
         migration takes place, nightly backups for the instance are suspended. No other Amazon \
         RDS operations can take place for the instance, including modifying the instance, \
         rebooting the instance, deleting the instance, creating a read replica for the instance, \
         and creating a DB snapshot of the instance.\n\n\
        \  \n\n\
         Constraints:\n\n\
        \ \n\
         {ul {- For RDS for MariaDB, RDS for MySQL, RDS for Oracle, and RDS for PostgreSQL - The \
         value supplied must be at least 10% greater than the current value. Values that are not \
         at least 10% greater than the existing value are rounded up so that they are 10% greater \
         than the current value.} {- When you increase the Provisioned IOPS, you must also specify \
         the {!type-modify_db_instance_message.allocated_storage} parameter. You can use the \
         current value for {!type-modify_db_instance_message.allocated_storage}.}}\n\
        \ Default: Uses existing setting"]
  license_model : string_ option;
      [@ocaml.doc
        "The license model for the DB instance.\n\n\
        \ This setting doesn't apply to Amazon Aurora or RDS Custom DB instances.\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- RDS for Db2 - [bring-your-own-license]} {- RDS for MariaDB - \
         [general-public-license]} {- RDS for Microsoft SQL Server - [license-included | \
         bring-your-own-media]} {- RDS for MySQL - [general-public-license]} {- RDS for Oracle - \
         [bring-your-own-license | license-included]} {- RDS for PostgreSQL - \
         [postgresql-license]}}"]
  auto_minor_version_upgrade : boolean_optional option;
      [@ocaml.doc
        "Specifies whether minor version upgrades are applied automatically to the DB instance \
         during the maintenance window. An outage occurs when all the following conditions are \
         met:\n\n\
        \ \n\
         {ul {- The automatic upgrade is enabled for the maintenance window.} {- A newer minor \
         version is available.} {- RDS has enabled automatic patching for the engine version.}}\n\
        \ If any of the preceding conditions isn't met, Amazon RDS applies the change as soon as \
         possible and doesn't cause an outage.\n\n\
        \ For an RDS Custom DB instance, don't enable this setting. Otherwise, the operation \
         returns an error.\n\n\
        \ For more information about automatic minor version upgrades, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_UpgradeDBInstance.Upgrading.html#USER_UpgradeDBInstance.Upgrading.AutoMinorVersionUpgrades \
         }Automatically upgrading the minor engine version}."]
  allow_major_version_upgrade : boolean_ option;
      [@ocaml.doc
        "Specifies whether major version upgrades are allowed. Changing this parameter doesn't \
         result in an outage and the change is asynchronously applied as soon as possible.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Major version upgrades must be allowed when specifying a value for the \
         {!type-modify_db_instance_message.engine_version} parameter that's a different major \
         version than the DB instance's current version.}}"]
  engine_version : string_ option;
      [@ocaml.doc
        "The version number of the database engine to upgrade to. Changing this parameter results \
         in an outage and the change is applied during the next maintenance window unless the \
         {!type-modify_db_instance_message.apply_immediately} parameter is enabled for this \
         request.\n\n\
        \ For major version upgrades, if a nondefault DB parameter group is currently in use, a \
         new DB parameter group in the DB parameter group family for the new engine version must \
         be specified. The new DB parameter group can be the default for that DB parameter group \
         family.\n\n\
        \ If you specify only a major version, Amazon RDS updates the DB instance to the default \
         minor version if the current minor version is lower. For information about valid engine \
         versions, see [CreateDBInstance], or call [DescribeDBEngineVersions].\n\n\
        \ If the instance that you're modifying is acting as a read replica, the engine version \
         that you specify must be the same or higher than the version that the source DB instance \
         or cluster is running.\n\n\
        \ In RDS Custom for Oracle, this parameter is supported for read replicas only if they are \
         in the [PATCH_DB_FAILURE] lifecycle.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If you are upgrading the engine version and modifying the DB instance class at the \
         same time, the currently running engine version must be supported on the specified DB \
         instance class. Otherwise, the operation returns an error. In this case, first run the \
         operation to upgrade the engine version, and then run it again to modify the DB instance \
         class.}}"]
  multi_a_z : boolean_optional option;
      [@ocaml.doc
        "Specifies whether the DB instance is a Multi-AZ deployment. Changing this parameter \
         doesn't result in an outage. The change is applied during the next maintenance window \
         unless the {!type-modify_db_instance_message.apply_immediately} parameter is enabled for \
         this request.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances."]
  preferred_maintenance_window : string_ option;
      [@ocaml.doc
        "The weekly time range during which system maintenance can occur, which might result in an \
         outage. Changing this parameter doesn't result in an outage, except in the following \
         situation, and the change is asynchronously applied as soon as possible. If there are \
         pending actions that cause a reboot, and the maintenance window is changed to include the \
         current time, then changing this parameter causes a reboot of the DB instance. If you \
         change this window to the current time, there must be at least 30 minutes between the \
         current time and end of the window to ensure pending changes are applied.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_UpgradeDBInstance.Maintenance.html#Concepts.DBMaintenance \
         }Amazon RDS Maintenance Window} in the {i Amazon RDS User Guide.} \n\n\
        \ Default: Uses existing setting\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be in the format [ddd:hh24:mi-ddd:hh24:mi].} {- The day values must be [mon | \
         tue | wed | thu | fri | sat | sun].} {- Must be in Universal Coordinated Time (UTC).} {- \
         Must not conflict with the preferred backup window.} {- Must be at least 30 minutes.}}"]
  preferred_backup_window : string_ option;
      [@ocaml.doc
        "The daily time range during which automated backups are created if automated backups are \
         enabled, as determined by the {!type-modify_db_instance_message.backup_retention_period} \
         parameter. Changing this parameter doesn't result in an outage and the change is \
         asynchronously applied as soon as possible. The default is a 30-minute window selected at \
         random from an 8-hour block of time for each Amazon Web Services Region. For more \
         information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_WorkingWithAutomatedBackups.html#USER_WorkingWithAutomatedBackups.BackupWindow \
         }Backup window} in the {i Amazon RDS User Guide}.\n\n\
        \ This setting doesn't apply to Amazon Aurora DB instances. The daily time range for \
         creating automated backups is managed by the DB cluster. For more information, see \
         [ModifyDBCluster].\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be in the format [hh24:mi-hh24:mi].} {- Must be in Universal Coordinated Time \
         (UTC).} {- Must not conflict with the preferred maintenance window.} {- Must be at least \
         30 minutes.}}"]
  backup_retention_period : integer_optional option;
      [@ocaml.doc
        "The number of days to retain automated backups. Setting this parameter to a positive \
         number enables backups. Setting this parameter to 0 disables automated backups.\n\n\
        \  Enabling and disabling backups can result in a brief I/O suspension that lasts from a \
         few seconds to a few minutes, depending on the size and class of your DB instance.\n\n\
        \  These changes are applied during the next maintenance window unless the \
         {!type-modify_db_instance_message.apply_immediately} parameter is enabled for this \
         request. If you change the parameter from one non-zero value to another non-zero value, \
         the change is asynchronously applied as soon as possible.\n\n\
        \ This setting doesn't apply to Amazon Aurora DB instances. The retention period for \
         automated backups is managed by the DB cluster. For more information, see \
         [ModifyDBCluster].\n\n\
        \ Default: Uses existing setting\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be a value from 0 to 35.} {- Can't be set to 0 if the DB instance is a source \
         to read replicas.} {- Can't be set to 0 for an RDS Custom for Oracle DB instance.}}"]
  db_parameter_group_name : string_ option;
      [@ocaml.doc
        "The name of the DB parameter group to apply to the DB instance.\n\n\
        \ Changing this setting doesn't result in an outage. The parameter group name itself is \
         changed immediately, but the actual parameter changes are not applied until you reboot \
         the instance without failover. In this case, the DB instance isn't rebooted \
         automatically, and the parameter changes aren't applied during the next maintenance \
         window. However, if you modify dynamic parameters in the newly associated DB parameter \
         group, these changes are applied immediately without a reboot.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances.\n\n\
        \ Default: Uses existing setting\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be in the same DB parameter group family as the DB instance.}}"]
  master_user_password : sensitive_string option;
      [@ocaml.doc
        "The new password for the master user.\n\n\
        \ Changing this parameter doesn't result in an outage and the change is asynchronously \
         applied as soon as possible. Between the time of the request and the completion of the \
         request, the {!type-modify_db_instance_message.master_user_password} element exists in \
         the {!type-pending_modified_values} element of the operation response.\n\n\
        \  Amazon RDS API operations never return the password, so this operation provides a way \
         to regain access to a primary instance user if the password is lost. This includes \
         restoring privileges that might have been accidentally revoked.\n\n\
        \  This setting doesn't apply to the following DB instances:\n\n\
        \ \n\
         {ul {- Amazon Aurora\n\n\
        \ The password for the master user is managed by the DB cluster. For more information, see \
         [ModifyDBCluster].} {- RDS Custom} {- RDS for Oracle CDBs in the multi-tenant \
         configuration\n\n\
        \ Specify the master password in [ModifyTenantDatabase] instead.}}\n\
        \ Default: Uses existing setting\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Can't be specified if \
         {!type-modify_db_instance_message.manage_master_user_password} is turned on.} {- Can \
         include any printable ASCII character except \"/\", \"\"\", or \"\\@\". For RDS for \
         Oracle, can't include the \"&\" (ampersand) or the \"'\" (single quotes) character.}}\n\
        \ Length Constraints:\n\n\
        \ \n\
         {ul {- RDS for Db2 - Must contain from 8 to 255 characters.} {- RDS for MariaDB - Must \
         contain from 8 to 41 characters.} {- RDS for Microsoft SQL Server - Must contain from 8 \
         to 128 characters.} {- RDS for MySQL - Must contain from 8 to 41 characters.} {- RDS for \
         Oracle - Must contain from 8 to 30 characters.} {- RDS for PostgreSQL - Must contain from \
         8 to 128 characters.}}"]
  apply_immediately : boolean_ option;
      [@ocaml.doc
        "Specifies whether the modifications in this request and any pending modifications are \
         asynchronously applied as soon as possible, regardless of the \
         {!type-modify_db_instance_message.preferred_maintenance_window} setting for the DB \
         instance. By default, this parameter is disabled.\n\n\
        \ If this parameter is disabled, changes to the DB instance are applied during the next \
         maintenance window. Some parameter changes can cause an outage and are applied on the \
         next call to [RebootDBInstance], or the next failure reboot. Review the table of \
         parameters in {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Overview.DBInstance.Modifying.html \
         }Modifying a DB Instance} in the {i Amazon RDS User Guide} to see the impact of enabling \
         or disabling {!type-modify_db_instance_message.apply_immediately} for each modified \
         parameter and to determine when the changes are applied."]
  vpc_security_group_ids : vpc_security_group_id_list option;
      [@ocaml.doc
        "A list of Amazon EC2 VPC security groups to associate with this DB instance. This change \
         is asynchronously applied as soon as possible.\n\n\
        \ This setting doesn't apply to the following DB instances:\n\n\
        \ \n\
         {ul {- Amazon Aurora (The associated list of EC2 VPC security groups is managed by the DB \
         cluster. For more information, see [ModifyDBCluster].)} {- RDS Custom}}\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If supplied, must match existing VPC security group IDs.}}"]
  db_security_groups : db_security_group_name_list option;
      [@ocaml.doc
        "A list of DB security groups to authorize on this DB instance. Changing this setting \
         doesn't result in an outage and the change is asynchronously applied as soon as \
         possible.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If supplied, must match existing DB security groups.}}"]
  db_subnet_group_name : string_ option;
      [@ocaml.doc
        "The new DB subnet group for the DB instance. You can use this parameter to move your DB \
         instance to a different VPC. If your DB instance isn't in a VPC, you can also use this \
         parameter to move your DB instance into a VPC. For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_VPC.WorkingWithRDSInstanceinaVPC.html#USER_VPC.Non-VPC2VPC \
         }Working with a DB instance in a VPC} in the {i Amazon RDS User Guide}.\n\n\
        \ Changing the subnet group causes an outage during the change. The change is applied \
         during the next maintenance window, unless you enable \
         {!type-modify_db_instance_message.apply_immediately}.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If supplied, must match existing DB subnet group.}}\n\
        \ Example: [mydbsubnetgroup]"]
  db_instance_class : string_ option;
      [@ocaml.doc
        "The new compute and memory capacity of the DB instance, for example [db.m4.large]. Not \
         all DB instance classes are available in all Amazon Web Services Regions, or for all \
         database engines. For the full list of DB instance classes, and availability for your \
         engine, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Concepts.DBInstanceClass.html }DB \
         Instance Class} in the {i Amazon RDS User Guide} or {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/Concepts.DBInstanceClass.html \
         }Aurora DB instance classes} in the {i Amazon Aurora User Guide}. For RDS Custom, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/custom-reqs-limits.html#custom-reqs-limits.instances \
         }DB instance class support for RDS Custom for Oracle} and {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/custom-reqs-limits-MS.html#custom-reqs-limits.instancesMS \
         } DB instance class support for RDS Custom for SQL Server}.\n\n\
        \ If you modify the DB instance class, an outage occurs during the change. The change is \
         applied during the next maintenance window, unless you specify \
         {!type-modify_db_instance_message.apply_immediately} in your request. \n\n\
        \ Default: Uses existing setting\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If you are modifying the DB instance class and upgrading the engine version at the \
         same time, the currently running engine version must be supported on the specified DB \
         instance class. Otherwise, the operation returns an error. In this case, first run the \
         operation to upgrade the engine version, and then run it again to modify the DB instance \
         class.}}"]
  allocated_storage : integer_optional option;
      [@ocaml.doc
        "The new amount of storage in gibibytes (GiB) to allocate for the DB instance.\n\n\
        \ For RDS for Db2, MariaDB, RDS for MySQL, RDS for Oracle, and RDS for PostgreSQL, the \
         value supplied must be at least 10% greater than the current value. Values that are not \
         at least 10% greater than the existing value are rounded up so that they are 10% greater \
         than the current value.\n\n\
        \ For the valid values for allocated storage for each engine, see [CreateDBInstance].\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- When you increase the allocated storage for a DB instance that uses Provisioned \
         IOPS ([gp3], [io1], or [io2] storage type), you must also specify the \
         {!type-modify_db_instance_message.iops} parameter. You can use the current value for \
         {!type-modify_db_instance_message.iops}.}}"]
  db_instance_identifier : string_;
      [@ocaml.doc
        "The identifier of DB instance to modify. This value is stored as a lowercase string.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match the identifier of an existing DB instance.}}"]
}
[@@ocaml.doc ""]

type nonrec db_upgrade_dependency_failure_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The DB upgrade failed because a resource the DB depends on can't be modified."]

type nonrec db_cluster_snapshot_attribute = {
  attribute_values : attribute_value_list option;
      [@ocaml.doc
        "The value(s) for the manual DB cluster snapshot attribute.\n\n\
        \ If the {!type-db_cluster_snapshot_attribute.attribute_name} field is set to [restore], \
         then this element returns a list of IDs of the Amazon Web Services accounts that are \
         authorized to copy or restore the manual DB cluster snapshot. If a value of [all] is in \
         the list, then the manual DB cluster snapshot is public and available for any Amazon Web \
         Services account to copy or restore."]
  attribute_name : string_ option;
      [@ocaml.doc
        "The name of the manual DB cluster snapshot attribute.\n\n\
        \ The attribute named [restore] refers to the list of Amazon Web Services accounts that \
         have permission to copy or restore the manual DB cluster snapshot. For more information, \
         see the [ModifyDBClusterSnapshotAttribute] API action."]
}
[@@ocaml.doc
  "Contains the name and values of a manual DB cluster snapshot attribute.\n\n\
  \ Manual DB cluster snapshot attributes are used to authorize other Amazon Web Services accounts \
   to restore a manual DB cluster snapshot. For more information, see the \
   [ModifyDBClusterSnapshotAttribute] API action."]

type nonrec db_cluster_snapshot_attribute_list = db_cluster_snapshot_attribute list [@@ocaml.doc ""]

type nonrec db_cluster_snapshot_attributes_result = {
  db_cluster_snapshot_attributes : db_cluster_snapshot_attribute_list option;
      [@ocaml.doc "The list of attributes and values for the manual DB cluster snapshot."]
  db_cluster_snapshot_identifier : string_ option;
      [@ocaml.doc "The identifier of the manual DB cluster snapshot that the attributes apply to."]
}
[@@ocaml.doc
  "Contains the results of a successful call to the [DescribeDBClusterSnapshotAttributes] API \
   action.\n\n\
  \ Manual DB cluster snapshot attributes are used to authorize other Amazon Web Services accounts \
   to copy or restore a manual DB cluster snapshot. For more information, see the \
   [ModifyDBClusterSnapshotAttribute] API action."]

type nonrec modify_db_cluster_snapshot_attribute_result = {
  db_cluster_snapshot_attributes_result : db_cluster_snapshot_attributes_result option;
      [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec modify_db_cluster_snapshot_attribute_message = {
  values_to_remove : attribute_value_list option;
      [@ocaml.doc
        "A list of DB cluster snapshot attributes to remove from the attribute specified by \
         {!type-modify_db_cluster_snapshot_attribute_message.attribute_name}.\n\n\
        \ To remove authorization for other Amazon Web Services accounts to copy or restore a \
         manual DB cluster snapshot, set this list to include one or more Amazon Web Services \
         account identifiers, or [all] to remove authorization for any Amazon Web Services account \
         to copy or restore the DB cluster snapshot. If you specify [all], an Amazon Web Services \
         account whose account ID is explicitly added to the [restore] attribute can still copy or \
         restore a manual DB cluster snapshot."]
  values_to_add : attribute_value_list option;
      [@ocaml.doc
        "A list of DB cluster snapshot attributes to add to the attribute specified by \
         {!type-modify_db_cluster_snapshot_attribute_message.attribute_name}.\n\n\
        \ To authorize other Amazon Web Services accounts to copy or restore a manual DB cluster \
         snapshot, set this list to include one or more Amazon Web Services account IDs, or [all] \
         to make the manual DB cluster snapshot restorable by any Amazon Web Services account. Do \
         not add the [all] value for any manual DB cluster snapshots that contain private \
         information that you don't want available to all Amazon Web Services accounts."]
  attribute_name : string_;
      [@ocaml.doc
        "The name of the DB cluster snapshot attribute to modify.\n\n\
        \ To manage authorization for other Amazon Web Services accounts to copy or restore a \
         manual DB cluster snapshot, set this value to [restore].\n\n\
        \  To view the list of attributes available to modify, use the \
         [DescribeDBClusterSnapshotAttributes] API operation."]
  db_cluster_snapshot_identifier : string_;
      [@ocaml.doc "The identifier for the DB cluster snapshot to modify the attributes for."]
}
[@@ocaml.doc ""]

type nonrec modify_db_cluster_result = { db_cluster : db_cluster option [@ocaml.doc ""] }
[@@ocaml.doc ""]

type nonrec modify_db_cluster_parameter_group_message = {
  parameters : parameters_list;
      [@ocaml.doc
        "A list of parameters in the DB cluster parameter group to modify.\n\n\
        \ Valid Values (for the application method): [immediate | pending-reboot] \n\n\
        \  You can use the [immediate] value with dynamic parameters only. You can use the \
         [pending-reboot] value for both dynamic and static parameters.\n\n\
        \ When the application method is [immediate], changes to dynamic parameters are applied \
         immediately to the DB clusters associated with the parameter group. When the application \
         method is [pending-reboot], changes to dynamic and static parameters are applied after a \
         reboot without failover to the DB clusters associated with the parameter group."]
  db_cluster_parameter_group_name : string_;
      [@ocaml.doc "The name of the DB cluster parameter group to modify."]
}
[@@ocaml.doc ""]

type nonrec modify_db_cluster_message = {
  master_user_authentication_type : master_user_authentication_type option;
      [@ocaml.doc
        "Specifies the authentication type for the master user. With IAM master user \
         authentication, you can change the master DB user to use IAM database authentication.\n\n\
        \ You can specify one of the following values:\n\n\
        \ \n\
         {ul {- [password] - Use standard database authentication with a password.} {- \
         [iam-db-auth] - Use IAM database authentication for the master user.}}\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters\n\n\
        \ This option is only valid for RDS for PostgreSQL and Aurora PostgreSQL engines."]
  ca_certificate_identifier : string_ option;
      [@ocaml.doc
        "The CA certificate identifier to use for the DB cluster's server certificate.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/UsingWithRDS.SSL.html }Using \
         SSL/TLS to encrypt a connection to a DB instance} in the {i Amazon RDS User Guide}.\n\n\
        \ Valid for Cluster Type: Multi-AZ DB clusters"]
  enable_limitless_database : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to enable Aurora Limitless Database. You must enable Aurora Limitless \
         Database to create a DB shard group.\n\n\
        \ Valid for: Aurora DB clusters only\n\n\
        \  This setting is no longer used. Instead use the {!type-cluster_scalability_type} \
         setting when you create your Aurora Limitless Database DB cluster."]
  aws_backup_recovery_point_arn : aws_backup_recovery_point_arn option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the recovery point in Amazon Web Services Backup."]
  allow_engine_mode_change : boolean_ option;
      [@ocaml.doc
        "Specifies whether engine mode changes from [serverless] to [provisioned] are allowed.\n\n\
        \ Valid for Cluster Type: Aurora Serverless v1 DB clusters only\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- You must allow engine mode changes when specifying a different value for the \
         {!type-modify_db_cluster_message.engine_mode} parameter from the DB cluster's current \
         engine mode.}}"]
  engine_mode : string_ option;
      [@ocaml.doc
        "The DB engine mode of the DB cluster, either [provisioned] or [serverless].\n\n\
        \  The DB engine mode can be modified only from [serverless] to [provisioned].\n\n\
        \  For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/APIReference/API_CreateDBCluster.html } \
         CreateDBCluster}.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters only"]
  master_user_secret_kms_key_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services KMS key identifier to encrypt a secret that is automatically \
         generated and managed in Amazon Web Services Secrets Manager.\n\n\
        \ This setting is valid only if both of the following conditions are met:\n\n\
        \ \n\
         {ul {- The DB cluster doesn't manage the master user password in Amazon Web Services \
         Secrets Manager.\n\n\
        \ If the DB cluster already manages the master user password in Amazon Web Services \
         Secrets Manager, you can't change the KMS key that is used to encrypt the secret.} {- You \
         are turning on {!type-modify_db_cluster_message.manage_master_user_password} to manage \
         the master user password in Amazon Web Services Secrets Manager.\n\n\
        \ If you are turning on {!type-modify_db_cluster_message.manage_master_user_password} and \
         don't specify {!type-modify_db_cluster_message.master_user_secret_kms_key_id}, then the \
         [aws/secretsmanager] KMS key is used to encrypt the secret. If the secret is in a \
         different Amazon Web Services account, then you can't use the [aws/secretsmanager] KMS \
         key to encrypt the secret, and you must use a customer managed KMS key.}}\n\
        \ The Amazon Web Services KMS key identifier is the key ARN, key ID, alias ARN, or alias \
         name for the KMS key. To use a KMS key in a different Amazon Web Services account, \
         specify the key ARN or alias ARN.\n\n\
        \ There is a default KMS key for your Amazon Web Services account. Your Amazon Web \
         Services account has a different default KMS key for each Amazon Web Services Region.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters"]
  enable_local_write_forwarding : boolean_optional option;
      [@ocaml.doc
        "Specifies whether read replicas can forward write operations to the writer DB instance in \
         the DB cluster. By default, write operations aren't allowed on reader DB instances.\n\n\
        \ Valid for: Aurora DB clusters only"]
  rotate_master_user_password : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to rotate the secret managed by Amazon Web Services Secrets Manager for \
         the master user password.\n\n\
        \ This setting is valid only if the master user password is managed by RDS in Amazon Web \
         Services Secrets Manager for the DB cluster. The secret value contains the updated \
         password.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/rds-secrets-manager.html }Password \
         management with Amazon Web Services Secrets Manager} in the {i Amazon RDS User Guide} and \
         {{: https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/rds-secrets-manager.html \
         }Password management with Amazon Web Services Secrets Manager} in the {i Amazon Aurora \
         User Guide.} \n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- You must apply the change immediately when rotating the master user password.}}"]
  manage_master_user_password : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to manage the master user password with Amazon Web Services Secrets \
         Manager.\n\n\
        \ If the DB cluster doesn't manage the master user password with Amazon Web Services \
         Secrets Manager, you can turn on this management. In this case, you can't specify \
         {!type-modify_db_cluster_message.master_user_password}.\n\n\
        \ If the DB cluster already manages the master user password with Amazon Web Services \
         Secrets Manager, and you specify that the master user password is not managed with Amazon \
         Web Services Secrets Manager, then you must specify \
         {!type-modify_db_cluster_message.master_user_password}. In this case, RDS deletes the \
         secret and uses the new password for the master user specified by \
         {!type-modify_db_cluster_message.master_user_password}.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/rds-secrets-manager.html }Password \
         management with Amazon Web Services Secrets Manager} in the {i Amazon RDS User Guide} and \
         {{: https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/rds-secrets-manager.html \
         }Password management with Amazon Web Services Secrets Manager} in the {i Amazon Aurora \
         User Guide.} \n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters"]
  performance_insights_retention_period : integer_optional option;
      [@ocaml.doc
        "The number of days to retain Performance Insights data.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- [7]} {- {i month} * 31, where {i month} is a number of months from 1-23. Examples: \
         [93] (3 months * 31), [341] (11 months * 31), [589] (19 months * 31)} {- [731]}}\n\
        \ Default: [7] days\n\n\
        \ If you specify a retention period that isn't valid, such as [94], Amazon RDS issues an \
         error."]
  performance_insights_kms_key_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services KMS key identifier for encryption of Performance Insights data.\n\n\
        \ The Amazon Web Services KMS key identifier is the key ARN, key ID, alias ARN, or alias \
         name for the KMS key.\n\n\
        \ If you don't specify a value for \
         {!type-modify_db_cluster_message.performance_insights_kms_key_id}, then Amazon RDS uses \
         your default KMS key. There is a default KMS key for your Amazon Web Services account. \
         Your Amazon Web Services account has a different default KMS key for each Amazon Web \
         Services Region.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters"]
  enable_performance_insights : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to turn on Performance Insights for the DB cluster.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_PerfInsights.html } Using \
         Amazon Performance Insights} in the {i Amazon RDS User Guide}.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters"]
  database_insights_mode : database_insights_mode option;
      [@ocaml.doc
        "Specifies the mode of Database Insights to enable for the DB cluster.\n\n\
        \ If you change the value from [standard] to [advanced], you must set the \
         [PerformanceInsightsEnabled] parameter to [true] and the \
         {!type-modify_db_cluster_message.performance_insights_retention_period} parameter to \
         465.\n\n\
        \ If you change the value from [advanced] to [standard], you can set the \
         [PerformanceInsightsEnabled] parameter to [true] to collect detailed database counter and \
         per-query metrics.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters"]
  monitoring_role_arn : string_ option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) for the IAM role that permits RDS to send Enhanced \
         Monitoring metrics to Amazon CloudWatch Logs. An example is \
         [arn:aws:iam:123456789012:role/emaccess]. For information on creating a monitoring role, \
         see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_Monitoring.html#USER_Monitoring.OS.IAMRole \
         }To create an IAM role for Amazon RDS Enhanced Monitoring} in the {i Amazon RDS User \
         Guide.} \n\n\
        \ If {!type-modify_db_cluster_message.monitoring_interval} is set to a value other than \
         [0], supply a {!type-modify_db_cluster_message.monitoring_role_arn} value.\n\n\
        \ Valid for Cluster Type: Multi-AZ DB clusters only"]
  monitoring_interval : integer_optional option;
      [@ocaml.doc
        "The interval, in seconds, between points when Enhanced Monitoring metrics are collected \
         for the DB cluster. To turn off collecting Enhanced Monitoring metrics, specify [0].\n\n\
        \ If {!type-modify_db_cluster_message.monitoring_role_arn} is specified, also set \
         {!type-modify_db_cluster_message.monitoring_interval} to a value other than [0].\n\n\
        \ Valid for Cluster Type: Multi-AZ DB clusters only\n\n\
        \ Valid Values: [0 | 1 | 5 | 10 | 15 | 30 | 60] \n\n\
        \ Default: [0]"]
  serverless_v2_scaling_configuration : serverless_v2_scaling_configuration option; [@ocaml.doc ""]
  network_type : string_ option;
      [@ocaml.doc
        "The network type of the DB cluster.\n\n\
        \ The network type is determined by the {!type-db_subnet_group} specified for the DB \
         cluster. A {!type-db_subnet_group} can support only the IPv4 protocol or the IPv4 and the \
         IPv6 protocols ([DUAL]).\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/USER_VPC.WorkingWithRDSInstanceinaVPC.html \
         } Working with a DB instance in a VPC} in the {i Amazon Aurora User Guide.} \n\n\
        \ Valid for Cluster Type: Aurora DB clusters only\n\n\
        \ Valid Values: [IPV4 | DUAL]"]
  auto_minor_version_upgrade : boolean_optional option;
      [@ocaml.doc
        "Specifies whether minor engine upgrades are applied automatically to the DB cluster \
         during the maintenance window. By default, minor engine upgrades are applied \
         automatically.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters.\n\n\
        \ For more information about automatic minor version upgrades, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_UpgradeDBInstance.Upgrading.html#USER_UpgradeDBInstance.Upgrading.AutoMinorVersionUpgrades \
         }Automatically upgrading the minor engine version}."]
  iops : integer_optional option;
      [@ocaml.doc
        "The amount of Provisioned IOPS (input/output operations per second) to be initially \
         allocated for each DB instance in the Multi-AZ DB cluster.\n\n\
        \ For information about valid IOPS values, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/CHAP_Storage.html#USER_PIOPS \
         }Amazon RDS Provisioned IOPS storage} in the {i Amazon RDS User Guide}.\n\n\
        \ Valid for Cluster Type: Multi-AZ DB clusters only\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be a multiple between .5 and 50 of the storage amount for the DB cluster.}}"]
  storage_type : string_ option;
      [@ocaml.doc
        "The storage type to associate with the DB cluster.\n\n\
        \ For information on storage types for Aurora DB clusters, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/Aurora.Overview.StorageReliability.html#aurora-storage-type \
         }Storage configurations for Amazon Aurora DB clusters}. For information on storage types \
         for Multi-AZ DB clusters, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/create-multi-az-db-cluster.html#create-multi-az-db-cluster-settings \
         }Settings for creating Multi-AZ DB clusters}.\n\n\
        \ When specified for a Multi-AZ DB cluster, a value for the \
         {!type-modify_db_cluster_message.iops} parameter is required.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- Aurora DB clusters - [aurora | aurora-iopt1]} {- Multi-AZ DB clusters - [io1 | io2 \
         | gp3]}}\n\
        \ Default:\n\n\
        \ \n\
         {ul {- Aurora DB clusters - [aurora]} {- Multi-AZ DB clusters - [io1]}}"]
  allocated_storage : integer_optional option;
      [@ocaml.doc
        "The amount of storage in gibibytes (GiB) to allocate to each DB instance in the Multi-AZ \
         DB cluster.\n\n\
        \ Valid for Cluster Type: Multi-AZ DB clusters only"]
  db_cluster_instance_class : string_ option;
      [@ocaml.doc
        "The compute and memory capacity of each DB instance in the Multi-AZ DB cluster, for \
         example [db.m6gd.xlarge]. Not all DB instance classes are available in all Amazon Web \
         Services Regions, or for all database engines.\n\n\
        \ For the full list of DB instance classes and availability for your engine, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Concepts.DBInstanceClass.html } DB \
         Instance Class} in the {i Amazon RDS User Guide}.\n\n\
        \ Valid for Cluster Type: Multi-AZ DB clusters only"]
  enable_global_write_forwarding : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to enable this DB cluster to forward write operations to the primary \
         cluster of a global cluster (Aurora global database). By default, write operations are \
         not allowed on Aurora DB clusters that are secondary clusters in an Aurora global \
         database.\n\n\
        \ You can set this value only on Aurora DB clusters that are members of an Aurora global \
         database. With this parameter enabled, a secondary cluster can forward writes to the \
         current primary cluster, and the resulting changes are replicated back to this cluster. \
         For the primary DB cluster of an Aurora global database, this value is used immediately \
         if the primary is demoted by a global cluster API operation, but it does nothing until \
         then.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters only"]
  copy_tags_to_snapshot : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to copy all tags from the DB cluster to snapshots of the DB cluster. \
         The default is not to copy them.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters"]
  enable_http_endpoint : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to enable the HTTP endpoint for an Aurora Serverless v1 DB cluster. By \
         default, the HTTP endpoint isn't enabled.\n\n\
        \ When enabled, the HTTP endpoint provides a connectionless web service API (RDS Data API) \
         for running SQL queries on the Aurora Serverless v1 DB cluster. You can also query your \
         database from inside the RDS console with the RDS query editor.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/data-api.html }Using RDS \
         Data API} in the {i Amazon Aurora User Guide}.\n\n\
        \  This parameter applies only to Aurora Serverless v1 DB clusters. To enable or disable \
         the HTTP endpoint for an Aurora Serverless v2 or provisioned DB cluster, use the \
         {!type-modify_db_cluster_message.enable_http_endpoint} and [DisableHttpEndpoint] \
         operations.\n\n\
        \  Valid for Cluster Type: Aurora DB clusters only"]
  deletion_protection : boolean_optional option;
      [@ocaml.doc
        "Specifies whether the DB cluster has deletion protection enabled. The database can't be \
         deleted when deletion protection is enabled. By default, deletion protection isn't \
         enabled.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters"]
  scaling_configuration : scaling_configuration option;
      [@ocaml.doc
        "The scaling properties of the DB cluster. You can only modify scaling properties for DB \
         clusters in [serverless] DB engine mode.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters only"]
  domain_iam_role_name : string_ option;
      [@ocaml.doc
        "The name of the IAM role to use when making API calls to the Directory Service.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters only"]
  domain : string_ option;
      [@ocaml.doc
        "The Active Directory directory ID to move the DB cluster to. Specify [none] to remove the \
         cluster from its current domain. The domain must be created prior to this operation.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/kerberos-authentication.html \
         }Kerberos Authentication} in the {i Amazon Aurora User Guide}.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters only"]
  db_instance_parameter_group_name : string_ option;
      [@ocaml.doc
        "The name of the DB parameter group to apply to all instances of the DB cluster.\n\n\
        \  When you apply a parameter group using the \
         {!type-modify_db_cluster_message.db_instance_parameter_group_name} parameter, the DB \
         cluster isn't rebooted automatically. Also, parameter changes are applied immediately \
         rather than during the next maintenance window.\n\n\
        \  Valid for Cluster Type: Aurora DB clusters only\n\n\
        \ Default: The existing name setting\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- The DB parameter group must be in the same DB parameter group family as this DB \
         cluster.} {- The {!type-modify_db_cluster_message.db_instance_parameter_group_name} \
         parameter is valid in combination with the \
         {!type-modify_db_cluster_message.allow_major_version_upgrade} parameter for a major \
         version upgrade only.}}"]
  allow_major_version_upgrade : boolean_ option;
      [@ocaml.doc
        "Specifies whether major version upgrades are allowed.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- You must allow major version upgrades when specifying a value for the \
         {!type-modify_db_cluster_message.engine_version} parameter that is a different major \
         version than the DB cluster's current version.}}"]
  engine_version : string_ option;
      [@ocaml.doc
        "The version number of the database engine to which you want to upgrade. Changing this \
         parameter results in an outage. The change is applied during the next maintenance window \
         unless {!type-modify_db_cluster_message.apply_immediately} is enabled.\n\n\
        \ If the cluster that you're modifying has one or more read replicas, all replicas must be \
         running an engine version that's the same or later than the version you specify.\n\n\
        \ To list all of the available engine versions for Aurora MySQL, use the following \
         command:\n\n\
        \  [aws rds describe-db-engine-versions --engine aurora-mysql --query \
         \"DBEngineVersions\\[\\].EngineVersion\"] \n\n\
        \ To list all of the available engine versions for Aurora PostgreSQL, use the following \
         command:\n\n\
        \  [aws rds describe-db-engine-versions --engine aurora-postgresql --query \
         \"DBEngineVersions\\[\\].EngineVersion\"] \n\n\
        \ To list all of the available engine versions for RDS for MySQL, use the following \
         command:\n\n\
        \  [aws rds describe-db-engine-versions --engine mysql --query \
         \"DBEngineVersions\\[\\].EngineVersion\"] \n\n\
        \ To list all of the available engine versions for RDS for PostgreSQL, use the following \
         command:\n\n\
        \  [aws rds describe-db-engine-versions --engine postgres --query \
         \"DBEngineVersions\\[\\].EngineVersion\"] \n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters"]
  cloudwatch_logs_export_configuration : cloudwatch_logs_export_configuration option;
      [@ocaml.doc
        "The configuration setting for the log types to be enabled for export to CloudWatch Logs \
         for a specific DB cluster.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters\n\n\
        \ The following values are valid for each DB engine:\n\n\
        \ \n\
         {ul {- Aurora MySQL - [audit | error | general | instance | slowquery | \
         iam-db-auth-error]} {- Aurora PostgreSQL - [instance | postgresql | iam-db-auth-error]} \
         {- RDS for MySQL - [error | general | slowquery | iam-db-auth-error]} {- RDS for \
         PostgreSQL - [postgresql | upgrade | iam-db-auth-error]}}\n\
        \ For more information about exporting CloudWatch Logs for Amazon RDS, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_LogAccess.html#USER_LogAccess.Procedural.UploadtoCloudWatch \
         } Publishing Database Logs to Amazon CloudWatch Logs} in the {i Amazon RDS User Guide}.\n\n\
        \ For more information about exporting CloudWatch Logs for Amazon Aurora, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/USER_LogAccess.html#USER_LogAccess.Procedural.UploadtoCloudWatch \
         }Publishing Database Logs to Amazon CloudWatch Logs} in the {i Amazon Aurora User Guide}."]
  backtrack_window : long_optional option;
      [@ocaml.doc
        "The target backtrack window, in seconds. To disable backtracking, set this value to [0].\n\n\
        \ Valid for Cluster Type: Aurora MySQL DB clusters only\n\n\
        \ Default: [0] \n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If specified, this value must be set to a number from 0 to 259,200 (72 hours).}}"]
  enable_iam_database_authentication : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to enable mapping of Amazon Web Services Identity and Access Management \
         (IAM) accounts to database accounts. By default, mapping isn't enabled.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/UsingWithRDS.IAMDBAuth.html \
         } IAM Database Authentication} in the {i Amazon Aurora User Guide} or {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/UsingWithRDS.IAMDBAuth.html }IAM \
         database authentication for MariaDB, MySQL, and PostgreSQL} in the {i Amazon RDS User \
         Guide}.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters"]
  preferred_maintenance_window : string_ option;
      [@ocaml.doc
        "The weekly time range during which system maintenance can occur, in Universal Coordinated \
         Time (UTC).\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters\n\n\
        \ The default is a 30-minute window selected at random from an 8-hour block of time for \
         each Amazon Web Services Region, occurring on a random day of the week. To see the time \
         blocks available, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/USER_UpgradeDBInstance.Maintenance.html#AdjustingTheMaintenanceWindow.Aurora \
         } Adjusting the Preferred DB Cluster Maintenance Window} in the {i Amazon Aurora User \
         Guide}.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be in the format [ddd:hh24:mi-ddd:hh24:mi].} {- Days must be one of [Mon | \
         Tue | Wed | Thu | Fri | Sat | Sun].} {- Must be in Universal Coordinated Time (UTC).} {- \
         Must be at least 30 minutes.}}"]
  preferred_backup_window : string_ option;
      [@ocaml.doc
        "The daily time range during which automated backups are created if automated backups are \
         enabled, using the {!type-modify_db_cluster_message.backup_retention_period} parameter.\n\n\
        \ The default is a 30-minute window selected at random from an 8-hour block of time for \
         each Amazon Web Services Region. To view the time blocks available, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/Aurora.Managing.Backups.html#Aurora.Managing.Backups.BackupWindow \
         } Backup window} in the {i Amazon Aurora User Guide}.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be in the format [hh24:mi-hh24:mi].} {- Must be in Universal Coordinated Time \
         (UTC).} {- Must not conflict with the preferred maintenance window.} {- Must be at least \
         30 minutes.}}"]
  option_group_name : string_ option;
      [@ocaml.doc
        "The option group to associate the DB cluster with.\n\n\
        \ DB clusters are associated with a default option group that can't be modified."]
  master_user_password : sensitive_string option;
      [@ocaml.doc
        "The new password for the master database user.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must contain from 8 to 41 characters.} {- Can contain any printable ASCII \
         character except \"/\", \"\"\", or \"\\@\".} {- Can't be specified if \
         {!type-modify_db_cluster_message.manage_master_user_password} is turned on.}}"]
  port : integer_optional option;
      [@ocaml.doc
        "The port number on which the DB cluster accepts connections.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters only\n\n\
        \ Valid Values: [1150-65535] \n\n\
        \ Default: The same port as the original DB cluster."]
  vpc_security_group_ids : vpc_security_group_id_list option;
      [@ocaml.doc
        "A list of EC2 VPC security groups to associate with this DB cluster.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters"]
  db_cluster_parameter_group_name : string_ option;
      [@ocaml.doc
        "The name of the DB cluster parameter group to use for the DB cluster.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters"]
  backup_retention_period : integer_optional option;
      [@ocaml.doc
        "The number of days for which automated backups are retained. Specify a minimum value of \
         [1].\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters\n\n\
        \ Default: [1] \n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be a value from 1 to 35.}}"]
  apply_immediately : boolean_ option;
      [@ocaml.doc
        "Specifies whether the modifications in this request are asynchronously applied as soon as \
         possible, regardless of the \
         {!type-modify_db_cluster_message.preferred_maintenance_window} setting for the DB \
         cluster. If this parameter is disabled, changes to the DB cluster are applied during the \
         next maintenance window.\n\n\
        \ Most modifications can be applied immediately or during the next scheduled maintenance \
         window. Some modifications, such as turning on deletion protection and changing the \
         master password, are applied immediately\226\128\148regardless of when you choose to \
         apply them.\n\n\
        \ By default, this parameter is disabled.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters"]
  new_db_cluster_identifier : string_ option;
      [@ocaml.doc
        "The new DB cluster identifier for the DB cluster when renaming a DB cluster. This value \
         is stored as a lowercase string.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must contain from 1 to 63 letters, numbers, or hyphens.} {- The first character \
         must be a letter.} {- Can't end with a hyphen or contain two consecutive hyphens.}}\n\
        \ Example: [my-cluster2]"]
  db_cluster_identifier : string_;
      [@ocaml.doc
        "The DB cluster identifier for the cluster being modified. This parameter isn't \
         case-sensitive.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match the identifier of an existing DB cluster.}}"]
}
[@@ocaml.doc ""]

type nonrec modify_db_cluster_endpoint_message = {
  excluded_members : string_list option;
      [@ocaml.doc
        "List of DB instance identifiers that aren't part of the custom endpoint group. All other \
         eligible instances are reachable through the custom endpoint. Only relevant if the list \
         of static members is empty."]
  static_members : string_list option;
      [@ocaml.doc "List of DB instance identifiers that are part of the custom endpoint group."]
  endpoint_type : string_ option;
      [@ocaml.doc "The type of the endpoint. One of: [READER], [WRITER], [ANY]."]
  db_cluster_endpoint_identifier : string_;
      [@ocaml.doc
        "The identifier of the endpoint to modify. This parameter is stored as a lowercase string."]
}
[@@ocaml.doc ""]

type nonrec db_cluster_endpoint_not_found_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The specified custom endpoint doesn't exist."]

type nonrec db_cluster_endpoint = {
  db_cluster_endpoint_arn : string_ option;
      [@ocaml.doc "The Amazon Resource Name (ARN) for the endpoint."]
  excluded_members : string_list option;
      [@ocaml.doc
        "List of DB instance identifiers that aren't part of the custom endpoint group. All other \
         eligible instances are reachable through the custom endpoint. Only relevant if the list \
         of static members is empty."]
  static_members : string_list option;
      [@ocaml.doc "List of DB instance identifiers that are part of the custom endpoint group."]
  custom_endpoint_type : string_ option;
      [@ocaml.doc "The type associated with a custom endpoint. One of: [READER], [WRITER], [ANY]."]
  endpoint_type : string_ option;
      [@ocaml.doc "The type of the endpoint. One of: [READER], [WRITER], [CUSTOM]."]
  status : string_ option;
      [@ocaml.doc
        "The current status of the endpoint. One of: [creating], [available], [deleting], \
         [inactive], [modifying]. The [inactive] state applies to an endpoint that can't be used \
         for a certain kind of cluster, such as a [writer] endpoint for a read-only secondary \
         cluster in a global database."]
  endpoint : string_ option; [@ocaml.doc "The DNS address of the endpoint."]
  db_cluster_endpoint_resource_identifier : string_ option;
      [@ocaml.doc
        "A unique system-generated identifier for an endpoint. It remains the same for the whole \
         life of the endpoint."]
  db_cluster_identifier : string_ option;
      [@ocaml.doc
        "The DB cluster identifier of the DB cluster associated with the endpoint. This parameter \
         is stored as a lowercase string."]
  db_cluster_endpoint_identifier : string_ option;
      [@ocaml.doc
        "The identifier associated with the endpoint. This parameter is stored as a lowercase \
         string."]
}
[@@ocaml.doc
  "This data type represents the information you need to connect to an Amazon Aurora DB cluster. \
   This data type is used as a response element in the following actions:\n\n\
  \ \n\
   {ul {- [CreateDBClusterEndpoint]} {- [DescribeDBClusterEndpoints]} {- \
   [ModifyDBClusterEndpoint]} {- [DeleteDBClusterEndpoint]}}\n\
  \ For the data structure that represents Amazon RDS DB instance endpoints, see \
   {!type-db_cluster_endpoint.endpoint}."]

type nonrec custom_engine_name = string [@@ocaml.doc ""]

type nonrec custom_engine_version = string [@@ocaml.doc ""]

type nonrec custom_engine_version_status =
  | Inactive_except_restore [@ocaml.doc ""]
  | Inactive [@ocaml.doc ""]
  | Available [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec modify_custom_db_engine_version_message = {
  status : custom_engine_version_status option;
      [@ocaml.doc
        "The availability status to be assigned to the CEV. Valid values are as follows:\n\n\
        \ \n\
         {ul {- {b available} You can use this CEV to create a new RDS Custom DB instance.} {- {b \
         inactive} You can create a new RDS Custom instance by restoring a DB snapshot with this \
         CEV. You can't patch or create new instances with this CEV.}}\n\
        \ You can change any status to any status. A typical reason to change status is to prevent \
         the accidental use of a CEV, or to make a deprecated CEV eligible for use again. For \
         example, you might change the status of your CEV from [available] to [inactive], and from \
         [inactive] back to [available]. To change the availability status of the CEV, it must not \
         currently be in use by an RDS Custom instance, snapshot, or automated backup."]
  description : description option; [@ocaml.doc "An optional description of your CEV."]
  engine_version : custom_engine_version;
      [@ocaml.doc
        "The custom engine version (CEV) that you want to modify. This option is required for RDS \
         Custom for Oracle, but optional for Amazon RDS. The combination of \
         {!type-modify_custom_db_engine_version_message.engine} and \
         {!type-modify_custom_db_engine_version_message.engine_version} is unique per customer per \
         Amazon Web Services Region."]
  engine : custom_engine_name;
      [@ocaml.doc
        "The database engine.\n\n\
        \ RDS Custom for Oracle supports the following values:\n\n\
        \ \n\
         {ul {- [custom-oracle-ee]} {- [custom-oracle-ee-cdb]} {- [custom-oracle-se2]} {- \
         [custom-oracle-se2-cdb]}}\n\
        \ RDS Custom for SQL Server supports the following values:\n\n\
        \ \n\
         {ul {- [custom-sqlserver-ee]} {- [custom-sqlserver-se]} {- [custom-sqlserver-web]} {- \
         [custom-sqlserver-dev]}}\n\
        \ RDS for SQL Server supports the following values:\n\n\
        \ \n\
         {ul {- [sqlserver-ee] (Bring Your Own Media)} {- [sqlserver-se] (Bring Your Own Media)} \
         {- [sqlserver-dev-ee]}}"]
}
[@@ocaml.doc ""]

type nonrec invalid_custom_db_engine_version_state_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "You can't delete the CEV."]

type nonrec custom_db_engine_version_not_found_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The specified CEV was not found."]

type nonrec custom_db_engine_version_manifest = string [@@ocaml.doc ""]

type nonrec custom_db_engine_version_am_i = {
  status : string_ option;
      [@ocaml.doc "A value that indicates the status of a custom engine version (CEV)."]
  image_id : string_ option; [@ocaml.doc "A value that indicates the ID of the AMI."]
}
[@@ocaml.doc "A value that indicates the AMI information."]

type nonrec feature_name_list = string_ list [@@ocaml.doc ""]

type nonrec ca_certificate_identifiers_list = string_ list [@@ocaml.doc ""]

type nonrec db_engine_version = {
  serverless_v2_features_support : serverless_v2_features_support option;
      [@ocaml.doc
        "Specifies any Aurora Serverless v2 properties or limits that differ between Aurora engine \
         versions. You can test the values of this attribute when deciding which Aurora version to \
         use in a new or upgraded DB cluster. You can also retrieve the version of an existing DB \
         cluster and check whether that version supports certain Aurora Serverless v2 features \
         before you attempt to use those features."]
  supports_integrations : boolean_ option;
      [@ocaml.doc
        "Indicates whether the DB engine version supports zero-ETL integrations with Amazon \
         Redshift."]
  supports_local_write_forwarding : boolean_optional option;
      [@ocaml.doc
        "Indicates whether the DB engine version supports forwarding write operations from reader \
         DB instances to the writer DB instance in the DB cluster. By default, write operations \
         aren't allowed on reader DB instances.\n\n\
        \ Valid for: Aurora DB clusters only"]
  supported_ca_certificate_identifiers : ca_certificate_identifiers_list option;
      [@ocaml.doc
        "A list of the supported CA certificate identifiers.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/UsingWithRDS.SSL.html }Using \
         SSL/TLS to encrypt a connection to a DB instance} in the {i Amazon RDS User Guide} and \
         {{: https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/UsingWithRDS.SSL.html } \
         Using SSL/TLS to encrypt a connection to a DB cluster} in the {i Amazon Aurora User \
         Guide}."]
  supports_certificate_rotation_without_restart : boolean_optional option;
      [@ocaml.doc
        "Indicates whether the engine version supports rotating the server certificate without \
         rebooting the DB instance."]
  supports_limitless_database : boolean_ option;
      [@ocaml.doc "Indicates whether the DB engine version supports Aurora Limitless Database."]
  supports_babelfish : boolean_ option;
      [@ocaml.doc "Indicates whether the engine version supports Babelfish for Aurora PostgreSQL."]
  tag_list : tag_list option; [@ocaml.doc ""]
  supports_global_databases : boolean_ option;
      [@ocaml.doc
        "Indicates whether you can use Aurora global databases with a specific DB engine version."]
  supports_parallel_query : boolean_ option;
      [@ocaml.doc
        "Indicates whether you can use Aurora parallel query with a specific DB engine version."]
  status : string_ option;
      [@ocaml.doc "The status of the DB engine version, either [available] or [deprecated]."]
  supported_feature_names : feature_name_list option;
      [@ocaml.doc
        "A list of features supported by the DB engine.\n\n\
        \ The supported features vary by DB engine and DB engine version.\n\n\
        \ To determine the supported features for a specific DB engine and DB engine version using \
         the CLI, use the following command:\n\n\
        \  [aws rds describe-db-engine-versions --engine <engine_name> --engine-version \
         <engine_version>] \n\n\
        \ For example, to determine the supported features for RDS for PostgreSQL version 13.3 \
         using the CLI, use the following command:\n\n\
        \  [aws rds describe-db-engine-versions --engine postgres --engine-version 13.3] \n\n\
        \ The supported features are listed under \
         {!type-db_engine_version.supported_feature_names} in the output."]
  supported_engine_modes : engine_mode_list option;
      [@ocaml.doc "A list of the supported DB engine modes."]
  supports_read_replica : boolean_ option;
      [@ocaml.doc "Indicates whether the database engine version supports read replicas."]
  supports_log_exports_to_cloudwatch_logs : boolean_ option;
      [@ocaml.doc
        "Indicates whether the engine version supports exporting the log types specified by \
         ExportableLogTypes to CloudWatch Logs."]
  exportable_log_types : log_type_list option;
      [@ocaml.doc
        "The types of logs that the database engine has available for export to CloudWatch Logs."]
  supported_timezones : supported_timezones_list option;
      [@ocaml.doc
        "A list of the time zones supported by this engine for the {!type-timezone} parameter of \
         the [CreateDBInstance] action."]
  valid_upgrade_target : valid_upgrade_target_list option;
      [@ocaml.doc "A list of engine versions that this database engine version can be upgraded to."]
  supported_nchar_character_sets : supported_character_sets_list option;
      [@ocaml.doc
        "A list of the character sets supported by the Oracle DB engine for the \
         [NcharCharacterSetName] parameter of the [CreateDBInstance] operation."]
  supported_character_sets : supported_character_sets_list option;
      [@ocaml.doc
        "A list of the character sets supported by this engine for the [CharacterSetName] \
         parameter of the [CreateDBInstance] operation."]
  create_time : t_stamp option; [@ocaml.doc "The creation time of the DB engine version."]
  kms_key_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services KMS key identifier for an encrypted CEV. This parameter is \
         required for RDS Custom, but optional for Amazon RDS."]
  db_engine_media_type : string_ option;
      [@ocaml.doc
        "The source of the installation media for this engine version. A value of [Customer \
         Provided] indicates that the engine version was created from customer-supplied \
         installation media using [CreateCustomDBEngineVersion]. Applicable to RDS Custom for SQL \
         Server and to RDS for SQL Server engine versions ([sqlserver-ee] and [sqlserver-se] with \
         the [bring-your-own-media] license model, and [sqlserver-dev-ee])."]
  image : custom_db_engine_version_am_i option; [@ocaml.doc "The EC2 image"]
  failure_reason : string_ option;
      [@ocaml.doc
        "The reason that the custom engine version creation failed with an \
         [incompatible-installation-media] status. Applicable to RDS for SQL Server engine \
         versions ([sqlserver-ee], [sqlserver-se], and [sqlserver-dev-ee])."]
  default_character_set : character_set option;
      [@ocaml.doc
        "The default character set for new instances of this engine version, if the \
         [CharacterSetName] parameter of the CreateDBInstance API isn't specified."]
  db_engine_version_description : string_ option;
      [@ocaml.doc "The description of the database engine version."]
  db_engine_version_arn : string_ option; [@ocaml.doc "The ARN of the custom engine version."]
  db_engine_description : string_ option; [@ocaml.doc "The description of the database engine."]
  db_parameter_group_family : string_ option;
      [@ocaml.doc "The name of the DB parameter group family for the database engine."]
  custom_db_engine_version_manifest : custom_db_engine_version_manifest option;
      [@ocaml.doc
        "JSON string that lists the installation files and parameters that RDS Custom uses to \
         create a custom engine version (CEV). RDS Custom applies the patches in the order in \
         which they're listed in the manifest. You can set the Oracle home, Oracle base, and \
         UNIX/Linux user and group using the installation parameters. For more information, see \
         {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/custom-cev.preparing.html#custom-cev.preparing.manifest.fields \
         }JSON fields in the CEV manifest} in the {i Amazon RDS User Guide}."]
  database_installation_files : string_list option;
      [@ocaml.doc
        "The database installation files (ISO and EXE) that were uploaded to Amazon S3 and used to \
         import the database engine version to Amazon RDS. Returned for RDS for SQL Server engine \
         versions ([sqlserver-ee], [sqlserver-se], and [sqlserver-dev-ee]) created from \
         customer-supplied installation media."]
  database_installation_files_s3_prefix : string_ option;
      [@ocaml.doc
        "The Amazon S3 directory that contains the database installation files. If not specified, \
         then no prefix is assumed."]
  database_installation_files_s3_bucket_name : string_ option;
      [@ocaml.doc
        "The name of the Amazon S3 bucket that contains your database installation files."]
  engine_version : string_ option; [@ocaml.doc "The version number of the database engine."]
  major_engine_version : string_ option; [@ocaml.doc "The major engine version of the CEV."]
  engine : string_ option; [@ocaml.doc "The name of the database engine."]
}
[@@ocaml.doc
  "This data type is used as a response element in the action [DescribeDBEngineVersions]."]

type nonrec modify_current_db_cluster_capacity_message = {
  timeout_action : string_ option;
      [@ocaml.doc
        "The action to take when the timeout is reached, either [ForceApplyCapacityChange] or \
         [RollbackCapacityChange].\n\n\
        \  [ForceApplyCapacityChange], the default, sets the capacity to the specified value as \
         soon as possible.\n\n\
        \  [RollbackCapacityChange] ignores the capacity change if a scaling point isn't found in \
         the timeout period."]
  seconds_before_timeout : integer_optional option;
      [@ocaml.doc
        "The amount of time, in seconds, that Aurora Serverless v1 tries to find a scaling point \
         to perform seamless scaling before enforcing the timeout action. The default is 300.\n\n\
        \ Specify a value between 10 and 600 seconds."]
  capacity : integer_optional option;
      [@ocaml.doc
        "The DB cluster capacity.\n\n\
        \ When you change the capacity of a paused Aurora Serverless v1 DB cluster, it \
         automatically resumes.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- For Aurora MySQL, valid capacity values are [1], [2], [4], [8], [16], [32], [64], \
         [128], and [256].} {- For Aurora PostgreSQL, valid capacity values are [2], [4], [8], \
         [16], [32], [64], [192], and [384].}}"]
  db_cluster_identifier : string_;
      [@ocaml.doc
        "The DB cluster identifier for the cluster being modified. This parameter isn't \
         case-sensitive.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match the identifier of an existing DB cluster.}}"]
}
[@@ocaml.doc ""]

type nonrec invalid_db_cluster_capacity_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "[Capacity] isn't a valid Aurora Serverless DB cluster capacity. Valid capacity values are [2], \
   [4], [8], [16], [32], [64], [128], and [256]."]

type nonrec db_cluster_capacity_info = {
  timeout_action : string_ option;
      [@ocaml.doc
        "The timeout action of a call to [ModifyCurrentDBClusterCapacity], either \
         [ForceApplyCapacityChange] or [RollbackCapacityChange]."]
  seconds_before_timeout : integer_optional option;
      [@ocaml.doc
        "The number of seconds before a call to [ModifyCurrentDBClusterCapacity] times out."]
  current_capacity : integer_optional option; [@ocaml.doc "The current capacity of the DB cluster."]
  pending_capacity : integer_optional option;
      [@ocaml.doc "A value that specifies the capacity that the DB cluster scales to next."]
  db_cluster_identifier : string_ option;
      [@ocaml.doc
        "A user-supplied DB cluster identifier. This identifier is the unique key that identifies \
         a DB cluster."]
}
[@@ocaml.doc ""]

type nonrec certificate = {
  customer_override_valid_till : t_stamp option;
      [@ocaml.doc
        "If there is an override for the default certificate identifier, when the override expires."]
  customer_override : boolean_optional option;
      [@ocaml.doc "Indicates whether there is an override for the default certificate identifier."]
  certificate_arn : string_ option;
      [@ocaml.doc "The Amazon Resource Name (ARN) for the certificate."]
  valid_till : t_stamp option;
      [@ocaml.doc "The final date that the certificate continues to be valid."]
  valid_from : t_stamp option; [@ocaml.doc "The starting date from which the certificate is valid."]
  thumbprint : string_ option; [@ocaml.doc "The thumbprint of the certificate."]
  certificate_type : string_ option; [@ocaml.doc "The type of the certificate."]
  certificate_identifier : string_ option;
      [@ocaml.doc "The unique key that identifies a certificate."]
}
[@@ocaml.doc
  "A CA certificate for an Amazon Web Services account.\n\n\
  \ For more information, see {{: \
   https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/UsingWithRDS.SSL.html }Using SSL/TLS to \
   encrypt a connection to a DB instance} in the {i Amazon RDS User Guide} and {{: \
   https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/UsingWithRDS.SSL.html } Using \
   SSL/TLS to encrypt a connection to a DB cluster} in the {i Amazon Aurora User Guide}."]

type nonrec modify_certificates_result = { certificate : certificate option [@ocaml.doc ""] }
[@@ocaml.doc ""]

type nonrec modify_certificates_message = {
  remove_customer_override : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to remove the override for the default certificate. If the override is \
         removed, the default certificate is the system default."]
  certificate_identifier : string_ option;
      [@ocaml.doc
        "The new default certificate identifier to override the current one with.\n\n\
        \ To determine the valid values, use the [describe-certificates] CLI command or the \
         [DescribeCertificates] API operation."]
}
[@@ocaml.doc ""]

type nonrec modify_activity_stream_response = {
  policy_status : activity_stream_policy_status option;
      [@ocaml.doc
        "The status of the modification to the policy state of the database activity stream."]
  engine_native_audit_fields_included : boolean_optional option;
      [@ocaml.doc
        "Indicates whether engine-native audit fields are included in the database activity stream."]
  mode : activity_stream_mode option; [@ocaml.doc "The mode of the database activity stream."]
  status : activity_stream_status option;
      [@ocaml.doc "The status of the modification to the database activity stream."]
  kinesis_stream_name : string_ option;
      [@ocaml.doc
        "The name of the Amazon Kinesis data stream to be used for the database activity stream."]
  kms_key_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services KMS key identifier for encryption of messages in the database \
         activity stream."]
}
[@@ocaml.doc ""]

type nonrec audit_policy_state = UNLOCKED_POLICY [@ocaml.doc ""] | LOCKED_POLICY [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec modify_activity_stream_request = {
  audit_policy_state : audit_policy_state option;
      [@ocaml.doc
        "The audit policy state. When a policy is unlocked, it is read/write. When it is locked, \
         it is read-only. You can edit your audit policy only when the activity stream is unlocked \
         or stopped."]
  resource_arn : string_ option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the RDS for Oracle or Microsoft SQL Server DB instance. \
         For example, [arn:aws:rds:us-east-1:12345667890:db:my-orcl-db]."]
}
[@@ocaml.doc ""]

type nonrec max_records = int [@@ocaml.doc ""]

type nonrec max_db_shard_group_limit_reached = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The maximum number of DB shard groups for your Amazon Web Services account in the specified \
   Amazon Web Services Region has been reached."]

type nonrec marker = string [@@ocaml.doc ""]

type nonrec major_engine_version = string [@@ocaml.doc ""]

type nonrec long = Smaws_Lib.CoreTypes.Int64.t [@@ocaml.doc ""]

type nonrec filter_value_list = string_ list [@@ocaml.doc ""]

type nonrec filter = {
  values : filter_value_list;
      [@ocaml.doc "One or more filter values. Filter values are case-sensitive."]
  name : string_; [@ocaml.doc "The name of the filter. Filter names are case-sensitive."]
}
[@@ocaml.doc
  "A filter name and value pair that is used to return a more specific list of results from a \
   describe operation. Filters can be used to match a set of resources by specific criteria, such \
   as IDs. The filters supported by a describe operation are documented with the describe \
   operation.\n\n\
  \  Currently, wildcards are not supported in filters.\n\n\
  \  The following actions can be filtered:\n\n\
  \ \n\
   {ul {- [DescribeDBClusterBacktracks]} {- [DescribeDBClusterEndpoints]} {- [DescribeDBClusters]} \
   {- [DescribeDBInstances]} {- [DescribeDBRecommendations]} {- [DescribeDBShardGroups]} {- \
   [DescribePendingMaintenanceActions]}}"]

type nonrec filter_list = filter list [@@ocaml.doc ""]

type nonrec list_tags_for_resource_message = {
  filters : filter_list option; [@ocaml.doc "This parameter isn't currently supported."]
  resource_name : string_;
      [@ocaml.doc
        "The Amazon RDS resource with tags to be listed. This value is an Amazon Resource Name \
         (ARN). For information about creating an ARN, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_Tagging.ARN.html#USER_Tagging.ARN.Constructing \
         } Constructing an ARN for Amazon RDS} in the {i Amazon RDS User Guide}."]
}
[@@ocaml.doc ""]

type nonrec kms_key_id_or_arn = string [@@ocaml.doc ""]

type nonrec invalid_resource_state_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The operation can't be performed because another operation is in progress."]

type nonrec invalid_export_task_state_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "You can't cancel an export task that has completed."]

type nonrec invalid_event_subscription_state_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "This error can occur if someone else is modifying a subscription. You should retry the action."]

type nonrec invalid_db_subnet_state_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The DB subnet isn't in the {i available} state."]

type nonrec invalid_db_subnet_group_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "The DBSubnetGroup doesn't belong to the same VPC as that of an existing cross-region read \
   replica of the same source instance."]

type nonrec invalid_db_cluster_automated_backup_state_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The automated backup is in an invalid state. For example, this automated backup is associated \
   with an active cluster."]

type nonrec integration_quota_exceeded_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "You can't crate any more zero-ETL integrations because the quota has been reached."]

type nonrec integration_list = integration list [@@ocaml.doc ""]

type nonrec integration_already_exists_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The integration you are trying to create already exists."]

type nonrec global_cluster_list = global_cluster list [@@ocaml.doc ""]

type nonrec global_clusters_message = {
  global_clusters : global_cluster_list option;
      [@ocaml.doc "The list of global clusters returned by this request."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous [DescribeGlobalClusters] request. If \
         this parameter is specified, the response includes only records beyond the marker, up to \
         the value specified by {!type-max_records}."]
}
[@@ocaml.doc ""]

type nonrec global_cluster_quota_exceeded_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The number of global database clusters for this account is already at the maximum allowed."]

type nonrec failover_global_cluster_result = {
  global_cluster : global_cluster option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec failover_global_cluster_message = {
  switchover : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to switch over this global database cluster.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Can't be specified together with the \
         {!type-failover_global_cluster_message.allow_data_loss} parameter.}}"]
  allow_data_loss : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to allow data loss for this global database cluster operation. Allowing \
         data loss triggers a global failover operation.\n\n\
        \ If you don't specify {!type-failover_global_cluster_message.allow_data_loss}, the global \
         database cluster operation defaults to a switchover.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Can't be specified together with the \
         {!type-failover_global_cluster_message.switchover} parameter.}}"]
  target_db_cluster_identifier : db_cluster_identifier;
      [@ocaml.doc
        "The identifier of the secondary Aurora DB cluster that you want to promote to the primary \
         for the global database cluster. Use the Amazon Resource Name (ARN) for the identifier so \
         that Aurora can locate the cluster in its Amazon Web Services Region."]
  global_cluster_identifier : global_cluster_identifier;
      [@ocaml.doc
        "The identifier of the global database cluster (Aurora global database) this operation \
         should apply to. The identifier is the unique key assigned by the user when the Aurora \
         global database is created. In other words, it's the name of the Aurora global database.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match the identifier of an existing global database cluster.}}"]
}
[@@ocaml.doc ""]

type nonrec failover_db_cluster_result = { db_cluster : db_cluster option [@ocaml.doc ""] }
[@@ocaml.doc ""]

type nonrec failover_db_cluster_message = {
  target_db_instance_identifier : string_ option;
      [@ocaml.doc
        "The name of the DB instance to promote to the primary DB instance.\n\n\
        \ Specify the DB instance identifier for an Aurora Replica or a Multi-AZ readable standby \
         in the DB cluster, for example [mydbcluster-replica1].\n\n\
        \ This setting isn't supported for RDS for MySQL Multi-AZ DB clusters."]
  db_cluster_identifier : string_;
      [@ocaml.doc
        "The identifier of the DB cluster to force a failover for. This parameter isn't \
         case-sensitive.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match the identifier of an existing DB cluster.}}"]
}
[@@ocaml.doc ""]

type nonrec export_tasks_list = export_task list [@@ocaml.doc ""]

type nonrec export_tasks_message = {
  export_tasks : export_tasks_list option;
      [@ocaml.doc "Information about an export of a snapshot or cluster to Amazon S3."]
  marker : string_ option;
      [@ocaml.doc
        "A pagination token that can be used in a later [DescribeExportTasks] request. A marker is \
         used for pagination to identify the location to begin output for the next response of \
         [DescribeExportTasks]."]
}
[@@ocaml.doc ""]

type nonrec export_task_not_found_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The export task doesn't exist."]

type nonrec event = {
  source_arn : string_ option; [@ocaml.doc "The Amazon Resource Name (ARN) for the event."]
  date : t_stamp option; [@ocaml.doc "Specifies the date and time of the event."]
  event_categories : event_categories_list option;
      [@ocaml.doc "Specifies the category for the event."]
  message : string_ option; [@ocaml.doc "Provides the text of this event."]
  source_type : source_type option; [@ocaml.doc "Specifies the source type for this event."]
  source_identifier : string_ option;
      [@ocaml.doc "Provides the identifier for the source of the event."]
}
[@@ocaml.doc
  "This data type is used as a response element in the {{: \
   https://docs.aws.amazon.com/AmazonRDS/latest/APIReference/API_DescribeEvents.html \
   }DescribeEvents} action."]

type nonrec event_list = event list [@@ocaml.doc ""]

type nonrec events_message = {
  events : event_list option; [@ocaml.doc "A list of {!type-event} instances."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous Events request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by {!type-max_records}."]
}
[@@ocaml.doc "Contains the result of a successful invocation of the [DescribeEvents] action."]

type nonrec event_subscriptions_list = event_subscription list [@@ocaml.doc ""]

type nonrec event_subscriptions_message = {
  event_subscriptions_list : event_subscriptions_list option;
      [@ocaml.doc "A list of EventSubscriptions data types."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous DescribeOrderableDBInstanceOptions \
         request. If this parameter is specified, the response includes only records beyond the \
         marker, up to the value specified by {!type-max_records}."]
}
[@@ocaml.doc "Data returned by the {b DescribeEventSubscriptions} action."]

type nonrec event_categories_map = {
  event_categories : event_categories_list option;
      [@ocaml.doc "The event categories for the specified source type"]
  source_type : string_ option; [@ocaml.doc "The source type that the returned categories belong to"]
}
[@@ocaml.doc
  "Contains the results of a successful invocation of the {{: \
   https://docs.aws.amazon.com/AmazonRDS/latest/APIReference/API_DescribeEventCategories.html \
   }DescribeEventCategories} operation."]

type nonrec event_categories_map_list = event_categories_map list [@@ocaml.doc ""]

type nonrec event_categories_message = {
  event_categories_map_list : event_categories_map_list option;
      [@ocaml.doc "A list of {!type-event_categories_map} data types."]
}
[@@ocaml.doc "Data returned from the [DescribeEventCategories] operation."]

type nonrec engine_family =
  | SQLSERVER [@ocaml.doc ""]
  | POSTGRESQL [@ocaml.doc ""]
  | MYSQL [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec engine_defaults = {
  parameters : parameters_list option; [@ocaml.doc "Contains a list of engine default parameters."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous EngineDefaults request. If this \
         parameter is specified, the response includes only records beyond the marker, up to the \
         value specified by {!type-max_records} ."]
  db_parameter_group_family : string_ option;
      [@ocaml.doc
        "Specifies the name of the DB parameter group family that the engine default parameters \
         apply to."]
}
[@@ocaml.doc
  "Contains the result of a successful invocation of the [DescribeEngineDefaultParameters] action."]

type nonrec engine = string [@@ocaml.doc ""]

type nonrec enable_http_endpoint_response = {
  http_endpoint_enabled : boolean_ option;
      [@ocaml.doc "Indicates whether the HTTP endpoint is enabled or disabled for the DB cluster."]
  resource_arn : string_ option; [@ocaml.doc "The ARN of the DB cluster."]
}
[@@ocaml.doc ""]

type nonrec enable_http_endpoint_request = {
  resource_arn : string_; [@ocaml.doc "The Amazon Resource Name (ARN) of the DB cluster."]
}
[@@ocaml.doc ""]

type nonrec ec2_image_properties_not_supported_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The AMI configuration prerequisite has not been met."]

type nonrec download_db_log_file_portion_message = {
  number_of_lines : integer option;
      [@ocaml.doc
        "The number of lines to download. If the number of lines specified results in a file over \
         1 MB in size, the file is truncated at 1 MB in size.\n\n\
        \ If the NumberOfLines parameter is specified, then the block of lines returned can be \
         from the beginning or the end of the log file, depending on the value of the Marker \
         parameter.\n\n\
        \ \n\
         {ul {- If neither Marker or NumberOfLines are specified, the entire log file is returned \
         up to a maximum of 10000 lines, starting with the most recent log entries first.} {- If \
         NumberOfLines is specified and Marker isn't specified, then the most recent lines from \
         the end of the log file are returned.} {- If Marker is specified as \"0\", then the \
         specified number of lines from the beginning of the log file are returned.} {- You can \
         download the log file in blocks of lines by specifying the size of the block using the \
         NumberOfLines parameter, and by specifying a value of \"0\" for the Marker parameter in \
         your first request. Include the Marker value returned in the response as the Marker value \
         for the next request, continuing until the AdditionalDataPending response element returns \
         false.}}"]
  marker : string_ option;
      [@ocaml.doc
        "The pagination token provided in the previous request or \"0\". If the Marker parameter \
         is specified the response includes only records beyond the marker until the end of the \
         file or up to NumberOfLines."]
  log_file_name : string_; [@ocaml.doc "The name of the log file to be downloaded."]
  db_instance_identifier : string_;
      [@ocaml.doc
        "The customer-assigned name of the DB instance that contains the log files you want to \
         list.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match the identifier of an existing DBInstance.}}"]
}
[@@ocaml.doc ""]

type nonrec download_db_log_file_portion_details = {
  additional_data_pending : boolean_ option;
      [@ocaml.doc "A Boolean value that, if true, indicates there is more data to be downloaded."]
  marker : string_ option;
      [@ocaml.doc
        "A pagination token that can be used in a later [DownloadDBLogFilePortion] request."]
  log_file_data : sensitive_string option; [@ocaml.doc "Entries from the specified log file."]
}
[@@ocaml.doc "This data type is used as a response element to [DownloadDBLogFilePortion]."]

type nonrec db_log_file_not_found_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "[LogFileName] doesn't refer to an existing DB log file."]

type nonrec db_instance_not_ready_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "An attempt to download or examine log files didn't succeed because an Aurora Serverless v2 \
   instance was paused."]

type nonrec disable_http_endpoint_response = {
  http_endpoint_enabled : boolean_ option;
      [@ocaml.doc "Indicates whether the HTTP endpoint is enabled or disabled for the DB cluster."]
  resource_arn : string_ option; [@ocaml.doc "The ARN of the DB cluster."]
}
[@@ocaml.doc ""]

type nonrec disable_http_endpoint_request = {
  resource_arn : string_; [@ocaml.doc "The Amazon Resource Name (ARN) of the DB cluster."]
}
[@@ocaml.doc ""]

type nonrec describe_valid_db_instance_modifications_result = {
  valid_db_instance_modifications_message : valid_db_instance_modifications_message option;
      [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec describe_valid_db_instance_modifications_message = {
  db_instance_identifier : string_;
      [@ocaml.doc "The customer identifier or the ARN of your DB instance."]
}
[@@ocaml.doc ""]

type nonrec describe_tenant_databases_message = {
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_tenant_databases_message.max_records} value, a pagination token \
         called a marker is included in the response so that you can retrieve the remaining \
         results."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous [DescribeTenantDatabases] request. If \
         this parameter is specified, the response includes only records beyond the marker, up to \
         the value specified by {!type-describe_tenant_databases_message.max_records}."]
  filters : filter_list option;
      [@ocaml.doc
        "A filter that specifies one or more database tenants to describe.\n\n\
        \ Supported filters:\n\n\
        \ \n\
         {ul {- [tenant-db-name] - Tenant database names. The results list only includes \
         information about the tenant databases that match these tenant DB names.} {- \
         [tenant-database-resource-id] - Tenant database resource identifiers.} {- \
         [dbi-resource-id] - DB instance resource identifiers. The results list only includes \
         information about the tenants contained within the DB instances identified by these \
         resource identifiers.}}"]
  tenant_db_name : string_ option;
      [@ocaml.doc
        "The user-supplied tenant database name, which must match the name of an existing tenant \
         database on the specified DB instance owned by your Amazon Web Services account. This \
         parameter isn\226\128\153t case-sensitive."]
  db_instance_identifier : string_ option;
      [@ocaml.doc
        "The user-supplied DB instance identifier, which must match the identifier of an existing \
         instance owned by the Amazon Web Services account. This parameter isn't case-sensitive."]
}
[@@ocaml.doc ""]

type nonrec describe_source_regions_message = {
  filters : filter_list option; [@ocaml.doc "This parameter isn't currently supported."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous [DescribeSourceRegions] request. If \
         this parameter is specified, the response includes only records beyond the marker, up to \
         the value specified by {!type-describe_source_regions_message.max_records}."]
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_source_regions_message.max_records} value, a pagination token \
         called a marker is included in the response so you can retrieve the remaining results.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100."]
  region_name : string_ option;
      [@ocaml.doc
        "The source Amazon Web Services Region name. For example, [us-east-1].\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must specify a valid Amazon Web Services Region name.}}"]
}
[@@ocaml.doc ""]

type nonrec describe_serverless_v2_platform_versions_message = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by {!type-describe_serverless_v2_platform_versions_message.max_records}."]
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more than the \
         {!type-describe_serverless_v2_platform_versions_message.max_records} value is available, \
         a pagination token called a marker is included in the response so you can retrieve the \
         remaining results.\n\n\
        \ Default: 20\n\n\
        \ Constraints: Minimum 1, maximum 200."]
  include_all : boolean_optional option;
      [@ocaml.doc "Specifies whether to also include platform versions which are no longer in use."]
  default_only : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to return only the default platform versions for each engine. The \
         default platform version is the version used for new DB clusters."]
  filters : filter_list option; [@ocaml.doc "This parameter isn't currently supported."]
  engine : string_ option;
      [@ocaml.doc
        "The database engine to return platform version details for.\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- [aurora-mysql]} {- [aurora-postgresql]}}"]
  serverless_v2_platform_version : string_ option;
      [@ocaml.doc "A specific platform version to return details for.\n\n Example: [3]"]
}
[@@ocaml.doc ""]

type nonrec describe_reserved_db_instances_offerings_message = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by {!type-describe_reserved_db_instances_offerings_message.max_records}."]
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more than the \
         {!type-describe_reserved_db_instances_offerings_message.max_records} value is available, \
         a pagination token called a marker is included in the response so you can retrieve the \
         remaining results.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100."]
  filters : filter_list option; [@ocaml.doc "This parameter isn't currently supported."]
  multi_a_z : boolean_optional option;
      [@ocaml.doc "Specifies whether to show only those reservations that support Multi-AZ."]
  offering_type : string_ option;
      [@ocaml.doc
        "The offering type filter value. Specify this parameter to show only the available \
         offerings matching the specified offering type.\n\n\
        \ Valid Values: [\"Partial Upfront\" | \"All Upfront\" | \"No Upfront\" ]"]
  product_description : string_ option;
      [@ocaml.doc
        "Product description filter value. Specify this parameter to show only the available \
         offerings that contain the specified product description.\n\n\
        \  The results show offerings that partially match the filter value."]
  duration : string_ option;
      [@ocaml.doc
        "Duration filter value, specified in years or seconds. Specify this parameter to show only \
         reservations for this duration.\n\n\
        \ Valid Values: [1 | 3 | 31536000 | 94608000]"]
  db_instance_class : string_ option;
      [@ocaml.doc
        "The DB instance class filter value. Specify this parameter to show only the available \
         offerings matching the specified DB instance class."]
  reserved_db_instances_offering_id : string_ option;
      [@ocaml.doc
        "The offering identifier filter value. Specify this parameter to show only the available \
         offering that matches the specified reservation identifier.\n\n\
        \ Example: [438012d3-4052-4cc7-b2e3-8d3372e0e706]"]
}
[@@ocaml.doc ""]

type nonrec describe_reserved_db_instances_message = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by {!type-describe_reserved_db_instances_message.max_records}."]
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more than the \
         {!type-describe_reserved_db_instances_message.max_records} value is available, a \
         pagination token called a marker is included in the response so you can retrieve the \
         remaining results.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100."]
  filters : filter_list option; [@ocaml.doc "This parameter isn't currently supported."]
  lease_id : string_ option;
      [@ocaml.doc
        "The lease identifier filter value. Specify this parameter to show only the reservation \
         that matches the specified lease ID.\n\n\
        \  Amazon Web Services Support might request the lease ID for an issue related to a \
         reserved DB instance."]
  multi_a_z : boolean_optional option;
      [@ocaml.doc "Specifies whether to show only those reservations that support Multi-AZ."]
  offering_type : string_ option;
      [@ocaml.doc
        "The offering type filter value. Specify this parameter to show only the available \
         offerings matching the specified offering type.\n\n\
        \ Valid Values: [\"Partial Upfront\" | \"All Upfront\" | \"No Upfront\" ]"]
  product_description : string_ option;
      [@ocaml.doc
        "The product description filter value. Specify this parameter to show only those \
         reservations matching the specified product description."]
  duration : string_ option;
      [@ocaml.doc
        "The duration filter value, specified in years or seconds. Specify this parameter to show \
         only reservations for this duration.\n\n\
        \ Valid Values: [1 | 3 | 31536000 | 94608000]"]
  db_instance_class : string_ option;
      [@ocaml.doc
        "The DB instance class filter value. Specify this parameter to show only those \
         reservations matching the specified DB instances class."]
  reserved_db_instances_offering_id : string_ option;
      [@ocaml.doc
        "The offering identifier filter value. Specify this parameter to show only purchased \
         reservations matching the specified offering identifier."]
  reserved_db_instance_id : string_ option;
      [@ocaml.doc
        "The reserved DB instance identifier filter value. Specify this parameter to show only the \
         reservation that matches the specified reservation ID."]
}
[@@ocaml.doc ""]

type nonrec describe_pending_maintenance_actions_message = {
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_pending_maintenance_actions_message.max_records} value, a \
         pagination token called a marker is included in the response so that you can retrieve the \
         remaining results.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous [DescribePendingMaintenanceActions] \
         request. If this parameter is specified, the response includes only records beyond the \
         marker, up to a number of records specified by \
         {!type-describe_pending_maintenance_actions_message.max_records}."]
  filters : filter_list option;
      [@ocaml.doc
        "A filter that specifies one or more resources to return pending maintenance actions for.\n\n\
        \ Supported filters:\n\n\
        \ \n\
         {ul {- [db-cluster-id] - Accepts DB cluster identifiers and DB cluster Amazon Resource \
         Names (ARNs). The results list only includes pending maintenance actions for the DB \
         clusters identified by these ARNs.} {- [db-instance-id] - Accepts DB instance identifiers \
         and DB instance ARNs. The results list only includes pending maintenance actions for the \
         DB instances identified by these ARNs.}}"]
  resource_identifier : string_ option;
      [@ocaml.doc "The ARN of a resource to return pending maintenance actions for."]
}
[@@ocaml.doc ""]

type nonrec describe_orderable_db_instance_options_message = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous DescribeOrderableDBInstanceOptions \
         request. If this parameter is specified, the response includes only records beyond the \
         marker, up to the value specified by \
         {!type-describe_orderable_db_instance_options_message.max_records}."]
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_orderable_db_instance_options_message.max_records} value, a \
         pagination token called a marker is included in the response so that you can retrieve the \
         remaining results.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 1000."]
  filters : filter_list option; [@ocaml.doc "This parameter isn't currently supported."]
  vpc : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to show only VPC or non-VPC offerings. RDS Custom supports only VPC \
         offerings.\n\n\
        \ RDS Custom supports only VPC offerings. If you describe non-VPC offerings for RDS \
         Custom, the output shows VPC offerings."]
  availability_zone_group : string_ option;
      [@ocaml.doc
        "The Availability Zone group associated with a Local Zone. Specify this parameter to \
         retrieve available options for the Local Zones in the group.\n\n\
        \ Omit this parameter to show the available options in the specified Amazon Web Services \
         Region.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances."]
  license_model : string_ option;
      [@ocaml.doc
        "A filter to include only the available options for the specified license model.\n\n\
        \ RDS Custom supports only the BYOL licensing model."]
  db_instance_class : string_ option;
      [@ocaml.doc
        "A filter to include only the available options for the specified DB instance class."]
  engine_version : string_ option;
      [@ocaml.doc
        "A filter to include only the available options for the specified engine version."]
  engine : string_;
      [@ocaml.doc
        "The name of the database engine to describe DB instance options for.\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- [aurora-mysql]} {- [aurora-postgresql]} {- [custom-oracle-ee]} {- \
         [custom-oracle-ee-cdb]} {- [custom-oracle-se2]} {- [custom-oracle-se2-cdb]} {- [db2-ae]} \
         {- [db2-ce]} {- [db2-se]} {- [mariadb]} {- [mysql]} {- [oracle-ee]} {- [oracle-ee-cdb]} \
         {- [oracle-se2]} {- [oracle-se2-cdb]} {- [postgres]} {- [sqlserver-ee]} {- \
         [sqlserver-se]} {- [sqlserver-ex]} {- [sqlserver-web]}}"]
}
[@@ocaml.doc ""]

type nonrec describe_option_groups_message = {
  major_engine_version : string_ option;
      [@ocaml.doc
        "Filters the list of option groups to only include groups associated with a specific \
         database engine version. If specified, then EngineName must also be specified."]
  engine_name : string_ option;
      [@ocaml.doc
        "A filter to only include option groups associated with this database engine.\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- [db2-ae]} {- [db2-ce]} {- [db2-se]} {- [mariadb]} {- [mysql]} {- [oracle-ee]} {- \
         [oracle-ee-cdb]} {- [oracle-se2]} {- [oracle-se2-cdb]} {- [postgres]} {- [sqlserver-ee]} \
         {- [sqlserver-se]} {- [sqlserver-ex]} {- [sqlserver-web]}}"]
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_option_groups_message.max_records} value, a pagination token \
         called a marker is included in the response so that you can retrieve the remaining \
         results.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous DescribeOptionGroups request. If this \
         parameter is specified, the response includes only records beyond the marker, up to the \
         value specified by {!type-describe_option_groups_message.max_records}."]
  filters : filter_list option; [@ocaml.doc "This parameter isn't currently supported."]
  option_group_name : string_ option;
      [@ocaml.doc
        "The name of the option group to describe. Can't be supplied together with EngineName or \
         MajorEngineVersion."]
}
[@@ocaml.doc ""]

type nonrec describe_option_group_options_message = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by {!type-describe_option_group_options_message.max_records}."]
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_option_group_options_message.max_records} value, a pagination \
         token called a marker is included in the response so that you can retrieve the remaining \
         results.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100."]
  filters : filter_list option; [@ocaml.doc "This parameter isn't currently supported."]
  major_engine_version : string_ option;
      [@ocaml.doc
        "If specified, filters the results to include only options for the specified major engine \
         version."]
  engine_name : string_;
      [@ocaml.doc
        "The name of the engine to describe options for.\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- [db2-ae]} {- [db2-ce]} {- [db2-se]} {- [mariadb]} {- [mysql]} {- [oracle-ee]} {- \
         [oracle-ee-cdb]} {- [oracle-se2]} {- [oracle-se2-cdb]} {- [postgres]} {- [sqlserver-ee]} \
         {- [sqlserver-se]} {- [sqlserver-ex]} {- [sqlserver-web]}}"]
}
[@@ocaml.doc ""]

type nonrec describe_integrations_response = {
  integrations : integration_list option; [@ocaml.doc "A list of integrations."]
  marker : marker option;
      [@ocaml.doc "A pagination token that can be used in a later [DescribeIntegrations] request."]
}
[@@ocaml.doc ""]

type nonrec describe_integrations_message = {
  marker : marker option;
      [@ocaml.doc
        "An optional pagination token provided by a previous [DescribeIntegrations] request. If \
         this parameter is specified, the response includes only records beyond the marker, up to \
         the value specified by {!type-describe_integrations_message.max_records}."]
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_integrations_message.max_records} value, a pagination token \
         called a marker is included in the response so that you can retrieve the remaining \
         results.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100."]
  filters : filter_list option;
      [@ocaml.doc "A filter that specifies one or more resources to return."]
  integration_identifier : integration_identifier option;
      [@ocaml.doc "The unique identifier of the integration."]
}
[@@ocaml.doc ""]

type nonrec describe_global_clusters_message = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous [DescribeGlobalClusters] request. If \
         this parameter is specified, the response includes only records beyond the marker, up to \
         the value specified by {!type-describe_global_clusters_message.max_records}."]
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_global_clusters_message.max_records} value, a pagination token \
         called a marker is included in the response so that you can retrieve the remaining \
         results.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100."]
  filters : filter_list option;
      [@ocaml.doc
        "A filter that specifies one or more global database clusters to describe. This parameter \
         is case-sensitive.\n\n\
        \ Currently, the only supported filter is [region].\n\n\
        \ If used, the request returns information about any global cluster with at least one \
         member (primary or secondary) in the specified Amazon Web Services Regions."]
  global_cluster_identifier : global_cluster_identifier option;
      [@ocaml.doc
        "The user-supplied DB cluster identifier. If this parameter is specified, information from \
         only the specific DB cluster is returned. This parameter isn't case-sensitive.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If supplied, must match an existing DBClusterIdentifier.}}"]
}
[@@ocaml.doc ""]

type nonrec describe_export_tasks_message = {
  source_type : export_source_type option; [@ocaml.doc "The type of source for the export."]
  max_records : max_records option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified value, a pagination token called a marker is included in the response. You can \
         use the marker in a later [DescribeExportTasks] request to retrieve the remaining \
         results.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous [DescribeExportTasks] request. If you \
         specify this parameter, the response includes only records beyond the marker, up to the \
         value specified by the {!type-describe_export_tasks_message.max_records} parameter."]
  filters : filter_list option;
      [@ocaml.doc
        "Filters specify one or more snapshot or cluster exports to describe. The filters are \
         specified as name-value pairs that define what to include in the output. Filter names and \
         values are case-sensitive.\n\n\
        \ Supported filters include the following:\n\n\
        \ \n\
         {ul {- [export-task-identifier] - An identifier for the snapshot or cluster export task.} \
         {- [s3-bucket] - The Amazon S3 bucket the data is exported to.} {- [source-arn] - The \
         Amazon Resource Name (ARN) of the snapshot or cluster exported to Amazon S3.} {- [status] \
         - The status of the export task. Must be lowercase. Valid statuses are the following:\n\n\
        \ \n\
         {ul {- [canceled]} {- [canceling]} {- [complete]} {- [failed]} {- [in_progress]} {- \
         [starting]}}}}"]
  source_arn : string_ option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the snapshot or cluster exported to Amazon S3."]
  export_task_identifier : string_ option;
      [@ocaml.doc "The identifier of the snapshot or cluster export task to be described."]
}
[@@ocaml.doc ""]

type nonrec describe_events_message = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous DescribeEvents request. If this \
         parameter is specified, the response includes only records beyond the marker, up to the \
         value specified by {!type-describe_events_message.max_records}."]
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_events_message.max_records} value, a pagination token called a \
         marker is included in the response so that you can retrieve the remaining results.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100."]
  filters : filter_list option; [@ocaml.doc "This parameter isn't currently supported."]
  event_categories : event_categories_list option;
      [@ocaml.doc
        "A list of event categories that trigger notifications for a event notification \
         subscription."]
  duration : integer_optional option;
      [@ocaml.doc "The number of minutes to retrieve events for.\n\n Default: 60"]
  end_time : t_stamp option;
      [@ocaml.doc
        "The end of the time interval for which to retrieve events, specified in ISO 8601 format. \
         For more information about ISO 8601, go to the {{: http://en.wikipedia.org/wiki/ISO_8601 \
         }ISO8601 Wikipedia page.} \n\n\
        \ Example: 2009-07-08T18:00Z"]
  start_time : t_stamp option;
      [@ocaml.doc
        "The beginning of the time interval to retrieve events for, specified in ISO 8601 format. \
         For more information about ISO 8601, go to the {{: http://en.wikipedia.org/wiki/ISO_8601 \
         }ISO8601 Wikipedia page.} \n\n\
        \ Example: 2009-07-08T18:00Z"]
  source_type : source_type option;
      [@ocaml.doc
        "The event source to retrieve events for. If no value is specified, all events are \
         returned."]
  source_identifier : string_ option;
      [@ocaml.doc
        "The identifier of the event source for which events are returned. If not specified, then \
         all sources are included in the response.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If {!type-describe_events_message.source_identifier} is supplied, \
         {!type-describe_events_message.source_type} must also be provided.} {- If the source type \
         is a DB instance, a [DBInstanceIdentifier] value must be supplied.} {- If the source type \
         is a DB cluster, a {!type-db_cluster_identifier} value must be supplied.} {- If the \
         source type is a DB parameter group, a [DBParameterGroupName] value must be supplied.} {- \
         If the source type is a DB security group, a [DBSecurityGroupName] value must be \
         supplied.} {- If the source type is a DB snapshot, a [DBSnapshotIdentifier] value must be \
         supplied.} {- If the source type is a DB cluster snapshot, a \
         [DBClusterSnapshotIdentifier] value must be supplied.} {- If the source type is an RDS \
         Proxy, a {!type-db_proxy_name} value must be supplied.} {- Can't end with a hyphen or \
         contain two consecutive hyphens.}}"]
}
[@@ocaml.doc ""]

type nonrec describe_event_subscriptions_message = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous DescribeOrderableDBInstanceOptions \
         request. If this parameter is specified, the response includes only records beyond the \
         marker, up to the value specified by \
         {!type-describe_event_subscriptions_message.max_records} ."]
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_event_subscriptions_message.max_records} value, a pagination \
         token called a marker is included in the response so that you can retrieve the remaining \
         results.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100."]
  filters : filter_list option; [@ocaml.doc "This parameter isn't currently supported."]
  subscription_name : string_ option;
      [@ocaml.doc "The name of the RDS event notification subscription you want to describe."]
}
[@@ocaml.doc ""]

type nonrec describe_event_categories_message = {
  filters : filter_list option; [@ocaml.doc "This parameter isn't currently supported."]
  source_type : string_ option;
      [@ocaml.doc
        "The type of source that is generating the events. For RDS Proxy events, specify \
         [db-proxy].\n\n\
        \ Valid Values: [db-instance] | [db-cluster] | [db-parameter-group] | [db-security-group] \
         | [db-snapshot] | [db-cluster-snapshot] | [db-proxy]"]
}
[@@ocaml.doc ""]

type nonrec describe_engine_default_parameters_result = {
  engine_defaults : engine_defaults option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec describe_engine_default_parameters_message = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous [DescribeEngineDefaultParameters] \
         request. If this parameter is specified, the response includes only records beyond the \
         marker, up to the value specified by \
         {!type-describe_engine_default_parameters_message.max_records}."]
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_engine_default_parameters_message.max_records} value, a \
         pagination token called a marker is included in the response so you can retrieve the \
         remaining results.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100."]
  filters : filter_list option;
      [@ocaml.doc
        "A filter that specifies one or more parameters to describe.\n\n\
        \ The only supported filter is [parameter-name]. The results list only includes \
         information about the parameters with these names."]
  db_parameter_group_family : string_;
      [@ocaml.doc
        "The name of the DB parameter group family.\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- [aurora-mysql5.7]} {- [aurora-mysql8.0]} {- [aurora-postgresql10]} {- \
         [aurora-postgresql11]} {- [aurora-postgresql12]} {- [aurora-postgresql13]} {- \
         [aurora-postgresql14]} {- [custom-oracle-ee-19]} {- [custom-oracle-ee-cdb-19]} {- \
         [db2-ae]} {- [db2-ce]} {- [db2-se]} {- [mariadb10.2]} {- [mariadb10.3]} {- [mariadb10.4]} \
         {- [mariadb10.5]} {- [mariadb10.6]} {- [mysql5.7]} {- [mysql8.0]} {- [oracle-ee-19]} {- \
         [oracle-ee-cdb-19]} {- [oracle-ee-cdb-21]} {- [oracle-se2-19]} {- [oracle-se2-cdb-19]} {- \
         [oracle-se2-cdb-21]} {- [postgres10]} {- [postgres11]} {- [postgres12]} {- [postgres13]} \
         {- [postgres14]} {- [sqlserver-ee-11.0]} {- [sqlserver-ee-12.0]} {- [sqlserver-ee-13.0]} \
         {- [sqlserver-ee-14.0]} {- [sqlserver-ee-15.0]} {- [sqlserver-ex-11.0]} {- \
         [sqlserver-ex-12.0]} {- [sqlserver-ex-13.0]} {- [sqlserver-ex-14.0]} {- \
         [sqlserver-ex-15.0]} {- [sqlserver-se-11.0]} {- [sqlserver-se-12.0]} {- \
         [sqlserver-se-13.0]} {- [sqlserver-se-14.0]} {- [sqlserver-se-15.0]} {- \
         [sqlserver-web-11.0]} {- [sqlserver-web-12.0]} {- [sqlserver-web-13.0]} {- \
         [sqlserver-web-14.0]} {- [sqlserver-web-15.0]}}"]
}
[@@ocaml.doc ""]

type nonrec describe_engine_default_cluster_parameters_result = {
  engine_defaults : engine_defaults option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec describe_engine_default_cluster_parameters_message = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous \
         [DescribeEngineDefaultClusterParameters] request. If this parameter is specified, the \
         response includes only records beyond the marker, up to the value specified by \
         {!type-describe_engine_default_cluster_parameters_message.max_records}."]
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_engine_default_cluster_parameters_message.max_records} value, a \
         pagination token called a marker is included in the response so you can retrieve the \
         remaining results.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100."]
  filters : filter_list option; [@ocaml.doc "This parameter isn't currently supported."]
  db_parameter_group_family : string_;
      [@ocaml.doc
        "The name of the DB cluster parameter group family to return engine parameter information \
         for."]
}
[@@ocaml.doc ""]

type nonrec describe_db_subnet_groups_message = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous DescribeDBSubnetGroups request. If \
         this parameter is specified, the response includes only records beyond the marker, up to \
         the value specified by {!type-describe_db_subnet_groups_message.max_records}."]
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_db_subnet_groups_message.max_records} value, a pagination token \
         called a marker is included in the response so that you can retrieve the remaining \
         results.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100."]
  filters : filter_list option; [@ocaml.doc "This parameter isn't currently supported."]
  db_subnet_group_name : string_ option;
      [@ocaml.doc "The name of the DB subnet group to return details for."]
}
[@@ocaml.doc ""]

type nonrec db_subnet_groups = db_subnet_group list [@@ocaml.doc ""]

type nonrec db_subnet_group_message = {
  db_subnet_groups : db_subnet_groups option;
      [@ocaml.doc "A list of {!type-db_subnet_group} instances."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by {!type-max_records}."]
}
[@@ocaml.doc
  "Contains the result of a successful invocation of the [DescribeDBSubnetGroups] action."]

type nonrec describe_db_snapshots_message = {
  dbi_resource_id : string_ option; [@ocaml.doc "A specific DB resource ID to describe."]
  include_public : boolean_ option;
      [@ocaml.doc
        "Specifies whether to include manual DB cluster snapshots that are public and can be \
         copied or restored by any Amazon Web Services account. By default, the public snapshots \
         are not included.\n\n\
        \ You can share a manual DB snapshot as public by using the [ModifyDBSnapshotAttribute] \
         API.\n\n\
        \ This setting doesn't apply to RDS Custom."]
  include_shared : boolean_ option;
      [@ocaml.doc
        "Specifies whether to include shared manual DB cluster snapshots from other Amazon Web \
         Services accounts that this Amazon Web Services account has been given permission to copy \
         or restore. By default, these snapshots are not included.\n\n\
        \ You can give an Amazon Web Services account permission to restore a manual DB snapshot \
         from another Amazon Web Services account by using the [ModifyDBSnapshotAttribute] API \
         action.\n\n\
        \ This setting doesn't apply to RDS Custom."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous [DescribeDBSnapshots] request. If \
         this parameter is specified, the response includes only records beyond the marker, up to \
         the value specified by {!type-describe_db_snapshots_message.max_records}."]
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_db_snapshots_message.max_records} value, a pagination token \
         called a marker is included in the response so that you can retrieve the remaining \
         results.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100."]
  filters : filter_list option;
      [@ocaml.doc
        "A filter that specifies one or more DB snapshots to describe.\n\n\
        \ Supported filters:\n\n\
        \ \n\
         {ul {- [db-instance-id] - Accepts DB instance identifiers and DB instance Amazon Resource \
         Names (ARNs).} {- [db-snapshot-id] - Accepts DB snapshot identifiers.} {- \
         [dbi-resource-id] - Accepts identifiers of source DB instances.} {- [snapshot-type] - \
         Accepts types of DB snapshots.} {- [engine] - Accepts names of database engines.}}"]
  snapshot_type : string_ option;
      [@ocaml.doc
        "The type of snapshots to be returned. You can specify one of the following values:\n\n\
        \ \n\
         {ul {- [automated] - Return all DB snapshots that have been automatically taken by Amazon \
         RDS for my Amazon Web Services account.} {- [manual] - Return all DB snapshots that have \
         been taken by my Amazon Web Services account.} {- [shared] - Return all manual DB \
         snapshots that have been shared to my Amazon Web Services account.} {- [public] - Return \
         all DB snapshots that have been marked as public.} {- [awsbackup] - Return the DB \
         snapshots managed by the Amazon Web Services Backup service.\n\n\
        \ For information about Amazon Web Services Backup, see the {{: \
         https://docs.aws.amazon.com/aws-backup/latest/devguide/whatisbackup.html } {i Amazon Web \
         Services Backup Developer Guide.} } \n\n\
        \ The [awsbackup] type does not apply to Aurora.}}\n\
        \ If you don't specify a {!type-describe_db_snapshots_message.snapshot_type} value, then \
         both automated and manual snapshots are returned. Shared and public DB snapshots are not \
         included in the returned results by default. You can include shared snapshots with these \
         results by enabling the {!type-describe_db_snapshots_message.include_shared} parameter. \
         You can include public snapshots with these results by enabling the \
         {!type-describe_db_snapshots_message.include_public} parameter.\n\n\
        \ The {!type-describe_db_snapshots_message.include_shared} and \
         {!type-describe_db_snapshots_message.include_public} parameters don't apply for \
         {!type-describe_db_snapshots_message.snapshot_type} values of [manual] or [automated]. \
         The {!type-describe_db_snapshots_message.include_public} parameter doesn't apply when \
         {!type-describe_db_snapshots_message.snapshot_type} is set to [shared]. The \
         {!type-describe_db_snapshots_message.include_shared} parameter doesn't apply when \
         {!type-describe_db_snapshots_message.snapshot_type} is set to [public]."]
  db_snapshot_identifier : string_ option;
      [@ocaml.doc
        "A specific DB snapshot identifier to describe. This value is stored as a lowercase \
         string.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If supplied, must match the identifier of an existing DBSnapshot.} {- If this \
         identifier is for an automated snapshot, the \
         {!type-describe_db_snapshots_message.snapshot_type} parameter must also be specified.}}"]
  db_instance_identifier : string_ option;
      [@ocaml.doc
        "The ID of the DB instance to retrieve the list of DB snapshots for. This parameter isn't \
         case-sensitive.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If supplied, must match the identifier of an existing DBInstance.}}"]
}
[@@ocaml.doc ""]

type nonrec db_snapshot_list = db_snapshot list [@@ocaml.doc ""]

type nonrec db_snapshot_message = {
  db_snapshots : db_snapshot_list option; [@ocaml.doc "A list of {!type-db_snapshot} instances."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by {!type-max_records}."]
}
[@@ocaml.doc "Contains the result of a successful invocation of the [DescribeDBSnapshots] action."]

type nonrec describe_db_snapshot_tenant_databases_message = {
  dbi_resource_id : string_ option; [@ocaml.doc "A specific DB resource identifier to describe."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous [DescribeDBSnapshotTenantDatabases] \
         request. If this parameter is specified, the response includes only records beyond the \
         marker, up to the value specified by \
         {!type-describe_db_snapshot_tenant_databases_message.max_records}."]
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_db_snapshot_tenant_databases_message.max_records} value, a \
         pagination token called a marker is included in the response so that you can retrieve the \
         remaining results."]
  filters : filter_list option;
      [@ocaml.doc
        "A filter that specifies one or more tenant databases to describe.\n\n\
        \ Supported filters:\n\n\
        \ \n\
         {ul {- [tenant-db-name] - Tenant database names. The results list only includes \
         information about the tenant databases that match these tenant DB names.} {- \
         [tenant-database-resource-id] - Tenant database resource identifiers. The results list \
         only includes information about the tenant databases contained within the DB snapshots.} \
         {- [dbi-resource-id] - DB instance resource identifiers. The results list only includes \
         information about snapshots containing tenant databases contained within the DB instances \
         identified by these resource identifiers.} {- [db-instance-id] - Accepts DB instance \
         identifiers and DB instance Amazon Resource Names (ARNs).} {- [db-snapshot-id] - Accepts \
         DB snapshot identifiers.} {- [snapshot-type] - Accepts types of DB snapshots.}}"]
  snapshot_type : string_ option;
      [@ocaml.doc
        "The type of DB snapshots to be returned. You can specify one of the following values:\n\n\
        \ \n\
         {ul {- [automated] \226\128\147 All DB snapshots that have been automatically taken by \
         Amazon RDS for my Amazon Web Services account.} {- [manual] \226\128\147 All DB snapshots \
         that have been taken by my Amazon Web Services account.} {- [shared] \226\128\147 All \
         manual DB snapshots that have been shared to my Amazon Web Services account.} {- [public] \
         \226\128\147 All DB snapshots that have been marked as public.} {- [awsbackup] \
         \226\128\147 All DB snapshots managed by the Amazon Web Services Backup service.}}"]
  db_snapshot_identifier : string_ option;
      [@ocaml.doc
        "The ID of a DB snapshot that contains the tenant databases to describe. This value is \
         stored as a lowercase string.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If you specify this parameter, the value must match the ID of an existing DB \
         snapshot.} {- If you specify an automatic snapshot, you must also specify \
         {!type-describe_db_snapshot_tenant_databases_message.snapshot_type}.}}"]
  db_instance_identifier : string_ option;
      [@ocaml.doc
        "The ID of the DB instance used to create the DB snapshots. This parameter isn't \
         case-sensitive.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If supplied, must match the identifier of an existing {!type-db_instance}.}}"]
}
[@@ocaml.doc ""]

type nonrec db_snapshot_tenant_database = {
  tag_list : tag_list option; [@ocaml.doc ""]
  nchar_character_set_name : string_ option;
      [@ocaml.doc "The [NCHAR] character set name of the tenant database."]
  db_snapshot_tenant_database_ar_n : string_ option;
      [@ocaml.doc "The Amazon Resource Name (ARN) for the snapshot tenant database."]
  character_set_name : string_ option;
      [@ocaml.doc "The name of the character set of a tenant database."]
  tenant_database_resource_id : string_ option;
      [@ocaml.doc "The resource ID of the tenant database."]
  master_username : string_ option; [@ocaml.doc "The master username of the tenant database."]
  tenant_db_name : string_ option; [@ocaml.doc "The name of the tenant database."]
  tenant_database_create_time : t_stamp option;
      [@ocaml.doc
        "The time the DB snapshot was taken, specified in Coordinated Universal Time (UTC). If you \
         copy the snapshot, the creation time changes."]
  snapshot_type : string_ option; [@ocaml.doc "The type of DB snapshot."]
  engine_name : string_ option; [@ocaml.doc "The name of the database engine."]
  dbi_resource_id : string_ option;
      [@ocaml.doc
        "The resource identifier of the source CDB instance. This identifier can't be changed and \
         is unique to an Amazon Web Services Region."]
  db_instance_identifier : string_ option;
      [@ocaml.doc "The ID for the DB instance that contains the tenant databases."]
  db_snapshot_identifier : string_ option;
      [@ocaml.doc "The identifier for the snapshot of the DB instance."]
}
[@@ocaml.doc "Contains the details of a tenant database in a snapshot of a DB instance."]

type nonrec db_snapshot_tenant_databases_list = db_snapshot_tenant_database list [@@ocaml.doc ""]

type nonrec db_snapshot_tenant_databases_message = {
  db_snapshot_tenant_databases : db_snapshot_tenant_databases_list option;
      [@ocaml.doc "A list of DB snapshot tenant databases."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by {!type-max_records}."]
}
[@@ocaml.doc ""]

type nonrec describe_db_snapshot_attributes_result = {
  db_snapshot_attributes_result : db_snapshot_attributes_result option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec describe_db_snapshot_attributes_message = {
  db_snapshot_identifier : string_;
      [@ocaml.doc "The identifier for the DB snapshot to describe the attributes for."]
}
[@@ocaml.doc ""]

type nonrec db_shard_groups_list = db_shard_group list [@@ocaml.doc ""]

type nonrec describe_db_shard_groups_response = {
  marker : string_ option;
      [@ocaml.doc "A pagination token that can be used in a later [DescribeDBClusters] request."]
  db_shard_groups : db_shard_groups_list option;
      [@ocaml.doc "Contains a list of DB shard groups for the user."]
}
[@@ocaml.doc ""]

type nonrec describe_db_shard_groups_message = {
  max_records : max_records option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_db_shard_groups_message.max_records} value, a pagination token \
         called a marker is included in the response so you can retrieve the remaining results.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100"]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous [DescribeDBShardGroups] request. If \
         this parameter is specified, the response includes only records beyond the marker, up to \
         the value specified by {!type-describe_db_shard_groups_message.max_records}."]
  filters : filter_list option;
      [@ocaml.doc "A filter that specifies one or more DB shard groups to describe."]
  db_shard_group_identifier : db_shard_group_identifier option;
      [@ocaml.doc
        "The user-supplied DB shard group identifier. If this parameter is specified, information \
         for only the specific DB shard group is returned. This parameter isn't case-sensitive.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If supplied, must match an existing DB shard group identifier.}}"]
}
[@@ocaml.doc ""]

type nonrec describe_db_security_groups_message = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous [DescribeDBSecurityGroups] request. \
         If this parameter is specified, the response includes only records beyond the marker, up \
         to the value specified by {!type-describe_db_security_groups_message.max_records}."]
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_db_security_groups_message.max_records} value, a pagination \
         token called a marker is included in the response so that you can retrieve the remaining \
         results.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100."]
  filters : filter_list option; [@ocaml.doc "This parameter isn't currently supported."]
  db_security_group_name : string_ option;
      [@ocaml.doc "The name of the DB security group to return details for."]
}
[@@ocaml.doc ""]

type nonrec db_security_groups = db_security_group list [@@ocaml.doc ""]

type nonrec db_security_group_message = {
  db_security_groups : db_security_groups option;
      [@ocaml.doc "A list of {!type-db_security_group} instances."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by {!type-max_records}."]
}
[@@ocaml.doc
  "Contains the result of a successful invocation of the [DescribeDBSecurityGroups] action."]

type nonrec describe_db_recommendations_message = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous [DescribeDBRecommendations] request. \
         If this parameter is specified, the response includes only records beyond the marker, up \
         to the value specified by {!type-describe_db_recommendations_message.max_records}."]
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of recommendations to include in the response. If more records exist \
         than the specified {!type-describe_db_recommendations_message.max_records} value, a \
         pagination token called a marker is included in the response so that you can retrieve the \
         remaining results."]
  filters : filter_list option;
      [@ocaml.doc
        "A filter that specifies one or more recommendations to describe.\n\n\
        \ Supported Filters:\n\n\
        \ \n\
         {ul {- [recommendation-id] - Accepts a list of recommendation identifiers. The results \
         list only includes the recommendations whose identifier is one of the specified filter \
         values.} {- [status] - Accepts a list of recommendation statuses.\n\n\
        \ Valid values:\n\n\
        \ \n\
         {ul {- [active] - The recommendations which are ready for you to apply.} {- [pending] - \
         The applied or scheduled recommendations which are in progress.} {- [resolved] - The \
         recommendations which are completed.} {- [dismissed] - The recommendations that you \
         dismissed.}}\n\
        \ The results list only includes the recommendations whose status is one of the specified \
         filter values.} {- [severity] - Accepts a list of recommendation severities. The results \
         list only includes the recommendations whose severity is one of the specified filter \
         values.\n\n\
        \ Valid values:\n\n\
        \ \n\
         {ul {- [high]} {- [medium]} {- [low]} {- [informational]}}} {- [type-id] - Accepts a list \
         of recommendation type identifiers. The results list only includes the recommendations \
         whose type is one of the specified filter values.} {- [dbi-resource-id] - Accepts a list \
         of database resource identifiers. The results list only includes the recommendations that \
         generated for the specified databases.} {- [cluster-resource-id] - Accepts a list of \
         cluster resource identifiers. The results list only includes the recommendations that \
         generated for the specified clusters.} {- [pg-arn] - Accepts a list of parameter group \
         ARNs. The results list only includes the recommendations that generated for the specified \
         parameter groups.} {- [cluster-pg-arn] - Accepts a list of cluster parameter group ARNs. \
         The results list only includes the recommendations that generated for the specified \
         cluster parameter groups.}}"]
  locale : string_ option;
      [@ocaml.doc
        "The language that you choose to return the list of recommendations.\n\n\
        \ Valid values:\n\n\
        \ \n\
         {ul {- [en]} {- [en_UK]} {- [de]} {- [es]} {- [fr]} {- [id]} {- [it]} {- [ja]} {- [ko]} \
         {- [pt_BR]} {- [zh_TW]} {- [zh_CN]}}"]
  last_updated_before : t_stamp option;
      [@ocaml.doc
        "A filter to include only the recommendations that were updated before this specified time."]
  last_updated_after : t_stamp option;
      [@ocaml.doc
        "A filter to include only the recommendations that were updated after this specified time."]
}
[@@ocaml.doc ""]

type nonrec db_recommendation_list = db_recommendation list [@@ocaml.doc ""]

type nonrec db_recommendations_message = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous {!type-db_recommendations_message} \
         request. This token can be used later in a [DescribeDBRecomendations] request."]
  db_recommendations : db_recommendation_list option;
      [@ocaml.doc
        "A list of recommendations which is returned from [DescribeDBRecommendations] API request."]
}
[@@ocaml.doc ""]

type nonrec describe_db_proxy_targets_response = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by {!type-max_records}."]
  targets : target_list option;
      [@ocaml.doc
        "An arbitrary number of {!type-db_proxy_target} objects, containing details of the \
         corresponding targets."]
}
[@@ocaml.doc ""]

type nonrec describe_db_proxy_targets_request = {
  max_records : max_records option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_db_proxy_targets_request.max_records} value, a pagination token \
         called a marker is included in the response so that the remaining results can be \
         retrieved.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by {!type-describe_db_proxy_targets_request.max_records}."]
  filters : filter_list option; [@ocaml.doc "This parameter is not currently supported."]
  target_group_name : db_proxy_target_group_name option;
      [@ocaml.doc "The identifier of the {!type-db_proxy_target_group} to describe."]
  db_proxy_name : db_proxy_name;
      [@ocaml.doc "The identifier of the {!type-db_proxy_target} to describe."]
}
[@@ocaml.doc ""]

type nonrec db_proxy_target_not_found_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "The specified RDS DB instance or Aurora DB cluster isn't available for a proxy owned by your \
   Amazon Web Services account in the specified Amazon Web Services Region."]

type nonrec describe_db_proxy_target_groups_response = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by {!type-max_records}."]
  target_groups : target_group_list option;
      [@ocaml.doc
        "An arbitrary number of {!type-db_proxy_target_group} objects, containing details of the \
         corresponding target groups."]
}
[@@ocaml.doc ""]

type nonrec describe_db_proxy_target_groups_request = {
  max_records : max_records option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_db_proxy_target_groups_request.max_records} value, a pagination \
         token called a marker is included in the response so that the remaining results can be \
         retrieved.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by {!type-describe_db_proxy_target_groups_request.max_records}."]
  filters : filter_list option; [@ocaml.doc "This parameter is not currently supported."]
  target_group_name : db_proxy_target_group_name option;
      [@ocaml.doc "The identifier of the {!type-db_proxy_target_group} to describe."]
  db_proxy_name : db_proxy_name;
      [@ocaml.doc "The identifier of the {!type-db_proxy} associated with the target group."]
}
[@@ocaml.doc ""]

type nonrec db_proxy_endpoint_list = db_proxy_endpoint list [@@ocaml.doc ""]

type nonrec describe_db_proxy_endpoints_response = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by {!type-max_records}."]
  db_proxy_endpoints : db_proxy_endpoint_list option;
      [@ocaml.doc "The list of [ProxyEndpoint] objects returned by the API operation."]
}
[@@ocaml.doc ""]

type nonrec describe_db_proxy_endpoints_request = {
  max_records : max_records option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_db_proxy_endpoints_request.max_records} value, a pagination \
         token called a marker is included in the response so that the remaining results can be \
         retrieved.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by {!type-describe_db_proxy_endpoints_request.max_records}."]
  filters : filter_list option; [@ocaml.doc "This parameter is not currently supported."]
  db_proxy_endpoint_name : db_proxy_endpoint_name option;
      [@ocaml.doc
        "The name of a DB proxy endpoint to describe. If you omit this parameter, the output \
         includes information about all DB proxy endpoints associated with the specified proxy."]
  db_proxy_name : db_proxy_name option;
      [@ocaml.doc
        "The name of the DB proxy whose endpoints you want to describe. If you omit this \
         parameter, the output includes information about all DB proxy endpoints associated with \
         all your DB proxies."]
}
[@@ocaml.doc ""]

type nonrec db_proxy_list = db_proxy list [@@ocaml.doc ""]

type nonrec describe_db_proxies_response = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by {!type-max_records}."]
  db_proxies : db_proxy_list option;
      [@ocaml.doc
        "A return value representing an arbitrary number of {!type-db_proxy} data structures."]
}
[@@ocaml.doc ""]

type nonrec describe_db_proxies_request = {
  max_records : max_records option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_db_proxies_request.max_records} value, a pagination token \
         called a marker is included in the response so that the remaining results can be \
         retrieved.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by {!type-describe_db_proxies_request.max_records}."]
  filters : filter_list option; [@ocaml.doc "This parameter is not currently supported."]
  db_proxy_name : db_proxy_name option;
      [@ocaml.doc
        "The name of the DB proxy. If you omit this parameter, the output includes information \
         about all DB proxies owned by your Amazon Web Services account ID."]
}
[@@ocaml.doc ""]

type nonrec describe_db_parameters_message = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous [DescribeDBParameters] request. If \
         this parameter is specified, the response includes only records beyond the marker, up to \
         the value specified by {!type-describe_db_parameters_message.max_records}."]
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_db_parameters_message.max_records} value, a pagination token \
         called a marker is included in the response so that you can retrieve the remaining \
         results.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100."]
  filters : filter_list option;
      [@ocaml.doc
        "A filter that specifies one or more DB parameters to describe.\n\n\
        \ The only supported filter is [parameter-name]. The results list only includes \
         information about the DB parameters with these names."]
  source : string_ option;
      [@ocaml.doc
        "The parameter types to return.\n\n\
        \ Default: All parameter types returned\n\n\
        \ Valid Values: [user | system | engine-default]"]
  db_parameter_group_name : string_;
      [@ocaml.doc
        "The name of a specific DB parameter group to return details for.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If supplied, must match the name of an existing DBParameterGroup.}}"]
}
[@@ocaml.doc ""]

type nonrec db_parameter_group_details = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by {!type-max_records}."]
  parameters : parameters_list option; [@ocaml.doc "A list of {!type-parameter} values."]
}
[@@ocaml.doc "Contains the result of a successful invocation of the [DescribeDBParameters] action."]

type nonrec describe_db_parameter_groups_message = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous [DescribeDBParameterGroups] request. \
         If this parameter is specified, the response includes only records beyond the marker, up \
         to the value specified by {!type-describe_db_parameter_groups_message.max_records}."]
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_db_parameter_groups_message.max_records} value, a pagination \
         token called a marker is included in the response so that you can retrieve the remaining \
         results.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100."]
  filters : filter_list option; [@ocaml.doc "This parameter isn't currently supported."]
  db_parameter_group_name : string_ option;
      [@ocaml.doc
        "The name of a specific DB parameter group to return details for.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If supplied, must match the name of an existing DBClusterParameterGroup.}}"]
}
[@@ocaml.doc ""]

type nonrec db_parameter_group = {
  db_parameter_group_arn : string_ option;
      [@ocaml.doc "The Amazon Resource Name (ARN) for the DB parameter group."]
  description : string_ option;
      [@ocaml.doc "Provides the customer-specified description for this DB parameter group."]
  db_parameter_group_family : string_ option;
      [@ocaml.doc
        "The name of the DB parameter group family that this DB parameter group is compatible with."]
  db_parameter_group_name : string_ option; [@ocaml.doc "The name of the DB parameter group."]
}
[@@ocaml.doc
  "Contains the details of an Amazon RDS DB parameter group.\n\n\
  \ This data type is used as a response element in the [DescribeDBParameterGroups] action."]

type nonrec db_parameter_group_list = db_parameter_group list [@@ocaml.doc ""]

type nonrec db_parameter_groups_message = {
  db_parameter_groups : db_parameter_group_list option;
      [@ocaml.doc "A list of {!type-db_parameter_group} instances."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by {!type-max_records}."]
}
[@@ocaml.doc
  "Contains the result of a successful invocation of the [DescribeDBParameterGroups] action."]

type nonrec db_major_engine_version = {
  supported_engine_lifecycles : supported_engine_lifecycle_list option;
      [@ocaml.doc
        "A list of the lifecycles supported by this engine for the [DescribeDBMajorEngineVersions] \
         operation."]
  major_engine_version : string_ option;
      [@ocaml.doc "The major version number of the database engine."]
  engine : string_ option; [@ocaml.doc "The name of the database engine."]
}
[@@ocaml.doc
  "This data type is used as a response element in the operation [DescribeDBMajorEngineVersions]."]

type nonrec db_major_engine_versions_list = db_major_engine_version list [@@ocaml.doc ""]

type nonrec describe_db_major_engine_versions_response = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by {!type-max_records}."]
  db_major_engine_versions : db_major_engine_versions_list option;
      [@ocaml.doc "A list of {!type-db_major_engine_version} elements."]
}
[@@ocaml.doc ""]

type nonrec describe_db_major_engine_versions_request = {
  max_records : max_records option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more than the \
         {!type-describe_db_major_engine_versions_request.max_records} value is available, a \
         pagination token called a marker is included in the response so you can retrieve the \
         remaining results.\n\n\
        \ Default: 100"]
  marker : marker option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by {!type-describe_db_major_engine_versions_request.max_records}."]
  major_engine_version : major_engine_version option;
      [@ocaml.doc
        "A specific database major engine version to return details for.\n\n Example: [8.4]"]
  engine : engine option;
      [@ocaml.doc
        "The database engine to return major version details for.\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- [aurora-mysql]} {- [aurora-postgresql]} {- [custom-sqlserver-ee]} {- \
         [custom-sqlserver-se]} {- [custom-sqlserver-web]} {- [db2-ae]} {- [db2-ce]} {- [db2-se]} \
         {- [mariadb]} {- [mysql]} {- [oracle-ee]} {- [oracle-ee-cdb]} {- [oracle-se2]} {- \
         [oracle-se2-cdb]} {- [postgres]} {- [sqlserver-ee]} {- [sqlserver-se]} {- [sqlserver-ex]} \
         {- [sqlserver-web]}}"]
}
[@@ocaml.doc ""]

type nonrec describe_db_log_files_details = {
  size : long option;
      [@ocaml.doc "The size, in bytes, of the log file for the specified DB instance."]
  last_written : long option; [@ocaml.doc "A POSIX timestamp when the last log entry was written."]
  log_file_name : string_ option;
      [@ocaml.doc "The name of the log file for the specified DB instance."]
}
[@@ocaml.doc "This data type is used as a response element to [DescribeDBLogFiles]."]

type nonrec describe_db_log_files_list = describe_db_log_files_details list [@@ocaml.doc ""]

type nonrec describe_db_log_files_response = {
  marker : string_ option;
      [@ocaml.doc
        "A pagination token that can be used in a later \
         {!type-describe_db_log_files_response.describe_db_log_files} request."]
  describe_db_log_files : describe_db_log_files_list option;
      [@ocaml.doc "The DB log files returned."]
}
[@@ocaml.doc
  "The response from a call to {!type-describe_db_log_files_response.describe_db_log_files}."]

type nonrec describe_db_log_files_message = {
  marker : string_ option;
      [@ocaml.doc
        "The pagination token provided in the previous request. If this parameter is specified the \
         response includes only records beyond the marker, up to MaxRecords."]
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified MaxRecords value, a pagination token called a marker is included in the \
         response so you can retrieve the remaining results."]
  filters : filter_list option; [@ocaml.doc "This parameter isn't currently supported."]
  file_size : long option;
      [@ocaml.doc "Filters the available log files for files larger than the specified size."]
  file_last_written : long option;
      [@ocaml.doc
        "Filters the available log files for files written since the specified date, in POSIX \
         timestamp format with milliseconds."]
  filename_contains : string_ option;
      [@ocaml.doc
        "Filters the available log files for log file names that contain the specified string."]
  db_instance_identifier : string_;
      [@ocaml.doc
        "The customer-assigned name of the DB instance that contains the log files you want to \
         list.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match the identifier of an existing DBInstance.}}"]
}
[@@ocaml.doc ""]

type nonrec describe_db_instances_message = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous [DescribeDBInstances] request. If \
         this parameter is specified, the response includes only records beyond the marker, up to \
         the value specified by {!type-describe_db_instances_message.max_records}."]
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_db_instances_message.max_records} value, a pagination token \
         called a marker is included in the response so that you can retrieve the remaining \
         results.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100."]
  filters : filter_list option;
      [@ocaml.doc
        "A filter that specifies one or more DB instances to describe.\n\n\
        \ Supported Filters:\n\n\
        \ \n\
         {ul {- [db-cluster-id] - Accepts DB cluster identifiers and DB cluster Amazon Resource \
         Names (ARNs). The results list only includes information about the DB instances \
         associated with the DB clusters identified by these ARNs.} {- [db-instance-id] - Accepts \
         DB instance identifiers and DB instance Amazon Resource Names (ARNs). The results list \
         only includes information about the DB instances identified by these ARNs.} {- \
         [dbi-resource-id] - Accepts DB instance resource identifiers. The results list only \
         includes information about the DB instances identified by these DB instance resource \
         identifiers.} {- [domain] - Accepts Active Directory directory IDs. The results list only \
         includes information about the DB instances associated with these domains.} {- [engine] - \
         Accepts engine names. The results list only includes information about the DB instances \
         for these engines.}}"]
  db_instance_identifier : string_ option;
      [@ocaml.doc
        "The user-supplied instance identifier or the Amazon Resource Name (ARN) of the DB \
         instance. If this parameter is specified, information from only the specific DB instance \
         is returned. This parameter isn't case-sensitive.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If supplied, must match the identifier of an existing DB instance.}}"]
}
[@@ocaml.doc ""]

type nonrec db_instance_list = db_instance list [@@ocaml.doc ""]

type nonrec db_instance_message = {
  db_instances : db_instance_list option; [@ocaml.doc "A list of {!type-db_instance} instances."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by {!type-max_records} ."]
}
[@@ocaml.doc "Contains the result of a successful invocation of the [DescribeDBInstances] action."]

type nonrec describe_db_instance_automated_backups_message = {
  db_instance_automated_backups_arn : string_ option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the replicated automated backups, for example, \
         [arn:aws:rds:us-east-1:123456789012:auto-backup:ab-L2IJCEXJP7XQ7HOJ4SIEXAMPLE].\n\n\
        \ This setting doesn't apply to RDS Custom."]
  marker : string_ option;
      [@ocaml.doc
        "The pagination token provided in the previous request. If this parameter is specified the \
         response includes only records beyond the marker, up to \
         {!type-describe_db_instance_automated_backups_message.max_records}."]
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_db_instance_automated_backups_message.max_records} value, a \
         pagination token called a marker is included in the response so that you can retrieve the \
         remaining results."]
  filters : filter_list option;
      [@ocaml.doc
        "A filter that specifies which resources to return based on status.\n\n\
        \ Supported filters are the following:\n\n\
        \ \n\
         {ul {- [status] \n\n\
        \ \n\
         {ul {- [active] - Automated backups for current instances.} {- [creating] - Automated \
         backups that are waiting for the first automated snapshot to be available.} {- [retained] \
         - Automated backups for deleted instances and after backup replication is stopped.}}} {- \
         [db-instance-id] - Accepts DB instance identifiers and Amazon Resource Names (ARNs). The \
         results list includes only information about the DB instance automated backups identified \
         by these ARNs.} {- [dbi-resource-id] - Accepts DB resource identifiers and Amazon \
         Resource Names (ARNs). The results list includes only information about the DB instance \
         resources identified by these ARNs.}}\n\
        \ Returns all resources by default. The status for each resource is specified in the \
         response."]
  db_instance_identifier : string_ option;
      [@ocaml.doc
        "(Optional) The user-supplied instance identifier. If this parameter is specified, it must \
         match the identifier of an existing DB instance. It returns information from the specific \
         DB instance's automated backup. This parameter isn't case-sensitive."]
  dbi_resource_id : string_ option;
      [@ocaml.doc
        "The resource ID of the DB instance that is the source of the automated backup. This \
         parameter isn't case-sensitive."]
}
[@@ocaml.doc "Parameter input for DescribeDBInstanceAutomatedBackups."]

type nonrec db_instance_automated_backup_list = db_instance_automated_backup list [@@ocaml.doc ""]

type nonrec db_instance_automated_backup_message = {
  db_instance_automated_backups : db_instance_automated_backup_list option;
      [@ocaml.doc "A list of {!type-db_instance_automated_backup} instances."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by {!type-max_records}."]
}
[@@ocaml.doc
  "Contains the result of a successful invocation of the [DescribeDBInstanceAutomatedBackups] \
   action."]

type nonrec describe_db_engine_versions_message = {
  include_all : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to also list the engine versions that aren't available. The default is \
         to list only available engine versions."]
  list_supported_timezones : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to list the supported time zones for each engine version.\n\n\
        \ If this parameter is enabled and the requested engine supports the [TimeZone] parameter \
         for [CreateDBInstance], the response includes a list of supported time zones for each \
         engine version.\n\n\
        \ For RDS Custom, the default is not to list supported time zones. If you enable this \
         parameter, RDS Custom returns no results."]
  list_supported_character_sets : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to list the supported character sets for each engine version.\n\n\
        \ If this parameter is enabled and the requested engine supports the [CharacterSetName] \
         parameter for [CreateDBInstance], the response includes a list of supported character \
         sets for each engine version.\n\n\
        \ For RDS Custom, the default is not to list supported character sets. If you enable this \
         parameter, RDS Custom returns no results."]
  default_only : boolean_ option;
      [@ocaml.doc
        "Specifies whether to return only the default version of the specified engine or the \
         engine and major version combination."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by {!type-describe_db_engine_versions_message.max_records}."]
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more than the \
         {!type-describe_db_engine_versions_message.max_records} value is available, a pagination \
         token called a marker is included in the response so you can retrieve the remaining \
         results.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100."]
  filters : filter_list option;
      [@ocaml.doc
        "A filter that specifies one or more DB engine versions to describe.\n\n\
        \ Supported filters:\n\n\
        \ \n\
         {ul {- [db-parameter-group-family] - Accepts parameter groups family names. The results \
         list only includes information about the DB engine versions for these parameter group \
         families.} {- [engine] - Accepts engine names. The results list only includes information \
         about the DB engine versions for these engines.} {- [engine-mode] - Accepts DB engine \
         modes. The results list only includes information about the DB engine versions for these \
         engine modes. Valid DB engine modes are the following:\n\n\
        \ \n\
         {ul {- [global]} {- [multimaster]} {- [parallelquery]} {- [provisioned]} {- \
         [serverless]}}} {- [engine-version] - Accepts engine versions. The results list only \
         includes information about the DB engine versions for these engine versions.} {- [status] \
         - Accepts engine version statuses. The results list only includes information about the \
         DB engine versions for these statuses. Valid statuses are the following:\n\n\
        \ \n\
         {ul {- [available]} {- [deprecated]}}}}"]
  db_parameter_group_family : string_ option;
      [@ocaml.doc
        "The name of a specific DB parameter group family to return details for.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If supplied, must match an existing DB parameter group family.}}"]
  engine_version : string_ option;
      [@ocaml.doc "A specific database engine version to return details for.\n\n Example: [5.1.49]"]
  engine : string_ option;
      [@ocaml.doc
        "The database engine to return version details for.\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- [aurora-mysql]} {- [aurora-postgresql]} {- [custom-oracle-ee]} {- \
         [custom-oracle-ee-cdb]} {- [custom-oracle-se2]} {- [custom-oracle-se2-cdb]} {- [db2-ae]} \
         {- [db2-ce]} {- [db2-se]} {- [mariadb]} {- [mysql]} {- [oracle-ee]} {- [oracle-ee-cdb]} \
         {- [oracle-se2]} {- [oracle-se2-cdb]} {- [postgres]} {- [sqlserver-ee]} {- \
         [sqlserver-se]} {- [sqlserver-ex]} {- [sqlserver-web]} {- [sqlserver-dev-ee]}}"]
}
[@@ocaml.doc ""]

type nonrec db_engine_version_list = db_engine_version list [@@ocaml.doc ""]

type nonrec db_engine_version_message = {
  db_engine_versions : db_engine_version_list option;
      [@ocaml.doc "A list of {!type-db_engine_version} elements."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by {!type-max_records}."]
}
[@@ocaml.doc
  "Contains the result of a successful invocation of the [DescribeDBEngineVersions] action."]

type nonrec describe_db_clusters_message = {
  include_shared : boolean_ option;
      [@ocaml.doc
        "Specifies whether the output includes information about clusters shared from other Amazon \
         Web Services accounts."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous [DescribeDBClusters] request. If this \
         parameter is specified, the response includes only records beyond the marker, up to the \
         value specified by {!type-describe_db_clusters_message.max_records}."]
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_db_clusters_message.max_records} value, a pagination token \
         called a marker is included in the response so you can retrieve the remaining results.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100"]
  filters : filter_list option;
      [@ocaml.doc
        "A filter that specifies one or more DB clusters to describe.\n\n\
        \ Supported Filters:\n\n\
        \ \n\
         {ul {- [clone-group-id] - Accepts clone group identifiers. The results list only includes \
         information about the DB clusters associated with these clone groups.} {- [db-cluster-id] \
         - Accepts DB cluster identifiers and DB cluster Amazon Resource Names (ARNs). The results \
         list only includes information about the DB clusters identified by these ARNs.} {- \
         [db-cluster-resource-id] - Accepts DB cluster resource identifiers. The results list will \
         only include information about the DB clusters identified by these DB cluster resource \
         identifiers.} {- [domain] - Accepts Active Directory directory IDs. The results list only \
         includes information about the DB clusters associated with these domains.} {- [engine] - \
         Accepts engine names. The results list only includes information about the DB clusters \
         for these engines.}}"]
  db_cluster_identifier : string_ option;
      [@ocaml.doc
        "The user-supplied DB cluster identifier or the Amazon Resource Name (ARN) of the DB \
         cluster. If this parameter is specified, information for only the specific DB cluster is \
         returned. This parameter isn't case-sensitive.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If supplied, must match an existing DB cluster identifier.}}"]
}
[@@ocaml.doc ""]

type nonrec db_cluster_list = db_cluster list [@@ocaml.doc ""]

type nonrec db_cluster_message = {
  db_clusters : db_cluster_list option; [@ocaml.doc "Contains a list of DB clusters for the user."]
  marker : string_ option;
      [@ocaml.doc "A pagination token that can be used in a later [DescribeDBClusters] request."]
}
[@@ocaml.doc "Contains the result of a successful invocation of the [DescribeDBClusters] action."]

type nonrec describe_db_cluster_snapshots_message = {
  db_cluster_resource_id : string_ option;
      [@ocaml.doc "A specific DB cluster resource ID to describe."]
  include_public : boolean_ option;
      [@ocaml.doc
        "Specifies whether to include manual DB cluster snapshots that are public and can be \
         copied or restored by any Amazon Web Services account. By default, the public snapshots \
         are not included.\n\n\
        \ You can share a manual DB cluster snapshot as public by using the \
         [ModifyDBClusterSnapshotAttribute] API action."]
  include_shared : boolean_ option;
      [@ocaml.doc
        "Specifies whether to include shared manual DB cluster snapshots from other Amazon Web \
         Services accounts that this Amazon Web Services account has been given permission to copy \
         or restore. By default, these snapshots are not included.\n\n\
        \ You can give an Amazon Web Services account permission to restore a manual DB cluster \
         snapshot from another Amazon Web Services account by the \
         [ModifyDBClusterSnapshotAttribute] API action."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous [DescribeDBClusterSnapshots] request. \
         If this parameter is specified, the response includes only records beyond the marker, up \
         to the value specified by {!type-describe_db_cluster_snapshots_message.max_records}."]
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_db_cluster_snapshots_message.max_records} value, a pagination \
         token called a marker is included in the response so you can retrieve the remaining \
         results.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100."]
  filters : filter_list option;
      [@ocaml.doc
        "A filter that specifies one or more DB cluster snapshots to describe.\n\n\
        \ Supported filters:\n\n\
        \ \n\
         {ul {- [db-cluster-id] - Accepts DB cluster identifiers and DB cluster Amazon Resource \
         Names (ARNs).} {- [db-cluster-snapshot-id] - Accepts DB cluster snapshot identifiers.} {- \
         [snapshot-type] - Accepts types of DB cluster snapshots.} {- [engine] - Accepts names of \
         database engines.}}"]
  snapshot_type : string_ option;
      [@ocaml.doc
        "The type of DB cluster snapshots to be returned. You can specify one of the following \
         values:\n\n\
        \ \n\
         {ul {- [automated] - Return all DB cluster snapshots that have been automatically taken \
         by Amazon RDS for my Amazon Web Services account.} {- [manual] - Return all DB cluster \
         snapshots that have been taken by my Amazon Web Services account.} {- [shared] - Return \
         all manual DB cluster snapshots that have been shared to my Amazon Web Services account.} \
         {- [public] - Return all DB cluster snapshots that have been marked as public.}}\n\
        \ If you don't specify a {!type-describe_db_cluster_snapshots_message.snapshot_type} \
         value, then both automated and manual DB cluster snapshots are returned. You can include \
         shared DB cluster snapshots with these results by enabling the \
         {!type-describe_db_cluster_snapshots_message.include_shared} parameter. You can include \
         public DB cluster snapshots with these results by enabling the \
         {!type-describe_db_cluster_snapshots_message.include_public} parameter.\n\n\
        \ The {!type-describe_db_cluster_snapshots_message.include_shared} and \
         {!type-describe_db_cluster_snapshots_message.include_public} parameters don't apply for \
         {!type-describe_db_cluster_snapshots_message.snapshot_type} values of [manual] or \
         [automated]. The {!type-describe_db_cluster_snapshots_message.include_public} parameter \
         doesn't apply when {!type-describe_db_cluster_snapshots_message.snapshot_type} is set to \
         [shared]. The {!type-describe_db_cluster_snapshots_message.include_shared} parameter \
         doesn't apply when {!type-describe_db_cluster_snapshots_message.snapshot_type} is set to \
         [public]."]
  db_cluster_snapshot_identifier : string_ option;
      [@ocaml.doc
        "A specific DB cluster snapshot identifier to describe. This parameter can't be used in \
         conjunction with the {!type-describe_db_cluster_snapshots_message.db_cluster_identifier} \
         parameter. This value is stored as a lowercase string.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If supplied, must match the identifier of an existing DBClusterSnapshot.} {- If \
         this identifier is for an automated snapshot, the \
         {!type-describe_db_cluster_snapshots_message.snapshot_type} parameter must also be \
         specified.}}"]
  db_cluster_identifier : string_ option;
      [@ocaml.doc
        "The ID of the DB cluster to retrieve the list of DB cluster snapshots for. This parameter \
         can't be used in conjunction with the \
         {!type-describe_db_cluster_snapshots_message.db_cluster_snapshot_identifier} parameter. \
         This parameter isn't case-sensitive.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If supplied, must match the identifier of an existing DBCluster.}}"]
}
[@@ocaml.doc ""]

type nonrec db_cluster_snapshot = {
  db_system_id : string_ option; [@ocaml.doc "Reserved for future use."]
  db_cluster_resource_id : string_ option;
      [@ocaml.doc
        "The resource ID of the DB cluster that this DB cluster snapshot was created from."]
  storage_throughput : integer_optional option;
      [@ocaml.doc
        "The storage throughput for the DB cluster snapshot. The throughput is automatically set \
         based on the IOPS that you provision, and is not configurable.\n\n\
        \ This setting is only for non-Aurora Multi-AZ DB clusters."]
  storage_type : string_ option;
      [@ocaml.doc
        "The storage type associated with the DB cluster snapshot.\n\n\
        \ This setting is only for Aurora DB clusters."]
  tag_list : tag_list option; [@ocaml.doc ""]
  iam_database_authentication_enabled : boolean_ option;
      [@ocaml.doc
        "Indicates whether mapping of Amazon Web Services Identity and Access Management (IAM) \
         accounts to database accounts is enabled."]
  source_db_cluster_snapshot_arn : string_ option;
      [@ocaml.doc
        "If the DB cluster snapshot was copied from a source DB cluster snapshot, the Amazon \
         Resource Name (ARN) for the source DB cluster snapshot, otherwise, a null value."]
  db_cluster_snapshot_arn : string_ option;
      [@ocaml.doc "The Amazon Resource Name (ARN) for the DB cluster snapshot."]
  kms_key_id : string_ option;
      [@ocaml.doc
        "If {!type-db_cluster_snapshot.storage_encrypted} is true, the Amazon Web Services KMS key \
         identifier for the encrypted DB cluster snapshot.\n\n\
        \ The Amazon Web Services KMS key identifier is the key ARN, key ID, alias ARN, or alias \
         name for the KMS key."]
  preferred_backup_window : string_ option;
      [@ocaml.doc
        "The daily time range during which automated backups are created if automated backups are \
         enabled, as determined by the {!type-db_cluster_snapshot.backup_retention_period}."]
  backup_retention_period : integer_optional option;
      [@ocaml.doc "The number of days for which automatic DB snapshots are retained."]
  storage_encryption_type : storage_encryption_type option;
      [@ocaml.doc
        "The type of encryption used to protect data at rest in the DB cluster snapshot. Possible \
         values:\n\n\
        \ \n\
         {ul {- [none] - The DB cluster snapshot is not encrypted.} {- [sse-rds] - The DB cluster \
         snapshot is encrypted using an Amazon Web Services owned KMS key.} {- [sse-kms] - The DB \
         cluster snapshot is encrypted using a customer managed KMS key or Amazon Web Services \
         managed KMS key.}}"]
  storage_encrypted : boolean_ option;
      [@ocaml.doc "Indicates whether the DB cluster snapshot is encrypted."]
  percent_progress : integer option;
      [@ocaml.doc "The percentage of the estimated data that has been transferred."]
  snapshot_type : string_ option; [@ocaml.doc "The type of the DB cluster snapshot."]
  license_model : string_ option;
      [@ocaml.doc "The license model information for this DB cluster snapshot."]
  engine_version : string_ option;
      [@ocaml.doc "The version of the database engine for this DB cluster snapshot."]
  master_username : string_ option; [@ocaml.doc "The master username for this DB cluster snapshot."]
  cluster_create_time : t_stamp option;
      [@ocaml.doc "The time when the DB cluster was created, in Universal Coordinated Time (UTC)."]
  vpc_id : string_ option; [@ocaml.doc "The VPC ID associated with the DB cluster snapshot."]
  port : integer option;
      [@ocaml.doc "The port that the DB cluster was listening on at the time of the snapshot."]
  status : string_ option;
      [@ocaml.doc
        "The status of this DB cluster snapshot. Valid statuses are the following:\n\n\
        \ \n\
         {ul {- [available]} {- [copying]} {- [creating]}}"]
  allocated_storage : integer option;
      [@ocaml.doc "The allocated storage size of the DB cluster snapshot in gibibytes (GiB)."]
  engine_mode : string_ option;
      [@ocaml.doc "The engine mode of the database engine for this DB cluster snapshot."]
  engine : string_ option;
      [@ocaml.doc "The name of the database engine for this DB cluster snapshot."]
  snapshot_create_time : t_stamp option;
      [@ocaml.doc "The time when the snapshot was taken, in Universal Coordinated Time (UTC)."]
  db_cluster_identifier : string_ option;
      [@ocaml.doc
        "The DB cluster identifier of the DB cluster that this DB cluster snapshot was created \
         from."]
  db_cluster_snapshot_identifier : string_ option;
      [@ocaml.doc "The identifier for the DB cluster snapshot."]
  availability_zones : availability_zones option;
      [@ocaml.doc
        "The list of Availability Zones (AZs) where instances in the DB cluster snapshot can be \
         restored."]
}
[@@ocaml.doc
  "Contains the details for an Amazon RDS DB cluster snapshot\n\n\
  \ This data type is used as a response element in the [DescribeDBClusterSnapshots] action."]

type nonrec db_cluster_snapshot_list = db_cluster_snapshot list [@@ocaml.doc ""]

type nonrec db_cluster_snapshot_message = {
  db_cluster_snapshots : db_cluster_snapshot_list option;
      [@ocaml.doc "Provides a list of DB cluster snapshots for the user."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous [DescribeDBClusterSnapshots] request. \
         If this parameter is specified, the response includes only records beyond the marker, up \
         to the value specified by {!type-max_records}."]
}
[@@ocaml.doc
  "Provides a list of DB cluster snapshots for the user as the result of a call to the \
   [DescribeDBClusterSnapshots] action."]

type nonrec describe_db_cluster_snapshot_attributes_result = {
  db_cluster_snapshot_attributes_result : db_cluster_snapshot_attributes_result option;
      [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec describe_db_cluster_snapshot_attributes_message = {
  db_cluster_snapshot_identifier : string_;
      [@ocaml.doc "The identifier for the DB cluster snapshot to describe the attributes for."]
}
[@@ocaml.doc ""]

type nonrec describe_db_cluster_parameters_message = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous [DescribeDBClusterParameters] \
         request. If this parameter is specified, the response includes only records beyond the \
         marker, up to the value specified by \
         {!type-describe_db_cluster_parameters_message.max_records}."]
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_db_cluster_parameters_message.max_records} value, a pagination \
         token called a marker is included in the response so you can retrieve the remaining \
         results.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100."]
  filters : filter_list option;
      [@ocaml.doc
        "A filter that specifies one or more DB cluster parameters to describe.\n\n\
        \ The only supported filter is [parameter-name]. The results list only includes \
         information about the DB cluster parameters with these names."]
  source : string_ option;
      [@ocaml.doc
        "A specific source to return parameters for.\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- [engine-default]} {- [system]} {- [user]}}"]
  db_cluster_parameter_group_name : string_;
      [@ocaml.doc
        "The name of a specific DB cluster parameter group to return parameter details for.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If supplied, must match the name of an existing DBClusterParameterGroup.}}"]
}
[@@ocaml.doc ""]

type nonrec db_cluster_parameter_group_details = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous [DescribeDBClusterParameters] \
         request. If this parameter is specified, the response includes only records beyond the \
         marker, up to the value specified by {!type-max_records}."]
  parameters : parameters_list option;
      [@ocaml.doc "Provides a list of parameters for the DB cluster parameter group."]
}
[@@ocaml.doc
  "Provides details about a DB cluster parameter group including the parameters in the DB cluster \
   parameter group."]

type nonrec describe_db_cluster_parameter_groups_message = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous [DescribeDBClusterParameterGroups] \
         request. If this parameter is specified, the response includes only records beyond the \
         marker, up to the value specified by \
         {!type-describe_db_cluster_parameter_groups_message.max_records}."]
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_db_cluster_parameter_groups_message.max_records} value, a \
         pagination token called a marker is included in the response so you can retrieve the \
         remaining results.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100."]
  filters : filter_list option; [@ocaml.doc "This parameter isn't currently supported."]
  db_cluster_parameter_group_name : string_ option;
      [@ocaml.doc
        "The name of a specific DB cluster parameter group to return details for.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If supplied, must match the name of an existing DBClusterParameterGroup.}}"]
}
[@@ocaml.doc ""]

type nonrec db_cluster_parameter_group = {
  db_cluster_parameter_group_arn : string_ option;
      [@ocaml.doc "The Amazon Resource Name (ARN) for the DB cluster parameter group."]
  description : string_ option;
      [@ocaml.doc
        "Provides the customer-specified description for this DB cluster parameter group."]
  db_parameter_group_family : string_ option;
      [@ocaml.doc
        "The name of the DB parameter group family that this DB cluster parameter group is \
         compatible with."]
  db_cluster_parameter_group_name : string_ option;
      [@ocaml.doc "The name of the DB cluster parameter group."]
}
[@@ocaml.doc
  "Contains the details of an Amazon RDS DB cluster parameter group.\n\n\
  \ This data type is used as a response element in the [DescribeDBClusterParameterGroups] action."]

type nonrec db_cluster_parameter_group_list = db_cluster_parameter_group list [@@ocaml.doc ""]

type nonrec db_cluster_parameter_groups_message = {
  db_cluster_parameter_groups : db_cluster_parameter_group_list option;
      [@ocaml.doc "A list of DB cluster parameter groups."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous [DescribeDBClusterParameterGroups] \
         request. If this parameter is specified, the response includes only records beyond the \
         marker, up to the value specified by {!type-max_records}."]
}
[@@ocaml.doc ""]

type nonrec describe_db_cluster_endpoints_message = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous [DescribeDBClusterEndpoints] request. \
         If this parameter is specified, the response includes only records beyond the marker, up \
         to the value specified by {!type-describe_db_cluster_endpoints_message.max_records}."]
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_db_cluster_endpoints_message.max_records} value, a pagination \
         token called a marker is included in the response so you can retrieve the remaining \
         results.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100."]
  filters : filter_list option;
      [@ocaml.doc
        "A set of name-value pairs that define which endpoints to include in the output. The \
         filters are specified as name-value pairs, in the format \
         [Name=endpoint_type,Values=endpoint_type1,endpoint_type2,...]. [Name] can be one of: \
         [db-cluster-endpoint-type], [db-cluster-endpoint-custom-type], [db-cluster-endpoint-id], \
         [db-cluster-endpoint-status]. [Values] for the [ db-cluster-endpoint-type] filter can be \
         one or more of: [reader], [writer], [custom]. [Values] for the \
         [db-cluster-endpoint-custom-type] filter can be one or more of: [reader], [any]. [Values] \
         for the [db-cluster-endpoint-status] filter can be one or more of: [available], \
         [creating], [deleting], [inactive], [modifying]."]
  db_cluster_endpoint_identifier : string_ option;
      [@ocaml.doc
        "The identifier of the endpoint to describe. This parameter is stored as a lowercase \
         string."]
  db_cluster_identifier : string_ option;
      [@ocaml.doc
        "The DB cluster identifier of the DB cluster associated with the endpoint. This parameter \
         is stored as a lowercase string."]
}
[@@ocaml.doc ""]

type nonrec db_cluster_endpoint_list = db_cluster_endpoint list [@@ocaml.doc ""]

type nonrec db_cluster_endpoint_message = {
  db_cluster_endpoints : db_cluster_endpoint_list option;
      [@ocaml.doc
        "Contains the details of the endpoints associated with the cluster and matching any filter \
         conditions."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous [DescribeDBClusterEndpoints] request. \
         If this parameter is specified, the response includes only records beyond the marker, up \
         to the value specified by {!type-max_records}."]
}
[@@ocaml.doc ""]

type nonrec describe_db_cluster_backtracks_message = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous [DescribeDBClusterBacktracks] \
         request. If this parameter is specified, the response includes only records beyond the \
         marker, up to the value specified by \
         {!type-describe_db_cluster_backtracks_message.max_records}."]
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_db_cluster_backtracks_message.max_records} value, a pagination \
         token called a marker is included in the response so you can retrieve the remaining \
         results.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100."]
  filters : filter_list option;
      [@ocaml.doc
        "A filter that specifies one or more DB clusters to describe. Supported filters include \
         the following:\n\n\
        \ \n\
         {ul {- [db-cluster-backtrack-id] - Accepts backtrack identifiers. The results list \
         includes information about only the backtracks identified by these identifiers.} {- \
         [db-cluster-backtrack-status] - Accepts any of the following backtrack status values:\n\n\
        \ \n\
         {ul {- [applying]} {- [completed]} {- [failed]} {- [pending]}}\n\
        \ The results list includes information about only the backtracks identified by these \
         values.}}"]
  backtrack_identifier : string_ option;
      [@ocaml.doc
        "If specified, this value is the backtrack identifier of the backtrack to be described.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must contain a valid universally unique identifier (UUID). For more information \
         about UUIDs, see {{: https://en.wikipedia.org/wiki/Universally_unique_identifier \
         }Universally unique identifier}.}}\n\
        \ Example: [123e4567-e89b-12d3-a456-426655440000]"]
  db_cluster_identifier : string_;
      [@ocaml.doc
        "The DB cluster identifier of the DB cluster to be described. This parameter is stored as \
         a lowercase string.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must contain from 1 to 63 alphanumeric characters or hyphens.} {- First character \
         must be a letter.} {- Can't end with a hyphen or contain two consecutive hyphens.}}\n\
        \ Example: [my-cluster1]"]
}
[@@ocaml.doc ""]

type nonrec db_cluster_backtrack_not_found_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "[BacktrackIdentifier] doesn't refer to an existing backtrack."]

type nonrec db_cluster_backtrack = {
  status : string_ option;
      [@ocaml.doc
        "The status of the backtrack. This property returns one of the following values:\n\n\
        \ \n\
         {ul {- [applying] - The backtrack is currently being applied to or rolled back from the \
         DB cluster.} {- [completed] - The backtrack has successfully been applied to or rolled \
         back from the DB cluster.} {- [failed] - An error occurred while the backtrack was \
         applied to or rolled back from the DB cluster.} {- [pending] - The backtrack is currently \
         pending application to or rollback from the DB cluster.}}"]
  backtrack_request_creation_time : t_stamp option;
      [@ocaml.doc "The timestamp of the time at which the backtrack was requested."]
  backtracked_from : t_stamp option;
      [@ocaml.doc "The timestamp of the time from which the DB cluster was backtracked."]
  backtrack_to : t_stamp option;
      [@ocaml.doc "The timestamp of the time to which the DB cluster was backtracked."]
  backtrack_identifier : string_ option; [@ocaml.doc "Contains the backtrack identifier."]
  db_cluster_identifier : string_ option;
      [@ocaml.doc
        "Contains a user-supplied DB cluster identifier. This identifier is the unique key that \
         identifies a DB cluster."]
}
[@@ocaml.doc
  "This data type is used as a response element in the [DescribeDBClusterBacktracks] action."]

type nonrec db_cluster_backtrack_list = db_cluster_backtrack list [@@ocaml.doc ""]

type nonrec db_cluster_backtrack_message = {
  db_cluster_backtracks : db_cluster_backtrack_list option;
      [@ocaml.doc "Contains a list of backtracks for the user."]
  marker : string_ option;
      [@ocaml.doc
        "A pagination token that can be used in a later [DescribeDBClusterBacktracks] request."]
}
[@@ocaml.doc
  "Contains the result of a successful invocation of the [DescribeDBClusterBacktracks] action."]

type nonrec describe_db_cluster_automated_backups_message = {
  marker : string_ option;
      [@ocaml.doc
        "The pagination token provided in the previous request. If this parameter is specified the \
         response includes only records beyond the marker, up to \
         {!type-describe_db_cluster_automated_backups_message.max_records}."]
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_db_cluster_automated_backups_message.max_records} value, a \
         pagination token called a marker is included in the response so that you can retrieve the \
         remaining results."]
  filters : filter_list option;
      [@ocaml.doc
        "A filter that specifies which resources to return based on status.\n\n\
        \ Supported filters are the following:\n\n\
        \ \n\
         {ul {- [status] \n\n\
        \ \n\
         {ul {- [retained] - Automated backups for deleted clusters and after backup replication \
         is stopped.}}} {- [db-cluster-id] - Accepts DB cluster identifiers and Amazon Resource \
         Names (ARNs). The results list includes only information about the DB cluster automated \
         backups identified by these ARNs.} {- [db-cluster-resource-id] - Accepts DB resource \
         identifiers and Amazon Resource Names (ARNs). The results list includes only information \
         about the DB cluster resources identified by these ARNs.}}\n\
        \ Returns all resources by default. The status for each resource is specified in the \
         response."]
  db_cluster_identifier : string_ option;
      [@ocaml.doc
        "(Optional) The user-supplied DB cluster identifier. If this parameter is specified, it \
         must match the identifier of an existing DB cluster. It returns information from the \
         specific DB cluster's automated backup. This parameter isn't case-sensitive."]
  db_cluster_resource_id : string_ option;
      [@ocaml.doc
        "The resource ID of the DB cluster that is the source of the automated backup. This \
         parameter isn't case-sensitive."]
}
[@@ocaml.doc ""]

type nonrec db_cluster_automated_backup = {
  tag_list : tag_list option; [@ocaml.doc ""]
  aws_backup_recovery_point_arn : string_ option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the recovery point in Amazon Web Services Backup."]
  storage_throughput : integer_optional option;
      [@ocaml.doc
        "The storage throughput for the automated backup. The throughput is automatically set \
         based on the IOPS that you provision, and is not configurable.\n\n\
        \ This setting is only for non-Aurora Multi-AZ DB clusters."]
  iops : integer_optional option;
      [@ocaml.doc
        "The IOPS (I/O operations per second) value for the automated backup.\n\n\
        \ This setting is only for non-Aurora Multi-AZ DB clusters."]
  storage_type : string_ option;
      [@ocaml.doc
        "The storage type associated with the DB cluster.\n\n\
        \ This setting is only for non-Aurora Multi-AZ DB clusters."]
  kms_key_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services KMS key ID for an automated backup.\n\n\
        \ The Amazon Web Services KMS key identifier is the key ARN, key ID, alias ARN, or alias \
         name for the KMS key."]
  port : integer option;
      [@ocaml.doc
        "The port number that the automated backup used for connections.\n\n\
        \ Default: Inherits from the source DB cluster\n\n\
        \ Valid Values: [1150-65535]"]
  availability_zones : availability_zones option;
      [@ocaml.doc
        "The Availability Zones where instances in the DB cluster can be created. For information \
         on Amazon Web Services Regions and Availability Zones, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/Concepts.RegionsAndAvailabilityZones.html \
         }Regions and Availability Zones}."]
  engine_mode : string_ option;
      [@ocaml.doc "The engine mode of the database engine for the automated backup."]
  preferred_backup_window : string_ option;
      [@ocaml.doc
        "The daily time range during which automated backups are created if automated backups are \
         enabled, as determined by the \
         {!type-db_cluster_automated_backup.backup_retention_period}."]
  backup_retention_period : integer_optional option;
      [@ocaml.doc "The retention period for the automated backups."]
  db_cluster_arn : string_ option;
      [@ocaml.doc "The Amazon Resource Name (ARN) for the source DB cluster."]
  engine_version : string_ option;
      [@ocaml.doc "The version of the database engine for the automated backup."]
  allocated_storage : integer option;
      [@ocaml.doc
        "For all database engines except Amazon Aurora, \
         {!type-db_cluster_automated_backup.allocated_storage} specifies the allocated storage \
         size in gibibytes (GiB). For Aurora, \
         {!type-db_cluster_automated_backup.allocated_storage} always returns 1, because Aurora DB \
         cluster storage size isn't fixed, but instead automatically adjusts as needed."]
  storage_encryption_type : storage_encryption_type option;
      [@ocaml.doc
        "The type of encryption used to protect data at rest in the automated backup. Possible \
         values:\n\n\
        \ \n\
         {ul {- [none] - The automated backup is not encrypted.} {- [sse-rds] - The automated \
         backup is encrypted using an Amazon Web Services owned KMS key.} {- [sse-kms] - The \
         automated backup is encrypted using a customer managed KMS key or Amazon Web Services \
         managed KMS key.}}"]
  storage_encrypted : boolean_ option;
      [@ocaml.doc "Indicates whether the source DB cluster is encrypted."]
  cluster_create_time : t_stamp option;
      [@ocaml.doc "The time when the DB cluster was created, in Universal Coordinated Time (UTC)."]
  iam_database_authentication_enabled : boolean_ option;
      [@ocaml.doc
        "Indicates whether mapping of Amazon Web Services Identity and Access Management (IAM) \
         accounts to database accounts is enabled."]
  status : string_ option;
      [@ocaml.doc
        "A list of status information for an automated backup:\n\n\
        \ \n\
         {ul {- [retained] - Automated backups for deleted clusters.}}"]
  license_model : string_ option;
      [@ocaml.doc "The license model information for this DB cluster automated backup."]
  region : string_ option;
      [@ocaml.doc "The Amazon Web Services Region associated with the automated backup."]
  db_cluster_resource_id : string_ option;
      [@ocaml.doc
        "The resource ID for the source DB cluster, which can't be changed and which is unique to \
         an Amazon Web Services Region."]
  master_username : string_ option; [@ocaml.doc "The master user name of the automated backup."]
  restore_window : restore_window option; [@ocaml.doc ""]
  db_cluster_identifier : string_ option;
      [@ocaml.doc
        "The identifier for the source DB cluster, which can't be changed and which is unique to \
         an Amazon Web Services Region."]
  db_cluster_automated_backups_arn : string_ option;
      [@ocaml.doc "The Amazon Resource Name (ARN) for the automated backups."]
  vpc_id : string_ option; [@ocaml.doc "The VPC ID associated with the DB cluster."]
  engine : string_ option; [@ocaml.doc "The name of the database engine for this automated backup."]
}
[@@ocaml.doc
  "An automated backup of a DB cluster. It consists of system backups, transaction logs, and the \
   database cluster properties that existed at the time you deleted the source cluster."]

type nonrec db_cluster_automated_backup_list = db_cluster_automated_backup list [@@ocaml.doc ""]

type nonrec db_cluster_automated_backup_message = {
  db_cluster_automated_backups : db_cluster_automated_backup_list option;
      [@ocaml.doc "A list of {!type-db_cluster_automated_backup} backups."]
  marker : string_ option;
      [@ocaml.doc
        "The pagination token provided in the previous request. If this parameter is specified the \
         response includes only records beyond the marker, up to {!type-max_records}."]
}
[@@ocaml.doc ""]

type nonrec describe_certificates_message = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous [DescribeCertificates] request. If \
         this parameter is specified, the response includes only records beyond the marker, up to \
         the value specified by {!type-describe_certificates_message.max_records}."]
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_certificates_message.max_records} value, a pagination token \
         called a marker is included in the response so you can retrieve the remaining results.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100."]
  filters : filter_list option; [@ocaml.doc "This parameter isn't currently supported."]
  certificate_identifier : string_ option;
      [@ocaml.doc
        "The user-supplied certificate identifier. If this parameter is specified, information for \
         only the identified certificate is returned. This parameter isn't case-sensitive.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match an existing CertificateIdentifier.}}"]
}
[@@ocaml.doc ""]

type nonrec certificate_list = certificate list [@@ocaml.doc ""]

type nonrec certificate_message = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous [DescribeCertificates] request. If \
         this parameter is specified, the response includes only records beyond the marker, up to \
         the value specified by {!type-max_records} ."]
  certificates : certificate_list option;
      [@ocaml.doc "The list of {!type-certificate} objects for the Amazon Web Services account."]
  default_certificate_for_new_launches : string_ option;
      [@ocaml.doc
        "The default root CA for new databases created by your Amazon Web Services account. This \
         is either the root CA override set on your Amazon Web Services account or the system \
         default CA for the Region if no override exists. To override the default CA, use the \
         [ModifyCertificates] operation."]
}
[@@ocaml.doc "Data returned by the {b DescribeCertificates} action."]

type nonrec blue_green_deployment_list = blue_green_deployment list [@@ocaml.doc ""]

type nonrec describe_blue_green_deployments_response = {
  marker : string_ option;
      [@ocaml.doc
        "A pagination token that can be used in a later [DescribeBlueGreenDeployments] request."]
  blue_green_deployments : blue_green_deployment_list option;
      [@ocaml.doc
        "A list of blue/green deployments in the current account and Amazon Web Services Region."]
}
[@@ocaml.doc ""]

type nonrec describe_blue_green_deployments_request = {
  max_records : max_records option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_blue_green_deployments_request.max_records} value, a pagination \
         token called a marker is included in the response so you can retrieve the remaining \
         results.\n\n\
        \ Default: 100\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be a minimum of 20.} {- Can't exceed 100.}}"]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous [DescribeBlueGreenDeployments] \
         request. If you specify this parameter, the response only includes records beyond the \
         marker, up to the value specified by \
         {!type-describe_blue_green_deployments_request.max_records}."]
  filters : filter_list option;
      [@ocaml.doc
        "A filter that specifies one or more blue/green deployments to describe.\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- [blue-green-deployment-identifier] - Accepts system-generated identifiers for \
         blue/green deployments. The results list only includes information about the blue/green \
         deployments with the specified identifiers.} {- [blue-green-deployment-name] - Accepts \
         user-supplied names for blue/green deployments. The results list only includes \
         information about the blue/green deployments with the specified names.} {- [source] - \
         Accepts source databases for a blue/green deployment. The results list only includes \
         information about the blue/green deployments with the specified source databases.} {- \
         [target] - Accepts target databases for a blue/green deployment. The results list only \
         includes information about the blue/green deployments with the specified target \
         databases.}}"]
  blue_green_deployment_identifier : blue_green_deployment_identifier option;
      [@ocaml.doc
        "The blue/green deployment identifier. If you specify this parameter, the response only \
         includes information about the specific blue/green deployment. This parameter isn't \
         case-sensitive.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match an existing blue/green deployment identifier.}}"]
}
[@@ocaml.doc ""]

type nonrec describe_account_attributes_message = unit [@@ocaml.doc ""]

type nonrec account_quota = {
  max : long option; [@ocaml.doc "The maximum allowed value for the quota."]
  used : long option; [@ocaml.doc "The amount currently used toward the quota maximum."]
  account_quota_name : string_ option;
      [@ocaml.doc "The name of the Amazon RDS quota for this Amazon Web Services account."]
}
[@@ocaml.doc
  "Describes a quota for an Amazon Web Services account.\n\n\
  \ The following are account quotas:\n\n\
  \ \n\
   {ul {- [AllocatedStorage] - The total allocated storage per account, in GiB. The used value is \
   the total allocated storage in the account, in GiB.} {- [AuthorizationsPerDBSecurityGroup] - \
   The number of ingress rules per DB security group. The used value is the highest number of \
   ingress rules in a DB security group in the account. Other DB security groups in the account \
   might have a lower number of ingress rules.} {- [CustomEndpointsPerDBCluster] - The number of \
   custom endpoints per DB cluster. The used value is the highest number of custom endpoints in a \
   DB clusters in the account. Other DB clusters in the account might have a lower number of \
   custom endpoints.} {- [DBClusterParameterGroups] - The number of DB cluster parameter groups \
   per account, excluding default parameter groups. The used value is the count of nondefault DB \
   cluster parameter groups in the account.} {- {!type-db_cluster_roles} - The number of \
   associated Amazon Web Services Identity and Access Management (IAM) roles per DB cluster. The \
   used value is the highest number of associated IAM roles for a DB cluster in the account. Other \
   DB clusters in the account might have a lower number of associated IAM roles.} {- [DBClusters] \
   - The number of DB clusters per account. The used value is the count of DB clusters in the \
   account.} {- {!type-db_instance_roles} - The number of associated IAM roles per DB instance. \
   The used value is the highest number of associated IAM roles for a DB instance in the account. \
   Other DB instances in the account might have a lower number of associated IAM roles.} {- \
   [DBInstances] - The number of DB instances per account. The used value is the count of the DB \
   instances in the account.\n\n\
  \ Amazon RDS DB instances, Amazon Aurora DB instances, Amazon Neptune instances, and Amazon \
   DocumentDB instances apply to this quota.} {- [DBParameterGroups] - The number of DB parameter \
   groups per account, excluding default parameter groups. The used value is the count of \
   nondefault DB parameter groups in the account.} {- {!type-db_security_groups} - The number of \
   DB security groups (not VPC security groups) per account, excluding the default security group. \
   The used value is the count of nondefault DB security groups in the account.} {- \
   {!type-db_subnet_groups} - The number of DB subnet groups per account. The used value is the \
   count of the DB subnet groups in the account.} {- [EventSubscriptions] - The number of event \
   subscriptions per account. The used value is the count of the event subscriptions in the \
   account.} {- [ManualClusterSnapshots] - The number of manual DB cluster snapshots per account. \
   The used value is the count of the manual DB cluster snapshots in the account.} {- \
   [ManualSnapshots] - The number of manual DB instance snapshots per account. The used value is \
   the count of the manual DB instance snapshots in the account.} {- {!type-option_groups} - The \
   number of DB option groups per account, excluding default option groups. The used value is the \
   count of nondefault DB option groups in the account.} {- [ReadReplicasPerMaster] - The number \
   of read replicas per DB instance. The used value is the highest number of read replicas for a \
   DB instance in the account. Other DB instances in the account might have a lower number of read \
   replicas.} {- [ReservedDBInstances] - The number of reserved DB instances per account. The used \
   value is the count of the active reserved DB instances in the account.} {- \
   [SubnetsPerDBSubnetGroup] - The number of subnets per DB subnet group. The used value is \
   highest number of subnets for a DB subnet group in the account. Other DB subnet groups in the \
   account might have a lower number of subnets.}}\n\
  \ For more information, see {{: \
   https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/CHAP_Limits.html }Quotas for Amazon RDS} \
   in the {i Amazon RDS User Guide} and {{: \
   https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/CHAP_Limits.html }Quotas for \
   Amazon Aurora} in the {i Amazon Aurora User Guide}."]

type nonrec account_quota_list = account_quota list [@@ocaml.doc ""]

type nonrec account_attributes_message = {
  account_quotas : account_quota_list option;
      [@ocaml.doc
        "A list of {!type-account_quota} objects. Within this list, each quota has a name, a count \
         of usage toward the quota maximum, and a maximum value for the quota."]
}
[@@ocaml.doc "Data returned by the {b DescribeAccountAttributes} action."]

type nonrec deregister_db_proxy_targets_response = unit [@@ocaml.doc ""]

type nonrec deregister_db_proxy_targets_request = {
  db_cluster_identifiers : string_list option; [@ocaml.doc "One or more DB cluster identifiers."]
  db_instance_identifiers : string_list option; [@ocaml.doc "One or more DB instance identifiers."]
  target_group_name : db_proxy_target_group_name option;
      [@ocaml.doc "The identifier of the {!type-db_proxy_target_group}."]
  db_proxy_name : db_proxy_name;
      [@ocaml.doc
        "The identifier of the {!type-db_proxy} that is associated with the \
         {!type-db_proxy_target_group}."]
}
[@@ocaml.doc ""]

type nonrec delete_tenant_database_result = {
  tenant_database : tenant_database option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec delete_tenant_database_message = {
  final_db_snapshot_identifier : string_ option;
      [@ocaml.doc
        "The [DBSnapshotIdentifier] of the new {!type-db_snapshot} created when the \
         {!type-delete_tenant_database_message.skip_final_snapshot} parameter is disabled.\n\n\
        \  If you enable this parameter and also enable [SkipFinalShapshot], the command results \
         in an error."]
  skip_final_snapshot : boolean_ option;
      [@ocaml.doc
        "Specifies whether to skip the creation of a final DB snapshot before removing the tenant \
         database from your DB instance. If you enable this parameter, RDS doesn't create a DB \
         snapshot. If you don't enable this parameter, RDS creates a DB snapshot before it deletes \
         the tenant database. By default, RDS doesn't skip the final snapshot. If you don't enable \
         this parameter, you must specify the \
         {!type-delete_tenant_database_message.final_db_snapshot_identifier} parameter."]
  tenant_db_name : string_;
      [@ocaml.doc
        "The user-supplied name of the tenant database that you want to remove from your DB \
         instance. Amazon RDS deletes the tenant database with this name. This parameter \
         isn\226\128\153t case-sensitive."]
  db_instance_identifier : string_;
      [@ocaml.doc
        "The user-supplied identifier for the DB instance that contains the tenant database that \
         you want to delete."]
}
[@@ocaml.doc ""]

type nonrec delete_option_group_message = {
  option_group_name : string_;
      [@ocaml.doc
        "The name of the option group to be deleted.\n\n  You can't delete default option groups."]
}
[@@ocaml.doc ""]

type nonrec delete_integration_message = {
  integration_identifier : integration_identifier;
      [@ocaml.doc "The unique identifier of the integration."]
}
[@@ocaml.doc ""]

type nonrec delete_global_cluster_result = {
  global_cluster : global_cluster option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec delete_global_cluster_message = {
  global_cluster_identifier : global_cluster_identifier;
      [@ocaml.doc "The cluster identifier of the global database cluster being deleted."]
}
[@@ocaml.doc ""]

type nonrec delete_event_subscription_result = {
  event_subscription : event_subscription option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec delete_event_subscription_message = {
  subscription_name : string_;
      [@ocaml.doc "The name of the RDS event notification subscription you want to delete."]
}
[@@ocaml.doc ""]

type nonrec delete_db_subnet_group_message = {
  db_subnet_group_name : string_;
      [@ocaml.doc
        "The name of the database subnet group to delete.\n\n\
        \  You can't delete the default subnet group.\n\n\
        \  Constraints: Must match the name of an existing DBSubnetGroup. Must not be default.\n\n\
        \ Example: [mydbsubnetgroup]"]
}
[@@ocaml.doc ""]

type nonrec delete_db_snapshot_result = { db_snapshot : db_snapshot option [@ocaml.doc ""] }
[@@ocaml.doc ""]

type nonrec delete_db_snapshot_message = {
  db_snapshot_identifier : string_;
      [@ocaml.doc
        "The DB snapshot identifier.\n\n\
        \ Constraints: Must be the name of an existing DB snapshot in the [available] state."]
}
[@@ocaml.doc ""]

type nonrec delete_db_shard_group_message = {
  db_shard_group_identifier : db_shard_group_identifier;
      [@ocaml.doc "The name of the DB shard group to delete."]
}
[@@ocaml.doc ""]

type nonrec delete_db_security_group_message = {
  db_security_group_name : string_;
      [@ocaml.doc
        "The name of the DB security group to delete.\n\n\
        \  You can't delete the default DB security group.\n\n\
        \  Constraints:\n\n\
        \ \n\
         {ul {- Must be 1 to 255 letters, numbers, or hyphens.} {- First character must be a \
         letter} {- Can't end with a hyphen or contain two consecutive hyphens} {- Must not be \
         \"Default\"}}"]
}
[@@ocaml.doc ""]

type nonrec delete_db_proxy_response = {
  db_proxy : db_proxy option;
      [@ocaml.doc "The data structure representing the details of the DB proxy that you delete."]
}
[@@ocaml.doc ""]

type nonrec delete_db_proxy_request = {
  db_proxy_name : db_proxy_name; [@ocaml.doc "The name of the DB proxy to delete."]
}
[@@ocaml.doc ""]

type nonrec delete_db_proxy_endpoint_response = {
  db_proxy_endpoint : db_proxy_endpoint option;
      [@ocaml.doc
        "The data structure representing the details of the DB proxy endpoint that you delete."]
}
[@@ocaml.doc ""]

type nonrec delete_db_proxy_endpoint_request = {
  db_proxy_endpoint_name : db_proxy_endpoint_name;
      [@ocaml.doc "The name of the DB proxy endpoint to delete."]
}
[@@ocaml.doc ""]

type nonrec delete_db_parameter_group_message = {
  db_parameter_group_name : string_;
      [@ocaml.doc
        "The name of the DB parameter group.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be the name of an existing DB parameter group} {- You can't delete a default \
         DB parameter group} {- Can't be associated with any DB instances}}"]
}
[@@ocaml.doc ""]

type nonrec delete_db_instance_result = { db_instance : db_instance option [@ocaml.doc ""] }
[@@ocaml.doc ""]

type nonrec delete_db_instance_message = {
  delete_automated_backups : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to remove automated backups immediately after the DB instance is \
         deleted. This parameter isn't case-sensitive. The default is to remove automated backups \
         immediately after the DB instance is deleted."]
  final_db_snapshot_identifier : string_ option;
      [@ocaml.doc
        "The [DBSnapshotIdentifier] of the new {!type-db_snapshot} created when the \
         {!type-delete_db_instance_message.skip_final_snapshot} parameter is disabled.\n\n\
        \  If you enable this parameter and also enable SkipFinalShapshot, the command results in \
         an error.\n\n\
        \  This setting doesn't apply to RDS Custom.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be 1 to 255 letters or numbers.} {- First character must be a letter.} {- \
         Can't end with a hyphen or contain two consecutive hyphens.} {- Can't be specified when \
         deleting a read replica.}}"]
  skip_final_snapshot : boolean_ option;
      [@ocaml.doc
        "Specifies whether to skip the creation of a final DB snapshot before deleting the \
         instance. If you enable this parameter, RDS doesn't create a DB snapshot. If you don't \
         enable this parameter, RDS creates a DB snapshot before the DB instance is deleted. By \
         default, skip isn't enabled, and the DB snapshot is created.\n\n\
        \  If you don't enable this parameter, you must specify the \
         {!type-delete_db_instance_message.final_db_snapshot_identifier} parameter.\n\n\
        \  When a DB instance is in a failure state and has a status of [failed], \
         [incompatible-restore], or [incompatible-network], RDS can delete the instance only if \
         you enable this parameter.\n\n\
        \ If you delete a read replica or an RDS Custom instance, you must enable this setting.\n\n\
        \ This setting is required for RDS Custom."]
  db_instance_identifier : string_;
      [@ocaml.doc
        "The DB instance identifier for the DB instance to be deleted. This parameter isn't \
         case-sensitive.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match the name of an existing DB instance.}}"]
}
[@@ocaml.doc ""]

type nonrec delete_db_instance_automated_backup_result = {
  db_instance_automated_backup : db_instance_automated_backup option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec delete_db_instance_automated_backup_message = {
  db_instance_automated_backups_arn : string_ option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the automated backups to delete, for example, \
         [arn:aws:rds:us-east-1:123456789012:auto-backup:ab-L2IJCEXJP7XQ7HOJ4SIEXAMPLE].\n\n\
        \ This setting doesn't apply to RDS Custom."]
  dbi_resource_id : string_ option;
      [@ocaml.doc
        "The identifier for the source DB instance, which can't be changed and which is unique to \
         an Amazon Web Services Region."]
}
[@@ocaml.doc "Parameter input for the [DeleteDBInstanceAutomatedBackup] operation."]

type nonrec delete_db_cluster_snapshot_result = {
  db_cluster_snapshot : db_cluster_snapshot option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec delete_db_cluster_snapshot_message = {
  db_cluster_snapshot_identifier : string_;
      [@ocaml.doc
        "The identifier of the DB cluster snapshot to delete.\n\n\
        \ Constraints: Must be the name of an existing DB cluster snapshot in the [available] \
         state."]
}
[@@ocaml.doc ""]

type nonrec delete_db_cluster_result = { db_cluster : db_cluster option [@ocaml.doc ""] }
[@@ocaml.doc ""]

type nonrec delete_db_cluster_parameter_group_message = {
  db_cluster_parameter_group_name : string_;
      [@ocaml.doc
        "The name of the DB cluster parameter group.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be the name of an existing DB cluster parameter group.} {- You can't delete a \
         default DB cluster parameter group.} {- Can't be associated with any DB clusters.}}"]
}
[@@ocaml.doc ""]

type nonrec delete_db_cluster_message = {
  delete_automated_backups : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to remove automated backups immediately after the DB cluster is \
         deleted. This parameter isn't case-sensitive. The default is to remove automated backups \
         immediately after the DB cluster is deleted, unless the Amazon Web Services Backup policy \
         specifies a point-in-time restore rule."]
  final_db_snapshot_identifier : string_ option;
      [@ocaml.doc
        "The DB cluster snapshot identifier of the new DB cluster snapshot created when \
         {!type-delete_db_cluster_message.skip_final_snapshot} is disabled.\n\n\
        \  If you specify this parameter and also skip the creation of a final DB cluster snapshot \
         with the [SkipFinalShapshot] parameter, the request results in an error.\n\n\
        \  Constraints:\n\n\
        \ \n\
         {ul {- Must be 1 to 255 letters, numbers, or hyphens.} {- First character must be a \
         letter} {- Can't end with a hyphen or contain two consecutive hyphens}}"]
  skip_final_snapshot : boolean_ option;
      [@ocaml.doc
        "Specifies whether to skip the creation of a final DB cluster snapshot before RDS deletes \
         the DB cluster. If you set this value to [true], RDS doesn't create a final DB cluster \
         snapshot. If you set this value to [false] or don't specify it, RDS creates a DB cluster \
         snapshot before it deletes the DB cluster. By default, this parameter is disabled, so RDS \
         creates a final DB cluster snapshot.\n\n\
        \  If {!type-delete_db_cluster_message.skip_final_snapshot} is disabled, you must specify \
         a value for the {!type-delete_db_cluster_message.final_db_snapshot_identifier} parameter."]
  db_cluster_identifier : string_;
      [@ocaml.doc
        "The DB cluster identifier for the DB cluster to be deleted. This parameter isn't \
         case-sensitive.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match an existing DBClusterIdentifier.}}"]
}
[@@ocaml.doc ""]

type nonrec delete_db_cluster_endpoint_message = {
  db_cluster_endpoint_identifier : string_;
      [@ocaml.doc
        "The identifier associated with the custom endpoint. This parameter is stored as a \
         lowercase string."]
}
[@@ocaml.doc ""]

type nonrec delete_db_cluster_automated_backup_result = {
  db_cluster_automated_backup : db_cluster_automated_backup option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec delete_db_cluster_automated_backup_message = {
  db_cluster_resource_id : string_;
      [@ocaml.doc
        "The identifier for the source DB cluster, which can't be changed and which is unique to \
         an Amazon Web Services Region."]
}
[@@ocaml.doc ""]

type nonrec db_cluster_snapshot_already_exists_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The user already has a DB cluster snapshot with the given identifier."]

type nonrec db_cluster_automated_backup_quota_exceeded_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The quota for retained automated backups was exceeded. This prevents you from retaining any \
   additional automated backups. The retained automated backups quota is the same as your DB \
   cluster quota."]

type nonrec delete_custom_db_engine_version_message = {
  engine_version : custom_engine_version;
      [@ocaml.doc
        "The custom engine version (CEV) for your DB instance. This option is required for RDS \
         Custom, but optional for Amazon RDS. The combination of \
         {!type-delete_custom_db_engine_version_message.engine} and \
         {!type-delete_custom_db_engine_version_message.engine_version} is unique per customer per \
         Amazon Web Services Region."]
  engine : custom_engine_name;
      [@ocaml.doc
        "The database engine.\n\n\
        \ RDS Custom for Oracle supports the following values:\n\n\
        \ \n\
         {ul {- [custom-oracle-ee]} {- [custom-oracle-ee-cdb]} {- [custom-oracle-se2]} {- \
         [custom-oracle-se2-cdb]}}\n\
        \ RDS Custom for SQL Server supports the following values:\n\n\
        \ \n\
         {ul {- [custom-sqlserver-ee]} {- [custom-sqlserver-se]} {- [custom-sqlserver-web]} {- \
         [custom-sqlserver-dev]}}\n\
        \ RDS for SQL Server supports the following values:\n\n\
        \ \n\
         {ul {- [sqlserver-ee] (Bring Your Own Media)} {- [sqlserver-se] (Bring Your Own Media)} \
         {- [sqlserver-dev-ee]}}"]
}
[@@ocaml.doc ""]

type nonrec delete_blue_green_deployment_response = {
  blue_green_deployment : blue_green_deployment option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec delete_blue_green_deployment_request = {
  delete_target : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to delete the resources in the green environment. You can't specify \
         this option if the blue/green deployment {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/APIReference/API_BlueGreenDeployment.html \
         }status} is [SWITCHOVER_COMPLETED]."]
  blue_green_deployment_identifier : blue_green_deployment_identifier;
      [@ocaml.doc
        "The unique identifier of the blue/green deployment to delete. This parameter isn't \
         case-sensitive.\n\n\
        \ Constraints: \n\n\
        \ \n\
         {ul {- Must match an existing blue/green deployment identifier.}}"]
}
[@@ocaml.doc ""]

type nonrec db_subnet_group_quota_exceeded_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The request would result in the user exceeding the allowed number of DB subnet groups."]

type nonrec db_subnet_group_not_allowed_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The DBSubnetGroup shouldn't be specified while creating read replicas that lie in the same \
   region as the source instance."]

type nonrec db_subnet_group_already_exists_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "[DBSubnetGroupName] is already used by an existing DB subnet group."]

type nonrec db_security_group_quota_exceeded_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The request would result in the user exceeding the allowed number of DB security groups."]

type nonrec db_security_group_not_supported_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "A DB security group isn't allowed for this action."]

type nonrec db_security_group_already_exists_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "A DB security group with the name specified in [DBSecurityGroupName] already exists."]

type nonrec db_proxy_quota_exceeded_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "Your Amazon Web Services account already has the maximum number of proxies in the specified \
   Amazon Web Services Region."]

type nonrec db_proxy_endpoint_quota_exceeded_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The DB proxy already has the maximum number of endpoints."]

type nonrec db_parameter_group_quota_exceeded_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The request would result in the user exceeding the allowed number of DB parameter groups."]

type nonrec db_parameter_group_already_exists_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "A DB parameter group with the same name exists."]

type nonrec db_instance_role_quota_exceeded_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "You can't associate any more Amazon Web Services Identity and Access Management (IAM) roles \
   with the DB instance because the quota has been reached."]

type nonrec db_instance_role_already_exists_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The specified [RoleArn] or [FeatureName] value is already associated with the DB instance."]

type nonrec db_cluster_role_quota_exceeded_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "You have exceeded the maximum number of IAM roles that can be associated with the specified DB \
   cluster."]

type nonrec db_cluster_role_already_exists_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The specified IAM role Amazon Resource Name (ARN) is already associated with the specified DB \
   cluster."]

type nonrec db_cluster_endpoint_quota_exceeded_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The cluster already has the maximum number of custom endpoints."]

type nonrec db_cluster_endpoint_already_exists_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The specified custom endpoint can't be created because it already exists."]

type nonrec custom_db_engine_version_quota_exceeded_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "You have exceeded your CEV quota."]

type nonrec custom_db_engine_version_already_exists_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "A CEV with the specified name already exists."]

type nonrec custom_availability_zone_not_found_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "[CustomAvailabilityZoneId] doesn't refer to an existing custom Availability Zone identifier."]

type nonrec create_tenant_database_result = {
  tenant_database : tenant_database option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec create_tenant_database_message = {
  tags : tag_list option; [@ocaml.doc ""]
  master_user_secret_kms_key_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services KMS key identifier to encrypt a secret that is automatically \
         generated and managed in Amazon Web Services Secrets Manager.\n\n\
        \ This setting is valid only if the master user password is managed by RDS in Amazon Web \
         Services Secrets Manager for the DB instance.\n\n\
        \ The Amazon Web Services KMS key identifier is the key ARN, key ID, alias ARN, or alias \
         name for the KMS key. To use a KMS key in a different Amazon Web Services account, \
         specify the key ARN or alias ARN.\n\n\
        \ If you don't specify \
         {!type-create_tenant_database_message.master_user_secret_kms_key_id}, then the \
         [aws/secretsmanager] KMS key is used to encrypt the secret. If the secret is in a \
         different Amazon Web Services account, then you can't use the [aws/secretsmanager] KMS \
         key to encrypt the secret, and you must use a customer managed KMS key.\n\n\
        \ There is a default KMS key for your Amazon Web Services account. Your Amazon Web \
         Services account has a different default KMS key for each Amazon Web Services Region."]
  manage_master_user_password : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to manage the master user password with Amazon Web Services Secrets \
         Manager.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/rds-secrets-manager.html }Password \
         management with Amazon Web Services Secrets Manager} in the {i Amazon RDS User Guide.} \n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Can't manage the master user password with Amazon Web Services Secrets Manager if \
         {!type-create_tenant_database_message.master_user_password} is specified.}}"]
  nchar_character_set_name : string_ option;
      [@ocaml.doc "The [NCHAR] value for the tenant database."]
  character_set_name : string_ option;
      [@ocaml.doc
        "The character set for your tenant database. If you don't specify a value, the character \
         set name defaults to [AL32UTF8]."]
  master_user_password : sensitive_string option;
      [@ocaml.doc
        "The password for the master user in your tenant database.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be 8 to 30 characters.} {- Can include any printable ASCII character except \
         forward slash ([/]), double quote ([\"]), at symbol ([@]), ampersand ([&]), or single \
         quote ([']).} {- Can't be specified when \
         {!type-create_tenant_database_message.manage_master_user_password} is enabled.}}"]
  master_username : string_;
      [@ocaml.doc
        "The name for the master user account in your tenant database. RDS creates this user \
         account in the tenant database and grants privileges to the master user. This parameter \
         is case-sensitive.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be 1 to 16 letters, numbers, or underscores.} {- First character must be a \
         letter.} {- Can't be a reserved word for the chosen database engine.}}"]
  tenant_db_name : string_;
      [@ocaml.doc
        "The user-supplied name of the tenant database that you want to create in your DB \
         instance. This parameter has the same constraints as [DBName] in [CreateDBInstance]."]
  db_instance_identifier : string_;
      [@ocaml.doc
        "The user-supplied DB instance identifier. RDS creates your tenant database in this DB \
         instance. This parameter isn't case-sensitive."]
}
[@@ocaml.doc ""]

type nonrec create_option_group_result = { option_group : option_group option [@ocaml.doc ""] }
[@@ocaml.doc ""]

type nonrec create_option_group_message = {
  tags : tag_list option; [@ocaml.doc "Tags to assign to the option group."]
  option_group_description : string_; [@ocaml.doc "The description of the option group."]
  major_engine_version : string_;
      [@ocaml.doc
        "Specifies the major version of the engine that this option group should be associated \
         with."]
  engine_name : string_;
      [@ocaml.doc
        "The name of the engine to associate this option group with.\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- [db2-ae]} {- [db2-ce]} {- [db2-se]} {- [mariadb]} {- [mysql]} {- [oracle-ee]} {- \
         [oracle-ee-cdb]} {- [oracle-se2]} {- [oracle-se2-cdb]} {- [postgres]} {- [sqlserver-ee]} \
         {- [sqlserver-se]} {- [sqlserver-ex]} {- [sqlserver-web]}}"]
  option_group_name : string_;
      [@ocaml.doc
        "Specifies the name of the option group to be created.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be 1 to 255 letters, numbers, or hyphens} {- First character must be a \
         letter} {- Can't end with a hyphen or contain two consecutive hyphens}}\n\
        \ Example: [myoptiongroup]"]
}
[@@ocaml.doc ""]

type nonrec create_integration_message = {
  description : integration_description option; [@ocaml.doc "A description of the integration."]
  data_filter : data_filter option;
      [@ocaml.doc
        "Data filtering options for the integration. For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/zero-etl.filtering.html \
         }Data filtering for Aurora zero-ETL integrations with Amazon Redshift} or {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/zero-etl.filtering.html }Data \
         filtering for Amazon RDS zero-ETL integrations with Amazon Redshift}."]
  tags : tag_list option; [@ocaml.doc ""]
  additional_encryption_context : encryption_context_map option;
      [@ocaml.doc
        "An optional set of non-secret key\226\128\147value pairs that contains additional \
         contextual information about the data. For more information, see {{: \
         https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#encrypt_context \
         }Encryption context} in the {i Amazon Web Services Key Management Service Developer \
         Guide}.\n\n\
        \ You can only include this parameter if you specify the \
         {!type-create_integration_message.kms_key_id} parameter."]
  kms_key_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services Key Management System (Amazon Web Services KMS) key identifier \
         for the key to use to encrypt the integration. If you don't specify an encryption key, \
         RDS uses a default Amazon Web Services owned key."]
  integration_name : integration_name; [@ocaml.doc "The name of the integration."]
  target_arn : arn;
      [@ocaml.doc "The ARN of the Redshift data warehouse to use as the target for replication."]
  source_arn : source_arn;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the database to use as the source for replication."]
}
[@@ocaml.doc ""]

type nonrec create_global_cluster_result = {
  global_cluster : global_cluster option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec create_global_cluster_message = {
  tags : tag_list option; [@ocaml.doc "Tags to assign to the global cluster."]
  storage_encrypted : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to enable storage encryption for the new global database cluster.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Can't be specified if \
         {!type-create_global_cluster_message.source_db_cluster_identifier} is specified. In this \
         case, Amazon Aurora uses the setting from the source DB cluster.}}"]
  database_name : string_ option;
      [@ocaml.doc
        "The name for your database of up to 64 alphanumeric characters. If you don't specify a \
         name, Amazon Aurora doesn't create a database in the global database cluster.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Can't be specified if \
         {!type-create_global_cluster_message.source_db_cluster_identifier} is specified. In this \
         case, Amazon Aurora uses the database name from the source DB cluster.}}"]
  deletion_protection : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to enable deletion protection for the new global database cluster. The \
         global database can't be deleted when deletion protection is enabled."]
  engine_lifecycle_support : string_ option;
      [@ocaml.doc
        "The life cycle type for this global database cluster.\n\n\
        \  By default, this value is set to [open-source-rds-extended-support], which enrolls your \
         global cluster into Amazon RDS Extended Support. At the end of standard support, you can \
         avoid charges for Extended Support by setting the value to \
         [open-source-rds-extended-support-disabled]. In this case, creating the global cluster \
         will fail if the DB major version is past its end of standard support date.\n\n\
        \  This setting only applies to Aurora PostgreSQL-based global databases.\n\n\
        \ You can use this setting to enroll your global cluster into Amazon RDS Extended Support. \
         With RDS Extended Support, you can run the selected major engine version on your global \
         cluster past the end of standard support for that engine version. For more information, \
         see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/extended-support.html \
         }Amazon RDS Extended Support with Amazon Aurora} in the {i Amazon Aurora User Guide}.\n\n\
        \ Valid Values: [open-source-rds-extended-support | \
         open-source-rds-extended-support-disabled] \n\n\
        \ Default: [open-source-rds-extended-support]"]
  engine_version : string_ option;
      [@ocaml.doc
        "The engine version to use for this global database cluster.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Can't be specified if \
         {!type-create_global_cluster_message.source_db_cluster_identifier} is specified. In this \
         case, Amazon Aurora uses the engine version of the source DB cluster.}}"]
  engine : string_ option;
      [@ocaml.doc
        "The database engine to use for this global database cluster.\n\n\
        \ Valid Values: [aurora-mysql | aurora-postgresql] \n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Can't be specified if \
         {!type-create_global_cluster_message.source_db_cluster_identifier} is specified. In this \
         case, Amazon Aurora uses the engine of the source DB cluster.}}"]
  source_db_cluster_identifier : string_ option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) to use as the primary cluster of the global database.\n\n\
        \ If you provide a value for this parameter, don't specify values for the following \
         settings because Amazon Aurora uses the values from the specified source DB cluster:\n\n\
        \ \n\
         {ul {- {!type-create_global_cluster_message.database_name}} {- \
         {!type-create_global_cluster_message.engine}} {- \
         {!type-create_global_cluster_message.engine_version}} {- \
         {!type-create_global_cluster_message.storage_encrypted}}}"]
  global_cluster_identifier : global_cluster_identifier;
      [@ocaml.doc
        "The cluster identifier for this global database cluster. This parameter is stored as a \
         lowercase string."]
}
[@@ocaml.doc ""]

type nonrec create_event_subscription_result = {
  event_subscription : event_subscription option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec create_event_subscription_message = {
  tags : tag_list option; [@ocaml.doc ""]
  enabled : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to activate the subscription. If the event notification subscription \
         isn't activated, the subscription is created but not active."]
  source_ids : source_ids_list option;
      [@ocaml.doc
        "The list of identifiers of the event sources for which events are returned. If not \
         specified, then all sources are included in the response. An identifier must begin with a \
         letter and must contain only ASCII letters, digits, and hyphens. It can't end with a \
         hyphen or contain two consecutive hyphens.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If {!type-create_event_subscription_message.source_ids} are supplied, \
         {!type-create_event_subscription_message.source_type} must also be provided.} {- If the \
         source type is a DB instance, a [DBInstanceIdentifier] value must be supplied.} {- If the \
         source type is a DB cluster, a {!type-db_cluster_identifier} value must be supplied.} {- \
         If the source type is a DB parameter group, a [DBParameterGroupName] value must be \
         supplied.} {- If the source type is a DB security group, a [DBSecurityGroupName] value \
         must be supplied.} {- If the source type is a DB snapshot, a [DBSnapshotIdentifier] value \
         must be supplied.} {- If the source type is a DB cluster snapshot, a \
         [DBClusterSnapshotIdentifier] value must be supplied.} {- If the source type is an RDS \
         Proxy, a {!type-db_proxy_name} value must be supplied.}}"]
  event_categories : event_categories_list option;
      [@ocaml.doc
        "A list of event categories for a particular source type \
         ({!type-create_event_subscription_message.source_type}) that you want to subscribe to. \
         You can see a list of the categories for a given source type in the \"Amazon RDS event \
         categories and event messages\" section of the {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_Events.Messages.html } {i \
         Amazon RDS User Guide} } or the {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/USER_Events.Messages.html } \
         {i Amazon Aurora User Guide} }. You can also see this list by using the \
         [DescribeEventCategories] operation."]
  source_type : string_ option;
      [@ocaml.doc
        "The type of source that is generating the events. For example, if you want to be notified \
         of events generated by a DB instance, you set this parameter to [db-instance]. For RDS \
         Proxy events, specify [db-proxy]. If this value isn't specified, all events are \
         returned.\n\n\
        \ Valid Values:[ db-instance | db-cluster | db-parameter-group | db-security-group | \
         db-snapshot | db-cluster-snapshot | db-proxy | zero-etl | custom-engine-version | \
         blue-green-deployment ]"]
  sns_topic_arn : string_;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the SNS topic created for event notification. SNS \
         automatically creates the ARN when you create a topic and subscribe to it.\n\n\
        \  RDS doesn't support FIFO (first in, first out) topics. For more information, see {{: \
         https://docs.aws.amazon.com/sns/latest/dg/sns-fifo-topics.html }Message ordering and \
         deduplication (FIFO topics)} in the {i Amazon Simple Notification Service Developer \
         Guide}."]
  subscription_name : string_;
      [@ocaml.doc
        "The name of the subscription.\n\n Constraints: The name must be less than 255 characters."]
}
[@@ocaml.doc ""]

type nonrec create_db_subnet_group_result = {
  db_subnet_group : db_subnet_group option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec create_db_subnet_group_message = {
  tags : tag_list option; [@ocaml.doc "Tags to assign to the DB subnet group."]
  subnet_ids : subnet_identifier_list; [@ocaml.doc "The EC2 Subnet IDs for the DB subnet group."]
  db_subnet_group_description : string_; [@ocaml.doc "The description for the DB subnet group."]
  db_subnet_group_name : string_;
      [@ocaml.doc
        "The name for the DB subnet group. This value is stored as a lowercase string.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must contain no more than 255 letters, numbers, periods, underscores, spaces, or \
         hyphens.} {- Must not be default.} {- First character must be a letter.}}\n\
        \ Example: [mydbsubnetgroup]"]
}
[@@ocaml.doc ""]

type nonrec create_db_snapshot_result = { db_snapshot : db_snapshot option [@ocaml.doc ""] }
[@@ocaml.doc ""]

type nonrec create_db_snapshot_message = {
  tags : tag_list option; [@ocaml.doc ""]
  db_instance_identifier : string_;
      [@ocaml.doc
        "The identifier of the DB instance that you want to create the snapshot of.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match the identifier of an existing DBInstance.}}"]
  db_snapshot_identifier : string_;
      [@ocaml.doc
        "The identifier for the DB snapshot.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Can't be null, empty, or blank} {- Must contain from 1 to 255 letters, numbers, or \
         hyphens} {- First character must be a letter} {- Can't end with a hyphen or contain two \
         consecutive hyphens}}\n\
        \ Example: [my-snapshot-id]"]
}
[@@ocaml.doc ""]

type nonrec create_db_shard_group_message = {
  tags : tag_list option; [@ocaml.doc ""]
  publicly_accessible : boolean_optional option;
      [@ocaml.doc
        "Specifies whether the DB shard group is publicly accessible.\n\n\
        \ When the DB shard group is publicly accessible, its Domain Name System (DNS) endpoint \
         resolves to the private IP address from within the DB shard group's virtual private cloud \
         (VPC). It resolves to the public IP address from outside of the DB shard group's VPC. \
         Access to the DB shard group is ultimately controlled by the security group it uses. That \
         public access is not permitted if the security group assigned to the DB shard group \
         doesn't permit it.\n\n\
        \ When the DB shard group isn't publicly accessible, it is an internal DB shard group with \
         a DNS name that resolves to a private IP address.\n\n\
        \ Default: The default behavior varies depending on whether [DBSubnetGroupName] is \
         specified.\n\n\
        \ If [DBSubnetGroupName] isn't specified, and \
         {!type-create_db_shard_group_message.publicly_accessible} isn't specified, the following \
         applies:\n\n\
        \ \n\
         {ul {- If the default VPC in the target Region doesn\226\128\153t have an internet \
         gateway attached to it, the DB shard group is private.} {- If the default VPC in the \
         target Region has an internet gateway attached to it, the DB shard group is public.}}\n\
        \ If [DBSubnetGroupName] is specified, and \
         {!type-create_db_shard_group_message.publicly_accessible} isn't specified, the following \
         applies:\n\n\
        \ \n\
         {ul {- If the subnets are part of a VPC that doesn\226\128\153t have an internet gateway \
         attached to it, the DB shard group is private.} {- If the subnets are part of a VPC that \
         has an internet gateway attached to it, the DB shard group is public.}}"]
  min_ac_u : double_optional option;
      [@ocaml.doc "The minimum capacity of the DB shard group in Aurora capacity units (ACUs)."]
  max_ac_u : double_optional;
      [@ocaml.doc "The maximum capacity of the DB shard group in Aurora capacity units (ACUs)."]
  compute_redundancy : integer_optional option;
      [@ocaml.doc
        "Specifies whether to create standby standby DB data access shard for the DB shard group. \
         Valid values are the following:\n\n\
        \ \n\
         {ul {- 0 - Creates a DB shard group without a standby DB data access shard. This is the \
         default value.} {- 1 - Creates a DB shard group with a standby DB data access shard in a \
         different Availability Zone (AZ).} {- 2 - Creates a DB shard group with two standby DB \
         data access shard in two different AZs.}}"]
  db_cluster_identifier : string_;
      [@ocaml.doc "The name of the primary DB cluster for the DB shard group."]
  db_shard_group_identifier : string_; [@ocaml.doc "The name of the DB shard group."]
}
[@@ocaml.doc ""]

type nonrec create_db_security_group_result = {
  db_security_group : db_security_group option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec create_db_security_group_message = {
  tags : tag_list option; [@ocaml.doc "Tags to assign to the DB security group."]
  db_security_group_description : string_; [@ocaml.doc "The description for the DB security group."]
  db_security_group_name : string_;
      [@ocaml.doc
        "The name for the DB security group. This value is stored as a lowercase string.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be 1 to 255 letters, numbers, or hyphens.} {- First character must be a \
         letter} {- Can't end with a hyphen or contain two consecutive hyphens} {- Must not be \
         \"Default\"}}\n\
        \ Example: [mysecuritygroup]"]
}
[@@ocaml.doc ""]

type nonrec create_db_proxy_response = {
  db_proxy : db_proxy option;
      [@ocaml.doc
        "The {!type-create_db_proxy_response.db_proxy} structure corresponding to the new proxy."]
}
[@@ocaml.doc ""]

type nonrec create_db_proxy_request = {
  target_connection_network_type : target_connection_network_type option;
      [@ocaml.doc
        "The network type that the proxy uses to connect to the target database. The network type \
         determines the IP version that the proxy uses for connections to the database.\n\n\
        \ Valid values:\n\n\
        \ \n\
         {ul {- [IPV4] - The proxy connects to the database using IPv4 only.} {- [IPV6] - The \
         proxy connects to the database using IPv6 only.}}\n\
        \ Default: [IPV4] \n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If you specify [IPV6], the database must support dual-stack mode. RDS doesn't \
         support IPv6-only databases.} {- All targets registered with the proxy must be compatible \
         with the specified network type.}}"]
  endpoint_network_type : endpoint_network_type option;
      [@ocaml.doc
        "The network type of the DB proxy endpoint. The network type determines the IP version \
         that the proxy endpoint supports.\n\n\
        \ Valid values:\n\n\
        \ \n\
         {ul {- [IPV4] - The proxy endpoint supports IPv4 only.} {- [IPV6] - The proxy endpoint \
         supports IPv6 only.} {- [DUAL] - The proxy endpoint supports both IPv4 and IPv6.}}\n\
        \ Default: [IPV4] \n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If you specify [IPV6] or [DUAL], the VPC and all subnets must have an IPv6 CIDR \
         block.} {- If you specify [IPV6] or [DUAL], the VPC tenancy cannot be [dedicated].}}"]
  tags : tag_list option;
      [@ocaml.doc
        "An optional set of key-value pairs to associate arbitrary data of your choosing with the \
         proxy."]
  debug_logging : boolean_ option;
      [@ocaml.doc
        "Specifies whether the proxy logs detailed connection and query information. When you \
         enable {!type-create_db_proxy_request.debug_logging}, the proxy captures connection \
         details and connection pool behavior from your queries. Debug logging increases \
         CloudWatch costs and can impact proxy performance. Enable this option only when you need \
         to troubleshoot connection or performance issues."]
  idle_client_timeout : integer_optional option;
      [@ocaml.doc
        "The number of seconds that a connection to the proxy can be inactive before the proxy \
         disconnects it. You can set this value higher or lower than the connection timeout limit \
         for the associated database."]
  require_tl_s : boolean_ option;
      [@ocaml.doc
        "Specifies whether Transport Layer Security (TLS) encryption is required for connections \
         to the proxy. By enabling this setting, you can enforce encrypted TLS connections to the \
         proxy."]
  vpc_security_group_ids : string_list option;
      [@ocaml.doc "One or more VPC security group IDs to associate with the new proxy."]
  vpc_subnet_ids : string_list;
      [@ocaml.doc "One or more VPC subnet IDs to associate with the new proxy."]
  role_arn : arn;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the IAM role that the proxy uses to access secrets in \
         Amazon Web Services Secrets Manager."]
  auth : user_auth_config_list option;
      [@ocaml.doc "The authorization mechanism that the proxy uses."]
  default_auth_scheme : default_auth_scheme option;
      [@ocaml.doc
        "The default authentication scheme that the proxy uses for client connections to the proxy \
         and connections from the proxy to the underlying database. Valid values are [NONE] and \
         [IAM_AUTH]. When set to [IAM_AUTH], the proxy uses end-to-end IAM authentication to \
         connect to the database. If you don't specify \
         {!type-create_db_proxy_request.default_auth_scheme} or specify this parameter as [NONE], \
         you must specify the {!type-create_db_proxy_request.auth} option."]
  engine_family : engine_family;
      [@ocaml.doc
        "The kinds of databases that the proxy can connect to. This value determines which \
         database network protocol the proxy recognizes when it interprets network traffic to and \
         from the database. For Aurora MySQL, RDS for MariaDB, and RDS for MySQL databases, \
         specify [MYSQL]. For Aurora PostgreSQL and RDS for PostgreSQL databases, specify \
         [POSTGRESQL]. For RDS for Microsoft SQL Server, specify [SQLSERVER]."]
  db_proxy_name : db_proxy_name;
      [@ocaml.doc
        "The identifier for the proxy. This name must be unique for all proxies owned by your \
         Amazon Web Services account in the specified Amazon Web Services Region. An identifier \
         must begin with a letter and must contain only ASCII letters, digits, and hyphens; it \
         can't end with a hyphen or contain two consecutive hyphens."]
}
[@@ocaml.doc ""]

type nonrec create_db_proxy_endpoint_response = {
  db_proxy_endpoint : db_proxy_endpoint option;
      [@ocaml.doc
        "The {!type-create_db_proxy_endpoint_response.db_proxy_endpoint} object that is created by \
         the API operation. The DB proxy endpoint that you create might provide capabilities such \
         as read/write or read-only operations, or using a different VPC than the proxy's default \
         VPC."]
}
[@@ocaml.doc ""]

type nonrec create_db_proxy_endpoint_request = {
  endpoint_network_type : endpoint_network_type option;
      [@ocaml.doc
        "The network type of the DB proxy endpoint. The network type determines the IP version \
         that the proxy endpoint supports.\n\n\
        \ Valid values:\n\n\
        \ \n\
         {ul {- [IPV4] - The proxy endpoint supports IPv4 only.} {- [IPV6] - The proxy endpoint \
         supports IPv6 only.} {- [DUAL] - The proxy endpoint supports both IPv4 and IPv6.}}\n\
        \ Default: [IPV4] \n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If you specify [IPV6] or [DUAL], the VPC and all subnets must have an IPv6 CIDR \
         block.} {- If you specify [IPV6] or [DUAL], the VPC tenancy cannot be [dedicated].}}"]
  tags : tag_list option; [@ocaml.doc ""]
  target_role : db_proxy_endpoint_target_role option;
      [@ocaml.doc
        "The role of the DB proxy endpoint. The role determines whether the endpoint can be used \
         for read/write or only read operations. The default is [READ_WRITE]. The only role that \
         proxies for RDS for Microsoft SQL Server support is [READ_WRITE]."]
  vpc_security_group_ids : string_list option;
      [@ocaml.doc
        "The VPC security group IDs for the DB proxy endpoint that you create. You can specify a \
         different set of security group IDs than for the original DB proxy. The default is the \
         default security group for the VPC."]
  vpc_subnet_ids : string_list;
      [@ocaml.doc
        "The VPC subnet IDs for the DB proxy endpoint that you create. You can specify a different \
         set of subnet IDs than for the original DB proxy."]
  db_proxy_endpoint_name : db_proxy_endpoint_name;
      [@ocaml.doc "The name of the DB proxy endpoint to create."]
  db_proxy_name : db_proxy_name;
      [@ocaml.doc "The name of the DB proxy associated with the DB proxy endpoint that you create."]
}
[@@ocaml.doc ""]

type nonrec create_db_parameter_group_result = {
  db_parameter_group : db_parameter_group option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec create_db_parameter_group_message = {
  tags : tag_list option; [@ocaml.doc "Tags to assign to the DB parameter group."]
  description : string_; [@ocaml.doc "The description for the DB parameter group."]
  db_parameter_group_family : string_;
      [@ocaml.doc
        "The DB parameter group family name. A DB parameter group can be associated with one and \
         only one DB parameter group family, and can be applied only to a DB instance running a \
         database engine and engine version compatible with that DB parameter group family.\n\n\
        \ To list all of the available parameter group families for a DB engine, use the following \
         command:\n\n\
        \  [aws rds describe-db-engine-versions --query \
         \"DBEngineVersions\\[\\].DBParameterGroupFamily\" --engine <engine>] \n\n\
        \ For example, to list all of the available parameter group families for the MySQL DB \
         engine, use the following command:\n\n\
        \  [aws rds describe-db-engine-versions --query \
         \"DBEngineVersions\\[\\].DBParameterGroupFamily\" --engine mysql] \n\n\
        \  The output contains duplicates.\n\n\
        \  The following are the valid DB engine values:\n\n\
        \ \n\
         {ul {- [aurora-mysql]} {- [aurora-postgresql]} {- [db2-ae]} {- [db2-ce]} {- [db2-se]} {- \
         [mysql]} {- [oracle-ee]} {- [oracle-ee-cdb]} {- [oracle-se2]} {- [oracle-se2-cdb]} {- \
         [postgres]} {- [sqlserver-ee]} {- [sqlserver-se]} {- [sqlserver-ex]} {- [sqlserver-web]}}"]
  db_parameter_group_name : string_;
      [@ocaml.doc
        "The name of the DB parameter group.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be 1 to 255 letters, numbers, or hyphens.} {- First character must be a \
         letter} {- Can't end with a hyphen or contain two consecutive hyphens}}\n\
        \  This value is stored as a lowercase string."]
}
[@@ocaml.doc ""]

type nonrec create_db_instance_result = { db_instance : db_instance option [@ocaml.doc ""] }
[@@ocaml.doc ""]

type nonrec create_db_instance_read_replica_result = {
  db_instance : db_instance option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec create_db_instance_read_replica_message = {
  tag_specifications : tag_specification_list option;
      [@ocaml.doc
        "Tags to assign to resources associated with the DB instance.\n\n\
        \ Valid Values: \n\n\
        \ \n\
         {ul {- [auto-backup] - The DB instance's automated backup.}}"]
  additional_storage_volumes : additional_storage_volumes_list option;
      [@ocaml.doc
        "A list of additional storage volumes to create for the DB instance. You can create up to \
         three additional storage volumes using the names [rdsdbdata2], [rdsdbdata3], and \
         [rdsdbdata4]. Additional storage volumes are supported for RDS for Oracle and RDS for SQL \
         Server DB instances only."]
  ca_certificate_identifier : string_ option;
      [@ocaml.doc
        "The CA certificate identifier to use for the read replica's server certificate.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/UsingWithRDS.SSL.html }Using \
         SSL/TLS to encrypt a connection to a DB instance} in the {i Amazon RDS User Guide} and \
         {{: https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/UsingWithRDS.SSL.html } \
         Using SSL/TLS to encrypt a connection to a DB cluster} in the {i Amazon Aurora User \
         Guide}."]
  upgrade_storage_config : boolean_optional option;
      [@ocaml.doc
        "Whether to upgrade the storage file system configuration on the read replica. This option \
         migrates the read replica from the old storage file system layout to the preferred \
         layout."]
  dedicated_log_volume : boolean_optional option;
      [@ocaml.doc "Indicates whether the DB instance has a dedicated log volume (DLV) enabled."]
  source_db_cluster_identifier : string_ option;
      [@ocaml.doc
        "The identifier of the Multi-AZ DB cluster that will act as the source for the read \
         replica. Each DB cluster can have up to 15 read replicas.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be the identifier of an existing Multi-AZ DB cluster.} {- Can't be specified \
         if the {!type-create_db_instance_read_replica_message.source_db_instance_identifier} \
         parameter is also specified.} {- The specified DB cluster must have automatic backups \
         enabled, that is, its backup retention period must be greater than 0.} {- The source DB \
         cluster must be in the same Amazon Web Services Region as the read replica. Cross-Region \
         replication isn't supported.}}"]
  allocated_storage : integer_optional option;
      [@ocaml.doc
        "The amount of storage (in gibibytes) to allocate initially for the read replica. Follow \
         the allocation rules specified in [CreateDBInstance].\n\n\
        \ This setting isn't valid for RDS for SQL Server.\n\n\
        \  Be sure to allocate enough storage for your read replica so that the create operation \
         can succeed. You can also allocate additional storage for future growth."]
  custom_iam_instance_profile : string_ option;
      [@ocaml.doc
        "The instance profile associated with the underlying Amazon EC2 instance of an RDS Custom \
         DB instance. The instance profile must meet the following requirements:\n\n\
        \ \n\
         {ul {- The profile must exist in your account.} {- The profile must have an IAM role that \
         Amazon EC2 has permissions to assume.} {- The instance profile name and the associated \
         IAM role name must start with the prefix [AWSRDSCustom].}}\n\
        \ For the list of permissions required for the IAM role, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/custom-setup-orcl.html#custom-setup-orcl.iam-vpc \
         } Configure IAM and your VPC} in the {i Amazon RDS User Guide}.\n\n\
        \ This setting is required for RDS Custom DB instances."]
  backup_target : string_ option;
      [@ocaml.doc
        "The location where RDS stores automated backups and manual snapshots.\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- [local] for Dedicated Local Zones} {- [region] for Amazon Web Services Region}}"]
  max_allocated_storage : integer_optional option;
      [@ocaml.doc
        "The upper limit in gibibytes (GiB) to which Amazon RDS can automatically scale the \
         storage of the DB instance.\n\n\
        \ For more information about this setting, including limitations that apply to it, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_PIOPS.StorageTypes.html#USER_PIOPS.Autoscaling \
         } Managing capacity automatically with Amazon RDS storage autoscaling} in the {i Amazon \
         RDS User Guide}."]
  network_type : string_ option;
      [@ocaml.doc
        "The network type of the DB instance.\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- [IPV4]} {- [DUAL]}}\n\
        \ The network type is determined by the {!type-db_subnet_group} specified for read \
         replica. A {!type-db_subnet_group} can support only the IPv4 protocol or the IPv4 and the \
         IPv6 protocols ([DUAL]).\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_VPC.WorkingWithRDSInstanceinaVPC.html \
         } Working with a DB instance in a VPC} in the {i Amazon RDS User Guide.}"]
  enable_customer_owned_ip : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to enable a customer-owned IP address (CoIP) for an RDS on Outposts \
         read replica.\n\n\
        \ A {i CoIP} provides local or external connectivity to resources in your Outpost subnets \
         through your on-premises network. For some use cases, a CoIP can provide lower latency \
         for connections to the read replica from outside of its virtual private cloud (VPC) on \
         your local network.\n\n\
        \ For more information about RDS on Outposts, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/rds-on-outposts.html }Working with \
         Amazon RDS on Amazon Web Services Outposts} in the {i Amazon RDS User Guide}.\n\n\
        \ For more information about CoIPs, see {{: \
         https://docs.aws.amazon.com/outposts/latest/userguide/routing.html#ip-addressing \
         }Customer-owned IP addresses} in the {i Amazon Web Services Outposts User Guide}."]
  replica_mode : replica_mode option;
      [@ocaml.doc
        "The open mode of the replica database.\n\n\
        \ This parameter is only supported for Db2 DB instances and Oracle DB instances.\n\n\
        \ \n\
         {ul {- {b Db2} Standby DB replicas are included in Db2 Advanced Edition (AE), Db2 \
         Community Edition (CE), and Db2 Standard Edition (SE). The main use case for standby \
         replicas is cross-Region disaster recovery. Because it doesn't accept user connections, a \
         standby replica can't serve a read-only workload.\n\n\
        \ You can create a combination of standby and read-only DB replicas for the same primary \
         DB instance. For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/db2-replication.html }Working with \
         replicas for Amazon RDS for Db2} in the {i Amazon RDS User Guide}.\n\n\
        \ To create standby DB replicas for RDS for Db2, set this parameter to [mounted].} {- {b \
         Oracle} Mounted DB replicas are included in Oracle Database Enterprise Edition. The main \
         use case for mounted replicas is cross-Region disaster recovery. The primary database \
         doesn't use Active Data Guard to transmit information to the mounted replica. Because it \
         doesn't accept user connections, a mounted replica can't serve a read-only workload.\n\n\
        \ You can create a combination of mounted and read-only DB replicas for the same primary \
         DB instance. For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/oracle-read-replicas.html }Working \
         with read replicas for Amazon RDS for Oracle} in the {i Amazon RDS User Guide}.\n\n\
        \ For RDS Custom, you must specify this parameter and set it to [mounted]. The value won't \
         be set by default. After replica creation, you can manage the open mode manually.}}"]
  domain_dns_ips : string_list option;
      [@ocaml.doc
        "The IPv4 DNS IP addresses of your primary and secondary Active Directory domain \
         controllers.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Two IP addresses must be provided. If there isn't a secondary domain controller, \
         use the IP address of the primary domain controller for both entries in the list.}}\n\
        \ Example: [123.124.125.126,234.235.236.237]"]
  domain_auth_secret_arn : string_ option;
      [@ocaml.doc
        "The ARN for the Secrets Manager secret with the credentials for the user joining the \
         domain.\n\n\
        \ Example: \
         [arn:aws:secretsmanager:region:account-number:secret:myselfmanagedADtestsecret-123456]"]
  domain_ou : string_ option;
      [@ocaml.doc
        "The Active Directory organizational unit for your DB instance to join.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be in the distinguished name format.} {- Can't be longer than 64 characters.}}\n\
        \ Example: [OU=mymanagedADtestOU,DC=mymanagedADtest,DC=mymanagedAD,DC=mydomain]"]
  domain_fqdn : string_ option;
      [@ocaml.doc
        "The fully qualified domain name (FQDN) of an Active Directory domain.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Can't be longer than 64 characters.}}\n\
        \ Example: [mymanagedADtest.mymanagedAD.mydomain]"]
  domain_iam_role_name : string_ option;
      [@ocaml.doc
        "The name of the IAM role to use when making API calls to the Directory Service.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances."]
  domain : string_ option;
      [@ocaml.doc
        "The Active Directory directory ID to create the DB instance in. Currently, only MySQL, \
         Microsoft SQL Server, Oracle, and PostgreSQL DB instances can be created in an Active \
         Directory Domain.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/kerberos-authentication.html } \
         Kerberos Authentication} in the {i Amazon RDS User Guide}.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances."]
  deletion_protection : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to enable deletion protection for the DB instance. The database can't \
         be deleted when deletion protection is enabled. By default, deletion protection isn't \
         enabled. For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_DeleteInstance.html } \
         Deleting a DB Instance}."]
  use_default_processor_features : boolean_optional option;
      [@ocaml.doc
        "Specifies whether the DB instance class of the DB instance uses its default processor \
         features.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances."]
  processor_features : processor_feature_list option;
      [@ocaml.doc
        "The number of CPU cores and the number of threads per core for the DB instance class of \
         the DB instance.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances."]
  enable_cloudwatch_logs_exports : log_type_list option;
      [@ocaml.doc
        "The list of logs that the new DB instance is to export to CloudWatch Logs. The values in \
         the list depend on the DB engine being used. For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_LogAccess.html#USER_LogAccess.Procedural.UploadtoCloudWatch \
         }Publishing Database Logs to Amazon CloudWatch Logs } in the {i Amazon RDS User Guide}.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances."]
  performance_insights_retention_period : integer_optional option;
      [@ocaml.doc
        "The number of days to retain Performance Insights data.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances.\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- [7]} {- {i month} * 31, where {i month} is a number of months from 1-23. Examples: \
         [93] (3 months * 31), [341] (11 months * 31), [589] (19 months * 31)} {- [731]}}\n\
        \ Default: [7] days\n\n\
        \ If you specify a retention period that isn't valid, such as [94], Amazon RDS returns an \
         error."]
  performance_insights_kms_key_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services KMS key identifier for encryption of Performance Insights data.\n\n\
        \ The Amazon Web Services KMS key identifier is the key ARN, key ID, alias ARN, or alias \
         name for the KMS key.\n\n\
        \ If you do not specify a value for \
         {!type-create_db_instance_read_replica_message.performance_insights_kms_key_id}, then \
         Amazon RDS uses your default KMS key. There is a default KMS key for your Amazon Web \
         Services account. Your Amazon Web Services account has a different default KMS key for \
         each Amazon Web Services Region.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances."]
  enable_performance_insights : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to enable Performance Insights for the read replica.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_PerfInsights.html }Using \
         Amazon Performance Insights} in the {i Amazon RDS User Guide}.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances."]
  database_insights_mode : database_insights_mode option;
      [@ocaml.doc
        "The mode of Database Insights to enable for the read replica.\n\n\
        \  This setting isn't supported."]
  enable_iam_database_authentication : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to enable mapping of Amazon Web Services Identity and Access Management \
         (IAM) accounts to database accounts. By default, mapping isn't enabled.\n\n\
        \ For more information about IAM database authentication, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/UsingWithRDS.IAMDBAuth.html } IAM \
         Database Authentication for MySQL and PostgreSQL} in the {i Amazon RDS User Guide}.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances."]
  pre_signed_url : sensitive_string option;
      [@ocaml.doc
        "When you are creating a read replica from one Amazon Web Services GovCloud (US) Region to \
         another or from one China Amazon Web Services Region to another, the URL that contains a \
         Signature Version 4 signed request for the [CreateDBInstanceReadReplica] API operation in \
         the source Amazon Web Services Region that contains the source DB instance.\n\n\
        \ This setting applies only to Amazon Web Services GovCloud (US) Regions and China Amazon \
         Web Services Regions. It's ignored in other Amazon Web Services Regions.\n\n\
        \ This setting applies only when replicating from a source DB {i instance}. Source DB \
         clusters aren't supported in Amazon Web Services GovCloud (US) Regions and China Amazon \
         Web Services Regions.\n\n\
        \ You must specify this parameter when you create an encrypted read replica from another \
         Amazon Web Services Region by using the Amazon RDS API. Don't specify \
         {!type-create_db_instance_read_replica_message.pre_signed_url} when you are creating an \
         encrypted read replica in the same Amazon Web Services Region.\n\n\
        \ The presigned URL must be a valid request for the [CreateDBInstanceReadReplica] API \
         operation that can run in the source Amazon Web Services Region that contains the \
         encrypted source DB instance. The presigned URL request must contain the following \
         parameter values:\n\n\
        \ \n\
         {ul {- [DestinationRegion] - The Amazon Web Services Region that the encrypted read \
         replica is created in. This Amazon Web Services Region is the same one where the \
         [CreateDBInstanceReadReplica] operation is called that contains this presigned URL.\n\n\
        \ For example, if you create an encrypted DB instance in the us-west-1 Amazon Web Services \
         Region, from a source DB instance in the us-east-2 Amazon Web Services Region, then you \
         call the [CreateDBInstanceReadReplica] operation in the us-east-1 Amazon Web Services \
         Region and provide a presigned URL that contains a call to the \
         [CreateDBInstanceReadReplica] operation in the us-west-2 Amazon Web Services Region. For \
         this example, the [DestinationRegion] in the presigned URL must be set to the us-east-1 \
         Amazon Web Services Region.} {- \
         {!type-create_db_instance_read_replica_message.kms_key_id} - The KMS key identifier for \
         the key to use to encrypt the read replica in the destination Amazon Web Services Region. \
         This is the same identifier for both the [CreateDBInstanceReadReplica] operation that is \
         called in the destination Amazon Web Services Region, and the operation contained in the \
         presigned URL.} {- \
         {!type-create_db_instance_read_replica_message.source_db_instance_identifier} - The DB \
         instance identifier for the encrypted DB instance to be replicated. This identifier must \
         be in the Amazon Resource Name (ARN) format for the source Amazon Web Services Region. \
         For example, if you are creating an encrypted read replica from a DB instance in the \
         us-west-2 Amazon Web Services Region, then your \
         {!type-create_db_instance_read_replica_message.source_db_instance_identifier} looks like \
         the following example: \
         [arn:aws:rds:us-west-2:123456789012:instance:mysql-instance1-20161115].}}\n\
        \ To learn how to generate a Signature Version 4 signed request, see {{: \
         https://docs.aws.amazon.com/AmazonS3/latest/API/sigv4-query-string-auth.html \
         }Authenticating Requests: Using Query Parameters (Amazon Web Services Signature Version \
         4)} and {{: https://docs.aws.amazon.com/general/latest/gr/signature-version-4.html \
         }Signature Version 4 Signing Process}.\n\n\
        \  If you are using an Amazon Web Services SDK tool or the CLI, you can specify \
         {!type-source_region} (or [--source-region] for the CLI) instead of specifying \
         {!type-create_db_instance_read_replica_message.pre_signed_url} manually. Specifying \
         {!type-source_region} autogenerates a presigned URL that is a valid request for the \
         operation that can run in the source Amazon Web Services Region.\n\n\
        \  This setting doesn't apply to RDS Custom DB instances."]
  kms_key_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services KMS key identifier for an encrypted read replica.\n\n\
        \ The Amazon Web Services KMS key identifier is the key ARN, key ID, alias ARN, or alias \
         name for the KMS key.\n\n\
        \ If you create an encrypted read replica in the same Amazon Web Services Region as the \
         source DB instance or Multi-AZ DB cluster, don't specify a value for this parameter. A \
         read replica in the same Amazon Web Services Region is always encrypted with the same KMS \
         key as the source DB instance or cluster.\n\n\
        \ If you create an encrypted read replica in a different Amazon Web Services Region, then \
         you must specify a KMS key identifier for the destination Amazon Web Services Region. KMS \
         keys are specific to the Amazon Web Services Region that they are created in, and you \
         can't use KMS keys from one Amazon Web Services Region in another Amazon Web Services \
         Region.\n\n\
        \ You can't create an encrypted read replica from an unencrypted DB instance or Multi-AZ \
         DB cluster.\n\n\
        \ This setting doesn't apply to RDS Custom, which uses the same KMS key as the primary \
         replica."]
  monitoring_role_arn : string_ option;
      [@ocaml.doc
        "The ARN for the IAM role that permits RDS to send enhanced monitoring metrics to Amazon \
         CloudWatch Logs. For example, [arn:aws:iam:123456789012:role/emaccess]. For information \
         on creating a monitoring role, go to {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_Monitoring.html#USER_Monitoring.OS.IAMRole \
         }To create an IAM role for Amazon RDS Enhanced Monitoring} in the {i Amazon RDS User \
         Guide}.\n\n\
        \ If {!type-create_db_instance_read_replica_message.monitoring_interval} is set to a value \
         other than 0, then you must supply a \
         {!type-create_db_instance_read_replica_message.monitoring_role_arn} value.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances."]
  monitoring_interval : integer_optional option;
      [@ocaml.doc
        "The interval, in seconds, between points when Enhanced Monitoring metrics are collected \
         for the read replica. To disable collection of Enhanced Monitoring metrics, specify [0]. \
         The default is [0].\n\n\
        \ If {!type-create_db_instance_read_replica_message.monitoring_role_arn} is specified, \
         then you must set {!type-create_db_instance_read_replica_message.monitoring_interval} to \
         a value other than [0].\n\n\
        \ This setting doesn't apply to RDS Custom DB instances.\n\n\
        \ Valid Values: [0, 1, 5, 10, 15, 30, 60] \n\n\
        \ Default: [0]"]
  copy_tags_to_snapshot : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to copy all tags from the read replica to snapshots of the read \
         replica. By default, tags aren't copied."]
  storage_type : string_ option;
      [@ocaml.doc
        "The storage type to associate with the read replica.\n\n\
        \ If you specify [io1], [io2], or [gp3], you must also include a value for the \
         {!type-create_db_instance_read_replica_message.iops} parameter.\n\n\
        \ Valid Values: [gp2 | gp3 | io1 | io2 | standard] \n\n\
        \ Default: [io1] if the {!type-create_db_instance_read_replica_message.iops} parameter is \
         specified. Otherwise, [gp3]."]
  vpc_security_group_ids : vpc_security_group_id_list option;
      [@ocaml.doc
        "A list of Amazon EC2 VPC security groups to associate with the read replica.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances.\n\n\
        \ Default: The default EC2 VPC security group for the DB subnet group's VPC."]
  db_subnet_group_name : string_ option;
      [@ocaml.doc
        "A DB subnet group for the DB instance. The new DB instance is created in the VPC \
         associated with the DB subnet group. If no DB subnet group is specified, then the new DB \
         instance isn't created in a VPC.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If supplied, must match the name of an existing DB subnet group.} {- The specified \
         DB subnet group must be in the same Amazon Web Services Region in which the operation is \
         running.} {- All read replicas in one Amazon Web Services Region that are created from \
         the same source DB instance must either:\n\n\
        \ \n\
         {ul {- Specify DB subnet groups from the same VPC. All these read replicas are created in \
         the same VPC.} {- Not specify a DB subnet group. All these read replicas are created \
         outside of any VPC.}}}}\n\
        \ Example: [mydbsubnetgroup]"]
  tags : tag_list option; [@ocaml.doc ""]
  publicly_accessible : boolean_optional option;
      [@ocaml.doc
        "Specifies whether the DB instance is publicly accessible.\n\n\
        \ When the DB cluster is publicly accessible, its Domain Name System (DNS) endpoint \
         resolves to the private IP address from within the DB cluster's virtual private cloud \
         (VPC). It resolves to the public IP address from outside of the DB cluster's VPC. Access \
         to the DB cluster is ultimately controlled by the security group it uses. That public \
         access isn't permitted if the security group assigned to the DB cluster doesn't permit \
         it.\n\n\
        \ When the DB instance isn't publicly accessible, it is an internal DB instance with a DNS \
         name that resolves to a private IP address.\n\n\
        \ For more information, see [CreateDBInstance]."]
  db_parameter_group_name : string_ option;
      [@ocaml.doc
        "The name of the DB parameter group to associate with this read replica DB instance.\n\n\
        \ For the Db2 DB engine, if your source DB instance uses the bring your own license (BYOL) \
         model, then a custom parameter group must be associated with the replica. For a same \
         Amazon Web Services Region replica, if you don't specify a custom parameter group, Amazon \
         RDS associates the custom parameter group associated with the source DB instance. For a \
         cross-Region replica, you must specify a custom parameter group. This custom parameter \
         group must include your IBM Site ID and IBM Customer ID. For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/db2-licensing.html#db2-prereqs-ibm-info \
         }IBM IDs for bring your own license (BYOL) for Db2}. \n\n\
        \ For Single-AZ or Multi-AZ DB instance read replica instances, if you don't specify a \
         value for {!type-create_db_instance_read_replica_message.db_parameter_group_name}, then \
         Amazon RDS uses the {!type-db_parameter_group} of the source DB instance for a same \
         Region read replica, or the default {!type-db_parameter_group} for the specified DB \
         engine for a cross-Region read replica.\n\n\
        \ For Multi-AZ DB cluster same Region read replica instances, if you don't specify a value \
         for {!type-create_db_instance_read_replica_message.db_parameter_group_name}, then Amazon \
         RDS uses the default {!type-db_parameter_group}.\n\n\
        \ Specifying a parameter group for this operation is only supported for MySQL DB instances \
         for cross-Region read replicas, for Multi-AZ DB cluster read replica instances, for Db2 \
         DB instances, and for Oracle DB instances. It isn't supported for MySQL DB instances for \
         same Region read replicas or for RDS Custom.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be 1 to 255 letters, numbers, or hyphens.} {- First character must be a \
         letter.} {- Can't end with a hyphen or contain two consecutive hyphens.}}"]
  option_group_name : string_ option;
      [@ocaml.doc
        "The option group to associate the DB instance with. If not specified, RDS uses the option \
         group associated with the source DB instance or cluster.\n\n\
        \  For SQL Server, you must use the option group associated with the source.\n\n\
        \  This setting doesn't apply to RDS Custom DB instances."]
  storage_throughput : integer_optional option;
      [@ocaml.doc
        "Specifies the storage throughput value for the read replica.\n\n\
        \ This setting doesn't apply to RDS Custom or Amazon Aurora DB instances."]
  iops : integer_optional option;
      [@ocaml.doc
        "The amount of Provisioned IOPS (input/output operations per second) to initially allocate \
         for the DB instance."]
  auto_minor_version_upgrade : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to automatically apply minor engine upgrades to the read replica during \
         the maintenance window.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances.\n\n\
        \ Default: Inherits the value from the source DB instance.\n\n\
        \ For more information about automatic minor version upgrades, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_UpgradeDBInstance.Upgrading.html#USER_UpgradeDBInstance.Upgrading.AutoMinorVersionUpgrades \
         }Automatically upgrading the minor engine version}."]
  multi_a_z : boolean_optional option;
      [@ocaml.doc
        "Specifies whether the read replica is in a Multi-AZ deployment.\n\n\
        \ You can create a read replica as a Multi-AZ DB instance. RDS creates a standby of your \
         replica in another Availability Zone for failover support for the replica. Creating your \
         read replica as a Multi-AZ DB instance is independent of whether the source is a Multi-AZ \
         DB instance or a Multi-AZ DB cluster.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances."]
  port : integer_optional option;
      [@ocaml.doc
        "The port number that the DB instance uses for connections.\n\n\
        \ Valid Values: [1150-65535] \n\n\
        \ Default: Inherits the value from the source DB instance."]
  availability_zone : string_ option;
      [@ocaml.doc
        "The Availability Zone (AZ) where the read replica will be created.\n\n\
        \ Default: A random, system-chosen Availability Zone in the endpoint's Amazon Web Services \
         Region.\n\n\
        \ Example: [us-east-1d]"]
  db_instance_class : string_ option;
      [@ocaml.doc
        "The compute and memory capacity of the read replica, for example db.m4.large. Not all DB \
         instance classes are available in all Amazon Web Services Regions, or for all database \
         engines. For the full list of DB instance classes, and availability for your engine, see \
         {{: https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Concepts.DBInstanceClass.html \
         }DB Instance Class} in the {i Amazon RDS User Guide}.\n\n\
        \ Default: Inherits the value from the source DB instance."]
  source_db_instance_identifier : string_ option;
      [@ocaml.doc
        "The identifier of the DB instance that will act as the source for the read replica. Each \
         DB instance can have up to 15 read replicas, except for the following engines:\n\n\
        \ \n\
         {ul {- Db2 - Can have up to three replicas.} {- Oracle - Can have up to five read \
         replicas.} {- SQL Server - Can have up to five read replicas.}}\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be the identifier of an existing Db2, MariaDB, MySQL, Oracle, PostgreSQL, or \
         SQL Server DB instance.} {- Can't be specified if the \
         {!type-create_db_instance_read_replica_message.source_db_cluster_identifier} parameter is \
         also specified.} {- For the limitations of Oracle read replicas, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/oracle-read-replicas.limitations.html#oracle-read-replicas.limitations.versions-and-licenses \
         }Version and licensing considerations for RDS for Oracle replicas} in the {i Amazon RDS \
         User Guide}.} {- For the limitations of SQL Server read replicas, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/SQLServer.ReadReplicas.html#SQLServer.ReadReplicas.Limitations \
         }Read replica limitations with SQL Server} in the {i Amazon RDS User Guide}.} {- The \
         specified DB instance must have automatic backups enabled, that is, its backup retention \
         period must be greater than 0.} {- If the source DB instance is in the same Amazon Web \
         Services Region as the read replica, specify a valid DB instance identifier.} {- If the \
         source DB instance is in a different Amazon Web Services Region from the read replica, \
         specify a valid DB instance ARN. For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_Tagging.ARN.html#USER_Tagging.ARN.Constructing \
         }Constructing an ARN for Amazon RDS} in the {i Amazon RDS User Guide}. This doesn't apply \
         to SQL Server or RDS Custom, which don't support cross-Region replicas.}}"]
  db_instance_identifier : string_;
      [@ocaml.doc
        "The DB instance identifier of the read replica. This identifier is the unique key that \
         identifies a DB instance. This parameter is stored as a lowercase string."]
}
[@@ocaml.doc ""]

type nonrec create_db_instance_message = {
  master_user_authentication_type : master_user_authentication_type option;
      [@ocaml.doc
        "Specifies the authentication type for the master user. With IAM master user \
         authentication, you can configure the master DB user with IAM database authentication \
         when you create a DB instance.\n\n\
        \ You can specify one of the following values:\n\n\
        \ \n\
         {ul {- [password] - Use standard database authentication with a password.} {- \
         [iam-db-auth] - Use IAM database authentication for the master user.}}\n\
        \ This option is only valid for RDS for PostgreSQL and Aurora PostgreSQL engines."]
  tag_specifications : tag_specification_list option;
      [@ocaml.doc
        "Tags to assign to resources associated with the DB instance.\n\n\
        \ Valid Values: \n\n\
        \ \n\
         {ul {- [auto-backup] - The DB instance's automated backup.}}"]
  additional_storage_volumes : additional_storage_volumes_list option;
      [@ocaml.doc
        "A list of additional storage volumes to create for the DB instance. You can create up to \
         three additional storage volumes using the names [rdsdbdata2], [rdsdbdata3], and \
         [rdsdbdata4]. Additional storage volumes are supported for RDS for Oracle and RDS for SQL \
         Server DB instances only."]
  engine_lifecycle_support : string_ option;
      [@ocaml.doc
        "The life cycle type for this DB instance.\n\n\
        \  By default, this value is set to [open-source-rds-extended-support], which enrolls your \
         DB instance into Amazon RDS Extended Support. At the end of standard support, you can \
         avoid charges for Extended Support by setting the value to \
         [open-source-rds-extended-support-disabled]. In this case, creating the DB instance will \
         fail if the DB major version is past its end of standard support date.\n\n\
        \  This setting applies only to RDS for MySQL and RDS for PostgreSQL. For Amazon Aurora DB \
         instances, the life cycle type is managed by the DB cluster.\n\n\
        \ You can use this setting to enroll your DB instance into Amazon RDS Extended Support. \
         With RDS Extended Support, you can run the selected major engine version on your DB \
         instance past the end of standard support for that engine version. For more information, \
         see {{: https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/extended-support.html \
         }Amazon RDS Extended Support with Amazon RDS} in the {i Amazon RDS User Guide}.\n\n\
        \ Valid Values: [open-source-rds-extended-support | \
         open-source-rds-extended-support-disabled] \n\n\
        \ Default: [open-source-rds-extended-support]"]
  dedicated_log_volume : boolean_optional option;
      [@ocaml.doc "Indicates whether the DB instance has a dedicated log volume (DLV) enabled."]
  multi_tenant : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to use the multi-tenant configuration or the single-tenant \
         configuration (default). This parameter only applies to RDS for Oracle container database \
         (CDB) engines.\n\n\
        \ Note the following restrictions: \n\n\
        \ \n\
         {ul {- The DB engine that you specify in the request must support the multi-tenant \
         configuration. If you attempt to enable the multi-tenant configuration on a DB engine \
         that doesn't support it, the request fails.} {- If you specify the multi-tenant \
         configuration when you create your DB instance, you can't later modify this DB instance \
         to use the single-tenant configuration.}}"]
  master_user_secret_kms_key_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services KMS key identifier to encrypt a secret that is automatically \
         generated and managed in Amazon Web Services Secrets Manager.\n\n\
        \ This setting is valid only if the master user password is managed by RDS in Amazon Web \
         Services Secrets Manager for the DB instance.\n\n\
        \ The Amazon Web Services KMS key identifier is the key ARN, key ID, alias ARN, or alias \
         name for the KMS key. To use a KMS key in a different Amazon Web Services account, \
         specify the key ARN or alias ARN.\n\n\
        \ If you don't specify {!type-create_db_instance_message.master_user_secret_kms_key_id}, \
         then the [aws/secretsmanager] KMS key is used to encrypt the secret. If the secret is in \
         a different Amazon Web Services account, then you can't use the [aws/secretsmanager] KMS \
         key to encrypt the secret, and you must use a customer managed KMS key.\n\n\
        \ There is a default KMS key for your Amazon Web Services account. Your Amazon Web \
         Services account has a different default KMS key for each Amazon Web Services Region."]
  manage_master_user_password : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to manage the master user password with Amazon Web Services Secrets \
         Manager.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/rds-secrets-manager.html }Password \
         management with Amazon Web Services Secrets Manager} in the {i Amazon RDS User Guide.} \n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Can't manage the master user password with Amazon Web Services Secrets Manager if \
         {!type-create_db_instance_message.master_user_password} is specified.}}"]
  ca_certificate_identifier : string_ option;
      [@ocaml.doc
        "The CA certificate identifier to use for the DB instance's server certificate.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/UsingWithRDS.SSL.html }Using \
         SSL/TLS to encrypt a connection to a DB instance} in the {i Amazon RDS User Guide} and \
         {{: https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/UsingWithRDS.SSL.html } \
         Using SSL/TLS to encrypt a connection to a DB cluster} in the {i Amazon Aurora User \
         Guide}."]
  db_system_id : string_ option;
      [@ocaml.doc
        "The Oracle system identifier (SID), which is the name of the Oracle database instance \
         that manages your database files. In this context, the term \"Oracle database instance\" \
         refers exclusively to the system global area (SGA) and Oracle background processes. If \
         you don't specify a SID, the value defaults to [RDSCDB]. The Oracle SID is also the name \
         of your CDB."]
  custom_iam_instance_profile : string_ option;
      [@ocaml.doc
        "The instance profile associated with the underlying Amazon EC2 instance of an RDS Custom \
         DB instance.\n\n\
        \ This setting is required for RDS Custom.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- The profile must exist in your account.} {- The profile must have an IAM role that \
         Amazon EC2 has permissions to assume.} {- The instance profile name and the associated \
         IAM role name must start with the prefix [AWSRDSCustom].}}\n\
        \ For the list of permissions required for the IAM role, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/custom-setup-orcl.html#custom-setup-orcl.iam-vpc \
         } Configure IAM and your VPC} in the {i Amazon RDS User Guide}."]
  backup_target : string_ option;
      [@ocaml.doc
        "The location for storing automated backups and manual snapshots.\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- [local] (Dedicated Local Zone)} {- [outposts] (Amazon Web Services Outposts)} {- \
         [region] (Amazon Web Services Region)}}\n\
        \ Default: [region] \n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/rds-on-outposts.html }Working with \
         Amazon RDS on Amazon Web Services Outposts} in the {i Amazon RDS User Guide}."]
  network_type : string_ option;
      [@ocaml.doc
        "The network type of the DB instance.\n\n\
        \ The network type is determined by the {!type-db_subnet_group} specified for the DB \
         instance. A {!type-db_subnet_group} can support only the IPv4 protocol or the IPv4 and \
         the IPv6 protocols ([DUAL]).\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_VPC.WorkingWithRDSInstanceinaVPC.html \
         } Working with a DB instance in a VPC} in the {i Amazon RDS User Guide.} \n\n\
        \ Valid Values: [IPV4 | DUAL]"]
  enable_customer_owned_ip : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to enable a customer-owned IP address (CoIP) for an RDS on Outposts DB \
         instance.\n\n\
        \ A {i CoIP} provides local or external connectivity to resources in your Outpost subnets \
         through your on-premises network. For some use cases, a CoIP can provide lower latency \
         for connections to the DB instance from outside of its virtual private cloud (VPC) on \
         your local network.\n\n\
        \ For more information about RDS on Outposts, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/rds-on-outposts.html }Working with \
         Amazon RDS on Amazon Web Services Outposts} in the {i Amazon RDS User Guide}.\n\n\
        \ For more information about CoIPs, see {{: \
         https://docs.aws.amazon.com/outposts/latest/userguide/routing.html#ip-addressing \
         }Customer-owned IP addresses} in the {i Amazon Web Services Outposts User Guide}."]
  max_allocated_storage : integer_optional option;
      [@ocaml.doc
        "The upper limit in gibibytes (GiB) to which Amazon RDS can automatically scale the \
         storage of the DB instance.\n\n\
        \ For more information about this setting, including limitations that apply to it, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_PIOPS.StorageTypes.html#USER_PIOPS.Autoscaling \
         } Managing capacity automatically with Amazon RDS storage autoscaling} in the {i Amazon \
         RDS User Guide}.\n\n\
        \ This setting doesn't apply to the following DB instances:\n\n\
        \ \n\
         {ul {- Amazon Aurora (Storage is managed by the DB cluster.)} {- RDS Custom}}"]
  deletion_protection : boolean_optional option;
      [@ocaml.doc
        "Specifies whether the DB instance has deletion protection enabled. The database can't be \
         deleted when deletion protection is enabled. By default, deletion protection isn't \
         enabled. For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_DeleteInstance.html } \
         Deleting a DB Instance}.\n\n\
        \ This setting doesn't apply to Amazon Aurora DB instances. You can enable or disable \
         deletion protection for the DB cluster. For more information, see [CreateDBCluster]. DB \
         instances in a DB cluster can be deleted even when deletion protection is enabled for the \
         DB cluster."]
  processor_features : processor_feature_list option;
      [@ocaml.doc
        "The number of CPU cores and the number of threads per core for the DB instance class of \
         the DB instance.\n\n\
        \ This setting doesn't apply to Amazon Aurora or RDS Custom DB instances."]
  enable_cloudwatch_logs_exports : log_type_list option;
      [@ocaml.doc
        "The list of log types to enable for exporting to CloudWatch Logs. For more information, \
         see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_LogAccess.html#USER_LogAccess.Procedural.UploadtoCloudWatch \
         } Publishing Database Logs to Amazon CloudWatch Logs} in the {i Amazon RDS User Guide}.\n\n\
        \ This setting doesn't apply to the following DB instances:\n\n\
        \ \n\
         {ul {- Amazon Aurora (CloudWatch Logs exports are managed by the DB cluster.)} {- RDS \
         Custom}}\n\
        \ The following values are valid for each DB engine:\n\n\
        \ \n\
         {ul {- RDS for Db2 - [diag.log | notify.log | iam-db-auth-error]} {- RDS for MariaDB - \
         [audit | error | general | slowquery | iam-db-auth-error]} {- RDS for Microsoft SQL \
         Server - [agent | error]} {- RDS for MySQL - [audit | error | general | slowquery | \
         iam-db-auth-error]} {- RDS for Oracle - [alert | audit | listener | trace | oemagent]} {- \
         RDS for PostgreSQL - [postgresql | upgrade | iam-db-auth-error]}}"]
  performance_insights_retention_period : integer_optional option;
      [@ocaml.doc
        "The number of days to retain Performance Insights data.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances.\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- [7]} {- {i month} * 31, where {i month} is a number of months from 1-23. Examples: \
         [93] (3 months * 31), [341] (11 months * 31), [589] (19 months * 31)} {- [731]}}\n\
        \ Default: [7] days\n\n\
        \ If you specify a retention period that isn't valid, such as [94], Amazon RDS returns an \
         error."]
  performance_insights_kms_key_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services KMS key identifier for encryption of Performance Insights data.\n\n\
        \ The Amazon Web Services KMS key identifier is the key ARN, key ID, alias ARN, or alias \
         name for the KMS key.\n\n\
        \ If you don't specify a value for \
         {!type-create_db_instance_message.performance_insights_kms_key_id}, then Amazon RDS uses \
         your default KMS key. There is a default KMS key for your Amazon Web Services account. \
         Your Amazon Web Services account has a different default KMS key for each Amazon Web \
         Services Region.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances."]
  enable_performance_insights : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to enable Performance Insights for the DB instance. For more \
         information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_PerfInsights.html }Using \
         Amazon Performance Insights} in the {i Amazon RDS User Guide}.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances."]
  database_insights_mode : database_insights_mode option;
      [@ocaml.doc
        "The mode of Database Insights to enable for the DB instance.\n\n\
        \  Aurora DB instances inherit this value from the DB cluster, so you can't change this \
         value."]
  enable_iam_database_authentication : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to enable mapping of Amazon Web Services Identity and Access Management \
         (IAM) accounts to database accounts. By default, mapping isn't enabled.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/UsingWithRDS.IAMDBAuth.html } IAM \
         Database Authentication for MySQL and PostgreSQL} in the {i Amazon RDS User Guide}.\n\n\
        \ This setting doesn't apply to the following DB instances:\n\n\
        \ \n\
         {ul {- Amazon Aurora (Mapping Amazon Web Services IAM accounts to database accounts is \
         managed by the DB cluster.)} {- RDS Custom}}"]
  timezone : string_ option;
      [@ocaml.doc
        "The time zone of the DB instance. The time zone parameter is currently supported only by \
         {{: https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/db2-time-zone }RDS for Db2} \
         and {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/CHAP_SQLServer.html#SQLServer.Concepts.General.TimeZone \
         }RDS for SQL Server}."]
  promotion_tier : integer_optional option;
      [@ocaml.doc
        "The order of priority in which an Aurora Replica is promoted to the primary instance \
         after a failure of the existing primary instance. For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/Concepts.AuroraHighAvailability.html#Aurora.Managing.FaultTolerance \
         } Fault Tolerance for an Aurora DB Cluster} in the {i Amazon Aurora User Guide}.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances.\n\n\
        \ Default: [1] \n\n\
        \ Valid Values: [0 - 15]"]
  domain_iam_role_name : string_ option;
      [@ocaml.doc
        "The name of the IAM role to use when making API calls to the Directory Service.\n\n\
        \ This setting doesn't apply to the following DB instances:\n\n\
        \ \n\
         {ul {- Amazon Aurora (The domain is managed by the DB cluster.)} {- RDS Custom}}"]
  monitoring_role_arn : string_ option;
      [@ocaml.doc
        "The ARN for the IAM role that permits RDS to send enhanced monitoring metrics to Amazon \
         CloudWatch Logs. For example, [arn:aws:iam:123456789012:role/emaccess]. For information \
         on creating a monitoring role, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_Monitoring.OS.html#USER_Monitoring.OS.Enabling \
         }Setting Up and Enabling Enhanced Monitoring} in the {i Amazon RDS User Guide}.\n\n\
        \ If {!type-create_db_instance_message.monitoring_interval} is set to a value other than \
         [0], then you must supply a {!type-create_db_instance_message.monitoring_role_arn} \
         value.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances."]
  monitoring_interval : integer_optional option;
      [@ocaml.doc
        "The interval, in seconds, between points when Enhanced Monitoring metrics are collected \
         for the DB instance. To disable collection of Enhanced Monitoring metrics, specify [0].\n\n\
        \ If {!type-create_db_instance_message.monitoring_role_arn} is specified, then you must \
         set {!type-create_db_instance_message.monitoring_interval} to a value other than [0].\n\n\
        \ This setting doesn't apply to RDS Custom DB instances.\n\n\
        \ Valid Values: [0 | 1 | 5 | 10 | 15 | 30 | 60] \n\n\
        \ Default: [0]"]
  copy_tags_to_snapshot : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to copy tags from the DB instance to snapshots of the DB instance. By \
         default, tags are not copied.\n\n\
        \ This setting doesn't apply to Amazon Aurora DB instances. Copying tags to snapshots is \
         managed by the DB cluster. Setting this value for an Aurora DB instance has no effect on \
         the DB cluster setting."]
  domain_dns_ips : string_list option;
      [@ocaml.doc
        "The IPv4 DNS IP addresses of your primary and secondary Active Directory domain \
         controllers.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Two IP addresses must be provided. If there isn't a secondary domain controller, \
         use the IP address of the primary domain controller for both entries in the list.}}\n\
        \ Example: [123.124.125.126,234.235.236.237]"]
  domain_auth_secret_arn : string_ option;
      [@ocaml.doc
        "The ARN for the Secrets Manager secret with the credentials for the user joining the \
         domain.\n\n\
        \ Example: \
         [arn:aws:secretsmanager:region:account-number:secret:myselfmanagedADtestsecret-123456]"]
  domain_ou : string_ option;
      [@ocaml.doc
        "The Active Directory organizational unit for your DB instance to join.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be in the distinguished name format.} {- Can't be longer than 64 characters.}}\n\
        \ Example: [OU=mymanagedADtestOU,DC=mymanagedADtest,DC=mymanagedAD,DC=mydomain]"]
  domain_fqdn : string_ option;
      [@ocaml.doc
        "The fully qualified domain name (FQDN) of an Active Directory domain.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Can't be longer than 64 characters.}}\n\
        \ Example: [mymanagedADtest.mymanagedAD.mydomain]"]
  domain : string_ option;
      [@ocaml.doc
        "The Active Directory directory ID to create the DB instance in. Currently, you can create \
         only Db2, MySQL, Microsoft SQL Server, Oracle, and PostgreSQL DB instances in an Active \
         Directory Domain.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/kerberos-authentication.html } \
         Kerberos Authentication} in the {i Amazon RDS User Guide}.\n\n\
        \ This setting doesn't apply to the following DB instances:\n\n\
        \ \n\
         {ul {- Amazon Aurora (The domain is managed by the DB cluster.)} {- RDS Custom}}"]
  kms_key_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services KMS key identifier for an encrypted DB instance.\n\n\
        \ The Amazon Web Services KMS key identifier is the key ARN, key ID, alias ARN, or alias \
         name for the KMS key. To use a KMS key in a different Amazon Web Services account, \
         specify the key ARN or alias ARN.\n\n\
        \ This setting doesn't apply to Amazon Aurora DB instances. The Amazon Web Services KMS \
         key identifier is managed by the DB cluster. For more information, see \
         [CreateDBCluster].\n\n\
        \ If {!type-create_db_instance_message.storage_encrypted} is enabled, and you do not \
         specify a value for the {!type-create_db_instance_message.kms_key_id} parameter, then \
         Amazon RDS uses your default KMS key. There is a default KMS key for your Amazon Web \
         Services account. Your Amazon Web Services account has a different default KMS key for \
         each Amazon Web Services Region.\n\n\
        \ For Amazon RDS Custom, a KMS key is required for DB instances. For most RDS engines, if \
         you leave this parameter empty while enabling \
         {!type-create_db_instance_message.storage_encrypted}, the engine uses the default KMS \
         key. However, RDS Custom doesn't use the default key when this parameter is empty. You \
         must explicitly specify a key."]
  storage_encrypted : boolean_optional option;
      [@ocaml.doc
        "Specifes whether the DB instance is encrypted. By default, it isn't encrypted.\n\n\
        \ For RDS Custom DB instances, either enable this setting or leave it unset. Otherwise, \
         Amazon RDS reports an error.\n\n\
        \ This setting doesn't apply to Amazon Aurora DB instances. The encryption for DB \
         instances is managed by the DB cluster."]
  tde_credential_password : sensitive_string option;
      [@ocaml.doc
        "The password for the given ARN from the key store in order to access the device.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances."]
  tde_credential_arn : string_ option;
      [@ocaml.doc
        "The ARN from the key store with which to associate the instance for TDE encryption.\n\n\
        \ This setting doesn't apply to Amazon Aurora or RDS Custom DB instances."]
  storage_type : string_ option;
      [@ocaml.doc
        "The storage type to associate with the DB instance.\n\n\
        \ If you specify [io1], [io2], or [gp3], you must also include a value for the \
         {!type-create_db_instance_message.iops} parameter.\n\n\
        \ This setting doesn't apply to Amazon Aurora DB instances. Storage is managed by the DB \
         cluster.\n\n\
        \ Valid Values: [gp2 | gp3 | io1 | io2 | standard] \n\n\
        \ Default: [io1], if the {!type-create_db_instance_message.iops} parameter is specified. \
         Otherwise, [gp3]."]
  db_cluster_identifier : string_ option;
      [@ocaml.doc
        "The identifier of the DB cluster that this DB instance will belong to.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances."]
  tags : tag_list option; [@ocaml.doc "Tags to assign to the DB instance."]
  publicly_accessible : boolean_optional option;
      [@ocaml.doc
        "Specifies whether the DB instance is publicly accessible.\n\n\
        \ When the DB instance is publicly accessible and you connect from outside of the DB \
         instance's virtual private cloud (VPC), its domain name system (DNS) endpoint resolves to \
         the public IP address. When you connect from within the same VPC as the DB instance, the \
         endpoint resolves to the private IP address. Access to the DB instance is controlled by \
         its security group settings.\n\n\
        \ When the DB instance isn't publicly accessible, it is an internal DB instance with a DNS \
         name that resolves to a private IP address.\n\n\
        \ The default behavior when {!type-create_db_instance_message.publicly_accessible} is not \
         specified depends on whether a {!type-db_subnet_group} is specified.\n\n\
        \ If {!type-db_subnet_group} isn't specified, \
         {!type-create_db_instance_message.publicly_accessible} defaults to [false] for Aurora \
         instances and [true] for non-Aurora instances.\n\n\
        \ If {!type-db_subnet_group} is specified, \
         {!type-create_db_instance_message.publicly_accessible} defaults to [false] unless the \
         value of {!type-db_subnet_group} is [default], in which case \
         {!type-create_db_instance_message.publicly_accessible} defaults to [true].\n\n\
        \ If {!type-create_db_instance_message.publicly_accessible} is true and the VPC that the \
         {!type-db_subnet_group} is in doesn't have an internet gateway attached to it, Amazon RDS \
         returns an error."]
  nchar_character_set_name : string_ option;
      [@ocaml.doc
        "The name of the NCHAR character set for the Oracle DB instance.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances."]
  character_set_name : string_ option;
      [@ocaml.doc
        "For supported engines, the character set ({!type-character_set}) to associate the DB \
         instance with.\n\n\
        \ This setting doesn't apply to the following DB instances:\n\n\
        \ \n\
         {ul {- Amazon Aurora - The character set is managed by the DB cluster. For more \
         information, see [CreateDBCluster].} {- RDS Custom - However, if you need to change the \
         character set, you can change it on the database itself.}}"]
  option_group_name : string_ option;
      [@ocaml.doc
        "The option group to associate the DB instance with.\n\n\
        \ Permanent options, such as the TDE option for Oracle Advanced Security TDE, can't be \
         removed from an option group. Also, that option group can't be removed from a DB instance \
         after it is associated with a DB instance.\n\n\
        \ This setting doesn't apply to Amazon Aurora or RDS Custom DB instances."]
  storage_throughput : integer_optional option;
      [@ocaml.doc
        "The storage throughput value, in mebibyte per second (MiBps), for the DB instance.\n\n\
        \ This setting applies only to the [gp3] storage type.\n\n\
        \ This setting doesn't apply to Amazon Aurora or RDS Custom DB instances."]
  iops : integer_optional option;
      [@ocaml.doc
        "The amount of Provisioned IOPS (input/output operations per second) to initially allocate \
         for the DB instance. For information about valid IOPS values, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/CHAP_Storage.html }Amazon RDS DB \
         instance storage} in the {i Amazon RDS User Guide}.\n\n\
        \ This setting doesn't apply to Amazon Aurora DB instances. Storage is managed by the DB \
         cluster.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- For RDS for Db2, MariaDB, MySQL, Oracle, and PostgreSQL - Must be a multiple \
         between .5 and 50 of the storage amount for the DB instance.} {- For RDS for SQL Server - \
         Must be a multiple between 1 and 50 of the storage amount for the DB instance.}}"]
  license_model : string_ option;
      [@ocaml.doc
        "The license model information for this DB instance.\n\n\
        \  License models for RDS for Db2 require additional configuration. The bring your own \
         license (BYOL) model requires a custom parameter group and an Amazon Web Services License \
         Manager self-managed license. The Db2 license through Amazon Web Services Marketplace \
         model requires an Amazon Web Services Marketplace subscription. For more information, see \
         {{: https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/db2-licensing.html }Amazon RDS \
         for Db2 licensing options} in the {i Amazon RDS User Guide}.\n\n\
        \ The default for RDS for Db2 is [bring-your-own-license].\n\n\
        \  This setting doesn't apply to Amazon Aurora or RDS Custom DB instances.\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- RDS for Db2 - [bring-your-own-license | marketplace-license]} {- RDS for MariaDB - \
         [general-public-license]} {- RDS for Microsoft SQL Server - [license-included | \
         bring-your-own-media]} {- RDS for MySQL - [general-public-license]} {- RDS for Oracle - \
         [bring-your-own-license | license-included]} {- RDS for PostgreSQL - \
         [postgresql-license]}}"]
  auto_minor_version_upgrade : boolean_optional option;
      [@ocaml.doc
        "Specifies whether minor engine upgrades are applied automatically to the DB instance \
         during the maintenance window. By default, minor engine upgrades are applied \
         automatically.\n\n\
        \ If you create an RDS Custom DB instance, you must set \
         {!type-create_db_instance_message.auto_minor_version_upgrade} to [false].\n\n\
        \ For more information about automatic minor version upgrades, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_UpgradeDBInstance.Upgrading.html#USER_UpgradeDBInstance.Upgrading.AutoMinorVersionUpgrades \
         }Automatically upgrading the minor engine version}."]
  engine_version : string_ option;
      [@ocaml.doc
        "The version number of the database engine to use.\n\n\
        \ This setting doesn't apply to Amazon Aurora DB instances. The version number of the \
         database engine the DB instance uses is managed by the DB cluster.\n\n\
        \ For a list of valid engine versions, use the [DescribeDBEngineVersions] operation.\n\n\
        \ The following are the database engines and links to information about the major and \
         minor versions that are available with Amazon RDS. Not every database engine is available \
         for every Amazon Web Services Region.\n\n\
        \ \n\
         {ul {- {b Amazon RDS Custom for Oracle} A custom engine version (CEV) that you have \
         previously created. This setting is required for RDS Custom for Oracle. The CEV name has \
         the following format: 19.{i customized_string}. A valid CEV name is [19.my_cev1]. For \
         more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/custom-creating.html#custom-creating.create \
         } Creating an RDS Custom for Oracle DB instance} in the {i Amazon RDS User Guide}.} {- {b \
         Amazon RDS Custom for SQL Server} See {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/custom-reqs-limits-MS.html }RDS \
         Custom for SQL Server general requirements} in the {i Amazon RDS User Guide}.} {- {b RDS \
         for Db2} For information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/CHAP_Db2.html#Db2.Concepts.VersionMgmt \
         }Db2 on Amazon RDS versions} in the {i Amazon RDS User Guide}.} {- {b RDS for MariaDB} \
         For information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/CHAP_MariaDB.html#MariaDB.Concepts.VersionMgmt \
         }MariaDB on Amazon RDS versions} in the {i Amazon RDS User Guide}.} {- {b RDS for \
         Microsoft SQL Server} For information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/CHAP_SQLServer.html#SQLServer.Concepts.General.VersionSupport \
         }Microsoft SQL Server versions on Amazon RDS} in the {i Amazon RDS User Guide}.} {- {b \
         RDS for MySQL} For information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/CHAP_MySQL.html#MySQL.Concepts.VersionMgmt \
         }MySQL on Amazon RDS versions} in the {i Amazon RDS User Guide}.} {- {b RDS for Oracle} \
         For information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Appendix.Oracle.PatchComposition.html \
         }Oracle Database Engine release notes} in the {i Amazon RDS User Guide}.} {- {b RDS for \
         PostgreSQL} For information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/CHAP_PostgreSQL.html#PostgreSQL.Concepts \
         }Amazon RDS for PostgreSQL versions and extensions} in the {i Amazon RDS User Guide}.}}"]
  multi_a_z : boolean_optional option;
      [@ocaml.doc
        "Specifies whether the DB instance is a Multi-AZ deployment. You can't set the \
         {!type-create_db_instance_message.availability_zone} parameter if the DB instance is a \
         Multi-AZ deployment.\n\n\
        \ This setting doesn't apply to Amazon Aurora because the DB instance Availability Zones \
         (AZs) are managed by the DB cluster."]
  port : integer_optional option;
      [@ocaml.doc
        "The port number on which the database accepts connections.\n\n\
        \ This setting doesn't apply to Aurora DB instances. The port number is managed by the \
         cluster.\n\n\
        \ Valid Values: [1150-65535] \n\n\
        \ Default:\n\n\
        \ \n\
         {ul {- RDS for Db2 - [50000]} {- RDS for MariaDB - [3306]} {- RDS for Microsoft SQL \
         Server - [1433]} {- RDS for MySQL - [3306]} {- RDS for Oracle - [1521]} {- RDS for \
         PostgreSQL - [5432]}}\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- For RDS for Microsoft SQL Server, the value can't be [1234], [1434], [3260], \
         [3343], [3389], [47001], or [49152-49156].}}"]
  preferred_backup_window : string_ option;
      [@ocaml.doc
        "The daily time range during which automated backups are created if automated backups are \
         enabled, using the {!type-create_db_instance_message.backup_retention_period} parameter. \
         The default is a 30-minute window selected at random from an 8-hour block of time for \
         each Amazon Web Services Region. For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_WorkingWithAutomatedBackups.html#USER_WorkingWithAutomatedBackups.BackupWindow \
         }Backup window} in the {i Amazon RDS User Guide}.\n\n\
        \ This setting doesn't apply to Amazon Aurora DB instances. The daily time range for \
         creating automated backups is managed by the DB cluster.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be in the format [hh24:mi-hh24:mi].} {- Must be in Universal Coordinated Time \
         (UTC).} {- Must not conflict with the preferred maintenance window.} {- Must be at least \
         30 minutes.}}"]
  backup_retention_period : integer_optional option;
      [@ocaml.doc
        "The number of days for which automated backups are retained. Setting this parameter to a \
         positive number enables backups. Setting this parameter to [0] disables automated \
         backups.\n\n\
        \ This setting doesn't apply to Amazon Aurora DB instances. The retention period for \
         automated backups is managed by the DB cluster.\n\n\
        \ Default: [1] \n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be a value from 0 to 35.} {- Can't be set to 0 if the DB instance is a source \
         to read replicas.} {- Can't be set to 0 for an RDS Custom for Oracle DB instance.}}"]
  db_parameter_group_name : string_ option;
      [@ocaml.doc
        "The name of the DB parameter group to associate with this DB instance. If you don't \
         specify a value, then Amazon RDS uses the default DB parameter group for the specified DB \
         engine and version.\n\n\
        \ This setting doesn't apply to RDS Custom DB instances.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be 1 to 255 letters, numbers, or hyphens.} {- The first character must be a \
         letter.} {- Can't end with a hyphen or contain two consecutive hyphens.}}"]
  preferred_maintenance_window : string_ option;
      [@ocaml.doc
        "The time range each week during which system maintenance can occur. For more information, \
         see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_UpgradeDBInstance.Maintenance.html#Concepts.DBMaintenance \
         }Amazon RDS Maintenance Window} in the {i Amazon RDS User Guide.} \n\n\
        \ The default is a 30-minute window selected at random from an 8-hour block of time for \
         each Amazon Web Services Region, occurring on a random day of the week.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be in the format [ddd:hh24:mi-ddd:hh24:mi].} {- The day values must be [mon | \
         tue | wed | thu | fri | sat | sun].} {- Must be in Universal Coordinated Time (UTC).} {- \
         Must not conflict with the preferred backup window.} {- Must be at least 30 minutes.}}"]
  db_subnet_group_name : string_ option;
      [@ocaml.doc
        "A DB subnet group to associate with this DB instance.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match the name of an existing DB subnet group.}}\n\
        \ Example: [mydbsubnetgroup]"]
  availability_zone : string_ option;
      [@ocaml.doc
        "The Availability Zone (AZ) where the database will be created. For information on Amazon \
         Web Services Regions and Availability Zones, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Concepts.RegionsAndAvailabilityZones.html \
         }Regions and Availability Zones}.\n\n\
        \ For Amazon Aurora, each Aurora DB cluster hosts copies of its storage in three separate \
         Availability Zones. Specify one of these Availability Zones. Aurora automatically chooses \
         an appropriate Availability Zone if you don't specify one.\n\n\
        \ Default: A random, system-chosen Availability Zone in the endpoint's Amazon Web Services \
         Region.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- The {!type-create_db_instance_message.availability_zone} parameter can't be \
         specified if the DB instance is a Multi-AZ deployment.} {- The specified Availability \
         Zone must be in the same Amazon Web Services Region as the current endpoint.}}\n\
        \ Example: [us-east-1d]"]
  vpc_security_group_ids : vpc_security_group_id_list option;
      [@ocaml.doc
        "A list of Amazon EC2 VPC security groups to associate with this DB instance.\n\n\
        \ This setting doesn't apply to Amazon Aurora DB instances. The associated list of EC2 VPC \
         security groups is managed by the DB cluster.\n\n\
        \ Default: The default EC2 VPC security group for the DB subnet group's VPC."]
  db_security_groups : db_security_group_name_list option;
      [@ocaml.doc
        "A list of DB security groups to associate with this DB instance.\n\n\
        \ This setting applies to the legacy EC2-Classic platform, which is no longer used to \
         create new DB instances. Use the \
         {!type-create_db_instance_message.vpc_security_group_ids} setting instead."]
  master_user_password : sensitive_string option;
      [@ocaml.doc
        "The password for the master user.\n\n\
        \ This setting doesn't apply to Amazon Aurora DB instances. The password for the master \
         user is managed by the DB cluster.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Can't be specified if \
         {!type-create_db_instance_message.manage_master_user_password} is turned on.} {- Can \
         include any printable ASCII character except \"/\", \"\"\", or \"\\@\". For RDS for \
         Oracle, can't include the \"&\" (ampersand) or the \"'\" (single quotes) character.}}\n\
        \ Length Constraints:\n\n\
        \ \n\
         {ul {- RDS for Db2 - Must contain from 8 to 255 characters.} {- RDS for MariaDB - Must \
         contain from 8 to 41 characters.} {- RDS for Microsoft SQL Server - Must contain from 8 \
         to 128 characters.} {- RDS for MySQL - Must contain from 8 to 41 characters.} {- RDS for \
         Oracle - Must contain from 8 to 30 characters.} {- RDS for PostgreSQL - Must contain from \
         8 to 128 characters.}}"]
  master_username : string_ option;
      [@ocaml.doc
        "The name for the master user.\n\n\
        \ This setting doesn't apply to Amazon Aurora DB instances. The name for the master user \
         is managed by the DB cluster.\n\n\
        \ This setting is required for RDS DB instances.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be 1 to 16 letters, numbers, or underscores.} {- First character must be a \
         letter.} {- Can't be a reserved word for the chosen database engine.}}"]
  engine : string_;
      [@ocaml.doc
        "The database engine to use for this DB instance.\n\n\
        \ Not every database engine is available in every Amazon Web Services Region.\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- [aurora-mysql] (for Aurora MySQL DB instances)} {- [aurora-postgresql] (for Aurora \
         PostgreSQL DB instances)} {- [custom-oracle-ee] (for RDS Custom for Oracle DB instances)} \
         {- [custom-oracle-ee-cdb] (for RDS Custom for Oracle DB instances)} {- \
         [custom-oracle-se2] (for RDS Custom for Oracle DB instances)} {- [custom-oracle-se2-cdb] \
         (for RDS Custom for Oracle DB instances)} {- [custom-sqlserver-ee] (for RDS Custom for \
         SQL Server DB instances)} {- [custom-sqlserver-se] (for RDS Custom for SQL Server DB \
         instances)} {- [custom-sqlserver-web] (for RDS Custom for SQL Server DB instances)} {- \
         [custom-sqlserver-dev] (for RDS Custom for SQL Server DB instances)} {- [db2-ae]} {- \
         [db2-ce]} {- [db2-se]} {- [mariadb]} {- [mysql]} {- [oracle-ee]} {- [oracle-ee-cdb]} {- \
         [oracle-se2]} {- [oracle-se2-cdb]} {- [postgres]} {- [sqlserver-dev-ee]} {- \
         [sqlserver-ee]} {- [sqlserver-se]} {- [sqlserver-ex]} {- [sqlserver-web]}}"]
  db_instance_class : string_;
      [@ocaml.doc
        "The compute and memory capacity of the DB instance, for example [db.m5.large]. Not all DB \
         instance classes are available in all Amazon Web Services Regions, or for all database \
         engines. For the full list of DB instance classes, and availability for your engine, see \
         {{: https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Concepts.DBInstanceClass.html \
         }DB instance classes} in the {i Amazon RDS User Guide} or {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/Concepts.DBInstanceClass.html \
         }Aurora DB instance classes} in the {i Amazon Aurora User Guide}."]
  allocated_storage : integer_optional option;
      [@ocaml.doc
        "The amount of storage in gibibytes (GiB) to allocate for the DB instance.\n\n\
        \ This setting doesn't apply to Amazon Aurora DB instances. Aurora cluster volumes \
         automatically grow as the amount of data in your database increases, though you are only \
         charged for the space that you use in an Aurora cluster volume.\n\n\
        \ \n\
         {ul {- {b Amazon RDS Custom} Constraints to the amount of storage for each storage type \
         are the following:\n\n\
        \ \n\
         {ul {- General Purpose (SSD) storage (gp2, gp3): Must be an integer from 40 to 65536 for \
         RDS Custom for Oracle, 16384 for RDS Custom for SQL Server.} {- Provisioned IOPS storage \
         (io1, io2): Must be an integer from 40 to 65536 for RDS Custom for Oracle, 16384 for RDS \
         Custom for SQL Server.}}} {- {b RDS for Db2} Constraints to the amount of storage for \
         each storage type are the following:\n\n\
        \ \n\
         {ul {- General Purpose (SSD) storage (gp3): Must be an integer from 20 to 65536.} {- \
         Provisioned IOPS storage (io1, io2): Must be an integer from 100 to 65536.}}} {- {b RDS \
         for MariaDB} Constraints to the amount of storage for each storage type are the \
         following:\n\n\
        \ \n\
         {ul {- General Purpose (SSD) storage (gp2, gp3): Must be an integer from 20 to 65536.} {- \
         Provisioned IOPS storage (io1, io2): Must be an integer from 100 to 65536.} {- Magnetic \
         storage (standard): Must be an integer from 5 to 3072.}}} {- {b RDS for MySQL} \
         Constraints to the amount of storage for each storage type are the following:\n\n\
        \ \n\
         {ul {- General Purpose (SSD) storage (gp2, gp3): Must be an integer from 20 to 65536.} {- \
         Provisioned IOPS storage (io1, io2): Must be an integer from 100 to 65536.} {- Magnetic \
         storage (standard): Must be an integer from 5 to 3072.}}} {- {b RDS for Oracle} \
         Constraints to the amount of storage for each storage type are the following:\n\n\
        \ \n\
         {ul {- General Purpose (SSD) storage (gp2, gp3): Must be an integer from 20 to 65536.} {- \
         Provisioned IOPS storage (io1, io2): Must be an integer from 100 to 65536.} {- Magnetic \
         storage (standard): Must be an integer from 10 to 3072.}}} {- {b RDS for PostgreSQL} \
         Constraints to the amount of storage for each storage type are the following:\n\n\
        \ \n\
         {ul {- General Purpose (SSD) storage (gp2, gp3): Must be an integer from 20 to 65536.} {- \
         Provisioned IOPS storage (io1, io2): Must be an integer from 100 to 65536.} {- Magnetic \
         storage (standard): Must be an integer from 5 to 3072.}}} {- {b RDS for SQL Server} \
         Constraints to the amount of storage for each storage type are the following:\n\n\
        \ \n\
         {ul {- General Purpose (SSD) storage (gp2, gp3):\n\n\
        \ \n\
         {ul {- Enterprise and Standard editions: Must be an integer from 20 to 16384.} {- Web and \
         Express editions: Must be an integer from 20 to 16384.}}} {- Provisioned IOPS storage \
         (io1, io2):\n\n\
        \ \n\
         {ul {- Enterprise and Standard editions: Must be an integer from 100 to 16384.} {- Web \
         and Express editions: Must be an integer from 100 to 16384.}}} {- Magnetic storage \
         (standard):\n\n\
        \ \n\
         {ul {- Enterprise and Standard editions: Must be an integer from 20 to 1024.} {- Web and \
         Express editions: Must be an integer from 20 to 1024.}}}}}}"]
  db_instance_identifier : string_;
      [@ocaml.doc
        "The identifier for this DB instance. This parameter is stored as a lowercase string.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must contain from 1 to 63 letters, numbers, or hyphens.} {- First character must \
         be a letter.} {- Can't end with a hyphen or contain two consecutive hyphens.}}\n\
        \ Example: [mydbinstance]"]
  db_name : string_ option;
      [@ocaml.doc
        "The meaning of this parameter differs according to the database engine you use.\n\n\
        \ \n\
         {ul {- {b Amazon Aurora MySQL} The name of the database to create when the primary DB \
         instance of the Aurora MySQL DB cluster is created. If this parameter isn't specified for \
         an Aurora MySQL DB cluster, no database is created in the DB cluster.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must contain 1 to 64 alphanumeric characters.} {- Must begin with a letter. \
         Subsequent characters can be letters, underscores, or digits (0-9).} {- Can't be a word \
         reserved by the database engine.}}} {- {b Amazon Aurora PostgreSQL} The name of the \
         database to create when the primary DB instance of the Aurora PostgreSQL DB cluster is \
         created. A database named [postgres] is always created. If this parameter is specified, \
         an additional database with this name is created.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- It must contain 1 to 63 alphanumeric characters.} {- Must begin with a letter. \
         Subsequent characters can be letters, underscores, or digits (0 to 9).} {- Can't be a \
         word reserved by the database engine.}}} {- {b Amazon RDS Custom for Oracle} The Oracle \
         System ID (SID) of the created RDS Custom DB instance. If you don't specify a value, the \
         default value is [ORCL] for non-CDBs and [RDSCDB] for CDBs.\n\n\
        \ Default: [ORCL] \n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must contain 1 to 8 alphanumeric characters.} {- Must contain a letter.} {- Can't \
         be a word reserved by the database engine.}}} {- {b Amazon RDS Custom for SQL Server} Not \
         applicable. Must be null.} {- {b RDS for Db2} The name of the database to create when the \
         DB instance is created. If this parameter isn't specified, no database is created in the \
         DB instance. In some cases, we recommend that you don't add a database name. For more \
         information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/db2-db-instance-prereqs.html#db2-prereqs-additional-considerations \
         }Additional considerations} in the {i Amazon RDS User Guide}.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must contain 1 to 64 letters or numbers.} {- Must begin with a letter. Subsequent \
         characters can be letters, underscores, or digits (0-9).} {- Can't be a word reserved by \
         the specified database engine.}}} {- {b RDS for MariaDB} The name of the database to \
         create when the DB instance is created. If this parameter isn't specified, no database is \
         created in the DB instance.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must contain 1 to 64 letters or numbers.} {- Must begin with a letter. Subsequent \
         characters can be letters, underscores, or digits (0-9).} {- Can't be a word reserved by \
         the specified database engine.}}} {- {b RDS for MySQL} The name of the database to create \
         when the DB instance is created. If this parameter isn't specified, no database is \
         created in the DB instance.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must contain 1 to 64 letters or numbers.} {- Must begin with a letter. Subsequent \
         characters can be letters, underscores, or digits (0-9).} {- Can't be a word reserved by \
         the specified database engine.}}} {- {b RDS for Oracle} The Oracle System ID (SID) of the \
         created DB instance. If you don't specify a value, the default value is [ORCL]. You can't \
         specify the string [null], or any other reserved word, for \
         {!type-create_db_instance_message.db_name}.\n\n\
        \ Default: [ORCL] \n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Can't be longer than 8 characters.}}} {- {b RDS for PostgreSQL} The name of the \
         database to create when the DB instance is created. A database named [postgres] is always \
         created. If this parameter is specified, an additional database with this name is \
         created.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must contain 1 to 63 letters, numbers, or underscores.} {- Must begin with a \
         letter. Subsequent characters can be letters, underscores, or digits (0-9).} {- Can't be \
         a word reserved by the specified database engine.}}} {- {b RDS for SQL Server} Not \
         applicable. Must be null.}}"]
}
[@@ocaml.doc ""]

type nonrec create_db_cluster_snapshot_result = {
  db_cluster_snapshot : db_cluster_snapshot option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec create_db_cluster_snapshot_message = {
  tags : tag_list option; [@ocaml.doc "The tags to be assigned to the DB cluster snapshot."]
  db_cluster_identifier : string_;
      [@ocaml.doc
        "The identifier of the DB cluster to create a snapshot for. This parameter isn't \
         case-sensitive.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match the identifier of an existing DBCluster.}}\n\
        \ Example: [my-cluster1]"]
  db_cluster_snapshot_identifier : string_;
      [@ocaml.doc
        "The identifier of the DB cluster snapshot. This parameter is stored as a lowercase \
         string.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must contain from 1 to 63 letters, numbers, or hyphens.} {- First character must \
         be a letter.} {- Can't end with a hyphen or contain two consecutive hyphens.}}\n\
        \ Example: [my-cluster1-snapshot1]"]
}
[@@ocaml.doc ""]

type nonrec create_db_cluster_result = { db_cluster : db_cluster option [@ocaml.doc ""] }
[@@ocaml.doc ""]

type nonrec create_db_cluster_parameter_group_result = {
  db_cluster_parameter_group : db_cluster_parameter_group option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec create_db_cluster_parameter_group_message = {
  tags : tag_list option; [@ocaml.doc "Tags to assign to the DB cluster parameter group."]
  description : string_; [@ocaml.doc "The description for the DB cluster parameter group."]
  db_parameter_group_family : string_;
      [@ocaml.doc
        "The DB cluster parameter group family name. A DB cluster parameter group can be \
         associated with one and only one DB cluster parameter group family, and can be applied \
         only to a DB cluster running a database engine and engine version compatible with that DB \
         cluster parameter group family.\n\n\
        \  {b Aurora MySQL} \n\n\
        \ Example: [aurora-mysql5.7], [aurora-mysql8.0] \n\n\
        \  {b Aurora PostgreSQL} \n\n\
        \ Example: [aurora-postgresql14] \n\n\
        \  {b RDS for MySQL} \n\n\
        \ Example: [mysql8.0] \n\n\
        \  {b RDS for PostgreSQL} \n\n\
        \ Example: [postgres13] \n\n\
        \ To list all of the available parameter group families for a DB engine, use the following \
         command:\n\n\
        \  [aws rds describe-db-engine-versions --query \
         \"DBEngineVersions\\[\\].DBParameterGroupFamily\" --engine <engine>] \n\n\
        \ For example, to list all of the available parameter group families for the Aurora \
         PostgreSQL DB engine, use the following command:\n\n\
        \  [aws rds describe-db-engine-versions --query \
         \"DBEngineVersions\\[\\].DBParameterGroupFamily\" --engine aurora-postgresql] \n\n\
        \  The output contains duplicates.\n\n\
        \  The following are the valid DB engine values:\n\n\
        \ \n\
         {ul {- [aurora-mysql]} {- [aurora-postgresql]} {- [mysql]} {- [postgres]}}"]
  db_cluster_parameter_group_name : string_;
      [@ocaml.doc
        "The name of the DB cluster parameter group.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must not match the name of an existing DB cluster parameter group.}}\n\
        \  This value is stored as a lowercase string."]
}
[@@ocaml.doc ""]

type nonrec create_db_cluster_message = {
  with_express_configuration : boolean_optional option;
      [@ocaml.doc
        "Specifies to create an Aurora DB Cluster with express configuration in seconds. Express \
         configuration provides a cluster with a writer instance and feature specific values set \
         to all other input parameters of this API. \n\n\
        \ Valid for Cluster Type: Aurora DB clusters"]
  master_user_authentication_type : master_user_authentication_type option;
      [@ocaml.doc
        "Specifies the authentication type for the master user. With IAM master user \
         authentication, you can configure the master DB user with IAM database authentication \
         when you create a DB cluster.\n\n\
        \ You can specify one of the following values:\n\n\
        \ \n\
         {ul {- [password] - Use standard database authentication with a password.} {- \
         [iam-db-auth] - Use IAM database authentication for the master user.}}\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters\n\n\
        \ This option is only valid for RDS for PostgreSQL and Aurora PostgreSQL engines."]
  tag_specifications : tag_specification_list option;
      [@ocaml.doc
        "Tags to assign to resources associated with the DB cluster.\n\n\
        \ Valid Values: \n\n\
        \ \n\
         {ul {- [cluster-auto-backup] - The DB cluster's automated backup.}}"]
  engine_lifecycle_support : string_ option;
      [@ocaml.doc
        "The life cycle type for this DB cluster.\n\n\
        \  By default, this value is set to [open-source-rds-extended-support], which enrolls your \
         DB cluster into Amazon RDS Extended Support. At the end of standard support, you can \
         avoid charges for Extended Support by setting the value to \
         [open-source-rds-extended-support-disabled]. In this case, creating the DB cluster will \
         fail if the DB major version is past its end of standard support date.\n\n\
        \  You can use this setting to enroll your DB cluster into Amazon RDS Extended Support. \
         With RDS Extended Support, you can run the selected major engine version on your DB \
         cluster past the end of standard support for that engine version. For more information, \
         see the following sections:\n\n\
        \ \n\
         {ul {- Amazon Aurora - {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/extended-support.html \
         }Amazon RDS Extended Support with Amazon Aurora} in the {i Amazon Aurora User Guide}} {- \
         Amazon RDS - {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/extended-support.html }Amazon RDS \
         Extended Support with Amazon RDS} in the {i Amazon RDS User Guide}}}\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters\n\n\
        \ Valid Values: [open-source-rds-extended-support | \
         open-source-rds-extended-support-disabled] \n\n\
        \ Default: [open-source-rds-extended-support]"]
  ca_certificate_identifier : string_ option;
      [@ocaml.doc
        "The CA certificate identifier to use for the DB cluster's server certificate.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/UsingWithRDS.SSL.html }Using \
         SSL/TLS to encrypt a connection to a DB instance} in the {i Amazon RDS User Guide}.\n\n\
        \ Valid for Cluster Type: Multi-AZ DB clusters"]
  master_user_secret_kms_key_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services KMS key identifier to encrypt a secret that is automatically \
         generated and managed in Amazon Web Services Secrets Manager.\n\n\
        \ This setting is valid only if the master user password is managed by RDS in Amazon Web \
         Services Secrets Manager for the DB cluster.\n\n\
        \ The Amazon Web Services KMS key identifier is the key ARN, key ID, alias ARN, or alias \
         name for the KMS key. To use a KMS key in a different Amazon Web Services account, \
         specify the key ARN or alias ARN.\n\n\
        \ If you don't specify {!type-create_db_cluster_message.master_user_secret_kms_key_id}, \
         then the [aws/secretsmanager] KMS key is used to encrypt the secret. If the secret is in \
         a different Amazon Web Services account, then you can't use the [aws/secretsmanager] KMS \
         key to encrypt the secret, and you must use a customer managed KMS key.\n\n\
        \ There is a default KMS key for your Amazon Web Services account. Your Amazon Web \
         Services account has a different default KMS key for each Amazon Web Services Region.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters"]
  enable_local_write_forwarding : boolean_optional option;
      [@ocaml.doc
        "Specifies whether read replicas can forward write operations to the writer DB instance in \
         the DB cluster. By default, write operations aren't allowed on reader DB instances.\n\n\
        \ Valid for: Aurora DB clusters only"]
  manage_master_user_password : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to manage the master user password with Amazon Web Services Secrets \
         Manager.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/rds-secrets-manager.html }Password \
         management with Amazon Web Services Secrets Manager} in the {i Amazon RDS User Guide} and \
         {{: https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/rds-secrets-manager.html \
         }Password management with Amazon Web Services Secrets Manager} in the {i Amazon Aurora \
         User Guide.} \n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Can't manage the master user password with Amazon Web Services Secrets Manager if \
         {!type-create_db_cluster_message.master_user_password} is specified.}}"]
  db_system_id : string_ option; [@ocaml.doc "Reserved for future use."]
  cluster_scalability_type : cluster_scalability_type option;
      [@ocaml.doc
        "Specifies the scalability mode of the Aurora DB cluster. When set to [limitless], the \
         cluster operates as an Aurora Limitless Database. When set to [standard] (the default), \
         the cluster uses normal DB instance creation.\n\n\
        \ Valid for: Aurora DB clusters only\n\n\
        \  You can't modify this setting after you create the DB cluster."]
  enable_limitless_database : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to enable Aurora Limitless Database. You must enable Aurora Limitless \
         Database to create a DB shard group.\n\n\
        \ Valid for: Aurora DB clusters only\n\n\
        \  This setting is no longer used. Instead use the \
         {!type-create_db_cluster_message.cluster_scalability_type} setting."]
  performance_insights_retention_period : integer_optional option;
      [@ocaml.doc
        "The number of days to retain Performance Insights data.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- [7]} {- {i month} * 31, where {i month} is a number of months from 1-23. Examples: \
         [93] (3 months * 31), [341] (11 months * 31), [589] (19 months * 31)} {- [731]}}\n\
        \ Default: [7] days\n\n\
        \ If you specify a retention period that isn't valid, such as [94], Amazon RDS issues an \
         error."]
  performance_insights_kms_key_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services KMS key identifier for encryption of Performance Insights data.\n\n\
        \ The Amazon Web Services KMS key identifier is the key ARN, key ID, alias ARN, or alias \
         name for the KMS key.\n\n\
        \ If you don't specify a value for \
         {!type-create_db_cluster_message.performance_insights_kms_key_id}, then Amazon RDS uses \
         your default KMS key. There is a default KMS key for your Amazon Web Services account. \
         Your Amazon Web Services account has a different default KMS key for each Amazon Web \
         Services Region.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters"]
  enable_performance_insights : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to turn on Performance Insights for the DB cluster.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_PerfInsights.html } Using \
         Amazon Performance Insights} in the {i Amazon RDS User Guide}.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters"]
  database_insights_mode : database_insights_mode option;
      [@ocaml.doc
        "The mode of Database Insights to enable for the DB cluster.\n\n\
        \ If you set this value to [advanced], you must also set the [PerformanceInsightsEnabled] \
         parameter to [true] and the \
         {!type-create_db_cluster_message.performance_insights_retention_period} parameter to \
         465.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters"]
  monitoring_role_arn : string_ option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) for the IAM role that permits RDS to send Enhanced \
         Monitoring metrics to Amazon CloudWatch Logs. An example is \
         [arn:aws:iam:123456789012:role/emaccess]. For information on creating a monitoring role, \
         see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_Monitoring.OS.html#USER_Monitoring.OS.Enabling \
         }Setting up and enabling Enhanced Monitoring} in the {i Amazon RDS User Guide}.\n\n\
        \ If {!type-create_db_cluster_message.monitoring_interval} is set to a value other than \
         [0], supply a {!type-create_db_cluster_message.monitoring_role_arn} value.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters"]
  monitoring_interval : integer_optional option;
      [@ocaml.doc
        "The interval, in seconds, between points when Enhanced Monitoring metrics are collected \
         for the DB cluster. To turn off collecting Enhanced Monitoring metrics, specify [0].\n\n\
        \ If {!type-create_db_cluster_message.monitoring_role_arn} is specified, also set \
         {!type-create_db_cluster_message.monitoring_interval} to a value other than [0].\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters\n\n\
        \ Valid Values: [0 | 1 | 5 | 10 | 15 | 30 | 60] \n\n\
        \ Default: [0]"]
  serverless_v2_scaling_configuration : serverless_v2_scaling_configuration option; [@ocaml.doc ""]
  network_type : string_ option;
      [@ocaml.doc
        "The network type of the DB cluster.\n\n\
        \ The network type is determined by the {!type-db_subnet_group} specified for the DB \
         cluster. A {!type-db_subnet_group} can support only the IPv4 protocol or the IPv4 and the \
         IPv6 protocols ([DUAL]).\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/USER_VPC.WorkingWithRDSInstanceinaVPC.html \
         } Working with a DB instance in a VPC} in the {i Amazon Aurora User Guide.} \n\n\
        \ Valid for Cluster Type: Aurora DB clusters only\n\n\
        \ Valid Values: [IPV4 | DUAL]"]
  enable_global_write_forwarding : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to enable this DB cluster to forward write operations to the primary \
         cluster of a global cluster (Aurora global database). By default, write operations are \
         not allowed on Aurora DB clusters that are secondary clusters in an Aurora global \
         database.\n\n\
        \ You can set this value only on Aurora DB clusters that are members of an Aurora global \
         database. With this parameter enabled, a secondary cluster can forward writes to the \
         current primary cluster, and the resulting changes are replicated back to this cluster. \
         For the primary DB cluster of an Aurora global database, this value is used immediately \
         if the primary is demoted by a global cluster API operation, but it does nothing until \
         then.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters only"]
  domain_iam_role_name : string_ option;
      [@ocaml.doc
        "The name of the IAM role to use when making API calls to the Directory Service.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters only"]
  domain : string_ option;
      [@ocaml.doc
        "The Active Directory directory ID to create the DB cluster in.\n\n\
        \ For Amazon Aurora DB clusters, Amazon RDS can use Kerberos authentication to \
         authenticate users that connect to the DB cluster.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/kerberos-authentication.html \
         }Kerberos authentication} in the {i Amazon Aurora User Guide}.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters only"]
  copy_tags_to_snapshot : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to copy all tags from the DB cluster to snapshots of the DB cluster. \
         The default is not to copy them.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters"]
  enable_http_endpoint : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to enable the HTTP endpoint for the DB cluster. By default, the HTTP \
         endpoint isn't enabled.\n\n\
        \ When enabled, the HTTP endpoint provides a connectionless web service API (RDS Data API) \
         for running SQL queries on the DB cluster. You can also query your database from inside \
         the RDS console with the RDS query editor.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/data-api.html }Using RDS \
         Data API} in the {i Amazon Aurora User Guide}.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters only"]
  global_cluster_identifier : global_cluster_identifier option;
      [@ocaml.doc
        "The global cluster ID of an Aurora cluster that becomes the primary cluster in the new \
         global database cluster.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters only"]
  deletion_protection : boolean_optional option;
      [@ocaml.doc
        "Specifies whether the DB cluster has deletion protection enabled. The database can't be \
         deleted when deletion protection is enabled. By default, deletion protection isn't \
         enabled.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters"]
  auto_minor_version_upgrade : boolean_optional option;
      [@ocaml.doc
        "Specifies whether minor engine upgrades are applied automatically to the DB cluster \
         during the maintenance window. By default, minor engine upgrades are applied \
         automatically.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB cluster.\n\n\
        \ For more information about automatic minor version upgrades, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_UpgradeDBInstance.Upgrading.html#USER_UpgradeDBInstance.Upgrading.AutoMinorVersionUpgrades \
         }Automatically upgrading the minor engine version}."]
  publicly_accessible : boolean_optional option;
      [@ocaml.doc
        "Specifies whether the DB cluster is publicly accessible.\n\n\
        \ Valid for Cluster Type: Multi-AZ DB clusters only\n\n\
        \ When the DB cluster is publicly accessible and you connect from outside of the DB \
         cluster's virtual private cloud (VPC), its domain name system (DNS) endpoint resolves to \
         the public IP address. When you connect from within the same VPC as the DB cluster, the \
         endpoint resolves to the private IP address. Access to the DB cluster is controlled by \
         its security group settings.\n\n\
        \ When the DB cluster isn't publicly accessible, it is an internal DB cluster with a DNS \
         name that resolves to a private IP address.\n\n\
        \ The default behavior when {!type-create_db_cluster_message.publicly_accessible} is not \
         specified depends on whether a {!type-db_subnet_group} is specified.\n\n\
        \ If {!type-db_subnet_group} isn't specified, \
         {!type-create_db_cluster_message.publicly_accessible} defaults to [true].\n\n\
        \ If {!type-db_subnet_group} is specified, \
         {!type-create_db_cluster_message.publicly_accessible} defaults to [false] unless the \
         value of {!type-db_subnet_group} is [default], in which case \
         {!type-create_db_cluster_message.publicly_accessible} defaults to [true].\n\n\
        \ If {!type-create_db_cluster_message.publicly_accessible} is true and the VPC that the \
         {!type-db_subnet_group} is in doesn't have an internet gateway attached to it, Amazon RDS \
         returns an error."]
  iops : integer_optional option;
      [@ocaml.doc
        "The amount of Provisioned IOPS (input/output operations per second) to be initially \
         allocated for each DB instance in the Multi-AZ DB cluster.\n\n\
        \ For information about valid IOPS values, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/CHAP_Storage.html#USER_PIOPS \
         }Provisioned IOPS storage} in the {i Amazon RDS User Guide}.\n\n\
        \ This setting is required to create a Multi-AZ DB cluster.\n\n\
        \ Valid for Cluster Type: Multi-AZ DB clusters only\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be a multiple between .5 and 50 of the storage amount for the DB cluster.}}"]
  storage_type : string_ option;
      [@ocaml.doc
        "The storage type to associate with the DB cluster.\n\n\
        \ For information on storage types for Aurora DB clusters, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/Aurora.Overview.StorageReliability.html#aurora-storage-type \
         }Storage configurations for Amazon Aurora DB clusters}. For information on storage types \
         for Multi-AZ DB clusters, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/create-multi-az-db-cluster.html#create-multi-az-db-cluster-settings \
         }Settings for creating Multi-AZ DB clusters}.\n\n\
        \ This setting is required to create a Multi-AZ DB cluster.\n\n\
        \ When specified for a Multi-AZ DB cluster, a value for the \
         {!type-create_db_cluster_message.iops} parameter is required.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- Aurora DB clusters - [aurora | aurora-iopt1]} {- Multi-AZ DB clusters - [io1 | io2 \
         | gp3]}}\n\
        \ Default:\n\n\
        \ \n\
         {ul {- Aurora DB clusters - [aurora]} {- Multi-AZ DB clusters - [io1]}}\n\
        \  When you create an Aurora DB cluster with the storage type set to [aurora-iopt1], the \
         storage type is returned in the response. The storage type isn't returned when you set it \
         to [aurora]."]
  allocated_storage : integer_optional option;
      [@ocaml.doc
        "The amount of storage in gibibytes (GiB) to allocate to each DB instance in the Multi-AZ \
         DB cluster.\n\n\
        \ Valid for Cluster Type: Multi-AZ DB clusters only\n\n\
        \ This setting is required to create a Multi-AZ DB cluster."]
  db_cluster_instance_class : string_ option;
      [@ocaml.doc
        "The compute and memory capacity of each DB instance in the Multi-AZ DB cluster, for \
         example [db.m6gd.xlarge]. Not all DB instance classes are available in all Amazon Web \
         Services Regions, or for all database engines.\n\n\
        \ For the full list of DB instance classes and availability for your engine, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Concepts.DBInstanceClass.html }DB \
         instance class} in the {i Amazon RDS User Guide}.\n\n\
        \ This setting is required to create a Multi-AZ DB cluster.\n\n\
        \ Valid for Cluster Type: Multi-AZ DB clusters only"]
  rds_custom_cluster_configuration : rds_custom_cluster_configuration option;
      [@ocaml.doc "Reserved for future use."]
  scaling_configuration : scaling_configuration option;
      [@ocaml.doc
        "For DB clusters in [serverless] DB engine mode, the scaling properties of the DB cluster.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters only"]
  engine_mode : string_ option;
      [@ocaml.doc
        "The DB engine mode of the DB cluster, either [provisioned] or [serverless].\n\n\
        \ The [serverless] engine mode only applies for Aurora Serverless v1 DB clusters. Aurora \
         Serverless v2 DB clusters use the [provisioned] engine mode.\n\n\
        \ For information about limitations and requirements for Serverless DB clusters, see the \
         following sections in the {i Amazon Aurora User Guide}:\n\n\
        \ \n\
         {ul {- {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/aurora-serverless.html#aurora-serverless.limitations \
         }Limitations of Aurora Serverless v1}} {- {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/aurora-serverless-v2.requirements.html \
         }Requirements for Aurora Serverless v2}}}\n\
        \ Valid for Cluster Type: Aurora DB clusters only"]
  enable_cloudwatch_logs_exports : log_type_list option;
      [@ocaml.doc
        "The list of log types that need to be enabled for exporting to CloudWatch Logs.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters\n\n\
        \ The following values are valid for each DB engine:\n\n\
        \ \n\
         {ul {- Aurora MySQL - [audit | error | general | instance | slowquery | \
         iam-db-auth-error]} {- Aurora PostgreSQL - [instance | postgresql | iam-db-auth-error]} \
         {- RDS for MySQL - [error | general | slowquery | iam-db-auth-error]} {- RDS for \
         PostgreSQL - [postgresql | upgrade | iam-db-auth-error]}}\n\
        \ For more information about exporting CloudWatch Logs for Amazon RDS, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_LogAccess.html#USER_LogAccess.Procedural.UploadtoCloudWatch \
         }Publishing Database Logs to Amazon CloudWatch Logs} in the {i Amazon RDS User Guide}.\n\n\
        \ For more information about exporting CloudWatch Logs for Amazon Aurora, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/USER_LogAccess.html#USER_LogAccess.Procedural.UploadtoCloudWatch \
         }Publishing Database Logs to Amazon CloudWatch Logs} in the {i Amazon Aurora User Guide}."]
  backtrack_window : long_optional option;
      [@ocaml.doc
        "The target backtrack window, in seconds. To disable backtracking, set this value to [0].\n\n\
        \ Valid for Cluster Type: Aurora MySQL DB clusters only\n\n\
        \ Default: [0] \n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If specified, this value must be set to a number from 0 to 259,200 (72 hours).}}"]
  enable_iam_database_authentication : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to enable mapping of Amazon Web Services Identity and Access Management \
         (IAM) accounts to database accounts. By default, mapping isn't enabled.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/UsingWithRDS.IAMDBAuth.html \
         } IAM Database Authentication} in the {i Amazon Aurora User Guide} or {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/UsingWithRDS.IAMDBAuth.html }IAM \
         database authentication for MariaDB, MySQL, and PostgreSQL} in the {i Amazon RDS User \
         Guide}.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters"]
  pre_signed_url : sensitive_string option;
      [@ocaml.doc
        "When you are replicating a DB cluster from one Amazon Web Services GovCloud (US) Region \
         to another, an URL that contains a Signature Version 4 signed request for the \
         [CreateDBCluster] operation to be called in the source Amazon Web Services Region where \
         the DB cluster is replicated from. Specify \
         {!type-create_db_cluster_message.pre_signed_url} only when you are performing \
         cross-Region replication from an encrypted DB cluster.\n\n\
        \ The presigned URL must be a valid request for the [CreateDBCluster] API operation that \
         can run in the source Amazon Web Services Region that contains the encrypted DB cluster \
         to copy.\n\n\
        \ The presigned URL request must contain the following parameter values:\n\n\
        \ \n\
         {ul {- {!type-create_db_cluster_message.kms_key_id} - The KMS key identifier for the KMS \
         key to use to encrypt the copy of the DB cluster in the destination Amazon Web Services \
         Region. This should refer to the same KMS key for both the [CreateDBCluster] operation \
         that is called in the destination Amazon Web Services Region, and the operation contained \
         in the presigned URL.} {- [DestinationRegion] - The name of the Amazon Web Services \
         Region that Aurora read replica will be created in.} {- \
         {!type-create_db_cluster_message.replication_source_identifier} - The DB cluster \
         identifier for the encrypted DB cluster to be copied. This identifier must be in the \
         Amazon Resource Name (ARN) format for the source Amazon Web Services Region. For example, \
         if you are copying an encrypted DB cluster from the us-west-2 Amazon Web Services Region, \
         then your {!type-create_db_cluster_message.replication_source_identifier} would look like \
         Example: [arn:aws:rds:us-west-2:123456789012:cluster:aurora-cluster1].}}\n\
        \ To learn how to generate a Signature Version 4 signed request, see {{: \
         https://docs.aws.amazon.com/AmazonS3/latest/API/sigv4-query-string-auth.html } \
         Authenticating Requests: Using Query Parameters (Amazon Web Services Signature Version \
         4)} and {{: https://docs.aws.amazon.com/general/latest/gr/signature-version-4.html } \
         Signature Version 4 Signing Process}.\n\n\
        \  If you are using an Amazon Web Services SDK tool or the CLI, you can specify \
         {!type-source_region} (or [--source-region] for the CLI) instead of specifying \
         {!type-create_db_cluster_message.pre_signed_url} manually. Specifying \
         {!type-source_region} autogenerates a presigned URL that is a valid request for the \
         operation that can run in the source Amazon Web Services Region.\n\n\
        \  Valid for Cluster Type: Aurora DB clusters only"]
  kms_key_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services KMS key identifier for an encrypted DB cluster.\n\n\
        \ The Amazon Web Services KMS key identifier is the key ARN, key ID, alias ARN, or alias \
         name for the KMS key. To use a KMS key in a different Amazon Web Services account, \
         specify the key ARN or alias ARN.\n\n\
        \ When a KMS key isn't specified in {!type-create_db_cluster_message.kms_key_id}:\n\n\
        \ \n\
         {ul {- If {!type-create_db_cluster_message.replication_source_identifier} identifies an \
         encrypted source, then Amazon RDS uses the KMS key used to encrypt the source. Otherwise, \
         Amazon RDS uses your default KMS key.} {- If the \
         {!type-create_db_cluster_message.storage_encrypted} parameter is enabled and \
         {!type-create_db_cluster_message.replication_source_identifier} isn't specified, then \
         Amazon RDS uses your default KMS key.}}\n\
        \ There is a default KMS key for your Amazon Web Services account. Your Amazon Web \
         Services account has a different default KMS key for each Amazon Web Services Region.\n\n\
        \ If you create a read replica of an encrypted DB cluster in another Amazon Web Services \
         Region, make sure to set {!type-create_db_cluster_message.kms_key_id} to a KMS key \
         identifier that is valid in the destination Amazon Web Services Region. This KMS key is \
         used to encrypt the read replica in that Amazon Web Services Region.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters"]
  storage_encrypted : boolean_optional option;
      [@ocaml.doc
        "Specifies whether the DB cluster is encrypted.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters"]
  tags : tag_list option;
      [@ocaml.doc
        "Tags to assign to the DB cluster.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters"]
  replication_source_identifier : string_ option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the source DB instance or DB cluster if this DB cluster \
         is created as a read replica.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters"]
  preferred_maintenance_window : string_ option;
      [@ocaml.doc
        "The weekly time range during which system maintenance can occur.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters\n\n\
        \ The default is a 30-minute window selected at random from an 8-hour block of time for \
         each Amazon Web Services Region, occurring on a random day of the week. To see the time \
         blocks available, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/USER_UpgradeDBInstance.Maintenance.html#AdjustingTheMaintenanceWindow.Aurora \
         } Adjusting the Preferred DB Cluster Maintenance Window} in the {i Amazon Aurora User \
         Guide}.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be in the format [ddd:hh24:mi-ddd:hh24:mi].} {- Days must be one of [Mon | \
         Tue | Wed | Thu | Fri | Sat | Sun].} {- Must be in Universal Coordinated Time (UTC).} {- \
         Must be at least 30 minutes.}}"]
  preferred_backup_window : string_ option;
      [@ocaml.doc
        "The daily time range during which automated backups are created if automated backups are \
         enabled using the {!type-create_db_cluster_message.backup_retention_period} parameter.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters\n\n\
        \ The default is a 30-minute window selected at random from an 8-hour block of time for \
         each Amazon Web Services Region. To view the time blocks available, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/Aurora.Managing.Backups.html#Aurora.Managing.Backups.BackupWindow \
         } Backup window} in the {i Amazon Aurora User Guide}.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be in the format [hh24:mi-hh24:mi].} {- Must be in Universal Coordinated Time \
         (UTC).} {- Must not conflict with the preferred maintenance window.} {- Must be at least \
         30 minutes.}}"]
  option_group_name : string_ option;
      [@ocaml.doc
        "The option group to associate the DB cluster with.\n\n\
        \ DB clusters are associated with a default option group that can't be modified."]
  master_user_password : sensitive_string option;
      [@ocaml.doc
        "The password for the master database user.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must contain from 8 to 41 characters.} {- Can contain any printable ASCII \
         character except \"/\", \"\"\", or \"\\@\".} {- Can't be specified if \
         {!type-create_db_cluster_message.manage_master_user_password} is turned on.}}"]
  master_username : string_ option;
      [@ocaml.doc
        "The name of the master user for the DB cluster.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be 1 to 16 letters or numbers.} {- First character must be a letter.} {- \
         Can't be a reserved word for the chosen database engine.}}"]
  port : integer_optional option;
      [@ocaml.doc
        "The port number on which the instances in the DB cluster accept connections.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters\n\n\
        \ Valid Values: [1150-65535] \n\n\
        \ Default:\n\n\
        \ \n\
         {ul {- RDS for MySQL and Aurora MySQL - [3306]} {- RDS for PostgreSQL and Aurora \
         PostgreSQL - [5432]}}"]
  engine_version : string_ option;
      [@ocaml.doc
        "The version number of the database engine to use.\n\n\
        \ To list all of the available engine versions for Aurora MySQL version 2 (5.7-compatible) \
         and version 3 (MySQL 8.0-compatible), use the following command:\n\n\
        \  [aws rds describe-db-engine-versions --engine aurora-mysql --query \
         \"DBEngineVersions\\[\\].EngineVersion\"] \n\n\
        \ You can supply either [5.7] or [8.0] to use the default engine version for Aurora MySQL \
         version 2 or version 3, respectively.\n\n\
        \ To list all of the available engine versions for Aurora PostgreSQL, use the following \
         command:\n\n\
        \  [aws rds describe-db-engine-versions --engine aurora-postgresql --query \
         \"DBEngineVersions\\[\\].EngineVersion\"] \n\n\
        \ To list all of the available engine versions for RDS for MySQL, use the following \
         command:\n\n\
        \  [aws rds describe-db-engine-versions --engine mysql --query \
         \"DBEngineVersions\\[\\].EngineVersion\"] \n\n\
        \ To list all of the available engine versions for RDS for PostgreSQL, use the following \
         command:\n\n\
        \  [aws rds describe-db-engine-versions --engine postgres --query \
         \"DBEngineVersions\\[\\].EngineVersion\"] \n\n\
        \ For information about a specific engine, see the following topics:\n\n\
        \ \n\
         {ul {- Aurora MySQL - see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/AuroraMySQL.Updates.html \
         }Database engine updates for Amazon Aurora MySQL} in the {i Amazon Aurora User Guide}.} \
         {- Aurora PostgreSQL - see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/AuroraPostgreSQL.Updates.20180305.html \
         }Amazon Aurora PostgreSQL releases and engine versions} in the {i Amazon Aurora User \
         Guide}.} {- RDS for MySQL - see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/CHAP_MySQL.html#MySQL.Concepts.VersionMgmt \
         }Amazon RDS for MySQL} in the {i Amazon RDS User Guide}.} {- RDS for PostgreSQL - see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/CHAP_PostgreSQL.html#PostgreSQL.Concepts \
         }Amazon RDS for PostgreSQL} in the {i Amazon RDS User Guide}.}}\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters"]
  engine : string_;
      [@ocaml.doc
        "The database engine to use for this DB cluster.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- [aurora-mysql]} {- [aurora-postgresql]} {- [mysql]} {- [postgres]} {- [neptune] - \
         For information about using Amazon Neptune, see the {{: \
         https://docs.aws.amazon.com/neptune/latest/userguide/intro.html } {i Amazon Neptune User \
         Guide} }.}}"]
  db_subnet_group_name : string_ option;
      [@ocaml.doc
        "A DB subnet group to associate with this DB cluster.\n\n\
        \ This setting is required to create a Multi-AZ DB cluster.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match the name of an existing DB subnet group.}}\n\
        \ Example: [mydbsubnetgroup]"]
  vpc_security_group_ids : vpc_security_group_id_list option;
      [@ocaml.doc
        "A list of EC2 VPC security groups to associate with this DB cluster.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters"]
  db_cluster_parameter_group_name : string_ option;
      [@ocaml.doc
        "The name of the DB cluster parameter group to associate with this DB cluster. If you \
         don't specify a value, then the default DB cluster parameter group for the specified DB \
         engine and version is used.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If supplied, must match the name of an existing DB cluster parameter group.}}"]
  db_cluster_identifier : string_;
      [@ocaml.doc
        "The identifier for this DB cluster. This parameter is stored as a lowercase string.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must contain from 1 to 63 (for Aurora DB clusters) or 1 to 52 (for Multi-AZ DB \
         clusters) letters, numbers, or hyphens.} {- First character must be a letter.} {- Can't \
         end with a hyphen or contain two consecutive hyphens.}}\n\
        \ Example: [my-cluster1]"]
  database_name : string_ option;
      [@ocaml.doc
        "The name for your database of up to 64 alphanumeric characters. A database named \
         [postgres] is always created. If this parameter is specified, an additional database with \
         this name is created.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters"]
  character_set_name : string_ option;
      [@ocaml.doc
        "The name of the character set ({!type-character_set}) to associate the DB cluster with.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters only"]
  backup_retention_period : integer_optional option;
      [@ocaml.doc
        "The number of days for which automated backups are retained.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters and Multi-AZ DB clusters\n\n\
        \ Default: [1] \n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be a value from 1 to 35.}}"]
  availability_zones : availability_zones option;
      [@ocaml.doc
        "A list of Availability Zones (AZs) where you specifically want to create DB instances in \
         the DB cluster.\n\n\
        \ For the first three DB instances that you create, RDS distributes each DB instance to a \
         different AZ that you specify. For additional DB instances that you create, RDS randomly \
         distributes them to the AZs that you specified. For example, if you create a DB cluster \
         with one writer instance and three reader instances, RDS might distribute the writer \
         instance to AZ 1, the first reader instance to AZ 2, the second reader instance to AZ 3, \
         and the third reader instance to either AZ 1, AZ 2, or AZ 3. \n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/Concepts.RegionsAndAvailabilityZones.html#Concepts.RegionsAndAvailabilityZones.AvailabilityZones \
         }Availability Zones} and {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/Concepts.AuroraHighAvailability.html#Concepts.AuroraHighAvailability.Instances \
         }High availability for Aurora DB instances} in the {i Amazon Aurora User Guide}.\n\n\
        \ Valid for Cluster Type: Aurora DB clusters only\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Can't specify more than three AZs.}}"]
}
[@@ocaml.doc ""]

type nonrec create_db_cluster_endpoint_message = {
  tags : tag_list option; [@ocaml.doc "The tags to be assigned to the Amazon RDS resource."]
  excluded_members : string_list option;
      [@ocaml.doc
        "List of DB instance identifiers that aren't part of the custom endpoint group. All other \
         eligible instances are reachable through the custom endpoint. This parameter is relevant \
         only if the list of static members is empty."]
  static_members : string_list option;
      [@ocaml.doc "List of DB instance identifiers that are part of the custom endpoint group."]
  endpoint_type : string_;
      [@ocaml.doc "The type of the endpoint, one of: [READER], [WRITER], [ANY]."]
  db_cluster_endpoint_identifier : string_;
      [@ocaml.doc
        "The identifier to use for the new endpoint. This parameter is stored as a lowercase \
         string."]
  db_cluster_identifier : string_;
      [@ocaml.doc
        "The DB cluster identifier of the DB cluster associated with the endpoint. This parameter \
         is stored as a lowercase string."]
}
[@@ocaml.doc ""]

type nonrec bucket_name = string [@@ocaml.doc ""]

type nonrec create_custom_db_engine_version_message = {
  tags : tag_list option; [@ocaml.doc ""]
  manifest : custom_db_engine_version_manifest option;
      [@ocaml.doc
        "The CEV manifest, which is a JSON document that describes the installation .zip files \
         stored in Amazon S3. Specify the name/value pairs in a file or a quoted string. RDS \
         Custom applies the patches in the order in which they are listed.\n\n\
        \ The following JSON fields are valid:\n\n\
        \ \n\
         {ul {- {b MediaImportTemplateVersion} Version of the CEV manifest. The date is in the \
         format [YYYY-MM-DD].} {- {b databaseInstallationFileNames} Ordered list of installation \
         files for the CEV.} {- {b opatchFileNames} Ordered list of OPatch installers used for the \
         Oracle DB engine.} {- {b psuRuPatchFileNames} The PSU and RU patches for this CEV.} {- {b \
         OtherPatchFileNames} The patches that are not in the list of PSU and RU patches. Amazon \
         RDS applies these patches after applying the PSU and RU patches.}}\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/custom-cev.html#custom-cev.preparing.manifest \
         } Creating the CEV manifest} in the {i Amazon RDS User Guide}."]
  description : description option; [@ocaml.doc "An optional description of your CEV."]
  use_aws_provided_latest_image : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to use the latest service-provided Amazon Machine Image (AMI) for the \
         CEV. If you specify \
         {!type-create_custom_db_engine_version_message.use_aws_provided_latest_image}, you can't \
         also specify {!type-create_custom_db_engine_version_message.image_id}."]
  source_custom_db_engine_version_identifier : string255 option;
      [@ocaml.doc
        "The ARN of a CEV to use as a source for creating a new CEV. You can specify a different \
         Amazon Machine Imagine (AMI) by using either [Source] or \
         {!type-create_custom_db_engine_version_message.use_aws_provided_latest_image}. You can't \
         specify a different JSON manifest when you specify \
         {!type-create_custom_db_engine_version_message.source_custom_db_engine_version_identifier}."]
  kms_key_id : kms_key_id_or_arn option;
      [@ocaml.doc
        "The Amazon Web Services KMS key identifier for an encrypted CEV. A symmetric encryption \
         KMS key is required for RDS Custom, but optional for Amazon RDS.\n\n\
        \ If you have an existing symmetric encryption KMS key in your account, you can use it \
         with RDS Custom. No further action is necessary. If you don't already have a symmetric \
         encryption KMS key in your account, follow the instructions in {{: \
         https://docs.aws.amazon.com/kms/latest/developerguide/create-keys.html#create-symmetric-cmk \
         } Creating a symmetric encryption KMS key} in the {i Amazon Web Services Key Management \
         Service Developer Guide}.\n\n\
        \ You can choose the same symmetric encryption key when you create a CEV and a DB \
         instance, or choose different keys."]
  image_id : string255 option;
      [@ocaml.doc
        "The ID of the Amazon Machine Image (AMI). For RDS Custom for SQL Server, an AMI ID is \
         required to create a CEV. For RDS Custom for Oracle, the default is the most recent AMI \
         available, but you can specify an AMI ID that was used in a different Oracle CEV. Find \
         the AMIs used by your CEVs by calling the {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/APIReference/API_DescribeDBEngineVersions.html \
         }DescribeDBEngineVersions} operation."]
  database_installation_files : string_list option;
      [@ocaml.doc
        "The database installation files (ISO and EXE) uploaded to Amazon S3 for your database \
         engine version to import to Amazon RDS.\n\n\
        \ For RDS for SQL Server Bring Your Own Media ([sqlserver-ee], [sqlserver-se]), provide \
         the SQL Server RTM ISO file once per major version and edition combination. Minor \
         versions reuse the same file."]
  database_installation_files_s3_prefix : string255 option;
      [@ocaml.doc
        "The Amazon S3 directory that contains the database installation files for your CEV. For \
         example, a valid bucket name is [123456789012/cev1]. If this setting isn't specified, no \
         prefix is assumed."]
  database_installation_files_s3_bucket_name : bucket_name option;
      [@ocaml.doc
        "The name of an Amazon S3 bucket that contains database installation files for your CEV. \
         For example, a valid bucket name is [my-custom-installation-files]."]
  engine_version : custom_engine_version;
      [@ocaml.doc
        "The name of your custom engine version (CEV).\n\n\
        \ For RDS Custom for Oracle, the name format is [19.*customized_string*]. For example, a \
         valid CEV name is [19.my_cev1].\n\n\
        \ For RDS Custom for SQL Server and RDS for SQL Server [sqlserver-dev-ee], the name format \
         is [*major_engine_version*.*minor_engine_version*.*customized_string*]. For example, a \
         valid CEV name is [16.00.4215.2.my_cev1].\n\n\
        \ For RDS for SQL Server Bring Your Own Media ([sqlserver-ee], [sqlserver-se]), specify \
         the RDS engine version that you want to use. For example, [16.00.4175.1.v1].\n\n\
        \ The CEV name is unique per customer per Amazon Web Services Regions."]
  engine : custom_engine_name;
      [@ocaml.doc
        "The database engine.\n\n\
        \ RDS Custom for Oracle supports the following values:\n\n\
        \ \n\
         {ul {- [custom-oracle-ee]} {- [custom-oracle-ee-cdb]} {- [custom-oracle-se2]} {- \
         [custom-oracle-se2-cdb]}}\n\
        \ RDS Custom for SQL Server supports the following values:\n\n\
        \ \n\
         {ul {- [custom-sqlserver-ee]} {- [custom-sqlserver-se]} {- [custom-sqlserver-web]} {- \
         [custom-sqlserver-dev]}}\n\
        \ RDS for SQL Server supports the following values:\n\n\
        \ \n\
         {ul {- [sqlserver-ee] (Bring Your Own Media)} {- [sqlserver-se] (Bring Your Own Media)} \
         {- [sqlserver-dev-ee]}}"]
}
[@@ocaml.doc ""]

type nonrec create_custom_db_engine_version_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "An error occurred while trying to create the CEV."]

type nonrec create_blue_green_deployment_response = {
  blue_green_deployment : blue_green_deployment option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec create_blue_green_deployment_request = {
  target_storage_throughput : integer_optional option;
      [@ocaml.doc
        "The storage throughput value for the green DB instance.\n\n\
        \ This setting applies only to the [gp3] storage type.\n\n\
        \ This setting doesn't apply to Amazon Aurora blue/green deployments."]
  target_allocated_storage : integer_optional option;
      [@ocaml.doc
        "The amount of storage in gibibytes (GiB) to allocate for the green DB instance. You can \
         choose to increase or decrease the allocated storage on the green DB instance.\n\n\
        \ This setting doesn't apply to Amazon Aurora blue/green deployments."]
  target_storage_type : target_storage_type option;
      [@ocaml.doc
        "The storage type to associate with the green DB instance.\n\n\
        \ Valid Values: [gp2 | gp3 | io1 | io2] \n\n\
        \ This setting doesn't apply to Amazon Aurora blue/green deployments."]
  target_iops : integer_optional option;
      [@ocaml.doc
        "The amount of Provisioned IOPS (input/output operations per second) to allocate for the \
         green DB instance. For information about valid IOPS values, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/CHAP_Storage.html }Amazon RDS DB \
         instance storage} in the {i Amazon RDS User Guide}.\n\n\
        \ This setting doesn't apply to Amazon Aurora blue/green deployments."]
  upgrade_target_storage_config : boolean_optional option;
      [@ocaml.doc
        "Whether to upgrade the storage file system configuration on the green database. This \
         option migrates the green DB instance from the older 32-bit file system to the preferred \
         configuration. For more information, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_PIOPS.StorageTypes.html#USER_PIOPS.UpgradeFileSystem \
         }Upgrading the storage file system for a DB instance}."]
  target_db_instance_class : target_db_instance_class option;
      [@ocaml.doc
        "Specify the DB instance class for the databases in the green environment.\n\n\
        \ This parameter only applies to RDS DB instances, because DB instances within an Aurora \
         DB cluster can have multiple different instance classes. If you're creating a blue/green \
         deployment from an Aurora DB cluster, don't specify this parameter. After the green \
         environment is created, you can individually modify the instance classes of the DB \
         instances within the green DB cluster."]
  tags : tag_list option; [@ocaml.doc "Tags to assign to the blue/green deployment."]
  target_db_cluster_parameter_group_name : target_db_cluster_parameter_group_name option;
      [@ocaml.doc
        "The DB cluster parameter group associated with the Aurora DB cluster in the green \
         environment.\n\n\
        \ To test parameter changes, specify a DB cluster parameter group that is different from \
         the one associated with the source DB cluster."]
  target_db_parameter_group_name : target_db_parameter_group_name option;
      [@ocaml.doc
        "The DB parameter group associated with the DB instance in the green environment.\n\n\
        \ To test parameter changes, specify a DB parameter group that is different from the one \
         associated with the source DB instance."]
  target_engine_version : target_engine_version option;
      [@ocaml.doc
        "The engine version of the database in the green environment.\n\n\
        \ Specify the engine version to upgrade to in the green environment."]
  source : database_arn;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the source production database.\n\n\
        \ Specify the database that you want to clone. The blue/green deployment creates this \
         database in the green environment. You can make updates to the database in the green \
         environment, such as an engine version upgrade. When you are ready, you can switch the \
         database in the green environment to be the production database."]
  blue_green_deployment_name : blue_green_deployment_name;
      [@ocaml.doc
        "The name of the blue/green deployment.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Can't be the same as an existing blue/green deployment name in the same account \
         and Amazon Web Services Region.}}"]
}
[@@ocaml.doc ""]

type nonrec blue_green_deployment_already_exists_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "A blue/green deployment with the specified name already exists."]

type nonrec copy_option_group_result = { option_group : option_group option [@ocaml.doc ""] }
[@@ocaml.doc ""]

type nonrec copy_option_group_message = {
  tags : tag_list option; [@ocaml.doc ""]
  target_option_group_description : string_;
      [@ocaml.doc "The description for the copied option group."]
  target_option_group_identifier : string_;
      [@ocaml.doc
        "The identifier for the copied option group.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Can't be null, empty, or blank} {- Must contain from 1 to 255 letters, numbers, or \
         hyphens} {- First character must be a letter} {- Can't end with a hyphen or contain two \
         consecutive hyphens}}\n\
        \ Example: [my-option-group]"]
  source_option_group_identifier : string_;
      [@ocaml.doc
        "The identifier for the source option group.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must specify a valid option group.}}"]
}
[@@ocaml.doc ""]

type nonrec copy_db_snapshot_result = { db_snapshot : db_snapshot option [@ocaml.doc ""] }
[@@ocaml.doc ""]

type nonrec copy_db_snapshot_message = {
  snapshot_availability_zone : string_ option;
      [@ocaml.doc
        "Specifies the name of the Availability Zone where RDS stores the DB snapshot. This value \
         is valid only for snapshots that RDS stores on a Dedicated Local Zone."]
  copy_option_group : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to copy the DB option group associated with the source DB snapshot to \
         the target Amazon Web Services account and associate with the target DB snapshot. The \
         associated option group can be copied only with cross-account snapshot copy calls."]
  snapshot_target : string_ option;
      [@ocaml.doc
        "Configures the location where RDS will store copied snapshots.\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- [local] (Dedicated Local Zone)} {- [outposts] (Amazon Web Services Outposts)} {- \
         [region] (Amazon Web Services Region)}}"]
  target_custom_availability_zone : string_ option;
      [@ocaml.doc
        "The external custom Availability Zone (CAZ) identifier for the target CAZ.\n\n\
        \ Example: [rds-caz-aiqhTgQv]."]
  option_group_name : string_ option;
      [@ocaml.doc
        "The name of an option group to associate with the copy of the snapshot.\n\n\
        \ Specify this option if you are copying a snapshot from one Amazon Web Services Region to \
         another, and your DB instance uses a nondefault option group. If your source DB instance \
         uses Transparent Data Encryption for Oracle or Microsoft SQL Server, you must specify \
         this option when copying across Amazon Web Services Regions. For more information, see \
         {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_CopySnapshot.html#USER_CopySnapshot.Options \
         }Option group considerations} in the {i Amazon RDS User Guide}."]
  pre_signed_url : sensitive_string option;
      [@ocaml.doc
        "When you are copying a snapshot from one Amazon Web Services GovCloud (US) Region to \
         another, the URL that contains a Signature Version 4 signed request for the \
         [CopyDBSnapshot] API operation in the source Amazon Web Services Region that contains the \
         source DB snapshot to copy.\n\n\
        \ This setting applies only to Amazon Web Services GovCloud (US) Regions. It's ignored in \
         other Amazon Web Services Regions.\n\n\
        \ You must specify this parameter when you copy an encrypted DB snapshot from another \
         Amazon Web Services Region by using the Amazon RDS API. Don't specify \
         {!type-copy_db_snapshot_message.pre_signed_url} when you are copying an encrypted DB \
         snapshot in the same Amazon Web Services Region.\n\n\
        \ The presigned URL must be a valid request for the [CopyDBClusterSnapshot] API operation \
         that can run in the source Amazon Web Services Region that contains the encrypted DB \
         cluster snapshot to copy. The presigned URL request must contain the following parameter \
         values:\n\n\
        \ \n\
         {ul {- [DestinationRegion] - The Amazon Web Services Region that the encrypted DB \
         snapshot is copied to. This Amazon Web Services Region is the same one where the \
         [CopyDBSnapshot] operation is called that contains this presigned URL.\n\n\
        \ For example, if you copy an encrypted DB snapshot from the us-west-2 Amazon Web Services \
         Region to the us-east-1 Amazon Web Services Region, then you call the [CopyDBSnapshot] \
         operation in the us-east-1 Amazon Web Services Region and provide a presigned URL that \
         contains a call to the [CopyDBSnapshot] operation in the us-west-2 Amazon Web Services \
         Region. For this example, the [DestinationRegion] in the presigned URL must be set to the \
         us-east-1 Amazon Web Services Region.} {- {!type-copy_db_snapshot_message.kms_key_id} - \
         The KMS key identifier for the KMS key to use to encrypt the copy of the DB snapshot in \
         the destination Amazon Web Services Region. This is the same identifier for both the \
         [CopyDBSnapshot] operation that is called in the destination Amazon Web Services Region, \
         and the operation contained in the presigned URL.} {- \
         {!type-copy_db_snapshot_message.source_db_snapshot_identifier} - The DB snapshot \
         identifier for the encrypted snapshot to be copied. This identifier must be in the Amazon \
         Resource Name (ARN) format for the source Amazon Web Services Region. For example, if you \
         are copying an encrypted DB snapshot from the us-west-2 Amazon Web Services Region, then \
         your {!type-copy_db_snapshot_message.source_db_snapshot_identifier} looks like the \
         following example: \
         [arn:aws:rds:us-west-2:123456789012:snapshot:mysql-instance1-snapshot-20161115].}}\n\
        \ To learn how to generate a Signature Version 4 signed request, see {{: \
         https://docs.aws.amazon.com/AmazonS3/latest/API/sigv4-query-string-auth.html \
         }Authenticating Requests: Using Query Parameters (Amazon Web Services Signature Version \
         4)} and {{: https://docs.aws.amazon.com/general/latest/gr/signature-version-4.html \
         }Signature Version 4 Signing Process}.\n\n\
        \  If you are using an Amazon Web Services SDK tool or the CLI, you can specify \
         {!type-source_region} (or [--source-region] for the CLI) instead of specifying \
         {!type-copy_db_snapshot_message.pre_signed_url} manually. Specifying \
         {!type-source_region} autogenerates a presigned URL that is a valid request for the \
         operation that can run in the source Amazon Web Services Region."]
  copy_tags : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to copy all tags from the source DB snapshot to the target DB snapshot. \
         By default, tags aren't copied."]
  tags : tag_list option; [@ocaml.doc ""]
  kms_key_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services KMS key identifier for an encrypted DB snapshot. The Amazon Web \
         Services KMS key identifier is the key ARN, key ID, alias ARN, or alias name for the KMS \
         key.\n\n\
        \ If you copy an encrypted DB snapshot from your Amazon Web Services account, you can \
         specify a value for this parameter to encrypt the copy with a new KMS key. If you don't \
         specify a value for this parameter, then the copy of the DB snapshot is encrypted with \
         the same Amazon Web Services KMS key as the source DB snapshot.\n\n\
        \ If you copy an encrypted DB snapshot that is shared from another Amazon Web Services \
         account, then you must specify a value for this parameter.\n\n\
        \ If you specify this parameter when you copy an unencrypted snapshot, the copy is \
         encrypted.\n\n\
        \ If you copy an encrypted snapshot to a different Amazon Web Services Region, then you \
         must specify an Amazon Web Services KMS key identifier for the destination Amazon Web \
         Services Region. KMS keys are specific to the Amazon Web Services Region that they are \
         created in, and you can't use KMS keys from one Amazon Web Services Region in another \
         Amazon Web Services Region."]
  target_db_snapshot_identifier : string_;
      [@ocaml.doc
        "The identifier for the copy of the snapshot.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Can't be null, empty, or blank} {- Must contain from 1 to 255 letters, numbers, or \
         hyphens} {- First character must be a letter} {- Can't end with a hyphen or contain two \
         consecutive hyphens}}\n\
        \ Example: [my-db-snapshot]"]
  source_db_snapshot_identifier : string_;
      [@ocaml.doc
        "The identifier for the source DB snapshot.\n\n\
        \ If the source snapshot is in the same Amazon Web Services Region as the copy, specify a \
         valid DB snapshot identifier. For example, you might specify \
         [rds:mysql-instance1-snapshot-20130805].\n\n\
        \ If you are copying from a shared manual DB snapshot, this parameter must be the Amazon \
         Resource Name (ARN) of the shared DB snapshot.\n\n\
        \ If the source snapshot is in a different Amazon Web Services Region than the copy, \
         specify a valid DB snapshot ARN. You can also specify an ARN of a snapshot that is in a \
         different account and a different Amazon Web Services Region. For example, you might \
         specify [arn:aws:rds:us-west-2:123456789012:snapshot:mysql-instance1-snapshot-20130805].\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must specify a valid source snapshot in the \"available\" state.}}\n\
        \ Example: [rds:mydb-2012-04-02-00-01] \n\n\
        \ Example: [arn:aws:rds:us-west-2:123456789012:snapshot:mysql-instance1-snapshot-20130805]"]
}
[@@ocaml.doc ""]

type nonrec copy_db_parameter_group_result = {
  db_parameter_group : db_parameter_group option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec copy_db_parameter_group_message = {
  tags : tag_list option; [@ocaml.doc ""]
  target_db_parameter_group_description : string_;
      [@ocaml.doc "A description for the copied DB parameter group."]
  target_db_parameter_group_identifier : string_;
      [@ocaml.doc
        "The identifier for the copied DB parameter group.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Can't be null, empty, or blank} {- Must contain from 1 to 255 letters, numbers, or \
         hyphens} {- First character must be a letter} {- Can't end with a hyphen or contain two \
         consecutive hyphens}}\n\
        \ Example: [my-db-parameter-group]"]
  source_db_parameter_group_identifier : string_;
      [@ocaml.doc
        "The identifier or ARN for the source DB parameter group. For information about creating \
         an ARN, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_Tagging.ARN.html#USER_Tagging.ARN.Constructing \
         } Constructing an ARN for Amazon RDS} in the {i Amazon RDS User Guide}.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must specify a valid DB parameter group.}}"]
}
[@@ocaml.doc ""]

type nonrec copy_db_cluster_snapshot_result = {
  db_cluster_snapshot : db_cluster_snapshot option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec copy_db_cluster_snapshot_message = {
  tags : tag_list option; [@ocaml.doc ""]
  copy_tags : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to copy all tags from the source DB cluster snapshot to the target DB \
         cluster snapshot. By default, tags are not copied."]
  pre_signed_url : sensitive_string option;
      [@ocaml.doc
        "When you are copying a DB cluster snapshot from one Amazon Web Services GovCloud (US) \
         Region to another, the URL that contains a Signature Version 4 signed request for the \
         [CopyDBClusterSnapshot] API operation in the Amazon Web Services Region that contains the \
         source DB cluster snapshot to copy. Use the \
         {!type-copy_db_cluster_snapshot_message.pre_signed_url} parameter when copying an \
         encrypted DB cluster snapshot from another Amazon Web Services Region. Don't specify \
         {!type-copy_db_cluster_snapshot_message.pre_signed_url} when copying an encrypted DB \
         cluster snapshot in the same Amazon Web Services Region.\n\n\
        \ This setting applies only to Amazon Web Services GovCloud (US) Regions. It's ignored in \
         other Amazon Web Services Regions.\n\n\
        \ The presigned URL must be a valid request for the [CopyDBClusterSnapshot] API operation \
         that can run in the source Amazon Web Services Region that contains the encrypted DB \
         cluster snapshot to copy. The presigned URL request must contain the following parameter \
         values:\n\n\
        \ \n\
         {ul {- {!type-copy_db_cluster_snapshot_message.kms_key_id} - The KMS key identifier for \
         the KMS key to use to encrypt the copy of the DB cluster snapshot in the destination \
         Amazon Web Services Region. This is the same identifier for both the \
         [CopyDBClusterSnapshot] operation that is called in the destination Amazon Web Services \
         Region, and the operation contained in the presigned URL.} {- [DestinationRegion] - The \
         name of the Amazon Web Services Region that the DB cluster snapshot is to be created in.} \
         {- {!type-copy_db_cluster_snapshot_message.source_db_cluster_snapshot_identifier} - The \
         DB cluster snapshot identifier for the encrypted DB cluster snapshot to be copied. This \
         identifier must be in the Amazon Resource Name (ARN) format for the source Amazon Web \
         Services Region. For example, if you are copying an encrypted DB cluster snapshot from \
         the us-west-2 Amazon Web Services Region, then your \
         {!type-copy_db_cluster_snapshot_message.source_db_cluster_snapshot_identifier} looks like \
         the following example: \
         [arn:aws:rds:us-west-2:123456789012:cluster-snapshot:aurora-cluster1-snapshot-20161115].}}\n\
        \ To learn how to generate a Signature Version 4 signed request, see {{: \
         https://docs.aws.amazon.com/AmazonS3/latest/API/sigv4-query-string-auth.html } \
         Authenticating Requests: Using Query Parameters (Amazon Web Services Signature Version \
         4)} and {{: https://docs.aws.amazon.com/general/latest/gr/signature-version-4.html } \
         Signature Version 4 Signing Process}.\n\n\
        \  If you are using an Amazon Web Services SDK tool or the CLI, you can specify \
         {!type-source_region} (or [--source-region] for the CLI) instead of specifying \
         {!type-copy_db_cluster_snapshot_message.pre_signed_url} manually. Specifying \
         {!type-source_region} autogenerates a presigned URL that is a valid request for the \
         operation that can run in the source Amazon Web Services Region."]
  kms_key_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services KMS key identifier for an encrypted DB cluster snapshot. The \
         Amazon Web Services KMS key identifier is the key ARN, key ID, alias ARN, or alias name \
         for the Amazon Web Services KMS key.\n\n\
        \ If you copy an encrypted DB cluster snapshot from your Amazon Web Services account, you \
         can specify a value for {!type-copy_db_cluster_snapshot_message.kms_key_id} to encrypt \
         the copy with a new KMS key. If you don't specify a value for \
         {!type-copy_db_cluster_snapshot_message.kms_key_id}, then the copy of the DB cluster \
         snapshot is encrypted with the same KMS key as the source DB cluster snapshot.\n\n\
        \ If you copy an encrypted DB cluster snapshot that is shared from another Amazon Web \
         Services account, then you must specify a value for \
         {!type-copy_db_cluster_snapshot_message.kms_key_id}.\n\n\
        \ To copy an encrypted DB cluster snapshot to another Amazon Web Services Region, you must \
         set {!type-copy_db_cluster_snapshot_message.kms_key_id} to the Amazon Web Services KMS \
         key identifier you want to use to encrypt the copy of the DB cluster snapshot in the \
         destination Amazon Web Services Region. KMS keys are specific to the Amazon Web Services \
         Region that they are created in, and you can't use KMS keys from one Amazon Web Services \
         Region in another Amazon Web Services Region.\n\n\
        \ If you copy an unencrypted DB cluster snapshot and specify a value for the \
         {!type-copy_db_cluster_snapshot_message.kms_key_id} parameter, an error is returned."]
  target_db_cluster_snapshot_identifier : string_;
      [@ocaml.doc
        "The identifier of the new DB cluster snapshot to create from the source DB cluster \
         snapshot. This parameter isn't case-sensitive.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must contain from 1 to 63 letters, numbers, or hyphens.} {- First character must \
         be a letter.} {- Can't end with a hyphen or contain two consecutive hyphens.}}\n\
        \ Example: [my-cluster-snapshot2]"]
  source_db_cluster_snapshot_identifier : string_;
      [@ocaml.doc
        "The identifier of the DB cluster snapshot to copy. This parameter isn't case-sensitive.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must specify a valid source snapshot in the \"available\" state.} {- If the source \
         snapshot is in the same Amazon Web Services Region as the copy, specify a valid DB \
         snapshot identifier.} {- If the source snapshot is in a different Amazon Web Services \
         Region than the copy, specify a valid DB cluster snapshot ARN. You can also specify an \
         ARN of a snapshot that is in a different account and a different Amazon Web Services \
         Region. For more information, go to {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/USER_CopySnapshot.html#USER_CopySnapshot.AcrossRegions \
         } Copying Snapshots Across Amazon Web Services Regions} in the {i Amazon Aurora User \
         Guide}.}}\n\
        \ Example: [my-cluster-snapshot1]"]
}
[@@ocaml.doc ""]

type nonrec copy_db_cluster_parameter_group_result = {
  db_cluster_parameter_group : db_cluster_parameter_group option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec copy_db_cluster_parameter_group_message = {
  tags : tag_list option; [@ocaml.doc ""]
  target_db_cluster_parameter_group_description : string_;
      [@ocaml.doc "A description for the copied DB cluster parameter group."]
  target_db_cluster_parameter_group_identifier : string_;
      [@ocaml.doc
        "The identifier for the copied DB cluster parameter group.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Can't be null, empty, or blank} {- Must contain from 1 to 255 letters, numbers, or \
         hyphens} {- First character must be a letter} {- Can't end with a hyphen or contain two \
         consecutive hyphens}}\n\
        \ Example: [my-cluster-param-group1]"]
  source_db_cluster_parameter_group_identifier : string_;
      [@ocaml.doc
        "The identifier or Amazon Resource Name (ARN) for the source DB cluster parameter group. \
         For information about creating an ARN, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/USER_Tagging.ARN.html#USER_Tagging.ARN.Constructing \
         } Constructing an ARN for Amazon RDS} in the {i Amazon Aurora User Guide}.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must specify a valid DB cluster parameter group.}}"]
}
[@@ocaml.doc ""]

type nonrec cancel_export_task_message = {
  export_task_identifier : string_;
      [@ocaml.doc "The identifier of the snapshot or cluster export task to cancel."]
}
[@@ocaml.doc ""]

type nonrec backtrack_db_cluster_message = {
  use_earliest_time_on_point_in_time_unavailable : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to backtrack the DB cluster to the earliest possible backtrack time \
         when {i BacktrackTo} is set to a timestamp earlier than the earliest backtrack time. When \
         this parameter is disabled and {i BacktrackTo} is set to a timestamp earlier than the \
         earliest backtrack time, an error occurs."]
  force : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to force the DB cluster to backtrack when binary logging is enabled. \
         Otherwise, an error occurs when binary logging is enabled."]
  backtrack_to : t_stamp;
      [@ocaml.doc
        "The timestamp of the time to backtrack the DB cluster to, specified in ISO 8601 format. \
         For more information about ISO 8601, see the {{: http://en.wikipedia.org/wiki/ISO_8601 \
         }ISO8601 Wikipedia page.} \n\n\
        \  If the specified time isn't a consistent time for the DB cluster, Aurora automatically \
         chooses the nearest possible consistent time for the DB cluster.\n\n\
        \  Constraints:\n\n\
        \ \n\
         {ul {- Must contain a valid ISO 8601 timestamp.} {- Can't contain a timestamp set in the \
         future.}}\n\
        \ Example: [2017-07-08T18:00Z]"]
  db_cluster_identifier : string_;
      [@ocaml.doc
        "The DB cluster identifier of the DB cluster to be backtracked. This parameter is stored \
         as a lowercase string.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must contain from 1 to 63 alphanumeric characters or hyphens.} {- First character \
         must be a letter.} {- Can't end with a hyphen or contain two consecutive hyphens.}}\n\
        \ Example: [my-cluster1]"]
}
[@@ocaml.doc ""]

type nonrec authorize_db_security_group_ingress_result = {
  db_security_group : db_security_group option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec authorize_db_security_group_ingress_message = {
  ec2_security_group_owner_id : string_ option;
      [@ocaml.doc
        "Amazon Web Services account number of the owner of the EC2 security group specified in \
         the {!type-authorize_db_security_group_ingress_message.ec2_security_group_name} \
         parameter. The Amazon Web Services access key ID isn't an acceptable value. For VPC DB \
         security groups, \
         {!type-authorize_db_security_group_ingress_message.ec2_security_group_id} must be \
         provided. Otherwise, \
         {!type-authorize_db_security_group_ingress_message.ec2_security_group_owner_id} and \
         either {!type-authorize_db_security_group_ingress_message.ec2_security_group_name} or \
         {!type-authorize_db_security_group_ingress_message.ec2_security_group_id} must be \
         provided."]
  ec2_security_group_id : string_ option;
      [@ocaml.doc
        "Id of the EC2 security group to authorize. For VPC DB security groups, \
         {!type-authorize_db_security_group_ingress_message.ec2_security_group_id} must be \
         provided. Otherwise, \
         {!type-authorize_db_security_group_ingress_message.ec2_security_group_owner_id} and \
         either {!type-authorize_db_security_group_ingress_message.ec2_security_group_name} or \
         {!type-authorize_db_security_group_ingress_message.ec2_security_group_id} must be \
         provided."]
  ec2_security_group_name : string_ option;
      [@ocaml.doc
        "Name of the EC2 security group to authorize. For VPC DB security groups, \
         {!type-authorize_db_security_group_ingress_message.ec2_security_group_id} must be \
         provided. Otherwise, \
         {!type-authorize_db_security_group_ingress_message.ec2_security_group_owner_id} and \
         either {!type-authorize_db_security_group_ingress_message.ec2_security_group_name} or \
         {!type-authorize_db_security_group_ingress_message.ec2_security_group_id} must be \
         provided."]
  cidri_p : string_ option; [@ocaml.doc "The IP range to authorize."]
  db_security_group_name : string_;
      [@ocaml.doc "The name of the DB security group to add authorization to."]
}
[@@ocaml.doc ""]

type nonrec authorization_quota_exceeded_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The DB security group authorization quota has been reached."]

type nonrec authorization_already_exists_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The specified CIDR IP range or Amazon EC2 security group is already authorized for the \
   specified DB security group."]

type nonrec apply_pending_maintenance_action_result = {
  resource_pending_maintenance_actions : resource_pending_maintenance_actions option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec apply_pending_maintenance_action_message = {
  opt_in_type : string_;
      [@ocaml.doc
        "A value that specifies the type of opt-in request, or undoes an opt-in request. An opt-in \
         request of type [immediate] can't be undone.\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- [immediate] - Apply the maintenance action immediately.} {- [next-maintenance] - \
         Apply the maintenance action during the next maintenance window for the resource.} {- \
         [undo-opt-in] - Cancel any existing [next-maintenance] opt-in requests.}}"]
  apply_action : string_;
      [@ocaml.doc
        "The pending maintenance action to apply to this resource.\n\n\
        \ Valid Values:\n\n\
        \ \n\
         {ul {- [ca-certificate-rotation]} {- [db-upgrade]} {- [hardware-maintenance]} {- \
         [os-upgrade]} {- [system-update]}}\n\
        \ For more information about these actions, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/USER_UpgradeDBInstance.Maintenance.html#maintenance-actions-aurora \
         }Maintenance actions for Amazon Aurora} or {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_UpgradeDBInstance.Maintenance.html#maintenance-actions-rds \
         }Maintenance actions for Amazon RDS}."]
  resource_identifier : string_;
      [@ocaml.doc
        "The RDS Amazon Resource Name (ARN) of the resource that the pending maintenance action \
         applies to. For information about creating an ARN, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_Tagging.ARN.html#USER_Tagging.ARN.Constructing \
         } Constructing an RDS Amazon Resource Name (ARN)}."]
}
[@@ocaml.doc ""]

type nonrec add_tags_to_resource_message = {
  tags : tag_list; [@ocaml.doc "The tags to be assigned to the Amazon RDS resource."]
  resource_name : string_;
      [@ocaml.doc
        "The Amazon RDS resource that the tags are added to. This value is an Amazon Resource Name \
         (ARN). For information about creating an ARN, see {{: \
         https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_Tagging.ARN.html#USER_Tagging.ARN.Constructing \
         } Constructing an RDS Amazon Resource Name (ARN)}."]
}
[@@ocaml.doc ""]

type nonrec add_source_identifier_to_subscription_result = {
  event_subscription : event_subscription option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec add_source_identifier_to_subscription_message = {
  source_identifier : string_;
      [@ocaml.doc
        "The identifier of the event source to be added.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If the source type is a DB instance, a [DBInstanceIdentifier] value must be \
         supplied.} {- If the source type is a DB cluster, a {!type-db_cluster_identifier} value \
         must be supplied.} {- If the source type is a DB parameter group, a \
         [DBParameterGroupName] value must be supplied.} {- If the source type is a DB security \
         group, a [DBSecurityGroupName] value must be supplied.} {- If the source type is a DB \
         snapshot, a [DBSnapshotIdentifier] value must be supplied.} {- If the source type is a DB \
         cluster snapshot, a [DBClusterSnapshotIdentifier] value must be supplied.} {- If the \
         source type is an RDS Proxy, a {!type-db_proxy_name} value must be supplied.}}"]
  subscription_name : string_;
      [@ocaml.doc
        "The name of the RDS event notification subscription you want to add a source identifier \
         to."]
}
[@@ocaml.doc ""]

type nonrec add_role_to_db_instance_message = {
  feature_name : string_;
      [@ocaml.doc
        "The name of the feature for the DB instance that the IAM role is to be associated with. \
         For information about supported feature names, see {!type-db_engine_version}."]
  role_arn : string_;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the IAM role to associate with the DB instance, for \
         example [arn:aws:iam::123456789012:role/AccessRole]."]
  db_instance_identifier : string_;
      [@ocaml.doc "The name of the DB instance to associate the IAM role with."]
}
[@@ocaml.doc ""]

type nonrec add_role_to_db_cluster_message = {
  feature_name : string_ option;
      [@ocaml.doc
        "The name of the feature for the DB cluster that the IAM role is to be associated with. \
         For information about supported feature names, see {!type-db_engine_version}."]
  role_arn : string_;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the IAM role to associate with the Aurora DB cluster, \
         for example [arn:aws:iam::123456789012:role/AuroraAccessRole]."]
  db_cluster_identifier : string_;
      [@ocaml.doc "The name of the DB cluster to associate the IAM role with."]
}
[@@ocaml.doc ""]
