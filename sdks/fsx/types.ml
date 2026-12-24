type nonrec flag = bool [@@ocaml.doc ""]

type nonrec general_ar_n = string [@@ocaml.doc ""]

type nonrec windows_fsrm_configuration = {
  event_log_destination : general_ar_n option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) for the destination of the FSRM event logs. The \
         destination can be any Amazon CloudWatch Logs log group ARN or Amazon Kinesis Data \
         Firehose delivery stream ARN.\n\n\
        \ The name of the Amazon CloudWatch Logs log group must begin with the [/aws/fsx] prefix. \
         The name of the Amazon Kinesis Data Firehose delivery stream must begin with the \
         [aws-fsx] prefix.\n\n\
        \ The destination ARN (either CloudWatch Logs log group or Kinesis Data Firehose delivery \
         stream) must be in the same Amazon Web Services partition, Amazon Web Services Region, \
         and Amazon Web Services account as your Amazon FSx file system."]
  fsrm_service_enabled : flag;
      [@ocaml.doc
        "Specifies whether FSRM is enabled or disabled on the file system. When [TRUE], the FSRM \
         service is enabled and monitor file operations according to configured policies. When \
         [FALSE] or omitted, FSRM is disabled. The default value is [FALSE]."]
}
[@@ocaml.doc
  "The File Server Resource Manager (FSRM) configuration that Amazon FSx for Windows File Server \
   uses for the file system. When FSRM is enabled, you can manage and monitor storage quotas, file \
   screening, storage reports, and file classification."]

type nonrec directory_id = string [@@ocaml.doc ""]

type nonrec active_directory_fully_qualified_name = string [@@ocaml.doc ""]

type nonrec organizational_unit_distinguished_name = string [@@ocaml.doc ""]

type nonrec file_system_administrators_group_name = string [@@ocaml.doc ""]

type nonrec directory_user_name = string [@@ocaml.doc ""]

type nonrec ip_address = string [@@ocaml.doc ""]

type nonrec dns_ips = ip_address list [@@ocaml.doc ""]

type nonrec customer_secrets_manager_ar_n = string [@@ocaml.doc ""]

type nonrec self_managed_active_directory_attributes = {
  domain_join_service_account_secret : customer_secrets_manager_ar_n option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the Amazon Web Services Secrets Manager secret \
         containing the service account credentials used to join the file system to your \
         self-managed Active Directory domain."]
  dns_ips : dns_ips option;
      [@ocaml.doc
        "A list of up to three IP addresses of DNS servers or domain controllers in the \
         self-managed AD directory."]
  user_name : directory_user_name option;
      [@ocaml.doc
        "The user name for the service account on your self-managed AD domain that FSx uses to \
         join to your AD domain."]
  file_system_administrators_group : file_system_administrators_group_name option;
      [@ocaml.doc
        "The name of the domain group whose members have administrative privileges for the FSx \
         file system."]
  organizational_unit_distinguished_name : organizational_unit_distinguished_name option;
      [@ocaml.doc
        "The fully qualified distinguished name of the organizational unit within the self-managed \
         AD directory to which the Windows File Server or ONTAP storage virtual machine (SVM) \
         instance is joined."]
  domain_name : active_directory_fully_qualified_name option;
      [@ocaml.doc "The fully qualified domain name of the self-managed AD directory."]
}
[@@ocaml.doc
  "The configuration of the self-managed Microsoft Active Directory (AD) directory to which the \
   Windows File Server or ONTAP storage virtual machine (SVM) instance is joined."]

type nonrec windows_deployment_type =
  | SINGLE_AZ_2 [@ocaml.doc ""]
  | SINGLE_AZ_1 [@ocaml.doc ""]
  | MULTI_AZ_1 [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec dns_name = string [@@ocaml.doc ""]

type nonrec subnet_id = string [@@ocaml.doc ""]

type nonrec megabytes_per_second = int [@@ocaml.doc ""]

type nonrec file_system_maintenance_operation =
  | BACKING_UP [@ocaml.doc ""]
  | PATCHING [@ocaml.doc ""]
[@@ocaml.doc "An enumeration specifying the currently ongoing maintenance operation."]

type nonrec file_system_maintenance_operations = file_system_maintenance_operation list
[@@ocaml.doc ""]

type nonrec weekly_time = string [@@ocaml.doc ""]

type nonrec daily_time = string [@@ocaml.doc ""]

type nonrec automatic_backup_retention_days = int [@@ocaml.doc ""]

type nonrec alternate_dns_name = string [@@ocaml.doc ""]

type nonrec alias_lifecycle =
  | DELETE_FAILED [@ocaml.doc ""]
  | CREATE_FAILED [@ocaml.doc ""]
  | DELETING [@ocaml.doc ""]
  | CREATING [@ocaml.doc ""]
  | AVAILABLE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec alias = {
  lifecycle : alias_lifecycle option;
      [@ocaml.doc
        "Describes the state of the DNS alias.\n\n\
        \ \n\
         {ul {- AVAILABLE - The DNS alias is associated with an Amazon FSx file system.} {- \
         CREATING - Amazon FSx is creating the DNS alias and associating it with the file system.} \
         {- CREATE_FAILED - Amazon FSx was unable to associate the DNS alias with the file \
         system.} {- DELETING - Amazon FSx is disassociating the DNS alias from the file system \
         and deleting it.} {- DELETE_FAILED - Amazon FSx was unable to disassociate the DNS alias \
         from the file system.}}"]
  name : alternate_dns_name option;
      [@ocaml.doc
        "The name of the DNS alias. The alias name has to meet the following requirements:\n\n\
        \ \n\
         {ul {- Formatted as a fully-qualified domain name (FQDN), [hostname.domain], for example, \
         [accounting.example.com].} {- Can contain alphanumeric characters, the underscore (_), \
         and the hyphen (-).} {- Cannot start or end with a hyphen.} {- Can start with a numeric.}}\n\
        \ For DNS names, Amazon FSx stores alphabetic characters as lowercase letters (a-z), \
         regardless of how you specify them: as uppercase letters, lowercase letters, or the \
         corresponding letters in escape codes."]
}
[@@ocaml.doc
  "A DNS alias that is associated with the file system. You can use a DNS alias to access a file \
   system using user-defined DNS names, in addition to the default DNS name that Amazon FSx \
   assigns to the file system. For more information, see {{: \
   https://docs.aws.amazon.com/fsx/latest/WindowsGuide/managing-dns-aliases.html }DNS aliases} in \
   the {i FSx for Windows File Server User Guide}."]

type nonrec aliases = alias list [@@ocaml.doc ""]

type nonrec windows_access_audit_log_level =
  | SUCCESS_AND_FAILURE [@ocaml.doc ""]
  | FAILURE_ONLY [@ocaml.doc ""]
  | SUCCESS_ONLY [@ocaml.doc ""]
  | DISABLED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec windows_audit_log_configuration = {
  audit_log_destination : general_ar_n option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) for the destination of the audit logs. The destination can \
         be any Amazon CloudWatch Logs log group ARN or Amazon Kinesis Data Firehose delivery \
         stream ARN.\n\n\
        \ The name of the Amazon CloudWatch Logs log group must begin with the [/aws/fsx] prefix. \
         The name of the Amazon Kinesis Data Firehose delivery stream must begin with the \
         [aws-fsx] prefix.\n\n\
        \ The destination ARN (either CloudWatch Logs log group or Kinesis Data Firehose delivery \
         stream) must be in the same Amazon Web Services partition, Amazon Web Services Region, \
         and Amazon Web Services account as your Amazon FSx file system."]
  file_share_access_audit_log_level : windows_access_audit_log_level;
      [@ocaml.doc
        "Sets which attempt type is logged by Amazon FSx for file share accesses.\n\n\
        \ \n\
         {ul {- [SUCCESS_ONLY] - only successful attempts to access file shares are logged.} {- \
         [FAILURE_ONLY] - only failed attempts to access file shares are logged.} {- \
         [SUCCESS_AND_FAILURE] - both successful attempts and failed attempts to access file \
         shares are logged.} {- [DISABLED] - access auditing of file shares is turned off.}}"]
  file_access_audit_log_level : windows_access_audit_log_level;
      [@ocaml.doc
        "Sets which attempt type is logged by Amazon FSx for file and folder accesses.\n\n\
        \ \n\
         {ul {- [SUCCESS_ONLY] - only successful attempts to access files or folders are logged.} \
         {- [FAILURE_ONLY] - only failed attempts to access files or folders are logged.} {- \
         [SUCCESS_AND_FAILURE] - both successful attempts and failed attempts to access files or \
         folders are logged.} {- [DISABLED] - access auditing of files and folders is turned \
         off.}}"]
}
[@@ocaml.doc
  "The configuration that Amazon FSx for Windows File Server uses to audit and log user accesses \
   of files, folders, and file shares on the Amazon FSx for Windows File Server file system. For \
   more information, see {{: \
   https://docs.aws.amazon.com/fsx/latest/WindowsGuide/file-access-auditing.html } File access \
   auditing}."]

type nonrec disk_iops_configuration_mode =
  | USER_PROVISIONED [@ocaml.doc ""]
  | AUTOMATIC [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec iops = Smaws_Lib.CoreTypes.Int64.t [@@ocaml.doc ""]

type nonrec disk_iops_configuration = {
  iops : iops option;
      [@ocaml.doc
        "The total number of SSD IOPS provisioned for the file system.\n\n\
        \ The minimum and maximum values for this property depend on the value of {!type-ha_pairs} \
         and {!type-storage_capacity}. The minimum value is calculated as {!type-storage_capacity} \
         * 3 * {!type-ha_pairs} (3 IOPS per GB of {!type-storage_capacity}). The maximum value is \
         calculated as 200,000 * {!type-ha_pairs}.\n\n\
        \ Amazon FSx responds with an HTTP status code 400 (Bad Request) if the value of \
         {!type-disk_iops_configuration.iops} is outside of the minimum or maximum values."]
  mode : disk_iops_configuration_mode option;
      [@ocaml.doc
        "Specifies whether the file system is using the [AUTOMATIC] setting of SSD IOPS of 3 IOPS \
         per GB of storage capacity, or if it using a [USER_PROVISIONED] value."]
}
[@@ocaml.doc
  "The SSD IOPS (input/output operations per second) configuration for an Amazon FSx for NetApp \
   ONTAP, Amazon FSx for Windows File Server, or FSx for OpenZFS file system. By default, Amazon \
   FSx automatically provisions 3 IOPS per GB of storage capacity. You can provision additional \
   IOPS per GB of storage. The configuration consists of the total number of provisioned SSD IOPS \
   and how it is was provisioned, or the mode (by the customer or by Amazon FSx)."]

type nonrec windows_file_system_configuration = {
  fsrm_configuration : windows_fsrm_configuration option;
      [@ocaml.doc
        "The File Server Resource Manager (FSRM) configuration that Amazon FSx for Windows File \
         Server uses for the file system. FSRM is disabled by default."]
  preferred_file_server_ipv6 : ip_address option;
      [@ocaml.doc
        "For MULTI_AZ_1 deployment types, the IPv6 address of the primary, or preferred, file \
         server. Use this IP address when mounting the file system on Linux SMB clients or Windows \
         SMB clients that are not joined to a Microsoft Active Directory. Applicable for all \
         Windows file system deployment types. This IPv6 address is temporarily unavailable when \
         the file system is undergoing maintenance. For Linux and Windows SMB clients that are \
         joined to an Active Directory, use the file system's DNSName instead."]
  disk_iops_configuration : disk_iops_configuration option;
      [@ocaml.doc
        "The SSD IOPS (input/output operations per second) configuration for an Amazon FSx for \
         Windows file system. By default, Amazon FSx automatically provisions 3 IOPS per GiB of \
         storage capacity. You can provision additional IOPS per GiB of storage, up to the maximum \
         limit associated with your chosen throughput capacity."]
  audit_log_configuration : windows_audit_log_configuration option;
      [@ocaml.doc
        "The configuration that Amazon FSx for Windows File Server uses to audit and log user \
         accesses of files, folders, and file shares on the Amazon FSx for Windows File Server \
         file system."]
  aliases : aliases option; [@ocaml.doc ""]
  copy_tags_to_backups : flag option;
      [@ocaml.doc
        "A boolean flag indicating whether tags on the file system should be copied to backups. \
         This value defaults to false. If it's set to true, all tags on the file system are copied \
         to all automatic backups and any user-initiated backups where the user doesn't specify \
         any tags. If this value is true, and you specify one or more tags, only the specified \
         tags are copied to backups. If you specify one or more tags when creating a \
         user-initiated backup, no tags are copied from the file system, regardless of this value."]
  automatic_backup_retention_days : automatic_backup_retention_days option;
      [@ocaml.doc
        "The number of days to retain automatic backups. Setting this to 0 disables automatic \
         backups. You can retain automatic backups for a maximum of 90 days."]
  daily_automatic_backup_start_time : daily_time option;
      [@ocaml.doc "The preferred time to take daily automatic backups, in the UTC time zone."]
  weekly_maintenance_start_time : weekly_time option;
      [@ocaml.doc
        "The preferred start time to perform weekly maintenance, formatted d:HH:MM in the UTC time \
         zone. d is the weekday number, from 1 through 7, beginning with Monday and ending with \
         Sunday."]
  maintenance_operations_in_progress : file_system_maintenance_operations option;
      [@ocaml.doc "The list of maintenance operations in progress for this file system."]
  throughput_capacity : megabytes_per_second option;
      [@ocaml.doc "The throughput of the Amazon FSx file system, measured in megabytes per second."]
  preferred_file_server_ip : ip_address option;
      [@ocaml.doc
        "For [MULTI_AZ_1] deployment types, the IPv4 address of the primary, or preferred, file \
         server.\n\n\
        \ Use this IP address when mounting the file system on Linux SMB clients or Windows SMB \
         clients that are not joined to a Microsoft Active Directory. Applicable for all Windows \
         file system deployment types. This IPv4 address is temporarily unavailable when the file \
         system is undergoing maintenance. For Linux and Windows SMB clients that are joined to an \
         Active Directory, use the file system's DNSName instead. For more information on mapping \
         and mounting file shares, see {{: \
         https://docs.aws.amazon.com/fsx/latest/WindowsGuide/using-file-shares.html }Accessing \
         data using file shares}."]
  preferred_subnet_id : subnet_id option;
      [@ocaml.doc
        "For [MULTI_AZ_1] deployment types, it specifies the ID of the subnet where the preferred \
         file server is located. Must be one of the two subnet IDs specified in {!type-subnet_ids} \
         property. Amazon FSx serves traffic from this subnet except in the event of a failover to \
         the secondary file server.\n\n\
        \ For [SINGLE_AZ_1] and [SINGLE_AZ_2] deployment types, this value is the same as that for \
         [SubnetIDs]. For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/WindowsGuide/high-availability-multiAZ.html#single-multi-az-resources \
         }Availability and durability: Single-AZ and Multi-AZ file systems}."]
  remote_administration_endpoint : dns_name option;
      [@ocaml.doc
        "For [MULTI_AZ_1] deployment types, use this endpoint when performing administrative tasks \
         on the file system using Amazon FSx Remote PowerShell.\n\n\
        \ For [SINGLE_AZ_1] and [SINGLE_AZ_2] deployment types, this is the DNS name of the file \
         system.\n\n\
        \ This endpoint is temporarily unavailable when the file system is undergoing maintenance."]
  deployment_type : windows_deployment_type option;
      [@ocaml.doc
        "Specifies the file system deployment type, valid values are the following:\n\n\
        \ \n\
         {ul {- [MULTI_AZ_1] - Specifies a high availability file system that is configured for \
         Multi-AZ redundancy to tolerate temporary Availability Zone (AZ) unavailability, and \
         supports SSD and HDD storage.} {- [SINGLE_AZ_1] - (Default) Specifies a file system that \
         is configured for single AZ redundancy, only supports SSD storage.} {- [SINGLE_AZ_2] - \
         Latest generation Single AZ file system. Specifies a file system that is configured for \
         single AZ redundancy and supports SSD and HDD storage.}}\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/WindowsGuide/high-availability-multiAZ.html \
         }Single-AZ and Multi-AZ File Systems}."]
  self_managed_active_directory_configuration : self_managed_active_directory_attributes option;
      [@ocaml.doc ""]
  active_directory_id : directory_id option;
      [@ocaml.doc
        "The ID for an existing Amazon Web Services Managed Microsoft Active Directory instance \
         that the file system is joined to."]
}
[@@ocaml.doc "The configuration for this Microsoft Windows file system."]

type nonrec windows_audit_log_create_configuration = {
  audit_log_destination : general_ar_n option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) that specifies the destination of the audit logs.\n\n\
        \ The destination can be any Amazon CloudWatch Logs log group ARN or Amazon Kinesis Data \
         Firehose delivery stream ARN, with the following requirements:\n\n\
        \ \n\
         {ul {- The destination ARN that you provide (either CloudWatch Logs log group or Kinesis \
         Data Firehose delivery stream) must be in the same Amazon Web Services partition, Amazon \
         Web Services Region, and Amazon Web Services account as your Amazon FSx file system.} {- \
         The name of the Amazon CloudWatch Logs log group must begin with the [/aws/fsx] prefix. \
         The name of the Amazon Kinesis Data Firehose delivery stream must begin with the \
         [aws-fsx] prefix.} {- If you do not provide a destination in \
         {!type-windows_audit_log_create_configuration.audit_log_destination}, Amazon FSx will \
         create and use a log stream in the CloudWatch Logs [/aws/fsx/windows] log group.} {- If \
         {!type-windows_audit_log_create_configuration.audit_log_destination} is provided and the \
         resource does not exist, the request will fail with a {!type-bad_request} error.} {- If \
         {!type-windows_audit_log_create_configuration.file_access_audit_log_level} and \
         {!type-windows_audit_log_create_configuration.file_share_access_audit_log_level} are both \
         set to [DISABLED], you cannot specify a destination in \
         {!type-windows_audit_log_create_configuration.audit_log_destination}.}}"]
  file_share_access_audit_log_level : windows_access_audit_log_level;
      [@ocaml.doc
        "Sets which attempt type is logged by Amazon FSx for file share accesses.\n\n\
        \ \n\
         {ul {- [SUCCESS_ONLY] - only successful attempts to access file shares are logged.} {- \
         [FAILURE_ONLY] - only failed attempts to access file shares are logged.} {- \
         [SUCCESS_AND_FAILURE] - both successful attempts and failed attempts to access file \
         shares are logged.} {- [DISABLED] - access auditing of file shares is turned off.}}"]
  file_access_audit_log_level : windows_access_audit_log_level;
      [@ocaml.doc
        "Sets which attempt type is logged by Amazon FSx for file and folder accesses.\n\n\
        \ \n\
         {ul {- [SUCCESS_ONLY] - only successful attempts to access files or folders are logged.} \
         {- [FAILURE_ONLY] - only failed attempts to access files or folders are logged.} {- \
         [SUCCESS_AND_FAILURE] - both successful attempts and failed attempts to access files or \
         folders are logged.} {- [DISABLED] - access auditing of files and folders is turned \
         off.}}"]
}
[@@ocaml.doc
  "The Windows file access auditing configuration used when creating or updating an Amazon FSx for \
   Windows File Server file system."]

type nonrec vpc_id = string [@@ocaml.doc ""]

type nonrec creation_time = Smaws_Lib.CoreTypes.Timestamp.t [@@ocaml.doc ""]

type nonrec file_system_id = string [@@ocaml.doc ""]

type nonrec volume_lifecycle =
  | AVAILABLE [@ocaml.doc ""]
  | PENDING [@ocaml.doc ""]
  | MISCONFIGURED [@ocaml.doc ""]
  | FAILED [@ocaml.doc ""]
  | DELETING [@ocaml.doc ""]
  | CREATED [@ocaml.doc ""]
  | CREATING [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec volume_name = string [@@ocaml.doc ""]

type nonrec flex_cache_endpoint_type =
  | CACHE [@ocaml.doc ""]
  | ORIGIN [@ocaml.doc ""]
  | NONE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec junction_path = string [@@ocaml.doc ""]

type nonrec security_style = MIXED [@ocaml.doc ""] | NTFS [@ocaml.doc ""] | UNIX [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec volume_capacity = int [@@ocaml.doc ""]

type nonrec storage_virtual_machine_id = string [@@ocaml.doc ""]

type nonrec cooling_period = int [@@ocaml.doc ""]

type nonrec tiering_policy_name =
  | NONE [@ocaml.doc ""]
  | ALL [@ocaml.doc ""]
  | AUTO [@ocaml.doc ""]
  | SNAPSHOT_ONLY [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec tiering_policy = {
  name : tiering_policy_name option;
      [@ocaml.doc
        "Specifies the tiering policy used to transition data. Default value is [SNAPSHOT_ONLY].\n\n\
        \ \n\
         {ul {- [SNAPSHOT_ONLY] - moves cold snapshots to the capacity pool storage tier.} {- \
         [AUTO] - moves cold user data and snapshots to the capacity pool storage tier based on \
         your access patterns.} {- [ALL] - moves all user data blocks in both the active file \
         system and Snapshot copies to the storage pool tier.} {- [NONE] - keeps a volume's data \
         in the primary storage tier, preventing it from being moved to the capacity pool tier.}}"]
  cooling_period : cooling_period option;
      [@ocaml.doc
        "Specifies the number of days that user data in a volume must remain inactive before it is \
         considered \"cold\" and moved to the capacity pool. Used with the [AUTO] and \
         [SNAPSHOT_ONLY] tiering policies. Enter a whole number between 2 and 183. Default values \
         are 31 days for [AUTO] and 2 days for [SNAPSHOT_ONLY]."]
}
[@@ocaml.doc
  "Describes the data tiering policy for an ONTAP volume. When enabled, Amazon FSx for ONTAP's \
   intelligent tiering automatically transitions a volume's data between the file system's primary \
   storage and capacity pool storage based on your access patterns.\n\n\
  \ Valid tiering policies are the following:\n\n\
  \ \n\
   {ul {- [SNAPSHOT_ONLY] - (Default value) moves cold snapshots to the capacity pool storage \
   tier.}}\n\
  \ \n\
   {ul {- [AUTO] - moves cold user data and snapshots to the capacity pool storage tier based on \
   your access patterns.}}\n\
  \ \n\
   {ul {- [ALL] - moves all user data blocks in both the active file system and Snapshot copies to \
   the storage pool tier.}}\n\
  \ \n\
   {ul {- [NONE] - keeps a volume's data in the primary storage tier, preventing it from being \
   moved to the capacity pool tier.}}"]

type nonrec uui_d = string [@@ocaml.doc ""]

type nonrec ontap_volume_type = LS [@ocaml.doc ""] | DP [@ocaml.doc ""] | RW [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec snapshot_policy = string [@@ocaml.doc ""]

type nonrec autocommit_period_type =
  | NONE [@ocaml.doc ""]
  | YEARS [@ocaml.doc ""]
  | MONTHS [@ocaml.doc ""]
  | DAYS [@ocaml.doc ""]
  | HOURS [@ocaml.doc ""]
  | MINUTES [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec autocommit_period_value = int [@@ocaml.doc ""]

type nonrec autocommit_period = {
  value : autocommit_period_value option;
      [@ocaml.doc
        "Defines the amount of time for the autocommit period of a file in an FSx for ONTAP \
         SnapLock volume. The following ranges are valid: \n\n\
        \ \n\
         {ul {- [Minutes]: 5 - 65,535} {- [Hours]: 1 - 65,535} {- [Days]: 1 - 3,650} {- [Months]: \
         1 - 120} {- [Years]: 1 - 10}}"]
  type_ : autocommit_period_type;
      [@ocaml.doc
        "Defines the type of time for the autocommit period of a file in an FSx for ONTAP SnapLock \
         volume. Setting this value to [NONE] disables autocommit. The default value is [NONE]."]
}
[@@ocaml.doc
  "Sets the autocommit period of files in an FSx for ONTAP SnapLock volume, which determines how \
   long the files must remain unmodified before they're automatically transitioned to the write \
   once, read many (WORM) state. \n\n\
  \ For more information, see {{: \
   https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/worm-state.html#worm-state-autocommit \
   }Autocommit}."]

type nonrec privileged_delete =
  | PERMANENTLY_DISABLED [@ocaml.doc ""]
  | ENABLED [@ocaml.doc ""]
  | DISABLED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec retention_period_type =
  | UNSPECIFIED [@ocaml.doc ""]
  | INFINITE [@ocaml.doc ""]
  | YEARS [@ocaml.doc ""]
  | MONTHS [@ocaml.doc ""]
  | DAYS [@ocaml.doc ""]
  | HOURS [@ocaml.doc ""]
  | MINUTES [@ocaml.doc ""]
  | SECONDS [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec retention_period_value = int [@@ocaml.doc ""]

type nonrec retention_period = {
  value : retention_period_value option;
      [@ocaml.doc
        "Defines the amount of time for the retention period of an FSx for ONTAP SnapLock volume. \
         You can't set a value for [INFINITE] or [UNSPECIFIED]. For all other options, the \
         following ranges are valid: \n\n\
        \ \n\
         {ul {- [Seconds]: 0 - 65,535} {- [Minutes]: 0 - 65,535} {- [Hours]: 0 - 24} {- [Days]: 0 \
         - 365} {- [Months]: 0 - 12} {- [Years]: 0 - 100}}"]
  type_ : retention_period_type;
      [@ocaml.doc
        "Defines the type of time for the retention period of an FSx for ONTAP SnapLock volume. \
         Set it to one of the valid types. If you set it to [INFINITE], the files are retained \
         forever. If you set it to [UNSPECIFIED], the files are retained until you set an explicit \
         retention period."]
}
[@@ocaml.doc
  "Specifies the retention period of an FSx for ONTAP SnapLock volume. After it is set, it can't \
   be changed. Files can't be deleted or modified during the retention period. \n\n\
  \ For more information, see {{: \
   https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/snaplock-retention.html }Working with the \
   retention period in SnapLock}."]

type nonrec snaplock_retention_period = {
  maximum_retention : retention_period;
      [@ocaml.doc
        "The longest retention period that can be assigned to a WORM file on an FSx for ONTAP \
         SnapLock volume."]
  minimum_retention : retention_period;
      [@ocaml.doc
        "The shortest retention period that can be assigned to a WORM file on an FSx for ONTAP \
         SnapLock volume."]
  default_retention : retention_period;
      [@ocaml.doc
        "The retention period assigned to a write once, read many (WORM) file by default if an \
         explicit retention period is not set for an FSx for ONTAP SnapLock volume. The default \
         retention period must be greater than or equal to the minimum retention period and less \
         than or equal to the maximum retention period."]
}
[@@ocaml.doc
  "The configuration to set the retention period of an FSx for ONTAP SnapLock volume. The \
   retention period includes default, maximum, and minimum settings. For more information, see {{: \
   https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/snaplock-retention.html }Working with the \
   retention period in SnapLock}."]

type nonrec snaplock_type = ENTERPRISE [@ocaml.doc ""] | COMPLIANCE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec snaplock_configuration = {
  volume_append_mode_enabled : flag option;
      [@ocaml.doc
        "Enables or disables volume-append mode on an FSx for ONTAP SnapLock volume. Volume-append \
         mode allows you to create WORM-appendable files and write data to them incrementally. The \
         default value is [false]. \n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/worm-state.html#worm-state-append \
         }Volume-append mode}."]
  snaplock_type : snaplock_type option;
      [@ocaml.doc
        "Specifies the retention mode of an FSx for ONTAP SnapLock volume. After it is set, it \
         can't be changed. You can choose one of the following retention modes: \n\n\
        \ \n\
         {ul {- [COMPLIANCE]: Files transitioned to write once, read many (WORM) on a Compliance \
         volume can't be deleted until their retention periods expire. This retention mode is used \
         to address government or industry-specific mandates or to protect against ransomware \
         attacks. For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/snaplock-compliance.html }SnapLock \
         Compliance}.} {- [ENTERPRISE]: Files transitioned to WORM on an Enterprise volume can be \
         deleted by authorized users before their retention periods expire using privileged \
         delete. This retention mode is used to advance an organization's data integrity and \
         internal compliance or to test retention settings before using SnapLock Compliance. For \
         more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/snaplock-enterprise.html }SnapLock \
         Enterprise}.}}"]
  retention_period : snaplock_retention_period option;
      [@ocaml.doc "Specifies the retention period of an FSx for ONTAP SnapLock volume."]
  privileged_delete : privileged_delete option;
      [@ocaml.doc
        "Enables, disables, or permanently disables privileged delete on an FSx for ONTAP SnapLock \
         Enterprise volume. Enabling privileged delete allows SnapLock administrators to delete \
         write once, read many (WORM) files even if they have active retention periods. \
         [PERMANENTLY_DISABLED] is a terminal state. If privileged delete is permanently disabled \
         on a SnapLock volume, you can't re-enable it. The default value is [DISABLED]. \n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/snaplock-enterprise.html#privileged-delete \
         }Privileged delete}."]
  autocommit_period : autocommit_period option;
      [@ocaml.doc
        "The configuration object for setting the autocommit period of files in an FSx for ONTAP \
         SnapLock volume."]
  audit_log_volume : flag option;
      [@ocaml.doc
        "Enables or disables the audit log volume for an FSx for ONTAP SnapLock volume. The \
         default value is [false]. If you set {!type-snaplock_configuration.audit_log_volume} to \
         [true], the SnapLock volume is created as an audit log volume. The minimum retention \
         period for an audit log volume is six months. \n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/how-snaplock-works.html#snaplock-audit-log-volume \
         } SnapLock audit log volumes}."]
}
[@@ocaml.doc "Specifies the SnapLock configuration for an FSx for ONTAP SnapLock volume."]

type nonrec volume_style = FLEXGROUP [@ocaml.doc ""] | FLEXVOL [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec aggregate = string [@@ocaml.doc ""]

type nonrec aggregates = aggregate list [@@ocaml.doc ""]

type nonrec total_constituents = int [@@ocaml.doc ""]

type nonrec aggregate_configuration = {
  total_constituents : total_constituents option;
      [@ocaml.doc
        "The total number of constituents this FlexGroup volume has. Not applicable for FlexVols."]
  aggregates : aggregates option;
      [@ocaml.doc
        "The list of aggregates that this volume resides on. Aggregates are storage pools which \
         make up your primary storage tier. Each high-availability (HA) pair has one aggregate. \
         The names of the aggregates map to the names of the aggregates in the ONTAP CLI and REST \
         API. For FlexVols, there will always be a single entry.\n\n\
        \ Amazon FSx responds with an HTTP status code 400 (Bad Request) for the following \
         conditions:\n\n\
        \ \n\
         {ul {- The strings in the value of {!type-aggregate_configuration.aggregates} are not are \
         not formatted as [aggrX], where X is a number between 1 and 12.} {- The value of \
         {!type-aggregate_configuration.aggregates} contains aggregates that are not present.} {- \
         One or more of the aggregates supplied are too close to the volume limit to support \
         adding more volumes.}}"]
}
[@@ocaml.doc
  "Used to specify configuration options for a volume\226\128\153s storage aggregate or aggregates."]

type nonrec volume_capacity_bytes = Smaws_Lib.CoreTypes.Int64.t [@@ocaml.doc ""]

type nonrec ontap_volume_configuration = {
  size_in_bytes : volume_capacity_bytes option;
      [@ocaml.doc "The configured size of the volume, in bytes."]
  aggregate_configuration : aggregate_configuration option;
      [@ocaml.doc
        "This structure specifies configuration options for a volume\226\128\153s storage \
         aggregate or aggregates."]
  volume_style : volume_style option;
      [@ocaml.doc
        "Use to specify the style of an ONTAP volume. For more information about FlexVols and \
         FlexGroups, see {{: https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/volume-types.html \
         }Volume types} in Amazon FSx for NetApp ONTAP User Guide."]
  snaplock_configuration : snaplock_configuration option;
      [@ocaml.doc "The SnapLock configuration object for an FSx for ONTAP SnapLock volume."]
  copy_tags_to_backups : flag option;
      [@ocaml.doc
        "A boolean flag indicating whether tags for the volume should be copied to backups. This \
         value defaults to false. If it's set to true, all tags for the volume are copied to all \
         automatic and user-initiated backups where the user doesn't specify tags. If this value \
         is true, and you specify one or more tags, only the specified tags are copied to backups. \
         If you specify one or more tags when creating a user-initiated backup, no tags are copied \
         from the volume, regardless of this value."]
  snapshot_policy : snapshot_policy option;
      [@ocaml.doc
        "Specifies the snapshot policy for the volume. There are three built-in snapshot policies:\n\n\
        \ \n\
         {ul {- [default]: This is the default policy. A maximum of six hourly snapshots taken \
         five minutes past the hour. A maximum of two daily snapshots taken Monday through \
         Saturday at 10 minutes after midnight. A maximum of two weekly snapshots taken every \
         Sunday at 15 minutes after midnight.} {- [default-1weekly]: This policy is the same as \
         the [default] policy except that it only retains one snapshot from the weekly schedule.} \
         {- [none]: This policy does not take any snapshots. This policy can be assigned to \
         volumes to prevent automatic snapshots from being taken.}}\n\
        \ You can also provide the name of a custom policy that you created with the ONTAP CLI or \
         REST API.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/snapshots-ontap.html#snapshot-policies \
         }Snapshot policies} in the Amazon FSx for NetApp ONTAP User Guide."]
  ontap_volume_type : ontap_volume_type option;
      [@ocaml.doc
        "Specifies the type of volume. Valid values are the following:\n\n\
        \ \n\
         {ul {- [RW] specifies a read/write volume. [RW] is the default.} {- [DP] specifies a \
         data-protection volume. You can protect data by replicating it to data-protection mirror \
         copies. If a disaster occurs, you can use these data-protection mirror copies to recover \
         data.} {- [LS] specifies a load-sharing mirror volume. A load-sharing mirror reduces the \
         network traffic to a FlexVol volume by providing additional read-only access to \
         clients.}}"]
  uui_d : uui_d option; [@ocaml.doc "The volume's universally unique identifier (UUID)."]
  tiering_policy : tiering_policy option;
      [@ocaml.doc "The volume's {!type-ontap_volume_configuration.tiering_policy} setting."]
  storage_virtual_machine_root : flag option;
      [@ocaml.doc
        "A Boolean flag indicating whether this volume is the root volume for its storage virtual \
         machine (SVM). Only one volume on an SVM can be the root volume. This value defaults to \
         [false]. If this value is [true], then this is the SVM root volume.\n\n\
        \ This flag is useful when you're deleting an SVM, because you must first delete all \
         non-root volumes. This flag, when set to [false], helps you identify which volumes to \
         delete before you can delete the SVM."]
  storage_virtual_machine_id : storage_virtual_machine_id option;
      [@ocaml.doc "The ID of the volume's storage virtual machine."]
  storage_efficiency_enabled : flag option; [@ocaml.doc "The volume's storage efficiency setting."]
  size_in_megabytes : volume_capacity option;
      [@ocaml.doc "The configured size of the volume, in megabytes (MBs)."]
  security_style : security_style option;
      [@ocaml.doc "The security style for the volume, which can be [UNIX], [NTFS], or [MIXED]."]
  junction_path : junction_path option;
      [@ocaml.doc
        "Specifies the directory that network-attached storage (NAS) clients use to mount the \
         volume, along with the storage virtual machine (SVM) Domain Name System (DNS) name or IP \
         address. You can create a {!type-ontap_volume_configuration.junction_path} directly below \
         a parent volume junction or on a directory within a volume. A \
         {!type-ontap_volume_configuration.junction_path} for a volume named [vol3] might be \
         [/vol1/vol2/vol3], or [/vol1/dir2/vol3], or even [/dir1/dir2/vol3]."]
  flex_cache_endpoint_type : flex_cache_endpoint_type option;
      [@ocaml.doc
        "Specifies the FlexCache endpoint type of the volume. Valid values are the following:\n\n\
        \ \n\
         {ul {- [NONE] specifies that the volume doesn't have a FlexCache configuration. [NONE] is \
         the default.} {- [ORIGIN] specifies that the volume is the origin volume for a FlexCache \
         volume.} {- [CACHE] specifies that the volume is a FlexCache volume.}}"]
}
[@@ocaml.doc "The configuration of an Amazon FSx for NetApp ONTAP volume."]

type nonrec resource_ar_n = string [@@ocaml.doc ""]

type nonrec tag_key = string [@@ocaml.doc ""]

type nonrec tag_value = string [@@ocaml.doc ""]

type nonrec tag = {
  value : tag_value;
      [@ocaml.doc
        "A value that specifies the {!type-tag_value}, the value assigned to the corresponding tag \
         key. Tag values can be null and don't have to be unique in a tag set. For example, you \
         can have a key-value pair in a tag set of [finances : April] and also of [payroll : \
         April]."]
  key : tag_key;
      [@ocaml.doc
        "A value that specifies the {!type-tag_key}, the name of the tag. Tag keys must be unique \
         for the resource to which they are attached."]
}
[@@ocaml.doc "Specifies a key-value pair for a resource tag."]

type nonrec tags = tag list [@@ocaml.doc ""]

type nonrec volume_id = string [@@ocaml.doc ""]

type nonrec volume_type = OPENZFS [@ocaml.doc ""] | ONTAP [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec error_message = string [@@ocaml.doc ""]

type nonrec lifecycle_transition_reason = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc "Describes why a resource lifecycle state changed."]

type nonrec administrative_action_type =
  | DOWNLOAD_DATA_FROM_BACKUP [@ocaml.doc ""]
  | VOLUME_INITIALIZE_WITH_SNAPSHOT [@ocaml.doc ""]
  | VOLUME_UPDATE_WITH_SNAPSHOT [@ocaml.doc ""]
  | MISCONFIGURED_STATE_RECOVERY [@ocaml.doc ""]
  | STORAGE_TYPE_OPTIMIZATION [@ocaml.doc ""]
  | IOPS_OPTIMIZATION [@ocaml.doc ""]
  | THROUGHPUT_OPTIMIZATION [@ocaml.doc ""]
  | VOLUME_RESTORE [@ocaml.doc ""]
  | RELEASE_NFS_V3_LOCKS [@ocaml.doc ""]
  | SNAPSHOT_UPDATE [@ocaml.doc ""]
  | VOLUME_UPDATE [@ocaml.doc ""]
  | FILE_SYSTEM_ALIAS_DISASSOCIATION [@ocaml.doc ""]
  | FILE_SYSTEM_ALIAS_ASSOCIATION [@ocaml.doc ""]
  | STORAGE_OPTIMIZATION [@ocaml.doc ""]
  | FILE_SYSTEM_UPDATE [@ocaml.doc ""]
[@@ocaml.doc
  "Describes the type of administrative action, as follows:\n\n\
  \ \n\
   {ul {- [FILE_SYSTEM_UPDATE] - A file system update administrative action initiated from the \
   Amazon FSx console, API ([UpdateFileSystem]), or CLI ([update-file-system]).} {- \
   [THROUGHPUT_OPTIMIZATION] - After the [FILE_SYSTEM_UPDATE] task to increase a file system's \
   throughput capacity has been completed successfully, a [THROUGHPUT_OPTIMIZATION] task starts.\n\n\
  \ You can track the storage-optimization progress using the {!type-progress_percent} property. \
   When [THROUGHPUT_OPTIMIZATION] has been completed successfully, the parent [FILE_SYSTEM_UPDATE] \
   action status changes to [COMPLETED]. For more information, see {{: \
   https://docs.aws.amazon.com/fsx/latest/WindowsGuide/managing-throughput-capacity.html }Managing \
   throughput capacity} in the {i Amazon FSx for Windows File Server User Guide}.} {- \
   [STORAGE_OPTIMIZATION] - After the [FILE_SYSTEM_UPDATE] task to increase a file system's \
   storage capacity has completed successfully, a [STORAGE_OPTIMIZATION] task starts. \n\n\
  \ \n\
   {ul {- For Windows and ONTAP, storage optimization is the process of migrating the file system \
   data to newer larger disks.} {- For Lustre, storage optimization consists of rebalancing the \
   data across the existing and newly added file servers.}}\n\
  \ You can track the storage-optimization progress using the {!type-progress_percent} property. \
   When [STORAGE_OPTIMIZATION] has been completed successfully, the parent [FILE_SYSTEM_UPDATE] \
   action status changes to [COMPLETED]. For more information, see {{: \
   https://docs.aws.amazon.com/fsx/latest/WindowsGuide/managing-storage-capacity.html }Managing \
   storage capacity} in the {i Amazon FSx for Windows File Server User Guide}, {{: \
   https://docs.aws.amazon.com/fsx/latest/LustreGuide/managing-storage-capacity.html }Managing \
   storage capacity} in the {i Amazon FSx for Lustre User Guide}, and {{: \
   https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/managing-storage-capacity.html }Managing \
   storage capacity and provisioned IOPS} in the {i Amazon FSx for NetApp ONTAP User Guide}.} {- \
   [FILE_SYSTEM_ALIAS_ASSOCIATION] - A file system update to associate a new Domain Name System \
   (DNS) alias with the file system. For more information, see {{: \
   https://docs.aws.amazon.com/fsx/latest/APIReference/API_AssociateFileSystemAliases.html } \
   AssociateFileSystemAliases}.} {- [FILE_SYSTEM_ALIAS_DISASSOCIATION] - A file system update to \
   disassociate a DNS alias from the file system. For more information, see {{: \
   https://docs.aws.amazon.com/fsx/latest/APIReference/API_DisassociateFileSystemAliases.html \
   }DisassociateFileSystemAliases}.} {- [IOPS_OPTIMIZATION] - After the [FILE_SYSTEM_UPDATE] task \
   to increase a file system's throughput capacity has been completed successfully, a \
   [IOPS_OPTIMIZATION] task starts.\n\n\
  \ You can track the storage-optimization progress using the {!type-progress_percent} property. \
   When [IOPS_OPTIMIZATION] has been completed successfully, the parent [FILE_SYSTEM_UPDATE] \
   action status changes to [COMPLETED]. For more information, see {{: \
   https://docs.aws.amazon.com/fsx/latest/WindowsGuide/managing-provisioned-ssd-iops.html \
   }Managing provisioned SSD IOPS} in the Amazon FSx for Windows File Server User Guide.} {- \
   [STORAGE_TYPE_OPTIMIZATION] - After the [FILE_SYSTEM_UPDATE] task to increase a file system's \
   throughput capacity has been completed successfully, a [STORAGE_TYPE_OPTIMIZATION] task \
   starts.\n\n\
  \ You can track the storage-optimization progress using the {!type-progress_percent} property. \
   When [STORAGE_TYPE_OPTIMIZATION] has been completed successfully, the parent \
   [FILE_SYSTEM_UPDATE] action status changes to [COMPLETED].} {- [VOLUME_UPDATE] - A volume \
   update to an Amazon FSx for OpenZFS volume initiated from the Amazon FSx console, API \
   ([UpdateVolume]), or CLI ([update-volume]).} {- [VOLUME_RESTORE] - An Amazon FSx for OpenZFS \
   volume is returned to the state saved by the specified snapshot, initiated from an API \
   ([RestoreVolumeFromSnapshot]) or CLI ([restore-volume-from-snapshot]).} {- [SNAPSHOT_UPDATE] - \
   A snapshot update to an Amazon FSx for OpenZFS volume initiated from the Amazon FSx console, \
   API ([UpdateSnapshot]), or CLI ([update-snapshot]).} {- [RELEASE_NFS_V3_LOCKS] - Tracks the \
   release of Network File System (NFS) V3 locks on an Amazon FSx for OpenZFS file system.} {- \
   [DOWNLOAD_DATA_FROM_BACKUP] - An FSx for ONTAP backup is being restored to a new volume on a \
   second-generation file system. Once the all the file metadata is loaded onto the volume, you \
   can mount the volume with read-only access. during this process.} {- \
   [VOLUME_INITIALIZE_WITH_SNAPSHOT] - A volume is being created from a snapshot on a different \
   FSx for OpenZFS file system. You can initiate this from the Amazon FSx console, API \
   ([CreateVolume]), or CLI ([create-volume]) when using the using the [FULL_COPY] strategy.} {- \
   [VOLUME_UPDATE_WITH_SNAPSHOT] - A volume is being updated from a snapshot on a different FSx \
   for OpenZFS file system. You can initiate this from the Amazon FSx console, API \
   ([CopySnapshotAndUpdateVolume]), or CLI ([copy-snapshot-and-update-volume]).}}"]

type nonrec progress_percent = int [@@ocaml.doc ""]

type nonrec request_time = Smaws_Lib.CoreTypes.Timestamp.t [@@ocaml.doc ""]

type nonrec status =
  | CANCELLED [@ocaml.doc ""]
  | PAUSED [@ocaml.doc ""]
  | OPTIMIZING [@ocaml.doc ""]
  | UPDATED_OPTIMIZING [@ocaml.doc ""]
  | COMPLETED [@ocaml.doc ""]
  | PENDING [@ocaml.doc ""]
  | IN_PROGRESS [@ocaml.doc ""]
  | FAILED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec aws_account_id = string [@@ocaml.doc ""]

type nonrec file_system_type =
  | OPENZFS [@ocaml.doc ""]
  | ONTAP [@ocaml.doc ""]
  | LUSTRE [@ocaml.doc ""]
  | WINDOWS [@ocaml.doc ""]
[@@ocaml.doc "The type of Amazon FSx file system."]

type nonrec file_system_lifecycle =
  | MISCONFIGURED_UNAVAILABLE [@ocaml.doc ""]
  | UPDATING [@ocaml.doc ""]
  | MISCONFIGURED [@ocaml.doc ""]
  | DELETING [@ocaml.doc ""]
  | FAILED [@ocaml.doc ""]
  | CREATING [@ocaml.doc ""]
  | AVAILABLE [@ocaml.doc ""]
[@@ocaml.doc "The lifecycle status of the file system."]

type nonrec file_system_failure_details = {
  message : error_message option; [@ocaml.doc "A message describing any failures that occurred."]
}
[@@ocaml.doc "A structure providing details of any failures that occurred."]

type nonrec storage_capacity = int [@@ocaml.doc ""]

type nonrec storage_type =
  | INTELLIGENT_TIERING [@ocaml.doc ""]
  | HDD [@ocaml.doc ""]
  | SSD [@ocaml.doc ""]
[@@ocaml.doc "Specifies the file system's storage type."]

type nonrec subnet_ids = subnet_id list [@@ocaml.doc ""]

type nonrec network_interface_id = string [@@ocaml.doc ""]

type nonrec network_interface_ids = network_interface_id list [@@ocaml.doc ""]

type nonrec kms_key_id = string [@@ocaml.doc ""]

type nonrec data_repository_lifecycle =
  | FAILED [@ocaml.doc ""]
  | DELETING [@ocaml.doc ""]
  | UPDATING [@ocaml.doc ""]
  | MISCONFIGURED [@ocaml.doc ""]
  | AVAILABLE [@ocaml.doc ""]
  | CREATING [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec archive_path = string [@@ocaml.doc ""]

type nonrec megabytes = int [@@ocaml.doc ""]

type nonrec auto_import_policy_type =
  | NEW_CHANGED_DELETED [@ocaml.doc ""]
  | NEW_CHANGED [@ocaml.doc ""]
  | NEW [@ocaml.doc ""]
  | NONE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec data_repository_failure_details = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "Provides detailed information about the data repository if its [Lifecycle] is set to \
   [MISCONFIGURED] or [FAILED]."]

type nonrec data_repository_configuration = {
  failure_details : data_repository_failure_details option; [@ocaml.doc ""]
  auto_import_policy : auto_import_policy_type option;
      [@ocaml.doc
        "Describes the file system's linked S3 data repository's \
         {!type-data_repository_configuration.auto_import_policy}. The AutoImportPolicy configures \
         how Amazon FSx keeps your file and directory listings up to date as you add or modify \
         objects in your linked S3 bucket. \
         {!type-data_repository_configuration.auto_import_policy} can have the following values:\n\n\
        \ \n\
         {ul {- [NONE] - (Default) AutoImport is off. Amazon FSx only updates file and directory \
         listings from the linked S3 bucket when the file system is created. FSx does not update \
         file and directory listings for any new or changed objects after choosing this option.} \
         {- [NEW] - AutoImport is on. Amazon FSx automatically imports directory listings of any \
         new objects added to the linked S3 bucket that do not currently exist in the FSx file \
         system.} {- [NEW_CHANGED] - AutoImport is on. Amazon FSx automatically imports file and \
         directory listings of any new objects added to the S3 bucket and any existing objects \
         that are changed in the S3 bucket after you choose this option.} {- [NEW_CHANGED_DELETED] \
         - AutoImport is on. Amazon FSx automatically imports file and directory listings of any \
         new objects added to the S3 bucket, any existing objects that are changed in the S3 \
         bucket, and any objects that were deleted in the S3 bucket.}}"]
  imported_file_chunk_size : megabytes option;
      [@ocaml.doc
        "For files imported from a data repository, this value determines the stripe count and \
         maximum amount of data per file (in MiB) stored on a single physical disk. The maximum \
         number of disks that a single file can be striped across is limited by the total number \
         of disks that make up the file system.\n\n\
        \ The default chunk size is 1,024 MiB (1 GiB) and can go as high as 512,000 MiB (500 GiB). \
         Amazon S3 objects have a maximum size of 5 TB."]
  export_path : archive_path option;
      [@ocaml.doc
        "The export path to the Amazon S3 bucket (and prefix) that you are using to store new and \
         changed Lustre file system files in S3."]
  import_path : archive_path option;
      [@ocaml.doc
        "The import path to the Amazon S3 bucket (and optional prefix) that you're using as the \
         data repository for your FSx for Lustre file system, for example \
         [s3://import-bucket/optional-prefix]. If a prefix is specified after the Amazon S3 bucket \
         name, only object keys with that prefix are loaded into the file system."]
  lifecycle : data_repository_lifecycle option;
      [@ocaml.doc
        "Describes the state of the file system's S3 durable data repository, if it is configured \
         with an S3 repository. The lifecycle can have the following values:\n\n\
        \ \n\
         {ul {- [CREATING] - The data repository configuration between the FSx file system and the \
         linked S3 data repository is being created. The data repository is unavailable.} {- \
         [AVAILABLE] - The data repository is available for use.} {- [MISCONFIGURED] - Amazon FSx \
         cannot automatically import updates from the S3 bucket until the data repository \
         configuration is corrected. For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/LustreGuide/troubleshooting.html#troubleshooting-misconfigured-data-repository \
         }Troubleshooting a Misconfigured linked S3 bucket}.} {- [UPDATING] - The data repository \
         is undergoing a customer initiated update and availability may be impacted.} {- [FAILED] \
         - The data repository is in a terminal state that cannot be recovered.}}"]
}
[@@ocaml.doc
  "The data repository configuration object for Lustre file systems returned in the response of \
   the [CreateFileSystem] operation.\n\n\
  \ This data type is not supported on file systems with a data repository association. For file \
   systems with a data repository association, see ."]

type nonrec lustre_deployment_type =
  | PERSISTENT_2 [@ocaml.doc ""]
  | PERSISTENT_1 [@ocaml.doc ""]
  | SCRATCH_2 [@ocaml.doc ""]
  | SCRATCH_1 [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec per_unit_storage_throughput = int [@@ocaml.doc ""]

type nonrec lustre_file_system_mount_name = string [@@ocaml.doc ""]

type nonrec drive_cache_type = READ [@ocaml.doc ""] | NONE [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec data_compression_type = LZ4 [@ocaml.doc ""] | NONE [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec lustre_access_audit_log_level =
  | WARN_ERROR [@ocaml.doc ""]
  | ERROR_ONLY [@ocaml.doc ""]
  | WARN_ONLY [@ocaml.doc ""]
  | DISABLED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec lustre_log_configuration = {
  destination : general_ar_n option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) that specifies the destination of the logs. The \
         destination can be any Amazon CloudWatch Logs log group ARN. The destination ARN must be \
         in the same Amazon Web Services partition, Amazon Web Services Region, and Amazon Web \
         Services account as your Amazon FSx file system."]
  level : lustre_access_audit_log_level;
      [@ocaml.doc
        "The data repository events that are logged by Amazon FSx.\n\n\
        \ \n\
         {ul {- [WARN_ONLY] - only warning events are logged.} {- [ERROR_ONLY] - only error events \
         are logged.} {- [WARN_ERROR] - both warning events and error events are logged.} {- \
         [DISABLED] - logging of data repository events is turned off.}}\n\
        \ Note that Amazon File Cache uses a default setting of [WARN_ERROR], which can't be \
         changed."]
}
[@@ocaml.doc
  "The configuration for Lustre logging used to write the enabled logging events for your Amazon \
   FSx for Lustre file system or Amazon File Cache resource to Amazon CloudWatch Logs."]

type nonrec lustre_root_squash = string [@@ocaml.doc ""]

type nonrec lustre_no_squash_nid = string [@@ocaml.doc ""]

type nonrec lustre_no_squash_nids = lustre_no_squash_nid list [@@ocaml.doc ""]

type nonrec lustre_root_squash_configuration = {
  no_squash_nids : lustre_no_squash_nids option;
      [@ocaml.doc
        "When root squash is enabled, you can optionally specify an array of NIDs of clients for \
         which root squash does not apply. A client NID is a Lustre Network Identifier used to \
         uniquely identify a client. You can specify the NID as either a single address or a range \
         of addresses:\n\n\
        \ \n\
         {ul {- A single address is described in standard Lustre NID format by specifying the \
         client\226\128\153s IP address followed by the Lustre network ID (for example, \
         [10.0.1.6@tcp]).} {- An address range is described using a dash to separate the range \
         (for example, [10.0.\\[2-10\\].\\[1-255\\]@tcp]).}}"]
  root_squash : lustre_root_squash option;
      [@ocaml.doc
        "You enable root squash by setting a user ID (UID) and group ID (GID) for the file system \
         in the format [UID:GID] (for example, [365534:65534]). The UID and GID values can range \
         from [0] to [4294967294]:\n\n\
        \ \n\
         {ul {- A non-zero value for UID and GID enables root squash. The UID and GID values can \
         be different, but each must be a non-zero value.} {- A value of [0] (zero) for UID and \
         GID indicates root, and therefore disables root squash.}}\n\
        \ When root squash is enabled, the user ID and group ID of a root user accessing the file \
         system are re-mapped to the UID and GID you provide."]
}
[@@ocaml.doc
  "The configuration for Lustre root squash used to restrict root-level access from clients that \
   try to access your FSx for Lustre file system as root. Use the \
   {!type-lustre_root_squash_configuration.root_squash} parameter to enable root squash. To learn \
   more about Lustre root squash, see {{: \
   https://docs.aws.amazon.com/fsx/latest/LustreGuide/root-squash.html }Lustre root squash}.\n\n\
  \ You can also use the {!type-lustre_root_squash_configuration.no_squash_nids} parameter to \
   provide an array of clients who are not affected by the root squash setting. These clients will \
   access the file system as root, with unrestricted privileges."]

type nonrec metadata_iops = int [@@ocaml.doc ""]

type nonrec metadata_configuration_mode =
  | USER_PROVISIONED [@ocaml.doc ""]
  | AUTOMATIC [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec file_system_lustre_metadata_configuration = {
  mode : metadata_configuration_mode;
      [@ocaml.doc
        "The metadata configuration mode for provisioning Metadata IOPS for the file system.\n\n\
        \ \n\
         {ul {- In AUTOMATIC mode (supported only on SSD file systems), FSx for Lustre \
         automatically provisions and scales the number of Metadata IOPS on your file system based \
         on your file system storage capacity.} {- In USER_PROVISIONED mode, you can choose to \
         specify the number of Metadata IOPS to provision for your file system.}}"]
  iops : metadata_iops option;
      [@ocaml.doc
        "The number of Metadata IOPS provisioned for the file system.\n\n\
        \ \n\
         {ul {- For SSD file systems, valid values are [1500], [3000], [6000], [12000], and \
         multiples of [12000] up to a maximum of [192000].} {- For Intelligent-Tiering file \
         systems, valid values are [6000] and [12000].}}"]
}
[@@ocaml.doc
  "The Lustre metadata performance configuration of an Amazon FSx for Lustre file system using a \
   [PERSISTENT_2] deployment type. The configuration enables the file system to support increasing \
   metadata performance."]

type nonrec throughput_capacity_mbps = int [@@ocaml.doc ""]

type nonrec lustre_read_cache_sizing_mode =
  | PROPORTIONAL_TO_THROUGHPUT_CAPACITY [@ocaml.doc ""]
  | USER_PROVISIONED [@ocaml.doc ""]
  | NO_CACHE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec lustre_read_cache_configuration = {
  size_gi_b : storage_capacity option;
      [@ocaml.doc
        "Required if {!type-lustre_read_cache_configuration.sizing_mode} is set to \
         [USER_PROVISIONED]. Specifies the size of the file system's SSD read cache, in gibibytes \
         (GiB). \n\n\
        \ The SSD read cache size is distributed across provisioned file servers in your file \
         system. Intelligent-Tiering file systems support a minimum of 32 GiB and maximum of \
         131072 GiB for SSD read cache size for every 4,000 MB/s of throughput capacity \
         provisioned."]
  sizing_mode : lustre_read_cache_sizing_mode option;
      [@ocaml.doc
        "Specifies how the provisioned SSD read cache is sized, as follows: \n\n\
        \ \n\
         {ul {- Set to [NO_CACHE] if you do not want to use an SSD read cache with your \
         Intelligent-Tiering file system.} {- Set to [USER_PROVISIONED] to specify the exact size \
         of your SSD read cache.} {- Set to [PROPORTIONAL_TO_THROUGHPUT_CAPACITY] to have your SSD \
         read cache automatically sized based on your throughput capacity.}}"]
}
[@@ocaml.doc
  "The configuration for the optional provisioned SSD read cache on Amazon FSx for Lustre file \
   systems that use the Intelligent-Tiering storage class."]

type nonrec lustre_file_system_configuration = {
  data_read_cache_configuration : lustre_read_cache_configuration option;
      [@ocaml.doc
        "Required when {!type-storage_type} is set to [INTELLIGENT_TIERING]. Specifies the \
         optional provisioned SSD read cache."]
  throughput_capacity : throughput_capacity_mbps option;
      [@ocaml.doc
        "The throughput of an Amazon FSx for Lustre file system using the Intelligent-Tiering \
         storage class, measured in megabytes per second (MBps)."]
  efa_enabled : flag option;
      [@ocaml.doc
        "Specifies whether Elastic Fabric Adapter (EFA) and GPUDirect Storage (GDS) support is \
         enabled for the Amazon FSx for Lustre file system."]
  metadata_configuration : file_system_lustre_metadata_configuration option;
      [@ocaml.doc
        "The Lustre metadata performance configuration for an Amazon FSx for Lustre file system \
         using a [PERSISTENT_2] deployment type."]
  root_squash_configuration : lustre_root_squash_configuration option;
      [@ocaml.doc
        "The Lustre root squash configuration for an Amazon FSx for Lustre file system. When \
         enabled, root squash restricts root-level access from clients that try to access your \
         file system as a root user."]
  log_configuration : lustre_log_configuration option;
      [@ocaml.doc
        "The Lustre logging configuration. Lustre logging writes the enabled log events for your \
         file system to Amazon CloudWatch Logs."]
  data_compression_type : data_compression_type option;
      [@ocaml.doc
        "The data compression configuration for the file system. \
         {!type-lustre_file_system_configuration.data_compression_type} can have the following \
         values:\n\n\
        \ \n\
         {ul {- [NONE] - Data compression is turned off for the file system.} {- [LZ4] - Data \
         compression is turned on with the LZ4 algorithm.}}\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/LustreGuide/data-compression.html }Lustre data \
         compression}."]
  drive_cache_type : drive_cache_type option;
      [@ocaml.doc
        "The type of drive cache used by [PERSISTENT_1] file systems that are provisioned with HDD \
         storage devices. This parameter is required when {!type-storage_type} is HDD. When set to \
         [READ] the file system has an SSD storage cache that is sized to 20% of the file system's \
         storage capacity. This improves the performance for frequently accessed files by caching \
         up to 20% of the total storage capacity.\n\n\
        \ This parameter is required when {!type-storage_type} is set to HDD."]
  copy_tags_to_backups : flag option;
      [@ocaml.doc
        "A boolean flag indicating whether tags on the file system are copied to backups. If it's \
         set to true, all tags on the file system are copied to all automatic backups and any \
         user-initiated backups where the user doesn't specify any tags. If this value is true, \
         and you specify one or more tags, only the specified tags are copied to backups. If you \
         specify one or more tags when creating a user-initiated backup, no tags are copied from \
         the file system, regardless of this value. (Default = false)"]
  automatic_backup_retention_days : automatic_backup_retention_days option; [@ocaml.doc ""]
  daily_automatic_backup_start_time : daily_time option; [@ocaml.doc ""]
  mount_name : lustre_file_system_mount_name option;
      [@ocaml.doc
        "You use the {!type-lustre_file_system_configuration.mount_name} value when mounting the \
         file system.\n\n\
        \ For the [SCRATCH_1] deployment type, this value is always \"[fsx]\". For [SCRATCH_2], \
         [PERSISTENT_1], and [PERSISTENT_2] deployment types, this value is a string that is \
         unique within an Amazon Web Services Region."]
  per_unit_storage_throughput : per_unit_storage_throughput option;
      [@ocaml.doc
        "Per unit storage throughput represents the megabytes per second of read or write \
         throughput per 1 tebibyte of storage provisioned. File system throughput capacity is \
         equal to Storage capacity (TiB) * PerUnitStorageThroughput (MB/s/TiB). This option is \
         only valid for [PERSISTENT_1] and [PERSISTENT_2] deployment types. \n\n\
        \ Valid values:\n\n\
        \ \n\
         {ul {- For [PERSISTENT_1] SSD storage: 50, 100, 200.} {- For [PERSISTENT_1] HDD storage: \
         12, 40.} {- For [PERSISTENT_2] SSD storage: 125, 250, 500, 1000.}}"]
  deployment_type : lustre_deployment_type option;
      [@ocaml.doc
        "The deployment type of the FSx for Lustre file system. {i Scratch deployment type} is \
         designed for temporary storage and shorter-term processing of data.\n\n\
        \  [SCRATCH_1] and [SCRATCH_2] deployment types are best suited for when you need \
         temporary storage and shorter-term processing of data. The [SCRATCH_2] deployment type \
         provides in-transit encryption of data and higher burst throughput capacity than \
         [SCRATCH_1].\n\n\
        \ The [PERSISTENT_1] and [PERSISTENT_2] deployment type is used for longer-term storage \
         and workloads and encryption of data in transit. [PERSISTENT_2] offers higher \
         {!type-lustre_file_system_configuration.per_unit_storage_throughput} (up to 1000 \
         MB/s/TiB) along with a lower minimum storage capacity requirement (600 GiB). To learn \
         more about FSx for Lustre deployment types, see {{: \
         https://docs.aws.amazon.com/fsx/latest/LustreGuide/using-fsx-lustre.html }Deployment and \
         storage class options for FSx for Lustre file systems}.\n\n\
        \ The default is [SCRATCH_1]."]
  data_repository_configuration : data_repository_configuration option; [@ocaml.doc ""]
  weekly_maintenance_start_time : weekly_time option;
      [@ocaml.doc
        "The preferred start time to perform weekly maintenance, formatted d:HH:MM in the UTC time \
         zone. Here, [d] is the weekday number, from 1 through 7, beginning with Monday and ending \
         with Sunday."]
}
[@@ocaml.doc "The configuration for the Amazon FSx for Lustre file system."]

type nonrec ontap_deployment_type =
  | MULTI_AZ_2 [@ocaml.doc ""]
  | SINGLE_AZ_2 [@ocaml.doc ""]
  | SINGLE_AZ_1 [@ocaml.doc ""]
  | MULTI_AZ_1 [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec ip_address_range = string [@@ocaml.doc ""]

type nonrec ontap_endpoint_ip_addresses = ip_address list [@@ocaml.doc ""]

type nonrec file_system_endpoint = {
  ipv6_addresses : ontap_endpoint_ip_addresses option;
      [@ocaml.doc "The IPv6 addresses of the file system endpoint."]
  ip_addresses : ontap_endpoint_ip_addresses option;
      [@ocaml.doc "The IPv4 addresses of the file system endpoint."]
  dns_name : dns_name option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "An Amazon FSx for NetApp ONTAP file system has two endpoints that are used to access data or to \
   manage the file system using the NetApp ONTAP CLI, REST API, or NetApp SnapMirror. They are the \
   [Management] and [Intercluster] endpoints."]

type nonrec file_system_endpoints = {
  management : file_system_endpoint option;
      [@ocaml.doc
        "An endpoint for managing your file system using the NetApp ONTAP CLI and NetApp ONTAP API."]
  intercluster : file_system_endpoint option;
      [@ocaml.doc
        "An endpoint for managing your file system by setting up NetApp SnapMirror with other \
         ONTAP systems."]
}
[@@ocaml.doc
  "An Amazon FSx for NetApp ONTAP file system has the following endpoints that are used to access \
   data or to manage the file system using the NetApp ONTAP CLI, REST API, or NetApp SnapMirror."]

type nonrec route_table_id = string [@@ocaml.doc ""]

type nonrec route_table_ids = route_table_id list [@@ocaml.doc ""]

type nonrec admin_password = string [@@ocaml.doc ""]

type nonrec ha_pairs = int [@@ocaml.doc ""]

type nonrec throughput_capacity_per_ha_pair = int [@@ocaml.doc ""]

type nonrec ipv6_address_range = string [@@ocaml.doc ""]

type nonrec ontap_file_system_configuration = {
  endpoint_ipv6_address_range : ipv6_address_range option;
      [@ocaml.doc
        "(Multi-AZ only) Specifies the IPv6 address range in which the endpoints to access your \
         file system will be created. By default in the Amazon FSx API and Amazon FSx console, \
         Amazon FSx selects an available /118 IP address range for you from one of the VPC's CIDR \
         ranges. You can have overlapping endpoint IP addresses for file systems deployed in the \
         same VPC/route tables, as long as they don't overlap with any subnet."]
  throughput_capacity_per_ha_pair : throughput_capacity_per_ha_pair option;
      [@ocaml.doc
        "Use to choose the throughput capacity per HA pair. When the value of \
         {!type-ontap_file_system_configuration.ha_pairs} is equal to 1, the value of \
         {!type-ontap_file_system_configuration.throughput_capacity_per_ha_pair} is the total \
         throughput for the file system.\n\n\
        \ This field and {!type-ontap_file_system_configuration.throughput_capacity} cannot be \
         defined in the same API call, but one is required.\n\n\
        \ This field and {!type-ontap_file_system_configuration.throughput_capacity} are the same \
         for file systems with one HA pair.\n\n\
        \ \n\
         {ul {- For [SINGLE_AZ_1] and [MULTI_AZ_1] file systems, valid values are 128, 256, 512, \
         1024, 2048, or 4096 MBps.} {- For [SINGLE_AZ_2], valid values are 1536, 3072, or 6144 \
         MBps.} {- For [MULTI_AZ_2], valid values are 384, 768, 1536, 3072, or 6144 MBps.}}\n\
        \ Amazon FSx responds with an HTTP status code 400 (Bad Request) for the following \
         conditions:\n\n\
        \ \n\
         {ul {- The value of {!type-ontap_file_system_configuration.throughput_capacity} and \
         {!type-ontap_file_system_configuration.throughput_capacity_per_ha_pair} are not the same \
         value.} {- The value of deployment type is [SINGLE_AZ_2] and \
         {!type-ontap_file_system_configuration.throughput_capacity} / \
         {!type-ontap_file_system_configuration.throughput_capacity_per_ha_pair} is not a valid HA \
         pair (a value between 1 and 12).} {- The value of \
         {!type-ontap_file_system_configuration.throughput_capacity_per_ha_pair} is not a valid \
         value.}}"]
  ha_pairs : ha_pairs option;
      [@ocaml.doc
        "Specifies how many high-availability (HA) file server pairs the file system will have. \
         The default value is 1. The value of this property affects the values of \
         {!type-storage_capacity}, {!type-iops}, and \
         {!type-ontap_file_system_configuration.throughput_capacity}. For more information, see \
         {{: https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/HA-pairs.html }High-availability \
         (HA) pairs} in the FSx for ONTAP user guide.\n\n\
        \ Amazon FSx responds with an HTTP status code 400 (Bad Request) for the following \
         conditions:\n\n\
        \ \n\
         {ul {- The value of {!type-ontap_file_system_configuration.ha_pairs} is less than 1 or \
         greater than 12.} {- The value of {!type-ontap_file_system_configuration.ha_pairs} is \
         greater than 1 and the value of {!type-ontap_file_system_configuration.deployment_type} \
         is [SINGLE_AZ_1], [MULTI_AZ_1], or [MULTI_AZ_2].}}"]
  fsx_admin_password : admin_password option;
      [@ocaml.doc
        "You can use the [fsxadmin] user account to access the NetApp ONTAP CLI and REST API. The \
         password value is always redacted in the response."]
  weekly_maintenance_start_time : weekly_time option; [@ocaml.doc ""]
  throughput_capacity : megabytes_per_second option; [@ocaml.doc ""]
  route_table_ids : route_table_ids option;
      [@ocaml.doc
        "(Multi-AZ only) The VPC route tables in which your file system's endpoints are created."]
  preferred_subnet_id : subnet_id option; [@ocaml.doc ""]
  disk_iops_configuration : disk_iops_configuration option;
      [@ocaml.doc
        "The SSD IOPS configuration for the ONTAP file system, specifying the number of \
         provisioned IOPS and the provision mode."]
  endpoints : file_system_endpoints option;
      [@ocaml.doc
        "The [Management] and [Intercluster] endpoints that are used to access data or to manage \
         the file system using the NetApp ONTAP CLI, REST API, or NetApp SnapMirror."]
  endpoint_ip_address_range : ip_address_range option;
      [@ocaml.doc
        "(Multi-AZ only) Specifies the IPv4 address range in which the endpoints to access your \
         file system will be created. By default in the Amazon FSx API, Amazon FSx selects an \
         unused IP address range for you from the 198.19.* range. By default in the Amazon FSx \
         console, Amazon FSx chooses the last 64 IP addresses from the VPC\226\128\153s primary \
         CIDR range to use as the endpoint IP address range for the file system. You can have \
         overlapping endpoint IP addresses for file systems deployed in the same VPC/route tables."]
  deployment_type : ontap_deployment_type option;
      [@ocaml.doc
        "Specifies the FSx for ONTAP file system deployment type in use in the file system. \n\n\
        \ \n\
         {ul {- [MULTI_AZ_1] - A high availability file system configured for Multi-AZ redundancy \
         to tolerate temporary Availability Zone (AZ) unavailability. This is a first-generation \
         FSx for ONTAP file system.} {- [MULTI_AZ_2] - A high availability file system configured \
         for Multi-AZ redundancy to tolerate temporary AZ unavailability. This is a \
         second-generation FSx for ONTAP file system.} {- [SINGLE_AZ_1] - A file system configured \
         for Single-AZ redundancy. This is a first-generation FSx for ONTAP file system.} {- \
         [SINGLE_AZ_2] - A file system configured with multiple high-availability (HA) pairs for \
         Single-AZ redundancy. This is a second-generation FSx for ONTAP file system.}}\n\
        \ For information about the use cases for Multi-AZ and Single-AZ deployments, refer to {{: \
         https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/high-availability-multiAZ.html \
         }Choosing Multi-AZ or Single-AZ file system deployment}."]
  daily_automatic_backup_start_time : daily_time option; [@ocaml.doc ""]
  automatic_backup_retention_days : automatic_backup_retention_days option; [@ocaml.doc ""]
}
[@@ocaml.doc "Configuration for the FSx for NetApp ONTAP file system."]

type nonrec file_system_type_version = string [@@ocaml.doc ""]

type nonrec open_zfs_deployment_type =
  | MULTI_AZ_1 [@ocaml.doc ""]
  | SINGLE_AZ_HA_2 [@ocaml.doc ""]
  | SINGLE_AZ_HA_1 [@ocaml.doc ""]
  | SINGLE_AZ_2 [@ocaml.doc ""]
  | SINGLE_AZ_1 [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec open_zfs_read_cache_sizing_mode =
  | PROPORTIONAL_TO_THROUGHPUT_CAPACITY [@ocaml.doc ""]
  | USER_PROVISIONED [@ocaml.doc ""]
  | NO_CACHE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec open_zfs_read_cache_configuration = {
  size_gi_b : storage_capacity option;
      [@ocaml.doc
        "Required if {!type-open_zfs_read_cache_configuration.sizing_mode} is set to \
         [USER_PROVISIONED]. Specifies the size of the file system's SSD read cache, in gibibytes \
         (GiB)."]
  sizing_mode : open_zfs_read_cache_sizing_mode option;
      [@ocaml.doc
        "Specifies how the provisioned SSD read cache is sized, as follows: \n\n\
        \ \n\
         {ul {- Set to [NO_CACHE] if you do not want to use an SSD read cache with your \
         Intelligent-Tiering file system.} {- Set to [USER_PROVISIONED] to specify the exact size \
         of your SSD read cache.} {- Set to [PROPORTIONAL_TO_THROUGHPUT_CAPACITY] to have your SSD \
         read cache automatically sized based on your throughput capacity.}}"]
}
[@@ocaml.doc
  "The configuration for the optional provisioned SSD read cache on Amazon FSx for OpenZFS file \
   systems that use the Intelligent-Tiering storage class."]

type nonrec open_zfs_file_system_configuration = {
  read_cache_configuration : open_zfs_read_cache_configuration option;
      [@ocaml.doc
        "Required when {!type-storage_type} is set to [INTELLIGENT_TIERING]. Specifies the \
         optional provisioned SSD read cache."]
  endpoint_ipv6_address : ip_address option;
      [@ocaml.doc
        "The IPv6 address of the endpoint that is used to access data or to manage the file system."]
  endpoint_ip_address : ip_address option;
      [@ocaml.doc
        "The IPv4 address of the endpoint that is used to access data or to manage the file system."]
  route_table_ids : route_table_ids option;
      [@ocaml.doc
        "(Multi-AZ only) The VPC route tables in which your file system's endpoints are created."]
  endpoint_ipv6_address_range : ipv6_address_range option;
      [@ocaml.doc
        "(Multi-AZ only) Specifies the IPv6 address range in which the endpoints to access your \
         file system will be created. By default in the Amazon FSx API and Amazon FSx console, \
         Amazon FSx selects an available /118 IP address range for you from one of the VPC's CIDR \
         ranges. You can have overlapping endpoint IP addresses for file systems deployed in the \
         same VPC/route tables, as long as they don't overlap with any subnet."]
  endpoint_ip_address_range : ip_address_range option;
      [@ocaml.doc
        "(Multi-AZ only) Specifies the IPv4 address range in which the endpoints to access your \
         file system will be created. By default in the Amazon FSx API and Amazon FSx console, \
         Amazon FSx selects an available /28 IP address range for you from one of the VPC's CIDR \
         ranges. You can have overlapping endpoint IP addresses for file systems deployed in the \
         same VPC/route tables."]
  preferred_subnet_id : subnet_id option;
      [@ocaml.doc
        "Required when {!type-open_zfs_file_system_configuration.deployment_type} is set to \
         [MULTI_AZ_1]. This specifies the subnet in which you want the preferred file server to be \
         located."]
  root_volume_id : volume_id option;
      [@ocaml.doc "The ID of the root volume of the OpenZFS file system."]
  disk_iops_configuration : disk_iops_configuration option; [@ocaml.doc ""]
  weekly_maintenance_start_time : weekly_time option; [@ocaml.doc ""]
  throughput_capacity : megabytes_per_second option;
      [@ocaml.doc
        "The throughput of an Amazon FSx file system, measured in megabytes per second (MBps)."]
  deployment_type : open_zfs_deployment_type option;
      [@ocaml.doc
        "Specifies the file-system deployment type. Amazon FSx for OpenZFS supports\226\128\168 \
         [MULTI_AZ_1], [SINGLE_AZ_HA_2], [SINGLE_AZ_HA_1], [SINGLE_AZ_2], and [SINGLE_AZ_1]."]
  daily_automatic_backup_start_time : daily_time option; [@ocaml.doc ""]
  copy_tags_to_volumes : flag option;
      [@ocaml.doc
        "A Boolean value indicating whether tags for the volume should be copied to snapshots. \
         This value defaults to [false]. If it's set to [true], all tags for the volume are copied \
         to snapshots where the user doesn't specify tags. If this value is [true] and you specify \
         one or more tags, only the specified tags are copied to snapshots. If you specify one or \
         more tags when creating the snapshot, no tags are copied from the volume, regardless of \
         this value."]
  copy_tags_to_backups : flag option;
      [@ocaml.doc
        "A Boolean value indicating whether tags on the file system should be copied to backups. \
         If it's set to [true], all tags on the file system are copied to all automatic backups \
         and any user-initiated backups where the user doesn't specify any tags. If this value is \
         [true] and you specify one or more tags, only the specified tags are copied to backups. \
         If you specify one or more tags when creating a user-initiated backup, no tags are copied \
         from the file system, regardless of this value."]
  automatic_backup_retention_days : automatic_backup_retention_days option; [@ocaml.doc ""]
}
[@@ocaml.doc "The configuration for the Amazon FSx for OpenZFS file system."]

type nonrec network_type = DUAL [@ocaml.doc ""] | IPV4 [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec administrative_action_failure_details = {
  message : error_message option;
      [@ocaml.doc "Error message providing details about the failed administrative action."]
}
[@@ocaml.doc "Provides information about a failed administrative action."]

type nonrec snapshot_id = string [@@ocaml.doc ""]

type nonrec snapshot_name = string [@@ocaml.doc ""]

type nonrec snapshot_lifecycle =
  | AVAILABLE [@ocaml.doc ""]
  | DELETING [@ocaml.doc ""]
  | CREATING [@ocaml.doc ""]
  | PENDING [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec total_transfer_bytes = Smaws_Lib.CoreTypes.Int64.t [@@ocaml.doc ""]

type nonrec remaining_transfer_bytes = Smaws_Lib.CoreTypes.Int64.t [@@ocaml.doc ""]

type nonrec volume_path = string [@@ocaml.doc ""]

type nonrec integer_no_max = int [@@ocaml.doc ""]

type nonrec integer_record_size_ki_b = int [@@ocaml.doc ""]

type nonrec open_zfs_data_compression_type =
  | LZ4 [@ocaml.doc ""]
  | ZSTD [@ocaml.doc ""]
  | NONE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec open_zfs_copy_strategy =
  | INCREMENTAL_COPY [@ocaml.doc ""]
  | FULL_COPY [@ocaml.doc ""]
  | CLONE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec open_zfs_origin_snapshot_configuration = {
  copy_strategy : open_zfs_copy_strategy option;
      [@ocaml.doc
        "The strategy used when copying data from the snapshot to the new volume. \n\n\
        \ \n\
         {ul {- [CLONE] - The new volume references the data in the origin snapshot. Cloning a \
         snapshot is faster than copying the data from a snapshot to a new volume and doesn't \
         consume disk throughput. However, the origin snapshot can't be deleted if there is a \
         volume using its copied data.} {- [FULL_COPY] - Copies all data from the snapshot to the \
         new volume.}}\n\
        \  The [INCREMENTAL_COPY] option is only for updating an existing volume by using a \
         snapshot from another FSx for OpenZFS file system. For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/APIReference/API_CopySnapshotAndUpdateVolume.html \
         }CopySnapshotAndUpdateVolume}."]
  snapshot_ar_n : resource_ar_n option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The snapshot configuration used when creating an Amazon FSx for OpenZFS volume from a snapshot."]

type nonrec read_only = bool [@@ocaml.doc ""]

type nonrec open_zfs_clients = string [@@ocaml.doc ""]

type nonrec open_zfs_nfs_export_option = string [@@ocaml.doc ""]

type nonrec open_zfs_nfs_export_options = open_zfs_nfs_export_option list [@@ocaml.doc ""]

type nonrec open_zfs_client_configuration = {
  options : open_zfs_nfs_export_options;
      [@ocaml.doc
        "The options to use when mounting the file system. For a list of options that you can use \
         with Network File System (NFS), see the {{: https://linux.die.net/man/5/exports \
         }exports(5) - Linux man page}. When choosing your options, consider the following:\n\n\
        \ \n\
         {ul {- [crossmnt] is used by default. If you don't specify [crossmnt] when changing the \
         client configuration, you won't be able to see or access snapshots in your file system's \
         snapshot directory.} {- [sync] is used by default. If you instead specify [async], the \
         system acknowledges writes before writing to disk. If the system crashes before the \
         writes are finished, you lose the unwritten data.}}"]
  clients : open_zfs_clients;
      [@ocaml.doc
        "A value that specifies who can mount the file system. You can provide a wildcard \
         character ([*]), an IP address ([0.0.0.0]), or a CIDR address ([192.0.2.0/24]). By \
         default, Amazon FSx uses the wildcard character when specifying the client."]
}
[@@ocaml.doc
  "Specifies who can mount an OpenZFS file system and the options available while mounting the \
   file system."]

type nonrec open_zfs_client_configurations = open_zfs_client_configuration list [@@ocaml.doc ""]

type nonrec open_zfs_nfs_export = {
  client_configurations : open_zfs_client_configurations;
      [@ocaml.doc
        "A list of configuration objects that contain the client and options for mounting the \
         OpenZFS file system."]
}
[@@ocaml.doc
  "The Network File System (NFS) configurations for mounting an Amazon FSx for OpenZFS file system."]

type nonrec open_zfs_nfs_exports = open_zfs_nfs_export list [@@ocaml.doc ""]

type nonrec open_zfs_quota_type = GROUP [@ocaml.doc ""] | USER [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec open_zfs_user_or_group_quota = {
  storage_capacity_quota_gi_b : integer_no_max;
      [@ocaml.doc "The user or group's storage quota, in gibibytes (GiB)."]
  id : integer_no_max; [@ocaml.doc "The ID of the user or group that the quota applies to."]
  type_ : open_zfs_quota_type; [@ocaml.doc "Specifies whether the quota applies to a user or group."]
}
[@@ocaml.doc
  "Used to configure quotas that define how much storage a user or group can use on an FSx for \
   OpenZFS volume. For more information, see {{: \
   https://docs.aws.amazon.com/fsx/latest/OpenZFSGuide/managing-volumes.html#volume-properties \
   }Volume properties} in the FSx for OpenZFS User Guide."]

type nonrec open_zfs_user_and_group_quotas = open_zfs_user_or_group_quota list [@@ocaml.doc ""]

type nonrec open_zfs_volume_configuration = {
  copy_strategy : open_zfs_copy_strategy option;
      [@ocaml.doc
        "Specifies the strategy used when copying data from the snapshot to the new volume. \n\n\
        \ \n\
         {ul {- [CLONE] - The new volume references the data in the origin snapshot. Cloning a \
         snapshot is faster than copying data from the snapshot to a new volume and doesn't \
         consume disk throughput. However, the origin snapshot can't be deleted if there is a \
         volume using its copied data.} {- [FULL_COPY] - Copies all data from the snapshot to the \
         new volume.\n\n\
        \ Specify this option to create the volume from a snapshot on another FSx for OpenZFS file \
         system.}}\n\
        \  The [INCREMENTAL_COPY] option is only for updating an existing volume by using a \
         snapshot from another FSx for OpenZFS file system. For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/APIReference/API_CopySnapshotAndUpdateVolume.html \
         }CopySnapshotAndUpdateVolume}."]
  destination_snapshot : snapshot_id option;
      [@ocaml.doc
        "The ID of the snapshot that's being copied or was most recently copied to the destination \
         volume."]
  source_snapshot_ar_n : resource_ar_n option; [@ocaml.doc ""]
  delete_intermediate_data : flag option;
      [@ocaml.doc
        "A Boolean value indicating whether snapshot data that differs between the current state \
         and the specified snapshot should be overwritten when a volume is restored from a \
         snapshot."]
  delete_cloned_volumes : flag option;
      [@ocaml.doc
        "A Boolean value indicating whether dependent clone volumes created from intermediate \
         snapshots should be deleted when a volume is restored from snapshot."]
  delete_intermediate_snaphots : flag option;
      [@ocaml.doc
        "A Boolean value indicating whether snapshots between the current state and the specified \
         snapshot should be deleted when a volume is restored from snapshot."]
  restore_to_snapshot : snapshot_id option;
      [@ocaml.doc "Specifies the ID of the snapshot to which the volume was restored."]
  user_and_group_quotas : open_zfs_user_and_group_quotas option;
      [@ocaml.doc "An object specifying how much storage users or groups can use on the volume."]
  nfs_exports : open_zfs_nfs_exports option;
      [@ocaml.doc "The configuration object for mounting a Network File System (NFS) file system."]
  read_only : read_only option;
      [@ocaml.doc "A Boolean value indicating whether the volume is read-only."]
  origin_snapshot : open_zfs_origin_snapshot_configuration option;
      [@ocaml.doc
        "The configuration object that specifies the snapshot to use as the origin of the data for \
         the volume."]
  copy_tags_to_snapshots : flag option;
      [@ocaml.doc
        "A Boolean value indicating whether tags for the volume should be copied to snapshots. \
         This value defaults to [false]. If it's set to [true], all tags for the volume are copied \
         to snapshots where the user doesn't specify tags. If this value is [true] and you specify \
         one or more tags, only the specified tags are copied to snapshots. If you specify one or \
         more tags when creating the snapshot, no tags are copied from the volume, regardless of \
         this value."]
  data_compression_type : open_zfs_data_compression_type option;
      [@ocaml.doc
        "Specifies the method used to compress the data on the volume. The compression type is \
         [NONE] by default.\n\n\
        \ \n\
         {ul {- [NONE] - Doesn't compress the data on the volume. [NONE] is the default.} {- \
         [ZSTD] - Compresses the data in the volume using the Zstandard (ZSTD) compression \
         algorithm. Compared to LZ4, Z-Standard provides a better compression ratio to minimize \
         on-disk storage utilization.} {- [LZ4] - Compresses the data in the volume using the LZ4 \
         compression algorithm. Compared to Z-Standard, LZ4 is less compute-intensive and delivers \
         higher write throughput speeds.}}"]
  record_size_ki_b : integer_record_size_ki_b option;
      [@ocaml.doc
        "The record size of an OpenZFS volume, in kibibytes (KiB). Valid values are 4, 8, 16, 32, \
         64, 128, 256, 512, or 1024 KiB. The default is 128 KiB. Most workloads should use the \
         default record size. For guidance on when to set a custom record size, see the {i Amazon \
         FSx for OpenZFS User Guide}."]
  storage_capacity_quota_gi_b : integer_no_max option;
      [@ocaml.doc
        "The maximum amount of storage in gibibytes (GiB) that the volume can use from its parent. \
         You can specify a quota larger than the storage on the parent volume."]
  storage_capacity_reservation_gi_b : integer_no_max option;
      [@ocaml.doc
        "The amount of storage in gibibytes (GiB) to reserve from the parent volume. You can't \
         reserve more storage than the parent volume has reserved."]
  volume_path : volume_path option;
      [@ocaml.doc
        "The path to the volume from the root volume. For example, [fsx/parentVolume/volume1]."]
  parent_volume_id : volume_id option; [@ocaml.doc "The ID of the parent volume."]
}
[@@ocaml.doc "The configuration of an Amazon FSx for OpenZFS volume."]

type administrative_action = {
  message : error_message option; [@ocaml.doc ""]
  remaining_transfer_bytes : remaining_transfer_bytes option;
      [@ocaml.doc
        "The remaining bytes to transfer for the FSx for OpenZFS snapshot that you're copying."]
  total_transfer_bytes : total_transfer_bytes option;
      [@ocaml.doc
        "The number of bytes that have transferred for the FSx for OpenZFS snapshot that you're \
         copying."]
  target_snapshot_values : snapshot option; [@ocaml.doc ""]
  target_volume_values : volume option; [@ocaml.doc ""]
  failure_details : administrative_action_failure_details option; [@ocaml.doc ""]
  target_file_system_values : file_system option;
      [@ocaml.doc
        "The target value for the administration action, provided in the [UpdateFileSystem] \
         operation. Returned for [FILE_SYSTEM_UPDATE] administrative actions."]
  status : status option;
      [@ocaml.doc
        "The status of the administrative action, as follows:\n\n\
        \ \n\
         {ul {- [FAILED] - Amazon FSx failed to process the administrative action successfully.} \
         {- [IN_PROGRESS] - Amazon FSx is processing the administrative action.} {- [PENDING] - \
         Amazon FSx is waiting to process the administrative action.} {- [COMPLETED] - Amazon FSx \
         has finished processing the administrative task.\n\n\
        \ For a backup restore to a second-generation FSx for ONTAP file system, indicates that \
         all data has been downloaded to the volume, and clients now have read-write access to \
         volume.} {- [UPDATED_OPTIMIZING] - For a storage-capacity increase update, Amazon FSx has \
         updated the file system with the new storage capacity, and is now performing the \
         storage-optimization process.} {- [PENDING] - For a backup restore to a second-generation \
         FSx for ONTAP file system, indicates that the file metadata is being downloaded onto the \
         volume. The volume's Lifecycle state is CREATING.} {- [IN_PROGRESS] - For a backup \
         restore to a second-generation FSx for ONTAP file system, indicates that all metadata has \
         been downloaded to the new volume and client can access data with read-only access while \
         Amazon FSx downloads the file data to the volume. Track the progress of this process with \
         the {!type-administrative_action.progress_percent} element.}}"]
  request_time : request_time option;
      [@ocaml.doc "The time that the administrative action request was received."]
  progress_percent : progress_percent option;
      [@ocaml.doc
        "The percentage-complete status of a [STORAGE_OPTIMIZATION] or [DOWNLOAD_DATA_FROM_BACKUP] \
         administrative action. Does not apply to any other administrative action type."]
  administrative_action_type : administrative_action_type option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "Describes a specific Amazon FSx administrative action for the current Windows, Lustre, OpenZFS, \
   or ONTAP file system or volume."]

and administrative_actions = administrative_action list [@@ocaml.doc ""]

and file_system = {
  network_type : network_type option; [@ocaml.doc "The network type of the file system."]
  open_zfs_configuration : open_zfs_file_system_configuration option;
      [@ocaml.doc "The configuration for this Amazon FSx for OpenZFS file system."]
  file_system_type_version : file_system_type_version option;
      [@ocaml.doc
        "The Lustre version of the Amazon FSx for Lustre file system, which can be [2.10], [2.12], \
         or [2.15]."]
  ontap_configuration : ontap_file_system_configuration option;
      [@ocaml.doc "The configuration for this Amazon FSx for NetApp ONTAP file system."]
  administrative_actions : administrative_actions option;
      [@ocaml.doc
        "A list of administrative actions for the file system that are in process or waiting to be \
         processed. Administrative actions describe changes to the Amazon FSx system that you have \
         initiated using the [UpdateFileSystem] operation."]
  lustre_configuration : lustre_file_system_configuration option; [@ocaml.doc ""]
  windows_configuration : windows_file_system_configuration option;
      [@ocaml.doc "The configuration for this Amazon FSx for Windows File Server file system."]
  tags : tags option;
      [@ocaml.doc
        "The tags to associate with the file system. For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/LustreGuide/tag-resources.html }Tagging your \
         Amazon FSx resources} in the {i Amazon FSx for Lustre User Guide}."]
  resource_ar_n : resource_ar_n option;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the file system resource."]
  kms_key_id : kms_key_id option;
      [@ocaml.doc
        "The ID of the Key Management Service (KMS) key used to encrypt Amazon FSx file system \
         data. Used as follows with Amazon FSx file system types:\n\n\
        \ \n\
         {ul {- Amazon FSx for Lustre [PERSISTENT_1] and [PERSISTENT_2] deployment types only.\n\n\
        \  [SCRATCH_1] and [SCRATCH_2] types are encrypted using the Amazon FSx service KMS key \
         for your account.} {- Amazon FSx for NetApp ONTAP} {- Amazon FSx for OpenZFS} {- Amazon \
         FSx for Windows File Server}}"]
  dns_name : dns_name option; [@ocaml.doc "The Domain Name System (DNS) name for the file system."]
  network_interface_ids : network_interface_ids option;
      [@ocaml.doc
        "The IDs of the elastic network interfaces from which a specific file system is \
         accessible. The elastic network interface is automatically created in the same virtual \
         private cloud (VPC) that the Amazon FSx file system was created in. For more information, \
         see {{: https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/using-eni.html }Elastic \
         Network Interfaces} in the {i Amazon EC2 User Guide.} \n\n\
        \ For an Amazon FSx for Windows File Server file system, you can have one network \
         interface ID. For an Amazon FSx for Lustre file system, you can have more than one."]
  subnet_ids : subnet_ids option;
      [@ocaml.doc
        "Specifies the IDs of the subnets that the file system is accessible from. For the Amazon \
         FSx Windows and ONTAP [MULTI_AZ_1] file system deployment type, there are two subnet IDs, \
         one for the preferred file server and one for the standby file server. The preferred file \
         server subnet identified in the [PreferredSubnetID] property. All other file systems have \
         only one subnet ID.\n\n\
        \ For FSx for Lustre file systems, and Single-AZ Windows file systems, this is the ID of \
         the subnet that contains the file system's endpoint. For [MULTI_AZ_1] Windows and ONTAP \
         file systems, the file system endpoint is available in the [PreferredSubnetID]."]
  vpc_id : vpc_id option;
      [@ocaml.doc "The ID of the primary virtual private cloud (VPC) for the file system."]
  storage_type : storage_type option;
      [@ocaml.doc
        "The type of storage the file system is using.\n\n\
        \ \n\
         {ul {- If set to [SSD], the file system uses solid state drive storage.} {- If set to \
         [HDD], the file system uses hard disk drive storage.} {- If set to [INTELLIGENT_TIERING], \
         the file system uses fully elastic, intelligently-tiered storage.}}"]
  storage_capacity : storage_capacity option;
      [@ocaml.doc
        "The storage capacity of the file system in gibibytes (GiB).\n\n\
        \ Amazon FSx responds with an HTTP status code 400 (Bad Request) if the value of \
         {!type-file_system.storage_capacity} is outside of the minimum or maximum values."]
  failure_details : file_system_failure_details option; [@ocaml.doc ""]
  lifecycle : file_system_lifecycle option;
      [@ocaml.doc
        "The lifecycle status of the file system. The following are the possible values and what \
         they mean:\n\n\
        \ \n\
         {ul {- [AVAILABLE] - The file system is in a healthy state, and is reachable and \
         available for use.} {- [CREATING] - Amazon FSx is creating the new file system.} {- \
         [DELETING] - Amazon FSx is deleting an existing file system.} {- [FAILED] - An existing \
         file system has experienced an unrecoverable failure. When creating a new file system, \
         Amazon FSx was unable to create the file system.} {- [MISCONFIGURED] - The file system is \
         in a failed but recoverable state.} {- [MISCONFIGURED_UNAVAILABLE] - (Amazon FSx for \
         Windows File Server only) The file system is currently unavailable due to a change in \
         your Active Directory configuration.} {- [UPDATING] - The file system is undergoing a \
         customer-initiated update.}}"]
  file_system_type : file_system_type option;
      [@ocaml.doc
        "The type of Amazon FSx file system, which can be [LUSTRE], [WINDOWS], [ONTAP], or \
         [OPENZFS]."]
  file_system_id : file_system_id option;
      [@ocaml.doc "The system-generated, unique 17-digit ID of the file system."]
  creation_time : creation_time option;
      [@ocaml.doc
        "The time that the file system was created, in seconds (since 1970-01-01T00:00:00Z), also \
         known as Unix time."]
  owner_id : aws_account_id option;
      [@ocaml.doc
        "The Amazon Web Services account that created the file system. If the file system was \
         created by a user in IAM Identity Center, the Amazon Web Services account to which the \
         IAM user belongs is the owner."]
}
[@@ocaml.doc "A description of a specific Amazon FSx file system."]

and snapshot = {
  administrative_actions : administrative_actions option;
      [@ocaml.doc
        "A list of administrative actions for the file system that are in process or waiting to be \
         processed. Administrative actions describe changes to the Amazon FSx system."]
  tags : tags option; [@ocaml.doc ""]
  lifecycle_transition_reason : lifecycle_transition_reason option; [@ocaml.doc ""]
  lifecycle : snapshot_lifecycle option;
      [@ocaml.doc
        "The lifecycle status of the snapshot.\n\n\
        \ \n\
         {ul {- [PENDING] - Amazon FSx hasn't started creating the snapshot.} {- [CREATING] - \
         Amazon FSx is creating the snapshot.} {- [DELETING] - Amazon FSx is deleting the \
         snapshot.} {- [AVAILABLE] - The snapshot is fully available.}}"]
  creation_time : creation_time option; [@ocaml.doc ""]
  volume_id : volume_id option; [@ocaml.doc "The ID of the volume that the snapshot is of."]
  name : snapshot_name option; [@ocaml.doc "The name of the snapshot."]
  snapshot_id : snapshot_id option; [@ocaml.doc "The ID of the snapshot."]
  resource_ar_n : resource_ar_n option; [@ocaml.doc ""]
}
[@@ocaml.doc "A snapshot of an Amazon FSx for OpenZFS volume."]

and volume = {
  open_zfs_configuration : open_zfs_volume_configuration option;
      [@ocaml.doc "The configuration of an Amazon FSx for OpenZFS volume."]
  administrative_actions : administrative_actions option;
      [@ocaml.doc
        "A list of administrative actions for the volume that are in process or waiting to be \
         processed. Administrative actions describe changes to the volume that you have initiated \
         using the [UpdateVolume] action."]
  lifecycle_transition_reason : lifecycle_transition_reason option;
      [@ocaml.doc "The reason why the volume lifecycle status changed."]
  volume_type : volume_type option; [@ocaml.doc "The type of the volume."]
  volume_id : volume_id option; [@ocaml.doc "The system-generated, unique ID of the volume."]
  tags : tags option; [@ocaml.doc ""]
  resource_ar_n : resource_ar_n option; [@ocaml.doc ""]
  ontap_configuration : ontap_volume_configuration option; [@ocaml.doc ""]
  name : volume_name option; [@ocaml.doc "The name of the volume."]
  lifecycle : volume_lifecycle option;
      [@ocaml.doc
        "The lifecycle status of the volume.\n\n\
        \ \n\
         {ul {- [AVAILABLE] - The volume is fully available for use.} {- [CREATED] - The volume \
         has been created.} {- [CREATING] - Amazon FSx is creating the new volume.} {- [DELETING] \
         - Amazon FSx is deleting an existing volume.} {- [FAILED] - Amazon FSx was unable to \
         create the volume.} {- [MISCONFIGURED] - The volume is in a failed but recoverable \
         state.} {- [PENDING] - Amazon FSx hasn't started creating the volume.}}"]
  file_system_id : file_system_id option; [@ocaml.doc ""]
  creation_time : creation_time option; [@ocaml.doc ""]
}
[@@ocaml.doc "Describes an Amazon FSx volume."]

type nonrec volumes = volume list [@@ocaml.doc ""]

type nonrec volume_not_found = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc "No Amazon FSx volumes were found based upon the supplied parameters."]

type nonrec volume_ids = volume_id list [@@ocaml.doc ""]

type nonrec volume_filter_name =
  | STORAGE_VIRTUAL_MACHINE_ID [@ocaml.doc ""]
  | FILE_SYSTEM_ID [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec volume_filter_value = string [@@ocaml.doc ""]

type nonrec volume_filter_values = volume_filter_value list [@@ocaml.doc ""]

type nonrec volume_filter = {
  values : volume_filter_values option;
      [@ocaml.doc
        "The values of the filter. These are all the values for any of the applied filters."]
  name : volume_filter_name option; [@ocaml.doc "The name for this filter."]
}
[@@ocaml.doc
  "A filter used to restrict the results of describe calls for Amazon FSx for NetApp ONTAP or \
   Amazon FSx for OpenZFS volumes. You can use multiple filters to return results that meet all \
   applied filter requirements."]

type nonrec volume_filters = volume_filter list [@@ocaml.doc ""]

type nonrec verbose_flag = string [@@ocaml.doc ""]

type nonrec value = Smaws_Lib.CoreTypes.Int64.t [@@ocaml.doc ""]

type nonrec update_volume_response = {
  volume : volume option;
      [@ocaml.doc
        "A description of the volume just updated. Returned after a successful [UpdateVolume] API \
         operation."]
}
[@@ocaml.doc ""]

type nonrec client_request_token = string [@@ocaml.doc ""]

type nonrec update_snaplock_configuration = {
  volume_append_mode_enabled : flag option;
      [@ocaml.doc
        "Enables or disables volume-append mode on an FSx for ONTAP SnapLock volume. Volume-append \
         mode allows you to create WORM-appendable files and write data to them incrementally. The \
         default value is [false]. \n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/worm-state.html#worm-state-append \
         }Volume-append mode}."]
  retention_period : snaplock_retention_period option;
      [@ocaml.doc "Specifies the retention period of an FSx for ONTAP SnapLock volume."]
  privileged_delete : privileged_delete option;
      [@ocaml.doc
        "Enables, disables, or permanently disables privileged delete on an FSx for ONTAP SnapLock \
         Enterprise volume. Enabling privileged delete allows SnapLock administrators to delete \
         write once, read many (WORM) files even if they have active retention periods. \
         [PERMANENTLY_DISABLED] is a terminal state. If privileged delete is permanently disabled \
         on a SnapLock volume, you can't re-enable it. The default value is [DISABLED]. \n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/snaplock-enterprise.html#privileged-delete \
         }Privileged delete}."]
  autocommit_period : autocommit_period option;
      [@ocaml.doc
        "The configuration object for setting the autocommit period of files in an FSx for ONTAP \
         SnapLock volume."]
  audit_log_volume : flag option;
      [@ocaml.doc
        "Enables or disables the audit log volume for an FSx for ONTAP SnapLock volume. The \
         default value is [false]. If you set \
         {!type-update_snaplock_configuration.audit_log_volume} to [true], the SnapLock volume is \
         created as an audit log volume. The minimum retention period for an audit log volume is \
         six months. \n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/how-snaplock-works.html#snaplock-audit-log-volume \
         } SnapLock audit log volumes}."]
}
[@@ocaml.doc "Updates the SnapLock configuration for an existing FSx for ONTAP volume."]

type nonrec update_ontap_volume_configuration = {
  size_in_bytes : volume_capacity_bytes option;
      [@ocaml.doc "The configured size of the volume, in bytes."]
  snaplock_configuration : update_snaplock_configuration option;
      [@ocaml.doc
        "The configuration object for updating the SnapLock configuration of an FSx for ONTAP \
         SnapLock volume."]
  copy_tags_to_backups : flag option;
      [@ocaml.doc
        "A boolean flag indicating whether tags for the volume should be copied to backups. This \
         value defaults to false. If it's set to true, all tags for the volume are copied to all \
         automatic and user-initiated backups where the user doesn't specify tags. If this value \
         is true, and you specify one or more tags, only the specified tags are copied to backups. \
         If you specify one or more tags when creating a user-initiated backup, no tags are copied \
         from the volume, regardless of this value."]
  snapshot_policy : snapshot_policy option;
      [@ocaml.doc
        "Specifies the snapshot policy for the volume. There are three built-in snapshot policies:\n\n\
        \ \n\
         {ul {- [default]: This is the default policy. A maximum of six hourly snapshots taken \
         five minutes past the hour. A maximum of two daily snapshots taken Monday through \
         Saturday at 10 minutes after midnight. A maximum of two weekly snapshots taken every \
         Sunday at 15 minutes after midnight.} {- [default-1weekly]: This policy is the same as \
         the [default] policy except that it only retains one snapshot from the weekly schedule.} \
         {- [none]: This policy does not take any snapshots. This policy can be assigned to \
         volumes to prevent automatic snapshots from being taken.}}\n\
        \ You can also provide the name of a custom policy that you created with the ONTAP CLI or \
         REST API.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/snapshots-ontap.html#snapshot-policies \
         }Snapshot policies} in the {i Amazon FSx for NetApp ONTAP User Guide}."]
  tiering_policy : tiering_policy option; [@ocaml.doc "Update the volume's data tiering policy."]
  storage_efficiency_enabled : flag option;
      [@ocaml.doc
        "Default is [false]. Set to true to enable the deduplication, compression, and compaction \
         storage efficiency features on the volume."]
  size_in_megabytes : volume_capacity option;
      [@ocaml.doc "Specifies the size of the volume in megabytes."]
  security_style : security_style option;
      [@ocaml.doc "The security style for the volume, which can be [UNIX], [NTFS], or [MIXED]."]
  junction_path : junction_path option;
      [@ocaml.doc
        "Specifies the location in the SVM's namespace where the volume is mounted. The \
         {!type-update_ontap_volume_configuration.junction_path} must have a leading forward \
         slash, such as [/vol3]."]
}
[@@ocaml.doc "Used to specify changes to the ONTAP configuration for the volume you are updating."]

type nonrec integer_no_max_from_negative_one = int [@@ocaml.doc ""]

type nonrec update_open_zfs_volume_configuration = {
  read_only : read_only option;
      [@ocaml.doc "A Boolean value indicating whether the volume is read-only."]
  user_and_group_quotas : open_zfs_user_and_group_quotas option;
      [@ocaml.doc "An object specifying how much storage users or groups can use on the volume."]
  nfs_exports : open_zfs_nfs_exports option;
      [@ocaml.doc "The configuration object for mounting a Network File System (NFS) file system."]
  data_compression_type : open_zfs_data_compression_type option;
      [@ocaml.doc
        "Specifies the method used to compress the data on the volume. The compression type is \
         [NONE] by default.\n\n\
        \ \n\
         {ul {- [NONE] - Doesn't compress the data on the volume. [NONE] is the default.} {- \
         [ZSTD] - Compresses the data in the volume using the Zstandard (ZSTD) compression \
         algorithm. Compared to LZ4, Z-Standard provides a better compression ratio to minimize \
         on-disk storage utilization.} {- [LZ4] - Compresses the data in the volume using the LZ4 \
         compression algorithm. Compared to Z-Standard, LZ4 is less compute-intensive and delivers \
         higher write throughput speeds.}}"]
  record_size_ki_b : integer_record_size_ki_b option;
      [@ocaml.doc
        "Specifies the record size of an OpenZFS volume, in kibibytes (KiB). Valid values are 4, \
         8, 16, 32, 64, 128, 256, 512, or 1024 KiB. The default is 128 KiB. Most workloads should \
         use the default record size. Database workflows can benefit from a smaller record size, \
         while streaming workflows can benefit from a larger record size. For additional guidance \
         on when to set a custom record size, see {{: \
         https://docs.aws.amazon.com/fsx/latest/OpenZFSGuide/performance.html#performance-tips-zfs \
         } Tips for maximizing performance} in the {i Amazon FSx for OpenZFS User Guide}."]
  storage_capacity_quota_gi_b : integer_no_max_from_negative_one option;
      [@ocaml.doc
        "The maximum amount of storage in gibibytes (GiB) that the volume can use from its parent. \
         You can specify a quota larger than the storage on the parent volume. You can specify a \
         value of [-1] to unset a volume's storage capacity quota."]
  storage_capacity_reservation_gi_b : integer_no_max_from_negative_one option;
      [@ocaml.doc
        "The amount of storage in gibibytes (GiB) to reserve from the parent volume. You can't \
         reserve more storage than the parent volume has reserved. You can specify a value of [-1] \
         to unset a volume's storage capacity reservation."]
}
[@@ocaml.doc
  "Used to specify changes to the OpenZFS configuration for the volume that you are updating."]

type nonrec update_volume_request = {
  open_zfs_configuration : update_open_zfs_volume_configuration option;
      [@ocaml.doc "The configuration of the OpenZFS volume that you are updating."]
  name : volume_name option;
      [@ocaml.doc
        "The name of the OpenZFS volume. OpenZFS root volumes are automatically named [FSX]. Child \
         volume names must be unique among their parent volume's children. The name of the volume \
         is part of the mount string for the OpenZFS volume."]
  ontap_configuration : update_ontap_volume_configuration option;
      [@ocaml.doc "The configuration of the ONTAP volume that you are updating."]
  volume_id : volume_id;
      [@ocaml.doc
        "The ID of the volume that you want to update, in the format [fsvol-0123456789abcdef0]."]
  client_request_token : client_request_token option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec missing_volume_configuration = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc "A volume configuration is required for this operation."]

type nonrec internal_server_error = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc "A generic error indicating a server-side failure."]

type nonrec parameter = string [@@ocaml.doc ""]

type nonrec incompatible_parameter_error = {
  message : error_message option; [@ocaml.doc ""]
  parameter : parameter; [@ocaml.doc "A parameter that is incompatible with the earlier request."]
}
[@@ocaml.doc
  "The error returned when a second request is received with the same client request token but \
   different parameters settings. A client request token should always uniquely identify a single \
   request."]

type nonrec bad_request = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc "A generic error indicating a failure with a client request."]

type nonrec directory_password = string [@@ocaml.doc ""]

type nonrec self_managed_active_directory_configuration_updates = {
  domain_join_service_account_secret : customer_secrets_manager_ar_n option;
      [@ocaml.doc
        "Specifies the updated Amazon Resource Name (ARN) of the Amazon Web Services Secrets \
         Manager secret containing the self-managed Active Directory domain join service account \
         credentials. Amazon FSx uses this account to join to your self-managed Active Directory \
         domain."]
  file_system_administrators_group : file_system_administrators_group_name option;
      [@ocaml.doc
        "For FSx for ONTAP file systems only - Specifies the updated name of the self-managed \
         Active Directory domain group whose members are granted administrative privileges for the \
         Amazon FSx resource."]
  organizational_unit_distinguished_name : organizational_unit_distinguished_name option;
      [@ocaml.doc
        "Specifies an updated fully qualified distinguished name of the organization unit within \
         your self-managed Active Directory."]
  domain_name : active_directory_fully_qualified_name option;
      [@ocaml.doc
        "Specifies an updated fully qualified domain name of your self-managed Active Directory \
         configuration."]
  dns_ips : dns_ips option;
      [@ocaml.doc
        "A list of up to three DNS server or domain controller IP addresses in your self-managed \
         Active Directory domain."]
  password : directory_password option;
      [@ocaml.doc
        "Specifies the updated password for the service account on your self-managed Active \
         Directory domain. Amazon FSx uses this account to join to your self-managed Active \
         Directory domain."]
  user_name : directory_user_name option;
      [@ocaml.doc
        "Specifies the updated user name for the service account on your self-managed Active \
         Directory domain. Amazon FSx uses this account to join to your self-managed Active \
         Directory domain.\n\n\
        \ This account must have the permissions required to join computers to the domain in the \
         organizational unit provided in \
         {!type-self_managed_active_directory_configuration_updates.organizational_unit_distinguished_name}."]
}
[@@ocaml.doc
  "Specifies changes you are making to the self-managed Microsoft Active Directory configuration \
   to which an FSx for Windows File Server file system or an FSx for ONTAP SVM is joined."]

type nonrec net_bios_alias = string [@@ocaml.doc ""]

type nonrec update_svm_active_directory_configuration = {
  net_bios_name : net_bios_alias option;
      [@ocaml.doc
        "Specifies an updated NetBIOS name of the AD computer object \
         {!type-update_svm_active_directory_configuration.net_bios_name} to which an SVM is \
         joined."]
  self_managed_active_directory_configuration :
    self_managed_active_directory_configuration_updates option;
      [@ocaml.doc ""]
}
[@@ocaml.doc
  "Specifies updates to an FSx for ONTAP storage virtual machine's (SVM) Microsoft Active \
   Directory (AD) configuration. Note that account credentials are not returned in the response \
   payload."]

type nonrec svm_active_directory_configuration = {
  self_managed_active_directory_configuration : self_managed_active_directory_attributes option;
      [@ocaml.doc ""]
  net_bios_name : net_bios_alias option;
      [@ocaml.doc "The NetBIOS name of the AD computer object to which the SVM is joined."]
}
[@@ocaml.doc
  "Describes the Microsoft Active Directory (AD) directory configuration to which the FSx for \
   ONTAP storage virtual machine (SVM) is joined. Note that account credentials are not returned \
   in the response payload."]

type nonrec svm_endpoint = {
  ipv6_addresses : ontap_endpoint_ip_addresses option;
      [@ocaml.doc "The SVM endpoint's IPv6 addresses."]
  ip_addresses : ontap_endpoint_ip_addresses option;
      [@ocaml.doc "The SVM endpoint's IPv4 addresses."]
  dns_name : dns_name option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "An Amazon FSx for NetApp ONTAP storage virtual machine (SVM) has four endpoints that are used \
   to access data or to manage the SVM using the NetApp ONTAP CLI, REST API, or NetApp \
   CloudManager. They are the [Iscsi], [Management], [Nfs], and [Smb] endpoints."]

type nonrec svm_endpoints = {
  smb : svm_endpoint option;
      [@ocaml.doc "An endpoint for connecting using the Server Message Block (SMB) protocol."]
  nfs : svm_endpoint option;
      [@ocaml.doc "An endpoint for connecting using the Network File System (NFS) protocol."]
  management : svm_endpoint option;
      [@ocaml.doc
        "An endpoint for managing SVMs using the NetApp ONTAP CLI, NetApp ONTAP API, or NetApp \
         CloudManager."]
  iscsi : svm_endpoint option;
      [@ocaml.doc
        "An endpoint for connecting using the Internet Small Computer Systems Interface (iSCSI) \
         protocol."]
}
[@@ocaml.doc
  "An Amazon FSx for NetApp ONTAP storage virtual machine (SVM) has the following endpoints that \
   are used to access data or to manage the SVM using the NetApp ONTAP CLI, REST API, or NetApp \
   CloudManager."]

type nonrec storage_virtual_machine_lifecycle =
  | PENDING [@ocaml.doc ""]
  | MISCONFIGURED [@ocaml.doc ""]
  | FAILED [@ocaml.doc ""]
  | DELETING [@ocaml.doc ""]
  | CREATING [@ocaml.doc ""]
  | CREATED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec storage_virtual_machine_name = string [@@ocaml.doc ""]

type nonrec storage_virtual_machine_subtype =
  | SYNC_SOURCE [@ocaml.doc ""]
  | SYNC_DESTINATION [@ocaml.doc ""]
  | DP_DESTINATION [@ocaml.doc ""]
  | DEFAULT [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec storage_virtual_machine_root_volume_security_style =
  | MIXED [@ocaml.doc ""]
  | NTFS [@ocaml.doc ""]
  | UNIX [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec storage_virtual_machine = {
  root_volume_security_style : storage_virtual_machine_root_volume_security_style option;
      [@ocaml.doc "The security style of the root volume of the SVM."]
  lifecycle_transition_reason : lifecycle_transition_reason option;
      [@ocaml.doc "Describes why the SVM lifecycle state changed."]
  tags : tags option; [@ocaml.doc ""]
  uui_d : uui_d option; [@ocaml.doc "The SVM's UUID (universally unique identifier)."]
  subtype : storage_virtual_machine_subtype option; [@ocaml.doc "Describes the SVM's subtype."]
  storage_virtual_machine_id : storage_virtual_machine_id option;
      [@ocaml.doc "The SVM's system generated unique ID."]
  resource_ar_n : resource_ar_n option; [@ocaml.doc ""]
  name : storage_virtual_machine_name option; [@ocaml.doc "The name of the SVM, if provisioned."]
  lifecycle : storage_virtual_machine_lifecycle option;
      [@ocaml.doc
        "Describes the SVM's lifecycle status.\n\n\
        \ \n\
         {ul {- [CREATED] - The SVM is fully available for use.} {- [CREATING] - Amazon FSx is \
         creating the new SVM.} {- [DELETING] - Amazon FSx is deleting an existing SVM.} {- \
         [FAILED] - Amazon FSx was unable to create the SVM.} {- [MISCONFIGURED] - The SVM is in a \
         failed but recoverable state.} {- [PENDING] - Amazon FSx has not started creating the \
         SVM.}}"]
  file_system_id : file_system_id option; [@ocaml.doc ""]
  endpoints : svm_endpoints option;
      [@ocaml.doc
        "The endpoints that are used to access data or to manage the SVM using the NetApp ONTAP \
         CLI, REST API, or NetApp CloudManager. They are the [Iscsi], [Management], [Nfs], and \
         [Smb] endpoints."]
  creation_time : creation_time option; [@ocaml.doc ""]
  active_directory_configuration : svm_active_directory_configuration option;
      [@ocaml.doc
        "Describes the Microsoft Active Directory configuration to which the SVM is joined, if \
         applicable."]
}
[@@ocaml.doc
  "Describes the Amazon FSx for NetApp ONTAP storage virtual machine (SVM) configuration."]

type nonrec update_storage_virtual_machine_response = {
  storage_virtual_machine : storage_virtual_machine option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec update_storage_virtual_machine_request = {
  svm_admin_password : admin_password option; [@ocaml.doc "Specifies a new SvmAdminPassword."]
  storage_virtual_machine_id : storage_virtual_machine_id;
      [@ocaml.doc
        "The ID of the SVM that you want to update, in the format [svm-0123456789abcdef0]."]
  client_request_token : client_request_token option; [@ocaml.doc ""]
  active_directory_configuration : update_svm_active_directory_configuration option;
      [@ocaml.doc "Specifies updates to an SVM's Microsoft Active Directory (AD) configuration."]
}
[@@ocaml.doc ""]

type nonrec unsupported_operation = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc "The requested operation is not supported for this resource or API."]

type nonrec storage_virtual_machine_not_found = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc "No FSx for ONTAP SVMs were found based upon the supplied parameters."]

type nonrec update_snapshot_response = {
  snapshot : snapshot option;
      [@ocaml.doc
        "Returned after a successful [UpdateSnapshot] operation, describing the snapshot that you \
         updated."]
}
[@@ocaml.doc ""]

type nonrec update_snapshot_request = {
  snapshot_id : snapshot_id;
      [@ocaml.doc
        "The ID of the snapshot that you want to update, in the format \
         [fsvolsnap-0123456789abcdef0]."]
  name : snapshot_name; [@ocaml.doc "The name of the snapshot to update."]
  client_request_token : client_request_token option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec snapshot_not_found = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc "No Amazon FSx snapshots were found based on the supplied parameters."]

type nonrec update_shared_vpc_configuration_response = {
  enable_fsx_route_table_updates_from_participant_accounts : verbose_flag option;
      [@ocaml.doc
        "Indicates whether participant accounts can create FSx for ONTAP Multi-AZ file systems in \
         shared subnets."]
}
[@@ocaml.doc ""]

type nonrec update_shared_vpc_configuration_request = {
  client_request_token : client_request_token option; [@ocaml.doc ""]
  enable_fsx_route_table_updates_from_participant_accounts : verbose_flag option;
      [@ocaml.doc
        "Specifies whether participant accounts can create FSx for ONTAP Multi-AZ file systems in \
         shared subnets. Set to [true] to enable or [false] to disable."]
}
[@@ocaml.doc ""]

type nonrec update_open_zfs_volume_option =
  | DELETE_INTERMEDIATE_DATA [@ocaml.doc ""]
  | DELETE_CLONED_VOLUMES [@ocaml.doc ""]
  | DELETE_INTERMEDIATE_SNAPSHOTS [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec update_open_zfs_volume_options = update_open_zfs_volume_option list [@@ocaml.doc ""]

type nonrec update_file_system_windows_configuration = {
  fsrm_configuration : windows_fsrm_configuration option;
      [@ocaml.doc
        "The File Server Resource Manager (FSRM) configuration that Amazon FSx for Windows File \
         Server uses for the file system. FSRM is disabled by default."]
  disk_iops_configuration : disk_iops_configuration option;
      [@ocaml.doc
        "The SSD IOPS (input/output operations per second) configuration for an Amazon FSx for \
         Windows file system. By default, Amazon FSx automatically provisions 3 IOPS per GiB of \
         storage capacity. You can provision additional IOPS per GiB of storage, up to the maximum \
         limit associated with your chosen throughput capacity."]
  audit_log_configuration : windows_audit_log_create_configuration option;
      [@ocaml.doc
        "The configuration that Amazon FSx for Windows File Server uses to audit and log user \
         accesses of files, folders, and file shares on the Amazon FSx for Windows File Server \
         file system.."]
  self_managed_active_directory_configuration :
    self_managed_active_directory_configuration_updates option;
      [@ocaml.doc
        "The configuration Amazon FSx uses to join the Windows File Server instance to the \
         self-managed Microsoft AD directory. You cannot make a self-managed Microsoft AD update \
         request if there is an existing self-managed Microsoft AD update request in progress."]
  throughput_capacity : megabytes_per_second option;
      [@ocaml.doc
        "Sets the target value for a file system's throughput capacity, in MB/s, that you are \
         updating the file system to. Valid values are 8, 16, 32, 64, 128, 256, 512, 1024, 2048. \
         You cannot make a throughput capacity update request if there is an existing throughput \
         capacity update request in progress. For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/WindowsGuide/managing-throughput-capacity.html \
         }Managing Throughput Capacity}."]
  automatic_backup_retention_days : automatic_backup_retention_days option;
      [@ocaml.doc
        "The number of days to retain automatic backups. Setting this property to [0] disables \
         automatic backups. You can retain automatic backups for a maximum of 90 days. The default \
         is [30]. For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/WindowsGuide/using-backups.html#automatic-backups \
         }Working with Automatic Daily Backups}."]
  daily_automatic_backup_start_time : daily_time option;
      [@ocaml.doc
        "The preferred time to start the daily automatic backup, in the UTC time zone, for \
         example, [02:00]"]
  weekly_maintenance_start_time : weekly_time option;
      [@ocaml.doc
        "The preferred start time to perform weekly maintenance, formatted d:HH:MM in the UTC time \
         zone. Where d is the weekday number, from 1 through 7, with 1 = Monday and 7 = Sunday."]
}
[@@ocaml.doc
  "Updates the configuration for an existing Amazon FSx for Windows File Server file system. \
   Amazon FSx only overwrites existing properties with non-null values provided in the request."]

type nonrec update_file_system_response = {
  file_system : file_system option; [@ocaml.doc "A description of the file system that was updated."]
}
[@@ocaml.doc "The response object for the [UpdateFileSystem] operation."]

type nonrec lustre_log_create_configuration = {
  destination : general_ar_n option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) that specifies the destination of the logs.\n\n\
        \ The destination can be any Amazon CloudWatch Logs log group ARN, with the following \
         requirements:\n\n\
        \ \n\
         {ul {- The destination ARN that you provide must be in the same Amazon Web Services \
         partition, Amazon Web Services Region, and Amazon Web Services account as your Amazon FSx \
         file system.} {- The name of the Amazon CloudWatch Logs log group must begin with the \
         [/aws/fsx] prefix.} {- If you do not provide a destination, Amazon FSx will create and \
         use a log stream in the CloudWatch Logs [/aws/fsx/lustre] log group (for Amazon FSx for \
         Lustre) or [/aws/fsx/filecache] (for Amazon File Cache).} {- If \
         {!type-lustre_log_create_configuration.destination} is provided and the resource does not \
         exist, the request will fail with a {!type-bad_request} error.} {- If \
         {!type-lustre_log_create_configuration.level} is set to [DISABLED], you cannot specify a \
         destination in {!type-lustre_log_create_configuration.destination}.}}"]
  level : lustre_access_audit_log_level;
      [@ocaml.doc
        "Sets which data repository events are logged by Amazon FSx.\n\n\
        \ \n\
         {ul {- [WARN_ONLY] - only warning events are logged.} {- [ERROR_ONLY] - only error events \
         are logged.} {- [WARN_ERROR] - both warning events and error events are logged.} {- \
         [DISABLED] - logging of data repository events is turned off.}}"]
}
[@@ocaml.doc
  "The Lustre logging configuration used when creating or updating an Amazon FSx for Lustre file \
   system. An Amazon File Cache is created with Lustre logging enabled by default, with a setting \
   of [WARN_ERROR] for the logging events. which can't be changed.\n\n\
  \ Lustre logging writes the enabled logging events for your file system or cache to Amazon \
   CloudWatch Logs."]

type nonrec update_file_system_lustre_metadata_configuration = {
  mode : metadata_configuration_mode option;
      [@ocaml.doc
        "The metadata configuration mode for provisioning Metadata IOPS for an FSx for Lustre file \
         system using a [PERSISTENT_2] deployment type.\n\n\
        \ \n\
         {ul {- To increase the Metadata IOPS or to switch an SSD file system from AUTOMATIC, \
         specify [USER_PROVISIONED] as the value for this parameter. Then use the Iops parameter \
         to provide a Metadata IOPS value that is greater than or equal to the current number of \
         Metadata IOPS provisioned for the file system.} {- To switch from USER_PROVISIONED mode \
         on an SSD file system, specify [AUTOMATIC] as the value for this parameter, but do not \
         input a value for Iops.\n\n\
        \  \n\
         {ul {- If you request to switch from USER_PROVISIONED to AUTOMATIC mode and the current \
         Metadata IOPS value is greater than the automated default, FSx for Lustre rejects the \
         request because downscaling Metadata IOPS is not supported.} {- AUTOMATIC mode is not \
         supported on Intelligent-Tiering file systems. For Intelligent-Tiering file systems, use \
         USER_PROVISIONED mode.}}}}"]
  iops : metadata_iops option;
      [@ocaml.doc
        "(USER_PROVISIONED mode only) Specifies the number of Metadata IOPS to provision for your \
         file system.\n\n\
        \ \n\
         {ul {- For SSD file systems, valid values are [1500], [3000], [6000], [12000], and \
         multiples of [12000] up to a maximum of [192000].} {- For Intelligent-Tiering file \
         systems, valid values are [6000] and [12000].}}\n\
        \ The value you provide must be greater than or equal to the current number of Metadata \
         IOPS provisioned for the file system."]
}
[@@ocaml.doc
  "The Lustre metadata performance configuration update for an Amazon FSx for Lustre file system \
   using a [PERSISTENT_2] deployment type. You can request an increase in your file system's \
   Metadata IOPS and/or switch your file system's metadata configuration mode. For more \
   information, see {{: \
   https://docs.aws.amazon.com/fsx/latest/LustreGuide/managing-metadata-performance.html }Managing \
   metadata performance} in the {i Amazon FSx for Lustre User Guide}."]

type nonrec update_file_system_lustre_configuration = {
  data_read_cache_configuration : lustre_read_cache_configuration option;
      [@ocaml.doc
        "Specifies the optional provisioned SSD read cache on Amazon FSx for Lustre file systems \
         that use the Intelligent-Tiering storage class."]
  throughput_capacity : throughput_capacity_mbps option;
      [@ocaml.doc
        "The throughput of an Amazon FSx for Lustre file system using an Intelligent-Tiering \
         storage class, measured in megabytes per second (MBps). You can only increase your file \
         system's throughput. Valid values are 4000 MBps or multiples of 4000 MBps."]
  metadata_configuration : update_file_system_lustre_metadata_configuration option;
      [@ocaml.doc
        "The Lustre metadata performance configuration for an Amazon FSx for Lustre file system \
         using a [PERSISTENT_2] deployment type. When this configuration is enabled, the file \
         system supports increasing metadata performance."]
  per_unit_storage_throughput : per_unit_storage_throughput option;
      [@ocaml.doc
        "The throughput of an Amazon FSx for Lustre Persistent SSD-based file system, measured in \
         megabytes per second per tebibyte (MB/s/TiB). You can increase or decrease your file \
         system's throughput. Valid values depend on the deployment type of the file system, as \
         follows:\n\n\
        \ \n\
         {ul {- For [PERSISTENT_1] SSD-based deployment types, valid values are 50, 100, and 200 \
         MB/s/TiB.} {- For [PERSISTENT_2] SSD-based deployment types, valid values are 125, 250, \
         500, and 1000 MB/s/TiB.}}\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/LustreGuide/managing-throughput-capacity.html } \
         Managing throughput capacity}."]
  root_squash_configuration : lustre_root_squash_configuration option;
      [@ocaml.doc
        "The Lustre root squash configuration used when updating an Amazon FSx for Lustre file \
         system. When enabled, root squash restricts root-level access from clients that try to \
         access your file system as a root user."]
  log_configuration : lustre_log_create_configuration option;
      [@ocaml.doc
        "The Lustre logging configuration used when updating an Amazon FSx for Lustre file system. \
         When logging is enabled, Lustre logs error and warning events for data repositories \
         associated with your file system to Amazon CloudWatch Logs."]
  data_compression_type : data_compression_type option;
      [@ocaml.doc
        "Sets the data compression configuration for the file system. \
         {!type-update_file_system_lustre_configuration.data_compression_type} can have the \
         following values:\n\n\
        \ \n\
         {ul {- [NONE] - Data compression is turned off for the file system.} {- [LZ4] - Data \
         compression is turned on with the LZ4 algorithm.}}\n\
        \ If you don't use {!type-update_file_system_lustre_configuration.data_compression_type}, \
         the file system retains its current data compression configuration.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/LustreGuide/data-compression.html }Lustre data \
         compression}."]
  auto_import_policy : auto_import_policy_type option;
      [@ocaml.doc
        "(Optional) When you create your file system, your existing S3 objects appear as file and \
         directory listings. Use this property to choose how Amazon FSx keeps your file and \
         directory listing up to date as you add or modify objects in your linked S3 bucket. \
         {!type-update_file_system_lustre_configuration.auto_import_policy} can have the following \
         values:\n\n\
        \ \n\
         {ul {- [NONE] - (Default) AutoImport is off. Amazon FSx only updates file and directory \
         listings from the linked S3 bucket when the file system is created. FSx does not update \
         the file and directory listing for any new or changed objects after choosing this \
         option.} {- [NEW] - AutoImport is on. Amazon FSx automatically imports directory listings \
         of any new objects added to the linked S3 bucket that do not currently exist in the FSx \
         file system.} {- [NEW_CHANGED] - AutoImport is on. Amazon FSx automatically imports file \
         and directory listings of any new objects added to the S3 bucket and any existing objects \
         that are changed in the S3 bucket after you choose this option.} {- [NEW_CHANGED_DELETED] \
         - AutoImport is on. Amazon FSx automatically imports file and directory listings of any \
         new objects added to the S3 bucket, any existing objects that are changed in the S3 \
         bucket, and any objects that were deleted in the S3 bucket.}}\n\
        \ This parameter is not supported for file systems with a data repository association."]
  automatic_backup_retention_days : automatic_backup_retention_days option;
      [@ocaml.doc
        "The number of days to retain automatic backups. Setting this property to [0] disables \
         automatic backups. You can retain automatic backups for a maximum of 90 days. The default \
         is [0]."]
  daily_automatic_backup_start_time : daily_time option; [@ocaml.doc ""]
  weekly_maintenance_start_time : weekly_time option;
      [@ocaml.doc
        "(Optional) The preferred start time to perform weekly maintenance, formatted d:HH:MM in \
         the UTC time zone. d is the weekday number, from 1 through 7, beginning with Monday and \
         ending with Sunday."]
}
[@@ocaml.doc
  "The configuration object for Amazon FSx for Lustre file systems used in the [UpdateFileSystem] \
   operation."]

type nonrec update_file_system_ontap_configuration = {
  endpoint_ipv6_address_range : ipv6_address_range option;
      [@ocaml.doc
        "(Multi-AZ only) Specifies the IPv6 address range in which the endpoints to access your \
         file system will be created. By default in the Amazon FSx API and Amazon FSx console, \
         Amazon FSx selects an available /118 IP address range for you from one of the VPC's CIDR \
         ranges. You can have overlapping endpoint IP addresses for file systems deployed in the \
         same VPC/route tables, as long as they don't overlap with any subnet."]
  ha_pairs : ha_pairs option;
      [@ocaml.doc
        "Use to update the number of high-availability (HA) pairs for a second-generation \
         single-AZ file system. If you increase the number of HA pairs for your file system, you \
         must specify proportional increases for {!type-storage_capacity}, {!type-iops}, and \
         {!type-update_file_system_ontap_configuration.throughput_capacity}. For more information, \
         see {{: \
         https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/administering-file-systems.html#HA-pairs \
         }High-availability (HA) pairs} in the FSx for ONTAP user guide. Block storage protocol \
         support (iSCSI and NVMe over TCP) is disabled on file systems with more than 6 HA pairs. \
         For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/supported-fsx-clients.html#using-block-storage \
         }Using block storage protocols}."]
  throughput_capacity_per_ha_pair : throughput_capacity_per_ha_pair option;
      [@ocaml.doc
        "Use to choose the throughput capacity per HA pair, rather than the total throughput for \
         the file system. \n\n\
        \ This field and {!type-update_file_system_ontap_configuration.throughput_capacity} cannot \
         be defined in the same API call, but one is required.\n\n\
        \ This field and {!type-update_file_system_ontap_configuration.throughput_capacity} are \
         the same for file systems with one HA pair.\n\n\
        \ \n\
         {ul {- For [SINGLE_AZ_1] and [MULTI_AZ_1] file systems, valid values are 128, 256, 512, \
         1024, 2048, or 4096 MBps.} {- For [SINGLE_AZ_2], valid values are 1536, 3072, or 6144 \
         MBps.} {- For [MULTI_AZ_2], valid values are 384, 768, 1536, 3072, or 6144 MBps.}}\n\
        \ Amazon FSx responds with an HTTP status code 400 (Bad Request) for the following \
         conditions:\n\n\
        \ \n\
         {ul {- The value of {!type-update_file_system_ontap_configuration.throughput_capacity} \
         and {!type-update_file_system_ontap_configuration.throughput_capacity_per_ha_pair} are \
         not the same value for file systems with one HA pair.} {- The value of deployment type is \
         [SINGLE_AZ_2] and {!type-update_file_system_ontap_configuration.throughput_capacity} / \
         {!type-update_file_system_ontap_configuration.throughput_capacity_per_ha_pair} is not a \
         valid HA pair (a value between 1 and 12).} {- The value of \
         {!type-update_file_system_ontap_configuration.throughput_capacity_per_ha_pair} is not a \
         valid value.}}"]
  remove_route_table_ids : route_table_ids option;
      [@ocaml.doc
        "(Multi-AZ only) A list of IDs of existing virtual private cloud (VPC) route tables to \
         disassociate (remove) from your Amazon FSx for NetApp ONTAP file system. You can use the \
         API operation to retrieve the list of VPC route table IDs for a file system."]
  add_route_table_ids : route_table_ids option;
      [@ocaml.doc
        "(Multi-AZ only) A list of IDs of new virtual private cloud (VPC) route tables to \
         associate (add) with your Amazon FSx for NetApp ONTAP file system."]
  throughput_capacity : megabytes_per_second option;
      [@ocaml.doc
        "Enter a new value to change the amount of throughput capacity for the file system in \
         megabytes per second (MBps). For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/managing-throughput-capacity.html \
         }Managing throughput capacity} in the FSx for ONTAP User Guide.\n\n\
        \ Amazon FSx responds with an HTTP status code 400 (Bad Request) for the following \
         conditions:\n\n\
        \ \n\
         {ul {- The value of {!type-update_file_system_ontap_configuration.throughput_capacity} \
         and {!type-update_file_system_ontap_configuration.throughput_capacity_per_ha_pair} are \
         not the same value.} {- The value of \
         {!type-update_file_system_ontap_configuration.throughput_capacity} when divided by the \
         value of {!type-update_file_system_ontap_configuration.ha_pairs} is outside of the valid \
         range for {!type-update_file_system_ontap_configuration.throughput_capacity}.}}"]
  disk_iops_configuration : disk_iops_configuration option;
      [@ocaml.doc
        "The SSD IOPS (input output operations per second) configuration for an Amazon FSx for \
         NetApp ONTAP file system. The default is 3 IOPS per GB of storage capacity, but you can \
         provision additional IOPS per GB of storage. The configuration consists of an IOPS mode \
         ([AUTOMATIC] or [USER_PROVISIONED]), and in the case of [USER_PROVISIONED] IOPS, the \
         total number of SSD IOPS provisioned. For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/storage-capacity-and-IOPS.html }File \
         system storage capacity and IOPS}."]
  weekly_maintenance_start_time : weekly_time option; [@ocaml.doc ""]
  fsx_admin_password : admin_password option;
      [@ocaml.doc
        "Update the password for the [fsxadmin] user by entering a new password. You use the \
         [fsxadmin] user to access the NetApp ONTAP CLI and REST API to manage your file system \
         resources. For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/managing-resources-ontap-apps.html \
         }Managing resources using NetApp Application}."]
  daily_automatic_backup_start_time : daily_time option; [@ocaml.doc ""]
  automatic_backup_retention_days : automatic_backup_retention_days option; [@ocaml.doc ""]
}
[@@ocaml.doc "The configuration updates for an Amazon FSx for NetApp ONTAP file system."]

type nonrec update_file_system_open_zfs_configuration = {
  endpoint_ipv6_address_range : ipv6_address_range option;
      [@ocaml.doc
        "(Multi-AZ only) Specifies the IPv6 address range in which the endpoints to access your \
         file system will be created. By default in the Amazon FSx API and Amazon FSx console, \
         Amazon FSx selects an available /118 IP address range for you from one of the VPC's CIDR \
         ranges. You can have overlapping endpoint IP addresses for file systems deployed in the \
         same VPC/route tables, as long as they don't overlap with any subnet."]
  read_cache_configuration : open_zfs_read_cache_configuration option;
      [@ocaml.doc
        "The configuration for the optional provisioned SSD read cache on file systems that use \
         the Intelligent-Tiering storage class."]
  remove_route_table_ids : route_table_ids option;
      [@ocaml.doc
        "(Multi-AZ only) A list of IDs of existing virtual private cloud (VPC) route tables to \
         disassociate (remove) from your Amazon FSx for OpenZFS file system. You can use the API \
         operation to retrieve the list of VPC route table IDs for a file system."]
  add_route_table_ids : route_table_ids option;
      [@ocaml.doc
        "(Multi-AZ only) A list of IDs of new virtual private cloud (VPC) route tables to \
         associate (add) with your Amazon FSx for OpenZFS file system."]
  disk_iops_configuration : disk_iops_configuration option; [@ocaml.doc ""]
  weekly_maintenance_start_time : weekly_time option; [@ocaml.doc ""]
  throughput_capacity : megabytes_per_second option;
      [@ocaml.doc
        "The throughput of an Amazon FSx for OpenZFS file system, measured in megabytes per \
         second\226\128\168 (MB/s). Valid values depend on the DeploymentType you choose, as \
         follows:\n\n\
        \ \n\
         {ul {- For [MULTI_AZ_1] and [SINGLE_AZ_2], valid values are 160, 320, 640, 1280, 2560, \
         3840, 5120, 7680, or 10240 MB/s.} {- For [SINGLE_AZ_1], valid values are 64, 128, 256, \
         512, 1024, 2048, 3072, or 4096 MB/s.}}"]
  daily_automatic_backup_start_time : daily_time option; [@ocaml.doc ""]
  copy_tags_to_volumes : flag option;
      [@ocaml.doc
        "A Boolean value indicating whether tags for the volume should be copied to snapshots. \
         This value defaults to [false]. If it's set to [true], all tags for the volume are copied \
         to snapshots where the user doesn't specify tags. If this value is [true] and you specify \
         one or more tags, only the specified tags are copied to snapshots. If you specify one or \
         more tags when creating the snapshot, no tags are copied from the volume, regardless of \
         this value."]
  copy_tags_to_backups : flag option;
      [@ocaml.doc
        "A Boolean value indicating whether tags for the file system should be copied to backups. \
         This value defaults to [false]. If it's set to [true], all tags for the file system are \
         copied to all automatic and user-initiated backups where the user doesn't specify tags. \
         If this value is [true] and you specify one or more tags, only the specified tags are \
         copied to backups. If you specify one or more tags when creating a user-initiated backup, \
         no tags are copied from the file system, regardless of this value."]
  automatic_backup_retention_days : automatic_backup_retention_days option; [@ocaml.doc ""]
}
[@@ocaml.doc "The configuration updates for an Amazon FSx for OpenZFS file system."]

type nonrec update_file_system_request = {
  network_type : network_type option;
      [@ocaml.doc "Changes the network type of an FSx for OpenZFS file system."]
  file_system_type_version : file_system_type_version option;
      [@ocaml.doc
        "The Lustre version you are updating an FSx for Lustre file system to. Valid values are \
         [2.12] and [2.15]. The value you choose must be newer than the file system's current \
         Lustre version."]
  storage_type : storage_type option; [@ocaml.doc ""]
  open_zfs_configuration : update_file_system_open_zfs_configuration option;
      [@ocaml.doc "The configuration updates for an FSx for OpenZFS file system."]
  ontap_configuration : update_file_system_ontap_configuration option; [@ocaml.doc ""]
  lustre_configuration : update_file_system_lustre_configuration option; [@ocaml.doc ""]
  windows_configuration : update_file_system_windows_configuration option;
      [@ocaml.doc
        "The configuration updates for an Amazon FSx for Windows File Server file system."]
  storage_capacity : storage_capacity option;
      [@ocaml.doc
        "Use this parameter to increase the storage capacity of an FSx for Windows File Server, \
         FSx for Lustre, FSx for OpenZFS, or FSx for ONTAP file system. For second-generation FSx \
         for ONTAP file systems, you can also decrease the storage capacity. Specifies the storage \
         capacity target value, in GiB, for the file system that you're updating. \n\n\
        \  You can't make a storage capacity increase request if there is an existing storage \
         capacity increase request in progress.\n\n\
        \  For Lustre file systems, the storage capacity target value can be the following:\n\n\
        \ \n\
         {ul {- For [SCRATCH_2], [PERSISTENT_1], and [PERSISTENT_2 SSD] deployment types, valid \
         values are in multiples of 2400 GiB. The value must be greater than the current storage \
         capacity.} {- For [PERSISTENT HDD] file systems, valid values are multiples of 6000 GiB \
         for 12-MBps throughput per TiB file systems and multiples of 1800 GiB for 40-MBps \
         throughput per TiB file systems. The values must be greater than the current storage \
         capacity.} {- For [SCRATCH_1] file systems, you can't increase the storage capacity.}}\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/LustreGuide/managing-storage-capacity.html \
         }Managing storage and throughput capacity} in the {i FSx for Lustre User Guide}.\n\n\
        \ For FSx for OpenZFS file systems, the storage capacity target value must be at least 10 \
         percent greater than the current storage capacity value. For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/OpenZFSGuide/managing-storage-capacity.html \
         }Managing storage capacity} in the {i FSx for OpenZFS User Guide}.\n\n\
        \ For Windows file systems, the storage capacity target value must be at least 10 percent \
         greater than the current storage capacity value. To increase storage capacity, the file \
         system must have at least 16 MBps of throughput capacity. For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/WindowsGuide/managing-storage-capacity.html \
         }Managing storage capacity} in the {i Amazon FSxfor Windows File Server User Guide}.\n\n\
        \ For ONTAP file systems, when increasing storage capacity, the storage capacity target \
         value must be at least 10 percent greater than the current storage capacity value. When \
         decreasing storage capacity on second-generation file systems, the target value must be \
         at least 9 percent smaller than the current SSD storage capacity. For more information, \
         see {{: https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/storage-capacity-and-IOPS.html \
         }File system storage capacity and IOPS} in the Amazon FSx for NetApp ONTAP User Guide."]
  client_request_token : client_request_token option;
      [@ocaml.doc
        "A string of up to 63 ASCII characters that Amazon FSx uses to ensure idempotent updates. \
         This string is automatically filled on your behalf when you use the Command Line \
         Interface (CLI) or an Amazon Web Services SDK."]
  file_system_id : file_system_id; [@ocaml.doc "The ID of the file system that you are updating."]
}
[@@ocaml.doc "The request object for the [UpdateFileSystem] operation."]

type nonrec service_limit =
  | FILE_CACHE_COUNT [@ocaml.doc ""]
  | TOTAL_SSD_IOPS [@ocaml.doc ""]
  | VOLUMES_PER_FILE_SYSTEM [@ocaml.doc ""]
  | STORAGE_VIRTUAL_MACHINES_PER_FILE_SYSTEM [@ocaml.doc ""]
  | TOTAL_IN_PROGRESS_COPY_BACKUPS [@ocaml.doc ""]
  | TOTAL_USER_TAGS [@ocaml.doc ""]
  | TOTAL_USER_INITIATED_BACKUPS [@ocaml.doc ""]
  | TOTAL_STORAGE [@ocaml.doc ""]
  | TOTAL_THROUGHPUT_CAPACITY [@ocaml.doc ""]
  | FILE_SYSTEM_COUNT [@ocaml.doc ""]
[@@ocaml.doc
  "The types of limits on your service utilization. Limits include file system count, total \
   throughput capacity, total storage, and total user-initiated backups. These limits apply for a \
   specific account in a specific Amazon Web Services Region. You can increase some of them by \
   contacting Amazon Web Services Support."]

type nonrec service_limit_exceeded = {
  message : error_message option; [@ocaml.doc ""]
  limit : service_limit; [@ocaml.doc "Enumeration of the service limit that was exceeded."]
}
[@@ocaml.doc
  "An error indicating that a particular service limit was exceeded. You can increase some service \
   limits by contacting Amazon Web Services Support."]

type nonrec missing_file_system_configuration = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc "A file system configuration is required for this operation."]

type nonrec security_group_id = string [@@ocaml.doc ""]

type nonrec invalid_network_settings = {
  invalid_route_table_id : route_table_id option;
      [@ocaml.doc "The route table ID is either invalid or not part of the VPC specified."]
  invalid_security_group_id : security_group_id option;
      [@ocaml.doc "The security group ID is either invalid or not part of the VPC specified."]
  invalid_subnet_id : subnet_id option;
      [@ocaml.doc "The subnet ID that is either invalid or not part of the VPC specified."]
  message : error_message option;
      [@ocaml.doc "Error message explaining what's wrong with network settings."]
}
[@@ocaml.doc "One or more network settings specified in the request are invalid."]

type nonrec file_system_not_found = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc "No Amazon FSx file systems were found based upon supplied parameters."]

type nonrec file_cache_id = string [@@ocaml.doc ""]

type nonrec file_cache_type = LUSTRE [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec file_cache_lifecycle =
  | FAILED [@ocaml.doc ""]
  | UPDATING [@ocaml.doc ""]
  | DELETING [@ocaml.doc ""]
  | CREATING [@ocaml.doc ""]
  | AVAILABLE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec file_cache_failure_details = {
  message : error_message option; [@ocaml.doc "A message describing any failures that occurred."]
}
[@@ocaml.doc "A structure providing details of any failures that occurred."]

type nonrec file_cache_lustre_deployment_type = CACHE_1 [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec metadata_storage_capacity = int [@@ocaml.doc ""]

type nonrec file_cache_lustre_metadata_configuration = {
  storage_capacity : metadata_storage_capacity;
      [@ocaml.doc
        "The storage capacity of the Lustre MDT (Metadata Target) storage volume in gibibytes \
         (GiB). The only supported value is [2400] GiB."]
}
[@@ocaml.doc
  "The configuration for a Lustre MDT (Metadata Target) storage volume. The metadata on Amazon \
   File Cache is managed by a Lustre Metadata Server (MDS) while the actual metadata is persisted \
   on an MDT."]

type nonrec file_cache_lustre_configuration = {
  log_configuration : lustre_log_configuration option;
      [@ocaml.doc
        "The configuration for Lustre logging used to write the enabled logging events for your \
         Amazon File Cache resource to Amazon CloudWatch Logs."]
  metadata_configuration : file_cache_lustre_metadata_configuration option;
      [@ocaml.doc "The configuration for a Lustre MDT (Metadata Target) storage volume."]
  weekly_maintenance_start_time : weekly_time option; [@ocaml.doc ""]
  mount_name : lustre_file_system_mount_name option;
      [@ocaml.doc
        "You use the {!type-file_cache_lustre_configuration.mount_name} value when mounting the \
         cache. If you pass a cache ID to the [DescribeFileCaches] operation, it returns the the \
         {!type-file_cache_lustre_configuration.mount_name} value as part of the cache's \
         description."]
  deployment_type : file_cache_lustre_deployment_type option;
      [@ocaml.doc "The deployment type of the Amazon File Cache resource, which must be [CACHE_1]."]
  per_unit_storage_throughput : per_unit_storage_throughput option;
      [@ocaml.doc
        "Per unit storage throughput represents the megabytes per second of read or write \
         throughput per 1 tebibyte of storage provisioned. Cache throughput capacity is equal to \
         Storage capacity (TiB) * PerUnitStorageThroughput (MB/s/TiB). The only supported value is \
         [1000]."]
}
[@@ocaml.doc "The configuration for the Amazon File Cache resource."]

type nonrec data_repository_association_id = string [@@ocaml.doc ""]

type nonrec data_repository_association_ids = data_repository_association_id list [@@ocaml.doc ""]

type nonrec file_cache = {
  data_repository_association_ids : data_repository_association_ids option;
      [@ocaml.doc
        "A list of IDs of data repository associations that are associated with this cache."]
  lustre_configuration : file_cache_lustre_configuration option;
      [@ocaml.doc "The configuration for the Amazon File Cache resource."]
  resource_ar_n : resource_ar_n option; [@ocaml.doc ""]
  kms_key_id : kms_key_id option;
      [@ocaml.doc
        "Specifies the ID of the Key Management Service (KMS) key to use for encrypting data on an \
         Amazon File Cache. If a {!type-file_cache.kms_key_id} isn't specified, the Amazon \
         FSx-managed KMS key for your account is used. For more information, see {{: \
         https://docs.aws.amazon.com/kms/latest/APIReference/API_Encrypt.html }Encrypt} in the {i \
         Key Management Service API Reference}."]
  dns_name : dns_name option; [@ocaml.doc "The Domain Name System (DNS) name for the cache."]
  network_interface_ids : network_interface_ids option; [@ocaml.doc ""]
  subnet_ids : subnet_ids option; [@ocaml.doc ""]
  vpc_id : vpc_id option; [@ocaml.doc ""]
  storage_capacity : storage_capacity option;
      [@ocaml.doc "The storage capacity of the cache in gibibytes (GiB)."]
  failure_details : file_cache_failure_details option;
      [@ocaml.doc "A structure providing details of any failures that occurred."]
  lifecycle : file_cache_lifecycle option;
      [@ocaml.doc
        "The lifecycle status of the cache. The following are the possible values and what they \
         mean:\n\n\
        \ \n\
         {ul {- [AVAILABLE] - The cache is in a healthy state, and is reachable and available for \
         use.} {- [CREATING] - The new cache is being created.} {- [DELETING] - An existing cache \
         is being deleted.} {- [UPDATING] - The cache is undergoing a customer-initiated update.} \
         {- [FAILED] - An existing cache has experienced an unrecoverable failure. When creating a \
         new cache, the cache was unable to be created.}}"]
  file_cache_type_version : file_system_type_version option;
      [@ocaml.doc "The Lustre version of the cache, which must be [2.12]."]
  file_cache_type : file_cache_type option;
      [@ocaml.doc "The type of cache, which must be [LUSTRE]."]
  file_cache_id : file_cache_id option; [@ocaml.doc "The system-generated, unique ID of the cache."]
  creation_time : creation_time option; [@ocaml.doc ""]
  owner_id : aws_account_id option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "A description of a specific Amazon File Cache resource, which is a response object from the \
   [DescribeFileCaches] operation."]

type nonrec update_file_cache_response = {
  file_cache : file_cache option; [@ocaml.doc "A description of the cache that was updated."]
}
[@@ocaml.doc ""]

type nonrec update_file_cache_lustre_configuration = {
  weekly_maintenance_start_time : weekly_time option; [@ocaml.doc ""]
}
[@@ocaml.doc "The configuration update for an Amazon File Cache resource."]

type nonrec update_file_cache_request = {
  lustre_configuration : update_file_cache_lustre_configuration option;
      [@ocaml.doc "The configuration updates for an Amazon File Cache resource."]
  client_request_token : client_request_token option; [@ocaml.doc ""]
  file_cache_id : file_cache_id; [@ocaml.doc "The ID of the cache that you are updating."]
}
[@@ocaml.doc ""]

type nonrec missing_file_cache_configuration = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc "A cache configuration is required for this operation."]

type nonrec file_cache_not_found = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc "No caches were found based upon supplied parameters."]

type nonrec namespace = string [@@ocaml.doc ""]

type nonrec batch_import_meta_data_on_create = bool [@@ocaml.doc ""]

type nonrec event_type = DELETED [@ocaml.doc ""] | CHANGED [@ocaml.doc ""] | NEW [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec event_types = event_type list [@@ocaml.doc ""]

type nonrec auto_import_policy = {
  events : event_types option;
      [@ocaml.doc
        "The {!type-auto_import_policy} can have the following event values:\n\n\
        \ \n\
         {ul {- [NEW] - Amazon FSx automatically imports metadata of files added to the linked S3 \
         bucket that do not currently exist in the FSx file system.} {- [CHANGED] - Amazon FSx \
         automatically updates file metadata and invalidates existing file content on the file \
         system as files change in the data repository.} {- [DELETED] - Amazon FSx automatically \
         deletes files on the file system as corresponding files are deleted in the data \
         repository.}}\n\
        \ You can define any combination of event types for your {!type-auto_import_policy}."]
}
[@@ocaml.doc
  "Describes the data repository association's automatic import policy. The AutoImportPolicy \
   defines how Amazon FSx keeps your file metadata and directory listings up to date by importing \
   changes to your Amazon FSx for Lustre file system as you modify objects in a linked S3 bucket.\n\n\
  \ The {!type-auto_import_policy} is only supported on Amazon FSx for Lustre file systems with a \
   data repository association."]

type nonrec auto_export_policy = {
  events : event_types option;
      [@ocaml.doc
        "The {!type-auto_export_policy} can have the following event values:\n\n\
        \ \n\
         {ul {- [NEW] - New files and directories are automatically exported to the data \
         repository as they are added to the file system.} {- [CHANGED] - Changes to files and \
         directories on the file system are automatically exported to the data repository.} {- \
         [DELETED] - Files and directories are automatically deleted on the data repository when \
         they are deleted on the file system.}}\n\
        \ You can define any combination of event types for your {!type-auto_export_policy}."]
}
[@@ocaml.doc
  "Describes a data repository association's automatic export policy. The \
   {!type-auto_export_policy} defines the types of updated objects on the file system that will be \
   automatically exported to the data repository. As you create, modify, or delete files, Amazon \
   FSx for Lustre automatically exports the defined changes asynchronously once your application \
   finishes modifying the file.\n\n\
  \ The {!type-auto_export_policy} is only supported on Amazon FSx for Lustre file systems with a \
   data repository association."]

type nonrec s3_data_repository_configuration = {
  auto_export_policy : auto_export_policy option;
      [@ocaml.doc
        "Specifies the type of updated objects (new, changed, deleted) that will be automatically \
         exported from your file system to the linked S3 bucket."]
  auto_import_policy : auto_import_policy option;
      [@ocaml.doc
        "Specifies the type of updated objects (new, changed, deleted) that will be automatically \
         imported from the linked S3 bucket to your file system."]
}
[@@ocaml.doc
  "The configuration for an Amazon S3 data repository linked to an Amazon FSx for Lustre file \
   system with a data repository association. The configuration consists of an \
   {!type-s3_data_repository_configuration.auto_import_policy} that defines which file events on \
   the data repository are automatically imported to the file system and an \
   {!type-s3_data_repository_configuration.auto_export_policy} that defines which file events on \
   the file system are automatically exported to the data repository. File events are when files \
   or directories are added, changed, or deleted on the file system or the data repository.\n\n\
  \  Data repository associations on Amazon File Cache don't use \
   {!type-s3_data_repository_configuration} because they don't support automatic import or \
   automatic export."]

type nonrec sub_directories_paths = namespace list [@@ocaml.doc ""]

type nonrec nfs_version = NFS3 [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec repository_dns_ips = ip_address list [@@ocaml.doc ""]

type nonrec nfs_data_repository_configuration = {
  auto_export_policy : auto_export_policy option;
      [@ocaml.doc "This parameter is not supported for Amazon File Cache."]
  dns_ips : repository_dns_ips option;
      [@ocaml.doc
        "A list of up to 2 IP addresses of DNS servers used to resolve the NFS file system domain \
         name. The provided IP addresses can either be the IP addresses of a DNS forwarder or \
         resolver that the customer manages and runs inside the customer VPC, or the IP addresses \
         of the on-premises DNS servers."]
  version : nfs_version;
      [@ocaml.doc
        "The version of the NFS (Network File System) protocol of the NFS data repository. \
         Currently, the only supported value is [NFS3], which indicates that the data repository \
         must support the NFSv3 protocol."]
}
[@@ocaml.doc
  "The configuration for a data repository association that links an Amazon File Cache resource to \
   an NFS data repository."]

type nonrec data_repository_association = {
  nf_s : nfs_data_repository_configuration option;
      [@ocaml.doc
        "The configuration for an NFS data repository linked to an Amazon File Cache resource with \
         a data repository association."]
  data_repository_subdirectories : sub_directories_paths option;
      [@ocaml.doc
        "For Amazon File Cache, a list of NFS Exports that will be linked with an NFS data \
         repository association. All the subdirectories must be on a single NFS file system. The \
         Export paths are in the format [/exportpath1]. To use this parameter, you must configure \
         {!type-data_repository_association.data_repository_path} as the domain name of the NFS \
         file system. The NFS file system domain name in effect is the root of the subdirectories. \
         Note that {!type-data_repository_association.data_repository_subdirectories} is not \
         supported for S3 data repositories."]
  file_cache_path : namespace option;
      [@ocaml.doc
        "A path on the Amazon File Cache that points to a high-level directory (such as [/ns1/]) \
         or subdirectory (such as [/ns1/subdir/]) that will be mapped 1-1 with \
         {!type-data_repository_association.data_repository_path}. The leading forward slash in \
         the path is required. Two data repository associations cannot have overlapping cache \
         paths. For example, if a data repository is associated with cache path [/ns1/], then you \
         cannot link another data repository with cache path [/ns1/ns2].\n\n\
        \ This path specifies the directory in your cache where files will be exported from. This \
         cache directory can be linked to only one data repository (S3 or NFS) and no other data \
         repository can be linked to the directory.\n\n\
        \  The cache path can only be set to root (/) on an NFS DRA when \
         {!type-data_repository_association.data_repository_subdirectories} is specified. If you \
         specify root (/) as the cache path, you can create only one DRA on the cache.\n\n\
        \ The cache path cannot be set to root (/) for an S3 DRA."]
  file_cache_id : file_cache_id option;
      [@ocaml.doc "The globally unique ID of the Amazon File Cache resource."]
  creation_time : creation_time option; [@ocaml.doc ""]
  tags : tags option; [@ocaml.doc ""]
  s3 : s3_data_repository_configuration option;
      [@ocaml.doc
        "The configuration for an Amazon S3 data repository linked to an Amazon FSx for Lustre \
         file system with a data repository association."]
  imported_file_chunk_size : megabytes option;
      [@ocaml.doc
        "For files imported from a data repository, this value determines the stripe count and \
         maximum amount of data per file (in MiB) stored on a single physical disk. The maximum \
         number of disks that a single file can be striped across is limited by the total number \
         of disks that make up the file system or cache.\n\n\
        \ The default chunk size is 1,024 MiB (1 GiB) and can go as high as 512,000 MiB (500 GiB). \
         Amazon S3 objects have a maximum size of 5 TB."]
  batch_import_meta_data_on_create : batch_import_meta_data_on_create option;
      [@ocaml.doc
        "A boolean flag indicating whether an import data repository task to import metadata \
         should run after the data repository association is created. The task runs if this flag \
         is set to [true].\n\n\
        \   {!type-data_repository_association.batch_import_meta_data_on_create} is not supported \
         for data repositories linked to an Amazon File Cache resource."]
  data_repository_path : archive_path option;
      [@ocaml.doc
        "The path to the data repository that will be linked to the cache or file system.\n\n\
        \ \n\
         {ul {- For Amazon File Cache, the path can be an NFS data repository that will be linked \
         to the cache. The path can be in one of two formats:\n\n\
        \ \n\
         {ul {- If you are not using the \
         {!type-data_repository_association.data_repository_subdirectories} parameter, the path is \
         to an NFS Export directory (or one of its subdirectories) in the format \
         [nsf://nfs-domain-name/exportpath]. You can therefore link a single NFS Export to a \
         single data repository association.} {- If you are using the \
         {!type-data_repository_association.data_repository_subdirectories} parameter, the path is \
         the domain name of the NFS file system in the format [nfs://filer-domain-name], which \
         indicates the root of the subdirectories specified with the \
         {!type-data_repository_association.data_repository_subdirectories} parameter.}}} {- For \
         Amazon File Cache, the path can be an S3 bucket or prefix in the format \
         [s3://bucket-name/prefix/] (where [prefix] is optional).} {- For Amazon FSx for Lustre, \
         the path can be an S3 bucket or prefix in the format [s3://bucket-name/prefix/] (where \
         [prefix] is optional).}}"]
  file_system_path : namespace option;
      [@ocaml.doc
        "A path on the Amazon FSx for Lustre file system that points to a high-level directory \
         (such as [/ns1/]) or subdirectory (such as [/ns1/subdir/]) that will be mapped 1-1 with \
         {!type-data_repository_association.data_repository_path}. The leading forward slash in \
         the name is required. Two data repository associations cannot have overlapping file \
         system paths. For example, if a data repository is associated with file system path \
         [/ns1/], then you cannot link another data repository with file system path [/ns1/ns2].\n\n\
        \ This path specifies where in your file system files will be exported from or imported \
         to. This file system directory can be linked to only one Amazon S3 bucket, and no other \
         S3 bucket can be linked to the directory.\n\n\
        \  If you specify only a forward slash ([/]) as the file system path, you can link only \
         one data repository to the file system. You can only specify \"/\" as the file system \
         path for the first data repository associated with a file system."]
  failure_details : data_repository_failure_details option; [@ocaml.doc ""]
  lifecycle : data_repository_lifecycle option;
      [@ocaml.doc
        "Describes the state of a data repository association. The lifecycle can have the \
         following values:\n\n\
        \ \n\
         {ul {- [CREATING] - The data repository association between the file system or cache and \
         the data repository is being created. The data repository is unavailable.} {- [AVAILABLE] \
         - The data repository association is available for use.} {- [MISCONFIGURED] - The data \
         repository association is misconfigured. Until the configuration is corrected, automatic \
         import and automatic export will not work (only for Amazon FSx for Lustre).} {- \
         [UPDATING] - The data repository association is undergoing a customer initiated update \
         that might affect its availability.} {- [DELETING] - The data repository association is \
         undergoing a customer initiated deletion.} {- [FAILED] - The data repository association \
         is in a terminal state that cannot be recovered.}}"]
  file_system_id : file_system_id option; [@ocaml.doc ""]
  resource_ar_n : resource_ar_n option; [@ocaml.doc ""]
  association_id : data_repository_association_id option;
      [@ocaml.doc "The system-generated, unique ID of the data repository association."]
}
[@@ocaml.doc
  "The configuration of a data repository association that links an Amazon FSx for Lustre file \
   system to an Amazon S3 bucket or an Amazon File Cache resource to an Amazon S3 bucket or an NFS \
   file system. The data repository association configuration object is returned in the response \
   of the following operations:\n\n\
  \ \n\
   {ul {- [CreateDataRepositoryAssociation]} {- [UpdateDataRepositoryAssociation]} {- \
   [DescribeDataRepositoryAssociations]}}\n\
  \ Data repository associations are supported on Amazon File Cache resources and all FSx for \
   Lustre 2.12 and 2.15 file systems, excluding Intelligent-Tiering and [scratch_1] file systems."]

type nonrec update_data_repository_association_response = {
  association : data_repository_association option;
      [@ocaml.doc "The response object returned after the data repository association is updated."]
}
[@@ocaml.doc ""]

type nonrec update_data_repository_association_request = {
  s3 : s3_data_repository_configuration option;
      [@ocaml.doc
        "The configuration for an Amazon S3 data repository linked to an Amazon FSx Lustre file \
         system with a data repository association. The configuration defines which file events \
         (new, changed, or deleted files or directories) are automatically imported from the \
         linked data repository to the file system or automatically exported from the file system \
         to the data repository."]
  imported_file_chunk_size : megabytes option;
      [@ocaml.doc
        "For files imported from a data repository, this value determines the stripe count and \
         maximum amount of data per file (in MiB) stored on a single physical disk. The maximum \
         number of disks that a single file can be striped across is limited by the total number \
         of disks that make up the file system.\n\n\
        \ The default chunk size is 1,024 MiB (1 GiB) and can go as high as 512,000 MiB (500 GiB). \
         Amazon S3 objects have a maximum size of 5 TB."]
  client_request_token : client_request_token option; [@ocaml.doc ""]
  association_id : data_repository_association_id;
      [@ocaml.doc "The ID of the data repository association that you are updating."]
}
[@@ocaml.doc ""]

type nonrec data_repository_association_not_found = {
  message : error_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "No data repository associations were found based upon the supplied parameters."]

type nonrec untag_resource_response = unit [@@ocaml.doc ""]

type nonrec tag_keys = tag_key list [@@ocaml.doc ""]

type nonrec untag_resource_request = {
  tag_keys : tag_keys;
      [@ocaml.doc
        "A list of keys of tags on the resource to untag. In case the tag key doesn't exist, the \
         call will still succeed to be idempotent."]
  resource_ar_n : resource_ar_n; [@ocaml.doc "The ARN of the Amazon FSx resource to untag."]
}
[@@ocaml.doc "The request object for [UntagResource] action."]

type nonrec resource_not_found = {
  message : error_message option; [@ocaml.doc ""]
  resource_ar_n : resource_ar_n; [@ocaml.doc "The resource ARN of the resource that can't be found."]
}
[@@ocaml.doc "The resource specified by the Amazon Resource Name (ARN) can't be found."]

type nonrec resource_does_not_support_tagging = {
  message : error_message option; [@ocaml.doc ""]
  resource_ar_n : resource_ar_n;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the resource that doesn't support tagging."]
}
[@@ocaml.doc "The resource specified does not support tagging."]

type nonrec not_service_resource_error = {
  message : error_message option; [@ocaml.doc ""]
  resource_ar_n : resource_ar_n;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the non-Amazon FSx resource."]
}
[@@ocaml.doc
  "The resource specified for the tagging operation is not a resource type owned by Amazon FSx. \
   Use the API of the relevant service to perform the operation."]

type nonrec unit_ = DAYS [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec total_count = Smaws_Lib.CoreTypes.Int64.t [@@ocaml.doc ""]

type nonrec error_code = string [@@ocaml.doc ""]

type nonrec too_many_access_points = {
  message : error_message option; [@ocaml.doc ""]
  error_code : error_code option;
      [@ocaml.doc
        "An error code indicating that you have reached the maximum number of S3 access points \
         attachments allowed for your account in this Amazon Web Services Region, or for the file \
         system."]
}
[@@ocaml.doc
  "You have reached the maximum number of S3 access points attachments allowed for your account in \
   this Amazon Web Services Region, or for the file system. For more information, or to request an \
   increase, see {{: https://docs.aws.amazon.com/fsx/latest/OpenZFSGuide/limits.html }Service \
   quotas on FSx resources} in the FSx for OpenZFS User Guide."]

type nonrec task_id = string [@@ocaml.doc ""]

type nonrec task_ids = task_id list [@@ocaml.doc ""]

type nonrec tag_resource_response = unit [@@ocaml.doc ""]

type nonrec tag_resource_request = {
  tags : tags;
      [@ocaml.doc
        "A list of tags for the resource. If a tag with a given key already exists, the value is \
         replaced by the one specified in this parameter."]
  resource_ar_n : resource_ar_n;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the Amazon FSx resource that you want to tag."]
}
[@@ocaml.doc "The request object for the [TagResource] operation."]

type nonrec succeeded_count = Smaws_Lib.CoreTypes.Int64.t [@@ocaml.doc ""]

type nonrec storage_virtual_machines = storage_virtual_machine list [@@ocaml.doc ""]

type nonrec storage_virtual_machine_ids = storage_virtual_machine_id list [@@ocaml.doc ""]

type nonrec storage_virtual_machine_filter_name = FILE_SYSTEM_ID [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec storage_virtual_machine_filter_value = string [@@ocaml.doc ""]

type nonrec storage_virtual_machine_filter_values = storage_virtual_machine_filter_value list
[@@ocaml.doc ""]

type nonrec storage_virtual_machine_filter = {
  values : storage_virtual_machine_filter_values option;
      [@ocaml.doc
        "The values of the filter. These are all the values for any of the applied filters."]
  name : storage_virtual_machine_filter_name option; [@ocaml.doc "The name for this filter."]
}
[@@ocaml.doc
  "A filter used to restrict the results of describe calls for Amazon FSx for NetApp ONTAP storage \
   virtual machines (SVMs). You can use multiple filters to return results that meet all applied \
   filter requirements."]

type nonrec storage_virtual_machine_filters = storage_virtual_machine_filter list [@@ocaml.doc ""]

type nonrec start_time = Smaws_Lib.CoreTypes.Timestamp.t [@@ocaml.doc ""]

type nonrec start_misconfigured_state_recovery_response = {
  file_system : file_system option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec start_misconfigured_state_recovery_request = {
  file_system_id : file_system_id; [@ocaml.doc ""]
  client_request_token : client_request_token option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec backup_id = string [@@ocaml.doc ""]

type nonrec source_backup_unavailable = {
  backup_id : backup_id option; [@ocaml.doc ""]
  message : error_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The request was rejected because the lifecycle status of the source backup isn't [AVAILABLE]."]

type nonrec source_backup_id = string [@@ocaml.doc ""]

type nonrec snapshots = snapshot list [@@ocaml.doc ""]

type nonrec snapshot_ids = snapshot_id list [@@ocaml.doc ""]

type nonrec snapshot_filter_name = VOLUME_ID [@ocaml.doc ""] | FILE_SYSTEM_ID [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec snapshot_filter_value = string [@@ocaml.doc ""]

type nonrec snapshot_filter_values = snapshot_filter_value list [@@ocaml.doc ""]

type nonrec snapshot_filter = {
  values : snapshot_filter_values option;
      [@ocaml.doc "The [file-system-id] or [volume-id] that you are filtering for."]
  name : snapshot_filter_name option;
      [@ocaml.doc
        "The name of the filter to use. You can filter by the [file-system-id] or by [volume-id]."]
}
[@@ocaml.doc
  "A filter used to restrict the results of [DescribeSnapshots] calls. You can use multiple \
   filters to return results that meet all applied filter requirements."]

type nonrec snapshot_filters = snapshot_filter list [@@ocaml.doc ""]

type nonrec size_in_bytes = Smaws_Lib.CoreTypes.Int64.t [@@ocaml.doc ""]

type nonrec self_managed_active_directory_configuration = {
  domain_join_service_account_secret : customer_secrets_manager_ar_n option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the Amazon Web Services Secrets Manager secret \
         containing the self-managed Active Directory domain join service account credentials. \
         When provided, Amazon FSx uses the credentials stored in this secret to join the file \
         system to your self-managed Active Directory domain.\n\n\
        \ The secret must contain two key-value pairs:\n\n\
        \ \n\
         {ul {- [CUSTOMER_MANAGED_ACTIVE_DIRECTORY_USERNAME] - The username for the service \
         account} {- [CUSTOMER_MANAGED_ACTIVE_DIRECTORY_PASSWORD] - The password for the service \
         account}}\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/WindowsGuide/self-manage-prereqs.html } Using \
         Amazon FSx for Windows with your self-managed Microsoft Active Directory} or {{: \
         https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/self-manage-prereqs.html } Using Amazon \
         FSx for ONTAP with your self-managed Microsoft Active Directory}."]
  dns_ips : dns_ips;
      [@ocaml.doc
        "A list of up to three IP addresses of DNS servers or domain controllers in the \
         self-managed AD directory."]
  password : directory_password option;
      [@ocaml.doc
        "The password for the service account on your self-managed AD domain that Amazon FSx will \
         use to join to your AD domain."]
  user_name : directory_user_name option;
      [@ocaml.doc
        "The user name for the service account on your self-managed AD domain that Amazon FSx will \
         use to join to your AD domain. This account must have the permission to join computers to \
         the domain in the organizational unit provided in \
         {!type-self_managed_active_directory_configuration.organizational_unit_distinguished_name}, \
         or in the default location of your AD domain."]
  file_system_administrators_group : file_system_administrators_group_name option;
      [@ocaml.doc
        "(Optional) The name of the domain group whose members are granted administrative \
         privileges for the file system. Administrative privileges include taking ownership of \
         files and folders, setting audit controls (audit ACLs) on files and folders, and \
         administering the file system remotely by using the FSx Remote PowerShell. The group that \
         you specify must already exist in your domain. If you don't provide one, your AD domain's \
         Domain Admins group is used."]
  organizational_unit_distinguished_name : organizational_unit_distinguished_name option;
      [@ocaml.doc
        "(Optional) The fully qualified distinguished name of the organizational unit within your \
         self-managed AD directory. Amazon FSx only accepts OU as the direct parent of the file \
         system. An example is [OU=FSx,DC=yourdomain,DC=corp,DC=com]. To learn more, see {{: \
         https://tools.ietf.org/html/rfc2253 }RFC 2253}. If none is provided, the FSx file system \
         is created in the default location of your self-managed AD directory. \n\n\
        \  Only Organizational Unit (OU) objects can be the direct parent of the file system that \
         you're creating."]
  domain_name : active_directory_fully_qualified_name;
      [@ocaml.doc
        "The fully qualified domain name of the self-managed AD directory, such as \
         [corp.example.com]."]
}
[@@ocaml.doc
  "The configuration that Amazon FSx uses to join a FSx for Windows File Server file system or an \
   FSx for ONTAP storage virtual machine (SVM) to a self-managed (including on-premises) Microsoft \
   Active Directory (AD) directory. For more information, see {{: \
   https://docs.aws.amazon.com/fsx/latest/WindowsGuide/self-managed-AD.html } Using Amazon FSx for \
   Windows with your self-managed Microsoft Active Directory} or {{: \
   https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/managing-svms.html }Managing FSx for ONTAP \
   SVMs}."]

type nonrec security_group_ids = security_group_id list [@@ocaml.doc ""]

type nonrec s3_access_point_vpc_configuration = {
  vpc_id : vpc_id option;
      [@ocaml.doc
        "Specifies the virtual private cloud (VPC) for the S3 access point VPC configuration, if \
         one exists."]
}
[@@ocaml.doc
  "If included, Amazon S3 restricts access to this access point to requests from the specified \
   virtual private cloud (VPC)."]

type nonrec open_zfs_file_system_user_type = POSIX [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec file_system_ui_d = Smaws_Lib.CoreTypes.Int64.t [@@ocaml.doc ""]

type nonrec file_system_gi_d = Smaws_Lib.CoreTypes.Int64.t [@@ocaml.doc ""]

type nonrec file_system_secondary_gi_ds = file_system_gi_d list [@@ocaml.doc ""]

type nonrec open_zfs_posix_file_system_user = {
  secondary_gids : file_system_secondary_gi_ds option;
      [@ocaml.doc "The list of secondary GIDs for the file system user."]
  gid : file_system_gi_d; [@ocaml.doc "The GID of the file system user."]
  uid : file_system_ui_d; [@ocaml.doc "The UID of the file system user."]
}
[@@ocaml.doc
  "The FSx for OpenZFS file system user that is used for authorizing all file access requests that \
   are made using the S3 access point."]

type nonrec open_zfs_file_system_identity = {
  posix_user : open_zfs_posix_file_system_user option;
      [@ocaml.doc "Specifies the UID and GIDs of the file system POSIX user."]
  type_ : open_zfs_file_system_user_type;
      [@ocaml.doc "Specifies the FSx for OpenZFS user identity type, accepts only [POSIX]."]
}
[@@ocaml.doc
  "Specifies the file system user identity that will be used for authorizing all file access \
   requests that are made using the S3 access point."]

type nonrec s3_access_point_open_zfs_configuration = {
  file_system_identity : open_zfs_file_system_identity option;
      [@ocaml.doc
        "The file system identity used to authorize file access requests made using the S3 access \
         point."]
  volume_id : volume_id option;
      [@ocaml.doc "The ID of the FSx for OpenZFS volume that the S3 access point is attached to."]
}
[@@ocaml.doc
  "Describes the FSx for OpenZFS attachment configuration of an S3 access point attachment."]

type nonrec ontap_file_system_user_type = WINDOWS [@ocaml.doc ""] | UNIX [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec ontap_file_system_user_name = string [@@ocaml.doc ""]

type nonrec ontap_unix_file_system_user = {
  name : ontap_file_system_user_name;
      [@ocaml.doc "The name of the UNIX user. The name can be up to 256 characters long."]
}
[@@ocaml.doc
  "The FSx for ONTAP UNIX file system user that is used for authorizing all file access requests \
   that are made using the S3 access point."]

type nonrec ontap_windows_file_system_user = {
  name : ontap_file_system_user_name;
      [@ocaml.doc
        "The name of the Windows user. The name can be up to 256 characters long and supports \
         Active Directory users."]
}
[@@ocaml.doc
  "The FSx for ONTAP Windows file system user that is used for authorizing all file access \
   requests that are made using the S3 access point."]

type nonrec ontap_file_system_identity = {
  windows_user : ontap_windows_file_system_user option;
      [@ocaml.doc "Specifies the Windows user identity for file system operations."]
  unix_user : ontap_unix_file_system_user option;
      [@ocaml.doc "Specifies the UNIX user identity for file system operations."]
  type_ : ontap_file_system_user_type;
      [@ocaml.doc
        "Specifies the FSx for ONTAP user identity type. Valid values are [UNIX] and [WINDOWS]."]
}
[@@ocaml.doc
  "Specifies the file system user identity that will be used for authorizing all file access \
   requests that are made using the S3 access point. The identity can be either a UNIX user or a \
   Windows user."]

type nonrec s3_access_point_ontap_configuration = {
  file_system_identity : ontap_file_system_identity option;
      [@ocaml.doc
        "The file system identity used to authorize file access requests made using the S3 access \
         point."]
  volume_id : volume_id option;
      [@ocaml.doc "The ID of the FSx for ONTAP volume that the S3 access point is attached to."]
}
[@@ocaml.doc
  "Describes the FSx for ONTAP attachment configuration of an S3 access point attachment."]

type nonrec s3_access_point_attachments_filter_name =
  | TYPE [@ocaml.doc ""]
  | VOLUME_ID [@ocaml.doc ""]
  | FILE_SYSTEM_ID [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec s3_access_point_attachments_filter_value = string [@@ocaml.doc ""]

type nonrec s3_access_point_attachments_filter_values =
  s3_access_point_attachments_filter_value list
[@@ocaml.doc ""]

type nonrec s3_access_point_attachments_filter = {
  values : s3_access_point_attachments_filter_values option;
      [@ocaml.doc "The values of the filter."]
  name : s3_access_point_attachments_filter_name option; [@ocaml.doc "The name of the filter."]
}
[@@ocaml.doc
  "A set of Name and Values pairs used to view a select set of S3 access point attachments."]

type nonrec s3_access_point_attachments_filters = s3_access_point_attachments_filter list
[@@ocaml.doc ""]

type nonrec s3_access_point_attachment_lifecycle =
  | MISCONFIGURED [@ocaml.doc ""]
  | FAILED [@ocaml.doc ""]
  | UPDATING [@ocaml.doc ""]
  | DELETING [@ocaml.doc ""]
  | CREATING [@ocaml.doc ""]
  | AVAILABLE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec s3_access_point_attachment_name = string [@@ocaml.doc ""]

type nonrec s3_access_point_attachment_type = ONTAP [@ocaml.doc ""] | OPENZFS [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec s3_access_point_alias = string [@@ocaml.doc ""]

type nonrec s3_access_point = {
  vpc_configuration : s3_access_point_vpc_configuration option;
      [@ocaml.doc "The S3 access point's virtual private cloud (VPC) configuration."]
  alias : s3_access_point_alias option; [@ocaml.doc "The S3 access point's alias."]
  resource_ar_n : general_ar_n option; [@ocaml.doc "he S3 access point's ARN."]
}
[@@ocaml.doc "Describes the S3 access point configuration of the S3 access point attachment."]

type nonrec s3_access_point_attachment = {
  s3_access_point : s3_access_point option;
      [@ocaml.doc "The S3 access point configuration of the S3 access point attachment."]
  ontap_configuration : s3_access_point_ontap_configuration option;
      [@ocaml.doc "The ONTAP configuration of the S3 access point attachment."]
  open_zfs_configuration : s3_access_point_open_zfs_configuration option;
      [@ocaml.doc "The OpenZFSConfiguration of the S3 access point attachment."]
  type_ : s3_access_point_attachment_type option;
      [@ocaml.doc "The type of Amazon FSx volume that the S3 access point is attached to."]
  name : s3_access_point_attachment_name option;
      [@ocaml.doc
        "The name of the S3 access point attachment; also used for the name of the S3 access point."]
  creation_time : creation_time option; [@ocaml.doc ""]
  lifecycle_transition_reason : lifecycle_transition_reason option; [@ocaml.doc ""]
  lifecycle : s3_access_point_attachment_lifecycle option;
      [@ocaml.doc
        "The lifecycle status of the S3 access point attachment. The lifecycle can have the \
         following values:\n\n\
        \ \n\
         {ul {- AVAILABLE - the S3 access point attachment is available for use} {- CREATING - \
         Amazon FSx is creating the S3 access point and attachment} {- DELETING - Amazon FSx is \
         deleting the S3 access point and attachment} {- FAILED - The S3 access point attachment \
         is in a failed state. Delete and detach the S3 access point attachment, and create a new \
         one.} {- UPDATING - Amazon FSx is updating the S3 access point attachment}}"]
}
[@@ocaml.doc "An S3 access point attached to an Amazon FSx volume."]

type nonrec s3_access_point_attachments = s3_access_point_attachment list [@@ocaml.doc ""]

type nonrec s3_access_point_attachment_not_found = {
  message : error_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The access point specified was not found."]

type nonrec s3_access_point_attachment_names = s3_access_point_attachment_name list [@@ocaml.doc ""]

type nonrec restore_volume_from_snapshot_response = {
  administrative_actions : administrative_actions option;
      [@ocaml.doc
        "A list of administrative actions for the file system that are in process or waiting to be \
         processed. Administrative actions describe changes to the Amazon FSx system."]
  lifecycle : volume_lifecycle option;
      [@ocaml.doc "The lifecycle state of the volume being restored."]
  volume_id : volume_id option; [@ocaml.doc "The ID of the volume that you restored."]
}
[@@ocaml.doc ""]

type nonrec restore_open_zfs_volume_option =
  | DELETE_CLONED_VOLUMES [@ocaml.doc ""]
  | DELETE_INTERMEDIATE_SNAPSHOTS [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec restore_open_zfs_volume_options = restore_open_zfs_volume_option list [@@ocaml.doc ""]

type nonrec restore_volume_from_snapshot_request = {
  options : restore_open_zfs_volume_options option;
      [@ocaml.doc
        "The settings used when restoring the specified volume from snapshot.\n\n\
        \ \n\
         {ul {- [DELETE_INTERMEDIATE_SNAPSHOTS] - Deletes snapshots between the current state and \
         the specified snapshot. If there are intermediate snapshots and this option isn't used, \
         [RestoreVolumeFromSnapshot] fails.} {- [DELETE_CLONED_VOLUMES] - Deletes any dependent \
         clone volumes created from intermediate snapshots. If there are any dependent clone \
         volumes and this option isn't used, [RestoreVolumeFromSnapshot] fails.}}"]
  snapshot_id : snapshot_id;
      [@ocaml.doc
        "The ID of the source snapshot. Specifies the snapshot that you are restoring from."]
  volume_id : volume_id; [@ocaml.doc "The ID of the volume that you are restoring."]
  client_request_token : client_request_token option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec resource_type = VOLUME [@ocaml.doc ""] | FILE_SYSTEM [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec report_scope = FAILED_FILES_ONLY [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec report_format = REPORT_CSV_20191124 [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec released_capacity = Smaws_Lib.CoreTypes.Int64.t [@@ocaml.doc ""]

type nonrec release_file_system_nfs_v3_locks_response = {
  file_system : file_system option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec release_file_system_nfs_v3_locks_request = {
  client_request_token : client_request_token option; [@ocaml.doc ""]
  file_system_id : file_system_id; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec duration_since_last_access = {
  value : value option;
      [@ocaml.doc
        "An integer that represents the minimum amount of time (in days) since a file was last \
         accessed in the file system. Only exported files with a [MAX(atime, ctime, mtime)] \
         timestamp that is more than this amount of time in the past (relative to the task create \
         time) will be released. The default of {!type-duration_since_last_access.value} is [0]. \
         This is a required parameter.\n\n\
        \  If an exported file meets the last accessed time criteria, its file or directory path \
         must also be specified in the [Paths] parameter of the operation in order for the file to \
         be released."]
  unit_ : unit_ option;
      [@ocaml.doc
        "The unit of time used by the {!type-duration_since_last_access.value} parameter to \
         determine if a file can be released, based on when it was last accessed. [DAYS] is the \
         only supported value. This is a required parameter."]
}
[@@ocaml.doc
  "Defines the minimum amount of time since last access for a file to be eligible for release. \
   Only files that have been exported to S3 and that were last accessed or modified before this \
   point-in-time are eligible to be released from the Amazon FSx for Lustre file system."]

type nonrec release_configuration = {
  duration_since_last_access : duration_since_last_access option;
      [@ocaml.doc
        "Defines the point-in-time since an exported file was last accessed, in order for that \
         file to be eligible for release. Only files that were last accessed before this \
         point-in-time are eligible to be released from the file system."]
}
[@@ocaml.doc
  "The configuration that specifies a minimum amount of time since last access for an exported \
   file to be eligible for release from an Amazon FSx for Lustre file system. Only files that were \
   last accessed before this point-in-time can be released. For example, if you specify a last \
   accessed time criteria of 9 days, only files that were last accessed 9.00001 or more days ago \
   can be released.\n\n\
  \ Only file data that has been exported to S3 can be released. Files that have not yet been \
   exported to S3, such as new or changed files that have not been exported, are not eligible for \
   release. When files are released, their metadata stays on the file system, so they can still be \
   accessed later. Users and applications can access a released file by reading the file again, \
   which restores data from Amazon S3 to the FSx for Lustre file system.\n\n\
  \  If a file meets the last accessed time criteria, its file or directory path must also be \
   specified with the [Paths] parameter of the operation in order for the file to be released."]

type nonrec region = string [@@ocaml.doc ""]

type nonrec open_zfs_create_root_volume_configuration = {
  read_only : read_only option;
      [@ocaml.doc
        "A Boolean value indicating whether the volume is read-only. Setting this value to [true] \
         can be useful after you have completed changes to a volume and no longer want changes to \
         occur."]
  copy_tags_to_snapshots : flag option;
      [@ocaml.doc
        "A Boolean value indicating whether tags for the volume should be copied to snapshots of \
         the volume. This value defaults to [false]. If it's set to [true], all tags for the \
         volume are copied to snapshots where the user doesn't specify tags. If this value is \
         [true] and you specify one or more tags, only the specified tags are copied to snapshots. \
         If you specify one or more tags when creating the snapshot, no tags are copied from the \
         volume, regardless of this value."]
  user_and_group_quotas : open_zfs_user_and_group_quotas option;
      [@ocaml.doc "An object specifying how much storage users or groups can use on the volume."]
  nfs_exports : open_zfs_nfs_exports option;
      [@ocaml.doc "The configuration object for mounting a file system."]
  data_compression_type : open_zfs_data_compression_type option;
      [@ocaml.doc
        "Specifies the method used to compress the data on the volume. The compression type is \
         [NONE] by default.\n\n\
        \ \n\
         {ul {- [NONE] - Doesn't compress the data on the volume. [NONE] is the default.} {- \
         [ZSTD] - Compresses the data in the volume using the Zstandard (ZSTD) compression \
         algorithm. Compared to LZ4, Z-Standard provides a better compression ratio to minimize \
         on-disk storage utilization.} {- [LZ4] - Compresses the data in the volume using the LZ4 \
         compression algorithm. Compared to Z-Standard, LZ4 is less compute-intensive and delivers \
         higher write throughput speeds.}}"]
  record_size_ki_b : integer_record_size_ki_b option;
      [@ocaml.doc
        "Specifies the record size of an OpenZFS root volume, in kibibytes (KiB). Valid values are \
         4, 8, 16, 32, 64, 128, 256, 512, or 1024 KiB. The default is 128 KiB. Most workloads \
         should use the default record size. Database workflows can benefit from a smaller record \
         size, while streaming workflows can benefit from a larger record size. For additional \
         guidance on setting a custom record size, see {{: \
         https://docs.aws.amazon.com/fsx/latest/OpenZFSGuide/performance.html#performance-tips-zfs \
         } Tips for maximizing performance} in the {i Amazon FSx for OpenZFS User Guide}."]
}
[@@ocaml.doc "The configuration of an Amazon FSx for OpenZFS root volume."]

type nonrec next_token = string [@@ocaml.doc ""]

type nonrec max_results = int [@@ocaml.doc ""]

type nonrec list_tags_for_resource_response = {
  next_token : next_token option;
      [@ocaml.doc
        "This is present if there are more tags than returned in the response (String). You can \
         use the {!type-list_tags_for_resource_response.next_token} value in the later request to \
         fetch the tags."]
  tags : tags option; [@ocaml.doc "A list of tags on the resource."]
}
[@@ocaml.doc "The response object for [ListTagsForResource] operation."]

type nonrec list_tags_for_resource_request = {
  next_token : next_token option;
      [@ocaml.doc
        "Opaque pagination token returned from a previous [ListTagsForResource] operation \
         (String). If a token present, the action continues the list from where the returning call \
         left off."]
  max_results : max_results option;
      [@ocaml.doc
        "Maximum number of tags to return in the response (integer). This parameter value must be \
         greater than 0. The number of items that Amazon FSx returns is the minimum of the \
         {!type-list_tags_for_resource_request.max_results} parameter specified in the request and \
         the service's internal maximum number of items per page."]
  resource_ar_n : resource_ar_n;
      [@ocaml.doc "The ARN of the Amazon FSx resource that will have its tags listed."]
}
[@@ocaml.doc "The request object for [ListTagsForResource] operation."]

type nonrec limited_max_results = int [@@ocaml.doc ""]

type nonrec last_updated_time = Smaws_Lib.CoreTypes.Timestamp.t [@@ocaml.doc ""]

type nonrec invalid_source_kms_key = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc "The Key Management Service (KMS) key of the source backup is not valid."]

type nonrec invalid_request = {
  message : error_message option; [@ocaml.doc ""]
  error_code : error_code option;
      [@ocaml.doc "An error code indicating that the action or operation requested is invalid."]
}
[@@ocaml.doc
  "The action or operation requested is invalid. Verify that the action is typed correctly."]

type nonrec invalid_region = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "The Region provided for [SourceRegion] is not valid or is in a different Amazon Web Services \
   partition."]

type nonrec invalid_per_unit_storage_throughput = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "An invalid value for {!type-per_unit_storage_throughput} was provided. Please create your file \
   system again, using a valid value."]

type nonrec invalid_import_path = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc "The path provided for data repository import isn't valid."]

type nonrec invalid_export_path = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc "The path provided for data repository export isn't valid."]

type nonrec invalid_destination_kms_key = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc "The Key Management Service (KMS) key of the destination backup is not valid."]

type nonrec invalid_data_repository_type = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc "You have filtered the response to a data repository type that is not supported."]

type nonrec invalid_access_point = {
  message : error_message option; [@ocaml.doc ""]
  error_code : error_code option;
      [@ocaml.doc "An error code indicating that the access point specified doesn't exist."]
}
[@@ocaml.doc "The access point specified doesn't exist."]

type nonrec input_ontap_volume_type = DP [@ocaml.doc ""] | RW [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec incompatible_region_for_multi_a_z = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "Amazon FSx doesn't support Multi-AZ Windows File Server copy backup in the destination Region, \
   so the copied backup can't be restored."]

type nonrec include_shared = bool [@@ocaml.doc ""]

type nonrec filter_name =
  | FILE_CACHE_TYPE [@ocaml.doc ""]
  | FILE_CACHE_ID [@ocaml.doc ""]
  | DATA_REPOSITORY_TYPE [@ocaml.doc ""]
  | VOLUME_ID [@ocaml.doc ""]
  | FILE_SYSTEM_TYPE [@ocaml.doc ""]
  | BACKUP_TYPE [@ocaml.doc ""]
  | FILE_SYSTEM_ID [@ocaml.doc ""]
[@@ocaml.doc "The name for a filter."]

type nonrec filter_value = string [@@ocaml.doc ""]

type nonrec filter_values = filter_value list [@@ocaml.doc ""]

type nonrec filter = {
  values : filter_values option;
      [@ocaml.doc
        "The values of the filter. These are all the values for any of the applied filters."]
  name : filter_name option; [@ocaml.doc "The name for this filter."]
}
[@@ocaml.doc
  "A filter used to restrict the results of describe calls. You can use multiple filters to return \
   results that meet all applied filter requirements."]

type nonrec filters = filter list [@@ocaml.doc ""]

type nonrec file_systems = file_system list [@@ocaml.doc ""]

type nonrec file_system_ids = file_system_id list [@@ocaml.doc ""]

type nonrec file_caches = file_cache list [@@ocaml.doc ""]

type nonrec file_cache_nfs_configuration = {
  dns_ips : repository_dns_ips option;
      [@ocaml.doc
        "A list of up to 2 IP addresses of DNS servers used to resolve the NFS file system domain \
         name. The provided IP addresses can either be the IP addresses of a DNS forwarder or \
         resolver that the customer manages and runs inside the customer VPC, or the IP addresses \
         of the on-premises DNS servers."]
  version : nfs_version;
      [@ocaml.doc
        "The version of the NFS (Network File System) protocol of the NFS data repository. The \
         only supported value is [NFS3], which indicates that the data repository must support the \
         NFSv3 protocol."]
}
[@@ocaml.doc
  "The configuration for an NFS data repository association (DRA) created during the creation of \
   the Amazon File Cache resource."]

type nonrec file_cache_ids = file_cache_id list [@@ocaml.doc ""]

type nonrec file_cache_data_repository_association = {
  nf_s : file_cache_nfs_configuration option;
      [@ocaml.doc
        "The configuration for a data repository association that links an Amazon File Cache \
         resource to an NFS data repository."]
  data_repository_subdirectories : sub_directories_paths option;
      [@ocaml.doc
        "A list of NFS Exports that will be linked with this data repository association. The \
         Export paths are in the format [/exportpath1]. To use this parameter, you must configure \
         {!type-file_cache_data_repository_association.data_repository_path} as the domain name of \
         the NFS file system. The NFS file system domain name in effect is the root of the \
         subdirectories. Note that \
         {!type-file_cache_data_repository_association.data_repository_subdirectories} is not \
         supported for S3 data repositories."]
  data_repository_path : archive_path;
      [@ocaml.doc
        "The path to the S3 or NFS data repository that links to the cache. You must provide one \
         of the following paths:\n\n\
        \ \n\
         {ul {- The path can be an NFS data repository that links to the cache. The path can be in \
         one of two formats:\n\n\
        \ \n\
         {ul {- If you are not using the \
         {!type-file_cache_data_repository_association.data_repository_subdirectories} parameter, \
         the path is to an NFS Export directory (or one of its subdirectories) in the format \
         [nfs://nfs-domain-name/exportpath]. You can therefore link a single NFS Export to a \
         single data repository association.} {- If you are using the \
         {!type-file_cache_data_repository_association.data_repository_subdirectories} parameter, \
         the path is the domain name of the NFS file system in the format \
         [nfs://filer-domain-name], which indicates the root of the subdirectories specified with \
         the {!type-file_cache_data_repository_association.data_repository_subdirectories} \
         parameter.}}} {- The path can be an S3 bucket or prefix in the format \
         [s3://bucket-name/prefix/] (where [prefix] is optional).}}"]
  file_cache_path : namespace;
      [@ocaml.doc
        "A path on the cache that points to a high-level directory (such as [/ns1/]) or \
         subdirectory (such as [/ns1/subdir/]) that will be mapped 1-1 with \
         {!type-file_cache_data_repository_association.data_repository_path}. The leading forward \
         slash in the name is required. Two data repository associations cannot have overlapping \
         cache paths. For example, if a data repository is associated with cache path [/ns1/], \
         then you cannot link another data repository with cache path [/ns1/ns2].\n\n\
        \ This path specifies where in your cache files will be exported from. This cache \
         directory can be linked to only one data repository, and no data repository other can be \
         linked to the directory.\n\n\
        \  The cache path can only be set to root (/) on an NFS DRA when \
         {!type-file_cache_data_repository_association.data_repository_subdirectories} is \
         specified. If you specify root (/) as the cache path, you can create only one DRA on the \
         cache.\n\n\
        \ The cache path cannot be set to root (/) for an S3 DRA."]
}
[@@ocaml.doc
  "The configuration for a data repository association (DRA) to be created during the Amazon File \
   Cache resource creation. The DRA links the cache to either an Amazon S3 bucket or prefix, or a \
   Network File System (NFS) data repository that supports the NFSv3 protocol.\n\n\
  \ The DRA does not support automatic import or automatic export."]

type nonrec copy_tags_to_data_repository_associations = bool [@@ocaml.doc ""]

type nonrec file_cache_creating = {
  data_repository_association_ids : data_repository_association_ids option;
      [@ocaml.doc
        "A list of IDs of data repository associations that are associated with this cache."]
  lustre_configuration : file_cache_lustre_configuration option;
      [@ocaml.doc "The configuration for the Amazon File Cache resource."]
  copy_tags_to_data_repository_associations : copy_tags_to_data_repository_associations option;
      [@ocaml.doc
        "A boolean flag indicating whether tags for the cache should be copied to data repository \
         associations."]
  tags : tags option; [@ocaml.doc ""]
  resource_ar_n : resource_ar_n option; [@ocaml.doc ""]
  kms_key_id : kms_key_id option;
      [@ocaml.doc
        "Specifies the ID of the Key Management Service (KMS) key to use for encrypting data on an \
         Amazon File Cache. If a {!type-file_cache_creating.kms_key_id} isn't specified, the \
         Amazon FSx-managed KMS key for your account is used. For more information, see {{: \
         https://docs.aws.amazon.com/kms/latest/APIReference/API_Encrypt.html }Encrypt} in the {i \
         Key Management Service API Reference}."]
  dns_name : dns_name option; [@ocaml.doc "The Domain Name System (DNS) name for the cache."]
  network_interface_ids : network_interface_ids option; [@ocaml.doc ""]
  subnet_ids : subnet_ids option; [@ocaml.doc ""]
  vpc_id : vpc_id option; [@ocaml.doc ""]
  storage_capacity : storage_capacity option;
      [@ocaml.doc "The storage capacity of the cache in gibibytes (GiB)."]
  failure_details : file_cache_failure_details option;
      [@ocaml.doc
        "A structure providing details of any failures that occurred in creating a cache."]
  lifecycle : file_cache_lifecycle option;
      [@ocaml.doc
        "The lifecycle status of the cache. The following are the possible values and what they \
         mean:\n\n\
        \ \n\
         {ul {- [AVAILABLE] - The cache is in a healthy state, and is reachable and available for \
         use.} {- [CREATING] - The new cache is being created.} {- [DELETING] - An existing cache \
         is being deleted.} {- [UPDATING] - The cache is undergoing a customer-initiated update.} \
         {- [FAILED] - An existing cache has experienced an unrecoverable failure. When creating a \
         new cache, the cache was unable to be created.}}"]
  file_cache_type_version : file_system_type_version option;
      [@ocaml.doc "The Lustre version of the cache, which must be [2.12]."]
  file_cache_type : file_cache_type option;
      [@ocaml.doc "The type of cache, which must be [LUSTRE]."]
  file_cache_id : file_cache_id option; [@ocaml.doc "The system-generated, unique ID of the cache."]
  creation_time : creation_time option; [@ocaml.doc ""]
  owner_id : aws_account_id option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The response object for the Amazon File Cache resource being created in the [CreateFileCache] \
   operation."]

type nonrec failed_count = Smaws_Lib.CoreTypes.Int64.t [@@ocaml.doc ""]

type nonrec end_time = Smaws_Lib.CoreTypes.Timestamp.t [@@ocaml.doc ""]

type nonrec disassociate_file_system_aliases_response = {
  aliases : aliases option;
      [@ocaml.doc
        "An array of one or more DNS aliases that Amazon FSx is attempting to disassociate from \
         the file system."]
}
[@@ocaml.doc
  "The system generated response showing the DNS aliases that Amazon FSx is attempting to \
   disassociate from the file system. Use the API operation to monitor the status of the aliases \
   Amazon FSx is removing from the file system."]

type nonrec alternate_dns_names = alternate_dns_name list [@@ocaml.doc ""]

type nonrec disassociate_file_system_aliases_request = {
  aliases : alternate_dns_names;
      [@ocaml.doc
        "An array of one or more DNS alias names to disassociate, or remove, from the file system."]
  file_system_id : file_system_id;
      [@ocaml.doc "Specifies the file system from which to disassociate the DNS aliases."]
  client_request_token : client_request_token option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The request object of DNS aliases to disassociate from an Amazon FSx for Windows File Server \
   file system."]

type nonrec detach_and_delete_s3_access_point_response = {
  name : s3_access_point_attachment_name option;
      [@ocaml.doc "The name of the S3 access point attachment being deleted."]
  lifecycle : s3_access_point_attachment_lifecycle option;
      [@ocaml.doc "The lifecycle status of the S3 access point attachment."]
}
[@@ocaml.doc ""]

type nonrec detach_and_delete_s3_access_point_request = {
  name : s3_access_point_attachment_name;
      [@ocaml.doc "The name of the S3 access point attachment that you want to delete."]
  client_request_token : client_request_token option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec describe_volumes_response = {
  next_token : next_token option; [@ocaml.doc ""]
  volumes : volumes option;
      [@ocaml.doc
        "Returned after a successful [DescribeVolumes] operation, describing each volume."]
}
[@@ocaml.doc ""]

type nonrec describe_volumes_request = {
  next_token : next_token option; [@ocaml.doc ""]
  max_results : max_results option; [@ocaml.doc ""]
  filters : volume_filters option;
      [@ocaml.doc "Enter a filter [Name] and [Values] pair to view a select set of volumes."]
  volume_ids : volume_ids option;
      [@ocaml.doc "The IDs of the volumes whose descriptions you want to retrieve."]
}
[@@ocaml.doc ""]

type nonrec describe_storage_virtual_machines_response = {
  next_token : next_token option; [@ocaml.doc ""]
  storage_virtual_machines : storage_virtual_machines option;
      [@ocaml.doc
        "Returned after a successful [DescribeStorageVirtualMachines] operation, describing each \
         SVM."]
}
[@@ocaml.doc ""]

type nonrec describe_storage_virtual_machines_request = {
  next_token : next_token option; [@ocaml.doc ""]
  max_results : max_results option; [@ocaml.doc ""]
  filters : storage_virtual_machine_filters option;
      [@ocaml.doc "Enter a filter name:value pair to view a select set of SVMs."]
  storage_virtual_machine_ids : storage_virtual_machine_ids option;
      [@ocaml.doc "Enter the ID of one or more SVMs that you want to view."]
}
[@@ocaml.doc ""]

type nonrec describe_snapshots_response = {
  next_token : next_token option; [@ocaml.doc ""]
  snapshots : snapshots option; [@ocaml.doc "An array of snapshots."]
}
[@@ocaml.doc ""]

type nonrec describe_snapshots_request = {
  include_shared : include_shared option;
      [@ocaml.doc
        "Set to [false] (default) if you want to only see the snapshots owned by your Amazon Web \
         Services account. Set to [true] if you want to see the snapshots in your account and the \
         ones shared with you from another account."]
  next_token : next_token option; [@ocaml.doc ""]
  max_results : max_results option; [@ocaml.doc ""]
  filters : snapshot_filters option;
      [@ocaml.doc "The filters structure. The supported names are [file-system-id] or [volume-id]."]
  snapshot_ids : snapshot_ids option;
      [@ocaml.doc
        "The IDs of the snapshots that you want to retrieve. This parameter value overrides any \
         filters. If any IDs aren't found, a {!type-snapshot_not_found} error occurs."]
}
[@@ocaml.doc ""]

type nonrec describe_shared_vpc_configuration_response = {
  enable_fsx_route_table_updates_from_participant_accounts : verbose_flag option;
      [@ocaml.doc
        "Indicates whether participant accounts can create FSx for ONTAP Multi-AZ file systems in \
         shared subnets."]
}
[@@ocaml.doc ""]

type nonrec describe_shared_vpc_configuration_request = unit [@@ocaml.doc ""]

type nonrec describe_s3_access_point_attachments_response = {
  next_token : next_token option; [@ocaml.doc ""]
  s3_access_point_attachments : s3_access_point_attachments option;
      [@ocaml.doc
        "Array of S3 access point attachments returned after a successful \
         [DescribeS3AccessPointAttachments] operation."]
}
[@@ocaml.doc ""]

type nonrec describe_s3_access_point_attachments_request = {
  next_token : next_token option; [@ocaml.doc ""]
  max_results : max_results option; [@ocaml.doc ""]
  filters : s3_access_point_attachments_filters option;
      [@ocaml.doc
        "Enter a filter Name and Values pair to view a select set of S3 access point attachments."]
  names : s3_access_point_attachment_names option;
      [@ocaml.doc
        "The names of the S3 access point attachments whose descriptions you want to retrieve."]
}
[@@ocaml.doc ""]

type nonrec describe_file_systems_response = {
  next_token : next_token option;
      [@ocaml.doc
        "Present if there are more file systems than returned in the response (String). You can \
         use the {!type-describe_file_systems_response.next_token} value in the later request to \
         fetch the descriptions."]
  file_systems : file_systems option; [@ocaml.doc "An array of file system descriptions."]
}
[@@ocaml.doc "The response object for [DescribeFileSystems] operation."]

type nonrec describe_file_systems_request = {
  next_token : next_token option;
      [@ocaml.doc
        "Opaque pagination token returned from a previous [DescribeFileSystems] operation \
         (String). If a token present, the operation continues the list from where the returning \
         call left off."]
  max_results : max_results option;
      [@ocaml.doc
        "Maximum number of file systems to return in the response (integer). This parameter value \
         must be greater than 0. The number of items that Amazon FSx returns is the minimum of the \
         {!type-describe_file_systems_request.max_results} parameter specified in the request and \
         the service's internal maximum number of items per page."]
  file_system_ids : file_system_ids option;
      [@ocaml.doc "IDs of the file systems whose descriptions you want to retrieve (String)."]
}
[@@ocaml.doc "The request object for [DescribeFileSystems] operation."]

type nonrec describe_file_system_aliases_response = {
  next_token : next_token option;
      [@ocaml.doc
        "Present if there are more DNS aliases than returned in the response (String). You can use \
         the {!type-describe_file_system_aliases_response.next_token} value in a later request to \
         fetch additional descriptions."]
  aliases : aliases option;
      [@ocaml.doc
        "An array of one or more DNS aliases currently associated with the specified file system."]
}
[@@ocaml.doc "The response object for [DescribeFileSystemAliases] operation."]

type nonrec describe_file_system_aliases_request = {
  next_token : next_token option;
      [@ocaml.doc
        "Opaque pagination token returned from a previous [DescribeFileSystemAliases] operation \
         (String). If a token is included in the request, the action continues the list from where \
         the previous returning call left off."]
  max_results : max_results option;
      [@ocaml.doc
        "Maximum number of DNS aliases to return in the response (integer). This parameter value \
         must be greater than 0. The number of items that Amazon FSx returns is the minimum of the \
         {!type-describe_file_system_aliases_request.max_results} parameter specified in the \
         request and the service's internal maximum number of items per page."]
  file_system_id : file_system_id;
      [@ocaml.doc "The ID of the file system to return the associated DNS aliases for (String)."]
  client_request_token : client_request_token option; [@ocaml.doc ""]
}
[@@ocaml.doc "The request object for [DescribeFileSystemAliases] operation."]

type nonrec describe_file_caches_response = {
  next_token : next_token option; [@ocaml.doc ""]
  file_caches : file_caches option;
      [@ocaml.doc "The response object for the [DescribeFileCaches] operation."]
}
[@@ocaml.doc ""]

type nonrec describe_file_caches_request = {
  next_token : next_token option; [@ocaml.doc ""]
  max_results : max_results option; [@ocaml.doc ""]
  file_cache_ids : file_cache_ids option;
      [@ocaml.doc "IDs of the caches whose descriptions you want to retrieve (String)."]
}
[@@ocaml.doc ""]

type nonrec data_repository_task_lifecycle =
  | CANCELING [@ocaml.doc ""]
  | CANCELED [@ocaml.doc ""]
  | SUCCEEDED [@ocaml.doc ""]
  | FAILED [@ocaml.doc ""]
  | EXECUTING [@ocaml.doc ""]
  | PENDING [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec data_repository_task_type =
  | AUTO_TRIGGERED_EVICTION [@ocaml.doc ""]
  | EVICTION [@ocaml.doc ""]
  | IMPORT [@ocaml.doc ""]
  | EXPORT [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec data_repository_task_path = string [@@ocaml.doc ""]

type nonrec data_repository_task_paths = data_repository_task_path list [@@ocaml.doc ""]

type nonrec data_repository_task_failure_details = {
  message : error_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "Provides information about why a data repository task failed. Only populated when the task \
   [Lifecycle] is set to [FAILED]."]

type nonrec data_repository_task_status = {
  released_capacity : released_capacity option;
      [@ocaml.doc
        "The total amount of data, in GiB, released by an Amazon File Cache AUTO_RELEASE_DATA task \
         that automatically releases files from the cache."]
  last_updated_time : last_updated_time option;
      [@ocaml.doc "The time at which the task status was last updated."]
  failed_count : failed_count option;
      [@ocaml.doc "A running total of the number of files that the task failed to process."]
  succeeded_count : succeeded_count option;
      [@ocaml.doc
        "A running total of the number of files that the task has successfully processed."]
  total_count : total_count option;
      [@ocaml.doc
        "The total number of files that the task will process. While a task is executing, the sum \
         of {!type-data_repository_task_status.succeeded_count} plus \
         {!type-data_repository_task_status.failed_count} may not equal \
         {!type-data_repository_task_status.total_count}. When the task is complete, \
         {!type-data_repository_task_status.total_count} equals the sum of \
         {!type-data_repository_task_status.succeeded_count} plus \
         {!type-data_repository_task_status.failed_count}."]
}
[@@ocaml.doc
  "Provides the task status showing a running total of the total number of files to be processed, \
   the number successfully processed, and the number of files the task failed to process."]

type nonrec completion_report = {
  scope : report_scope option;
      [@ocaml.doc
        "Required if {!type-completion_report.enabled} is set to [true]. Specifies the scope of \
         the {!type-completion_report}; [FAILED_FILES_ONLY] is the only scope currently supported. \
         When {!type-completion_report.scope} is set to [FAILED_FILES_ONLY], the \
         {!type-completion_report} only contains information about files that the data repository \
         task failed to process."]
  format : report_format option;
      [@ocaml.doc
        "Required if {!type-completion_report.enabled} is set to [true]. Specifies the format of \
         the {!type-completion_report}. [REPORT_CSV_20191124] is the only format currently \
         supported. When {!type-completion_report.format} is set to [REPORT_CSV_20191124], the \
         {!type-completion_report} is provided in CSV format, and is delivered to \
         [{path}/task-{id}/failures.csv]."]
  path : archive_path option;
      [@ocaml.doc
        "Required if {!type-completion_report.enabled} is set to [true]. Specifies the location of \
         the report on the file system's linked S3 data repository. An absolute path that defines \
         where the completion report will be stored in the destination location. The \
         {!type-completion_report.path} you provide must be located within the file \
         system\226\128\153s ExportPath. An example {!type-completion_report.path} value is \
         \"s3://amzn-s3-demo-bucket/myExportPath/optionalPrefix\". The report provides the \
         following information for each file in the report: FilePath, FileStatus, and ErrorCode."]
  enabled : flag;
      [@ocaml.doc
        "Set {!type-completion_report.enabled} to [True] to generate a {!type-completion_report} \
         when the task completes. If set to [true], then you need to provide a report \
         {!type-completion_report.scope}, {!type-completion_report.path}, and \
         {!type-completion_report.format}. Set {!type-completion_report.enabled} to [False] if you \
         do not want a {!type-completion_report} generated when the task completes."]
}
[@@ocaml.doc
  "Provides a report detailing the data repository task results of the files processed that match \
   the criteria specified in the report {!type-completion_report.scope} parameter. FSx delivers \
   the report to the file system's linked data repository in Amazon S3, using the path specified \
   in the report {!type-completion_report.path} parameter. You can specify whether or not a report \
   gets generated for a task using the {!type-completion_report.enabled} parameter."]

type nonrec capacity_to_release = Smaws_Lib.CoreTypes.Int64.t [@@ocaml.doc ""]

type nonrec data_repository_task = {
  release_configuration : release_configuration option;
      [@ocaml.doc
        "The configuration that specifies the last accessed time criteria for files that will be \
         released from an Amazon FSx for Lustre file system."]
  file_cache_id : file_cache_id option; [@ocaml.doc "The system-generated, unique ID of the cache."]
  capacity_to_release : capacity_to_release option;
      [@ocaml.doc
        "Specifies the amount of data to release, in GiB, by an Amazon File Cache \
         AUTO_RELEASE_DATA task that automatically releases files from the cache."]
  report : completion_report option; [@ocaml.doc ""]
  status : data_repository_task_status option;
      [@ocaml.doc
        "Provides the status of the number of files that the task has processed successfully and \
         failed to process."]
  failure_details : data_repository_task_failure_details option;
      [@ocaml.doc
        "Failure message describing why the task failed, it is populated only when \
         {!type-data_repository_task.lifecycle} is set to [FAILED]."]
  paths : data_repository_task_paths option;
      [@ocaml.doc
        "An array of paths that specify the data for the data repository task to process. For \
         example, in an EXPORT_TO_REPOSITORY task, the paths specify which data to export to the \
         linked data repository.\n\n\
        \ (Default) If {!type-data_repository_task.paths} is not specified, Amazon FSx uses the \
         file system root directory."]
  file_system_id : file_system_id option; [@ocaml.doc "The globally unique ID of the file system."]
  tags : tags option; [@ocaml.doc ""]
  resource_ar_n : resource_ar_n option; [@ocaml.doc ""]
  end_time : end_time option;
      [@ocaml.doc
        "The time the system completed processing the task, populated after the task is complete."]
  start_time : start_time option; [@ocaml.doc "The time the system began processing the task."]
  creation_time : creation_time; [@ocaml.doc ""]
  type_ : data_repository_task_type;
      [@ocaml.doc
        "The type of data repository task.\n\n\
        \ \n\
         {ul {- [EXPORT_TO_REPOSITORY] tasks export from your Amazon FSx for Lustre file system to \
         a linked data repository.} {- [IMPORT_METADATA_FROM_REPOSITORY] tasks import metadata \
         changes from a linked S3 bucket to your Amazon FSx for Lustre file system.} {- \
         [RELEASE_DATA_FROM_FILESYSTEM] tasks release files in your Amazon FSx for Lustre file \
         system that have been exported to a linked S3 bucket and that meet your specified release \
         criteria.} {- [AUTO_RELEASE_DATA] tasks automatically release files from an Amazon File \
         Cache resource.}}"]
  lifecycle : data_repository_task_lifecycle;
      [@ocaml.doc
        "The lifecycle status of the data repository task, as follows:\n\n\
        \ \n\
         {ul {- [PENDING] - The task has not started.} {- [EXECUTING] - The task is in process.} \
         {- [FAILED] - The task was not able to be completed. For example, there may be files the \
         task failed to process. The {!type-data_repository_task_failure_details} property \
         provides more information about task failures.} {- [SUCCEEDED] - The task has completed \
         successfully.} {- [CANCELED] - The task was canceled and it did not complete.} {- \
         [CANCELING] - The task is in process of being canceled.}}\n\
        \  You cannot delete an FSx for Lustre file system if there are data repository tasks for \
         the file system in the [PENDING] or [EXECUTING] states. Please retry when the data \
         repository task is finished (with a status of [CANCELED], [SUCCEEDED], or [FAILED]). You \
         can use the DescribeDataRepositoryTask action to monitor the task status. Contact the FSx \
         team if you need to delete your file system immediately."]
  task_id : task_id;
      [@ocaml.doc "The system-generated, unique 17-digit ID of the data repository task."]
}
[@@ocaml.doc
  "A description of the data repository task.\n\n\
  \ \n\
   {ul {- You use import and export data repository tasks to perform bulk transfer operations \
   between an Amazon FSx for Lustre file system and a linked data repository.} {- You use release \
   data repository tasks to release files that have been exported to a linked S3 bucket from your \
   Amazon FSx for Lustre file system.} {- An Amazon File Cache resource uses a task to \
   automatically release files from the cache.}}\n\
  \ To learn more about data repository tasks, see {{: \
   https://docs.aws.amazon.com/fsx/latest/LustreGuide/data-repository-tasks.html }Data Repository \
   Tasks}."]

type nonrec data_repository_tasks = data_repository_task list [@@ocaml.doc ""]

type nonrec describe_data_repository_tasks_response = {
  next_token : next_token option; [@ocaml.doc ""]
  data_repository_tasks : data_repository_tasks option;
      [@ocaml.doc "The collection of data repository task descriptions returned."]
}
[@@ocaml.doc ""]

type nonrec data_repository_task_filter_name =
  | FILE_CACHE_ID [@ocaml.doc ""]
  | DATA_REPO_ASSOCIATION_ID [@ocaml.doc ""]
  | TASK_LIFECYCLE [@ocaml.doc ""]
  | FILE_SYSTEM_ID [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec data_repository_task_filter_value = string [@@ocaml.doc ""]

type nonrec data_repository_task_filter_values = data_repository_task_filter_value list
[@@ocaml.doc ""]

type nonrec data_repository_task_filter = {
  values : data_repository_task_filter_values option;
      [@ocaml.doc
        "Use Values to include the specific file system IDs and task lifecycle states for the \
         filters you are using."]
  name : data_repository_task_filter_name option;
      [@ocaml.doc
        "Name of the task property to use in filtering the tasks returned in the response.\n\n\
        \ \n\
         {ul {- Use [file-system-id] to retrieve data repository tasks for specific file systems.} \
         {- Use [task-lifecycle] to retrieve data repository tasks with one or more specific \
         lifecycle states, as follows: CANCELED, EXECUTING, FAILED, PENDING, and SUCCEEDED.}}"]
}
[@@ocaml.doc
  "(Optional) An array of filter objects you can use to filter the response of data repository \
   tasks you will see in the response. You can filter the tasks returned in the response by one or \
   more file system IDs, task lifecycles, and by task type. A filter object consists of a filter \
   {!type-data_repository_task_filter.name}, and one or more \
   {!type-data_repository_task_filter.values} for the filter."]

type nonrec data_repository_task_filters = data_repository_task_filter list [@@ocaml.doc ""]

type nonrec describe_data_repository_tasks_request = {
  next_token : next_token option; [@ocaml.doc ""]
  max_results : max_results option; [@ocaml.doc ""]
  filters : data_repository_task_filters option;
      [@ocaml.doc
        "(Optional) You can use filters to narrow the [DescribeDataRepositoryTasks] response to \
         include just tasks for specific file systems, or tasks in a specific lifecycle state."]
  task_ids : task_ids option;
      [@ocaml.doc "(Optional) IDs of the tasks whose descriptions you want to retrieve (String)."]
}
[@@ocaml.doc ""]

type nonrec data_repository_task_not_found = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc "The data repository task or tasks you specified could not be found."]

type nonrec data_repository_associations = data_repository_association list [@@ocaml.doc ""]

type nonrec describe_data_repository_associations_response = {
  next_token : next_token option; [@ocaml.doc ""]
  associations : data_repository_associations option;
      [@ocaml.doc "An array of one or more data repository association descriptions."]
}
[@@ocaml.doc ""]

type nonrec describe_data_repository_associations_request = {
  next_token : next_token option; [@ocaml.doc ""]
  max_results : limited_max_results option;
      [@ocaml.doc
        "The maximum number of resources to return in the response. This value must be an integer \
         greater than zero."]
  filters : filters option; [@ocaml.doc ""]
  association_ids : data_repository_association_ids option;
      [@ocaml.doc
        "IDs of the data repository associations whose descriptions you want to retrieve (String)."]
}
[@@ocaml.doc ""]

type nonrec backup_lifecycle =
  | COPYING [@ocaml.doc ""]
  | PENDING [@ocaml.doc ""]
  | FAILED [@ocaml.doc ""]
  | DELETED [@ocaml.doc ""]
  | TRANSFERRING [@ocaml.doc ""]
  | CREATING [@ocaml.doc ""]
  | AVAILABLE [@ocaml.doc ""]
[@@ocaml.doc
  "The lifecycle status of the backup.\n\n\
  \ \n\
   {ul {- [AVAILABLE] - The backup is fully available.} {- [PENDING] - For user-initiated backups \
   on Lustre file systems only; Amazon FSx hasn't started creating the backup.} {- [CREATING] - \
   Amazon FSx is creating the new user-initiated backup.} {- [TRANSFERRING] - For user-initiated \
   backups on Lustre file systems only; Amazon FSx is backing up the file system.} {- [COPYING] - \
   Amazon FSx is copying the backup.} {- [DELETED] - Amazon FSx deleted the backup and it's no \
   longer available.} {- [FAILED] - Amazon FSx couldn't finish the backup.}}"]

type nonrec backup_failure_details = {
  message : error_message option; [@ocaml.doc "A message describing the backup-creation failure."]
}
[@@ocaml.doc "If backup creation fails, this structure contains the details of that failure."]

type nonrec backup_type =
  | AWS_BACKUP [@ocaml.doc ""]
  | USER_INITIATED [@ocaml.doc ""]
  | AUTOMATIC [@ocaml.doc ""]
[@@ocaml.doc "The type of the backup."]

type nonrec active_directory_backup_attributes = {
  resource_ar_n : resource_ar_n option; [@ocaml.doc ""]
  active_directory_id : directory_id option;
      [@ocaml.doc
        "The ID of the Amazon Web Services Managed Microsoft Active Directory instance to which \
         the file system is joined."]
  domain_name : active_directory_fully_qualified_name option;
      [@ocaml.doc "The fully qualified domain name of the self-managed Active Directory directory."]
}
[@@ocaml.doc
  "The Microsoft Active Directory attributes of the Amazon FSx for Windows File Server file system."]

type nonrec backup = {
  size_in_bytes : size_in_bytes option;
      [@ocaml.doc
        "The size of the backup in bytes. This represents the amount of data that the file system \
         would contain if you restore this backup."]
  volume : volume option; [@ocaml.doc ""]
  resource_type : resource_type option; [@ocaml.doc "Specifies the resource type that's backed up."]
  source_backup_region : region option;
      [@ocaml.doc
        "The source Region of the backup. Specifies the Region from where this backup is copied."]
  source_backup_id : backup_id option; [@ocaml.doc ""]
  owner_id : aws_account_id option; [@ocaml.doc ""]
  directory_information : active_directory_backup_attributes option;
      [@ocaml.doc
        "The configuration of the self-managed Microsoft Active Directory directory to which the \
         Windows File Server instance is joined."]
  file_system : file_system;
      [@ocaml.doc
        "The metadata of the file system associated with the backup. This metadata is persisted \
         even if the file system is deleted."]
  tags : tags option; [@ocaml.doc "The tags associated with a particular file system."]
  resource_ar_n : resource_ar_n option;
      [@ocaml.doc "The Amazon Resource Name (ARN) for the backup resource."]
  kms_key_id : kms_key_id option;
      [@ocaml.doc
        "The ID of the Key Management Service (KMS) key used to encrypt the backup of the Amazon \
         FSx file system's data at rest."]
  creation_time : creation_time; [@ocaml.doc "The time when a particular backup was created."]
  progress_percent : progress_percent option; [@ocaml.doc ""]
  type_ : backup_type; [@ocaml.doc "The type of the file-system backup."]
  failure_details : backup_failure_details option;
      [@ocaml.doc "Details explaining any failures that occurred when creating a backup."]
  lifecycle : backup_lifecycle;
      [@ocaml.doc
        "The lifecycle status of the backup.\n\n\
        \ \n\
         {ul {- [AVAILABLE] - The backup is fully available.} {- [PENDING] - For user-initiated \
         backups on Lustre file systems only; Amazon FSx hasn't started creating the backup.} {- \
         [CREATING] - Amazon FSx is creating the backup.} {- [TRANSFERRING] - For user-initiated \
         backups on Lustre file systems only; Amazon FSx is transferring the backup to Amazon S3.} \
         {- [COPYING] - Amazon FSx is copying the backup.} {- [DELETED] - Amazon FSx deleted the \
         backup and it's no longer available.} {- [FAILED] - Amazon FSx couldn't finish the \
         backup.}}"]
  backup_id : backup_id; [@ocaml.doc "The ID of the backup."]
}
[@@ocaml.doc
  "A backup of an Amazon FSx for Windows File Server, Amazon FSx for Lustre file system, Amazon \
   FSx for NetApp ONTAP volume, or Amazon FSx for OpenZFS file system."]

type nonrec backups = backup list [@@ocaml.doc ""]

type nonrec describe_backups_response = {
  next_token : next_token option;
      [@ocaml.doc
        "A {!type-describe_backups_response.next_token} value is present if there are more backups \
         than returned in the response. You can use the \
         {!type-describe_backups_response.next_token} value in the subsequent request to fetch the \
         backups."]
  backups : backups option; [@ocaml.doc "An array of backups."]
}
[@@ocaml.doc "Response object for the [DescribeBackups] operation."]

type nonrec backup_ids = backup_id list [@@ocaml.doc ""]

type nonrec describe_backups_request = {
  next_token : next_token option;
      [@ocaml.doc
        "An opaque pagination token returned from a previous [DescribeBackups] operation. If a \
         token is present, the operation continues the list from where the returning call left \
         off."]
  max_results : max_results option;
      [@ocaml.doc
        "Maximum number of backups to return in the response. This parameter value must be greater \
         than 0. The number of items that Amazon FSx returns is the minimum of the \
         {!type-describe_backups_request.max_results} parameter specified in the request and the \
         service's internal maximum number of items per page."]
  filters : filters option;
      [@ocaml.doc
        "The filters structure. The supported names are [file-system-id], [backup-type], \
         [file-system-type], and [volume-id]."]
  backup_ids : backup_ids option;
      [@ocaml.doc
        "The IDs of the backups that you want to retrieve. This parameter value overrides any \
         filters. If any IDs aren't found, a {!type-backup_not_found} error occurs."]
}
[@@ocaml.doc "The request object for the [DescribeBackups] operation."]

type nonrec backup_not_found = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc "No Amazon FSx backups were found based upon the supplied parameters."]

type nonrec delete_volume_ontap_response = {
  final_backup_tags : tags option; [@ocaml.doc ""]
  final_backup_id : backup_id option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The response object for the Amazon FSx for NetApp ONTAP volume being deleted in the \
   [DeleteVolume] operation."]

type nonrec delete_volume_response = {
  ontap_response : delete_volume_ontap_response option;
      [@ocaml.doc
        "Returned after a [DeleteVolume] request, showing the status of the delete request."]
  lifecycle : volume_lifecycle option;
      [@ocaml.doc
        "The lifecycle state of the volume being deleted. If the [DeleteVolume] operation is \
         successful, this value is [DELETING]."]
  volume_id : volume_id option; [@ocaml.doc "The ID of the volume that's being deleted."]
}
[@@ocaml.doc ""]

type nonrec delete_volume_ontap_configuration = {
  bypass_snaplock_enterprise_retention : flag option;
      [@ocaml.doc
        "Setting this to [true] allows a SnapLock administrator to delete an FSx for ONTAP \
         SnapLock Enterprise volume with unexpired write once, read many (WORM) files. The IAM \
         permission [fsx:BypassSnaplockEnterpriseRetention] is also required to delete SnapLock \
         Enterprise volumes with unexpired WORM files. The default value is [false]. \n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/snaplock-delete-volume.html } Deleting \
         a SnapLock volume}."]
  final_backup_tags : tags option; [@ocaml.doc ""]
  skip_final_backup : flag option;
      [@ocaml.doc
        "Set to true if you want to skip taking a final backup of the volume you are deleting."]
}
[@@ocaml.doc
  "Use to specify skipping a final backup, adding tags to a final backup, or bypassing the \
   retention period of an FSx for ONTAP SnapLock Enterprise volume when deleting an FSx for ONTAP \
   volume."]

type nonrec delete_open_zfs_volume_option = DELETE_CHILD_VOLUMES_AND_SNAPSHOTS [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec delete_open_zfs_volume_options = delete_open_zfs_volume_option list [@@ocaml.doc ""]

type nonrec delete_volume_open_zfs_configuration = {
  options : delete_open_zfs_volume_options option;
      [@ocaml.doc
        "To delete the volume's child volumes, snapshots, and clones, use the string \
         [DELETE_CHILD_VOLUMES_AND_SNAPSHOTS]."]
}
[@@ocaml.doc "A value that specifies whether to delete all child volumes and snapshots."]

type nonrec delete_volume_request = {
  open_zfs_configuration : delete_volume_open_zfs_configuration option;
      [@ocaml.doc
        "For Amazon FSx for OpenZFS volumes, specify whether to delete all child volumes and \
         snapshots."]
  ontap_configuration : delete_volume_ontap_configuration option;
      [@ocaml.doc
        "For Amazon FSx for ONTAP volumes, specify whether to take a final backup of the volume \
         and apply tags to the backup. To apply tags to the backup, you must have the \
         [fsx:TagResource] permission."]
  volume_id : volume_id; [@ocaml.doc "The ID of the volume that you are deleting."]
  client_request_token : client_request_token option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec delete_storage_virtual_machine_response = {
  lifecycle : storage_virtual_machine_lifecycle option;
      [@ocaml.doc "Describes the lifecycle state of the SVM being deleted."]
  storage_virtual_machine_id : storage_virtual_machine_id option;
      [@ocaml.doc "The ID of the SVM Amazon FSx is deleting."]
}
[@@ocaml.doc ""]

type nonrec delete_storage_virtual_machine_request = {
  storage_virtual_machine_id : storage_virtual_machine_id;
      [@ocaml.doc "The ID of the SVM that you want to delete."]
  client_request_token : client_request_token option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec delete_snapshot_response = {
  lifecycle : snapshot_lifecycle option;
      [@ocaml.doc
        "The lifecycle status of the snapshot. If the [DeleteSnapshot] operation is successful, \
         this status is [DELETING]."]
  snapshot_id : snapshot_id option; [@ocaml.doc "The ID of the deleted snapshot."]
}
[@@ocaml.doc ""]

type nonrec delete_snapshot_request = {
  snapshot_id : snapshot_id; [@ocaml.doc "The ID of the snapshot that you want to delete."]
  client_request_token : client_request_token option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec delete_file_system_windows_response = {
  final_backup_tags : tags option; [@ocaml.doc "The set of tags applied to the final backup."]
  final_backup_id : backup_id option; [@ocaml.doc "The ID of the final backup for this file system."]
}
[@@ocaml.doc
  "The response object for the Microsoft Windows file system used in the [DeleteFileSystem] \
   operation."]

type nonrec delete_file_system_windows_configuration = {
  final_backup_tags : tags option; [@ocaml.doc "A set of tags for your final backup."]
  skip_final_backup : flag option;
      [@ocaml.doc
        "By default, Amazon FSx for Windows takes a final backup on your behalf when the \
         [DeleteFileSystem] operation is invoked. Doing this helps protect you from data loss, and \
         we highly recommend taking the final backup. If you want to skip this backup, use this \
         flag to do so."]
}
[@@ocaml.doc
  "The configuration object for the Microsoft Windows file system used in the [DeleteFileSystem] \
   operation."]

type nonrec delete_file_system_lustre_response = {
  final_backup_tags : tags option; [@ocaml.doc "The set of tags applied to the final backup."]
  final_backup_id : backup_id option; [@ocaml.doc "The ID of the final backup for this file system."]
}
[@@ocaml.doc
  "The response object for the Amazon FSx for Lustre file system being deleted in the \
   [DeleteFileSystem] operation."]

type nonrec delete_file_system_open_zfs_response = {
  final_backup_tags : tags option; [@ocaml.doc ""]
  final_backup_id : backup_id option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The response object for the Amazon FSx for OpenZFS file system that's being deleted in the \
   [DeleteFileSystem] operation."]

type nonrec delete_file_system_response = {
  open_zfs_response : delete_file_system_open_zfs_response option;
      [@ocaml.doc
        "The response object for the OpenZFS file system that's being deleted in the \
         [DeleteFileSystem] operation."]
  lustre_response : delete_file_system_lustre_response option; [@ocaml.doc ""]
  windows_response : delete_file_system_windows_response option; [@ocaml.doc ""]
  lifecycle : file_system_lifecycle option;
      [@ocaml.doc
        "The file system lifecycle for the deletion request. If the [DeleteFileSystem] operation \
         is successful, this status is [DELETING]."]
  file_system_id : file_system_id option;
      [@ocaml.doc "The ID of the file system that's being deleted."]
}
[@@ocaml.doc "The response object for the [DeleteFileSystem] operation."]

type nonrec delete_file_system_lustre_configuration = {
  final_backup_tags : tags option;
      [@ocaml.doc
        "Use if {!type-delete_file_system_lustre_configuration.skip_final_backup} is set to \
         [false], and you want to apply an array of tags to the final backup. If you have set the \
         file system property [CopyTagsToBackups] to true, and you specify one or more \
         {!type-delete_file_system_lustre_configuration.final_backup_tags} when deleting a file \
         system, Amazon FSx will not copy any existing file system tags to the backup."]
  skip_final_backup : flag option;
      [@ocaml.doc
        "Set {!type-delete_file_system_lustre_configuration.skip_final_backup} to false if you \
         want to take a final backup of the file system you are deleting. By default, Amazon FSx \
         will not take a final backup on your behalf when the [DeleteFileSystem] operation is \
         invoked. (Default = true)\n\n\
        \  The [fsx:CreateBackup] permission is required if you set \
         {!type-delete_file_system_lustre_configuration.skip_final_backup} to [false] in order to \
         delete the file system and take a final backup."]
}
[@@ocaml.doc
  "The configuration object for the Amazon FSx for Lustre file system being deleted in the \
   [DeleteFileSystem] operation."]

type nonrec delete_file_system_open_zfs_option =
  | DELETE_CHILD_VOLUMES_AND_SNAPSHOTS [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec delete_file_system_open_zfs_options = delete_file_system_open_zfs_option list
[@@ocaml.doc ""]

type nonrec delete_file_system_open_zfs_configuration = {
  options : delete_file_system_open_zfs_options option;
      [@ocaml.doc
        "To delete a file system if there are child volumes present below the root volume, use the \
         string [DELETE_CHILD_VOLUMES_AND_SNAPSHOTS]. If your file system has child volumes and \
         you don't use this option, the delete request will fail."]
  final_backup_tags : tags option;
      [@ocaml.doc "A list of tags to apply to the file system's final backup."]
  skip_final_backup : flag option;
      [@ocaml.doc
        "By default, Amazon FSx for OpenZFS takes a final backup on your behalf when the \
         [DeleteFileSystem] operation is invoked. Doing this helps protect you from data loss, and \
         we highly recommend taking the final backup. If you want to skip taking a final backup, \
         set this value to [true]."]
}
[@@ocaml.doc
  "The configuration object for the Amazon FSx for OpenZFS file system used in the \
   [DeleteFileSystem] operation."]

type nonrec delete_file_system_request = {
  open_zfs_configuration : delete_file_system_open_zfs_configuration option;
      [@ocaml.doc
        "The configuration object for the OpenZFS file system used in the [DeleteFileSystem] \
         operation."]
  lustre_configuration : delete_file_system_lustre_configuration option; [@ocaml.doc ""]
  windows_configuration : delete_file_system_windows_configuration option; [@ocaml.doc ""]
  client_request_token : client_request_token option;
      [@ocaml.doc
        "A string of up to 63 ASCII characters that Amazon FSx uses to ensure idempotent deletion. \
         This token is automatically filled on your behalf when using the Command Line Interface \
         (CLI) or an Amazon Web Services SDK."]
  file_system_id : file_system_id; [@ocaml.doc "The ID of the file system that you want to delete."]
}
[@@ocaml.doc "The request object for [DeleteFileSystem] operation."]

type nonrec delete_file_cache_response = {
  lifecycle : file_cache_lifecycle option;
      [@ocaml.doc
        "The cache lifecycle for the deletion request. If the [DeleteFileCache] operation is \
         successful, this status is [DELETING]."]
  file_cache_id : file_cache_id option; [@ocaml.doc "The ID of the cache that's being deleted."]
}
[@@ocaml.doc ""]

type nonrec delete_file_cache_request = {
  client_request_token : client_request_token option; [@ocaml.doc ""]
  file_cache_id : file_cache_id; [@ocaml.doc "The ID of the cache that's being deleted."]
}
[@@ocaml.doc ""]

type nonrec delete_data_in_file_system = bool [@@ocaml.doc ""]

type nonrec delete_data_repository_association_response = {
  delete_data_in_file_system : delete_data_in_file_system option;
      [@ocaml.doc
        "Indicates whether data in the file system that corresponds to the data repository \
         association is being deleted. Default is [false]."]
  lifecycle : data_repository_lifecycle option;
      [@ocaml.doc "Describes the lifecycle state of the data repository association being deleted."]
  association_id : data_repository_association_id option;
      [@ocaml.doc "The ID of the data repository association being deleted."]
}
[@@ocaml.doc ""]

type nonrec delete_data_repository_association_request = {
  delete_data_in_file_system : delete_data_in_file_system option;
      [@ocaml.doc
        "Set to [true] to delete the data in the file system that corresponds to the data \
         repository association."]
  client_request_token : client_request_token option; [@ocaml.doc ""]
  association_id : data_repository_association_id;
      [@ocaml.doc "The ID of the data repository association that you want to delete."]
}
[@@ocaml.doc ""]

type nonrec delete_backup_response = {
  lifecycle : backup_lifecycle option;
      [@ocaml.doc
        "The lifecycle status of the backup. If the [DeleteBackup] operation is successful, the \
         status is [DELETED]."]
  backup_id : backup_id option; [@ocaml.doc "The ID of the backup that was deleted."]
}
[@@ocaml.doc "The response object for the [DeleteBackup] operation."]

type nonrec delete_backup_request = {
  client_request_token : client_request_token option;
      [@ocaml.doc
        "A string of up to 63 ASCII characters that Amazon FSx uses to ensure idempotent deletion. \
         This parameter is automatically filled on your behalf when using the CLI or SDK."]
  backup_id : backup_id; [@ocaml.doc "The ID of the backup that you want to delete."]
}
[@@ocaml.doc "The request object for the [DeleteBackup] operation."]

type nonrec backup_restoring = {
  file_system_id : file_system_id option;
      [@ocaml.doc "The ID of a file system being restored from the backup."]
  message : error_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "You can't delete a backup while it's being used to restore a file system."]

type nonrec backup_in_progress = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "Another backup is already under way. Wait for completion before initiating additional backups \
   of this file system."]

type nonrec backup_being_copied = {
  backup_id : backup_id option; [@ocaml.doc ""]
  message : error_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "You can't delete a backup while it's being copied."]

type nonrec data_repository_task_executing = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "An existing data repository task is currently executing on the file system. Wait until the \
   existing task has completed, then create the new task."]

type nonrec data_repository_task_ended = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc "The data repository task could not be canceled because the task has already ended."]

type nonrec create_volume_response = {
  volume : volume option;
      [@ocaml.doc
        "Returned after a successful [CreateVolume] API operation, describing the volume just \
         created."]
}
[@@ocaml.doc ""]

type nonrec create_snaplock_configuration = {
  volume_append_mode_enabled : flag option;
      [@ocaml.doc
        "Enables or disables volume-append mode on an FSx for ONTAP SnapLock volume. Volume-append \
         mode allows you to create WORM-appendable files and write data to them incrementally. The \
         default value is [false]. \n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/worm-state.html#worm-state-append \
         }Volume-append mode}."]
  snaplock_type : snaplock_type;
      [@ocaml.doc
        "Specifies the retention mode of an FSx for ONTAP SnapLock volume. After it is set, it \
         can't be changed. You can choose one of the following retention modes: \n\n\
        \ \n\
         {ul {- [COMPLIANCE]: Files transitioned to write once, read many (WORM) on a Compliance \
         volume can't be deleted until their retention periods expire. This retention mode is used \
         to address government or industry-specific mandates or to protect against ransomware \
         attacks. For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/snaplock-compliance.html }SnapLock \
         Compliance}.} {- [ENTERPRISE]: Files transitioned to WORM on an Enterprise volume can be \
         deleted by authorized users before their retention periods expire using privileged \
         delete. This retention mode is used to advance an organization's data integrity and \
         internal compliance or to test retention settings before using SnapLock Compliance. For \
         more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/snaplock-enterprise.html }SnapLock \
         Enterprise}.}}"]
  retention_period : snaplock_retention_period option;
      [@ocaml.doc "Specifies the retention period of an FSx for ONTAP SnapLock volume."]
  privileged_delete : privileged_delete option;
      [@ocaml.doc
        "Enables, disables, or permanently disables privileged delete on an FSx for ONTAP SnapLock \
         Enterprise volume. Enabling privileged delete allows SnapLock administrators to delete \
         WORM files even if they have active retention periods. [PERMANENTLY_DISABLED] is a \
         terminal state. If privileged delete is permanently disabled on a SnapLock volume, you \
         can't re-enable it. The default value is [DISABLED]. \n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/snaplock-enterprise.html#privileged-delete \
         }Privileged delete}."]
  autocommit_period : autocommit_period option;
      [@ocaml.doc
        "The configuration object for setting the autocommit period of files in an FSx for ONTAP \
         SnapLock volume."]
  audit_log_volume : flag option;
      [@ocaml.doc
        "Enables or disables the audit log volume for an FSx for ONTAP SnapLock volume. The \
         default value is [false]. If you set \
         {!type-create_snaplock_configuration.audit_log_volume} to [true], the SnapLock volume is \
         created as an audit log volume. The minimum retention period for an audit log volume is \
         six months. \n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/how-snaplock-works.html#snaplock-audit-log-volume \
         } SnapLock audit log volumes}."]
}
[@@ocaml.doc "Defines the SnapLock configuration when creating an FSx for ONTAP SnapLock volume."]

type nonrec aggregate_list_multiplier = int [@@ocaml.doc ""]

type nonrec create_aggregate_configuration = {
  constituents_per_aggregate : aggregate_list_multiplier option;
      [@ocaml.doc
        "Used to explicitly set the number of constituents within the FlexGroup per storage \
         aggregate. This field is optional when creating a FlexGroup volume. If unspecified, the \
         default value will be 8. This field cannot be provided when creating a FlexVol volume."]
  aggregates : aggregates option;
      [@ocaml.doc "Used to specify the names of aggregates on which the volume will be created."]
}
[@@ocaml.doc
  "Used to specify the configuration options for an FSx for ONTAP volume's storage aggregate or \
   aggregates."]

type nonrec create_ontap_volume_configuration = {
  size_in_bytes : volume_capacity_bytes option;
      [@ocaml.doc "Specifies the configured size of the volume, in bytes."]
  aggregate_configuration : create_aggregate_configuration option;
      [@ocaml.doc
        "Use to specify configuration options for a volume\226\128\153s storage aggregate or \
         aggregates."]
  volume_style : volume_style option;
      [@ocaml.doc
        "Use to specify the style of an ONTAP volume. FSx for ONTAP offers two styles of volumes \
         that you can use for different purposes, FlexVol and FlexGroup volumes. For more \
         information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/managing-volumes.html#volume-styles \
         }Volume styles} in the Amazon FSx for NetApp ONTAP User Guide."]
  snaplock_configuration : create_snaplock_configuration option;
      [@ocaml.doc "Specifies the SnapLock configuration for an FSx for ONTAP volume."]
  copy_tags_to_backups : flag option;
      [@ocaml.doc
        "A boolean flag indicating whether tags for the volume should be copied to backups. This \
         value defaults to false. If it's set to true, all tags for the volume are copied to all \
         automatic and user-initiated backups where the user doesn't specify tags. If this value \
         is true, and you specify one or more tags, only the specified tags are copied to backups. \
         If you specify one or more tags when creating a user-initiated backup, no tags are copied \
         from the volume, regardless of this value."]
  snapshot_policy : snapshot_policy option;
      [@ocaml.doc
        "Specifies the snapshot policy for the volume. There are three built-in snapshot policies:\n\n\
        \ \n\
         {ul {- [default]: This is the default policy. A maximum of six hourly snapshots taken \
         five minutes past the hour. A maximum of two daily snapshots taken Monday through \
         Saturday at 10 minutes after midnight. A maximum of two weekly snapshots taken every \
         Sunday at 15 minutes after midnight.} {- [default-1weekly]: This policy is the same as \
         the [default] policy except that it only retains one snapshot from the weekly schedule.} \
         {- [none]: This policy does not take any snapshots. This policy can be assigned to \
         volumes to prevent automatic snapshots from being taken.}}\n\
        \ You can also provide the name of a custom policy that you created with the ONTAP CLI or \
         REST API.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/snapshots-ontap.html#snapshot-policies \
         }Snapshot policies} in the Amazon FSx for NetApp ONTAP User Guide."]
  ontap_volume_type : input_ontap_volume_type option;
      [@ocaml.doc
        "Specifies the type of volume you are creating. Valid values are the following:\n\n\
        \ \n\
         {ul {- [RW] specifies a read/write volume. [RW] is the default.} {- [DP] specifies a \
         data-protection volume. A [DP] volume is read-only and can be used as the destination of \
         a NetApp SnapMirror relationship.}}\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/managing-volumes.html#volume-types \
         }Volume types} in the Amazon FSx for NetApp ONTAP User Guide."]
  tiering_policy : tiering_policy option; [@ocaml.doc ""]
  storage_virtual_machine_id : storage_virtual_machine_id;
      [@ocaml.doc "Specifies the ONTAP SVM in which to create the volume."]
  storage_efficiency_enabled : flag option;
      [@ocaml.doc
        "Set to true to enable deduplication, compression, and compaction storage efficiency \
         features on the volume, or set to false to disable them.\n\n\
        \  {!type-create_ontap_volume_configuration.storage_efficiency_enabled} is required when \
         creating a [RW] volume ({!type-create_ontap_volume_configuration.ontap_volume_type} set \
         to [RW])."]
  size_in_megabytes : volume_capacity option;
      [@ocaml.doc
        "Use {!type-create_ontap_volume_configuration.size_in_bytes} instead. Specifies the size \
         of the volume, in megabytes (MB), that you are creating."]
  security_style : security_style option;
      [@ocaml.doc
        "Specifies the security style for the volume. If a volume's security style is not \
         specified, it is automatically set to the root volume's security style. The security \
         style determines the type of permissions that FSx for ONTAP uses to control data access. \
         Specify one of the following values:\n\n\
        \ \n\
         {ul {- [UNIX] if the file system is managed by a UNIX administrator, the majority of \
         users are NFS clients, and an application accessing the data uses a UNIX user as the \
         service account.} {- [NTFS] if the file system is managed by a Windows administrator, the \
         majority of users are SMB clients, and an application accessing the data uses a Windows \
         user as the service account.} {- [MIXED] This is an advanced setting. For more \
         information, see the topic {{: \
         https://docs.netapp.com/us-en/ontap/nfs-admin/security-styles-their-effects-concept.html \
         }What the security styles and their effects are} in the NetApp Documentation Center.}}\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/managing-volumes.html#volume-security-style \
         }Volume security style} in the FSx for ONTAP User Guide."]
  junction_path : junction_path option;
      [@ocaml.doc
        "Specifies the location in the SVM's namespace where the volume is mounted. This parameter \
         is required. The {!type-create_ontap_volume_configuration.junction_path} must have a \
         leading forward slash, such as [/vol3]."]
}
[@@ocaml.doc "Specifies the configuration of the ONTAP volume that you are creating."]

type nonrec create_open_zfs_origin_snapshot_configuration = {
  copy_strategy : open_zfs_copy_strategy;
      [@ocaml.doc
        "Specifies the strategy used when copying data from the snapshot to the new volume. \n\n\
        \ \n\
         {ul {- [CLONE] - The new volume references the data in the origin snapshot. Cloning a \
         snapshot is faster than copying data from the snapshot to a new volume and doesn't \
         consume disk throughput. However, the origin snapshot can't be deleted if there is a \
         volume using its copied data.} {- [FULL_COPY] - Copies all data from the snapshot to the \
         new volume.\n\n\
        \ Specify this option to create the volume from a snapshot on another FSx for OpenZFS file \
         system.}}\n\
        \  The [INCREMENTAL_COPY] option is only for updating an existing volume by using a \
         snapshot from another FSx for OpenZFS file system. For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/APIReference/API_CopySnapshotAndUpdateVolume.html \
         }CopySnapshotAndUpdateVolume}."]
  snapshot_ar_n : resource_ar_n; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The snapshot configuration to use when creating an Amazon FSx for OpenZFS volume from a \
   snapshot."]

type nonrec create_open_zfs_volume_configuration = {
  user_and_group_quotas : open_zfs_user_and_group_quotas option;
      [@ocaml.doc "Configures how much storage users and groups can use on the volume."]
  nfs_exports : open_zfs_nfs_exports option;
      [@ocaml.doc "The configuration object for mounting a Network File System (NFS) file system."]
  read_only : read_only option;
      [@ocaml.doc "A Boolean value indicating whether the volume is read-only."]
  origin_snapshot : create_open_zfs_origin_snapshot_configuration option;
      [@ocaml.doc
        "The configuration object that specifies the snapshot to use as the origin of the data for \
         the volume."]
  copy_tags_to_snapshots : flag option;
      [@ocaml.doc
        "A Boolean value indicating whether tags for the volume should be copied to snapshots. \
         This value defaults to [false]. If this value is set to\194\160[true], and you do not \
         specify any tags, all tags for the original volume are copied over to snapshots. If this \
         value is\194\160set to [true], and you do specify one or more tags, only the specified \
         tags for the original volume are copied over to snapshots. If you specify one or more \
         tags when creating a new snapshot, no tags are copied over from the original volume, \
         regardless of this value."]
  data_compression_type : open_zfs_data_compression_type option;
      [@ocaml.doc
        "Specifies the method used to compress the data on the volume. The compression type is \
         [NONE] by default.\n\n\
        \ \n\
         {ul {- [NONE] - Doesn't compress the data on the volume. [NONE] is the default.} {- \
         [ZSTD] - Compresses the data in the volume using the Zstandard (ZSTD) compression \
         algorithm. ZSTD compression provides a higher level of data compression and higher read \
         throughput performance than LZ4 compression.} {- [LZ4] - Compresses the data in the \
         volume using the LZ4 compression algorithm. LZ4 compression provides a lower level of \
         compression and higher write throughput performance than ZSTD compression.}}\n\
        \ For more information about volume compression types and the performance of your Amazon \
         FSx for OpenZFS file system, see {{: \
         https://docs.aws.amazon.com/fsx/latest/OpenZFSGuide/performance.html#performance-tips-zfs \
         } Tips for maximizing performance} File system and volume settings in the {i Amazon FSx \
         for OpenZFS User Guide}."]
  record_size_ki_b : integer_record_size_ki_b option;
      [@ocaml.doc
        "Specifies the suggested block size for a volume in a ZFS dataset, in kibibytes (KiB). For \
         file systems using the Intelligent-Tiering storage class, valid values are 128, 256, 512, \
         1024, 2048, or 4096 KiB, with a default of 1024 KiB. For all other file systems, valid \
         values are 4, 8, 16, 32, 64, 128, 256, 512, or 1024 KiB, with a default of 128 KiB. We \
         recommend using the default setting for the majority of use cases. Generally, workloads \
         that write in fixed small or large record sizes may benefit from setting a custom record \
         size, like database workloads (small record size) or media streaming workloads (large \
         record size). For additional guidance on when to set a custom record size, see {{: \
         https://docs.aws.amazon.com/fsx/latest/OpenZFSGuide/performance.html#record-size-performance \
         } ZFS Record size} in the {i Amazon FSx for OpenZFS User Guide}."]
  storage_capacity_quota_gi_b : integer_no_max_from_negative_one option;
      [@ocaml.doc
        "Sets the maximum storage size in gibibytes (GiB) for the volume. You can specify a quota \
         that is larger than the storage on the parent volume. A volume quota limits the amount of \
         storage that the volume can consume to the configured amount, but does not guarantee the \
         space will be available on the parent volume. To guarantee quota space, you must also set \
         {!type-create_open_zfs_volume_configuration.storage_capacity_reservation_gi_b}. To {i \
         not} specify a storage capacity quota, set this to [-1]. \n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/OpenZFSGuide/managing-volumes.html#volume-properties \
         }Volume properties} in the {i Amazon FSx for OpenZFS User Guide}."]
  storage_capacity_reservation_gi_b : integer_no_max_from_negative_one option;
      [@ocaml.doc
        "Specifies the amount of storage in gibibytes (GiB) to reserve from the parent volume. \
         Setting {!type-create_open_zfs_volume_configuration.storage_capacity_reservation_gi_b} \
         guarantees that the specified amount of storage space on the parent volume will always be \
         available for the volume. You can't reserve more storage than the parent volume has. To \
         {i not} specify a storage capacity reservation, set this to [0] or [-1]. For more \
         information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/OpenZFSGuide/managing-volumes.html#volume-properties \
         }Volume properties} in the {i Amazon FSx for OpenZFS User Guide}."]
  parent_volume_id : volume_id;
      [@ocaml.doc
        "The ID of the volume to use as the parent volume of the volume that you are creating."]
}
[@@ocaml.doc
  "Specifies the configuration of the Amazon FSx for OpenZFS volume that you are creating."]

type nonrec create_volume_request = {
  open_zfs_configuration : create_open_zfs_volume_configuration option;
      [@ocaml.doc "Specifies the configuration to use when creating the OpenZFS volume."]
  tags : tags option; [@ocaml.doc ""]
  ontap_configuration : create_ontap_volume_configuration option;
      [@ocaml.doc "Specifies the configuration to use when creating the ONTAP volume."]
  name : volume_name; [@ocaml.doc "Specifies the name of the volume that you're creating."]
  volume_type : volume_type;
      [@ocaml.doc
        "Specifies the type of volume to create; [ONTAP] and [OPENZFS] are the only valid volume \
         types."]
  client_request_token : client_request_token option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec create_volume_from_backup_response = {
  volume : volume option;
      [@ocaml.doc
        "Returned after a successful [CreateVolumeFromBackup] API operation, describing the volume \
         just created."]
}
[@@ocaml.doc ""]

type nonrec create_volume_from_backup_request = {
  tags : tags option; [@ocaml.doc ""]
  ontap_configuration : create_ontap_volume_configuration option;
      [@ocaml.doc "Specifies the configuration of the ONTAP volume that you are creating."]
  name : volume_name; [@ocaml.doc "The name of the new volume you're creating."]
  client_request_token : client_request_token option; [@ocaml.doc ""]
  backup_id : backup_id; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec create_svm_active_directory_configuration = {
  self_managed_active_directory_configuration : self_managed_active_directory_configuration option;
      [@ocaml.doc ""]
  net_bios_name : net_bios_alias;
      [@ocaml.doc
        "The NetBIOS name of the Active Directory computer object that will be created for your \
         SVM."]
}
[@@ocaml.doc
  "The configuration that Amazon FSx uses to join the ONTAP storage virtual machine (SVM) to your \
   self-managed (including on-premises) Microsoft Active Directory directory."]

type nonrec create_storage_virtual_machine_response = {
  storage_virtual_machine : storage_virtual_machine option;
      [@ocaml.doc
        "Returned after a successful [CreateStorageVirtualMachine] operation; describes the SVM \
         just created."]
}
[@@ocaml.doc ""]

type nonrec create_storage_virtual_machine_request = {
  root_volume_security_style : storage_virtual_machine_root_volume_security_style option;
      [@ocaml.doc
        "The security style of the root volume of the SVM. Specify one of the following values:\n\n\
        \ \n\
         {ul {- [UNIX] if the file system is managed by a UNIX administrator, the majority of \
         users are NFS clients, and an application accessing the data uses a UNIX user as the \
         service account.} {- [NTFS] if the file system is managed by a Microsoft Windows \
         administrator, the majority of users are SMB clients, and an application accessing the \
         data uses a Microsoft Windows user as the service account.} {- [MIXED] This is an \
         advanced setting. For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/volume-security-style.html }Volume \
         security style} in the Amazon FSx for NetApp ONTAP User Guide.}}"]
  tags : tags option; [@ocaml.doc ""]
  svm_admin_password : admin_password option;
      [@ocaml.doc
        "The password to use when managing the SVM using the NetApp ONTAP CLI or REST API. If you \
         do not specify a password, you can still use the file system's [fsxadmin] user to manage \
         the SVM."]
  name : storage_virtual_machine_name; [@ocaml.doc "The name of the SVM."]
  file_system_id : file_system_id; [@ocaml.doc ""]
  client_request_token : client_request_token option; [@ocaml.doc ""]
  active_directory_configuration : create_svm_active_directory_configuration option;
      [@ocaml.doc
        "Describes the self-managed Microsoft Active Directory to which you want to join the SVM. \
         Joining an Active Directory provides user authentication and access control for SMB \
         clients, including Microsoft Windows and macOS clients accessing the file system."]
}
[@@ocaml.doc ""]

type nonrec active_directory_error_type =
  | INVALID_DOMAIN_STAGE [@ocaml.doc ""]
  | INVALID_NETWORK_TYPE [@ocaml.doc ""]
  | WRONG_VPC [@ocaml.doc ""]
  | INCOMPATIBLE_DOMAIN_MODE [@ocaml.doc ""]
  | DOMAIN_NOT_FOUND [@ocaml.doc ""]
[@@ocaml.doc
  "The type of error relating to Microsoft Active Directory. NOT_FOUND means that no directory was \
   found by specifying the given directory. INCOMPATIBLE_MODE means that the directory specified \
   is not a Microsoft AD directory. WRONG_VPC means that the specified directory isn't accessible \
   from the specified VPC. WRONG_STAGE means that the specified directory isn't currently in the \
   ACTIVE state."]

type nonrec active_directory_error = {
  message : error_message option; [@ocaml.doc ""]
  type_ : active_directory_error_type option; [@ocaml.doc "The type of Active Directory error."]
  active_directory_id : directory_id;
      [@ocaml.doc "The directory ID of the directory that an error pertains to."]
}
[@@ocaml.doc "An Active Directory error."]

type nonrec create_snapshot_response = {
  snapshot : snapshot option; [@ocaml.doc "A description of the snapshot."]
}
[@@ocaml.doc ""]

type nonrec create_snapshot_request = {
  tags : tags option; [@ocaml.doc ""]
  volume_id : volume_id; [@ocaml.doc "The ID of the volume that you are taking a snapshot of."]
  name : snapshot_name; [@ocaml.doc "The name of the snapshot."]
  client_request_token : client_request_token option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec create_file_system_windows_configuration = {
  fsrm_configuration : windows_fsrm_configuration option;
      [@ocaml.doc
        "The File Server Resource Manager (FSRM) configuration that Amazon FSx for Windows File \
         Server uses for the file system. FSRM is disabled by default."]
  disk_iops_configuration : disk_iops_configuration option;
      [@ocaml.doc
        "The SSD IOPS (input/output operations per second) configuration for an Amazon FSx for \
         Windows file system. By default, Amazon FSx automatically provisions 3 IOPS per GiB of \
         storage capacity. You can provision additional IOPS per GiB of storage, up to the maximum \
         limit associated with your chosen throughput capacity."]
  audit_log_configuration : windows_audit_log_create_configuration option;
      [@ocaml.doc
        "The configuration that Amazon FSx for Windows File Server uses to audit and log user \
         accesses of files, folders, and file shares on the Amazon FSx for Windows File Server \
         file system."]
  aliases : alternate_dns_names option;
      [@ocaml.doc
        "An array of one or more DNS alias names that you want to associate with the Amazon FSx \
         file system. Aliases allow you to use existing DNS names to access the data in your \
         Amazon FSx file system. You can associate up to 50 aliases with a file system at any \
         time. You can associate additional DNS aliases after you create the file system using the \
         AssociateFileSystemAliases operation. You can remove DNS aliases from the file system \
         after it is created using the DisassociateFileSystemAliases operation. You only need to \
         specify the alias name in the request payload. For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/WindowsGuide/managing-dns-aliases.html }Managing \
         DNS aliases} and {{: https://docs.aws.amazon.com/fsx/latest/WindowsGuide/dns-aliases.html \
         }Accessing data using DNS aliases}.\n\n\
        \ An alias name has to meet the following requirements:\n\n\
        \ \n\
         {ul {- Formatted as a fully-qualified domain name (FQDN), [hostname.domain], for example, \
         [accounting.example.com].} {- Can contain alphanumeric characters, the underscore (_), \
         and the hyphen (-).} {- Cannot start or end with a hyphen.} {- Can start with a numeric.}}\n\
        \ For DNS alias names, Amazon FSx stores alphabetic characters as lowercase letters (a-z), \
         regardless of how you specify them: as uppercase letters, lowercase letters, or the \
         corresponding letters in escape codes."]
  copy_tags_to_backups : flag option;
      [@ocaml.doc
        "A boolean flag indicating whether tags for the file system should be copied to backups. \
         This value defaults to false. If it's set to true, all tags for the file system are \
         copied to all automatic and user-initiated backups where the user doesn't specify tags. \
         If this value is true, and you specify one or more tags, only the specified tags are \
         copied to backups. If you specify one or more tags when creating a user-initiated backup, \
         no tags are copied from the file system, regardless of this value."]
  automatic_backup_retention_days : automatic_backup_retention_days option;
      [@ocaml.doc
        "The number of days to retain automatic backups. Setting this property to [0] disables \
         automatic backups. You can retain automatic backups for a maximum of 90 days. The default \
         is [30]."]
  daily_automatic_backup_start_time : daily_time option;
      [@ocaml.doc
        "The preferred time to take daily automatic backups, formatted HH:MM in the UTC time zone."]
  weekly_maintenance_start_time : weekly_time option;
      [@ocaml.doc
        "The preferred start time to perform weekly maintenance, formatted d:HH:MM in the UTC time \
         zone, where d is the weekday number, from 1 through 7, beginning with Monday and ending \
         with Sunday."]
  throughput_capacity : megabytes_per_second;
      [@ocaml.doc
        "Sets the throughput capacity of an Amazon FSx file system, measured in megabytes per \
         second (MB/s), in 2 to the {i n}th increments, between 2^3 (8) and 2^11 (2048)."]
  preferred_subnet_id : subnet_id option;
      [@ocaml.doc
        "Required when {!type-create_file_system_windows_configuration.deployment_type} is set to \
         [MULTI_AZ_1]. This specifies the subnet in which you want the preferred file server to be \
         located. For in-Amazon Web Services applications, we recommend that you launch your \
         clients in the same Availability Zone (AZ) as your preferred file server to reduce \
         cross-AZ data transfer costs and minimize latency."]
  deployment_type : windows_deployment_type option;
      [@ocaml.doc
        "Specifies the file system deployment type, valid values are the following:\n\n\
        \ \n\
         {ul {- [MULTI_AZ_1] - Deploys a high availability file system that is configured for \
         Multi-AZ redundancy to tolerate temporary Availability Zone (AZ) unavailability. You can \
         only deploy a Multi-AZ file system in Amazon Web Services Regions that have a minimum of \
         three Availability Zones. Also supports HDD storage type} {- [SINGLE_AZ_1] - (Default) \
         Choose to deploy a file system that is configured for single AZ redundancy.} {- \
         [SINGLE_AZ_2] - The latest generation Single AZ file system. Specifies a file system that \
         is configured for single AZ redundancy and supports HDD storage type.}}\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/WindowsGuide/high-availability-multiAZ.html } \
         Availability and Durability: Single-AZ and Multi-AZ File Systems}."]
  self_managed_active_directory_configuration : self_managed_active_directory_configuration option;
      [@ocaml.doc ""]
  active_directory_id : directory_id option;
      [@ocaml.doc
        "The ID for an existing Amazon Web Services Managed Microsoft Active Directory (AD) \
         instance that the file system should join when it's created."]
}
[@@ocaml.doc
  "The configuration object for the Microsoft Windows file system used in [CreateFileSystem] and \
   [CreateFileSystemFromBackup] operations."]

type nonrec create_file_system_response = {
  file_system : file_system option;
      [@ocaml.doc "The configuration of the file system that was created."]
}
[@@ocaml.doc "The response object returned after the file system is created."]

type nonrec create_file_system_lustre_metadata_configuration = {
  mode : metadata_configuration_mode;
      [@ocaml.doc
        "The metadata configuration mode for provisioning Metadata IOPS for an FSx for Lustre file \
         system using a [PERSISTENT_2] deployment type.\n\n\
        \ \n\
         {ul {- In AUTOMATIC mode (supported only on SSD file systems), FSx for Lustre \
         automatically provisions and scales the number of Metadata IOPS for your file system \
         based on your file system storage capacity.} {- In USER_PROVISIONED mode, you specify the \
         number of Metadata IOPS to provision for your file system.}}"]
  iops : metadata_iops option;
      [@ocaml.doc
        "(USER_PROVISIONED mode only) Specifies the number of Metadata IOPS to provision for the \
         file system. This parameter sets the maximum rate of metadata disk IOPS supported by the \
         file system.\n\n\
        \ \n\
         {ul {- For SSD file systems, valid values are [1500], [3000], [6000], [12000], and \
         multiples of [12000] up to a maximum of [192000].} {- For Intelligent-Tiering file \
         systems, valid values are [6000] and [12000].}}\n\
        \   {!type-create_file_system_lustre_metadata_configuration.iops} doesn\226\128\153t have \
         a default value. If you're using USER_PROVISIONED mode, you can choose to specify a valid \
         value. If you're using AUTOMATIC mode, you cannot specify a value because FSx for Lustre \
         automatically sets the value based on your file system storage capacity."]
}
[@@ocaml.doc
  "The Lustre metadata performance configuration for the creation of an Amazon FSx for Lustre file \
   system using a [PERSISTENT_2] deployment type. The configuration uses a Metadata IOPS value to \
   set the maximum rate of metadata disk IOPS supported by the file system.\n\n\
  \ After creation, the file system supports increasing metadata performance. For more information \
   on Metadata IOPS, see {{: \
   https://docs.aws.amazon.com/fsx/latest/LustreGuide/managing-metadata-performance.html#metadata-configuration \
   }Lustre metadata performance configuration} in the {i Amazon FSx for Lustre User Guide}."]

type nonrec create_file_system_lustre_configuration = {
  data_read_cache_configuration : lustre_read_cache_configuration option;
      [@ocaml.doc
        "Specifies the optional provisioned SSD read cache on FSx for Lustre file systems that use \
         the Intelligent-Tiering storage class. Required when {!type-storage_type} is set to \
         [INTELLIGENT_TIERING]."]
  throughput_capacity : throughput_capacity_mbps option;
      [@ocaml.doc
        "Specifies the throughput of an FSx for Lustre file system using the Intelligent-Tiering \
         storage class, measured in megabytes per second (MBps). Valid values are 4000 MBps or \
         multiples of 4000 MBps. You pay for the amount of throughput that you provision."]
  metadata_configuration : create_file_system_lustre_metadata_configuration option;
      [@ocaml.doc
        "The Lustre metadata performance configuration for the creation of an FSx for Lustre file \
         system using a [PERSISTENT_2] deployment type."]
  root_squash_configuration : lustre_root_squash_configuration option;
      [@ocaml.doc
        "The Lustre root squash configuration used when creating an Amazon FSx for Lustre file \
         system. When enabled, root squash restricts root-level access from clients that try to \
         access your file system as a root user."]
  log_configuration : lustre_log_create_configuration option;
      [@ocaml.doc
        "The Lustre logging configuration used when creating an Amazon FSx for Lustre file system. \
         When logging is enabled, Lustre logs error and warning events for data repositories \
         associated with your file system to Amazon CloudWatch Logs."]
  efa_enabled : flag option;
      [@ocaml.doc
        "(Optional) Specifies whether Elastic Fabric Adapter (EFA) and GPUDirect Storage (GDS) \
         support is enabled for the Amazon FSx for Lustre file system.\n\n\
        \ (Default = [false])"]
  data_compression_type : data_compression_type option;
      [@ocaml.doc
        "Sets the data compression configuration for the file system. \
         {!type-create_file_system_lustre_configuration.data_compression_type} can have the \
         following values:\n\n\
        \ \n\
         {ul {- [NONE] - (Default) Data compression is turned off when the file system is \
         created.} {- [LZ4] - Data compression is turned on with the LZ4 algorithm.}}\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/LustreGuide/data-compression.html }Lustre data \
         compression} in the {i Amazon FSx for Lustre User Guide}."]
  drive_cache_type : drive_cache_type option;
      [@ocaml.doc
        "The type of drive cache used by [PERSISTENT_1] file systems that are provisioned with HDD \
         storage devices. This parameter is required when storage type is HDD. Set this property \
         to [READ] to improve the performance for frequently accessed files by caching up to 20% \
         of the total storage capacity of the file system.\n\n\
        \ This parameter is required when {!type-storage_type} is set to [HDD]."]
  copy_tags_to_backups : flag option;
      [@ocaml.doc
        "(Optional) Not available for use with file systems that are linked to a data repository. \
         A boolean flag indicating whether tags for the file system should be copied to backups. \
         The default value is false. If \
         {!type-create_file_system_lustre_configuration.copy_tags_to_backups} is set to true, all \
         file system tags are copied to all automatic and user-initiated backups when the user \
         doesn't specify any backup-specific tags. If \
         {!type-create_file_system_lustre_configuration.copy_tags_to_backups} is set to true and \
         you specify one or more backup tags, only the specified tags are copied to backups. If \
         you specify one or more tags when creating a user-initiated backup, no tags are copied \
         from the file system, regardless of this value.\n\n\
        \ (Default = [false])\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/LustreGuide/using-backups-fsx.html } Working with \
         backups} in the {i Amazon FSx for Lustre User Guide}."]
  automatic_backup_retention_days : automatic_backup_retention_days option;
      [@ocaml.doc
        "The number of days to retain automatic backups. Setting this property to [0] disables \
         automatic backups. You can retain automatic backups for a maximum of 90 days. The default \
         is [0]."]
  daily_automatic_backup_start_time : daily_time option; [@ocaml.doc ""]
  per_unit_storage_throughput : per_unit_storage_throughput option;
      [@ocaml.doc
        "Required with [PERSISTENT_1] and [PERSISTENT_2] deployment types using an SSD or HDD \
         storage class, provisions the amount of read and write throughput for each 1 tebibyte \
         (TiB) of file system storage capacity, in MB/s/TiB. File system throughput capacity is \
         calculated by multiplying \239\172\129le system storage capacity (TiB) by the \
         {!type-create_file_system_lustre_configuration.per_unit_storage_throughput} (MB/s/TiB). \
         For a 2.4-TiB \239\172\129le system, provisioning 50 MB/s/TiB of \
         {!type-create_file_system_lustre_configuration.per_unit_storage_throughput} yields 120 \
         MB/s of \239\172\129le system throughput. You pay for the amount of throughput that you \
         provision. \n\n\
        \ Valid values:\n\n\
        \ \n\
         {ul {- For [PERSISTENT_1] SSD storage: 50, 100, 200 MB/s/TiB.} {- For [PERSISTENT_1] HDD \
         storage: 12, 40 MB/s/TiB.} {- For [PERSISTENT_2] SSD storage: 125, 250, 500, 1000 \
         MB/s/TiB.}}"]
  auto_import_policy : auto_import_policy_type option;
      [@ocaml.doc
        "(Optional) When you create your file system, your existing S3 objects appear as file and \
         directory listings. Use this parameter to choose how Amazon FSx keeps your file and \
         directory listings up to date as you add or modify objects in your linked S3 bucket. \
         {!type-create_file_system_lustre_configuration.auto_import_policy} can have the following \
         values:\n\n\
        \ \n\
         {ul {- [NONE] - (Default) AutoImport is off. Amazon FSx only updates file and directory \
         listings from the linked S3 bucket when the file system is created. FSx does not update \
         file and directory listings for any new or changed objects after choosing this option.} \
         {- [NEW] - AutoImport is on. Amazon FSx automatically imports directory listings of any \
         new objects added to the linked S3 bucket that do not currently exist in the FSx file \
         system.} {- [NEW_CHANGED] - AutoImport is on. Amazon FSx automatically imports file and \
         directory listings of any new objects added to the S3 bucket and any existing objects \
         that are changed in the S3 bucket after you choose this option.} {- [NEW_CHANGED_DELETED] \
         - AutoImport is on. Amazon FSx automatically imports file and directory listings of any \
         new objects added to the S3 bucket, any existing objects that are changed in the S3 \
         bucket, and any objects that were deleted in the S3 bucket.}}\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/LustreGuide/older-deployment-types.html#legacy-auto-import-from-s3 \
         } Automatically import updates from your S3 bucket}.\n\n\
        \  This parameter is not supported for file systems with a data repository association."]
  deployment_type : lustre_deployment_type option;
      [@ocaml.doc
        "(Optional) Choose [SCRATCH_1] and [SCRATCH_2] deployment types when you need temporary \
         storage and shorter-term processing of data. The [SCRATCH_2] deployment type provides \
         in-transit encryption of data and higher burst throughput capacity than [SCRATCH_1].\n\n\
        \ Choose [PERSISTENT_1] for longer-term storage and for throughput-focused workloads that \
         aren\226\128\153t latency-sensitive. [PERSISTENT_1] supports encryption of data in \
         transit, and is available in all Amazon Web Services Regions in which FSx for Lustre is \
         available.\n\n\
        \ Choose [PERSISTENT_2] for longer-term storage and for latency-sensitive workloads that \
         require the highest levels of IOPS/throughput. [PERSISTENT_2] supports the SSD and \
         Intelligent-Tiering storage classes. You can optionally specify a metadata configuration \
         mode for [PERSISTENT_2] which supports increasing metadata performance. [PERSISTENT_2] is \
         available in a limited number of Amazon Web Services Regions. For more information, and \
         an up-to-date list of Amazon Web Services Regions in which [PERSISTENT_2] is available, \
         see {{: https://docs.aws.amazon.com/fsx/latest/LustreGuide/using-fsx-lustre.html \
         }Deployment and storage class options for FSx for Lustre file systems} in the {i Amazon \
         FSx for Lustre User Guide}.\n\n\
        \  If you choose [PERSISTENT_2], and you set {!type-file_system_type_version} to [2.10], \
         the [CreateFileSystem] operation fails.\n\n\
        \  Encryption of data in transit is automatically turned on when you access [SCRATCH_2], \
         [PERSISTENT_1], and [PERSISTENT_2] file systems from Amazon EC2 instances that support \
         automatic encryption in the Amazon Web Services Regions where they are available. For \
         more information about encryption in transit for FSx for Lustre file systems, see {{: \
         https://docs.aws.amazon.com/fsx/latest/LustreGuide/encryption-in-transit-fsxl.html \
         }Encrypting data in transit} in the {i Amazon FSx for Lustre User Guide}.\n\n\
        \ (Default = [SCRATCH_1])"]
  imported_file_chunk_size : megabytes option;
      [@ocaml.doc
        "(Optional) For files imported from a data repository, this value determines the stripe \
         count and maximum amount of data per file (in MiB) stored on a single physical disk. The \
         maximum number of disks that a single file can be striped across is limited by the total \
         number of disks that make up the file system.\n\n\
        \ The default chunk size is 1,024 MiB (1 GiB) and can go as high as 512,000 MiB (500 GiB). \
         Amazon S3 objects have a maximum size of 5 TB.\n\n\
        \  This parameter is not supported for file systems with a data repository association."]
  export_path : archive_path option;
      [@ocaml.doc
        "(Optional) Specifies the path in the Amazon S3 bucket where the root of your Amazon FSx \
         file system is exported. The path must use the same Amazon S3 bucket as specified in \
         ImportPath. You can provide an optional prefix to which new and changed data is to be \
         exported from your Amazon FSx for Lustre file system. If an \
         {!type-create_file_system_lustre_configuration.export_path} value is not provided, Amazon \
         FSx sets a default export path, [s3://import-bucket/FSxLustre\\[creation-timestamp\\]]. \
         The timestamp is in UTC format, for example \
         [s3://import-bucket/FSxLustre20181105T222312Z].\n\n\
        \ The Amazon S3 export bucket must be the same as the import bucket specified by \
         {!type-create_file_system_lustre_configuration.import_path}. If you specify only a bucket \
         name, such as [s3://import-bucket], you get a 1:1 mapping of file system objects to S3 \
         bucket objects. This mapping means that the input data in S3 is overwritten on export. If \
         you provide a custom prefix in the export path, such as \
         [s3://import-bucket/\\[custom-optional-prefix\\]], Amazon FSx exports the contents of \
         your file system to that export prefix in the Amazon S3 bucket.\n\n\
        \  This parameter is not supported for file systems with a data repository association."]
  import_path : archive_path option;
      [@ocaml.doc
        "(Optional) The path to the Amazon S3 bucket (including the optional prefix) that you're \
         using as the data repository for your Amazon FSx for Lustre file system. The root of your \
         FSx for Lustre file system will be mapped to the root of the Amazon S3 bucket you select. \
         An example is [s3://import-bucket/optional-prefix]. If you specify a prefix after the \
         Amazon S3 bucket name, only object keys with that prefix are loaded into the file \
         system.\n\n\
        \  This parameter is not supported for file systems with a data repository association."]
  weekly_maintenance_start_time : weekly_time option;
      [@ocaml.doc
        "(Optional) The preferred start time to perform weekly maintenance, formatted d:HH:MM in \
         the UTC time zone, where d is the weekday number, from 1 through 7, beginning with Monday \
         and ending with Sunday."]
}
[@@ocaml.doc
  "The Lustre configuration for the file system being created.\n\n\
  \  The following parameters are not supported for file systems with a data repository \
   association created with .\n\n\
  \ \n\
   {ul {- {!type-create_file_system_lustre_configuration.auto_import_policy}} {- \
   {!type-create_file_system_lustre_configuration.export_path}} {- \
   {!type-create_file_system_lustre_configuration.imported_file_chunk_size}} {- \
   {!type-create_file_system_lustre_configuration.import_path}}}"]

type nonrec create_file_system_ontap_configuration = {
  endpoint_ipv6_address_range : ipv6_address_range option;
      [@ocaml.doc
        "(Multi-AZ only) Specifies the IPv6 address range in which the endpoints to access your \
         file system will be created. By default in the Amazon FSx API and Amazon FSx console, \
         Amazon FSx selects an available /118 IP address range for you from one of the VPC's CIDR \
         ranges. You can have overlapping endpoint IP addresses for file systems deployed in the \
         same VPC/route tables, as long as they don't overlap with any subnet."]
  throughput_capacity_per_ha_pair : throughput_capacity_per_ha_pair option;
      [@ocaml.doc
        "Use to choose the throughput capacity per HA pair, rather than the total throughput for \
         the file system. \n\n\
        \ You can define either the \
         {!type-create_file_system_ontap_configuration.throughput_capacity_per_ha_pair} or the \
         {!type-create_file_system_ontap_configuration.throughput_capacity} when creating a file \
         system, but not both.\n\n\
        \ This field and {!type-create_file_system_ontap_configuration.throughput_capacity} are \
         the same for file systems powered by one HA pair.\n\n\
        \ \n\
         {ul {- For [SINGLE_AZ_1] and [MULTI_AZ_1] file systems, valid values are 128, 256, 512, \
         1024, 2048, or 4096 MBps.} {- For [SINGLE_AZ_2], valid values are 1536, 3072, or 6144 \
         MBps.} {- For [MULTI_AZ_2], valid values are 384, 768, 1536, 3072, or 6144 MBps.}}\n\
        \ Amazon FSx responds with an HTTP status code 400 (Bad Request) for the following \
         conditions:\n\n\
        \ \n\
         {ul {- The value of {!type-create_file_system_ontap_configuration.throughput_capacity} \
         and {!type-create_file_system_ontap_configuration.throughput_capacity_per_ha_pair} are \
         not the same value for file systems with one HA pair.} {- The value of deployment type is \
         [SINGLE_AZ_2] and {!type-create_file_system_ontap_configuration.throughput_capacity} / \
         {!type-create_file_system_ontap_configuration.throughput_capacity_per_ha_pair} is not a \
         valid HA pair (a value between 1 and 12).} {- The value of \
         {!type-create_file_system_ontap_configuration.throughput_capacity_per_ha_pair} is not a \
         valid value.}}"]
  ha_pairs : ha_pairs option;
      [@ocaml.doc
        "Specifies how many high-availability (HA) pairs of file servers will power your file \
         system. First-generation file systems are powered by 1 HA pair. Second-generation \
         multi-AZ file systems are powered by 1 HA pair. Second generation single-AZ file systems \
         are powered by up to 12 HA pairs. The default value is 1. The value of this property \
         affects the values of {!type-storage_capacity}, {!type-iops}, and \
         {!type-create_file_system_ontap_configuration.throughput_capacity}. For more information, \
         see {{: \
         https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/administering-file-systems.html#HA-pairs \
         }High-availability (HA) pairs} in the FSx for ONTAP user guide. Block storage protocol \
         support (iSCSI and NVMe over TCP) is disabled on file systems with more than 6 HA pairs. \
         For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/supported-fsx-clients.html#using-block-storage \
         }Using block storage protocols}. \n\n\
        \ Amazon FSx responds with an HTTP status code 400 (Bad Request) for the following \
         conditions:\n\n\
        \ \n\
         {ul {- The value of {!type-create_file_system_ontap_configuration.ha_pairs} is less than \
         1 or greater than 12.} {- The value of \
         {!type-create_file_system_ontap_configuration.ha_pairs} is greater than 1 and the value \
         of {!type-create_file_system_ontap_configuration.deployment_type} is [SINGLE_AZ_1], \
         [MULTI_AZ_1], or [MULTI_AZ_2].}}"]
  weekly_maintenance_start_time : weekly_time option; [@ocaml.doc ""]
  throughput_capacity : megabytes_per_second option;
      [@ocaml.doc
        "Sets the throughput capacity for the file system that you're creating in megabytes per \
         second (MBps). For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/managing-throughput-capacity.html \
         }Managing throughput capacity} in the FSx for ONTAP User Guide.\n\n\
        \ Amazon FSx responds with an HTTP status code 400 (Bad Request) for the following \
         conditions:\n\n\
        \ \n\
         {ul {- The value of {!type-create_file_system_ontap_configuration.throughput_capacity} \
         and {!type-create_file_system_ontap_configuration.throughput_capacity_per_ha_pair} are \
         not the same value.} {- The value of \
         {!type-create_file_system_ontap_configuration.throughput_capacity} when divided by the \
         value of {!type-create_file_system_ontap_configuration.ha_pairs} is outside of the valid \
         range for {!type-create_file_system_ontap_configuration.throughput_capacity}.}}"]
  route_table_ids : route_table_ids option;
      [@ocaml.doc
        "(Multi-AZ only) Specifies the route tables in which Amazon FSx creates the rules for \
         routing traffic to the correct file server. You should specify all virtual private cloud \
         (VPC) route tables associated with the subnets in which your clients are located. By \
         default, Amazon FSx selects your VPC's default route table.\n\n\
        \  Amazon FSx manages these route tables for Multi-AZ file systems using tag-based \
         authentication. These route tables are tagged with [Key: AmazonFSx; Value: \
         ManagedByAmazonFSx]. When creating FSx for ONTAP Multi-AZ file systems using \
         CloudFormation we recommend that you add the [Key: AmazonFSx; Value: ManagedByAmazonFSx] \
         tag manually."]
  preferred_subnet_id : subnet_id option;
      [@ocaml.doc
        "Required when {!type-create_file_system_ontap_configuration.deployment_type} is set to \
         [MULTI_AZ_1] or [MULTI_AZ_2]. This specifies the subnet in which you want the preferred \
         file server to be located."]
  disk_iops_configuration : disk_iops_configuration option;
      [@ocaml.doc "The SSD IOPS configuration for the FSx for ONTAP file system."]
  fsx_admin_password : admin_password option;
      [@ocaml.doc
        "The ONTAP administrative password for the [fsxadmin] user with which you administer your \
         file system using the NetApp ONTAP CLI and REST API."]
  endpoint_ip_address_range : ip_address_range option;
      [@ocaml.doc
        "(Multi-AZ only) Specifies the IPv4 address range in which the endpoints to access your \
         file system will be created. By default in the Amazon FSx API, Amazon FSx selects an \
         unused IP address range for you from the 198.19.* range. By default in the Amazon FSx \
         console, Amazon FSx chooses the last 64 IP addresses from the VPC\226\128\153s primary \
         CIDR range to use as the endpoint IP address range for the file system. You can have \
         overlapping endpoint IP addresses for file systems deployed in the same VPC/route tables, \
         as long as they don't overlap with any subnet."]
  deployment_type : ontap_deployment_type;
      [@ocaml.doc
        "Specifies the FSx for ONTAP file system deployment type to use in creating the file \
         system. \n\n\
        \ \n\
         {ul {- [MULTI_AZ_1] - A high availability file system configured for Multi-AZ redundancy \
         to tolerate temporary Availability Zone (AZ) unavailability. This is a first-generation \
         FSx for ONTAP file system.} {- [MULTI_AZ_2] - A high availability file system configured \
         for Multi-AZ redundancy to tolerate temporary AZ unavailability. This is a \
         second-generation FSx for ONTAP file system.} {- [SINGLE_AZ_1] - A file system configured \
         for Single-AZ redundancy. This is a first-generation FSx for ONTAP file system.} {- \
         [SINGLE_AZ_2] - A file system configured with multiple high-availability (HA) pairs for \
         Single-AZ redundancy. This is a second-generation FSx for ONTAP file system.}}\n\
        \ For information about the use cases for Multi-AZ and Single-AZ deployments, refer to {{: \
         https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/high-availability-AZ.html }Choosing a \
         file system deployment type}."]
  daily_automatic_backup_start_time : daily_time option; [@ocaml.doc ""]
  automatic_backup_retention_days : automatic_backup_retention_days option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The ONTAP configuration properties of the FSx for ONTAP file system that you are creating."]

type nonrec create_file_system_open_zfs_configuration = {
  read_cache_configuration : open_zfs_read_cache_configuration option;
      [@ocaml.doc
        "Specifies the optional provisioned SSD read cache on file systems that use the \
         Intelligent-Tiering storage class."]
  route_table_ids : route_table_ids option;
      [@ocaml.doc
        "(Multi-AZ only) Specifies the route tables in which Amazon FSx creates the rules for \
         routing traffic to the correct file server. You should specify all virtual private cloud \
         (VPC) route tables associated with the subnets in which your clients are located. By \
         default, Amazon FSx selects your VPC's default route table."]
  endpoint_ipv6_address_range : ipv6_address_range option;
      [@ocaml.doc
        "(Multi-AZ only) Specifies the IPv6 address range in which the endpoints to access your \
         file system will be created. By default in the Amazon FSx API and Amazon FSx console, \
         Amazon FSx selects an available /118 IP address range for you from one of the VPC's CIDR \
         ranges. You can have overlapping endpoint IP addresses for file systems deployed in the \
         same VPC/route tables, as long as they don't overlap with any subnet."]
  endpoint_ip_address_range : ip_address_range option;
      [@ocaml.doc
        "(Multi-AZ only) Specifies the IPv4 address range in which the endpoints to access your \
         file system will be created. By default in the Amazon FSx API and Amazon FSx console, \
         Amazon FSx selects an available /28 IP address range for you from one of the VPC's CIDR \
         ranges. You can have overlapping endpoint IP addresses for file systems deployed in the \
         same VPC/route tables, as long as they don't overlap with any subnet."]
  preferred_subnet_id : subnet_id option;
      [@ocaml.doc
        "Required when {!type-create_file_system_open_zfs_configuration.deployment_type} is set to \
         [MULTI_AZ_1]. This specifies the subnet in which you want the preferred file server to be \
         located."]
  root_volume_configuration : open_zfs_create_root_volume_configuration option;
      [@ocaml.doc
        "The configuration Amazon FSx uses when creating the root value of the Amazon FSx for \
         OpenZFS file system. All volumes are children of the root volume."]
  disk_iops_configuration : disk_iops_configuration option; [@ocaml.doc ""]
  weekly_maintenance_start_time : weekly_time option; [@ocaml.doc ""]
  throughput_capacity : megabytes_per_second;
      [@ocaml.doc
        "Specifies the throughput of an Amazon FSx for OpenZFS file system, measured in megabytes \
         per second (MBps). Valid values depend on the \
         {!type-create_file_system_open_zfs_configuration.deployment_type} that you choose, as \
         follows:\n\n\
        \ \n\
         {ul {- For [MULTI_AZ_1] and [SINGLE_AZ_2], valid values are 160, 320, 640, 1280, 2560, \
         3840, 5120, 7680, or 10240 MBps.} {- For [SINGLE_AZ_1], valid values are 64, 128, 256, \
         512, 1024, 2048, 3072, or 4096 MBps.}}\n\
        \ You pay for additional throughput capacity that you provision."]
  deployment_type : open_zfs_deployment_type;
      [@ocaml.doc
        "Specifies the file system deployment type. Valid values are the following:\n\n\
        \ \n\
         {ul {- [MULTI_AZ_1]- Creates file systems with high availability and durability by \
         replicating your data and supporting failover across multiple Availability Zones in the \
         same Amazon Web Services Region.} {- [SINGLE_AZ_HA_2]- Creates file systems with high \
         availability and throughput capacities of 160 - 10,240 MB/s using an NVMe L2ARC cache by \
         deploying a primary and standby file system within the same Availability Zone.} {- \
         [SINGLE_AZ_HA_1]- Creates file systems with high availability and throughput capacities \
         of 64 - 4,096 MB/s by deploying a primary and standby file system within the same \
         Availability Zone.} {- [SINGLE_AZ_2]- Creates file systems with throughput capacities of \
         160 - 10,240 MB/s using an NVMe L2ARC cache that automatically recover within a single \
         Availability Zone.} {- [SINGLE_AZ_1]- Creates file systems with throughput capacities of \
         64 - 4,096 MBs that automatically recover within a single Availability Zone.}}\n\
        \ For a list of which Amazon Web Services Regions each deployment type is available in, \
         see {{: \
         https://docs.aws.amazon.com/fsx/latest/OpenZFSGuide/availability-durability.html#available-aws-regions \
         }Deployment type availability}. For more information on the differences in performance \
         between deployment types, see {{: \
         https://docs.aws.amazon.com/fsx/latest/OpenZFSGuide/performance.html#zfs-fs-performance \
         }File system performance} in the {i Amazon FSx for OpenZFS User Guide}."]
  daily_automatic_backup_start_time : daily_time option; [@ocaml.doc ""]
  copy_tags_to_volumes : flag option;
      [@ocaml.doc
        "A Boolean value indicating whether tags for the file system should be copied to volumes. \
         This value defaults to [false]. If it's set to [true], all tags for the file system are \
         copied to volumes where the user doesn't specify tags. If this value is [true], and you \
         specify one or more tags, only the specified tags are copied to volumes. If you specify \
         one or more tags when creating the volume, no tags are copied from the file system, \
         regardless of this value."]
  copy_tags_to_backups : flag option;
      [@ocaml.doc
        "A Boolean value indicating whether tags for the file system should be copied to backups. \
         This value defaults to [false]. If it's set to [true], all tags for the file system are \
         copied to all automatic and user-initiated backups where the user doesn't specify tags. \
         If this value is [true], and you specify one or more tags, only the specified tags are \
         copied to backups. If you specify one or more tags when creating a user-initiated backup, \
         no tags are copied from the file system, regardless of this value."]
  automatic_backup_retention_days : automatic_backup_retention_days option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The Amazon FSx for OpenZFS configuration properties for the file system that you are creating."]

type nonrec create_file_system_request = {
  network_type : network_type option;
      [@ocaml.doc
        "The network type of the Amazon FSx file system that you are creating. Valid values are \
         [IPV4] (which supports IPv4 only) and [DUAL] (for dual-stack mode, which supports both \
         IPv4 and IPv6). The default is [IPV4]. Supported for FSx for OpenZFS, FSx for ONTAP, and \
         FSx for Windows File Server file systems."]
  open_zfs_configuration : create_file_system_open_zfs_configuration option;
      [@ocaml.doc "The OpenZFS configuration for the file system that's being created."]
  file_system_type_version : file_system_type_version option;
      [@ocaml.doc
        "For FSx for Lustre file systems, sets the Lustre version for the file system that you're \
         creating. Valid values are [2.10], [2.12], and [2.15]:\n\n\
        \ \n\
         {ul {- [2.10] is supported by the Scratch and Persistent_1 Lustre deployment types.} {- \
         [2.12] is supported by all Lustre deployment types, except for [PERSISTENT_2] with a \
         metadata configuration mode.} {- [2.15] is supported by all Lustre deployment types and \
         is recommended for all new file systems.}}\n\
        \ Default value is [2.10], except for the following deployments:\n\n\
        \ \n\
         {ul {- Default value is [2.12] when [DeploymentType] is set to [PERSISTENT_2] without a \
         metadata configuration mode.} {- Default value is [2.15] when [DeploymentType] is set to \
         [PERSISTENT_2] with a metadata configuration mode.}}"]
  ontap_configuration : create_file_system_ontap_configuration option; [@ocaml.doc ""]
  lustre_configuration : create_file_system_lustre_configuration option; [@ocaml.doc ""]
  windows_configuration : create_file_system_windows_configuration option;
      [@ocaml.doc "The Microsoft Windows configuration for the file system that's being created."]
  kms_key_id : kms_key_id option; [@ocaml.doc ""]
  tags : tags option;
      [@ocaml.doc
        "The tags to apply to the file system that's being created. The key value of the [Name] \
         tag appears in the console as the file system name."]
  security_group_ids : security_group_ids option;
      [@ocaml.doc
        "A list of IDs specifying the security groups to apply to all network interfaces created \
         for file system access. This list isn't returned in later requests to describe the file \
         system.\n\n\
        \  You must specify a security group if you are creating a Multi-AZ FSx for ONTAP file \
         system in a VPC subnet that has been shared with you."]
  subnet_ids : subnet_ids;
      [@ocaml.doc
        "Specifies the IDs of the subnets that the file system will be accessible from. For \
         Windows and ONTAP [MULTI_AZ_1] deployment types,provide exactly two subnet IDs, one for \
         the preferred file server and one for the standby file server. You specify one of these \
         subnets as the preferred subnet using the [WindowsConfiguration > PreferredSubnetID] or \
         [OntapConfiguration > PreferredSubnetID] properties. For more information about Multi-AZ \
         file system configuration, see {{: \
         https://docs.aws.amazon.com/fsx/latest/WindowsGuide/high-availability-multiAZ.html } \
         Availability and durability: Single-AZ and Multi-AZ file systems} in the {i Amazon FSx \
         for Windows User Guide} and {{: \
         https://docs.aws.amazon.com/fsx/latest/ONTAPGuide/high-availability-multiAZ.html } \
         Availability and durability} in the {i Amazon FSx for ONTAP User Guide}.\n\n\
        \ For Windows [SINGLE_AZ_1] and [SINGLE_AZ_2] and all Lustre deployment types, provide \
         exactly one subnet ID. The file server is launched in that subnet's Availability Zone."]
  storage_type : storage_type option;
      [@ocaml.doc
        "Sets the storage class for the file system that you're creating. Valid values are [SSD], \
         [HDD], and [INTELLIGENT_TIERING].\n\n\
        \ \n\
         {ul {- Set to [SSD] to use solid state drive storage. SSD is supported on all Windows, \
         Lustre, ONTAP, and OpenZFS deployment types.} {- Set to [HDD] to use hard disk drive \
         storage, which is supported on [SINGLE_AZ_2] and [MULTI_AZ_1] Windows file system \
         deployment types, and on [PERSISTENT_1] Lustre file system deployment types.} {- Set to \
         [INTELLIGENT_TIERING] to use fully elastic, intelligently-tiered storage. \
         Intelligent-Tiering is only available for OpenZFS file systems with the Multi-AZ \
         deployment type and for Lustre file systems with the Persistent_2 deployment type.}}\n\
        \ Default value is [SSD]. For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/WindowsGuide/optimize-fsx-costs.html#storage-type-options \
         } Storage type options} in the {i FSx for Windows File Server User Guide}, {{: \
         https://docs.aws.amazon.com/fsx/latest/LustreGuide/using-fsx-lustre.html#lustre-storage-classes \
         }FSx for Lustre storage classes} in the {i FSx for Lustre User Guide}, and {{: \
         https://docs.aws.amazon.com/fsx/latest/OpenZFSGuide/performance-intelligent-tiering \
         }Working with Intelligent-Tiering} in the {i Amazon FSx for OpenZFS User Guide}."]
  storage_capacity : storage_capacity option;
      [@ocaml.doc
        "Sets the storage capacity of the file system that you're creating, in gibibytes (GiB).\n\n\
        \  {b FSx for Lustre file systems} - The amount of storage capacity that you can configure \
         depends on the value that you set for {!type-create_file_system_request.storage_type} and \
         the Lustre [DeploymentType], as follows:\n\n\
        \ \n\
         {ul {- For [SCRATCH_2], [PERSISTENT_2], and [PERSISTENT_1] deployment types using SSD \
         storage type, the valid values are 1200 GiB, 2400 GiB, and increments of 2400 GiB.} {- \
         For [PERSISTENT_1] HDD file systems, valid values are increments of 6000 GiB for 12 \
         MB/s/TiB file systems and increments of 1800 GiB for 40 MB/s/TiB file systems.} {- For \
         [SCRATCH_1] deployment type, valid values are 1200 GiB, 2400 GiB, and increments of 3600 \
         GiB.}}\n\
        \  {b FSx for ONTAP file systems} - The amount of storage capacity that you can configure \
         depends on the value of the {!type-ha_pairs} property. The minimum value is calculated as \
         1,024 * {!type-ha_pairs} and the maximum is calculated as 524,288 * {!type-ha_pairs}. \n\n\
        \  {b FSx for OpenZFS file systems} - The amount of storage capacity that you can \
         configure is from 64 GiB up to 524,288 GiB (512 TiB).\n\n\
        \  {b FSx for Windows File Server file systems} - The amount of storage capacity that you \
         can configure depends on the value that you set for \
         {!type-create_file_system_request.storage_type} as follows:\n\n\
        \ \n\
         {ul {- For SSD storage, valid values are 32 GiB-65,536 GiB (64 TiB).} {- For HDD storage, \
         valid values are 2000 GiB-65,536 GiB (64 TiB).}}"]
  file_system_type : file_system_type;
      [@ocaml.doc
        "The type of Amazon FSx file system to create. Valid values are [WINDOWS], [LUSTRE], \
         [ONTAP], and [OPENZFS]."]
  client_request_token : client_request_token option;
      [@ocaml.doc
        "A string of up to 63 ASCII characters that Amazon FSx uses to ensure idempotent creation. \
         This string is automatically filled on your behalf when you use the Command Line \
         Interface (CLI) or an Amazon Web Services SDK."]
}
[@@ocaml.doc "The request object used to create a new Amazon FSx file system."]

type nonrec create_file_system_from_backup_response = {
  file_system : file_system option; [@ocaml.doc "A description of the file system."]
}
[@@ocaml.doc "The response object for the [CreateFileSystemFromBackup] operation."]

type nonrec create_file_system_from_backup_request = {
  network_type : network_type option;
      [@ocaml.doc
        "Sets the network type for the Amazon FSx for OpenZFS file system that you're creating \
         from a backup."]
  storage_capacity : storage_capacity option;
      [@ocaml.doc
        "Sets the storage capacity of the OpenZFS file system that you're creating from a backup, \
         in gibibytes (GiB). Valid values are from 64 GiB up to 524,288 GiB (512 TiB). However, \
         the value that you specify must be equal to or greater than the backup's storage capacity \
         value. If you don't use the \
         {!type-create_file_system_from_backup_request.storage_capacity} parameter, the default is \
         the backup's {!type-create_file_system_from_backup_request.storage_capacity} value.\n\n\
        \ If used to create a file system other than OpenZFS, you must provide a value that \
         matches the backup's {!type-create_file_system_from_backup_request.storage_capacity} \
         value. If you provide any other value, Amazon FSx responds with an HTTP status code 400 \
         Bad Request."]
  open_zfs_configuration : create_file_system_open_zfs_configuration option;
      [@ocaml.doc "The OpenZFS configuration for the file system that's being created."]
  file_system_type_version : file_system_type_version option;
      [@ocaml.doc
        "Sets the version for the Amazon FSx for Lustre file system that you're creating from a \
         backup. Valid values are [2.10], [2.12], and [2.15].\n\n\
        \ You can enter a Lustre version that is newer than the backup's \
         {!type-create_file_system_from_backup_request.file_system_type_version} setting. If you \
         don't enter a newer Lustre version, it defaults to the backup's setting."]
  kms_key_id : kms_key_id option; [@ocaml.doc ""]
  storage_type : storage_type option;
      [@ocaml.doc
        "Sets the storage type for the Windows, OpenZFS, or Lustre file system that you're \
         creating from a backup. Valid values are [SSD], [HDD], and [INTELLIGENT_TIERING].\n\n\
        \ \n\
         {ul {- Set to [SSD] to use solid state drive storage. SSD is supported on all Windows and \
         OpenZFS deployment types.} {- Set to [HDD] to use hard disk drive storage. HDD is \
         supported on [SINGLE_AZ_2] and [MULTI_AZ_1] FSx for Windows File Server file system \
         deployment types.} {- Set to [INTELLIGENT_TIERING] to use fully elastic, \
         intelligently-tiered storage. Intelligent-Tiering is only available for OpenZFS file \
         systems with the Multi-AZ deployment type and for Lustre file systems with the \
         Persistent_2 deployment type.}}\n\
        \  The default value is [SSD]. \n\n\
        \  HDD and SSD storage types have different minimum storage capacity requirements. A \
         restored file system's storage capacity is tied to the file system that was backed up. \
         You can create a file system that uses HDD storage from a backup of a file system that \
         used SSD storage if the original SSD file system had a storage capacity of at least 2000 \
         GiB."]
  lustre_configuration : create_file_system_lustre_configuration option; [@ocaml.doc ""]
  windows_configuration : create_file_system_windows_configuration option;
      [@ocaml.doc "The configuration for this Microsoft Windows file system."]
  tags : tags option;
      [@ocaml.doc
        "The tags to be applied to the file system at file system creation. The key value of the \
         [Name] tag appears in the console as the file system name."]
  security_group_ids : security_group_ids option;
      [@ocaml.doc
        "A list of IDs for the security groups that apply to the specified network interfaces \
         created for file system access. These security groups apply to all network interfaces. \
         This value isn't returned in later [DescribeFileSystem] requests."]
  subnet_ids : subnet_ids;
      [@ocaml.doc
        "Specifies the IDs of the subnets that the file system will be accessible from. For \
         Windows [MULTI_AZ_1] file system deployment types, provide exactly two subnet IDs, one \
         for the preferred file server and one for the standby file server. You specify one of \
         these subnets as the preferred subnet using the [WindowsConfiguration > \
         PreferredSubnetID] property.\n\n\
        \ Windows [SINGLE_AZ_1] and [SINGLE_AZ_2] file system deployment types, Lustre file \
         systems, and OpenZFS file systems provide exactly one subnet ID. The file server is \
         launched in that subnet's Availability Zone."]
  client_request_token : client_request_token option;
      [@ocaml.doc
        "A string of up to 63 ASCII characters that Amazon FSx uses to ensure idempotent creation. \
         This string is automatically filled on your behalf when you use the Command Line \
         Interface (CLI) or an Amazon Web Services SDK."]
  backup_id : backup_id; [@ocaml.doc ""]
}
[@@ocaml.doc "The request object for the [CreateFileSystemFromBackup] operation."]

type nonrec create_file_cache_response = {
  file_cache : file_cache_creating option;
      [@ocaml.doc "A description of the cache that was created."]
}
[@@ocaml.doc ""]

type nonrec create_file_cache_lustre_configuration = {
  metadata_configuration : file_cache_lustre_metadata_configuration;
      [@ocaml.doc "The configuration for a Lustre MDT (Metadata Target) storage volume."]
  weekly_maintenance_start_time : weekly_time option; [@ocaml.doc ""]
  deployment_type : file_cache_lustre_deployment_type;
      [@ocaml.doc "Specifies the cache deployment type, which must be [CACHE_1]."]
  per_unit_storage_throughput : per_unit_storage_throughput;
      [@ocaml.doc
        "Provisions the amount of read and write throughput for each 1 tebibyte (TiB) of cache \
         storage capacity, in MB/s/TiB. The only supported value is [1000]."]
}
[@@ocaml.doc "The Amazon File Cache configuration for the cache that you are creating."]

type nonrec create_file_cache_data_repository_associations =
  file_cache_data_repository_association list
[@@ocaml.doc ""]

type nonrec create_file_cache_request = {
  data_repository_associations : create_file_cache_data_repository_associations option;
      [@ocaml.doc
        "A list of up to 8 configurations for data repository associations (DRAs) to be created \
         during the cache creation. The DRAs link the cache to either an Amazon S3 data repository \
         or a Network File System (NFS) data repository that supports the NFSv3 protocol.\n\n\
        \ The DRA configurations must meet the following requirements:\n\n\
        \ \n\
         {ul {- All configurations on the list must be of the same data repository type, either \
         all S3 or all NFS. A cache can't link to different data repository types at the same \
         time.} {- An NFS DRA must link to an NFS file system that supports the NFSv3 protocol.}}\n\
        \ DRA automatic import and automatic export is not supported."]
  lustre_configuration : create_file_cache_lustre_configuration option;
      [@ocaml.doc "The configuration for the Amazon File Cache resource being created."]
  kms_key_id : kms_key_id option;
      [@ocaml.doc
        "Specifies the ID of the Key Management Service (KMS) key to use for encrypting data on an \
         Amazon File Cache. If a {!type-create_file_cache_request.kms_key_id} isn't specified, the \
         Amazon FSx-managed KMS key for your account is used. For more information, see {{: \
         https://docs.aws.amazon.com/kms/latest/APIReference/API_Encrypt.html }Encrypt} in the {i \
         Key Management Service API Reference}."]
  copy_tags_to_data_repository_associations : copy_tags_to_data_repository_associations option;
      [@ocaml.doc
        "A boolean flag indicating whether tags for the cache should be copied to data repository \
         associations. This value defaults to false."]
  tags : tags option; [@ocaml.doc ""]
  security_group_ids : security_group_ids option;
      [@ocaml.doc
        "A list of IDs specifying the security groups to apply to all network interfaces created \
         for Amazon File Cache access. This list isn't returned in later requests to describe the \
         cache."]
  subnet_ids : subnet_ids; [@ocaml.doc ""]
  storage_capacity : storage_capacity;
      [@ocaml.doc
        "The storage capacity of the cache in gibibytes (GiB). Valid values are 1200 GiB, 2400 \
         GiB, and increments of 2400 GiB."]
  file_cache_type_version : file_system_type_version;
      [@ocaml.doc
        "Sets the Lustre version for the cache that you're creating, which must be [2.12]."]
  file_cache_type : file_cache_type;
      [@ocaml.doc "The type of cache that you're creating, which must be [LUSTRE]."]
  client_request_token : client_request_token option;
      [@ocaml.doc
        "An idempotency token for resource creation, in a string of up to 63 ASCII characters. \
         This token is automatically filled on your behalf when you use the Command Line Interface \
         (CLI) or an Amazon Web Services SDK.\n\n\
        \ By using the idempotent operation, you can retry a [CreateFileCache] operation without \
         the risk of creating an extra cache. This approach can be useful when an initial call \
         fails in a way that makes it unclear whether a cache was created. Examples are if a \
         transport level timeout occurred, or your connection was reset. If you use the same \
         client request token and the initial call created a cache, the client receives success as \
         long as the parameters are the same."]
}
[@@ocaml.doc ""]

type nonrec create_data_repository_task_response = {
  data_repository_task : data_repository_task option;
      [@ocaml.doc "The description of the data repository task that you just created."]
}
[@@ocaml.doc ""]

type nonrec create_data_repository_task_request = {
  release_configuration : release_configuration option;
      [@ocaml.doc
        "The configuration that specifies the last accessed time criteria for files that will be \
         released from an Amazon FSx for Lustre file system."]
  capacity_to_release : capacity_to_release option;
      [@ocaml.doc
        "Specifies the amount of data to release, in GiB, by an Amazon File Cache \
         [AUTO_RELEASE_DATA] task that automatically releases files from the cache."]
  tags : tags option; [@ocaml.doc ""]
  client_request_token : client_request_token option; [@ocaml.doc ""]
  report : completion_report;
      [@ocaml.doc
        "Defines whether or not Amazon FSx provides a CompletionReport once the task has \
         completed. A CompletionReport provides a detailed report on the files that Amazon FSx \
         processed that meet the criteria specified by the [Scope] parameter. For more \
         information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/LustreGuide/task-completion-report.html }Working \
         with Task Completion Reports}."]
  file_system_id : file_system_id; [@ocaml.doc ""]
  paths : data_repository_task_paths option;
      [@ocaml.doc
        "A list of paths for the data repository task to use when the task is processed. If a path \
         that you provide isn't valid, the task fails. If you don't provide paths, the default \
         behavior is to export all files to S3 (for export tasks), import all files from S3 (for \
         import tasks), or release all exported files that meet the last accessed time criteria \
         (for release tasks).\n\n\
        \ \n\
         {ul {- For export tasks, the list contains paths on the FSx for Lustre file system from \
         which the files are exported to the Amazon S3 bucket. The default path is the file system \
         root directory. The paths you provide need to be relative to the mount point of the file \
         system. If the mount point is [/mnt/fsx] and [/mnt/fsx/path1] is a directory or file on \
         the file system you want to export, then the path to provide is [path1].} {- For import \
         tasks, the list contains paths in the Amazon S3 bucket from which POSIX metadata changes \
         are imported to the FSx for Lustre file system. The path can be an S3 bucket or prefix in \
         the format [s3://bucket-name/prefix] (where [prefix] is optional).} {- For release tasks, \
         the list contains directory or file paths on the FSx for Lustre file system from which to \
         release exported files. If a directory is specified, files within the directory are \
         released. If a file path is specified, only that file is released. To release all \
         exported files in the file system, specify a forward slash (/) as the path.\n\n\
        \  A file must also meet the last accessed time criteria specified in for the file to be \
         released.}}"]
  type_ : data_repository_task_type;
      [@ocaml.doc
        "Specifies the type of data repository task to create.\n\n\
        \ \n\
         {ul {- [EXPORT_TO_REPOSITORY] tasks export from your Amazon FSx for Lustre file system to \
         a linked data repository.} {- [IMPORT_METADATA_FROM_REPOSITORY] tasks import metadata \
         changes from a linked S3 bucket to your Amazon FSx for Lustre file system.} {- \
         [RELEASE_DATA_FROM_FILESYSTEM] tasks release files in your Amazon FSx for Lustre file \
         system that have been exported to a linked S3 bucket and that meet your specified release \
         criteria.} {- [AUTO_RELEASE_DATA] tasks automatically release files from an Amazon File \
         Cache resource.}}"]
}
[@@ocaml.doc ""]

type nonrec create_data_repository_association_response = {
  association : data_repository_association option;
      [@ocaml.doc "The response object returned after the data repository association is created."]
}
[@@ocaml.doc ""]

type nonrec create_data_repository_association_request = {
  tags : tags option; [@ocaml.doc ""]
  client_request_token : client_request_token option; [@ocaml.doc ""]
  s3 : s3_data_repository_configuration option;
      [@ocaml.doc
        "The configuration for an Amazon S3 data repository linked to an Amazon FSx Lustre file \
         system with a data repository association. The configuration defines which file events \
         (new, changed, or deleted files or directories) are automatically imported from the \
         linked data repository to the file system or automatically exported from the file system \
         to the data repository."]
  imported_file_chunk_size : megabytes option;
      [@ocaml.doc
        "For files imported from a data repository, this value determines the stripe count and \
         maximum amount of data per file (in MiB) stored on a single physical disk. The maximum \
         number of disks that a single file can be striped across is limited by the total number \
         of disks that make up the file system.\n\n\
        \ The default chunk size is 1,024 MiB (1 GiB) and can go as high as 512,000 MiB (500 GiB). \
         Amazon S3 objects have a maximum size of 5 TB."]
  batch_import_meta_data_on_create : batch_import_meta_data_on_create option;
      [@ocaml.doc
        "Set to [true] to run an import data repository task to import metadata from the data \
         repository to the file system after the data repository association is created. Default \
         is [false]."]
  data_repository_path : archive_path;
      [@ocaml.doc
        "The path to the Amazon S3 data repository that will be linked to the file system. The \
         path can be an S3 bucket or prefix in the format [s3://bucket-name/prefix/] (where \
         [prefix] is optional). This path specifies where in the S3 data repository files will be \
         imported from or exported to."]
  file_system_path : namespace option;
      [@ocaml.doc
        "A path on the file system that points to a high-level directory (such as [/ns1/]) or \
         subdirectory (such as [/ns1/subdir/]) that will be mapped 1-1 with \
         {!type-create_data_repository_association_request.data_repository_path}. The leading \
         forward slash in the name is required. Two data repository associations cannot have \
         overlapping file system paths. For example, if a data repository is associated with file \
         system path [/ns1/], then you cannot link another data repository with file system path \
         [/ns1/ns2].\n\n\
        \ This path specifies where in your file system files will be exported from or imported \
         to. This file system directory can be linked to only one Amazon S3 bucket, and no other \
         S3 bucket can be linked to the directory.\n\n\
        \  If you specify only a forward slash ([/]) as the file system path, you can link only \
         one data repository to the file system. You can only specify \"/\" as the file system \
         path for the first data repository associated with a file system."]
  file_system_id : file_system_id; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec create_backup_response = {
  backup : backup option; [@ocaml.doc "A description of the backup."]
}
[@@ocaml.doc "The response object for the [CreateBackup] operation."]

type nonrec create_backup_request = {
  volume_id : volume_id option;
      [@ocaml.doc "(Optional) The ID of the FSx for ONTAP volume to back up."]
  tags : tags option;
      [@ocaml.doc
        "(Optional) The tags to apply to the backup at backup creation. The key value of the \
         [Name] tag appears in the console as the backup name. If you have set [CopyTagsToBackups] \
         to [true], and you specify one or more tags using the [CreateBackup] operation, no \
         existing file system tags are copied from the file system to the backup."]
  client_request_token : client_request_token option;
      [@ocaml.doc
        "(Optional) A string of up to 63 ASCII characters that Amazon FSx uses to ensure \
         idempotent creation. This string is automatically filled on your behalf when you use the \
         Command Line Interface (CLI) or an Amazon Web Services SDK."]
  file_system_id : file_system_id option; [@ocaml.doc "The ID of the file system to back up."]
}
[@@ocaml.doc "The request object for the [CreateBackup] operation."]

type nonrec access_point_policy = string [@@ocaml.doc ""]

type nonrec create_and_attach_s3_access_point_s3_configuration = {
  policy : access_point_policy option;
      [@ocaml.doc
        "Specifies an access policy to associate with the S3 access point configuration. For more \
         information, see {{: \
         https://docs.aws.amazon.com/AmazonS3/latest/userguide/access-points-policies.html \
         }Configuring IAM policies for using access points} in the Amazon Simple Storage Service \
         User Guide."]
  vpc_configuration : s3_access_point_vpc_configuration option;
      [@ocaml.doc
        "If included, Amazon S3 restricts access to this S3 access point to requests made from the \
         specified virtual private cloud (VPC)."]
}
[@@ocaml.doc
  "Used to create an S3 access point that accepts requests only from a virtual private cloud (VPC) \
   to restrict data access to a private network."]

type nonrec create_and_attach_s3_access_point_response = {
  s3_access_point_attachment : s3_access_point_attachment option;
      [@ocaml.doc "Describes the configuration of the S3 access point created."]
}
[@@ocaml.doc ""]

type nonrec create_and_attach_s3_access_point_open_zfs_configuration = {
  file_system_identity : open_zfs_file_system_identity;
      [@ocaml.doc
        "Specifies the file system user identity to use for authorizing file read and write \
         requests that are made using this S3 access point."]
  volume_id : volume_id;
      [@ocaml.doc
        "The ID of the FSx for OpenZFS volume to which you want the S3 access point attached."]
}
[@@ocaml.doc
  "Specifies the FSx for OpenZFS volume that the S3 access point will be attached to, and the file \
   system user identity."]

type nonrec create_and_attach_s3_access_point_ontap_configuration = {
  file_system_identity : ontap_file_system_identity;
      [@ocaml.doc
        "Specifies the file system user identity to use for authorizing file read and write \
         requests that are made using this S3 access point."]
  volume_id : volume_id;
      [@ocaml.doc
        "The ID of the FSx for ONTAP volume to which you want the S3 access point attached."]
}
[@@ocaml.doc
  "Specifies the FSx for ONTAP volume that the S3 access point will be attached to, and the file \
   system user identity."]

type nonrec create_and_attach_s3_access_point_request = {
  s3_access_point : create_and_attach_s3_access_point_s3_configuration option;
      [@ocaml.doc
        "Specifies the virtual private cloud (VPC) configuration if you're creating an access \
         point that is restricted to a VPC. For more information, see {{: \
         https://docs.aws.amazon.com/fsx/latest/OpenZFSGuide/access-points-vpc.html }Creating \
         access points restricted to a virtual private cloud}."]
  ontap_configuration : create_and_attach_s3_access_point_ontap_configuration option;
      [@ocaml.doc ""]
  open_zfs_configuration : create_and_attach_s3_access_point_open_zfs_configuration option;
      [@ocaml.doc
        "Specifies the configuration to use when creating and attaching an S3 access point to an \
         FSx for OpenZFS volume."]
  type_ : s3_access_point_attachment_type;
      [@ocaml.doc "The type of S3 access point you want to create. Only [OpenZFS] is supported."]
  name : s3_access_point_attachment_name;
      [@ocaml.doc "The name you want to assign to this S3 access point."]
  client_request_token : client_request_token option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec access_point_already_owned_by_you = {
  message : error_message option; [@ocaml.doc ""]
  error_code : error_code option;
      [@ocaml.doc
        "An error code indicating that an access point with that name already exists in the Amazon \
         Web Services Region in your Amazon Web Services account."]
}
[@@ocaml.doc
  "An access point with that name already exists in the Amazon Web Services Region in your Amazon \
   Web Services account."]

type nonrec copy_snapshot_and_update_volume_response = {
  administrative_actions : administrative_actions option;
      [@ocaml.doc
        "A list of administrative actions for the file system that are in process or waiting to be \
         processed. Administrative actions describe changes to the Amazon FSx system."]
  lifecycle : volume_lifecycle option; [@ocaml.doc "The lifecycle state of the destination volume."]
  volume_id : volume_id option; [@ocaml.doc "The ID of the volume that you copied the snapshot to."]
}
[@@ocaml.doc ""]

type nonrec copy_snapshot_and_update_volume_request = {
  options : update_open_zfs_volume_options option;
      [@ocaml.doc
        "Confirms that you want to delete data on the destination volume that wasn\226\128\153t \
         there during the previous snapshot replication.\n\n\
        \ Your replication will fail if you don\226\128\153t include an option for a specific type \
         of data and that data is on your destination. For example, if you don\226\128\153t \
         include [DELETE_INTERMEDIATE_SNAPSHOTS] and there are intermediate snapshots on the \
         destination, you can\226\128\153t copy the snapshot.\n\n\
        \ \n\
         {ul {- [DELETE_INTERMEDIATE_SNAPSHOTS] - Deletes snapshots on the destination volume that \
         aren\226\128\153t on the source volume.} {- [DELETE_CLONED_VOLUMES] - Deletes snapshot \
         clones on the destination volume that aren't on the source volume.} {- \
         [DELETE_INTERMEDIATE_DATA] - Overwrites snapshots on the destination volume that \
         don\226\128\153t match the source snapshot that you\226\128\153re copying.}}"]
  copy_strategy : open_zfs_copy_strategy option;
      [@ocaml.doc
        "Specifies the strategy to use when copying data from a snapshot to the volume. \n\n\
        \ \n\
         {ul {- [FULL_COPY] - Copies all data from the snapshot to the volume.} {- \
         [INCREMENTAL_COPY] - Copies only the snapshot data that's changed since the previous \
         replication.}}\n\
        \   [CLONE] isn't a valid copy strategy option for the [CopySnapshotAndUpdateVolume] \
         operation."]
  source_snapshot_ar_n : resource_ar_n; [@ocaml.doc ""]
  volume_id : volume_id;
      [@ocaml.doc "Specifies the ID of the volume that you are copying the snapshot to."]
  client_request_token : client_request_token option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec copy_backup_response = { backup : backup option [@ocaml.doc ""] } [@@ocaml.doc ""]

type nonrec copy_backup_request = {
  tags : tags option; [@ocaml.doc ""]
  copy_tags : flag option;
      [@ocaml.doc
        "A Boolean flag indicating whether tags from the source backup should be copied to the \
         backup copy. This value defaults to [false].\n\n\
        \ If you set {!type-copy_backup_request.copy_tags} to [true] and the source backup has \
         existing tags, you can use the {!type-copy_backup_request.tags} parameter to create new \
         tags, provided that the sum of the source backup tags and the new tags doesn't exceed 50. \
         Both sets of tags are merged. If there are tag conflicts (for example, two tags with the \
         same key but different values), the tags created with the \
         {!type-copy_backup_request.tags} parameter take precedence."]
  kms_key_id : kms_key_id option; [@ocaml.doc ""]
  source_region : region option;
      [@ocaml.doc
        "The source Amazon Web Services Region of the backup. Specifies the Amazon Web Services \
         Region from which the backup is being copied. The source and destination Regions must be \
         in the same Amazon Web Services partition. If you don't specify a Region, \
         {!type-copy_backup_request.source_region} defaults to the Region where the request is \
         sent from (in-Region copy)."]
  source_backup_id : source_backup_id;
      [@ocaml.doc
        "The ID of the source backup. Specifies the ID of the backup that's being copied."]
  client_request_token : client_request_token option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec cancel_data_repository_task_response = {
  task_id : task_id option; [@ocaml.doc "The ID of the task being canceled."]
  lifecycle : data_repository_task_lifecycle option;
      [@ocaml.doc
        "The lifecycle status of the data repository task, as follows:\n\n\
        \ \n\
         {ul {- [PENDING] - Amazon FSx has not started the task.} {- [EXECUTING] - Amazon FSx is \
         processing the task.} {- [FAILED] - Amazon FSx was not able to complete the task. For \
         example, there may be files the task failed to process. The \
         {!type-data_repository_task_failure_details} property provides more information about \
         task failures.} {- [SUCCEEDED] - FSx completed the task successfully.} {- [CANCELED] - \
         Amazon FSx canceled the task and it did not complete.} {- [CANCELING] - FSx is in process \
         of canceling the task.}}"]
}
[@@ocaml.doc ""]

type nonrec cancel_data_repository_task_request = {
  task_id : task_id; [@ocaml.doc "Specifies the data repository task to cancel."]
}
[@@ocaml.doc "Cancels a data repository task."]

type nonrec associate_file_system_aliases_response = {
  aliases : aliases option;
      [@ocaml.doc
        "An array of the DNS aliases that Amazon FSx is associating with the file system."]
}
[@@ocaml.doc
  "The system generated response showing the DNS aliases that Amazon FSx is attempting to \
   associate with the file system. Use the API operation to monitor the status of the aliases \
   Amazon FSx is associating with the file system. It can take up to 2.5 minutes for the alias \
   status to change from [CREATING] to [AVAILABLE]."]

type nonrec associate_file_system_aliases_request = {
  aliases : alternate_dns_names;
      [@ocaml.doc
        "An array of one or more DNS alias names to associate with the file system. The alias name \
         has to comply with the following formatting requirements:\n\n\
        \ \n\
         {ul {- Formatted as a fully-qualified domain name (FQDN), {i  [hostname.domain] }, for \
         example, [accounting.corp.example.com].} {- Can contain alphanumeric characters and the \
         hyphen (-).} {- Cannot start or end with a hyphen.} {- Can start with a numeric.}}\n\
        \ For DNS alias names, Amazon FSx stores alphabetic characters as lowercase letters (a-z), \
         regardless of how you specify them: as uppercase letters, lowercase letters, or the \
         corresponding letters in escape codes."]
  file_system_id : file_system_id;
      [@ocaml.doc
        "Specifies the file system with which you want to associate one or more DNS aliases."]
  client_request_token : client_request_token option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The request object specifying one or more DNS alias names to associate with an Amazon FSx for \
   Windows File Server file system."]
