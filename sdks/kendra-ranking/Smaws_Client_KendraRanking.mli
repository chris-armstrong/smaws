[@@@ocaml.text
"Amazon Kendra Intelligent Ranking uses Amazon Kendra semantic search capabilities to \
 intelligently re-rank a search service's results.\n\n\
 Kendra Ranking client library built on EIO."]

open Types

(** {1:types Types} *)

module Types = Types

(** {1:builders Builders} *)

val make_capacity_units_configuration :
  rescore_capacity_units:rescore_capacity_unit -> unit -> capacity_units_configuration

val make_update_rescore_execution_plan_request :
  ?capacity_units:capacity_units_configuration ->
  ?description:description ->
  ?name:rescore_execution_plan_name ->
  id:rescore_execution_plan_id ->
  unit ->
  update_rescore_execution_plan_request

val make_untag_resource_response : unit -> unit

val make_untag_resource_request :
  tag_keys:tag_key_list -> resource_ar_n:amazon_resource_name -> unit -> untag_resource_request

val make_tag_resource_response : unit -> unit
val make_tag : value:tag_value -> key:tag_key -> unit -> tag

val make_tag_resource_request :
  tags:tag_list -> resource_ar_n:amazon_resource_name -> unit -> tag_resource_request

val make_rescore_result_item :
  ?score:float_ -> ?document_id:document_id -> unit -> rescore_result_item

val make_document :
  ?tokenized_body:body_tokens_list ->
  ?tokenized_title:title_tokens_list ->
  ?body:document_body ->
  ?title:document_title ->
  ?group_id:group_id ->
  original_score:float_ ->
  id:document_id ->
  unit ->
  document

val make_rescore_request :
  documents:document_list ->
  search_query:search_query ->
  rescore_execution_plan_id:rescore_execution_plan_id ->
  unit ->
  rescore_request

val make_rescore_execution_plan_summary :
  ?status:rescore_execution_plan_status ->
  ?updated_at:timestamp ->
  ?created_at:timestamp ->
  ?id:rescore_execution_plan_id ->
  ?name:rescore_execution_plan_name ->
  unit ->
  rescore_execution_plan_summary

val make_list_tags_for_resource_response : ?tags:tag_list -> unit -> list_tags_for_resource_response

val make_list_tags_for_resource_request :
  resource_ar_n:amazon_resource_name -> unit -> list_tags_for_resource_request

val make_list_rescore_execution_plans_response :
  ?next_token:next_token ->
  ?summary_items:rescore_execution_plan_summary_list ->
  unit ->
  list_rescore_execution_plans_response

val make_list_rescore_execution_plans_request :
  ?max_results:max_results_integer_for_list_rescore_execution_plans_request ->
  ?next_token:next_token ->
  unit ->
  list_rescore_execution_plans_request

val make_describe_rescore_execution_plan_response :
  ?error_message:error_message ->
  ?status:rescore_execution_plan_status ->
  ?updated_at:timestamp ->
  ?created_at:timestamp ->
  ?capacity_units:capacity_units_configuration ->
  ?description:description ->
  ?name:rescore_execution_plan_name ->
  ?arn:rescore_execution_plan_arn ->
  ?id:rescore_execution_plan_id ->
  unit ->
  describe_rescore_execution_plan_response

val make_describe_rescore_execution_plan_request :
  id:rescore_execution_plan_id -> unit -> describe_rescore_execution_plan_request

val make_delete_rescore_execution_plan_request :
  id:rescore_execution_plan_id -> unit -> delete_rescore_execution_plan_request

val make_create_rescore_execution_plan_response :
  arn:rescore_execution_plan_arn ->
  id:rescore_execution_plan_id ->
  unit ->
  create_rescore_execution_plan_response

val make_create_rescore_execution_plan_request :
  ?client_token:client_token_name ->
  ?tags:tag_list ->
  ?capacity_units:capacity_units_configuration ->
  ?description:description ->
  name:rescore_execution_plan_name ->
  unit ->
  create_rescore_execution_plan_request
(** {1:operations Operations} *)

module CreateRescoreExecutionPlan : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_rescore_execution_plan_request ->
    ( create_rescore_execution_plan_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `ConflictException of conflict_exception
      | `InternalServerException of internal_server_exception
      | `ServiceQuotaExceededException of service_quota_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_rescore_execution_plan_request ->
    ( create_rescore_execution_plan_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `ConflictException of conflict_exception
      | `InternalServerException of internal_server_exception
      | `ServiceQuotaExceededException of service_quota_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates a rescore execution plan. A rescore execution plan is an Amazon Kendra Intelligent \
   Ranking resource used for provisioning the {!module-Rescore} API. You set the number of \
   capacity units that you require for Amazon Kendra Intelligent Ranking to rescore or re-rank a \
   search service's results.\n\n\
  \ For an example of using the {!module-CreateRescoreExecutionPlan} API, including using the \
   Python and Java SDKs, see {{: \
   https://docs.aws.amazon.com/kendra/latest/dg/search-service-rerank.html }Semantically ranking a \
   search service's results}."]

module DeleteRescoreExecutionPlan : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_rescore_execution_plan_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `ConflictException of conflict_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_rescore_execution_plan_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `ConflictException of conflict_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes a rescore execution plan. A rescore execution plan is an Amazon Kendra Intelligent \
   Ranking resource used for provisioning the {!module-Rescore} API."]

module DescribeRescoreExecutionPlan : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_rescore_execution_plan_request ->
    ( describe_rescore_execution_plan_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_rescore_execution_plan_request ->
    ( describe_rescore_execution_plan_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Gets information about a rescore execution plan. A rescore execution plan is an Amazon Kendra \
   Intelligent Ranking resource used for provisioning the {!module-Rescore} API."]

module ListRescoreExecutionPlans : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_rescore_execution_plans_request ->
    ( list_rescore_execution_plans_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerException of internal_server_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_rescore_execution_plans_request ->
    ( list_rescore_execution_plans_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerException of internal_server_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Lists your rescore execution plans. A rescore execution plan is an Amazon Kendra Intelligent \
   Ranking resource used for provisioning the {!module-Rescore} API."]

module ListTagsForResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceUnavailableException of resource_unavailable_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_tags_for_resource_request ->
    ( list_tags_for_resource_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerException of internal_server_exception
      | `ResourceUnavailableException of resource_unavailable_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_tags_for_resource_request ->
    ( list_tags_for_resource_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerException of internal_server_exception
      | `ResourceUnavailableException of resource_unavailable_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Gets a list of tags associated with a specified resource. A rescore execution plan is an \
   example of a resource that can have tags associated with it."]

module Rescore : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    rescore_request ->
    ( rescore_result,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `ConflictException of conflict_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    rescore_request ->
    ( rescore_result Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `ConflictException of conflict_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Rescores or re-ranks search results from a search service such as OpenSearch (self managed). \
   You use the semantic search capabilities of Amazon Kendra Intelligent Ranking to improve the \
   search service's results."]

module TagResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceUnavailableException of resource_unavailable_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    tag_resource_request ->
    ( tag_resource_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerException of internal_server_exception
      | `ResourceUnavailableException of resource_unavailable_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    tag_resource_request ->
    ( tag_resource_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerException of internal_server_exception
      | `ResourceUnavailableException of resource_unavailable_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Adds a specified tag to a specified rescore execution plan. A rescore execution plan is an \
   Amazon Kendra Intelligent Ranking resource used for provisioning the {!module-Rescore} API. If \
   the tag already exists, the existing value is replaced with the new value."]

module UntagResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceUnavailableException of resource_unavailable_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    untag_resource_request ->
    ( untag_resource_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerException of internal_server_exception
      | `ResourceUnavailableException of resource_unavailable_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    untag_resource_request ->
    ( untag_resource_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerException of internal_server_exception
      | `ResourceUnavailableException of resource_unavailable_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Removes a tag from a rescore execution plan. A rescore execution plan is an Amazon Kendra \
   Intelligent Ranking resource used for provisioning the {!module-Rescore} operation."]

(** {1:serialization Serialization and Deserialization} *)
module UpdateRescoreExecutionPlan : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_rescore_execution_plan_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `ConflictException of conflict_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceQuotaExceededException of service_quota_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_rescore_execution_plan_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `ConflictException of conflict_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceQuotaExceededException of service_quota_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Updates a rescore execution plan. A rescore execution plan is an Amazon Kendra Intelligent \
   Ranking resource used for provisioning the {!module-Rescore} API. You can update the number of \
   capacity units you require for Amazon Kendra Intelligent Ranking to rescore or re-rank a search \
   service's results."]

module Json_serializers = Json_serializers
module Json_deserializers = Json_deserializers
