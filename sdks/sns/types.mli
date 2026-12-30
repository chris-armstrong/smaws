type nonrec topic_name = string [@@ocaml.doc ""]

type nonrec topic_ar_n = string [@@ocaml.doc ""]

type nonrec token = string [@@ocaml.doc ""]

type nonrec subscription_ar_n = string [@@ocaml.doc ""]

type nonrec subject = string [@@ocaml.doc ""]

type nonrec protocol = string [@@ocaml.doc ""]

type nonrec next_token = string [@@ocaml.doc ""]

type nonrec message_structure = string [@@ocaml.doc ""]

type nonrec message_id = string [@@ocaml.doc ""]

type nonrec message = string [@@ocaml.doc ""]

type nonrec label = string [@@ocaml.doc ""]

type nonrec delegate = string [@@ocaml.doc ""]

type nonrec boolean_ = bool [@@ocaml.doc ""]

type nonrec authenticate_on_unsubscribe = string [@@ocaml.doc ""]

type nonrec attribute_value = string [@@ocaml.doc ""]

type nonrec attribute_name = string [@@ocaml.doc ""]

type nonrec action = string [@@ocaml.doc ""]

type nonrec account = string [@@ocaml.doc ""]

type nonrec verify_sms_sandbox_phone_number_result = unit [@@ocaml.doc ""]

type nonrec phone_number_string = string [@@ocaml.doc ""]

type nonrec otp_code = string [@@ocaml.doc ""]

type nonrec verify_sms_sandbox_phone_number_input = {
  one_time_password : otp_code;
      [@ocaml.doc
        "The OTP sent to the destination number from the [CreateSMSSandBoxPhoneNumber] call."]
  phone_number : phone_number_string; [@ocaml.doc "The destination phone number to verify."]
}
[@@ocaml.doc ""]

type nonrec string_ = string [@@ocaml.doc ""]

type nonrec verification_exception = {
  status : string_; [@ocaml.doc "The status of the verification error."]
  message : string_; [@ocaml.doc ""]
}
[@@ocaml.doc "Indicates that the one-time password (OTP) used for verification is invalid."]

type nonrec throttled_exception = { message : string_ option [@ocaml.doc "Throttled request."] }
[@@ocaml.doc
  "Indicates that the rate at which requests have been submitted for this action exceeds the limit \
   for your Amazon Web Services account."]

type nonrec resource_not_found_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc
  "Can\226\128\153t perform the action on the specified resource. Make sure that the resource \
   exists."]

type nonrec invalid_parameter_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc "Indicates that a request parameter does not comply with the associated constraints."]

type nonrec internal_error_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc "Indicates an internal service error."]

type nonrec authorization_error_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc "Indicates that the user has been denied access to the requested resource."]

type nonrec validation_exception = { message : string_ [@ocaml.doc ""] }
[@@ocaml.doc "Indicates that a parameter in the request is invalid."]

type nonrec user_error_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc "Indicates that a request parameter does not comply with the associated constraints."]

type nonrec untag_resource_response = unit [@@ocaml.doc ""]

type nonrec amazon_resource_name = string [@@ocaml.doc ""]

type nonrec tag_key = string [@@ocaml.doc ""]

type nonrec tag_key_list = tag_key list [@@ocaml.doc ""]

type nonrec untag_resource_request = {
  tag_keys : tag_key_list; [@ocaml.doc "The list of tag keys to remove from the specified topic."]
  resource_arn : amazon_resource_name; [@ocaml.doc "The ARN of the topic from which to remove tags."]
}
[@@ocaml.doc ""]

type nonrec tag_policy_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc
  "The request doesn't comply with the IAM tag policy. Correct your request and then retry it."]

type nonrec tag_limit_exceeded_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc "Can't add more than 50 tags to a topic."]

type nonrec stale_tag_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc
  "A tag has been added to a resource with the same ARN as a deleted resource. Wait a short while \
   and then retry the operation."]

type nonrec concurrent_access_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc
  "Can't perform multiple operations on a tag simultaneously. Perform the operations sequentially."]

type nonrec unsubscribe_input = {
  subscription_arn : subscription_ar_n; [@ocaml.doc "The ARN of the subscription to be deleted."]
}
[@@ocaml.doc "Input for Unsubscribe action."]

type nonrec not_found_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc "Indicates that the requested resource does not exist."]

type nonrec invalid_security_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc
  "The credential signature isn't valid. You must use an HTTPS endpoint and sign your request \
   using Signature Version 4."]

type nonrec topic = { topic_arn : topic_ar_n option [@ocaml.doc "The topic's ARN."] }
[@@ocaml.doc
  "A wrapper type for the topic's Amazon Resource Name (ARN). To retrieve a topic's attributes, \
   use [GetTopicAttributes]."]

type nonrec topics_list = topic list [@@ocaml.doc ""]

type nonrec topic_limit_exceeded_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc "Indicates that the customer already owns the maximum allowed number of topics."]

type nonrec topic_attributes_map = (attribute_name * attribute_value) list [@@ocaml.doc ""]

type nonrec too_many_entries_in_batch_request_exception = {
  message : string_ option; [@ocaml.doc ""]
}
[@@ocaml.doc "The batch request contains more entries than permissible (more than 10)."]

type nonrec timestamp = Smaws_Lib.CoreTypes.Timestamp.t [@@ocaml.doc ""]

type nonrec tag_value = string [@@ocaml.doc ""]

type nonrec tag_resource_response = unit [@@ocaml.doc ""]

type nonrec tag = {
  value : tag_value; [@ocaml.doc "The optional value portion of the tag."]
  key : tag_key; [@ocaml.doc "The required key portion of the tag."]
}
[@@ocaml.doc "The list of tags to be added to the specified topic."]

type nonrec tag_list = tag list [@@ocaml.doc ""]

type nonrec tag_resource_request = {
  tags : tag_list;
      [@ocaml.doc
        "The tags to be added to the specified topic. A tag consists of a required key and an \
         optional value."]
  resource_arn : amazon_resource_name; [@ocaml.doc "The ARN of the topic to which to add tags."]
}
[@@ocaml.doc ""]

type nonrec endpoint2 = string [@@ocaml.doc ""]

type nonrec subscription = {
  topic_arn : topic_ar_n option; [@ocaml.doc "The ARN of the subscription's topic."]
  endpoint : endpoint2 option;
      [@ocaml.doc "The subscription's endpoint (format depends on the protocol)."]
  protocol : protocol option; [@ocaml.doc "The subscription's protocol."]
  owner : account option; [@ocaml.doc "The subscription's owner."]
  subscription_arn : subscription_ar_n option; [@ocaml.doc "The subscription's ARN."]
}
[@@ocaml.doc "A wrapper type for the attributes of an Amazon SNS subscription."]

type nonrec subscriptions_list = subscription list [@@ocaml.doc ""]

type nonrec subscription_limit_exceeded_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc
  "Indicates that the customer already owns the maximum allowed number of subscriptions."]

type nonrec subscription_attributes_map = (attribute_name * attribute_value) list [@@ocaml.doc ""]

type nonrec subscribe_response = {
  subscription_arn : subscription_ar_n option;
      [@ocaml.doc
        "The ARN of the subscription if it is confirmed, or the string \"pending confirmation\" if \
         the subscription requires confirmation. However, if the API request parameter \
         [ReturnSubscriptionArn] is true, then the value is always the subscription ARN, even if \
         the subscription requires confirmation."]
}
[@@ocaml.doc "Response for Subscribe action."]

type nonrec subscribe_input = {
  return_subscription_arn : boolean_ option;
      [@ocaml.doc
        "Sets whether the response from the [Subscribe] request includes the subscription ARN, \
         even if the subscription is not yet confirmed.\n\n\
        \ If you set this parameter to [true], the response includes the ARN in all cases, even if \
         the subscription is not yet confirmed. In addition to the ARN for confirmed \
         subscriptions, the response also includes the [pending subscription] ARN value for \
         subscriptions that aren't yet confirmed. A subscription becomes confirmed when the \
         subscriber calls the [ConfirmSubscription] action with a confirmation token.\n\n\
        \ \n\n\
        \ The default value is [false]."]
  attributes : subscription_attributes_map option;
      [@ocaml.doc
        "A map of attributes with their corresponding values.\n\n\
        \ The following lists the names, descriptions, and values of the special request \
         parameters that the [Subscribe] action uses:\n\n\
        \ \n\
         {ul {- [DeliveryPolicy] \226\128\147 The policy that defines how Amazon SNS retries \
         failed deliveries to HTTP/S endpoints.} {- [FilterPolicy] \226\128\147 The simple JSON \
         object that lets your subscriber receive only a subset of messages, rather than receiving \
         every message published to the topic.} {- [FilterPolicyScope] \226\128\147 This attribute \
         lets you choose the filtering scope by using one of the following string value types:\n\n\
        \ \n\
         {ul {- [MessageAttributes] (default) \226\128\147 The filter is applied on the message \
         attributes.} {- [MessageBody] \226\128\147 The filter is applied on the message body.}}} \
         {- [RawMessageDelivery] \226\128\147 When set to [true], enables raw message delivery to \
         Amazon SQS or HTTP/S endpoints. This eliminates the need for the endpoints to process \
         JSON formatting, which is otherwise created for Amazon SNS metadata.} {- [RedrivePolicy] \
         \226\128\147 When specified, sends undeliverable messages to the specified Amazon SQS \
         dead-letter queue. Messages that can't be delivered due to client errors (for example, \
         when the subscribed endpoint is unreachable) or server errors (for example, when the \
         service that powers the subscribed endpoint becomes unavailable) are held in the \
         dead-letter queue for further analysis or reprocessing.}}\n\
        \ The following attribute applies only to Amazon Data Firehose delivery stream \
         subscriptions:\n\n\
        \ \n\
         {ul {- [SubscriptionRoleArn] \226\128\147 The ARN of the IAM role that has the following:\n\n\
        \ \n\
         {ul {- Permission to write to the Firehose delivery stream} {- Amazon SNS listed as a \
         trusted entity}}\n\
        \ Specifying a valid ARN for this attribute is required for Firehose delivery stream \
         subscriptions. For more information, see {{: \
         https://docs.aws.amazon.com/sns/latest/dg/sns-firehose-as-subscriber.html }Fanout to \
         Firehose delivery streams} in the {i Amazon SNS Developer Guide}.}}\n\
        \ The following attributes apply only to {{: \
         https://docs.aws.amazon.com/sns/latest/dg/sns-fifo-topics.html }FIFO topics}:\n\n\
        \ \n\
         {ul {- [ReplayPolicy] \226\128\147 Adds or updates an inline policy document for a \
         subscription to replay messages stored in the specified Amazon SNS topic.} {- \
         [ReplayStatus] \226\128\147 Retrieves the status of the subscription message replay, \
         which can be one of the following:\n\n\
        \ \n\
         {ul {- [Completed] \226\128\147 The replay has successfully redelivered all messages, and \
         is now delivering newly published messages. If an ending point was specified in the \
         [ReplayPolicy] then the subscription will no longer receive newly published messages.} {- \
         [In progress] \226\128\147 The replay is currently replaying the selected messages.} {- \
         [Failed] \226\128\147 The replay was unable to complete.} {- [Pending] \226\128\147 The \
         default state while the replay initiates.}}}}"]
  endpoint : endpoint2 option;
      [@ocaml.doc
        "The endpoint that you want to receive notifications. Endpoints vary by protocol:\n\n\
        \ \n\
         {ul {- For the [http] protocol, the (public) endpoint is a URL beginning with [http://].} \
         {- For the [https] protocol, the (public) endpoint is a URL beginning with [https://].} \
         {- For the [email] protocol, the endpoint is an email address.} {- For the [email-json] \
         protocol, the endpoint is an email address.} {- For the [sms] protocol, the endpoint is a \
         phone number of an SMS-enabled device.} {- For the [sqs] protocol, the endpoint is the \
         ARN of an Amazon SQS queue.} {- For the [application] protocol, the endpoint is the \
         EndpointArn of a mobile app and device.} {- For the [lambda] protocol, the endpoint is \
         the ARN of an Lambda function.} {- For the [firehose] protocol, the endpoint is the ARN \
         of an Amazon Data Firehose delivery stream.}}"]
  protocol : protocol;
      [@ocaml.doc
        "The protocol that you want to use. Supported protocols include:\n\n\
        \ \n\
         {ul {- [http] \226\128\147 delivery of JSON-encoded message via HTTP POST} {- [https] \
         \226\128\147 delivery of JSON-encoded message via HTTPS POST} {- [email] \226\128\147 \
         delivery of message via SMTP} {- [email-json] \226\128\147 delivery of JSON-encoded \
         message via SMTP} {- [sms] \226\128\147 delivery of message via SMS} {- [sqs] \
         \226\128\147 delivery of JSON-encoded message to an Amazon SQS queue} {- [application] \
         \226\128\147 delivery of JSON-encoded message to an EndpointArn for a mobile app and \
         device} {- [lambda] \226\128\147 delivery of JSON-encoded message to an Lambda function} \
         {- [firehose] \226\128\147 delivery of JSON-encoded message to an Amazon Data Firehose \
         delivery stream.}}"]
  topic_arn : topic_ar_n; [@ocaml.doc "The ARN of the topic you want to subscribe to."]
}
[@@ocaml.doc "Input for Subscribe action."]

type nonrec replay_limit_exceeded_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc
  "Indicates that the request parameter has exceeded the maximum number of concurrent message \
   replays."]

type nonrec filter_policy_limit_exceeded_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc
  "Indicates that the number of filter polices in your Amazon Web Services account exceeds the \
   limit. To add more filter polices, submit an Amazon SNS Limit Increase case in the Amazon Web \
   Services Support Center."]

type nonrec set_topic_attributes_input = {
  attribute_value : attribute_value option; [@ocaml.doc "The new value for the attribute."]
  attribute_name : attribute_name;
      [@ocaml.doc
        "A map of attributes with their corresponding values.\n\n\
        \ The following lists the names, descriptions, and values of the special request \
         parameters that the [SetTopicAttributes] action uses:\n\n\
        \ \n\
         {ul {- [DeliveryPolicy] \226\128\147 The policy that defines how Amazon SNS retries \
         failed deliveries to HTTP/S endpoints.} {- [DisplayName] \226\128\147 The display name to \
         use for a topic with SMS subscriptions.} {- [Policy] \226\128\147 The policy that defines \
         who can access your topic. By default, only the topic owner can publish or subscribe to \
         the topic.} {- [TracingConfig] \226\128\147 Tracing mode of an Amazon SNS topic. By \
         default [TracingConfig] is set to [PassThrough], and the topic passes through the tracing \
         header it receives from an Amazon SNS publisher to its subscriptions. If set to [Active], \
         Amazon SNS will vend X-Ray segment data to topic owner account if the sampled flag in the \
         tracing header is true. This is only supported on standard topics.} {- HTTP\n\n\
        \ \n\
         {ul {- [HTTPSuccessFeedbackRoleArn] \226\128\147 Indicates successful message delivery \
         status for an Amazon SNS topic that is subscribed to an HTTP endpoint.} {- \
         [HTTPSuccessFeedbackSampleRate] \226\128\147 Indicates percentage of successful messages \
         to sample for an Amazon SNS topic that is subscribed to an HTTP endpoint.} {- \
         [HTTPFailureFeedbackRoleArn] \226\128\147 Indicates failed message delivery status for an \
         Amazon SNS topic that is subscribed to an HTTP endpoint.}}} {- Amazon Data Firehose\n\n\
        \ \n\
         {ul {- [FirehoseSuccessFeedbackRoleArn] \226\128\147 Indicates successful message \
         delivery status for an Amazon SNS topic that is subscribed to an Amazon Data Firehose \
         endpoint.} {- [FirehoseSuccessFeedbackSampleRate] \226\128\147 Indicates percentage of \
         successful messages to sample for an Amazon SNS topic that is subscribed to an Amazon \
         Data Firehose endpoint.} {- [FirehoseFailureFeedbackRoleArn] \226\128\147 Indicates \
         failed message delivery status for an Amazon SNS topic that is subscribed to an Amazon \
         Data Firehose endpoint.}}} {- Lambda\n\n\
        \ \n\
         {ul {- [LambdaSuccessFeedbackRoleArn] \226\128\147 Indicates successful message delivery \
         status for an Amazon SNS topic that is subscribed to an Lambda endpoint.} {- \
         [LambdaSuccessFeedbackSampleRate] \226\128\147 Indicates percentage of successful \
         messages to sample for an Amazon SNS topic that is subscribed to an Lambda endpoint.} {- \
         [LambdaFailureFeedbackRoleArn] \226\128\147 Indicates failed message delivery status for \
         an Amazon SNS topic that is subscribed to an Lambda endpoint.}}} {- Platform application \
         endpoint\n\n\
        \ \n\
         {ul {- [ApplicationSuccessFeedbackRoleArn] \226\128\147 Indicates successful message \
         delivery status for an Amazon SNS topic that is subscribed to an platform application \
         endpoint.} {- [ApplicationSuccessFeedbackSampleRate] \226\128\147 Indicates percentage of \
         successful messages to sample for an Amazon SNS topic that is subscribed to an platform \
         application endpoint.} {- [ApplicationFailureFeedbackRoleArn] \226\128\147 Indicates \
         failed message delivery status for an Amazon SNS topic that is subscribed to an platform \
         application endpoint.}}\n\
        \  In addition to being able to configure topic attributes for message delivery status of \
         notification messages sent to Amazon SNS application endpoints, you can also configure \
         application attributes for the delivery status of push notification messages sent to push \
         notification services.\n\n\
        \ For example, For more information, see {{: \
         https://docs.aws.amazon.com/sns/latest/dg/sns-msg-status.html }Using Amazon SNS \
         Application Attributes for Message Delivery Status}.} {- Amazon SQS\n\n\
        \ \n\
         {ul {- [SQSSuccessFeedbackRoleArn] \226\128\147 Indicates successful message delivery \
         status for an Amazon SNS topic that is subscribed to an Amazon SQS endpoint.} {- \
         [SQSSuccessFeedbackSampleRate] \226\128\147 Indicates percentage of successful messages \
         to sample for an Amazon SNS topic that is subscribed to an Amazon SQS endpoint.} {- \
         [SQSFailureFeedbackRoleArn] \226\128\147 Indicates failed message delivery status for an \
         Amazon SNS topic that is subscribed to an Amazon SQS endpoint.}}}}\n\
        \  The <endpoint>SuccessFeedbackRoleArn and <endpoint>FailureFeedbackRoleArn attributes \
         are used to give Amazon SNS write access to use CloudWatch Logs on your behalf. The \
         <endpoint>SuccessFeedbackSampleRate attribute is for specifying the sample rate \
         percentage (0-100) of successfully delivered messages. After you configure the \
         <endpoint>FailureFeedbackRoleArn attribute, then all failed message deliveries generate \
         CloudWatch Logs. \n\n\
        \  The following attribute applies only to {{: \
         https://docs.aws.amazon.com/sns/latest/dg/sns-server-side-encryption.html \
         }server-side-encryption}:\n\n\
        \ \n\
         {ul {- [KmsMasterKeyId] \226\128\147 The ID of an Amazon Web Services managed customer \
         master key (CMK) for Amazon SNS or a custom CMK. For more information, see {{: \
         https://docs.aws.amazon.com/sns/latest/dg/sns-server-side-encryption.html#sse-key-terms \
         }Key Terms}. For more examples, see {{: \
         https://docs.aws.amazon.com/kms/latest/APIReference/API_DescribeKey.html#API_DescribeKey_RequestParameters \
         }KeyId} in the {i Key Management Service API Reference}.} {- [SignatureVersion] \
         \226\128\147 The signature version corresponds to the hashing algorithm used while \
         creating the signature of the notifications, subscription confirmations, or unsubscribe \
         confirmation messages sent by Amazon SNS. By default, [SignatureVersion] is set to [1].}}\n\
        \ The following attribute applies only to {{: \
         https://docs.aws.amazon.com/sns/latest/dg/sns-fifo-topics.html }FIFO topics}:\n\n\
        \ \n\
         {ul {- [ArchivePolicy] \226\128\147 The policy that sets the retention period for \
         messages stored in the message archive of an Amazon SNS FIFO topic.} {- \
         [ContentBasedDeduplication] \226\128\147 Enables content-based deduplication for FIFO \
         topics.\n\n\
        \ \n\
         {ul {- By default, [ContentBasedDeduplication] is set to [false]. If you create a FIFO \
         topic and this attribute is [false], you must specify a value for the \
         [MessageDeduplicationId] parameter for the {{: \
         https://docs.aws.amazon.com/sns/latest/api/API_Publish.html }Publish} action.} {- When \
         you set [ContentBasedDeduplication] to [true], Amazon SNS uses a SHA-256 hash to generate \
         the [MessageDeduplicationId] using the body of the message (but not the attributes of the \
         message).\n\n\
        \ (Optional) To override the generated value, you can specify a value for the \
         [MessageDeduplicationId] parameter for the [Publish] action.}}}}\n\
        \ \n\
         {ul {- [FifoThroughputScope] \226\128\147 Enables higher throughput for your FIFO topic \
         by adjusting the scope of deduplication. This attribute has two possible values:\n\n\
        \ \n\
         {ul {- {!type-topic} \226\128\147 The scope of message deduplication is across the entire \
         topic. This is the default value and maintains existing behavior, with a maximum \
         throughput of 3000 messages per second or 20MB per second, whichever comes first.} {- \
         [MessageGroup] \226\128\147 The scope of deduplication is within each individual message \
         group, which enables higher throughput per topic subject to regional quotas. For more \
         information on quotas or to request an increase, see {{: \
         https://docs.aws.amazon.com/general/latest/gr/sns.html }Amazon SNS service quotas} in the \
         Amazon Web Services General Reference.}}}}"]
  topic_arn : topic_ar_n; [@ocaml.doc "The ARN of the topic to modify."]
}
[@@ocaml.doc "Input for SetTopicAttributes action."]

type nonrec set_subscription_attributes_input = {
  attribute_value : attribute_value option;
      [@ocaml.doc "The new value for the attribute in JSON format."]
  attribute_name : attribute_name;
      [@ocaml.doc
        "A map of attributes with their corresponding values.\n\n\
        \ The following lists the names, descriptions, and values of the special request \
         parameters that this action uses:\n\n\
        \ \n\
         {ul {- [DeliveryPolicy] \226\128\147 The policy that defines how Amazon SNS retries \
         failed deliveries to HTTP/S endpoints.} {- [FilterPolicy] \226\128\147 The simple JSON \
         object that lets your subscriber receive only a subset of messages, rather than receiving \
         every message published to the topic.} {- [FilterPolicyScope] \226\128\147 This attribute \
         lets you choose the filtering scope by using one of the following string value types:\n\n\
        \ \n\
         {ul {- [MessageAttributes] (default) \226\128\147 The filter is applied on the message \
         attributes.} {- [MessageBody] \226\128\147 The filter is applied on the message body.}}} \
         {- [RawMessageDelivery] \226\128\147 When set to [true], enables raw message delivery to \
         Amazon SQS or HTTP/S endpoints. This eliminates the need for the endpoints to process \
         JSON formatting, which is otherwise created for Amazon SNS metadata.} {- [RedrivePolicy] \
         \226\128\147 When specified, sends undeliverable messages to the specified Amazon SQS \
         dead-letter queue. Messages that can't be delivered due to client errors (for example, \
         when the subscribed endpoint is unreachable) or server errors (for example, when the \
         service that powers the subscribed endpoint becomes unavailable) are held in the \
         dead-letter queue for further analysis or reprocessing.}}\n\
        \ The following attribute applies only to Amazon Data Firehose delivery stream \
         subscriptions:\n\n\
        \ \n\
         {ul {- [SubscriptionRoleArn] \226\128\147 The ARN of the IAM role that has the following:\n\n\
        \ \n\
         {ul {- Permission to write to the Firehose delivery stream} {- Amazon SNS listed as a \
         trusted entity}}\n\
        \ Specifying a valid ARN for this attribute is required for Firehose delivery stream \
         subscriptions. For more information, see {{: \
         https://docs.aws.amazon.com/sns/latest/dg/sns-firehose-as-subscriber.html }Fanout to \
         Firehose delivery streams} in the {i Amazon SNS Developer Guide}.}}"]
  subscription_arn : subscription_ar_n; [@ocaml.doc "The ARN of the subscription to modify."]
}
[@@ocaml.doc "Input for SetSubscriptionAttributes action."]

type nonrec set_sms_attributes_response = unit [@@ocaml.doc ""]

type nonrec map_string_to_string = (string_ * string_) list [@@ocaml.doc ""]

type nonrec set_sms_attributes_input = {
  attributes : map_string_to_string;
      [@ocaml.doc
        "The default settings for sending SMS messages from your Amazon Web Services account. You \
         can set values for the following attribute names:\n\n\
        \  [MonthlySpendLimit] \226\128\147 The maximum amount in USD that you are willing to \
         spend each month to send SMS messages. When Amazon SNS determines that sending an SMS \
         message would incur a cost that exceeds this limit, it stops sending SMS messages within \
         minutes.\n\n\
        \  Amazon SNS stops sending SMS messages within minutes of the limit being crossed. During \
         that interval, if you continue to send SMS messages, you will incur costs that exceed \
         your limit.\n\n\
        \  By default, the spend limit is set to the maximum allowed by Amazon SNS. If you want to \
         raise the limit, submit an {{: \
         https://console.aws.amazon.com/support/home#/case/create?issueType=service-limit-increase&limitType=service-code-sns \
         }SNS Limit Increase case}. For {b New limit value}, enter your desired monthly spend \
         limit. In the {b Use Case Description} field, explain that you are requesting an SMS \
         monthly spend limit increase.\n\n\
        \  [DeliveryStatusIAMRole] \226\128\147 The ARN of the IAM role that allows Amazon SNS to \
         write logs about SMS deliveries in CloudWatch Logs. For each SMS message that you send, \
         Amazon SNS writes a log that includes the message price, the success or failure status, \
         the reason for failure (if the message failed), the message dwell time, and other \
         information.\n\n\
        \  [DeliveryStatusSuccessSamplingRate] \226\128\147 The percentage of successful SMS \
         deliveries for which Amazon SNS will write logs in CloudWatch Logs. The value can be an \
         integer from 0 - 100. For example, to write logs only for failed deliveries, set this \
         value to [0]. To write logs for 10% of your successful deliveries, set it to [10].\n\n\
        \  [DefaultSenderID] \226\128\147 A string, such as your business brand, that is displayed \
         as the sender on the receiving device. Support for sender IDs varies by country. The \
         sender ID can be 1 - 11 alphanumeric characters, and it must contain at least one \
         letter.\n\n\
        \  [DefaultSMSType] \226\128\147 The type of SMS message that you will send by default. \
         You can assign the following values:\n\n\
        \ \n\
         {ul {- [Promotional] \226\128\147 (Default) Noncritical messages, such as marketing \
         messages. Amazon SNS optimizes the message delivery to incur the lowest cost.} {- \
         [Transactional] \226\128\147 Critical messages that support customer transactions, such \
         as one-time passcodes for multi-factor authentication. Amazon SNS optimizes the message \
         delivery to achieve the highest reliability.}}\n\
        \  [UsageReportS3Bucket] \226\128\147 The name of the Amazon S3 bucket to receive daily \
         SMS usage reports from Amazon SNS. Each day, Amazon SNS will deliver a usage report as a \
         CSV file to the bucket. The report includes the following information for each SMS \
         message that was successfully delivered by your Amazon Web Services account:\n\n\
        \ \n\
         {ul {- Time that the message was published (in UTC)} {- Message ID} {- Destination phone \
         number} {- Message type} {- Delivery status} {- Message price (in USD)} {- Part number (a \
         message is split into multiple parts if it is too long for a single message)} {- Total \
         number of parts}}\n\
        \ To receive the report, the bucket must have a policy that allows the Amazon SNS service \
         principal to perform the [s3:PutObject] and [s3:GetBucketLocation] actions.\n\n\
        \ For an example bucket policy and usage report, see {{: \
         https://docs.aws.amazon.com/sns/latest/dg/sms_stats.html }Monitoring SMS Activity} in the \
         {i Amazon SNS Developer Guide}."]
}
[@@ocaml.doc "The input for the SetSMSAttributes action."]

type nonrec set_platform_application_attributes_input = {
  attributes : map_string_to_string;
      [@ocaml.doc
        "A map of the platform application attributes. Attributes in this map include the \
         following:\n\n\
        \ \n\
         {ul {- [PlatformCredential] \226\128\147 The credential received from the notification \
         service.\n\n\
        \ \n\
         {ul {- For ADM, [PlatformCredential]is client secret.} {- For Apple Services using \
         certificate credentials, [PlatformCredential] is private key.} {- For Apple Services \
         using token credentials, [PlatformCredential] is signing key.} {- For GCM (Firebase Cloud \
         Messaging) using key credentials, there is no [PlatformPrincipal]. The \
         [PlatformCredential] is [API key].} {- For GCM (Firebase Cloud Messaging) using token \
         credentials, there is no [PlatformPrincipal]. The [PlatformCredential] is a JSON \
         formatted private key file. When using the Amazon Web Services CLI, the file must be in \
         string format and special characters must be ignored. To format the file correctly, \
         Amazon SNS recommends using the following command: [SERVICE_JSON=`jq @json <<< cat \
         service.json`].}}}}\n\
        \ \n\
         {ul {- [PlatformPrincipal] \226\128\147 The principal received from the notification \
         service.\n\n\
        \ \n\
         {ul {- For ADM, [PlatformPrincipal]is client id.} {- For Apple Services using certificate \
         credentials, [PlatformPrincipal] is SSL certificate.} {- For Apple Services using token \
         credentials, [PlatformPrincipal] is signing key ID.} {- For GCM (Firebase Cloud \
         Messaging), there is no [PlatformPrincipal].}}}}\n\
        \ \n\
         {ul {- [EventEndpointCreated] \226\128\147 Topic ARN to which [EndpointCreated] event \
         notifications are sent.} {- [EventEndpointDeleted] \226\128\147 Topic ARN to which \
         [EndpointDeleted] event notifications are sent.} {- [EventEndpointUpdated] \226\128\147 \
         Topic ARN to which [EndpointUpdate] event notifications are sent.} {- \
         [EventDeliveryFailure] \226\128\147 Topic ARN to which [DeliveryFailure] event \
         notifications are sent upon Direct Publish delivery failure (permanent) to one of the \
         application's endpoints.} {- [SuccessFeedbackRoleArn] \226\128\147 IAM role ARN used to \
         give Amazon SNS write access to use CloudWatch Logs on your behalf.} {- \
         [FailureFeedbackRoleArn] \226\128\147 IAM role ARN used to give Amazon SNS write access \
         to use CloudWatch Logs on your behalf.} {- [SuccessFeedbackSampleRate] \226\128\147 \
         Sample rate percentage (0-100) of successfully delivered messages.}}\n\
        \ The following attributes only apply to [APNs] token-based authentication:\n\n\
        \ \n\
         {ul {- [ApplePlatformTeamID] \226\128\147 The identifier that's assigned to your Apple \
         developer account team.} {- [ApplePlatformBundleID] \226\128\147 The bundle identifier \
         that's assigned to your iOS app.}}"]
  platform_application_arn : string_;
      [@ocaml.doc
        "{!type-set_platform_application_attributes_input.platform_application_arn} for \
         [SetPlatformApplicationAttributes] action."]
}
[@@ocaml.doc "Input for [SetPlatformApplicationAttributes] action."]

type nonrec set_endpoint_attributes_input = {
  attributes : map_string_to_string;
      [@ocaml.doc
        "A map of the endpoint attributes. Attributes in this map include the following:\n\n\
        \ \n\
         {ul {- [CustomUserData] \226\128\147 arbitrary user data to associate with the endpoint. \
         Amazon SNS does not use this data. The data must be in UTF-8 format and less than 2KB.} \
         {- [Enabled] \226\128\147 flag that enables/disables delivery to the endpoint. Amazon SNS \
         will set this to false when a notification service indicates to Amazon SNS that the \
         endpoint is invalid. Users can set it back to true, typically after updating Token.} {- \
         [Token] \226\128\147 device token, also referred to as a registration id, for an app and \
         mobile device. This is returned from the notification service when an app and mobile \
         device are registered with the notification service.}}"]
  endpoint_arn : string_; [@ocaml.doc "EndpointArn used for [SetEndpointAttributes] action."]
}
[@@ocaml.doc "Input for [SetEndpointAttributes] action."]

type nonrec sms_sandbox_phone_number_verification_status =
  | Verified [@ocaml.doc ""]
  | Pending [@ocaml.doc ""]
[@@ocaml.doc
  "Enum listing out all supported destination phone number verification statuses. The following \
   enum values are supported. 1. PENDING : The destination phone number is pending verification. \
   2. VERIFIED : The destination phone number is verified."]

type nonrec sms_sandbox_phone_number = {
  status : sms_sandbox_phone_number_verification_status option;
      [@ocaml.doc "The destination phone number's verification status."]
  phone_number : phone_number_string option; [@ocaml.doc "The destination phone number."]
}
[@@ocaml.doc
  "A verified or pending destination phone number in the SMS sandbox.\n\n\
  \ When you start using Amazon SNS to send SMS messages, your Amazon Web Services account is in \
   the {i SMS sandbox}. The SMS sandbox provides a safe environment for you to try Amazon SNS \
   features without risking your reputation as an SMS sender. While your Amazon Web Services \
   account is in the SMS sandbox, you can use all of the features of Amazon SNS. However, you can \
   send SMS messages only to verified destination phone numbers. For more information, including \
   how to move out of the sandbox to send messages without restrictions, see {{: \
   https://docs.aws.amazon.com/sns/latest/dg/sns-sms-sandbox.html }SMS sandbox} in the {i Amazon \
   SNS Developer Guide}."]

type nonrec sms_sandbox_phone_number_list = sms_sandbox_phone_number list [@@ocaml.doc ""]

type nonrec route_type =
  | Premium [@ocaml.doc ""]
  | Promotional [@ocaml.doc ""]
  | Transactional [@ocaml.doc ""]
[@@ocaml.doc
  "Enum listing out all supported route types. The following enum values are supported. 1. \
   Transactional : Non-marketing traffic 2. Promotional : Marketing 3. Premium : Premium routes \
   for OTP delivery to the carriers"]

type nonrec remove_permission_input = {
  label : label; [@ocaml.doc "The unique label of the statement you want to remove."]
  topic_arn : topic_ar_n;
      [@ocaml.doc "The ARN of the topic whose access control policy you wish to modify."]
}
[@@ocaml.doc "Input for RemovePermission action."]

type nonrec put_data_protection_policy_input = {
  data_protection_policy : attribute_value;
      [@ocaml.doc
        "The JSON serialization of the topic's \
         {!type-put_data_protection_policy_input.data_protection_policy}.\n\n\
        \ The {!type-put_data_protection_policy_input.data_protection_policy} must be in JSON \
         string format.\n\n\
        \ Length Constraints: Maximum length of 30,720."]
  resource_arn : topic_ar_n;
      [@ocaml.doc
        "The ARN of the topic whose \
         {!type-put_data_protection_policy_input.data_protection_policy} you want to add or \
         update.\n\n\
        \ For more information about ARNs, see {{: \
         https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html }Amazon \
         Resource Names (ARNs)} in the Amazon Web Services General Reference."]
}
[@@ocaml.doc ""]

type nonrec publish_response = {
  sequence_number : string_ option;
      [@ocaml.doc
        "This response element applies only to FIFO (first-in-first-out) topics. \n\n\
        \ The sequence number is a large, non-consecutive number that Amazon SNS assigns to each \
         message. The length of {!type-publish_response.sequence_number} is 128 bits. \
         {!type-publish_response.sequence_number} continues to increase for each [MessageGroupId]."]
  message_id : message_id option;
      [@ocaml.doc
        "Unique identifier assigned to the published message.\n\n\
        \ Length Constraint: Maximum 100 characters"]
}
[@@ocaml.doc "Response for Publish action."]

type nonrec phone_number = string [@@ocaml.doc ""]

type nonrec binary = bytes [@@ocaml.doc ""]

type nonrec message_attribute_value = {
  binary_value : binary option;
      [@ocaml.doc
        "Binary type attributes can store any binary data, for example, compressed data, encrypted \
         data, or images."]
  string_value : string_ option;
      [@ocaml.doc
        "Strings are Unicode with UTF8 binary encoding. For a list of code values, see {{: \
         https://en.wikipedia.org/wiki/ASCII#ASCII_printable_characters }ASCII Printable \
         Characters}."]
  data_type : string_;
      [@ocaml.doc
        "Amazon SNS supports the following logical data types: String, String.Array, Number, and \
         Binary. For more information, see {{: \
         https://docs.aws.amazon.com/sns/latest/dg/SNSMessageAttributes.html#SNSMessageAttributes.DataTypes \
         }Message Attribute Data Types}."]
}
[@@ocaml.doc
  "The user-specified message attribute value. For string data types, the value attribute has the \
   same restrictions on the content as the message body. For more information, see {{: \
   https://docs.aws.amazon.com/sns/latest/api/API_Publish.html }Publish}.\n\n\
  \ Name, type, and value must not be empty or null. In addition, the message body should not be \
   empty or null. All parts of the message attribute, including name, type, and value, are \
   included in the message size restriction, which is currently 256 KB (262,144 bytes). For more \
   information, see {{: https://docs.aws.amazon.com/sns/latest/dg/SNSMessageAttributes.html \
   }Amazon SNS message attributes} and {{: \
   https://docs.aws.amazon.com/sns/latest/dg/sms_publish-to-phone.html }Publishing to a mobile \
   phone} in the {i Amazon SNS Developer Guide.}"]

type nonrec message_attribute_map = (string_ * message_attribute_value) list [@@ocaml.doc ""]

type nonrec publish_input = {
  message_group_id : string_ option;
      [@ocaml.doc
        "The {!type-publish_input.message_group_id} can contain up to 128 alphanumeric characters \
         [(a-z, A-Z, 0-9)] and punctuation [(!\"#$%&'()*+,-./:;<=>?@\\[\\\\]^_`{|}~)].\n\n\
        \  For FIFO topics: The {!type-publish_input.message_group_id} is a tag that specifies \
         that a message belongs to a specific message group. Messages that belong to the same \
         message group are processed in a FIFO manner (however, messages in different message \
         groups might be processed out of order). Every message must include a \
         {!type-publish_input.message_group_id}. \n\n\
        \  For standard topics: The {!type-publish_input.message_group_id} is optional and is \
         forwarded only to Amazon SQS standard subscriptions to activate {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-fair-queues.html \
         }fair queues}. The {!type-publish_input.message_group_id} is not used for, or sent to, \
         any other endpoint types. When provided, the same validation rules apply as for FIFO \
         topics."]
  message_deduplication_id : string_ option;
      [@ocaml.doc
        "{ul {- This parameter applies only to FIFO (first-in-first-out) topics. The \
         {!type-publish_input.message_deduplication_id} can contain up to 128 alphanumeric \
         characters [(a-z, A-Z, 0-9)] and punctuation [(!\"#$%&'()*+,-./:;<=>?@\\[\\\\]^_`{|}~)].} \
         {- Every message must have a unique {!type-publish_input.message_deduplication_id}, which \
         is a token used for deduplication of sent messages within the 5 minute minimum \
         deduplication interval.} {- The scope of deduplication depends on the \
         [FifoThroughputScope] attribute, when set to {!type-topic} the message deduplication \
         scope is across the entire topic, when set to [MessageGroup] the message deduplication \
         scope is within each individual message group.} {- If a message with a particular \
         {!type-publish_input.message_deduplication_id} is sent successfully, subsequent messages \
         within the deduplication scope and interval, with the same \
         {!type-publish_input.message_deduplication_id}, are accepted successfully but aren't \
         delivered.} {- Every message must have a unique \
         {!type-publish_input.message_deduplication_id}:\n\n\
        \ \n\
         {ul {- You may provide a {!type-publish_input.message_deduplication_id} explicitly.} {- \
         If you aren't able to provide a {!type-publish_input.message_deduplication_id} and you \
         enable [ContentBasedDeduplication] for your topic, Amazon SNS uses a SHA-256 hash to \
         generate the {!type-publish_input.message_deduplication_id} using the body of the message \
         (but not the attributes of the message).} {- If you don't provide a \
         {!type-publish_input.message_deduplication_id} and the topic doesn't have \
         [ContentBasedDeduplication] set, the action fails with an error.} {- If the topic has a \
         [ContentBasedDeduplication] set, your {!type-publish_input.message_deduplication_id} \
         overrides the generated one.}}} {- When [ContentBasedDeduplication] is in effect, \
         messages with identical content sent within the deduplication scope and interval are \
         treated as duplicates and only one copy of the message is delivered.} {- If you send one \
         message with [ContentBasedDeduplication] enabled, and then another message with a \
         {!type-publish_input.message_deduplication_id} that is the same as the one generated for \
         the first {!type-publish_input.message_deduplication_id}, the two messages are treated as \
         duplicates, within the deduplication scope and interval, and only one copy of the message \
         is delivered.}}"]
  message_attributes : message_attribute_map option;
      [@ocaml.doc "Message attributes for Publish action."]
  message_structure : message_structure option;
      [@ocaml.doc
        "Set {!type-publish_input.message_structure} to [json] if you want to send a different \
         message for each protocol. For example, using one publish action, you can send a short \
         message to your SMS subscribers and a longer message to your email subscribers. If you \
         set {!type-publish_input.message_structure} to [json], the value of the \
         {!type-publish_input.message} parameter must: \n\n\
        \ \n\
         {ul {- be a syntactically valid JSON object; and} {- contain at least a top-level JSON \
         key of \"default\" with a value that is a string.}}\n\
        \ You can define other top-level keys that define the message you want to send to a \
         specific transport protocol (e.g., \"http\").\n\n\
        \ Valid value: [json]"]
  subject : subject option;
      [@ocaml.doc
        "Optional parameter to be used as the \"Subject\" line when the message is delivered to \
         email endpoints. This field will also be included, if present, in the standard JSON \
         messages delivered to other endpoints.\n\n\
        \ Constraints: Subjects must be UTF-8 text with no line breaks or control characters, and \
         less than 100 characters long."]
  message : message;
      [@ocaml.doc
        "The message you want to send.\n\n\
        \ If you are publishing to a topic and you want to send the same message to all transport \
         protocols, include the text of the message as a String value. If you want to send \
         different messages for each transport protocol, set the value of the \
         {!type-publish_input.message_structure} parameter to [json] and use a JSON object for the \
         {!type-publish_input.message} parameter. \n\n\
        \ \n\n\
        \ Constraints:\n\n\
        \ \n\
         {ul {- With the exception of SMS, messages must be UTF-8 encoded strings and at most 256 \
         KB in size (262,144 bytes, not 262,144 characters).} {- For SMS, each message can contain \
         up to 140 characters. This character limit depends on the encoding schema. For example, \
         an SMS message can contain 160 GSM characters, 140 ASCII characters, or 70 UCS-2 \
         characters.\n\n\
        \ If you publish a message that exceeds this size limit, Amazon SNS sends the message as \
         multiple messages, each fitting within the size limit. Messages aren't truncated mid-word \
         but are cut off at whole-word boundaries.\n\n\
        \ The total size limit for a single SMS [Publish] action is 1,600 characters.}}\n\
        \ JSON-specific constraints:\n\n\
        \ \n\
         {ul {- Keys in the JSON object that correspond to supported transport protocols must have \
         simple JSON string values.} {- The values will be parsed (unescaped) before they are used \
         in outgoing messages.} {- Outbound notifications are JSON encoded (meaning that the \
         characters will be reescaped for sending).} {- Values have a minimum length of 0 (the \
         empty string, \"\", is allowed).} {- Values have a maximum length bounded by the overall \
         message size (so, including multiple protocols may limit message sizes).} {- Non-string \
         values will cause the key to be ignored.} {- Keys that do not correspond to supported \
         transport protocols are ignored.} {- Duplicate keys are not allowed.} {- Failure to parse \
         or validate any key or value in the message will cause the [Publish] call to return an \
         error (no partial delivery).}}"]
  phone_number : phone_number option;
      [@ocaml.doc
        "The phone number to which you want to deliver an SMS message. Use E.164 format.\n\n\
        \ If you don't specify a value for the {!type-publish_input.phone_number} parameter, you \
         must specify a value for the {!type-publish_input.target_arn} or \
         {!type-publish_input.topic_arn} parameters."]
  target_arn : string_ option;
      [@ocaml.doc
        "If you don't specify a value for the {!type-publish_input.target_arn} parameter, you must \
         specify a value for the {!type-publish_input.phone_number} or \
         {!type-publish_input.topic_arn} parameters."]
  topic_arn : topic_ar_n option;
      [@ocaml.doc
        "The topic you want to publish to.\n\n\
        \ If you don't specify a value for the {!type-publish_input.topic_arn} parameter, you must \
         specify a value for the {!type-publish_input.phone_number} or \
         {!type-publish_input.target_arn} parameters."]
}
[@@ocaml.doc "Input for Publish action."]

type nonrec publish_batch_result_entry = {
  sequence_number : string_ option;
      [@ocaml.doc
        "This parameter applies only to FIFO (first-in-first-out) topics.\n\n\
        \ The large, non-consecutive number that Amazon SNS assigns to each message.\n\n\
        \ The length of {!type-publish_batch_result_entry.sequence_number} is 128 bits. \
         {!type-publish_batch_result_entry.sequence_number} continues to increase for a particular \
         [MessageGroupId]."]
  message_id : message_id option; [@ocaml.doc "An identifier for the message."]
  id : string_ option;
      [@ocaml.doc "The {!type-publish_batch_result_entry.id} of an entry in a batch request."]
}
[@@ocaml.doc "Encloses data related to a successful message in a batch request for topic."]

type nonrec publish_batch_result_entry_list = publish_batch_result_entry list [@@ocaml.doc ""]

type nonrec batch_result_error_entry = {
  sender_fault : boolean_;
      [@ocaml.doc "Specifies whether the error happened due to the caller of the batch API action."]
  message : string_ option; [@ocaml.doc "A message explaining why the action failed on this entry."]
  code : string_; [@ocaml.doc "An error code representing why the action failed on this entry."]
  id : string_; [@ocaml.doc "The {!type-batch_result_error_entry.id} of an entry in a batch request"]
}
[@@ocaml.doc "Gives a detailed description of failed messages in the batch."]

type nonrec batch_result_error_entry_list = batch_result_error_entry list [@@ocaml.doc ""]

type nonrec publish_batch_response = {
  failed : batch_result_error_entry_list option;
      [@ocaml.doc "A list of failed [PublishBatch] responses."]
  successful : publish_batch_result_entry_list option;
      [@ocaml.doc "A list of successful [PublishBatch] responses."]
}
[@@ocaml.doc ""]

type nonrec publish_batch_request_entry = {
  message_group_id : string_ option;
      [@ocaml.doc
        "FIFO topics: The tag that specifies that a message belongs to a specific message group. \
         Messages that belong to the same message group are processed in a FIFO manner (however, \
         messages in different message groups might be processed out of order). To interleave \
         multiple ordered streams within a single topic, use \
         {!type-publish_batch_request_entry.message_group_id} values (for example, session data \
         for multiple users). In this scenario, multiple consumers can process the topic, but the \
         session data of each user is processed in a FIFO fashion. You must associate a non-empty \
         {!type-publish_batch_request_entry.message_group_id} with a message. If you do not \
         provide a {!type-publish_batch_request_entry.message_group_id}, the action fails. \n\n\
        \ Standard topics: The {!type-publish_batch_request_entry.message_group_id} is optional \
         and is forwarded only to Amazon SQS standard subscriptions to activate {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-fair-queues.html \
         }fair queues}. The {!type-publish_batch_request_entry.message_group_id} is not used for, \
         or sent to, any other endpoint types.\n\n\
        \ The length of {!type-publish_batch_request_entry.message_group_id} is 128 characters.\n\n\
        \  {!type-publish_batch_request_entry.message_group_id} can contain alphanumeric \
         characters [(a-z, A-Z, 0-9)] and punctuation [(!\"#$%&'()*+,-./:;<=>?@\\[\\\\]^_`{|}~)]."]
  message_deduplication_id : string_ option;
      [@ocaml.doc
        "This parameter applies only to FIFO (first-in-first-out) topics.\n\n\
        \ \n\
         {ul {- This parameter applies only to FIFO (first-in-first-out) topics. The \
         {!type-publish_batch_request_entry.message_deduplication_id} can contain up to 128 \
         alphanumeric characters [(a-z, A-Z, 0-9)] and punctuation \
         [(!\"#$%&'()*+,-./:;<=>?@\\[\\\\]^_`{|}~)].} {- Every message must have a unique \
         {!type-publish_batch_request_entry.message_deduplication_id}, which is a token used for \
         deduplication of sent messages within the 5 minute minimum deduplication interval.} {- \
         The scope of deduplication depends on the [FifoThroughputScope] attribute, when set to \
         {!type-topic} the message deduplication scope is across the entire topic, when set to \
         [MessageGroup] the message deduplication scope is within each individual message group.} \
         {- If a message with a particular \
         {!type-publish_batch_request_entry.message_deduplication_id} is sent successfully, \
         subsequent messages within the deduplication scope and interval, with the same \
         {!type-publish_batch_request_entry.message_deduplication_id}, are accepted successfully \
         but aren't delivered.} {- Every message must have a unique \
         {!type-publish_batch_request_entry.message_deduplication_id}.\n\n\
        \ \n\
         {ul {- You may provide a {!type-publish_batch_request_entry.message_deduplication_id} \
         explicitly.} {- If you aren't able to provide a \
         {!type-publish_batch_request_entry.message_deduplication_id} and you enable \
         [ContentBasedDeduplication] for your topic, Amazon SNS uses a SHA-256 hash to generate \
         the {!type-publish_batch_request_entry.message_deduplication_id} using the body of the \
         message (but not the attributes of the message).} {- If you don't provide a \
         {!type-publish_batch_request_entry.message_deduplication_id} and the topic doesn't have \
         [ContentBasedDeduplication] set, the action fails with an error.} {- If the topic has a \
         [ContentBasedDeduplication] set, your \
         {!type-publish_batch_request_entry.message_deduplication_id} overrides the generated \
         one.}}} {- When [ContentBasedDeduplication] is in effect, messages with identical content \
         sent within the deduplication scope and interval are treated as duplicates and only one \
         copy of the message is delivered.} {- If you send one message with \
         [ContentBasedDeduplication] enabled, and then another message with a \
         {!type-publish_batch_request_entry.message_deduplication_id} that is the same as the one \
         generated for the first {!type-publish_batch_request_entry.message_deduplication_id}, the \
         two messages are treated as duplicates, within the deduplication scope and interval, and \
         only one copy of the message is delivered.}}\n\
        \  The {!type-publish_batch_request_entry.message_deduplication_id} is available to the \
         consumer of the message (this can be useful for troubleshooting delivery issues).\n\n\
        \ If a message is sent successfully but the acknowledgement is lost and the message is \
         resent with the same {!type-publish_batch_request_entry.message_deduplication_id} after \
         the deduplication interval, Amazon SNS can't detect duplicate messages. \n\n\
        \ Amazon SNS continues to keep track of the message deduplication ID even after the \
         message is received and deleted."]
  message_attributes : message_attribute_map option;
      [@ocaml.doc
        "Each message attribute consists of a [Name], [Type], and [Value]. For more information, \
         see {{: https://docs.aws.amazon.com/sns/latest/dg/sns-message-attributes.html }Amazon SNS \
         message attributes} in the Amazon SNS Developer Guide."]
  message_structure : message_structure option;
      [@ocaml.doc
        "Set {!type-publish_batch_request_entry.message_structure} to [json] if you want to send a \
         different message for each protocol. For example, using one publish action, you can send \
         a short message to your SMS subscribers and a longer message to your email subscribers. \
         If you set {!type-publish_batch_request_entry.message_structure} to [json], the value of \
         the {!type-publish_batch_request_entry.message} parameter must: \n\n\
        \ \n\
         {ul {- be a syntactically valid JSON object; and} {- contain at least a top-level JSON \
         key of \"default\" with a value that is a string.}}\n\
        \ You can define other top-level keys that define the message you want to send to a \
         specific transport protocol (for example, http)."]
  subject : subject option; [@ocaml.doc "The subject of the batch message."]
  message : message; [@ocaml.doc "The body of the message."]
  id : string_;
      [@ocaml.doc
        "An identifier for the message in this batch.\n\n\
        \  The [Ids] of a batch request must be unique within a request. \n\n\
        \ This identifier can have up to 80 characters. The following characters are accepted: \
         alphanumeric characters, hyphens(-), and underscores (_)."]
}
[@@ocaml.doc
  "Contains the details of a single Amazon SNS message along with an \
   {!type-publish_batch_request_entry.id} that identifies a message within the batch."]

type nonrec publish_batch_request_entry_list = publish_batch_request_entry list [@@ocaml.doc ""]

type nonrec publish_batch_input = {
  publish_batch_request_entries : publish_batch_request_entry_list;
      [@ocaml.doc "A list of [PublishBatch] request entries to be sent to the SNS topic."]
  topic_arn : topic_ar_n;
      [@ocaml.doc "The Amazon resource name (ARN) of the topic you want to batch publish to."]
}
[@@ocaml.doc ""]

type nonrec platform_application_disabled_exception = {
  message : string_ option; [@ocaml.doc "Message for platform application disabled."]
}
[@@ocaml.doc "Exception error indicating platform application disabled."]

type nonrec kms_throttling_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc
  "The request was denied due to request throttling. For more information about throttling, see \
   {{: https://docs.aws.amazon.com/kms/latest/developerguide/limits.html#requests-per-second \
   }Limits} in the {i Key Management Service Developer Guide.}"]

type nonrec kms_opt_in_required = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc "The Amazon Web Services access key ID needs a subscription for the service."]

type nonrec kms_not_found_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc "The request was rejected because the specified entity or resource can't be found."]

type nonrec kms_invalid_state_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc
  "The request was rejected because the state of the specified resource isn't valid for this \
   request. For more information, see {{: \
   https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html }Key states of Amazon Web \
   Services KMS keys} in the {i Key Management Service Developer Guide}."]

type nonrec kms_disabled_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc
  "The request was rejected because the specified Amazon Web Services KMS key isn't enabled."]

type nonrec kms_access_denied_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc "The ciphertext references a key that doesn't exist or that you don't have access to."]

type nonrec invalid_parameter_value_exception = {
  message : string_ option;
      [@ocaml.doc "The parameter of an entry in a request doesn't abide by the specification."]
}
[@@ocaml.doc "Indicates that a request parameter does not comply with the associated constraints."]

type nonrec invalid_batch_entry_id_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc "The [Id] of a batch entry in a batch request doesn't abide by the specification."]

type nonrec endpoint_disabled_exception = {
  message : string_ option; [@ocaml.doc "Message for endpoint disabled."]
}
[@@ocaml.doc "Exception error indicating endpoint disabled."]

type nonrec empty_batch_request_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc "The batch request doesn't contain any entries."]

type nonrec batch_request_too_long_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc "The length of all the batch messages put together is more than the limit."]

type nonrec batch_entry_ids_not_distinct_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc "Two or more batch entries in the request have the same [Id]."]

type nonrec platform_application = {
  attributes : map_string_to_string option;
      [@ocaml.doc "Attributes for platform application object."]
  platform_application_arn : string_ option;
      [@ocaml.doc "PlatformApplicationArn for platform application object."]
}
[@@ocaml.doc "Platform application object."]

type nonrec phone_number_list = phone_number list [@@ocaml.doc ""]

type nonrec iso2_country_code = string [@@ocaml.doc ""]

type nonrec number_capability = VOICE [@ocaml.doc ""] | MMS [@ocaml.doc ""] | SMS [@ocaml.doc ""]
[@@ocaml.doc "Enum listing out all supported number capabilities."]

type nonrec number_capability_list = number_capability list [@@ocaml.doc ""]

type nonrec phone_number_information = {
  number_capabilities : number_capability_list option;
      [@ocaml.doc "The capabilities of each phone number."]
  route_type : route_type option; [@ocaml.doc "The list of supported routes."]
  iso2_country_code : iso2_country_code option;
      [@ocaml.doc "The two-character code for the country or region, in ISO 3166-1 alpha-2 format."]
  status : string_ option; [@ocaml.doc "The status of the phone number."]
  phone_number : phone_number option; [@ocaml.doc "The phone number."]
  created_at : timestamp option; [@ocaml.doc "The date and time when the phone number was created."]
}
[@@ocaml.doc "A list of phone numbers and their metadata."]

type nonrec phone_number_information_list = phone_number_information list [@@ocaml.doc ""]

type nonrec opted_out_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc
  "Indicates that the specified phone number opted out of receiving SMS messages from your Amazon \
   Web Services account. You can't send SMS messages to phone numbers that opt out."]

type nonrec opt_in_phone_number_response = unit [@@ocaml.doc ""]

type nonrec opt_in_phone_number_input = {
  phone_number : phone_number; [@ocaml.doc "The phone number to opt in. Use E.164 format."]
}
[@@ocaml.doc "Input for the OptInPhoneNumber action."]

type nonrec max_items_list_origination_numbers = int [@@ocaml.doc ""]

type nonrec max_items = int [@@ocaml.doc ""]

type nonrec list_topics_response = {
  next_token : next_token option;
      [@ocaml.doc
        "Token to pass along to the next [ListTopics] request. This element is returned if there \
         are additional topics to retrieve."]
  topics : topics_list option; [@ocaml.doc "A list of topic ARNs."]
}
[@@ocaml.doc "Response for ListTopics action."]

type nonrec list_topics_input = {
  next_token : next_token option; [@ocaml.doc "Token returned by the previous [ListTopics] request."]
}
[@@ocaml.doc ""]

type nonrec list_tags_for_resource_response = {
  tags : tag_list option; [@ocaml.doc "The tags associated with the specified topic."]
}
[@@ocaml.doc ""]

type nonrec list_tags_for_resource_request = {
  resource_arn : amazon_resource_name; [@ocaml.doc "The ARN of the topic for which to list tags."]
}
[@@ocaml.doc ""]

type nonrec list_subscriptions_response = {
  next_token : next_token option;
      [@ocaml.doc
        "Token to pass along to the next [ListSubscriptions] request. This element is returned if \
         there are more subscriptions to retrieve."]
  subscriptions : subscriptions_list option; [@ocaml.doc "A list of subscriptions."]
}
[@@ocaml.doc "Response for ListSubscriptions action"]

type nonrec list_subscriptions_input = {
  next_token : next_token option;
      [@ocaml.doc "Token returned by the previous [ListSubscriptions] request."]
}
[@@ocaml.doc "Input for ListSubscriptions action."]

type nonrec list_subscriptions_by_topic_response = {
  next_token : next_token option;
      [@ocaml.doc
        "Token to pass along to the next [ListSubscriptionsByTopic] request. This element is \
         returned if there are more subscriptions to retrieve."]
  subscriptions : subscriptions_list option; [@ocaml.doc "A list of subscriptions."]
}
[@@ocaml.doc "Response for ListSubscriptionsByTopic action."]

type nonrec list_subscriptions_by_topic_input = {
  next_token : next_token option;
      [@ocaml.doc "Token returned by the previous [ListSubscriptionsByTopic] request."]
  topic_arn : topic_ar_n;
      [@ocaml.doc "The ARN of the topic for which you wish to find subscriptions."]
}
[@@ocaml.doc "Input for ListSubscriptionsByTopic action."]

type nonrec list_string = string_ list [@@ocaml.doc ""]

type nonrec list_sms_sandbox_phone_numbers_result = {
  next_token : string_ option;
      [@ocaml.doc
        "A {!type-list_sms_sandbox_phone_numbers_result.next_token} string is returned when you \
         call the {!type-list_sms_sandbox_phone_numbers_input} operation if additional pages of \
         records are available."]
  phone_numbers : sms_sandbox_phone_number_list;
      [@ocaml.doc "A list of the calling account's pending and verified phone numbers."]
}
[@@ocaml.doc ""]

type nonrec list_sms_sandbox_phone_numbers_input = {
  max_results : max_items option; [@ocaml.doc "The maximum number of phone numbers to return."]
  next_token : next_token option;
      [@ocaml.doc
        "Token that the previous {!type-list_sms_sandbox_phone_numbers_input} request returns."]
}
[@@ocaml.doc ""]

type nonrec list_of_platform_applications = platform_application list [@@ocaml.doc ""]

type nonrec list_platform_applications_response = {
  next_token : string_ option;
      [@ocaml.doc
        "{!type-list_platform_applications_response.next_token} string is returned when calling \
         [ListPlatformApplications] action if additional records are available after the first \
         page results."]
  platform_applications : list_of_platform_applications option;
      [@ocaml.doc "Platform applications returned when calling [ListPlatformApplications] action."]
}
[@@ocaml.doc "Response for [ListPlatformApplications] action."]

type nonrec list_platform_applications_input = {
  next_token : string_ option;
      [@ocaml.doc
        "{!type-list_platform_applications_input.next_token} string is used when calling \
         [ListPlatformApplications] action to retrieve additional records that are available after \
         the first page results."]
}
[@@ocaml.doc "Input for [ListPlatformApplications] action."]

type nonrec list_phone_numbers_opted_out_response = {
  next_token : string_ option;
      [@ocaml.doc
        "A [NextToken] string is returned when you call the [ListPhoneNumbersOptedOut] action if \
         additional records are available after the first page of results."]
  phone_numbers : phone_number_list option;
      [@ocaml.doc
        "A list of phone numbers that are opted out of receiving SMS messages. The list is \
         paginated, and each page can contain up to 100 phone numbers."]
}
[@@ocaml.doc "The response from the [ListPhoneNumbersOptedOut] action."]

type nonrec list_phone_numbers_opted_out_input = {
  next_token : string_ option;
      [@ocaml.doc
        "A [NextToken] string is used when you call the [ListPhoneNumbersOptedOut] action to \
         retrieve additional records that are available after the first page of results."]
}
[@@ocaml.doc "The input for the [ListPhoneNumbersOptedOut] action."]

type nonrec list_origination_numbers_result = {
  phone_numbers : phone_number_information_list option;
      [@ocaml.doc "A list of the calling account's verified and pending origination numbers."]
  next_token : next_token option;
      [@ocaml.doc
        "A {!type-list_origination_numbers_result.next_token} string is returned when you call the \
         [ListOriginationNumbers] operation if additional pages of records are available."]
}
[@@ocaml.doc ""]

type nonrec list_origination_numbers_request = {
  max_results : max_items_list_origination_numbers option;
      [@ocaml.doc "The maximum number of origination numbers to return."]
  next_token : next_token option;
      [@ocaml.doc "Token that the previous [ListOriginationNumbers] request returns."]
}
[@@ocaml.doc ""]

type nonrec endpoint = {
  attributes : map_string_to_string option; [@ocaml.doc "Attributes for endpoint."]
  endpoint_arn : string_ option;
      [@ocaml.doc "The {!type-endpoint.endpoint_arn} for mobile app and device."]
}
[@@ocaml.doc "The endpoint for mobile app and device."]

type nonrec list_of_endpoints = endpoint list [@@ocaml.doc ""]

type nonrec list_endpoints_by_platform_application_response = {
  next_token : string_ option;
      [@ocaml.doc
        "{!type-list_endpoints_by_platform_application_response.next_token} string is returned \
         when calling [ListEndpointsByPlatformApplication] action if additional records are \
         available after the first page results."]
  endpoints : list_of_endpoints option;
      [@ocaml.doc "Endpoints returned for [ListEndpointsByPlatformApplication] action."]
}
[@@ocaml.doc "Response for [ListEndpointsByPlatformApplication] action."]

type nonrec list_endpoints_by_platform_application_input = {
  next_token : string_ option;
      [@ocaml.doc
        "{!type-list_endpoints_by_platform_application_input.next_token} string is used when \
         calling [ListEndpointsByPlatformApplication] action to retrieve additional records that \
         are available after the first page results."]
  platform_application_arn : string_;
      [@ocaml.doc
        "{!type-list_endpoints_by_platform_application_input.platform_application_arn} for \
         {!type-list_endpoints_by_platform_application_input} action."]
}
[@@ocaml.doc "Input for [ListEndpointsByPlatformApplication] action."]

type nonrec language_code_string =
  | Zh_TW [@ocaml.doc ""]
  | Zh_CN [@ocaml.doc ""]
  | Kr_KR [@ocaml.doc ""]
  | Pt_BR [@ocaml.doc ""]
  | Jp_JP [@ocaml.doc ""]
  | It_IT [@ocaml.doc ""]
  | Fr_FR [@ocaml.doc ""]
  | Fr_CA [@ocaml.doc ""]
  | De_DE [@ocaml.doc ""]
  | Es_ES [@ocaml.doc ""]
  | Es_419 [@ocaml.doc ""]
  | En_GB [@ocaml.doc ""]
  | En_US [@ocaml.doc ""]
[@@ocaml.doc "Supported language code for sending OTP message"]

type nonrec invalid_state_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc "Indicates that the specified state is not a valid state for an event source."]

type nonrec get_topic_attributes_response = {
  attributes : topic_attributes_map option;
      [@ocaml.doc
        "A map of the topic's attributes. Attributes in this map include the following:\n\n\
        \ \n\
         {ul {- [DeliveryPolicy] \226\128\147 The JSON serialization of the topic's delivery \
         policy.} {- [DisplayName] \226\128\147 The human-readable name used in the [From] field \
         for notifications to [email] and [email-json] endpoints.} {- [EffectiveDeliveryPolicy] \
         \226\128\147 The JSON serialization of the effective delivery policy, taking system \
         defaults into account.} {- [Owner] \226\128\147 The Amazon Web Services account ID of the \
         topic's owner.} {- [Policy] \226\128\147 The JSON serialization of the topic's access \
         control policy.} {- [SignatureVersion] \226\128\147 The signature version corresponds to \
         the hashing algorithm used while creating the signature of the notifications, \
         subscription confirmations, or unsubscribe confirmation messages sent by Amazon SNS.\n\n\
        \ \n\
         {ul {- By default, [SignatureVersion] is set to {b 1}. The signature is a Base64-encoded \
         {b SHA1withRSA} signature.} {- When you set [SignatureVersion] to {b 2}. Amazon SNS uses \
         a Base64-encoded {b SHA256withRSA} signature. \n\n\
        \  If the API response does not include the [SignatureVersion] attribute, it means that \
         the [SignatureVersion] for the topic has value {b 1}.}}} {- [SubscriptionsConfirmed] \
         \226\128\147 The number of confirmed subscriptions for the topic.} {- \
         [SubscriptionsDeleted] \226\128\147 The number of deleted subscriptions for the topic.} \
         {- [SubscriptionsPending] \226\128\147 The number of subscriptions pending confirmation \
         for the topic.} {- [TopicArn] \226\128\147 The topic's ARN.} {- [TracingConfig] \
         \226\128\147 Tracing mode of an Amazon SNS topic. By default [TracingConfig] is set to \
         [PassThrough], and the topic passes through the tracing header it receives from an Amazon \
         SNS publisher to its subscriptions. If set to [Active], Amazon SNS will vend X-Ray \
         segment data to topic owner account if the sampled flag in the tracing header is true. \
         This is only supported on standard topics.}}\n\
        \ The following attribute applies only to {{: \
         https://docs.aws.amazon.com/sns/latest/dg/sns-server-side-encryption.html \
         }server-side-encryption}:\n\n\
        \ \n\
         {ul {- [KmsMasterKeyId] - The ID of an Amazon Web Services managed customer master key \
         (CMK) for Amazon SNS or a custom CMK. For more information, see {{: \
         https://docs.aws.amazon.com/sns/latest/dg/sns-server-side-encryption.html#sse-key-terms \
         }Key Terms}. For more examples, see {{: \
         https://docs.aws.amazon.com/kms/latest/APIReference/API_DescribeKey.html#API_DescribeKey_RequestParameters \
         }KeyId} in the {i Key Management Service API Reference}.}}\n\
        \ The following attributes apply only to {{: \
         https://docs.aws.amazon.com/sns/latest/dg/sns-fifo-topics.html }FIFO topics}:\n\n\
        \ \n\
         {ul {- [ArchivePolicy] \226\128\147 The policy that sets the retention period for \
         messages stored in the message archive of an Amazon SNS FIFO topic.} {- \
         [BeginningArchiveTime] \226\128\147 The earliest starting point at which a message in the \
         topic\226\128\153s archive can be replayed from. This point in time is based on the \
         configured message retention period set by the topic\226\128\153s message archiving \
         policy.} {- [ContentBasedDeduplication] \226\128\147 Enables content-based deduplication \
         for FIFO topics.\n\n\
        \ \n\
         {ul {- By default, [ContentBasedDeduplication] is set to [false]. If you create a FIFO \
         topic and this attribute is [false], you must specify a value for the \
         [MessageDeduplicationId] parameter for the {{: \
         https://docs.aws.amazon.com/sns/latest/api/API_Publish.html }Publish} action.} {- When \
         you set [ContentBasedDeduplication] to [true], Amazon SNS uses a SHA-256 hash to generate \
         the [MessageDeduplicationId] using the body of the message (but not the attributes of the \
         message).\n\n\
        \ (Optional) To override the generated value, you can specify a value for the \
         [MessageDeduplicationId] parameter for the [Publish] action.}}} {- [FifoTopic] \
         \226\128\147 When this is set to [true], a FIFO topic is created.}}"]
}
[@@ocaml.doc "Response for GetTopicAttributes action."]

type nonrec get_topic_attributes_input = {
  topic_arn : topic_ar_n; [@ocaml.doc "The ARN of the topic whose properties you want to get."]
}
[@@ocaml.doc "Input for GetTopicAttributes action."]

type nonrec get_subscription_attributes_response = {
  attributes : subscription_attributes_map option;
      [@ocaml.doc
        "A map of the subscription's attributes. Attributes in this map include the following:\n\n\
        \ \n\
         {ul {- [ConfirmationWasAuthenticated] \226\128\147 [true] if the subscription \
         confirmation request was authenticated.} {- [DeliveryPolicy] \226\128\147 The JSON \
         serialization of the subscription's delivery policy.} {- [EffectiveDeliveryPolicy] \
         \226\128\147 The JSON serialization of the effective delivery policy that takes into \
         account the topic delivery policy and account system defaults.} {- [FilterPolicy] \
         \226\128\147 The filter policy JSON that is assigned to the subscription. For more \
         information, see {{: https://docs.aws.amazon.com/sns/latest/dg/sns-message-filtering.html \
         }Amazon SNS Message Filtering} in the {i Amazon SNS Developer Guide}.} {- \
         [FilterPolicyScope] \226\128\147 This attribute lets you choose the filtering scope by \
         using one of the following string value types:\n\n\
        \ \n\
         {ul {- [MessageAttributes] (default) \226\128\147 The filter is applied on the message \
         attributes.} {- [MessageBody] \226\128\147 The filter is applied on the message body.}}} \
         {- [Owner] \226\128\147 The Amazon Web Services account ID of the subscription's owner.} \
         {- [PendingConfirmation] \226\128\147 [true] if the subscription hasn't been confirmed. \
         To confirm a pending subscription, call the [ConfirmSubscription] action with a \
         confirmation token.} {- [RawMessageDelivery] \226\128\147 [true] if raw message delivery \
         is enabled for the subscription. Raw messages are free of JSON formatting and can be sent \
         to HTTP/S and Amazon SQS endpoints.} {- [RedrivePolicy] \226\128\147 When specified, \
         sends undeliverable messages to the specified Amazon SQS dead-letter queue. Messages that \
         can't be delivered due to client errors (for example, when the subscribed endpoint is \
         unreachable) or server errors (for example, when the service that powers the subscribed \
         endpoint becomes unavailable) are held in the dead-letter queue for further analysis or \
         reprocessing.} {- [SubscriptionArn] \226\128\147 The subscription's ARN.} {- [TopicArn] \
         \226\128\147 The topic ARN that the subscription is associated with.}}\n\
        \ The following attribute applies only to Amazon Data Firehose delivery stream \
         subscriptions:\n\n\
        \ \n\
         {ul {- [SubscriptionRoleArn] \226\128\147 The ARN of the IAM role that has the following:\n\n\
        \ \n\
         {ul {- Permission to write to the Firehose delivery stream} {- Amazon SNS listed as a \
         trusted entity}}\n\
        \ Specifying a valid ARN for this attribute is required for Firehose delivery stream \
         subscriptions. For more information, see {{: \
         https://docs.aws.amazon.com/sns/latest/dg/sns-firehose-as-subscriber.html }Fanout to \
         Firehose delivery streams} in the {i Amazon SNS Developer Guide}.}}"]
}
[@@ocaml.doc "Response for GetSubscriptionAttributes action."]

type nonrec get_subscription_attributes_input = {
  subscription_arn : subscription_ar_n;
      [@ocaml.doc "The ARN of the subscription whose properties you want to get."]
}
[@@ocaml.doc "Input for GetSubscriptionAttributes."]

type nonrec get_sms_sandbox_account_status_result = {
  is_in_sandbox : boolean_;
      [@ocaml.doc
        "Indicates whether the calling Amazon Web Services account is in the SMS sandbox."]
}
[@@ocaml.doc ""]

type nonrec get_sms_sandbox_account_status_input = unit [@@ocaml.doc ""]

type nonrec get_sms_attributes_response = {
  attributes : map_string_to_string option; [@ocaml.doc "The SMS attribute names and their values."]
}
[@@ocaml.doc "The response from the [GetSMSAttributes] request."]

type nonrec get_sms_attributes_input = {
  attributes : list_string option;
      [@ocaml.doc
        "A list of the individual attribute names, such as [MonthlySpendLimit], for which you want \
         values.\n\n\
        \ For all attribute names, see {{: \
         https://docs.aws.amazon.com/sns/latest/api/API_SetSMSAttributes.html }SetSMSAttributes}.\n\n\
        \ If you don't use this parameter, Amazon SNS returns all SMS attributes."]
}
[@@ocaml.doc "The input for the [GetSMSAttributes] request."]

type nonrec get_platform_application_attributes_response = {
  attributes : map_string_to_string option;
      [@ocaml.doc
        "Attributes include the following:\n\n\
        \ \n\
         {ul {- [AppleCertificateExpiryDate] \226\128\147 The expiry date of the SSL certificate \
         used to configure certificate-based authentication.} {- [ApplePlatformTeamID] \
         \226\128\147 The Apple developer account ID used to configure token-based \
         authentication.} {- [ApplePlatformBundleID] \226\128\147 The app identifier used to \
         configure token-based authentication.} {- [AuthenticationMethod] \226\128\147 Returns the \
         credential type used when sending push notifications from application to \
         APNS/APNS_Sandbox, or application to GCM.\n\n\
        \ \n\
         {ul {- APNS \226\128\147 Returns the token or certificate.} {- GCM \226\128\147 Returns \
         the token or key.}}} {- [EventEndpointCreated] \226\128\147 Topic ARN to which \
         EndpointCreated event notifications should be sent.} {- [EventEndpointDeleted] \
         \226\128\147 Topic ARN to which EndpointDeleted event notifications should be sent.} {- \
         [EventEndpointUpdated] \226\128\147 Topic ARN to which EndpointUpdate event notifications \
         should be sent.} {- [EventDeliveryFailure] \226\128\147 Topic ARN to which \
         DeliveryFailure event notifications should be sent upon Direct Publish delivery failure \
         (permanent) to one of the application's endpoints.}}"]
}
[@@ocaml.doc "Response for [GetPlatformApplicationAttributes] action."]

type nonrec get_platform_application_attributes_input = {
  platform_application_arn : string_;
      [@ocaml.doc
        "{!type-get_platform_application_attributes_input.platform_application_arn} for \
         GetPlatformApplicationAttributesInput."]
}
[@@ocaml.doc "Input for [GetPlatformApplicationAttributes] action."]

type nonrec get_endpoint_attributes_response = {
  attributes : map_string_to_string option;
      [@ocaml.doc
        "Attributes include the following:\n\n\
        \ \n\
         {ul {- [CustomUserData] \226\128\147 arbitrary user data to associate with the endpoint. \
         Amazon SNS does not use this data. The data must be in UTF-8 format and less than 2KB.} \
         {- [Enabled] \226\128\147 flag that enables/disables delivery to the endpoint. Amazon SNS \
         will set this to false when a notification service indicates to Amazon SNS that the \
         endpoint is invalid. Users can set it back to true, typically after updating Token.} {- \
         [Token] \226\128\147 device token, also referred to as a registration id, for an app and \
         mobile device. This is returned from the notification service when an app and mobile \
         device are registered with the notification service.\n\n\
        \  The device token for the iOS platform is returned in lowercase.}}"]
}
[@@ocaml.doc "Response from [GetEndpointAttributes] of the [EndpointArn]."]

type nonrec get_endpoint_attributes_input = {
  endpoint_arn : string_;
      [@ocaml.doc
        "{!type-get_endpoint_attributes_input.endpoint_arn} for [GetEndpointAttributes] input."]
}
[@@ocaml.doc "Input for [GetEndpointAttributes] action."]

type nonrec get_data_protection_policy_response = {
  data_protection_policy : attribute_value option;
      [@ocaml.doc
        "Retrieves the {!type-get_data_protection_policy_response.data_protection_policy} in JSON \
         string format."]
}
[@@ocaml.doc ""]

type nonrec get_data_protection_policy_input = {
  resource_arn : topic_ar_n;
      [@ocaml.doc
        "The ARN of the topic whose [DataProtectionPolicy] you want to get.\n\n\
        \ For more information about ARNs, see {{: \
         https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html }Amazon \
         Resource Names (ARNs)} in the Amazon Web Services General Reference."]
}
[@@ocaml.doc ""]

type nonrec delete_topic_input = {
  topic_arn : topic_ar_n; [@ocaml.doc "The ARN of the topic you want to delete."]
}
[@@ocaml.doc ""]

type nonrec delete_sms_sandbox_phone_number_result = unit [@@ocaml.doc ""]

type nonrec delete_sms_sandbox_phone_number_input = {
  phone_number : phone_number_string; [@ocaml.doc "The destination phone number to delete."]
}
[@@ocaml.doc ""]

type nonrec delete_platform_application_input = {
  platform_application_arn : string_;
      [@ocaml.doc
        "{!type-delete_platform_application_input.platform_application_arn} of platform \
         application object to delete."]
}
[@@ocaml.doc "Input for [DeletePlatformApplication] action."]

type nonrec delete_endpoint_input = {
  endpoint_arn : string_;
      [@ocaml.doc "{!type-delete_endpoint_input.endpoint_arn} of endpoint to delete."]
}
[@@ocaml.doc "Input for [DeleteEndpoint] action."]

type nonrec delegates_list = delegate list [@@ocaml.doc ""]

type nonrec create_topic_response = {
  topic_arn : topic_ar_n option;
      [@ocaml.doc "The Amazon Resource Name (ARN) assigned to the created topic."]
}
[@@ocaml.doc "Response from CreateTopic action."]

type nonrec create_topic_input = {
  data_protection_policy : attribute_value option;
      [@ocaml.doc
        "The body of the policy document you want to use for this topic.\n\n\
        \ You can only add one policy per topic.\n\n\
        \ The policy must be in JSON string format.\n\n\
        \ Length Constraints: Maximum length of 30,720."]
  tags : tag_list option;
      [@ocaml.doc
        "The list of tags to add to a new topic.\n\n\
        \  To be able to tag a topic on creation, you must have the [sns:CreateTopic] and \
         [sns:TagResource] permissions."]
  attributes : topic_attributes_map option;
      [@ocaml.doc
        "A map of attributes with their corresponding values.\n\n\
        \ The following lists names, descriptions, and values of the special request parameters \
         that the [CreateTopic] action uses:\n\n\
        \ \n\
         {ul {- [DeliveryPolicy] \226\128\147 The policy that defines how Amazon SNS retries \
         failed deliveries to HTTP/S endpoints.} {- [DisplayName] \226\128\147 The display name to \
         use for a topic with SMS subscriptions.} {- [Policy] \226\128\147 The policy that defines \
         who can access your topic. By default, only the topic owner can publish or subscribe to \
         the topic.} {- [TracingConfig] \226\128\147 Tracing mode of an Amazon SNS topic. By \
         default [TracingConfig] is set to [PassThrough], and the topic passes through the tracing \
         header it receives from an Amazon SNS publisher to its subscriptions. If set to [Active], \
         Amazon SNS will vend X-Ray segment data to topic owner account if the sampled flag in the \
         tracing header is true. This is only supported on standard topics.} {- HTTP\n\n\
        \ \n\
         {ul {- [HTTPSuccessFeedbackRoleArn] \226\128\147 Indicates successful message delivery \
         status for an Amazon SNS topic that is subscribed to an HTTP endpoint.} {- \
         [HTTPSuccessFeedbackSampleRate] \226\128\147 Indicates percentage of successful messages \
         to sample for an Amazon SNS topic that is subscribed to an HTTP endpoint.} {- \
         [HTTPFailureFeedbackRoleArn] \226\128\147 Indicates failed message delivery status for an \
         Amazon SNS topic that is subscribed to an HTTP endpoint.}}} {- Amazon Data Firehose\n\n\
        \ \n\
         {ul {- [FirehoseSuccessFeedbackRoleArn] \226\128\147 Indicates successful message \
         delivery status for an Amazon SNS topic that is subscribed to an Amazon Data Firehose \
         endpoint.} {- [FirehoseSuccessFeedbackSampleRate] \226\128\147 Indicates percentage of \
         successful messages to sample for an Amazon SNS topic that is subscribed to an Amazon \
         Data Firehose endpoint.} {- [FirehoseFailureFeedbackRoleArn] \226\128\147 Indicates \
         failed message delivery status for an Amazon SNS topic that is subscribed to an Amazon \
         Data Firehose endpoint.}}} {- Lambda\n\n\
        \ \n\
         {ul {- [LambdaSuccessFeedbackRoleArn] \226\128\147 Indicates successful message delivery \
         status for an Amazon SNS topic that is subscribed to an Lambda endpoint.} {- \
         [LambdaSuccessFeedbackSampleRate] \226\128\147 Indicates percentage of successful \
         messages to sample for an Amazon SNS topic that is subscribed to an Lambda endpoint.} {- \
         [LambdaFailureFeedbackRoleArn] \226\128\147 Indicates failed message delivery status for \
         an Amazon SNS topic that is subscribed to an Lambda endpoint.}}} {- Platform application \
         endpoint\n\n\
        \ \n\
         {ul {- [ApplicationSuccessFeedbackRoleArn] \226\128\147 Indicates successful message \
         delivery status for an Amazon SNS topic that is subscribed to a platform application \
         endpoint.} {- [ApplicationSuccessFeedbackSampleRate] \226\128\147 Indicates percentage of \
         successful messages to sample for an Amazon SNS topic that is subscribed to an platform \
         application endpoint.} {- [ApplicationFailureFeedbackRoleArn] \226\128\147 Indicates \
         failed message delivery status for an Amazon SNS topic that is subscribed to an platform \
         application endpoint.}}\n\
        \  In addition to being able to configure topic attributes for message delivery status of \
         notification messages sent to Amazon SNS application endpoints, you can also configure \
         application attributes for the delivery status of push notification messages sent to push \
         notification services.\n\n\
        \ For example, For more information, see {{: \
         https://docs.aws.amazon.com/sns/latest/dg/sns-msg-status.html }Using Amazon SNS \
         Application Attributes for Message Delivery Status}.} {- Amazon SQS\n\n\
        \ \n\
         {ul {- [SQSSuccessFeedbackRoleArn] \226\128\147 Indicates successful message delivery \
         status for an Amazon SNS topic that is subscribed to an Amazon SQS endpoint.} {- \
         [SQSSuccessFeedbackSampleRate] \226\128\147 Indicates percentage of successful messages \
         to sample for an Amazon SNS topic that is subscribed to an Amazon SQS endpoint.} {- \
         [SQSFailureFeedbackRoleArn] \226\128\147 Indicates failed message delivery status for an \
         Amazon SNS topic that is subscribed to an Amazon SQS endpoint.}}}}\n\
        \  The <endpoint>SuccessFeedbackRoleArn and <endpoint>FailureFeedbackRoleArn attributes \
         are used to give Amazon SNS write access to use CloudWatch Logs on your behalf. The \
         <endpoint>SuccessFeedbackSampleRate attribute is for specifying the sample rate \
         percentage (0-100) of successfully delivered messages. After you configure the \
         <endpoint>FailureFeedbackRoleArn attribute, then all failed message deliveries generate \
         CloudWatch Logs. \n\n\
        \  The following attribute applies only to {{: \
         https://docs.aws.amazon.com/sns/latest/dg/sns-server-side-encryption.html }server-side \
         encryption}:\n\n\
        \ \n\
         {ul {- [KmsMasterKeyId] \226\128\147 The ID of an Amazon Web Services managed customer \
         master key (CMK) for Amazon SNS or a custom CMK. For more information, see {{: \
         https://docs.aws.amazon.com/sns/latest/dg/sns-server-side-encryption.html#sse-key-terms \
         }Key Terms}. For more examples, see {{: \
         https://docs.aws.amazon.com/kms/latest/APIReference/API_DescribeKey.html#API_DescribeKey_RequestParameters \
         }KeyId} in the {i Key Management Service API Reference}.}}\n\
        \ The following attributes apply only to {{: \
         https://docs.aws.amazon.com/sns/latest/dg/sns-fifo-topics.html }FIFO topics}:\n\n\
        \ \n\
         {ul {- [ArchivePolicy] \226\128\147 The policy that sets the retention period for \
         messages stored in the message archive of an Amazon SNS FIFO topic.} {- \
         [ContentBasedDeduplication] \226\128\147 Enables content-based deduplication for FIFO \
         topics.\n\n\
        \ \n\
         {ul {- By default, [ContentBasedDeduplication] is set to [false]. If you create a FIFO \
         topic and this attribute is [false], you must specify a value for the \
         [MessageDeduplicationId] parameter for the {{: \
         https://docs.aws.amazon.com/sns/latest/api/API_Publish.html }Publish} action.} {- When \
         you set [ContentBasedDeduplication] to [true], Amazon SNS uses a SHA-256 hash to generate \
         the [MessageDeduplicationId] using the body of the message (but not the attributes of the \
         message).\n\n\
        \ (Optional) To override the generated value, you can specify a value for the \
         [MessageDeduplicationId] parameter for the [Publish] action.}}}}\n\
        \ \n\
         {ul {- [FifoThroughputScope] \226\128\147 Enables higher throughput for your FIFO topic \
         by adjusting the scope of deduplication. This attribute has two possible values:\n\n\
        \ \n\
         {ul {- {!type-topic} \226\128\147 The scope of message deduplication is across the entire \
         topic. This is the default value and maintains existing behavior, with a maximum \
         throughput of 3000 messages per second or 20MB per second, whichever comes first.} {- \
         [MessageGroup] \226\128\147 The scope of deduplication is within each individual message \
         group, which enables higher throughput per topic subject to regional quotas. For more \
         information on quotas or to request an increase, see {{: \
         https://docs.aws.amazon.com/general/latest/gr/sns.html }Amazon SNS service quotas} in the \
         Amazon Web Services General Reference.}}}}"]
  name : topic_name;
      [@ocaml.doc
        "The name of the topic you want to create.\n\n\
        \ Constraints: Topic names must be made up of only uppercase and lowercase ASCII letters, \
         numbers, underscores, and hyphens, and must be between 1 and 256 characters long.\n\n\
        \ For a FIFO (first-in-first-out) topic, the name must end with the [.fifo] suffix."]
}
[@@ocaml.doc "Input for CreateTopic action."]

type nonrec create_sms_sandbox_phone_number_result = unit [@@ocaml.doc ""]

type nonrec create_sms_sandbox_phone_number_input = {
  language_code : language_code_string option;
      [@ocaml.doc "The language to use for sending the OTP. The default value is [en-US]."]
  phone_number : phone_number_string;
      [@ocaml.doc
        "The destination phone number to verify. On verification, Amazon SNS adds this phone \
         number to the list of verified phone numbers that you can send SMS messages to."]
}
[@@ocaml.doc ""]

type nonrec create_platform_endpoint_input = {
  attributes : map_string_to_string option;
      [@ocaml.doc
        "For a list of attributes, see {{: \
         https://docs.aws.amazon.com/sns/latest/api/API_SetEndpointAttributes.html } \
         [SetEndpointAttributes] }."]
  custom_user_data : string_ option;
      [@ocaml.doc
        "Arbitrary user data to associate with the endpoint. Amazon SNS does not use this data. \
         The data must be in UTF-8 format and less than 2KB."]
  token : string_;
      [@ocaml.doc
        "Unique identifier created by the notification service for an app on a device. The \
         specific name for Token will vary, depending on which notification service is being used. \
         For example, when using APNS as the notification service, you need the device token. \
         Alternatively, when using GCM (Firebase Cloud Messaging) or ADM, the device token \
         equivalent is called the registration ID."]
  platform_application_arn : string_;
      [@ocaml.doc
        "{!type-create_platform_endpoint_input.platform_application_arn} returned from \
         CreatePlatformApplication is used to create a an endpoint."]
}
[@@ocaml.doc "Input for CreatePlatformEndpoint action."]

type nonrec create_endpoint_response = {
  endpoint_arn : string_ option; [@ocaml.doc "EndpointArn returned from CreateEndpoint action."]
}
[@@ocaml.doc "Response from CreateEndpoint action."]

type nonrec create_platform_application_response = {
  platform_application_arn : string_ option;
      [@ocaml.doc
        "{!type-create_platform_application_response.platform_application_arn} is returned."]
}
[@@ocaml.doc "Response from CreatePlatformApplication action."]

type nonrec create_platform_application_input = {
  attributes : map_string_to_string;
      [@ocaml.doc
        "For a list of attributes, see {{: \
         https://docs.aws.amazon.com/sns/latest/api/API_SetPlatformApplicationAttributes.html } \
         [SetPlatformApplicationAttributes] }."]
  platform : string_;
      [@ocaml.doc
        "The following platforms are supported: ADM (Amazon Device Messaging), APNS (Apple Push \
         Notification Service), APNS_SANDBOX, and GCM (Firebase Cloud Messaging)."]
  name : string_;
      [@ocaml.doc
        "Application names must be made up of only uppercase and lowercase ASCII letters, numbers, \
         underscores, hyphens, and periods, and must be between 1 and 256 characters long."]
}
[@@ocaml.doc "Input for CreatePlatformApplication action."]

type nonrec confirm_subscription_response = {
  subscription_arn : subscription_ar_n option; [@ocaml.doc "The ARN of the created subscription."]
}
[@@ocaml.doc "Response for ConfirmSubscriptions action."]

type nonrec confirm_subscription_input = {
  authenticate_on_unsubscribe : authenticate_on_unsubscribe option;
      [@ocaml.doc
        "Disallows unauthenticated unsubscribes of the subscription. If the value of this \
         parameter is [true] and the request has an Amazon Web Services signature, then only the \
         topic owner and the subscription owner can unsubscribe the endpoint. The unsubscribe \
         action requires Amazon Web Services authentication."]
  token : token; [@ocaml.doc "Short-lived token sent to an endpoint during the [Subscribe] action."]
  topic_arn : topic_ar_n;
      [@ocaml.doc "The ARN of the topic for which you wish to confirm a subscription."]
}
[@@ocaml.doc "Input for ConfirmSubscription action."]

type nonrec check_if_phone_number_is_opted_out_response = {
  is_opted_out : boolean_ option;
      [@ocaml.doc
        "Indicates whether the phone number is opted out:\n\n\
        \ \n\
         {ul {- [true] \226\128\147 The phone number is opted out, meaning you cannot publish SMS \
         messages to it.} {- [false] \226\128\147 The phone number is opted in, meaning you can \
         publish SMS messages to it.}}"]
}
[@@ocaml.doc "The response from the [CheckIfPhoneNumberIsOptedOut] action."]

type nonrec check_if_phone_number_is_opted_out_input = {
  phone_number : phone_number;
      [@ocaml.doc "The phone number for which you want to check the opt out status."]
}
[@@ocaml.doc "The input for the [CheckIfPhoneNumberIsOptedOut] action."]

type nonrec actions_list = action list [@@ocaml.doc ""]

type nonrec add_permission_input = {
  action_name : actions_list;
      [@ocaml.doc
        "The action you want to allow for the specified principal(s).\n\n\
        \ Valid values: Any Amazon SNS action name, for example [Publish]."]
  aws_account_id : delegates_list;
      [@ocaml.doc
        "The Amazon Web Services account IDs of the users (principals) who will be given access to \
         the specified actions. The users must have Amazon Web Services account, but do not need \
         to be signed up for this service."]
  label : label; [@ocaml.doc "A unique identifier for the new policy statement."]
  topic_arn : topic_ar_n;
      [@ocaml.doc "The ARN of the topic whose access control policy you wish to modify."]
}
[@@ocaml.doc ""]
