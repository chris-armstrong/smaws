[@@@ocaml.text
"The AWS Migration Hub API methods help to obtain server and application migration status and \
 integrate your resource-specific migration tool by providing a programmatic interface to \
 Migration Hub.\n\n\
\ Remember that you must set your AWS Migration Hub home region before you call any of these APIs, \
 or a {!Types.type-home_region_not_set_exception} error will be returned. Also, you must make the \
 API calls while in your home region.\n\n\
 Migration Hub client library built on EIO."]

open Types

(** {1:types Types} *)

module Types = Types

(** {1:builders Builders} *)

val make_task :
  ?progress_percent:progress_percent ->
  ?status_detail:status_detail ->
  status:status ->
  unit ->
  task

val make_source_resource :
  ?status_detail:status_detail ->
  ?description:source_resource_description ->
  name:source_resource_name ->
  unit ->
  source_resource

val make_resource_attribute :
  value:resource_attribute_value -> type_:resource_attribute_type -> unit -> resource_attribute

val make_put_resource_attributes_request :
  ?dry_run:dry_run ->
  resource_attribute_list:resource_attribute_list ->
  migration_task_name:migration_task_name ->
  progress_update_stream:progress_update_stream ->
  unit ->
  put_resource_attributes_request

val make_progress_update_stream_summary :
  ?progress_update_stream_name:progress_update_stream -> unit -> progress_update_stream_summary

val make_notify_migration_task_state_request :
  ?dry_run:dry_run ->
  next_update_seconds:next_update_seconds ->
  update_date_time:update_date_time ->
  task:task ->
  migration_task_name:migration_task_name ->
  progress_update_stream:progress_update_stream ->
  unit ->
  notify_migration_task_state_request

val make_notify_application_state_request :
  ?dry_run:dry_run ->
  ?update_date_time:update_date_time ->
  status:application_status ->
  application_id:application_id ->
  unit ->
  notify_application_state_request

val make_migration_task_update :
  ?migration_task_state:task ->
  ?update_type:update_type ->
  ?update_date_time:update_date_time ->
  unit ->
  migration_task_update

val make_migration_task_summary :
  ?update_date_time:update_date_time ->
  ?status_detail:status_detail ->
  ?progress_percent:progress_percent ->
  ?status:status ->
  ?migration_task_name:migration_task_name ->
  ?progress_update_stream:progress_update_stream ->
  unit ->
  migration_task_summary

val make_migration_task :
  ?resource_attribute_list:latest_resource_attribute_list ->
  ?update_date_time:update_date_time ->
  ?task:task ->
  ?migration_task_name:migration_task_name ->
  ?progress_update_stream:progress_update_stream ->
  unit ->
  migration_task

val make_list_source_resources_request :
  ?max_results:max_results_source_resources ->
  ?next_token:token ->
  migration_task_name:migration_task_name ->
  progress_update_stream:progress_update_stream ->
  unit ->
  list_source_resources_request

val make_list_progress_update_streams_request :
  ?max_results:max_results -> ?next_token:token -> unit -> list_progress_update_streams_request

val make_list_migration_tasks_request :
  ?resource_name:resource_name ->
  ?max_results:max_results ->
  ?next_token:token ->
  unit ->
  list_migration_tasks_request

val make_list_migration_task_updates_request :
  ?max_results:max_results ->
  ?next_token:token ->
  migration_task_name:migration_task_name ->
  progress_update_stream:progress_update_stream ->
  unit ->
  list_migration_task_updates_request

val make_discovered_resource :
  ?description:discovered_resource_description ->
  configuration_id:configuration_id ->
  unit ->
  discovered_resource

val make_list_discovered_resources_request :
  ?max_results:max_results_resources ->
  ?next_token:token ->
  migration_task_name:migration_task_name ->
  progress_update_stream:progress_update_stream ->
  unit ->
  list_discovered_resources_request

val make_created_artifact :
  ?description:created_artifact_description ->
  name:created_artifact_name ->
  unit ->
  created_artifact

val make_list_created_artifacts_request :
  ?max_results:max_results_created_artifacts ->
  ?next_token:token ->
  migration_task_name:migration_task_name ->
  progress_update_stream:progress_update_stream ->
  unit ->
  list_created_artifacts_request

val make_application_state :
  ?last_updated_time:update_date_time ->
  ?application_status:application_status ->
  ?application_id:application_id ->
  unit ->
  application_state

val make_list_application_states_request :
  ?max_results:max_results ->
  ?next_token:token ->
  ?application_ids:application_ids ->
  unit ->
  list_application_states_request

val make_import_migration_task_request :
  ?dry_run:dry_run ->
  migration_task_name:migration_task_name ->
  progress_update_stream:progress_update_stream ->
  unit ->
  import_migration_task_request

val make_disassociate_source_resource_request :
  ?dry_run:dry_run ->
  source_resource_name:source_resource_name ->
  migration_task_name:migration_task_name ->
  progress_update_stream:progress_update_stream ->
  unit ->
  disassociate_source_resource_request

val make_disassociate_discovered_resource_request :
  ?dry_run:dry_run ->
  configuration_id:configuration_id ->
  migration_task_name:migration_task_name ->
  progress_update_stream:progress_update_stream ->
  unit ->
  disassociate_discovered_resource_request

val make_disassociate_created_artifact_request :
  ?dry_run:dry_run ->
  created_artifact_name:created_artifact_name ->
  migration_task_name:migration_task_name ->
  progress_update_stream:progress_update_stream ->
  unit ->
  disassociate_created_artifact_request

val make_describe_migration_task_request :
  migration_task_name:migration_task_name ->
  progress_update_stream:progress_update_stream ->
  unit ->
  describe_migration_task_request

val make_describe_application_state_request :
  application_id:application_id -> unit -> describe_application_state_request

val make_delete_progress_update_stream_request :
  ?dry_run:dry_run ->
  progress_update_stream_name:progress_update_stream ->
  unit ->
  delete_progress_update_stream_request

val make_create_progress_update_stream_request :
  ?dry_run:dry_run ->
  progress_update_stream_name:progress_update_stream ->
  unit ->
  create_progress_update_stream_request

val make_associate_source_resource_request :
  ?dry_run:dry_run ->
  source_resource:source_resource ->
  migration_task_name:migration_task_name ->
  progress_update_stream:progress_update_stream ->
  unit ->
  associate_source_resource_request

val make_associate_discovered_resource_request :
  ?dry_run:dry_run ->
  discovered_resource:discovered_resource ->
  migration_task_name:migration_task_name ->
  progress_update_stream:progress_update_stream ->
  unit ->
  associate_discovered_resource_request

val make_associate_created_artifact_request :
  ?dry_run:dry_run ->
  created_artifact:created_artifact ->
  migration_task_name:migration_task_name ->
  progress_update_stream:progress_update_stream ->
  unit ->
  associate_created_artifact_request
(** {1:operations Operations} *)

module AssociateCreatedArtifact : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `DryRunOperation of dry_run_operation
    | `HomeRegionNotSetException of home_region_not_set_exception
    | `InternalServerError of internal_server_error
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceUnavailableException of service_unavailable_exception
    | `ThrottlingException of throttling_exception
    | `UnauthorizedOperation of unauthorized_operation ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    associate_created_artifact_request ->
    ( associate_created_artifact_result,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `DryRunOperation of dry_run_operation
      | `HomeRegionNotSetException of home_region_not_set_exception
      | `InternalServerError of internal_server_error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceUnavailableException of service_unavailable_exception
      | `ThrottlingException of throttling_exception
      | `UnauthorizedOperation of unauthorized_operation ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    associate_created_artifact_request ->
    ( associate_created_artifact_result Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `DryRunOperation of dry_run_operation
      | `HomeRegionNotSetException of home_region_not_set_exception
      | `InternalServerError of internal_server_error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceUnavailableException of service_unavailable_exception
      | `ThrottlingException of throttling_exception
      | `UnauthorizedOperation of unauthorized_operation ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Associates a created artifact of an AWS cloud resource, the target receiving the migration, \
   with the migration task performed by a migration tool. This API has the following traits:\n\n\
  \ \n\
   {ul {- Migration tools can call the {!module-AssociateCreatedArtifact} operation to indicate \
   which AWS artifact is associated with a migration task.} {- The created artifact name must be \
   provided in ARN (Amazon Resource Name) format which will contain information about type and \
   region; for example: [arn:aws:ec2:us-east-1:488216288981:image/ami-6d0ba87b].} {- Examples of \
   the AWS resource behind the created artifact are, AMI's, EC2 instance, or DMS endpoint, etc.}}"]

module AssociateDiscoveredResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `DryRunOperation of dry_run_operation
    | `HomeRegionNotSetException of home_region_not_set_exception
    | `InternalServerError of internal_server_error
    | `InvalidInputException of invalid_input_exception
    | `PolicyErrorException of policy_error_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceUnavailableException of service_unavailable_exception
    | `ThrottlingException of throttling_exception
    | `UnauthorizedOperation of unauthorized_operation ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    associate_discovered_resource_request ->
    ( associate_discovered_resource_result,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `DryRunOperation of dry_run_operation
      | `HomeRegionNotSetException of home_region_not_set_exception
      | `InternalServerError of internal_server_error
      | `InvalidInputException of invalid_input_exception
      | `PolicyErrorException of policy_error_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceUnavailableException of service_unavailable_exception
      | `ThrottlingException of throttling_exception
      | `UnauthorizedOperation of unauthorized_operation ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    associate_discovered_resource_request ->
    ( associate_discovered_resource_result Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `DryRunOperation of dry_run_operation
      | `HomeRegionNotSetException of home_region_not_set_exception
      | `InternalServerError of internal_server_error
      | `InvalidInputException of invalid_input_exception
      | `PolicyErrorException of policy_error_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceUnavailableException of service_unavailable_exception
      | `ThrottlingException of throttling_exception
      | `UnauthorizedOperation of unauthorized_operation ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Associates a discovered resource ID from Application Discovery Service with a migration task."]

module AssociateSourceResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `DryRunOperation of dry_run_operation
    | `InternalServerError of internal_server_error
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceUnavailableException of service_unavailable_exception
    | `ThrottlingException of throttling_exception
    | `UnauthorizedOperation of unauthorized_operation ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    associate_source_resource_request ->
    ( associate_source_resource_result,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `DryRunOperation of dry_run_operation
      | `InternalServerError of internal_server_error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceUnavailableException of service_unavailable_exception
      | `ThrottlingException of throttling_exception
      | `UnauthorizedOperation of unauthorized_operation ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    associate_source_resource_request ->
    ( associate_source_resource_result Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `DryRunOperation of dry_run_operation
      | `InternalServerError of internal_server_error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceUnavailableException of service_unavailable_exception
      | `ThrottlingException of throttling_exception
      | `UnauthorizedOperation of unauthorized_operation ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Associates a source resource with a migration task. For example, the source resource can be a \
   source server, an application, or a migration wave."]

module CreateProgressUpdateStream : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `DryRunOperation of dry_run_operation
    | `HomeRegionNotSetException of home_region_not_set_exception
    | `InternalServerError of internal_server_error
    | `InvalidInputException of invalid_input_exception
    | `ServiceUnavailableException of service_unavailable_exception
    | `ThrottlingException of throttling_exception
    | `UnauthorizedOperation of unauthorized_operation ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_progress_update_stream_request ->
    ( create_progress_update_stream_result,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `DryRunOperation of dry_run_operation
      | `HomeRegionNotSetException of home_region_not_set_exception
      | `InternalServerError of internal_server_error
      | `InvalidInputException of invalid_input_exception
      | `ServiceUnavailableException of service_unavailable_exception
      | `ThrottlingException of throttling_exception
      | `UnauthorizedOperation of unauthorized_operation ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_progress_update_stream_request ->
    ( create_progress_update_stream_result Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `DryRunOperation of dry_run_operation
      | `HomeRegionNotSetException of home_region_not_set_exception
      | `InternalServerError of internal_server_error
      | `InvalidInputException of invalid_input_exception
      | `ServiceUnavailableException of service_unavailable_exception
      | `ThrottlingException of throttling_exception
      | `UnauthorizedOperation of unauthorized_operation ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates a progress update stream which is an AWS resource used for access control as well as a \
   namespace for migration task names that is implicitly linked to your AWS account. It must \
   uniquely identify the migration tool as it is used for all updates made by the tool; however, \
   it does not need to be unique for each AWS account because it is scoped to the AWS account."]

module DeleteProgressUpdateStream : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `DryRunOperation of dry_run_operation
    | `HomeRegionNotSetException of home_region_not_set_exception
    | `InternalServerError of internal_server_error
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceUnavailableException of service_unavailable_exception
    | `ThrottlingException of throttling_exception
    | `UnauthorizedOperation of unauthorized_operation ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_progress_update_stream_request ->
    ( delete_progress_update_stream_result,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `DryRunOperation of dry_run_operation
      | `HomeRegionNotSetException of home_region_not_set_exception
      | `InternalServerError of internal_server_error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceUnavailableException of service_unavailable_exception
      | `ThrottlingException of throttling_exception
      | `UnauthorizedOperation of unauthorized_operation ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_progress_update_stream_request ->
    ( delete_progress_update_stream_result Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `DryRunOperation of dry_run_operation
      | `HomeRegionNotSetException of home_region_not_set_exception
      | `InternalServerError of internal_server_error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceUnavailableException of service_unavailable_exception
      | `ThrottlingException of throttling_exception
      | `UnauthorizedOperation of unauthorized_operation ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes a progress update stream, including all of its tasks, which was previously created as \
   an AWS resource used for access control. This API has the following traits:\n\n\
  \ \n\
   {ul {- The only parameter needed for {!module-DeleteProgressUpdateStream} is the stream name \
   (same as a {!module-CreateProgressUpdateStream} call).} {- The call will return, and a \
   background process will asynchronously delete the stream and all of its resources (tasks, \
   associated resources, resource attributes, created artifacts).} {- If the stream takes time to \
   be deleted, it might still show up on a {!module-ListProgressUpdateStreams} call.} {- \
   {!module-CreateProgressUpdateStream}, {!module-ImportMigrationTask}, \
   {!module-NotifyMigrationTaskState}, and all Associate\\[*\\] APIs related to the tasks \
   belonging to the stream will throw \"InvalidInputException\" if the stream of the same name is \
   in the process of being deleted.} {- Once the stream and all of its resources are deleted, \
   {!module-CreateProgressUpdateStream} for a stream of the same name will succeed, and that \
   stream will be an entirely new logical resource (without any resources associated with the old \
   stream).}}"]

module DescribeApplicationState : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `HomeRegionNotSetException of home_region_not_set_exception
    | `InternalServerError of internal_server_error
    | `InvalidInputException of invalid_input_exception
    | `PolicyErrorException of policy_error_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceUnavailableException of service_unavailable_exception
    | `ThrottlingException of throttling_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_application_state_request ->
    ( describe_application_state_result,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `HomeRegionNotSetException of home_region_not_set_exception
      | `InternalServerError of internal_server_error
      | `InvalidInputException of invalid_input_exception
      | `PolicyErrorException of policy_error_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceUnavailableException of service_unavailable_exception
      | `ThrottlingException of throttling_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_application_state_request ->
    ( describe_application_state_result Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `HomeRegionNotSetException of home_region_not_set_exception
      | `InternalServerError of internal_server_error
      | `InvalidInputException of invalid_input_exception
      | `PolicyErrorException of policy_error_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceUnavailableException of service_unavailable_exception
      | `ThrottlingException of throttling_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Gets the migration status of an application."]

module DescribeMigrationTask : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `HomeRegionNotSetException of home_region_not_set_exception
    | `InternalServerError of internal_server_error
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceUnavailableException of service_unavailable_exception
    | `ThrottlingException of throttling_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_migration_task_request ->
    ( describe_migration_task_result,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `HomeRegionNotSetException of home_region_not_set_exception
      | `InternalServerError of internal_server_error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceUnavailableException of service_unavailable_exception
      | `ThrottlingException of throttling_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_migration_task_request ->
    ( describe_migration_task_result Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `HomeRegionNotSetException of home_region_not_set_exception
      | `InternalServerError of internal_server_error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceUnavailableException of service_unavailable_exception
      | `ThrottlingException of throttling_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Retrieves a list of all attributes associated with a specific migration task."]

module DisassociateCreatedArtifact : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `DryRunOperation of dry_run_operation
    | `HomeRegionNotSetException of home_region_not_set_exception
    | `InternalServerError of internal_server_error
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceUnavailableException of service_unavailable_exception
    | `ThrottlingException of throttling_exception
    | `UnauthorizedOperation of unauthorized_operation ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    disassociate_created_artifact_request ->
    ( disassociate_created_artifact_result,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `DryRunOperation of dry_run_operation
      | `HomeRegionNotSetException of home_region_not_set_exception
      | `InternalServerError of internal_server_error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceUnavailableException of service_unavailable_exception
      | `ThrottlingException of throttling_exception
      | `UnauthorizedOperation of unauthorized_operation ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    disassociate_created_artifact_request ->
    ( disassociate_created_artifact_result Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `DryRunOperation of dry_run_operation
      | `HomeRegionNotSetException of home_region_not_set_exception
      | `InternalServerError of internal_server_error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceUnavailableException of service_unavailable_exception
      | `ThrottlingException of throttling_exception
      | `UnauthorizedOperation of unauthorized_operation ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Disassociates a created artifact of an AWS resource with a migration task performed by a \
   migration tool that was previously associated. This API has the following traits:\n\n\
  \ \n\
   {ul {- A migration user can call the [DisassociateCreatedArtifacts] operation to disassociate a \
   created AWS Artifact from a migration task.} {- The created artifact name must be provided in \
   ARN (Amazon Resource Name) format which will contain information about type and region; for \
   example: [arn:aws:ec2:us-east-1:488216288981:image/ami-6d0ba87b].} {- Examples of the AWS \
   resource behind the created artifact are, AMI's, EC2 instance, or RDS instance, etc.}}"]

module DisassociateDiscoveredResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `DryRunOperation of dry_run_operation
    | `HomeRegionNotSetException of home_region_not_set_exception
    | `InternalServerError of internal_server_error
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceUnavailableException of service_unavailable_exception
    | `ThrottlingException of throttling_exception
    | `UnauthorizedOperation of unauthorized_operation ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    disassociate_discovered_resource_request ->
    ( disassociate_discovered_resource_result,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `DryRunOperation of dry_run_operation
      | `HomeRegionNotSetException of home_region_not_set_exception
      | `InternalServerError of internal_server_error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceUnavailableException of service_unavailable_exception
      | `ThrottlingException of throttling_exception
      | `UnauthorizedOperation of unauthorized_operation ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    disassociate_discovered_resource_request ->
    ( disassociate_discovered_resource_result Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `DryRunOperation of dry_run_operation
      | `HomeRegionNotSetException of home_region_not_set_exception
      | `InternalServerError of internal_server_error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceUnavailableException of service_unavailable_exception
      | `ThrottlingException of throttling_exception
      | `UnauthorizedOperation of unauthorized_operation ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Disassociate an Application Discovery Service discovered resource from a migration task."]

module DisassociateSourceResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `DryRunOperation of dry_run_operation
    | `InternalServerError of internal_server_error
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceUnavailableException of service_unavailable_exception
    | `ThrottlingException of throttling_exception
    | `UnauthorizedOperation of unauthorized_operation ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    disassociate_source_resource_request ->
    ( disassociate_source_resource_result,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `DryRunOperation of dry_run_operation
      | `InternalServerError of internal_server_error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceUnavailableException of service_unavailable_exception
      | `ThrottlingException of throttling_exception
      | `UnauthorizedOperation of unauthorized_operation ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    disassociate_source_resource_request ->
    ( disassociate_source_resource_result Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `DryRunOperation of dry_run_operation
      | `InternalServerError of internal_server_error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceUnavailableException of service_unavailable_exception
      | `ThrottlingException of throttling_exception
      | `UnauthorizedOperation of unauthorized_operation ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Removes the association between a source resource and a migration task."]

module ImportMigrationTask : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `DryRunOperation of dry_run_operation
    | `HomeRegionNotSetException of home_region_not_set_exception
    | `InternalServerError of internal_server_error
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceUnavailableException of service_unavailable_exception
    | `ThrottlingException of throttling_exception
    | `UnauthorizedOperation of unauthorized_operation ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    import_migration_task_request ->
    ( import_migration_task_result,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `DryRunOperation of dry_run_operation
      | `HomeRegionNotSetException of home_region_not_set_exception
      | `InternalServerError of internal_server_error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceUnavailableException of service_unavailable_exception
      | `ThrottlingException of throttling_exception
      | `UnauthorizedOperation of unauthorized_operation ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    import_migration_task_request ->
    ( import_migration_task_result Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `DryRunOperation of dry_run_operation
      | `HomeRegionNotSetException of home_region_not_set_exception
      | `InternalServerError of internal_server_error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceUnavailableException of service_unavailable_exception
      | `ThrottlingException of throttling_exception
      | `UnauthorizedOperation of unauthorized_operation ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Registers a new migration task which represents a server, database, etc., being migrated to AWS \
   by a migration tool.\n\n\
  \ This API is a prerequisite to calling the {!module-NotifyMigrationTaskState} API as the \
   migration tool must first register the migration task with Migration Hub."]

module ListApplicationStates : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `HomeRegionNotSetException of home_region_not_set_exception
    | `InternalServerError of internal_server_error
    | `InvalidInputException of invalid_input_exception
    | `ServiceUnavailableException of service_unavailable_exception
    | `ThrottlingException of throttling_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_application_states_request ->
    ( list_application_states_result,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `HomeRegionNotSetException of home_region_not_set_exception
      | `InternalServerError of internal_server_error
      | `InvalidInputException of invalid_input_exception
      | `ServiceUnavailableException of service_unavailable_exception
      | `ThrottlingException of throttling_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_application_states_request ->
    ( list_application_states_result Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `HomeRegionNotSetException of home_region_not_set_exception
      | `InternalServerError of internal_server_error
      | `InvalidInputException of invalid_input_exception
      | `ServiceUnavailableException of service_unavailable_exception
      | `ThrottlingException of throttling_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Lists all the migration statuses for your applications. If you use the optional \
   {!Types.type-list_application_states_request.application_ids} parameter, only the migration \
   statuses for those applications will be returned."]

module ListCreatedArtifacts : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `HomeRegionNotSetException of home_region_not_set_exception
    | `InternalServerError of internal_server_error
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceUnavailableException of service_unavailable_exception
    | `ThrottlingException of throttling_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_created_artifacts_request ->
    ( list_created_artifacts_result,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `HomeRegionNotSetException of home_region_not_set_exception
      | `InternalServerError of internal_server_error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceUnavailableException of service_unavailable_exception
      | `ThrottlingException of throttling_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_created_artifacts_request ->
    ( list_created_artifacts_result Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `HomeRegionNotSetException of home_region_not_set_exception
      | `InternalServerError of internal_server_error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceUnavailableException of service_unavailable_exception
      | `ThrottlingException of throttling_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Lists the created artifacts attached to a given migration task in an update stream. This API \
   has the following traits:\n\n\
  \ \n\
   {ul {- Gets the list of the created artifacts while migration is taking place.} {- Shows the \
   artifacts created by the migration tool that was associated by the \
   {!module-AssociateCreatedArtifact} API.} {- Lists created artifacts in a paginated interface.}}"]

module ListDiscoveredResources : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `HomeRegionNotSetException of home_region_not_set_exception
    | `InternalServerError of internal_server_error
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceUnavailableException of service_unavailable_exception
    | `ThrottlingException of throttling_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_discovered_resources_request ->
    ( list_discovered_resources_result,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `HomeRegionNotSetException of home_region_not_set_exception
      | `InternalServerError of internal_server_error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceUnavailableException of service_unavailable_exception
      | `ThrottlingException of throttling_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_discovered_resources_request ->
    ( list_discovered_resources_result Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `HomeRegionNotSetException of home_region_not_set_exception
      | `InternalServerError of internal_server_error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceUnavailableException of service_unavailable_exception
      | `ThrottlingException of throttling_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Lists discovered resources associated with the given {!Types.type-migration_task}."]

module ListMigrationTaskUpdates : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerError of internal_server_error
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceUnavailableException of service_unavailable_exception
    | `ThrottlingException of throttling_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_migration_task_updates_request ->
    ( list_migration_task_updates_result,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerError of internal_server_error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceUnavailableException of service_unavailable_exception
      | `ThrottlingException of throttling_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_migration_task_updates_request ->
    ( list_migration_task_updates_result Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerError of internal_server_error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceUnavailableException of service_unavailable_exception
      | `ThrottlingException of throttling_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This is a paginated API that returns all the migration-task states for the specified \
   {!Types.type-list_migration_task_updates_request.migration_task_name} and \
   {!Types.type-list_migration_task_updates_request.progress_update_stream}."]

module ListMigrationTasks : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `HomeRegionNotSetException of home_region_not_set_exception
    | `InternalServerError of internal_server_error
    | `InvalidInputException of invalid_input_exception
    | `PolicyErrorException of policy_error_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceUnavailableException of service_unavailable_exception
    | `ThrottlingException of throttling_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_migration_tasks_request ->
    ( list_migration_tasks_result,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `HomeRegionNotSetException of home_region_not_set_exception
      | `InternalServerError of internal_server_error
      | `InvalidInputException of invalid_input_exception
      | `PolicyErrorException of policy_error_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceUnavailableException of service_unavailable_exception
      | `ThrottlingException of throttling_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_migration_tasks_request ->
    ( list_migration_tasks_result Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `HomeRegionNotSetException of home_region_not_set_exception
      | `InternalServerError of internal_server_error
      | `InvalidInputException of invalid_input_exception
      | `PolicyErrorException of policy_error_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceUnavailableException of service_unavailable_exception
      | `ThrottlingException of throttling_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Lists all, or filtered by resource name, migration tasks associated with the user account \
   making this call. This API has the following traits:\n\n\
  \ \n\
   {ul {- Can show a summary list of the most recent migration tasks.} {- Can show a summary list \
   of migration tasks associated with a given discovered resource.} {- Lists migration tasks in a \
   paginated interface.}}"]

module ListProgressUpdateStreams : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `HomeRegionNotSetException of home_region_not_set_exception
    | `InternalServerError of internal_server_error
    | `InvalidInputException of invalid_input_exception
    | `ServiceUnavailableException of service_unavailable_exception
    | `ThrottlingException of throttling_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_progress_update_streams_request ->
    ( list_progress_update_streams_result,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `HomeRegionNotSetException of home_region_not_set_exception
      | `InternalServerError of internal_server_error
      | `InvalidInputException of invalid_input_exception
      | `ServiceUnavailableException of service_unavailable_exception
      | `ThrottlingException of throttling_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_progress_update_streams_request ->
    ( list_progress_update_streams_result Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `HomeRegionNotSetException of home_region_not_set_exception
      | `InternalServerError of internal_server_error
      | `InvalidInputException of invalid_input_exception
      | `ServiceUnavailableException of service_unavailable_exception
      | `ThrottlingException of throttling_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Lists progress update streams associated with the user account making this call."]

module ListSourceResources : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerError of internal_server_error
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceUnavailableException of service_unavailable_exception
    | `ThrottlingException of throttling_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_source_resources_request ->
    ( list_source_resources_result,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerError of internal_server_error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceUnavailableException of service_unavailable_exception
      | `ThrottlingException of throttling_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_source_resources_request ->
    ( list_source_resources_result Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerError of internal_server_error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceUnavailableException of service_unavailable_exception
      | `ThrottlingException of throttling_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Lists all the source resource that are associated with the specified \
   {!Types.type-list_source_resources_request.migration_task_name} and \
   {!Types.type-list_source_resources_request.progress_update_stream}."]

module NotifyApplicationState : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `DryRunOperation of dry_run_operation
    | `HomeRegionNotSetException of home_region_not_set_exception
    | `InternalServerError of internal_server_error
    | `InvalidInputException of invalid_input_exception
    | `PolicyErrorException of policy_error_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceUnavailableException of service_unavailable_exception
    | `ThrottlingException of throttling_exception
    | `UnauthorizedOperation of unauthorized_operation ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    notify_application_state_request ->
    ( notify_application_state_result,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `DryRunOperation of dry_run_operation
      | `HomeRegionNotSetException of home_region_not_set_exception
      | `InternalServerError of internal_server_error
      | `InvalidInputException of invalid_input_exception
      | `PolicyErrorException of policy_error_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceUnavailableException of service_unavailable_exception
      | `ThrottlingException of throttling_exception
      | `UnauthorizedOperation of unauthorized_operation ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    notify_application_state_request ->
    ( notify_application_state_result Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `DryRunOperation of dry_run_operation
      | `HomeRegionNotSetException of home_region_not_set_exception
      | `InternalServerError of internal_server_error
      | `InvalidInputException of invalid_input_exception
      | `PolicyErrorException of policy_error_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceUnavailableException of service_unavailable_exception
      | `ThrottlingException of throttling_exception
      | `UnauthorizedOperation of unauthorized_operation ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Sets the migration state of an application. For a given application identified by the value \
   passed to {!Types.type-notify_application_state_request.application_id}, its status is set or \
   updated by passing one of three values to \
   {!Types.type-notify_application_state_request.status}: [NOT_STARTED | IN_PROGRESS | COMPLETED]."]

module NotifyMigrationTaskState : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `DryRunOperation of dry_run_operation
    | `HomeRegionNotSetException of home_region_not_set_exception
    | `InternalServerError of internal_server_error
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceUnavailableException of service_unavailable_exception
    | `ThrottlingException of throttling_exception
    | `UnauthorizedOperation of unauthorized_operation ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    notify_migration_task_state_request ->
    ( notify_migration_task_state_result,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `DryRunOperation of dry_run_operation
      | `HomeRegionNotSetException of home_region_not_set_exception
      | `InternalServerError of internal_server_error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceUnavailableException of service_unavailable_exception
      | `ThrottlingException of throttling_exception
      | `UnauthorizedOperation of unauthorized_operation ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    notify_migration_task_state_request ->
    ( notify_migration_task_state_result Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `DryRunOperation of dry_run_operation
      | `HomeRegionNotSetException of home_region_not_set_exception
      | `InternalServerError of internal_server_error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceUnavailableException of service_unavailable_exception
      | `ThrottlingException of throttling_exception
      | `UnauthorizedOperation of unauthorized_operation ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Notifies Migration Hub of the current status, progress, or other detail regarding a migration \
   task. This API has the following traits:\n\n\
  \ \n\
   {ul {- Migration tools will call the {!module-NotifyMigrationTaskState} API to share the latest \
   progress and status.} {- {!Types.type-notify_migration_task_state_request.migration_task_name} \
   is used for addressing updates to the correct target.} {- \
   {!Types.type-notify_migration_task_state_request.progress_update_stream} is used for access \
   control and to provide a namespace for each migration tool.}}"]

(** {1:serialization Serialization and Deserialization} *)
module PutResourceAttributes : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `DryRunOperation of dry_run_operation
    | `HomeRegionNotSetException of home_region_not_set_exception
    | `InternalServerError of internal_server_error
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceUnavailableException of service_unavailable_exception
    | `ThrottlingException of throttling_exception
    | `UnauthorizedOperation of unauthorized_operation ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    put_resource_attributes_request ->
    ( put_resource_attributes_result,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `DryRunOperation of dry_run_operation
      | `HomeRegionNotSetException of home_region_not_set_exception
      | `InternalServerError of internal_server_error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceUnavailableException of service_unavailable_exception
      | `ThrottlingException of throttling_exception
      | `UnauthorizedOperation of unauthorized_operation ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    put_resource_attributes_request ->
    ( put_resource_attributes_result Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `DryRunOperation of dry_run_operation
      | `HomeRegionNotSetException of home_region_not_set_exception
      | `InternalServerError of internal_server_error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceUnavailableException of service_unavailable_exception
      | `ThrottlingException of throttling_exception
      | `UnauthorizedOperation of unauthorized_operation ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Provides identifying details of the resource being migrated so that it can be associated in the \
   Application Discovery Service repository. This association occurs asynchronously after \
   {!module-PutResourceAttributes} returns.\n\n\
  \  \n\
   {ul {- Keep in mind that subsequent calls to PutResourceAttributes will override previously \
   stored attributes. For example, if it is first called with a MAC address, but later, it is \
   desired to {i add} an IP address, it will then be required to call it with {i both} the IP and \
   MAC addresses to prevent overriding the MAC address.} {- Note the instructions regarding the \
   special use case of the {{: \
   https://docs.aws.amazon.com/migrationhub/latest/ug/API_PutResourceAttributes.html#migrationhub-PutResourceAttributes-request-ResourceAttributeList \
   } [resource_attribute_list] } parameter when specifying any \"VM\" related value.}}\n\
  \   Because this is an asynchronous call, it will always return 200, whether an association \
   occurs or not. To confirm if an association was found based on the provided details, call \
   {!module-ListDiscoveredResources}."]

module Json_serializers = Json_serializers
module Json_deserializers = Json_deserializers
