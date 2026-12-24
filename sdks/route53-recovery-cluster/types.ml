type nonrec validation_exception_reason =
  | OTHER [@ocaml.doc ""]
  | FIELD_VALIDATION_FAILED [@ocaml.doc ""]
  | CANNOT_PARSE [@ocaml.doc ""]
  | UNKNOWN_OPERATION [@ocaml.doc ""]
[@@ocaml.doc "Reason the request failed validation"]

type nonrec string_ = string [@@ocaml.doc ""]

type nonrec validation_exception_field = {
  message : string_; [@ocaml.doc "Information about the validation exception."]
  name : string_; [@ocaml.doc "The field that had the validation exception."]
}
[@@ocaml.doc "There was a validation error on the request."]

type nonrec validation_exception_field_list = validation_exception_field list [@@ocaml.doc ""]

type nonrec validation_exception = {
  fields : validation_exception_field_list option; [@ocaml.doc ""]
  reason : validation_exception_reason option; [@ocaml.doc ""]
  message : string_; [@ocaml.doc ""]
}
[@@ocaml.doc "There was a validation error on the request."]

type nonrec update_routing_control_states_response = unit [@@ocaml.doc ""]

type nonrec arn = string [@@ocaml.doc ""]

type nonrec routing_control_state = Off [@ocaml.doc ""] | On [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec update_routing_control_state_entry = {
  routing_control_state : routing_control_state;
      [@ocaml.doc "The routing control state in a set of routing control state entries."]
  routing_control_arn : arn;
      [@ocaml.doc "The Amazon Resource Name (ARN) for a routing control state entry."]
}
[@@ocaml.doc "A routing control state entry."]

type nonrec update_routing_control_state_entries = update_routing_control_state_entry list
[@@ocaml.doc ""]

type nonrec arns = arn list [@@ocaml.doc ""]

type nonrec update_routing_control_states_request = {
  safety_rules_to_override : arns option;
      [@ocaml.doc
        "The Amazon Resource Names (ARNs) for the safety rules that you want to override when \
         you're updating routing control states. You can override one safety rule or multiple \
         safety rules by including one or more ARNs, separated by commas.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/r53recovery/latest/dg/routing-control.override-safety-rule.html \
         } Override safety rules to reroute traffic} in the Amazon Route 53 Application Recovery \
         Controller Developer Guide."]
  update_routing_control_state_entries : update_routing_control_state_entries;
      [@ocaml.doc "A set of routing control entries that you want to update."]
}
[@@ocaml.doc ""]

type nonrec retry_after_seconds = int [@@ocaml.doc ""]

type nonrec throttling_exception = {
  retry_after_seconds : retry_after_seconds option; [@ocaml.doc ""]
  message : string_; [@ocaml.doc ""]
}
[@@ocaml.doc "The request was denied because of request throttling."]

type nonrec service_limit_exceeded_exception = {
  service_code : string_; [@ocaml.doc "The service code of the limit that was exceeded."]
  limit_code : string_; [@ocaml.doc "The code of the limit that was exceeded."]
  resource_type : string_ option; [@ocaml.doc "The resource type of the limit that was exceeded."]
  resource_id : string_ option;
      [@ocaml.doc "The resource identifier of the limit that was exceeded."]
  message : string_; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The request can't update that many routing control states at the same time. Try again with \
   fewer routing control states."]

type nonrec resource_not_found_exception = {
  resource_type : string_; [@ocaml.doc "Hypothetical resource type that was not found"]
  resource_id : string_; [@ocaml.doc "Hypothetical resource identifier that was not found"]
  message : string_; [@ocaml.doc ""]
}
[@@ocaml.doc "The request references a routing control or control panel that was not found."]

type nonrec internal_server_exception = {
  retry_after_seconds : retry_after_seconds option; [@ocaml.doc ""]
  message : string_; [@ocaml.doc ""]
}
[@@ocaml.doc "There was an unexpected error during processing of the request."]

type nonrec endpoint_temporarily_unavailable_exception = { message : string_ [@ocaml.doc ""] }
[@@ocaml.doc "The cluster endpoint isn't available. Try another cluster endpoint."]

type nonrec conflict_exception = {
  resource_type : string_; [@ocaml.doc "Type of the resource in use"]
  resource_id : string_; [@ocaml.doc "Identifier of the resource in use"]
  message : string_; [@ocaml.doc "Description of the ConflictException error"]
}
[@@ocaml.doc "There was a conflict with this request. Try again."]

type nonrec access_denied_exception = { message : string_ [@ocaml.doc ""] }
[@@ocaml.doc "You don't have sufficient permissions to perform this action."]

type nonrec update_routing_control_state_response = unit [@@ocaml.doc ""]

type nonrec update_routing_control_state_request = {
  safety_rules_to_override : arns option;
      [@ocaml.doc
        "The Amazon Resource Names (ARNs) for the safety rules that you want to override when \
         you're updating the state of a routing control. You can override one safety rule or \
         multiple safety rules by including one or more ARNs, separated by commas.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/r53recovery/latest/dg/routing-control.override-safety-rule.html \
         } Override safety rules to reroute traffic} in the Amazon Route 53 Application Recovery \
         Controller Developer Guide."]
  routing_control_state : routing_control_state;
      [@ocaml.doc "The state of the routing control. You can set the value to ON or OFF."]
  routing_control_arn : arn;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) for the routing control that you want to update the state \
         for."]
}
[@@ocaml.doc ""]

type nonrec control_panel_name = string [@@ocaml.doc ""]

type nonrec routing_control_name = string [@@ocaml.doc ""]

type nonrec owner = string [@@ocaml.doc ""]

type nonrec routing_control = {
  owner : owner option;
      [@ocaml.doc "The Amazon Web Services account ID of the routing control owner."]
  routing_control_state : routing_control_state option;
      [@ocaml.doc
        "The current state of the routing control. When a routing control state is set to ON, \
         traffic flows to a cell. When the state is set to OFF, traffic does not flow."]
  routing_control_name : routing_control_name option;
      [@ocaml.doc "The name of the routing control."]
  routing_control_arn : arn option;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the routing control."]
  control_panel_name : control_panel_name option;
      [@ocaml.doc
        "The name of the control panel where the routing control is located. Only ASCII characters \
         are supported for control panel names."]
  control_panel_arn : arn option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the control panel where the routing control is located."]
}
[@@ocaml.doc
  "A routing control, which is a simple on/off switch that you can use to route traffic to cells. \
   When a routing control state is set to ON, traffic flows to a cell. When the state is set to \
   OFF, traffic does not flow."]

type nonrec routing_controls = routing_control list [@@ocaml.doc ""]

type nonrec page_token = string [@@ocaml.doc ""]

type nonrec list_routing_controls_response = {
  next_token : page_token option;
      [@ocaml.doc
        "The token for the next set of results. You receive this token from a previous call."]
  routing_controls : routing_controls; [@ocaml.doc "The list of routing controls."]
}
[@@ocaml.doc ""]

type nonrec max_results = int [@@ocaml.doc ""]

type nonrec list_routing_controls_request = {
  max_results : max_results option;
      [@ocaml.doc
        "The number of routing controls objects that you want to return with this call. The \
         default value is 500."]
  next_token : page_token option;
      [@ocaml.doc
        "The token for the next set of results. You receive this token from a previous call."]
  control_panel_arn : arn option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the control panel of the routing controls to list."]
}
[@@ocaml.doc ""]

type nonrec get_routing_control_state_response = {
  routing_control_name : routing_control_name option; [@ocaml.doc "The routing control name."]
  routing_control_state : routing_control_state; [@ocaml.doc "The state of the routing control."]
  routing_control_arn : arn; [@ocaml.doc "The Amazon Resource Name (ARN) of the response."]
}
[@@ocaml.doc ""]

type nonrec get_routing_control_state_request = {
  routing_control_arn : arn;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) for the routing control that you want to get the state for."]
}
[@@ocaml.doc ""]
