open Types

module CreateCallAnalyticsCategory : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `ConflictException of conflict_exception
    | `InternalFailureException of internal_failure_exception
    | `LimitExceededException of limit_exceeded_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_call_analytics_category_request ->
    ( create_call_analytics_category_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `ConflictException of conflict_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_call_analytics_category_request ->
    ( create_call_analytics_category_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `ConflictException of conflict_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates a new Call Analytics category.\n\n\
  \ All categories are automatically applied to your Call Analytics transcriptions. Note that in \
   order to apply categories to your transcriptions, you must create them before submitting your \
   transcription request, as categories cannot be applied retroactively.\n\n\
  \ When creating a new category, you can use the \
   {!Types.type-create_call_analytics_category_request.input_type} parameter to label the category \
   as a [POST_CALL] or a [REAL_TIME] category. [POST_CALL] categories can only be applied to \
   post-call transcriptions and [REAL_TIME] categories can only be applied to real-time \
   transcriptions. If you do not include \
   {!Types.type-create_call_analytics_category_request.input_type}, your category is created as a \
   [POST_CALL] category by default.\n\n\
  \ Call Analytics categories are composed of rules. For each category, you must create between 1 \
   and 20 rules. Rules can include these parameters: , , , and .\n\n\
  \ To update an existing category, see .\n\n\
  \ To learn more about Call Analytics categories, see {{: \
   https://docs.aws.amazon.com/transcribe/latest/dg/tca-categories-batch.html }Creating categories \
   for post-call transcriptions} and {{: \
   https://docs.aws.amazon.com/transcribe/latest/dg/tca-categories-stream.html }Creating \
   categories for real-time transcriptions}."]

module CreateLanguageModel : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `ConflictException of conflict_exception
    | `InternalFailureException of internal_failure_exception
    | `LimitExceededException of limit_exceeded_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_language_model_request ->
    ( create_language_model_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `ConflictException of conflict_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_language_model_request ->
    ( create_language_model_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `ConflictException of conflict_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates a new custom language model.\n\n\
  \ When creating a new custom language model, you must specify:\n\n\
  \ \n\
   {ul {- If you want a Wideband (audio sample rates over 16,000 Hz) or Narrowband (audio sample \
   rates under 16,000 Hz) base model} {- The location of your training and tuning files (this must \
   be an Amazon S3 URI)} {- The language of your model} {- A unique name for your model}}"]

module CreateMedicalVocabulary : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `ConflictException of conflict_exception
    | `InternalFailureException of internal_failure_exception
    | `LimitExceededException of limit_exceeded_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_medical_vocabulary_request ->
    ( create_medical_vocabulary_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `ConflictException of conflict_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_medical_vocabulary_request ->
    ( create_medical_vocabulary_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `ConflictException of conflict_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates a new custom medical vocabulary.\n\n\
  \ Before creating a new custom medical vocabulary, you must first upload a text file that \
   contains your vocabulary table into an Amazon S3 bucket. Note that this differs from , where \
   you can include a list of terms within your request using the {!Types.type-phrases} flag; \
   {!module-CreateMedicalVocabulary} does not support the {!Types.type-phrases} flag and only \
   accepts vocabularies in table format.\n\n\
  \ Each language has a character set that contains all allowed characters for that specific \
   language. If you use unsupported characters, your custom vocabulary request fails. Refer to {{: \
   https://docs.aws.amazon.com/transcribe/latest/dg/charsets.html }Character Sets for Custom \
   Vocabularies} to get the character set for your language.\n\n\
  \ For more information, see {{: \
   https://docs.aws.amazon.com/transcribe/latest/dg/custom-vocabulary.html }Custom vocabularies}."]

module CreateVocabulary : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `ConflictException of conflict_exception
    | `InternalFailureException of internal_failure_exception
    | `LimitExceededException of limit_exceeded_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_vocabulary_request ->
    ( create_vocabulary_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `ConflictException of conflict_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_vocabulary_request ->
    ( create_vocabulary_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `ConflictException of conflict_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates a new custom vocabulary.\n\n\
  \ When creating a new custom vocabulary, you can either upload a text file that contains your \
   new entries, phrases, and terms into an Amazon S3 bucket and include the URI in your request. \
   Or you can include a list of terms directly in your request using the \
   {!Types.type-create_vocabulary_request.phrases} flag.\n\n\
  \ Each language has a character set that contains all allowed characters for that specific \
   language. If you use unsupported characters, your custom vocabulary request fails. Refer to {{: \
   https://docs.aws.amazon.com/transcribe/latest/dg/charsets.html }Character Sets for Custom \
   Vocabularies} to get the character set for your language.\n\n\
  \ For more information, see {{: \
   https://docs.aws.amazon.com/transcribe/latest/dg/custom-vocabulary.html }Custom vocabularies}."]

module CreateVocabularyFilter : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `ConflictException of conflict_exception
    | `InternalFailureException of internal_failure_exception
    | `LimitExceededException of limit_exceeded_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_vocabulary_filter_request ->
    ( create_vocabulary_filter_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `ConflictException of conflict_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_vocabulary_filter_request ->
    ( create_vocabulary_filter_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `ConflictException of conflict_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates a new custom vocabulary filter.\n\n\
  \ You can use custom vocabulary filters to mask, delete, or flag specific words from your \
   transcript. Custom vocabulary filters are commonly used to mask profanity in transcripts.\n\n\
  \ Each language has a character set that contains all allowed characters for that specific \
   language. If you use unsupported characters, your custom vocabulary filter request fails. Refer \
   to {{: https://docs.aws.amazon.com/transcribe/latest/dg/charsets.html }Character Sets for \
   Custom Vocabularies} to get the character set for your language.\n\n\
  \ For more information, see {{: \
   https://docs.aws.amazon.com/transcribe/latest/dg/vocabulary-filtering.html }Vocabulary \
   filtering}."]

module DeleteCallAnalyticsCategory : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `InternalFailureException of internal_failure_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_call_analytics_category_request ->
    ( delete_call_analytics_category_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_call_analytics_category_request ->
    ( delete_call_analytics_category_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes a Call Analytics category. To use this operation, specify the name of the category you \
   want to delete using {!Types.type-delete_call_analytics_category_request.category_name}. \
   Category names are case sensitive."]

module DeleteCallAnalyticsJob : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `InternalFailureException of internal_failure_exception
    | `LimitExceededException of limit_exceeded_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_call_analytics_job_request ->
    ( delete_call_analytics_job_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_call_analytics_job_request ->
    ( delete_call_analytics_job_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes a Call Analytics job. To use this operation, specify the name of the job you want to \
   delete using {!Types.type-delete_call_analytics_job_request.call_analytics_job_name}. Job names \
   are case sensitive."]

module DeleteLanguageModel : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `InternalFailureException of internal_failure_exception
    | `LimitExceededException of limit_exceeded_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_language_model_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_language_model_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes a custom language model. To use this operation, specify the name of the language model \
   you want to delete using {!Types.type-delete_language_model_request.model_name}. custom \
   language model names are case sensitive."]

module DeleteMedicalScribeJob : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `InternalFailureException of internal_failure_exception
    | `LimitExceededException of limit_exceeded_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_medical_scribe_job_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_medical_scribe_job_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes a Medical Scribe job. To use this operation, specify the name of the job you want to \
   delete using {!Types.type-delete_medical_scribe_job_request.medical_scribe_job_name}. Job names \
   are case sensitive."]

module DeleteMedicalTranscriptionJob : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `InternalFailureException of internal_failure_exception
    | `LimitExceededException of limit_exceeded_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_medical_transcription_job_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_medical_transcription_job_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes a medical transcription job. To use this operation, specify the name of the job you \
   want to delete using \
   {!Types.type-delete_medical_transcription_job_request.medical_transcription_job_name}. Job \
   names are case sensitive."]

module DeleteMedicalVocabulary : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `InternalFailureException of internal_failure_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_medical_vocabulary_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_medical_vocabulary_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes a custom medical vocabulary. To use this operation, specify the name of the custom \
   vocabulary you want to delete using \
   {!Types.type-delete_medical_vocabulary_request.vocabulary_name}. Custom vocabulary names are \
   case sensitive."]

module DeleteTranscriptionJob : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `InternalFailureException of internal_failure_exception
    | `LimitExceededException of limit_exceeded_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_transcription_job_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_transcription_job_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes a transcription job. To use this operation, specify the name of the job you want to \
   delete using {!Types.type-delete_transcription_job_request.transcription_job_name}. Job names \
   are case sensitive."]

module DeleteVocabulary : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `InternalFailureException of internal_failure_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_vocabulary_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_vocabulary_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes a custom vocabulary. To use this operation, specify the name of the custom vocabulary \
   you want to delete using {!Types.type-delete_vocabulary_request.vocabulary_name}. Custom \
   vocabulary names are case sensitive."]

module DeleteVocabularyFilter : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `InternalFailureException of internal_failure_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_vocabulary_filter_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_vocabulary_filter_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes a custom vocabulary filter. To use this operation, specify the name of the custom \
   vocabulary filter you want to delete using \
   {!Types.type-delete_vocabulary_filter_request.vocabulary_filter_name}. Custom vocabulary filter \
   names are case sensitive."]

module DescribeLanguageModel : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `InternalFailureException of internal_failure_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_language_model_request ->
    ( describe_language_model_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_language_model_request ->
    ( describe_language_model_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Provides information about the specified custom language model.\n\n\
  \ This operation also shows if the base language model that you used to create your custom \
   language model has been updated. If Amazon Transcribe has updated the base model, you can \
   create a new custom language model using the updated base model.\n\n\
  \ If you tried to create a new custom language model and the request wasn't successful, you can \
   use {!module-DescribeLanguageModel} to help identify the reason for this failure."]

module GetCallAnalyticsCategory : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `InternalFailureException of internal_failure_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_call_analytics_category_request ->
    ( get_call_analytics_category_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_call_analytics_category_request ->
    ( get_call_analytics_category_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Provides information about the specified Call Analytics category.\n\n\
  \ To get a list of your Call Analytics categories, use the operation."]

module GetCallAnalyticsJob : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `InternalFailureException of internal_failure_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_call_analytics_job_request ->
    ( get_call_analytics_job_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_call_analytics_job_request ->
    ( get_call_analytics_job_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Provides information about the specified Call Analytics job.\n\n\
  \ To view the job's status, refer to {!Types.type-call_analytics_job_status}. If the status is \
   [COMPLETED], the job is finished. You can find your completed transcript at the URI specified \
   in [TranscriptFileUri]. If the status is [FAILED], {!Types.type-failure_reason} provides \
   details on why your transcription job failed.\n\n\
  \ If you enabled personally identifiable information (PII) redaction, the redacted transcript \
   appears at the location specified in [RedactedTranscriptFileUri].\n\n\
  \ If you chose to redact the audio in your media file, you can find your redacted media file at \
   the location specified in [RedactedMediaFileUri].\n\n\
  \ To get a list of your Call Analytics jobs, use the operation."]

module GetMedicalScribeJob : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `InternalFailureException of internal_failure_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_medical_scribe_job_request ->
    ( get_medical_scribe_job_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_medical_scribe_job_request ->
    ( get_medical_scribe_job_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Provides information about the specified Medical Scribe job.\n\n\
  \ To view the status of the specified medical transcription job, check the \
   {!Types.type-medical_scribe_job_status} field. If the status is [COMPLETED], the job is \
   finished. You can find the results at the location specified in \
   {!Types.type-medical_scribe_output}. If the status is [FAILED], {!Types.type-failure_reason} \
   provides details on why your Medical Scribe job failed.\n\n\
  \ To get a list of your Medical Scribe jobs, use the operation."]

module GetMedicalTranscriptionJob : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `InternalFailureException of internal_failure_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_medical_transcription_job_request ->
    ( get_medical_transcription_job_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_medical_transcription_job_request ->
    ( get_medical_transcription_job_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Provides information about the specified medical transcription job.\n\n\
  \ To view the status of the specified medical transcription job, check the \
   {!Types.type-transcription_job_status} field. If the status is [COMPLETED], the job is \
   finished. You can find the results at the location specified in [TranscriptFileUri]. If the \
   status is [FAILED], {!Types.type-failure_reason} provides details on why your transcription job \
   failed.\n\n\
  \ To get a list of your medical transcription jobs, use the operation."]

module GetMedicalVocabulary : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `InternalFailureException of internal_failure_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_medical_vocabulary_request ->
    ( get_medical_vocabulary_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_medical_vocabulary_request ->
    ( get_medical_vocabulary_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Provides information about the specified custom medical vocabulary.\n\n\
  \ To view the status of the specified custom medical vocabulary, check the \
   {!Types.type-get_medical_vocabulary_response.vocabulary_state} field. If the status is [READY], \
   your custom vocabulary is available to use. If the status is [FAILED], \
   {!Types.type-get_medical_vocabulary_response.failure_reason} provides details on why your \
   vocabulary failed.\n\n\
  \ To get a list of your custom medical vocabularies, use the operation."]

module GetTranscriptionJob : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `InternalFailureException of internal_failure_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_transcription_job_request ->
    ( get_transcription_job_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_transcription_job_request ->
    ( get_transcription_job_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Provides information about the specified transcription job.\n\n\
  \ To view the status of the specified transcription job, check the \
   {!Types.type-transcription_job_status} field. If the status is [COMPLETED], the job is \
   finished. You can find the results at the location specified in [TranscriptFileUri]. If the \
   status is [FAILED], {!Types.type-failure_reason} provides details on why your transcription job \
   failed.\n\n\
  \ If you enabled content redaction, the redacted transcript can be found at the location \
   specified in [RedactedTranscriptFileUri].\n\n\
  \ To get a list of your transcription jobs, use the operation."]

module GetVocabulary : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `InternalFailureException of internal_failure_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_vocabulary_request ->
    ( get_vocabulary_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_vocabulary_request ->
    ( get_vocabulary_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Provides information about the specified custom vocabulary.\n\n\
  \ To view the status of the specified custom vocabulary, check the \
   {!Types.type-get_vocabulary_response.vocabulary_state} field. If the status is [READY], your \
   custom vocabulary is available to use. If the status is [FAILED], \
   {!Types.type-get_vocabulary_response.failure_reason} provides details on why your custom \
   vocabulary failed.\n\n\
  \ To get a list of your custom vocabularies, use the operation."]

module GetVocabularyFilter : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `InternalFailureException of internal_failure_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_vocabulary_filter_request ->
    ( get_vocabulary_filter_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_vocabulary_filter_request ->
    ( get_vocabulary_filter_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Provides information about the specified custom vocabulary filter.\n\n\
  \ To get a list of your custom vocabulary filters, use the operation."]

module ListCallAnalyticsCategories : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `InternalFailureException of internal_failure_exception
    | `LimitExceededException of limit_exceeded_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_call_analytics_categories_request ->
    ( list_call_analytics_categories_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_call_analytics_categories_request ->
    ( list_call_analytics_categories_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Provides a list of Call Analytics categories, including all rules that make up each category.\n\n\
  \ To get detailed information about a specific Call Analytics category, use the operation."]

module ListCallAnalyticsJobs : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `InternalFailureException of internal_failure_exception
    | `LimitExceededException of limit_exceeded_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_call_analytics_jobs_request ->
    ( list_call_analytics_jobs_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_call_analytics_jobs_request ->
    ( list_call_analytics_jobs_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Provides a list of Call Analytics jobs that match the specified criteria. If no criteria are \
   specified, all Call Analytics jobs are returned.\n\n\
  \ To get detailed information about a specific Call Analytics job, use the operation."]

module ListLanguageModels : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `InternalFailureException of internal_failure_exception
    | `LimitExceededException of limit_exceeded_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_language_models_request ->
    ( list_language_models_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_language_models_request ->
    ( list_language_models_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Provides a list of custom language models that match the specified criteria. If no criteria are \
   specified, all custom language models are returned.\n\n\
  \ To get detailed information about a specific custom language model, use the operation."]

module ListMedicalScribeJobs : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `InternalFailureException of internal_failure_exception
    | `LimitExceededException of limit_exceeded_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_medical_scribe_jobs_request ->
    ( list_medical_scribe_jobs_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_medical_scribe_jobs_request ->
    ( list_medical_scribe_jobs_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Provides a list of Medical Scribe jobs that match the specified criteria. If no criteria are \
   specified, all Medical Scribe jobs are returned.\n\n\
  \ To get detailed information about a specific Medical Scribe job, use the operation."]

module ListMedicalTranscriptionJobs : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `InternalFailureException of internal_failure_exception
    | `LimitExceededException of limit_exceeded_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_medical_transcription_jobs_request ->
    ( list_medical_transcription_jobs_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_medical_transcription_jobs_request ->
    ( list_medical_transcription_jobs_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Provides a list of medical transcription jobs that match the specified criteria. If no criteria \
   are specified, all medical transcription jobs are returned.\n\n\
  \ To get detailed information about a specific medical transcription job, use the operation."]

module ListMedicalVocabularies : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `InternalFailureException of internal_failure_exception
    | `LimitExceededException of limit_exceeded_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_medical_vocabularies_request ->
    ( list_medical_vocabularies_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_medical_vocabularies_request ->
    ( list_medical_vocabularies_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Provides a list of custom medical vocabularies that match the specified criteria. If no \
   criteria are specified, all custom medical vocabularies are returned.\n\n\
  \ To get detailed information about a specific custom medical vocabulary, use the operation."]

module ListTagsForResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `InternalFailureException of internal_failure_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_tags_for_resource_request ->
    ( list_tags_for_resource_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_tags_for_resource_request ->
    ( list_tags_for_resource_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Lists all tags associated with the specified transcription job, vocabulary, model, or resource.\n\n\
  \ To learn more about using tags with Amazon Transcribe, refer to {{: \
   https://docs.aws.amazon.com/transcribe/latest/dg/tagging.html }Tagging resources}."]

module ListTranscriptionJobs : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `InternalFailureException of internal_failure_exception
    | `LimitExceededException of limit_exceeded_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_transcription_jobs_request ->
    ( list_transcription_jobs_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_transcription_jobs_request ->
    ( list_transcription_jobs_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Provides a list of transcription jobs that match the specified criteria. If no criteria are \
   specified, all transcription jobs are returned.\n\n\
  \ To get detailed information about a specific transcription job, use the operation."]

module ListVocabularies : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `InternalFailureException of internal_failure_exception
    | `LimitExceededException of limit_exceeded_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_vocabularies_request ->
    ( list_vocabularies_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_vocabularies_request ->
    ( list_vocabularies_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Provides a list of custom vocabularies that match the specified criteria. If no criteria are \
   specified, all custom vocabularies are returned.\n\n\
  \ To get detailed information about a specific custom vocabulary, use the operation."]

module ListVocabularyFilters : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `InternalFailureException of internal_failure_exception
    | `LimitExceededException of limit_exceeded_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_vocabulary_filters_request ->
    ( list_vocabulary_filters_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_vocabulary_filters_request ->
    ( list_vocabulary_filters_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Provides a list of custom vocabulary filters that match the specified criteria. If no criteria \
   are specified, all custom vocabularies are returned.\n\n\
  \ To get detailed information about a specific custom vocabulary filter, use the operation."]

module StartCallAnalyticsJob : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `ConflictException of conflict_exception
    | `InternalFailureException of internal_failure_exception
    | `LimitExceededException of limit_exceeded_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    start_call_analytics_job_request ->
    ( start_call_analytics_job_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `ConflictException of conflict_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    start_call_analytics_job_request ->
    ( start_call_analytics_job_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `ConflictException of conflict_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Transcribes the audio from a customer service call and applies any additional Request \
   Parameters you choose to include in your request.\n\n\
  \ In addition to many standard transcription features, Call Analytics provides you with call \
   characteristics, call summarization, speaker sentiment, and optional redaction of your text \
   transcript and your audio file. You can also apply custom categories to flag specified \
   conditions. To learn more about these features and insights, refer to {{: \
   https://docs.aws.amazon.com/transcribe/latest/dg/call-analytics.html }Analyzing call center \
   audio with Call Analytics}.\n\n\
  \ If you want to apply categories to your Call Analytics job, you must create them before \
   submitting your job request. Categories cannot be retroactively applied to a job. To create a \
   new category, use the operation. To learn more about Call Analytics categories, see {{: \
   https://docs.aws.amazon.com/transcribe/latest/dg/tca-categories-batch.html }Creating categories \
   for post-call transcriptions} and {{: \
   https://docs.aws.amazon.com/transcribe/latest/dg/tca-categories-stream.html }Creating \
   categories for real-time transcriptions}.\n\n\
  \ To make a {!module-StartCallAnalyticsJob} request, you must first upload your media file into \
   an Amazon S3 bucket; you can then specify the Amazon S3 location of the file using the \
   {!Types.type-start_call_analytics_job_request.media} parameter.\n\n\
  \ Job queuing is available for Call Analytics jobs. If you pass a \
   {!Types.type-start_call_analytics_job_request.data_access_role_arn} in your request and you \
   exceed your Concurrent Job Limit, your job will automatically be added to a queue to be \
   processed once your concurrent job count is below the limit.\n\n\
  \ You must include the following parameters in your {!module-StartCallAnalyticsJob} request:\n\n\
  \ \n\
   {ul {- [region]: The Amazon Web Services Region where you are making your request. For a list \
   of Amazon Web Services Regions supported with Amazon Transcribe, refer to {{: \
   https://docs.aws.amazon.com/general/latest/gr/transcribe.html }Amazon Transcribe endpoints and \
   quotas}.} {- {!Types.type-start_call_analytics_job_request.call_analytics_job_name}: A custom \
   name that you create for your transcription job that's unique within your Amazon Web Services \
   account.} {- {!Types.type-start_call_analytics_job_request.media} ([MediaFileUri] or \
   [RedactedMediaFileUri]): The Amazon S3 location of your media file.}}\n\
  \  With Call Analytics, you can redact the audio contained in your media file by including \
   [RedactedMediaFileUri], instead of [MediaFileUri], to specify the location of your input audio. \
   If you choose to redact your audio, you can find your redacted media at the location specified \
   in the [RedactedMediaFileUri] field of your response."]

module StartMedicalScribeJob : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `ConflictException of conflict_exception
    | `InternalFailureException of internal_failure_exception
    | `LimitExceededException of limit_exceeded_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    start_medical_scribe_job_request ->
    ( start_medical_scribe_job_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `ConflictException of conflict_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    start_medical_scribe_job_request ->
    ( start_medical_scribe_job_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `ConflictException of conflict_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Transcribes patient-clinician conversations and generates clinical notes. \n\n\
  \ Amazon Web Services HealthScribe automatically provides rich conversation transcripts, \
   identifies speaker roles, classifies dialogues, extracts medical terms, and generates \
   preliminary clinical notes. To learn more about these features, refer to {{: \
   https://docs.aws.amazon.com/transcribe/latest/dg/health-scribe.html }Amazon Web Services \
   HealthScribe}.\n\n\
  \ To make a {!module-StartMedicalScribeJob} request, you must first upload your media file into \
   an Amazon S3 bucket; you can then specify the Amazon S3 location of the file using the \
   {!Types.type-start_medical_scribe_job_request.media} parameter.\n\n\
  \ You must include the following parameters in your {!module-StartMedicalTranscriptionJob} \
   request:\n\n\
  \ \n\
   {ul {- {!Types.type-start_medical_scribe_job_request.data_access_role_arn}: The ARN of an IAM \
   role with the these minimum permissions: read permission on input file Amazon S3 bucket \
   specified in {!Types.type-start_medical_scribe_job_request.media}, write permission on the \
   Amazon S3 bucket specified in \
   {!Types.type-start_medical_scribe_job_request.output_bucket_name}, and full permissions on the \
   KMS key specified in \
   {!Types.type-start_medical_scribe_job_request.output_encryption_kms_key_id} (if set). The role \
   should also allow [transcribe.amazonaws.com] to assume it.} {- \
   {!Types.type-start_medical_scribe_job_request.media} ([MediaFileUri]): The Amazon S3 location \
   of your media file.} {- {!Types.type-start_medical_scribe_job_request.medical_scribe_job_name}: \
   A custom name you create for your MedicalScribe job that is unique within your Amazon Web \
   Services account.} {- {!Types.type-start_medical_scribe_job_request.output_bucket_name}: The \
   Amazon S3 bucket where you want your output files stored.} {- \
   {!Types.type-start_medical_scribe_job_request.settings}: A \
   {!Types.type-medical_scribe_settings} object that must set exactly one of [ShowSpeakerLabels] \
   or [ChannelIdentification] to true. If [ShowSpeakerLabels] is true, [MaxSpeakerLabels] must \
   also be set.} {- {!Types.type-start_medical_scribe_job_request.channel_definitions}: A \
   {!Types.type-medical_scribe_channel_definitions} array should be set if and only if the \
   [ChannelIdentification] value of {!Types.type-start_medical_scribe_job_request.settings} is set \
   to true.}}"]

module StartMedicalTranscriptionJob : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `ConflictException of conflict_exception
    | `InternalFailureException of internal_failure_exception
    | `LimitExceededException of limit_exceeded_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    start_medical_transcription_job_request ->
    ( start_medical_transcription_job_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `ConflictException of conflict_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    start_medical_transcription_job_request ->
    ( start_medical_transcription_job_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `ConflictException of conflict_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Transcribes the audio from a medical dictation or conversation and applies any additional \
   Request Parameters you choose to include in your request.\n\n\
  \ In addition to many standard transcription features, Amazon Transcribe Medical provides you \
   with a robust medical vocabulary and, optionally, content identification, which adds flags to \
   personal health information (PHI). To learn more about these features, refer to {{: \
   https://docs.aws.amazon.com/transcribe/latest/dg/how-it-works-med.html }How Amazon Transcribe \
   Medical works}.\n\n\
  \ To make a {!module-StartMedicalTranscriptionJob} request, you must first upload your media \
   file into an Amazon S3 bucket; you can then specify the Amazon S3 location of the file using \
   the {!Types.type-start_medical_transcription_job_request.media} parameter.\n\n\
  \ You must include the following parameters in your {!module-StartMedicalTranscriptionJob} \
   request:\n\n\
  \ \n\
   {ul {- [region]: The Amazon Web Services Region where you are making your request. For a list \
   of Amazon Web Services Regions supported with Amazon Transcribe, refer to {{: \
   https://docs.aws.amazon.com/general/latest/gr/transcribe.html }Amazon Transcribe endpoints and \
   quotas}.} {- \
   {!Types.type-start_medical_transcription_job_request.medical_transcription_job_name}: A custom \
   name you create for your transcription job that is unique within your Amazon Web Services \
   account.} {- {!Types.type-start_medical_transcription_job_request.media} ([MediaFileUri]): The \
   Amazon S3 location of your media file.} {- \
   {!Types.type-start_medical_transcription_job_request.language_code}: This must be [en-US].} {- \
   {!Types.type-start_medical_transcription_job_request.output_bucket_name}: The Amazon S3 bucket \
   where you want your transcript stored. If you want your output stored in a sub-folder of this \
   bucket, you must also include \
   {!Types.type-start_medical_transcription_job_request.output_key}.} {- \
   {!Types.type-start_medical_transcription_job_request.specialty}: This must be [PRIMARYCARE].} \
   {- {!Types.type-start_medical_transcription_job_request.type_}: Choose whether your audio is a \
   conversation or a dictation.}}"]

module StartTranscriptionJob : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `ConflictException of conflict_exception
    | `InternalFailureException of internal_failure_exception
    | `LimitExceededException of limit_exceeded_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    start_transcription_job_request ->
    ( start_transcription_job_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `ConflictException of conflict_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    start_transcription_job_request ->
    ( start_transcription_job_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `ConflictException of conflict_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Transcribes the audio from a media file and applies any additional Request Parameters you \
   choose to include in your request.\n\n\
  \ To make a {!module-StartTranscriptionJob} request, you must first upload your media file into \
   an Amazon S3 bucket; you can then specify the Amazon S3 location of the file using the \
   {!Types.type-start_transcription_job_request.media} parameter.\n\n\
  \ You must include the following parameters in your {!module-StartTranscriptionJob} request:\n\n\
  \ \n\
   {ul {- [region]: The Amazon Web Services Region where you are making your request. For a list \
   of Amazon Web Services Regions supported with Amazon Transcribe, refer to {{: \
   https://docs.aws.amazon.com/general/latest/gr/transcribe.html }Amazon Transcribe endpoints and \
   quotas}.} {- {!Types.type-start_transcription_job_request.transcription_job_name}: A custom \
   name you create for your transcription job that is unique within your Amazon Web Services \
   account.} {- {!Types.type-start_transcription_job_request.media} ([MediaFileUri]): The Amazon \
   S3 location of your media file.} {- One of \
   {!Types.type-start_transcription_job_request.language_code}, \
   {!Types.type-start_transcription_job_request.identify_language}, or \
   {!Types.type-start_transcription_job_request.identify_multiple_languages}: If you know the \
   language of your media file, specify it using the \
   {!Types.type-start_transcription_job_request.language_code} parameter; you can find all valid \
   language codes in the {{: \
   https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html }Supported languages} \
   table. If you do not know the languages spoken in your media, use either \
   {!Types.type-start_transcription_job_request.identify_language} or \
   {!Types.type-start_transcription_job_request.identify_multiple_languages} and let Amazon \
   Transcribe identify the languages for you.}}"]

module TagResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `ConflictException of conflict_exception
    | `InternalFailureException of internal_failure_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    tag_resource_request ->
    ( tag_resource_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `ConflictException of conflict_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    tag_resource_request ->
    ( tag_resource_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `ConflictException of conflict_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Adds one or more custom tags, each in the form of a key:value pair, to the specified resource.\n\n\
  \ To learn more about using tags with Amazon Transcribe, refer to {{: \
   https://docs.aws.amazon.com/transcribe/latest/dg/tagging.html }Tagging resources}."]

module UntagResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `ConflictException of conflict_exception
    | `InternalFailureException of internal_failure_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    untag_resource_request ->
    ( untag_resource_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `ConflictException of conflict_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    untag_resource_request ->
    ( untag_resource_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `ConflictException of conflict_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Removes the specified tags from the specified Amazon Transcribe resource.\n\n\
  \ If you include {!module-UntagResource} in your request, you must also include \
   {!Types.type-untag_resource_request.resource_arn} and \
   {!Types.type-untag_resource_request.tag_keys}."]

module UpdateCallAnalyticsCategory : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `ConflictException of conflict_exception
    | `InternalFailureException of internal_failure_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_call_analytics_category_request ->
    ( update_call_analytics_category_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `ConflictException of conflict_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_call_analytics_category_request ->
    ( update_call_analytics_category_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `ConflictException of conflict_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Updates the specified Call Analytics category with new rules. Note that the \
   {!module-UpdateCallAnalyticsCategory} operation overwrites all existing rules contained in the \
   specified category. You cannot append additional rules onto an existing category.\n\n\
  \ To create a new category, see ."]

module UpdateMedicalVocabulary : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `ConflictException of conflict_exception
    | `InternalFailureException of internal_failure_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_medical_vocabulary_request ->
    ( update_medical_vocabulary_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `ConflictException of conflict_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_medical_vocabulary_request ->
    ( update_medical_vocabulary_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `ConflictException of conflict_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Updates an existing custom medical vocabulary with new values. This operation overwrites all \
   existing information with your new values; you cannot append new terms onto an existing custom \
   vocabulary."]

module UpdateVocabulary : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `ConflictException of conflict_exception
    | `InternalFailureException of internal_failure_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_vocabulary_request ->
    ( update_vocabulary_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `ConflictException of conflict_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_vocabulary_request ->
    ( update_vocabulary_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `ConflictException of conflict_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Updates an existing custom vocabulary with new values. This operation overwrites all existing \
   information with your new values; you cannot append new terms onto an existing custom \
   vocabulary."]

module UpdateVocabularyFilter : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `BadRequestException of bad_request_exception
    | `InternalFailureException of internal_failure_exception
    | `LimitExceededException of limit_exceeded_exception
    | `NotFoundException of not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_vocabulary_filter_request ->
    ( update_vocabulary_filter_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_vocabulary_filter_request ->
    ( update_vocabulary_filter_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `BadRequestException of bad_request_exception
      | `InternalFailureException of internal_failure_exception
      | `LimitExceededException of limit_exceeded_exception
      | `NotFoundException of not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Updates an existing custom vocabulary filter with a new list of words. The new list you provide \
   overwrites all previous entries; you cannot append new terms onto an existing custom vocabulary \
   filter."]
