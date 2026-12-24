open Types

module AnalyzeDocument : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `BadDocumentException of bad_document_exception
    | `DocumentTooLargeException of document_too_large_exception
    | `HumanLoopQuotaExceededException of human_loop_quota_exceeded_exception
    | `InternalServerError of internal_server_error
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidS3ObjectException of invalid_s3_object_exception
    | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `UnsupportedDocumentException of unsupported_document_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    analyze_document_request ->
    ( analyze_document_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `BadDocumentException of bad_document_exception
      | `DocumentTooLargeException of document_too_large_exception
      | `HumanLoopQuotaExceededException of human_loop_quota_exceeded_exception
      | `InternalServerError of internal_server_error
      | `InvalidParameterException of invalid_parameter_exception
      | `InvalidS3ObjectException of invalid_s3_object_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `UnsupportedDocumentException of unsupported_document_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    analyze_document_request ->
    ( analyze_document_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `BadDocumentException of bad_document_exception
      | `DocumentTooLargeException of document_too_large_exception
      | `HumanLoopQuotaExceededException of human_loop_quota_exceeded_exception
      | `InternalServerError of internal_server_error
      | `InvalidParameterException of invalid_parameter_exception
      | `InvalidS3ObjectException of invalid_s3_object_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `UnsupportedDocumentException of unsupported_document_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Analyzes an input document for relationships between detected items. \n\n\
  \ The types of information returned are as follows: \n\n\
  \ \n\
   {ul {- Form data (key-value pairs). The related information is returned in two \
   {!Types.type-block} objects, each of type [KEY_VALUE_SET]: a KEY {!Types.type-block} object and \
   a VALUE {!Types.type-block} object. For example, {i Name: Ana Silva Carolina} contains a key \
   and value. {i Name:} is the key. {i Ana Silva Carolina} is the value.} {- Table and table cell \
   data. A TABLE {!Types.type-block} object contains information about a detected table. A CELL \
   {!Types.type-block} object is returned for each cell in a table.} {- Lines and words of text. A \
   LINE {!Types.type-block} object contains one or more WORD {!Types.type-block} objects. All \
   lines and words that are detected in the document are returned (including text that doesn't \
   have a relationship with the value of {!Types.type-analyze_document_request.feature_types}).} \
   {- Signatures. A SIGNATURE {!Types.type-block} object contains the location information of a \
   signature in a document. If used in conjunction with forms or tables, a signature can be given \
   a Key-Value pairing or be detected in the cell of a table.} {- Query. A QUERY Block object \
   contains the query text, alias and link to the associated Query results block object.} {- Query \
   Result. A QUERY_RESULT Block object contains the answer to the query and an ID that connects it \
   to the query asked. This Block also contains a confidence score.}}\n\
  \ Selection elements such as check boxes and option buttons (radio buttons) can be detected in \
   form data and in tables. A SELECTION_ELEMENT {!Types.type-block} object contains information \
   about a selection element, including the selection status.\n\n\
  \ You can choose which type of analysis to perform by specifying the \
   {!Types.type-analyze_document_request.feature_types} list. \n\n\
  \ The output is returned in a list of {!Types.type-block} objects.\n\n\
  \  {!module-AnalyzeDocument} is a synchronous operation. To analyze documents asynchronously, \
   use {!module-StartDocumentAnalysis}.\n\n\
  \ For more information, see {{: \
   https://docs.aws.amazon.com/textract/latest/dg/how-it-works-analyzing.html }Document Text \
   Analysis}."]

module AnalyzeExpense : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `BadDocumentException of bad_document_exception
    | `DocumentTooLargeException of document_too_large_exception
    | `InternalServerError of internal_server_error
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidS3ObjectException of invalid_s3_object_exception
    | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `UnsupportedDocumentException of unsupported_document_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    analyze_expense_request ->
    ( analyze_expense_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `BadDocumentException of bad_document_exception
      | `DocumentTooLargeException of document_too_large_exception
      | `InternalServerError of internal_server_error
      | `InvalidParameterException of invalid_parameter_exception
      | `InvalidS3ObjectException of invalid_s3_object_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `UnsupportedDocumentException of unsupported_document_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    analyze_expense_request ->
    ( analyze_expense_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `BadDocumentException of bad_document_exception
      | `DocumentTooLargeException of document_too_large_exception
      | `InternalServerError of internal_server_error
      | `InvalidParameterException of invalid_parameter_exception
      | `InvalidS3ObjectException of invalid_s3_object_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `UnsupportedDocumentException of unsupported_document_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "{!module-AnalyzeExpense} synchronously analyzes an input document for financially related \
   relationships between text.\n\n\
  \ Information is returned as {!Types.type-analyze_expense_response.expense_documents} and \
   seperated as follows:\n\n\
  \ \n\
   {ul {- [LineItemGroups]- A data set containing [LineItems] which store information about the \
   lines of text, such as an item purchased and its price on a receipt.} {- [SummaryFields]- \
   Contains all other information a receipt, such as header information or the vendors name.}}"]

module AnalyzeID : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `BadDocumentException of bad_document_exception
    | `DocumentTooLargeException of document_too_large_exception
    | `InternalServerError of internal_server_error
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidS3ObjectException of invalid_s3_object_exception
    | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `UnsupportedDocumentException of unsupported_document_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    analyze_id_request ->
    ( analyze_id_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `BadDocumentException of bad_document_exception
      | `DocumentTooLargeException of document_too_large_exception
      | `InternalServerError of internal_server_error
      | `InvalidParameterException of invalid_parameter_exception
      | `InvalidS3ObjectException of invalid_s3_object_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `UnsupportedDocumentException of unsupported_document_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    analyze_id_request ->
    ( analyze_id_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `BadDocumentException of bad_document_exception
      | `DocumentTooLargeException of document_too_large_exception
      | `InternalServerError of internal_server_error
      | `InvalidParameterException of invalid_parameter_exception
      | `InvalidS3ObjectException of invalid_s3_object_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `UnsupportedDocumentException of unsupported_document_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Analyzes identity documents for relevant information. This information is extracted and \
   returned as [IdentityDocumentFields], which records both the normalized field and value of the \
   extracted text. Unlike other Amazon Textract operations, {!module-AnalyzeID} doesn't return any \
   Geometry data."]

module CreateAdapter : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
    | `InternalServerError of internal_server_error
    | `InvalidParameterException of invalid_parameter_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_adapter_request ->
    ( create_adapter_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `ConflictException of conflict_exception
      | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
      | `InternalServerError of internal_server_error
      | `InvalidParameterException of invalid_parameter_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ServiceQuotaExceededException of service_quota_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_adapter_request ->
    ( create_adapter_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `ConflictException of conflict_exception
      | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
      | `InternalServerError of internal_server_error
      | `InvalidParameterException of invalid_parameter_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ServiceQuotaExceededException of service_quota_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates an adapter, which can be fine-tuned for enhanced performance on user provided \
   documents. Takes an AdapterName and FeatureType. Currently the only supported feature type is \
   [QUERIES]. You can also provide a Description, Tags, and a ClientRequestToken. You can choose \
   whether or not the adapter should be AutoUpdated with the AutoUpdate argument. By default, \
   AutoUpdate is set to DISABLED."]

module CreateAdapterVersion : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
    | `InternalServerError of internal_server_error
    | `InvalidKMSKeyException of invalid_kms_key_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidS3ObjectException of invalid_s3_object_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_adapter_version_request ->
    ( create_adapter_version_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `ConflictException of conflict_exception
      | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
      | `InternalServerError of internal_server_error
      | `InvalidKMSKeyException of invalid_kms_key_exception
      | `InvalidParameterException of invalid_parameter_exception
      | `InvalidS3ObjectException of invalid_s3_object_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceQuotaExceededException of service_quota_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_adapter_version_request ->
    ( create_adapter_version_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `ConflictException of conflict_exception
      | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
      | `InternalServerError of internal_server_error
      | `InvalidKMSKeyException of invalid_kms_key_exception
      | `InvalidParameterException of invalid_parameter_exception
      | `InvalidS3ObjectException of invalid_s3_object_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceQuotaExceededException of service_quota_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates a new version of an adapter. Operates on a provided AdapterId and a specified dataset \
   provided via the DatasetConfig argument. Requires that you specify an Amazon S3 bucket with the \
   OutputConfig argument. You can provide an optional KMSKeyId, an optional ClientRequestToken, \
   and optional tags."]

module DeleteAdapter : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerError of internal_server_error
    | `InvalidParameterException of invalid_parameter_exception
    | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_adapter_request ->
    ( delete_adapter_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `ConflictException of conflict_exception
      | `InternalServerError of internal_server_error
      | `InvalidParameterException of invalid_parameter_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_adapter_request ->
    ( delete_adapter_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `ConflictException of conflict_exception
      | `InternalServerError of internal_server_error
      | `InvalidParameterException of invalid_parameter_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes an Amazon Textract adapter. Takes an AdapterId and deletes the adapter specified by the \
   ID."]

module DeleteAdapterVersion : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerError of internal_server_error
    | `InvalidParameterException of invalid_parameter_exception
    | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_adapter_version_request ->
    ( delete_adapter_version_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `ConflictException of conflict_exception
      | `InternalServerError of internal_server_error
      | `InvalidParameterException of invalid_parameter_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_adapter_version_request ->
    ( delete_adapter_version_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `ConflictException of conflict_exception
      | `InternalServerError of internal_server_error
      | `InvalidParameterException of invalid_parameter_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes an Amazon Textract adapter version. Requires that you specify both an AdapterId and a \
   AdapterVersion. Deletes the adapter version specified by the AdapterId and the AdapterVersion."]

module DetectDocumentText : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `BadDocumentException of bad_document_exception
    | `DocumentTooLargeException of document_too_large_exception
    | `InternalServerError of internal_server_error
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidS3ObjectException of invalid_s3_object_exception
    | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `UnsupportedDocumentException of unsupported_document_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    detect_document_text_request ->
    ( detect_document_text_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `BadDocumentException of bad_document_exception
      | `DocumentTooLargeException of document_too_large_exception
      | `InternalServerError of internal_server_error
      | `InvalidParameterException of invalid_parameter_exception
      | `InvalidS3ObjectException of invalid_s3_object_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `UnsupportedDocumentException of unsupported_document_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    detect_document_text_request ->
    ( detect_document_text_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `BadDocumentException of bad_document_exception
      | `DocumentTooLargeException of document_too_large_exception
      | `InternalServerError of internal_server_error
      | `InvalidParameterException of invalid_parameter_exception
      | `InvalidS3ObjectException of invalid_s3_object_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `UnsupportedDocumentException of unsupported_document_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Detects text in the input document. Amazon Textract can detect lines of text and the words that \
   make up a line of text. The input document must be in one of the following image formats: JPEG, \
   PNG, PDF, or TIFF. {!module-DetectDocumentText} returns the detected text in an array of \
   {!Types.type-block} objects. \n\n\
  \ Each document page has as an associated {!Types.type-block} of type PAGE. Each PAGE \
   {!Types.type-block} object is the parent of LINE {!Types.type-block} objects that represent the \
   lines of detected text on a page. A LINE {!Types.type-block} object is a parent for each word \
   that makes up the line. Words are represented by {!Types.type-block} objects of type WORD.\n\n\
  \  {!module-DetectDocumentText} is a synchronous operation. To analyze documents asynchronously, \
   use {!module-StartDocumentTextDetection}.\n\n\
  \ For more information, see {{: \
   https://docs.aws.amazon.com/textract/latest/dg/how-it-works-detecting.html }Document Text \
   Detection}."]

module GetAdapter : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerError of internal_server_error
    | `InvalidParameterException of invalid_parameter_exception
    | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_adapter_request ->
    ( get_adapter_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerError of internal_server_error
      | `InvalidParameterException of invalid_parameter_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_adapter_request ->
    ( get_adapter_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerError of internal_server_error
      | `InvalidParameterException of invalid_parameter_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Gets configuration information for an adapter specified by an AdapterId, returning information \
   on AdapterName, Description, CreationTime, AutoUpdate status, and FeatureTypes."]

module GetAdapterVersion : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerError of internal_server_error
    | `InvalidParameterException of invalid_parameter_exception
    | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_adapter_version_request ->
    ( get_adapter_version_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerError of internal_server_error
      | `InvalidParameterException of invalid_parameter_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_adapter_version_request ->
    ( get_adapter_version_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerError of internal_server_error
      | `InvalidParameterException of invalid_parameter_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Gets configuration information for the specified adapter version, including: AdapterId, \
   AdapterVersion, FeatureTypes, Status, StatusMessage, DatasetConfig, KMSKeyId, OutputConfig, \
   Tags and EvaluationMetrics."]

module GetDocumentAnalysis : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerError of internal_server_error
    | `InvalidJobIdException of invalid_job_id_exception
    | `InvalidKMSKeyException of invalid_kms_key_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidS3ObjectException of invalid_s3_object_exception
    | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
    | `ThrottlingException of throttling_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_document_analysis_request ->
    ( get_document_analysis_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerError of internal_server_error
      | `InvalidJobIdException of invalid_job_id_exception
      | `InvalidKMSKeyException of invalid_kms_key_exception
      | `InvalidParameterException of invalid_parameter_exception
      | `InvalidS3ObjectException of invalid_s3_object_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ThrottlingException of throttling_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_document_analysis_request ->
    ( get_document_analysis_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerError of internal_server_error
      | `InvalidJobIdException of invalid_job_id_exception
      | `InvalidKMSKeyException of invalid_kms_key_exception
      | `InvalidParameterException of invalid_parameter_exception
      | `InvalidS3ObjectException of invalid_s3_object_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ThrottlingException of throttling_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Gets the results for an Amazon Textract asynchronous operation that analyzes text in a \
   document.\n\n\
  \ You start asynchronous text analysis by calling {!module-StartDocumentAnalysis}, which returns \
   a job identifier ({!Types.type-get_document_analysis_request.job_id}). When the text analysis \
   operation finishes, Amazon Textract publishes a completion status to the Amazon Simple \
   Notification Service (Amazon SNS) topic that's registered in the initial call to \
   {!module-StartDocumentAnalysis}. To get the results of the text-detection operation, first \
   check that the status value published to the Amazon SNS topic is [SUCCEEDED]. If so, call \
   {!module-GetDocumentAnalysis}, and pass the job identifier \
   ({!Types.type-get_document_analysis_request.job_id}) from the initial call to \
   {!module-StartDocumentAnalysis}.\n\n\
  \  {!module-GetDocumentAnalysis} returns an array of {!Types.type-block} objects. The following \
   types of information are returned: \n\n\
  \ \n\
   {ul {- Form data (key-value pairs). The related information is returned in two \
   {!Types.type-block} objects, each of type [KEY_VALUE_SET]: a KEY {!Types.type-block} object and \
   a VALUE {!Types.type-block} object. For example, {i Name: Ana Silva Carolina} contains a key \
   and value. {i Name:} is the key. {i Ana Silva Carolina} is the value.} {- Table and table cell \
   data. A TABLE {!Types.type-block} object contains information about a detected table. A CELL \
   {!Types.type-block} object is returned for each cell in a table.} {- Lines and words of text. A \
   LINE {!Types.type-block} object contains one or more WORD {!Types.type-block} objects. All \
   lines and words that are detected in the document are returned (including text that doesn't \
   have a relationship with the value of the {!module-StartDocumentAnalysis} \
   {!Types.type-feature_types} input parameter).} {- Query. A QUERY Block object contains the \
   query text, alias and link to the associated Query results block object.} {- Query Results. A \
   QUERY_RESULT Block object contains the answer to the query and an ID that connects it to the \
   query asked. This Block also contains a confidence score.}}\n\
  \  While processing a document with queries, look out for [INVALID_REQUEST_PARAMETERS] output. \
   This indicates that either the per page query limit has been exceeded or that the operation is \
   trying to query a page in the document which doesn\226\128\153t exist. \n\n\
  \  Selection elements such as check boxes and option buttons (radio buttons) can be detected in \
   form data and in tables. A SELECTION_ELEMENT {!Types.type-block} object contains information \
   about a selection element, including the selection status.\n\n\
  \ Use the {!Types.type-get_document_analysis_request.max_results} parameter to limit the number \
   of blocks that are returned. If there are more results than specified in \
   {!Types.type-get_document_analysis_request.max_results}, the value of \
   {!Types.type-get_document_analysis_request.next_token} in the operation response contains a \
   pagination token for getting the next set of results. To get the next page of results, call \
   {!module-GetDocumentAnalysis}, and populate the \
   {!Types.type-get_document_analysis_request.next_token} request parameter with the token value \
   that's returned from the previous call to {!module-GetDocumentAnalysis}.\n\n\
  \ For more information, see {{: \
   https://docs.aws.amazon.com/textract/latest/dg/how-it-works-analyzing.html }Document Text \
   Analysis}."]

module GetDocumentTextDetection : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerError of internal_server_error
    | `InvalidJobIdException of invalid_job_id_exception
    | `InvalidKMSKeyException of invalid_kms_key_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidS3ObjectException of invalid_s3_object_exception
    | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
    | `ThrottlingException of throttling_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_document_text_detection_request ->
    ( get_document_text_detection_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerError of internal_server_error
      | `InvalidJobIdException of invalid_job_id_exception
      | `InvalidKMSKeyException of invalid_kms_key_exception
      | `InvalidParameterException of invalid_parameter_exception
      | `InvalidS3ObjectException of invalid_s3_object_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ThrottlingException of throttling_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_document_text_detection_request ->
    ( get_document_text_detection_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerError of internal_server_error
      | `InvalidJobIdException of invalid_job_id_exception
      | `InvalidKMSKeyException of invalid_kms_key_exception
      | `InvalidParameterException of invalid_parameter_exception
      | `InvalidS3ObjectException of invalid_s3_object_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ThrottlingException of throttling_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Gets the results for an Amazon Textract asynchronous operation that detects text in a document. \
   Amazon Textract can detect lines of text and the words that make up a line of text.\n\n\
  \ You start asynchronous text detection by calling {!module-StartDocumentTextDetection}, which \
   returns a job identifier ({!Types.type-get_document_text_detection_request.job_id}). When the \
   text detection operation finishes, Amazon Textract publishes a completion status to the Amazon \
   Simple Notification Service (Amazon SNS) topic that's registered in the initial call to \
   {!module-StartDocumentTextDetection}. To get the results of the text-detection operation, first \
   check that the status value published to the Amazon SNS topic is [SUCCEEDED]. If so, call \
   {!module-GetDocumentTextDetection}, and pass the job identifier \
   ({!Types.type-get_document_text_detection_request.job_id}) from the initial call to \
   {!module-StartDocumentTextDetection}.\n\n\
  \  {!module-GetDocumentTextDetection} returns an array of {!Types.type-block} objects. \n\n\
  \ Each document page has as an associated {!Types.type-block} of type PAGE. Each PAGE \
   {!Types.type-block} object is the parent of LINE {!Types.type-block} objects that represent the \
   lines of detected text on a page. A LINE {!Types.type-block} object is a parent for each word \
   that makes up the line. Words are represented by {!Types.type-block} objects of type WORD.\n\n\
  \ Use the MaxResults parameter to limit the number of blocks that are returned. If there are \
   more results than specified in {!Types.type-get_document_text_detection_request.max_results}, \
   the value of {!Types.type-get_document_text_detection_request.next_token} in the operation \
   response contains a pagination token for getting the next set of results. To get the next page \
   of results, call {!module-GetDocumentTextDetection}, and populate the \
   {!Types.type-get_document_text_detection_request.next_token} request parameter with the token \
   value that's returned from the previous call to {!module-GetDocumentTextDetection}.\n\n\
  \ For more information, see {{: \
   https://docs.aws.amazon.com/textract/latest/dg/how-it-works-detecting.html }Document Text \
   Detection}."]

module GetExpenseAnalysis : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerError of internal_server_error
    | `InvalidJobIdException of invalid_job_id_exception
    | `InvalidKMSKeyException of invalid_kms_key_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidS3ObjectException of invalid_s3_object_exception
    | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
    | `ThrottlingException of throttling_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_expense_analysis_request ->
    ( get_expense_analysis_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerError of internal_server_error
      | `InvalidJobIdException of invalid_job_id_exception
      | `InvalidKMSKeyException of invalid_kms_key_exception
      | `InvalidParameterException of invalid_parameter_exception
      | `InvalidS3ObjectException of invalid_s3_object_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ThrottlingException of throttling_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_expense_analysis_request ->
    ( get_expense_analysis_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerError of internal_server_error
      | `InvalidJobIdException of invalid_job_id_exception
      | `InvalidKMSKeyException of invalid_kms_key_exception
      | `InvalidParameterException of invalid_parameter_exception
      | `InvalidS3ObjectException of invalid_s3_object_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ThrottlingException of throttling_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Gets the results for an Amazon Textract asynchronous operation that analyzes invoices and \
   receipts. Amazon Textract finds contact information, items purchased, and vendor name, from \
   input invoices and receipts.\n\n\
  \ You start asynchronous invoice/receipt analysis by calling {!module-StartExpenseAnalysis}, \
   which returns a job identifier ({!Types.type-get_expense_analysis_request.job_id}). Upon \
   completion of the invoice/receipt analysis, Amazon Textract publishes the completion status to \
   the Amazon Simple Notification Service (Amazon SNS) topic. This topic must be registered in the \
   initial call to {!module-StartExpenseAnalysis}. To get the results of the invoice/receipt \
   analysis operation, first ensure that the status value published to the Amazon SNS topic is \
   [SUCCEEDED]. If so, call {!module-GetExpenseAnalysis}, and pass the job identifier \
   ({!Types.type-get_expense_analysis_request.job_id}) from the initial call to \
   {!module-StartExpenseAnalysis}.\n\n\
  \ Use the MaxResults parameter to limit the number of blocks that are returned. If there are \
   more results than specified in {!Types.type-get_expense_analysis_request.max_results}, the \
   value of {!Types.type-get_expense_analysis_request.next_token} in the operation response \
   contains a pagination token for getting the next set of results. To get the next page of \
   results, call {!module-GetExpenseAnalysis}, and populate the \
   {!Types.type-get_expense_analysis_request.next_token} request parameter with the token value \
   that's returned from the previous call to {!module-GetExpenseAnalysis}.\n\n\
  \ For more information, see {{: \
   https://docs.aws.amazon.com/textract/latest/dg/invoices-receipts.html }Analyzing Invoices and \
   Receipts}."]

module GetLendingAnalysis : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerError of internal_server_error
    | `InvalidJobIdException of invalid_job_id_exception
    | `InvalidKMSKeyException of invalid_kms_key_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidS3ObjectException of invalid_s3_object_exception
    | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
    | `ThrottlingException of throttling_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_lending_analysis_request ->
    ( get_lending_analysis_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerError of internal_server_error
      | `InvalidJobIdException of invalid_job_id_exception
      | `InvalidKMSKeyException of invalid_kms_key_exception
      | `InvalidParameterException of invalid_parameter_exception
      | `InvalidS3ObjectException of invalid_s3_object_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ThrottlingException of throttling_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_lending_analysis_request ->
    ( get_lending_analysis_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerError of internal_server_error
      | `InvalidJobIdException of invalid_job_id_exception
      | `InvalidKMSKeyException of invalid_kms_key_exception
      | `InvalidParameterException of invalid_parameter_exception
      | `InvalidS3ObjectException of invalid_s3_object_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ThrottlingException of throttling_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Gets the results for an Amazon Textract asynchronous operation that analyzes text in a lending \
   document. \n\n\
  \ You start asynchronous text analysis by calling {!module-StartLendingAnalysis}, which returns \
   a job identifier ({!Types.type-get_lending_analysis_request.job_id}). When the text analysis \
   operation finishes, Amazon Textract publishes a completion status to the Amazon Simple \
   Notification Service (Amazon SNS) topic that's registered in the initial call to \
   {!module-StartLendingAnalysis}. \n\n\
  \ To get the results of the text analysis operation, first check that the status value published \
   to the Amazon SNS topic is SUCCEEDED. If so, call GetLendingAnalysis, and pass the job \
   identifier ({!Types.type-get_lending_analysis_request.job_id}) from the initial call to \
   {!module-StartLendingAnalysis}."]

module GetLendingAnalysisSummary : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerError of internal_server_error
    | `InvalidJobIdException of invalid_job_id_exception
    | `InvalidKMSKeyException of invalid_kms_key_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidS3ObjectException of invalid_s3_object_exception
    | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
    | `ThrottlingException of throttling_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_lending_analysis_summary_request ->
    ( get_lending_analysis_summary_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerError of internal_server_error
      | `InvalidJobIdException of invalid_job_id_exception
      | `InvalidKMSKeyException of invalid_kms_key_exception
      | `InvalidParameterException of invalid_parameter_exception
      | `InvalidS3ObjectException of invalid_s3_object_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ThrottlingException of throttling_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_lending_analysis_summary_request ->
    ( get_lending_analysis_summary_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerError of internal_server_error
      | `InvalidJobIdException of invalid_job_id_exception
      | `InvalidKMSKeyException of invalid_kms_key_exception
      | `InvalidParameterException of invalid_parameter_exception
      | `InvalidS3ObjectException of invalid_s3_object_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ThrottlingException of throttling_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Gets summarized results for the {!module-StartLendingAnalysis} operation, which analyzes text \
   in a lending document. The returned summary consists of information about documents grouped \
   together by a common document type. Information like detected signatures, page numbers, and \
   split documents is returned with respect to the type of grouped document. \n\n\
  \ You start asynchronous text analysis by calling {!module-StartLendingAnalysis}, which returns \
   a job identifier ({!Types.type-get_lending_analysis_summary_request.job_id}). When the text \
   analysis operation finishes, Amazon Textract publishes a completion status to the Amazon Simple \
   Notification Service (Amazon SNS) topic that's registered in the initial call to \
   {!module-StartLendingAnalysis}. \n\n\
  \ To get the results of the text analysis operation, first check that the status value published \
   to the Amazon SNS topic is SUCCEEDED. If so, call {!module-GetLendingAnalysisSummary}, and pass \
   the job identifier ({!Types.type-get_lending_analysis_summary_request.job_id}) from the initial \
   call to {!module-StartLendingAnalysis}."]

module ListAdapters : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerError of internal_server_error
    | `InvalidParameterException of invalid_parameter_exception
    | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_adapters_request ->
    ( list_adapters_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerError of internal_server_error
      | `InvalidParameterException of invalid_parameter_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_adapters_request ->
    ( list_adapters_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerError of internal_server_error
      | `InvalidParameterException of invalid_parameter_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Lists all adapters that match the specified filtration criteria."]

module ListAdapterVersions : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerError of internal_server_error
    | `InvalidParameterException of invalid_parameter_exception
    | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_adapter_versions_request ->
    ( list_adapter_versions_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerError of internal_server_error
      | `InvalidParameterException of invalid_parameter_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_adapter_versions_request ->
    ( list_adapter_versions_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerError of internal_server_error
      | `InvalidParameterException of invalid_parameter_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "List all version of an adapter that meet the specified filtration criteria."]

module ListTagsForResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerError of internal_server_error
    | `InvalidParameterException of invalid_parameter_exception
    | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_tags_for_resource_request ->
    ( list_tags_for_resource_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerError of internal_server_error
      | `InvalidParameterException of invalid_parameter_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_tags_for_resource_request ->
    ( list_tags_for_resource_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerError of internal_server_error
      | `InvalidParameterException of invalid_parameter_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Lists all tags for an Amazon Textract resource."]

module StartDocumentAnalysis : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `BadDocumentException of bad_document_exception
    | `DocumentTooLargeException of document_too_large_exception
    | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
    | `InternalServerError of internal_server_error
    | `InvalidKMSKeyException of invalid_kms_key_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidS3ObjectException of invalid_s3_object_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `UnsupportedDocumentException of unsupported_document_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    start_document_analysis_request ->
    ( start_document_analysis_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `BadDocumentException of bad_document_exception
      | `DocumentTooLargeException of document_too_large_exception
      | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
      | `InternalServerError of internal_server_error
      | `InvalidKMSKeyException of invalid_kms_key_exception
      | `InvalidParameterException of invalid_parameter_exception
      | `InvalidS3ObjectException of invalid_s3_object_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `UnsupportedDocumentException of unsupported_document_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    start_document_analysis_request ->
    ( start_document_analysis_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `BadDocumentException of bad_document_exception
      | `DocumentTooLargeException of document_too_large_exception
      | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
      | `InternalServerError of internal_server_error
      | `InvalidKMSKeyException of invalid_kms_key_exception
      | `InvalidParameterException of invalid_parameter_exception
      | `InvalidS3ObjectException of invalid_s3_object_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `UnsupportedDocumentException of unsupported_document_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Starts the asynchronous analysis of an input document for relationships between detected items \
   such as key-value pairs, tables, and selection elements.\n\n\
  \  {!module-StartDocumentAnalysis} can analyze text in documents that are in JPEG, PNG, TIFF, \
   and PDF format. The documents are stored in an Amazon S3 bucket. Use \
   {!Types.type-start_document_analysis_request.document_location} to specify the bucket name and \
   file name of the document. \n\n\
  \  {!module-StartDocumentAnalysis} returns a job identifier \
   ({!Types.type-start_document_analysis_response.job_id}) that you use to get the results of the \
   operation. When text analysis is finished, Amazon Textract publishes a completion status to the \
   Amazon Simple Notification Service (Amazon SNS) topic that you specify in \
   {!Types.type-start_document_analysis_request.notification_channel}. To get the results of the \
   text analysis operation, first check that the status value published to the Amazon SNS topic is \
   [SUCCEEDED]. If so, call {!module-GetDocumentAnalysis}, and pass the job identifier \
   ({!Types.type-start_document_analysis_response.job_id}) from the initial call to \
   {!module-StartDocumentAnalysis}.\n\n\
  \ For more information, see {{: \
   https://docs.aws.amazon.com/textract/latest/dg/how-it-works-analyzing.html }Document Text \
   Analysis}."]

module StartDocumentTextDetection : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `BadDocumentException of bad_document_exception
    | `DocumentTooLargeException of document_too_large_exception
    | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
    | `InternalServerError of internal_server_error
    | `InvalidKMSKeyException of invalid_kms_key_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidS3ObjectException of invalid_s3_object_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `UnsupportedDocumentException of unsupported_document_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    start_document_text_detection_request ->
    ( start_document_text_detection_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `BadDocumentException of bad_document_exception
      | `DocumentTooLargeException of document_too_large_exception
      | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
      | `InternalServerError of internal_server_error
      | `InvalidKMSKeyException of invalid_kms_key_exception
      | `InvalidParameterException of invalid_parameter_exception
      | `InvalidS3ObjectException of invalid_s3_object_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `UnsupportedDocumentException of unsupported_document_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    start_document_text_detection_request ->
    ( start_document_text_detection_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `BadDocumentException of bad_document_exception
      | `DocumentTooLargeException of document_too_large_exception
      | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
      | `InternalServerError of internal_server_error
      | `InvalidKMSKeyException of invalid_kms_key_exception
      | `InvalidParameterException of invalid_parameter_exception
      | `InvalidS3ObjectException of invalid_s3_object_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `UnsupportedDocumentException of unsupported_document_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Starts the asynchronous detection of text in a document. Amazon Textract can detect lines of \
   text and the words that make up a line of text.\n\n\
  \  {!module-StartDocumentTextDetection} can analyze text in documents that are in JPEG, PNG, \
   TIFF, and PDF format. The documents are stored in an Amazon S3 bucket. Use \
   {!Types.type-start_document_text_detection_request.document_location} to specify the bucket \
   name and file name of the document. \n\n\
  \  {!module-StartDocumentTextDetection} returns a job identifier \
   ({!Types.type-start_document_text_detection_response.job_id}) that you use to get the results \
   of the operation. When text detection is finished, Amazon Textract publishes a completion \
   status to the Amazon Simple Notification Service (Amazon SNS) topic that you specify in \
   {!Types.type-start_document_text_detection_request.notification_channel}. To get the results of \
   the text detection operation, first check that the status value published to the Amazon SNS \
   topic is [SUCCEEDED]. If so, call {!module-GetDocumentTextDetection}, and pass the job \
   identifier ({!Types.type-start_document_text_detection_response.job_id}) from the initial call \
   to {!module-StartDocumentTextDetection}.\n\n\
  \ For more information, see {{: \
   https://docs.aws.amazon.com/textract/latest/dg/how-it-works-detecting.html }Document Text \
   Detection}."]

module StartExpenseAnalysis : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `BadDocumentException of bad_document_exception
    | `DocumentTooLargeException of document_too_large_exception
    | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
    | `InternalServerError of internal_server_error
    | `InvalidKMSKeyException of invalid_kms_key_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidS3ObjectException of invalid_s3_object_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `UnsupportedDocumentException of unsupported_document_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    start_expense_analysis_request ->
    ( start_expense_analysis_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `BadDocumentException of bad_document_exception
      | `DocumentTooLargeException of document_too_large_exception
      | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
      | `InternalServerError of internal_server_error
      | `InvalidKMSKeyException of invalid_kms_key_exception
      | `InvalidParameterException of invalid_parameter_exception
      | `InvalidS3ObjectException of invalid_s3_object_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `UnsupportedDocumentException of unsupported_document_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    start_expense_analysis_request ->
    ( start_expense_analysis_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `BadDocumentException of bad_document_exception
      | `DocumentTooLargeException of document_too_large_exception
      | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
      | `InternalServerError of internal_server_error
      | `InvalidKMSKeyException of invalid_kms_key_exception
      | `InvalidParameterException of invalid_parameter_exception
      | `InvalidS3ObjectException of invalid_s3_object_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `UnsupportedDocumentException of unsupported_document_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Starts the asynchronous analysis of invoices or receipts for data like contact information, \
   items purchased, and vendor names.\n\n\
  \  {!module-StartExpenseAnalysis} can analyze text in documents that are in JPEG, PNG, and PDF \
   format. The documents must be stored in an Amazon S3 bucket. Use the \
   {!Types.type-start_expense_analysis_request.document_location} parameter to specify the name of \
   your S3 bucket and the name of the document in that bucket. \n\n\
  \  {!module-StartExpenseAnalysis} returns a job identifier \
   ({!Types.type-start_expense_analysis_response.job_id}) that you will provide to \
   {!module-GetExpenseAnalysis} to retrieve the results of the operation. When the analysis of the \
   input invoices/receipts is finished, Amazon Textract publishes a completion status to the \
   Amazon Simple Notification Service (Amazon SNS) topic that you provide to the \
   {!Types.type-start_expense_analysis_request.notification_channel}. To obtain the results of the \
   invoice and receipt analysis operation, ensure that the status value published to the Amazon \
   SNS topic is [SUCCEEDED]. If so, call {!module-GetExpenseAnalysis}, and pass the job identifier \
   ({!Types.type-start_expense_analysis_response.job_id}) that was returned by your call to \
   {!module-StartExpenseAnalysis}.\n\n\
  \ For more information, see {{: \
   https://docs.aws.amazon.com/textract/latest/dg/invoice-receipts.html }Analyzing Invoices and \
   Receipts}."]

module StartLendingAnalysis : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `BadDocumentException of bad_document_exception
    | `DocumentTooLargeException of document_too_large_exception
    | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
    | `InternalServerError of internal_server_error
    | `InvalidKMSKeyException of invalid_kms_key_exception
    | `InvalidParameterException of invalid_parameter_exception
    | `InvalidS3ObjectException of invalid_s3_object_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `UnsupportedDocumentException of unsupported_document_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    start_lending_analysis_request ->
    ( start_lending_analysis_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `BadDocumentException of bad_document_exception
      | `DocumentTooLargeException of document_too_large_exception
      | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
      | `InternalServerError of internal_server_error
      | `InvalidKMSKeyException of invalid_kms_key_exception
      | `InvalidParameterException of invalid_parameter_exception
      | `InvalidS3ObjectException of invalid_s3_object_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `UnsupportedDocumentException of unsupported_document_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    start_lending_analysis_request ->
    ( start_lending_analysis_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `BadDocumentException of bad_document_exception
      | `DocumentTooLargeException of document_too_large_exception
      | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
      | `InternalServerError of internal_server_error
      | `InvalidKMSKeyException of invalid_kms_key_exception
      | `InvalidParameterException of invalid_parameter_exception
      | `InvalidS3ObjectException of invalid_s3_object_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `UnsupportedDocumentException of unsupported_document_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Starts the classification and analysis of an input document. {!module-StartLendingAnalysis} \
   initiates the classification and analysis of a packet of lending documents. \
   {!module-StartLendingAnalysis} operates on a document file located in an Amazon S3 bucket.\n\n\
  \  {!module-StartLendingAnalysis} can analyze text in documents that are in one of the following \
   formats: JPEG, PNG, TIFF, PDF. Use \
   {!Types.type-start_lending_analysis_request.document_location} to specify the bucket name and \
   the file name of the document. \n\n\
  \  {!module-StartLendingAnalysis} returns a job identifier \
   ({!Types.type-start_lending_analysis_response.job_id}) that you use to get the results of the \
   operation. When the text analysis is finished, Amazon Textract publishes a completion status to \
   the Amazon Simple Notification Service (Amazon SNS) topic that you specify in \
   {!Types.type-start_lending_analysis_request.notification_channel}. To get the results of the \
   text analysis operation, first check that the status value published to the Amazon SNS topic is \
   SUCCEEDED. If the status is SUCCEEDED you can call either {!module-GetLendingAnalysis} or \
   {!module-GetLendingAnalysisSummary} and provide the \
   {!Types.type-start_lending_analysis_response.job_id} to obtain the results of the analysis.\n\n\
  \ If using {!Types.type-start_lending_analysis_request.output_config} to specify an Amazon S3 \
   bucket, the output will be contained within the specified prefix in a directory labeled with \
   the job-id. In the directory there are 3 sub-directories: \n\n\
  \ \n\
   {ul {- detailedResponse (contains the GetLendingAnalysis response)} {- summaryResponse (for the \
   GetLendingAnalysisSummary response)} {- splitDocuments (documents split across logical \
   boundaries)}}"]

module TagResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerError of internal_server_error
    | `InvalidParameterException of invalid_parameter_exception
    | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    tag_resource_request ->
    ( tag_resource_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerError of internal_server_error
      | `InvalidParameterException of invalid_parameter_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceQuotaExceededException of service_quota_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    tag_resource_request ->
    ( tag_resource_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerError of internal_server_error
      | `InvalidParameterException of invalid_parameter_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceQuotaExceededException of service_quota_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Adds one or more tags to the specified resource."]

module UntagResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerError of internal_server_error
    | `InvalidParameterException of invalid_parameter_exception
    | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    untag_resource_request ->
    ( untag_resource_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerError of internal_server_error
      | `InvalidParameterException of invalid_parameter_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    untag_resource_request ->
    ( untag_resource_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerError of internal_server_error
      | `InvalidParameterException of invalid_parameter_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Removes any tags with the specified keys from the specified resource."]

module UpdateAdapter : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerError of internal_server_error
    | `InvalidParameterException of invalid_parameter_exception
    | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_adapter_request ->
    ( update_adapter_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `ConflictException of conflict_exception
      | `InternalServerError of internal_server_error
      | `InvalidParameterException of invalid_parameter_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_adapter_request ->
    ( update_adapter_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `ConflictException of conflict_exception
      | `InternalServerError of internal_server_error
      | `InvalidParameterException of invalid_parameter_exception
      | `ProvisionedThroughputExceededException of provisioned_throughput_exceeded_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Update the configuration for an adapter. FeatureTypes configurations cannot be updated. At \
   least one new parameter must be specified as an argument."]
