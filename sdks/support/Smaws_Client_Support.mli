[@@@ocaml.text
"The {i Amazon Web Services Support API Reference} is intended for programmers who need detailed \
 information about the Amazon Web Services Support operations and data types. You can use the API \
 to manage your support cases programmatically. The Amazon Web Services Support API uses HTTP \
 methods that return results in JSON format.\n\n\
\  \n\
 {ul {- You must have a Business, Enterprise On-Ramp, or Enterprise Support plan to use the Amazon \
 Web Services Support API.} {- If you call the Amazon Web Services Support API from an account \
 that doesn't have a Business, Enterprise On-Ramp, or Enterprise Support plan, the \
 [SubscriptionRequiredException] error message appears. For information about changing your \
 support plan, see {{: http://aws.amazon.com/premiumsupport/ }Amazon Web Services Support}.}}\n\
\  You can also use the Amazon Web Services Support API to access features for {{: \
 http://aws.amazon.com/premiumsupport/trustedadvisor/ }Trusted Advisor}. You can return a list of \
 checks and their descriptions, get check results, specify checks to refresh, and get the refresh \
 status of checks.\n\n\
\ You can manage your support cases with the following Amazon Web Services Support API operations:\n\n\
\ \n\
 {ul {- The {!module-CreateCase}, {!module-DescribeCases}, {!module-DescribeAttachment}, and \
 {!module-ResolveCase} operations create Amazon Web Services Support cases, retrieve information \
 about cases, and resolve cases.} {- The {!module-DescribeCommunications}, \
 {!module-AddCommunicationToCase}, and {!module-AddAttachmentsToSet} operations retrieve and add \
 communications and attachments to Amazon Web Services Support cases.} {- The \
 {!module-DescribeServices} and {!module-DescribeSeverityLevels} operations return Amazon Web \
 Services service names, service codes, service categories, and problem severity levels. You use \
 these values when you call the {!module-CreateCase} operation.}}\n\
\ You can also use the Amazon Web Services Support API to call the Trusted Advisor operations. For \
 more information, see {{: https://docs.aws.amazon.com/awssupport/latest/user/trusted-advisor.html \
 }Trusted Advisor} in the {i Amazon Web Services Support User Guide}.\n\n\
\ For authentication of requests, Amazon Web Services Support uses {{: \
 https://docs.aws.amazon.com/general/latest/gr/signature-version-4.html }Signature Version 4 \
 Signing Process}.\n\n\
\ For more information about this service and the endpoints to use, see {{: \
 https://docs.aws.amazon.com/awssupport/latest/user/about-support-api.html }About the Amazon Web \
 Services Support API} in the {i Amazon Web Services Support User Guide}.\n\n\
 Support client library built on EIO."]

open Types

(** {1:types Types} *)

module Types = Types

(** {1:builders Builders} *)

val make_trusted_advisor_resources_summary :
  resources_suppressed:long ->
  resources_ignored:long ->
  resources_flagged:long ->
  resources_processed:long ->
  unit ->
  trusted_advisor_resources_summary

val make_trusted_advisor_resource_detail :
  ?is_suppressed:boolean_ ->
  ?region:string_ ->
  metadata:string_list ->
  resource_id:string_ ->
  status:string_ ->
  unit ->
  trusted_advisor_resource_detail

val make_trusted_advisor_cost_optimizing_summary :
  estimated_percent_monthly_savings:double ->
  estimated_monthly_savings:double ->
  unit ->
  trusted_advisor_cost_optimizing_summary

val make_trusted_advisor_category_specific_summary :
  ?cost_optimizing:trusted_advisor_cost_optimizing_summary ->
  unit ->
  trusted_advisor_category_specific_summary

val make_trusted_advisor_check_summary :
  ?has_flagged_resources:boolean_ ->
  category_specific_summary:trusted_advisor_category_specific_summary ->
  resources_summary:trusted_advisor_resources_summary ->
  status:string_ ->
  timestamp:string_ ->
  check_id:string_ ->
  unit ->
  trusted_advisor_check_summary

val make_trusted_advisor_check_refresh_status :
  millis_until_next_refreshable:long ->
  status:string_ ->
  check_id:string_ ->
  unit ->
  trusted_advisor_check_refresh_status

val make_trusted_advisor_check_description :
  metadata:string_list ->
  category:string_ ->
  description:string_ ->
  name:string_ ->
  id:string_ ->
  unit ->
  trusted_advisor_check_description

val make_supported_language :
  ?display:display -> ?language:language -> ?code:code -> unit -> supported_language

val make_supported_hour : ?end_time:end_time -> ?start_time:start_time -> unit -> supported_hour

val make_severity_level :
  ?name:severity_level_name -> ?code:severity_level_code -> unit -> severity_level

val make_category : ?name:category_name -> ?code:category_code -> unit -> category

val make_service :
  ?categories:category_list -> ?name:service_name -> ?code:service_code -> unit -> service

val make_resolve_case_response :
  ?final_case_status:case_status ->
  ?initial_case_status:case_status ->
  unit ->
  resolve_case_response

val make_resolve_case_request : ?case_id:case_id -> unit -> resolve_case_request

val make_refresh_trusted_advisor_check_response :
  status:trusted_advisor_check_refresh_status -> unit -> refresh_trusted_advisor_check_response

val make_refresh_trusted_advisor_check_request :
  check_id:string_ -> unit -> refresh_trusted_advisor_check_request

val make_attachment_details :
  ?file_name:file_name -> ?attachment_id:attachment_id -> unit -> attachment_details

val make_communication :
  ?attachment_set:attachment_set ->
  ?time_created:time_created ->
  ?submitted_by:submitted_by ->
  ?body:validated_communication_body ->
  ?case_id:case_id ->
  unit ->
  communication

val make_recent_case_communications :
  ?next_token:next_token -> ?communications:communication_list -> unit -> recent_case_communications

val make_describe_trusted_advisor_checks_response :
  checks:trusted_advisor_check_list -> unit -> describe_trusted_advisor_checks_response

val make_describe_trusted_advisor_checks_request :
  language:string_ -> unit -> describe_trusted_advisor_checks_request

val make_describe_trusted_advisor_check_summaries_response :
  summaries:trusted_advisor_check_summary_list ->
  unit ->
  describe_trusted_advisor_check_summaries_response

val make_describe_trusted_advisor_check_summaries_request :
  check_ids:string_list -> unit -> describe_trusted_advisor_check_summaries_request

val make_describe_trusted_advisor_check_result_response :
  ?result_:trusted_advisor_check_result -> unit -> describe_trusted_advisor_check_result_response

val make_describe_trusted_advisor_check_result_request :
  ?language:string_ -> check_id:string_ -> unit -> describe_trusted_advisor_check_result_request

val make_describe_trusted_advisor_check_refresh_statuses_response :
  statuses:trusted_advisor_check_refresh_status_list ->
  unit ->
  describe_trusted_advisor_check_refresh_statuses_response

val make_describe_trusted_advisor_check_refresh_statuses_request :
  check_ids:string_list -> unit -> describe_trusted_advisor_check_refresh_statuses_request

val make_describe_supported_languages_response :
  ?supported_languages:supported_languages_list -> unit -> describe_supported_languages_response

val make_describe_supported_languages_request :
  category_code:validated_category_code ->
  service_code:validated_service_code ->
  issue_type:validated_issue_type_string ->
  unit ->
  describe_supported_languages_request

val make_describe_severity_levels_response :
  ?severity_levels:severity_levels_list -> unit -> describe_severity_levels_response

val make_describe_severity_levels_request :
  ?language:language -> unit -> describe_severity_levels_request

val make_describe_services_response : ?services:service_list -> unit -> describe_services_response

val make_describe_services_request :
  ?language:language -> ?service_code_list:service_code_list -> unit -> describe_services_request

val make_date_interval :
  ?end_date_time:validated_date_time ->
  ?start_date_time:validated_date_time ->
  unit ->
  date_interval

val make_communication_type_options :
  ?dates_without_support:dates_without_support_list ->
  ?supported_hours:supported_hours_list ->
  ?type_:type_ ->
  unit ->
  communication_type_options

val make_describe_create_case_options_response :
  ?communication_types:communication_type_options_list ->
  ?language_availability:validated_language_availability ->
  unit ->
  describe_create_case_options_response

val make_describe_create_case_options_request :
  category_code:category_code ->
  language:language ->
  service_code:service_code2 ->
  issue_type:issue_type ->
  unit ->
  describe_create_case_options_request

val make_describe_communications_response :
  ?next_token:next_token ->
  ?communications:communication_list ->
  unit ->
  describe_communications_response

val make_describe_communications_request :
  ?max_results:max_results ->
  ?next_token:next_token ->
  ?after_time:after_time ->
  ?before_time:before_time ->
  case_id:case_id ->
  unit ->
  describe_communications_request

val make_case_details :
  ?language:language ->
  ?cc_email_addresses:cc_email_address_list ->
  ?recent_communications:recent_case_communications ->
  ?time_created:time_created ->
  ?submitted_by:submitted_by ->
  ?severity_code:severity_code ->
  ?category_code:category_code ->
  ?service_code:service_code ->
  ?status:status ->
  ?subject:subject ->
  ?display_id:display_id ->
  ?case_id:case_id ->
  unit ->
  case_details

val make_describe_cases_response :
  ?next_token:next_token -> ?cases:case_list -> unit -> describe_cases_response

val make_describe_cases_request :
  ?include_communications:include_communications ->
  ?language:language ->
  ?max_results:max_results ->
  ?next_token:next_token ->
  ?include_resolved_cases:include_resolved_cases ->
  ?before_time:before_time ->
  ?after_time:after_time ->
  ?display_id:display_id ->
  ?case_id_list:case_id_list ->
  unit ->
  describe_cases_request

val make_attachment : ?data:data -> ?file_name:file_name -> unit -> attachment

val make_describe_attachment_response :
  ?attachment:attachment -> unit -> describe_attachment_response

val make_describe_attachment_request :
  attachment_id:attachment_id -> unit -> describe_attachment_request

val make_create_case_response : ?case_id:case_id -> unit -> create_case_response

val make_create_case_request :
  ?attachment_set_id:attachment_set_id ->
  ?issue_type:issue_type ->
  ?language:language ->
  ?cc_email_addresses:cc_email_address_list ->
  ?category_code:category_code ->
  ?severity_code:severity_code ->
  ?service_code:service_code2 ->
  communication_body:communication_body ->
  subject:subject ->
  unit ->
  create_case_request

val make_add_communication_to_case_response :
  ?result_:result_ -> unit -> add_communication_to_case_response

val make_add_communication_to_case_request :
  ?attachment_set_id:attachment_set_id ->
  ?cc_email_addresses:cc_email_address_list ->
  ?case_id:case_id ->
  communication_body:communication_body ->
  unit ->
  add_communication_to_case_request

val make_add_attachments_to_set_response :
  ?expiry_time:expiry_time ->
  ?attachment_set_id:attachment_set_id ->
  unit ->
  add_attachments_to_set_response

val make_add_attachments_to_set_request :
  ?attachment_set_id:attachment_set_id ->
  attachments:attachments ->
  unit ->
  add_attachments_to_set_request
(** {1:operations Operations} *)

module AddAttachmentsToSet : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AttachmentLimitExceeded of attachment_limit_exceeded
    | `AttachmentSetExpired of attachment_set_expired
    | `AttachmentSetIdNotFound of attachment_set_id_not_found
    | `AttachmentSetSizeLimitExceeded of attachment_set_size_limit_exceeded
    | `InternalServerError of internal_server_error ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    add_attachments_to_set_request ->
    ( add_attachments_to_set_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AttachmentLimitExceeded of attachment_limit_exceeded
      | `AttachmentSetExpired of attachment_set_expired
      | `AttachmentSetIdNotFound of attachment_set_id_not_found
      | `AttachmentSetSizeLimitExceeded of attachment_set_size_limit_exceeded
      | `InternalServerError of internal_server_error ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    add_attachments_to_set_request ->
    ( add_attachments_to_set_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AttachmentLimitExceeded of attachment_limit_exceeded
      | `AttachmentSetExpired of attachment_set_expired
      | `AttachmentSetIdNotFound of attachment_set_id_not_found
      | `AttachmentSetSizeLimitExceeded of attachment_set_size_limit_exceeded
      | `InternalServerError of internal_server_error ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Adds one or more attachments to an attachment set. \n\n\
  \ An attachment set is a temporary container for attachments that you add to a case or case \
   communication. The set is available for 1 hour after it's created. The \
   {!Types.type-add_attachments_to_set_response.expiry_time} returned in the response is when the \
   set expires. \n\n\
  \  \n\
   {ul {- You must have a Business, Enterprise On-Ramp, or Enterprise Support plan to use the \
   Amazon Web Services Support API.} {- If you call the Amazon Web Services Support API from an \
   account that doesn't have a Business, Enterprise On-Ramp, or Enterprise Support plan, the \
   [SubscriptionRequiredException] error message appears. For information about changing your \
   support plan, see {{: http://aws.amazon.com/premiumsupport/ }Amazon Web Services Support}.}}"]

module AddCommunicationToCase : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AttachmentSetExpired of attachment_set_expired
    | `AttachmentSetIdNotFound of attachment_set_id_not_found
    | `CaseIdNotFound of case_id_not_found
    | `InternalServerError of internal_server_error ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    add_communication_to_case_request ->
    ( add_communication_to_case_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AttachmentSetExpired of attachment_set_expired
      | `AttachmentSetIdNotFound of attachment_set_id_not_found
      | `CaseIdNotFound of case_id_not_found
      | `InternalServerError of internal_server_error ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    add_communication_to_case_request ->
    ( add_communication_to_case_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AttachmentSetExpired of attachment_set_expired
      | `AttachmentSetIdNotFound of attachment_set_id_not_found
      | `CaseIdNotFound of case_id_not_found
      | `InternalServerError of internal_server_error ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Adds additional customer communication to an Amazon Web Services Support case. Use the \
   {!Types.type-add_communication_to_case_request.case_id} parameter to identify the case to which \
   to add communication. You can list a set of email addresses to copy on the communication by \
   using the {!Types.type-add_communication_to_case_request.cc_email_addresses} parameter. The \
   {!Types.type-add_communication_to_case_request.communication_body} value contains the text of \
   the communication.\n\n\
  \  \n\
   {ul {- You must have a Business, Enterprise On-Ramp, or Enterprise Support plan to use the \
   Amazon Web Services Support API.} {- If you call the Amazon Web Services Support API from an \
   account that doesn't have a Business, Enterprise On-Ramp, or Enterprise Support plan, the \
   [SubscriptionRequiredException] error message appears. For information about changing your \
   support plan, see {{: http://aws.amazon.com/premiumsupport/ }Amazon Web Services Support}.}}"]

module CreateCase : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AttachmentSetExpired of attachment_set_expired
    | `AttachmentSetIdNotFound of attachment_set_id_not_found
    | `CaseCreationLimitExceeded of case_creation_limit_exceeded
    | `InternalServerError of internal_server_error ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_case_request ->
    ( create_case_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AttachmentSetExpired of attachment_set_expired
      | `AttachmentSetIdNotFound of attachment_set_id_not_found
      | `CaseCreationLimitExceeded of case_creation_limit_exceeded
      | `InternalServerError of internal_server_error ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_case_request ->
    ( create_case_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AttachmentSetExpired of attachment_set_expired
      | `AttachmentSetIdNotFound of attachment_set_id_not_found
      | `CaseCreationLimitExceeded of case_creation_limit_exceeded
      | `InternalServerError of internal_server_error ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates a case in the Amazon Web Services Support Center. This operation is similar to how you \
   create a case in the Amazon Web Services Support Center {{: \
   https://console.aws.amazon.com/support/home#/case/create }Create Case} page.\n\n\
  \ The Amazon Web Services Support API doesn't support requesting service limit increases. You \
   can submit a service limit increase in the following ways: \n\n\
  \ \n\
   {ul {- Submit a request from the Amazon Web Services Support Center {{: \
   https://console.aws.amazon.com/support/home#/case/create }Create Case} page.} {- Use the \
   Service Quotas {{: \
   https://docs.aws.amazon.com/servicequotas/2019-06-24/apireference/API_RequestServiceQuotaIncrease.html \
   }RequestServiceQuotaIncrease} operation.}}\n\
  \ A successful {!module-CreateCase} request returns an Amazon Web Services Support case number. \
   You can use the {!module-DescribeCases} operation and specify the case number to get existing \
   Amazon Web Services Support cases. After you create a case, use the \
   {!module-AddCommunicationToCase} operation to add additional communication or attachments to an \
   existing case.\n\n\
  \ The {!Types.type-create_case_response.case_id} is separate from the [displayId] that appears \
   in the {{: https://console.aws.amazon.com/support }Amazon Web Services Support Center}. Use the \
   {!module-DescribeCases} operation to get the [displayId].\n\n\
  \  \n\
   {ul {- You must have a Business, Enterprise On-Ramp, or Enterprise Support plan to use the \
   Amazon Web Services Support API.} {- If you call the Amazon Web Services Support API from an \
   account that doesn't have a Business, Enterprise On-Ramp, or Enterprise Support plan, the \
   [SubscriptionRequiredException] error message appears. For information about changing your \
   support plan, see {{: http://aws.amazon.com/premiumsupport/ }Amazon Web Services Support}.}}"]

module DescribeAttachment : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AttachmentIdNotFound of attachment_id_not_found
    | `DescribeAttachmentLimitExceeded of describe_attachment_limit_exceeded
    | `InternalServerError of internal_server_error ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_attachment_request ->
    ( describe_attachment_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AttachmentIdNotFound of attachment_id_not_found
      | `DescribeAttachmentLimitExceeded of describe_attachment_limit_exceeded
      | `InternalServerError of internal_server_error ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_attachment_request ->
    ( describe_attachment_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AttachmentIdNotFound of attachment_id_not_found
      | `DescribeAttachmentLimitExceeded of describe_attachment_limit_exceeded
      | `InternalServerError of internal_server_error ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns the attachment that has the specified ID. Attachments can include screenshots, error \
   logs, or other files that describe your issue. Attachment IDs are generated by the case \
   management system when you add an attachment to a case or case communication. Attachment IDs \
   are returned in the {!Types.type-attachment_details} objects that are returned by the \
   {!module-DescribeCommunications} operation.\n\n\
  \  \n\
   {ul {- You must have a Business, Enterprise On-Ramp, or Enterprise Support plan to use the \
   Amazon Web Services Support API.} {- If you call the Amazon Web Services Support API from an \
   account that doesn't have a Business, Enterprise On-Ramp, or Enterprise Support plan, the \
   [SubscriptionRequiredException] error message appears. For information about changing your \
   support plan, see {{: http://aws.amazon.com/premiumsupport/ }Amazon Web Services Support}.}}"]

module DescribeCases : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CaseIdNotFound of case_id_not_found
    | `InternalServerError of internal_server_error ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_cases_request ->
    ( describe_cases_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `CaseIdNotFound of case_id_not_found
      | `InternalServerError of internal_server_error ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_cases_request ->
    ( describe_cases_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `CaseIdNotFound of case_id_not_found
      | `InternalServerError of internal_server_error ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a list of cases that you specify by passing one or more case IDs. You can use the \
   {!Types.type-describe_cases_request.after_time} and \
   {!Types.type-describe_cases_request.before_time} parameters to filter the cases by date. You \
   can set values for the {!Types.type-describe_cases_request.include_resolved_cases} and \
   {!Types.type-describe_cases_request.include_communications} parameters to specify how much \
   information to return.\n\n\
  \ The response returns the following in JSON format:\n\n\
  \ \n\
   {ul {- One or more {{: \
   https://docs.aws.amazon.com/awssupport/latest/APIReference/API_CaseDetails.html }CaseDetails} \
   data types.} {- One or more {!Types.type-describe_cases_request.next_token} values, which \
   specify where to paginate the returned records represented by the {!Types.type-case_details} \
   objects.}}\n\
  \ Case data is available for 12 months after creation. If a case was created more than 12 months \
   ago, a request might return an error.\n\n\
  \  \n\
   {ul {- You must have a Business, Enterprise On-Ramp, or Enterprise Support plan to use the \
   Amazon Web Services Support API.} {- If you call the Amazon Web Services Support API from an \
   account that doesn't have a Business, Enterprise On-Ramp, or Enterprise Support plan, the \
   [SubscriptionRequiredException] error message appears. For information about changing your \
   support plan, see {{: http://aws.amazon.com/premiumsupport/ }Amazon Web Services Support}.}}"]

module DescribeCommunications : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CaseIdNotFound of case_id_not_found
    | `InternalServerError of internal_server_error ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_communications_request ->
    ( describe_communications_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `CaseIdNotFound of case_id_not_found
      | `InternalServerError of internal_server_error ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_communications_request ->
    ( describe_communications_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `CaseIdNotFound of case_id_not_found
      | `InternalServerError of internal_server_error ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns communications and attachments for one or more support cases. Use the \
   {!Types.type-describe_communications_request.after_time} and \
   {!Types.type-describe_communications_request.before_time} parameters to filter by date. You can \
   use the {!Types.type-describe_communications_request.case_id} parameter to restrict the results \
   to a specific case.\n\n\
  \ Case data is available for 12 months after creation. If a case was created more than 12 months \
   ago, a request for data might cause an error.\n\n\
  \ You can use the {!Types.type-describe_communications_request.max_results} and \
   {!Types.type-describe_communications_request.next_token} parameters to control the pagination \
   of the results. Set {!Types.type-describe_communications_request.max_results} to the number of \
   cases that you want to display on each page, and use \
   {!Types.type-describe_communications_request.next_token} to specify the resumption of \
   pagination.\n\n\
  \  \n\
   {ul {- You must have a Business, Enterprise On-Ramp, or Enterprise Support plan to use the \
   Amazon Web Services Support API.} {- If you call the Amazon Web Services Support API from an \
   account that doesn't have a Business, Enterprise On-Ramp, or Enterprise Support plan, the \
   [SubscriptionRequiredException] error message appears. For information about changing your \
   support plan, see {{: http://aws.amazon.com/premiumsupport/ }Amazon Web Services Support}.}}"]

module DescribeCreateCaseOptions : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `ThrottlingException of throttling_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_create_case_options_request ->
    ( describe_create_case_options_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `ThrottlingException of throttling_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_create_case_options_request ->
    ( describe_create_case_options_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `ThrottlingException of throttling_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a list of CreateCaseOption types along with the corresponding supported hours and \
   language availability. You can specify the \
   {!Types.type-describe_create_case_options_request.language} \
   {!Types.type-describe_create_case_options_request.category_code}, \
   {!Types.type-describe_create_case_options_request.issue_type} and \
   {!Types.type-describe_create_case_options_request.service_code} used to retrieve the \
   CreateCaseOptions.\n\n\
  \  \n\
   {ul {- You must have a Business, Enterprise On-Ramp, or Enterprise Support plan to use the \
   Amazon Web Services Support API.} {- If you call the Amazon Web Services Support API from an \
   account that doesn't have a Business, Enterprise On-Ramp, or Enterprise Support plan, the \
   [SubscriptionRequiredException] error message appears. For information about changing your \
   support plan, see {{: http://aws.amazon.com/premiumsupport/ }Amazon Web Services Support}.}}"]

module DescribeServices : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error | `InternalServerError of internal_server_error ] -> string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_services_request ->
    ( describe_services_response,
      [> Smaws_Lib.Protocols.AwsJson.error | `InternalServerError of internal_server_error ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_services_request ->
    ( describe_services_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error | `InternalServerError of internal_server_error ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns the current list of Amazon Web Services services and a list of service categories for \
   each service. You then use service names and categories in your {!module-CreateCase} requests. \
   Each Amazon Web Services service has its own set of categories.\n\n\
  \ The service codes and category codes correspond to the values that appear in the {b Service} \
   and {b Category} lists on the Amazon Web Services Support Center {{: \
   https://console.aws.amazon.com/support/home#/case/create }Create Case} page. The values in \
   those fields don't necessarily match the service codes and categories returned by the \
   {!module-DescribeServices} operation. Always use the service codes and categories that the \
   {!module-DescribeServices} operation returns, so that you have the most recent set of service \
   and category codes.\n\n\
  \  \n\
   {ul {- You must have a Business, Enterprise On-Ramp, or Enterprise Support plan to use the \
   Amazon Web Services Support API.} {- If you call the Amazon Web Services Support API from an \
   account that doesn't have a Business, Enterprise On-Ramp, or Enterprise Support plan, the \
   [SubscriptionRequiredException] error message appears. For information about changing your \
   support plan, see {{: http://aws.amazon.com/premiumsupport/ }Amazon Web Services Support}.}}"]

module DescribeSeverityLevels : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error | `InternalServerError of internal_server_error ] -> string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_severity_levels_request ->
    ( describe_severity_levels_response,
      [> Smaws_Lib.Protocols.AwsJson.error | `InternalServerError of internal_server_error ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_severity_levels_request ->
    ( describe_severity_levels_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error | `InternalServerError of internal_server_error ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns the list of severity levels that you can assign to a support case. The severity level \
   for a case is also a field in the {!Types.type-case_details} data type that you include for a \
   {!module-CreateCase} request.\n\n\
  \  \n\
   {ul {- You must have a Business, Enterprise On-Ramp, or Enterprise Support plan to use the \
   Amazon Web Services Support API.} {- If you call the Amazon Web Services Support API from an \
   account that doesn't have a Business, Enterprise On-Ramp, or Enterprise Support plan, the \
   [SubscriptionRequiredException] error message appears. For information about changing your \
   support plan, see {{: http://aws.amazon.com/premiumsupport/ }Amazon Web Services Support}.}}"]

module DescribeSupportedLanguages : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `ThrottlingException of throttling_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_supported_languages_request ->
    ( describe_supported_languages_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `ThrottlingException of throttling_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_supported_languages_request ->
    ( describe_supported_languages_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `ThrottlingException of throttling_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a list of supported languages for a specified \
   {!Types.type-describe_supported_languages_request.category_code}, \
   {!Types.type-describe_supported_languages_request.issue_type} and \
   {!Types.type-describe_supported_languages_request.service_code}. The returned supported \
   languages will include a ISO 639-1 code for the [language], and the language display name.\n\n\
  \  \n\
   {ul {- You must have a Business, Enterprise On-Ramp, or Enterprise Support plan to use the \
   Amazon Web Services Support API.} {- If you call the Amazon Web Services Support API from an \
   account that doesn't have a Business, Enterprise On-Ramp, or Enterprise Support plan, the \
   [SubscriptionRequiredException] error message appears. For information about changing your \
   support plan, see {{: http://aws.amazon.com/premiumsupport/ }Amazon Web Services Support}.}}"]

module DescribeTrustedAdvisorCheckRefreshStatuses : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `ThrottlingException of throttling_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_trusted_advisor_check_refresh_statuses_request ->
    ( describe_trusted_advisor_check_refresh_statuses_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `ThrottlingException of throttling_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_trusted_advisor_check_refresh_statuses_request ->
    ( describe_trusted_advisor_check_refresh_statuses_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `ThrottlingException of throttling_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns the refresh status of the Trusted Advisor checks that have the specified check IDs. You \
   can get the check IDs by calling the {!module-DescribeTrustedAdvisorChecks} operation.\n\n\
  \ Some checks are refreshed automatically, and you can't return their refresh statuses by using \
   the {!module-DescribeTrustedAdvisorCheckRefreshStatuses} operation. If you call this operation \
   for these checks, you might see an [InvalidParameterValue] error.\n\n\
  \  \n\
   {ul {- You must have a Business, Enterprise On-Ramp, or Enterprise Support plan to use the \
   Amazon Web Services Support API.} {- If you call the Amazon Web Services Support API from an \
   account that doesn't have a Business, Enterprise On-Ramp, or Enterprise Support plan, the \
   [SubscriptionRequiredException] error message appears. For information about changing your \
   support plan, see {{: http://aws.amazon.com/premiumsupport/ }Amazon Web Services Support}.}}\n\
  \  To call the Trusted Advisor operations in the Amazon Web Services Support API, you must use \
   the US East (N. Virginia) endpoint. Currently, the US West (Oregon) and Europe (Ireland) \
   endpoints don't support the Trusted Advisor operations. For more information, see {{: \
   https://docs.aws.amazon.com/awssupport/latest/user/about-support-api.html#endpoint }About the \
   Amazon Web Services Support API} in the {i Amazon Web Services Support User Guide}."]

module DescribeTrustedAdvisorCheckResult : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `ThrottlingException of throttling_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_trusted_advisor_check_result_request ->
    ( describe_trusted_advisor_check_result_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `ThrottlingException of throttling_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_trusted_advisor_check_result_request ->
    ( describe_trusted_advisor_check_result_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `ThrottlingException of throttling_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns the results of the Trusted Advisor check that has the specified check ID. You can get \
   the check IDs by calling the {!module-DescribeTrustedAdvisorChecks} operation.\n\n\
  \ The response contains a {!Types.type-trusted_advisor_check_result} object, which contains \
   these three objects:\n\n\
  \ \n\
   {ul {- {!Types.type-trusted_advisor_category_specific_summary}} {- \
   {!Types.type-trusted_advisor_resource_detail}} {- \
   {!Types.type-trusted_advisor_resources_summary}}}\n\
  \ In addition, the response contains these fields:\n\n\
  \ \n\
   {ul {- {b status} - The alert status of the check can be [ok] (green), [warning] (yellow), \
   [error] (red), or [not_available].} {- {b timestamp} - The time of the last refresh of the \
   check.} {- {b checkId} - The unique identifier for the check.}}\n\
  \  \n\
   {ul {- You must have a Business, Enterprise On-Ramp, or Enterprise Support plan to use the \
   Amazon Web Services Support API.} {- If you call the Amazon Web Services Support API from an \
   account that doesn't have a Business, Enterprise On-Ramp, or Enterprise Support plan, the \
   [SubscriptionRequiredException] error message appears. For information about changing your \
   support plan, see {{: http://aws.amazon.com/premiumsupport/ }Amazon Web Services Support}.}}\n\
  \  To call the Trusted Advisor operations in the Amazon Web Services Support API, you must use \
   the US East (N. Virginia) endpoint. Currently, the US West (Oregon) and Europe (Ireland) \
   endpoints don't support the Trusted Advisor operations. For more information, see {{: \
   https://docs.aws.amazon.com/awssupport/latest/user/about-support-api.html#endpoint }About the \
   Amazon Web Services Support API} in the {i Amazon Web Services Support User Guide}."]

module DescribeTrustedAdvisorCheckSummaries : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `ThrottlingException of throttling_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_trusted_advisor_check_summaries_request ->
    ( describe_trusted_advisor_check_summaries_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `ThrottlingException of throttling_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_trusted_advisor_check_summaries_request ->
    ( describe_trusted_advisor_check_summaries_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `ThrottlingException of throttling_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns the results for the Trusted Advisor check summaries for the check IDs that you \
   specified. You can get the check IDs by calling the {!module-DescribeTrustedAdvisorChecks} \
   operation.\n\n\
  \ The response contains an array of {!Types.type-trusted_advisor_check_summary} objects.\n\n\
  \  \n\
   {ul {- You must have a Business, Enterprise On-Ramp, or Enterprise Support plan to use the \
   Amazon Web Services Support API.} {- If you call the Amazon Web Services Support API from an \
   account that doesn't have a Business, Enterprise On-Ramp, or Enterprise Support plan, the \
   [SubscriptionRequiredException] error message appears. For information about changing your \
   support plan, see {{: http://aws.amazon.com/premiumsupport/ }Amazon Web Services Support}.}}\n\
  \  To call the Trusted Advisor operations in the Amazon Web Services Support API, you must use \
   the US East (N. Virginia) endpoint. Currently, the US West (Oregon) and Europe (Ireland) \
   endpoints don't support the Trusted Advisor operations. For more information, see {{: \
   https://docs.aws.amazon.com/awssupport/latest/user/about-support-api.html#endpoint }About the \
   Amazon Web Services Support API} in the {i Amazon Web Services Support User Guide}."]

module DescribeTrustedAdvisorChecks : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `ThrottlingException of throttling_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_trusted_advisor_checks_request ->
    ( describe_trusted_advisor_checks_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `ThrottlingException of throttling_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_trusted_advisor_checks_request ->
    ( describe_trusted_advisor_checks_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `ThrottlingException of throttling_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns information about all available Trusted Advisor checks, including the name, ID, \
   category, description, and metadata. You must specify a language code.\n\n\
  \ The response contains a {!Types.type-trusted_advisor_check_description} object for each check. \
   You must set the Amazon Web Services Region to us-east-1.\n\n\
  \  \n\
   {ul {- You must have a Business, Enterprise On-Ramp, or Enterprise Support plan to use the \
   Amazon Web Services Support API.} {- If you call the Amazon Web Services Support API from an \
   account that doesn't have a Business, Enterprise On-Ramp, or Enterprise Support plan, the \
   [SubscriptionRequiredException] error message appears. For information about changing your \
   support plan, see {{: http://aws.amazon.com/premiumsupport/ }Amazon Web Services Support}.} {- \
   The names and descriptions for Trusted Advisor checks are subject to change. We recommend that \
   you specify the check ID in your code to uniquely identify a check.}}\n\
  \  To call the Trusted Advisor operations in the Amazon Web Services Support API, you must use \
   the US East (N. Virginia) endpoint. Currently, the US West (Oregon) and Europe (Ireland) \
   endpoints don't support the Trusted Advisor operations. For more information, see {{: \
   https://docs.aws.amazon.com/awssupport/latest/user/about-support-api.html#endpoint }About the \
   Amazon Web Services Support API} in the {i Amazon Web Services Support User Guide}."]

module RefreshTrustedAdvisorCheck : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error | `InternalServerError of internal_server_error ] -> string

  val request :
    'http_type Smaws_Lib.Context.t ->
    refresh_trusted_advisor_check_request ->
    ( refresh_trusted_advisor_check_response,
      [> Smaws_Lib.Protocols.AwsJson.error | `InternalServerError of internal_server_error ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    refresh_trusted_advisor_check_request ->
    ( refresh_trusted_advisor_check_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error | `InternalServerError of internal_server_error ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Refreshes the Trusted Advisor check that you specify using the check ID. You can get the check \
   IDs by calling the {!module-DescribeTrustedAdvisorChecks} operation.\n\n\
  \ Some checks are refreshed automatically. If you call the {!module-RefreshTrustedAdvisorCheck} \
   operation to refresh them, you might see the [InvalidParameterValue] error.\n\n\
  \ The response contains a {!Types.type-trusted_advisor_check_refresh_status} object.\n\n\
  \  \n\
   {ul {- You must have a Business, Enterprise On-Ramp, or Enterprise Support plan to use the \
   Amazon Web Services Support API.} {- If you call the Amazon Web Services Support API from an \
   account that doesn't have a Business, Enterprise On-Ramp, or Enterprise Support plan, the \
   [SubscriptionRequiredException] error message appears. For information about changing your \
   support plan, see {{: http://aws.amazon.com/premiumsupport/ }Amazon Web Services Support}.}}\n\
  \  To call the Trusted Advisor operations in the Amazon Web Services Support API, you must use \
   the US East (N. Virginia) endpoint. Currently, the US West (Oregon) and Europe (Ireland) \
   endpoints don't support the Trusted Advisor operations. For more information, see {{: \
   https://docs.aws.amazon.com/awssupport/latest/user/about-support-api.html#endpoint }About the \
   Amazon Web Services Support API} in the {i Amazon Web Services Support User Guide}."]

(** {1:serialization Serialization and Deserialization} *)
module ResolveCase : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CaseIdNotFound of case_id_not_found
    | `InternalServerError of internal_server_error ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    resolve_case_request ->
    ( resolve_case_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `CaseIdNotFound of case_id_not_found
      | `InternalServerError of internal_server_error ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    resolve_case_request ->
    ( resolve_case_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `CaseIdNotFound of case_id_not_found
      | `InternalServerError of internal_server_error ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Resolves a support case. This operation takes a {!Types.type-resolve_case_request.case_id} and \
   returns the initial and final state of the case.\n\n\
  \  \n\
   {ul {- You must have a Business, Enterprise On-Ramp, or Enterprise Support plan to use the \
   Amazon Web Services Support API.} {- If you call the Amazon Web Services Support API from an \
   account that doesn't have a Business, Enterprise On-Ramp, or Enterprise Support plan, the \
   [SubscriptionRequiredException] error message appears. For information about changing your \
   support plan, see {{: http://aws.amazon.com/premiumsupport/ }Amazon Web Services Support}.}}"]

module Json_serializers = Json_serializers
module Json_deserializers = Json_deserializers
