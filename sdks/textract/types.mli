type nonrec error_code = string [@@ocaml.doc ""]

type nonrec u_integer = int [@@ocaml.doc ""]

type nonrec pages = u_integer list [@@ocaml.doc ""]

type nonrec warning = {
  pages : pages option; [@ocaml.doc "A list of the pages that the warning applies to."]
  error_code : error_code option; [@ocaml.doc "The error code for the warning."]
}
[@@ocaml.doc
  "A warning about an issue that occurred during asynchronous text analysis \
   ([StartDocumentAnalysis]) or asynchronous document text detection \
   ([StartDocumentTextDetection])."]

type nonrec warnings = warning list [@@ocaml.doc ""]

type nonrec value_type = DATE [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec string_ = string [@@ocaml.doc ""]

type nonrec validation_exception = {
  code : string_ option; [@ocaml.doc ""]
  message : string_ option; [@ocaml.doc ""]
}
[@@ocaml.doc "Indicates that a request was not valid. Check request for proper formatting."]

type nonrec adapter_id = string [@@ocaml.doc ""]

type nonrec adapter_name = string [@@ocaml.doc ""]

type nonrec date_time = Smaws_Lib.CoreTypes.Timestamp.t [@@ocaml.doc ""]

type nonrec adapter_description = string [@@ocaml.doc ""]

type nonrec feature_type =
  | LAYOUT [@ocaml.doc ""]
  | SIGNATURES [@ocaml.doc ""]
  | QUERIES [@ocaml.doc ""]
  | FORMS [@ocaml.doc ""]
  | TABLES [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec feature_types = feature_type list [@@ocaml.doc ""]

type nonrec auto_update = DISABLED [@ocaml.doc ""] | ENABLED [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec update_adapter_response = {
  auto_update : auto_update option;
      [@ocaml.doc "The auto-update status of the adapter that has been updated."]
  feature_types : feature_types option;
      [@ocaml.doc "List of the targeted feature types for the updated adapter."]
  description : adapter_description option;
      [@ocaml.doc "A string containing the description of the adapter that has been updated."]
  creation_time : date_time option;
      [@ocaml.doc
        "An object specifying the creation time of the the adapter that has been updated."]
  adapter_name : adapter_name option;
      [@ocaml.doc "A string containing the name of the adapter that has been updated."]
  adapter_id : adapter_id option;
      [@ocaml.doc "A string containing a unique ID for the adapter that has been updated."]
}
[@@ocaml.doc ""]

type nonrec update_adapter_request = {
  auto_update : auto_update option;
      [@ocaml.doc "The new auto-update status to be applied to the adapter."]
  adapter_name : adapter_name option; [@ocaml.doc "The new name to be applied to the adapter."]
  description : adapter_description option;
      [@ocaml.doc "The new description to be applied to the adapter."]
  adapter_id : adapter_id;
      [@ocaml.doc "A string containing a unique ID for the adapter that will be updated."]
}
[@@ocaml.doc ""]

type nonrec throttling_exception = {
  code : string_ option; [@ocaml.doc ""]
  message : string_ option; [@ocaml.doc ""]
}
[@@ocaml.doc "Amazon Textract is temporarily unable to process the request. Try your call again."]

type nonrec resource_not_found_exception = {
  code : string_ option; [@ocaml.doc ""]
  message : string_ option; [@ocaml.doc ""]
}
[@@ocaml.doc "Returned when an operation tried to access a nonexistent resource."]

type nonrec provisioned_throughput_exceeded_exception = {
  code : string_ option; [@ocaml.doc ""]
  message : string_ option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The number of requests exceeded your throughput limit. If you want to increase this limit, \
   contact Amazon Textract."]

type nonrec invalid_parameter_exception = {
  code : string_ option; [@ocaml.doc ""]
  message : string_ option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "An input parameter violated a constraint. For example, in synchronous operations, an \
   {!type-invalid_parameter_exception} exception occurs when neither of the {!type-s3_object} or \
   [Bytes] values are supplied in the {!type-document} request parameter. Validate your parameter \
   before calling the API operation again."]

type nonrec internal_server_error = {
  code : string_ option; [@ocaml.doc ""]
  message : string_ option; [@ocaml.doc ""]
}
[@@ocaml.doc "Amazon Textract experienced a service issue. Try your call again."]

type nonrec conflict_exception = {
  code : string_ option; [@ocaml.doc ""]
  message : string_ option; [@ocaml.doc ""]
}
[@@ocaml.doc "Updating or deleting a resource can cause an inconsistent state."]

type nonrec access_denied_exception = {
  code : string_ option; [@ocaml.doc ""]
  message : string_ option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "You aren't authorized to perform the action. Use the Amazon Resource Name (ARN) of an \
   authorized user or IAM role to perform the operation."]

type nonrec untag_resource_response = unit [@@ocaml.doc ""]

type nonrec amazon_resource_name = string [@@ocaml.doc ""]

type nonrec tag_key = string [@@ocaml.doc ""]

type nonrec tag_key_list = tag_key list [@@ocaml.doc ""]

type nonrec untag_resource_request = {
  tag_keys : tag_key_list;
      [@ocaml.doc
        "Specifies the tags to be removed from the resource specified by the ResourceARN."]
  resource_ar_n : amazon_resource_name;
      [@ocaml.doc "The Amazon Resource Name (ARN) that specifies the resource to be untagged."]
}
[@@ocaml.doc ""]

type nonrec unsupported_document_exception = {
  code : string_ option; [@ocaml.doc ""]
  message : string_ option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The format of the input document isn't supported. Documents for operations can be in PNG, JPEG, \
   PDF, or TIFF format."]

type nonrec undetected_signature = {
  page : u_integer option; [@ocaml.doc "The page where a signature was expected but not found."]
}
[@@ocaml.doc
  "A structure containing information about an undetected signature on a page where it was \
   expected but not found."]

type nonrec undetected_signature_list = undetected_signature list [@@ocaml.doc ""]

type nonrec non_empty_string = string [@@ocaml.doc ""]

type nonrec undetected_document_type_list = non_empty_string list [@@ocaml.doc ""]

type nonrec service_quota_exceeded_exception = {
  code : string_ option; [@ocaml.doc ""]
  message : string_ option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "Returned when a request cannot be completed as it would exceed a maximum service quota."]

type nonrec tag_resource_response = unit [@@ocaml.doc ""]

type nonrec tag_value = string [@@ocaml.doc ""]

type nonrec tag_map = (tag_key * tag_value) list [@@ocaml.doc ""]

type nonrec tag_resource_request = {
  tags : tag_map;
      [@ocaml.doc "A set of tags (key-value pairs) that you want to assign to the resource."]
  resource_ar_n : amazon_resource_name;
      [@ocaml.doc "The Amazon Resource Name (ARN) that specifies the resource to be tagged."]
}
[@@ocaml.doc ""]

type nonrec limit_exceeded_exception = {
  code : string_ option; [@ocaml.doc ""]
  message : string_ option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "An Amazon Textract service limit was exceeded. For example, if you start too many asynchronous \
   jobs concurrently, calls to start operations ([StartDocumentTextDetection], for example) raise \
   a LimitExceededException exception (HTTP status code: 400) until the number of concurrently \
   running jobs is below the Amazon Textract service limit."]

type nonrec invalid_s3_object_exception = {
  code : string_ option; [@ocaml.doc ""]
  message : string_ option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "Amazon Textract is unable to access the S3 object that's specified in the request. for more \
   information, {{: https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-access-control.html \
   }Configure Access to Amazon S3} For troubleshooting information, see {{: \
   https://docs.aws.amazon.com/AmazonS3/latest/dev/troubleshooting.html }Troubleshooting Amazon \
   S3}"]

type nonrec invalid_kms_key_exception = {
  code : string_ option; [@ocaml.doc ""]
  message : string_ option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "Indicates you do not have decrypt permissions with the KMS key entered, or the KMS key was \
   entered incorrectly."]

type nonrec idempotent_parameter_mismatch_exception = {
  code : string_ option; [@ocaml.doc ""]
  message : string_ option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "A {!type-client_request_token} input parameter was reused with an operation, but at least one \
   of the other input parameters is different from the previous call to the operation."]

type nonrec document_too_large_exception = {
  code : string_ option; [@ocaml.doc ""]
  message : string_ option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The document can't be processed because it's too large. The maximum document size for \
   synchronous operations 10 MB. The maximum document size for asynchronous operations is 500 MB \
   for PDF files."]

type nonrec bad_document_exception = {
  code : string_ option; [@ocaml.doc ""]
  message : string_ option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "Amazon Textract isn't able to read the document. For more information on the document limits in \
   Amazon Textract, see [limits]."]

type nonrec job_id = string [@@ocaml.doc ""]

type nonrec start_lending_analysis_response = {
  job_id : job_id option;
      [@ocaml.doc
        "A unique identifier for the lending or text-detection job. The \
         {!type-start_lending_analysis_response.job_id} is returned from [StartLendingAnalysis]. A \
         {!type-start_lending_analysis_response.job_id} value is only valid for 7 days."]
}
[@@ocaml.doc ""]

type nonrec s3_bucket = string [@@ocaml.doc ""]

type nonrec s3_object_name = string [@@ocaml.doc ""]

type nonrec s3_object_version = string [@@ocaml.doc ""]

type nonrec s3_object = {
  version : s3_object_version option;
      [@ocaml.doc "If the bucket has versioning enabled, you can specify the object version."]
  name : s3_object_name option;
      [@ocaml.doc
        "The file name of the input document. Image files may be in PDF, TIFF, JPEG, or PNG format."]
  bucket : s3_bucket option;
      [@ocaml.doc
        "The name of the S3 bucket. Note that the # character is not valid in the file name."]
}
[@@ocaml.doc
  "The S3 bucket name and file name that identifies the document.\n\n\
  \ The AWS Region for the S3 bucket that contains the document must match the Region that you use \
   for Amazon Textract operations.\n\n\
  \ For Amazon Textract to process a file in an S3 bucket, the user must have permission to access \
   the S3 bucket and file."]

type nonrec document_location = {
  s3_object : s3_object option; [@ocaml.doc "The Amazon S3 bucket that contains the input document."]
}
[@@ocaml.doc
  "The Amazon S3 bucket that contains the document to be processed. It's used by asynchronous \
   operations.\n\n\
  \ The input document can be an image file in JPEG or PNG format. It can also be a file in PDF \
   format."]

type nonrec client_request_token = string [@@ocaml.doc ""]

type nonrec job_tag = string [@@ocaml.doc ""]

type nonrec sns_topic_arn = string [@@ocaml.doc ""]

type nonrec role_arn = string [@@ocaml.doc ""]

type nonrec notification_channel = {
  role_arn : role_arn;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of an IAM role that gives Amazon Textract publishing \
         permissions to the Amazon SNS topic."]
  sns_topic_arn : sns_topic_arn;
      [@ocaml.doc "The Amazon SNS topic that Amazon Textract posts the completion status to."]
}
[@@ocaml.doc
  "The Amazon Simple Notification Service (Amazon SNS) topic to which Amazon Textract publishes \
   the completion status of an asynchronous document operation."]

type nonrec output_config = {
  s3_prefix : s3_object_name option;
      [@ocaml.doc
        "The prefix of the object key that the output will be saved to. When not enabled, the \
         prefix will be \226\128\156textract_output\"."]
  s3_bucket : s3_bucket; [@ocaml.doc "The name of the bucket your output will go to."]
}
[@@ocaml.doc
  "Sets whether or not your output will go to a user created bucket. Used to set the name of the \
   bucket, and the prefix on the output file.\n\n\
  \  {!type-output_config} is an optional parameter which lets you adjust where your output will \
   be placed. By default, Amazon Textract will store the results internally and can only be \
   accessed by the Get API operations. With {!type-output_config} enabled, you can set the name of \
   the bucket the output will be sent to the file prefix of the results where you can download \
   your results. Additionally, you can set the [KMSKeyID] parameter to a customer master key (CMK) \
   to encrypt your output. Without this parameter set Amazon Textract will encrypt server-side \
   using the AWS managed CMK for Amazon S3.\n\n\
  \ Decryption of Customer Content is necessary for processing of the documents by Amazon \
   Textract. If your account is opted out under an AI services opt out policy then all unencrypted \
   Customer Content is immediately and permanently deleted after the Customer Content has been \
   processed by the service. No copy of of the output is retained by Amazon Textract. For \
   information about how to opt out, see {{: \
   https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_ai-opt-out.html \
   } Managing AI services opt-out policy. } \n\n\
  \ For more information on data privacy, see the {{: \
   https://aws.amazon.com/compliance/data-privacy-faq/ }Data Privacy FAQ}."]

type nonrec kms_key_id = string [@@ocaml.doc ""]

type nonrec start_lending_analysis_request = {
  kms_key_id : kms_key_id option;
      [@ocaml.doc
        "The KMS key used to encrypt the inference results. This can be in either Key ID or Key \
         Alias format. When a KMS key is provided, the KMS key will be used for server-side \
         encryption of the objects in the customer bucket. When this parameter is not enabled, the \
         result will be encrypted server side, using SSE-S3."]
  output_config : output_config option; [@ocaml.doc ""]
  notification_channel : notification_channel option; [@ocaml.doc ""]
  job_tag : job_tag option;
      [@ocaml.doc
        "An identifier that you specify to be included in the completion notification published to \
         the Amazon SNS topic. For example, you can use \
         {!type-start_lending_analysis_request.job_tag} to identify the type of document that the \
         completion notification corresponds to (such as a tax form or a receipt)."]
  client_request_token : client_request_token option;
      [@ocaml.doc
        "The idempotent token that you use to identify the start request. If you use the same \
         token with multiple [StartLendingAnalysis] requests, the same {!type-job_id} is returned. \
         Use {!type-start_lending_analysis_request.client_request_token} to prevent the same job \
         from being accidentally started more than once. For more information, see {{: \
         https://docs.aws.amazon.com/textract/latest/dg/api-sync.html }Calling Amazon Textract \
         Asynchronous Operations}."]
  document_location : document_location; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec start_expense_analysis_response = {
  job_id : job_id option;
      [@ocaml.doc
        "A unique identifier for the text detection job. The \
         {!type-start_expense_analysis_response.job_id} is returned from [StartExpenseAnalysis]. A \
         {!type-start_expense_analysis_response.job_id} value is only valid for 7 days."]
}
[@@ocaml.doc ""]

type nonrec start_expense_analysis_request = {
  kms_key_id : kms_key_id option;
      [@ocaml.doc
        "The KMS key used to encrypt the inference results. This can be in either Key ID or Key \
         Alias format. When a KMS key is provided, the KMS key will be used for server-side \
         encryption of the objects in the customer bucket. When this parameter is not enabled, the \
         result will be encrypted server side,using SSE-S3."]
  output_config : output_config option;
      [@ocaml.doc
        "Sets if the output will go to a customer defined bucket. By default, Amazon Textract will \
         save the results internally to be accessed by the [GetExpenseAnalysis] operation."]
  notification_channel : notification_channel option;
      [@ocaml.doc
        "The Amazon SNS topic ARN that you want Amazon Textract to publish the completion status \
         of the operation to."]
  job_tag : job_tag option;
      [@ocaml.doc
        "An identifier you specify that's included in the completion notification published to the \
         Amazon SNS topic. For example, you can use {!type-start_expense_analysis_request.job_tag} \
         to identify the type of document that the completion notification corresponds to (such as \
         a tax form or a receipt)."]
  client_request_token : client_request_token option;
      [@ocaml.doc
        "The idempotent token that's used to identify the start request. If you use the same token \
         with multiple [StartDocumentTextDetection] requests, the same {!type-job_id} is returned. \
         Use {!type-start_expense_analysis_request.client_request_token} to prevent the same job \
         from being accidentally started more than once. For more information, see {{: \
         https://docs.aws.amazon.com/textract/latest/dg/api-async.html }Calling Amazon Textract \
         Asynchronous Operations}"]
  document_location : document_location; [@ocaml.doc "The location of the document to be processed."]
}
[@@ocaml.doc ""]

type nonrec start_document_text_detection_response = {
  job_id : job_id option;
      [@ocaml.doc
        "The identifier of the text detection job for the document. Use \
         {!type-start_document_text_detection_response.job_id} to identify the job in a subsequent \
         call to [GetDocumentTextDetection]. A \
         {!type-start_document_text_detection_response.job_id} value is only valid for 7 days."]
}
[@@ocaml.doc ""]

type nonrec start_document_text_detection_request = {
  kms_key_id : kms_key_id option;
      [@ocaml.doc
        "The KMS key used to encrypt the inference results. This can be in either Key ID or Key \
         Alias format. When a KMS key is provided, the KMS key will be used for server-side \
         encryption of the objects in the customer bucket. When this parameter is not enabled, the \
         result will be encrypted server side,using SSE-S3."]
  output_config : output_config option;
      [@ocaml.doc
        "Sets if the output will go to a customer defined bucket. By default Amazon Textract will \
         save the results internally to be accessed with the GetDocumentTextDetection operation."]
  notification_channel : notification_channel option;
      [@ocaml.doc
        "The Amazon SNS topic ARN that you want Amazon Textract to publish the completion status \
         of the operation to."]
  job_tag : job_tag option;
      [@ocaml.doc
        "An identifier that you specify that's included in the completion notification published \
         to the Amazon SNS topic. For example, you can use \
         {!type-start_document_text_detection_request.job_tag} to identify the type of document \
         that the completion notification corresponds to (such as a tax form or a receipt)."]
  client_request_token : client_request_token option;
      [@ocaml.doc
        "The idempotent token that's used to identify the start request. If you use the same token \
         with multiple [StartDocumentTextDetection] requests, the same {!type-job_id} is returned. \
         Use {!type-start_document_text_detection_request.client_request_token} to prevent the \
         same job from being accidentally started more than once. For more information, see {{: \
         https://docs.aws.amazon.com/textract/latest/dg/api-async.html }Calling Amazon Textract \
         Asynchronous Operations}."]
  document_location : document_location; [@ocaml.doc "The location of the document to be processed."]
}
[@@ocaml.doc ""]

type nonrec start_document_analysis_response = {
  job_id : job_id option;
      [@ocaml.doc
        "The identifier for the document text detection job. Use \
         {!type-start_document_analysis_response.job_id} to identify the job in a subsequent call \
         to [GetDocumentAnalysis]. A {!type-start_document_analysis_response.job_id} value is only \
         valid for 7 days."]
}
[@@ocaml.doc ""]

type nonrec query_input = string [@@ocaml.doc ""]

type nonrec query_page = string [@@ocaml.doc ""]

type nonrec query_pages = query_page list [@@ocaml.doc ""]

type nonrec query = {
  pages : query_pages option;
      [@ocaml.doc
        "Pages is a parameter that the user inputs to specify which pages to apply a query to. The \
         following is a list of rules for using this parameter.\n\n\
        \ \n\
         {ul {- If a page is not specified, it is set to [\\[\"1\"\\]] by default.} {- The \
         following characters are allowed in the parameter's string: [0 1 2 3 4 5 6 7 8 9 - *]. No \
         whitespace is allowed.} {- When using * to indicate all pages, it must be the only \
         element in the list.} {- You can use page intervals, such as \
         [\\[\226\128\1561-3\226\128\157, \226\128\1561-1\226\128\157, \
         \226\128\1564-*\226\128\157\\]]. Where [*] indicates last page of document.} {- Specified \
         pages must be greater than 0 and less than or equal to the number of pages in the \
         document.}}"]
  alias : query_input option; [@ocaml.doc "Alias attached to the query, for ease of location."]
  text : query_input;
      [@ocaml.doc
        "Question that Amazon Textract will apply to the document. An example would be \"What is \
         the customer's SSN?\""]
}
[@@ocaml.doc
  "Each query contains the question you want to ask in the Text and the alias you want to \
   associate."]

type nonrec queries = query list [@@ocaml.doc ""]

type nonrec queries_config = { queries : queries [@ocaml.doc ""] } [@@ocaml.doc ""]

type nonrec adapter_page = string [@@ocaml.doc ""]

type nonrec adapter_pages = adapter_page list [@@ocaml.doc ""]

type nonrec adapter_version = string [@@ocaml.doc ""]

type nonrec adapter = {
  version : adapter_version; [@ocaml.doc "A string that identifies the version of the adapter."]
  pages : adapter_pages option;
      [@ocaml.doc
        "Pages is a parameter that the user inputs to specify which pages to apply an adapter to. \
         The following is a list of rules for using this parameter.\n\n\
        \ \n\
         {ul {- If a page is not specified, it is set to [\\[\"1\"\\]] by default.} {- The \
         following characters are allowed in the parameter's string: [0 1 2 3 4 5 6 7 8 9 - *]. No \
         whitespace is allowed.} {- When using * to indicate all pages, it must be the only \
         element in the list.} {- You can use page intervals, such as [\\[\"1-3\", \"1-1\", \
         \"4-*\"\\]]. Where [*] indicates last page of document.} {- Specified pages must be \
         greater than 0 and less than or equal to the number of pages in the document.}}"]
  adapter_id : adapter_id; [@ocaml.doc "A unique identifier for the adapter resource."]
}
[@@ocaml.doc
  "An adapter selected for use when analyzing documents. Contains an adapter ID and a version \
   number. Contains information on pages selected for analysis when analyzing documents \
   asychronously."]

type nonrec adapters = adapter list [@@ocaml.doc ""]

type nonrec adapters_config = {
  adapters : adapters;
      [@ocaml.doc "A list of adapters to be used when analyzing the specified document."]
}
[@@ocaml.doc
  "Contains information about adapters used when analyzing a document, with each adapter specified \
   using an AdapterId and version"]

type nonrec start_document_analysis_request = {
  adapters_config : adapters_config option;
      [@ocaml.doc "Specifies the adapter to be used when analyzing a document."]
  queries_config : queries_config option; [@ocaml.doc ""]
  kms_key_id : kms_key_id option;
      [@ocaml.doc
        "The KMS key used to encrypt the inference results. This can be in either Key ID or Key \
         Alias format. When a KMS key is provided, the KMS key will be used for server-side \
         encryption of the objects in the customer bucket. When this parameter is not enabled, the \
         result will be encrypted server side,using SSE-S3."]
  output_config : output_config option;
      [@ocaml.doc
        "Sets if the output will go to a customer defined bucket. By default, Amazon Textract will \
         save the results internally to be accessed by the GetDocumentAnalysis operation."]
  notification_channel : notification_channel option;
      [@ocaml.doc
        "The Amazon SNS topic ARN that you want Amazon Textract to publish the completion status \
         of the operation to."]
  job_tag : job_tag option;
      [@ocaml.doc
        "An identifier that you specify that's included in the completion notification published \
         to the Amazon SNS topic. For example, you can use \
         {!type-start_document_analysis_request.job_tag} to identify the type of document that the \
         completion notification corresponds to (such as a tax form or a receipt)."]
  client_request_token : client_request_token option;
      [@ocaml.doc
        "The idempotent token that you use to identify the start request. If you use the same \
         token with multiple [StartDocumentAnalysis] requests, the same {!type-job_id} is \
         returned. Use {!type-start_document_analysis_request.client_request_token} to prevent the \
         same job from being accidentally started more than once. For more information, see {{: \
         https://docs.aws.amazon.com/textract/latest/dg/api-async.html }Calling Amazon Textract \
         Asynchronous Operations}."]
  feature_types : feature_types;
      [@ocaml.doc
        "A list of the types of analysis to perform. Add TABLES to the list to return information \
         about the tables that are detected in the input document. Add FORMS to return detected \
         form data. To perform both types of analysis, add TABLES and FORMS to \
         {!type-start_document_analysis_request.feature_types}. All lines and words detected in \
         the document are included in the response (including text that isn't related to the value \
         of {!type-start_document_analysis_request.feature_types})."]
  document_location : document_location; [@ocaml.doc "The location of the document to be processed."]
}
[@@ocaml.doc ""]

type nonrec list_tags_for_resource_response = {
  tags : tag_map option;
      [@ocaml.doc "A set of tags (key-value pairs) that are part of the requested resource."]
}
[@@ocaml.doc ""]

type nonrec list_tags_for_resource_request = {
  resource_ar_n : amazon_resource_name;
      [@ocaml.doc "The Amazon Resource Name (ARN) that specifies the resource to list tags for."]
}
[@@ocaml.doc ""]

type nonrec adapter_version_status =
  | CREATION_IN_PROGRESS [@ocaml.doc ""]
  | CREATION_ERROR [@ocaml.doc ""]
  | DEPRECATED [@ocaml.doc ""]
  | AT_RISK [@ocaml.doc ""]
  | ACTIVE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec adapter_version_status_message = string [@@ocaml.doc ""]

type nonrec adapter_version_overview = {
  status_message : adapter_version_status_message option;
      [@ocaml.doc "A message explaining the status of a given adapter vesion."]
  status : adapter_version_status option;
      [@ocaml.doc "Contains information on the status of a given adapter version."]
  feature_types : feature_types option;
      [@ocaml.doc "The feature types that the adapter version is operating on."]
  creation_time : date_time option;
      [@ocaml.doc "The date and time that a given adapter version was created."]
  adapter_version : adapter_version option;
      [@ocaml.doc "An identified for a given adapter version."]
  adapter_id : adapter_id option;
      [@ocaml.doc "A unique identifier for the adapter associated with a given adapter version."]
}
[@@ocaml.doc
  "Summary info for an adapter version. Contains information on the AdapterId, AdapterVersion, \
   CreationTime, FeatureTypes, and Status."]

type nonrec adapter_version_list = adapter_version_overview list [@@ocaml.doc ""]

type nonrec pagination_token = string [@@ocaml.doc ""]

type nonrec list_adapter_versions_response = {
  next_token : pagination_token option;
      [@ocaml.doc "Identifies the next page of results to return when listing adapter versions."]
  adapter_versions : adapter_version_list option;
      [@ocaml.doc
        "Adapter versions that match the filtering criteria specified when calling ListAdapters."]
}
[@@ocaml.doc ""]

type nonrec max_results = int [@@ocaml.doc ""]

type nonrec list_adapter_versions_request = {
  next_token : pagination_token option;
      [@ocaml.doc "Identifies the next page of results to return when listing adapter versions."]
  max_results : max_results option;
      [@ocaml.doc "The maximum number of results to return when listing adapter versions."]
  before_creation_time : date_time option;
      [@ocaml.doc
        "Specifies the upper bound for the ListAdapterVersions operation. Ensures \
         ListAdapterVersions returns only adapter versions created after the specified creation \
         time."]
  after_creation_time : date_time option;
      [@ocaml.doc
        "Specifies the lower bound for the ListAdapterVersions operation. Ensures \
         ListAdapterVersions returns only adapter versions created after the specified creation \
         time."]
  adapter_id : adapter_id option;
      [@ocaml.doc
        "A string containing a unique ID for the adapter to match for when listing adapter \
         versions."]
}
[@@ocaml.doc ""]

type nonrec adapter_overview = {
  feature_types : feature_types option;
      [@ocaml.doc "The feature types that the adapter is operating on."]
  creation_time : date_time option; [@ocaml.doc "The date and time that the adapter was created."]
  adapter_name : adapter_name option; [@ocaml.doc "A string naming the adapter resource."]
  adapter_id : adapter_id option; [@ocaml.doc "A unique identifier for the adapter resource."]
}
[@@ocaml.doc
  "Contains information on the adapter, including the adapter ID, Name, Creation time, and feature \
   types."]

type nonrec adapter_list = adapter_overview list [@@ocaml.doc ""]

type nonrec list_adapters_response = {
  next_token : pagination_token option;
      [@ocaml.doc "Identifies the next page of results to return when listing adapters."]
  adapters : adapter_list option;
      [@ocaml.doc
        "A list of adapters that matches the filtering criteria specified when calling \
         ListAdapters."]
}
[@@ocaml.doc ""]

type nonrec list_adapters_request = {
  next_token : pagination_token option;
      [@ocaml.doc "Identifies the next page of results to return when listing adapters."]
  max_results : max_results option;
      [@ocaml.doc "The maximum number of results to return when listing adapters."]
  before_creation_time : date_time option;
      [@ocaml.doc
        "Specifies the upper bound for the ListAdapters operation. Ensures ListAdapters returns \
         only adapters created before the specified creation time."]
  after_creation_time : date_time option;
      [@ocaml.doc
        "Specifies the lower bound for the ListAdapters operation. Ensures ListAdapters returns \
         only adapters created after the specified creation time."]
}
[@@ocaml.doc ""]

type nonrec invalid_job_id_exception = {
  code : string_ option; [@ocaml.doc ""]
  message : string_ option; [@ocaml.doc ""]
}
[@@ocaml.doc "An invalid job identifier was passed to an asynchronous analysis operation."]

type nonrec document_metadata = {
  pages : u_integer option; [@ocaml.doc "The number of pages that are detected in the document."]
}
[@@ocaml.doc "Information about the input document."]

type nonrec job_status =
  | PARTIAL_SUCCESS [@ocaml.doc ""]
  | FAILED [@ocaml.doc ""]
  | SUCCEEDED [@ocaml.doc ""]
  | IN_PROGRESS [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec page_list = u_integer list [@@ocaml.doc ""]

type nonrec split_document = {
  pages : page_list option;
      [@ocaml.doc
        "An array of page numbers for a for a given document, ordered by logical boundary."]
  index : u_integer option;
      [@ocaml.doc "The index for a given document in a DocumentGroup of a specific Type."]
}
[@@ocaml.doc "Contains information about the pages of a document, defined by logical boundary."]

type nonrec split_document_list = split_document list [@@ocaml.doc ""]

type nonrec detected_signature = {
  page : u_integer option; [@ocaml.doc "The page a detected signature was found on."]
}
[@@ocaml.doc "A structure that holds information regarding a detected signature on a page."]

type nonrec detected_signature_list = detected_signature list [@@ocaml.doc ""]

type nonrec document_group = {
  undetected_signatures : undetected_signature_list option;
      [@ocaml.doc "A list of any expected signatures not found in a document group."]
  detected_signatures : detected_signature_list option;
      [@ocaml.doc "A list of the detected signatures found in a document group."]
  split_documents : split_document_list option;
      [@ocaml.doc
        "An array that contains information about the pages of a document, defined by logical \
         boundary."]
  type_ : non_empty_string option;
      [@ocaml.doc
        "The type of document that Amazon Textract has detected. See {{: \
         https://docs.aws.amazon.com/textract/latest/dg/lending-response-objects.html }Analyze \
         Lending Response Objects} for a list of all types returned by Textract."]
}
[@@ocaml.doc "Summary information about documents grouped by the same document type."]

type nonrec document_group_list = document_group list [@@ocaml.doc ""]

type nonrec lending_summary = {
  undetected_document_types : undetected_document_type_list option;
      [@ocaml.doc "UndetectedDocumentTypes."]
  document_groups : document_group_list option;
      [@ocaml.doc "Contains an array of all DocumentGroup objects."]
}
[@@ocaml.doc "Contains information regarding DocumentGroups and UndetectedDocumentTypes."]

type nonrec status_message = string [@@ocaml.doc ""]

type nonrec get_lending_analysis_summary_response = {
  analyze_lending_model_version : string_ option;
      [@ocaml.doc "The current model version of the Analyze Lending API."]
  status_message : status_message option;
      [@ocaml.doc
        "Returns if the lending analysis could not be completed. Contains explanation for what \
         error occurred."]
  warnings : warnings option;
      [@ocaml.doc "A list of warnings that occurred during the lending analysis operation."]
  summary : lending_summary option;
      [@ocaml.doc "Contains summary information for documents grouped by type."]
  job_status : job_status option; [@ocaml.doc "The current status of the lending analysis job."]
  document_metadata : document_metadata option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec get_lending_analysis_summary_request = {
  job_id : job_id;
      [@ocaml.doc
        "A unique identifier for the lending or text-detection job. The \
         {!type-get_lending_analysis_summary_request.job_id} is returned from \
         StartLendingAnalysis. A {!type-get_lending_analysis_summary_request.job_id} value is only \
         valid for 7 days."]
}
[@@ocaml.doc ""]

type nonrec percent = float [@@ocaml.doc ""]

type nonrec prediction = {
  confidence : percent option; [@ocaml.doc "Amazon Textract's confidence in its predicted value."]
  value : non_empty_string option; [@ocaml.doc "The predicted value of a detected object."]
}
[@@ocaml.doc
  "Contains information regarding predicted values returned by Amazon Textract operations, \
   including the predicted value and the confidence in the predicted value."]

type nonrec prediction_list = prediction list [@@ocaml.doc ""]

type nonrec page_classification = {
  page_number : prediction_list;
      [@ocaml.doc
        "The page number the value was detected on, relative to Amazon Textract's starting \
         position."]
  page_type : prediction_list;
      [@ocaml.doc
        "The class, or document type, assigned to a detected Page object. The class, or document \
         type, assigned to a detected Page object."]
}
[@@ocaml.doc
  "The class assigned to a Page object detected in an input document. Contains information \
   regarding the predicted type/class of a document's page and the page number that the Page \
   object was detected on."]

type nonrec selection_status = NOT_SELECTED [@ocaml.doc ""] | SELECTED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec float_ = float [@@ocaml.doc ""]

type nonrec bounding_box = {
  top : float_ option;
      [@ocaml.doc
        "The top coordinate of the bounding box as a ratio of overall document page height."]
  left : float_ option;
      [@ocaml.doc
        "The left coordinate of the bounding box as a ratio of overall document page width."]
  height : float_ option;
      [@ocaml.doc "The height of the bounding box as a ratio of the overall document page height."]
  width : float_ option;
      [@ocaml.doc "The width of the bounding box as a ratio of the overall document page width."]
}
[@@ocaml.doc
  "The bounding box around the detected page, text, key-value pair, table, table cell, or \
   selection element on a document page. The [left] (x-coordinate) and [top] (y-coordinate) are \
   coordinates that represent the top and left sides of the bounding box. Note that the upper-left \
   corner of the image is the origin (0,0). \n\n\
  \ The [top] and [left] values returned are ratios of the overall document page size. For \
   example, if the input image is 700 x 200 pixels, and the top-left coordinate of the bounding \
   box is 350 x 50 pixels, the API returns a [left] value of 0.5 (350/700) and a [top] value of \
   0.25 (50/200).\n\n\
  \ The [width] and [height] values represent the dimensions of the bounding box as a ratio of the \
   overall document page dimension. For example, if the document page size is 700 x 200 pixels, \
   and the bounding box width is 70 pixels, the width returned is 0.1."]

type nonrec point = {
  y : float_ option; [@ocaml.doc "The value of the Y coordinate for a point on a {!type-polygon}."]
  x : float_ option; [@ocaml.doc "The value of the X coordinate for a point on a {!type-polygon}."]
}
[@@ocaml.doc
  "The X and Y coordinates of a point on a document page. The X and Y values that are returned are \
   ratios of the overall document page size. For example, if the input document is 700 x 200 and \
   the operation returns X=0.5 and Y=0.25, then the point is at the (350,50) pixel coordinate on \
   the document page.\n\n\
  \ An array of {!type-point} objects, {!type-polygon}, is returned by [DetectDocumentText]. \
   {!type-polygon} represents a fine-grained polygon around detected text. For more information, \
   see Geometry in the Amazon Textract Developer Guide."]

type nonrec polygon = point list [@@ocaml.doc ""]

type nonrec angle = float [@@ocaml.doc ""]

type nonrec geometry = {
  rotation_angle : angle option;
      [@ocaml.doc "Provides a numerical value corresponding to the rotation of the text."]
  polygon : polygon option;
      [@ocaml.doc "Within the bounding box, a fine-grained polygon around the recognized item."]
  bounding_box : bounding_box option;
      [@ocaml.doc
        "An axis-aligned coarse representation of the location of the recognized item on the \
         document page."]
}
[@@ocaml.doc
  "Information about where the following items are located on a document page: detected page, \
   text, key-value pairs, tables, table cells, and selection elements."]

type nonrec lending_detection = {
  confidence : percent option;
      [@ocaml.doc "The confidence level for the text of a detected value in a lending document."]
  geometry : geometry option; [@ocaml.doc ""]
  selection_status : selection_status option;
      [@ocaml.doc
        "The selection status of a selection element, such as an option button or check box."]
  text : string_ option;
      [@ocaml.doc "The text extracted for a detected value in a lending document."]
}
[@@ocaml.doc "The results extracted for a lending document."]

type nonrec lending_detection_list = lending_detection list [@@ocaml.doc ""]

type nonrec lending_field = {
  value_detections : lending_detection_list option;
      [@ocaml.doc "An array of LendingDetection objects."]
  key_detection : lending_detection option; [@ocaml.doc ""]
  type_ : string_ option; [@ocaml.doc "The type of the lending document."]
}
[@@ocaml.doc
  "Holds the normalized key-value pairs returned by AnalyzeDocument, including the document type, \
   detected text, and geometry."]

type nonrec lending_field_list = lending_field list [@@ocaml.doc ""]

type nonrec signature_detection = {
  geometry : geometry option; [@ocaml.doc ""]
  confidence : percent option;
      [@ocaml.doc
        "The confidence, from 0 to 100, in the predicted values for a detected signature."]
}
[@@ocaml.doc "Information regarding a detected signature on a page."]

type nonrec signature_detection_list = signature_detection list [@@ocaml.doc ""]

type nonrec lending_document = {
  signature_detections : signature_detection_list option;
      [@ocaml.doc "A list of signatures detected in a lending document."]
  lending_fields : lending_field_list option; [@ocaml.doc "An array of LendingField objects."]
}
[@@ocaml.doc "Holds the structured data returned by AnalyzeDocument for lending documents."]

type nonrec expense_type = {
  confidence : percent option; [@ocaml.doc "The confidence of accuracy, as a percentage."]
  text : string_ option; [@ocaml.doc "The word or line of text detected by Amazon Textract."]
}
[@@ocaml.doc "An object used to store information about the Type detected by Amazon Textract."]

type nonrec expense_detection = {
  confidence : percent option; [@ocaml.doc "The confidence in detection, as a percentage"]
  geometry : geometry option; [@ocaml.doc ""]
  text : string_ option; [@ocaml.doc "The word or line of text recognized by Amazon Textract"]
}
[@@ocaml.doc
  "An object used to store information about the Value or Label detected by Amazon Textract."]

type nonrec expense_currency = {
  confidence : percent option; [@ocaml.doc "Percentage confideence in the detected currency."]
  code : string_ option;
      [@ocaml.doc
        "Currency code for detected currency. the current supported codes are:\n\n\
        \ \n\
         {ul {- USD} {- EUR} {- GBP} {- CAD} {- INR} {- JPY} {- CHF} {- AUD} {- CNY} {- BZR} {- \
         SEK} {- HKD}}"]
}
[@@ocaml.doc "Returns the kind of currency detected."]

type nonrec string_list = string_ list [@@ocaml.doc ""]

type nonrec expense_group_property = {
  id : string_ option;
      [@ocaml.doc "Provides a group Id number, which will be the same for each in the group."]
  types : string_list option;
      [@ocaml.doc "Informs you on whether the expense group is a name or an address."]
}
[@@ocaml.doc
  "Shows the group that a certain key belongs to. This helps differentiate between names and \
   addresses for different organizations, that can be hard to determine via JSON response."]

type nonrec expense_group_property_list = expense_group_property list [@@ocaml.doc ""]

type nonrec expense_field = {
  group_properties : expense_group_property_list option;
      [@ocaml.doc
        "Shows which group a response object belongs to, such as whether an address line belongs \
         to the vendor's address or the recipent's address."]
  currency : expense_currency option;
      [@ocaml.doc
        "Shows the kind of currency, both the code and confidence associated with any monatary \
         value detected."]
  page_number : u_integer option; [@ocaml.doc "The page number the value was detected on."]
  value_detection : expense_detection option;
      [@ocaml.doc "The value of a detected element. Present in explicit and implicit elements."]
  label_detection : expense_detection option;
      [@ocaml.doc "The explicitly stated label of a detected element."]
  type_ : expense_type option;
      [@ocaml.doc
        "The implied label of a detected element. Present alongside LabelDetection for explicit \
         elements."]
}
[@@ocaml.doc
  "Breakdown of detected information, seperated into the catagories Type, LabelDetection, and \
   ValueDetection"]

type nonrec expense_field_list = expense_field list [@@ocaml.doc ""]

type nonrec line_item_fields = {
  line_item_expense_fields : expense_field_list option;
      [@ocaml.doc "ExpenseFields used to show information from detected lines on a table."]
}
[@@ocaml.doc
  "A structure that holds information about the different lines found in a document's tables."]

type nonrec line_item_list = line_item_fields list [@@ocaml.doc ""]

type nonrec line_item_group = {
  line_items : line_item_list option;
      [@ocaml.doc "The breakdown of information on a particular line of a table."]
  line_item_group_index : u_integer option;
      [@ocaml.doc
        "The number used to identify a specific table in a document. The first table encountered \
         will have a LineItemGroupIndex of 1, the second 2, etc."]
}
[@@ocaml.doc
  "A grouping of tables which contain LineItems, with each table identified by the table's \
   {!type-line_item_group.line_item_group_index}."]

type nonrec line_item_group_list = line_item_group list [@@ocaml.doc ""]

type nonrec block_type =
  | LAYOUT_KEY_VALUE [@ocaml.doc ""]
  | LAYOUT_TABLE [@ocaml.doc ""]
  | LAYOUT_FIGURE [@ocaml.doc ""]
  | LAYOUT_LIST [@ocaml.doc ""]
  | LAYOUT_PAGE_NUMBER [@ocaml.doc ""]
  | LAYOUT_SECTION_HEADER [@ocaml.doc ""]
  | LAYOUT_FOOTER [@ocaml.doc ""]
  | LAYOUT_HEADER [@ocaml.doc ""]
  | LAYOUT_TITLE [@ocaml.doc ""]
  | LAYOUT_TEXT [@ocaml.doc ""]
  | TABLE_FOOTER [@ocaml.doc ""]
  | TABLE_TITLE [@ocaml.doc ""]
  | SIGNATURE [@ocaml.doc ""]
  | QUERY_RESULT [@ocaml.doc ""]
  | QUERY [@ocaml.doc ""]
  | TITLE [@ocaml.doc ""]
  | MERGED_CELL [@ocaml.doc ""]
  | SELECTION_ELEMENT [@ocaml.doc ""]
  | CELL [@ocaml.doc ""]
  | TABLE [@ocaml.doc ""]
  | WORD [@ocaml.doc ""]
  | LINE [@ocaml.doc ""]
  | PAGE [@ocaml.doc ""]
  | KEY_VALUE_SET [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec text_type = PRINTED [@ocaml.doc ""] | HANDWRITING [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec relationship_type =
  | TABLE_FOOTER [@ocaml.doc ""]
  | TABLE_TITLE [@ocaml.doc ""]
  | TABLE [@ocaml.doc ""]
  | ANSWER [@ocaml.doc ""]
  | TITLE [@ocaml.doc ""]
  | MERGED_CELL [@ocaml.doc ""]
  | COMPLEX_FEATURES [@ocaml.doc ""]
  | CHILD [@ocaml.doc ""]
  | VALUE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec id_list = non_empty_string list [@@ocaml.doc ""]

type nonrec relationship = {
  ids : id_list option;
      [@ocaml.doc
        "An array of IDs for related blocks. You can get the type of the relationship from the \
         {!type-relationship.type_} element."]
  type_ : relationship_type option;
      [@ocaml.doc
        "The type of relationship between the blocks in the IDs array and the current block. The \
         following list describes the relationship types that can be returned. \n\n\
        \ \n\
         {ul {- {i VALUE} - A list that contains the ID of the VALUE block that's associated with \
         the KEY of a key-value pair.} {- {i CHILD} - A list of IDs that identify blocks found \
         within the current block object. For example, WORD blocks have a CHILD relationship to \
         the LINE block type.} {- {i MERGED_CELL} - A list of IDs that identify each of the \
         MERGED_CELL block types in a table.} {- {i ANSWER} - A list that contains the ID of the \
         QUERY_RESULT block that\226\128\153s associated with the corresponding QUERY block.} {- \
         {i TABLE} - A list of IDs that identify associated TABLE block types.} {- {i TABLE_TITLE} \
         - A list that contains the ID for the TABLE_TITLE block type in a table.} {- {i \
         TABLE_FOOTER} - A list of IDs that identify the TABLE_FOOTER block types in a table.}}"]
}
[@@ocaml.doc
  "Information about how blocks are related to each other. A {!type-block} object contains 0 or \
   more [Relation] objects in a list, [Relationships]. For more information, see {!type-block}.\n\n\
  \ The {!type-relationship.type_} element provides the type of the relationship for all blocks in \
   the [IDs] array."]

type nonrec relationship_list = relationship list [@@ocaml.doc ""]

type nonrec entity_type =
  | SEMI_STRUCTURED_TABLE [@ocaml.doc ""]
  | STRUCTURED_TABLE [@ocaml.doc ""]
  | TABLE_SUMMARY [@ocaml.doc ""]
  | TABLE_SECTION_TITLE [@ocaml.doc ""]
  | TABLE_FOOTER [@ocaml.doc ""]
  | TABLE_TITLE [@ocaml.doc ""]
  | COLUMN_HEADER [@ocaml.doc ""]
  | VALUE [@ocaml.doc ""]
  | KEY [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec entity_types = entity_type list [@@ocaml.doc ""]

type nonrec block = {
  query : query option; [@ocaml.doc ""]
  page : u_integer option;
      [@ocaml.doc
        "The page on which a block was detected. {!type-block.page} is returned by synchronous and \
         asynchronous operations. Page values greater than 1 are only returned for multipage \
         documents that are in PDF or TIFF format. A scanned image (JPEG/PNG) provided to an \
         asynchronous operation, even if it contains multiple document pages, is considered a \
         single-page document. This means that for scanned images the value of {!type-block.page} \
         is always 1."]
  selection_status : selection_status option;
      [@ocaml.doc
        "The selection status of a selection element, such as an option button or check box."]
  entity_types : entity_types option;
      [@ocaml.doc
        "The type of entity. \n\n\
        \ The following entity types can be returned by FORMS analysis:\n\n\
        \ \n\
         {ul {- {i KEY} - An identifier for a field on the document.} {- {i VALUE} - The field \
         text.}}\n\
        \ The following entity types can be returned by TABLES analysis:\n\n\
        \ \n\
         {ul {- {i COLUMN_HEADER} - Identifies a cell that is a header of a column.} {- {i \
         TABLE_TITLE} - Identifies a cell that is a title within the table.} {- {i \
         TABLE_SECTION_TITLE} - Identifies a cell that is a title of a section within a table. A \
         section title is a cell that typically spans an entire row above a section.} {- {i \
         TABLE_FOOTER} - Identifies a cell that is a footer of a table.} {- {i TABLE_SUMMARY} - \
         Identifies a summary cell of a table. A summary cell can be a row of a table or an \
         additional, smaller table that contains summary information for another table.} {- {i \
         STRUCTURED_TABLE } - Identifies a table with column headers where the content of each row \
         corresponds to the headers.} {- {i SEMI_STRUCTURED_TABLE} - Identifies a non-structured \
         table.}}\n\
        \  {!type-block.entity_types} isn't returned by [DetectDocumentText] and \
         [GetDocumentTextDetection]."]
  relationships : relationship_list option;
      [@ocaml.doc
        "A list of relationship objects that describe how blocks are related to each other. For \
         example, a LINE block object contains a CHILD relationship type with the WORD blocks that \
         make up the line of text. There aren't Relationship objects in the list for relationships \
         that don't exist, such as when the current block has no child blocks."]
  id : non_empty_string option;
      [@ocaml.doc
        "The identifier for the recognized text. The identifier is only unique for a single \
         operation."]
  geometry : geometry option;
      [@ocaml.doc
        "The location of the recognized text on the image. It includes an axis-aligned, coarse \
         bounding box that surrounds the text, and a finer-grain polygon for more accurate spatial \
         information."]
  column_span : u_integer option;
      [@ocaml.doc
        "The number of columns that a table cell spans. {!type-block.column_span} isn't returned \
         by [DetectDocumentText] and [GetDocumentTextDetection]."]
  row_span : u_integer option;
      [@ocaml.doc
        "The number of rows that a table cell spans. {!type-block.row_span} isn't returned by \
         [DetectDocumentText] and [GetDocumentTextDetection]."]
  column_index : u_integer option;
      [@ocaml.doc
        "The column in which a table cell appears. The first column position is 1. \
         {!type-block.column_index} isn't returned by [DetectDocumentText] and \
         [GetDocumentTextDetection]."]
  row_index : u_integer option;
      [@ocaml.doc
        "The row in which a table cell is located. The first row position is 1. \
         {!type-block.row_index} isn't returned by [DetectDocumentText] and \
         [GetDocumentTextDetection]."]
  text_type : text_type option;
      [@ocaml.doc
        "The kind of text that Amazon Textract has detected. Can check for handwritten text and \
         printed text."]
  text : string_ option;
      [@ocaml.doc "The word or line of text that's recognized by Amazon Textract."]
  confidence : percent option;
      [@ocaml.doc
        "The confidence score that Amazon Textract has in the accuracy of the recognized text and \
         the accuracy of the geometry points around the recognized text."]
  block_type : block_type option;
      [@ocaml.doc
        "The type of text item that's recognized. In operations for text detection, the following \
         types are returned:\n\n\
        \ \n\
         {ul {- {i PAGE} - Contains a list of the LINE {!type-block} objects that are detected on \
         a document page.} {- {i WORD} - A word detected on a document page. A word is one or more \
         ISO basic Latin script characters that aren't separated by spaces.} {- {i LINE} - A \
         string of space-delimited, contiguous words that are detected on a document page.}}\n\
        \ In text analysis operations, the following types are returned:\n\n\
        \ \n\
         {ul {- {i PAGE} - Contains a list of child {!type-block} objects that are detected on a \
         document page.} {- {i KEY_VALUE_SET} - Stores the KEY and VALUE {!type-block} objects for \
         linked text that's detected on a document page. Use the {!type-entity_type} field to \
         determine if a KEY_VALUE_SET object is a KEY {!type-block} object or a VALUE \
         {!type-block} object.} {- {i WORD} - A word that's detected on a document page. A word is \
         one or more ISO basic Latin script characters that aren't separated by spaces.} {- {i \
         LINE} - A string of tab-delimited, contiguous words that are detected on a document \
         page.} {- {i TABLE} - A table that's detected on a document page. A table is grid-based \
         information with two or more rows or columns, with a cell span of one row and one column \
         each.} {- {i TABLE_TITLE} - The title of a table. A title is typically a line of text \
         above or below a table, or embedded as the first row of a table.} {- {i TABLE_FOOTER} - \
         The footer associated with a table. A footer is typically a line or lines of text below a \
         table or embedded as the last row of a table.} {- {i CELL} - A cell within a detected \
         table. The cell is the parent of the block that contains the text in the cell.} {- {i \
         MERGED_CELL} - A cell in a table whose content spans more than one row or column. The \
         {!type-block.relationships} array for this cell contain data from individual cells.} {- \
         {i SELECTION_ELEMENT} - A selection element such as an option button (radio button) or a \
         check box that's detected on a document page. Use the value of \
         {!type-block.selection_status} to determine the status of the selection element.} {- {i \
         SIGNATURE} - The location and confidence score of a signature detected on a document \
         page. Can be returned as part of a Key-Value pair or a detected cell.} {- {i QUERY} - A \
         question asked during the call of AnalyzeDocument. Contains an alias and an ID that \
         attaches it to its answer.} {- {i QUERY_RESULT} - A response to a question asked during \
         the call of analyze document. Comes with an alias and ID for ease of locating in a \
         response. Also contains location and confidence score.}}\n\
        \ The following BlockTypes are only returned for Amazon Textract Layout.\n\n\
        \ \n\
         {ul {- [LAYOUT_TITLE] - The main title of the document.} {- [LAYOUT_HEADER] - Text \
         located in the top margin of the document.} {- [LAYOUT_FOOTER] - Text located in the \
         bottom margin of the document.} {- [LAYOUT_SECTION_HEADER] - The titles of sections \
         within a document.} {- [LAYOUT_PAGE_NUMBER] - The page number of the documents.} {- \
         [LAYOUT_LIST] - Any information grouped together in list form.} {- [LAYOUT_FIGURE] - \
         Indicates the location of an image in a document.} {- [LAYOUT_TABLE] - Indicates the \
         location of a table in the document.} {- [LAYOUT_KEY_VALUE] - Indicates the location of \
         form key-values in a document.} {- [LAYOUT_TEXT] - Text that is present typically as a \
         part of paragraphs in documents.}}"]
}
[@@ocaml.doc
  "A {!type-block} represents items that are recognized in a document within a group of pixels \
   close to each other. The information returned in a {!type-block} object depends on the type of \
   operation. In text detection for documents (for example [DetectDocumentText]), you get \
   information about the detected words and lines of text. In text analysis (for example \
   [AnalyzeDocument]), you can also get information about the fields, tables, and selection \
   elements that are detected in the document.\n\n\
  \ An array of {!type-block} objects is returned by both synchronous and asynchronous operations. \
   In synchronous operations, such as [DetectDocumentText], the array of {!type-block} objects is \
   the entire set of results. In asynchronous operations, such as [GetDocumentAnalysis], the array \
   is returned over one or more responses.\n\n\
  \ For more information, see {{: https://docs.aws.amazon.com/textract/latest/dg/how-it-works.html \
   }How Amazon Textract Works}."]

type nonrec block_list = block list [@@ocaml.doc ""]

type nonrec expense_document = {
  blocks : block_list option;
      [@ocaml.doc
        "This is a block object, the same as reported when DetectDocumentText is run on a \
         document. It provides word level recognition of text."]
  line_item_groups : line_item_group_list option;
      [@ocaml.doc "Information detected on each table of a document, seperated into [LineItems]."]
  summary_fields : expense_field_list option;
      [@ocaml.doc "Any information found outside of a table by Amazon Textract."]
  expense_index : u_integer option;
      [@ocaml.doc
        "Denotes which invoice or receipt in the document the information is coming from. First \
         document will be 1, the second 2, and so on."]
}
[@@ocaml.doc "The structure holding all the information returned by AnalyzeExpense"]

type nonrec normalized_value = {
  value_type : value_type option;
      [@ocaml.doc "The normalized type of the value detected. In this case, DATE."]
  value : string_ option;
      [@ocaml.doc "The value of the date, written as Year-Month-DayTHour:Minute:Second."]
}
[@@ocaml.doc
  "Contains information relating to dates in a document, including the type of value, and the \
   value."]

type nonrec analyze_id_detections = {
  confidence : percent option; [@ocaml.doc "The confidence score of the detected text."]
  normalized_value : normalized_value option;
      [@ocaml.doc
        "Only returned for dates, returns the type of value detected and the date written in a \
         more machine readable way."]
  text : string_; [@ocaml.doc "Text of either the normalized field or value associated with it."]
}
[@@ocaml.doc "Used to contain the information detected by an AnalyzeID operation."]

type nonrec identity_document_field = {
  value_detection : analyze_id_detections option; [@ocaml.doc ""]
  type_ : analyze_id_detections option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "Structure containing both the normalized type of the extracted information and the text \
   associated with it. These are extracted as Type and Value respectively."]

type nonrec identity_document_field_list = identity_document_field list [@@ocaml.doc ""]

type nonrec identity_document = {
  blocks : block_list option;
      [@ocaml.doc "Individual word recognition, as returned by document detection."]
  identity_document_fields : identity_document_field_list option;
      [@ocaml.doc
        "The structure used to record information extracted from identity documents. Contains both \
         normalized field and value of the extracted text."]
  document_index : u_integer option;
      [@ocaml.doc
        "Denotes the placement of a document in the IdentityDocument list. The first document is \
         marked 1, the second 2 and so on."]
}
[@@ocaml.doc "The structure that lists each document processed in an AnalyzeID operation."]

type nonrec extraction = {
  identity_document : identity_document option; [@ocaml.doc ""]
  expense_document : expense_document option; [@ocaml.doc ""]
  lending_document : lending_document option;
      [@ocaml.doc "Holds the structured data returned by AnalyzeDocument for lending documents."]
}
[@@ocaml.doc
  "Contains information extracted by an analysis operation after using StartLendingAnalysis."]

type nonrec extraction_list = extraction list [@@ocaml.doc ""]

type nonrec lending_result = {
  extractions : extraction_list option;
      [@ocaml.doc
        "An array of Extraction to hold structured data. e.g. normalized key value pairs instead \
         of raw OCR detections ."]
  page_classification : page_classification option;
      [@ocaml.doc "The classifier result for a given page."]
  page : u_integer option;
      [@ocaml.doc "The page number for a page, with regard to whole submission."]
}
[@@ocaml.doc "Contains the detections for each page analyzed through the Analyze Lending API."]

type nonrec lending_result_list = lending_result list [@@ocaml.doc ""]

type nonrec get_lending_analysis_response = {
  analyze_lending_model_version : string_ option;
      [@ocaml.doc "The current model version of the Analyze Lending API."]
  status_message : status_message option;
      [@ocaml.doc
        "Returns if the lending analysis job could not be completed. Contains explanation for what \
         error occurred."]
  warnings : warnings option;
      [@ocaml.doc "A list of warnings that occurred during the lending analysis operation."]
  results : lending_result_list option;
      [@ocaml.doc
        "Holds the information returned by one of AmazonTextract's document analysis operations \
         for the pinstripe."]
  next_token : pagination_token option;
      [@ocaml.doc
        "If the response is truncated, Amazon Textract returns this token. You can use this token \
         in the subsequent request to retrieve the next set of lending results."]
  job_status : job_status option; [@ocaml.doc "The current status of the lending analysis job."]
  document_metadata : document_metadata option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec get_lending_analysis_request = {
  next_token : pagination_token option;
      [@ocaml.doc
        "If the previous response was incomplete, Amazon Textract returns a pagination token in \
         the response. You can use this pagination token to retrieve the next set of lending \
         results."]
  max_results : max_results option;
      [@ocaml.doc
        "The maximum number of results to return per paginated call. The largest value that you \
         can specify is 30. If you specify a value greater than 30, a maximum of 30 results is \
         returned. The default value is 30."]
  job_id : job_id;
      [@ocaml.doc
        "A unique identifier for the lending or text-detection job. The \
         {!type-get_lending_analysis_request.job_id} is returned from [StartLendingAnalysis]. A \
         {!type-get_lending_analysis_request.job_id} value is only valid for 7 days."]
}
[@@ocaml.doc ""]

type nonrec expense_document_list = expense_document list [@@ocaml.doc ""]

type nonrec get_expense_analysis_response = {
  analyze_expense_model_version : string_ option;
      [@ocaml.doc "The current model version of AnalyzeExpense."]
  status_message : status_message option;
      [@ocaml.doc
        "Returns if the detection job could not be completed. Contains explanation for what error \
         occured."]
  warnings : warnings option;
      [@ocaml.doc
        "A list of warnings that occurred during the text-detection operation for the document."]
  expense_documents : expense_document_list option;
      [@ocaml.doc "The expenses detected by Amazon Textract."]
  next_token : pagination_token option;
      [@ocaml.doc
        "If the response is truncated, Amazon Textract returns this token. You can use this token \
         in the subsequent request to retrieve the next set of text-detection results."]
  job_status : job_status option; [@ocaml.doc "The current status of the text detection job."]
  document_metadata : document_metadata option;
      [@ocaml.doc
        "Information about a document that Amazon Textract processed. \
         {!type-get_expense_analysis_response.document_metadata} is returned in every page of \
         paginated responses from an Amazon Textract operation."]
}
[@@ocaml.doc ""]

type nonrec get_expense_analysis_request = {
  next_token : pagination_token option;
      [@ocaml.doc
        "If the previous response was incomplete (because there are more blocks to retrieve), \
         Amazon Textract returns a pagination token in the response. You can use this pagination \
         token to retrieve the next set of blocks."]
  max_results : max_results option;
      [@ocaml.doc
        "The maximum number of results to return per paginated call. The largest value you can \
         specify is 20. If you specify a value greater than 20, a maximum of 20 results is \
         returned. The default value is 20."]
  job_id : job_id;
      [@ocaml.doc
        "A unique identifier for the text detection job. The \
         {!type-get_expense_analysis_request.job_id} is returned from [StartExpenseAnalysis]. A \
         {!type-get_expense_analysis_request.job_id} value is only valid for 7 days."]
}
[@@ocaml.doc ""]

type nonrec get_document_text_detection_response = {
  detect_document_text_model_version : string_ option; [@ocaml.doc ""]
  status_message : status_message option;
      [@ocaml.doc
        "Returns if the detection job could not be completed. Contains explanation for what error \
         occured."]
  warnings : warnings option;
      [@ocaml.doc
        "A list of warnings that occurred during the text-detection operation for the document."]
  blocks : block_list option; [@ocaml.doc "The results of the text-detection operation."]
  next_token : pagination_token option;
      [@ocaml.doc
        "If the response is truncated, Amazon Textract returns this token. You can use this token \
         in the subsequent request to retrieve the next set of text-detection results."]
  job_status : job_status option; [@ocaml.doc "The current status of the text detection job."]
  document_metadata : document_metadata option;
      [@ocaml.doc
        "Information about a document that Amazon Textract processed. \
         {!type-get_document_text_detection_response.document_metadata} is returned in every page \
         of paginated responses from an Amazon Textract video operation."]
}
[@@ocaml.doc ""]

type nonrec get_document_text_detection_request = {
  next_token : pagination_token option;
      [@ocaml.doc
        "If the previous response was incomplete (because there are more blocks to retrieve), \
         Amazon Textract returns a pagination token in the response. You can use this pagination \
         token to retrieve the next set of blocks."]
  max_results : max_results option;
      [@ocaml.doc
        "The maximum number of results to return per paginated call. The largest value you can \
         specify is 1,000. If you specify a value greater than 1,000, a maximum of 1,000 results \
         is returned. The default value is 1,000."]
  job_id : job_id;
      [@ocaml.doc
        "A unique identifier for the text detection job. The \
         {!type-get_document_text_detection_request.job_id} is returned from \
         [StartDocumentTextDetection]. A {!type-get_document_text_detection_request.job_id} value \
         is only valid for 7 days."]
}
[@@ocaml.doc ""]

type nonrec get_document_analysis_response = {
  analyze_document_model_version : string_ option; [@ocaml.doc ""]
  status_message : status_message option;
      [@ocaml.doc
        "Returns if the detection job could not be completed. Contains explanation for what error \
         occured."]
  warnings : warnings option;
      [@ocaml.doc "A list of warnings that occurred during the document-analysis operation."]
  blocks : block_list option; [@ocaml.doc "The results of the text-analysis operation."]
  next_token : pagination_token option;
      [@ocaml.doc
        "If the response is truncated, Amazon Textract returns this token. You can use this token \
         in the subsequent request to retrieve the next set of text detection results."]
  job_status : job_status option; [@ocaml.doc "The current status of the text detection job."]
  document_metadata : document_metadata option;
      [@ocaml.doc
        "Information about a document that Amazon Textract processed. \
         {!type-get_document_analysis_response.document_metadata} is returned in every page of \
         paginated responses from an Amazon Textract video operation."]
}
[@@ocaml.doc ""]

type nonrec get_document_analysis_request = {
  next_token : pagination_token option;
      [@ocaml.doc
        "If the previous response was incomplete (because there are more blocks to retrieve), \
         Amazon Textract returns a pagination token in the response. You can use this pagination \
         token to retrieve the next set of blocks."]
  max_results : max_results option;
      [@ocaml.doc
        "The maximum number of results to return per paginated call. The largest value that you \
         can specify is 1,000. If you specify a value greater than 1,000, a maximum of 1,000 \
         results is returned. The default value is 1,000."]
  job_id : job_id;
      [@ocaml.doc
        "A unique identifier for the text-detection job. The \
         {!type-get_document_analysis_request.job_id} is returned from [StartDocumentAnalysis]. A \
         {!type-get_document_analysis_request.job_id} value is only valid for 7 days."]
}
[@@ocaml.doc ""]

type nonrec adapter_version_dataset_config = {
  manifest_s3_object : s3_object option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The dataset configuration options for a given version of an adapter. Can include an Amazon S3 \
   bucket if specified."]

type nonrec evaluation_metric = {
  recall : float_ option; [@ocaml.doc "The Recall score for an adapter version."]
  precision : float_ option; [@ocaml.doc "The Precision score for an adapter version."]
  f1_score : float_ option; [@ocaml.doc "The F1 score for an adapter version."]
}
[@@ocaml.doc "The evaluation metrics (F1 score, Precision, and Recall) for an adapter version."]

type nonrec adapter_version_evaluation_metric = {
  feature_type : feature_type option;
      [@ocaml.doc "Indicates the feature type being analyzed by a given adapter version."]
  adapter_version : evaluation_metric option;
      [@ocaml.doc "The F1 score, precision, and recall metrics for the baseline model."]
  baseline : evaluation_metric option;
      [@ocaml.doc "The F1 score, precision, and recall metrics for the baseline model."]
}
[@@ocaml.doc
  "Contains information on the metrics used to evalute the peformance of a given adapter version. \
   Includes data for baseline model performance and individual adapter version perfromance."]

type nonrec adapter_version_evaluation_metrics = adapter_version_evaluation_metric list
[@@ocaml.doc ""]

type nonrec get_adapter_version_response = {
  tags : tag_map option;
      [@ocaml.doc "A set of tags (key-value pairs) that are associated with the adapter version."]
  evaluation_metrics : adapter_version_evaluation_metrics option;
      [@ocaml.doc
        "The evaluation metrics (F1 score, Precision, and Recall) for the requested version, \
         grouped by baseline metrics and adapter version."]
  output_config : output_config option; [@ocaml.doc ""]
  kms_key_id : kms_key_id option;
      [@ocaml.doc
        "The identifier for your AWS Key Management Service key (AWS KMS key). Used to encrypt \
         your documents."]
  dataset_config : adapter_version_dataset_config option;
      [@ocaml.doc
        "Specifies a dataset used to train a new adapter version. Takes a ManifestS3Objec as the \
         value."]
  status_message : adapter_version_status_message option;
      [@ocaml.doc "A message that describes the status of the requested adapter version."]
  status : adapter_version_status option;
      [@ocaml.doc "The status of the adapter version that has been requested."]
  feature_types : feature_types option;
      [@ocaml.doc "List of the targeted feature types for the requested adapter version."]
  creation_time : date_time option; [@ocaml.doc "The time that the adapter version was created."]
  adapter_version : adapter_version option;
      [@ocaml.doc "A string containing the adapter version that has been retrieved."]
  adapter_id : adapter_id option;
      [@ocaml.doc "A string containing a unique ID for the adapter version being retrieved."]
}
[@@ocaml.doc ""]

type nonrec get_adapter_version_request = {
  adapter_version : adapter_version;
      [@ocaml.doc "A string specifying the adapter version you want to retrieve information for."]
  adapter_id : adapter_id;
      [@ocaml.doc
        "A string specifying a unique ID for the adapter version you want to retrieve information \
         for."]
}
[@@ocaml.doc ""]

type nonrec get_adapter_response = {
  tags : tag_map option;
      [@ocaml.doc
        "A set of tags (key-value pairs) associated with the adapter that has been retrieved."]
  auto_update : auto_update option;
      [@ocaml.doc "Binary value indicating if the adapter is being automatically updated or not."]
  feature_types : feature_types option;
      [@ocaml.doc "List of the targeted feature types for the requested adapter."]
  description : adapter_description option;
      [@ocaml.doc "The description for the requested adapter."]
  creation_time : date_time option;
      [@ocaml.doc "The date and time the requested adapter was created at."]
  adapter_name : adapter_name option; [@ocaml.doc "The name of the requested adapter."]
  adapter_id : adapter_id option;
      [@ocaml.doc "A string identifying the adapter that information has been retrieved for."]
}
[@@ocaml.doc ""]

type nonrec get_adapter_request = {
  adapter_id : adapter_id; [@ocaml.doc "A string containing a unique ID for the adapter."]
}
[@@ocaml.doc ""]

type nonrec detect_document_text_response = {
  detect_document_text_model_version : string_ option; [@ocaml.doc ""]
  blocks : block_list option;
      [@ocaml.doc
        "An array of {!type-block} objects that contain the text that's detected in the document."]
  document_metadata : document_metadata option;
      [@ocaml.doc
        "Metadata about the document. It contains the number of pages that are detected in the \
         document."]
}
[@@ocaml.doc ""]

type nonrec image_blob = bytes [@@ocaml.doc ""]

type nonrec document = {
  s3_object : s3_object option;
      [@ocaml.doc
        "Identifies an S3 object as the document source. The maximum size of a document that's \
         stored in an S3 bucket is 5 MB."]
  bytes : image_blob option;
      [@ocaml.doc
        "A blob of base64-encoded document bytes. The maximum size of a document that's provided \
         in a blob of bytes is 5 MB. The document bytes must be in PNG or JPEG format.\n\n\
        \ If you're using an AWS SDK to call Amazon Textract, you might not need to base64-encode \
         image bytes passed using the {!type-document.bytes} field."]
}
[@@ocaml.doc
  "The input document, either as bytes or as an S3 object.\n\n\
  \ You pass image bytes to an Amazon Textract API operation by using the {!type-document.bytes} \
   property. For example, you would use the {!type-document.bytes} property to pass a document \
   loaded from a local file system. Image bytes passed by using the {!type-document.bytes} \
   property must be base64 encoded. Your code might not need to encode document file bytes if \
   you're using an AWS SDK to call Amazon Textract API operations. \n\n\
  \ You pass images stored in an S3 bucket to an Amazon Textract API operation by using the \
   {!type-document.s3_object} property. Documents stored in an S3 bucket don't need to be base64 \
   encoded.\n\n\
  \ The AWS Region for the S3 bucket that contains the S3 object must match the AWS Region that \
   you use for Amazon Textract operations.\n\n\
  \ If you use the AWS CLI to call Amazon Textract operations, passing image bytes using the Bytes \
   property isn't supported. You must first upload the document to an Amazon S3 bucket, and then \
   call the operation using the S3Object property.\n\n\
  \ For Amazon Textract to process an S3 object, the user must have permission to access the S3 \
   object."]

type nonrec detect_document_text_request = {
  document : document;
      [@ocaml.doc
        "The input document as base64-encoded bytes or an Amazon S3 object. If you use the AWS CLI \
         to call Amazon Textract operations, you can't pass image bytes. The document must be an \
         image in JPEG or PNG format.\n\n\
        \ If you're using an AWS SDK to call Amazon Textract, you might not need to base64-encode \
         image bytes that are passed using the [Bytes] field."]
}
[@@ocaml.doc ""]

type nonrec delete_adapter_version_response = unit [@@ocaml.doc ""]

type nonrec delete_adapter_version_request = {
  adapter_version : adapter_version; [@ocaml.doc "Specifies the adapter version to be deleted."]
  adapter_id : adapter_id;
      [@ocaml.doc "A string containing a unique ID for the adapter version that will be deleted."]
}
[@@ocaml.doc ""]

type nonrec delete_adapter_response = unit [@@ocaml.doc ""]

type nonrec delete_adapter_request = {
  adapter_id : adapter_id;
      [@ocaml.doc "A string containing a unique ID for the adapter to be deleted."]
}
[@@ocaml.doc ""]

type nonrec create_adapter_version_response = {
  adapter_version : adapter_version option;
      [@ocaml.doc "A string describing the new version of the adapter."]
  adapter_id : adapter_id option;
      [@ocaml.doc
        "A string containing the unique ID for the adapter that has received a new version."]
}
[@@ocaml.doc ""]

type nonrec create_adapter_version_request = {
  tags : tag_map option;
      [@ocaml.doc "A set of tags (key-value pairs) that you want to attach to the adapter version."]
  output_config : output_config; [@ocaml.doc ""]
  kms_key_id : kms_key_id option;
      [@ocaml.doc
        "The identifier for your AWS Key Management Service key (AWS KMS key). Used to encrypt \
         your documents."]
  dataset_config : adapter_version_dataset_config;
      [@ocaml.doc
        "Specifies a dataset used to train a new adapter version. Takes a ManifestS3Object as the \
         value."]
  client_request_token : client_request_token option;
      [@ocaml.doc
        "Idempotent token is used to recognize the request. If the same token is used with \
         multiple CreateAdapterVersion requests, the same session is returned. This token is \
         employed to avoid unintentionally creating the same session multiple times."]
  adapter_id : adapter_id;
      [@ocaml.doc
        "A string containing a unique ID for the adapter that will receive a new version."]
}
[@@ocaml.doc ""]

type nonrec create_adapter_response = {
  adapter_id : adapter_id option;
      [@ocaml.doc "A string containing the unique ID for the adapter that has been created."]
}
[@@ocaml.doc ""]

type nonrec create_adapter_request = {
  tags : tag_map option; [@ocaml.doc "A list of tags to be added to the adapter."]
  auto_update : auto_update option;
      [@ocaml.doc "Controls whether or not the adapter should automatically update."]
  feature_types : feature_types;
      [@ocaml.doc
        "The type of feature that the adapter is being trained on. Currrenly, supported feature \
         types are: [QUERIES]"]
  description : adapter_description option;
      [@ocaml.doc "The description to be assigned to the adapter being created."]
  client_request_token : client_request_token option;
      [@ocaml.doc
        "Idempotent token is used to recognize the request. If the same token is used with \
         multiple CreateAdapter requests, the same session is returned. This token is employed to \
         avoid unintentionally creating the same session multiple times."]
  adapter_name : adapter_name; [@ocaml.doc "The name to be assigned to the adapter being created."]
}
[@@ocaml.doc ""]

type nonrec identity_document_list = identity_document list [@@ocaml.doc ""]

type nonrec analyze_id_response = {
  analyze_id_model_version : string_ option;
      [@ocaml.doc "The version of the AnalyzeIdentity API being used to process documents."]
  document_metadata : document_metadata option; [@ocaml.doc ""]
  identity_documents : identity_document_list option;
      [@ocaml.doc
        "The list of documents processed by AnalyzeID. Includes a number denoting their place in \
         the list and the response structure for the document."]
}
[@@ocaml.doc ""]

type nonrec document_pages = document list [@@ocaml.doc ""]

type nonrec analyze_id_request = {
  document_pages : document_pages; [@ocaml.doc "The document being passed to AnalyzeID."]
}
[@@ocaml.doc ""]

type nonrec analyze_expense_response = {
  expense_documents : expense_document_list option;
      [@ocaml.doc "The expenses detected by Amazon Textract."]
  document_metadata : document_metadata option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec analyze_expense_request = { document : document [@ocaml.doc ""] } [@@ocaml.doc ""]

type nonrec human_loop_quota_exceeded_exception = {
  code : string_ option; [@ocaml.doc ""]
  message : string_ option; [@ocaml.doc ""]
  service_code : string_ option; [@ocaml.doc "The service code."]
  quota_code : string_ option; [@ocaml.doc "The quota code."]
  resource_type : string_ option; [@ocaml.doc "The resource type."]
}
[@@ocaml.doc
  "Indicates you have exceeded the maximum number of active human in the loop workflows available"]

type nonrec human_loop_arn = string [@@ocaml.doc ""]

type nonrec human_loop_activation_reason = string [@@ocaml.doc ""]

type nonrec human_loop_activation_reasons = human_loop_activation_reason list [@@ocaml.doc ""]

type nonrec synthesized_json_human_loop_activation_conditions_evaluation_results = string
[@@ocaml.doc ""]

type nonrec human_loop_activation_output = {
  human_loop_activation_conditions_evaluation_results :
    synthesized_json_human_loop_activation_conditions_evaluation_results option;
      [@ocaml.doc
        "Shows the result of condition evaluations, including those conditions which activated a \
         human review."]
  human_loop_activation_reasons : human_loop_activation_reasons option;
      [@ocaml.doc "Shows if and why human review was needed."]
  human_loop_arn : human_loop_arn option;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the HumanLoop created."]
}
[@@ocaml.doc
  "Shows the results of the human in the loop evaluation. If there is no HumanLoopArn, the input \
   did not trigger human review."]

type nonrec analyze_document_response = {
  analyze_document_model_version : string_ option;
      [@ocaml.doc "The version of the model used to analyze the document."]
  human_loop_activation_output : human_loop_activation_output option;
      [@ocaml.doc "Shows the results of the human in the loop evaluation."]
  blocks : block_list option;
      [@ocaml.doc "The items that are detected and analyzed by [AnalyzeDocument]."]
  document_metadata : document_metadata option;
      [@ocaml.doc "Metadata about the analyzed document. An example is the number of pages."]
}
[@@ocaml.doc ""]

type nonrec human_loop_name = string [@@ocaml.doc ""]

type nonrec flow_definition_arn = string [@@ocaml.doc ""]

type nonrec content_classifier =
  | FREE_OF_ADULT_CONTENT [@ocaml.doc ""]
  | FREE_OF_PERSONALLY_IDENTIFIABLE_INFORMATION [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec content_classifiers = content_classifier list [@@ocaml.doc ""]

type nonrec human_loop_data_attributes = {
  content_classifiers : content_classifiers option;
      [@ocaml.doc
        "Sets whether the input image is free of personally identifiable information or adult \
         content."]
}
[@@ocaml.doc
  "Allows you to set attributes of the image. Currently, you can declare an image as free of \
   personally identifiable information and adult content."]

type nonrec human_loop_config = {
  data_attributes : human_loop_data_attributes option;
      [@ocaml.doc "Sets attributes of the input data."]
  flow_definition_arn : flow_definition_arn;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the flow definition."]
  human_loop_name : human_loop_name;
      [@ocaml.doc
        "The name of the human workflow used for this image. This should be kept unique within a \
         region."]
}
[@@ocaml.doc
  "Sets up the human review workflow the document will be sent to if one of the conditions is met. \
   You can also set certain attributes of the image before review."]

type nonrec analyze_document_request = {
  adapters_config : adapters_config option;
      [@ocaml.doc "Specifies the adapter to be used when analyzing a document."]
  queries_config : queries_config option;
      [@ocaml.doc "Contains Queries and the alias for those Queries, as determined by the input."]
  human_loop_config : human_loop_config option;
      [@ocaml.doc
        "Sets the configuration for the human in the loop workflow for analyzing documents."]
  feature_types : feature_types;
      [@ocaml.doc
        "A list of the types of analysis to perform. Add TABLES to the list to return information \
         about the tables that are detected in the input document. Add FORMS to return detected \
         form data. Add SIGNATURES to return the locations of detected signatures. Add LAYOUT to \
         the list to return information about the layout of the document. All lines and words \
         detected in the document are included in the response (including text that isn't related \
         to the value of {!type-analyze_document_request.feature_types})."]
  document : document;
      [@ocaml.doc
        "The input document as base64-encoded bytes or an Amazon S3 object. If you use the AWS CLI \
         to call Amazon Textract operations, you can't pass image bytes. The document must be an \
         image in JPEG, PNG, PDF, or TIFF format.\n\n\
        \ If you're using an AWS SDK to call Amazon Textract, you might not need to base64-encode \
         image bytes that are passed using the [Bytes] field."]
}
[@@ocaml.doc ""]
