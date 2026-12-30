[@@@ocaml.text
"The Health API provides access to the Health information that appears in the {{: \
 https://health.aws.amazon.com/health/home }Health Dashboard}. You can use the API operations to \
 get information about events that might affect your Amazon Web Services services and resources.\n\n\
\ You must have a Business, Enterprise On-Ramp, or Enterprise Support plan from {{: \
 http://aws.amazon.com/premiumsupport/ }Amazon Web Services Support} to use the Health API. If you \
 call the Health API from an Amazon Web Services account that doesn't have a Business, Enterprise \
 On-Ramp, or Enterprise Support plan, you receive a [SubscriptionRequiredException] error.\n\n\
\ For API access, you need an access key ID and a secret access key. Use temporary credentials \
 instead of long-term access keys when possible. Temporary credentials include an access key ID, a \
 secret access key, and a security token that indicates when the credentials expire. For more \
 information, see {{: \
 https://docs.aws.amazon.com/general/latest/gr/aws-access-keys-best-practices.html }Best practices \
 for managing Amazon Web Services access keys} in the {i Amazon Web Services General Reference}.\n\n\
\ You can use the Health endpoint health.us-east-1.amazonaws.com (HTTPS) to call the Health API \
 operations. Health supports a multi-Region application architecture and has two regional \
 endpoints in an active-passive configuration. You can use the high availability endpoint example \
 to determine which Amazon Web Services Region is active, so that you can get the latest \
 information from the API. For more information, see {{: \
 https://docs.aws.amazon.com/health/latest/ug/health-api.html }Accessing the Health API} in the {i \
 Health User Guide}.\n\n\
\ For authentication of requests, Health uses the {{: \
 https://docs.aws.amazon.com/general/latest/gr/signature-version-4.html }Signature Version 4 \
 Signing Process}.\n\n\
\ If your Amazon Web Services account is part of Organizations, you can use the Health \
 organizational view feature. This feature provides a centralized view of Health events across all \
 accounts in your organization. You can aggregate Health events in real time to identify accounts \
 in your organization that are affected by an operational event or get notified of security \
 vulnerabilities. Use the organizational view API operations to enable this feature and return \
 event information. For more information, see {{: \
 https://docs.aws.amazon.com/health/latest/ug/aggregate-events.html }Aggregating Health events} in \
 the {i Health User Guide}.\n\n\
\  When you use the Health API operations to return Health events, see the following \
 recommendations:\n\n\
\ \n\
 {ul {- Use the {{: \
 https://docs.aws.amazon.com/health/latest/APIReference/API_Event.html#AWSHealth-Type-Event-eventScopeCode \
 }eventScopeCode} parameter to specify whether to return Health events that are public or \
 account-specific.} {- Use pagination to view all events from the response. For example, if you \
 call the {!module-DescribeEventsForOrganization} operation to get all events in your \
 organization, you might receive several page results. Specify the {!Types.type-next_token} in the \
 next request to return more results.}}\n\n\
 Health client library built on EIO."]

open Types

(** {1:types Types} *)

module Types = Types

(** {1:builders Builders} *)

val make_date_time_range : ?to_:timestamp -> ?from_:timestamp -> unit -> date_time_range

val make_organization_event :
  ?personas:event_persona_list ->
  ?actionability:event_actionability ->
  ?status_code:event_status_code ->
  ?last_updated_time:timestamp ->
  ?end_time:timestamp ->
  ?start_time:timestamp ->
  ?region:region ->
  ?event_scope_code:event_scope_code ->
  ?event_type_category:event_type_category ->
  ?event_type_code:event_type_code ->
  ?service:service ->
  ?arn:event_arn ->
  unit ->
  organization_event

val make_organization_event_filter :
  ?personas:event_persona_list ->
  ?event_status_codes:event_status_code_list ->
  ?event_type_categories:event_type_category_list2 ->
  ?entity_values:entity_value_list ->
  ?entity_arns:entity_arn_list ->
  ?last_updated_time:date_time_range ->
  ?end_time:date_time_range ->
  ?start_time:date_time_range ->
  ?regions:region_list ->
  ?services:service_list ->
  ?aws_account_ids:aws_account_ids_list ->
  ?event_type_codes:event_type_list2 ->
  ?actionabilities:event_actionability_list ->
  unit ->
  organization_event_filter

val make_organization_event_details_error_item :
  ?error_message:string_ ->
  ?error_name:string_ ->
  ?event_arn:event_arn ->
  ?aws_account_id:account_id ->
  unit ->
  organization_event_details_error_item

val make_event :
  ?personas:event_persona_list ->
  ?actionability:event_actionability ->
  ?event_scope_code:event_scope_code ->
  ?status_code:event_status_code ->
  ?last_updated_time:timestamp ->
  ?end_time:timestamp ->
  ?start_time:timestamp ->
  ?availability_zone:availability_zone ->
  ?region:region ->
  ?event_type_category:event_type_category ->
  ?event_type_code:event_type_code ->
  ?service:service ->
  ?arn:event_arn ->
  unit ->
  event

val make_event_description : ?latest_description:event_description2 -> unit -> event_description

val make_organization_event_details :
  ?event_metadata:event_metadata ->
  ?event_description:event_description ->
  ?event:event ->
  ?aws_account_id:account_id ->
  unit ->
  organization_event_details

val make_event_account_filter :
  ?aws_account_id:account_id -> event_arn:event_arn -> unit -> event_account_filter

val make_account_entity_aggregate :
  ?statuses:entity_statuses ->
  ?count:count ->
  ?account_id:event_arn ->
  unit ->
  account_entity_aggregate

val make_organization_entity_aggregate :
  ?accounts:account_entity_aggregates_list ->
  ?statuses:entity_statuses ->
  ?count:count ->
  ?event_arn:event_arn ->
  unit ->
  organization_entity_aggregate

val make_entity_account_filter :
  ?status_codes:entity_status_code_list ->
  ?aws_account_id:account_id ->
  event_arn:event_arn ->
  unit ->
  entity_account_filter

val make_organization_affected_entities_error_item :
  ?error_message:string_ ->
  ?error_name:string_ ->
  ?event_arn:event_arn ->
  ?aws_account_id:account_id ->
  unit ->
  organization_affected_entities_error_item

val make_event_type :
  ?personas:event_type_persona_list ->
  ?actionability:event_type_actionability ->
  ?category:event_type_category ->
  ?code:event_type_code ->
  ?service:service ->
  unit ->
  event_type

val make_event_type_filter :
  ?personas:event_type_persona_list ->
  ?actionabilities:event_type_actionability_list ->
  ?event_type_categories:event_type_category_list ->
  ?services:service_list ->
  ?event_type_codes:event_type_code_list ->
  unit ->
  event_type_filter

val make_event_filter :
  ?personas:event_persona_list ->
  ?event_status_codes:event_status_code_list ->
  ?tags:tag_filter ->
  ?event_type_categories:event_type_category_list2 ->
  ?entity_values:entity_value_list ->
  ?entity_arns:entity_arn_list ->
  ?last_updated_times:date_time_range_list ->
  ?end_times:date_time_range_list ->
  ?start_times:date_time_range_list ->
  ?availability_zones:availability_zones ->
  ?regions:region_list ->
  ?services:service_list ->
  ?event_type_codes:event_type_list2 ->
  ?event_arns:event_arn_list ->
  ?actionabilities:event_actionability_list ->
  unit ->
  event_filter

val make_event_details_error_item :
  ?error_message:string_ ->
  ?error_name:string_ ->
  ?event_arn:event_arn ->
  unit ->
  event_details_error_item

val make_event_details :
  ?event_metadata:event_metadata ->
  ?event_description:event_description ->
  ?event:event ->
  unit ->
  event_details

val make_event_aggregate :
  ?count:count -> ?aggregate_value:aggregate_value -> unit -> event_aggregate

val make_affected_entity :
  ?entity_metadata:entity_metadata ->
  ?tags:tag_set ->
  ?status_code:entity_status_code ->
  ?last_updated_time:timestamp ->
  ?aws_account_id:account_id ->
  ?entity_url:entity_url ->
  ?entity_value:entity_value ->
  ?event_arn:event_arn ->
  ?entity_arn:entity_arn ->
  unit ->
  affected_entity

val make_entity_filter :
  ?status_codes:entity_status_code_list ->
  ?tags:tag_filter ->
  ?last_updated_times:date_time_range_list ->
  ?entity_values:entity_value_list ->
  ?entity_arns:entity_arn_list ->
  event_arns:event_arn_list ->
  unit ->
  entity_filter

val make_entity_aggregate :
  ?statuses:entity_statuses -> ?count:count -> ?event_arn:event_arn -> unit -> entity_aggregate

val make_describe_health_service_status_for_organization_response :
  ?health_service_access_status_for_organization:health_service_access_status_for_organization ->
  unit ->
  describe_health_service_status_for_organization_response

val make_describe_events_response :
  ?next_token:next_token -> ?events:event_list -> unit -> describe_events_response

val make_describe_events_request :
  ?locale:locale ->
  ?max_results:max_results_lower_range ->
  ?next_token:next_token ->
  ?filter:event_filter ->
  unit ->
  describe_events_request

val make_describe_events_for_organization_response :
  ?next_token:next_token ->
  ?events:organization_event_list ->
  unit ->
  describe_events_for_organization_response

val make_describe_events_for_organization_request :
  ?locale:locale ->
  ?max_results:max_results_lower_range ->
  ?next_token:next_token ->
  ?filter:organization_event_filter ->
  unit ->
  describe_events_for_organization_request

val make_describe_event_types_response :
  ?next_token:next_token -> ?event_types:event_type_list -> unit -> describe_event_types_response

val make_describe_event_types_request :
  ?max_results:max_results ->
  ?next_token:next_token ->
  ?locale:locale ->
  ?filter:event_type_filter ->
  unit ->
  describe_event_types_request

val make_describe_event_details_response :
  ?failed_set:describe_event_details_failed_set ->
  ?successful_set:describe_event_details_successful_set ->
  unit ->
  describe_event_details_response

val make_describe_event_details_request :
  ?locale:locale -> event_arns:event_arn_list -> unit -> describe_event_details_request

val make_describe_event_details_for_organization_response :
  ?failed_set:describe_event_details_for_organization_failed_set ->
  ?successful_set:describe_event_details_for_organization_successful_set ->
  unit ->
  describe_event_details_for_organization_response

val make_describe_event_details_for_organization_request :
  ?locale:locale ->
  organization_event_detail_filters:organization_event_detail_filters_list ->
  unit ->
  describe_event_details_for_organization_request

val make_describe_event_aggregates_response :
  ?next_token:next_token ->
  ?event_aggregates:event_aggregate_list ->
  unit ->
  describe_event_aggregates_response

val make_describe_event_aggregates_request :
  ?next_token:next_token ->
  ?max_results:max_results ->
  ?filter:event_filter ->
  aggregate_field:event_aggregate_field ->
  unit ->
  describe_event_aggregates_request

val make_describe_entity_aggregates_response :
  ?entity_aggregates:entity_aggregate_list -> unit -> describe_entity_aggregates_response

val make_describe_entity_aggregates_request :
  ?event_arns:event_arns_list -> unit -> describe_entity_aggregates_request

val make_describe_entity_aggregates_for_organization_response :
  ?organization_entity_aggregates:organization_entity_aggregates_list ->
  unit ->
  describe_entity_aggregates_for_organization_response

val make_describe_entity_aggregates_for_organization_request :
  ?aws_account_ids:organization_account_ids_list ->
  event_arns:organization_event_arns_list ->
  unit ->
  describe_entity_aggregates_for_organization_request

val make_describe_affected_entities_response :
  ?next_token:next_token -> ?entities:entity_list -> unit -> describe_affected_entities_response

val make_describe_affected_entities_request :
  ?max_results:max_results_lower_range ->
  ?next_token:next_token ->
  ?locale:locale ->
  filter:entity_filter ->
  unit ->
  describe_affected_entities_request

val make_describe_affected_entities_for_organization_response :
  ?next_token:next_token ->
  ?failed_set:describe_affected_entities_for_organization_failed_set ->
  ?entities:entity_list ->
  unit ->
  describe_affected_entities_for_organization_response

val make_describe_affected_entities_for_organization_request :
  ?organization_entity_account_filters:organization_entity_account_filters_list ->
  ?max_results:max_results_lower_range ->
  ?next_token:next_token ->
  ?locale:locale ->
  ?organization_entity_filters:organization_entity_filters_list ->
  unit ->
  describe_affected_entities_for_organization_request

val make_describe_affected_accounts_for_organization_response :
  ?next_token:next_token ->
  ?event_scope_code:event_scope_code ->
  ?affected_accounts:affected_accounts_list ->
  unit ->
  describe_affected_accounts_for_organization_response

val make_describe_affected_accounts_for_organization_request :
  ?max_results:max_results ->
  ?next_token:next_token ->
  event_arn:event_arn ->
  unit ->
  describe_affected_accounts_for_organization_request
(** {1:operations Operations} *)

module DescribeAffectedAccountsForOrganization : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error | `InvalidPaginationToken of invalid_pagination_token ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_affected_accounts_for_organization_request ->
    ( describe_affected_accounts_for_organization_response,
      [> Smaws_Lib.Protocols.AwsJson.error | `InvalidPaginationToken of invalid_pagination_token ]
    )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_affected_accounts_for_organization_request ->
    ( describe_affected_accounts_for_organization_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error | `InvalidPaginationToken of invalid_pagination_token ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a list of accounts in the organization from Organizations that are affected by the \
   provided event. For more information about the different types of Health events, see {{: \
   https://docs.aws.amazon.com/health/latest/APIReference/API_Event.html }Event}. \n\n\
  \ Before you can call this operation, you must first enable Health to work with Organizations. \
   To do this, call the {{: \
   https://docs.aws.amazon.com/health/latest/APIReference/API_EnableHealthServiceAccessForOrganization.html \
   }EnableHealthServiceAccessForOrganization} operation from your organization's management \
   account.\n\n\
  \  This API operation uses pagination. Specify the \
   {!Types.type-describe_affected_accounts_for_organization_request.next_token} parameter in the \
   next request to return more results."]

module DescribeAffectedEntities : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidPaginationToken of invalid_pagination_token
    | `UnsupportedLocale of unsupported_locale ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_affected_entities_request ->
    ( describe_affected_entities_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidPaginationToken of invalid_pagination_token
      | `UnsupportedLocale of unsupported_locale ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_affected_entities_request ->
    ( describe_affected_entities_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidPaginationToken of invalid_pagination_token
      | `UnsupportedLocale of unsupported_locale ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a list of entities that have been affected by the specified events, based on the \
   specified filter criteria. Entities can refer to individual customer resources, groups of \
   customer resources, or any other construct, depending on the Amazon Web Services service. \
   Events that have impact beyond that of the affected entities, or where the extent of impact is \
   unknown, include at least one entity indicating this.\n\n\
  \ At least one event ARN is required.\n\n\
  \  \n\
   {ul {- This API operation uses pagination. Specify the \
   {!Types.type-describe_affected_entities_request.next_token} parameter in the next request to \
   return more results.} {- This operation supports resource-level permissions. You can use this \
   operation to allow or deny access to specific Health events. For more information, see {{: \
   https://docs.aws.amazon.com/health/latest/ug/security_iam_id-based-policy-examples.html#resource-action-based-conditions \
   }Resource- and action-based conditions} in the {i Health User Guide}.}}"]

module DescribeAffectedEntitiesForOrganization : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidPaginationToken of invalid_pagination_token
    | `UnsupportedLocale of unsupported_locale ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_affected_entities_for_organization_request ->
    ( describe_affected_entities_for_organization_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidPaginationToken of invalid_pagination_token
      | `UnsupportedLocale of unsupported_locale ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_affected_entities_for_organization_request ->
    ( describe_affected_entities_for_organization_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidPaginationToken of invalid_pagination_token
      | `UnsupportedLocale of unsupported_locale ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a list of entities that have been affected by one or more events for one or more \
   accounts in your organization in Organizations, based on the filter criteria. Entities can \
   refer to individual customer resources, groups of customer resources, or any other construct, \
   depending on the Amazon Web Services service.\n\n\
  \ At least one event Amazon Resource Name (ARN) and account ID are required.\n\n\
  \ Before you can call this operation, you must first enable Health to work with Organizations. \
   To do this, call the {{: \
   https://docs.aws.amazon.com/health/latest/APIReference/API_EnableHealthServiceAccessForOrganization.html \
   }EnableHealthServiceAccessForOrganization} operation from your organization's management \
   account.\n\n\
  \  \n\
   {ul {- This API operation uses pagination. Specify the \
   {!Types.type-describe_affected_entities_for_organization_request.next_token} parameter in the \
   next request to return more results.} {- This operation doesn't support resource-level \
   permissions. You can't use this operation to allow or deny access to specific Health events. \
   For more information, see {{: \
   https://docs.aws.amazon.com/health/latest/ug/security_iam_id-based-policy-examples.html#resource-action-based-conditions \
   }Resource- and action-based conditions} in the {i Health User Guide}.}}"]

module DescribeEntityAggregates : sig
  val error_to_string : [ | Smaws_Lib.Protocols.AwsJson.error ] -> string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_entity_aggregates_request ->
    (describe_entity_aggregates_response, [> Smaws_Lib.Protocols.AwsJson.error ]) result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_entity_aggregates_request ->
    ( describe_entity_aggregates_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Returns the number of entities that are affected by each of the specified events."]

module DescribeEntityAggregatesForOrganization : sig
  val error_to_string : [ | Smaws_Lib.Protocols.AwsJson.error ] -> string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_entity_aggregates_for_organization_request ->
    ( describe_entity_aggregates_for_organization_response,
      [> Smaws_Lib.Protocols.AwsJson.error ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_entity_aggregates_for_organization_request ->
    ( describe_entity_aggregates_for_organization_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a list of entity aggregates for your Organizations that are affected by each of the \
   specified events."]

module DescribeEventAggregates : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error | `InvalidPaginationToken of invalid_pagination_token ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_event_aggregates_request ->
    ( describe_event_aggregates_response,
      [> Smaws_Lib.Protocols.AwsJson.error | `InvalidPaginationToken of invalid_pagination_token ]
    )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_event_aggregates_request ->
    ( describe_event_aggregates_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error | `InvalidPaginationToken of invalid_pagination_token ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns the number of events of each event type (issue, scheduled change, and account \
   notification). If no filter is specified, the counts of all events in each category are \
   returned.\n\n\
  \  This API operation uses pagination. Specify the \
   {!Types.type-describe_event_aggregates_request.next_token} parameter in the next request to \
   return more results."]

module DescribeEventDetails : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error | `UnsupportedLocale of unsupported_locale ] -> string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_event_details_request ->
    ( describe_event_details_response,
      [> Smaws_Lib.Protocols.AwsJson.error | `UnsupportedLocale of unsupported_locale ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_event_details_request ->
    ( describe_event_details_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error | `UnsupportedLocale of unsupported_locale ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns detailed information about one or more specified events. Information includes standard \
   event data (Amazon Web Services Region, service, and so on, as returned by {{: \
   https://docs.aws.amazon.com/health/latest/APIReference/API_DescribeEvents.html \
   }DescribeEvents}), a detailed event description, and possible additional metadata that depends \
   upon the nature of the event. Affected entities are not included. To retrieve the entities, use \
   the {{: \
   https://docs.aws.amazon.com/health/latest/APIReference/API_DescribeAffectedEntities.html \
   }DescribeAffectedEntities} operation.\n\n\
  \ If a specified event can't be retrieved, an error message is returned for that event.\n\n\
  \  This operation supports resource-level permissions. You can use this operation to allow or \
   deny access to specific Health events. For more information, see {{: \
   https://docs.aws.amazon.com/health/latest/ug/security_iam_id-based-policy-examples.html#resource-action-based-conditions \
   }Resource- and action-based conditions} in the {i Health User Guide}."]

module DescribeEventDetailsForOrganization : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error | `UnsupportedLocale of unsupported_locale ] -> string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_event_details_for_organization_request ->
    ( describe_event_details_for_organization_response,
      [> Smaws_Lib.Protocols.AwsJson.error | `UnsupportedLocale of unsupported_locale ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_event_details_for_organization_request ->
    ( describe_event_details_for_organization_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error | `UnsupportedLocale of unsupported_locale ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns detailed information about one or more specified events for one or more Amazon Web \
   Services accounts in your organization. This information includes standard event data (such as \
   the Amazon Web Services Region and service), an event description, and (depending on the event) \
   possible metadata. This operation doesn't return affected entities, such as the resources \
   related to the event. To return affected entities, use the {{: \
   https://docs.aws.amazon.com/health/latest/APIReference/API_DescribeAffectedEntitiesForOrganization.html \
   }DescribeAffectedEntitiesForOrganization} operation.\n\n\
  \  Before you can call this operation, you must first enable Health to work with Organizations. \
   To do this, call the {{: \
   https://docs.aws.amazon.com/health/latest/APIReference/API_EnableHealthServiceAccessForOrganization.html \
   }EnableHealthServiceAccessForOrganization} operation from your organization's management \
   account.\n\n\
  \  When you call the {!module-DescribeEventDetailsForOrganization} operation, specify the \
   {!Types.type-describe_event_details_for_organization_request.organization_event_detail_filters} \
   object in the request. Depending on the Health event type, note the following differences:\n\n\
  \ \n\
   {ul {- To return event details for a public event, you must specify a null value for the \
   [awsAccountId] parameter. If you specify an account ID for a public event, Health returns an \
   error message because public events aren't specific to an account.} {- To return event details \
   for an event that is specific to an account in your organization, you must specify the \
   [awsAccountId] parameter in the request. If you don't specify an account ID, Health returns an \
   error message because the event is specific to an account in your organization.}}\n\
  \ For more information, see {{: \
   https://docs.aws.amazon.com/health/latest/APIReference/API_Event.html }Event}.\n\n\
  \  This operation doesn't support resource-level permissions. You can't use this operation to \
   allow or deny access to specific Health events. For more information, see {{: \
   https://docs.aws.amazon.com/health/latest/ug/security_iam_id-based-policy-examples.html#resource-action-based-conditions \
   }Resource- and action-based conditions} in the {i Health User Guide}."]

module DescribeEventTypes : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidPaginationToken of invalid_pagination_token
    | `UnsupportedLocale of unsupported_locale ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_event_types_request ->
    ( describe_event_types_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidPaginationToken of invalid_pagination_token
      | `UnsupportedLocale of unsupported_locale ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_event_types_request ->
    ( describe_event_types_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidPaginationToken of invalid_pagination_token
      | `UnsupportedLocale of unsupported_locale ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns the event types that meet the specified filter criteria. You can use this API operation \
   to find information about the Health event, such as the category, Amazon Web Services service, \
   and event code. The metadata for each event appears in the {{: \
   https://docs.aws.amazon.com/health/latest/APIReference/API_EventType.html }EventType} object. \n\n\
  \ If you don't specify a filter criteria, the API operation returns all event types, in no \
   particular order. \n\n\
  \  This API operation uses pagination. Specify the \
   {!Types.type-describe_event_types_request.next_token} parameter in the next request to return \
   more results."]

module DescribeEvents : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidPaginationToken of invalid_pagination_token
    | `UnsupportedLocale of unsupported_locale ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_events_request ->
    ( describe_events_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidPaginationToken of invalid_pagination_token
      | `UnsupportedLocale of unsupported_locale ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_events_request ->
    ( describe_events_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidPaginationToken of invalid_pagination_token
      | `UnsupportedLocale of unsupported_locale ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns information about events that meet the specified filter criteria. Events are returned \
   in a summary form and do not include the detailed description, any additional metadata that \
   depends on the event type, or any affected resources. To retrieve that information, use the {{: \
   https://docs.aws.amazon.com/health/latest/APIReference/API_DescribeEventDetails.html \
   }DescribeEventDetails} and {{: \
   https://docs.aws.amazon.com/health/latest/APIReference/API_DescribeAffectedEntities.html \
   }DescribeAffectedEntities} operations.\n\n\
  \ If no filter criteria are specified, all events are returned. Results are sorted by \
   [lastModifiedTime], starting with the most recent event.\n\n\
  \  \n\
   {ul {- When you call the {!module-DescribeEvents} operation and specify an entity for the \
   [entityValues] parameter, Health might return public events that aren't specific to that \
   resource. For example, if you call {!module-DescribeEvents} and specify an ID for an Amazon \
   Elastic Compute Cloud (Amazon EC2) instance, Health might return events that aren't specific to \
   that resource or service. To get events that are specific to a service, use the [services] \
   parameter in the {!Types.type-describe_events_request.filter} object. For more information, see \
   {{: https://docs.aws.amazon.com/health/latest/APIReference/API_Event.html }Event}.} {- This API \
   operation uses pagination. Specify the {!Types.type-describe_events_request.next_token} \
   parameter in the next request to return more results.}}"]

module DescribeEventsForOrganization : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidPaginationToken of invalid_pagination_token
    | `UnsupportedLocale of unsupported_locale ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_events_for_organization_request ->
    ( describe_events_for_organization_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidPaginationToken of invalid_pagination_token
      | `UnsupportedLocale of unsupported_locale ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_events_for_organization_request ->
    ( describe_events_for_organization_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidPaginationToken of invalid_pagination_token
      | `UnsupportedLocale of unsupported_locale ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns information about events across your organization in Organizations. You can use \
   the[filters] parameter to specify the events that you want to return. Events are returned in a \
   summary form and don't include the affected accounts, detailed description, any additional \
   metadata that depends on the event type, or any affected resources. To retrieve that \
   information, use the following operations:\n\n\
  \ \n\
   {ul {- {{: \
   https://docs.aws.amazon.com/health/latest/APIReference/API_DescribeAffectedAccountsForOrganization.html \
   }DescribeAffectedAccountsForOrganization}} {- {{: \
   https://docs.aws.amazon.com/health/latest/APIReference/API_DescribeEventDetailsForOrganization.html \
   }DescribeEventDetailsForOrganization}} {- {{: \
   https://docs.aws.amazon.com/health/latest/APIReference/API_DescribeAffectedEntitiesForOrganization.html \
   }DescribeAffectedEntitiesForOrganization}}}\n\
  \ If you don't specify a {!Types.type-describe_events_for_organization_request.filter}, the \
   [DescribeEventsForOrganizations] returns all events across your organization. Results are \
   sorted by [lastModifiedTime], starting with the most recent event. \n\n\
  \ For more information about the different types of Health events, see {{: \
   https://docs.aws.amazon.com/health/latest/APIReference/API_Event.html }Event}.\n\n\
  \ Before you can call this operation, you must first enable Health to work with Organizations. \
   To do this, call the {{: \
   https://docs.aws.amazon.com/health/latest/APIReference/API_EnableHealthServiceAccessForOrganization.html \
   }EnableHealthServiceAccessForOrganization} operation from your organization's management \
   account.\n\n\
  \  This API operation uses pagination. Specify the \
   {!Types.type-describe_events_for_organization_request.next_token} parameter in the next request \
   to return more results."]

module DescribeHealthServiceStatusForOrganization : sig
  val error_to_string : [ | Smaws_Lib.Protocols.AwsJson.error ] -> string

  val request :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    ( describe_health_service_status_for_organization_response,
      [> Smaws_Lib.Protocols.AwsJson.error ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    ( describe_health_service_status_for_organization_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error ] * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This operation provides status information on enabling or disabling Health to work with your \
   organization. To call this operation, you must use the organization's management account."]

module DisableHealthServiceAccessForOrganization : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentModificationException of concurrent_modification_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConcurrentModificationException of concurrent_modification_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConcurrentModificationException of concurrent_modification_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Disables Health from working with Organizations. To call this operation, you must sign in to \
   the organization's management account. For more information, see {{: \
   https://docs.aws.amazon.com/health/latest/ug/aggregate-events.html }Aggregating Health events} \
   in the {i Health User Guide}.\n\n\
  \ This operation doesn't remove the service-linked role from the management account in your \
   organization. You must use the IAM console, API, or Command Line Interface (CLI) to remove the \
   service-linked role. For more information, see {{: \
   https://docs.aws.amazon.com/IAM/latest/UserGuide/using-service-linked-roles.html#delete-service-linked-role \
   }Deleting a Service-Linked Role} in the {i IAM User Guide}.\n\n\
  \  You can also disable the organizational feature by using the Organizations {{: \
   https://docs.aws.amazon.com/organizations/latest/APIReference/API_DisableAWSServiceAccess.html \
   }DisableAWSServiceAccess} API operation. After you call this operation, Health stops \
   aggregating events for all other Amazon Web Services accounts in your organization. If you call \
   the Health API operations for organizational view, Health returns an error. Health continues to \
   aggregate health events for your Amazon Web Services account."]

(** {1:serialization Serialization and Deserialization} *)
module EnableHealthServiceAccessForOrganization : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentModificationException of concurrent_modification_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConcurrentModificationException of concurrent_modification_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ConcurrentModificationException of concurrent_modification_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Enables Health to work with Organizations. You can use the organizational view feature to \
   aggregate events from all Amazon Web Services accounts in your organization in a centralized \
   location. \n\n\
  \ This operation also creates a service-linked role for the management account in the \
   organization. \n\n\
  \  To call this operation, you must meet the following requirements:\n\n\
  \ \n\
   {ul {- You must have a Business, Enterprise On-Ramp, or Enterprise Support plan from {{: \
   http://aws.amazon.com/premiumsupport/ }Amazon Web Services Support} to use the Health API. If \
   you call the Health API from an Amazon Web Services account that doesn't have a Business, \
   Enterprise On-Ramp, or Enterprise Support plan, you receive a [SubscriptionRequiredException] \
   error.} {- You must have permission to call this operation from the organization's management \
   account. For example IAM policies, see {{: \
   https://docs.aws.amazon.com/health/latest/ug/security_iam_id-based-policy-examples.html }Health \
   identity-based policy examples}.}}\n\
  \  If you don't have the required support plan, you can instead use the Health console to enable \
   the organizational view feature. For more information, see {{: \
   https://docs.aws.amazon.com/health/latest/ug/aggregate-events.html }Aggregating Health events} \
   in the {i Health User Guide}."]

module Json_serializers = Json_serializers
module Json_deserializers = Json_deserializers
