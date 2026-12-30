type nonrec word = string [@@ocaml.doc ""]

type nonrec words = word list [@@ocaml.doc ""]

type nonrec vocabulary_state =
  | FAILED [@ocaml.doc ""]
  | READY [@ocaml.doc ""]
  | PENDING [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec vocabulary_name = string [@@ocaml.doc ""]

type nonrec language_code =
  | ZU_ZA [@ocaml.doc ""]
  | ZH_HK [@ocaml.doc ""]
  | WO_SN [@ocaml.doc ""]
  | UZ_UZ [@ocaml.doc ""]
  | UK_UA [@ocaml.doc ""]
  | UG_CN [@ocaml.doc ""]
  | TT_RU [@ocaml.doc ""]
  | TL_PH [@ocaml.doc ""]
  | SW_UG [@ocaml.doc ""]
  | SW_TZ [@ocaml.doc ""]
  | SW_RW [@ocaml.doc ""]
  | SW_KE [@ocaml.doc ""]
  | SW_BI [@ocaml.doc ""]
  | SU_ID [@ocaml.doc ""]
  | SR_RS [@ocaml.doc ""]
  | SQ_AL [@ocaml.doc ""]
  | SO_SO [@ocaml.doc ""]
  | SL_SI [@ocaml.doc ""]
  | SK_SK [@ocaml.doc ""]
  | SI_LK [@ocaml.doc ""]
  | RW_RW [@ocaml.doc ""]
  | RO_RO [@ocaml.doc ""]
  | PS_AF [@ocaml.doc ""]
  | PL_PL [@ocaml.doc ""]
  | PA_IN [@ocaml.doc ""]
  | OR_IN [@ocaml.doc ""]
  | NE_NP [@ocaml.doc ""]
  | NO_NO [@ocaml.doc ""]
  | MT_MT [@ocaml.doc ""]
  | MR_IN [@ocaml.doc ""]
  | MN_MN [@ocaml.doc ""]
  | ML_IN [@ocaml.doc ""]
  | MK_MK [@ocaml.doc ""]
  | MI_NZ [@ocaml.doc ""]
  | MHR_RU [@ocaml.doc ""]
  | LV_LV [@ocaml.doc ""]
  | LT_LT [@ocaml.doc ""]
  | LG_IN [@ocaml.doc ""]
  | KY_KG [@ocaml.doc ""]
  | KN_IN [@ocaml.doc ""]
  | KK_KZ [@ocaml.doc ""]
  | KAB_DZ [@ocaml.doc ""]
  | KA_GE [@ocaml.doc ""]
  | IS_IS [@ocaml.doc ""]
  | HY_AM [@ocaml.doc ""]
  | HU_HU [@ocaml.doc ""]
  | HR_HR [@ocaml.doc ""]
  | HA_NG [@ocaml.doc ""]
  | GU_IN [@ocaml.doc ""]
  | GL_ES [@ocaml.doc ""]
  | FI_FI [@ocaml.doc ""]
  | EU_ES [@ocaml.doc ""]
  | ET_ET [@ocaml.doc ""]
  | ET_EE [@ocaml.doc ""]
  | EL_GR [@ocaml.doc ""]
  | CY_WL [@ocaml.doc ""]
  | CS_CZ [@ocaml.doc ""]
  | CKB_IR [@ocaml.doc ""]
  | CKB_IQ [@ocaml.doc ""]
  | CA_ES [@ocaml.doc ""]
  | BS_BA [@ocaml.doc ""]
  | BN_IN [@ocaml.doc ""]
  | BG_BG [@ocaml.doc ""]
  | BE_BY [@ocaml.doc ""]
  | BA_RU [@ocaml.doc ""]
  | AZ_AZ [@ocaml.doc ""]
  | AST_ES [@ocaml.doc ""]
  | AB_GE [@ocaml.doc ""]
  | SV_SE [@ocaml.doc ""]
  | VI_VN [@ocaml.doc ""]
  | EN_NZ [@ocaml.doc ""]
  | EN_ZA [@ocaml.doc ""]
  | TH_TH [@ocaml.doc ""]
  | ZH_TW [@ocaml.doc ""]
  | ZH_CN [@ocaml.doc ""]
  | TR_TR [@ocaml.doc ""]
  | TE_IN [@ocaml.doc ""]
  | TA_IN [@ocaml.doc ""]
  | RU_RU [@ocaml.doc ""]
  | PT_PT [@ocaml.doc ""]
  | PT_BR [@ocaml.doc ""]
  | NL_NL [@ocaml.doc ""]
  | MS_MY [@ocaml.doc ""]
  | MY_MM [@ocaml.doc ""]
  | KO_KR [@ocaml.doc ""]
  | KM_KH [@ocaml.doc ""]
  | JV_ID [@ocaml.doc ""]
  | JA_JP [@ocaml.doc ""]
  | IT_IT [@ocaml.doc ""]
  | ID_ID [@ocaml.doc ""]
  | HT_HT [@ocaml.doc ""]
  | HI_IN [@ocaml.doc ""]
  | HE_IL [@ocaml.doc ""]
  | GD_GB [@ocaml.doc ""]
  | GA_IE [@ocaml.doc ""]
  | FR_FR [@ocaml.doc ""]
  | FR_CA [@ocaml.doc ""]
  | FA_IR [@ocaml.doc ""]
  | FA_AF [@ocaml.doc ""]
  | ES_US [@ocaml.doc ""]
  | ES_MX [@ocaml.doc ""]
  | ES_ES [@ocaml.doc ""]
  | EN_WL [@ocaml.doc ""]
  | EN_US [@ocaml.doc ""]
  | EN_IN [@ocaml.doc ""]
  | EN_IE [@ocaml.doc ""]
  | EN_GB [@ocaml.doc ""]
  | EN_AU [@ocaml.doc ""]
  | EN_AB [@ocaml.doc ""]
  | DE_DE [@ocaml.doc ""]
  | DE_CH [@ocaml.doc ""]
  | DA_DK [@ocaml.doc ""]
  | CY_GB [@ocaml.doc ""]
  | AM_ET [@ocaml.doc ""]
  | AR_SA [@ocaml.doc ""]
  | AR_AE [@ocaml.doc ""]
  | AF_ZA [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec date_time = Smaws_Lib.CoreTypes.Timestamp.t [@@ocaml.doc ""]

type nonrec vocabulary_info = {
  vocabulary_state : vocabulary_state option;
      [@ocaml.doc
        "The processing state of your custom vocabulary. If the state is [READY], you can use the \
         custom vocabulary in a [StartTranscriptionJob] request."]
  last_modified_time : date_time option;
      [@ocaml.doc
        "The date and time the specified custom vocabulary was last modified.\n\n\
        \ Timestamps are in the format [YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC]. For example, \
         [2022-05-04T12:32:58.761000-07:00] represents 12:32 PM UTC-7 on May 4, 2022."]
  language_code : language_code option;
      [@ocaml.doc
        "The language code used to create your custom vocabulary. Each custom vocabulary must \
         contain terms in only one language.\n\n\
        \ A custom vocabulary can only be used to transcribe files in the same language as the \
         custom vocabulary. For example, if you create a custom vocabulary using US English \
         ([en-US]), you can only apply this custom vocabulary to files that contain English audio."]
  vocabulary_name : vocabulary_name option;
      [@ocaml.doc
        "A unique name, chosen by you, for your custom vocabulary. This name is case sensitive, \
         cannot contain spaces, and must be unique within an Amazon Web Services account."]
}
[@@ocaml.doc
  "Provides information about a custom vocabulary, including the language of the custom \
   vocabulary, when it was last modified, its name, and the processing state."]

type nonrec vocabulary_filter_name = string [@@ocaml.doc ""]

type nonrec vocabulary_filter_info = {
  last_modified_time : date_time option;
      [@ocaml.doc
        "The date and time the specified custom vocabulary filter was last modified.\n\n\
        \ Timestamps are in the format [YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC]. For example, \
         [2022-05-04T12:32:58.761000-07:00] represents 12:32 PM UTC-7 on May 4, 2022."]
  language_code : language_code option;
      [@ocaml.doc
        "The language code that represents the language of the entries in your vocabulary filter. \
         Each custom vocabulary filter must contain terms in only one language.\n\n\
        \ A custom vocabulary filter can only be used to transcribe files in the same language as \
         the filter. For example, if you create a custom vocabulary filter using US English \
         ([en-US]), you can only apply this filter to files that contain English audio.\n\n\
        \ For a list of supported languages and their associated language codes, refer to the {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html }Supported \
         languages} table."]
  vocabulary_filter_name : vocabulary_filter_name option;
      [@ocaml.doc
        "A unique name, chosen by you, for your custom vocabulary filter. This name is case \
         sensitive, cannot contain spaces, and must be unique within an Amazon Web Services \
         account."]
}
[@@ocaml.doc
  "Provides information about a custom vocabulary filter, including the language of the filter, \
   when it was last modified, and its name."]

type nonrec vocabulary_filters = vocabulary_filter_info list [@@ocaml.doc ""]

type nonrec vocabulary_filter_method =
  | TAG [@ocaml.doc ""]
  | MASK [@ocaml.doc ""]
  | REMOVE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec vocabularies = vocabulary_info list [@@ocaml.doc ""]

type nonrec uri = string [@@ocaml.doc ""]

type nonrec update_vocabulary_response = {
  vocabulary_state : vocabulary_state option;
      [@ocaml.doc
        "The processing state of your custom vocabulary. If the state is [READY], you can use the \
         custom vocabulary in a [StartTranscriptionJob] request."]
  last_modified_time : date_time option;
      [@ocaml.doc
        "The date and time the specified custom vocabulary was last updated.\n\n\
        \ Timestamps are in the format [YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC]. For example, \
         [2022-05-04T12:32:58.761000-07:00] represents 12:32 PM UTC-7 on May 4, 2022."]
  language_code : language_code option;
      [@ocaml.doc "The language code you selected for your custom vocabulary."]
  vocabulary_name : vocabulary_name option; [@ocaml.doc "The name of the updated custom vocabulary."]
}
[@@ocaml.doc ""]

type nonrec phrase = string [@@ocaml.doc ""]

type nonrec phrases = phrase list [@@ocaml.doc ""]

type nonrec data_access_role_arn = string [@@ocaml.doc ""]

type nonrec update_vocabulary_request = {
  data_access_role_arn : data_access_role_arn option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of an IAM role that has permissions to access the Amazon \
         S3 bucket that contains your input files (in this case, your custom vocabulary). If the \
         role that you specify doesn\226\128\153t have the appropriate permissions to access the \
         specified Amazon S3 location, your request fails.\n\n\
        \ IAM role ARNs have the format [arn:partition:iam::account:role/role-name-with-path]. For \
         example: [arn:aws:iam::111122223333:role/Admin].\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html#identifiers-arns \
         }IAM ARNs}."]
  vocabulary_file_uri : uri option;
      [@ocaml.doc
        "The Amazon S3 location of the text file that contains your custom vocabulary. The URI \
         must be located in the same Amazon Web Services Region as the resource you're calling.\n\n\
        \ Here's an example URI path: [s3://DOC-EXAMPLE-BUCKET/my-vocab-file.txt] \n\n\
        \ Note that if you include {!type-update_vocabulary_request.vocabulary_file_uri} in your \
         request, you cannot use the {!type-update_vocabulary_request.phrases} flag; you must \
         choose one or the other."]
  phrases : phrases option;
      [@ocaml.doc
        "Use this parameter if you want to update your custom vocabulary by including all desired \
         terms, as comma-separated values, within your request. The other option for updating your \
         custom vocabulary is to save your entries in a text file and upload them to an Amazon S3 \
         bucket, then specify the location of your file using the \
         {!type-update_vocabulary_request.vocabulary_file_uri} parameter.\n\n\
        \ Note that if you include {!type-update_vocabulary_request.phrases} in your request, you \
         cannot use {!type-update_vocabulary_request.vocabulary_file_uri}; you must choose one or \
         the other.\n\n\
        \ Each language has a character set that contains all allowed characters for that specific \
         language. If you use unsupported characters, your custom vocabulary filter request fails. \
         Refer to {{: https://docs.aws.amazon.com/transcribe/latest/dg/charsets.html }Character \
         Sets for Custom Vocabularies} to get the character set for your language."]
  language_code : language_code;
      [@ocaml.doc
        "The language code that represents the language of the entries in the custom vocabulary \
         you want to update. Each custom vocabulary must contain terms in only one language.\n\n\
        \ A custom vocabulary can only be used to transcribe files in the same language as the \
         custom vocabulary. For example, if you create a custom vocabulary using US English \
         ([en-US]), you can only apply this custom vocabulary to files that contain English \
         audio.\n\n\
        \ For a list of supported languages and their associated language codes, refer to the {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html }Supported \
         languages} table."]
  vocabulary_name : vocabulary_name;
      [@ocaml.doc
        "The name of the custom vocabulary you want to update. Custom vocabulary names are case \
         sensitive."]
}
[@@ocaml.doc ""]

type nonrec update_vocabulary_filter_response = {
  last_modified_time : date_time option;
      [@ocaml.doc
        "The date and time the specified custom vocabulary filter was last updated.\n\n\
        \ Timestamps are in the format [YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC]. For example, \
         [2022-05-04T12:32:58.761000-07:00] represents 12:32 PM UTC-7 on May 4, 2022."]
  language_code : language_code option;
      [@ocaml.doc "The language code you selected for your custom vocabulary filter."]
  vocabulary_filter_name : vocabulary_filter_name option;
      [@ocaml.doc "The name of the updated custom vocabulary filter."]
}
[@@ocaml.doc ""]

type nonrec update_vocabulary_filter_request = {
  data_access_role_arn : data_access_role_arn option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of an IAM role that has permissions to access the Amazon \
         S3 bucket that contains your input files (in this case, your custom vocabulary filter). \
         If the role that you specify doesn\226\128\153t have the appropriate permissions to \
         access the specified Amazon S3 location, your request fails.\n\n\
        \ IAM role ARNs have the format [arn:partition:iam::account:role/role-name-with-path]. For \
         example: [arn:aws:iam::111122223333:role/Admin].\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html#identifiers-arns \
         }IAM ARNs}."]
  vocabulary_filter_file_uri : uri option;
      [@ocaml.doc
        "The Amazon S3 location of the text file that contains your custom vocabulary filter \
         terms. The URI must be located in the same Amazon Web Services Region as the resource \
         you're calling.\n\n\
        \ Here's an example URI path: [s3://DOC-EXAMPLE-BUCKET/my-vocab-filter-file.txt] \n\n\
        \ Note that if you include \
         {!type-update_vocabulary_filter_request.vocabulary_filter_file_uri} in your request, you \
         cannot use {!type-update_vocabulary_filter_request.words}; you must choose one or the \
         other."]
  words : words option;
      [@ocaml.doc
        "Use this parameter if you want to update your custom vocabulary filter by including all \
         desired terms, as comma-separated values, within your request. The other option for \
         updating your vocabulary filter is to save your entries in a text file and upload them to \
         an Amazon S3 bucket, then specify the location of your file using the \
         {!type-update_vocabulary_filter_request.vocabulary_filter_file_uri} parameter.\n\n\
        \ Note that if you include {!type-update_vocabulary_filter_request.words} in your request, \
         you cannot use {!type-update_vocabulary_filter_request.vocabulary_filter_file_uri}; you \
         must choose one or the other.\n\n\
        \ Each language has a character set that contains all allowed characters for that specific \
         language. If you use unsupported characters, your custom vocabulary filter request fails. \
         Refer to {{: https://docs.aws.amazon.com/transcribe/latest/dg/charsets.html }Character \
         Sets for Custom Vocabularies} to get the character set for your language."]
  vocabulary_filter_name : vocabulary_filter_name;
      [@ocaml.doc
        "The name of the custom vocabulary filter you want to update. Custom vocabulary filter \
         names are case sensitive."]
}
[@@ocaml.doc ""]

type nonrec string_ = string [@@ocaml.doc ""]

type nonrec not_found_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc
  "We can't find the requested resource. Check that the specified name is correct and try your \
   request again."]

type nonrec limit_exceeded_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc
  "You've either sent too many requests or your input file is too long. Wait before retrying your \
   request, or use a smaller file and try your request again."]

type nonrec internal_failure_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc
  "There was an internal error. Check the error message, correct the issue, and try your request \
   again."]

type nonrec failure_reason = string [@@ocaml.doc ""]

type nonrec bad_request_exception = { message : failure_reason option [@ocaml.doc ""] }
[@@ocaml.doc
  "Your request didn't pass one or more validation tests. This can occur when the entity you're \
   trying to delete doesn't exist or if it's in a non-terminal state (such as [IN PROGRESS]). See \
   the exception message field for more information."]

type nonrec conflict_exception = { message : string_ option [@ocaml.doc ""] }
[@@ocaml.doc
  "A resource already exists with this name. Resource names must be unique within an Amazon Web \
   Services account."]

type nonrec update_medical_vocabulary_response = {
  vocabulary_state : vocabulary_state option;
      [@ocaml.doc
        "The processing state of your custom medical vocabulary. If the state is [READY], you can \
         use the custom vocabulary in a [StartMedicalTranscriptionJob] request."]
  last_modified_time : date_time option;
      [@ocaml.doc
        "The date and time the specified custom medical vocabulary was last updated.\n\n\
        \ Timestamps are in the format [YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC]. For example, \
         [2022-05-04T12:32:58.761000-07:00] represents 12:32 PM UTC-7 on May 4, 2022."]
  language_code : language_code option;
      [@ocaml.doc
        "The language code you selected for your custom medical vocabulary. US English ([en-US]) \
         is the only language supported with Amazon Transcribe Medical."]
  vocabulary_name : vocabulary_name option;
      [@ocaml.doc "The name of the updated custom medical vocabulary."]
}
[@@ocaml.doc ""]

type nonrec update_medical_vocabulary_request = {
  vocabulary_file_uri : uri;
      [@ocaml.doc
        "The Amazon S3 location of the text file that contains your custom medical vocabulary. The \
         URI must be located in the same Amazon Web Services Region as the resource you're \
         calling.\n\n\
        \ Here's an example URI path: [s3://DOC-EXAMPLE-BUCKET/my-vocab-file.txt]"]
  language_code : language_code;
      [@ocaml.doc
        "The language code that represents the language of the entries in the custom vocabulary \
         you want to update. US English ([en-US]) is the only language supported with Amazon \
         Transcribe Medical."]
  vocabulary_name : vocabulary_name;
      [@ocaml.doc
        "The name of the custom medical vocabulary you want to update. Custom medical vocabulary \
         names are case sensitive."]
}
[@@ocaml.doc ""]

type nonrec category_name = string [@@ocaml.doc ""]

type nonrec timestamp_milliseconds = Smaws_Lib.CoreTypes.Int64.t [@@ocaml.doc ""]

type nonrec absolute_time_range = {
  last : timestamp_milliseconds option;
      [@ocaml.doc
        "The time, in milliseconds, from the specified value until the end of your media file. \
         Amazon Transcribe searches for your specified criteria in this time segment."]
  first : timestamp_milliseconds option;
      [@ocaml.doc
        "The time, in milliseconds, from the start of your media file until the specified value. \
         Amazon Transcribe searches for your specified criteria in this time segment."]
  end_time : timestamp_milliseconds option;
      [@ocaml.doc
        "The time, in milliseconds, when Amazon Transcribe stops searching for the specified \
         criteria in your audio. If you include {!type-absolute_time_range.end_time} in your \
         request, you must also include {!type-absolute_time_range.start_time}."]
  start_time : timestamp_milliseconds option;
      [@ocaml.doc
        "The time, in milliseconds, when Amazon Transcribe starts searching for the specified \
         criteria in your audio. If you include {!type-absolute_time_range.start_time} in your \
         request, you must also include {!type-absolute_time_range.end_time}."]
}
[@@ocaml.doc
  "A time range, in milliseconds, between two points in your media file.\n\n\
  \ You can use {!type-absolute_time_range.start_time} and {!type-absolute_time_range.end_time} to \
   search a custom segment. For example, setting {!type-absolute_time_range.start_time} to 10000 \
   and {!type-absolute_time_range.end_time} to 50000 only searches for your specified criteria in \
   the audio contained between the 10,000 millisecond mark and the 50,000 millisecond mark of your \
   media file. You must use {!type-absolute_time_range.start_time} and \
   {!type-absolute_time_range.end_time} as a set; that is, if you include one, you must include \
   both.\n\n\
  \ You can use also {!type-absolute_time_range.first} to search from the start of the audio until \
   the time that you specify, or {!type-absolute_time_range.last} to search from the time that you \
   specify until the end of the audio. For example, setting {!type-absolute_time_range.first} to \
   50000 only searches for your specified criteria in the audio contained between the start of the \
   media file to the 50,000 millisecond mark. You can use {!type-absolute_time_range.first} and \
   {!type-absolute_time_range.last} independently of each other.\n\n\
  \ If you prefer to use percentage instead of milliseconds, see ."]

type nonrec percentage = int [@@ocaml.doc ""]

type nonrec relative_time_range = {
  last : percentage option;
      [@ocaml.doc
        "The time, in percentage, from the specified value until the end of your media file. \
         Amazon Transcribe searches for your specified criteria in this time segment."]
  first : percentage option;
      [@ocaml.doc
        "The time, in percentage, from the start of your media file until the specified value. \
         Amazon Transcribe searches for your specified criteria in this time segment."]
  end_percentage : percentage option;
      [@ocaml.doc
        "The time, in percentage, when Amazon Transcribe stops searching for the specified \
         criteria in your media file. If you include {!type-relative_time_range.end_percentage} in \
         your request, you must also include {!type-relative_time_range.start_percentage}."]
  start_percentage : percentage option;
      [@ocaml.doc
        "The time, in percentage, when Amazon Transcribe starts searching for the specified \
         criteria in your media file. If you include {!type-relative_time_range.start_percentage} \
         in your request, you must also include {!type-relative_time_range.end_percentage}."]
}
[@@ocaml.doc
  "A time range, in percentage, between two points in your media file.\n\n\
  \ You can use {!type-relative_time_range.start_percentage} and \
   {!type-relative_time_range.end_percentage} to search a custom segment. For example, setting \
   {!type-relative_time_range.start_percentage} to 10 and \
   {!type-relative_time_range.end_percentage} to 50 only searches for your specified criteria in \
   the audio contained between the 10 percent mark and the 50 percent mark of your media file.\n\n\
  \ You can use also {!type-relative_time_range.first} to search from the start of the media file \
   until the time that you specify. Or use {!type-relative_time_range.last} to search from the \
   time that you specify until the end of the media file. For example, setting \
   {!type-relative_time_range.first} to 10 only searches for your specified criteria in the audio \
   contained in the first 10 percent of the media file.\n\n\
  \ If you prefer to use milliseconds instead of percentage, see ."]

type nonrec boolean_ = bool [@@ocaml.doc ""]

type nonrec non_talk_time_filter = {
  negate : boolean_ option;
      [@ocaml.doc
        "Set to [TRUE] to flag periods of speech. Set to [FALSE] to flag periods of silence"]
  relative_time_range : relative_time_range option;
      [@ocaml.doc
        "Makes it possible to specify a time range (in percentage) in your media file, during \
         which you want to search for a period of silence. See for more detail."]
  absolute_time_range : absolute_time_range option;
      [@ocaml.doc
        "Makes it possible to specify a time range (in milliseconds) in your audio, during which \
         you want to search for a period of silence. See for more detail."]
  threshold : timestamp_milliseconds option;
      [@ocaml.doc
        "Specify the duration, in milliseconds, of the period of silence that you want to flag. \
         For example, you can flag a silent period that lasts 30,000 milliseconds."]
}
[@@ocaml.doc
  "Flag the presence or absence of periods of silence in your Call Analytics transcription output.\n\n\
  \ Rules using {!type-non_talk_time_filter} are designed to match:\n\n\
  \ \n\
   {ul {- The presence of silence at specified periods throughout the call} {- The presence of \
   speech at specified periods throughout the call}}\n\
  \ See {{: \
   https://docs.aws.amazon.com/transcribe/latest/dg/tca-categories-batch.html#tca-rules-batch \
   }Rule criteria for post-call categories} for usage examples."]

type nonrec participant_role = CUSTOMER [@ocaml.doc ""] | AGENT [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec interruption_filter = {
  negate : boolean_ option;
      [@ocaml.doc
        "Set to [TRUE] to flag speech that does not contain interruptions. Set to [FALSE] to flag \
         speech that contains interruptions."]
  relative_time_range : relative_time_range option;
      [@ocaml.doc
        "Makes it possible to specify a time range (in percentage) in your media file, during \
         which you want to search for an interruption. See for more detail."]
  absolute_time_range : absolute_time_range option;
      [@ocaml.doc
        "Makes it possible to specify a time range (in milliseconds) in your audio, during which \
         you want to search for an interruption. See for more detail."]
  participant_role : participant_role option;
      [@ocaml.doc
        "Specify the interrupter that you want to flag. Omitting this parameter is equivalent to \
         specifying both participants."]
  threshold : timestamp_milliseconds option;
      [@ocaml.doc
        "Specify the duration of the interruptions in milliseconds. For example, you can flag \
         speech that contains more than 10,000 milliseconds of interruptions."]
}
[@@ocaml.doc
  "Flag the presence or absence of interruptions in your Call Analytics transcription output.\n\n\
  \ Rules using {!type-interruption_filter} are designed to match:\n\n\
  \ \n\
   {ul {- Instances where an agent interrupts a customer} {- Instances where a customer interrupts \
   an agent} {- Either participant interrupting the other} {- A lack of interruptions}}\n\
  \ See {{: \
   https://docs.aws.amazon.com/transcribe/latest/dg/tca-categories-batch.html#tca-rules-batch \
   }Rule criteria for post-call categories} for usage examples."]

type nonrec transcript_filter_type = EXACT [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec non_empty_string = string [@@ocaml.doc ""]

type nonrec string_target_list = non_empty_string list [@@ocaml.doc ""]

type nonrec transcript_filter = {
  targets : string_target_list; [@ocaml.doc "Specify the phrases that you want to flag."]
  negate : boolean_ option;
      [@ocaml.doc
        "Set to [TRUE] to flag the absence of the phrase that you specified in your request. Set \
         to [FALSE] to flag the presence of the phrase that you specified in your request."]
  participant_role : participant_role option;
      [@ocaml.doc
        "Specify the participant that you want to flag. Omitting this parameter is equivalent to \
         specifying both participants."]
  relative_time_range : relative_time_range option;
      [@ocaml.doc
        "Makes it possible to specify a time range (in percentage) in your media file, during \
         which you want to search for the specified key words or phrases. See for more detail."]
  absolute_time_range : absolute_time_range option;
      [@ocaml.doc
        "Makes it possible to specify a time range (in milliseconds) in your audio, during which \
         you want to search for the specified key words or phrases. See for more detail."]
  transcript_filter_type : transcript_filter_type;
      [@ocaml.doc
        "Flag the presence or absence of an exact match to the phrases that you specify. For \
         example, if you specify the phrase \"speak to a manager\" as your \
         {!type-transcript_filter.targets} value, only that exact phrase is flagged.\n\n\
        \ Note that semantic matching is not supported. For example, if your customer says \"speak \
         to {i the} manager\", instead of \"speak to {i a} manager\", your content is not flagged."]
}
[@@ocaml.doc
  "Flag the presence or absence of specific words or phrases detected in your Call Analytics \
   transcription output.\n\n\
  \ Rules using {!type-transcript_filter} are designed to match:\n\n\
  \ \n\
   {ul {- Custom words or phrases spoken by the agent, the customer, or both} {- Custom words or \
   phrases {b not} spoken by the agent, the customer, or either} {- Custom words or phrases that \
   occur at a specific time frame}}\n\
  \ See {{: \
   https://docs.aws.amazon.com/transcribe/latest/dg/tca-categories-batch.html#tca-rules-batch \
   }Rule criteria for post-call categories} and {{: \
   https://docs.aws.amazon.com/transcribe/latest/dg/tca-categories-stream.html#tca-rules-stream \
   }Rule criteria for streaming categories} for usage examples."]

type nonrec sentiment_value =
  | MIXED [@ocaml.doc ""]
  | NEUTRAL [@ocaml.doc ""]
  | NEGATIVE [@ocaml.doc ""]
  | POSITIVE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec sentiment_value_list = sentiment_value list [@@ocaml.doc ""]

type nonrec sentiment_filter = {
  negate : boolean_ option;
      [@ocaml.doc
        "Set to [TRUE] to flag the sentiments that you didn't include in your request. Set to \
         [FALSE] to flag the sentiments that you specified in your request."]
  participant_role : participant_role option;
      [@ocaml.doc
        "Specify the participant that you want to flag. Omitting this parameter is equivalent to \
         specifying both participants."]
  relative_time_range : relative_time_range option;
      [@ocaml.doc
        "Makes it possible to specify a time range (in percentage) in your media file, during \
         which you want to search for the specified sentiments. See for more detail."]
  absolute_time_range : absolute_time_range option;
      [@ocaml.doc
        "Makes it possible to specify a time range (in milliseconds) in your audio, during which \
         you want to search for the specified sentiments. See for more detail."]
  sentiments : sentiment_value_list; [@ocaml.doc "Specify the sentiments that you want to flag."]
}
[@@ocaml.doc
  "Flag the presence or absence of specific sentiments detected in your Call Analytics \
   transcription output.\n\n\
  \ Rules using {!type-sentiment_filter} are designed to match:\n\n\
  \ \n\
   {ul {- The presence or absence of a positive sentiment felt by the customer, agent, or both at \
   specified points in the call} {- The presence or absence of a negative sentiment felt by the \
   customer, agent, or both at specified points in the call} {- The presence or absence of a \
   neutral sentiment felt by the customer, agent, or both at specified points in the call} {- The \
   presence or absence of a mixed sentiment felt by the customer, the agent, or both at specified \
   points in the call}}\n\
  \ See {{: \
   https://docs.aws.amazon.com/transcribe/latest/dg/tca-categories-batch.html#tca-rules-batch \
   }Rule criteria for post-call categories} for usage examples."]

type nonrec rule =
  | SentimentFilter of sentiment_filter
      [@ocaml.doc
        "Flag the presence or absence of specific sentiments in your Call Analytics transcription \
         output. Refer to for more detail."]
  | TranscriptFilter of transcript_filter
      [@ocaml.doc
        "Flag the presence or absence of specific words or phrases in your Call Analytics \
         transcription output. Refer to for more detail."]
  | InterruptionFilter of interruption_filter
      [@ocaml.doc
        "Flag the presence or absence of interruptions in your Call Analytics transcription \
         output. Refer to for more detail."]
  | NonTalkTimeFilter of non_talk_time_filter
      [@ocaml.doc
        "Flag the presence or absence of periods of silence in your Call Analytics transcription \
         output. Refer to for more detail."]
[@@ocaml.doc
  "A rule is a set of criteria that you can specify to flag an attribute in your Call Analytics \
   output. Rules define a Call Analytics category.\n\n\
  \ Rules can include these parameters: , , , and .\n\n\
  \ To learn more about Call Analytics rules and categories, see {{: \
   https://docs.aws.amazon.com/transcribe/latest/dg/tca-categories-batch.html }Creating categories \
   for post-call transcriptions} and {{: \
   https://docs.aws.amazon.com/transcribe/latest/dg/tca-categories-stream.html }Creating \
   categories for real-time transcriptions}.\n\n\
  \ To learn more about Call Analytics, see {{: \
   https://docs.aws.amazon.com/transcribe/latest/dg/call-analytics.html }Analyzing call center \
   audio with Call Analytics}."]

type nonrec rule_list = rule list [@@ocaml.doc ""]

type nonrec tag_key = string [@@ocaml.doc ""]

type nonrec tag_value = string [@@ocaml.doc ""]

type nonrec tag = {
  value : tag_value;
      [@ocaml.doc
        "The second part of a key:value pair that forms a tag associated with a given resource. \
         For example, in the tag [Department:Sales], the value is 'Sales'.\n\n\
        \ Note that you can set the value of a tag to an empty string, but you can't set the value \
         of a tag to null. Omitting the tag value is the same as using an empty string."]
  key : tag_key;
      [@ocaml.doc
        "The first part of a key:value pair that forms a tag associated with a given resource. For \
         example, in the tag [Department:Sales], the key is 'Department'."]
}
[@@ocaml.doc
  "Adds metadata, in the form of a key:value pair, to the specified resource.\n\n\
  \ For example, you could add the tag [Department:Sales] to a resource to indicate that it \
   pertains to your organization's sales department. You can also use tags for tag-based access \
   control.\n\n\
  \ To learn more about tagging, see {{: \
   https://docs.aws.amazon.com/transcribe/latest/dg/tagging.html }Tagging resources}."]

type nonrec tag_list = tag list [@@ocaml.doc ""]

type nonrec input_type = POST_CALL [@ocaml.doc ""] | REAL_TIME [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec category_properties = {
  input_type : input_type option;
      [@ocaml.doc
        "The input type associated with the specified category. [POST_CALL] refers to a category \
         that is applied to batch transcriptions; [REAL_TIME] refers to a category that is applied \
         to streaming transcriptions."]
  tags : tag_list option;
      [@ocaml.doc
        "The tags, each in the form of a key:value pair, assigned to the specified call analytics \
         category."]
  last_update_time : date_time option;
      [@ocaml.doc
        "The date and time the specified Call Analytics category was last updated.\n\n\
        \ Timestamps are in the format [YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC]. For example, \
         [2022-05-05T12:45:32.691000-07:00] represents 12:45 PM UTC-7 on May 5, 2022."]
  create_time : date_time option;
      [@ocaml.doc
        "The date and time the specified Call Analytics category was created.\n\n\
        \ Timestamps are in the format [YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC]. For example, \
         [2022-05-04T12:32:58.761000-07:00] represents 12:32 PM UTC-7 on May 4, 2022."]
  rules : rule_list option;
      [@ocaml.doc
        "The rules used to define a Call Analytics category. Each category can have between 1 and \
         20 rules."]
  category_name : category_name option;
      [@ocaml.doc
        "The name of the Call Analytics category. Category names are case sensitive and must be \
         unique within an Amazon Web Services account."]
}
[@@ocaml.doc
  "Provides you with the properties of the Call Analytics category you specified in your request. \
   This includes the list of rules that define the specified category."]

type nonrec update_call_analytics_category_response = {
  category_properties : category_properties option;
      [@ocaml.doc
        "Provides you with the properties of the Call Analytics category you specified in your \
         [UpdateCallAnalyticsCategory] request."]
}
[@@ocaml.doc ""]

type nonrec update_call_analytics_category_request = {
  input_type : input_type option;
      [@ocaml.doc
        "Choose whether you want to update a real-time or a post-call category. The input type you \
         specify must match the input type specified when the category was created. For example, \
         if you created a category with the [POST_CALL] input type, you must use [POST_CALL] as \
         the input type when updating this category."]
  rules : rule_list;
      [@ocaml.doc
        "The rules used for the updated Call Analytics category. The rules you provide in this \
         field replace the ones that are currently being used in the specified category."]
  category_name : category_name;
      [@ocaml.doc
        "The name of the Call Analytics category you want to update. Category names are case \
         sensitive."]
}
[@@ocaml.doc ""]

type nonrec untag_resource_response = unit [@@ocaml.doc ""]

type nonrec transcribe_arn = string [@@ocaml.doc ""]

type nonrec tag_key_list = tag_key list [@@ocaml.doc ""]

type nonrec untag_resource_request = {
  tag_keys : tag_key_list;
      [@ocaml.doc "Removes the specified tag keys from the specified Amazon Transcribe resource."]
  resource_arn : transcribe_arn;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the Amazon Transcribe resource you want to remove tags \
         from. ARNs have the format \
         [arn:partition:service:region:account-id:resource-type/resource-id].\n\n\
        \ For example, \
         [arn:aws:transcribe:us-west-2:111122223333:transcription-job/transcription-job-name].\n\n\
        \ Valid values for [resource-type] are: [transcription-job], [medical-transcription-job], \
         [vocabulary], [medical-vocabulary], [vocabulary-filter], and [language-model]."]
}
[@@ocaml.doc ""]

type nonrec type_ = DICTATION [@ocaml.doc ""] | CONVERSATION [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec transcription_job_name = string [@@ocaml.doc ""]

type nonrec transcription_job_status =
  | COMPLETED [@ocaml.doc ""]
  | FAILED [@ocaml.doc ""]
  | IN_PROGRESS [@ocaml.doc ""]
  | QUEUED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec output_location_type =
  | SERVICE_BUCKET [@ocaml.doc ""]
  | CUSTOMER_BUCKET [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec redaction_type = PII [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec redaction_output = REDACTED_AND_UNREDACTED [@ocaml.doc ""] | REDACTED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec pii_entity_type =
  | ALL [@ocaml.doc ""]
  | SSN [@ocaml.doc ""]
  | PHONE [@ocaml.doc ""]
  | NAME [@ocaml.doc ""]
  | ADDRESS [@ocaml.doc ""]
  | EMAIL [@ocaml.doc ""]
  | PIN [@ocaml.doc ""]
  | CREDIT_DEBIT_EXPIRY [@ocaml.doc ""]
  | CREDIT_DEBIT_CVV [@ocaml.doc ""]
  | CREDIT_DEBIT_NUMBER [@ocaml.doc ""]
  | BANK_ROUTING [@ocaml.doc ""]
  | BANK_ACCOUNT_NUMBER [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec pii_entity_types = pii_entity_type list [@@ocaml.doc ""]

type nonrec content_redaction = {
  pii_entity_types : pii_entity_types option;
      [@ocaml.doc
        "Specify which types of personally identifiable information (PII) you want to redact in \
         your transcript. You can include as many types as you'd like, or you can select [ALL]. If \
         you do not include {!type-content_redaction.pii_entity_types} in your request, all PII is \
         redacted."]
  redaction_output : redaction_output;
      [@ocaml.doc
        "Specify if you want only a redacted transcript, or if you want a redacted and an \
         unredacted transcript.\n\n\
        \ When you choose [redacted] Amazon Transcribe creates only a redacted transcript.\n\n\
        \ When you choose [redacted_and_unredacted] Amazon Transcribe creates a redacted and an \
         unredacted transcript (as two separate files)."]
  redaction_type : redaction_type;
      [@ocaml.doc
        "Specify the category of information you want to redact; [PII] (personally identifiable \
         information) is the only valid value. You can use \
         {!type-content_redaction.pii_entity_types} to choose which types of PII you want to \
         redact. If you do not include {!type-content_redaction.pii_entity_types} in your request, \
         all PII is redacted."]
}
[@@ocaml.doc
  "Makes it possible to redact or flag specified personally identifiable information (PII) in your \
   transcript. If you use {!type-content_redaction}, you must also include the sub-parameters: \
   {!type-content_redaction.redaction_output} and {!type-content_redaction.redaction_type}. You \
   can optionally include {!type-content_redaction.pii_entity_types} to choose which types of PII \
   you want to redact."]

type nonrec model_name = string [@@ocaml.doc ""]

type nonrec model_settings = {
  language_model_name : model_name option;
      [@ocaml.doc
        "The name of the custom language model you want to use when processing your transcription \
         job. Note that custom language model names are case sensitive.\n\n\
        \ The language of the specified custom language model must match the language code that \
         you specify in your transcription request. If the languages do not match, the custom \
         language model isn't applied. There are no errors or warnings associated with a language \
         mismatch."]
}
[@@ocaml.doc
  "Provides the name of the custom language model that was included in the specified transcription \
   job.\n\n\
  \ Only use {!type-model_settings} with the {!type-model_settings.language_model_name} \
   sub-parameter if you're {b not} using automatic language identification (). If using \
   {!type-language_id_settings} in your request, this parameter contains a \
   {!type-model_settings.language_model_name} sub-parameter."]

type nonrec identified_language_score = float [@@ocaml.doc ""]

type nonrec duration_in_seconds = float [@@ocaml.doc ""]

type nonrec language_code_item = {
  duration_in_seconds : duration_in_seconds option;
      [@ocaml.doc
        "Provides the total time, in seconds, each identified language is spoken in your media."]
  language_code : language_code option;
      [@ocaml.doc "Provides the language code for each language identified in your media."]
}
[@@ocaml.doc
  "Provides information on the speech contained in a discreet utterance when multi-language \
   identification is enabled in your request. This utterance represents a block of speech \
   consisting of one language, preceded or followed by a block of speech in a different language."]

type nonrec language_code_list = language_code_item list [@@ocaml.doc ""]

type nonrec toxicity_category = ALL [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec toxicity_categories = toxicity_category list [@@ocaml.doc ""]

type nonrec toxicity_detection_settings = {
  toxicity_categories : toxicity_categories;
      [@ocaml.doc
        "If you include {!type-toxicity_detection} in your transcription request, you must also \
         include {!type-toxicity_detection_settings.toxicity_categories}. The only accepted value \
         for this parameter is [ALL]."]
}
[@@ocaml.doc
  "Contains {!type-toxicity_detection_settings.toxicity_categories}, which is a required parameter \
   if you want to enable toxicity detection ({!type-toxicity_detection}) in your transcription \
   request."]

type nonrec toxicity_detection = toxicity_detection_settings list [@@ocaml.doc ""]

type nonrec transcription_job_summary = {
  toxicity_detection : toxicity_detection option;
      [@ocaml.doc
        "Indicates whether toxicity detection was enabled for the specified transcription job."]
  language_codes : language_code_list option;
      [@ocaml.doc
        "The language codes used to create your transcription job. This parameter is used with \
         multi-language identification. For single-language identification, the singular version \
         of this parameter, {!type-transcription_job_summary.language_code}, is present."]
  identified_language_score : identified_language_score option;
      [@ocaml.doc
        "The confidence score associated with the language identified in your media file.\n\n\
        \ Confidence scores are values between 0 and 1; a larger value indicates a higher \
         probability that the identified language correctly matches the language spoken in your \
         media."]
  identify_multiple_languages : boolean_ option;
      [@ocaml.doc
        "Indicates whether automatic multi-language identification was enabled ([TRUE]) for the \
         specified transcription job."]
  identify_language : boolean_ option;
      [@ocaml.doc
        "Indicates whether automatic language identification was enabled ([TRUE]) for the \
         specified transcription job."]
  model_settings : model_settings option; [@ocaml.doc ""]
  content_redaction : content_redaction option;
      [@ocaml.doc "The content redaction settings of the transcription job."]
  output_location_type : output_location_type option;
      [@ocaml.doc
        "Indicates where the specified transcription output is stored.\n\n\
        \ If the value is [CUSTOMER_BUCKET], the location is the Amazon S3 bucket you specified \
         using the {!type-output_bucket_name} parameter in your request. If you also included \
         {!type-output_key} in your request, your output is located in the path you specified in \
         your request.\n\n\
        \ If the value is [SERVICE_BUCKET], the location is a service-managed Amazon S3 bucket. To \
         access a transcript stored in a service-managed bucket, use the URI shown in the \
         [TranscriptFileUri] or [RedactedTranscriptFileUri] field."]
  failure_reason : failure_reason option;
      [@ocaml.doc
        "If {!type-transcription_job_summary.transcription_job_status} is [FAILED], \
         {!type-transcription_job_summary.failure_reason} contains information about why the \
         transcription job failed. See also: {{: \
         https://docs.aws.amazon.com/transcribe/latest/APIReference/CommonErrors.html }Common \
         Errors}."]
  transcription_job_status : transcription_job_status option;
      [@ocaml.doc
        "Provides the status of your transcription job.\n\n\
        \ If the status is [COMPLETED], the job is finished and you can find the results at the \
         location specified in [TranscriptFileUri] (or [RedactedTranscriptFileUri], if you \
         requested transcript redaction). If the status is [FAILED], \
         {!type-transcription_job_summary.failure_reason} provides details on why your \
         transcription job failed."]
  language_code : language_code option;
      [@ocaml.doc "The language code used to create your transcription."]
  completion_time : date_time option;
      [@ocaml.doc
        "The date and time the specified transcription job finished processing.\n\n\
        \ Timestamps are in the format [YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC]. For example, \
         [2022-05-04T12:33:13.922000-07:00] represents a transcription job that started processing \
         at 12:33 PM UTC-7 on May 4, 2022."]
  start_time : date_time option;
      [@ocaml.doc
        "The date and time your transcription job began processing.\n\n\
        \ Timestamps are in the format [YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC]. For example, \
         [2022-05-04T12:32:58.789000-07:00] represents a transcription job that started processing \
         at 12:32 PM UTC-7 on May 4, 2022."]
  creation_time : date_time option;
      [@ocaml.doc
        "The date and time the specified transcription job request was made.\n\n\
        \ Timestamps are in the format [YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC]. For example, \
         [2022-05-04T12:32:58.761000-07:00] represents a transcription job that started processing \
         at 12:32 PM UTC-7 on May 4, 2022."]
  transcription_job_name : transcription_job_name option;
      [@ocaml.doc
        "The name of the transcription job. Job names are case sensitive and must be unique within \
         an Amazon Web Services account."]
}
[@@ocaml.doc "Provides detailed information about a specific transcription job."]

type nonrec transcription_job_summaries = transcription_job_summary list [@@ocaml.doc ""]

type nonrec media_sample_rate_hertz = int [@@ocaml.doc ""]

type nonrec media_format =
  | M4A [@ocaml.doc ""]
  | WEBM [@ocaml.doc ""]
  | AMR [@ocaml.doc ""]
  | OGG [@ocaml.doc ""]
  | FLAC [@ocaml.doc ""]
  | WAV [@ocaml.doc ""]
  | MP4 [@ocaml.doc ""]
  | MP3 [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec media = {
  redacted_media_file_uri : uri option;
      [@ocaml.doc
        "The Amazon S3 location of the media file you want to redact. For example:\n\n\
        \ \n\
         {ul {- [s3://DOC-EXAMPLE-BUCKET/my-media-file.flac]} {- \
         [s3://DOC-EXAMPLE-BUCKET/media-files/my-media-file.flac]}}\n\
        \ Note that the Amazon S3 bucket that contains your input media must be located in the \
         same Amazon Web Services Region where you're making your transcription request.\n\n\
        \   {!type-media.redacted_media_file_uri} produces a redacted audio file in addition to a \
         redacted transcript. It is only supported for Call Analytics ([StartCallAnalyticsJob]) \
         transcription requests."]
  media_file_uri : uri option;
      [@ocaml.doc
        "The Amazon S3 location of the media file you want to transcribe. For example:\n\n\
        \ \n\
         {ul {- [s3://DOC-EXAMPLE-BUCKET/my-media-file.flac]} {- \
         [s3://DOC-EXAMPLE-BUCKET/media-files/my-media-file.flac]}}\n\
        \ Note that the Amazon S3 bucket that contains your input media must be located in the \
         same Amazon Web Services Region where you're making your transcription request."]
}
[@@ocaml.doc
  "Describes the Amazon S3 location of the media file you want to use in your request.\n\n\
  \ For information on supported media formats, refer to the {!type-media_format} parameter or the \
   {{: https://docs.aws.amazon.com/transcribe/latest/dg/how-input.html#how-input-audio }Media \
   formats} section in the Amazon S3 Developer Guide."]

type nonrec transcript = {
  redacted_transcript_file_uri : uri option;
      [@ocaml.doc
        "The Amazon S3 location of your redacted transcript. You can use this URI to access or \
         download your transcript.\n\n\
        \ If you included {!type-output_bucket_name} in your transcription job request, this is \
         the URI of that bucket. If you also included {!type-output_key} in your request, your \
         output is located in the path you specified in your request.\n\n\
        \ If you didn't include {!type-output_bucket_name} in your transcription job request, your \
         transcript is stored in a service-managed bucket, and \
         {!type-transcript.redacted_transcript_file_uri} provides you with a temporary URI you can \
         use for secure access to your transcript.\n\n\
        \  Temporary URIs for service-managed Amazon S3 buckets are only valid for 15 minutes. If \
         you get an [AccesDenied] error, you can get a new temporary URI by running a \
         [GetTranscriptionJob] or [ListTranscriptionJob] request."]
  transcript_file_uri : uri option;
      [@ocaml.doc
        "The Amazon S3 location of your transcript. You can use this URI to access or download \
         your transcript.\n\n\
        \ If you included {!type-output_bucket_name} in your transcription job request, this is \
         the URI of that bucket. If you also included {!type-output_key} in your request, your \
         output is located in the path you specified in your request.\n\n\
        \ If you didn't include {!type-output_bucket_name} in your transcription job request, your \
         transcript is stored in a service-managed bucket, and \
         {!type-transcript.transcript_file_uri} provides you with a temporary URI you can use for \
         secure access to your transcript.\n\n\
        \  Temporary URIs for service-managed Amazon S3 buckets are only valid for 15 minutes. If \
         you get an [AccesDenied] error, you can get a new temporary URI by running a \
         [GetTranscriptionJob] or [ListTranscriptionJob] request."]
}
[@@ocaml.doc "Provides you with the Amazon S3 URI you can use to access your transcript."]

type nonrec max_speakers = int [@@ocaml.doc ""]

type nonrec max_alternatives = int [@@ocaml.doc ""]

type nonrec settings = {
  vocabulary_filter_method : vocabulary_filter_method option;
      [@ocaml.doc
        "Specify how you want your custom vocabulary filter applied to your transcript.\n\n\
        \ To replace words with [***], choose [mask].\n\n\
        \ To delete words, choose [remove].\n\n\
        \ To flag words without changing them, choose [tag]."]
  vocabulary_filter_name : vocabulary_filter_name option;
      [@ocaml.doc
        "The name of the custom vocabulary filter you want to use in your transcription job \
         request. This name is case sensitive, cannot contain spaces, and must be unique within an \
         Amazon Web Services account.\n\n\
        \ Note that if you include {!type-settings.vocabulary_filter_name} in your request, you \
         must also include {!type-settings.vocabulary_filter_method}."]
  max_alternatives : max_alternatives option;
      [@ocaml.doc
        "Indicate the maximum number of alternative transcriptions you want Amazon Transcribe to \
         include in your transcript.\n\n\
        \ If you select a number greater than the number of alternative transcriptions generated \
         by Amazon Transcribe, only the actual number of alternative transcriptions are included.\n\n\
        \ If you include {!type-settings.max_alternatives} in your request, you must also include \
         {!type-settings.show_alternatives} with a value of [true].\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/how-alternatives.html }Alternative \
         transcriptions}."]
  show_alternatives : boolean_ option;
      [@ocaml.doc
        "To include alternative transcriptions within your transcription output, include \
         {!type-settings.show_alternatives} in your transcription request.\n\n\
        \ If you have multi-channel audio and do not enable channel identification, your audio is \
         transcribed in a continuous manner and your transcript does not separate the speech by \
         channel.\n\n\
        \ If you include {!type-settings.show_alternatives}, you must also include \
         {!type-settings.max_alternatives}, which is the maximum number of alternative \
         transcriptions you want Amazon Transcribe to generate.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/how-alternatives.html }Alternative \
         transcriptions}."]
  channel_identification : boolean_ option;
      [@ocaml.doc
        "Enables channel identification in multi-channel audio.\n\n\
        \ Channel identification transcribes the audio on each channel independently, then appends \
         the output for each channel into one transcript.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/channel-id.html }Transcribing \
         multi-channel audio}."]
  max_speaker_labels : max_speakers option;
      [@ocaml.doc
        "Specify the maximum number of speakers you want to partition in your media.\n\n\
        \ Note that if your media contains more speakers than the specified number, multiple \
         speakers are treated as a single speaker.\n\n\
        \ If you specify the {!type-settings.max_speaker_labels} field, you must set the \
         {!type-settings.show_speaker_labels} field to true."]
  show_speaker_labels : boolean_ option;
      [@ocaml.doc
        "Enables speaker partitioning (diarization) in your transcription output. Speaker \
         partitioning labels the speech from individual speakers in your media file.\n\n\
        \ If you enable {!type-settings.show_speaker_labels} in your request, you must also \
         include {!type-settings.max_speaker_labels}.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/diarization.html }Partitioning speakers \
         (diarization)}."]
  vocabulary_name : vocabulary_name option;
      [@ocaml.doc
        "The name of the custom vocabulary you want to use in your transcription job request. This \
         name is case sensitive, cannot contain spaces, and must be unique within an Amazon Web \
         Services account."]
}
[@@ocaml.doc
  "Allows additional optional settings in your request, including channel identification, \
   alternative transcriptions, and speaker partitioning. You can use that to apply custom \
   vocabularies to your transcription job."]

type nonrec job_execution_settings = {
  data_access_role_arn : data_access_role_arn option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of an IAM role that has permissions to access the Amazon \
         S3 bucket that contains your input files. If the role that you specify doesn\226\128\153t \
         have the appropriate permissions to access the specified Amazon S3 location, your request \
         fails.\n\n\
        \ IAM role ARNs have the format [arn:partition:iam::account:role/role-name-with-path]. For \
         example: [arn:aws:iam::111122223333:role/Admin]. For more information, see {{: \
         https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html#identifiers-arns \
         }IAM ARNs}.\n\n\
        \ Note that if you include {!type-job_execution_settings.data_access_role_arn} in your \
         request, you must also include {!type-job_execution_settings.allow_deferred_execution}."]
  allow_deferred_execution : boolean_ option;
      [@ocaml.doc
        "Makes it possible to enable job queuing when your concurrent request limit is exceeded. \
         When {!type-job_execution_settings.allow_deferred_execution} is set to [true], \
         transcription job requests are placed in a queue until the number of jobs falls below the \
         concurrent request limit. If {!type-job_execution_settings.allow_deferred_execution} is \
         set to [false] and the number of transcription job requests exceed the concurrent request \
         limit, you get a {!type-limit_exceeded_exception} error.\n\n\
        \ If you include {!type-job_execution_settings.allow_deferred_execution} in your request, \
         you must also include {!type-job_execution_settings.data_access_role_arn}."]
}
[@@ocaml.doc
  "Makes it possible to control how your transcription job is processed. Currently, the only \
   {!type-job_execution_settings} modification you can choose is enabling job queueing using the \
   {!type-job_execution_settings.allow_deferred_execution} sub-parameter.\n\n\
  \ If you include {!type-job_execution_settings} in your request, you must also include the \
   sub-parameters: {!type-job_execution_settings.allow_deferred_execution} and \
   {!type-job_execution_settings.data_access_role_arn}."]

type nonrec language_options = language_code list [@@ocaml.doc ""]

type nonrec subtitle_format = SRT [@ocaml.doc ""] | VTT [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec subtitle_formats = subtitle_format list [@@ocaml.doc ""]

type nonrec subtitle_file_uris = uri list [@@ocaml.doc ""]

type nonrec subtitle_output_start_index = int [@@ocaml.doc ""]

type nonrec subtitles_output = {
  output_start_index : subtitle_output_start_index option;
      [@ocaml.doc
        "Provides the start index value for your subtitle files. If you did not specify a value in \
         your request, the default value of [0] is used."]
  subtitle_file_uris : subtitle_file_uris option;
      [@ocaml.doc
        "The Amazon S3 location of your transcript. You can use this URI to access or download \
         your subtitle file. Your subtitle file is stored in the same location as your transcript. \
         If you specified both WebVTT and SubRip subtitle formats, two URIs are provided.\n\n\
        \ If you included {!type-output_bucket_name} in your transcription job request, this is \
         the URI of that bucket. If you also included {!type-output_key} in your request, your \
         output is located in the path you specified in your request.\n\n\
        \ If you didn't include {!type-output_bucket_name} in your transcription job request, your \
         subtitle file is stored in a service-managed bucket, and [TranscriptFileUri] provides you \
         with a temporary URI you can use for secure access to your subtitle file.\n\n\
        \  Temporary URIs for service-managed Amazon S3 buckets are only valid for 15 minutes. If \
         you get an [AccesDenied] error, you can get a new temporary URI by running a \
         [GetTranscriptionJob] or [ListTranscriptionJob] request."]
  formats : subtitle_formats option;
      [@ocaml.doc
        "Provides the format of your subtitle files. If your request included both WebVTT ([vtt]) \
         and SubRip ([srt]) formats, both formats are shown."]
}
[@@ocaml.doc
  "Provides information about your subtitle file, including format, start index, and Amazon S3 \
   location."]

type nonrec language_id_settings = {
  language_model_name : model_name option;
      [@ocaml.doc
        "The name of the custom language model you want to use when processing your transcription \
         job. Note that custom language model names are case sensitive.\n\n\
        \ The language of the specified custom language model must match the language code that \
         you specify in your transcription request. If the languages do not match, the custom \
         language model isn't applied. There are no errors or warnings associated with a language \
         mismatch."]
  vocabulary_filter_name : vocabulary_filter_name option;
      [@ocaml.doc
        "The name of the custom vocabulary filter you want to use when processing your \
         transcription job. Custom vocabulary filter names are case sensitive.\n\n\
        \ The language of the specified custom vocabulary filter must match the language code that \
         you specify in your transcription request. If the languages do not match, the custom \
         vocabulary filter isn't applied. There are no errors or warnings associated with a \
         language mismatch.\n\n\
        \ Note that if you include {!type-language_id_settings.vocabulary_filter_name} in your \
         request, you must also include {!type-vocabulary_filter_method}."]
  vocabulary_name : vocabulary_name option;
      [@ocaml.doc
        "The name of the custom vocabulary you want to use when processing your transcription job. \
         Custom vocabulary names are case sensitive.\n\n\
        \ The language of the specified custom vocabulary must match the language code that you \
         specify in your transcription request. If the languages do not match, the custom \
         vocabulary isn't applied. There are no errors or warnings associated with a language \
         mismatch."]
}
[@@ocaml.doc
  "If using automatic language identification in your request and you want to apply a custom \
   language model, a custom vocabulary, or a custom vocabulary filter, include \
   {!type-language_id_settings} with the relevant sub-parameters \
   ({!type-language_id_settings.vocabulary_name}, \
   {!type-language_id_settings.language_model_name}, and \
   {!type-language_id_settings.vocabulary_filter_name}). Note that multi-language identification \
   ([IdentifyMultipleLanguages]) doesn't support custom language models.\n\n\
  \  {!type-language_id_settings} supports two to five language codes. Each language code you \
   include can have an associated custom language model, custom vocabulary, and custom vocabulary \
   filter. The language codes that you specify must match the languages of the associated custom \
   language models, custom vocabularies, and custom vocabulary filters.\n\n\
  \ It's recommended that you include {!type-language_options} when using \
   {!type-language_id_settings} to ensure that the correct language dialect is identified. For \
   example, if you specify a custom vocabulary that is in [en-US] but Amazon Transcribe determines \
   that the language spoken in your media is [en-AU], your custom vocabulary {i is not} applied to \
   your transcription. If you include {!type-language_options} and include [en-US] as the only \
   English language dialect, your custom vocabulary {i is} applied to your transcription.\n\n\
  \ If you want to include a custom language model with your request but {b do not} want to use \
   automatic language identification, use instead the  parameter with the \
   {!type-language_id_settings.language_model_name} sub-parameter. If you want to include a custom \
   vocabulary or a custom vocabulary filter (or both) with your request but {b do not} want to use \
   automatic language identification, use instead the  parameter with the \
   {!type-language_id_settings.vocabulary_name} or \
   {!type-language_id_settings.vocabulary_filter_name} (or both) sub-parameter."]

type nonrec language_id_settings_map = (language_code * language_id_settings) list [@@ocaml.doc ""]

type nonrec transcription_job = {
  toxicity_detection : toxicity_detection option;
      [@ocaml.doc
        "Provides information about the toxicity detection settings applied to your transcription."]
  language_id_settings : language_id_settings_map option;
      [@ocaml.doc
        "Provides the name and language of all custom language models, custom vocabularies, and \
         custom vocabulary filters that you included in your request."]
  subtitles : subtitles_output option;
      [@ocaml.doc "Indicates whether subtitles were generated with your transcription."]
  tags : tag_list option;
      [@ocaml.doc
        "The tags, each in the form of a key:value pair, assigned to the specified transcription \
         job."]
  language_codes : language_code_list option;
      [@ocaml.doc
        "The language codes used to create your transcription job. This parameter is used with \
         multi-language identification. For single-language identification requests, refer to the \
         singular version of this parameter, {!type-transcription_job.language_code}."]
  identified_language_score : identified_language_score option;
      [@ocaml.doc
        "The confidence score associated with the language identified in your media file.\n\n\
        \ Confidence scores are values between 0 and 1; a larger value indicates a higher \
         probability that the identified language correctly matches the language spoken in your \
         media."]
  language_options : language_options option;
      [@ocaml.doc "Provides the language codes you specified in your request."]
  identify_multiple_languages : boolean_ option;
      [@ocaml.doc
        "Indicates whether automatic multi-language identification was enabled ([TRUE]) for the \
         specified transcription job."]
  identify_language : boolean_ option;
      [@ocaml.doc
        "Indicates whether automatic language identification was enabled ([TRUE]) for the \
         specified transcription job."]
  content_redaction : content_redaction option;
      [@ocaml.doc "Indicates whether redaction was enabled in your transcript."]
  job_execution_settings : job_execution_settings option;
      [@ocaml.doc
        "Provides information about how your transcription job was processed. This parameter shows \
         if your request was queued and what data access role was used."]
  model_settings : model_settings option;
      [@ocaml.doc "Provides information on the custom language model you included in your request."]
  settings : settings option;
      [@ocaml.doc
        "Provides information on any additional settings that were included in your request. \
         Additional settings include channel identification, alternative transcriptions, speaker \
         partitioning, custom vocabularies, and custom vocabulary filters."]
  failure_reason : failure_reason option;
      [@ocaml.doc
        "If {!type-transcription_job.transcription_job_status} is [FAILED], \
         {!type-transcription_job.failure_reason} contains information about why the transcription \
         job request failed.\n\n\
        \ The {!type-transcription_job.failure_reason} field contains one of the following values:\n\n\
        \ \n\
         {ul {- [Unsupported media format].\n\n\
        \ The media format specified in {!type-transcription_job.media_format} isn't valid. Refer \
         to refer to the {!type-transcription_job.media_format} parameter for a list of supported \
         formats.} {- [The media format provided does not match the detected media format].\n\n\
        \ The media format specified in {!type-transcription_job.media_format} doesn't match the \
         format of the input file. Check the media format of your media file and correct the \
         specified value.} {- [Invalid sample rate for audio file].\n\n\
        \ The sample rate specified in {!type-transcription_job.media_sample_rate_hertz} isn't \
         valid. The sample rate must be between 8,000 and 48,000 hertz.} {- [The sample rate \
         provided does not match the detected sample rate].\n\n\
        \ The sample rate specified in {!type-transcription_job.media_sample_rate_hertz} doesn't \
         match the sample rate detected in your input media file. Check the sample rate of your \
         media file and correct the specified value.} {- [Invalid file size: file size too \
         large].\n\n\
        \ The size of your media file is larger than what Amazon Transcribe can process. For more \
         information, refer to {{: \
         https://docs.aws.amazon.com/general/latest/gr/transcribe.html#limits-amazon-transcribe \
         }Service quotas}.} {- [Invalid number of channels: number of channels too large].\n\n\
        \ Your audio contains more channels than Amazon Transcribe is able to process. For more \
         information, refer to {{: \
         https://docs.aws.amazon.com/general/latest/gr/transcribe.html#limits-amazon-transcribe \
         }Service quotas}.}}"]
  completion_time : date_time option;
      [@ocaml.doc
        "The date and time the specified transcription job finished processing.\n\n\
        \ Timestamps are in the format [YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC]. For example, \
         [2022-05-04T12:33:13.922000-07:00] represents a transcription job that started processing \
         at 12:33 PM UTC-7 on May 4, 2022."]
  creation_time : date_time option;
      [@ocaml.doc
        "The date and time the specified transcription job request was made.\n\n\
        \ Timestamps are in the format [YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC]. For example, \
         [2022-05-04T12:32:58.761000-07:00] represents a transcription job that started processing \
         at 12:32 PM UTC-7 on May 4, 2022."]
  start_time : date_time option;
      [@ocaml.doc
        "The date and time the specified transcription job began processing.\n\n\
        \ Timestamps are in the format [YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC]. For example, \
         [2022-05-04T12:32:58.789000-07:00] represents a transcription job that started processing \
         at 12:32 PM UTC-7 on May 4, 2022."]
  transcript : transcript option;
      [@ocaml.doc "Provides you with the Amazon S3 URI you can use to access your transcript."]
  media : media option;
      [@ocaml.doc "Provides the Amazon S3 location of the media file you used in your request."]
  media_format : media_format option; [@ocaml.doc "The format of the input media file."]
  media_sample_rate_hertz : media_sample_rate_hertz option;
      [@ocaml.doc "The sample rate, in hertz, of the audio track in your input media file."]
  language_code : language_code option;
      [@ocaml.doc
        "The language code used to create your transcription job. This parameter is used with \
         single-language identification. For multi-language identification requests, refer to the \
         plural version of this parameter, {!type-transcription_job.language_codes}."]
  transcription_job_status : transcription_job_status option;
      [@ocaml.doc
        "Provides the status of the specified transcription job.\n\n\
        \ If the status is [COMPLETED], the job is finished and you can find the results at the \
         location specified in [TranscriptFileUri] (or [RedactedTranscriptFileUri], if you \
         requested transcript redaction). If the status is [FAILED], \
         {!type-transcription_job.failure_reason} provides details on why your transcription job \
         failed."]
  transcription_job_name : transcription_job_name option;
      [@ocaml.doc
        "The name of the transcription job. Job names are case sensitive and must be unique within \
         an Amazon Web Services account."]
}
[@@ocaml.doc
  "Provides detailed information about a transcription job.\n\n\
  \ To view the status of the specified transcription job, check the \
   {!type-transcription_job.transcription_job_status} field. If the status is [COMPLETED], the job \
   is finished and you can find the results at the location specified in [TranscriptFileUri]. If \
   the status is [FAILED], {!type-transcription_job.failure_reason} provides details on why your \
   transcription job failed.\n\n\
  \ If you enabled content redaction, the redacted transcript can be found at the location \
   specified in [RedactedTranscriptFileUri]."]

type nonrec tag_resource_response = unit [@@ocaml.doc ""]

type nonrec tag_resource_request = {
  tags : tag_list;
      [@ocaml.doc
        "Adds one or more custom tags, each in the form of a key:value pair, to the specified \
         resource.\n\n\
        \ To learn more about using tags with Amazon Transcribe, refer to {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/tagging.html }Tagging resources}."]
  resource_arn : transcribe_arn;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the resource you want to tag. ARNs have the format \
         [arn:partition:service:region:account-id:resource-type/resource-id].\n\n\
        \ For example, \
         [arn:aws:transcribe:us-west-2:111122223333:transcription-job/transcription-job-name].\n\n\
        \ Valid values for [resource-type] are: [transcription-job], [medical-transcription-job], \
         [vocabulary], [medical-vocabulary], [vocabulary-filter], and [language-model]."]
}
[@@ocaml.doc ""]

type nonrec start_transcription_job_response = {
  transcription_job : transcription_job option;
      [@ocaml.doc
        "Provides detailed information about the current transcription job, including job status \
         and, if applicable, failure reason."]
}
[@@ocaml.doc ""]

type nonrec output_bucket_name = string [@@ocaml.doc ""]

type nonrec output_key = string [@@ocaml.doc ""]

type nonrec kms_key_id = string [@@ocaml.doc ""]

type nonrec kms_encryption_context_map = (non_empty_string * non_empty_string) list [@@ocaml.doc ""]

type nonrec subtitles = {
  output_start_index : subtitle_output_start_index option;
      [@ocaml.doc
        "Specify the starting value that is assigned to the first subtitle segment.\n\n\
        \ The default start index for Amazon Transcribe is [0], which differs from the more widely \
         used standard of [1]. If you're uncertain which value to use, we recommend choosing [1], \
         as this may improve compatibility with other services."]
  formats : subtitle_formats option;
      [@ocaml.doc
        "Specify the output format for your subtitle file; if you select both WebVTT ([vtt]) and \
         SubRip ([srt]) formats, two output files are generated."]
}
[@@ocaml.doc
  "Generate subtitles for your media file with your transcription request.\n\n\
  \ You can choose a start index of 0 or 1, and you can specify either WebVTT or SubRip (or both) \
   as your output format.\n\n\
  \ Note that your subtitle files are placed in the same location as your transcription output."]

type nonrec start_transcription_job_request = {
  toxicity_detection : toxicity_detection option;
      [@ocaml.doc
        "Enables toxic speech detection in your transcript. If you include \
         {!type-start_transcription_job_request.toxicity_detection} in your request, you must also \
         include {!type-toxicity_categories}.\n\n\
        \ For information on the types of toxic speech Amazon Transcribe can detect, see {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/toxic-language.html }Detecting toxic \
         speech}."]
  language_id_settings : language_id_settings_map option;
      [@ocaml.doc
        "If using automatic language identification in your request and you want to apply a custom \
         language model, a custom vocabulary, or a custom vocabulary filter, include \
         {!type-start_transcription_job_request.language_id_settings} with the relevant \
         sub-parameters ({!type-vocabulary_name}, [LanguageModelName], and \
         {!type-vocabulary_filter_name}). Note that multi-language identification \
         ({!type-start_transcription_job_request.identify_multiple_languages}) doesn't support \
         custom language models.\n\n\
        \  {!type-start_transcription_job_request.language_id_settings} supports two to five \
         language codes. Each language code you include can have an associated custom language \
         model, custom vocabulary, and custom vocabulary filter. The language codes that you \
         specify must match the languages of the associated custom language models, custom \
         vocabularies, and custom vocabulary filters.\n\n\
        \ It's recommended that you include \
         {!type-start_transcription_job_request.language_options} when using \
         {!type-start_transcription_job_request.language_id_settings} to ensure that the correct \
         language dialect is identified. For example, if you specify a custom vocabulary that is \
         in [en-US] but Amazon Transcribe determines that the language spoken in your media is \
         [en-AU], your custom vocabulary {i is not} applied to your transcription. If you include \
         {!type-start_transcription_job_request.language_options} and include [en-US] as the only \
         English language dialect, your custom vocabulary {i is} applied to your transcription.\n\n\
        \ If you want to include a custom language model with your request but {b do not} want to \
         use automatic language identification, use instead the  parameter with the \
         [LanguageModelName] sub-parameter. If you want to include a custom vocabulary or a custom \
         vocabulary filter (or both) with your request but {b do not} want to use automatic \
         language identification, use instead the  parameter with the {!type-vocabulary_name} or \
         {!type-vocabulary_filter_name} (or both) sub-parameter."]
  tags : tag_list option;
      [@ocaml.doc
        "Adds one or more custom tags, each in the form of a key:value pair, to a new \
         transcription job at the time you start this new job.\n\n\
        \ To learn more about using tags with Amazon Transcribe, refer to {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/tagging.html }Tagging resources}."]
  subtitles : subtitles option;
      [@ocaml.doc
        "Produces subtitle files for your input media. You can specify WebVTT (*.vtt) and SubRip \
         (*.srt) formats."]
  language_options : language_options option;
      [@ocaml.doc
        "You can specify two or more language codes that represent the languages you think may be \
         present in your media. Including more than five is not recommended. If you're unsure what \
         languages are present, do not include this parameter.\n\n\
        \ If you include {!type-start_transcription_job_request.language_options} in your request, \
         you must also include {!type-start_transcription_job_request.identify_language}.\n\n\
        \ For more information, refer to {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html }Supported \
         languages}.\n\n\
        \ To transcribe speech in Modern Standard Arabic ([ar-SA])in Amazon Web Services GovCloud \
         (US) (US-West, us-gov-west-1), Amazon Web Services GovCloud (US) (US-East, \
         us-gov-east-1), in Canada (Calgary) ca-west-1 and Africa (Cape Town) af-south-1, your \
         media file must be encoded at a sample rate of 16,000 Hz or higher."]
  identify_multiple_languages : boolean_ option;
      [@ocaml.doc
        "Enables automatic multi-language identification in your transcription job request. Use \
         this parameter if your media file contains more than one language. If your media contains \
         only one language, use {!type-start_transcription_job_request.identify_language} \
         instead.\n\n\
        \ If you include {!type-start_transcription_job_request.identify_multiple_languages}, you \
         can optionally include a list of language codes, using \
         {!type-start_transcription_job_request.language_options}, that you think may be present \
         in your media file. Including {!type-start_transcription_job_request.language_options} \
         restricts {!type-start_transcription_job_request.identify_language} to only the language \
         options that you specify, which can improve transcription accuracy.\n\n\
        \ If you want to apply a custom vocabulary or a custom vocabulary filter to your automatic \
         language identification request, include \
         {!type-start_transcription_job_request.language_id_settings} with the relevant \
         sub-parameters ({!type-vocabulary_name} and {!type-vocabulary_filter_name}). If you \
         include {!type-start_transcription_job_request.language_id_settings}, also include \
         {!type-start_transcription_job_request.language_options}.\n\n\
        \ Note that you must include one of {!type-start_transcription_job_request.language_code}, \
         {!type-start_transcription_job_request.identify_language}, or \
         {!type-start_transcription_job_request.identify_multiple_languages} in your request. If \
         you include more than one of these parameters, your transcription job fails."]
  identify_language : boolean_ option;
      [@ocaml.doc
        "Enables automatic language identification in your transcription job request. Use this \
         parameter if your media file contains only one language. If your media contains multiple \
         languages, use {!type-start_transcription_job_request.identify_multiple_languages} \
         instead.\n\n\
        \ If you include {!type-start_transcription_job_request.identify_language}, you can \
         optionally include a list of language codes, using \
         {!type-start_transcription_job_request.language_options}, that you think may be present \
         in your media file. Including {!type-start_transcription_job_request.language_options} \
         restricts {!type-start_transcription_job_request.identify_language} to only the language \
         options that you specify, which can improve transcription accuracy.\n\n\
        \ If you want to apply a custom language model, a custom vocabulary, or a custom \
         vocabulary filter to your automatic language identification request, include \
         {!type-start_transcription_job_request.language_id_settings} with the relevant \
         sub-parameters ({!type-vocabulary_name}, [LanguageModelName], and \
         {!type-vocabulary_filter_name}). If you include \
         {!type-start_transcription_job_request.language_id_settings}, also include \
         {!type-start_transcription_job_request.language_options}.\n\n\
        \ Note that you must include one of {!type-start_transcription_job_request.language_code}, \
         {!type-start_transcription_job_request.identify_language}, or \
         {!type-start_transcription_job_request.identify_multiple_languages} in your request. If \
         you include more than one of these parameters, your transcription job fails."]
  content_redaction : content_redaction option;
      [@ocaml.doc
        "Makes it possible to redact or flag specified personally identifiable information (PII) \
         in your transcript. If you use {!type-start_transcription_job_request.content_redaction}, \
         you must also include the sub-parameters: {!type-redaction_output} and \
         {!type-redaction_type}. You can optionally include {!type-pii_entity_types} to choose \
         which types of PII you want to redact. If you do not include {!type-pii_entity_types} in \
         your request, all PII is redacted."]
  job_execution_settings : job_execution_settings option;
      [@ocaml.doc
        "Makes it possible to control how your transcription job is processed. Currently, the only \
         {!type-start_transcription_job_request.job_execution_settings} modification you can \
         choose is enabling job queueing using the [AllowDeferredExecution] sub-parameter.\n\n\
        \ If you include {!type-start_transcription_job_request.job_execution_settings} in your \
         request, you must also include the sub-parameters: [AllowDeferredExecution] and \
         {!type-data_access_role_arn}."]
  model_settings : model_settings option;
      [@ocaml.doc
        "Specify the custom language model you want to include with your transcription job. If you \
         include {!type-start_transcription_job_request.model_settings} in your request, you must \
         include the [LanguageModelName] sub-parameter.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/custom-language-models.html }Custom \
         language models}."]
  settings : settings option;
      [@ocaml.doc
        "Specify additional optional settings in your request, including channel identification, \
         alternative transcriptions, speaker partitioning. You can use that to apply custom \
         vocabularies and vocabulary filters.\n\n\
        \ If you want to include a custom vocabulary or a custom vocabulary filter (or both) with \
         your request but {b do not} want to use automatic language identification, use \
         {!type-start_transcription_job_request.settings} with the {!type-vocabulary_name} or \
         {!type-vocabulary_filter_name} (or both) sub-parameter.\n\n\
        \ If you're using automatic language identification with your request and want to include \
         a custom language model, a custom vocabulary, or a custom vocabulary filter, use instead \
         the  parameter with the [LanguageModelName], {!type-vocabulary_name} or \
         {!type-vocabulary_filter_name} sub-parameters."]
  kms_encryption_context : kms_encryption_context_map option;
      [@ocaml.doc
        "A map of plain text, non-secret key:value pairs, known as encryption context pairs, that \
         provide an added layer of security for your data. For more information, see {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/key-management.html#kms-context }KMS \
         encryption context} and {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/symmetric-asymmetric.html }Asymmetric \
         keys in KMS}."]
  output_encryption_kms_key_id : kms_key_id option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of a KMS key that you want to use to encrypt your \
         transcription output.\n\n\
        \ KMS key ARNs have the format [arn:partition:kms:region:account:key/key-id]. For example: \
         [arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab]. For more \
         information, see {{: \
         https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-ARN } KMS \
         key ARNs}.\n\n\
        \ If you do not specify an encryption key, your output is encrypted with the default \
         Amazon S3 key (SSE-S3).\n\n\
        \ Note that the role making the request and the role specified in the \
         {!type-data_access_role_arn} request parameter (if present) must have permission to use \
         the specified KMS key."]
  output_key : output_key option;
      [@ocaml.doc
        "Use in combination with {!type-start_transcription_job_request.output_bucket_name} to \
         specify the output location of your transcript and, optionally, a unique name for your \
         output file. The default name for your transcription output is the same as the name you \
         specified for your transcription job \
         ({!type-start_transcription_job_request.transcription_job_name}).\n\n\
        \ Here are some examples of how you can use \
         {!type-start_transcription_job_request.output_key}:\n\n\
        \ \n\
         {ul {- If you specify 'DOC-EXAMPLE-BUCKET' as the \
         {!type-start_transcription_job_request.output_bucket_name} and 'my-transcript.json' as \
         the {!type-start_transcription_job_request.output_key}, your transcription output path is \
         [s3://DOC-EXAMPLE-BUCKET/my-transcript.json].} {- If you specify 'my-first-transcription' \
         as the {!type-start_transcription_job_request.transcription_job_name}, \
         'DOC-EXAMPLE-BUCKET' as the {!type-start_transcription_job_request.output_bucket_name}, \
         and 'my-transcript' as the {!type-start_transcription_job_request.output_key}, your \
         transcription output path is \
         [s3://DOC-EXAMPLE-BUCKET/my-transcript/my-first-transcription.json].} {- If you specify \
         'DOC-EXAMPLE-BUCKET' as the {!type-start_transcription_job_request.output_bucket_name} \
         and 'test-files/my-transcript.json' as the \
         {!type-start_transcription_job_request.output_key}, your transcription output path is \
         [s3://DOC-EXAMPLE-BUCKET/test-files/my-transcript.json].} {- If you specify \
         'my-first-transcription' as the \
         {!type-start_transcription_job_request.transcription_job_name}, 'DOC-EXAMPLE-BUCKET' as \
         the {!type-start_transcription_job_request.output_bucket_name}, and \
         'test-files/my-transcript' as the {!type-start_transcription_job_request.output_key}, \
         your transcription output path is \
         [s3://DOC-EXAMPLE-BUCKET/test-files/my-transcript/my-first-transcription.json].}}\n\
        \ If you specify the name of an Amazon S3 bucket sub-folder that doesn't exist, one is \
         created for you."]
  output_bucket_name : output_bucket_name option;
      [@ocaml.doc
        "The name of the Amazon S3 bucket where you want your transcription output stored. Do not \
         include the [S3://] prefix of the specified bucket.\n\n\
        \ If you want your output to go to a sub-folder of this bucket, specify it using the \
         {!type-start_transcription_job_request.output_key} parameter; \
         {!type-start_transcription_job_request.output_bucket_name} only accepts the name of a \
         bucket.\n\n\
        \ For example, if you want your output stored in [S3://DOC-EXAMPLE-BUCKET], set \
         {!type-start_transcription_job_request.output_bucket_name} to [DOC-EXAMPLE-BUCKET]. \
         However, if you want your output stored in [S3://DOC-EXAMPLE-BUCKET/test-files/], set \
         {!type-start_transcription_job_request.output_bucket_name} to [DOC-EXAMPLE-BUCKET] and \
         {!type-start_transcription_job_request.output_key} to [test-files/].\n\n\
        \ Note that Amazon Transcribe must have permission to use the specified location. You can \
         change Amazon S3 permissions using the {{: https://console.aws.amazon.com/s3 }Amazon Web \
         Services Management Console}. See also {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/security_iam_id-based-policy-examples.html#auth-role-iam-user \
         }Permissions Required for IAM User Roles}.\n\n\
        \ If you do not specify {!type-start_transcription_job_request.output_bucket_name}, your \
         transcript is placed in a service-managed Amazon S3 bucket and you are provided with a \
         URI to access your transcript."]
  media : media;
      [@ocaml.doc
        "Describes the Amazon S3 location of the media file you want to use in your request."]
  media_format : media_format option; [@ocaml.doc "Specify the format of your input media file."]
  media_sample_rate_hertz : media_sample_rate_hertz option;
      [@ocaml.doc
        "The sample rate, in hertz, of the audio track in your input media file.\n\n\
        \ If you do not specify the media sample rate, Amazon Transcribe determines it for you. If \
         you specify the sample rate, it must match the rate detected by Amazon Transcribe. If \
         there's a mismatch between the value that you specify and the value detected, your job \
         fails. In most cases, you can omit \
         {!type-start_transcription_job_request.media_sample_rate_hertz} and let Amazon Transcribe \
         determine the sample rate."]
  language_code : language_code option;
      [@ocaml.doc
        "The language code that represents the language spoken in the input media file.\n\n\
        \ If you're unsure of the language spoken in your media file, consider using \
         {!type-start_transcription_job_request.identify_language} or \
         {!type-start_transcription_job_request.identify_multiple_languages} to enable automatic \
         language identification.\n\n\
        \ Note that you must include one of {!type-start_transcription_job_request.language_code}, \
         {!type-start_transcription_job_request.identify_language}, or \
         {!type-start_transcription_job_request.identify_multiple_languages} in your request. If \
         you include more than one of these parameters, your transcription job fails.\n\n\
        \ For a list of supported languages and their associated language codes, refer to the {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html }Supported \
         languages} table.\n\n\
        \  To transcribe speech in Modern Standard Arabic ([ar-SA]) in Amazon Web Services \
         GovCloud (US) (US-West, us-gov-west-1), Amazon Web Services GovCloud (US) (US-East, \
         us-gov-east-1), Canada (Calgary, ca-west-1) and Africa (Cape Town, af-south-1), your \
         media file must be encoded at a sample rate of 16,000 Hz or higher."]
  transcription_job_name : transcription_job_name;
      [@ocaml.doc
        "A unique name, chosen by you, for your transcription job. The name that you specify is \
         also used as the default name of your transcription output file. If you want to specify a \
         different name for your transcription output, use the \
         {!type-start_transcription_job_request.output_key} parameter.\n\n\
        \ This name is case sensitive, cannot contain spaces, and must be unique within an Amazon \
         Web Services account. If you try to create a new job with the same name as an existing \
         job, you get a {!type-conflict_exception} error."]
}
[@@ocaml.doc ""]

type nonrec medical_media_sample_rate_hertz = int [@@ocaml.doc ""]

type nonrec medical_transcript = {
  transcript_file_uri : uri option;
      [@ocaml.doc
        "The Amazon S3 location of your transcript. You can use this URI to access or download \
         your transcript.\n\n\
        \ Note that this is the Amazon S3 location you specified in your request using the \
         {!type-output_bucket_name} parameter."]
}
[@@ocaml.doc "Provides you with the Amazon S3 URI you can use to access your transcript."]

type nonrec medical_transcription_setting = {
  vocabulary_name : vocabulary_name option;
      [@ocaml.doc
        "The name of the custom vocabulary you want to use when processing your medical \
         transcription job. Custom vocabulary names are case sensitive.\n\n\
        \ The language of the specified custom vocabulary must match the language code that you \
         specify in your transcription request. If the languages do not match, the custom \
         vocabulary isn't applied. There are no errors or warnings associated with a language \
         mismatch. US English ([en-US]) is the only valid language for Amazon Transcribe Medical."]
  max_alternatives : max_alternatives option;
      [@ocaml.doc
        "Indicate the maximum number of alternative transcriptions you want Amazon Transcribe \
         Medical to include in your transcript.\n\n\
        \ If you select a number greater than the number of alternative transcriptions generated \
         by Amazon Transcribe Medical, only the actual number of alternative transcriptions are \
         included.\n\n\
        \ If you include {!type-medical_transcription_setting.max_alternatives} in your request, \
         you must also include {!type-medical_transcription_setting.show_alternatives} with a \
         value of [true].\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/how-alternatives.html }Alternative \
         transcriptions}."]
  show_alternatives : boolean_ option;
      [@ocaml.doc
        "To include alternative transcriptions within your transcription output, include \
         {!type-medical_transcription_setting.show_alternatives} in your transcription request.\n\n\
        \ If you include {!type-medical_transcription_setting.show_alternatives}, you must also \
         include {!type-medical_transcription_setting.max_alternatives}, which is the maximum \
         number of alternative transcriptions you want Amazon Transcribe Medical to generate.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/how-alternatives.html }Alternative \
         transcriptions}."]
  channel_identification : boolean_ option;
      [@ocaml.doc
        "Enables channel identification in multi-channel audio.\n\n\
        \ Channel identification transcribes the audio on each channel independently, then appends \
         the output for each channel into one transcript.\n\n\
        \ If you have multi-channel audio and do not enable channel identification, your audio is \
         transcribed in a continuous manner and your transcript does not separate the speech by \
         channel.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/channel-id.html }Transcribing \
         multi-channel audio}."]
  max_speaker_labels : max_speakers option;
      [@ocaml.doc
        "Specify the maximum number of speakers you want to partition in your media.\n\n\
        \ Note that if your media contains more speakers than the specified number, multiple \
         speakers are treated as a single speaker.\n\n\
        \ If you specify the {!type-medical_transcription_setting.max_speaker_labels} field, you \
         must set the {!type-medical_transcription_setting.show_speaker_labels} field to true."]
  show_speaker_labels : boolean_ option;
      [@ocaml.doc
        "Enables speaker partitioning (diarization) in your transcription output. Speaker \
         partitioning labels the speech from individual speakers in your media file.\n\n\
        \ If you enable {!type-medical_transcription_setting.show_speaker_labels} in your request, \
         you must also include {!type-medical_transcription_setting.max_speaker_labels}.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/diarization.html }Partitioning speakers \
         (diarization)}."]
}
[@@ocaml.doc
  "Allows additional optional settings in your request, including channel identification, \
   alternative transcriptions, and speaker partitioning. You can use that to apply custom \
   vocabularies to your medical transcription job."]

type nonrec medical_content_identification_type = PHI [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec specialty = PRIMARYCARE [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec medical_transcription_job = {
  tags : tag_list option;
      [@ocaml.doc
        "The tags, each in the form of a key:value pair, assigned to the specified medical \
         transcription job."]
  type_ : type_ option;
      [@ocaml.doc
        "Indicates whether the input media is a dictation or a conversation, as specified in the \
         [StartMedicalTranscriptionJob] request."]
  specialty : specialty option;
      [@ocaml.doc "Describes the medical specialty represented in your media."]
  content_identification_type : medical_content_identification_type option;
      [@ocaml.doc
        "Indicates whether content identification was enabled for your transcription request."]
  settings : medical_transcription_setting option;
      [@ocaml.doc
        "Provides information on any additional settings that were included in your request. \
         Additional settings include channel identification, alternative transcriptions, speaker \
         partitioning, custom vocabularies, and custom vocabulary filters."]
  failure_reason : failure_reason option;
      [@ocaml.doc
        "If {!type-medical_transcription_job.transcription_job_status} is [FAILED], \
         {!type-medical_transcription_job.failure_reason} contains information about why the \
         transcription job request failed.\n\n\
        \ The {!type-medical_transcription_job.failure_reason} field contains one of the following \
         values:\n\n\
        \ \n\
         {ul {- [Unsupported media format].\n\n\
        \ The media format specified in {!type-medical_transcription_job.media_format} isn't \
         valid. Refer to refer to the {!type-medical_transcription_job.media_format} parameter for \
         a list of supported formats.} {- [The media format provided does not match the detected \
         media format].\n\n\
        \ The media format specified in {!type-medical_transcription_job.media_format} doesn't \
         match the format of the input file. Check the media format of your media file and correct \
         the specified value.} {- [Invalid sample rate for audio file].\n\n\
        \ The sample rate specified in {!type-medical_transcription_job.media_sample_rate_hertz} \
         isn't valid. The sample rate must be between 16,000 and 48,000 hertz.} {- [The sample \
         rate provided does not match the detected sample rate].\n\n\
        \ The sample rate specified in {!type-medical_transcription_job.media_sample_rate_hertz} \
         doesn't match the sample rate detected in your input media file. Check the sample rate of \
         your media file and correct the specified value.} {- [Invalid file size: file size too \
         large].\n\n\
        \ The size of your media file is larger than what Amazon Transcribe can process. For more \
         information, refer to {{: \
         https://docs.aws.amazon.com/general/latest/gr/transcribe.html#limits-amazon-transcribe \
         }Service quotas}.} {- [Invalid number of channels: number of channels too large].\n\n\
        \ Your audio contains more channels than Amazon Transcribe is able to process. For more \
         information, refer to {{: \
         https://docs.aws.amazon.com/general/latest/gr/transcribe.html#limits-amazon-transcribe \
         }Service quotas}.}}"]
  completion_time : date_time option;
      [@ocaml.doc
        "The date and time the specified medical transcription job finished processing.\n\n\
        \ Timestamps are in the format [YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC]. For example, \
         [2022-05-04T12:33:13.922000-07:00] represents a transcription job that started processing \
         at 12:33 PM UTC-7 on May 4, 2022."]
  creation_time : date_time option;
      [@ocaml.doc
        "The date and time the specified medical transcription job request was made.\n\n\
        \ Timestamps are in the format [YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC]. For example, \
         [2022-05-04T12:32:58.761000-07:00] represents a transcription job that started processing \
         at 12:32 PM UTC-7 on May 4, 2022."]
  start_time : date_time option;
      [@ocaml.doc
        "The date and time the specified medical transcription job began processing.\n\n\
        \ Timestamps are in the format [YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC]. For example, \
         [2022-05-04T12:32:58.789000-07:00] represents a transcription job that started processing \
         at 12:32 PM UTC-7 on May 4, 2022."]
  transcript : medical_transcript option;
      [@ocaml.doc "Provides you with the Amazon S3 URI you can use to access your transcript."]
  media : media option; [@ocaml.doc ""]
  media_format : media_format option; [@ocaml.doc "The format of the input media file."]
  media_sample_rate_hertz : medical_media_sample_rate_hertz option;
      [@ocaml.doc "The sample rate, in hertz, of the audio track in your input media file."]
  language_code : language_code option;
      [@ocaml.doc
        "The language code used to create your medical transcription job. US English ([en-US]) is \
         the only supported language for medical transcriptions."]
  transcription_job_status : transcription_job_status option;
      [@ocaml.doc
        "Provides the status of the specified medical transcription job.\n\n\
        \ If the status is [COMPLETED], the job is finished and you can find the results at the \
         location specified in [TranscriptFileUri]. If the status is [FAILED], \
         {!type-medical_transcription_job.failure_reason} provides details on why your \
         transcription job failed."]
  medical_transcription_job_name : transcription_job_name option;
      [@ocaml.doc
        "The name of the medical transcription job. Job names are case sensitive and must be \
         unique within an Amazon Web Services account."]
}
[@@ocaml.doc
  "Provides detailed information about a medical transcription job.\n\n\
  \ To view the status of the specified medical transcription job, check the \
   {!type-medical_transcription_job.transcription_job_status} field. If the status is [COMPLETED], \
   the job is finished and you can find the results at the location specified in \
   [TranscriptFileUri]. If the status is [FAILED], \
   {!type-medical_transcription_job.failure_reason} provides details on why your transcription job \
   failed."]

type nonrec start_medical_transcription_job_response = {
  medical_transcription_job : medical_transcription_job option;
      [@ocaml.doc
        "Provides detailed information about the current medical transcription job, including job \
         status and, if applicable, failure reason."]
}
[@@ocaml.doc ""]

type nonrec start_medical_transcription_job_request = {
  tags : tag_list option;
      [@ocaml.doc
        "Adds one or more custom tags, each in the form of a key:value pair, to a new medical \
         transcription job at the time you start this new job.\n\n\
        \ To learn more about using tags with Amazon Transcribe, refer to {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/tagging.html }Tagging resources}."]
  type_ : type_;
      [@ocaml.doc
        "Specify whether your input media contains only one person ([DICTATION]) or contains a \
         conversation between two people ([CONVERSATION]).\n\n\
        \ For example, [DICTATION] could be used for a medical professional wanting to transcribe \
         voice memos; [CONVERSATION] could be used for transcribing the doctor-patient dialogue \
         during the patient's office visit."]
  specialty : specialty;
      [@ocaml.doc
        "Specify the predominant medical specialty represented in your media. For batch \
         transcriptions, [PRIMARYCARE] is the only valid value. If you require additional \
         specialties, refer to ."]
  content_identification_type : medical_content_identification_type option;
      [@ocaml.doc
        "Labels all personal health information (PHI) identified in your transcript. For more \
         information, see {{: https://docs.aws.amazon.com/transcribe/latest/dg/phi-id.html \
         }Identifying personal health information (PHI) in a transcription}."]
  settings : medical_transcription_setting option;
      [@ocaml.doc
        "Specify additional optional settings in your request, including channel identification, \
         alternative transcriptions, and speaker partitioning. You can use that to apply custom \
         vocabularies to your transcription job."]
  kms_encryption_context : kms_encryption_context_map option;
      [@ocaml.doc
        "A map of plain text, non-secret key:value pairs, known as encryption context pairs, that \
         provide an added layer of security for your data. For more information, see {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/key-management.html#kms-context }KMS \
         encryption context} and {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/symmetric-asymmetric.html }Asymmetric \
         keys in KMS}."]
  output_encryption_kms_key_id : kms_key_id option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of a KMS key that you want to use to encrypt your medical \
         transcription output.\n\n\
        \ KMS key ARNs have the format [arn:partition:kms:region:account:key/key-id]. For example: \
         [arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab]. For more \
         information, see {{: \
         https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-ARN } KMS \
         key ARNs}.\n\n\
        \ If you do not specify an encryption key, your output is encrypted with the default \
         Amazon S3 key (SSE-S3).\n\n\
        \ Note that the role making the request and the role specified in the \
         {!type-data_access_role_arn} request parameter (if present) must have permission to use \
         the specified KMS key."]
  output_key : output_key option;
      [@ocaml.doc
        "Use in combination with \
         {!type-start_medical_transcription_job_request.output_bucket_name} to specify the output \
         location of your transcript and, optionally, a unique name for your output file. The \
         default name for your transcription output is the same as the name you specified for your \
         medical transcription job \
         ({!type-start_medical_transcription_job_request.medical_transcription_job_name}).\n\n\
        \ Here are some examples of how you can use \
         {!type-start_medical_transcription_job_request.output_key}:\n\n\
        \ \n\
         {ul {- If you specify 'DOC-EXAMPLE-BUCKET' as the \
         {!type-start_medical_transcription_job_request.output_bucket_name} and \
         'my-transcript.json' as the {!type-start_medical_transcription_job_request.output_key}, \
         your transcription output path is [s3://DOC-EXAMPLE-BUCKET/my-transcript.json].} {- If \
         you specify 'my-first-transcription' as the \
         {!type-start_medical_transcription_job_request.medical_transcription_job_name}, \
         'DOC-EXAMPLE-BUCKET' as the \
         {!type-start_medical_transcription_job_request.output_bucket_name}, and 'my-transcript' \
         as the {!type-start_medical_transcription_job_request.output_key}, your transcription \
         output path is [s3://DOC-EXAMPLE-BUCKET/my-transcript/my-first-transcription.json].} {- \
         If you specify 'DOC-EXAMPLE-BUCKET' as the \
         {!type-start_medical_transcription_job_request.output_bucket_name} and \
         'test-files/my-transcript.json' as the \
         {!type-start_medical_transcription_job_request.output_key}, your transcription output \
         path is [s3://DOC-EXAMPLE-BUCKET/test-files/my-transcript.json].} {- If you specify \
         'my-first-transcription' as the \
         {!type-start_medical_transcription_job_request.medical_transcription_job_name}, \
         'DOC-EXAMPLE-BUCKET' as the \
         {!type-start_medical_transcription_job_request.output_bucket_name}, and \
         'test-files/my-transcript' as the \
         {!type-start_medical_transcription_job_request.output_key}, your transcription output \
         path is [s3://DOC-EXAMPLE-BUCKET/test-files/my-transcript/my-first-transcription.json].}}\n\
        \ If you specify the name of an Amazon S3 bucket sub-folder that doesn't exist, one is \
         created for you."]
  output_bucket_name : output_bucket_name;
      [@ocaml.doc
        "The name of the Amazon S3 bucket where you want your medical transcription output stored. \
         Do not include the [S3://] prefix of the specified bucket.\n\n\
        \ If you want your output to go to a sub-folder of this bucket, specify it using the \
         {!type-start_medical_transcription_job_request.output_key} parameter; \
         {!type-start_medical_transcription_job_request.output_bucket_name} only accepts the name \
         of a bucket.\n\n\
        \ For example, if you want your output stored in [S3://DOC-EXAMPLE-BUCKET], set \
         {!type-start_medical_transcription_job_request.output_bucket_name} to \
         [DOC-EXAMPLE-BUCKET]. However, if you want your output stored in \
         [S3://DOC-EXAMPLE-BUCKET/test-files/], set \
         {!type-start_medical_transcription_job_request.output_bucket_name} to \
         [DOC-EXAMPLE-BUCKET] and {!type-start_medical_transcription_job_request.output_key} to \
         [test-files/].\n\n\
        \ Note that Amazon Transcribe must have permission to use the specified location. You can \
         change Amazon S3 permissions using the {{: https://console.aws.amazon.com/s3 }Amazon Web \
         Services Management Console}. See also {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/security_iam_id-based-policy-examples.html#auth-role-iam-user \
         }Permissions Required for IAM User Roles}."]
  media : media; [@ocaml.doc ""]
  media_format : media_format option; [@ocaml.doc "Specify the format of your input media file."]
  media_sample_rate_hertz : medical_media_sample_rate_hertz option;
      [@ocaml.doc
        "The sample rate, in hertz, of the audio track in your input media file.\n\n\
        \ If you do not specify the media sample rate, Amazon Transcribe Medical determines it for \
         you. If you specify the sample rate, it must match the rate detected by Amazon Transcribe \
         Medical; if there's a mismatch between the value that you specify and the value detected, \
         your job fails. Therefore, in most cases, it's advised to omit \
         {!type-start_medical_transcription_job_request.media_sample_rate_hertz} and let Amazon \
         Transcribe Medical determine the sample rate."]
  language_code : language_code;
      [@ocaml.doc
        "The language code that represents the language spoken in the input media file. US English \
         ([en-US]) is the only valid value for medical transcription jobs. Any other value you \
         enter for language code results in a {!type-bad_request_exception} error."]
  medical_transcription_job_name : transcription_job_name;
      [@ocaml.doc
        "A unique name, chosen by you, for your medical transcription job. The name that you \
         specify is also used as the default name of your transcription output file. If you want \
         to specify a different name for your transcription output, use the \
         {!type-start_medical_transcription_job_request.output_key} parameter.\n\n\
        \ This name is case sensitive, cannot contain spaces, and must be unique within an Amazon \
         Web Services account. If you try to create a new job with the same name as an existing \
         job, you get a {!type-conflict_exception} error."]
}
[@@ocaml.doc ""]

type nonrec medical_scribe_job_status =
  | COMPLETED [@ocaml.doc ""]
  | FAILED [@ocaml.doc ""]
  | IN_PROGRESS [@ocaml.doc ""]
  | QUEUED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec medical_scribe_language_code = EN_US [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec medical_scribe_output = {
  clinical_document_uri : uri; [@ocaml.doc "Holds the Amazon S3 URI for the Clinical Document."]
  transcript_file_uri : uri; [@ocaml.doc "Holds the Amazon S3 URI for the Transcript."]
}
[@@ocaml.doc
  "The location of the output of your Medical Scribe job. \
   {!type-medical_scribe_output.clinical_document_uri} holds the Amazon S3 URI for the Clinical \
   Document and {!type-medical_scribe_output.transcript_file_uri} holds the Amazon S3 URI for the \
   Transcript."]

type nonrec medical_scribe_note_template =
  | PHYSICAL_SOAP [@ocaml.doc ""]
  | BEHAVIORAL_SOAP [@ocaml.doc ""]
  | DAP [@ocaml.doc ""]
  | SIRP [@ocaml.doc ""]
  | BIRP [@ocaml.doc ""]
  | GIRPP [@ocaml.doc ""]
  | HISTORY_AND_PHYSICAL [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec clinical_note_generation_settings = {
  note_template : medical_scribe_note_template option;
      [@ocaml.doc
        "Specify one of the following templates to use for the clinical note summary. The default \
         is [HISTORY_AND_PHYSICAL].\n\n\
        \ \n\
         {ul {- HISTORY_AND_PHYSICAL: Provides summaries for key sections of the clinical \
         documentation. Examples of sections include Chief Complaint, History of Present Illness, \
         Review of Systems, Past Medical History, Assessment, and Plan.} {- GIRPP: Provides \
         summaries based on the patients progress toward goals. Examples of sections include Goal, \
         Intervention, Response, Progress, and Plan.} {- BIRP: Focuses on the patient's behavioral \
         patterns and responses. Examples of sections include Behavior, Intervention, Response, \
         and Plan.} {- SIRP: Emphasizes the situational context of therapy. Examples of sections \
         include Situation, Intervention, Response, and Plan.} {- DAP: Provides a simplified \
         format for clinical documentation. Examples of sections include Data, Assessment, and \
         Plan.} {- BEHAVIORAL_SOAP: Behavioral health focused documentation format. Examples of \
         sections include Subjective, Objective, Assessment, and Plan.} {- PHYSICAL_SOAP: Physical \
         health focused documentation format. Examples of sections include Subjective, Objective, \
         Assessment, and Plan.}}"]
}
[@@ocaml.doc "The output configuration for clinical note generation."]

type nonrec medical_scribe_settings = {
  clinical_note_generation_settings : clinical_note_generation_settings option;
      [@ocaml.doc "Specify settings for the clinical note generation."]
  vocabulary_filter_method : vocabulary_filter_method option;
      [@ocaml.doc
        "Specify how you want your custom vocabulary filter applied to your transcript.\n\n\
        \ To replace words with [***], choose [mask].\n\n\
        \ To delete words, choose [remove].\n\n\
        \ To flag words without changing them, choose [tag]."]
  vocabulary_filter_name : vocabulary_filter_name option;
      [@ocaml.doc
        "The name of the custom vocabulary filter you want to include in your Medical Scribe \
         request. Custom vocabulary filter names are case sensitive.\n\n\
        \ Note that if you include {!type-medical_scribe_settings.vocabulary_filter_name} in your \
         request, you must also include {!type-medical_scribe_settings.vocabulary_filter_method}."]
  vocabulary_name : vocabulary_name option;
      [@ocaml.doc
        "The name of the custom vocabulary you want to include in your Medical Scribe request. \
         Custom vocabulary names are case sensitive."]
  channel_identification : boolean_ option;
      [@ocaml.doc
        "Enables channel identification in multi-channel audio.\n\n\
        \ Channel identification transcribes the audio on each channel independently, then appends \
         the output for each channel into one transcript.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/channel-id.html }Transcribing \
         multi-channel audio}."]
  max_speaker_labels : max_speakers option;
      [@ocaml.doc
        "Specify the maximum number of speakers you want to partition in your media.\n\n\
        \ Note that if your media contains more speakers than the specified number, multiple \
         speakers are treated as a single speaker.\n\n\
        \ If you specify the {!type-medical_scribe_settings.max_speaker_labels} field, you must \
         set the {!type-medical_scribe_settings.show_speaker_labels} field to true."]
  show_speaker_labels : boolean_ option;
      [@ocaml.doc
        "Enables speaker partitioning (diarization) in your Medical Scribe output. Speaker \
         partitioning labels the speech from individual speakers in your media file.\n\n\
        \ If you enable {!type-medical_scribe_settings.show_speaker_labels} in your request, you \
         must also include {!type-medical_scribe_settings.max_speaker_labels}.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/diarization.html }Partitioning speakers \
         (diarization)}."]
}
[@@ocaml.doc
  "Makes it possible to control how your Medical Scribe job is processed using a \
   {!type-medical_scribe_settings} object. Specify \
   {!type-medical_scribe_settings.channel_identification} if {!type-channel_definitions} are set. \
   Enabled {!type-medical_scribe_settings.show_speaker_labels} if \
   {!type-medical_scribe_settings.channel_identification} and {!type-channel_definitions} are not \
   set. One and only one of {!type-medical_scribe_settings.channel_identification} and \
   {!type-medical_scribe_settings.show_speaker_labels} must be set. If \
   {!type-medical_scribe_settings.show_speaker_labels} is set, \
   {!type-medical_scribe_settings.max_speaker_labels} must also be set. Use {!type-settings} to \
   specify a vocabulary or vocabulary filter or both using \
   {!type-medical_scribe_settings.vocabulary_name}, \
   {!type-medical_scribe_settings.vocabulary_filter_name}. \
   {!type-medical_scribe_settings.vocabulary_filter_method} must be specified if \
   {!type-medical_scribe_settings.vocabulary_filter_name} is set."]

type nonrec medical_scribe_channel_id = int [@@ocaml.doc ""]

type nonrec medical_scribe_participant_role = CLINICIAN [@ocaml.doc ""] | PATIENT [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec medical_scribe_channel_definition = {
  participant_role : medical_scribe_participant_role;
      [@ocaml.doc
        "Specify the participant that you want to flag. The options are [CLINICIAN] and [PATIENT]"]
  channel_id : medical_scribe_channel_id;
      [@ocaml.doc "Specify the audio channel you want to define."]
}
[@@ocaml.doc
  "Indicates which speaker is on which channel. The options are [CLINICIAN] and [PATIENT]"]

type nonrec medical_scribe_channel_definitions = medical_scribe_channel_definition list
[@@ocaml.doc ""]

type nonrec medical_scribe_job = {
  tags : tag_list option;
      [@ocaml.doc
        "Adds one or more custom tags, each in the form of a key:value pair, to the Medical Scribe \
         job.\n\n\
        \ To learn more about using tags with Amazon Transcribe, refer to {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/tagging.html }Tagging resources}."]
  medical_scribe_context_provided : boolean_ option;
      [@ocaml.doc
        "Indicates whether the {!type-medical_scribe_context} object was provided when the Medical \
         Scribe job was started."]
  channel_definitions : medical_scribe_channel_definitions option;
      [@ocaml.doc
        "Makes it possible to specify which speaker is on which channel. For example, if the \
         clinician is the first participant to speak, you would set {!type-channel_id} of the \
         first {!type-channel_definition} in the list to [0] (to indicate the first channel) and \
         {!type-participant_role} to [CLINICIAN] (to indicate that it's the clinician speaking). \
         Then you would set the {!type-channel_id} of the second {!type-channel_definition} in the \
         list to [1] (to indicate the second channel) and {!type-participant_role} to [PATIENT] \
         (to indicate that it's the patient speaking)."]
  data_access_role_arn : data_access_role_arn option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of an IAM role that has permissions to access the Amazon \
         S3 bucket that contains your input files, write to the output bucket, and use your KMS \
         key if supplied. If the role that you specify doesn\226\128\153t have the appropriate \
         permissions your request fails.\n\n\
        \ IAM role ARNs have the format [arn:partition:iam::account:role/role-name-with-path]. For \
         example: [arn:aws:iam::111122223333:role/Admin].\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html#identifiers-arns \
         }IAM ARNs}."]
  settings : medical_scribe_settings option;
      [@ocaml.doc
        "Makes it possible to control how your Medical Scribe job is processed using a \
         {!type-medical_scribe_settings} object. Specify [ChannelIdentification] if \
         {!type-medical_scribe_job.channel_definitions} are set. Enabled [ShowSpeakerLabels] if \
         [ChannelIdentification] and {!type-medical_scribe_job.channel_definitions} are not set. \
         One and only one of [ChannelIdentification] and [ShowSpeakerLabels] must be set. If \
         [ShowSpeakerLabels] is set, [MaxSpeakerLabels] must also be set. Use \
         {!type-medical_scribe_job.settings} to specify a vocabulary or vocabulary filter or both \
         using {!type-vocabulary_name}, {!type-vocabulary_filter_name}. \
         {!type-vocabulary_filter_method} must be specified if {!type-vocabulary_filter_name} is \
         set."]
  failure_reason : failure_reason option;
      [@ocaml.doc
        "If {!type-medical_scribe_job.medical_scribe_job_status} is [FAILED], \
         {!type-medical_scribe_job.failure_reason} contains information about why the \
         transcription job failed. See also: {{: \
         https://docs.aws.amazon.com/transcribe/latest/APIReference/CommonErrors.html }Common \
         Errors}."]
  completion_time : date_time option;
      [@ocaml.doc
        "The date and time the specified Medical Scribe job finished processing.\n\n\
        \ Timestamps are in the format [YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC]. For example, \
         [2022-05-04T12:32:58.761000-07:00] represents a Medical Scribe job that finished \
         processing at 12:32 PM UTC-7 on May 4, 2022."]
  creation_time : date_time option;
      [@ocaml.doc
        "The date and time the specified Medical Scribe job request was made.\n\n\
        \ Timestamps are in the format [YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC]. For example, \
         [2022-05-04T12:32:58.761000-07:00] represents a Medical Scribe job that started \
         processing at 12:32 PM UTC-7 on May 4, 2022."]
  start_time : date_time option;
      [@ocaml.doc
        "The date and time your Medical Scribe job began processing.\n\n\
        \ Timestamps are in the format [YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC]. For example, \
         [2022-05-04T12:32:58.789000-07:00] represents a Medical Scribe job that started \
         processing at 12:32 PM UTC-7 on May 4, 2022."]
  medical_scribe_output : medical_scribe_output option;
      [@ocaml.doc
        "The location of the output of your Medical Scribe job. [ClinicalDocumentUri] holds the \
         Amazon S3 URI for the Clinical Document and [TranscriptFileUri] holds the Amazon S3 URI \
         for the Transcript."]
  media : media option; [@ocaml.doc ""]
  language_code : medical_scribe_language_code option;
      [@ocaml.doc
        "The language code used to create your Medical Scribe job. US English ([en-US]) is the \
         only supported language for Medical Scribe jobs."]
  medical_scribe_job_status : medical_scribe_job_status option;
      [@ocaml.doc
        "Provides the status of the specified Medical Scribe job.\n\n\
        \ If the status is [COMPLETED], the job is finished and you can find the results at the \
         location specified in {!type-medical_scribe_job.medical_scribe_output} If the status is \
         [FAILED], {!type-medical_scribe_job.failure_reason} provides details on why your Medical \
         Scribe job failed."]
  medical_scribe_job_name : transcription_job_name option;
      [@ocaml.doc
        "The name of the Medical Scribe job. Job names are case sensitive and must be unique \
         within an Amazon Web Services account."]
}
[@@ocaml.doc
  "Provides detailed information about a Medical Scribe job.\n\n\
  \ To view the status of the specified Medical Scribe job, check the \
   {!type-medical_scribe_job.medical_scribe_job_status} field. If the status is [COMPLETED], the \
   job is finished and you can find the results at the locations specified in \
   {!type-medical_scribe_job.medical_scribe_output}. If the status is [FAILED], \
   {!type-medical_scribe_job.failure_reason} provides details on why your Medical Scribe job \
   failed."]

type nonrec start_medical_scribe_job_response = {
  medical_scribe_job : medical_scribe_job option;
      [@ocaml.doc
        "Provides detailed information about the current Medical Scribe job, including job status \
         and, if applicable, failure reason."]
}
[@@ocaml.doc ""]

type nonrec pronouns =
  | THEY_THEM [@ocaml.doc ""]
  | SHE_HER [@ocaml.doc ""]
  | HE_HIM [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec medical_scribe_patient_context = {
  pronouns : pronouns option;
      [@ocaml.doc
        "The patient's preferred pronouns that the user wants to provide as a context for clinical \
         note generation."]
}
[@@ocaml.doc
  "Contains patient-specific information used to customize the clinical note generation."]

type nonrec medical_scribe_context = {
  patient_context : medical_scribe_patient_context option;
      [@ocaml.doc "Contains patient-specific information."]
}
[@@ocaml.doc
  "The {!type-medical_scribe_context} object that contains contextual information used to generate \
   customized clinical notes."]

type nonrec start_medical_scribe_job_request = {
  medical_scribe_context : medical_scribe_context option;
      [@ocaml.doc
        "The {!type-start_medical_scribe_job_request.medical_scribe_context} object that contains \
         contextual information which is used during clinical note generation to add relevant \
         context to the note."]
  tags : tag_list option;
      [@ocaml.doc
        "Adds one or more custom tags, each in the form of a key:value pair, to the Medical Scribe \
         job.\n\n\
        \ To learn more about using tags with Amazon Transcribe, refer to {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/tagging.html }Tagging resources}."]
  channel_definitions : medical_scribe_channel_definitions option;
      [@ocaml.doc
        "Makes it possible to specify which speaker is on which channel. For example, if the \
         clinician is the first participant to speak, you would set {!type-channel_id} of the \
         first {!type-channel_definition} in the list to [0] (to indicate the first channel) and \
         {!type-participant_role} to [CLINICIAN] (to indicate that it's the clinician speaking). \
         Then you would set the {!type-channel_id} of the second {!type-channel_definition} in the \
         list to [1] (to indicate the second channel) and {!type-participant_role} to [PATIENT] \
         (to indicate that it's the patient speaking)."]
  settings : medical_scribe_settings;
      [@ocaml.doc
        "Makes it possible to control how your Medical Scribe job is processed using a \
         {!type-medical_scribe_settings} object. Specify [ChannelIdentification] if \
         {!type-start_medical_scribe_job_request.channel_definitions} are set. Enabled \
         [ShowSpeakerLabels] if [ChannelIdentification] and \
         {!type-start_medical_scribe_job_request.channel_definitions} are not set. One and only \
         one of [ChannelIdentification] and [ShowSpeakerLabels] must be set. If \
         [ShowSpeakerLabels] is set, [MaxSpeakerLabels] must also be set. Use \
         {!type-start_medical_scribe_job_request.settings} to specify a vocabulary or vocabulary \
         filter or both using {!type-vocabulary_name}, {!type-vocabulary_filter_name}. \
         {!type-vocabulary_filter_method} must be specified if {!type-vocabulary_filter_name} is \
         set."]
  data_access_role_arn : data_access_role_arn;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of an IAM role that has permissions to access the Amazon \
         S3 bucket that contains your input files, write to the output bucket, and use your KMS \
         key if supplied. If the role that you specify doesn\226\128\153t have the appropriate \
         permissions your request fails.\n\n\
        \ IAM role ARNs have the format [arn:partition:iam::account:role/role-name-with-path]. For \
         example: [arn:aws:iam::111122223333:role/Admin].\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html#identifiers-arns \
         }IAM ARNs}."]
  kms_encryption_context : kms_encryption_context_map option;
      [@ocaml.doc
        "A map of plain text, non-secret key:value pairs, known as encryption context pairs, that \
         provide an added layer of security for your data. For more information, see {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/key-management.html#kms-context }KMS \
         encryption context} and {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/symmetric-asymmetric.html }Asymmetric \
         keys in KMS}."]
  output_encryption_kms_key_id : kms_key_id option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of a KMS key that you want to use to encrypt your Medical \
         Scribe output.\n\n\
        \ KMS key ARNs have the format [arn:partition:kms:region:account:key/key-id]. For example: \
         [arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab]. For more \
         information, see {{: \
         https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-ARN } KMS \
         key ARNs}.\n\n\
        \ If you do not specify an encryption key, your output is encrypted with the default \
         Amazon S3 key (SSE-S3).\n\n\
        \ Note that the role making the request and the role specified in the \
         {!type-start_medical_scribe_job_request.data_access_role_arn} request parameter (if \
         present) must have permission to use the specified KMS key."]
  output_bucket_name : output_bucket_name;
      [@ocaml.doc
        "The name of the Amazon S3 bucket where you want your Medical Scribe output stored. Do not \
         include the [S3://] prefix of the specified bucket.\n\n\
        \ Note that the role specified in the \
         {!type-start_medical_scribe_job_request.data_access_role_arn} request parameter must have \
         permission to use the specified location. You can change Amazon S3 permissions using the \
         {{: https://console.aws.amazon.com/s3 }Amazon Web Services Management Console}. See also \
         {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/security_iam_id-based-policy-examples.html#auth-role-iam-user \
         }Permissions Required for IAM User Roles}."]
  media : media; [@ocaml.doc ""]
  medical_scribe_job_name : transcription_job_name;
      [@ocaml.doc
        "A unique name, chosen by you, for your Medical Scribe job.\n\n\
        \ This name is case sensitive, cannot contain spaces, and must be unique within an Amazon \
         Web Services account. If you try to create a new job with the same name as an existing \
         job, you get a {!type-conflict_exception} error."]
}
[@@ocaml.doc ""]

type nonrec call_analytics_job_name = string [@@ocaml.doc ""]

type nonrec call_analytics_job_status =
  | COMPLETED [@ocaml.doc ""]
  | FAILED [@ocaml.doc ""]
  | IN_PROGRESS [@ocaml.doc ""]
  | QUEUED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec call_analytics_feature = GENERATIVE_SUMMARIZATION [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec call_analytics_skipped_reason_code =
  | FAILED_SAFETY_GUIDELINES [@ocaml.doc ""]
  | INSUFFICIENT_CONVERSATION_CONTENT [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec call_analytics_skipped_feature = {
  message : string_ option;
      [@ocaml.doc
        "Contains additional information or a message explaining why a specific analytics feature \
         was skipped during the analysis of a call analytics job."]
  reason_code : call_analytics_skipped_reason_code option;
      [@ocaml.doc
        "Provides a code indicating the reason why a specific analytics feature was skipped during \
         the analysis of a call analytics job."]
  feature : call_analytics_feature option;
      [@ocaml.doc
        "Indicates the type of analytics feature that was skipped during the analysis of a call \
         analytics job."]
}
[@@ocaml.doc
  "Represents a skipped analytics feature during the analysis of a call analytics job.\n\n\
  \ The {!type-call_analytics_skipped_feature.feature} field indicates the type of analytics \
   feature that was skipped.\n\n\
  \ The {!type-call_analytics_skipped_feature.message} field contains additional information or a \
   message explaining why the analytics feature was skipped.\n\n\
  \ The {!type-call_analytics_skipped_feature.reason_code} field provides a code indicating the \
   reason why the analytics feature was skipped."]

type nonrec call_analytics_skipped_feature_list = call_analytics_skipped_feature list
[@@ocaml.doc ""]

type nonrec call_analytics_job_details = {
  skipped : call_analytics_skipped_feature_list option;
      [@ocaml.doc
        "Contains information about any skipped analytics features during the analysis of a call \
         analytics job.\n\n\
        \ This array lists all the analytics features that were skipped, along with their \
         corresponding reason code and message."]
}
[@@ocaml.doc
  "Contains details about a call analytics job, including information about skipped analytics \
   features."]

type nonrec summarization = {
  generate_abstractive_summary : boolean_;
      [@ocaml.doc
        "Enables Generative call summarization in your Call Analytics request\n\n\
        \ Generative call summarization provides a summary of the transcript including important \
         components discussed in the conversation.\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/tca-enable-summarization.html }Enabling \
         generative call summarization}."]
}
[@@ocaml.doc
  "Contains {!type-summarization.generate_abstractive_summary}, which is a required parameter if \
   you want to enable Generative call summarization in your Call Analytics request."]

type nonrec call_analytics_job_settings = {
  summarization : summarization option;
      [@ocaml.doc
        "Contains [GenerateAbstractiveSummary], which is a required parameter if you want to \
         enable Generative call summarization in your Call Analytics request."]
  language_id_settings : language_id_settings_map option;
      [@ocaml.doc
        "If using automatic language identification in your request and you want to apply a custom \
         language model, a custom vocabulary, or a custom vocabulary filter, include \
         {!type-call_analytics_job_settings.language_id_settings} with the relevant sub-parameters \
         ({!type-call_analytics_job_settings.vocabulary_name}, \
         {!type-call_analytics_job_settings.language_model_name}, and \
         {!type-call_analytics_job_settings.vocabulary_filter_name}).\n\n\
        \  {!type-call_analytics_job_settings.language_id_settings} supports two to five language \
         codes. Each language code you include can have an associated custom language model, \
         custom vocabulary, and custom vocabulary filter. The language codes that you specify must \
         match the languages of the associated custom language models, custom vocabularies, and \
         custom vocabulary filters.\n\n\
        \ It's recommended that you include {!type-call_analytics_job_settings.language_options} \
         when using {!type-call_analytics_job_settings.language_id_settings} to ensure that the \
         correct language dialect is identified. For example, if you specify a custom vocabulary \
         that is in [en-US] but Amazon Transcribe determines that the language spoken in your \
         media is [en-AU], your custom vocabulary {i is not} applied to your transcription. If you \
         include {!type-call_analytics_job_settings.language_options} and include [en-US] as the \
         only English language dialect, your custom vocabulary {i is} applied to your \
         transcription.\n\n\
        \ If you want to include a custom language model, custom vocabulary, or custom vocabulary \
         filter with your request but {b do not} want to use automatic language identification, \
         use instead the  parameter with the \
         {!type-call_analytics_job_settings.language_model_name}, \
         {!type-call_analytics_job_settings.vocabulary_name}, or \
         {!type-call_analytics_job_settings.vocabulary_filter_name} sub-parameters.\n\n\
        \ For a list of languages supported with Call Analytics, refer to {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html }Supported \
         languages and language-specific features}."]
  language_options : language_options option;
      [@ocaml.doc
        "You can specify two or more language codes that represent the languages you think may be \
         present in your media. Including more than five is not recommended. If you're unsure what \
         languages are present, do not include this parameter.\n\n\
        \ Including language options can improve the accuracy of language identification.\n\n\
        \ For a list of languages supported with Call Analytics, refer to the {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html }Supported \
         languages} table.\n\n\
        \ To transcribe speech in Modern Standard Arabic ([ar-SA]) in Amazon Web Services GovCloud \
         (US) (US-West, us-gov-west-1), Amazon Web Services GovCloud (US) (US-East, \
         us-gov-east-1), Canada (Calgary) ca-west-1 and Africa (Cape Town) af-south-1, your media \
         file must be encoded at a sample rate of 16,000 Hz or higher."]
  content_redaction : content_redaction option; [@ocaml.doc ""]
  language_model_name : model_name option;
      [@ocaml.doc
        "The name of the custom language model you want to use when processing your Call Analytics \
         job. Note that custom language model names are case sensitive.\n\n\
        \ The language of the specified custom language model must match the language code that \
         you specify in your transcription request. If the languages do not match, the custom \
         language model isn't applied. There are no errors or warnings associated with a language \
         mismatch."]
  vocabulary_filter_method : vocabulary_filter_method option;
      [@ocaml.doc
        "Specify how you want your custom vocabulary filter applied to your transcript.\n\n\
        \ To replace words with [***], choose [mask].\n\n\
        \ To delete words, choose [remove].\n\n\
        \ To flag words without changing them, choose [tag]."]
  vocabulary_filter_name : vocabulary_filter_name option;
      [@ocaml.doc
        "The name of the custom vocabulary filter you want to include in your Call Analytics \
         transcription request. Custom vocabulary filter names are case sensitive.\n\n\
        \ Note that if you include {!type-call_analytics_job_settings.vocabulary_filter_name} in \
         your request, you must also include \
         {!type-call_analytics_job_settings.vocabulary_filter_method}."]
  vocabulary_name : vocabulary_name option;
      [@ocaml.doc
        "The name of the custom vocabulary you want to include in your Call Analytics \
         transcription request. Custom vocabulary names are case sensitive."]
}
[@@ocaml.doc
  "Provides additional optional settings for your request, including content redaction, automatic \
   language identification; allows you to apply custom language models, custom vocabulary filters, \
   and custom vocabularies."]

type nonrec channel_id = int [@@ocaml.doc ""]

type nonrec channel_definition = {
  participant_role : participant_role option;
      [@ocaml.doc
        "Specify the speaker you want to define. Omitting this parameter is equivalent to \
         specifying both participants."]
  channel_id : channel_id option; [@ocaml.doc "Specify the audio channel you want to define."]
}
[@@ocaml.doc
  "Makes it possible to specify which speaker is on which channel. For example, if your agent is \
   the first participant to speak, you would set {!type-channel_definition.channel_id} to [0] (to \
   indicate the first channel) and {!type-channel_definition.participant_role} to [AGENT] (to \
   indicate that it's the agent speaking)."]

type nonrec channel_definitions = channel_definition list [@@ocaml.doc ""]

type nonrec call_analytics_job = {
  tags : tag_list option;
      [@ocaml.doc
        "The tags, each in the form of a key:value pair, assigned to the specified call analytics \
         job."]
  channel_definitions : channel_definitions option;
      [@ocaml.doc "Indicates which speaker is on which channel."]
  settings : call_analytics_job_settings option;
      [@ocaml.doc
        "Provides information on any additional settings that were included in your request. \
         Additional settings include content redaction and language identification settings."]
  identified_language_score : identified_language_score option;
      [@ocaml.doc
        "The confidence score associated with the language identified in your media file.\n\n\
        \ Confidence scores are values between 0 and 1; a larger value indicates a higher \
         probability that the identified language correctly matches the language spoken in your \
         media."]
  data_access_role_arn : data_access_role_arn option;
      [@ocaml.doc "The Amazon Resource Name (ARN) you included in your request."]
  failure_reason : failure_reason option;
      [@ocaml.doc
        "If {!type-call_analytics_job.call_analytics_job_status} is [FAILED], \
         {!type-call_analytics_job.failure_reason} contains information about why the Call \
         Analytics job request failed.\n\n\
        \ The {!type-call_analytics_job.failure_reason} field contains one of the following \
         values:\n\n\
        \ \n\
         {ul {- [Unsupported media format].\n\n\
        \ The media format specified in {!type-call_analytics_job.media_format} isn't valid. Refer \
         to refer to the {!type-call_analytics_job.media_format} parameter for a list of supported \
         formats.} {- [The media format provided does not match the detected media format].\n\n\
        \ The media format specified in {!type-call_analytics_job.media_format} doesn't match the \
         format of the input file. Check the media format of your media file and correct the \
         specified value.} {- [Invalid sample rate for audio file].\n\n\
        \ The sample rate specified in {!type-call_analytics_job.media_sample_rate_hertz} isn't \
         valid. The sample rate must be between 8,000 and 48,000 hertz.} {- [The sample rate \
         provided does not match the detected sample rate].\n\n\
        \ The sample rate specified in {!type-call_analytics_job.media_sample_rate_hertz} doesn't \
         match the sample rate detected in your input media file. Check the sample rate of your \
         media file and correct the specified value.} {- [Invalid file size: file size too \
         large].\n\n\
        \ The size of your media file is larger than what Amazon Transcribe can process. For more \
         information, refer to {{: \
         https://docs.aws.amazon.com/general/latest/gr/transcribe.html#limits-amazon-transcribe \
         }Service quotas}.} {- [Invalid number of channels: number of channels too large].\n\n\
        \ Your audio contains more channels than Amazon Transcribe is able to process. For more \
         information, refer to {{: \
         https://docs.aws.amazon.com/general/latest/gr/transcribe.html#limits-amazon-transcribe \
         }Service quotas}.}}"]
  completion_time : date_time option;
      [@ocaml.doc
        "The date and time the specified Call Analytics job finished processing.\n\n\
        \ Timestamps are in the format [YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC]. For example, \
         [2022-05-04T12:33:13.922000-07:00] represents a transcription job that started processing \
         at 12:33 PM UTC-7 on May 4, 2022."]
  creation_time : date_time option;
      [@ocaml.doc
        "The date and time the specified Call Analytics job request was made.\n\n\
        \ Timestamps are in the format [YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC]. For example, \
         [2022-05-04T12:32:58.761000-07:00] represents a transcription job that started processing \
         at 12:32 PM UTC-7 on May 4, 2022."]
  start_time : date_time option;
      [@ocaml.doc
        "The date and time the specified Call Analytics job began processing.\n\n\
        \ Timestamps are in the format [YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC]. For example, \
         [2022-05-04T12:32:58.789000-07:00] represents a transcription job that started processing \
         at 12:32 PM UTC-7 on May 4, 2022."]
  transcript : transcript option; [@ocaml.doc ""]
  media : media option;
      [@ocaml.doc
        "Provides the Amazon S3 location of the media file you used in your Call Analytics request."]
  media_format : media_format option; [@ocaml.doc "The format of the input media file."]
  media_sample_rate_hertz : media_sample_rate_hertz option;
      [@ocaml.doc "The sample rate, in hertz, of the audio track in your input media file."]
  language_code : language_code option;
      [@ocaml.doc
        "The language code used to create your Call Analytics job. For a list of supported \
         languages and their associated language codes, refer to the {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html }Supported \
         languages} table.\n\n\
        \ If you do not know the language spoken in your media file, you can omit this field and \
         let Amazon Transcribe automatically identify the language of your media. To improve the \
         accuracy of language identification, you can include several language codes and Amazon \
         Transcribe chooses the closest match for your transcription."]
  call_analytics_job_details : call_analytics_job_details option;
      [@ocaml.doc
        "Provides detailed information about a call analytics job, including information about \
         skipped analytics features."]
  call_analytics_job_status : call_analytics_job_status option;
      [@ocaml.doc
        "Provides the status of the specified Call Analytics job.\n\n\
        \ If the status is [COMPLETED], the job is finished and you can find the results at the \
         location specified in [TranscriptFileUri] (or [RedactedTranscriptFileUri], if you \
         requested transcript redaction). If the status is [FAILED], \
         {!type-call_analytics_job.failure_reason} provides details on why your transcription job \
         failed."]
  call_analytics_job_name : call_analytics_job_name option;
      [@ocaml.doc
        "The name of the Call Analytics job. Job names are case sensitive and must be unique \
         within an Amazon Web Services account."]
}
[@@ocaml.doc
  "Provides detailed information about a Call Analytics job.\n\n\
  \ To view the job's status, refer to {!type-call_analytics_job.call_analytics_job_status}. If \
   the status is [COMPLETED], the job is finished. You can find your completed transcript at the \
   URI specified in [TranscriptFileUri]. If the status is [FAILED], \
   {!type-call_analytics_job.failure_reason} provides details on why your transcription job \
   failed.\n\n\
  \ If you enabled personally identifiable information (PII) redaction, the redacted transcript \
   appears at the location specified in [RedactedTranscriptFileUri].\n\n\
  \ If you chose to redact the audio in your media file, you can find your redacted media file at \
   the location specified in the [RedactedMediaFileUri] field of your response."]

type nonrec start_call_analytics_job_response = {
  call_analytics_job : call_analytics_job option;
      [@ocaml.doc
        "Provides detailed information about the current Call Analytics job, including job status \
         and, if applicable, failure reason."]
}
[@@ocaml.doc ""]

type nonrec start_call_analytics_job_request = {
  channel_definitions : channel_definitions option;
      [@ocaml.doc
        "Makes it possible to specify which speaker is on which channel. For example, if your \
         agent is the first participant to speak, you would set {!type-channel_id} to [0] (to \
         indicate the first channel) and {!type-participant_role} to [AGENT] (to indicate that \
         it's the agent speaking)."]
  tags : tag_list option;
      [@ocaml.doc
        "Adds one or more custom tags, each in the form of a key:value pair, to a new call \
         analytics job at the time you start this new job.\n\n\
        \ To learn more about using tags with Amazon Transcribe, refer to {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/tagging.html }Tagging resources}."]
  settings : call_analytics_job_settings option;
      [@ocaml.doc
        "Specify additional optional settings in your request, including content redaction; allows \
         you to apply custom language models, vocabulary filters, and custom vocabularies to your \
         Call Analytics job."]
  data_access_role_arn : data_access_role_arn option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of an IAM role that has permissions to access the Amazon \
         S3 bucket that contains your input files. If the role that you specify doesn\226\128\153t \
         have the appropriate permissions to access the specified Amazon S3 location, your request \
         fails.\n\n\
        \ IAM role ARNs have the format [arn:partition:iam::account:role/role-name-with-path]. For \
         example: [arn:aws:iam::111122223333:role/Admin].\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html#identifiers-arns \
         }IAM ARNs}."]
  output_encryption_kms_key_id : kms_key_id option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of a KMS key that you want to use to encrypt your Call \
         Analytics output.\n\n\
        \ KMS key ARNs have the format [arn:partition:kms:region:account:key/key-id]. For example: \
         [arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab]. For more \
         information, see {{: \
         https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-ARN } KMS \
         key ARNs}.\n\n\
        \ If you do not specify an encryption key, your output is encrypted with the default \
         Amazon S3 key (SSE-S3).\n\n\
        \ Note that the role making the request and the role specified in the \
         {!type-start_call_analytics_job_request.data_access_role_arn} request parameter (if \
         present) must have permission to use the specified KMS key."]
  output_location : uri option;
      [@ocaml.doc
        "The Amazon S3 location where you want your Call Analytics transcription output stored. \
         You can use any of the following formats to specify the output location:\n\n\
        \ \n\
         {ol {- s3://DOC-EXAMPLE-BUCKET} {- s3://DOC-EXAMPLE-BUCKET/my-output-folder/} {- \
         s3://DOC-EXAMPLE-BUCKET/my-output-folder/my-call-analytics-job.json}}\n\
        \ Unless you specify a file name (option 3), the name of your output file has a default \
         value that matches the name you specified for your transcription job using the \
         {!type-start_call_analytics_job_request.call_analytics_job_name} parameter.\n\n\
        \ You can specify a KMS key to encrypt your output using the \
         {!type-start_call_analytics_job_request.output_encryption_kms_key_id} parameter. If you \
         do not specify a KMS key, Amazon Transcribe uses the default Amazon S3 key for \
         server-side encryption.\n\n\
        \ If you do not specify {!type-start_call_analytics_job_request.output_location}, your \
         transcript is placed in a service-managed Amazon S3 bucket and you are provided with a \
         URI to access your transcript."]
  media : media;
      [@ocaml.doc
        "Describes the Amazon S3 location of the media file you want to use in your Call Analytics \
         request."]
  call_analytics_job_name : call_analytics_job_name;
      [@ocaml.doc
        "A unique name, chosen by you, for your Call Analytics job.\n\n\
        \ This name is case sensitive, cannot contain spaces, and must be unique within an Amazon \
         Web Services account. If you try to create a new job with the same name as an existing \
         job, you get a {!type-conflict_exception} error."]
}
[@@ocaml.doc ""]

type nonrec next_token = string [@@ocaml.doc ""]

type nonrec list_vocabulary_filters_response = {
  vocabulary_filters : vocabulary_filters option;
      [@ocaml.doc
        "Provides information about the custom vocabulary filters that match the criteria \
         specified in your request."]
  next_token : next_token option;
      [@ocaml.doc
        "If {!type-list_vocabulary_filters_response.next_token} is present in your response, it \
         indicates that not all results are displayed. To view the next set of results, copy the \
         string associated with the {!type-list_vocabulary_filters_response.next_token} parameter \
         in your results output, then run your request again including \
         {!type-list_vocabulary_filters_response.next_token} with the value of the copied string. \
         Repeat as needed to view all your results."]
}
[@@ocaml.doc ""]

type nonrec max_results = int [@@ocaml.doc ""]

type nonrec list_vocabulary_filters_request = {
  name_contains : vocabulary_filter_name option;
      [@ocaml.doc
        "Returns only the custom vocabulary filters that contain the specified string. The search \
         is not case sensitive."]
  max_results : max_results option;
      [@ocaml.doc
        "The maximum number of custom vocabulary filters to return in each page of results. If \
         there are fewer results than the value that you specify, only the actual results are \
         returned. If you do not specify a value, a default of 5 is used."]
  next_token : next_token option;
      [@ocaml.doc
        "If your [ListVocabularyFilters] request returns more results than can be displayed, \
         {!type-list_vocabulary_filters_request.next_token} is displayed in the response with an \
         associated string. To get the next page of results, copy this string and repeat your \
         request, including {!type-list_vocabulary_filters_request.next_token} with the value of \
         the copied string. Repeat as needed to view all your results."]
}
[@@ocaml.doc ""]

type nonrec list_vocabularies_response = {
  vocabularies : vocabularies option;
      [@ocaml.doc
        "Provides information about the custom vocabularies that match the criteria specified in \
         your request."]
  next_token : next_token option;
      [@ocaml.doc
        "If {!type-list_vocabularies_response.next_token} is present in your response, it \
         indicates that not all results are displayed. To view the next set of results, copy the \
         string associated with the {!type-list_vocabularies_response.next_token} parameter in \
         your results output, then run your request again including \
         {!type-list_vocabularies_response.next_token} with the value of the copied string. Repeat \
         as needed to view all your results."]
  status : vocabulary_state option;
      [@ocaml.doc
        "Lists all custom vocabularies that have the status specified in your request. \
         Vocabularies are ordered by creation date, with the newest vocabulary first."]
}
[@@ocaml.doc ""]

type nonrec list_vocabularies_request = {
  name_contains : vocabulary_name option;
      [@ocaml.doc
        "Returns only the custom vocabularies that contain the specified string. The search is not \
         case sensitive."]
  state_equals : vocabulary_state option;
      [@ocaml.doc
        "Returns only custom vocabularies with the specified state. Vocabularies are ordered by \
         creation date, with the newest vocabulary first. If you do not include \
         {!type-list_vocabularies_request.state_equals}, all custom medical vocabularies are \
         returned."]
  max_results : max_results option;
      [@ocaml.doc
        "The maximum number of custom vocabularies to return in each page of results. If there are \
         fewer results than the value that you specify, only the actual results are returned. If \
         you do not specify a value, a default of 5 is used."]
  next_token : next_token option;
      [@ocaml.doc
        "If your [ListVocabularies] request returns more results than can be displayed, \
         {!type-list_vocabularies_request.next_token} is displayed in the response with an \
         associated string. To get the next page of results, copy this string and repeat your \
         request, including {!type-list_vocabularies_request.next_token} with the value of the \
         copied string. Repeat as needed to view all your results."]
}
[@@ocaml.doc ""]

type nonrec list_transcription_jobs_response = {
  transcription_job_summaries : transcription_job_summaries option;
      [@ocaml.doc "Provides a summary of information about each result."]
  next_token : next_token option;
      [@ocaml.doc
        "If {!type-list_transcription_jobs_response.next_token} is present in your response, it \
         indicates that not all results are displayed. To view the next set of results, copy the \
         string associated with the {!type-list_transcription_jobs_response.next_token} parameter \
         in your results output, then run your request again including \
         {!type-list_transcription_jobs_response.next_token} with the value of the copied string. \
         Repeat as needed to view all your results."]
  status : transcription_job_status option;
      [@ocaml.doc
        "Lists all transcription jobs that have the status specified in your request. Jobs are \
         ordered by creation date, with the newest job first."]
}
[@@ocaml.doc ""]

type nonrec list_transcription_jobs_request = {
  max_results : max_results option;
      [@ocaml.doc
        "The maximum number of transcription jobs to return in each page of results. If there are \
         fewer results than the value that you specify, only the actual results are returned. If \
         you do not specify a value, a default of 5 is used."]
  next_token : next_token option;
      [@ocaml.doc
        "If your [ListTranscriptionJobs] request returns more results than can be displayed, \
         {!type-list_transcription_jobs_request.next_token} is displayed in the response with an \
         associated string. To get the next page of results, copy this string and repeat your \
         request, including {!type-list_transcription_jobs_request.next_token} with the value of \
         the copied string. Repeat as needed to view all your results."]
  job_name_contains : transcription_job_name option;
      [@ocaml.doc
        "Returns only the transcription jobs that contain the specified string. The search is not \
         case sensitive."]
  status : transcription_job_status option;
      [@ocaml.doc
        "Returns only transcription jobs with the specified status. Jobs are ordered by creation \
         date, with the newest job first. If you do not include \
         {!type-list_transcription_jobs_request.status}, all transcription jobs are returned."]
}
[@@ocaml.doc ""]

type nonrec list_tags_for_resource_response = {
  tags : tag_list option;
      [@ocaml.doc
        "Lists all tags associated with the given transcription job, vocabulary, model, or \
         resource."]
  resource_arn : transcribe_arn option;
      [@ocaml.doc "The Amazon Resource Name (ARN) specified in your request."]
}
[@@ocaml.doc ""]

type nonrec list_tags_for_resource_request = {
  resource_arn : transcribe_arn;
      [@ocaml.doc
        "Returns a list of all tags associated with the specified Amazon Resource Name (ARN). ARNs \
         have the format [arn:partition:service:region:account-id:resource-type/resource-id].\n\n\
        \ For example, \
         [arn:aws:transcribe:us-west-2:111122223333:transcription-job/transcription-job-name].\n\n\
        \ Valid values for [resource-type] are: [transcription-job], [medical-transcription-job], \
         [vocabulary], [medical-vocabulary], [vocabulary-filter], and [language-model]."]
}
[@@ocaml.doc ""]

type nonrec list_medical_vocabularies_response = {
  vocabularies : vocabularies option;
      [@ocaml.doc
        "Provides information about the custom medical vocabularies that match the criteria \
         specified in your request."]
  next_token : next_token option;
      [@ocaml.doc
        "If {!type-list_medical_vocabularies_response.next_token} is present in your response, it \
         indicates that not all results are displayed. To view the next set of results, copy the \
         string associated with the {!type-list_medical_vocabularies_response.next_token} \
         parameter in your results output, then run your request again including \
         {!type-list_medical_vocabularies_response.next_token} with the value of the copied \
         string. Repeat as needed to view all your results."]
  status : vocabulary_state option;
      [@ocaml.doc
        "Lists all custom medical vocabularies that have the status specified in your request. \
         Custom vocabularies are ordered by creation date, with the newest vocabulary first."]
}
[@@ocaml.doc ""]

type nonrec list_medical_vocabularies_request = {
  name_contains : vocabulary_name option;
      [@ocaml.doc
        "Returns only the custom medical vocabularies that contain the specified string. The \
         search is not case sensitive."]
  state_equals : vocabulary_state option;
      [@ocaml.doc
        "Returns only custom medical vocabularies with the specified state. Custom vocabularies \
         are ordered by creation date, with the newest vocabulary first. If you do not include \
         {!type-list_medical_vocabularies_request.state_equals}, all custom medical vocabularies \
         are returned."]
  max_results : max_results option;
      [@ocaml.doc
        "The maximum number of custom medical vocabularies to return in each page of results. If \
         there are fewer results than the value that you specify, only the actual results are \
         returned. If you do not specify a value, a default of 5 is used."]
  next_token : next_token option;
      [@ocaml.doc
        "If your [ListMedicalVocabularies] request returns more results than can be displayed, \
         {!type-list_medical_vocabularies_request.next_token} is displayed in the response with an \
         associated string. To get the next page of results, copy this string and repeat your \
         request, including {!type-list_medical_vocabularies_request.next_token} with the value of \
         the copied string. Repeat as needed to view all your results."]
}
[@@ocaml.doc ""]

type nonrec medical_transcription_job_summary = {
  type_ : type_ option;
      [@ocaml.doc
        "Indicates whether the input media is a dictation or a conversation, as specified in the \
         [StartMedicalTranscriptionJob] request."]
  content_identification_type : medical_content_identification_type option;
      [@ocaml.doc
        "Labels all personal health information (PHI) identified in your transcript. For more \
         information, see {{: https://docs.aws.amazon.com/transcribe/latest/dg/phi-id.html \
         }Identifying personal health information (PHI) in a transcription}."]
  specialty : specialty option;
      [@ocaml.doc "Provides the medical specialty represented in your media."]
  output_location_type : output_location_type option;
      [@ocaml.doc
        "Indicates where the specified medical transcription output is stored.\n\n\
        \ If the value is [CUSTOMER_BUCKET], the location is the Amazon S3 bucket you specified \
         using the {!type-output_bucket_name} parameter in your request. If you also included \
         {!type-output_key} in your request, your output is located in the path you specified in \
         your request.\n\n\
        \ If the value is [SERVICE_BUCKET], the location is a service-managed Amazon S3 bucket. To \
         access a transcript stored in a service-managed bucket, use the URI shown in the \
         [TranscriptFileUri] field."]
  failure_reason : failure_reason option;
      [@ocaml.doc
        "If {!type-medical_transcription_job_summary.transcription_job_status} is [FAILED], \
         {!type-medical_transcription_job_summary.failure_reason} contains information about why \
         the transcription job failed. See also: {{: \
         https://docs.aws.amazon.com/transcribe/latest/APIReference/CommonErrors.html }Common \
         Errors}."]
  transcription_job_status : transcription_job_status option;
      [@ocaml.doc
        "Provides the status of your medical transcription job.\n\n\
        \ If the status is [COMPLETED], the job is finished and you can find the results at the \
         location specified in [TranscriptFileUri]. If the status is [FAILED], \
         {!type-medical_transcription_job_summary.failure_reason} provides details on why your \
         transcription job failed."]
  language_code : language_code option;
      [@ocaml.doc
        "The language code used to create your medical transcription. US English ([en-US]) is the \
         only supported language for medical transcriptions."]
  completion_time : date_time option;
      [@ocaml.doc
        "The date and time the specified medical transcription job finished processing.\n\n\
        \ Timestamps are in the format [YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC]. For example, \
         [2022-05-04T12:33:13.922000-07:00] represents a transcription job that started processing \
         at 12:33 PM UTC-7 on May 4, 2022."]
  start_time : date_time option;
      [@ocaml.doc
        "The date and time your medical transcription job began processing.\n\n\
        \ Timestamps are in the format [YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC]. For example, \
         [2022-05-04T12:32:58.789000-07:00] represents a transcription job that started processing \
         at 12:32 PM UTC-7 on May 4, 2022."]
  creation_time : date_time option;
      [@ocaml.doc
        "The date and time the specified medical transcription job request was made.\n\n\
        \ Timestamps are in the format [YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC]. For example, \
         [2022-05-04T12:32:58.761000-07:00] represents a transcription job that started processing \
         at 12:32 PM UTC-7 on May 4, 2022."]
  medical_transcription_job_name : transcription_job_name option;
      [@ocaml.doc
        "The name of the medical transcription job. Job names are case sensitive and must be \
         unique within an Amazon Web Services account."]
}
[@@ocaml.doc "Provides detailed information about a specific medical transcription job."]

type nonrec medical_transcription_job_summaries = medical_transcription_job_summary list
[@@ocaml.doc ""]

type nonrec list_medical_transcription_jobs_response = {
  medical_transcription_job_summaries : medical_transcription_job_summaries option;
      [@ocaml.doc "Provides a summary of information about each result."]
  next_token : next_token option;
      [@ocaml.doc
        "If {!type-list_medical_transcription_jobs_response.next_token} is present in your \
         response, it indicates that not all results are displayed. To view the next set of \
         results, copy the string associated with the \
         {!type-list_medical_transcription_jobs_response.next_token} parameter in your results \
         output, then run your request again including \
         {!type-list_medical_transcription_jobs_response.next_token} with the value of the copied \
         string. Repeat as needed to view all your results."]
  status : transcription_job_status option;
      [@ocaml.doc
        "Lists all medical transcription jobs that have the status specified in your request. Jobs \
         are ordered by creation date, with the newest job first."]
}
[@@ocaml.doc ""]

type nonrec list_medical_transcription_jobs_request = {
  max_results : max_results option;
      [@ocaml.doc
        "The maximum number of medical transcription jobs to return in each page of results. If \
         there are fewer results than the value that you specify, only the actual results are \
         returned. If you do not specify a value, a default of 5 is used."]
  next_token : next_token option;
      [@ocaml.doc
        "If your [ListMedicalTranscriptionJobs] request returns more results than can be \
         displayed, {!type-list_medical_transcription_jobs_request.next_token} is displayed in the \
         response with an associated string. To get the next page of results, copy this string and \
         repeat your request, including {!type-list_medical_transcription_jobs_request.next_token} \
         with the value of the copied string. Repeat as needed to view all your results."]
  job_name_contains : transcription_job_name option;
      [@ocaml.doc
        "Returns only the medical transcription jobs that contain the specified string. The search \
         is not case sensitive."]
  status : transcription_job_status option;
      [@ocaml.doc
        "Returns only medical transcription jobs with the specified status. Jobs are ordered by \
         creation date, with the newest job first. If you do not include \
         {!type-list_medical_transcription_jobs_request.status}, all medical transcription jobs \
         are returned."]
}
[@@ocaml.doc ""]

type nonrec medical_scribe_job_summary = {
  failure_reason : failure_reason option;
      [@ocaml.doc
        "If {!type-medical_scribe_job_summary.medical_scribe_job_status} is [FAILED], \
         {!type-medical_scribe_job_summary.failure_reason} contains information about why the \
         transcription job failed. See also: {{: \
         https://docs.aws.amazon.com/transcribe/latest/APIReference/CommonErrors.html }Common \
         Errors}."]
  medical_scribe_job_status : medical_scribe_job_status option;
      [@ocaml.doc
        "Provides the status of the specified Medical Scribe job.\n\n\
        \ If the status is [COMPLETED], the job is finished and you can find the results at the \
         location specified in {!type-medical_scribe_output} If the status is [FAILED], \
         {!type-medical_scribe_job_summary.failure_reason} provides details on why your Medical \
         Scribe job failed."]
  language_code : medical_scribe_language_code option;
      [@ocaml.doc
        "The language code used to create your Medical Scribe job. US English ([en-US]) is the \
         only supported language for Medical Scribe jobs."]
  completion_time : date_time option;
      [@ocaml.doc
        "The date and time the specified Medical Scribe job finished processing.\n\n\
        \ Timestamps are in the format [YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC]. For example, \
         [2022-05-04T12:32:58.761000-07:00] represents a Medical Scribe job that finished \
         processing at 12:32 PM UTC-7 on May 4, 2022."]
  start_time : date_time option;
      [@ocaml.doc
        "The date and time your Medical Scribe job began processing.\n\n\
        \ Timestamps are in the format [YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC]. For example, \
         [2022-05-04T12:32:58.789000-07:00] represents a Medical Scribe job that started \
         processing at 12:32 PM UTC-7 on May 4, 2022."]
  creation_time : date_time option;
      [@ocaml.doc
        "The date and time the specified Medical Scribe job request was made.\n\n\
        \ Timestamps are in the format [YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC]. For example, \
         [2022-05-04T12:32:58.761000-07:00] represents a Medical Scribe job that started \
         processing at 12:32 PM UTC-7 on May 4, 2022."]
  medical_scribe_job_name : transcription_job_name option;
      [@ocaml.doc
        "The name of the Medical Scribe job. Job names are case sensitive and must be unique \
         within an Amazon Web Services account."]
}
[@@ocaml.doc "Provides detailed information about a specific Medical Scribe job."]

type nonrec medical_scribe_job_summaries = medical_scribe_job_summary list [@@ocaml.doc ""]

type nonrec list_medical_scribe_jobs_response = {
  medical_scribe_job_summaries : medical_scribe_job_summaries option;
      [@ocaml.doc "Provides a summary of information about each result."]
  next_token : next_token option;
      [@ocaml.doc
        "If {!type-list_medical_scribe_jobs_response.next_token} is present in your response, it \
         indicates that not all results are displayed. To view the next set of results, copy the \
         string associated with the {!type-list_medical_scribe_jobs_response.next_token} parameter \
         in your results output, then run your request again including \
         {!type-list_medical_scribe_jobs_response.next_token} with the value of the copied string. \
         Repeat as needed to view all your results."]
  status : medical_scribe_job_status option;
      [@ocaml.doc
        "Lists all Medical Scribe jobs that have the status specified in your request. Jobs are \
         ordered by creation date, with the newest job first."]
}
[@@ocaml.doc ""]

type nonrec list_medical_scribe_jobs_request = {
  max_results : max_results option;
      [@ocaml.doc
        "The maximum number of Medical Scribe jobs to return in each page of results. If there are \
         fewer results than the value that you specify, only the actual results are returned. If \
         you do not specify a value, a default of 5 is used."]
  next_token : next_token option;
      [@ocaml.doc
        "If your [ListMedicalScribeJobs] request returns more results than can be displayed, \
         {!type-list_medical_scribe_jobs_request.next_token} is displayed in the response with an \
         associated string. To get the next page of results, copy this string and repeat your \
         request, including {!type-list_medical_scribe_jobs_request.next_token} with the value of \
         the copied string. Repeat as needed to view all your results."]
  job_name_contains : transcription_job_name option;
      [@ocaml.doc
        "Returns only the Medical Scribe jobs that contain the specified string. The search is not \
         case sensitive."]
  status : medical_scribe_job_status option;
      [@ocaml.doc
        "Returns only Medical Scribe jobs with the specified status. Jobs are ordered by creation \
         date, with the newest job first. If you do not include \
         {!type-list_medical_scribe_jobs_request.status}, all Medical Scribe jobs are returned."]
}
[@@ocaml.doc ""]

type nonrec clm_language_code =
  | JA_JP [@ocaml.doc ""]
  | DE_DE [@ocaml.doc ""]
  | EN_AU [@ocaml.doc ""]
  | EN_GB [@ocaml.doc ""]
  | ES_US [@ocaml.doc ""]
  | HI_IN [@ocaml.doc ""]
  | EN_US [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec base_model_name = WIDE_BAND [@ocaml.doc ""] | NARROW_BAND [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec model_status =
  | COMPLETED [@ocaml.doc ""]
  | FAILED [@ocaml.doc ""]
  | IN_PROGRESS [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec input_data_config = {
  data_access_role_arn : data_access_role_arn;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of an IAM role that has permissions to access the Amazon \
         S3 bucket that contains your input files. If the role that you specify doesn\226\128\153t \
         have the appropriate permissions to access the specified Amazon S3 location, your request \
         fails.\n\n\
        \ IAM role ARNs have the format [arn:partition:iam::account:role/role-name-with-path]. For \
         example: [arn:aws:iam::111122223333:role/Admin].\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html#identifiers-arns \
         }IAM ARNs}."]
  tuning_data_s3_uri : uri option;
      [@ocaml.doc
        "The Amazon S3 location (URI) of the text files you want to use to tune your custom \
         language model.\n\n\
        \ Here's an example URI path: [s3://DOC-EXAMPLE-BUCKET/my-model-tuning-data/]"]
  s3_uri : uri;
      [@ocaml.doc
        "The Amazon S3 location (URI) of the text files you want to use to train your custom \
         language model.\n\n\
        \ Here's an example URI path: [s3://DOC-EXAMPLE-BUCKET/my-model-training-data/]"]
}
[@@ocaml.doc
  "Contains the Amazon S3 location of the training data you want to use to create a new custom \
   language model, and permissions to access this location.\n\n\
  \ When using {!type-input_data_config}, you must include these sub-parameters: \
   {!type-input_data_config.s3_uri} and {!type-input_data_config.data_access_role_arn}. You can \
   optionally include {!type-input_data_config.tuning_data_s3_uri}."]

type nonrec language_model = {
  input_data_config : input_data_config option;
      [@ocaml.doc
        "The Amazon S3 location of the input files used to train and tune your custom language \
         model, in addition to the data access role ARN (Amazon Resource Name) that has \
         permissions to access these data."]
  failure_reason : failure_reason option;
      [@ocaml.doc
        "If {!type-language_model.model_status} is [FAILED], {!type-language_model.failure_reason} \
         contains information about why the custom language model request failed. See also: {{: \
         https://docs.aws.amazon.com/transcribe/latest/APIReference/CommonErrors.html }Common \
         Errors}."]
  upgrade_availability : boolean_ option;
      [@ocaml.doc
        "Shows if a more current base model is available for use with the specified custom \
         language model.\n\n\
        \ If [false], your custom language model is using the most up-to-date base model.\n\n\
        \ If [true], there is a newer base model available than the one your language model is \
         using.\n\n\
        \ Note that to update a base model, you must recreate the custom language model using the \
         new base model. Base model upgrades for existing custom language models are not \
         supported."]
  model_status : model_status option;
      [@ocaml.doc
        "The status of the specified custom language model. When the status displays as \
         [COMPLETED] the model is ready for use."]
  base_model_name : base_model_name option;
      [@ocaml.doc
        "The Amazon Transcribe standard language model, or base model, used to create your custom \
         language model."]
  language_code : clm_language_code option;
      [@ocaml.doc
        "The language code used to create your custom language model. Each custom language model \
         must contain terms in only one language, and the language you select for your custom \
         language model must match the language of your training and tuning data.\n\n\
        \ For a list of supported languages and their associated language codes, refer to the {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html }Supported \
         languages} table. Note that US English ([en-US]) is the only language supported with \
         Amazon Transcribe Medical."]
  last_modified_time : date_time option;
      [@ocaml.doc
        "The date and time the specified custom language model was last modified.\n\n\
        \ Timestamps are in the format [YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC]. For example, \
         [2022-05-04T12:32:58.761000-07:00] represents 12:32 PM UTC-7 on May 4, 2022."]
  create_time : date_time option;
      [@ocaml.doc
        "The date and time the specified custom language model was created.\n\n\
        \ Timestamps are in the format [YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC]. For example, \
         [2022-05-04T12:32:58.761000-07:00] represents 12:32 PM UTC-7 on May 4, 2022."]
  model_name : model_name option;
      [@ocaml.doc
        "A unique name, chosen by you, for your custom language model.\n\n\
        \ This name is case sensitive, cannot contain spaces, and must be unique within an Amazon \
         Web Services account."]
}
[@@ocaml.doc
  "Provides information about a custom language model, including:\n\n\
  \ \n\
   {ul {- The base model name} {- When the model was created} {- The location of the files used to \
   train the model} {- When the model was last modified} {- The name you chose for the model} {- \
   The model's language} {- The model's processing state} {- Any available upgrades for the base \
   model}}"]

type nonrec models = language_model list [@@ocaml.doc ""]

type nonrec list_language_models_response = {
  models : models option;
      [@ocaml.doc
        "Provides information about the custom language models that match the criteria specified \
         in your request."]
  next_token : next_token option;
      [@ocaml.doc
        "If {!type-list_language_models_response.next_token} is present in your response, it \
         indicates that not all results are displayed. To view the next set of results, copy the \
         string associated with the {!type-list_language_models_response.next_token} parameter in \
         your results output, then run your request again including \
         {!type-list_language_models_response.next_token} with the value of the copied string. \
         Repeat as needed to view all your results."]
}
[@@ocaml.doc ""]

type nonrec list_language_models_request = {
  max_results : max_results option;
      [@ocaml.doc
        "The maximum number of custom language models to return in each page of results. If there \
         are fewer results than the value that you specify, only the actual results are returned. \
         If you do not specify a value, a default of 5 is used."]
  next_token : next_token option;
      [@ocaml.doc
        "If your [ListLanguageModels] request returns more results than can be displayed, \
         {!type-list_language_models_request.next_token} is displayed in the response with an \
         associated string. To get the next page of results, copy this string and repeat your \
         request, including {!type-list_language_models_request.next_token} with the value of the \
         copied string. Repeat as needed to view all your results."]
  name_contains : model_name option;
      [@ocaml.doc
        "Returns only the custom language models that contain the specified string. The search is \
         not case sensitive."]
  status_equals : model_status option;
      [@ocaml.doc
        "Returns only custom language models with the specified status. Language models are \
         ordered by creation date, with the newest model first. If you do not include \
         {!type-list_language_models_request.status_equals}, all custom language models are \
         returned."]
}
[@@ocaml.doc ""]

type nonrec call_analytics_job_summary = {
  failure_reason : failure_reason option;
      [@ocaml.doc
        "If {!type-call_analytics_job_summary.call_analytics_job_status} is [FAILED], \
         {!type-call_analytics_job_summary.failure_reason} contains information about why the Call \
         Analytics job failed. See also: {{: \
         https://docs.aws.amazon.com/transcribe/latest/APIReference/CommonErrors.html }Common \
         Errors}."]
  call_analytics_job_details : call_analytics_job_details option;
      [@ocaml.doc
        "Provides detailed information about a call analytics job, including information about \
         skipped analytics features."]
  call_analytics_job_status : call_analytics_job_status option;
      [@ocaml.doc
        "Provides the status of your Call Analytics job.\n\n\
        \ If the status is [COMPLETED], the job is finished and you can find the results at the \
         location specified in [TranscriptFileUri] (or [RedactedTranscriptFileUri], if you \
         requested transcript redaction). If the status is [FAILED], \
         {!type-call_analytics_job_summary.failure_reason} provides details on why your \
         transcription job failed."]
  language_code : language_code option;
      [@ocaml.doc "The language code used to create your Call Analytics transcription."]
  completion_time : date_time option;
      [@ocaml.doc
        "The date and time the specified Call Analytics job finished processing.\n\n\
        \ Timestamps are in the format [YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC]. For example, \
         [2022-05-04T12:33:13.922000-07:00] represents a transcription job that started processing \
         at 12:33 PM UTC-7 on May 4, 2022."]
  start_time : date_time option;
      [@ocaml.doc
        "The date and time your Call Analytics job began processing.\n\n\
        \ Timestamps are in the format [YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC]. For example, \
         [2022-05-04T12:32:58.789000-07:00] represents a transcription job that started processing \
         at 12:32 PM UTC-7 on May 4, 2022."]
  creation_time : date_time option;
      [@ocaml.doc
        "The date and time the specified Call Analytics job request was made.\n\n\
        \ Timestamps are in the format [YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC]. For example, \
         [2022-05-04T12:32:58.761000-07:00] represents a transcription job that started processing \
         at 12:32 PM UTC-7 on May 4, 2022."]
  call_analytics_job_name : call_analytics_job_name option;
      [@ocaml.doc
        "The name of the Call Analytics job. Job names are case sensitive and must be unique \
         within an Amazon Web Services account."]
}
[@@ocaml.doc "Provides detailed information about a specific Call Analytics job."]

type nonrec call_analytics_job_summaries = call_analytics_job_summary list [@@ocaml.doc ""]

type nonrec list_call_analytics_jobs_response = {
  call_analytics_job_summaries : call_analytics_job_summaries option;
      [@ocaml.doc "Provides a summary of information about each result."]
  next_token : next_token option;
      [@ocaml.doc
        "If {!type-list_call_analytics_jobs_response.next_token} is present in your response, it \
         indicates that not all results are displayed. To view the next set of results, copy the \
         string associated with the {!type-list_call_analytics_jobs_response.next_token} parameter \
         in your results output, then run your request again including \
         {!type-list_call_analytics_jobs_response.next_token} with the value of the copied string. \
         Repeat as needed to view all your results."]
  status : call_analytics_job_status option;
      [@ocaml.doc
        "Lists all Call Analytics jobs that have the status specified in your request. Jobs are \
         ordered by creation date, with the newest job first."]
}
[@@ocaml.doc ""]

type nonrec list_call_analytics_jobs_request = {
  max_results : max_results option;
      [@ocaml.doc
        "The maximum number of Call Analytics jobs to return in each page of results. If there are \
         fewer results than the value that you specify, only the actual results are returned. If \
         you do not specify a value, a default of 5 is used."]
  next_token : next_token option;
      [@ocaml.doc
        "If your [ListCallAnalyticsJobs] request returns more results than can be displayed, \
         {!type-list_call_analytics_jobs_request.next_token} is displayed in the response with an \
         associated string. To get the next page of results, copy this string and repeat your \
         request, including {!type-list_call_analytics_jobs_request.next_token} with the value of \
         the copied string. Repeat as needed to view all your results."]
  job_name_contains : call_analytics_job_name option;
      [@ocaml.doc
        "Returns only the Call Analytics jobs that contain the specified string. The search is not \
         case sensitive."]
  status : call_analytics_job_status option;
      [@ocaml.doc
        "Returns only Call Analytics jobs with the specified status. Jobs are ordered by creation \
         date, with the newest job first. If you do not include \
         {!type-list_call_analytics_jobs_request.status}, all Call Analytics jobs are returned."]
}
[@@ocaml.doc ""]

type nonrec category_properties_list = category_properties list [@@ocaml.doc ""]

type nonrec list_call_analytics_categories_response = {
  categories : category_properties_list option;
      [@ocaml.doc
        "Provides detailed information about your Call Analytics categories, including all the \
         rules associated with each category."]
  next_token : next_token option;
      [@ocaml.doc
        "If {!type-list_call_analytics_categories_response.next_token} is present in your \
         response, it indicates that not all results are displayed. To view the next set of \
         results, copy the string associated with the \
         {!type-list_call_analytics_categories_response.next_token} parameter in your results \
         output, then run your request again including \
         {!type-list_call_analytics_categories_response.next_token} with the value of the copied \
         string. Repeat as needed to view all your results."]
}
[@@ocaml.doc ""]

type nonrec list_call_analytics_categories_request = {
  max_results : max_results option;
      [@ocaml.doc
        "The maximum number of Call Analytics categories to return in each page of results. If \
         there are fewer results than the value that you specify, only the actual results are \
         returned. If you do not specify a value, a default of 5 is used."]
  next_token : next_token option;
      [@ocaml.doc
        "If your [ListCallAnalyticsCategories] request returns more results than can be displayed, \
         {!type-list_call_analytics_categories_request.next_token} is displayed in the response \
         with an associated string. To get the next page of results, copy this string and repeat \
         your request, including {!type-list_call_analytics_categories_request.next_token} with \
         the value of the copied string. Repeat as needed to view all your results."]
}
[@@ocaml.doc ""]

type nonrec get_vocabulary_filter_response = {
  download_uri : uri option;
      [@ocaml.doc
        "The Amazon S3 location where the custom vocabulary filter is stored; use this URI to view \
         or download the custom vocabulary filter."]
  last_modified_time : date_time option;
      [@ocaml.doc
        "The date and time the specified custom vocabulary filter was last modified.\n\n\
        \ Timestamps are in the format [YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC]. For example, \
         [2022-05-04T12:32:58.761000-07:00] represents 12:32 PM UTC-7 on May 4, 2022."]
  language_code : language_code option;
      [@ocaml.doc "The language code you selected for your custom vocabulary filter."]
  vocabulary_filter_name : vocabulary_filter_name option;
      [@ocaml.doc "The name of the custom vocabulary filter you requested information about."]
}
[@@ocaml.doc ""]

type nonrec get_vocabulary_filter_request = {
  vocabulary_filter_name : vocabulary_filter_name;
      [@ocaml.doc
        "The name of the custom vocabulary filter you want information about. Custom vocabulary \
         filter names are case sensitive."]
}
[@@ocaml.doc ""]

type nonrec get_vocabulary_response = {
  download_uri : uri option;
      [@ocaml.doc
        "The Amazon S3 location where the custom vocabulary is stored; use this URI to view or \
         download the custom vocabulary."]
  failure_reason : failure_reason option;
      [@ocaml.doc
        "If {!type-get_vocabulary_response.vocabulary_state} is [FAILED], \
         {!type-get_vocabulary_response.failure_reason} contains information about why the custom \
         vocabulary request failed. See also: {{: \
         https://docs.aws.amazon.com/transcribe/latest/APIReference/CommonErrors.html }Common \
         Errors}."]
  last_modified_time : date_time option;
      [@ocaml.doc
        "The date and time the specified custom vocabulary was last modified.\n\n\
        \ Timestamps are in the format [YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC]. For example, \
         [2022-05-04T12:32:58.761000-07:00] represents 12:32 PM UTC-7 on May 4, 2022."]
  vocabulary_state : vocabulary_state option;
      [@ocaml.doc
        "The processing state of your custom vocabulary. If the state is [READY], you can use the \
         custom vocabulary in a [StartTranscriptionJob] request."]
  language_code : language_code option;
      [@ocaml.doc "The language code you selected for your custom vocabulary."]
  vocabulary_name : vocabulary_name option;
      [@ocaml.doc "The name of the custom vocabulary you requested information about."]
}
[@@ocaml.doc ""]

type nonrec get_vocabulary_request = {
  vocabulary_name : vocabulary_name;
      [@ocaml.doc
        "The name of the custom vocabulary you want information about. Custom vocabulary names are \
         case sensitive."]
}
[@@ocaml.doc ""]

type nonrec get_transcription_job_response = {
  transcription_job : transcription_job option;
      [@ocaml.doc
        "Provides detailed information about the specified transcription job, including job status \
         and, if applicable, failure reason."]
}
[@@ocaml.doc ""]

type nonrec get_transcription_job_request = {
  transcription_job_name : transcription_job_name;
      [@ocaml.doc
        "The name of the transcription job you want information about. Job names are case \
         sensitive."]
}
[@@ocaml.doc ""]

type nonrec get_medical_vocabulary_response = {
  download_uri : uri option;
      [@ocaml.doc
        "The Amazon S3 location where the specified custom medical vocabulary is stored; use this \
         URI to view or download the custom vocabulary."]
  failure_reason : failure_reason option;
      [@ocaml.doc
        "If {!type-get_medical_vocabulary_response.vocabulary_state} is [FAILED], \
         {!type-get_medical_vocabulary_response.failure_reason} contains information about why the \
         custom medical vocabulary request failed. See also: {{: \
         https://docs.aws.amazon.com/transcribe/latest/APIReference/CommonErrors.html }Common \
         Errors}."]
  last_modified_time : date_time option;
      [@ocaml.doc
        "The date and time the specified custom medical vocabulary was last modified.\n\n\
        \ Timestamps are in the format [YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC]. For example, \
         [2022-05-04T12:32:58.761000-07:00] represents 12:32 PM UTC-7 on May 4, 2022."]
  vocabulary_state : vocabulary_state option;
      [@ocaml.doc
        "The processing state of your custom medical vocabulary. If the state is [READY], you can \
         use the custom vocabulary in a [StartMedicalTranscriptionJob] request."]
  language_code : language_code option;
      [@ocaml.doc
        "The language code you selected for your custom medical vocabulary. US English ([en-US]) \
         is the only language supported with Amazon Transcribe Medical."]
  vocabulary_name : vocabulary_name option;
      [@ocaml.doc "The name of the custom medical vocabulary you requested information about."]
}
[@@ocaml.doc ""]

type nonrec get_medical_vocabulary_request = {
  vocabulary_name : vocabulary_name;
      [@ocaml.doc
        "The name of the custom medical vocabulary you want information about. Custom medical \
         vocabulary names are case sensitive."]
}
[@@ocaml.doc ""]

type nonrec get_medical_transcription_job_response = {
  medical_transcription_job : medical_transcription_job option;
      [@ocaml.doc
        "Provides detailed information about the specified medical transcription job, including \
         job status and, if applicable, failure reason."]
}
[@@ocaml.doc ""]

type nonrec get_medical_transcription_job_request = {
  medical_transcription_job_name : transcription_job_name;
      [@ocaml.doc
        "The name of the medical transcription job you want information about. Job names are case \
         sensitive."]
}
[@@ocaml.doc ""]

type nonrec get_medical_scribe_job_response = {
  medical_scribe_job : medical_scribe_job option;
      [@ocaml.doc
        "Provides detailed information about the specified Medical Scribe job, including job \
         status and, if applicable, failure reason"]
}
[@@ocaml.doc ""]

type nonrec get_medical_scribe_job_request = {
  medical_scribe_job_name : transcription_job_name;
      [@ocaml.doc
        "The name of the Medical Scribe job you want information about. Job names are case \
         sensitive."]
}
[@@ocaml.doc ""]

type nonrec get_call_analytics_job_response = {
  call_analytics_job : call_analytics_job option;
      [@ocaml.doc
        "Provides detailed information about the specified Call Analytics job, including job \
         status and, if applicable, failure reason."]
}
[@@ocaml.doc ""]

type nonrec get_call_analytics_job_request = {
  call_analytics_job_name : call_analytics_job_name;
      [@ocaml.doc
        "The name of the Call Analytics job you want information about. Job names are case \
         sensitive."]
}
[@@ocaml.doc ""]

type nonrec get_call_analytics_category_response = {
  category_properties : category_properties option;
      [@ocaml.doc
        "Provides you with the properties of the Call Analytics category you specified in your \
         [GetCallAnalyticsCategory] request."]
}
[@@ocaml.doc ""]

type nonrec get_call_analytics_category_request = {
  category_name : category_name;
      [@ocaml.doc
        "The name of the Call Analytics category you want information about. Category names are \
         case sensitive."]
}
[@@ocaml.doc ""]

type nonrec describe_language_model_response = {
  language_model : language_model option;
      [@ocaml.doc
        "Provides information about the specified custom language model.\n\n\
        \ This parameter also shows if the base language model you used to create your custom \
         language model has been updated. If Amazon Transcribe has updated the base model, you can \
         create a new custom language model using the updated base model.\n\n\
        \ If you tried to create a new custom language model and the request wasn't successful, \
         you can use this [DescribeLanguageModel] to help identify the reason for this failure."]
}
[@@ocaml.doc ""]

type nonrec describe_language_model_request = {
  model_name : model_name;
      [@ocaml.doc
        "The name of the custom language model you want information about. Model names are case \
         sensitive."]
}
[@@ocaml.doc ""]

type nonrec delete_vocabulary_filter_request = {
  vocabulary_filter_name : vocabulary_filter_name;
      [@ocaml.doc
        "The name of the custom vocabulary filter you want to delete. Custom vocabulary filter \
         names are case sensitive."]
}
[@@ocaml.doc ""]

type nonrec delete_vocabulary_request = {
  vocabulary_name : vocabulary_name;
      [@ocaml.doc
        "The name of the custom vocabulary you want to delete. Custom vocabulary names are case \
         sensitive."]
}
[@@ocaml.doc ""]

type nonrec delete_transcription_job_request = {
  transcription_job_name : transcription_job_name;
      [@ocaml.doc
        "The name of the transcription job you want to delete. Job names are case sensitive."]
}
[@@ocaml.doc ""]

type nonrec delete_medical_vocabulary_request = {
  vocabulary_name : vocabulary_name;
      [@ocaml.doc
        "The name of the custom medical vocabulary you want to delete. Custom medical vocabulary \
         names are case sensitive."]
}
[@@ocaml.doc ""]

type nonrec delete_medical_transcription_job_request = {
  medical_transcription_job_name : transcription_job_name;
      [@ocaml.doc
        "The name of the medical transcription job you want to delete. Job names are case \
         sensitive."]
}
[@@ocaml.doc ""]

type nonrec delete_medical_scribe_job_request = {
  medical_scribe_job_name : transcription_job_name;
      [@ocaml.doc
        "The name of the Medical Scribe job you want to delete. Job names are case sensitive."]
}
[@@ocaml.doc ""]

type nonrec delete_language_model_request = {
  model_name : model_name;
      [@ocaml.doc
        "The name of the custom language model you want to delete. Model names are case sensitive."]
}
[@@ocaml.doc ""]

type nonrec delete_call_analytics_job_response = unit [@@ocaml.doc ""]

type nonrec delete_call_analytics_job_request = {
  call_analytics_job_name : call_analytics_job_name;
      [@ocaml.doc
        "The name of the Call Analytics job you want to delete. Job names are case sensitive."]
}
[@@ocaml.doc ""]

type nonrec delete_call_analytics_category_response = unit [@@ocaml.doc ""]

type nonrec delete_call_analytics_category_request = {
  category_name : category_name;
      [@ocaml.doc
        "The name of the Call Analytics category you want to delete. Category names are case \
         sensitive."]
}
[@@ocaml.doc ""]

type nonrec create_vocabulary_filter_response = {
  last_modified_time : date_time option;
      [@ocaml.doc
        "The date and time you created your custom vocabulary filter.\n\n\
        \ Timestamps are in the format [YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC]. For example, \
         [2022-05-04T12:32:58.761000-07:00] represents 12:32 PM UTC-7 on May 4, 2022."]
  language_code : language_code option;
      [@ocaml.doc "The language code you selected for your custom vocabulary filter."]
  vocabulary_filter_name : vocabulary_filter_name option;
      [@ocaml.doc "The name you chose for your custom vocabulary filter."]
}
[@@ocaml.doc ""]

type nonrec create_vocabulary_filter_request = {
  data_access_role_arn : data_access_role_arn option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of an IAM role that has permissions to access the Amazon \
         S3 bucket that contains your input files (in this case, your custom vocabulary filter). \
         If the role that you specify doesn\226\128\153t have the appropriate permissions to \
         access the specified Amazon S3 location, your request fails.\n\n\
        \ IAM role ARNs have the format [arn:partition:iam::account:role/role-name-with-path]. For \
         example: [arn:aws:iam::111122223333:role/Admin].\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html#identifiers-arns \
         }IAM ARNs}."]
  tags : tag_list option;
      [@ocaml.doc
        "Adds one or more custom tags, each in the form of a key:value pair, to a new custom \
         vocabulary filter at the time you create this new vocabulary filter.\n\n\
        \ To learn more about using tags with Amazon Transcribe, refer to {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/tagging.html }Tagging resources}."]
  vocabulary_filter_file_uri : uri option;
      [@ocaml.doc
        "The Amazon S3 location of the text file that contains your custom vocabulary filter \
         terms. The URI must be located in the same Amazon Web Services Region as the resource \
         you're calling.\n\n\
        \ Here's an example URI path: [s3://DOC-EXAMPLE-BUCKET/my-vocab-filter-file.txt] \n\n\
        \ Note that if you include \
         {!type-create_vocabulary_filter_request.vocabulary_filter_file_uri} in your request, you \
         cannot use {!type-create_vocabulary_filter_request.words}; you must choose one or the \
         other."]
  words : words option;
      [@ocaml.doc
        "Use this parameter if you want to create your custom vocabulary filter by including all \
         desired terms, as comma-separated values, within your request. The other option for \
         creating your vocabulary filter is to save your entries in a text file and upload them to \
         an Amazon S3 bucket, then specify the location of your file using the \
         {!type-create_vocabulary_filter_request.vocabulary_filter_file_uri} parameter.\n\n\
        \ Note that if you include {!type-create_vocabulary_filter_request.words} in your request, \
         you cannot use {!type-create_vocabulary_filter_request.vocabulary_filter_file_uri}; you \
         must choose one or the other.\n\n\
        \ Each language has a character set that contains all allowed characters for that specific \
         language. If you use unsupported characters, your custom vocabulary filter request fails. \
         Refer to {{: https://docs.aws.amazon.com/transcribe/latest/dg/charsets.html }Character \
         Sets for Custom Vocabularies} to get the character set for your language."]
  language_code : language_code;
      [@ocaml.doc
        "The language code that represents the language of the entries in your vocabulary filter. \
         Each custom vocabulary filter must contain terms in only one language.\n\n\
        \ A custom vocabulary filter can only be used to transcribe files in the same language as \
         the filter. For example, if you create a custom vocabulary filter using US English \
         ([en-US]), you can only apply this filter to files that contain English audio.\n\n\
        \ For a list of supported languages and their associated language codes, refer to the {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html }Supported \
         languages} table."]
  vocabulary_filter_name : vocabulary_filter_name;
      [@ocaml.doc
        "A unique name, chosen by you, for your new custom vocabulary filter.\n\n\
        \ This name is case sensitive, cannot contain spaces, and must be unique within an Amazon \
         Web Services account. If you try to create a new custom vocabulary filter with the same \
         name as an existing custom vocabulary filter, you get a {!type-conflict_exception} error."]
}
[@@ocaml.doc ""]

type nonrec create_vocabulary_response = {
  failure_reason : failure_reason option;
      [@ocaml.doc
        "If {!type-create_vocabulary_response.vocabulary_state} is [FAILED], \
         {!type-create_vocabulary_response.failure_reason} contains information about why the \
         custom vocabulary request failed. See also: {{: \
         https://docs.aws.amazon.com/transcribe/latest/APIReference/CommonErrors.html }Common \
         Errors}."]
  last_modified_time : date_time option;
      [@ocaml.doc
        "The date and time you created your custom vocabulary.\n\n\
        \ Timestamps are in the format [YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC]. For example, \
         [2022-05-04T12:32:58.761000-07:00] represents 12:32 PM UTC-7 on May 4, 2022."]
  vocabulary_state : vocabulary_state option;
      [@ocaml.doc
        "The processing state of your custom vocabulary. If the state is [READY], you can use the \
         custom vocabulary in a [StartTranscriptionJob] request."]
  language_code : language_code option;
      [@ocaml.doc "The language code you selected for your custom vocabulary."]
  vocabulary_name : vocabulary_name option;
      [@ocaml.doc "The name you chose for your custom vocabulary."]
}
[@@ocaml.doc ""]

type nonrec create_vocabulary_request = {
  data_access_role_arn : data_access_role_arn option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of an IAM role that has permissions to access the Amazon \
         S3 bucket that contains your input files (in this case, your custom vocabulary). If the \
         role that you specify doesn\226\128\153t have the appropriate permissions to access the \
         specified Amazon S3 location, your request fails.\n\n\
        \ IAM role ARNs have the format [arn:partition:iam::account:role/role-name-with-path]. For \
         example: [arn:aws:iam::111122223333:role/Admin].\n\n\
        \ For more information, see {{: \
         https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html#identifiers-arns \
         }IAM ARNs}."]
  tags : tag_list option;
      [@ocaml.doc
        "Adds one or more custom tags, each in the form of a key:value pair, to a new custom \
         vocabulary at the time you create this new custom vocabulary.\n\n\
        \ To learn more about using tags with Amazon Transcribe, refer to {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/tagging.html }Tagging resources}."]
  vocabulary_file_uri : uri option;
      [@ocaml.doc
        "The Amazon S3 location of the text file that contains your custom vocabulary. The URI \
         must be located in the same Amazon Web Services Region as the resource you're calling.\n\n\
        \ Here's an example URI path: [s3://DOC-EXAMPLE-BUCKET/my-vocab-file.txt] \n\n\
        \ Note that if you include {!type-create_vocabulary_request.vocabulary_file_uri} in your \
         request, you cannot use the {!type-create_vocabulary_request.phrases} flag; you must \
         choose one or the other."]
  phrases : phrases option;
      [@ocaml.doc
        "Use this parameter if you want to create your custom vocabulary by including all desired \
         terms, as comma-separated values, within your request. The other option for creating your \
         custom vocabulary is to save your entries in a text file and upload them to an Amazon S3 \
         bucket, then specify the location of your file using the \
         {!type-create_vocabulary_request.vocabulary_file_uri} parameter.\n\n\
        \ Note that if you include {!type-create_vocabulary_request.phrases} in your request, you \
         cannot use {!type-create_vocabulary_request.vocabulary_file_uri}; you must choose one or \
         the other.\n\n\
        \ Each language has a character set that contains all allowed characters for that specific \
         language. If you use unsupported characters, your custom vocabulary filter request fails. \
         Refer to {{: https://docs.aws.amazon.com/transcribe/latest/dg/charsets.html }Character \
         Sets for Custom Vocabularies} to get the character set for your language."]
  language_code : language_code;
      [@ocaml.doc
        "The language code that represents the language of the entries in your custom vocabulary. \
         Each custom vocabulary must contain terms in only one language.\n\n\
        \ A custom vocabulary can only be used to transcribe files in the same language as the \
         custom vocabulary. For example, if you create a custom vocabulary using US English \
         ([en-US]), you can only apply this custom vocabulary to files that contain English \
         audio.\n\n\
        \ For a list of supported languages and their associated language codes, refer to the {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html }Supported \
         languages} table."]
  vocabulary_name : vocabulary_name;
      [@ocaml.doc
        "A unique name, chosen by you, for your new custom vocabulary.\n\n\
        \ This name is case sensitive, cannot contain spaces, and must be unique within an Amazon \
         Web Services account. If you try to create a new custom vocabulary with the same name as \
         an existing custom vocabulary, you get a {!type-conflict_exception} error."]
}
[@@ocaml.doc ""]

type nonrec create_medical_vocabulary_response = {
  failure_reason : failure_reason option;
      [@ocaml.doc
        "If {!type-create_medical_vocabulary_response.vocabulary_state} is [FAILED], \
         {!type-create_medical_vocabulary_response.failure_reason} contains information about why \
         the medical transcription job request failed. See also: {{: \
         https://docs.aws.amazon.com/transcribe/latest/APIReference/CommonErrors.html }Common \
         Errors}."]
  last_modified_time : date_time option;
      [@ocaml.doc
        "The date and time you created your custom medical vocabulary.\n\n\
        \ Timestamps are in the format [YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC]. For example, \
         [2022-05-04T12:32:58.761000-07:00] represents 12:32 PM UTC-7 on May 4, 2022."]
  vocabulary_state : vocabulary_state option;
      [@ocaml.doc
        "The processing state of your custom medical vocabulary. If the state is [READY], you can \
         use the custom vocabulary in a [StartMedicalTranscriptionJob] request."]
  language_code : language_code option;
      [@ocaml.doc
        "The language code you selected for your custom medical vocabulary. US English ([en-US]) \
         is the only language supported with Amazon Transcribe Medical."]
  vocabulary_name : vocabulary_name option;
      [@ocaml.doc "The name you chose for your custom medical vocabulary."]
}
[@@ocaml.doc ""]

type nonrec create_medical_vocabulary_request = {
  tags : tag_list option;
      [@ocaml.doc
        "Adds one or more custom tags, each in the form of a key:value pair, to a new custom \
         medical vocabulary at the time you create this new custom vocabulary.\n\n\
        \ To learn more about using tags with Amazon Transcribe, refer to {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/tagging.html }Tagging resources}."]
  vocabulary_file_uri : uri;
      [@ocaml.doc
        "The Amazon S3 location (URI) of the text file that contains your custom medical \
         vocabulary. The URI must be in the same Amazon Web Services Region as the resource you're \
         calling.\n\n\
        \ Here's an example URI path: [s3://DOC-EXAMPLE-BUCKET/my-vocab-file.txt]"]
  language_code : language_code;
      [@ocaml.doc
        "The language code that represents the language of the entries in your custom vocabulary. \
         US English ([en-US]) is the only language supported with Amazon Transcribe Medical."]
  vocabulary_name : vocabulary_name;
      [@ocaml.doc
        "A unique name, chosen by you, for your new custom medical vocabulary.\n\n\
        \ This name is case sensitive, cannot contain spaces, and must be unique within an Amazon \
         Web Services account. If you try to create a new custom medical vocabulary with the same \
         name as an existing custom medical vocabulary, you get a {!type-conflict_exception} \
         error."]
}
[@@ocaml.doc ""]

type nonrec create_language_model_response = {
  model_status : model_status option;
      [@ocaml.doc
        "The status of your custom language model. When the status displays as [COMPLETED], your \
         model is ready to use."]
  input_data_config : input_data_config option;
      [@ocaml.doc
        "Lists your data access role ARN (Amazon Resource Name) and the Amazon S3 locations you \
         provided for your training ([S3Uri]) and tuning ([TuningDataS3Uri]) data."]
  model_name : model_name option; [@ocaml.doc "The name of your custom language model."]
  base_model_name : base_model_name option;
      [@ocaml.doc
        "The Amazon Transcribe standard language model, or base model, you specified when creating \
         your custom language model."]
  language_code : clm_language_code option;
      [@ocaml.doc "The language code you selected for your custom language model."]
}
[@@ocaml.doc ""]

type nonrec create_language_model_request = {
  tags : tag_list option;
      [@ocaml.doc
        "Adds one or more custom tags, each in the form of a key:value pair, to a new custom \
         language model at the time you create this new model.\n\n\
        \ To learn more about using tags with Amazon Transcribe, refer to {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/tagging.html }Tagging resources}."]
  input_data_config : input_data_config;
      [@ocaml.doc
        "Contains the Amazon S3 location of the training data you want to use to create a new \
         custom language model, and permissions to access this location.\n\n\
        \ When using {!type-create_language_model_request.input_data_config}, you must include \
         these sub-parameters: [S3Uri], which is the Amazon S3 location of your training data, and \
         {!type-data_access_role_arn}, which is the Amazon Resource Name (ARN) of the role that \
         has permission to access your specified Amazon S3 location. You can optionally include \
         [TuningDataS3Uri], which is the Amazon S3 location of your tuning data. If you specify \
         different Amazon S3 locations for training and tuning data, the ARN you use must have \
         permissions to access both locations."]
  model_name : model_name;
      [@ocaml.doc
        "A unique name, chosen by you, for your custom language model.\n\n\
        \ This name is case sensitive, cannot contain spaces, and must be unique within an Amazon \
         Web Services account. If you try to create a new custom language model with the same name \
         as an existing custom language model, you get a {!type-conflict_exception} error."]
  base_model_name : base_model_name;
      [@ocaml.doc
        "The Amazon Transcribe standard language model, or base model, used to create your custom \
         language model. Amazon Transcribe offers two options for base models: Wideband and \
         Narrowband.\n\n\
        \ If the audio you want to transcribe has a sample rate of 16,000 Hz or greater, choose \
         [WideBand]. To transcribe audio with a sample rate less than 16,000 Hz, choose \
         [NarrowBand]."]
  language_code : clm_language_code;
      [@ocaml.doc
        "The language code that represents the language of your model. Each custom language model \
         must contain terms in only one language, and the language you select for your custom \
         language model must match the language of your training and tuning data.\n\n\
        \ For a list of supported languages and their associated language codes, refer to the {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html }Supported \
         languages} table. Note that US English ([en-US]) is the only language supported with \
         Amazon Transcribe Medical.\n\n\
        \ A custom language model can only be used to transcribe files in the same language as the \
         model. For example, if you create a custom language model using US English ([en-US]), you \
         can only apply this model to files that contain English audio."]
}
[@@ocaml.doc ""]

type nonrec create_call_analytics_category_response = {
  category_properties : category_properties option;
      [@ocaml.doc
        "Provides you with the properties of your new category, including its associated rules."]
}
[@@ocaml.doc ""]

type nonrec create_call_analytics_category_request = {
  input_type : input_type option;
      [@ocaml.doc
        "Choose whether you want to create a real-time or a post-call category for your Call \
         Analytics transcription.\n\n\
        \ Specifying [POST_CALL] assigns your category to post-call transcriptions; categories \
         with this input type cannot be applied to streaming (real-time) transcriptions.\n\n\
        \ Specifying [REAL_TIME] assigns your category to streaming transcriptions; categories \
         with this input type cannot be applied to post-call transcriptions.\n\n\
        \ If you do not include {!type-create_call_analytics_category_request.input_type}, your \
         category is created as a post-call category by default."]
  tags : tag_list option;
      [@ocaml.doc
        "Adds one or more custom tags, each in the form of a key:value pair, to a new call \
         analytics category at the time you start this new job.\n\n\
        \ To learn more about using tags with Amazon Transcribe, refer to {{: \
         https://docs.aws.amazon.com/transcribe/latest/dg/tagging.html }Tagging resources}."]
  rules : rule_list;
      [@ocaml.doc
        "Rules define a Call Analytics category. When creating a new category, you must create \
         between 1 and 20 rules for that category. For each rule, you specify a filter you want \
         applied to the attributes of a call. For example, you can choose a sentiment filter that \
         detects if a customer's sentiment was positive during the last 30 seconds of the call."]
  category_name : category_name;
      [@ocaml.doc
        "A unique name, chosen by you, for your Call Analytics category. It's helpful to use a \
         detailed naming system that will make sense to you in the future. For example, it's \
         better to use [sentiment-positive-last30seconds] for a category over a generic name like \
         [test-category].\n\n\
        \ Category names are case sensitive."]
}
[@@ocaml.doc ""]
