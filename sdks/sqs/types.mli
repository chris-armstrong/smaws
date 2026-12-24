type nonrec string_ = string [@@ocaml.doc ""]

type nonrec tag_key = string [@@ocaml.doc ""]

type nonrec tag_key_list = tag_key list [@@ocaml.doc ""]

type nonrec untag_queue_request = {
  tag_keys : tag_key_list; [@ocaml.doc "The list of tags to be removed from the specified queue."]
  queue_url : string_; [@ocaml.doc "The URL of the queue."]
}
[@@ocaml.doc ""]

type nonrec exception_message = string [@@ocaml.doc ""]

type nonrec unsupported_operation = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "Error code 400. Unsupported operation."]

type nonrec request_throttled = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "The request was denied due to request throttling.\n\n\
  \ \n\
   {ul {- Exceeds the permitted request rate for the queue or for the recipient of the request.} \
   {- Ensure that the request rate is within the Amazon SQS limits for sending messages. For more \
   information, see {{: \
   https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-quotas.html#quotas-requests \
   }Amazon SQS quotas} in the {i Amazon SQS Developer Guide}.}}"]

type nonrec queue_does_not_exist = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "Ensure that the [QueueUrl] is correct and that the queue has not been deleted."]

type nonrec invalid_security = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The request was not made over HTTPS or did not use SigV4 for signing."]

type nonrec invalid_address = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The specified ID is invalid."]

type nonrec too_many_entries_in_batch_request = {
  message : exception_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The batch request contains more entries than permissible. For Amazon SQS, the maximum number of \
   entries you can include in a single {{: \
   https://docs.aws.amazon.com/AWSSimpleQueueService/latest/APIReference/API_SendMessageBatch.html \
   }SendMessageBatch}, {{: \
   https://docs.aws.amazon.com/AWSSimpleQueueService/latest/APIReference/API_DeleteMessageBatch.html \
   }DeleteMessageBatch}, or {{: \
   https://docs.aws.amazon.com/AWSSimpleQueueService/latest/APIReference/API_ChangeMessageVisibilityBatch.html \
   }ChangeMessageVisibilityBatch} request is 10."]

type nonrec token = string [@@ocaml.doc ""]

type nonrec tag_value = string [@@ocaml.doc ""]

type nonrec tag_map = (tag_key * tag_value) list [@@ocaml.doc ""]

type nonrec tag_queue_request = {
  tags : tag_map; [@ocaml.doc "The list of tags to be added to the specified queue."]
  queue_url : string_; [@ocaml.doc "The URL of the queue."]
}
[@@ocaml.doc ""]

type nonrec string_list = string_ list [@@ocaml.doc ""]

type nonrec start_message_move_task_result = {
  task_handle : string_ option;
      [@ocaml.doc
        "An identifier associated with a message movement task. You can use this identifier to \
         cancel a specified message movement task using the [CancelMessageMoveTask] action."]
}
[@@ocaml.doc ""]

type nonrec nullable_integer = int [@@ocaml.doc ""]

type nonrec start_message_move_task_request = {
  max_number_of_messages_per_second : nullable_integer option;
      [@ocaml.doc
        "The number of messages to be moved per second (the message movement rate). You can use \
         this field to define a fixed message movement rate. The maximum value for messages per \
         second is 500. If this field is left blank, the system will optimize the rate based on \
         the queue message backlog size, which may vary throughout the duration of the message \
         movement task."]
  destination_arn : string_ option;
      [@ocaml.doc
        "The ARN of the queue that receives the moved messages. You can use this field to specify \
         the destination queue where you would like to redrive messages. If this field is left \
         blank, the messages will be redriven back to their respective original source queues."]
  source_arn : string_;
      [@ocaml.doc
        "The ARN of the queue that contains the messages to be moved to another queue. Currently, \
         only ARNs of dead-letter queues (DLQs) whose sources are other Amazon SQS queues are \
         accepted. DLQs whose sources are non-SQS queues, such as Lambda or Amazon SNS topics, are \
         not currently supported."]
}
[@@ocaml.doc ""]

type nonrec resource_not_found_exception = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "One or more specified resources don't exist."]

type nonrec queue_attribute_name =
  | SqsManagedSseEnabled [@ocaml.doc ""]
  | RedriveAllowPolicy [@ocaml.doc ""]
  | FifoThroughputLimit [@ocaml.doc ""]
  | DeduplicationScope [@ocaml.doc ""]
  | KmsDataKeyReusePeriodSeconds [@ocaml.doc ""]
  | KmsMasterKeyId [@ocaml.doc ""]
  | ContentBasedDeduplication [@ocaml.doc ""]
  | FifoQueue [@ocaml.doc ""]
  | RedrivePolicy [@ocaml.doc ""]
  | ReceiveMessageWaitTimeSeconds [@ocaml.doc ""]
  | DelaySeconds [@ocaml.doc ""]
  | ApproximateNumberOfMessagesDelayed [@ocaml.doc ""]
  | QueueArn [@ocaml.doc ""]
  | LastModifiedTimestamp [@ocaml.doc ""]
  | CreatedTimestamp [@ocaml.doc ""]
  | ApproximateNumberOfMessagesNotVisible [@ocaml.doc ""]
  | ApproximateNumberOfMessages [@ocaml.doc ""]
  | MessageRetentionPeriod [@ocaml.doc ""]
  | MaximumMessageSize [@ocaml.doc ""]
  | VisibilityTimeout [@ocaml.doc ""]
  | Policy [@ocaml.doc ""]
  | All [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec queue_attribute_map = (queue_attribute_name * string_) list [@@ocaml.doc ""]

type nonrec set_queue_attributes_request = {
  attributes : queue_attribute_map;
      [@ocaml.doc
        "A map of attributes to set.\n\n\
        \ The following lists the names, descriptions, and values of the special request \
         parameters that the [SetQueueAttributes] action uses:\n\n\
        \ \n\
         {ul {- [DelaySeconds] \226\128\147 The length of time, in seconds, for which the delivery \
         of all messages in the queue is delayed. Valid values: An integer from 0 to 900 (15 \
         minutes). Default: 0.} {- [MaximumMessageSize] \226\128\147 The limit of how many bytes a \
         message can contain before Amazon SQS rejects it. Valid values: An integer from 1,024 \
         bytes (1 KiB) up to 1,048,576 bytes (1 MiB). Default: 1,048,576 bytes (1 MiB).} {- \
         [MessageRetentionPeriod] \226\128\147 The length of time, in seconds, for which Amazon \
         SQS retains a message. Valid values: An integer representing seconds, from 60 (1 minute) \
         to 1,209,600 (14 days). Default: 345,600 (4 days). When you change a queue's attributes, \
         the change can take up to 60 seconds for most of the attributes to propagate throughout \
         the Amazon SQS system. Changes made to the [MessageRetentionPeriod] attribute can take up \
         to 15 minutes and will impact existing messages in the queue potentially causing them to \
         be expired and deleted if the [MessageRetentionPeriod] is reduced below the age of \
         existing messages.} {- [Policy] \226\128\147 The queue's policy. A valid Amazon Web \
         Services policy. For more information about policy structure, see {{: \
         https://docs.aws.amazon.com/IAM/latest/UserGuide/PoliciesOverview.html }Overview of \
         Amazon Web Services IAM Policies} in the {i Identity and Access Management User Guide}.} \
         {- [ReceiveMessageWaitTimeSeconds] \226\128\147 The length of time, in seconds, for which \
         a [ ReceiveMessage ] action waits for a message to arrive. Valid values: An integer from \
         0 to 20 (seconds). Default: 0.} {- [VisibilityTimeout] \226\128\147 The visibility \
         timeout for the queue, in seconds. Valid values: An integer from 0 to 43,200 (12 hours). \
         Default: 30. For more information about the visibility timeout, see {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-visibility-timeout.html \
         }Visibility Timeout} in the {i Amazon SQS Developer Guide}.}}\n\
        \ The following attributes apply only to {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-dead-letter-queues.html \
         }dead-letter queues:} \n\n\
        \ \n\
         {ul {- [RedrivePolicy] \226\128\147 The string that includes the parameters for the \
         dead-letter queue functionality of the source queue as a JSON object. The parameters are \
         as follows:\n\n\
        \ \n\
         {ul {- [deadLetterTargetArn] \226\128\147 The Amazon Resource Name (ARN) of the \
         dead-letter queue to which Amazon SQS moves messages after the value of [maxReceiveCount] \
         is exceeded.} {- [maxReceiveCount] \226\128\147 The number of times a message is \
         delivered to the source queue before being moved to the dead-letter queue. Default: 10. \
         When the [ReceiveCount] for a message exceeds the [maxReceiveCount] for a queue, Amazon \
         SQS moves the message to the dead-letter-queue.}}} {- [RedriveAllowPolicy] \226\128\147 \
         The string that includes the parameters for the permissions for the dead-letter queue \
         redrive permission and which source queues can specify dead-letter queues as a JSON \
         object. The parameters are as follows:\n\n\
        \ \n\
         {ul {- [redrivePermission] \226\128\147 The permission type that defines which source \
         queues can specify the current queue as the dead-letter queue. Valid values are:\n\n\
        \ \n\
         {ul {- [allowAll] \226\128\147 (Default) Any source queues in this Amazon Web Services \
         account in the same Region can specify this queue as the dead-letter queue.} {- [denyAll] \
         \226\128\147 No source queues can specify this queue as the dead-letter queue.} {- \
         [byQueue] \226\128\147 Only queues specified by the [sourceQueueArns] parameter can \
         specify this queue as the dead-letter queue.}}} {- [sourceQueueArns] \226\128\147 The \
         Amazon Resource Names (ARN)s of the source queues that can specify this queue as the \
         dead-letter queue and redrive messages. You can specify this parameter only when the \
         [redrivePermission] parameter is set to [byQueue]. You can specify up to 10 source queue \
         ARNs. To allow more than 10 source queues to specify dead-letter queues, set the \
         [redrivePermission] parameter to [allowAll].}}}}\n\
        \  The dead-letter queue of a FIFO queue must also be a FIFO queue. Similarly, the \
         dead-letter queue of a standard queue must also be a standard queue.\n\n\
        \  The following attributes apply only to {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-server-side-encryption.html \
         }server-side-encryption}:\n\n\
        \ \n\
         {ul {- [KmsMasterKeyId] \226\128\147 The ID of an Amazon Web Services managed customer \
         master key (CMK) for Amazon SQS or a custom CMK. For more information, see {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-server-side-encryption.html#sqs-sse-key-terms \
         }Key Terms}. While the alias of the AWS-managed CMK for Amazon SQS is always \
         [alias/aws/sqs], the alias of a custom CMK can, for example, be [alias/MyAlias ]. For \
         more examples, see {{: \
         https://docs.aws.amazon.com/kms/latest/APIReference/API_DescribeKey.html#API_DescribeKey_RequestParameters \
         }KeyId} in the {i Key Management Service API Reference}.} {- \
         [KmsDataKeyReusePeriodSeconds] \226\128\147 The length of time, in seconds, for which \
         Amazon SQS can reuse a {{: \
         https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#data-keys }data key} \
         to encrypt or decrypt messages before calling KMS again. An integer representing seconds, \
         between 60 seconds (1 minute) and 86,400 seconds (24 hours). Default: 300 (5 minutes). A \
         shorter time period provides better security but results in more calls to KMS which might \
         incur charges after Free Tier. For more information, see {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-server-side-encryption.html#sqs-how-does-the-data-key-reuse-period-work \
         }How Does the Data Key Reuse Period Work?}.} {- [SqsManagedSseEnabled] \226\128\147 \
         Enables server-side queue encryption using SQS owned encryption keys. Only one \
         server-side encryption option is supported per queue (for example, {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-configure-sse-existing-queue.html \
         }SSE-KMS} or {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-configure-sqs-sse-queue.html \
         }SSE-SQS}).}}\n\
        \ The following attribute applies only to {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/FIFO-queues.html \
         }FIFO (first-in-first-out) queues}:\n\n\
        \ \n\
         {ul {- [ContentBasedDeduplication] \226\128\147 Enables content-based deduplication. For \
         more information, see {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/FIFO-queues-exactly-once-processing.html \
         }Exactly-once processing} in the {i Amazon SQS Developer Guide}. Note the following: \n\n\
        \ \n\
         {ul {- Every message must have a unique [MessageDeduplicationId].\n\n\
        \ \n\
         {ul {- You may provide a [MessageDeduplicationId] explicitly.} {- If you aren't able to \
         provide a [MessageDeduplicationId] and you enable [ContentBasedDeduplication] for your \
         queue, Amazon SQS uses a SHA-256 hash to generate the [MessageDeduplicationId] using the \
         body of the message (but not the attributes of the message).} {- If you don't provide a \
         [MessageDeduplicationId] and the queue doesn't have [ContentBasedDeduplication] set, the \
         action fails with an error.} {- If the queue has [ContentBasedDeduplication] set, your \
         [MessageDeduplicationId] overrides the generated one.}}} {- When \
         [ContentBasedDeduplication] is in effect, messages with identical content sent within the \
         deduplication interval are treated as duplicates and only one copy of the message is \
         delivered.} {- If you send one message with [ContentBasedDeduplication] enabled and then \
         another message with a [MessageDeduplicationId] that is the same as the one generated for \
         the first [MessageDeduplicationId], the two messages are treated as duplicates and only \
         one copy of the message is delivered.}}}}\n\
        \ The following attributes apply only to {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/high-throughput-fifo.html \
         }high throughput for FIFO queues}:\n\n\
        \ \n\
         {ul {- [DeduplicationScope] \226\128\147 Specifies whether message deduplication occurs \
         at the message group or queue level. Valid values are [messageGroup] and [queue].} {- \
         [FifoThroughputLimit] \226\128\147 Specifies whether the FIFO queue throughput quota \
         applies to the entire queue or per message group. Valid values are [perQueue] and \
         [perMessageGroupId]. The [perMessageGroupId] value is allowed only when the value for \
         [DeduplicationScope] is [messageGroup].}}\n\
        \ To enable high throughput for FIFO queues, do the following:\n\n\
        \ \n\
         {ul {- Set [DeduplicationScope] to [messageGroup].} {- Set [FifoThroughputLimit] to \
         [perMessageGroupId].}}\n\
        \ If you set these attributes to anything other than the values shown for enabling high \
         throughput, normal throughput is in effect and deduplication occurs as specified.\n\n\
        \ For information on throughput quotas, see {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/quotas-messages.html \
         }Quotas related to messages} in the {i Amazon SQS Developer Guide}."]
  queue_url : string_;
      [@ocaml.doc
        "The URL of the Amazon SQS queue whose attributes are set.\n\n\
        \ Queue URLs and names are case-sensitive."]
}
[@@ocaml.doc ""]

type nonrec over_limit = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "The specified action violates a limit. For example, [ReceiveMessage] returns this error if the \
   maximum number of in flight messages is reached and [AddPermission] returns this error if the \
   maximum number of permissions for the queue is reached."]

type nonrec invalid_attribute_value = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "A queue attribute value is invalid."]

type nonrec invalid_attribute_name = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The specified attribute doesn't exist."]

type nonrec send_message_result = {
  sequence_number : string_ option;
      [@ocaml.doc
        "This parameter applies only to FIFO (first-in-first-out) queues.\n\n\
        \ The large, non-consecutive number that Amazon SQS assigns to each message.\n\n\
        \ The length of {!type-send_message_result.sequence_number} is 128 bits. \
         {!type-send_message_result.sequence_number} continues to increase for a particular \
         [MessageGroupId]."]
  message_id : string_ option;
      [@ocaml.doc
        "An attribute containing the {!type-send_message_result.message_id} of the message sent to \
         the queue. For more information, see {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-queue-message-identifiers.html \
         }Queue and Message Identifiers} in the {i Amazon SQS Developer Guide}."]
  md5_of_message_system_attributes : string_ option;
      [@ocaml.doc
        "An MD5 digest of the non-URL-encoded message system attribute string. You can use this \
         attribute to verify that Amazon SQS received the message correctly. Amazon SQS \
         URL-decodes the message before creating the MD5 digest."]
  md5_of_message_attributes : string_ option;
      [@ocaml.doc
        "An MD5 digest of the non-URL-encoded message attribute string. You can use this attribute \
         to verify that Amazon SQS received the message correctly. Amazon SQS URL-decodes the \
         message before creating the MD5 digest. For information about MD5, see {{: \
         https://www.ietf.org/rfc/rfc1321.txt }RFC1321}."]
  md5_of_message_body : string_ option;
      [@ocaml.doc
        "An MD5 digest of the non-URL-encoded message body string. You can use this attribute to \
         verify that Amazon SQS received the message correctly. Amazon SQS URL-decodes the message \
         before creating the MD5 digest. For information about MD5, see {{: \
         https://www.ietf.org/rfc/rfc1321.txt }RFC1321}."]
}
[@@ocaml.doc
  "The {!type-send_message_result.md5_of_message_body} and {!type-send_message_result.message_id} \
   elements."]

type nonrec binary = bytes [@@ocaml.doc ""]

type nonrec binary_list = binary list [@@ocaml.doc ""]

type nonrec message_attribute_value = {
  data_type : string_;
      [@ocaml.doc
        "Amazon SQS supports the following logical data types: {!type-string_}, [Number], and \
         {!type-binary}. For the [Number] data type, you must use \
         {!type-message_attribute_value.string_value}.\n\n\
        \ You can also append custom labels. For more information, see {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-message-metadata.html#sqs-message-attributes \
         }Amazon SQS Message Attributes} in the {i Amazon SQS Developer Guide}."]
  binary_list_values : binary_list option; [@ocaml.doc "Not implemented. Reserved for future use."]
  string_list_values : string_list option; [@ocaml.doc "Not implemented. Reserved for future use."]
  binary_value : binary option;
      [@ocaml.doc
        "Binary type attributes can store any binary data, such as compressed data, encrypted \
         data, or images."]
  string_value : string_ option;
      [@ocaml.doc
        "Strings are Unicode with UTF-8 binary encoding. For a list of code values, see {{: \
         http://en.wikipedia.org/wiki/ASCII#ASCII_printable_characters }ASCII Printable \
         Characters}."]
}
[@@ocaml.doc
  "The user-specified message attribute value. For string data types, the [Value] attribute has \
   the same restrictions on the content as the message body. For more information, see [ \
   SendMessage.] \n\n\
  \  [Name], [type], [value] and the message body must not be empty or null. All parts of the \
   message attribute, including [Name], [Type], and [Value], are part of the message size \
   restriction (1 MiB or 1,048,576 bytes)."]

type nonrec message_body_attribute_map = (string_ * message_attribute_value) list [@@ocaml.doc ""]

type nonrec message_system_attribute_value = {
  data_type : string_;
      [@ocaml.doc
        "Amazon SQS supports the following logical data types: {!type-string_}, [Number], and \
         {!type-binary}. For the [Number] data type, you must use \
         {!type-message_system_attribute_value.string_value}.\n\n\
        \ You can also append custom labels. For more information, see {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-message-metadata.html#sqs-message-attributes \
         }Amazon SQS Message Attributes} in the {i Amazon SQS Developer Guide}."]
  binary_list_values : binary_list option; [@ocaml.doc "Not implemented. Reserved for future use."]
  string_list_values : string_list option; [@ocaml.doc "Not implemented. Reserved for future use."]
  binary_value : binary option;
      [@ocaml.doc
        "Binary type attributes can store any binary data, such as compressed data, encrypted \
         data, or images."]
  string_value : string_ option;
      [@ocaml.doc
        "Strings are Unicode with UTF-8 binary encoding. For a list of code values, see {{: \
         http://en.wikipedia.org/wiki/ASCII#ASCII_printable_characters }ASCII Printable \
         Characters}."]
}
[@@ocaml.doc
  "The user-specified message system attribute value. For string data types, the [Value] attribute \
   has the same restrictions on the content as the message body. For more information, see [ \
   SendMessage.] \n\n\
  \  [Name], [type], [value] and the message body must not be empty or null."]

type nonrec message_system_attribute_name_for_sends = AWSTraceHeader [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec message_body_system_attribute_map =
  (message_system_attribute_name_for_sends * message_system_attribute_value) list
[@@ocaml.doc ""]

type nonrec send_message_request = {
  message_group_id : string_ option;
      [@ocaml.doc
        "{!type-send_message_request.message_group_id} is an attribute used in Amazon SQS FIFO \
         (First-In-First-Out) and standard queues. In FIFO queues, \
         {!type-send_message_request.message_group_id} organizes messages into distinct groups. \
         Messages within the same message group are always processed one at a time, in strict \
         order, ensuring that no two messages from the same group are processed simultaneously. In \
         standard queues, using {!type-send_message_request.message_group_id} enables fair queues. \
         It is used to identify the tenant a message belongs to, helping maintain consistent \
         message dwell time across all tenants during noisy neighbor events. Unlike FIFO queues, \
         messages with the same {!type-send_message_request.message_group_id} can be processed in \
         parallel, maintaining the high throughput of standard queues.\n\n\
        \ \n\
         {ul {- {b FIFO queues:} {!type-send_message_request.message_group_id} acts as the tag \
         that specifies that a message belongs to a specific message group. Messages that belong \
         to the same message group are processed in a FIFO manner (however, messages in different \
         message groups might be processed out of order). To interleave multiple ordered streams \
         within a single queue, use {!type-send_message_request.message_group_id} values (for \
         example, session data for multiple users). In this scenario, multiple consumers can \
         process the queue, but the session data of each user is processed in a FIFO fashion.\n\n\
        \ If you do not provide a {!type-send_message_request.message_group_id} when sending a \
         message to a FIFO queue, the action fails.\n\n\
        \  [ReceiveMessage] might return messages with multiple \
         {!type-send_message_request.message_group_id} values. For each \
         {!type-send_message_request.message_group_id}, the messages are sorted by time sent.} {- \
         {b Standard queues:}Use {!type-send_message_request.message_group_id} in standard queues \
         to enable fair queues. The {!type-send_message_request.message_group_id} identifies the \
         tenant a message belongs to. A tenant can be any entity that shares a queue with others, \
         such as your customer, a client application, or a request type. When one tenant sends a \
         disproportionately large volume of messages or has messages that require longer \
         processing time, fair queues ensure other tenants' messages maintain low dwell time. This \
         preserves quality of service for all tenants while maintaining the scalability and \
         throughput of standard queues. We recommend that you include a \
         {!type-send_message_request.message_group_id} in all messages when using fair queues.}}\n\
        \ The length of {!type-send_message_request.message_group_id} is 128 characters. Valid \
         values: alphanumeric characters and punctuation \
         [(!\"#$%&'()*+,-./:;<=>?@\\[\\\\]^_`{|}~)].\n\n\
        \ For best practices of using {!type-send_message_request.message_group_id}, see {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/using-messagegroupid-property.html \
         }Using the MessageGroupId Property} in the {i Amazon SQS Developer Guide}."]
  message_deduplication_id : string_ option;
      [@ocaml.doc
        "This parameter applies only to FIFO (first-in-first-out) queues.\n\n\
        \ The token used for deduplication of sent messages. If a message with a particular \
         {!type-send_message_request.message_deduplication_id} is sent successfully, any messages \
         sent with the same {!type-send_message_request.message_deduplication_id} are accepted \
         successfully but aren't delivered during the 5-minute deduplication interval. For more \
         information, see {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/FIFO-queues-exactly-once-processing.html \
         } Exactly-once processing} in the {i Amazon SQS Developer Guide}.\n\n\
        \ \n\
         {ul {- Every message must have a unique \
         {!type-send_message_request.message_deduplication_id},\n\n\
        \ \n\
         {ul {- You may provide a {!type-send_message_request.message_deduplication_id} \
         explicitly.} {- If you aren't able to provide a \
         {!type-send_message_request.message_deduplication_id} and you enable \
         [ContentBasedDeduplication] for your queue, Amazon SQS uses a SHA-256 hash to generate \
         the {!type-send_message_request.message_deduplication_id} using the body of the message \
         (but not the attributes of the message).} {- If you don't provide a \
         {!type-send_message_request.message_deduplication_id} and the queue doesn't have \
         [ContentBasedDeduplication] set, the action fails with an error.} {- If the queue has \
         [ContentBasedDeduplication] set, your \
         {!type-send_message_request.message_deduplication_id} overrides the generated one.}}} {- \
         When [ContentBasedDeduplication] is in effect, messages with identical content sent \
         within the deduplication interval are treated as duplicates and only one copy of the \
         message is delivered.} {- If you send one message with [ContentBasedDeduplication] \
         enabled and then another message with a \
         {!type-send_message_request.message_deduplication_id} that is the same as the one \
         generated for the first {!type-send_message_request.message_deduplication_id}, the two \
         messages are treated as duplicates and only one copy of the message is delivered.}}\n\
        \  The {!type-send_message_request.message_deduplication_id} is available to the consumer \
         of the message (this can be useful for troubleshooting delivery issues).\n\n\
        \ If a message is sent successfully but the acknowledgement is lost and the message is \
         resent with the same {!type-send_message_request.message_deduplication_id} after the \
         deduplication interval, Amazon SQS can't detect duplicate messages.\n\n\
        \ Amazon SQS continues to keep track of the message deduplication ID even after the \
         message is received and deleted.\n\n\
        \  The maximum length of {!type-send_message_request.message_deduplication_id} is 128 \
         characters. {!type-send_message_request.message_deduplication_id} can contain \
         alphanumeric characters ([a-z], [A-Z], [0-9]) and punctuation \
         ([!\"#$%&'()*+,-./:;<=>?@\\[\\\\]^_`{|}~]).\n\n\
        \ For best practices of using {!type-send_message_request.message_deduplication_id}, see \
         {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/using-messagededuplicationid-property.html \
         }Using the MessageDeduplicationId Property} in the {i Amazon SQS Developer Guide}."]
  message_system_attributes : message_body_system_attribute_map option;
      [@ocaml.doc
        "The message system attribute to send. Each message system attribute consists of a [Name], \
         [Type], and [Value].\n\n\
        \  \n\
         {ul {- Currently, the only supported message system attribute is [AWSTraceHeader]. Its \
         type must be {!type-string_} and its value must be a correctly formatted X-Ray trace \
         header string.} {- The size of a message system attribute doesn't count towards the total \
         size of a message.}}"]
  message_attributes : message_body_attribute_map option;
      [@ocaml.doc
        "Each message attribute consists of a [Name], [Type], and [Value]. For more information, \
         see {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-message-metadata.html#sqs-message-attributes \
         }Amazon SQS message attributes} in the {i Amazon SQS Developer Guide}."]
  delay_seconds : nullable_integer option;
      [@ocaml.doc
        "The length of time, in seconds, for which to delay a specific message. Valid values: 0 to \
         900. Maximum: 15 minutes. Messages with a positive \
         {!type-send_message_request.delay_seconds} value become available for processing after \
         the delay period is finished. If you don't specify a value, the default value for the \
         queue applies. \n\n\
        \  When you set [FifoQueue], you can't set {!type-send_message_request.delay_seconds} per \
         message. You can set this parameter only on a queue level."]
  message_body : string_;
      [@ocaml.doc
        "The message to send. The minimum size is one character. The maximum size is 1 MiB or \
         1,048,576 bytes\n\n\
        \  A message can include only XML, JSON, and unformatted text. The following Unicode \
         characters are allowed. For more information, see the {{: \
         http://www.w3.org/TR/REC-xml/#charsets }W3C specification for characters}.\n\n\
        \  [#x9] | [#xA] | [#xD] | [#x20] to [#xD7FF] | [#xE000] to [#xFFFD] | [#x10000] to \
         [#x10FFFF] \n\n\
        \ If a message contains characters outside the allowed set, Amazon SQS rejects the message \
         and returns an InvalidMessageContents error. Ensure that your message body includes only \
         valid characters to avoid this exception."]
  queue_url : string_;
      [@ocaml.doc
        "The URL of the Amazon SQS queue to which a message is sent.\n\n\
        \ Queue URLs and names are case-sensitive."]
}
[@@ocaml.doc ""]

type nonrec send_message_batch_result_entry = {
  sequence_number : string_ option;
      [@ocaml.doc
        "This parameter applies only to FIFO (first-in-first-out) queues.\n\n\
        \ The large, non-consecutive number that Amazon SQS assigns to each message.\n\n\
        \ The length of {!type-send_message_batch_result_entry.sequence_number} is 128 bits. As \
         {!type-send_message_batch_result_entry.sequence_number} continues to increase for a \
         particular [MessageGroupId]."]
  md5_of_message_system_attributes : string_ option;
      [@ocaml.doc
        "An MD5 digest of the non-URL-encoded message system attribute string. You can use this \
         attribute to verify that Amazon SQS received the message correctly. Amazon SQS \
         URL-decodes the message before creating the MD5 digest. For information about MD5, see \
         {{: https://www.ietf.org/rfc/rfc1321.txt }RFC1321}."]
  md5_of_message_attributes : string_ option;
      [@ocaml.doc
        "An MD5 digest of the non-URL-encoded message attribute string. You can use this attribute \
         to verify that Amazon SQS received the message correctly. Amazon SQS URL-decodes the \
         message before creating the MD5 digest. For information about MD5, see {{: \
         https://www.ietf.org/rfc/rfc1321.txt }RFC1321}."]
  md5_of_message_body : string_;
      [@ocaml.doc
        "An MD5 digest of the non-URL-encoded message body string. You can use this attribute to \
         verify that Amazon SQS received the message correctly. Amazon SQS URL-decodes the message \
         before creating the MD5 digest. For information about MD5, see {{: \
         https://www.ietf.org/rfc/rfc1321.txt }RFC1321}."]
  message_id : string_; [@ocaml.doc "An identifier for the message."]
  id : string_; [@ocaml.doc "An identifier for the message in this batch."]
}
[@@ocaml.doc
  "Encloses a {!type-send_message_batch_result_entry.message_id} for a successfully-enqueued \
   message in a [ SendMessageBatch.]"]

type nonrec send_message_batch_result_entry_list = send_message_batch_result_entry list
[@@ocaml.doc ""]

type nonrec boolean_ = bool [@@ocaml.doc ""]

type nonrec batch_result_error_entry = {
  message : string_ option; [@ocaml.doc "A message explaining why the action failed on this entry."]
  code : string_; [@ocaml.doc "An error code representing why the action failed on this entry."]
  sender_fault : boolean_;
      [@ocaml.doc "Specifies whether the error happened due to the caller of the batch API action."]
  id : string_;
      [@ocaml.doc "The {!type-batch_result_error_entry.id} of an entry in a batch request."]
}
[@@ocaml.doc
  "Gives a detailed description of the result of an action on each entry in the request."]

type nonrec batch_result_error_entry_list = batch_result_error_entry list [@@ocaml.doc ""]

type nonrec send_message_batch_result = {
  failed : batch_result_error_entry_list;
      [@ocaml.doc
        "A list of {!type-batch_result_error_entry} items with error details about each message \
         that can't be enqueued."]
  successful : send_message_batch_result_entry_list;
      [@ocaml.doc "A list of {!type-send_message_batch_result_entry} items."]
}
[@@ocaml.doc
  "For each message in the batch, the response contains a {!type-send_message_batch_result_entry} \
   tag if the message succeeds or a {!type-batch_result_error_entry} tag if the message fails."]

type nonrec send_message_batch_request_entry = {
  message_group_id : string_ option;
      [@ocaml.doc
        "{!type-send_message_batch_request_entry.message_group_id} is an attribute used in Amazon \
         SQS FIFO (First-In-First-Out) and standard queues. In FIFO queues, \
         {!type-send_message_batch_request_entry.message_group_id} organizes messages into \
         distinct groups. Messages within the same message group are always processed one at a \
         time, in strict order, ensuring that no two messages from the same group are processed \
         simultaneously. In standard queues, using \
         {!type-send_message_batch_request_entry.message_group_id} enables fair queues. It is used \
         to identify the tenant a message belongs to, helping maintain consistent message dwell \
         time across all tenants during noisy neighbor events. Unlike FIFO queues, messages with \
         the same {!type-send_message_batch_request_entry.message_group_id} can be processed in \
         parallel, maintaining the high throughput of standard queues.\n\n\
        \ \n\
         {ul {- {b FIFO queues:} {!type-send_message_batch_request_entry.message_group_id} acts as \
         the tag that specifies that a message belongs to a specific message group. Messages that \
         belong to the same message group are processed in a FIFO manner (however, messages in \
         different message groups might be processed out of order). To interleave multiple ordered \
         streams within a single queue, use \
         {!type-send_message_batch_request_entry.message_group_id} values (for example, session \
         data for multiple users). In this scenario, multiple consumers can process the queue, but \
         the session data of each user is processed in a FIFO fashion.\n\n\
        \ If you do not provide a {!type-send_message_batch_request_entry.message_group_id} when \
         sending a message to a FIFO queue, the action fails.\n\n\
        \  [ReceiveMessage] might return messages with multiple \
         {!type-send_message_batch_request_entry.message_group_id} values. For each \
         {!type-send_message_batch_request_entry.message_group_id}, the messages are sorted by \
         time sent.} {- {b Standard queues:}Use \
         {!type-send_message_batch_request_entry.message_group_id} in standard queues to enable \
         fair queues. The {!type-send_message_batch_request_entry.message_group_id} identifies the \
         tenant a message belongs to. A tenant can be any entity that shares a queue with others, \
         such as your customer, a client application, or a request type. When one tenant sends a \
         disproportionately large volume of messages or has messages that require longer \
         processing time, fair queues ensure other tenants' messages maintain low dwell time. This \
         preserves quality of service for all tenants while maintaining the scalability and \
         throughput of standard queues. We recommend that you include a \
         {!type-send_message_batch_request_entry.message_group_id} in all messages when using fair \
         queues.}}\n\
        \ The length of {!type-send_message_batch_request_entry.message_group_id} is 128 \
         characters. Valid values: alphanumeric characters and punctuation \
         [(!\"#$%&'()*+,-./:;<=>?@\\[\\\\]^_`{|}~)].\n\n\
        \ For best practices of using {!type-send_message_batch_request_entry.message_group_id}, \
         see {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/using-messagegroupid-property.html \
         }Using the MessageGroupId Property} in the {i Amazon SQS Developer Guide}."]
  message_deduplication_id : string_ option;
      [@ocaml.doc
        "This parameter applies only to FIFO (first-in-first-out) queues.\n\n\
        \ The token used for deduplication of messages within a 5-minute minimum deduplication \
         interval. If a message with a particular \
         {!type-send_message_batch_request_entry.message_deduplication_id} is sent successfully, \
         subsequent messages with the same \
         {!type-send_message_batch_request_entry.message_deduplication_id} are accepted \
         successfully but aren't delivered. For more information, see {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/FIFO-queues-exactly-once-processing.html \
         } Exactly-once processing} in the {i Amazon SQS Developer Guide}.\n\n\
        \ \n\
         {ul {- Every message must have a unique \
         {!type-send_message_batch_request_entry.message_deduplication_id},\n\n\
        \ \n\
         {ul {- You may provide a \
         {!type-send_message_batch_request_entry.message_deduplication_id} explicitly.} {- If you \
         aren't able to provide a \
         {!type-send_message_batch_request_entry.message_deduplication_id} and you enable \
         [ContentBasedDeduplication] for your queue, Amazon SQS uses a SHA-256 hash to generate \
         the {!type-send_message_batch_request_entry.message_deduplication_id} using the body of \
         the message (but not the attributes of the message).} {- If you don't provide a \
         {!type-send_message_batch_request_entry.message_deduplication_id} and the queue doesn't \
         have [ContentBasedDeduplication] set, the action fails with an error.} {- If the queue \
         has [ContentBasedDeduplication] set, your \
         {!type-send_message_batch_request_entry.message_deduplication_id} overrides the generated \
         one.}}} {- When [ContentBasedDeduplication] is in effect, messages with identical content \
         sent within the deduplication interval are treated as duplicates and only one copy of the \
         message is delivered.} {- If you send one message with [ContentBasedDeduplication] \
         enabled and then another message with a \
         {!type-send_message_batch_request_entry.message_deduplication_id} that is the same as the \
         one generated for the first \
         {!type-send_message_batch_request_entry.message_deduplication_id}, the two messages are \
         treated as duplicates and only one copy of the message is delivered.}}\n\
        \  The {!type-send_message_batch_request_entry.message_deduplication_id} is available to \
         the consumer of the message (this can be useful for troubleshooting delivery issues).\n\n\
        \ If a message is sent successfully but the acknowledgement is lost and the message is \
         resent with the same {!type-send_message_batch_request_entry.message_deduplication_id} \
         after the deduplication interval, Amazon SQS can't detect duplicate messages.\n\n\
        \ Amazon SQS continues to keep track of the message deduplication ID even after the \
         message is received and deleted.\n\n\
        \  The length of {!type-send_message_batch_request_entry.message_deduplication_id} is 128 \
         characters. {!type-send_message_batch_request_entry.message_deduplication_id} can contain \
         alphanumeric characters ([a-z], [A-Z], [0-9]) and punctuation \
         ([!\"#$%&'()*+,-./:;<=>?@\\[\\\\]^_`{|}~]).\n\n\
        \ For best practices of using \
         {!type-send_message_batch_request_entry.message_deduplication_id}, see {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/using-messagededuplicationid-property.html \
         }Using the MessageDeduplicationId Property} in the {i Amazon SQS Developer Guide}."]
  message_system_attributes : message_body_system_attribute_map option;
      [@ocaml.doc
        "The message system attribute to send Each message system attribute consists of a [Name], \
         [Type], and [Value].\n\n\
        \  \n\
         {ul {- Currently, the only supported message system attribute is [AWSTraceHeader]. Its \
         type must be {!type-string_} and its value must be a correctly formatted X-Ray trace \
         header string.} {- The size of a message system attribute doesn't count towards the total \
         size of a message.}}"]
  message_attributes : message_body_attribute_map option;
      [@ocaml.doc
        "Each message attribute consists of a [Name], [Type], and [Value]. For more information, \
         see {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-message-metadata.html#sqs-message-attributes \
         }Amazon SQS message attributes} in the {i Amazon SQS Developer Guide}."]
  delay_seconds : nullable_integer option;
      [@ocaml.doc
        "The length of time, in seconds, for which a specific message is delayed. Valid values: 0 \
         to 900. Maximum: 15 minutes. Messages with a positive \
         {!type-send_message_batch_request_entry.delay_seconds} value become available for \
         processing after the delay period is finished. If you don't specify a value, the default \
         value for the queue is applied. \n\n\
        \  When you set [FifoQueue], you can't set \
         {!type-send_message_batch_request_entry.delay_seconds} per message. You can set this \
         parameter only on a queue level."]
  message_body : string_; [@ocaml.doc "The body of the message."]
  id : string_;
      [@ocaml.doc
        "An identifier for a message in this batch used to communicate the result.\n\n\
        \  The {!type-send_message_batch_request_entry.id}s of a batch request need to be unique \
         within a request.\n\n\
        \ This identifier can have up to 80 characters. The following characters are accepted: \
         alphanumeric characters, hyphens(-), and underscores (_)."]
}
[@@ocaml.doc
  "Contains the details of a single Amazon SQS message along with an \
   {!type-send_message_batch_request_entry.id}."]

type nonrec send_message_batch_request_entry_list = send_message_batch_request_entry list
[@@ocaml.doc ""]

type nonrec send_message_batch_request = {
  entries : send_message_batch_request_entry_list;
      [@ocaml.doc "A list of {!type-send_message_batch_request_entry} items."]
  queue_url : string_;
      [@ocaml.doc
        "The URL of the Amazon SQS queue to which batched messages are sent.\n\n\
        \ Queue URLs and names are case-sensitive."]
}
[@@ocaml.doc ""]

type nonrec kms_throttled = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "Amazon Web Services KMS throttles requests for the following conditions."]

type nonrec kms_opt_in_required = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "The request was rejected because the specified key policy isn't syntactically or semantically \
   correct."]

type nonrec kms_not_found = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "The request was rejected because the specified entity or resource could not be found."]

type nonrec kms_invalid_state = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "The request was rejected because the state of the specified resource is not valid for this \
   request."]

type nonrec kms_invalid_key_usage = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "The request was rejected for one of the following reasons:\n\n\
  \ \n\
   {ul {- The KeyUsage value of the KMS key is incompatible with the API operation.} {- The \
   encryption algorithm or signing algorithm specified for the operation is incompatible with the \
   type of key material in the KMS key (KeySpec).}}"]

type nonrec kms_disabled = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The request was denied due to request throttling."]

type nonrec kms_access_denied = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The caller doesn't have the required KMS access."]

type nonrec invalid_batch_entry_id = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The [Id] of a batch entry in a batch request doesn't abide by the specification."]

type nonrec empty_batch_request = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The batch request doesn't contain any entries."]

type nonrec batch_request_too_long = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The length of all the messages put together is more than the limit."]

type nonrec batch_entry_ids_not_distinct = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "Two or more batch entries in the request have the same [Id]."]

type nonrec invalid_message_contents = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The message contains characters outside the allowed set."]

type nonrec remove_permission_request = {
  label : string_;
      [@ocaml.doc
        "The identification of the permission to remove. This is the label added using the [ \
         AddPermission ] action."]
  queue_url : string_;
      [@ocaml.doc
        "The URL of the Amazon SQS queue from which permissions are removed.\n\n\
        \ Queue URLs and names are case-sensitive."]
}
[@@ocaml.doc ""]

type nonrec message_system_attribute_name =
  | DeadLetterQueueSourceArn [@ocaml.doc ""]
  | AWSTraceHeader [@ocaml.doc ""]
  | MessageGroupId [@ocaml.doc ""]
  | MessageDeduplicationId [@ocaml.doc ""]
  | SequenceNumber [@ocaml.doc ""]
  | ApproximateFirstReceiveTimestamp [@ocaml.doc ""]
  | ApproximateReceiveCount [@ocaml.doc ""]
  | SentTimestamp [@ocaml.doc ""]
  | SenderId [@ocaml.doc ""]
  | All [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec message_system_attribute_map = (message_system_attribute_name * string_) list
[@@ocaml.doc ""]

type nonrec message = {
  message_attributes : message_body_attribute_map option;
      [@ocaml.doc
        "Each message attribute consists of a [Name], [Type], and [Value]. For more information, \
         see {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-message-metadata.html#sqs-message-attributes \
         }Amazon SQS message attributes} in the {i Amazon SQS Developer Guide}."]
  md5_of_message_attributes : string_ option;
      [@ocaml.doc
        "An MD5 digest of the non-URL-encoded message attribute string. You can use this attribute \
         to verify that Amazon SQS received the message correctly. Amazon SQS URL-decodes the \
         message before creating the MD5 digest. For information about MD5, see {{: \
         https://www.ietf.org/rfc/rfc1321.txt }RFC1321}."]
  attributes : message_system_attribute_map option;
      [@ocaml.doc
        "A map of the attributes requested in [ ReceiveMessage ] to their respective values. \
         Supported attributes:\n\n\
        \ \n\
         {ul {- [ApproximateReceiveCount]} {- [ApproximateFirstReceiveTimestamp]} {- \
         [MessageDeduplicationId]} {- [MessageGroupId]} {- [SenderId]} {- [SentTimestamp]} {- \
         [SequenceNumber]}}\n\
        \  [ApproximateFirstReceiveTimestamp] and [SentTimestamp] are each returned as an integer \
         representing the {{: http://en.wikipedia.org/wiki/Unix_time }epoch time} in milliseconds."]
  body : string_ option; [@ocaml.doc "The message's contents (not URL-encoded)."]
  md5_of_body : string_ option;
      [@ocaml.doc "An MD5 digest of the non-URL-encoded message body string."]
  receipt_handle : string_ option;
      [@ocaml.doc
        "An identifier associated with the act of receiving the message. A new receipt handle is \
         returned every time you receive a message. When deleting a message, you provide the last \
         received receipt handle to delete the message."]
  message_id : string_ option;
      [@ocaml.doc
        "A unique identifier for the message. A {!type-message.message_id}is considered unique \
         across all Amazon Web Services accounts for an extended period of time."]
}
[@@ocaml.doc "An Amazon SQS message."]

type nonrec message_list = message list [@@ocaml.doc ""]

type nonrec receive_message_result = {
  messages : message_list option; [@ocaml.doc "A list of messages."]
}
[@@ocaml.doc "A list of received messages."]

type nonrec attribute_name_list = queue_attribute_name list [@@ocaml.doc ""]

type nonrec message_system_attribute_list = message_system_attribute_name list [@@ocaml.doc ""]

type nonrec message_attribute_name = string [@@ocaml.doc ""]

type nonrec message_attribute_name_list = message_attribute_name list [@@ocaml.doc ""]

type nonrec receive_message_request = {
  receive_request_attempt_id : string_ option;
      [@ocaml.doc
        "This parameter applies only to FIFO (first-in-first-out) queues.\n\n\
        \ The token used for deduplication of [ReceiveMessage] calls. If a networking issue occurs \
         after a [ReceiveMessage] action, and instead of a response you receive a generic error, \
         it is possible to retry the same action with an identical \
         {!type-receive_message_request.receive_request_attempt_id} to retrieve the same set of \
         messages, even if their visibility timeout has not yet expired.\n\n\
        \ \n\
         {ul {- You can use {!type-receive_message_request.receive_request_attempt_id} only for 5 \
         minutes after a [ReceiveMessage] action.} {- When you set [FifoQueue], a caller of the \
         [ReceiveMessage] action can provide a \
         {!type-receive_message_request.receive_request_attempt_id} explicitly.} {- It is possible \
         to retry the [ReceiveMessage] action with the same \
         {!type-receive_message_request.receive_request_attempt_id} if none of the messages have \
         been modified (deleted or had their visibility changes).} {- During a visibility timeout, \
         subsequent calls with the same {!type-receive_message_request.receive_request_attempt_id} \
         return the same messages and receipt handles. If a retry occurs within the deduplication \
         interval, it resets the visibility timeout. For more information, see {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-visibility-timeout.html \
         }Visibility Timeout} in the {i Amazon SQS Developer Guide}.\n\n\
        \  If a caller of the [ReceiveMessage] action still processes messages when the visibility \
         timeout expires and messages become visible, another worker consuming from the same queue \
         can receive the same messages and therefore process duplicates. Also, if a consumer whose \
         message processing time is longer than the visibility timeout tries to delete the \
         processed messages, the action fails with an error.\n\n\
        \ To mitigate this effect, ensure that your application observes a safe threshold before \
         the visibility timeout expires and extend the visibility timeout as necessary.} {- While \
         messages with a particular [MessageGroupId] are invisible, no more messages belonging to \
         the same [MessageGroupId] are returned until the visibility timeout expires. You can \
         still receive messages with another [MessageGroupId] from your FIFO queue as long as they \
         are visible.} {- If a caller of [ReceiveMessage] can't track the \
         {!type-receive_message_request.receive_request_attempt_id}, no retries work until the \
         original visibility timeout expires. As a result, delays might occur but the messages in \
         the queue remain in a strict order.}}\n\
        \ The maximum length of {!type-receive_message_request.receive_request_attempt_id} is 128 \
         characters. {!type-receive_message_request.receive_request_attempt_id} can contain \
         alphanumeric characters ([a-z], [A-Z], [0-9]) and punctuation \
         ([!\"#$%&'()*+,-./:;<=>?@\\[\\\\]^_`{|}~]).\n\n\
        \ For best practices of using {!type-receive_message_request.receive_request_attempt_id}, \
         see {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/using-receiverequestattemptid-request-parameter.html \
         }Using the ReceiveRequestAttemptId Request Parameter} in the {i Amazon SQS Developer \
         Guide}."]
  wait_time_seconds : nullable_integer option;
      [@ocaml.doc
        "The duration (in seconds) for which the call waits for a message to arrive in the queue \
         before returning. If a message is available, the call returns sooner than \
         {!type-receive_message_request.wait_time_seconds}. If no messages are available and the \
         wait time expires, the call does not return a message list. If you are using the Java \
         SDK, it returns a [ReceiveMessageResponse] object, which has a empty list instead of a \
         Null object.\n\n\
        \  To avoid HTTP errors, ensure that the HTTP response timeout for [ReceiveMessage] \
         requests is longer than the {!type-receive_message_request.wait_time_seconds} parameter. \
         For example, with the Java SDK, you can set HTTP transport settings using the {{: \
         https://sdk.amazonaws.com/java/api/latest/software/amazon/awssdk/http/nio/netty/NettyNioAsyncHttpClient.html \
         } NettyNioAsyncHttpClient} for asynchronous clients, or the {{: \
         https://sdk.amazonaws.com/java/api/latest/software/amazon/awssdk/http/apache/ApacheHttpClient.html \
         } ApacheHttpClient} for synchronous clients."]
  visibility_timeout : nullable_integer option;
      [@ocaml.doc
        "The duration (in seconds) that the received messages are hidden from subsequent retrieve \
         requests after being retrieved by a [ReceiveMessage] request. If not specified, the \
         default visibility timeout for the queue is used, which is 30 seconds.\n\n\
        \ Understanding {!type-receive_message_request.visibility_timeout}:\n\n\
        \ \n\
         {ul {- When a message is received from a queue, it becomes temporarily invisible to other \
         consumers for the duration of the visibility timeout. This prevents multiple consumers \
         from processing the same message simultaneously. If the message is not deleted or its \
         visibility timeout is not extended before the timeout expires, it becomes visible again \
         and can be retrieved by other consumers.} {- Setting an appropriate visibility timeout is \
         crucial. If it's too short, the message might become visible again before processing is \
         complete, leading to duplicate processing. If it's too long, it delays the reprocessing \
         of messages if the initial processing fails.} {- You can adjust the visibility timeout \
         using the [--visibility-timeout] parameter in the [receive-message] command to match the \
         processing time required by your application.} {- A message that isn't deleted or a \
         message whose visibility isn't extended before the visibility timeout expires counts as a \
         failed receive. Depending on the configuration of the queue, the message might be sent to \
         the dead-letter queue.}}\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-visibility-timeout.html \
         }Visibility Timeout} in the {i Amazon SQS Developer Guide}."]
  max_number_of_messages : nullable_integer option;
      [@ocaml.doc
        "The maximum number of messages to return. Amazon SQS never returns more messages than \
         this value (however, fewer messages might be returned). Valid values: 1 to 10. Default: \
         1."]
  message_attribute_names : message_attribute_name_list option;
      [@ocaml.doc
        "The name of the message attribute, where {i N} is the index.\n\n\
        \ \n\
         {ul {- The name can contain alphanumeric characters and the underscore ([_]), hyphen \
         ([-]), and period ([.]).} {- The name is case-sensitive and must be unique among all \
         attribute names for the message.} {- The name must not start with AWS-reserved prefixes \
         such as [AWS.] or [Amazon.] (or any casing variants).} {- The name must not start or end \
         with a period ([.]), and it should not have periods in succession ([..]).} {- The name \
         can be up to 256 characters long.}}\n\
        \ When using [ReceiveMessage], you can send a list of attribute names to receive, or you \
         can return all of the attributes by specifying [All] or [.*] in your request. You can \
         also use all message attributes starting with a prefix, for example [bar.*]."]
  message_system_attribute_names : message_system_attribute_list option;
      [@ocaml.doc
        "A list of attributes that need to be returned along with each message. These attributes \
         include:\n\n\
        \ \n\
         {ul {- [All] \226\128\147 Returns all values.} {- [ApproximateFirstReceiveTimestamp] \
         \226\128\147 Returns the time the message was first received from the queue ({{: \
         http://en.wikipedia.org/wiki/Unix_time }epoch time} in milliseconds).} {- \
         [ApproximateReceiveCount] \226\128\147 Returns the number of times a message has been \
         received across all queues but not deleted.} {- [AWSTraceHeader] \226\128\147 Returns the \
         X-Ray trace header string.} {- [SenderId] \n\n\
        \ \n\
         {ul {- For a user, returns the user ID, for example [ABCDEFGHI1JKLMNOPQ23R].} {- For an \
         IAM role, returns the IAM role ID, for example [ABCDE1F2GH3I4JK5LMNOP:i-a123b456].}}} {- \
         [SentTimestamp] \226\128\147 Returns the time the message was sent to the queue ({{: \
         http://en.wikipedia.org/wiki/Unix_time }epoch time} in milliseconds).} {- \
         [SqsManagedSseEnabled] \226\128\147 Enables server-side queue encryption using SQS owned \
         encryption keys. Only one server-side encryption option is supported per queue (for \
         example, {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-configure-sse-existing-queue.html \
         }SSE-KMS} or {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-configure-sqs-sse-queue.html \
         }SSE-SQS}).} {- [MessageDeduplicationId] \226\128\147 Returns the value provided by the \
         producer that calls the [ SendMessage ] action.} {- [MessageGroupId] \226\128\147 Returns \
         the value provided by the producer that calls the [ SendMessage ] action.} {- \
         [SequenceNumber] \226\128\147 Returns the value provided by Amazon SQS.}}"]
  attribute_names : attribute_name_list option;
      [@ocaml.doc
        "This parameter has been discontinued but will be supported for backward compatibility. To \
         provide attribute names, you are encouraged to use \
         {!type-receive_message_request.message_system_attribute_names}. \n\n\
        \  A list of attributes that need to be returned along with each message. These attributes \
         include:\n\n\
        \ \n\
         {ul {- [All] \226\128\147 Returns all values.} {- [ApproximateFirstReceiveTimestamp] \
         \226\128\147 Returns the time the message was first received from the queue ({{: \
         http://en.wikipedia.org/wiki/Unix_time }epoch time} in milliseconds).} {- \
         [ApproximateReceiveCount] \226\128\147 Returns the number of times a message has been \
         received across all queues but not deleted.} {- [AWSTraceHeader] \226\128\147 Returns the \
         X-Ray trace header string.} {- [SenderId] \n\n\
        \ \n\
         {ul {- For a user, returns the user ID, for example [ABCDEFGHI1JKLMNOPQ23R].} {- For an \
         IAM role, returns the IAM role ID, for example [ABCDE1F2GH3I4JK5LMNOP:i-a123b456].}}} {- \
         [SentTimestamp] \226\128\147 Returns the time the message was sent to the queue ({{: \
         http://en.wikipedia.org/wiki/Unix_time }epoch time} in milliseconds).} {- \
         [SqsManagedSseEnabled] \226\128\147 Enables server-side queue encryption using SQS owned \
         encryption keys. Only one server-side encryption option is supported per queue (for \
         example, {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-configure-sse-existing-queue.html \
         }SSE-KMS} or {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-configure-sqs-sse-queue.html \
         }SSE-SQS}).} {- [MessageDeduplicationId] \226\128\147 Returns the value provided by the \
         producer that calls the [ SendMessage ] action.} {- [MessageGroupId] \226\128\147 Returns \
         the value provided by the producer that calls the [ SendMessage ] action.} {- \
         [SequenceNumber] \226\128\147 Returns the value provided by Amazon SQS.}}"]
  queue_url : string_;
      [@ocaml.doc
        "The URL of the Amazon SQS queue from which messages are received.\n\n\
        \ Queue URLs and names are case-sensitive."]
}
[@@ocaml.doc "Retrieves one or more messages from a specified queue."]

type nonrec receipt_handle_is_invalid = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc "The specified receipt handle isn't valid."]

type nonrec queue_url_list = string_ list [@@ocaml.doc ""]

type nonrec queue_name_exists = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "A queue with this name already exists. Amazon SQS returns this error only if the request \
   includes attributes whose values differ from those of the existing queue."]

type nonrec queue_deleted_recently = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "You must wait 60 seconds after deleting a queue before you can create another queue with the \
   same name."]

type nonrec purge_queue_request = {
  queue_url : string_;
      [@ocaml.doc
        "The URL of the queue from which the [PurgeQueue] action deletes messages.\n\n\
        \ Queue URLs and names are case-sensitive."]
}
[@@ocaml.doc ""]

type nonrec purge_queue_in_progress = { message : exception_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "Indicates that the specified queue previously received a [PurgeQueue] request within the last \
   60 seconds (the time it can take to delete the messages in the queue)."]

type nonrec nullable_long = Smaws_Lib.CoreTypes.Int64.t [@@ocaml.doc ""]

type nonrec message_not_inflight = unit [@@ocaml.doc ""]

type nonrec long = Smaws_Lib.CoreTypes.Int64.t [@@ocaml.doc ""]

type nonrec list_queues_result = {
  next_token : token option;
      [@ocaml.doc
        "Pagination token to include in the next request. Token value is [null] if there are no \
         additional results to request, or if you did not set [MaxResults] in the request."]
  queue_urls : queue_url_list option;
      [@ocaml.doc
        "A list of queue URLs, up to 1,000 entries, or the value of [MaxResults] that you sent in \
         the request."]
}
[@@ocaml.doc "A list of your queues."]

type nonrec boxed_integer = int [@@ocaml.doc ""]

type nonrec list_queues_request = {
  max_results : boxed_integer option;
      [@ocaml.doc
        "Maximum number of results to include in the response. Value range is 1 to 1000. You must \
         set {!type-list_queues_request.max_results} to receive a value for \
         {!type-list_queues_request.next_token} in the response."]
  next_token : token option; [@ocaml.doc "Pagination token to request the next set of results."]
  queue_name_prefix : string_ option;
      [@ocaml.doc
        "A string to use for filtering the list results. Only those queues whose name begins with \
         the specified string are returned.\n\n\
        \ Queue URLs and names are case-sensitive."]
}
[@@ocaml.doc ""]

type nonrec list_queue_tags_result = {
  tags : tag_map option; [@ocaml.doc "The list of all tags added to the specified queue."]
}
[@@ocaml.doc ""]

type nonrec list_queue_tags_request = { queue_url : string_ [@ocaml.doc "The URL of the queue."] }
[@@ocaml.doc ""]

type nonrec list_message_move_tasks_result_entry = {
  started_timestamp : long option;
      [@ocaml.doc "The timestamp of starting the message movement task."]
  failure_reason : string_ option;
      [@ocaml.doc "The task failure reason (only included if the task status is FAILED)."]
  approximate_number_of_messages_to_move : nullable_long option;
      [@ocaml.doc
        "The number of messages to be moved from the source queue. This number is obtained at the \
         time of starting the message movement task and is only included after the message \
         movement task is selected to start."]
  approximate_number_of_messages_moved : long option;
      [@ocaml.doc "The approximate number of messages already moved to the destination queue."]
  max_number_of_messages_per_second : nullable_integer option;
      [@ocaml.doc
        "The number of messages to be moved per second (the message movement rate), if it has been \
         specified in the [StartMessageMoveTask] request. If a \
         {!type-list_message_move_tasks_result_entry.max_number_of_messages_per_second} has not \
         been specified in the [StartMessageMoveTask] request, this field value will be NULL."]
  destination_arn : string_ option;
      [@ocaml.doc
        "The ARN of the destination queue if it has been specified in the [StartMessageMoveTask] \
         request. If a {!type-list_message_move_tasks_result_entry.destination_arn} has not been \
         specified in the [StartMessageMoveTask] request, this field value will be NULL."]
  source_arn : string_ option;
      [@ocaml.doc "The ARN of the queue that contains the messages to be moved to another queue."]
  status : string_ option;
      [@ocaml.doc
        "The status of the message movement task. Possible values are: RUNNING, COMPLETED, \
         CANCELLING, CANCELLED, and FAILED."]
  task_handle : string_ option;
      [@ocaml.doc
        "An identifier associated with a message movement task. When this field is returned in the \
         response of the [ListMessageMoveTasks] action, it is only populated for tasks that are in \
         RUNNING status."]
}
[@@ocaml.doc "Contains the details of a message movement task."]

type nonrec list_message_move_tasks_result_entry_list = list_message_move_tasks_result_entry list
[@@ocaml.doc ""]

type nonrec list_message_move_tasks_result = {
  results : list_message_move_tasks_result_entry_list option;
      [@ocaml.doc "A list of message movement tasks and their attributes."]
}
[@@ocaml.doc ""]

type nonrec list_message_move_tasks_request = {
  max_results : nullable_integer option;
      [@ocaml.doc
        "The maximum number of results to include in the response. The default is 1, which \
         provides the most recent message movement task. The upper limit is 10."]
  source_arn : string_;
      [@ocaml.doc "The ARN of the queue whose message movement tasks are to be listed."]
}
[@@ocaml.doc ""]

type nonrec list_dead_letter_source_queues_result = {
  next_token : token option;
      [@ocaml.doc
        "Pagination token to include in the next request. Token value is [null] if there are no \
         additional results to request, or if you did not set [MaxResults] in the request."]
  queue_urls : queue_url_list;
      [@ocaml.doc
        "A list of source queue URLs that have the [RedrivePolicy] queue attribute configured with \
         a dead-letter queue."]
}
[@@ocaml.doc "A list of your dead letter source queues."]

type nonrec list_dead_letter_source_queues_request = {
  max_results : boxed_integer option;
      [@ocaml.doc
        "Maximum number of results to include in the response. Value range is 1 to 1000. You must \
         set {!type-list_dead_letter_source_queues_request.max_results} to receive a value for \
         {!type-list_dead_letter_source_queues_request.next_token} in the response."]
  next_token : token option; [@ocaml.doc "Pagination token to request the next set of results."]
  queue_url : string_;
      [@ocaml.doc "The URL of a dead-letter queue.\n\n Queue URLs and names are case-sensitive."]
}
[@@ocaml.doc ""]

type nonrec invalid_id_format = unit [@@ocaml.doc ""]

type nonrec get_queue_url_result = {
  queue_url : string_ option; [@ocaml.doc "The URL of the queue."]
}
[@@ocaml.doc
  "For more information, see {{: \
   https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-api-responses.html \
   }Interpreting Responses} in the {i Amazon SQS Developer Guide}."]

type nonrec get_queue_url_request = {
  queue_owner_aws_account_id : string_ option;
      [@ocaml.doc
        "(Optional) The Amazon Web Services account ID of the account that created the queue. This \
         is only required when you are attempting to access a queue owned by another Amazon Web \
         Services account."]
  queue_name : string_;
      [@ocaml.doc
        "(Required) The name of the queue for which you want to fetch the URL. The name can be up \
         to 80 characters long and can include alphanumeric characters, hyphens (-), and \
         underscores (_). Queue URLs and names are case-sensitive."]
}
[@@ocaml.doc
  "Retrieves the URL of an existing queue based on its name and, optionally, the Amazon Web \
   Services account ID."]

type nonrec get_queue_attributes_result = {
  attributes : queue_attribute_map option;
      [@ocaml.doc "A map of attributes to their respective values."]
}
[@@ocaml.doc "A list of returned queue attributes."]

type nonrec get_queue_attributes_request = {
  attribute_names : attribute_name_list option;
      [@ocaml.doc
        "A list of attributes for which to retrieve information.\n\n\
        \ The {!type-get_queue_attributes_request.attribute_names} parameter is optional, but if \
         you don't specify values for this parameter, the request returns empty results.\n\n\
        \  In the future, new attributes might be added. If you write code that calls this action, \
         we recommend that you structure your code so that it can handle new attributes \
         gracefully.\n\n\
        \  The following attributes are supported:\n\n\
        \  The [ApproximateNumberOfMessagesDelayed], [ApproximateNumberOfMessagesNotVisible], and \
         [ApproximateNumberOfMessages] metrics may not achieve consistency until at least 1 minute \
         after the producers stop sending messages. This period is required for the queue metadata \
         to reach eventual consistency. \n\n\
        \  \n\
         {ul {- [All] \226\128\147 Returns all values.} {- [ApproximateNumberOfMessages] \
         \226\128\147 Returns the approximate number of messages available for retrieval from the \
         queue.} {- [ApproximateNumberOfMessagesDelayed] \226\128\147 Returns the approximate \
         number of messages in the queue that are delayed and not available for reading \
         immediately. This can happen when the queue is configured as a delay queue or when a \
         message has been sent with a delay parameter.} {- [ApproximateNumberOfMessagesNotVisible] \
         \226\128\147 Returns the approximate number of messages that are in flight. Messages are \
         considered to be {i in flight} if they have been sent to a client but have not yet been \
         deleted or have not yet reached the end of their visibility window.} {- \
         [CreatedTimestamp] \226\128\147 Returns the time when the queue was created in seconds \
         ({{: http://en.wikipedia.org/wiki/Unix_time }epoch time}).} {- [DelaySeconds] \
         \226\128\147 Returns the default delay on the queue in seconds.} {- \
         [LastModifiedTimestamp] \226\128\147 Returns the time when the queue was last changed in \
         seconds ({{: http://en.wikipedia.org/wiki/Unix_time }epoch time}).} {- \
         [MaximumMessageSize] \226\128\147 Returns the limit of how many bytes a message can \
         contain before Amazon SQS rejects it.} {- [MessageRetentionPeriod] \226\128\147 Returns \
         the length of time, in seconds, for which Amazon SQS retains a message. When you change a \
         queue's attributes, the change can take up to 60 seconds for most of the attributes to \
         propagate throughout the Amazon SQS system. Changes made to the [MessageRetentionPeriod] \
         attribute can take up to 15 minutes and will impact existing messages in the queue \
         potentially causing them to be expired and deleted if the [MessageRetentionPeriod] is \
         reduced below the age of existing messages.} {- [Policy] \226\128\147 Returns the policy \
         of the queue.} {- [QueueArn] \226\128\147 Returns the Amazon resource name (ARN) of the \
         queue.} {- [ReceiveMessageWaitTimeSeconds] \226\128\147 Returns the length of time, in \
         seconds, for which the [ReceiveMessage] action waits for a message to arrive.} {- \
         [VisibilityTimeout] \226\128\147 Returns the visibility timeout for the queue. For more \
         information about the visibility timeout, see {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-visibility-timeout.html \
         }Visibility Timeout} in the {i Amazon SQS Developer Guide}.}}\n\
        \ The following attributes apply only to {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-dead-letter-queues.html \
         }dead-letter queues:} \n\n\
        \ \n\
         {ul {- [RedrivePolicy] \226\128\147 The string that includes the parameters for the \
         dead-letter queue functionality of the source queue as a JSON object. The parameters are \
         as follows:\n\n\
        \ \n\
         {ul {- [deadLetterTargetArn] \226\128\147 The Amazon Resource Name (ARN) of the \
         dead-letter queue to which Amazon SQS moves messages after the value of [maxReceiveCount] \
         is exceeded.} {- [maxReceiveCount] \226\128\147 The number of times a message is \
         delivered to the source queue before being moved to the dead-letter queue. Default: 10. \
         When the [ReceiveCount] for a message exceeds the [maxReceiveCount] for a queue, Amazon \
         SQS moves the message to the dead-letter-queue.}}} {- [RedriveAllowPolicy] \226\128\147 \
         The string that includes the parameters for the permissions for the dead-letter queue \
         redrive permission and which source queues can specify dead-letter queues as a JSON \
         object. The parameters are as follows:\n\n\
        \ \n\
         {ul {- [redrivePermission] \226\128\147 The permission type that defines which source \
         queues can specify the current queue as the dead-letter queue. Valid values are:\n\n\
        \ \n\
         {ul {- [allowAll] \226\128\147 (Default) Any source queues in this Amazon Web Services \
         account in the same Region can specify this queue as the dead-letter queue.} {- [denyAll] \
         \226\128\147 No source queues can specify this queue as the dead-letter queue.} {- \
         [byQueue] \226\128\147 Only queues specified by the [sourceQueueArns] parameter can \
         specify this queue as the dead-letter queue.}}} {- [sourceQueueArns] \226\128\147 The \
         Amazon Resource Names (ARN)s of the source queues that can specify this queue as the \
         dead-letter queue and redrive messages. You can specify this parameter only when the \
         [redrivePermission] parameter is set to [byQueue]. You can specify up to 10 source queue \
         ARNs. To allow more than 10 source queues to specify dead-letter queues, set the \
         [redrivePermission] parameter to [allowAll].}}}}\n\
        \  The dead-letter queue of a FIFO queue must also be a FIFO queue. Similarly, the \
         dead-letter queue of a standard queue must also be a standard queue.\n\n\
        \  The following attributes apply only to {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-server-side-encryption.html \
         }server-side-encryption}:\n\n\
        \ \n\
         {ul {- [KmsMasterKeyId] \226\128\147 Returns the ID of an Amazon Web Services managed \
         customer master key (CMK) for Amazon SQS or a custom CMK. For more information, see {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-server-side-encryption.html#sqs-sse-key-terms \
         }Key Terms}.} {- [KmsDataKeyReusePeriodSeconds] \226\128\147 Returns the length of time, \
         in seconds, for which Amazon SQS can reuse a data key to encrypt or decrypt messages \
         before calling KMS again. For more information, see {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-server-side-encryption.html#sqs-how-does-the-data-key-reuse-period-work \
         }How Does the Data Key Reuse Period Work?}.} {- [SqsManagedSseEnabled] \226\128\147 \
         Returns information about whether the queue is using SSE-SQS encryption using SQS owned \
         encryption keys. Only one server-side encryption option is supported per queue (for \
         example, {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-configure-sse-existing-queue.html \
         }SSE-KMS} or {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-configure-sqs-sse-queue.html \
         }SSE-SQS}).}}\n\
        \ The following attributes apply only to {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/FIFO-queues.html \
         }FIFO (first-in-first-out) queues}:\n\n\
        \ \n\
         {ul {- [FifoQueue] \226\128\147 Returns information about whether the queue is FIFO. For \
         more information, see {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/FIFO-queues-understanding-logic.html \
         }FIFO queue logic} in the {i Amazon SQS Developer Guide}.\n\n\
        \  To determine whether a queue is {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/FIFO-queues.html \
         }FIFO}, you can check whether [QueueName] ends with the [.fifo] suffix.} {- \
         [ContentBasedDeduplication] \226\128\147 Returns whether content-based deduplication is \
         enabled for the queue. For more information, see {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/FIFO-queues-exactly-once-processing.html \
         }Exactly-once processing} in the {i Amazon SQS Developer Guide}.}}\n\
        \ The following attributes apply only to {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/high-throughput-fifo.html \
         }high throughput for FIFO queues}:\n\n\
        \ \n\
         {ul {- [DeduplicationScope] \226\128\147 Specifies whether message deduplication occurs \
         at the message group or queue level. Valid values are [messageGroup] and [queue].} {- \
         [FifoThroughputLimit] \226\128\147 Specifies whether the FIFO queue throughput quota \
         applies to the entire queue or per message group. Valid values are [perQueue] and \
         [perMessageGroupId]. The [perMessageGroupId] value is allowed only when the value for \
         [DeduplicationScope] is [messageGroup].}}\n\
        \ To enable high throughput for FIFO queues, do the following:\n\n\
        \ \n\
         {ul {- Set [DeduplicationScope] to [messageGroup].} {- Set [FifoThroughputLimit] to \
         [perMessageGroupId].}}\n\
        \ If you set these attributes to anything other than the values shown for enabling high \
         throughput, normal throughput is in effect and deduplication occurs as specified.\n\n\
        \ For information on throughput quotas, see {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/quotas-messages.html \
         }Quotas related to messages} in the {i Amazon SQS Developer Guide}."]
  queue_url : string_;
      [@ocaml.doc
        "The URL of the Amazon SQS queue whose attribute information is retrieved.\n\n\
        \ Queue URLs and names are case-sensitive."]
}
[@@ocaml.doc ""]

type nonrec delete_queue_request = {
  queue_url : string_;
      [@ocaml.doc
        "The URL of the Amazon SQS queue to delete.\n\n Queue URLs and names are case-sensitive."]
}
[@@ocaml.doc ""]

type nonrec delete_message_request = {
  receipt_handle : string_; [@ocaml.doc "The receipt handle associated with the message to delete."]
  queue_url : string_;
      [@ocaml.doc
        "The URL of the Amazon SQS queue from which messages are deleted.\n\n\
        \ Queue URLs and names are case-sensitive."]
}
[@@ocaml.doc ""]

type nonrec delete_message_batch_result_entry = {
  id : string_; [@ocaml.doc "Represents a successfully deleted message."]
}
[@@ocaml.doc
  "Encloses the {!type-delete_message_batch_result_entry.id} of an entry in [ DeleteMessageBatch.]"]

type nonrec delete_message_batch_result_entry_list = delete_message_batch_result_entry list
[@@ocaml.doc ""]

type nonrec delete_message_batch_result = {
  failed : batch_result_error_entry_list;
      [@ocaml.doc "A list of {!type-batch_result_error_entry} items."]
  successful : delete_message_batch_result_entry_list;
      [@ocaml.doc "A list of {!type-delete_message_batch_result_entry} items."]
}
[@@ocaml.doc
  "For each message in the batch, the response contains a \
   {!type-delete_message_batch_result_entry} tag if the message is deleted or a \
   {!type-batch_result_error_entry} tag if the message can't be deleted."]

type nonrec delete_message_batch_request_entry = {
  receipt_handle : string_; [@ocaml.doc "A receipt handle."]
  id : string_;
      [@ocaml.doc
        "The identifier for this particular receipt handle. This is used to communicate the \
         result.\n\n\
        \  The {!type-delete_message_batch_request_entry.id}s of a batch request need to be unique \
         within a request.\n\n\
        \ This identifier can have up to 80 characters. The following characters are accepted: \
         alphanumeric characters, hyphens(-), and underscores (_)."]
}
[@@ocaml.doc "Encloses a receipt handle and an identifier for it."]

type nonrec delete_message_batch_request_entry_list = delete_message_batch_request_entry list
[@@ocaml.doc ""]

type nonrec delete_message_batch_request = {
  entries : delete_message_batch_request_entry_list;
      [@ocaml.doc "Lists the receipt handles for the messages to be deleted."]
  queue_url : string_;
      [@ocaml.doc
        "The URL of the Amazon SQS queue from which messages are deleted.\n\n\
        \ Queue URLs and names are case-sensitive."]
}
[@@ocaml.doc ""]

type nonrec create_queue_result = {
  queue_url : string_ option; [@ocaml.doc "The URL of the created Amazon SQS queue."]
}
[@@ocaml.doc "Returns the {!type-create_queue_result.queue_url} attribute of the created queue."]

type nonrec create_queue_request = {
  tags : tag_map option;
      [@ocaml.doc
        "Add cost allocation tags to the specified Amazon SQS queue. For an overview, see {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-queue-tags.html \
         }Tagging Your Amazon SQS Queues} in the {i Amazon SQS Developer Guide}.\n\n\
        \ When you use queue tags, keep the following guidelines in mind:\n\n\
        \ \n\
         {ul {- Adding more than 50 tags to a queue isn't recommended.} {- Tags don't have any \
         semantic meaning. Amazon SQS interprets tags as character strings.} {- Tags are \
         case-sensitive.} {- A new tag with a key identical to that of an existing tag overwrites \
         the existing tag.}}\n\
        \ For a full list of tag restrictions, see {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-limits.html#limits-queues \
         }Quotas related to queues} in the {i Amazon SQS Developer Guide}.\n\n\
        \  To be able to tag a queue on creation, you must have the [sqs:CreateQueue] and \
         [sqs:TagQueue] permissions.\n\n\
        \ Cross-account permissions don't apply to this action. For more information, see {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-customer-managed-policy-examples.html#grant-cross-account-permissions-to-role-and-user-name \
         }Grant cross-account permissions to a role and a username} in the {i Amazon SQS Developer \
         Guide}."]
  attributes : queue_attribute_map option;
      [@ocaml.doc
        "A map of attributes with their corresponding values.\n\n\
        \ The following lists the names, descriptions, and values of the special request \
         parameters that the [CreateQueue] action uses:\n\n\
        \ \n\
         {ul {- [DelaySeconds] \226\128\147 The length of time, in seconds, for which the delivery \
         of all messages in the queue is delayed. Valid values: An integer from 0 to 900 seconds \
         (15 minutes). Default: 0.} {- [MaximumMessageSize] \226\128\147 The limit of how many \
         bytes a message can contain before Amazon SQS rejects it. Valid values: An integer from \
         1,024 bytes (1 KiB) to 1,048,576 bytes (1 MiB). Default: 1,048,576 bytes (1 MiB).} {- \
         [MessageRetentionPeriod] \226\128\147 The length of time, in seconds, for which Amazon \
         SQS retains a message. Valid values: An integer from 60 seconds (1 minute) to 1,209,600 \
         seconds (14 days). Default: 345,600 (4 days). When you change a queue's attributes, the \
         change can take up to 60 seconds for most of the attributes to propagate throughout the \
         Amazon SQS system. Changes made to the [MessageRetentionPeriod] attribute can take up to \
         15 minutes and will impact existing messages in the queue potentially causing them to be \
         expired and deleted if the [MessageRetentionPeriod] is reduced below the age of existing \
         messages.} {- [Policy] \226\128\147 The queue's policy. A valid Amazon Web Services \
         policy. For more information about policy structure, see {{: \
         https://docs.aws.amazon.com/IAM/latest/UserGuide/PoliciesOverview.html }Overview of \
         Amazon Web Services IAM Policies} in the {i IAM User Guide}.} {- \
         [ReceiveMessageWaitTimeSeconds] \226\128\147 The length of time, in seconds, for which a \
         [ ReceiveMessage ] action waits for a message to arrive. Valid values: An integer from 0 \
         to 20 (seconds). Default: 0.} {- [VisibilityTimeout] \226\128\147 The visibility timeout \
         for the queue, in seconds. Valid values: An integer from 0 to 43,200 (12 hours). Default: \
         30. For more information about the visibility timeout, see {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-visibility-timeout.html \
         }Visibility Timeout} in the {i Amazon SQS Developer Guide}.}}\n\
        \ The following attributes apply only to {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-dead-letter-queues.html \
         }dead-letter queues:} \n\n\
        \ \n\
         {ul {- [RedrivePolicy] \226\128\147 The string that includes the parameters for the \
         dead-letter queue functionality of the source queue as a JSON object. The parameters are \
         as follows:\n\n\
        \ \n\
         {ul {- [deadLetterTargetArn] \226\128\147 The Amazon Resource Name (ARN) of the \
         dead-letter queue to which Amazon SQS moves messages after the value of [maxReceiveCount] \
         is exceeded.} {- [maxReceiveCount] \226\128\147 The number of times a message is \
         delivered to the source queue before being moved to the dead-letter queue. Default: 10. \
         When the [ReceiveCount] for a message exceeds the [maxReceiveCount] for a queue, Amazon \
         SQS moves the message to the dead-letter-queue.}}} {- [RedriveAllowPolicy] \226\128\147 \
         The string that includes the parameters for the permissions for the dead-letter queue \
         redrive permission and which source queues can specify dead-letter queues as a JSON \
         object. The parameters are as follows:\n\n\
        \ \n\
         {ul {- [redrivePermission] \226\128\147 The permission type that defines which source \
         queues can specify the current queue as the dead-letter queue. Valid values are:\n\n\
        \ \n\
         {ul {- [allowAll] \226\128\147 (Default) Any source queues in this Amazon Web Services \
         account in the same Region can specify this queue as the dead-letter queue.} {- [denyAll] \
         \226\128\147 No source queues can specify this queue as the dead-letter queue.} {- \
         [byQueue] \226\128\147 Only queues specified by the [sourceQueueArns] parameter can \
         specify this queue as the dead-letter queue.}}} {- [sourceQueueArns] \226\128\147 The \
         Amazon Resource Names (ARN)s of the source queues that can specify this queue as the \
         dead-letter queue and redrive messages. You can specify this parameter only when the \
         [redrivePermission] parameter is set to [byQueue]. You can specify up to 10 source queue \
         ARNs. To allow more than 10 source queues to specify dead-letter queues, set the \
         [redrivePermission] parameter to [allowAll].}}}}\n\
        \  The dead-letter queue of a FIFO queue must also be a FIFO queue. Similarly, the \
         dead-letter queue of a standard queue must also be a standard queue.\n\n\
        \  The following attributes apply only to {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-server-side-encryption.html \
         }server-side-encryption}:\n\n\
        \ \n\
         {ul {- [KmsMasterKeyId] \226\128\147 The ID of an Amazon Web Services managed customer \
         master key (CMK) for Amazon SQS or a custom CMK. For more information, see {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-server-side-encryption.html#sqs-sse-key-terms \
         }Key Terms}. While the alias of the Amazon Web Services managed CMK for Amazon SQS is \
         always [alias/aws/sqs], the alias of a custom CMK can, for example, be [alias/MyAlias ]. \
         For more examples, see {{: \
         https://docs.aws.amazon.com/kms/latest/APIReference/API_DescribeKey.html#API_DescribeKey_RequestParameters \
         }KeyId} in the {i Key Management Service API Reference}.} {- \
         [KmsDataKeyReusePeriodSeconds] \226\128\147 The length of time, in seconds, for which \
         Amazon SQS can reuse a {{: \
         https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#data-keys }data key} \
         to encrypt or decrypt messages before calling KMS again. An integer representing seconds, \
         between 60 seconds (1 minute) and 86,400 seconds (24 hours). Default: 300 (5 minutes). A \
         shorter time period provides better security but results in more calls to KMS which might \
         incur charges after Free Tier. For more information, see {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-server-side-encryption.html#sqs-how-does-the-data-key-reuse-period-work \
         }How Does the Data Key Reuse Period Work?}} {- [SqsManagedSseEnabled] \226\128\147 \
         Enables server-side queue encryption using SQS owned encryption keys. Only one \
         server-side encryption option is supported per queue (for example, {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-configure-sse-existing-queue.html \
         }SSE-KMS} or {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-configure-sqs-sse-queue.html \
         }SSE-SQS}).}}\n\
        \ The following attributes apply only to {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/FIFO-queues.html \
         }FIFO (first-in-first-out) queues}:\n\n\
        \ \n\
         {ul {- [FifoQueue] \226\128\147 Designates a queue as FIFO. Valid values are [true] and \
         [false]. If you don't specify the [FifoQueue] attribute, Amazon SQS creates a standard \
         queue. You can provide this attribute only during queue creation. You can't change it for \
         an existing queue. When you set this attribute, you must also provide the \
         [MessageGroupId] for your messages explicitly.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/FIFO-queues-understanding-logic.html \
         }FIFO queue logic} in the {i Amazon SQS Developer Guide}.} {- [ContentBasedDeduplication] \
         \226\128\147 Enables content-based deduplication. Valid values are [true] and [false]. \
         For more information, see {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/FIFO-queues-exactly-once-processing.html \
         }Exactly-once processing} in the {i Amazon SQS Developer Guide}. Note the following: \n\n\
        \ \n\
         {ul {- Every message must have a unique [MessageDeduplicationId].\n\n\
        \ \n\
         {ul {- You may provide a [MessageDeduplicationId] explicitly.} {- If you aren't able to \
         provide a [MessageDeduplicationId] and you enable [ContentBasedDeduplication] for your \
         queue, Amazon SQS uses a SHA-256 hash to generate the [MessageDeduplicationId] using the \
         body of the message (but not the attributes of the message).} {- If you don't provide a \
         [MessageDeduplicationId] and the queue doesn't have [ContentBasedDeduplication] set, the \
         action fails with an error.} {- If the queue has [ContentBasedDeduplication] set, your \
         [MessageDeduplicationId] overrides the generated one.}}} {- When \
         [ContentBasedDeduplication] is in effect, messages with identical content sent within the \
         deduplication interval are treated as duplicates and only one copy of the message is \
         delivered.} {- If you send one message with [ContentBasedDeduplication] enabled and then \
         another message with a [MessageDeduplicationId] that is the same as the one generated for \
         the first [MessageDeduplicationId], the two messages are treated as duplicates and only \
         one copy of the message is delivered.}}}}\n\
        \ The following attributes apply only to {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/high-throughput-fifo.html \
         }high throughput for FIFO queues}:\n\n\
        \ \n\
         {ul {- [DeduplicationScope] \226\128\147 Specifies whether message deduplication occurs \
         at the message group or queue level. Valid values are [messageGroup] and [queue].} {- \
         [FifoThroughputLimit] \226\128\147 Specifies whether the FIFO queue throughput quota \
         applies to the entire queue or per message group. Valid values are [perQueue] and \
         [perMessageGroupId]. The [perMessageGroupId] value is allowed only when the value for \
         [DeduplicationScope] is [messageGroup].}}\n\
        \ To enable high throughput for FIFO queues, do the following:\n\n\
        \ \n\
         {ul {- Set [DeduplicationScope] to [messageGroup].} {- Set [FifoThroughputLimit] to \
         [perMessageGroupId].}}\n\
        \ If you set these attributes to anything other than the values shown for enabling high \
         throughput, normal throughput is in effect and deduplication occurs as specified.\n\n\
        \ For information on throughput quotas, see {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/quotas-messages.html \
         }Quotas related to messages} in the {i Amazon SQS Developer Guide}."]
  queue_name : string_;
      [@ocaml.doc
        "The name of the new queue. The following limits apply to this name:\n\n\
        \ \n\
         {ul {- A queue name can have up to 80 characters.} {- Valid values: alphanumeric \
         characters, hyphens ([-]), and underscores ([_]).} {- A FIFO queue name must end with the \
         [.fifo] suffix.}}\n\
        \ Queue URLs and names are case-sensitive."]
}
[@@ocaml.doc ""]

type nonrec change_message_visibility_request = {
  visibility_timeout : nullable_integer;
      [@ocaml.doc
        "The new value for the message's visibility timeout (in seconds). Values range: [0] to \
         [43200]. Maximum: 12 hours."]
  receipt_handle : string_;
      [@ocaml.doc
        "The receipt handle associated with the message, whose visibility timeout is changed. This \
         parameter is returned by the [ ReceiveMessage ] action."]
  queue_url : string_;
      [@ocaml.doc
        "The URL of the Amazon SQS queue whose message's visibility is changed.\n\n\
        \ Queue URLs and names are case-sensitive."]
}
[@@ocaml.doc ""]

type nonrec change_message_visibility_batch_result_entry = {
  id : string_;
      [@ocaml.doc "Represents a message whose visibility timeout has been changed successfully."]
}
[@@ocaml.doc
  "Encloses the {!type-change_message_visibility_batch_result_entry.id} of an entry in [ \
   ChangeMessageVisibilityBatch.]"]

type nonrec change_message_visibility_batch_result_entry_list =
  change_message_visibility_batch_result_entry list
[@@ocaml.doc ""]

type nonrec change_message_visibility_batch_result = {
  failed : batch_result_error_entry_list;
      [@ocaml.doc "A list of {!type-batch_result_error_entry} items."]
  successful : change_message_visibility_batch_result_entry_list;
      [@ocaml.doc "A list of {!type-change_message_visibility_batch_result_entry} items."]
}
[@@ocaml.doc
  "For each message in the batch, the response contains a \
   {!type-change_message_visibility_batch_result_entry} tag if the message succeeds or a \
   {!type-batch_result_error_entry} tag if the message fails."]

type nonrec change_message_visibility_batch_request_entry = {
  visibility_timeout : nullable_integer option;
      [@ocaml.doc "The new value (in seconds) for the message's visibility timeout."]
  receipt_handle : string_; [@ocaml.doc "A receipt handle."]
  id : string_;
      [@ocaml.doc
        "An identifier for this particular receipt handle used to communicate the result.\n\n\
        \  The {!type-change_message_visibility_batch_request_entry.id}s of a batch request need \
         to be unique within a request.\n\n\
        \ This identifier can have up to 80 characters. The following characters are accepted: \
         alphanumeric characters, hyphens(-), and underscores (_)."]
}
[@@ocaml.doc
  "Encloses a receipt handle and an entry ID for each message in [ ChangeMessageVisibilityBatch.]"]

type nonrec change_message_visibility_batch_request_entry_list =
  change_message_visibility_batch_request_entry list
[@@ocaml.doc ""]

type nonrec change_message_visibility_batch_request = {
  entries : change_message_visibility_batch_request_entry_list;
      [@ocaml.doc
        "Lists the receipt handles of the messages for which the visibility timeout must be \
         changed."]
  queue_url : string_;
      [@ocaml.doc
        "The URL of the Amazon SQS queue whose messages' visibility is changed.\n\n\
        \ Queue URLs and names are case-sensitive."]
}
[@@ocaml.doc ""]

type nonrec cancel_message_move_task_result = {
  approximate_number_of_messages_moved : long option;
      [@ocaml.doc "The approximate number of messages already moved to the destination queue."]
}
[@@ocaml.doc ""]

type nonrec cancel_message_move_task_request = {
  task_handle : string_; [@ocaml.doc "An identifier associated with a message movement task."]
}
[@@ocaml.doc ""]

type nonrec aws_account_id_list = string_ list [@@ocaml.doc ""]

type nonrec action_name_list = string_ list [@@ocaml.doc ""]

type nonrec add_permission_request = {
  actions : action_name_list;
      [@ocaml.doc
        "The action the client wants to allow for the specified principal. Valid values: the name \
         of any action or [*].\n\n\
        \ For more information about these actions, see {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-overview-of-managing-access.html \
         }Overview of Managing Access Permissions to Your Amazon Simple Queue Service Resource} in \
         the {i Amazon SQS Developer Guide}.\n\n\
        \ Specifying [SendMessage], [DeleteMessage], or [ChangeMessageVisibility] for \
         [ActionName.n] also grants permissions for the corresponding batch versions of those \
         actions: [SendMessageBatch], [DeleteMessageBatch], and [ChangeMessageVisibilityBatch]."]
  aws_account_ids : aws_account_id_list;
      [@ocaml.doc
        "The Amazon Web Services account numbers of the {{: \
         https://docs.aws.amazon.com/general/latest/gr/glos-chap.html#P }principals} who are to \
         receive permission. For information about locating the Amazon Web Services account \
         identification, see {{: \
         https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-making-api-requests.html#sqs-api-request-authentication \
         }Your Amazon Web Services Identifiers} in the {i Amazon SQS Developer Guide}."]
  label : string_;
      [@ocaml.doc
        "The unique identification of the permission you're setting (for example, \
         [AliceSendMessage]). Maximum 80 characters. Allowed characters include alphanumeric \
         characters, hyphens ([-]), and underscores ([_])."]
  queue_url : string_;
      [@ocaml.doc
        "The URL of the Amazon SQS queue to which permissions are added.\n\n\
        \ Queue URLs and names are case-sensitive."]
}
[@@ocaml.doc ""]
