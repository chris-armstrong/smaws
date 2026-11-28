type nonrec vpc_id = string [@@ocaml.doc ""]

type nonrec error_description = string [@@ocaml.doc ""]

type nonrec unsupported_protocol_exception = { message : error_description option [@ocaml.doc ""] }
[@@ocaml.doc "The specified protocol or signature version is not supported."]

type nonrec unhealthy_threshold = int [@@ocaml.doc ""]

type nonrec too_many_tags_exception = { message : error_description option [@ocaml.doc ""] }
[@@ocaml.doc
  "The quota for the number of tags that can be assigned to a load balancer has been reached."]

type nonrec too_many_policies_exception = { message : error_description option [@ocaml.doc ""] }
[@@ocaml.doc "The quota for the number of policies for this load balancer has been reached."]

type nonrec too_many_access_points_exception = {
  message : error_description option; [@ocaml.doc ""]
}
[@@ocaml.doc "The quota for the number of load balancers has been reached."]

type nonrec tag_value = string [@@ocaml.doc ""]

type nonrec tag_key = string [@@ocaml.doc ""]

type nonrec tag = {
  value : tag_value option; [@ocaml.doc "The value of the tag."]
  key : tag_key; [@ocaml.doc "The key of the tag."]
}
[@@ocaml.doc "Information about a tag."]

type nonrec tag_list = tag list [@@ocaml.doc ""]

type nonrec tag_key_only = { key : tag_key option [@ocaml.doc "The name of the key."] }
[@@ocaml.doc "The key of a tag."]

type nonrec tag_key_list = tag_key_only list [@@ocaml.doc ""]

type nonrec access_point_name = string [@@ocaml.doc ""]

type nonrec tag_description = {
  tags : tag_list option; [@ocaml.doc "The tags."]
  load_balancer_name : access_point_name option; [@ocaml.doc "The name of the load balancer."]
}
[@@ocaml.doc "The tags associated with a load balancer."]

type nonrec tag_descriptions = tag_description list [@@ocaml.doc ""]

type nonrec subnet_id = string [@@ocaml.doc ""]

type nonrec subnets = subnet_id list [@@ocaml.doc ""]

type nonrec subnet_not_found_exception = { message : error_description option [@ocaml.doc ""] }
[@@ocaml.doc "One or more of the specified subnets do not exist."]

type nonrec state = string [@@ocaml.doc ""]

type nonrec security_group_owner_alias = string [@@ocaml.doc ""]

type nonrec security_group_name = string [@@ocaml.doc ""]

type nonrec source_security_group = {
  group_name : security_group_name option; [@ocaml.doc "The name of the security group."]
  owner_alias : security_group_owner_alias option; [@ocaml.doc "The owner of the security group."]
}
[@@ocaml.doc "Information about a source security group."]

type nonrec set_load_balancer_policies_of_listener_output = unit [@@ocaml.doc ""]

type nonrec access_point_port = int [@@ocaml.doc ""]

type nonrec policy_name = string [@@ocaml.doc ""]

type nonrec policy_names = policy_name list [@@ocaml.doc ""]

type nonrec set_load_balancer_policies_of_listener_input = {
  policy_names : policy_names;
      [@ocaml.doc
        "The names of the policies. This list must include all policies to be enabled. If you omit \
         a policy that is currently enabled, it is disabled. If the list is empty, all current \
         policies are disabled."]
  load_balancer_port : access_point_port; [@ocaml.doc "The external port of the load balancer."]
  load_balancer_name : access_point_name; [@ocaml.doc "The name of the load balancer."]
}
[@@ocaml.doc "Contains the parameters for SetLoadBalancePoliciesOfListener."]

type nonrec policy_not_found_exception = { message : error_description option [@ocaml.doc ""] }
[@@ocaml.doc "One or more of the specified policies do not exist."]

type nonrec listener_not_found_exception = { message : error_description option [@ocaml.doc ""] }
[@@ocaml.doc "The load balancer does not have a listener configured at the specified port."]

type nonrec invalid_configuration_request_exception = {
  message : error_description option; [@ocaml.doc ""]
}
[@@ocaml.doc "The requested configuration change is not valid."]

type nonrec access_point_not_found_exception = {
  message : error_description option; [@ocaml.doc ""]
}
[@@ocaml.doc "The specified load balancer does not exist."]

type nonrec set_load_balancer_policies_for_backend_server_output = unit [@@ocaml.doc ""]

type nonrec end_point_port = int [@@ocaml.doc ""]

type nonrec set_load_balancer_policies_for_backend_server_input = {
  policy_names : policy_names;
      [@ocaml.doc
        "The names of the policies. If the list is empty, then all current polices are removed \
         from the EC2 instance."]
  instance_port : end_point_port; [@ocaml.doc "The port number associated with the EC2 instance."]
  load_balancer_name : access_point_name; [@ocaml.doc "The name of the load balancer."]
}
[@@ocaml.doc "Contains the parameters for SetLoadBalancerPoliciesForBackendServer."]

type nonrec set_load_balancer_listener_ssl_certificate_output = unit [@@ocaml.doc ""]

type nonrec ssl_certificate_id = string [@@ocaml.doc ""]

type nonrec set_load_balancer_listener_ssl_certificate_input = {
  ssl_certificate_id : ssl_certificate_id;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the SSL certificate."]
  load_balancer_port : access_point_port;
      [@ocaml.doc "The port that uses the specified SSL certificate."]
  load_balancer_name : access_point_name; [@ocaml.doc "The name of the load balancer."]
}
[@@ocaml.doc "Contains the parameters for SetLoadBalancerListenerSSLCertificate."]

type nonrec certificate_not_found_exception = { message : error_description option [@ocaml.doc ""] }
[@@ocaml.doc
  "The specified ARN does not refer to a valid SSL certificate in AWS Identity and Access \
   Management (IAM) or AWS Certificate Manager (ACM). Note that if you recently uploaded the \
   certificate to IAM, this error might indicate that the certificate is not fully available yet."]

type nonrec security_group_id = string [@@ocaml.doc ""]

type nonrec security_groups = security_group_id list [@@ocaml.doc ""]

type nonrec s3_bucket_name = string [@@ocaml.doc ""]

type nonrec remove_tags_output = unit [@@ocaml.doc ""]

type nonrec load_balancer_names = access_point_name list [@@ocaml.doc ""]

type nonrec remove_tags_input = {
  tags : tag_key_list; [@ocaml.doc "The list of tag keys to remove."]
  load_balancer_names : load_balancer_names;
      [@ocaml.doc
        "The name of the load balancer. You can specify a maximum of one load balancer name."]
}
[@@ocaml.doc "Contains the parameters for RemoveTags."]

type nonrec availability_zone = string [@@ocaml.doc ""]

type nonrec availability_zones = availability_zone list [@@ocaml.doc ""]

type nonrec remove_availability_zones_output = {
  availability_zones : availability_zones option;
      [@ocaml.doc "The remaining Availability Zones for the load balancer."]
}
[@@ocaml.doc "Contains the output for DisableAvailabilityZonesForLoadBalancer."]

type nonrec remove_availability_zones_input = {
  availability_zones : availability_zones; [@ocaml.doc "The Availability Zones."]
  load_balancer_name : access_point_name; [@ocaml.doc "The name of the load balancer."]
}
[@@ocaml.doc "Contains the parameters for DisableAvailabilityZonesForLoadBalancer."]

type nonrec invalid_end_point_exception = { message : error_description option [@ocaml.doc ""] }
[@@ocaml.doc "The specified endpoint is not valid."]

type nonrec instance_id = string [@@ocaml.doc ""]

type nonrec instance = { instance_id : instance_id option [@ocaml.doc "The instance ID."] }
[@@ocaml.doc "The ID of an EC2 instance."]

type nonrec instances = instance list [@@ocaml.doc ""]

type nonrec register_end_points_output = {
  instances : instances option; [@ocaml.doc "The updated list of instances for the load balancer."]
}
[@@ocaml.doc "Contains the output of RegisterInstancesWithLoadBalancer."]

type nonrec register_end_points_input = {
  instances : instances; [@ocaml.doc "The IDs of the instances."]
  load_balancer_name : access_point_name; [@ocaml.doc "The name of the load balancer."]
}
[@@ocaml.doc "Contains the parameters for RegisterInstancesWithLoadBalancer."]

type nonrec reason_code = string [@@ocaml.doc ""]

type nonrec protocol = string [@@ocaml.doc ""]

type nonrec ports = access_point_port list [@@ocaml.doc ""]

type nonrec policy_type_not_found_exception = { message : error_description option [@ocaml.doc ""] }
[@@ocaml.doc "One or more of the specified policy types do not exist."]

type nonrec policy_type_name = string [@@ocaml.doc ""]

type nonrec policy_type_names = policy_type_name list [@@ocaml.doc ""]

type nonrec description = string [@@ocaml.doc ""]

type nonrec attribute_name = string [@@ocaml.doc ""]

type nonrec attribute_type = string [@@ocaml.doc ""]

type nonrec default_value = string [@@ocaml.doc ""]

type nonrec cardinality = string [@@ocaml.doc ""]

type nonrec policy_attribute_type_description = {
  cardinality : cardinality option;
      [@ocaml.doc
        "The cardinality of the attribute.\n\n\
        \ Valid values:\n\n\
        \ \n\
         {ul {- ONE(1) : Single value required} {- ZERO_OR_ONE(0..1) : Up to one value is allowed} \
         {- ZERO_OR_MORE(0..*) : Optional. Multiple values are allowed} {- ONE_OR_MORE(1..*0) : \
         Required. Multiple values are allowed}}"]
  default_value : default_value option;
      [@ocaml.doc "The default value of the attribute, if applicable."]
  description : description option; [@ocaml.doc "A description of the attribute."]
  attribute_type : attribute_type option;
      [@ocaml.doc "The type of the attribute. For example, [Boolean] or [Integer]."]
  attribute_name : attribute_name option; [@ocaml.doc "The name of the attribute."]
}
[@@ocaml.doc "Information about a policy attribute type."]

type nonrec policy_attribute_type_descriptions = policy_attribute_type_description list
[@@ocaml.doc ""]

type nonrec policy_type_description = {
  policy_attribute_type_descriptions : policy_attribute_type_descriptions option;
      [@ocaml.doc
        "The description of the policy attributes associated with the policies defined by Elastic \
         Load Balancing."]
  description : description option; [@ocaml.doc "A description of the policy type."]
  policy_type_name : policy_type_name option; [@ocaml.doc "The name of the policy type."]
}
[@@ocaml.doc "Information about a policy type."]

type nonrec policy_type_descriptions = policy_type_description list [@@ocaml.doc ""]

type nonrec attribute_value = string [@@ocaml.doc ""]

type nonrec policy_attribute_description = {
  attribute_value : attribute_value option; [@ocaml.doc "The value of the attribute."]
  attribute_name : attribute_name option; [@ocaml.doc "The name of the attribute."]
}
[@@ocaml.doc "Information about a policy attribute."]

type nonrec policy_attribute_descriptions = policy_attribute_description list [@@ocaml.doc ""]

type nonrec policy_description = {
  policy_attribute_descriptions : policy_attribute_descriptions option;
      [@ocaml.doc "The policy attributes."]
  policy_type_name : policy_type_name option; [@ocaml.doc "The name of the policy type."]
  policy_name : policy_name option; [@ocaml.doc "The name of the policy."]
}
[@@ocaml.doc "Information about a policy."]

type nonrec policy_descriptions = policy_description list [@@ocaml.doc ""]

type nonrec policy_attribute = {
  attribute_value : attribute_value option; [@ocaml.doc "The value of the attribute."]
  attribute_name : attribute_name option; [@ocaml.doc "The name of the attribute."]
}
[@@ocaml.doc "Information about a policy attribute."]

type nonrec policy_attributes = policy_attribute list [@@ocaml.doc ""]

type nonrec cookie_name = string [@@ocaml.doc ""]

type nonrec app_cookie_stickiness_policy = {
  cookie_name : cookie_name option;
      [@ocaml.doc "The name of the application cookie used for stickiness."]
  policy_name : policy_name option;
      [@ocaml.doc
        "The mnemonic name for the policy being created. The name must be unique within a set of \
         policies for this load balancer."]
}
[@@ocaml.doc "Information about a policy for application-controlled session stickiness."]

type nonrec app_cookie_stickiness_policies = app_cookie_stickiness_policy list [@@ocaml.doc ""]

type nonrec cookie_expiration_period = Smaws_Lib.CoreTypes.Int64.t [@@ocaml.doc ""]

type nonrec lb_cookie_stickiness_policy = {
  cookie_expiration_period : cookie_expiration_period option;
      [@ocaml.doc
        "The time period, in seconds, after which the cookie should be considered stale. If this \
         parameter is not specified, the stickiness session lasts for the duration of the browser \
         session."]
  policy_name : policy_name option;
      [@ocaml.doc
        "The name of the policy. This name must be unique within the set of policies for this load \
         balancer."]
}
[@@ocaml.doc "Information about a policy for duration-based session stickiness."]

type nonrec lb_cookie_stickiness_policies = lb_cookie_stickiness_policy list [@@ocaml.doc ""]

type nonrec policies = {
  other_policies : policy_names option;
      [@ocaml.doc "The policies other than the stickiness policies."]
  lb_cookie_stickiness_policies : lb_cookie_stickiness_policies option;
      [@ocaml.doc "The stickiness policies created using [CreateLBCookieStickinessPolicy]."]
  app_cookie_stickiness_policies : app_cookie_stickiness_policies option;
      [@ocaml.doc "The stickiness policies created using [CreateAppCookieStickinessPolicy]."]
}
[@@ocaml.doc "The policies for a load balancer."]

type nonrec page_size = int [@@ocaml.doc ""]

type nonrec operation_not_permitted_exception = {
  message : error_description option; [@ocaml.doc ""]
}
[@@ocaml.doc "This operation is not allowed."]

type nonrec name = string [@@ocaml.doc ""]

type nonrec cross_zone_load_balancing_enabled = bool [@@ocaml.doc ""]

type nonrec cross_zone_load_balancing = {
  enabled : cross_zone_load_balancing_enabled;
      [@ocaml.doc "Specifies whether cross-zone load balancing is enabled for the load balancer."]
}
[@@ocaml.doc "Information about the {!type-cross_zone_load_balancing} attribute."]

type nonrec access_log_enabled = bool [@@ocaml.doc ""]

type nonrec access_log_interval = int [@@ocaml.doc ""]

type nonrec access_log_prefix = string [@@ocaml.doc ""]

type nonrec access_log = {
  s3_bucket_prefix : access_log_prefix option;
      [@ocaml.doc
        "The logical hierarchy you created for your Amazon S3 bucket, for example \
         [my-bucket-prefix/prod]. If the prefix is not provided, the log is placed at the root \
         level of the bucket."]
  emit_interval : access_log_interval option;
      [@ocaml.doc
        "The interval for publishing the access logs. You can specify an interval of either 5 \
         minutes or 60 minutes.\n\n\
        \ Default: 60 minutes"]
  s3_bucket_name : s3_bucket_name option;
      [@ocaml.doc "The name of the Amazon S3 bucket where the access logs are stored."]
  enabled : access_log_enabled;
      [@ocaml.doc "Specifies whether access logs are enabled for the load balancer."]
}
[@@ocaml.doc "Information about the {!type-access_log} attribute."]

type nonrec connection_draining_enabled = bool [@@ocaml.doc ""]

type nonrec connection_draining_timeout = int [@@ocaml.doc ""]

type nonrec connection_draining = {
  timeout : connection_draining_timeout option;
      [@ocaml.doc
        "The maximum time, in seconds, to keep the existing connections open before deregistering \
         the instances."]
  enabled : connection_draining_enabled;
      [@ocaml.doc "Specifies whether connection draining is enabled for the load balancer."]
}
[@@ocaml.doc "Information about the {!type-connection_draining} attribute."]

type nonrec idle_timeout = int [@@ocaml.doc ""]

type nonrec connection_settings = {
  idle_timeout : idle_timeout;
      [@ocaml.doc
        "The time, in seconds, that the connection is allowed to be idle (no data has been sent \
         over the connection) before it is closed by the load balancer."]
}
[@@ocaml.doc "Information about the {!type-connection_settings} attribute."]

type nonrec additional_attribute_key = string [@@ocaml.doc ""]

type nonrec additional_attribute_value = string [@@ocaml.doc ""]

type nonrec additional_attribute = {
  value : additional_attribute_value option; [@ocaml.doc "This value of the attribute."]
  key : additional_attribute_key option;
      [@ocaml.doc
        "The name of the attribute.\n\n\
        \ The following attribute is supported.\n\n\
        \ \n\
         {ul {- [elb.http.desyncmitigationmode] - Determines how the load balancer handles \
         requests that might pose a security risk to your application. The possible values are \
         [monitor], [defensive], and [strictest]. The default is [defensive].}}"]
}
[@@ocaml.doc "Information about additional load balancer attributes."]

type nonrec additional_attributes = additional_attribute list [@@ocaml.doc ""]

type nonrec load_balancer_attributes = {
  additional_attributes : additional_attributes option; [@ocaml.doc "Any additional attributes."]
  connection_settings : connection_settings option;
      [@ocaml.doc
        "If enabled, the load balancer allows the connections to remain idle (no data is sent over \
         the connection) for the specified duration.\n\n\
        \ By default, Elastic Load Balancing maintains a 60-second idle connection timeout for \
         both front-end and back-end connections of your load balancer. For more information, see \
         {{: \
         https://docs.aws.amazon.com/elasticloadbalancing/latest/classic/config-idle-timeout.html \
         }Configure Idle Connection Timeout} in the {i Classic Load Balancers Guide}."]
  connection_draining : connection_draining option;
      [@ocaml.doc
        "If enabled, the load balancer allows existing requests to complete before the load \
         balancer shifts traffic away from a deregistered or unhealthy instance.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/elasticloadbalancing/latest/classic/config-conn-drain.html \
         }Configure Connection Draining} in the {i Classic Load Balancers Guide}."]
  access_log : access_log option;
      [@ocaml.doc
        "If enabled, the load balancer captures detailed information of all requests and delivers \
         the information to the Amazon S3 bucket that you specify.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/elasticloadbalancing/latest/classic/enable-access-logs.html \
         }Enable Access Logs} in the {i Classic Load Balancers Guide}."]
  cross_zone_load_balancing : cross_zone_load_balancing option;
      [@ocaml.doc
        "If enabled, the load balancer routes the request traffic evenly across all instances \
         regardless of the Availability Zones.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/elasticloadbalancing/latest/classic/enable-disable-crosszone-lb.html \
         }Configure Cross-Zone Load Balancing} in the {i Classic Load Balancers Guide}."]
}
[@@ocaml.doc "The attributes for a load balancer."]

type nonrec modify_load_balancer_attributes_output = {
  load_balancer_attributes : load_balancer_attributes option;
      [@ocaml.doc "Information about the load balancer attributes."]
  load_balancer_name : access_point_name option; [@ocaml.doc "The name of the load balancer."]
}
[@@ocaml.doc "Contains the output of ModifyLoadBalancerAttributes."]

type nonrec modify_load_balancer_attributes_input = {
  load_balancer_attributes : load_balancer_attributes;
      [@ocaml.doc "The attributes for the load balancer."]
  load_balancer_name : access_point_name; [@ocaml.doc "The name of the load balancer."]
}
[@@ocaml.doc "Contains the parameters for ModifyLoadBalancerAttributes."]

type nonrec load_balancer_attribute_not_found_exception = {
  message : error_description option; [@ocaml.doc ""]
}
[@@ocaml.doc "The specified load balancer attribute does not exist."]

type nonrec max = string [@@ocaml.doc ""]

type nonrec marker = string [@@ocaml.doc ""]

type nonrec load_balancer_scheme = string [@@ocaml.doc ""]

type nonrec load_balancer_names_max20 = access_point_name list [@@ocaml.doc ""]

type nonrec dns_name = string [@@ocaml.doc ""]

type nonrec instance_port = int [@@ocaml.doc ""]

type nonrec listener = {
  ssl_certificate_id : ssl_certificate_id option;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the server certificate."]
  instance_port : instance_port; [@ocaml.doc "The port on which the instance is listening."]
  instance_protocol : protocol option;
      [@ocaml.doc
        "The protocol to use for routing traffic to instances: HTTP, HTTPS, TCP, or SSL.\n\n\
        \ If the front-end protocol is TCP or SSL, the back-end protocol must be TCP or SSL. If \
         the front-end protocol is HTTP or HTTPS, the back-end protocol must be HTTP or HTTPS.\n\n\
        \ If there is another listener with the same {!type-listener.instance_port} whose \
         {!type-listener.instance_protocol} is secure, (HTTPS or SSL), the listener's \
         {!type-listener.instance_protocol} must also be secure.\n\n\
        \ If there is another listener with the same {!type-listener.instance_port} whose \
         {!type-listener.instance_protocol} is HTTP or TCP, the listener's \
         {!type-listener.instance_protocol} must be HTTP or TCP."]
  load_balancer_port : access_point_port;
      [@ocaml.doc
        "The port on which the load balancer is listening. On EC2-VPC, you can specify any port \
         from the range 1-65535. On EC2-Classic, you can specify any port from the following list: \
         25, 80, 443, 465, 587, 1024-65535."]
  protocol : protocol;
      [@ocaml.doc
        "The load balancer transport protocol to use for routing: HTTP, HTTPS, TCP, or SSL."]
}
[@@ocaml.doc
  "Information about a listener.\n\n\
  \ For information about the protocols and the ports supported by Elastic Load Balancing, see {{: \
   https://docs.aws.amazon.com/elasticloadbalancing/latest/classic/elb-listener-config.html \
   }Listeners for Your Classic Load Balancer} in the {i Classic Load Balancers Guide}."]

type nonrec listener_description = {
  policy_names : policy_names option;
      [@ocaml.doc "The policies. If there are no policies enabled, the list is empty."]
  listener : listener option; [@ocaml.doc "The listener."]
}
[@@ocaml.doc "The policies enabled for a listener."]

type nonrec listener_descriptions = listener_description list [@@ocaml.doc ""]

type nonrec backend_server_description = {
  policy_names : policy_names option;
      [@ocaml.doc "The names of the policies enabled for the EC2 instance."]
  instance_port : instance_port option;
      [@ocaml.doc "The port on which the EC2 instance is listening."]
}
[@@ocaml.doc "Information about the configuration of an EC2 instance."]

type nonrec backend_server_descriptions = backend_server_description list [@@ocaml.doc ""]

type nonrec health_check_target = string [@@ocaml.doc ""]

type nonrec health_check_interval = int [@@ocaml.doc ""]

type nonrec health_check_timeout = int [@@ocaml.doc ""]

type nonrec healthy_threshold = int [@@ocaml.doc ""]

type nonrec health_check = {
  healthy_threshold : healthy_threshold;
      [@ocaml.doc
        "The number of consecutive health checks successes required before moving the instance to \
         the [Healthy] state."]
  unhealthy_threshold : unhealthy_threshold;
      [@ocaml.doc
        "The number of consecutive health check failures required before moving the instance to \
         the [Unhealthy] state."]
  timeout : health_check_timeout;
      [@ocaml.doc
        "The amount of time, in seconds, during which no response means a failed health check.\n\n\
        \ This value must be less than the {!type-health_check.interval} value."]
  interval : health_check_interval;
      [@ocaml.doc
        "The approximate interval, in seconds, between health checks of an individual instance."]
  target : health_check_target;
      [@ocaml.doc
        "The instance being checked. The protocol is either TCP, HTTP, HTTPS, or SSL. The range of \
         valid ports is one (1) through 65535.\n\n\
        \ TCP is the default, specified as a TCP: port pair, for example \"TCP:5000\". In this \
         case, a health check simply attempts to open a TCP connection to the instance on the \
         specified port. Failure to connect within the configured timeout is considered \
         unhealthy.\n\n\
        \ SSL is also specified as SSL: port pair, for example, SSL:5000.\n\n\
        \ For HTTP/HTTPS, you must include a ping path in the string. HTTP is specified as a \
         HTTP:port;/;PathToPing; grouping, for example \"HTTP:80/weather/us/wa/seattle\". In this \
         case, a HTTP GET request is issued to the instance on the given port and path. Any answer \
         other than \"200 OK\" within the timeout period is considered unhealthy.\n\n\
        \ The total length of the HTTP ping target must be 1024 16-bit Unicode characters or less."]
}
[@@ocaml.doc "Information about a health check."]

type nonrec created_time = Smaws_Lib.CoreTypes.Timestamp.t [@@ocaml.doc ""]

type nonrec load_balancer_description = {
  scheme : load_balancer_scheme option;
      [@ocaml.doc
        "The type of load balancer. Valid only for load balancers in a VPC.\n\n\
        \ If {!type-load_balancer_description.scheme} is [internet-facing], the load balancer has \
         a public DNS name that resolves to a public IP address.\n\n\
        \ If {!type-load_balancer_description.scheme} is [internal], the load balancer has a \
         public DNS name that resolves to a private IP address."]
  created_time : created_time option;
      [@ocaml.doc "The date and time the load balancer was created."]
  security_groups : security_groups option;
      [@ocaml.doc
        "The security groups for the load balancer. Valid only for load balancers in a VPC."]
  source_security_group : source_security_group option;
      [@ocaml.doc
        "The security group for the load balancer, which you can use as part of your inbound rules \
         for your registered instances. To only allow traffic from load balancers, add a security \
         group rule that specifies this source security group as the inbound source."]
  health_check : health_check option;
      [@ocaml.doc "Information about the health checks conducted on the load balancer."]
  instances : instances option; [@ocaml.doc "The IDs of the instances for the load balancer."]
  vpc_id : vpc_id option; [@ocaml.doc "The ID of the VPC for the load balancer."]
  subnets : subnets option; [@ocaml.doc "The IDs of the subnets for the load balancer."]
  availability_zones : availability_zones option;
      [@ocaml.doc "The Availability Zones for the load balancer."]
  backend_server_descriptions : backend_server_descriptions option;
      [@ocaml.doc "Information about your EC2 instances."]
  policies : policies option; [@ocaml.doc "The policies defined for the load balancer."]
  listener_descriptions : listener_descriptions option;
      [@ocaml.doc "The listeners for the load balancer."]
  canonical_hosted_zone_name_i_d : dns_name option;
      [@ocaml.doc "The ID of the Amazon Route 53 hosted zone for the load balancer."]
  canonical_hosted_zone_name : dns_name option;
      [@ocaml.doc
        "The DNS name of the load balancer.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/elasticloadbalancing/latest/classic/using-domain-names-with-elb.html \
         }Configure a Custom Domain Name} in the {i Classic Load Balancers Guide}."]
  dns_name : dns_name option; [@ocaml.doc "The DNS name of the load balancer."]
  load_balancer_name : access_point_name option; [@ocaml.doc "The name of the load balancer."]
}
[@@ocaml.doc "Information about a load balancer."]

type nonrec load_balancer_descriptions = load_balancer_description list [@@ocaml.doc ""]

type nonrec listeners = listener list [@@ocaml.doc ""]

type nonrec limit = {
  max : max option; [@ocaml.doc "The maximum value of the limit."]
  name : name option;
      [@ocaml.doc
        "The name of the limit. The possible values are:\n\n\
        \ \n\
         {ul {- classic-listeners} {- classic-load-balancers} {- classic-registered-instances}}"]
}
[@@ocaml.doc "Information about an Elastic Load Balancing resource limit for your AWS account."]

type nonrec limits = limit list [@@ocaml.doc ""]

type nonrec invalid_subnet_exception = { message : error_description option [@ocaml.doc ""] }
[@@ocaml.doc "The specified VPC has no associated Internet gateway."]

type nonrec invalid_security_group_exception = {
  message : error_description option; [@ocaml.doc ""]
}
[@@ocaml.doc "One or more of the specified security groups do not exist."]

type nonrec invalid_scheme_exception = { message : error_description option [@ocaml.doc ""] }
[@@ocaml.doc
  "The specified value for the schema is not valid. You can only specify a scheme for load \
   balancers in a VPC."]

type nonrec instance_state = {
  description : description option;
      [@ocaml.doc
        "A description of the instance state. This string can contain one or more of the following \
         messages.\n\n\
        \ \n\
         {ul {- [N/A]} {- [A transient error occurred. Please try again later.]} {- [Instance has \
         failed at least the UnhealthyThreshold number of health checks consecutively.]} {- \
         [Instance has not passed the configured HealthyThreshold number of health checks \
         consecutively.]} {- [Instance registration is still in progress.]} {- [Instance is in the \
         EC2 Availability Zone for which LoadBalancer is not configured to route traffic to.]} {- \
         [Instance is not currently registered with the LoadBalancer.]} {- [Instance \
         deregistration currently in progress.]} {- [Disable Availability Zone is currently in \
         progress.]} {- [Instance is in pending state.]} {- [Instance is in stopped state.]} {- \
         [Instance is in terminated state.]}}"]
  reason_code : reason_code option;
      [@ocaml.doc
        "Information about the cause of [OutOfService] instances. Specifically, whether the cause \
         is Elastic Load Balancing or the instance.\n\n\
        \ Valid values: [ELB] | {!type-instance} | [N/A]"]
  state : state option;
      [@ocaml.doc
        "The current state of the instance.\n\n\
        \ Valid values: [InService] | [OutOfService] | [Unknown]"]
  instance_id : instance_id option; [@ocaml.doc "The ID of the instance."]
}
[@@ocaml.doc "Information about the state of an EC2 instance."]

type nonrec instance_states = instance_state list [@@ocaml.doc ""]

type nonrec add_availability_zones_output = {
  availability_zones : availability_zones option;
      [@ocaml.doc "The updated list of Availability Zones for the load balancer."]
}
[@@ocaml.doc "Contains the output of EnableAvailabilityZonesForLoadBalancer."]

type nonrec add_availability_zones_input = {
  availability_zones : availability_zones;
      [@ocaml.doc "The Availability Zones. These must be in the same region as the load balancer."]
  load_balancer_name : access_point_name; [@ocaml.doc "The name of the load balancer."]
}
[@@ocaml.doc "Contains the parameters for EnableAvailabilityZonesForLoadBalancer."]

type nonrec detach_load_balancer_from_subnets_output = {
  subnets : subnets option; [@ocaml.doc "The IDs of the remaining subnets for the load balancer."]
}
[@@ocaml.doc "Contains the output of DetachLoadBalancerFromSubnets."]

type nonrec detach_load_balancer_from_subnets_input = {
  subnets : subnets; [@ocaml.doc "The IDs of the subnets."]
  load_balancer_name : access_point_name; [@ocaml.doc "The name of the load balancer."]
}
[@@ocaml.doc "Contains the parameters for DetachLoadBalancerFromSubnets."]

type nonrec describe_tags_output = {
  tag_descriptions : tag_descriptions option; [@ocaml.doc "Information about the tags."]
}
[@@ocaml.doc "Contains the output for DescribeTags."]

type nonrec describe_tags_input = {
  load_balancer_names : load_balancer_names_max20; [@ocaml.doc "The names of the load balancers."]
}
[@@ocaml.doc "Contains the parameters for DescribeTags."]

type nonrec dependency_throttle_exception = { message : error_description option [@ocaml.doc ""] }
[@@ocaml.doc
  "A request made by Elastic Load Balancing to another service exceeds the maximum request rate \
   permitted for your account."]

type nonrec describe_access_points_output = {
  next_marker : marker option;
      [@ocaml.doc
        "The marker to use when requesting the next set of results. If there are no additional \
         results, the string is empty."]
  load_balancer_descriptions : load_balancer_descriptions option;
      [@ocaml.doc "Information about the load balancers."]
}
[@@ocaml.doc "Contains the parameters for DescribeLoadBalancers."]

type nonrec describe_access_points_input = {
  page_size : page_size option;
      [@ocaml.doc
        "The maximum number of results to return with this call (a number from 1 to 400). The \
         default is 400."]
  marker : marker option;
      [@ocaml.doc
        "The marker for the next set of results. (You received this marker from a previous call.)"]
  load_balancer_names : load_balancer_names option; [@ocaml.doc "The names of the load balancers."]
}
[@@ocaml.doc "Contains the parameters for DescribeLoadBalancers."]

type nonrec describe_load_balancer_policy_types_output = {
  policy_type_descriptions : policy_type_descriptions option;
      [@ocaml.doc "Information about the policy types."]
}
[@@ocaml.doc "Contains the output of DescribeLoadBalancerPolicyTypes."]

type nonrec describe_load_balancer_policy_types_input = {
  policy_type_names : policy_type_names option;
      [@ocaml.doc
        "The names of the policy types. If no names are specified, describes all policy types \
         defined by Elastic Load Balancing."]
}
[@@ocaml.doc "Contains the parameters for DescribeLoadBalancerPolicyTypes."]

type nonrec describe_load_balancer_policies_output = {
  policy_descriptions : policy_descriptions option; [@ocaml.doc "Information about the policies."]
}
[@@ocaml.doc "Contains the output of DescribeLoadBalancerPolicies."]

type nonrec describe_load_balancer_policies_input = {
  policy_names : policy_names option; [@ocaml.doc "The names of the policies."]
  load_balancer_name : access_point_name option; [@ocaml.doc "The name of the load balancer."]
}
[@@ocaml.doc "Contains the parameters for DescribeLoadBalancerPolicies."]

type nonrec describe_load_balancer_attributes_output = {
  load_balancer_attributes : load_balancer_attributes option;
      [@ocaml.doc "Information about the load balancer attributes."]
}
[@@ocaml.doc "Contains the output of DescribeLoadBalancerAttributes."]

type nonrec describe_load_balancer_attributes_input = {
  load_balancer_name : access_point_name; [@ocaml.doc "The name of the load balancer."]
}
[@@ocaml.doc "Contains the parameters for DescribeLoadBalancerAttributes."]

type nonrec describe_end_point_state_output = {
  instance_states : instance_states option;
      [@ocaml.doc "Information about the health of the instances."]
}
[@@ocaml.doc "Contains the output for DescribeInstanceHealth."]

type nonrec describe_end_point_state_input = {
  instances : instances option; [@ocaml.doc "The IDs of the instances."]
  load_balancer_name : access_point_name; [@ocaml.doc "The name of the load balancer."]
}
[@@ocaml.doc "Contains the parameters for DescribeInstanceHealth."]

type nonrec describe_account_limits_output = {
  next_marker : marker option;
      [@ocaml.doc
        "The marker to use when requesting the next set of results. If there are no additional \
         results, the string is empty."]
  limits : limits option; [@ocaml.doc "Information about the limits."]
}
[@@ocaml.doc ""]

type nonrec describe_account_limits_input = {
  page_size : page_size option;
      [@ocaml.doc "The maximum number of results to return with this call."]
  marker : marker option;
      [@ocaml.doc
        "The marker for the next set of results. (You received this marker from a previous call.)"]
}
[@@ocaml.doc ""]

type nonrec deregister_end_points_output = {
  instances : instances option;
      [@ocaml.doc "The remaining instances registered with the load balancer."]
}
[@@ocaml.doc "Contains the output of DeregisterInstancesFromLoadBalancer."]

type nonrec deregister_end_points_input = {
  instances : instances; [@ocaml.doc "The IDs of the instances."]
  load_balancer_name : access_point_name; [@ocaml.doc "The name of the load balancer."]
}
[@@ocaml.doc "Contains the parameters for DeregisterInstancesFromLoadBalancer."]

type nonrec delete_load_balancer_policy_output = unit [@@ocaml.doc ""]

type nonrec delete_load_balancer_policy_input = {
  policy_name : policy_name; [@ocaml.doc "The name of the policy."]
  load_balancer_name : access_point_name; [@ocaml.doc "The name of the load balancer."]
}
[@@ocaml.doc "Contains the parameters for DeleteLoadBalancerPolicy."]

type nonrec delete_load_balancer_listener_output = unit [@@ocaml.doc ""]

type nonrec delete_load_balancer_listener_input = {
  load_balancer_ports : ports; [@ocaml.doc "The client port numbers of the listeners."]
  load_balancer_name : access_point_name; [@ocaml.doc "The name of the load balancer."]
}
[@@ocaml.doc "Contains the parameters for DeleteLoadBalancerListeners."]

type nonrec delete_access_point_output = unit [@@ocaml.doc ""]

type nonrec delete_access_point_input = {
  load_balancer_name : access_point_name; [@ocaml.doc "The name of the load balancer."]
}
[@@ocaml.doc "Contains the parameters for DeleteLoadBalancer."]

type nonrec duplicate_policy_name_exception = { message : error_description option [@ocaml.doc ""] }
[@@ocaml.doc "A policy with the specified name already exists for this load balancer."]

type nonrec create_load_balancer_policy_output = unit [@@ocaml.doc ""]

type nonrec create_load_balancer_policy_input = {
  policy_attributes : policy_attributes option; [@ocaml.doc "The policy attributes."]
  policy_type_name : policy_type_name;
      [@ocaml.doc
        "The name of the base policy type. To get the list of policy types, use \
         [DescribeLoadBalancerPolicyTypes]."]
  policy_name : policy_name;
      [@ocaml.doc
        "The name of the load balancer policy to be created. This name must be unique within the \
         set of policies for this load balancer."]
  load_balancer_name : access_point_name; [@ocaml.doc "The name of the load balancer."]
}
[@@ocaml.doc "Contains the parameters for CreateLoadBalancerPolicy."]

type nonrec duplicate_listener_exception = { message : error_description option [@ocaml.doc ""] }
[@@ocaml.doc
  "A listener already exists for the specified load balancer name and port, but with a different \
   instance port, protocol, or SSL certificate."]

type nonrec create_load_balancer_listener_output = unit [@@ocaml.doc ""]

type nonrec create_load_balancer_listener_input = {
  listeners : listeners; [@ocaml.doc "The listeners."]
  load_balancer_name : access_point_name; [@ocaml.doc "The name of the load balancer."]
}
[@@ocaml.doc "Contains the parameters for CreateLoadBalancerListeners."]

type nonrec duplicate_tag_keys_exception = { message : error_description option [@ocaml.doc ""] }
[@@ocaml.doc "A tag key was specified more than once."]

type nonrec duplicate_access_point_name_exception = {
  message : error_description option; [@ocaml.doc ""]
}
[@@ocaml.doc "The specified load balancer name already exists for this account."]

type nonrec create_access_point_output = {
  dns_name : dns_name option; [@ocaml.doc "The DNS name of the load balancer."]
}
[@@ocaml.doc "Contains the output for CreateLoadBalancer."]

type nonrec create_access_point_input = {
  tags : tag_list option;
      [@ocaml.doc
        "A list of tags to assign to the load balancer.\n\n\
        \ For more information about tagging your load balancer, see {{: \
         https://docs.aws.amazon.com/elasticloadbalancing/latest/classic/add-remove-tags.html }Tag \
         Your Classic Load Balancer} in the {i Classic Load Balancers Guide}."]
  scheme : load_balancer_scheme option;
      [@ocaml.doc
        "The type of a load balancer. Valid only for load balancers in a VPC.\n\n\
        \ By default, Elastic Load Balancing creates an Internet-facing load balancer with a DNS \
         name that resolves to public IP addresses. For more information about Internet-facing and \
         Internal load balancers, see {{: \
         https://docs.aws.amazon.com/elasticloadbalancing/latest/userguide/how-elastic-load-balancing-works.html#load-balancer-scheme \
         }Load Balancer Scheme} in the {i Elastic Load Balancing User Guide}.\n\n\
        \ Specify [internal] to create a load balancer with a DNS name that resolves to private IP \
         addresses."]
  security_groups : security_groups option;
      [@ocaml.doc "The IDs of the security groups to assign to the load balancer."]
  subnets : subnets option;
      [@ocaml.doc
        "The IDs of the subnets in your VPC to attach to the load balancer. Specify one subnet per \
         Availability Zone specified in {!type-create_access_point_input.availability_zones}."]
  availability_zones : availability_zones option;
      [@ocaml.doc
        "One or more Availability Zones from the same region as the load balancer.\n\n\
        \ You must specify at least one Availability Zone.\n\n\
        \ You can add more Availability Zones after you create the load balancer using \
         [EnableAvailabilityZonesForLoadBalancer]."]
  listeners : listeners;
      [@ocaml.doc
        "The listeners.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/elasticloadbalancing/latest/classic/elb-listener-config.html \
         }Listeners for Your Classic Load Balancer} in the {i Classic Load Balancers Guide}."]
  load_balancer_name : access_point_name;
      [@ocaml.doc
        "The name of the load balancer.\n\n\
        \ This name must be unique within your set of load balancers for the region, must have a \
         maximum of 32 characters, must contain only alphanumeric characters or hyphens, and \
         cannot begin or end with a hyphen."]
}
[@@ocaml.doc "Contains the parameters for CreateLoadBalancer."]

type nonrec create_lb_cookie_stickiness_policy_output = unit [@@ocaml.doc ""]

type nonrec create_lb_cookie_stickiness_policy_input = {
  cookie_expiration_period : cookie_expiration_period option;
      [@ocaml.doc
        "The time period, in seconds, after which the cookie should be considered stale. If you do \
         not specify this parameter, the default value is 0, which indicates that the sticky \
         session should last for the duration of the browser session."]
  policy_name : policy_name;
      [@ocaml.doc
        "The name of the policy being created. Policy names must consist of alphanumeric \
         characters and dashes (-). This name must be unique within the set of policies for this \
         load balancer."]
  load_balancer_name : access_point_name; [@ocaml.doc "The name of the load balancer."]
}
[@@ocaml.doc "Contains the parameters for CreateLBCookieStickinessPolicy."]

type nonrec create_app_cookie_stickiness_policy_output = unit [@@ocaml.doc ""]

type nonrec create_app_cookie_stickiness_policy_input = {
  cookie_name : cookie_name; [@ocaml.doc "The name of the application cookie used for stickiness."]
  policy_name : policy_name;
      [@ocaml.doc
        "The name of the policy being created. Policy names must consist of alphanumeric \
         characters and dashes (-). This name must be unique within the set of policies for this \
         load balancer."]
  load_balancer_name : access_point_name; [@ocaml.doc "The name of the load balancer."]
}
[@@ocaml.doc "Contains the parameters for CreateAppCookieStickinessPolicy."]

type nonrec configure_health_check_output = {
  health_check : health_check option; [@ocaml.doc "The updated health check."]
}
[@@ocaml.doc "Contains the output of ConfigureHealthCheck."]

type nonrec configure_health_check_input = {
  health_check : health_check; [@ocaml.doc "The configuration information."]
  load_balancer_name : access_point_name; [@ocaml.doc "The name of the load balancer."]
}
[@@ocaml.doc "Contains the parameters for ConfigureHealthCheck."]

type nonrec attach_load_balancer_to_subnets_output = {
  subnets : subnets option; [@ocaml.doc "The IDs of the subnets attached to the load balancer."]
}
[@@ocaml.doc "Contains the output of AttachLoadBalancerToSubnets."]

type nonrec attach_load_balancer_to_subnets_input = {
  subnets : subnets;
      [@ocaml.doc
        "The IDs of the subnets to add. You can add only one subnet per Availability Zone."]
  load_balancer_name : access_point_name; [@ocaml.doc "The name of the load balancer."]
}
[@@ocaml.doc "Contains the parameters for AttachLoaBalancerToSubnets."]

type nonrec apply_security_groups_to_load_balancer_output = {
  security_groups : security_groups option;
      [@ocaml.doc "The IDs of the security groups associated with the load balancer."]
}
[@@ocaml.doc "Contains the output of ApplySecurityGroupsToLoadBalancer."]

type nonrec apply_security_groups_to_load_balancer_input = {
  security_groups : security_groups;
      [@ocaml.doc
        "The IDs of the security groups to associate with the load balancer. Note that you cannot \
         specify the name of the security group."]
  load_balancer_name : access_point_name; [@ocaml.doc "The name of the load balancer."]
}
[@@ocaml.doc "Contains the parameters for ApplySecurityGroupsToLoadBalancer."]

type nonrec add_tags_output = unit [@@ocaml.doc ""]

type nonrec add_tags_input = {
  tags : tag_list; [@ocaml.doc "The tags."]
  load_balancer_names : load_balancer_names;
      [@ocaml.doc "The name of the load balancer. You can specify one load balancer only."]
}
[@@ocaml.doc "Contains the parameters for AddTags."]
