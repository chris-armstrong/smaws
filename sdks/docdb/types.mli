type nonrec string_ = string [@@ocaml.doc ""]

type nonrec vpc_security_group_membership = {
  status : string_ option; [@ocaml.doc "The status of the VPC security group."]
  vpc_security_group_id : string_ option; [@ocaml.doc "The name of the VPC security group."]
}
[@@ocaml.doc
  "Used as a response element for queries on virtual private cloud (VPC) security group membership."]

type nonrec vpc_security_group_membership_list = vpc_security_group_membership list [@@ocaml.doc ""]

type nonrec vpc_security_group_id_list = string_ list [@@ocaml.doc ""]

type nonrec boolean_ = bool [@@ocaml.doc ""]

type nonrec upgrade_target = {
  is_major_version_upgrade : boolean_ option;
      [@ocaml.doc
        "A value that indicates whether a database engine is upgraded to a major version."]
  auto_upgrade : boolean_ option;
      [@ocaml.doc
        "A value that indicates whether the target version is applied to any source DB instances \
         that have [AutoMinorVersionUpgrade] set to [true]."]
  description : string_ option;
      [@ocaml.doc "The version of the database engine that an instance can be upgraded to."]
  engine_version : string_ option;
      [@ocaml.doc "The version number of the upgrade target database engine."]
  engine : string_ option; [@ocaml.doc "The name of the upgrade target database engine."]
}
[@@ocaml.doc "The version of the database engine that an instance can be upgraded to."]

type nonrec valid_upgrade_target_list = upgrade_target list [@@ocaml.doc ""]

type nonrec tag = {
  value : string_ option;
      [@ocaml.doc
        "The optional value of the tag. The string value can be from 1 to 256 Unicode characters \
         in length and can't be prefixed with \"[aws:]\" or \"[rds:]\". The string can contain \
         only the set of Unicode letters, digits, white space, '_', '.', '/', '=', '+', '-' (Java \
         regex: \"^(\\[\\\\p\\{L\\}\\\\p\\{Z\\}\\\\p\\{N\\}_.:/=+\\\\-\\]*)$\")."]
  key : string_ option;
      [@ocaml.doc
        "The required name of the tag. The string value can be from 1 to 128 Unicode characters in \
         length and can't be prefixed with \"[aws:]\" or \"[rds:]\". The string can contain only \
         the set of Unicode letters, digits, white space, '_', '.', '/', '=', '+', '-' (Java \
         regex: \"^(\\[\\\\p\\{L\\}\\\\p\\{Z\\}\\\\p\\{N\\}_.:/=+\\\\-\\]*)$\")."]
}
[@@ocaml.doc "Metadata assigned to an Amazon DocumentDB resource consisting of a key-value pair."]

type nonrec tag_list = tag list [@@ocaml.doc ""]

type nonrec tag_list_message = {
  tag_list : tag_list option; [@ocaml.doc "A list of one or more tags."]
}
[@@ocaml.doc "Represents the output of [ListTagsForResource]."]

type nonrec t_stamp = Smaws_Lib.CoreTypes.Timestamp.t [@@ocaml.doc ""]

type nonrec global_cluster_identifier = string [@@ocaml.doc ""]

type nonrec boolean_optional = bool [@@ocaml.doc ""]

type nonrec readers_arn_list = string_ list [@@ocaml.doc ""]

type nonrec global_cluster_member_synchronization_status =
  | PENDING_RESYNC [@ocaml.doc ""]
  | CONNECTED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec global_cluster_member = {
  synchronization_status : global_cluster_member_synchronization_status option;
      [@ocaml.doc
        "The status of synchronization of each Amazon DocumentDB cluster in the global cluster."]
  is_writer : boolean_ option;
      [@ocaml.doc
        "Specifies whether the Amazon DocumentDB cluster is the primary cluster (that is, has \
         read-write capability) for the Amazon DocumentDB global cluster with which it is \
         associated."]
  readers : readers_arn_list option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) for each read-only secondary cluster associated with the \
         Amazon DocumentDB global cluster."]
  db_cluster_arn : string_ option;
      [@ocaml.doc "The Amazon Resource Name (ARN) for each Amazon DocumentDB cluster."]
}
[@@ocaml.doc
  "A data structure with information about any primary and secondary clusters associated with an \
   Amazon DocumentDB global clusters."]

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
        "The Amazon Resource Name (ARN) of the Amazon DocumentDB cluster that is currently being \
         promoted, and which is associated with this state."]
  from_db_cluster_arn : string_ option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the Amazon DocumentDB cluster that is currently being \
         demoted, and which is associated with this state."]
  status : failover_status option;
      [@ocaml.doc
        "The current status of the global cluster. Possible values are as follows:\n\n\
        \ \n\
         {ul {- {b pending} \226\128\147 The service received a request to switch over or fail \
         over the global cluster. The global cluster's primary cluster and the specified secondary \
         cluster are being verified before the operation starts.} {- {b failing-over} \226\128\147 \
         The chosen secondary cluster is being promoted to become the new primary cluster to fail \
         over the global cluster.} {- {b cancelling} \226\128\147 The request to switch over or \
         fail over the global cluster was cancelled and the primary cluster and the selected \
         secondary cluster are returning to their previous states.}}"]
}
[@@ocaml.doc
  "Contains the state of scheduled or in-process operations on an Amazon DocumentDB global \
   cluster. This data type is empty unless a switchover or failover operation is scheduled or is \
   in progress on the global cluster."]

type nonrec global_cluster = {
  tag_list : tag_list option; [@ocaml.doc "A list of global cluster tags."]
  failover_state : failover_state option;
      [@ocaml.doc
        "A data object containing all properties for the current state of an in-process or pending \
         switchover or failover process for this global cluster. This object is empty unless the \
         [SwitchoverGlobalCluster] or [FailoverGlobalCluster] operation was called on this global \
         cluster."]
  global_cluster_members : global_cluster_member_list option;
      [@ocaml.doc
        "The list of cluster IDs for secondary clusters within the global cluster. Currently \
         limited to one item."]
  deletion_protection : boolean_optional option;
      [@ocaml.doc "The deletion protection setting for the new global cluster."]
  storage_encrypted : boolean_optional option;
      [@ocaml.doc "The storage encryption setting for the global cluster."]
  database_name : string_ option;
      [@ocaml.doc "The default database name within the new global cluster."]
  engine_version : string_ option; [@ocaml.doc "Indicates the database engine version."]
  engine : string_ option;
      [@ocaml.doc "The Amazon DocumentDB database engine used by the global cluster."]
  status : string_ option; [@ocaml.doc "Specifies the current state of this global cluster."]
  global_cluster_arn : string_ option;
      [@ocaml.doc "The Amazon Resource Name (ARN) for the global cluster."]
  global_cluster_resource_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services RegionRegion-unique, immutable identifier for the global database \
         cluster. This identifier is found in CloudTrail log entries whenever the KMS customer \
         master key (CMK) for the cluster is accessed."]
  global_cluster_identifier : global_cluster_identifier option;
      [@ocaml.doc
        "Contains a user-supplied global cluster identifier. This identifier is the unique key \
         that identifies a global cluster."]
}
[@@ocaml.doc "A data type representing an Amazon DocumentDB global cluster."]

type nonrec switchover_global_cluster_result = {
  global_cluster : global_cluster option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec db_cluster_identifier = string [@@ocaml.doc ""]

type nonrec switchover_global_cluster_message = {
  target_db_cluster_identifier : db_cluster_identifier;
      [@ocaml.doc
        "The identifier of the secondary Amazon DocumentDB cluster to promote to the new primary \
         for the global database cluster. Use the Amazon Resource Name (ARN) for the identifier so \
         that Amazon DocumentDB can locate the cluster in its Amazon Web Services region.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match the identifier of an existing secondary cluster.} {- Minimum length of \
         1. Maximum length of 255.}}\n\
        \ Pattern: [\\[A-Za-z\\]\\[0-9A-Za-z-:._\\]*]"]
  global_cluster_identifier : global_cluster_identifier;
      [@ocaml.doc
        "The identifier of the Amazon DocumentDB global database cluster to switch over. The \
         identifier is the unique key assigned by the user when the cluster is created. In other \
         words, it's the name of the global cluster. This parameter isn\226\128\153t \
         case-sensitive.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match the identifier of an existing global cluster (Amazon DocumentDB global \
         database).} {- Minimum length of 1. Maximum length of 255.}}\n\
        \ Pattern: [\\[A-Za-z\\]\\[0-9A-Za-z-:._\\]*]"]
}
[@@ocaml.doc ""]

type nonrec exception_message = string [@@ocaml.doc ""]

type nonrec invalid_global_cluster_state_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The requested operation can't be performed while the cluster is in this state."]

type nonrec invalid_db_cluster_state_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The cluster isn't in a valid state."]

type nonrec global_cluster_not_found_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The {!type-global_cluster_identifier} doesn't refer to an existing global cluster."]

type nonrec db_cluster_not_found_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "{!type-db_cluster_identifier} doesn't refer to an existing cluster."]

type nonrec subscription_not_found_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The subscription name does not exist."]

type nonrec subscription_category_not_found_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The provided category does not exist."]

type nonrec subscription_already_exist_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The provided subscription name already exists."]

type nonrec availability_zone = {
  name : string_ option; [@ocaml.doc "The name of the Availability Zone."]
}
[@@ocaml.doc "Information about an Availability Zone."]

type nonrec subnet = {
  subnet_status : string_ option; [@ocaml.doc "Specifies the status of the subnet."]
  subnet_availability_zone : availability_zone option;
      [@ocaml.doc "Specifies the Availability Zone for the subnet."]
  subnet_identifier : string_ option; [@ocaml.doc "Specifies the identifier of the subnet."]
}
[@@ocaml.doc "Detailed information about a subnet."]

type nonrec subnet_list = subnet list [@@ocaml.doc ""]

type nonrec subnet_identifier_list = string_ list [@@ocaml.doc ""]

type nonrec subnet_already_in_use = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The subnet is already in use in the Availability Zone."]

type nonrec storage_type_not_supported_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "Storage of the specified [StorageType] can't be associated with the DB instance."]

type nonrec storage_quota_exceeded_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "The request would cause you to exceed the allowed amount of storage available across all \
   instances."]

type nonrec availability_zones = string_ list [@@ocaml.doc ""]

type nonrec integer_optional = int [@@ocaml.doc ""]

type nonrec read_replica_identifier_list = string_ list [@@ocaml.doc ""]

type nonrec db_cluster_member = {
  promotion_tier : integer_optional option;
      [@ocaml.doc
        "A value that specifies the order in which an Amazon DocumentDB replica is promoted to the \
         primary instance after a failure of the existing primary instance."]
  db_cluster_parameter_group_status : string_ option;
      [@ocaml.doc
        "Specifies the status of the cluster parameter group for this member of the DB cluster."]
  is_cluster_writer : boolean_ option;
      [@ocaml.doc
        "A value that is [true] if the cluster member is the primary instance for the cluster and \
         [false] otherwise."]
  db_instance_identifier : string_ option;
      [@ocaml.doc "Specifies the instance identifier for this member of the cluster."]
}
[@@ocaml.doc "Contains information about an instance that is part of a cluster."]

type nonrec db_cluster_member_list = db_cluster_member list [@@ocaml.doc ""]

type nonrec db_cluster_role = {
  status : string_ option;
      [@ocaml.doc
        "Describes the state of association between the IAMrole and the cluster. The \
         {!type-db_cluster_role.status} property returns one of the following values:\n\n\
        \ \n\
         {ul {- [ACTIVE] - The IAMrole ARN is associated with the cluster and can be used to \
         access other Amazon Web Services services on your behalf.} {- [PENDING] - The IAMrole ARN \
         is being associated with the cluster.} {- [INVALID] - The IAMrole ARN is associated with \
         the cluster, but the cluster cannot assume the IAMrole to access other Amazon Web \
         Services services on your behalf.}}"]
  role_arn : string_ option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the IAMrole that is associated with the DB cluster."]
}
[@@ocaml.doc
  "Describes an Identity and Access Management (IAM) role that is associated with a cluster."]

type nonrec db_cluster_roles = db_cluster_role list [@@ocaml.doc ""]

type nonrec log_type_list = string_ list [@@ocaml.doc ""]

type nonrec double_optional = float [@@ocaml.doc ""]

type nonrec serverless_v2_scaling_configuration_info = {
  max_capacity : double_optional option;
      [@ocaml.doc
        "The maximum number of Amazon DocumentDB capacity units (DCUs) for an instance in an \
         Amazon DocumentDB Serverless cluster. You can specify DCU values in half-step increments, \
         such as 32, 32.5, 33, and so on."]
  min_capacity : double_optional option;
      [@ocaml.doc
        "The minimum number of Amazon DocumentDB capacity units (DCUs) for an instance in an \
         Amazon DocumentDB Serverless cluster. You can specify DCU values in half-step increments, \
         such as 8, 8.5, 9, and so on."]
}
[@@ocaml.doc "Retrieves the scaling configuration for an Amazon DocumentDB Serverless cluster."]

type nonrec cluster_master_user_secret = {
  kms_key_id : string_ option;
      [@ocaml.doc "The Amazon Web Services KMS key identifier that is used to encrypt the secret."]
  secret_status : string_ option;
      [@ocaml.doc
        "The status of the secret.\n\n\
        \ The possible status values include the following:\n\n\
        \ \n\
         {ul {- creating - The secret is being created.} {- active - The secret is available for \
         normal use and rotation.} {- rotating - The secret is being rotated.} {- impaired - The \
         secret can be used to access database credentials, but it can't be rotated. A secret \
         might have this status if, for example, permissions are changed so that Amazon DocumentDB \
         can no longer access either the secret or the KMS key for the secret.\n\n\
        \ When a secret has this status, you can correct the condition that caused the status. \
         Alternatively, modify the instance to turn off automatic management of database \
         credentials, and then modify the instance again to turn on automatic management of \
         database credentials.}}"]
  secret_arn : string_ option; [@ocaml.doc "The Amazon Resource Name (ARN) of the secret."]
}
[@@ocaml.doc
  "Contains the secret managed by Amazon DocumentDB in Amazon Web Services Secrets Manager for the \
   master user password."]

type nonrec db_cluster = {
  network_type : string_ option;
      [@ocaml.doc
        "The network type of the cluster.\n\n\
        \ The network type is determined by the {!type-db_cluster.db_subnet_group} specified for \
         the cluster. A {!type-db_cluster.db_subnet_group} can support only the IPv4 protocol or \
         the IPv4 and the IPv6 protocols ([DUAL]).\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/documentdb/latest/developerguide/vpc-clusters.html \
         }DocumentDB clusters in a VPC} in the Amazon DocumentDB Developer Guide.\n\n\
        \ Valid Values: [IPV4] | [DUAL]"]
  master_user_secret : cluster_master_user_secret option;
      [@ocaml.doc
        "The secret managed by Amazon DocumentDB in Amazon Web Services Secrets Manager for the \
         master user password."]
  serverless_v2_scaling_configuration : serverless_v2_scaling_configuration_info option;
      [@ocaml.doc "The scaling configuration of an Amazon DocumentDB Serverless cluster."]
  storage_type : string_ option;
      [@ocaml.doc
        "Storage type associated with your cluster\n\n\
        \ For information on storage types for Amazon DocumentDB clusters, see Cluster storage \
         configurations in the {i Amazon DocumentDB Developer Guide}.\n\n\
        \ Valid values for storage type - [standard | iopt1] \n\n\
        \ Default value is [standard ]"]
  io_optimized_next_allowed_modification_time : t_stamp option;
      [@ocaml.doc
        "The next time you can modify the Amazon DocumentDB cluster to use the iopt1 storage type."]
  deletion_protection : boolean_ option;
      [@ocaml.doc
        "Specifies whether this cluster can be deleted. If {!type-db_cluster.deletion_protection} \
         is enabled, the cluster cannot be deleted unless it is modified and \
         {!type-db_cluster.deletion_protection} is disabled. \
         {!type-db_cluster.deletion_protection} protects clusters from being accidentally deleted."]
  enabled_cloudwatch_logs_exports : log_type_list option;
      [@ocaml.doc
        "A list of log types that this cluster is configured to export to Amazon CloudWatch Logs."]
  cluster_create_time : t_stamp option;
      [@ocaml.doc
        "Specifies the time when the cluster was created, in Universal Coordinated Time (UTC)."]
  clone_group_id : string_ option;
      [@ocaml.doc "Identifies the clone group to which the DB cluster is associated."]
  associated_roles : db_cluster_roles option;
      [@ocaml.doc
        "Provides a list of the Identity and Access Management (IAM) roles that are associated \
         with the cluster. (IAM) roles that are associated with a cluster grant permission for the \
         cluster to access other Amazon Web Services services on your behalf."]
  db_cluster_arn : string_ option; [@ocaml.doc "The Amazon Resource Name (ARN) for the cluster."]
  db_cluster_resource_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services Region-unique, immutable identifier for the cluster. This \
         identifier is found in CloudTrail log entries whenever the KMS key for the cluster is \
         accessed."]
  kms_key_id : string_ option;
      [@ocaml.doc
        "If {!type-db_cluster.storage_encrypted} is [true], the KMS key identifier for the \
         encrypted cluster."]
  storage_encrypted : boolean_ option; [@ocaml.doc "Specifies whether the cluster is encrypted."]
  hosted_zone_id : string_ option;
      [@ocaml.doc "Specifies the ID that Amazon Route 53 assigns when you create a hosted zone."]
  vpc_security_groups : vpc_security_group_membership_list option;
      [@ocaml.doc
        "Provides a list of virtual private cloud (VPC) security groups that the cluster belongs \
         to."]
  db_cluster_members : db_cluster_member_list option;
      [@ocaml.doc "Provides the list of instances that make up the cluster."]
  read_replica_identifiers : read_replica_identifier_list option;
      [@ocaml.doc
        "Contains one or more identifiers of the secondary clusters that are associated with this \
         cluster."]
  replication_source_identifier : string_ option;
      [@ocaml.doc
        "Contains the identifier of the source cluster if this cluster is a secondary cluster."]
  preferred_maintenance_window : string_ option;
      [@ocaml.doc
        "Specifies the weekly time range during which system maintenance can occur, in Universal \
         Coordinated Time (UTC)."]
  preferred_backup_window : string_ option;
      [@ocaml.doc
        "Specifies the daily time range during which automated backups are created if automated \
         backups are enabled, as determined by the {!type-db_cluster.backup_retention_period}."]
  master_username : string_ option; [@ocaml.doc "Contains the master user name for the cluster."]
  port : integer_optional option;
      [@ocaml.doc "Specifies the port that the database engine is listening on."]
  latest_restorable_time : t_stamp option;
      [@ocaml.doc
        "Specifies the latest time to which a database can be restored with point-in-time restore."]
  engine_version : string_ option; [@ocaml.doc "Indicates the database engine version."]
  engine : string_ option;
      [@ocaml.doc "Provides the name of the database engine to be used for this cluster."]
  multi_a_z : boolean_ option;
      [@ocaml.doc "Specifies whether the cluster has instances in multiple Availability Zones."]
  reader_endpoint : string_ option;
      [@ocaml.doc
        "The reader endpoint for the cluster. The reader endpoint for a cluster load balances \
         connections across the Amazon DocumentDB replicas that are available in a cluster. As \
         clients request new connections to the reader endpoint, Amazon DocumentDB distributes the \
         connection requests among the Amazon DocumentDB replicas in the cluster. This \
         functionality can help balance your read workload across multiple Amazon DocumentDB \
         replicas in your cluster. \n\n\
        \ If a failover occurs, and the Amazon DocumentDB replica that you are connected to is \
         promoted to be the primary instance, your connection is dropped. To continue sending your \
         read workload to other Amazon DocumentDB replicas in the cluster, you can then reconnect \
         to the reader endpoint."]
  endpoint : string_ option;
      [@ocaml.doc "Specifies the connection endpoint for the primary instance of the cluster."]
  earliest_restorable_time : t_stamp option;
      [@ocaml.doc
        "The earliest time to which a database can be restored with point-in-time restore."]
  percent_progress : string_ option;
      [@ocaml.doc "Specifies the progress of the operation as a percentage."]
  status : string_ option; [@ocaml.doc "Specifies the current state of this cluster."]
  db_subnet_group : string_ option;
      [@ocaml.doc
        "Specifies information on the subnet group that is associated with the cluster, including \
         the name, description, and subnets in the subnet group."]
  db_cluster_parameter_group : string_ option;
      [@ocaml.doc "Specifies the name of the cluster parameter group for the cluster."]
  db_cluster_identifier : string_ option;
      [@ocaml.doc
        "Contains a user-supplied cluster identifier. This identifier is the unique key that \
         identifies a cluster."]
  backup_retention_period : integer_optional option;
      [@ocaml.doc "Specifies the number of days for which automatic snapshots are retained."]
  availability_zones : availability_zones option;
      [@ocaml.doc
        "Provides the list of Amazon EC2 Availability Zones that instances in the cluster can be \
         created in."]
}
[@@ocaml.doc "Detailed information about a cluster."]

type nonrec stop_db_cluster_result = { db_cluster : db_cluster option [@ocaml.doc ""] }
[@@ocaml.doc ""]

type nonrec stop_db_cluster_message = {
  db_cluster_identifier : string_;
      [@ocaml.doc "The identifier of the cluster to stop. Example: [docdb-2019-05-28-15-24-52]"]
}
[@@ocaml.doc ""]

type nonrec invalid_db_instance_state_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The specified instance isn't in the {i available} state."]

type nonrec start_db_cluster_result = { db_cluster : db_cluster option [@ocaml.doc ""] }
[@@ocaml.doc ""]

type nonrec start_db_cluster_message = {
  db_cluster_identifier : string_;
      [@ocaml.doc "The identifier of the cluster to restart. Example: [docdb-2019-05-28-15-24-52]"]
}
[@@ocaml.doc ""]

type nonrec source_type =
  | Db_cluster_snapshot [@ocaml.doc ""]
  | Db_cluster [@ocaml.doc ""]
  | Db_snapshot [@ocaml.doc ""]
  | Db_security_group [@ocaml.doc ""]
  | Db_parameter_group [@ocaml.doc ""]
  | Db_instance [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec source_not_found_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The requested source could not be found."]

type nonrec source_ids_list = string_ list [@@ocaml.doc ""]

type nonrec snapshot_quota_exceeded_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The request would cause you to exceed the allowed number of snapshots."]

type nonrec shared_snapshot_quota_exceeded_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "You have exceeded the maximum number of accounts that you can share a manual DB snapshot with."]

type nonrec serverless_v2_scaling_configuration = {
  max_capacity : double_optional option;
      [@ocaml.doc
        "The maximum number of Amazon DocumentDB capacity units (DCUs) for an instance in an \
         Amazon DocumentDB Serverless cluster. You can specify DCU values in half-step increments, \
         such as 32, 32.5, 33, and so on."]
  min_capacity : double_optional option;
      [@ocaml.doc
        "The minimum number of Amazon DocumentDB capacity units (DCUs) for an instance in an \
         Amazon DocumentDB Serverless cluster. You can specify DCU values in half-step increments, \
         such as 8, 8.5, 9, and so on."]
}
[@@ocaml.doc "Sets the scaling configuration of an Amazon DocumentDB Serverless cluster."]

type nonrec serverless_v2_features_support = {
  max_capacity : double_optional option;
      [@ocaml.doc
        "The maximum number of Amazon DocumentDB capacity units (DCUs) for an instance in an \
         Amazon DocumentDB Serverless cluster. You can specify DCU values in half-step increments, \
         such as 32, 32.5, 33, and so on."]
  min_capacity : double_optional option;
      [@ocaml.doc
        "The minimum number of Amazon DocumentDB capacity units (DCUs) for an instance in an \
         Amazon DocumentDB Serverless cluster. You can specify DCU values in half-step increments, \
         such as 8, 8.5, 9, and so on."]
}
[@@ocaml.doc
  "Specifies any Amazon DocumentDB Serverless properties or limits that differ between Amazon \
   DocumentDB engine versions. You can test the values of this attribute when deciding which \
   Amazon DocumentDB version to use in a new or upgraded cluster. You can also retrieve the \
   version of an existing cluster and check whether that version supports certain Amazon \
   DocumentDB Serverless features before you attempt to use those features."]

type nonrec sns_topic_arn_not_found_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The SNS topic Amazon Resource Name (ARN) does not exist."]

type nonrec sns_no_authorization_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "You do not have permission to publish to the SNS topic Amazon Resource Name (ARN)."]

type nonrec sns_invalid_topic_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "Amazon SNS has responded that there is a problem with the specified topic."]

type nonrec restore_db_cluster_to_point_in_time_result = {
  db_cluster : db_cluster option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec restore_db_cluster_to_point_in_time_message = {
  network_type : string_ option;
      [@ocaml.doc
        "The network type of the cluster.\n\n\
        \ The network type is determined by the {!type-db_subnet_group} specified for the cluster. \
         A {!type-db_subnet_group} can support only the IPv4 protocol or the IPv4 and the IPv6 \
         protocols ([DUAL]).\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/documentdb/latest/developerguide/vpc-clusters.html \
         }DocumentDB clusters in a VPC} in the Amazon DocumentDB Developer Guide.\n\n\
        \ Valid Values: [IPV4] | [DUAL]"]
  storage_type : string_ option;
      [@ocaml.doc
        "The storage type to associate with the DB cluster.\n\n\
        \ For information on storage types for Amazon DocumentDB clusters, see Cluster storage \
         configurations in the {i Amazon DocumentDB Developer Guide}.\n\n\
        \ Valid values for storage type - [standard | iopt1] \n\n\
        \ Default value is [standard ]"]
  serverless_v2_scaling_configuration : serverless_v2_scaling_configuration option;
      [@ocaml.doc "Contains the scaling configuration of an Amazon DocumentDB Serverless cluster."]
  deletion_protection : boolean_optional option;
      [@ocaml.doc
        "Specifies whether this cluster can be deleted. If \
         {!type-restore_db_cluster_to_point_in_time_message.deletion_protection} is enabled, the \
         cluster cannot be deleted unless it is modified and \
         {!type-restore_db_cluster_to_point_in_time_message.deletion_protection} is disabled. \
         {!type-restore_db_cluster_to_point_in_time_message.deletion_protection} protects clusters \
         from being accidentally deleted."]
  enable_cloudwatch_logs_exports : log_type_list option;
      [@ocaml.doc
        "A list of log types that must be enabled for exporting to Amazon CloudWatch Logs."]
  kms_key_id : string_ option;
      [@ocaml.doc
        "The KMS key identifier to use when restoring an encrypted cluster from an encrypted \
         cluster.\n\n\
        \ The KMS key identifier is the Amazon Resource Name (ARN) for the KMS encryption key. If \
         you are restoring a cluster with the same Amazon Web Services account that owns the KMS \
         encryption key used to encrypt the new cluster, then you can use the KMS key alias \
         instead of the ARN for the KMS encryption key.\n\n\
        \ You can restore to a new cluster and encrypt the new cluster with an KMS key that is \
         different from the KMS key used to encrypt the source cluster. The new DB cluster is \
         encrypted with the KMS key identified by the \
         {!type-restore_db_cluster_to_point_in_time_message.kms_key_id} parameter.\n\n\
        \ If you do not specify a value for the \
         {!type-restore_db_cluster_to_point_in_time_message.kms_key_id} parameter, then the \
         following occurs:\n\n\
        \ \n\
         {ul {- If the cluster is encrypted, then the restored cluster is encrypted using the KMS \
         key that was used to encrypt the source cluster.} {- If the cluster is not encrypted, \
         then the restored cluster is not encrypted.}}\n\
        \ If {!type-restore_db_cluster_to_point_in_time_message.db_cluster_identifier} refers to a \
         cluster that is not encrypted, then the restore request is rejected."]
  tags : tag_list option; [@ocaml.doc "The tags to be assigned to the restored cluster."]
  vpc_security_group_ids : vpc_security_group_id_list option;
      [@ocaml.doc "A list of VPC security groups that the new cluster belongs to."]
  db_subnet_group_name : string_ option;
      [@ocaml.doc
        "The subnet group name to use for the new cluster.\n\n\
        \ Constraints: If provided, must match the name of an existing {!type-db_subnet_group}.\n\n\
        \ Example: [mySubnetgroup]"]
  port : integer_optional option;
      [@ocaml.doc
        "The port number on which the new cluster accepts connections.\n\n\
        \ Constraints: Must be a value from [1150] to [65535]. \n\n\
        \ Default: The default port for the engine."]
  use_latest_restorable_time : boolean_ option;
      [@ocaml.doc
        "A value that is set to [true] to restore the cluster to the latest restorable backup \
         time, and [false] otherwise. \n\n\
        \ Default: [false] \n\n\
        \ Constraints: Cannot be specified if the \
         {!type-restore_db_cluster_to_point_in_time_message.restore_to_time} parameter is \
         provided."]
  restore_to_time : t_stamp option;
      [@ocaml.doc
        "The date and time to restore the cluster to.\n\n\
        \ Valid values: A time in Universal Coordinated Time (UTC) format.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be before the latest restorable time for the instance.} {- Must be specified \
         if the {!type-restore_db_cluster_to_point_in_time_message.use_latest_restorable_time} \
         parameter is not provided.} {- Cannot be specified if the \
         {!type-restore_db_cluster_to_point_in_time_message.use_latest_restorable_time} parameter \
         is [true].} {- Cannot be specified if the \
         {!type-restore_db_cluster_to_point_in_time_message.restore_type} parameter is \
         [copy-on-write].}}\n\
        \ Example: [2015-03-07T23:45:00Z]"]
  source_db_cluster_identifier : string_;
      [@ocaml.doc
        "The identifier of the source cluster from which to restore.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match the identifier of an existing {!type-db_cluster}.}}"]
  restore_type : string_ option;
      [@ocaml.doc
        "The type of restore to be performed. You can specify one of the following values:\n\n\
        \ \n\
         {ul {- [full-copy] - The new DB cluster is restored as a full copy of the source DB \
         cluster.} {- [copy-on-write] - The new DB cluster is restored as a clone of the source DB \
         cluster.}}\n\
        \ Constraints: You can't specify [copy-on-write] if the engine version of the source DB \
         cluster is earlier than 1.11.\n\n\
        \ If you don't specify a {!type-restore_db_cluster_to_point_in_time_message.restore_type} \
         value, then the new DB cluster is restored as a full copy of the source DB cluster."]
  db_cluster_identifier : string_;
      [@ocaml.doc
        "The name of the new cluster to be created.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must contain from 1 to 63 letters, numbers, or hyphens.} {- The first character \
         must be a letter.} {- Cannot end with a hyphen or contain two consecutive hyphens.}}"]
}
[@@ocaml.doc "Represents the input to [RestoreDBClusterToPointInTime]."]

type nonrec network_type_not_supported = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "The network type is not supported by either {!type-db_subnet_group} or the DB engine version."]

type nonrec kms_key_not_accessible_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "An error occurred when accessing an KMS key."]

type nonrec invalid_vpc_network_state_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "The subnet group doesn't cover all Availability Zones after it is created because of changes \
   that were made."]

type nonrec invalid_subnet = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "The requested subnet is not valid, or multiple subnets were requested that are not all in a \
   common virtual private cloud (VPC)."]

type nonrec invalid_restore_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "You cannot restore from a virtual private cloud (VPC) backup to a non-VPC DB instance."]

type nonrec invalid_db_snapshot_state_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The state of the snapshot doesn't allow deletion."]

type nonrec invalid_db_cluster_snapshot_state_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The provided value isn't a valid cluster snapshot state."]

type nonrec insufficient_storage_cluster_capacity_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "There is not enough storage available for the current action. You might be able to resolve this \
   error by updating your subnet group to use different Availability Zones that have more storage \
   available."]

type nonrec insufficient_db_cluster_capacity_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The cluster doesn't have enough capacity for the current operation."]

type nonrec db_subnet_group_not_found_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "[DBSubnetGroupName] doesn't refer to an existing subnet group."]

type nonrec db_cluster_snapshot_not_found_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "[DBClusterSnapshotIdentifier] doesn't refer to an existing cluster snapshot."]

type nonrec db_cluster_quota_exceeded_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "The cluster can't be created because you have reached the maximum allowed quota of clusters."]

type nonrec db_cluster_already_exists_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "You already have a cluster with the given identifier."]

type nonrec restore_db_cluster_from_snapshot_result = {
  db_cluster : db_cluster option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec restore_db_cluster_from_snapshot_message = {
  network_type : string_ option;
      [@ocaml.doc
        "The network type of the cluster.\n\n\
        \ The network type is determined by the {!type-db_subnet_group} specified for the cluster. \
         A {!type-db_subnet_group} can support only the IPv4 protocol or the IPv4 and the IPv6 \
         protocols ([DUAL]).\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/documentdb/latest/developerguide/vpc-clusters.html \
         }DocumentDB clusters in a VPC} in the Amazon DocumentDB Developer Guide.\n\n\
        \ Valid Values: [IPV4] | [DUAL]"]
  storage_type : string_ option;
      [@ocaml.doc
        "The storage type to associate with the DB cluster.\n\n\
        \ For information on storage types for Amazon DocumentDB clusters, see Cluster storage \
         configurations in the {i Amazon DocumentDB Developer Guide}.\n\n\
        \ Valid values for storage type - [standard | iopt1] \n\n\
        \ Default value is [standard ]"]
  serverless_v2_scaling_configuration : serverless_v2_scaling_configuration option;
      [@ocaml.doc "Contains the scaling configuration of an Amazon DocumentDB Serverless cluster."]
  db_cluster_parameter_group_name : string_ option;
      [@ocaml.doc
        "The name of the DB cluster parameter group to associate with this DB cluster.\n\n\
        \  {i Type:} String. \194\160 \194\160 \194\160 {i Required:} No.\n\n\
        \ If this argument is omitted, the default DB cluster parameter group is used. If \
         supplied, must match the name of an existing default DB cluster parameter group. The \
         string must consist of from 1 to 255 letters, numbers or hyphens. Its first character \
         must be a letter, and it cannot end with a hyphen or contain two consecutive hyphens."]
  deletion_protection : boolean_optional option;
      [@ocaml.doc
        "Specifies whether this cluster can be deleted. If \
         {!type-restore_db_cluster_from_snapshot_message.deletion_protection} is enabled, the \
         cluster cannot be deleted unless it is modified and \
         {!type-restore_db_cluster_from_snapshot_message.deletion_protection} is disabled. \
         {!type-restore_db_cluster_from_snapshot_message.deletion_protection} protects clusters \
         from being accidentally deleted."]
  enable_cloudwatch_logs_exports : log_type_list option;
      [@ocaml.doc
        "A list of log types that must be enabled for exporting to Amazon CloudWatch Logs."]
  kms_key_id : string_ option;
      [@ocaml.doc
        "The KMS key identifier to use when restoring an encrypted cluster from a DB snapshot or \
         cluster snapshot.\n\n\
        \ The KMS key identifier is the Amazon Resource Name (ARN) for the KMS encryption key. If \
         you are restoring a cluster with the same Amazon Web Services account that owns the KMS \
         encryption key used to encrypt the new cluster, then you can use the KMS key alias \
         instead of the ARN for the KMS encryption key.\n\n\
        \ If you do not specify a value for the \
         {!type-restore_db_cluster_from_snapshot_message.kms_key_id} parameter, then the following \
         occurs:\n\n\
        \ \n\
         {ul {- If the snapshot or cluster snapshot in \
         {!type-restore_db_cluster_from_snapshot_message.snapshot_identifier} is encrypted, then \
         the restored cluster is encrypted using the KMS key that was used to encrypt the snapshot \
         or the cluster snapshot.} {- If the snapshot or the cluster snapshot in \
         {!type-restore_db_cluster_from_snapshot_message.snapshot_identifier} is not encrypted, \
         then the restored DB cluster is not encrypted.}}"]
  tags : tag_list option; [@ocaml.doc "The tags to be assigned to the restored cluster."]
  vpc_security_group_ids : vpc_security_group_id_list option;
      [@ocaml.doc
        "A list of virtual private cloud (VPC) security groups that the new cluster will belong to."]
  db_subnet_group_name : string_ option;
      [@ocaml.doc
        "The name of the subnet group to use for the new cluster.\n\n\
        \ Constraints: If provided, must match the name of an existing {!type-db_subnet_group}.\n\n\
        \ Example: [mySubnetgroup]"]
  port : integer_optional option;
      [@ocaml.doc
        "The port number on which the new cluster accepts connections.\n\n\
        \ Constraints: Must be a value from [1150] to [65535].\n\n\
        \ Default: The same port as the original cluster."]
  engine_version : string_ option;
      [@ocaml.doc "The version of the database engine to use for the new cluster."]
  engine : string_;
      [@ocaml.doc
        "The database engine to use for the new cluster.\n\n\
        \ Default: The same as source.\n\n\
        \ Constraint: Must be compatible with the engine of the source."]
  snapshot_identifier : string_;
      [@ocaml.doc
        "The identifier for the snapshot or cluster snapshot to restore from.\n\n\
        \ You can use either the name or the Amazon Resource Name (ARN) to specify a cluster \
         snapshot. However, you can use only the ARN to specify a snapshot.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match the identifier of an existing snapshot.}}"]
  db_cluster_identifier : string_;
      [@ocaml.doc
        "The name of the cluster to create from the snapshot or cluster snapshot. This parameter \
         isn't case sensitive.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must contain from 1 to 63 letters, numbers, or hyphens.} {- The first character \
         must be a letter.} {- Cannot end with a hyphen or contain two consecutive hyphens.}}\n\
        \ Example: [my-snapshot-id]"]
  availability_zones : availability_zones option;
      [@ocaml.doc
        "Provides the list of Amazon EC2 Availability Zones that instances in the restored DB \
         cluster can be created in."]
}
[@@ocaml.doc "Represents the input to [RestoreDBClusterFromSnapshot]."]

type nonrec db_snapshot_not_found_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "[DBSnapshotIdentifier] doesn't refer to an existing snapshot."]

type nonrec pending_maintenance_action = {
  description : string_ option;
      [@ocaml.doc "A description providing more detail about the maintenance action."]
  current_apply_date : t_stamp option;
      [@ocaml.doc
        "The effective date when the pending maintenance action is applied to the resource."]
  opt_in_status : string_ option;
      [@ocaml.doc "Indicates the type of opt-in request that has been received for the resource."]
  forced_apply_date : t_stamp option;
      [@ocaml.doc
        "The date when the maintenance action is automatically applied. The maintenance action is \
         applied to the resource on this date regardless of the maintenance window for the \
         resource. If this date is specified, any [immediate] opt-in requests are ignored."]
  auto_applied_after_date : t_stamp option;
      [@ocaml.doc
        "The date of the maintenance window when the action is applied. The maintenance action is \
         applied to the resource during its first maintenance window after this date. If this date \
         is specified, any [next-maintenance] opt-in requests are ignored."]
  action : string_ option;
      [@ocaml.doc "The type of pending maintenance action that is available for the resource."]
}
[@@ocaml.doc "Provides information about a pending maintenance action for a resource."]

type nonrec pending_maintenance_action_details = pending_maintenance_action list [@@ocaml.doc ""]

type nonrec resource_pending_maintenance_actions = {
  pending_maintenance_action_details : pending_maintenance_action_details option;
      [@ocaml.doc
        "A list that provides details about the pending maintenance actions for the resource."]
  resource_identifier : string_ option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the resource that has pending maintenance actions."]
}
[@@ocaml.doc "Represents the output of [ApplyPendingMaintenanceAction]."]

type nonrec resource_not_found_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The specified resource ID was not found."]

type nonrec apply_method = Pending_reboot [@ocaml.doc ""] | Immediate [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec parameter = {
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
  apply_type : string_ option; [@ocaml.doc "Specifies the engine-specific parameters type."]
  source : string_ option; [@ocaml.doc "Indicates the source of the parameter value."]
  description : string_ option; [@ocaml.doc "Provides a description of the parameter."]
  parameter_value : string_ option;
      [@ocaml.doc
        "Specifies the value of the parameter. Must be one or more of the cluster parameter's \
         {!type-parameter.allowed_values} in CSV format:\n\n\
        \ Valid values are:\n\n\
        \ \n\
         {ul {- [enabled]: The cluster accepts secure connections using TLS version 1.0 through \
         1.3.} {- [disabled]: The cluster does not accept secure connections using TLS.} {- \
         [fips-140-3]: The cluster only accepts secure connections per the requirements of the \
         Federal Information Processing Standards (FIPS) publication 140-3. Only supported \
         starting with Amazon DocumentDB 5.0 (engine version 3.0.3727) clusters in these regions: \
         ca-central-1, us-west-2, us-east-1, us-east-2, us-gov-east-1, us-gov-west-1.} {- \
         [tls1.2+]: The cluster accepts secure connections using TLS version 1.2 and above. Only \
         supported starting with Amazon DocumentDB 4.0 (engine version 2.0.10980) and Amazon \
         DocumentDB 5.0 (engine version 3.0.11051).} {- [tls1.3+]: The cluster accepts secure \
         connections using TLS version 1.3 and above. Only supported starting with Amazon \
         DocumentDB 4.0 (engine version 2.0.10980) and Amazon DocumentDB 5.0 (engine version \
         3.0.11051).}}"]
  parameter_name : string_ option; [@ocaml.doc "Specifies the name of the parameter."]
}
[@@ocaml.doc "Detailed information about an individual parameter."]

type nonrec parameters_list = parameter list [@@ocaml.doc ""]

type nonrec reset_db_cluster_parameter_group_message = {
  parameters : parameters_list option;
      [@ocaml.doc
        "A list of parameter names in the cluster parameter group to reset to the default values. \
         You can't use this parameter if the \
         {!type-reset_db_cluster_parameter_group_message.reset_all_parameters} parameter is set to \
         [true]."]
  reset_all_parameters : boolean_ option;
      [@ocaml.doc
        "A value that is set to [true] to reset all parameters in the cluster parameter group to \
         their default values, and [false] otherwise. You can't use this parameter if there is a \
         list of parameter names specified for the \
         {!type-reset_db_cluster_parameter_group_message.parameters} parameter."]
  db_cluster_parameter_group_name : string_;
      [@ocaml.doc "The name of the cluster parameter group to reset."]
}
[@@ocaml.doc "Represents the input to [ResetDBClusterParameterGroup]."]

type nonrec invalid_db_parameter_group_state_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The parameter group is in use, or it is in a state that is not valid. If you are trying to \
   delete the parameter group, you can't delete it when the parameter group is in this state."]

type nonrec db_parameter_group_not_found_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "[DBParameterGroupName] doesn't refer to an existing parameter group."]

type nonrec db_cluster_parameter_group_name_message = {
  db_cluster_parameter_group_name : string_ option;
      [@ocaml.doc
        "The name of a cluster parameter group.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be from 1 to 255 letters or numbers.} {- The first character must be a \
         letter.} {- Cannot end with a hyphen or contain two consecutive hyphens.}}\n\
        \  This value is stored as a lowercase string."]
}
[@@ocaml.doc "Contains the name of a cluster parameter group."]

type nonrec key_list = string_ list [@@ocaml.doc ""]

type nonrec remove_tags_from_resource_message = {
  tag_keys : key_list; [@ocaml.doc "The tag key (name) of the tag to be removed."]
  resource_name : string_;
      [@ocaml.doc
        "The Amazon DocumentDB resource that the tags are removed from. This value is an Amazon \
         Resource Name (ARN)."]
}
[@@ocaml.doc "Represents the input to [RemoveTagsFromResource]."]

type nonrec db_instance_not_found_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "[DBInstanceIdentifier] doesn't refer to an existing instance."]

type nonrec event_categories_list = string_ list [@@ocaml.doc ""]

type nonrec event_subscription = {
  event_subscription_arn : string_ option;
      [@ocaml.doc "The Amazon Resource Name (ARN) for the event subscription."]
  enabled : boolean_ option;
      [@ocaml.doc
        "A Boolean value indicating whether the subscription is enabled. A value of [true] \
         indicates that the subscription is enabled."]
  event_categories_list : event_categories_list option;
      [@ocaml.doc
        "A list of event categories for the Amazon DocumentDB event notification subscription."]
  source_ids_list : source_ids_list option;
      [@ocaml.doc "A list of source IDs for the Amazon DocumentDB event notification subscription."]
  source_type : string_ option;
      [@ocaml.doc "The source type for the Amazon DocumentDB event notification subscription."]
  subscription_creation_time : string_ option;
      [@ocaml.doc
        "The time at which the Amazon DocumentDB event notification subscription was created."]
  status : string_ option;
      [@ocaml.doc
        "The status of the Amazon DocumentDB event notification subscription.\n\n\
        \ Constraints:\n\n\
        \ Can be one of the following: [creating], [modifying], [deleting], [active], \
         [no-permission], [topic-not-exist] \n\n\
        \ The [no-permission] status indicates that Amazon DocumentDB no longer has permission to \
         post to the SNS topic. The [topic-not-exist] status indicates that the topic was deleted \
         after the subscription was created."]
  sns_topic_arn : string_ option;
      [@ocaml.doc "The topic ARN of the Amazon DocumentDB event notification subscription."]
  cust_subscription_id : string_ option;
      [@ocaml.doc "The Amazon DocumentDB event notification subscription ID."]
  customer_aws_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services customer account that is associated with the Amazon DocumentDB \
         event notification subscription."]
}
[@@ocaml.doc "Detailed information about an event to which you have subscribed."]

type nonrec remove_source_identifier_from_subscription_result = {
  event_subscription : event_subscription option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec remove_source_identifier_from_subscription_message = {
  source_identifier : string_;
      [@ocaml.doc
        "The source identifier to be removed from the subscription, such as the instance \
         identifier for an instance, or the name of a security group."]
  subscription_name : string_;
      [@ocaml.doc
        "The name of the Amazon DocumentDB event notification subscription that you want to remove \
         a source identifier from."]
}
[@@ocaml.doc "Represents the input to [RemoveSourceIdentifierFromSubscription]."]

type nonrec remove_from_global_cluster_result = {
  global_cluster : global_cluster option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec remove_from_global_cluster_message = {
  db_cluster_identifier : string_;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) identifying the cluster that was detached from the Amazon \
         DocumentDB global cluster."]
  global_cluster_identifier : global_cluster_identifier;
      [@ocaml.doc "The cluster identifier to detach from the Amazon DocumentDB global cluster."]
}
[@@ocaml.doc "Represents the input to [RemoveFromGlobalCluster]."]

type nonrec integer = int [@@ocaml.doc ""]

type nonrec endpoint = {
  hosted_zone_id : string_ option;
      [@ocaml.doc "Specifies the ID that Amazon Route 53 assigns when you create a hosted zone."]
  port : integer option; [@ocaml.doc "Specifies the port that the database engine is listening on."]
  address : string_ option; [@ocaml.doc "Specifies the DNS address of the instance."]
}
[@@ocaml.doc
  "Network information for accessing a cluster or instance. Client programs must specify a valid \
   endpoint to access these Amazon DocumentDB resources."]

type nonrec network_type_list = string_ list [@@ocaml.doc ""]

type nonrec db_subnet_group = {
  supported_network_types : network_type_list option;
      [@ocaml.doc
        "The network type of the DB subnet group.\n\n\
        \ Valid Values: [IPV4] | [DUAL] \n\n\
        \ A {!type-db_subnet_group} can support only the IPv4 protocol or the IPv4 and the IPv6 \
         protocols (DUAL)."]
  db_subnet_group_arn : string_ option;
      [@ocaml.doc "The Amazon Resource Name (ARN) for the DB subnet group."]
  subnets : subnet_list option;
      [@ocaml.doc "Detailed information about one or more subnets within a subnet group."]
  subnet_group_status : string_ option; [@ocaml.doc "Provides the status of the subnet group."]
  vpc_id : string_ option;
      [@ocaml.doc "Provides the virtual private cloud (VPC) ID of the subnet group."]
  db_subnet_group_description : string_ option;
      [@ocaml.doc "Provides the description of the subnet group."]
  db_subnet_group_name : string_ option; [@ocaml.doc "The name of the subnet group."]
}
[@@ocaml.doc "Detailed information about a subnet group."]

type nonrec pending_cloudwatch_logs_exports = {
  log_types_to_disable : log_type_list option;
      [@ocaml.doc
        "Log types that are in the process of being enabled. After they are enabled, these log \
         types are exported to Amazon CloudWatch Logs."]
  log_types_to_enable : log_type_list option;
      [@ocaml.doc
        "Log types that are in the process of being deactivated. After they are deactivated, these \
         log types aren't exported to CloudWatch Logs."]
}
[@@ocaml.doc
  "A list of the log types whose configuration is still pending. These log types are in the \
   process of being activated or deactivated."]

type nonrec pending_modified_values = {
  pending_cloudwatch_logs_exports : pending_cloudwatch_logs_exports option;
      [@ocaml.doc
        "A list of the log types whose configuration is still pending. These log types are in the \
         process of being activated or deactivated."]
  db_subnet_group_name : string_ option; [@ocaml.doc "The new subnet group for the instance."]
  ca_certificate_identifier : string_ option;
      [@ocaml.doc
        "Specifies the identifier of the certificate authority (CA) certificate for the DB \
         instance."]
  storage_type : string_ option;
      [@ocaml.doc "Specifies the storage type to be associated with the instance."]
  db_instance_identifier : string_ option;
      [@ocaml.doc
        "Contains the new {!type-pending_modified_values.db_instance_identifier} for the instance \
         that will be applied or is currently being applied."]
  iops : integer_optional option;
      [@ocaml.doc
        "Specifies the new Provisioned IOPS value for the instance that will be applied or is \
         currently being applied."]
  license_model : string_ option;
      [@ocaml.doc
        "The license model for the instance.\n\n\
        \ Valid values: [license-included], [bring-your-own-license], [general-public-license]"]
  engine_version : string_ option; [@ocaml.doc "Indicates the database engine version."]
  multi_a_z : boolean_optional option;
      [@ocaml.doc "Indicates that the Single-AZ instance is to change to a Multi-AZ deployment."]
  backup_retention_period : integer_optional option;
      [@ocaml.doc "Specifies the pending number of days for which automated backups are retained."]
  port : integer_optional option; [@ocaml.doc "Specifies the pending port for the instance."]
  master_user_password : string_ option;
      [@ocaml.doc
        "Contains the pending or currently in-progress change of the master credentials for the \
         instance."]
  allocated_storage : integer_optional option;
      [@ocaml.doc
        "Contains the new {!type-pending_modified_values.allocated_storage} size for then instance \
         that will be applied or is currently being applied."]
  db_instance_class : string_ option;
      [@ocaml.doc
        "Contains the new {!type-pending_modified_values.db_instance_class} for the instance that \
         will be applied or is currently being applied."]
}
[@@ocaml.doc
  "One or more modified settings for an instance. These modified settings have been requested, but \
   haven't been applied yet."]

type nonrec db_instance_status_info = {
  message : string_ option;
      [@ocaml.doc
        "Details of the error if there is an error for the instance. If the instance is not in an \
         error state, this value is blank."]
  status : string_ option;
      [@ocaml.doc
        "Status of the instance. For a {!type-db_instance_status_info.status_type} of read \
         replica, the values can be [replicating], error, [stopped], or [terminated]."]
  normal : boolean_ option;
      [@ocaml.doc
        "A Boolean value that is [true] if the instance is operating normally, or [false] if the \
         instance is in an error state."]
  status_type : string_ option; [@ocaml.doc "This value is currently \"[read replication].\""]
}
[@@ocaml.doc "Provides a list of status information for an instance."]

type nonrec db_instance_status_info_list = db_instance_status_info list [@@ocaml.doc ""]

type nonrec certificate_details = {
  valid_till : t_stamp option;
      [@ocaml.doc "The expiration date of the DB instance\226\128\153s server certificate."]
  ca_identifier : string_ option;
      [@ocaml.doc
        "The CA identifier of the CA certificate used for the DB instance's server certificate."]
}
[@@ocaml.doc
  "Returns the details of the DB instance\226\128\153s server certificate.\n\n\
  \ For more information, see {{: \
   https://docs.aws.amazon.com/documentdb/latest/developerguide/ca_cert_rotation.html }Updating \
   Your Amazon DocumentDB TLS Certificates} and {{: \
   https://docs.aws.amazon.com/documentdb/latest/developerguide/security.encryption.ssl.html } \
   Encrypting Data in Transit} in the {i Amazon DocumentDB Developer Guide}."]

type nonrec db_instance = {
  performance_insights_kms_key_id : string_ option;
      [@ocaml.doc
        "The KMS key identifier for encryption of Performance Insights data. The KMS key ID is the \
         Amazon Resource Name (ARN), KMS key identifier, or the KMS key alias for the KMS \
         encryption key."]
  performance_insights_enabled : boolean_optional option;
      [@ocaml.doc
        "Set to [true] if Amazon RDS Performance Insights is enabled for the DB instance, and \
         otherwise [false]."]
  certificate_details : certificate_details option;
      [@ocaml.doc "The details of the DB instance's server certificate."]
  enabled_cloudwatch_logs_exports : log_type_list option;
      [@ocaml.doc
        "A list of log types that this instance is configured to export to CloudWatch Logs."]
  db_instance_arn : string_ option; [@ocaml.doc "The Amazon Resource Name (ARN) for the instance."]
  promotion_tier : integer_optional option;
      [@ocaml.doc
        "A value that specifies the order in which an Amazon DocumentDB replica is promoted to the \
         primary instance after a failure of the existing primary instance."]
  copy_tags_to_snapshot : boolean_optional option;
      [@ocaml.doc
        "A value that indicates whether to copy tags from the DB instance to snapshots of the DB \
         instance. By default, tags are not copied."]
  ca_certificate_identifier : string_ option;
      [@ocaml.doc "The identifier of the CA certificate for this DB instance."]
  dbi_resource_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services Region-unique, immutable identifier for the instance. This \
         identifier is found in CloudTrail log entries whenever the KMS key for the instance is \
         accessed."]
  kms_key_id : string_ option;
      [@ocaml.doc
        "If {!type-db_instance.storage_encrypted} is [true], the KMS key identifier for the \
         encrypted instance."]
  storage_encrypted : boolean_ option;
      [@ocaml.doc "Specifies whether or not the instance is encrypted."]
  db_cluster_identifier : string_ option;
      [@ocaml.doc
        "Contains the name of the cluster that the instance is a member of if the instance is a \
         member of a cluster."]
  status_infos : db_instance_status_info_list option;
      [@ocaml.doc
        "The status of a read replica. If the instance is not a read replica, this is blank."]
  publicly_accessible : boolean_ option;
      [@ocaml.doc
        "Not supported. Amazon DocumentDB does not currently support public endpoints. The value \
         of {!type-db_instance.publicly_accessible} is always [false]."]
  auto_minor_version_upgrade : boolean_ option;
      [@ocaml.doc
        "Does not apply. This parameter does not apply to Amazon DocumentDB. Amazon DocumentDB \
         does not perform minor version upgrades regardless of the value set."]
  engine_version : string_ option; [@ocaml.doc "Indicates the database engine version."]
  latest_restorable_time : t_stamp option;
      [@ocaml.doc
        "Specifies the latest time to which a database can be restored with point-in-time restore."]
  pending_modified_values : pending_modified_values option;
      [@ocaml.doc
        "Specifies that changes to the instance are pending. This element is included only when \
         changes are pending. Specific changes are identified by subelements."]
  preferred_maintenance_window : string_ option;
      [@ocaml.doc
        "Specifies the weekly time range during which system maintenance can occur, in Universal \
         Coordinated Time (UTC)."]
  db_subnet_group : db_subnet_group option;
      [@ocaml.doc
        "Specifies information on the subnet group that is associated with the instance, including \
         the name, description, and subnets in the subnet group."]
  availability_zone : string_ option;
      [@ocaml.doc "Specifies the name of the Availability Zone that the instance is located in."]
  vpc_security_groups : vpc_security_group_membership_list option;
      [@ocaml.doc "Provides a list of VPC security group elements that the instance belongs to."]
  backup_retention_period : integer option;
      [@ocaml.doc "Specifies the number of days for which automatic snapshots are retained."]
  preferred_backup_window : string_ option;
      [@ocaml.doc
        "Specifies the daily time range during which automated backups are created if automated \
         backups are enabled, as determined by the {!type-db_instance.backup_retention_period}."]
  instance_create_time : t_stamp option;
      [@ocaml.doc "Provides the date and time that the instance was created."]
  endpoint : endpoint option; [@ocaml.doc "Specifies the connection endpoint."]
  db_instance_status : string_ option; [@ocaml.doc "Specifies the current state of this database."]
  engine : string_ option;
      [@ocaml.doc "Provides the name of the database engine to be used for this instance."]
  db_instance_class : string_ option;
      [@ocaml.doc "Contains the name of the compute and memory capacity class of the instance."]
  db_instance_identifier : string_ option;
      [@ocaml.doc
        "Contains a user-provided database identifier. This identifier is the unique key that \
         identifies an instance."]
}
[@@ocaml.doc "Detailed information about an instance."]

type nonrec reboot_db_instance_result = { db_instance : db_instance option [@ocaml.doc ""] }
[@@ocaml.doc ""]

type nonrec reboot_db_instance_message = {
  force_failover : boolean_optional option;
      [@ocaml.doc
        "When [true], the reboot is conducted through a Multi-AZ failover. \n\n\
        \ Constraint: You can't specify [true] if the instance is not configured for Multi-AZ."]
  db_instance_identifier : string_;
      [@ocaml.doc
        "The instance identifier. This parameter is stored as a lowercase string.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match the identifier of an existing {!type-db_instance}.}}"]
}
[@@ocaml.doc "Represents the input to [RebootDBInstance]."]

type nonrec pending_maintenance_actions = resource_pending_maintenance_actions list [@@ocaml.doc ""]

type nonrec pending_maintenance_actions_message = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by [MaxRecords]."]
  pending_maintenance_actions : pending_maintenance_actions option;
      [@ocaml.doc "The maintenance actions to be applied."]
}
[@@ocaml.doc "Represents the output of [DescribePendingMaintenanceActions]."]

type nonrec availability_zone_list = availability_zone list [@@ocaml.doc ""]

type nonrec orderable_db_instance_option = {
  storage_type : string_ option; [@ocaml.doc "The storage type to associate with the DB cluster"]
  vpc : boolean_ option;
      [@ocaml.doc "Indicates whether an instance is in a virtual private cloud (VPC)."]
  availability_zones : availability_zone_list option;
      [@ocaml.doc "A list of Availability Zones for an instance."]
  license_model : string_ option; [@ocaml.doc "The license model for an instance."]
  db_instance_class : string_ option; [@ocaml.doc "The instance class for an instance."]
  engine_version : string_ option; [@ocaml.doc "The engine version of an instance."]
  engine : string_ option; [@ocaml.doc "The engine type of an instance."]
}
[@@ocaml.doc "The options that are available for an instance."]

type nonrec orderable_db_instance_options_list = orderable_db_instance_option list [@@ocaml.doc ""]

type nonrec orderable_db_instance_options_message = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by [MaxRecords]."]
  orderable_db_instance_options : orderable_db_instance_options_list option;
      [@ocaml.doc "The options that are available for a particular orderable instance."]
}
[@@ocaml.doc "Represents the output of [DescribeOrderableDBInstanceOptions]."]

type nonrec modify_global_cluster_result = {
  global_cluster : global_cluster option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec modify_global_cluster_message = {
  deletion_protection : boolean_optional option;
      [@ocaml.doc
        "Indicates if the global cluster has deletion protection enabled. The global cluster can't \
         be deleted when deletion protection is enabled."]
  new_global_cluster_identifier : global_cluster_identifier option;
      [@ocaml.doc
        "The new identifier for a global cluster when you modify a global cluster. This value is \
         stored as a lowercase string.\n\n\
        \ \n\
         {ul {- Must contain from 1 to 63 letters, numbers, or hyphens\n\n\
        \ The first character must be a letter\n\n\
        \ Can't end with a hyphen or contain two consecutive hyphens}}\n\
        \ Example: [my-cluster2]"]
  global_cluster_identifier : global_cluster_identifier;
      [@ocaml.doc
        "The identifier for the global cluster being modified. This parameter isn't \
         case-sensitive.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match the identifier of an existing global cluster.}}"]
}
[@@ocaml.doc "Represents the input to [ModifyGlobalCluster]."]

type nonrec modify_event_subscription_result = {
  event_subscription : event_subscription option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec modify_event_subscription_message = {
  enabled : boolean_optional option;
      [@ocaml.doc "A Boolean value; set to [true] to activate the subscription."]
  event_categories : event_categories_list option;
      [@ocaml.doc
        "A list of event categories for a {!type-modify_event_subscription_message.source_type} \
         that you want to subscribe to."]
  source_type : string_ option;
      [@ocaml.doc
        "The type of source that is generating the events. For example, if you want to be notified \
         of events generated by an instance, set this parameter to [db-instance]. If this value is \
         not specified, all events are returned.\n\n\
        \ Valid values: [db-instance], [db-parameter-group], [db-security-group]"]
  sns_topic_arn : string_ option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the SNS topic created for event notification. The ARN \
         is created by Amazon SNS when you create a topic and subscribe to it."]
  subscription_name : string_;
      [@ocaml.doc "The name of the Amazon DocumentDB event notification subscription."]
}
[@@ocaml.doc "Represents the input to [ModifyEventSubscription]."]

type nonrec event_subscription_quota_exceeded_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "You have reached the maximum number of event subscriptions."]

type nonrec modify_db_subnet_group_result = {
  db_subnet_group : db_subnet_group option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec modify_db_subnet_group_message = {
  subnet_ids : subnet_identifier_list;
      [@ocaml.doc "The Amazon EC2 subnet IDs for the subnet group."]
  db_subnet_group_description : string_ option; [@ocaml.doc "The description for the subnet group."]
  db_subnet_group_name : string_;
      [@ocaml.doc
        "The name for the subnet group. This value is stored as a lowercase string. You can't \
         modify the default subnet group. \n\n\
        \ Constraints: Must match the name of an existing {!type-db_subnet_group}. Must not be \
         default.\n\n\
        \ Example: [mySubnetgroup]"]
}
[@@ocaml.doc "Represents the input to [ModifyDBSubnetGroup]."]

type nonrec db_subnet_quota_exceeded_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "The request would cause you to exceed the allowed number of subnets in a subnet group."]

type nonrec db_subnet_group_does_not_cover_enough_a_zs = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "Subnets in the subnet group should cover at least two Availability Zones unless there is only \
   one Availability Zone."]

type nonrec modify_db_instance_result = { db_instance : db_instance option [@ocaml.doc ""] }
[@@ocaml.doc ""]

type nonrec modify_db_instance_message = {
  certificate_rotation_restart : boolean_optional option;
      [@ocaml.doc
        "Specifies whether the DB instance is restarted when you rotate your SSL/TLS certificate.\n\n\
        \ By default, the DB instance is restarted when you rotate your SSL/TLS certificate. The \
         certificate is not updated until the DB instance is restarted.\n\n\
        \  Set this parameter only if you are {i not} using SSL/TLS to connect to the DB instance.\n\n\
        \  If you are using SSL/TLS to connect to the DB instance, see {{: \
         https://docs.aws.amazon.com/documentdb/latest/developerguide/ca_cert_rotation.html \
         }Updating Your Amazon DocumentDB TLS Certificates} and {{: \
         https://docs.aws.amazon.com/documentdb/latest/developerguide/security.encryption.ssl.html \
         } Encrypting Data in Transit} in the {i Amazon DocumentDB Developer Guide}."]
  performance_insights_kms_key_id : string_ option;
      [@ocaml.doc
        "The KMS key identifier for encryption of Performance Insights data.\n\n\
        \ The KMS key identifier is the key ARN, key ID, alias ARN, or alias name for the KMS key.\n\n\
        \ If you do not specify a value for PerformanceInsightsKMSKeyId, then Amazon DocumentDB \
         uses your default KMS key. There is a default KMS key for your Amazon Web Services \
         account. Your Amazon Web Services account has a different default KMS key for each Amazon \
         Web Services region."]
  enable_performance_insights : boolean_optional option;
      [@ocaml.doc
        "A value that indicates whether to enable Performance Insights for the DB Instance. For \
         more information, see {{: \
         https://docs.aws.amazon.com/documentdb/latest/developerguide/performance-insights.html \
         }Using Amazon Performance Insights}."]
  promotion_tier : integer_optional option;
      [@ocaml.doc
        "A value that specifies the order in which an Amazon DocumentDB replica is promoted to the \
         primary instance after a failure of the existing primary instance.\n\n\
        \ Default: 1\n\n\
        \ Valid values: 0-15"]
  copy_tags_to_snapshot : boolean_optional option;
      [@ocaml.doc
        "A value that indicates whether to copy all tags from the DB instance to snapshots of the \
         DB instance. By default, tags are not copied."]
  ca_certificate_identifier : string_ option;
      [@ocaml.doc "Indicates the certificate that needs to be associated with the instance."]
  new_db_instance_identifier : string_ option;
      [@ocaml.doc
        "The new instance identifier for the instance when renaming an instance. When you change \
         the instance identifier, an instance reboot occurs immediately if you set [Apply \
         Immediately] to [true]. It occurs during the next maintenance window if you set [Apply \
         Immediately] to [false]. This value is stored as a lowercase string. \n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must contain from 1 to 63 letters, numbers, or hyphens.} {- The first character \
         must be a letter.} {- Cannot end with a hyphen or contain two consecutive hyphens.}}\n\
        \ Example: [mydbinstance]"]
  auto_minor_version_upgrade : boolean_optional option;
      [@ocaml.doc
        "This parameter does not apply to Amazon DocumentDB. Amazon DocumentDB does not perform \
         minor version upgrades regardless of the value set."]
  preferred_maintenance_window : string_ option;
      [@ocaml.doc
        "The weekly time range (in UTC) during which system maintenance can occur, which might \
         result in an outage. Changing this parameter doesn't result in an outage except in the \
         following situation, and the change is asynchronously applied as soon as possible. If \
         there are pending actions that cause a reboot, and the maintenance window is changed to \
         include the current time, changing this parameter causes a reboot of the instance. If you \
         are moving this window to the current time, there must be at least 30 minutes between the \
         current time and end of the window to ensure that pending changes are applied.\n\n\
        \ Default: Uses existing setting.\n\n\
        \ Format: [ddd:hh24:mi-ddd:hh24:mi] \n\n\
        \ Valid days: Mon, Tue, Wed, Thu, Fri, Sat, Sun\n\n\
        \ Constraints: Must be at least 30 minutes."]
  apply_immediately : boolean_ option;
      [@ocaml.doc
        "Specifies whether the modifications in this request and any pending modifications are \
         asynchronously applied as soon as possible, regardless of the \
         {!type-modify_db_instance_message.preferred_maintenance_window} setting for the instance. \
         \n\n\
        \  If this parameter is set to [false], changes to the instance are applied during the \
         next maintenance window. Some parameter changes can cause an outage and are applied on \
         the next reboot.\n\n\
        \ Default: [false]"]
  db_instance_class : string_ option;
      [@ocaml.doc
        "The new compute and memory capacity of the instance; for example, [db.r5.large]. Not all \
         instance classes are available in all Amazon Web Services Regions. \n\n\
        \ If you modify the instance class, an outage occurs during the change. The change is \
         applied during the next maintenance window, unless \
         {!type-modify_db_instance_message.apply_immediately} is specified as [true] for this \
         request. \n\n\
        \ Default: Uses existing setting."]
  db_instance_identifier : string_;
      [@ocaml.doc
        "The instance identifier. This value is stored as a lowercase string.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match the identifier of an existing {!type-db_instance}.}}"]
}
[@@ocaml.doc "Represents the input to [ModifyDBInstance]."]

type nonrec invalid_db_security_group_state_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The state of the security group doesn't allow deletion."]

type nonrec insufficient_db_instance_capacity_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The specified instance class isn't available in the specified Availability Zone."]

type nonrec db_upgrade_dependency_failure_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The upgrade failed because a resource that the depends on can't be modified."]

type nonrec db_security_group_not_found_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "[DBSecurityGroupName] doesn't refer to an existing security group."]

type nonrec db_instance_already_exists_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "You already have a instance with the given identifier."]

type nonrec certificate_not_found_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "[CertificateIdentifier] doesn't refer to an existing certificate."]

type nonrec authorization_not_found_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "The specified CIDR IP or Amazon EC2 security group isn't authorized for the specified security \
   group.\n\n\
  \ Amazon DocumentDB also might not be authorized to perform necessary actions on your behalf \
   using IAM."]

type nonrec attribute_value_list = string_ list [@@ocaml.doc ""]

type nonrec db_cluster_snapshot_attribute = {
  attribute_values : attribute_value_list option;
      [@ocaml.doc
        "The values for the manual cluster snapshot attribute.\n\n\
        \ If the {!type-db_cluster_snapshot_attribute.attribute_name} field is set to [restore], \
         then this element returns a list of IDs of the Amazon Web Services accounts that are \
         authorized to copy or restore the manual cluster snapshot. If a value of [all] is in the \
         list, then the manual cluster snapshot is public and available for any Amazon Web \
         Services account to copy or restore."]
  attribute_name : string_ option;
      [@ocaml.doc
        "The name of the manual cluster snapshot attribute.\n\n\
        \ The attribute named [restore] refers to the list of Amazon Web Services accounts that \
         have permission to copy or restore the manual cluster snapshot."]
}
[@@ocaml.doc
  "Contains the name and values of a manual cluster snapshot attribute.\n\n\
  \ Manual cluster snapshot attributes are used to authorize other Amazon Web Services accounts to \
   restore a manual cluster snapshot."]

type nonrec db_cluster_snapshot_attribute_list = db_cluster_snapshot_attribute list [@@ocaml.doc ""]

type nonrec db_cluster_snapshot_attributes_result = {
  db_cluster_snapshot_attributes : db_cluster_snapshot_attribute_list option;
      [@ocaml.doc "The list of attributes and values for the cluster snapshot."]
  db_cluster_snapshot_identifier : string_ option;
      [@ocaml.doc "The identifier of the cluster snapshot that the attributes apply to."]
}
[@@ocaml.doc
  "Detailed information about the attributes that are associated with a cluster snapshot."]

type nonrec modify_db_cluster_snapshot_attribute_result = {
  db_cluster_snapshot_attributes_result : db_cluster_snapshot_attributes_result option;
      [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec modify_db_cluster_snapshot_attribute_message = {
  values_to_remove : attribute_value_list option;
      [@ocaml.doc
        "A list of cluster snapshot attributes to remove from the attribute specified by \
         {!type-modify_db_cluster_snapshot_attribute_message.attribute_name}.\n\n\
        \ To remove authorization for other Amazon Web Services accounts to copy or restore a \
         manual cluster snapshot, set this list to include one or more Amazon Web Services account \
         identifiers. To remove authorization for any Amazon Web Services account to copy or \
         restore the cluster snapshot, set it to [all] . If you specify [all], an Amazon Web \
         Services account whose account ID is explicitly added to the [restore] attribute can \
         still copy or restore a manual cluster snapshot."]
  values_to_add : attribute_value_list option;
      [@ocaml.doc
        "A list of cluster snapshot attributes to add to the attribute specified by \
         {!type-modify_db_cluster_snapshot_attribute_message.attribute_name}.\n\n\
        \ To authorize other Amazon Web Services accounts to copy or restore a manual cluster \
         snapshot, set this list to include one or more Amazon Web Services account IDs. To make \
         the manual cluster snapshot restorable by any Amazon Web Services account, set it to \
         [all]. Do not add the [all] value for any manual cluster snapshots that contain private \
         information that you don't want to be available to all Amazon Web Services accounts."]
  attribute_name : string_;
      [@ocaml.doc
        "The name of the cluster snapshot attribute to modify.\n\n\
        \ To manage authorization for other Amazon Web Services accounts to copy or restore a \
         manual cluster snapshot, set this value to [restore]."]
  db_cluster_snapshot_identifier : string_;
      [@ocaml.doc "The identifier for the cluster snapshot to modify the attributes for."]
}
[@@ocaml.doc "Represents the input to [ModifyDBClusterSnapshotAttribute]."]

type nonrec modify_db_cluster_result = { db_cluster : db_cluster option [@ocaml.doc ""] }
[@@ocaml.doc ""]

type nonrec modify_db_cluster_parameter_group_message = {
  parameters : parameters_list;
      [@ocaml.doc "A list of parameters in the cluster parameter group to modify."]
  db_cluster_parameter_group_name : string_;
      [@ocaml.doc "The name of the cluster parameter group to modify."]
}
[@@ocaml.doc "Represents the input to [ModifyDBClusterParameterGroup]."]

type nonrec cloudwatch_logs_export_configuration = {
  disable_log_types : log_type_list option; [@ocaml.doc "The list of log types to disable."]
  enable_log_types : log_type_list option; [@ocaml.doc "The list of log types to enable."]
}
[@@ocaml.doc
  "The configuration setting for the log types to be enabled for export to Amazon CloudWatch Logs \
   for a specific instance or cluster.\n\n\
  \ The {!type-cloudwatch_logs_export_configuration.enable_log_types} and \
   {!type-cloudwatch_logs_export_configuration.disable_log_types} arrays determine which logs are \
   exported (or not exported) to CloudWatch Logs. The values within these arrays depend on the \
   engine that is being used."]

type nonrec modify_db_cluster_message = {
  network_type : string_ option;
      [@ocaml.doc
        "The network type of the cluster.\n\n\
        \ The network type is determined by the {!type-db_subnet_group} specified for the cluster. \
         A {!type-db_subnet_group} can support only the IPv4 protocol or the IPv4 and the IPv6 \
         protocols ([DUAL]).\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/documentdb/latest/developerguide/vpc-clusters.html \
         }DocumentDB clusters in a VPC} in the Amazon DocumentDB Developer Guide.\n\n\
        \ Valid Values: [IPV4] | [DUAL]"]
  rotate_master_user_password : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to rotate the secret managed by Amazon Web Services Secrets Manager for \
         the master user password.\n\n\
        \ This setting is valid only if the master user password is managed by Amazon DocumentDB \
         in Amazon Web Services Secrets Manager for the cluster. The secret value contains the \
         updated password.\n\n\
        \ Constraint: You must apply the change immediately when rotating the master user password."]
  master_user_secret_kms_key_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services KMS key identifier to encrypt a secret that is automatically \
         generated and managed in Amazon Web Services Secrets Manager.\n\n\
        \ This setting is valid only if both of the following conditions are met:\n\n\
        \ \n\
         {ul {- The cluster doesn't manage the master user password in Amazon Web Services Secrets \
         Manager. If the cluster already manages the master user password in Amazon Web Services \
         Secrets Manager, you can't change the KMS key that is used to encrypt the secret.} {- You \
         are enabling {!type-modify_db_cluster_message.manage_master_user_password} to manage the \
         master user password in Amazon Web Services Secrets Manager. If you are turning on \
         {!type-modify_db_cluster_message.manage_master_user_password} and don't specify \
         {!type-modify_db_cluster_message.master_user_secret_kms_key_id}, then the \
         [aws/secretsmanager] KMS key is used to encrypt the secret. If the secret is in a \
         different Amazon Web Services account, then you can't use the [aws/secretsmanager] KMS \
         key to encrypt the secret, and you must use a customer managed KMS key.}}\n\
        \ The Amazon Web Services KMS key identifier is the key ARN, key ID, alias ARN, or alias \
         name for the KMS key. To use a KMS key in a different Amazon Web Services account, \
         specify the key ARN or alias ARN.\n\n\
        \ There is a default KMS key for your Amazon Web Services account. Your Amazon Web \
         Services account has a different default KMS key for each Amazon Web Services Region."]
  manage_master_user_password : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to manage the master user password with Amazon Web Services Secrets \
         Manager. If the cluster doesn't manage the master user password with Amazon Web Services \
         Secrets Manager, you can turn on this management. In this case, you can't specify \
         {!type-modify_db_cluster_message.master_user_password}. If the cluster already manages \
         the master user password with Amazon Web Services Secrets Manager, and you specify that \
         the master user password is not managed with Amazon Web Services Secrets Manager, then \
         you must specify {!type-modify_db_cluster_message.master_user_password}. In this case, \
         Amazon DocumentDB deletes the secret and uses the new password for the master user \
         specified by {!type-modify_db_cluster_message.master_user_password}."]
  serverless_v2_scaling_configuration : serverless_v2_scaling_configuration option;
      [@ocaml.doc "Contains the scaling configuration of an Amazon DocumentDB Serverless cluster."]
  storage_type : string_ option;
      [@ocaml.doc
        "The storage type to associate with the DB cluster.\n\n\
        \ For information on storage types for Amazon DocumentDB clusters, see Cluster storage \
         configurations in the {i Amazon DocumentDB Developer Guide}.\n\n\
        \ Valid values for storage type - [standard | iopt1] \n\n\
        \ Default value is [standard ]"]
  deletion_protection : boolean_optional option;
      [@ocaml.doc
        "Specifies whether this cluster can be deleted. If \
         {!type-modify_db_cluster_message.deletion_protection} is enabled, the cluster cannot be \
         deleted unless it is modified and {!type-modify_db_cluster_message.deletion_protection} \
         is disabled. {!type-modify_db_cluster_message.deletion_protection} protects clusters from \
         being accidentally deleted."]
  allow_major_version_upgrade : boolean_ option;
      [@ocaml.doc
        "A value that indicates whether major version upgrades are allowed.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- You must allow major version upgrades when specifying a value for the \
         {!type-modify_db_cluster_message.engine_version} parameter that is a different major \
         version than the cluster's current version.} {- Since some parameters are version \
         specific, changing them requires executing a new [ModifyDBCluster] API call after the \
         in-place MVU completes.}}\n\
        \  Performing an MVU directly impacts the following parameters:\n\n\
        \ \n\
         {ul {- {!type-modify_db_cluster_message.master_user_password}} {- \
         {!type-modify_db_cluster_message.new_db_cluster_identifier}} {- \
         {!type-modify_db_cluster_message.vpc_security_group_ids}} {- \
         {!type-modify_db_cluster_message.port}}}"]
  engine_version : string_ option;
      [@ocaml.doc
        "The version number of the database engine to which you want to upgrade. Changing this \
         parameter results in an outage. The change is applied during the next maintenance window \
         unless {!type-modify_db_cluster_message.apply_immediately} is enabled.\n\n\
        \ To list all of the available engine versions for Amazon DocumentDB use the following \
         command:\n\n\
        \  [aws docdb describe-db-engine-versions --engine docdb --query \
         \"DBEngineVersions\\[\\].EngineVersion\"]"]
  cloudwatch_logs_export_configuration : cloudwatch_logs_export_configuration option;
      [@ocaml.doc
        "The configuration setting for the log types to be enabled for export to Amazon CloudWatch \
         Logs for a specific instance or cluster. The [EnableLogTypes] and [DisableLogTypes] \
         arrays determine which logs are exported (or not exported) to CloudWatch Logs."]
  preferred_maintenance_window : string_ option;
      [@ocaml.doc
        "The weekly time range during which system maintenance can occur, in Universal Coordinated \
         Time (UTC).\n\n\
        \ Format: [ddd:hh24:mi-ddd:hh24:mi] \n\n\
        \ The default is a 30-minute window selected at random from an 8-hour block of time for \
         each Amazon Web Services Region, occurring on a random day of the week. \n\n\
        \ Valid days: Mon, Tue, Wed, Thu, Fri, Sat, Sun\n\n\
        \ Constraints: Minimum 30-minute window."]
  preferred_backup_window : string_ option;
      [@ocaml.doc
        "The daily time range during which automated backups are created if automated backups are \
         enabled, using the {!type-modify_db_cluster_message.backup_retention_period} parameter. \n\n\
        \ The default is a 30-minute window selected at random from an 8-hour block of time for \
         each Amazon Web Services Region. \n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be in the format [hh24:mi-hh24:mi].} {- Must be in Universal Coordinated Time \
         (UTC).} {- Must not conflict with the preferred maintenance window.} {- Must be at least \
         30 minutes.}}"]
  master_user_password : string_ option;
      [@ocaml.doc
        "The password for the master database user. This password can contain any printable ASCII \
         character except forward slash (/), double quote (\"), or the \"at\" symbol (\\@).\n\n\
        \ Constraints: Must contain from 8 to 100 characters."]
  port : integer_optional option;
      [@ocaml.doc
        "The port number on which the cluster accepts connections.\n\n\
        \ Constraints: Must be a value from [1150] to [65535]. \n\n\
        \ Default: The same port as the original cluster."]
  vpc_security_group_ids : vpc_security_group_id_list option;
      [@ocaml.doc
        "A list of virtual private cloud (VPC) security groups that the cluster will belong to."]
  db_cluster_parameter_group_name : string_ option;
      [@ocaml.doc "The name of the cluster parameter group to use for the cluster."]
  backup_retention_period : integer_optional option;
      [@ocaml.doc
        "The number of days for which automated backups are retained. You must specify a minimum \
         value of 1.\n\n\
        \ Default: 1\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be a value from 1 to 35.}}"]
  apply_immediately : boolean_ option;
      [@ocaml.doc
        "A value that specifies whether the changes in this request and any pending changes are \
         asynchronously applied as soon as possible, regardless of the \
         {!type-modify_db_cluster_message.preferred_maintenance_window} setting for the cluster. \
         If this parameter is set to [false], changes to the cluster are applied during the next \
         maintenance window.\n\n\
        \ The {!type-modify_db_cluster_message.apply_immediately} parameter affects only the \
         {!type-modify_db_cluster_message.new_db_cluster_identifier} and \
         {!type-modify_db_cluster_message.master_user_password} values. If you set this parameter \
         value to [false], the changes to the \
         {!type-modify_db_cluster_message.new_db_cluster_identifier} and \
         {!type-modify_db_cluster_message.master_user_password} values are applied during the next \
         maintenance window. All other changes are applied immediately, regardless of the value of \
         the {!type-modify_db_cluster_message.apply_immediately} parameter.\n\n\
        \ Default: [false]"]
  new_db_cluster_identifier : string_ option;
      [@ocaml.doc
        "The new cluster identifier for the cluster when renaming a cluster. This value is stored \
         as a lowercase string.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must contain from 1 to 63 letters, numbers, or hyphens.} {- The first character \
         must be a letter.} {- Cannot end with a hyphen or contain two consecutive hyphens.}}\n\
        \ Example: [my-cluster2]"]
  db_cluster_identifier : string_;
      [@ocaml.doc
        "The cluster identifier for the cluster that is being modified. This parameter is not case \
         sensitive.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match the identifier of an existing {!type-db_cluster}.}}"]
}
[@@ocaml.doc "Represents the input to [ModifyDBCluster]."]

type nonrec invalid_db_subnet_group_state_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The subnet group can't be deleted because it's in use."]

type nonrec db_cluster_parameter_group_not_found_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "[DBClusterParameterGroupName] doesn't refer to an existing cluster parameter group."]

type nonrec filter_value_list = string_ list [@@ocaml.doc ""]

type nonrec filter = {
  values : filter_value_list;
      [@ocaml.doc "One or more filter values. Filter values are case sensitive."]
  name : string_; [@ocaml.doc "The name of the filter. Filter names are case sensitive."]
}
[@@ocaml.doc
  "A named set of filter values, used to return a more specific list of results. You can use a \
   filter to match a set of resources by specific criteria, such as IDs.\n\n\
  \ Wildcards are not supported in filters."]

type nonrec filter_list = filter list [@@ocaml.doc ""]

type nonrec list_tags_for_resource_message = {
  filters : filter_list option; [@ocaml.doc "This parameter is not currently supported."]
  resource_name : string_;
      [@ocaml.doc
        "The Amazon DocumentDB resource with tags to be listed. This value is an Amazon Resource \
         Name (ARN)."]
}
[@@ocaml.doc "Represents the input to [ListTagsForResource]."]

type nonrec invalid_event_subscription_state_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "Someone else might be modifying a subscription. Wait a few seconds, and try again."]

type nonrec invalid_db_subnet_state_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The subnet isn't in the {i available} state."]

type nonrec instance_quota_exceeded_fault = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The request would cause you to exceed the allowed number of instances."]

type nonrec global_cluster_list = global_cluster list [@@ocaml.doc ""]

type nonrec global_clusters_message = {
  global_clusters : global_cluster_list option; [@ocaml.doc ""]
  marker : string_ option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec global_cluster_quota_exceeded_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The number of global clusters for this account is already at the maximum allowed."]

type nonrec global_cluster_already_exists_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The {!type-global_cluster_identifier} already exists. Choose a new global cluster identifier \
   (unique name) to create a new global cluster."]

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
        "Specifies whether to allow data loss for this global cluster operation. Allowing data \
         loss triggers a global failover operation.\n\n\
        \ If you don't specify {!type-failover_global_cluster_message.allow_data_loss}, the global \
         cluster operation defaults to a switchover.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Can't be specified together with the \
         {!type-failover_global_cluster_message.switchover} parameter.}}"]
  target_db_cluster_identifier : db_cluster_identifier;
      [@ocaml.doc
        "The identifier of the secondary Amazon DocumentDB cluster that you want to promote to the \
         primary for the global cluster. Use the Amazon Resource Name (ARN) for the identifier so \
         that Amazon DocumentDB can locate the cluster in its Amazon Web Services region.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match the identifier of an existing secondary cluster.} {- Minimum length of \
         1. Maximum length of 255.}}\n\
        \ Pattern: [\\[A-Za-z\\]\\[0-9A-Za-z-:._\\]*]"]
  global_cluster_identifier : global_cluster_identifier;
      [@ocaml.doc
        "The identifier of the Amazon DocumentDB global cluster to apply this operation. The \
         identifier is the unique key assigned by the user when the cluster is created. In other \
         words, it's the name of the global cluster.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match the identifier of an existing global cluster.} {- Minimum length of 1. \
         Maximum length of 255.}}\n\
        \ Pattern: [\\[A-Za-z\\]\\[0-9A-Za-z-:._\\]*]"]
}
[@@ocaml.doc ""]

type nonrec failover_db_cluster_result = { db_cluster : db_cluster option [@ocaml.doc ""] }
[@@ocaml.doc ""]

type nonrec failover_db_cluster_message = {
  target_db_instance_identifier : string_ option;
      [@ocaml.doc
        "The name of the instance to promote to the primary instance.\n\n\
        \ You must specify the instance identifier for an Amazon DocumentDB replica in the \
         cluster. For example, [mydbcluster-replica1]."]
  db_cluster_identifier : string_ option;
      [@ocaml.doc
        "A cluster identifier to force a failover for. This parameter is not case sensitive.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match the identifier of an existing {!type-db_cluster}.}}"]
}
[@@ocaml.doc "Represents the input to [FailoverDBCluster]."]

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
[@@ocaml.doc "Detailed information about an event."]

type nonrec event_list = event list [@@ocaml.doc ""]

type nonrec events_message = {
  events : event_list option; [@ocaml.doc "Detailed information about one or more events."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by [MaxRecords]."]
}
[@@ocaml.doc "Represents the output of [DescribeEvents]."]

type nonrec event_subscriptions_list = event_subscription list [@@ocaml.doc ""]

type nonrec event_subscriptions_message = {
  event_subscriptions_list : event_subscriptions_list option;
      [@ocaml.doc "A list of event subscriptions."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by [MaxRecords]."]
}
[@@ocaml.doc "Represents the output of [DescribeEventSubscriptions]."]

type nonrec event_categories_map = {
  event_categories : event_categories_list option;
      [@ocaml.doc "The event categories for the specified source type."]
  source_type : string_ option;
      [@ocaml.doc "The source type that the returned categories belong to."]
}
[@@ocaml.doc "An event source type, accompanied by one or more event category names."]

type nonrec event_categories_map_list = event_categories_map list [@@ocaml.doc ""]

type nonrec event_categories_message = {
  event_categories_map_list : event_categories_map_list option;
      [@ocaml.doc "A list of event category maps."]
}
[@@ocaml.doc "Represents the output of [DescribeEventCategories]."]

type nonrec engine_defaults = {
  parameters : parameters_list option;
      [@ocaml.doc "The parameters of a particular cluster parameter group family."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by [MaxRecords]."]
  db_parameter_group_family : string_ option;
      [@ocaml.doc
        "The name of the cluster parameter group family to return the engine parameter information \
         for."]
}
[@@ocaml.doc
  "Contains the result of a successful invocation of the [DescribeEngineDefaultClusterParameters] \
   operation."]

type nonrec describe_pending_maintenance_actions_message = {
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_pending_maintenance_actions_message.max_records} value, a \
         pagination token (marker) is included in the response so that the remaining results can \
         be retrieved.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by {!type-describe_pending_maintenance_actions_message.max_records}."]
  filters : filter_list option;
      [@ocaml.doc
        "A filter that specifies one or more resources to return pending maintenance actions for.\n\n\
        \ Supported filters:\n\n\
        \ \n\
         {ul {- [db-cluster-id] - Accepts cluster identifiers and cluster Amazon Resource Names \
         (ARNs). The results list includes only pending maintenance actions for the clusters \
         identified by these ARNs.} {- [db-instance-id] - Accepts instance identifiers and \
         instance ARNs. The results list includes only pending maintenance actions for the DB \
         instances identified by these ARNs.}}"]
  resource_identifier : string_ option;
      [@ocaml.doc "The ARN of a resource to return pending maintenance actions for."]
}
[@@ocaml.doc "Represents the input to [DescribePendingMaintenanceActions]."]

type nonrec describe_orderable_db_instance_options_message = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by {!type-describe_orderable_db_instance_options_message.max_records}."]
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_orderable_db_instance_options_message.max_records} value, a \
         pagination token (marker) is included in the response so that the remaining results can \
         be retrieved.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100."]
  filters : filter_list option; [@ocaml.doc "This parameter is not currently supported."]
  vpc : boolean_optional option;
      [@ocaml.doc
        "The virtual private cloud (VPC) filter value. Specify this parameter to show only the \
         available VPC or non-VPC offerings."]
  license_model : string_ option;
      [@ocaml.doc
        "The license model filter value. Specify this parameter to show only the available \
         offerings that match the specified license model."]
  db_instance_class : string_ option;
      [@ocaml.doc
        "The instance class filter value. Specify this parameter to show only the available \
         offerings that match the specified instance class."]
  engine_version : string_ option;
      [@ocaml.doc
        "The engine version filter value. Specify this parameter to show only the available \
         offerings that match the specified engine version."]
  engine : string_; [@ocaml.doc "The name of the engine to retrieve instance options for."]
}
[@@ocaml.doc "Represents the input to [DescribeOrderableDBInstanceOptions]."]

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
         results."]
  filters : filter_list option;
      [@ocaml.doc
        "A filter that specifies one or more global DB clusters to describe.\n\n\
        \ Supported filters: [db-cluster-id] accepts cluster identifiers and cluster Amazon \
         Resource Names (ARNs). The results list will only include information about the clusters \
         identified by these ARNs."]
  global_cluster_identifier : global_cluster_identifier option;
      [@ocaml.doc
        "The user-supplied cluster identifier. If this parameter is specified, information from \
         only the specific cluster is returned. This parameter isn't case-sensitive."]
}
[@@ocaml.doc ""]

type nonrec describe_events_message = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by {!type-describe_events_message.max_records}."]
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_events_message.max_records} value, a pagination token (marker) \
         is included in the response so that the remaining results can be retrieved.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100."]
  filters : filter_list option; [@ocaml.doc "This parameter is not currently supported."]
  event_categories : event_categories_list option;
      [@ocaml.doc
        "A list of event categories that trigger notifications for an event notification \
         subscription."]
  duration : integer_optional option;
      [@ocaml.doc "The number of minutes to retrieve events for.\n\n Default: 60"]
  end_time : t_stamp option;
      [@ocaml.doc
        "The end of the time interval for which to retrieve events, specified in ISO 8601 format. \n\n\
        \ Example: 2009-07-08T18:00Z"]
  start_time : t_stamp option;
      [@ocaml.doc
        "The beginning of the time interval to retrieve events for, specified in ISO 8601 format. \n\n\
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
         {ul {- If {!type-describe_events_message.source_identifier} is provided, \
         {!type-describe_events_message.source_type} must also be provided.} {- If the source type \
         is {!type-db_instance}, a [DBInstanceIdentifier] must be provided.} {- If the source type \
         is [DBSecurityGroup], a [DBSecurityGroupName] must be provided.} {- If the source type is \
         [DBParameterGroup], a [DBParameterGroupName] must be provided.} {- If the source type is \
         [DBSnapshot], a [DBSnapshotIdentifier] must be provided.} {- Cannot end with a hyphen or \
         contain two consecutive hyphens.}}"]
}
[@@ocaml.doc "Represents the input to [DescribeEvents]."]

type nonrec describe_event_subscriptions_message = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by {!type-describe_event_subscriptions_message.max_records}."]
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_event_subscriptions_message.max_records} value, a pagination \
         token (marker) is included in the response so that the remaining results can be \
         retrieved.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100."]
  filters : filter_list option; [@ocaml.doc "This parameter is not currently supported."]
  subscription_name : string_ option;
      [@ocaml.doc
        "The name of the Amazon DocumentDB event notification subscription that you want to \
         describe."]
}
[@@ocaml.doc "Represents the input to [DescribeEventSubscriptions]."]

type nonrec describe_event_categories_message = {
  filters : filter_list option; [@ocaml.doc "This parameter is not currently supported."]
  source_type : string_ option;
      [@ocaml.doc
        "The type of source that is generating the events.\n\n\
        \ Valid values: [db-instance], [db-parameter-group], [db-security-group]"]
}
[@@ocaml.doc "Represents the input to [DescribeEventCategories]."]

type nonrec describe_engine_default_cluster_parameters_result = {
  engine_defaults : engine_defaults option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec describe_engine_default_cluster_parameters_message = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by {!type-describe_engine_default_cluster_parameters_message.max_records}."]
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_engine_default_cluster_parameters_message.max_records} value, a \
         pagination token (marker) is included in the response so that the remaining results can \
         be retrieved.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100."]
  filters : filter_list option; [@ocaml.doc "This parameter is not currently supported."]
  db_parameter_group_family : string_;
      [@ocaml.doc
        "The name of the cluster parameter group family to return the engine parameter information \
         for."]
}
[@@ocaml.doc "Represents the input to [DescribeEngineDefaultClusterParameters]."]

type nonrec describe_db_subnet_groups_message = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by {!type-describe_db_subnet_groups_message.max_records}."]
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_db_subnet_groups_message.max_records} value, a pagination token \
         (marker) is included in the response so that the remaining results can be retrieved.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100."]
  filters : filter_list option; [@ocaml.doc "This parameter is not currently supported."]
  db_subnet_group_name : string_ option;
      [@ocaml.doc "The name of the subnet group to return details for."]
}
[@@ocaml.doc "Represents the input to [DescribeDBSubnetGroups]."]

type nonrec db_subnet_groups = db_subnet_group list [@@ocaml.doc ""]

type nonrec db_subnet_group_message = {
  db_subnet_groups : db_subnet_groups option;
      [@ocaml.doc "Detailed information about one or more subnet groups."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by [MaxRecords]."]
}
[@@ocaml.doc "Represents the output of [DescribeDBSubnetGroups]."]

type nonrec describe_db_instances_message = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by {!type-describe_db_instances_message.max_records}."]
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_db_instances_message.max_records} value, a pagination token \
         (marker) is included in the response so that the remaining results can be retrieved.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100."]
  filters : filter_list option;
      [@ocaml.doc
        "A filter that specifies one or more instances to describe.\n\n\
        \ Supported filters:\n\n\
        \ \n\
         {ul {- [db-cluster-id] - Accepts cluster identifiers and cluster Amazon Resource Names \
         (ARNs). The results list includes only the information about the instances that are \
         associated with the clusters that are identified by these ARNs.} {- [db-instance-id] - \
         Accepts instance identifiers and instance ARNs. The results list includes only the \
         information about the instances that are identified by these ARNs.}}"]
  db_instance_identifier : string_ option;
      [@ocaml.doc
        "The user-provided instance identifier. If this parameter is specified, information from \
         only the specific instance is returned. This parameter isn't case sensitive.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If provided, must match the identifier of an existing {!type-db_instance}.}}"]
}
[@@ocaml.doc "Represents the input to [DescribeDBInstances]."]

type nonrec db_instance_list = db_instance list [@@ocaml.doc ""]

type nonrec db_instance_message = {
  db_instances : db_instance_list option;
      [@ocaml.doc "Detailed information about one or more instances."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by [MaxRecords]."]
}
[@@ocaml.doc "Represents the output of [DescribeDBInstances]."]

type nonrec describe_db_engine_versions_message = {
  list_supported_timezones : boolean_optional option;
      [@ocaml.doc
        "If this parameter is specified and the requested engine supports the [TimeZone] parameter \
         for [CreateDBInstance], the response includes a list of supported time zones for each \
         engine version."]
  list_supported_character_sets : boolean_optional option;
      [@ocaml.doc
        "If this parameter is specified and the requested engine supports the [CharacterSetName] \
         parameter for [CreateDBInstance], the response includes a list of supported character \
         sets for each engine version."]
  default_only : boolean_ option;
      [@ocaml.doc
        "Indicates that only the default version of the specified engine or engine and major \
         version combination is returned."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by {!type-describe_db_engine_versions_message.max_records}."]
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_db_engine_versions_message.max_records} value, a pagination \
         token (marker) is included in the response so that the remaining results can be \
         retrieved.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100."]
  filters : filter_list option; [@ocaml.doc "This parameter is not currently supported."]
  db_parameter_group_family : string_ option;
      [@ocaml.doc
        "The name of a specific parameter group family to return details for.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If provided, must match an existing \
         {!type-describe_db_engine_versions_message.db_parameter_group_family}.}}"]
  engine_version : string_ option;
      [@ocaml.doc "The database engine version to return.\n\n Example: [3.6.0]"]
  engine : string_ option; [@ocaml.doc "The database engine to return."]
}
[@@ocaml.doc "Represents the input to [DescribeDBEngineVersions]."]

type nonrec ca_certificate_identifiers_list = string_ list [@@ocaml.doc ""]

type nonrec db_engine_version = {
  serverless_v2_features_support : serverless_v2_features_support option;
      [@ocaml.doc
        "Specifies any Amazon DocumentDB Serverless properties or limits that differ between \
         Amazon DocumentDB engine versions. You can test the values of this attribute when \
         deciding which Amazon DocumentDB version to use in a new or upgraded cluster. You can \
         also retrieve the version of an existing cluster and check whether that version supports \
         certain Amazon DocumentDB Serverless features before you attempt to use those features."]
  supports_certificate_rotation_without_restart : boolean_optional option;
      [@ocaml.doc
        "Indicates whether the engine version supports rotating the server certificate without \
         rebooting the DB instance."]
  supported_ca_certificate_identifiers : ca_certificate_identifiers_list option;
      [@ocaml.doc
        "A list of the supported CA certificate identifiers.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/documentdb/latest/developerguide/ca_cert_rotation.html \
         }Updating Your Amazon DocumentDB TLS Certificates} and {{: \
         https://docs.aws.amazon.com/documentdb/latest/developerguide/security.encryption.ssl.html \
         } Encrypting Data in Transit} in the {i Amazon DocumentDB Developer Guide}."]
  supports_log_exports_to_cloudwatch_logs : boolean_ option;
      [@ocaml.doc
        "A value that indicates whether the engine version supports exporting the log types \
         specified by {!type-db_engine_version.exportable_log_types} to CloudWatch Logs."]
  exportable_log_types : log_type_list option;
      [@ocaml.doc
        "The types of logs that the database engine has available for export to Amazon CloudWatch \
         Logs."]
  valid_upgrade_target : valid_upgrade_target_list option;
      [@ocaml.doc "A list of engine versions that this database engine version can be upgraded to."]
  db_engine_version_description : string_ option;
      [@ocaml.doc "The description of the database engine version."]
  db_engine_description : string_ option; [@ocaml.doc "The description of the database engine."]
  db_parameter_group_family : string_ option;
      [@ocaml.doc "The name of the parameter group family for the database engine."]
  engine_version : string_ option; [@ocaml.doc "The version number of the database engine."]
  engine : string_ option; [@ocaml.doc "The name of the database engine."]
}
[@@ocaml.doc "Detailed information about an engine version."]

type nonrec db_engine_version_list = db_engine_version list [@@ocaml.doc ""]

type nonrec db_engine_version_message = {
  db_engine_versions : db_engine_version_list option;
      [@ocaml.doc "Detailed information about one or more engine versions."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by [MaxRecords]."]
}
[@@ocaml.doc "Represents the output of [DescribeDBEngineVersions]."]

type nonrec describe_db_clusters_message = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by {!type-describe_db_clusters_message.max_records}."]
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_db_clusters_message.max_records} value, a pagination token \
         (marker) is included in the response so that the remaining results can be retrieved.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100."]
  filters : filter_list option;
      [@ocaml.doc
        "A filter that specifies one or more clusters to describe.\n\n\
        \ Supported filters:\n\n\
        \ \n\
         {ul {- [db-cluster-id] - Accepts cluster identifiers and cluster Amazon Resource Names \
         (ARNs). The results list only includes information about the clusters identified by these \
         ARNs.}}"]
  db_cluster_identifier : string_ option;
      [@ocaml.doc
        "The user-provided cluster identifier. If this parameter is specified, information from \
         only the specific cluster is returned. This parameter isn't case sensitive.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If provided, must match an existing \
         {!type-describe_db_clusters_message.db_cluster_identifier}.}}"]
}
[@@ocaml.doc "Represents the input to [DescribeDBClusters]."]

type nonrec db_cluster_list = db_cluster list [@@ocaml.doc ""]

type nonrec db_cluster_message = {
  db_clusters : db_cluster_list option; [@ocaml.doc "A list of clusters."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by [MaxRecords]."]
}
[@@ocaml.doc "Represents the output of [DescribeDBClusters]."]

type nonrec describe_db_cluster_snapshots_message = {
  include_public : boolean_ option;
      [@ocaml.doc
        "Set to [true] to include manual cluster snapshots that are public and can be copied or \
         restored by any Amazon Web Services account, and otherwise [false]. The default is \
         [false]."]
  include_shared : boolean_ option;
      [@ocaml.doc
        "Set to [true] to include shared manual cluster snapshots from other Amazon Web Services \
         accounts that this Amazon Web Services account has been given permission to copy or \
         restore, and otherwise [false]. The default is [false]."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by {!type-describe_db_cluster_snapshots_message.max_records}."]
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_db_cluster_snapshots_message.max_records} value, a pagination \
         token (marker) is included in the response so that the remaining results can be \
         retrieved.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100."]
  filters : filter_list option; [@ocaml.doc "This parameter is not currently supported."]
  snapshot_type : string_ option;
      [@ocaml.doc
        "The type of cluster snapshots to be returned. You can specify one of the following \
         values:\n\n\
        \ \n\
         {ul {- [automated] - Return all cluster snapshots that Amazon DocumentDB has \
         automatically created for your Amazon Web Services account.} {- [manual] - Return all \
         cluster snapshots that you have manually created for your Amazon Web Services account.} \
         {- [shared] - Return all manual cluster snapshots that have been shared to your Amazon \
         Web Services account.} {- [public] - Return all cluster snapshots that have been marked \
         as public.}}\n\
        \ If you don't specify a {!type-describe_db_cluster_snapshots_message.snapshot_type} \
         value, then both automated and manual cluster snapshots are returned. You can include \
         shared cluster snapshots with these results by setting the \
         {!type-describe_db_cluster_snapshots_message.include_shared} parameter to [true]. You can \
         include public cluster snapshots with these results by setting \
         the{!type-describe_db_cluster_snapshots_message.include_public} parameter to [true].\n\n\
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
        "A specific cluster snapshot identifier to describe. This parameter can't be used with the \
         {!type-describe_db_cluster_snapshots_message.db_cluster_identifier} parameter. This value \
         is stored as a lowercase string. \n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If provided, must match the identifier of an existing \
         {!type-db_cluster_snapshot}.} {- If this identifier is for an automated snapshot, the \
         {!type-describe_db_cluster_snapshots_message.snapshot_type} parameter must also be \
         specified.}}"]
  db_cluster_identifier : string_ option;
      [@ocaml.doc
        "The ID of the cluster to retrieve the list of cluster snapshots for. This parameter can't \
         be used with the \
         {!type-describe_db_cluster_snapshots_message.db_cluster_snapshot_identifier} parameter. \
         This parameter is not case sensitive. \n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If provided, must match the identifier of an existing {!type-db_cluster}.}}"]
}
[@@ocaml.doc "Represents the input to [DescribeDBClusterSnapshots]."]

type nonrec db_cluster_snapshot = {
  storage_type : string_ option;
      [@ocaml.doc
        "Storage type associated with your cluster snapshot\n\n\
        \ For information on storage types for Amazon DocumentDB clusters, see Cluster storage \
         configurations in the {i Amazon DocumentDB Developer Guide}.\n\n\
        \ Valid values for storage type - [standard | iopt1] \n\n\
        \ Default value is [standard ]"]
  source_db_cluster_snapshot_arn : string_ option;
      [@ocaml.doc
        "If the cluster snapshot was copied from a source cluster snapshot, the ARN for the source \
         cluster snapshot; otherwise, a null value."]
  db_cluster_snapshot_arn : string_ option;
      [@ocaml.doc "The Amazon Resource Name (ARN) for the cluster snapshot."]
  kms_key_id : string_ option;
      [@ocaml.doc
        "If {!type-db_cluster_snapshot.storage_encrypted} is [true], the KMS key identifier for \
         the encrypted cluster snapshot."]
  storage_encrypted : boolean_ option;
      [@ocaml.doc "Specifies whether the cluster snapshot is encrypted."]
  percent_progress : integer option;
      [@ocaml.doc "Specifies the percentage of the estimated data that has been transferred."]
  snapshot_type : string_ option; [@ocaml.doc "Provides the type of the cluster snapshot."]
  engine_version : string_ option;
      [@ocaml.doc "Provides the version of the database engine for this cluster snapshot."]
  master_username : string_ option;
      [@ocaml.doc "Provides the master user name for the cluster snapshot."]
  cluster_create_time : t_stamp option;
      [@ocaml.doc
        "Specifies the time when the cluster was created, in Universal Coordinated Time (UTC)."]
  vpc_id : string_ option;
      [@ocaml.doc
        "Provides the virtual private cloud (VPC) ID that is associated with the cluster snapshot."]
  port : integer option;
      [@ocaml.doc
        "Specifies the port that the cluster was listening on at the time of the snapshot."]
  status : string_ option; [@ocaml.doc "Specifies the status of this cluster snapshot."]
  engine : string_ option; [@ocaml.doc "Specifies the name of the database engine."]
  snapshot_create_time : t_stamp option;
      [@ocaml.doc "Provides the time when the snapshot was taken, in UTC."]
  db_cluster_identifier : string_ option;
      [@ocaml.doc
        "Specifies the cluster identifier of the cluster that this cluster snapshot was created \
         from."]
  db_cluster_snapshot_identifier : string_ option;
      [@ocaml.doc "Specifies the identifier for the cluster snapshot."]
  availability_zones : availability_zones option;
      [@ocaml.doc
        "Provides the list of Amazon EC2 Availability Zones that instances in the cluster snapshot \
         can be restored in."]
}
[@@ocaml.doc "Detailed information about a cluster snapshot."]

type nonrec db_cluster_snapshot_list = db_cluster_snapshot list [@@ocaml.doc ""]

type nonrec db_cluster_snapshot_message = {
  db_cluster_snapshots : db_cluster_snapshot_list option;
      [@ocaml.doc "Provides a list of cluster snapshots."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by [MaxRecords]."]
}
[@@ocaml.doc "Represents the output of [DescribeDBClusterSnapshots]."]

type nonrec describe_db_cluster_snapshot_attributes_result = {
  db_cluster_snapshot_attributes_result : db_cluster_snapshot_attributes_result option;
      [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec describe_db_cluster_snapshot_attributes_message = {
  db_cluster_snapshot_identifier : string_;
      [@ocaml.doc "The identifier for the cluster snapshot to describe the attributes for."]
}
[@@ocaml.doc "Represents the input to [DescribeDBClusterSnapshotAttributes]."]

type nonrec describe_db_cluster_parameters_message = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by {!type-describe_db_cluster_parameters_message.max_records}."]
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_db_cluster_parameters_message.max_records} value, a pagination \
         token (marker) is included in the response so that the remaining results can be \
         retrieved.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100."]
  filters : filter_list option; [@ocaml.doc "This parameter is not currently supported."]
  source : string_ option;
      [@ocaml.doc
        "A value that indicates to return only parameters for a specific source. Parameter sources \
         can be [engine], [service], or [customer]."]
  db_cluster_parameter_group_name : string_;
      [@ocaml.doc
        "The name of a specific cluster parameter group to return parameter details for.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If provided, must match the name of an existing \
         {!type-db_cluster_parameter_group}.}}"]
}
[@@ocaml.doc "Represents the input to [DescribeDBClusterParameters]."]

type nonrec db_cluster_parameter_group_details = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by [MaxRecords]."]
  parameters : parameters_list option;
      [@ocaml.doc "Provides a list of parameters for the cluster parameter group."]
}
[@@ocaml.doc "Represents the output of {!type-db_cluster_parameter_group}."]

type nonrec describe_db_cluster_parameter_groups_message = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by {!type-describe_db_cluster_parameter_groups_message.max_records}."]
  max_records : integer_optional option;
      [@ocaml.doc
        "The maximum number of records to include in the response. If more records exist than the \
         specified {!type-describe_db_cluster_parameter_groups_message.max_records} value, a \
         pagination token (marker) is included in the response so that the remaining results can \
         be retrieved.\n\n\
        \ Default: 100\n\n\
        \ Constraints: Minimum 20, maximum 100."]
  filters : filter_list option; [@ocaml.doc "This parameter is not currently supported."]
  db_cluster_parameter_group_name : string_ option;
      [@ocaml.doc
        "The name of a specific cluster parameter group to return details for.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If provided, must match the name of an existing \
         {!type-db_cluster_parameter_group}.}}"]
}
[@@ocaml.doc "Represents the input to [DescribeDBClusterParameterGroups]."]

type nonrec db_cluster_parameter_group = {
  db_cluster_parameter_group_arn : string_ option;
      [@ocaml.doc "The Amazon Resource Name (ARN) for the cluster parameter group."]
  description : string_ option;
      [@ocaml.doc "Provides the customer-specified description for this cluster parameter group."]
  db_parameter_group_family : string_ option;
      [@ocaml.doc
        "Provides the name of the parameter group family that this cluster parameter group is \
         compatible with."]
  db_cluster_parameter_group_name : string_ option;
      [@ocaml.doc "Provides the name of the cluster parameter group."]
}
[@@ocaml.doc "Detailed information about a cluster parameter group."]

type nonrec db_cluster_parameter_group_list = db_cluster_parameter_group list [@@ocaml.doc ""]

type nonrec db_cluster_parameter_groups_message = {
  db_cluster_parameter_groups : db_cluster_parameter_group_list option;
      [@ocaml.doc "A list of cluster parameter groups."]
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided by a previous request. If this parameter is \
         specified, the response includes only records beyond the marker, up to the value \
         specified by [MaxRecords]."]
}
[@@ocaml.doc
  "Represents the output of \
   {!type-db_cluster_parameter_groups_message.db_cluster_parameter_groups}."]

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
         called a marker is included in the response so that the remaining results can be \
         retrieved.\n\n\
        \ Default: 100\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Minimum: 20} {- Maximum: 100}}"]
  filters : filter_list option; [@ocaml.doc "This parameter is not currently supported."]
  certificate_identifier : string_ option;
      [@ocaml.doc
        "The user-supplied certificate identifier. If this parameter is specified, information for \
         only the specified certificate is returned. If this parameter is omitted, a list of up to \
         {!type-describe_certificates_message.max_records} certificates is returned. This \
         parameter is not case sensitive.\n\n\
        \ Constraints\n\n\
        \ \n\
         {ul {- Must match an existing \
         {!type-describe_certificates_message.certificate_identifier}.}}"]
}
[@@ocaml.doc ""]

type nonrec certificate = {
  certificate_arn : string_ option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) for the certificate.\n\n\
        \ Example: [arn:aws:rds:us-east-1::cert:rds-ca-2019]"]
  valid_till : t_stamp option;
      [@ocaml.doc
        "The date-time after which the certificate is no longer valid.\n\n\
        \ Example: [2024-07-31T17:57:09Z]"]
  valid_from : t_stamp option;
      [@ocaml.doc
        "The starting date-time from which the certificate is valid.\n\n\
        \ Example: [2019-07-31T17:57:09Z]"]
  thumbprint : string_ option; [@ocaml.doc "The thumbprint of the certificate."]
  certificate_type : string_ option; [@ocaml.doc "The type of the certificate.\n\n Example: [CA]"]
  certificate_identifier : string_ option;
      [@ocaml.doc "The unique key that identifies a certificate.\n\n Example: [rds-ca-2019]"]
}
[@@ocaml.doc "A certificate authority (CA) certificate for an Amazon Web Services account."]

type nonrec certificate_list = certificate list [@@ocaml.doc ""]

type nonrec certificate_message = {
  marker : string_ option;
      [@ocaml.doc
        "An optional pagination token provided if the number of records retrieved is greater than \
         [MaxRecords]. If this parameter is specified, the marker specifies the next record in the \
         list. Including the value of {!type-certificate_message.marker} in the next call to \
         [DescribeCertificates] results in the next page of certificates."]
  certificates : certificate_list option;
      [@ocaml.doc "A list of certificates for this Amazon Web Services account."]
}
[@@ocaml.doc ""]

type nonrec delete_global_cluster_result = {
  global_cluster : global_cluster option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec delete_global_cluster_message = {
  global_cluster_identifier : global_cluster_identifier;
      [@ocaml.doc "The cluster identifier of the global cluster being deleted."]
}
[@@ocaml.doc "Represents the input to [DeleteGlobalCluster]."]

type nonrec delete_event_subscription_result = {
  event_subscription : event_subscription option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec delete_event_subscription_message = {
  subscription_name : string_;
      [@ocaml.doc
        "The name of the Amazon DocumentDB event notification subscription that you want to delete."]
}
[@@ocaml.doc "Represents the input to [DeleteEventSubscription]."]

type nonrec delete_db_subnet_group_message = {
  db_subnet_group_name : string_;
      [@ocaml.doc
        "The name of the database subnet group to delete.\n\n\
        \  You can't delete the default subnet group.\n\n\
        \  Constraints:\n\n\
        \ Must match the name of an existing {!type-db_subnet_group}. Must not be default.\n\n\
        \ Example: [mySubnetgroup]"]
}
[@@ocaml.doc "Represents the input to [DeleteDBSubnetGroup]."]

type nonrec delete_db_instance_result = { db_instance : db_instance option [@ocaml.doc ""] }
[@@ocaml.doc ""]

type nonrec delete_db_instance_message = {
  db_instance_identifier : string_;
      [@ocaml.doc
        "The instance identifier for the instance to be deleted. This parameter isn't case \
         sensitive.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match the name of an existing instance.}}"]
}
[@@ocaml.doc "Represents the input to [DeleteDBInstance]."]

type nonrec db_snapshot_already_exists_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "[DBSnapshotIdentifier] is already being used by an existing snapshot."]

type nonrec delete_db_cluster_snapshot_result = {
  db_cluster_snapshot : db_cluster_snapshot option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec delete_db_cluster_snapshot_message = {
  db_cluster_snapshot_identifier : string_;
      [@ocaml.doc
        "The identifier of the cluster snapshot to delete.\n\n\
        \ Constraints: Must be the name of an existing cluster snapshot in the [available] state."]
}
[@@ocaml.doc "Represents the input to [DeleteDBClusterSnapshot]."]

type nonrec delete_db_cluster_result = { db_cluster : db_cluster option [@ocaml.doc ""] }
[@@ocaml.doc ""]

type nonrec delete_db_cluster_parameter_group_message = {
  db_cluster_parameter_group_name : string_;
      [@ocaml.doc
        "The name of the cluster parameter group.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be the name of an existing cluster parameter group.} {- You can't delete a \
         default cluster parameter group.} {- Cannot be associated with any clusters.}}"]
}
[@@ocaml.doc "Represents the input to [DeleteDBClusterParameterGroup]."]

type nonrec delete_db_cluster_message = {
  final_db_snapshot_identifier : string_ option;
      [@ocaml.doc
        "The cluster snapshot identifier of the new cluster snapshot created when \
         {!type-delete_db_cluster_message.skip_final_snapshot} is set to [false]. \n\n\
        \   Specifying this parameter and also setting the [SkipFinalShapshot] parameter to [true] \
         results in an error. \n\n\
        \  Constraints:\n\n\
        \ \n\
         {ul {- Must be from 1 to 255 letters, numbers, or hyphens.} {- The first character must \
         be a letter.} {- Cannot end with a hyphen or contain two consecutive hyphens.}}"]
  skip_final_snapshot : boolean_ option;
      [@ocaml.doc
        "Determines whether a final cluster snapshot is created before the cluster is deleted. If \
         [true] is specified, no cluster snapshot is created. If [false] is specified, a cluster \
         snapshot is created before the DB cluster is deleted. \n\n\
        \  If {!type-delete_db_cluster_message.skip_final_snapshot} is [false], you must specify a \
         {!type-delete_db_cluster_message.final_db_snapshot_identifier} parameter.\n\n\
        \  Default: [false]"]
  db_cluster_identifier : string_;
      [@ocaml.doc
        "The cluster identifier for the cluster to be deleted. This parameter isn't case \
         sensitive.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match an existing {!type-delete_db_cluster_message.db_cluster_identifier}.}}"]
}
[@@ocaml.doc "Represents the input to [DeleteDBCluster]."]

type nonrec db_cluster_snapshot_already_exists_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "You already have a cluster snapshot with the given identifier."]

type nonrec db_subnet_group_quota_exceeded_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The request would cause you to exceed the allowed number of subnet groups."]

type nonrec db_subnet_group_already_exists_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "[DBSubnetGroupName] is already being used by an existing subnet group."]

type nonrec db_parameter_group_quota_exceeded_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "This request would cause you to exceed the allowed number of parameter groups."]

type nonrec db_parameter_group_already_exists_fault = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "A parameter group with the same name already exists."]

type nonrec create_global_cluster_result = {
  global_cluster : global_cluster option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec create_global_cluster_message = {
  storage_encrypted : boolean_optional option;
      [@ocaml.doc "The storage encryption setting for the new global cluster."]
  database_name : string_ option;
      [@ocaml.doc
        "The name for your database of up to 64 alpha-numeric characters. If you do not provide a \
         name, Amazon DocumentDB will not create a database in the global cluster you are \
         creating."]
  deletion_protection : boolean_optional option;
      [@ocaml.doc
        "The deletion protection setting for the new global cluster. The global cluster can't be \
         deleted when deletion protection is enabled."]
  engine_version : string_ option; [@ocaml.doc "The engine version of the global cluster."]
  engine : string_ option;
      [@ocaml.doc "The name of the database engine to be used for this cluster."]
  source_db_cluster_identifier : string_ option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) to use as the primary cluster of the global cluster. This \
         parameter is optional."]
  global_cluster_identifier : global_cluster_identifier;
      [@ocaml.doc "The cluster identifier of the new global cluster."]
}
[@@ocaml.doc "Represents the input to [CreateGlobalCluster]."]

type nonrec create_event_subscription_result = {
  event_subscription : event_subscription option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec create_event_subscription_message = {
  tags : tag_list option; [@ocaml.doc "The tags to be assigned to the event subscription."]
  enabled : boolean_optional option;
      [@ocaml.doc
        "A Boolean value; set to [true] to activate the subscription, set to [false] to create the \
         subscription but not active it."]
  source_ids : source_ids_list option;
      [@ocaml.doc
        "The list of identifiers of the event sources for which events are returned. If not \
         specified, then all sources are included in the response. An identifier must begin with a \
         letter and must contain only ASCII letters, digits, and hyphens; it can't end with a \
         hyphen or contain two consecutive hyphens.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- If {!type-create_event_subscription_message.source_ids} are provided, \
         {!type-create_event_subscription_message.source_type} must also be provided.} {- If the \
         source type is an instance, a [DBInstanceIdentifier] must be provided.} {- If the source \
         type is a security group, a [DBSecurityGroupName] must be provided.} {- If the source \
         type is a parameter group, a [DBParameterGroupName] must be provided.} {- If the source \
         type is a snapshot, a [DBSnapshotIdentifier] must be provided.}}"]
  event_categories : event_categories_list option;
      [@ocaml.doc
        "A list of event categories for a {!type-create_event_subscription_message.source_type} \
         that you want to subscribe to."]
  source_type : string_ option;
      [@ocaml.doc
        "The type of source that is generating the events. For example, if you want to be notified \
         of events generated by an instance, you would set this parameter to [db-instance]. If \
         this value is not specified, all events are returned.\n\n\
        \ Valid values: [db-instance], [db-cluster], [db-parameter-group], [db-security-group], \
         [db-cluster-snapshot]"]
  sns_topic_arn : string_;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the SNS topic created for event notification. Amazon \
         SNS creates the ARN when you create a topic and subscribe to it."]
  subscription_name : string_;
      [@ocaml.doc
        "The name of the subscription.\n\n Constraints: The name must be fewer than 255 characters."]
}
[@@ocaml.doc "Represents the input to [CreateEventSubscription]."]

type nonrec create_db_subnet_group_result = {
  db_subnet_group : db_subnet_group option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec create_db_subnet_group_message = {
  tags : tag_list option; [@ocaml.doc "The tags to be assigned to the subnet group."]
  subnet_ids : subnet_identifier_list;
      [@ocaml.doc "The Amazon EC2 subnet IDs for the subnet group."]
  db_subnet_group_description : string_; [@ocaml.doc "The description for the subnet group."]
  db_subnet_group_name : string_;
      [@ocaml.doc
        "The name for the subnet group. This value is stored as a lowercase string.\n\n\
        \ Constraints: Must contain no more than 255 letters, numbers, periods, underscores, \
         spaces, or hyphens. Must not be default.\n\n\
        \ Example: [mySubnetgroup]"]
}
[@@ocaml.doc "Represents the input to [CreateDBSubnetGroup]."]

type nonrec create_db_instance_result = { db_instance : db_instance option [@ocaml.doc ""] }
[@@ocaml.doc ""]

type nonrec create_db_instance_message = {
  ca_certificate_identifier : string_ option;
      [@ocaml.doc
        "The CA certificate identifier to use for the DB instance's server certificate.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/documentdb/latest/developerguide/ca_cert_rotation.html \
         }Updating Your Amazon DocumentDB TLS Certificates} and {{: \
         https://docs.aws.amazon.com/documentdb/latest/developerguide/security.encryption.ssl.html \
         } Encrypting Data in Transit} in the {i Amazon DocumentDB Developer Guide}."]
  performance_insights_kms_key_id : string_ option;
      [@ocaml.doc
        "The KMS key identifier for encryption of Performance Insights data.\n\n\
        \ The KMS key identifier is the key ARN, key ID, alias ARN, or alias name for the KMS key.\n\n\
        \ If you do not specify a value for PerformanceInsightsKMSKeyId, then Amazon DocumentDB \
         uses your default KMS key. There is a default KMS key for your Amazon Web Services \
         account. Your Amazon Web Services account has a different default KMS key for each Amazon \
         Web Services region."]
  enable_performance_insights : boolean_optional option;
      [@ocaml.doc
        "A value that indicates whether to enable Performance Insights for the DB Instance. For \
         more information, see {{: \
         https://docs.aws.amazon.com/documentdb/latest/developerguide/performance-insights.html \
         }Using Amazon Performance Insights}."]
  promotion_tier : integer_optional option;
      [@ocaml.doc
        "A value that specifies the order in which an Amazon DocumentDB replica is promoted to the \
         primary instance after a failure of the existing primary instance.\n\n\
        \ Default: 1\n\n\
        \ Valid values: 0-15"]
  copy_tags_to_snapshot : boolean_optional option;
      [@ocaml.doc
        "A value that indicates whether to copy tags from the DB instance to snapshots of the DB \
         instance. By default, tags are not copied."]
  db_cluster_identifier : string_;
      [@ocaml.doc "The identifier of the cluster that the instance will belong to."]
  tags : tag_list option;
      [@ocaml.doc
        "The tags to be assigned to the instance. You can assign up to 10 tags to an instance."]
  auto_minor_version_upgrade : boolean_optional option;
      [@ocaml.doc
        "This parameter does not apply to Amazon DocumentDB. Amazon DocumentDB does not perform \
         minor version upgrades regardless of the value set.\n\n\
        \ Default: [false]"]
  preferred_maintenance_window : string_ option;
      [@ocaml.doc
        "The time range each week during which system maintenance can occur, in Universal \
         Coordinated Time (UTC).\n\n\
        \  Format: [ddd:hh24:mi-ddd:hh24:mi] \n\n\
        \ The default is a 30-minute window selected at random from an 8-hour block of time for \
         each Amazon Web Services Region, occurring on a random day of the week. \n\n\
        \ Valid days: Mon, Tue, Wed, Thu, Fri, Sat, Sun\n\n\
        \ Constraints: Minimum 30-minute window."]
  availability_zone : string_ option;
      [@ocaml.doc
        "The Amazon EC2 Availability Zone that the instance is created in. \n\n\
        \ Default: A random, system-chosen Availability Zone in the endpoint's Amazon Web Services \
         Region.\n\n\
        \ Example: [us-east-1d]"]
  engine : string_;
      [@ocaml.doc
        "The name of the database engine to be used for this instance.\n\n Valid value: [docdb]"]
  db_instance_class : string_;
      [@ocaml.doc "The compute and memory capacity of the instance; for example, [db.r5.large]."]
  db_instance_identifier : string_;
      [@ocaml.doc
        "The instance identifier. This parameter is stored as a lowercase string.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must contain from 1 to 63 letters, numbers, or hyphens.} {- The first character \
         must be a letter.} {- Cannot end with a hyphen or contain two consecutive hyphens.}}\n\
        \ Example: [mydbinstance]"]
}
[@@ocaml.doc "Represents the input to [CreateDBInstance]."]

type nonrec create_db_cluster_snapshot_result = {
  db_cluster_snapshot : db_cluster_snapshot option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec create_db_cluster_snapshot_message = {
  tags : tag_list option; [@ocaml.doc "The tags to be assigned to the cluster snapshot."]
  db_cluster_identifier : string_;
      [@ocaml.doc
        "The identifier of the cluster to create a snapshot for. This parameter is not case \
         sensitive.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must match the identifier of an existing {!type-db_cluster}.}}\n\
        \ Example: [my-cluster]"]
  db_cluster_snapshot_identifier : string_;
      [@ocaml.doc
        "The identifier of the cluster snapshot. This parameter is stored as a lowercase string.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must contain from 1 to 63 letters, numbers, or hyphens.} {- The first character \
         must be a letter.} {- Cannot end with a hyphen or contain two consecutive hyphens.}}\n\
        \ Example: [my-cluster-snapshot1]"]
}
[@@ocaml.doc "Represents the input of [CreateDBClusterSnapshot]."]

type nonrec create_db_cluster_result = { db_cluster : db_cluster option [@ocaml.doc ""] }
[@@ocaml.doc ""]

type nonrec create_db_cluster_parameter_group_result = {
  db_cluster_parameter_group : db_cluster_parameter_group option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec create_db_cluster_parameter_group_message = {
  tags : tag_list option; [@ocaml.doc "The tags to be assigned to the cluster parameter group."]
  description : string_; [@ocaml.doc "The description for the cluster parameter group."]
  db_parameter_group_family : string_; [@ocaml.doc "The cluster parameter group family name."]
  db_cluster_parameter_group_name : string_;
      [@ocaml.doc
        "The name of the cluster parameter group.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must not match the name of an existing {!type-db_cluster_parameter_group}.}}\n\
        \  This value is stored as a lowercase string."]
}
[@@ocaml.doc "Represents the input of [CreateDBClusterParameterGroup]."]

type nonrec create_db_cluster_message = {
  network_type : string_ option;
      [@ocaml.doc
        "The network type of the cluster.\n\n\
        \ The network type is determined by the {!type-db_subnet_group} specified for the cluster. \
         A {!type-db_subnet_group} can support only the IPv4 protocol or the IPv4 and the IPv6 \
         protocols ([DUAL]).\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/documentdb/latest/developerguide/vpc-clusters.html \
         }DocumentDB clusters in a VPC} in the Amazon DocumentDB Developer Guide.\n\n\
        \ Valid Values: [IPV4] | [DUAL]"]
  master_user_secret_kms_key_id : string_ option;
      [@ocaml.doc
        "The Amazon Web Services KMS key identifier to encrypt a secret that is automatically \
         generated and managed in Amazon Web Services Secrets Manager. This setting is valid only \
         if the master user password is managed by Amazon DocumentDB in Amazon Web Services \
         Secrets Manager for the DB cluster.\n\n\
        \ The Amazon Web Services KMS key identifier is the key ARN, key ID, alias ARN, or alias \
         name for the KMS key. To use a KMS key in a different Amazon Web Services account, \
         specify the key ARN or alias ARN.\n\n\
        \ If you don't specify {!type-create_db_cluster_message.master_user_secret_kms_key_id}, \
         then the [aws/secretsmanager] KMS key is used to encrypt the secret. If the secret is in \
         a different Amazon Web Services account, then you can't use the [aws/secretsmanager] KMS \
         key to encrypt the secret, and you must use a customer managed KMS key.\n\n\
        \ There is a default KMS key for your Amazon Web Services account. Your Amazon Web \
         Services account has a different default KMS key for each Amazon Web Services Region."]
  manage_master_user_password : boolean_optional option;
      [@ocaml.doc
        "Specifies whether to manage the master user password with Amazon Web Services Secrets \
         Manager.\n\n\
        \ Constraint: You can't manage the master user password with Amazon Web Services Secrets \
         Manager if {!type-create_db_cluster_message.master_user_password} is specified."]
  serverless_v2_scaling_configuration : serverless_v2_scaling_configuration option;
      [@ocaml.doc "Contains the scaling configuration of an Amazon DocumentDB Serverless cluster."]
  storage_type : string_ option;
      [@ocaml.doc
        "The storage type to associate with the DB cluster.\n\n\
        \ For information on storage types for Amazon DocumentDB clusters, see Cluster storage \
         configurations in the {i Amazon DocumentDB Developer Guide}.\n\n\
        \ Valid values for storage type - [standard | iopt1] \n\n\
        \ Default value is [standard ] \n\n\
        \  When you create an Amazon DocumentDB cluster with the storage type set to [iopt1], the \
         storage type is returned in the response. The storage type isn't returned when you set it \
         to [standard]."]
  global_cluster_identifier : global_cluster_identifier option;
      [@ocaml.doc "The cluster identifier of the new global cluster."]
  deletion_protection : boolean_optional option;
      [@ocaml.doc
        "Specifies whether this cluster can be deleted. If \
         {!type-create_db_cluster_message.deletion_protection} is enabled, the cluster cannot be \
         deleted unless it is modified and {!type-create_db_cluster_message.deletion_protection} \
         is disabled. {!type-create_db_cluster_message.deletion_protection} protects clusters from \
         being accidentally deleted."]
  enable_cloudwatch_logs_exports : log_type_list option;
      [@ocaml.doc
        "A list of log types that need to be enabled for exporting to Amazon CloudWatch Logs. You \
         can enable audit logs or profiler logs. For more information, see {{: \
         https://docs.aws.amazon.com/documentdb/latest/developerguide/event-auditing.html } \
         Auditing Amazon DocumentDB Events} and {{: \
         https://docs.aws.amazon.com/documentdb/latest/developerguide/profiling.html } Profiling \
         Amazon DocumentDB Operations}."]
  pre_signed_url : string_ option; [@ocaml.doc "Not currently supported."]
  kms_key_id : string_ option;
      [@ocaml.doc
        "The KMS key identifier for an encrypted cluster.\n\n\
        \ The KMS key identifier is the Amazon Resource Name (ARN) for the KMS encryption key. If \
         you are creating a cluster using the same Amazon Web Services account that owns the KMS \
         encryption key that is used to encrypt the new cluster, you can use the KMS key alias \
         instead of the ARN for the KMS encryption key.\n\n\
        \ If an encryption key is not specified in {!type-create_db_cluster_message.kms_key_id}: \n\n\
        \ \n\
         {ul {- If the {!type-create_db_cluster_message.storage_encrypted} parameter is [true], \
         Amazon DocumentDB uses your default encryption key.}}\n\
        \ KMS creates the default encryption key for your Amazon Web Services account. Your Amazon \
         Web Services account has a different default encryption key for each Amazon Web Services \
         Regions."]
  storage_encrypted : boolean_optional option;
      [@ocaml.doc "Specifies whether the cluster is encrypted."]
  tags : tag_list option; [@ocaml.doc "The tags to be assigned to the cluster."]
  preferred_maintenance_window : string_ option;
      [@ocaml.doc
        "The weekly time range during which system maintenance can occur, in Universal Coordinated \
         Time (UTC).\n\n\
        \ Format: [ddd:hh24:mi-ddd:hh24:mi] \n\n\
        \ The default is a 30-minute window selected at random from an 8-hour block of time for \
         each Amazon Web Services Region, occurring on a random day of the week.\n\n\
        \ Valid days: Mon, Tue, Wed, Thu, Fri, Sat, Sun\n\n\
        \ Constraints: Minimum 30-minute window."]
  preferred_backup_window : string_ option;
      [@ocaml.doc
        "The daily time range during which automated backups are created if automated backups are \
         enabled using the {!type-create_db_cluster_message.backup_retention_period} parameter. \n\n\
        \ The default is a 30-minute window selected at random from an 8-hour block of time for \
         each Amazon Web Services Region. \n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be in the format [hh24:mi-hh24:mi].} {- Must be in Universal Coordinated Time \
         (UTC).} {- Must not conflict with the preferred maintenance window.} {- Must be at least \
         30 minutes.}}"]
  master_user_password : string_ option;
      [@ocaml.doc
        "The password for the master database user. This password can contain any printable ASCII \
         character except forward slash (/), double quote (\"), or the \"at\" symbol (\\@).\n\n\
        \ Constraints: Must contain from 8 to 100 characters."]
  master_username : string_ option;
      [@ocaml.doc
        "The name of the master user for the cluster.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be from 1 to 63 letters or numbers.} {- The first character must be a \
         letter.} {- Cannot be a reserved word for the chosen database engine.}}"]
  port : integer_optional option;
      [@ocaml.doc "The port number on which the instances in the cluster accept connections."]
  engine_version : string_ option;
      [@ocaml.doc
        "The version number of the database engine to use. The [--engine-version] will default to \
         the latest major engine version. For production workloads, we recommend explicitly \
         declaring this parameter with the intended major engine version."]
  engine : string_;
      [@ocaml.doc
        "The name of the database engine to be used for this cluster.\n\n Valid values: [docdb]"]
  db_subnet_group_name : string_ option;
      [@ocaml.doc
        "A subnet group to associate with this cluster.\n\n\
        \ Constraints: Must match the name of an existing {!type-db_subnet_group}. Must not be \
         default.\n\n\
        \ Example: [mySubnetgroup]"]
  vpc_security_group_ids : vpc_security_group_id_list option;
      [@ocaml.doc "A list of EC2 VPC security groups to associate with this cluster."]
  db_cluster_parameter_group_name : string_ option;
      [@ocaml.doc "The name of the cluster parameter group to associate with this cluster."]
  db_cluster_identifier : string_;
      [@ocaml.doc
        "The cluster identifier. This parameter is stored as a lowercase string.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must contain from 1 to 63 letters, numbers, or hyphens.} {- The first character \
         must be a letter.} {- Cannot end with a hyphen or contain two consecutive hyphens.}}\n\
        \ Example: [my-cluster]"]
  backup_retention_period : integer_optional option;
      [@ocaml.doc
        "The number of days for which automated backups are retained. You must specify a minimum \
         value of 1.\n\n\
        \ Default: 1\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must be a value from 1 to 35.}}"]
  availability_zones : availability_zones option;
      [@ocaml.doc
        "A list of Amazon EC2 Availability Zones that instances in the cluster can be created in."]
}
[@@ocaml.doc "Represents the input to [CreateDBCluster]."]

type nonrec copy_db_cluster_snapshot_result = {
  db_cluster_snapshot : db_cluster_snapshot option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec copy_db_cluster_snapshot_message = {
  tags : tag_list option; [@ocaml.doc "The tags to be assigned to the cluster snapshot."]
  copy_tags : boolean_optional option;
      [@ocaml.doc
        "Set to [true] to copy all tags from the source cluster snapshot to the target cluster \
         snapshot, and otherwise [false]. The default is [false]."]
  pre_signed_url : string_ option;
      [@ocaml.doc
        "The URL that contains a Signature Version 4 signed request for the[CopyDBClusterSnapshot] \
         API action in the Amazon Web Services Region that contains the source cluster snapshot to \
         copy. You must use the {!type-copy_db_cluster_snapshot_message.pre_signed_url} parameter \
         when copying a cluster snapshot from another Amazon Web Services Region.\n\n\
        \ If you are using an Amazon Web Services SDK tool or the CLI, you can specify \
         [SourceRegion] (or [--source-region] for the CLI) instead of specifying \
         {!type-copy_db_cluster_snapshot_message.pre_signed_url} manually. Specifying \
         [SourceRegion] autogenerates a pre-signed URL that is a valid request for the operation \
         that can be executed in the source Amazon Web Services Region.\n\n\
        \ The presigned URL must be a valid request for the [CopyDBClusterSnapshot] API action \
         that can be executed in the source Amazon Web Services Region that contains the cluster \
         snapshot to be copied. The presigned URL request must contain the following parameter \
         values:\n\n\
        \ \n\
         {ul {- [SourceRegion] - The ID of the region that contains the snapshot to be copied.} {- \
         {!type-copy_db_cluster_snapshot_message.source_db_cluster_snapshot_identifier} - The \
         identifier for the the encrypted cluster snapshot to be copied. This identifier must be \
         in the Amazon Resource Name (ARN) format for the source Amazon Web Services Region. For \
         example, if you are copying an encrypted cluster snapshot from the us-east-1 Amazon Web \
         Services Region, then your \
         {!type-copy_db_cluster_snapshot_message.source_db_cluster_snapshot_identifier} looks \
         something like the following: \
         [arn:aws:rds:us-east-1:12345678012:sample-cluster:sample-cluster-snapshot].} {- \
         {!type-copy_db_cluster_snapshot_message.target_db_cluster_snapshot_identifier} - The \
         identifier for the new cluster snapshot to be created. This parameter isn't case \
         sensitive.}}"]
  kms_key_id : string_ option;
      [@ocaml.doc
        "The KMS key ID for an encrypted cluster snapshot. The KMS key ID is the Amazon Resource \
         Name (ARN), KMS key identifier, or the KMS key alias for the KMS encryption key. \n\n\
        \ If you copy an encrypted cluster snapshot from your Amazon Web Services account, you can \
         specify a value for {!type-copy_db_cluster_snapshot_message.kms_key_id} to encrypt the \
         copy with a new KMS encryption key. If you don't specify a value for \
         {!type-copy_db_cluster_snapshot_message.kms_key_id}, then the copy of the cluster \
         snapshot is encrypted with the same KMS key as the source cluster snapshot.\n\n\
        \ If you copy an encrypted cluster snapshot that is shared from another Amazon Web \
         Services account, then you must specify a value for \
         {!type-copy_db_cluster_snapshot_message.kms_key_id}.\n\n\
        \ To copy an encrypted cluster snapshot to another Amazon Web Services Region, set \
         {!type-copy_db_cluster_snapshot_message.kms_key_id} to the KMS key ID that you want to \
         use to encrypt the copy of the cluster snapshot in the destination Region. KMS encryption \
         keys are specific to the Amazon Web Services Region that they are created in, and you \
         can't use encryption keys from one Amazon Web Services Region in another Amazon Web \
         Services Region.\n\n\
        \ If you copy an unencrypted cluster snapshot and specify a value for the \
         {!type-copy_db_cluster_snapshot_message.kms_key_id} parameter, an error is returned."]
  target_db_cluster_snapshot_identifier : string_;
      [@ocaml.doc
        "The identifier of the new cluster snapshot to create from the source cluster snapshot. \
         This parameter is not case sensitive.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must contain from 1 to 63 letters, numbers, or hyphens.} {- The first character \
         must be a letter.} {- Cannot end with a hyphen or contain two consecutive hyphens.}}\n\
        \ Example: [my-cluster-snapshot2]"]
  source_db_cluster_snapshot_identifier : string_;
      [@ocaml.doc
        "The identifier of the cluster snapshot to copy. This parameter is not case sensitive.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must specify a valid cluster snapshot in the {i available} state.} {- If the \
         source cluster snapshot is in the same Amazon Web Services Region as the copy, specify a \
         valid snapshot identifier.} {- If the source cluster snapshot is in a different Amazon \
         Web Services Region or owned by another Amazon Web Services account, specify the snapshot \
         ARN.}}\n\
        \ Example: [my-cluster-snapshot1]"]
}
[@@ocaml.doc "Represents the input to [CopyDBClusterSnapshot]."]

type nonrec copy_db_cluster_parameter_group_result = {
  db_cluster_parameter_group : db_cluster_parameter_group option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec copy_db_cluster_parameter_group_message = {
  tags : tag_list option; [@ocaml.doc "The tags that are to be assigned to the parameter group."]
  target_db_cluster_parameter_group_description : string_;
      [@ocaml.doc "A description for the copied cluster parameter group."]
  target_db_cluster_parameter_group_identifier : string_;
      [@ocaml.doc
        "The identifier for the copied cluster parameter group.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Cannot be null, empty, or blank.} {- Must contain from 1 to 255 letters, numbers, \
         or hyphens.} {- The first character must be a letter.} {- Cannot end with a hyphen or \
         contain two consecutive hyphens.}}\n\
        \ Example: [my-cluster-param-group1]"]
  source_db_cluster_parameter_group_identifier : string_;
      [@ocaml.doc
        "The identifier or Amazon Resource Name (ARN) for the source cluster parameter group.\n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- Must specify a valid cluster parameter group.} {- If the source cluster parameter \
         group is in the same Amazon Web Services Region as the copy, specify a valid parameter \
         group identifier; for example, [my-db-cluster-param-group], or a valid ARN.} {- If the \
         source parameter group is in a different Amazon Web Services Region than the copy, \
         specify a valid cluster parameter group ARN; for example, \
         [arn:aws:rds:us-east-1:123456789012:sample-cluster:sample-parameter-group].}}"]
}
[@@ocaml.doc "Represents the input to [CopyDBClusterParameterGroup]."]

type nonrec apply_pending_maintenance_action_result = {
  resource_pending_maintenance_actions : resource_pending_maintenance_actions option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec apply_pending_maintenance_action_message = {
  opt_in_type : string_;
      [@ocaml.doc
        "A value that specifies the type of opt-in request or undoes an opt-in request. An opt-in \
         request of type [immediate] can't be undone.\n\n\
        \ Valid values:\n\n\
        \ \n\
         {ul {- [immediate] - Apply the maintenance action immediately.} {- [next-maintenance] - \
         Apply the maintenance action during the next maintenance window for the resource.} {- \
         [undo-opt-in] - Cancel any existing [next-maintenance] opt-in requests.}}"]
  apply_action : string_;
      [@ocaml.doc
        "The pending maintenance action to apply to this resource.\n\n\
        \ Valid values: [system-update], [db-upgrade]"]
  resource_identifier : string_;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the resource that the pending maintenance action \
         applies to."]
}
[@@ocaml.doc "Represents the input to [ApplyPendingMaintenanceAction]."]

type nonrec add_tags_to_resource_message = {
  tags : tag_list; [@ocaml.doc "The tags to be assigned to the Amazon DocumentDB resource."]
  resource_name : string_;
      [@ocaml.doc
        "The Amazon DocumentDB resource that the tags are added to. This value is an Amazon \
         Resource Name ."]
}
[@@ocaml.doc "Represents the input to [AddTagsToResource]."]

type nonrec add_source_identifier_to_subscription_result = {
  event_subscription : event_subscription option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec add_source_identifier_to_subscription_message = {
  source_identifier : string_;
      [@ocaml.doc
        "The identifier of the event source to be added:\n\n\
        \ \n\
         {ul {- If the source type is an instance, a [DBInstanceIdentifier] must be provided.} {- \
         If the source type is a security group, a [DBSecurityGroupName] must be provided.} {- If \
         the source type is a parameter group, a [DBParameterGroupName] must be provided.} {- If \
         the source type is a snapshot, a [DBSnapshotIdentifier] must be provided.}}"]
  subscription_name : string_;
      [@ocaml.doc
        "The name of the Amazon DocumentDB event notification subscription that you want to add a \
         source identifier to."]
}
[@@ocaml.doc "Represents the input to [AddSourceIdentifierToSubscription]."]
