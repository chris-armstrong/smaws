[@@@ocaml.text
"Welcome to the Routing Control (Recovery Cluster) API Reference Guide for Amazon Route 53 \
 Application Recovery Controller.\n\n\
\ With Route 53 ARC, you can use routing control with extreme reliability to recover applications \
 by rerouting traffic across Availability Zones or Amazon Web Services Regions. Routing controls \
 are simple on/off switches hosted on a highly available cluster in Route 53 ARC. A cluster \
 provides a set of five redundant Regional endpoints against which you can run API calls to get or \
 update the state of routing controls. To implement failover, you set one routing control to ON \
 and another one to OFF, to reroute traffic from one Availability Zone or Amazon Web Services \
 Region to another. \n\n\
\  {i Be aware that you must specify a Regional endpoint for a cluster when you work with API \
 cluster operations to get or update routing control states in Route 53 ARC.} In addition, you \
 must specify the US West (Oregon) Region for Route 53 ARC API calls. For example, use the \
 parameter [--region us-west-2] with AWS CLI commands. For more information, see {{: \
 https://docs.aws.amazon.com/r53recovery/latest/dg/routing-control.update.api.html } Get and \
 update routing control states using the API} in the Amazon Route 53 Application Recovery \
 Controller Developer Guide.\n\n\
\ This API guide includes information about the API operations for how to get and update routing \
 control states in Route 53 ARC. To work with routing control in Route 53 ARC, you must first \
 create the required components (clusters, control panels, and routing controls) using the \
 recovery cluster configuration API.\n\n\
\ For more information about working with routing control in Route 53 ARC, see the following:\n\n\
\ \n\
 {ul {- Create clusters, control panels, and routing controls by using API operations. For more \
 information, see the {{: https://docs.aws.amazon.com/recovery-cluster/latest/api/ }Recovery \
 Control Configuration API Reference Guide for Amazon Route 53 Application Recovery Controller}.} \
 {- Learn about the components in recovery control, including clusters, routing controls, and \
 control panels, and how to work with Route 53 ARC in the Amazon Web Services console. For more \
 information, see {{: \
 https://docs.aws.amazon.com/r53recovery/latest/dg/introduction-components.html#introduction-components-routing \
 } Recovery control components} in the Amazon Route 53 Application Recovery Controller Developer \
 Guide.} {- Route 53 ARC also provides readiness checks that continually audit resources to help \
 make sure that your applications are scaled and ready to handle failover traffic. For more \
 information about the related API operations, see the {{: \
 https://docs.aws.amazon.com/recovery-readiness/latest/api/ }Recovery Readiness API Reference \
 Guide for Amazon Route 53 Application Recovery Controller}.} {- For more information about \
 creating resilient applications and preparing for recovery readiness with Route 53 ARC, see the \
 {{: https://docs.aws.amazon.com/r53recovery/latest/dg/ }Amazon Route 53 Application Recovery \
 Controller Developer Guide}.}}\n\n\
 Route53 Recovery Cluster client library built on EIO."]

open Types

(** {1:types Types} *)

module Types = Types

(** {1:builders Builders} *)

val make_validation_exception_field :
  message:string_ -> name:string_ -> unit -> validation_exception_field

val make_update_routing_control_states_response : unit -> unit

val make_update_routing_control_state_entry :
  routing_control_state:routing_control_state ->
  routing_control_arn:arn ->
  unit ->
  update_routing_control_state_entry

val make_update_routing_control_states_request :
  ?safety_rules_to_override:arns ->
  update_routing_control_state_entries:update_routing_control_state_entries ->
  unit ->
  update_routing_control_states_request

val make_update_routing_control_state_response : unit -> unit

val make_update_routing_control_state_request :
  ?safety_rules_to_override:arns ->
  routing_control_state:routing_control_state ->
  routing_control_arn:arn ->
  unit ->
  update_routing_control_state_request

val make_routing_control :
  ?owner:owner ->
  ?routing_control_state:routing_control_state ->
  ?routing_control_name:routing_control_name ->
  ?routing_control_arn:arn ->
  ?control_panel_name:control_panel_name ->
  ?control_panel_arn:arn ->
  unit ->
  routing_control

val make_list_routing_controls_response :
  ?next_token:page_token ->
  routing_controls:routing_controls ->
  unit ->
  list_routing_controls_response

val make_list_routing_controls_request :
  ?max_results:max_results ->
  ?next_token:page_token ->
  ?control_panel_arn:arn ->
  unit ->
  list_routing_controls_request

val make_get_routing_control_state_response :
  ?routing_control_name:routing_control_name ->
  routing_control_state:routing_control_state ->
  routing_control_arn:arn ->
  unit ->
  get_routing_control_state_response

val make_get_routing_control_state_request :
  routing_control_arn:arn -> unit -> get_routing_control_state_request
(** {1:operations Operations} *)

module GetRoutingControlState : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `EndpointTemporarilyUnavailableException of endpoint_temporarily_unavailable_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_routing_control_state_request ->
    ( get_routing_control_state_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `EndpointTemporarilyUnavailableException of endpoint_temporarily_unavailable_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_routing_control_state_request ->
    ( get_routing_control_state_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `EndpointTemporarilyUnavailableException of endpoint_temporarily_unavailable_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Get the state for a routing control. A routing control is a simple on/off switch that you can \
   use to route traffic to cells. When a routing control state is set to ON, traffic flows to a \
   cell. When the state is set to OFF, traffic does not flow. \n\n\
  \ Before you can create a routing control, you must first create a cluster, and then host the \
   control in a control panel on the cluster. For more information, see {{: \
   https://docs.aws.amazon.com/r53recovery/latest/dg/routing-control.create.html } Create routing \
   control structures} in the Amazon Route 53 Application Recovery Controller Developer Guide. You \
   access one of the endpoints for the cluster to get or update the routing control state to \
   redirect traffic for your application. \n\n\
  \  {i You must specify Regional endpoints when you work with API cluster operations to get or \
   update routing control states in Route 53 ARC.} \n\n\
  \ To see a code example for getting a routing control state, including accessing Regional \
   cluster endpoints in sequence, see {{: \
   https://docs.aws.amazon.com/r53recovery/latest/dg/service_code_examples_actions.html }API \
   examples} in the Amazon Route 53 Application Recovery Controller Developer Guide.\n\n\
  \ Learn more about working with routing controls in the following topics in the Amazon Route 53 \
   Application Recovery Controller Developer Guide:\n\n\
  \ \n\
   {ul {- {{: https://docs.aws.amazon.com/r53recovery/latest/dg/routing-control.update.html } \
   Viewing and updating routing control states}} {- {{: \
   https://docs.aws.amazon.com/r53recovery/latest/dg/routing-control.html }Working with routing \
   controls in Route 53 ARC}}}"]

module ListRoutingControls : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `EndpointTemporarilyUnavailableException of endpoint_temporarily_unavailable_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_routing_controls_request ->
    ( list_routing_controls_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `EndpointTemporarilyUnavailableException of endpoint_temporarily_unavailable_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_routing_controls_request ->
    ( list_routing_controls_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `EndpointTemporarilyUnavailableException of endpoint_temporarily_unavailable_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "List routing control names and Amazon Resource Names (ARNs), as well as the routing control \
   state for each routing control, along with the control panel name and control panel ARN for the \
   routing controls. If you specify a control panel ARN, this call lists the routing controls in \
   the control panel. Otherwise, it lists all the routing controls in the cluster.\n\n\
  \ A routing control is a simple on/off switch in Route 53 ARC that you can use to route traffic \
   to cells. When a routing control state is set to ON, traffic flows to a cell. When the state is \
   set to OFF, traffic does not flow.\n\n\
  \ Before you can create a routing control, you must first create a cluster, and then host the \
   control in a control panel on the cluster. For more information, see {{: \
   https://docs.aws.amazon.com/r53recovery/latest/dg/routing-control.create.html } Create routing \
   control structures} in the Amazon Route 53 Application Recovery Controller Developer Guide. You \
   access one of the endpoints for the cluster to get or update the routing control state to \
   redirect traffic for your application. \n\n\
  \  {i You must specify Regional endpoints when you work with API cluster operations to use this \
   API operation to list routing controls in Route 53 ARC.} \n\n\
  \ Learn more about working with routing controls in the following topics in the Amazon Route 53 \
   Application Recovery Controller Developer Guide:\n\n\
  \ \n\
   {ul {- {{: https://docs.aws.amazon.com/r53recovery/latest/dg/routing-control.update.html } \
   Viewing and updating routing control states}} {- {{: \
   https://docs.aws.amazon.com/r53recovery/latest/dg/routing-control.html }Working with routing \
   controls in Route 53 ARC}}}"]

module UpdateRoutingControlState : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `EndpointTemporarilyUnavailableException of endpoint_temporarily_unavailable_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_routing_control_state_request ->
    ( update_routing_control_state_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `ConflictException of conflict_exception
      | `EndpointTemporarilyUnavailableException of endpoint_temporarily_unavailable_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_routing_control_state_request ->
    ( update_routing_control_state_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `ConflictException of conflict_exception
      | `EndpointTemporarilyUnavailableException of endpoint_temporarily_unavailable_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Set the state of the routing control to reroute traffic. You can set the value to ON or OFF. \
   When the state is ON, traffic flows to a cell. When the state is OFF, traffic does not flow.\n\n\
  \ With Route 53 ARC, you can add safety rules for routing controls, which are safeguards for \
   routing control state updates that help prevent unexpected outcomes, like fail open traffic \
   routing. However, there are scenarios when you might want to bypass the routing control \
   safeguards that are enforced with safety rules that you've configured. For example, you might \
   want to fail over quickly for disaster recovery, and one or more safety rules might be \
   unexpectedly preventing you from updating a routing control state to reroute traffic. In a \
   \"break glass\" scenario like this, you can override one or more safety rules to change a \
   routing control state and fail over your application.\n\n\
  \ The {!Types.type-update_routing_control_state_request.safety_rules_to_override} property \
   enables you override one or more safety rules and update routing control states. For more \
   information, see {{: \
   https://docs.aws.amazon.com/r53recovery/latest/dg/routing-control.override-safety-rule.html } \
   Override safety rules to reroute traffic} in the Amazon Route 53 Application Recovery \
   Controller Developer Guide.\n\n\
  \  {i You must specify Regional endpoints when you work with API cluster operations to get or \
   update routing control states in Route 53 ARC.} \n\n\
  \ To see a code example for getting a routing control state, including accessing Regional \
   cluster endpoints in sequence, see {{: \
   https://docs.aws.amazon.com/r53recovery/latest/dg/service_code_examples_actions.html }API \
   examples} in the Amazon Route 53 Application Recovery Controller Developer Guide.\n\n\
  \ \n\
   {ul {- {{: https://docs.aws.amazon.com/r53recovery/latest/dg/routing-control.update.html } \
   Viewing and updating routing control states}} {- {{: \
   https://docs.aws.amazon.com/r53recovery/latest/dg/routing-control.html }Working with routing \
   controls overall}}}"]

(** {1:serialization Serialization and Deserialization} *)
module UpdateRoutingControlStates : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `EndpointTemporarilyUnavailableException of endpoint_temporarily_unavailable_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceLimitExceededException of service_limit_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_routing_control_states_request ->
    ( update_routing_control_states_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `ConflictException of conflict_exception
      | `EndpointTemporarilyUnavailableException of endpoint_temporarily_unavailable_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceLimitExceededException of service_limit_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_routing_control_states_request ->
    ( update_routing_control_states_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `ConflictException of conflict_exception
      | `EndpointTemporarilyUnavailableException of endpoint_temporarily_unavailable_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceLimitExceededException of service_limit_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Set multiple routing control states. You can set the value for each state to be ON or OFF. When \
   the state is ON, traffic flows to a cell. When it's OFF, traffic does not flow.\n\n\
  \ With Route 53 ARC, you can add safety rules for routing controls, which are safeguards for \
   routing control state updates that help prevent unexpected outcomes, like fail open traffic \
   routing. However, there are scenarios when you might want to bypass the routing control \
   safeguards that are enforced with safety rules that you've configured. For example, you might \
   want to fail over quickly for disaster recovery, and one or more safety rules might be \
   unexpectedly preventing you from updating a routing control state to reroute traffic. In a \
   \"break glass\" scenario like this, you can override one or more safety rules to change a \
   routing control state and fail over your application.\n\n\
  \ The {!Types.type-update_routing_control_states_request.safety_rules_to_override} property \
   enables you override one or more safety rules and update routing control states. For more \
   information, see {{: \
   https://docs.aws.amazon.com/r53recovery/latest/dg/routing-control.override-safety-rule.html } \
   Override safety rules to reroute traffic} in the Amazon Route 53 Application Recovery \
   Controller Developer Guide.\n\n\
  \  {i You must specify Regional endpoints when you work with API cluster operations to get or \
   update routing control states in Route 53 ARC.} \n\n\
  \ To see a code example for getting a routing control state, including accessing Regional \
   cluster endpoints in sequence, see {{: \
   https://docs.aws.amazon.com/r53recovery/latest/dg/service_code_examples_actions.html }API \
   examples} in the Amazon Route 53 Application Recovery Controller Developer Guide.\n\n\
  \ \n\
   {ul {- {{: https://docs.aws.amazon.com/r53recovery/latest/dg/routing-control.update.html } \
   Viewing and updating routing control states}} {- {{: \
   https://docs.aws.amazon.com/r53recovery/latest/dg/routing-control.html }Working with routing \
   controls overall}}}"]

module Json_serializers = Json_serializers
module Json_deserializers = Json_deserializers
