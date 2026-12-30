type nonrec float_label = float [@@ocaml.doc ""]

type nonrec vip_ur_l = string [@@ocaml.doc ""]

type nonrec verbose = bool [@@ocaml.doc ""]

type nonrec variable_value = string [@@ocaml.doc ""]

type nonrec variable_name = string [@@ocaml.doc ""]

type nonrec entity_id = string [@@ocaml.doc ""]

type nonrec update_ml_model_output = {
  ml_model_id : entity_id option;
      [@ocaml.doc
        "The ID assigned to the {!type-ml_model} during creation. This value should be identical \
         to the value of the [MLModelID] in the request."]
}
[@@ocaml.doc
  "Represents the output of an [UpdateMLModel] operation.\n\n\
  \ You can see the updated content by using the [GetMLModel] operation."]

type nonrec entity_name = string [@@ocaml.doc ""]

type nonrec score_threshold = float [@@ocaml.doc ""]

type nonrec update_ml_model_input = {
  score_threshold : score_threshold option;
      [@ocaml.doc
        "The {!type-update_ml_model_input.score_threshold} used in binary classification \
         {!type-ml_model} that marks the boundary between a positive prediction and a negative \
         prediction.\n\n\
        \ Output values greater than or equal to the {!type-update_ml_model_input.score_threshold} \
         receive a positive result from the {!type-ml_model}, such as [true]. Output values less \
         than the {!type-update_ml_model_input.score_threshold} receive a negative response from \
         the {!type-ml_model}, such as [false]."]
  ml_model_name : entity_name option;
      [@ocaml.doc "A user-supplied name or description of the {!type-ml_model}."]
  ml_model_id : entity_id; [@ocaml.doc "The ID assigned to the {!type-ml_model} during creation."]
}
[@@ocaml.doc ""]

type nonrec error_message = string [@@ocaml.doc ""]

type nonrec error_code = int [@@ocaml.doc ""]

type nonrec resource_not_found_exception = {
  code : error_code option; [@ocaml.doc ""]
  message : error_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "A specified resource cannot be located."]

type nonrec invalid_input_exception = {
  code : error_code option; [@ocaml.doc ""]
  message : error_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "An error on the client occurred. Typically, the cause is an invalid input value."]

type nonrec internal_server_exception = {
  code : error_code option; [@ocaml.doc ""]
  message : error_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "An error on the server occurred when trying to process a request."]

type nonrec update_evaluation_output = {
  evaluation_id : entity_id option;
      [@ocaml.doc
        "The ID assigned to the {!type-evaluation} during creation. This value should be identical \
         to the value of the {!type-evaluation} in the request."]
}
[@@ocaml.doc
  "Represents the output of an [UpdateEvaluation] operation.\n\n\
  \ You can see the updated content by using the [GetEvaluation] operation."]

type nonrec update_evaluation_input = {
  evaluation_name : entity_name;
      [@ocaml.doc
        "A new user-supplied name or description of the {!type-evaluation} that will replace the \
         current content."]
  evaluation_id : entity_id;
      [@ocaml.doc "The ID assigned to the {!type-evaluation} during creation."]
}
[@@ocaml.doc ""]

type nonrec update_data_source_output = {
  data_source_id : entity_id option;
      [@ocaml.doc
        "The ID assigned to the {!type-data_source} during creation. This value should be \
         identical to the value of the [DataSourceID] in the request."]
}
[@@ocaml.doc
  "Represents the output of an [UpdateDataSource] operation.\n\n\
  \ You can see the updated content by using the [GetBatchPrediction] operation."]

type nonrec update_data_source_input = {
  data_source_name : entity_name;
      [@ocaml.doc
        "A new user-supplied name or description of the {!type-data_source} that will replace the \
         current description."]
  data_source_id : entity_id;
      [@ocaml.doc "The ID assigned to the {!type-data_source} during creation."]
}
[@@ocaml.doc ""]

type nonrec update_batch_prediction_output = {
  batch_prediction_id : entity_id option;
      [@ocaml.doc
        "The ID assigned to the {!type-batch_prediction} during creation. This value should be \
         identical to the value of the {!type-update_batch_prediction_output.batch_prediction_id} \
         in the request."]
}
[@@ocaml.doc
  "Represents the output of an [UpdateBatchPrediction] operation.\n\n\
  \ You can see the updated content by using the [GetBatchPrediction] operation."]

type nonrec update_batch_prediction_input = {
  batch_prediction_name : entity_name;
      [@ocaml.doc "A new user-supplied name or description of the {!type-batch_prediction}."]
  batch_prediction_id : entity_id;
      [@ocaml.doc "The ID assigned to the {!type-batch_prediction} during creation."]
}
[@@ocaml.doc ""]

type nonrec string_type = string [@@ocaml.doc ""]

type nonrec training_parameters = (string_type * string_type) list [@@ocaml.doc ""]

type nonrec taggable_resource_type =
  | ML_MODEL [@ocaml.doc ""]
  | EVALUATION [@ocaml.doc ""]
  | DATASOURCE [@ocaml.doc ""]
  | BATCH_PREDICTION [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec tag_value = string [@@ocaml.doc ""]

type nonrec tag_key = string [@@ocaml.doc ""]

type nonrec tag = {
  value : tag_value option;
      [@ocaml.doc
        "An optional string, typically used to describe or define the tag. Valid characters \
         include Unicode letters, digits, white space, _, ., /, =, +, -, %, and \\@."]
  key : tag_key option;
      [@ocaml.doc
        "A unique identifier for the tag. Valid characters include Unicode letters, digits, white \
         space, _, ., /, =, +, -, %, and \\@."]
}
[@@ocaml.doc "A custom key-value pair associated with an ML object, such as an ML model."]

type nonrec tag_list = tag list [@@ocaml.doc ""]

type nonrec tag_limit_exceeded_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc ""]

type nonrec tag_key_list = tag_key list [@@ocaml.doc ""]

type nonrec sort_order = DSC [@ocaml.doc ""] | ASC [@ocaml.doc ""]
[@@ocaml.doc
  "The sort order specified in a listing condition. Possible values include the following:\n\n\
  \ \n\
   {ul {- [asc] - Present the information in ascending order (from A-Z).} {- [dsc] - Present the \
   information in descending order (from Z-A).}}"]

type nonrec score_value = float [@@ocaml.doc ""]

type nonrec label = string [@@ocaml.doc ""]

type nonrec score_value_per_label_map = (label * score_value) list
[@@ocaml.doc "Provides the raw classification score corresponding to each label."]

type nonrec s3_url = string [@@ocaml.doc ""]

type nonrec data_rearrangement = string [@@ocaml.doc ""]

type nonrec data_schema = string [@@ocaml.doc ""]

type nonrec s3_data_spec = {
  data_schema_location_s3 : s3_url option;
      [@ocaml.doc
        "Describes the schema location in Amazon S3. You must provide either the \
         {!type-s3_data_spec.data_schema} or the {!type-s3_data_spec.data_schema_location_s3}."]
  data_schema : data_schema option;
      [@ocaml.doc
        "A JSON string that represents the schema for an Amazon S3 {!type-data_source}. The \
         {!type-s3_data_spec.data_schema} defines the structure of the observation data in the \
         data file(s) referenced in the {!type-data_source}.\n\n\
        \ You must provide either the {!type-s3_data_spec.data_schema} or the \
         {!type-s3_data_spec.data_schema_location_s3}.\n\n\
        \ Define your {!type-s3_data_spec.data_schema} as a series of key-value pairs. \
         [attributes] and [excludedVariableNames] have an array of key-value pairs for their \
         value. Use the following format to define your {!type-s3_data_spec.data_schema}.\n\n\
        \ \\{ \"version\": \"1.0\",\n\n\
        \ \"recordAnnotationFieldName\": \"F1\",\n\n\
        \ \"recordWeightFieldName\": \"F2\",\n\n\
        \ \"targetFieldName\": \"F3\",\n\n\
        \ \"dataFormat\": \"CSV\",\n\n\
        \ \"dataFileContainsHeader\": true,\n\n\
        \ \"attributes\": \\[\n\n\
        \ \\{ \"fieldName\": \"F1\", \"fieldType\": \"TEXT\" \\}, \\{ \"fieldName\": \"F2\", \
         \"fieldType\": \"NUMERIC\" \\}, \\{ \"fieldName\": \"F3\", \"fieldType\": \"CATEGORICAL\" \
         \\}, \\{ \"fieldName\": \"F4\", \"fieldType\": \"NUMERIC\" \\}, \\{ \"fieldName\": \
         \"F5\", \"fieldType\": \"CATEGORICAL\" \\}, \\{ \"fieldName\": \"F6\", \"fieldType\": \
         \"TEXT\" \\}, \\{ \"fieldName\": \"F7\", \"fieldType\": \"WEIGHTED_INT_SEQUENCE\" \\}, \
         \\{ \"fieldName\": \"F8\", \"fieldType\": \"WEIGHTED_STRING_SEQUENCE\" \\} \\],\n\n\
        \ \"excludedVariableNames\": \\[ \"F6\" \\] \\}"]
  data_rearrangement : data_rearrangement option;
      [@ocaml.doc
        "A JSON string that represents the splitting and rearrangement processing to be applied to \
         a {!type-data_source}. If the {!type-s3_data_spec.data_rearrangement} parameter is not \
         provided, all of the input data is used to create the [Datasource].\n\n\
        \ There are multiple parameters that control what data is used to create a datasource:\n\n\
        \ \n\
         {ul {- {b  [percentBegin] } \n\n\
        \ Use [percentBegin] to indicate the beginning of the range of the data used to create the \
         Datasource. If you do not include [percentBegin] and [percentEnd], Amazon ML includes all \
         of the data when creating the datasource.} {- {b  [percentEnd] } \n\n\
        \ Use [percentEnd] to indicate the end of the range of the data used to create the \
         Datasource. If you do not include [percentBegin] and [percentEnd], Amazon ML includes all \
         of the data when creating the datasource.} {- {b  [complement] } \n\n\
        \ The [complement] parameter instructs Amazon ML to use the data that is not included in \
         the range of [percentBegin] to [percentEnd] to create a datasource. The [complement] \
         parameter is useful if you need to create complementary datasources for training and \
         evaluation. To create a complementary datasource, use the same values for [percentBegin] \
         and [percentEnd], along with the [complement] parameter.\n\n\
        \ For example, the following two datasources do not share any data, and can be used to \
         train and evaluate a model. The first datasource has 25 percent of the data, and the \
         second one has 75 percent of the data.\n\n\
        \ Datasource for evaluation: [{\"splitting\":{\"percentBegin\":0, \"percentEnd\":25}}] \n\n\
        \ Datasource for training: [{\"splitting\":{\"percentBegin\":0, \"percentEnd\":25, \
         \"complement\":\"true\"}}]} {- {b  [strategy] } \n\n\
        \ To change how Amazon ML splits the data for a datasource, use the [strategy] parameter.\n\n\
        \ The default value for the [strategy] parameter is [sequential], meaning that Amazon ML \
         takes all of the data records between the [percentBegin] and [percentEnd] parameters for \
         the datasource, in the order that the records appear in the input data.\n\n\
        \ The following two {!type-s3_data_spec.data_rearrangement} lines are examples of \
         sequentially ordered training and evaluation datasources:\n\n\
        \ Datasource for evaluation: [{\"splitting\":{\"percentBegin\":70, \"percentEnd\":100, \
         \"strategy\":\"sequential\"}}] \n\n\
        \ Datasource for training: [{\"splitting\":{\"percentBegin\":70, \"percentEnd\":100, \
         \"strategy\":\"sequential\", \"complement\":\"true\"}}] \n\n\
        \ To randomly split the input data into the proportions indicated by the percentBegin and \
         percentEnd parameters, set the [strategy] parameter to [random] and provide a string that \
         is used as the seed value for the random data splitting (for example, you can use the S3 \
         path to your data as the random seed string). If you choose the random split strategy, \
         Amazon ML assigns each row of data a pseudo-random number between 0 and 100, and then \
         selects the rows that have an assigned number between [percentBegin] and [percentEnd]. \
         Pseudo-random numbers are assigned using both the input seed string value and the byte \
         offset as a seed, so changing the data results in a different split. Any existing \
         ordering is preserved. The random splitting strategy ensures that variables in the \
         training and evaluation data are distributed similarly. It is useful in the cases where \
         the input data may have an implicit sort order, which would otherwise result in training \
         and evaluation datasources containing non-similar data records.\n\n\
        \ The following two {!type-s3_data_spec.data_rearrangement} lines are examples of \
         non-sequentially ordered training and evaluation datasources:\n\n\
        \ Datasource for evaluation: [{\"splitting\":{\"percentBegin\":70, \"percentEnd\":100, \
         \"strategy\":\"random\", \"randomSeed\"=\"s3://my_s3_path/bucket/file.csv\"}}] \n\n\
        \ Datasource for training: [{\"splitting\":{\"percentBegin\":70, \"percentEnd\":100, \
         \"strategy\":\"random\", \"randomSeed\"=\"s3://my_s3_path/bucket/file.csv\", \
         \"complement\":\"true\"}}]}}"]
  data_location_s3 : s3_url;
      [@ocaml.doc
        "The location of the data file(s) used by a {!type-data_source}. The URI specifies a data \
         file or an Amazon Simple Storage Service (Amazon S3) directory or bucket containing data \
         files."]
}
[@@ocaml.doc "Describes the data specification of a {!type-data_source}."]

type nonrec role_ar_n = string [@@ocaml.doc ""]

type nonrec redshift_select_sql_query = string [@@ocaml.doc ""]

type nonrec redshift_database_name = string [@@ocaml.doc ""]

type nonrec redshift_cluster_identifier = string [@@ocaml.doc ""]

type nonrec redshift_database = {
  cluster_identifier : redshift_cluster_identifier; [@ocaml.doc ""]
  database_name : redshift_database_name; [@ocaml.doc ""]
}
[@@ocaml.doc "Describes the database details required to connect to an Amazon Redshift database."]

type nonrec redshift_database_username = string [@@ocaml.doc ""]

type nonrec redshift_metadata = {
  select_sql_query : redshift_select_sql_query option;
      [@ocaml.doc
        "The SQL query that is specified during [CreateDataSourceFromRedshift]. Returns only if \
         {!type-verbose} is true in GetDataSourceInput."]
  database_user_name : redshift_database_username option; [@ocaml.doc ""]
  redshift_database : redshift_database option; [@ocaml.doc ""]
}
[@@ocaml.doc "Describes the {!type-data_source} details specific to Amazon Redshift."]

type nonrec redshift_database_password = string [@@ocaml.doc ""]

type nonrec redshift_database_credentials = {
  password : redshift_database_password; [@ocaml.doc ""]
  username : redshift_database_username; [@ocaml.doc ""]
}
[@@ocaml.doc
  "Describes the database credentials for connecting to a database on an Amazon Redshift cluster."]

type nonrec redshift_data_spec = {
  data_schema_uri : s3_url option;
      [@ocaml.doc "Describes the schema location for an Amazon Redshift {!type-data_source}."]
  data_schema : data_schema option;
      [@ocaml.doc
        "A JSON string that represents the schema for an Amazon Redshift {!type-data_source}. The \
         {!type-redshift_data_spec.data_schema} defines the structure of the observation data in \
         the data file(s) referenced in the {!type-data_source}.\n\n\
        \ A {!type-redshift_data_spec.data_schema} is not required if you specify a \
         {!type-redshift_data_spec.data_schema_uri}.\n\n\
        \ Define your {!type-redshift_data_spec.data_schema} as a series of key-value pairs. \
         [attributes] and [excludedVariableNames] have an array of key-value pairs for their \
         value. Use the following format to define your {!type-redshift_data_spec.data_schema}.\n\n\
        \ \\{ \"version\": \"1.0\",\n\n\
        \ \"recordAnnotationFieldName\": \"F1\",\n\n\
        \ \"recordWeightFieldName\": \"F2\",\n\n\
        \ \"targetFieldName\": \"F3\",\n\n\
        \ \"dataFormat\": \"CSV\",\n\n\
        \ \"dataFileContainsHeader\": true,\n\n\
        \ \"attributes\": \\[\n\n\
        \ \\{ \"fieldName\": \"F1\", \"fieldType\": \"TEXT\" \\}, \\{ \"fieldName\": \"F2\", \
         \"fieldType\": \"NUMERIC\" \\}, \\{ \"fieldName\": \"F3\", \"fieldType\": \"CATEGORICAL\" \
         \\}, \\{ \"fieldName\": \"F4\", \"fieldType\": \"NUMERIC\" \\}, \\{ \"fieldName\": \
         \"F5\", \"fieldType\": \"CATEGORICAL\" \\}, \\{ \"fieldName\": \"F6\", \"fieldType\": \
         \"TEXT\" \\}, \\{ \"fieldName\": \"F7\", \"fieldType\": \"WEIGHTED_INT_SEQUENCE\" \\}, \
         \\{ \"fieldName\": \"F8\", \"fieldType\": \"WEIGHTED_STRING_SEQUENCE\" \\} \\],\n\n\
        \ \"excludedVariableNames\": \\[ \"F6\" \\] \\}"]
  data_rearrangement : data_rearrangement option;
      [@ocaml.doc
        "A JSON string that represents the splitting and rearrangement processing to be applied to \
         a {!type-data_source}. If the {!type-redshift_data_spec.data_rearrangement} parameter is \
         not provided, all of the input data is used to create the [Datasource].\n\n\
        \ There are multiple parameters that control what data is used to create a datasource:\n\n\
        \ \n\
         {ul {- {b  [percentBegin] } \n\n\
        \ Use [percentBegin] to indicate the beginning of the range of the data used to create the \
         Datasource. If you do not include [percentBegin] and [percentEnd], Amazon ML includes all \
         of the data when creating the datasource.} {- {b  [percentEnd] } \n\n\
        \ Use [percentEnd] to indicate the end of the range of the data used to create the \
         Datasource. If you do not include [percentBegin] and [percentEnd], Amazon ML includes all \
         of the data when creating the datasource.} {- {b  [complement] } \n\n\
        \ The [complement] parameter instructs Amazon ML to use the data that is not included in \
         the range of [percentBegin] to [percentEnd] to create a datasource. The [complement] \
         parameter is useful if you need to create complementary datasources for training and \
         evaluation. To create a complementary datasource, use the same values for [percentBegin] \
         and [percentEnd], along with the [complement] parameter.\n\n\
        \ For example, the following two datasources do not share any data, and can be used to \
         train and evaluate a model. The first datasource has 25 percent of the data, and the \
         second one has 75 percent of the data.\n\n\
        \ Datasource for evaluation: [{\"splitting\":{\"percentBegin\":0, \"percentEnd\":25}}] \n\n\
        \ Datasource for training: [{\"splitting\":{\"percentBegin\":0, \"percentEnd\":25, \
         \"complement\":\"true\"}}]} {- {b  [strategy] } \n\n\
        \ To change how Amazon ML splits the data for a datasource, use the [strategy] parameter.\n\n\
        \ The default value for the [strategy] parameter is [sequential], meaning that Amazon ML \
         takes all of the data records between the [percentBegin] and [percentEnd] parameters for \
         the datasource, in the order that the records appear in the input data.\n\n\
        \ The following two {!type-redshift_data_spec.data_rearrangement} lines are examples of \
         sequentially ordered training and evaluation datasources:\n\n\
        \ Datasource for evaluation: [{\"splitting\":{\"percentBegin\":70, \"percentEnd\":100, \
         \"strategy\":\"sequential\"}}] \n\n\
        \ Datasource for training: [{\"splitting\":{\"percentBegin\":70, \"percentEnd\":100, \
         \"strategy\":\"sequential\", \"complement\":\"true\"}}] \n\n\
        \ To randomly split the input data into the proportions indicated by the percentBegin and \
         percentEnd parameters, set the [strategy] parameter to [random] and provide a string that \
         is used as the seed value for the random data splitting (for example, you can use the S3 \
         path to your data as the random seed string). If you choose the random split strategy, \
         Amazon ML assigns each row of data a pseudo-random number between 0 and 100, and then \
         selects the rows that have an assigned number between [percentBegin] and [percentEnd]. \
         Pseudo-random numbers are assigned using both the input seed string value and the byte \
         offset as a seed, so changing the data results in a different split. Any existing \
         ordering is preserved. The random splitting strategy ensures that variables in the \
         training and evaluation data are distributed similarly. It is useful in the cases where \
         the input data may have an implicit sort order, which would otherwise result in training \
         and evaluation datasources containing non-similar data records.\n\n\
        \ The following two {!type-redshift_data_spec.data_rearrangement} lines are examples of \
         non-sequentially ordered training and evaluation datasources:\n\n\
        \ Datasource for evaluation: [{\"splitting\":{\"percentBegin\":70, \"percentEnd\":100, \
         \"strategy\":\"random\", \"randomSeed\"=\"s3://my_s3_path/bucket/file.csv\"}}] \n\n\
        \ Datasource for training: [{\"splitting\":{\"percentBegin\":70, \"percentEnd\":100, \
         \"strategy\":\"random\", \"randomSeed\"=\"s3://my_s3_path/bucket/file.csv\", \
         \"complement\":\"true\"}}]}}"]
  s3_staging_location : s3_url;
      [@ocaml.doc
        "Describes an Amazon S3 location to store the result set of the \
         {!type-redshift_data_spec.select_sql_query} query."]
  database_credentials : redshift_database_credentials;
      [@ocaml.doc
        "Describes AWS Identity and Access Management (IAM) credentials that are used connect to \
         the Amazon Redshift database."]
  select_sql_query : redshift_select_sql_query;
      [@ocaml.doc
        "Describes the SQL Query to execute on an Amazon Redshift database for an Amazon Redshift \
         {!type-data_source}."]
  database_information : redshift_database;
      [@ocaml.doc
        "Describes the [DatabaseName] and [ClusterIdentifier] for an Amazon Redshift \
         {!type-data_source}."]
}
[@@ocaml.doc "Describes the data specification of an Amazon Redshift {!type-data_source}."]

type nonrec record = (variable_name * variable_value) list
[@@ocaml.doc "A map of variable name-value pairs that represent an observation."]

type nonrec recipe = string [@@ocaml.doc ""]

type nonrec realtime_endpoint_status =
  | FAILED [@ocaml.doc ""]
  | UPDATING [@ocaml.doc ""]
  | READY [@ocaml.doc ""]
  | NONE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec integer_type = int [@@ocaml.doc ""]

type nonrec epoch_time = Smaws_Lib.CoreTypes.Timestamp.t [@@ocaml.doc ""]

type nonrec realtime_endpoint_info = {
  endpoint_status : realtime_endpoint_status option;
      [@ocaml.doc
        "The current status of the real-time endpoint for the {!type-ml_model}. This element can \
         have one of the following values: \n\n\
        \ \n\
         {ul {- [NONE] - Endpoint does not exist or was previously deleted.} {- [READY] - Endpoint \
         is ready to be used for real-time predictions.} {- [UPDATING] - Updating/creating the \
         endpoint.}}"]
  endpoint_url : vip_ur_l option;
      [@ocaml.doc
        "The URI that specifies where to send real-time prediction requests for the \
         {!type-ml_model}.\n\n\
        \  {b Note:} The application must wait until the real-time endpoint is ready before using \
         this URI."]
  created_at : epoch_time option;
      [@ocaml.doc
        "The time that the request to create the real-time endpoint for the {!type-ml_model} was \
         received. The time is expressed in epoch time."]
  peak_requests_per_second : integer_type option;
      [@ocaml.doc
        "The maximum processing rate for the real-time endpoint for {!type-ml_model}, measured in \
         incoming requests per second."]
}
[@@ocaml.doc "Describes the real-time endpoint information for an {!type-ml_model}."]

type nonrec rds_select_sql_query = string [@@ocaml.doc ""]

type nonrec rds_instance_identifier = string [@@ocaml.doc ""]

type nonrec rds_database_name = string [@@ocaml.doc ""]

type nonrec rds_database = {
  database_name : rds_database_name; [@ocaml.doc ""]
  instance_identifier : rds_instance_identifier; [@ocaml.doc "The ID of an RDS DB instance."]
}
[@@ocaml.doc "The database details of an Amazon RDS database."]

type nonrec rds_database_username = string [@@ocaml.doc ""]

type nonrec edp_resource_role = string [@@ocaml.doc ""]

type nonrec edp_service_role = string [@@ocaml.doc ""]

type nonrec edp_pipeline_id = string [@@ocaml.doc ""]

type nonrec rds_metadata = {
  data_pipeline_id : edp_pipeline_id option;
      [@ocaml.doc
        "The ID of the Data Pipeline instance that is used to carry to copy data from Amazon RDS \
         to Amazon S3. You can use the ID to find details about the instance in the Data Pipeline \
         console."]
  service_role : edp_service_role option;
      [@ocaml.doc
        "The role (DataPipelineDefaultRole) assumed by the Data Pipeline service to monitor the \
         progress of the copy task from Amazon RDS to Amazon S3. For more information, see {{: \
         https://docs.aws.amazon.com/datapipeline/latest/DeveloperGuide/dp-iam-roles.html }Role \
         templates} for data pipelines."]
  resource_role : edp_resource_role option;
      [@ocaml.doc
        "The role (DataPipelineDefaultResourceRole) assumed by an Amazon EC2 instance to carry out \
         the copy task from Amazon RDS to Amazon S3. For more information, see {{: \
         https://docs.aws.amazon.com/datapipeline/latest/DeveloperGuide/dp-iam-roles.html }Role \
         templates} for data pipelines."]
  select_sql_query : rds_select_sql_query option;
      [@ocaml.doc
        "The SQL query that is supplied during [CreateDataSourceFromRDS]. Returns only if \
         {!type-verbose} is true in {!type-get_data_source_input}."]
  database_user_name : rds_database_username option; [@ocaml.doc ""]
  database : rds_database option;
      [@ocaml.doc "The database details required to connect to an Amazon RDS."]
}
[@@ocaml.doc "The datasource details that are specific to Amazon RDS."]

type nonrec rds_database_password = string [@@ocaml.doc ""]

type nonrec rds_database_credentials = {
  password : rds_database_password; [@ocaml.doc ""]
  username : rds_database_username; [@ocaml.doc ""]
}
[@@ocaml.doc "The database credentials to connect to a database on an RDS DB instance."]

type nonrec edp_subnet_id = string [@@ocaml.doc ""]

type nonrec edp_security_group_id = string [@@ocaml.doc ""]

type nonrec edp_security_group_ids = edp_security_group_id list [@@ocaml.doc ""]

type nonrec rds_data_spec = {
  security_group_ids : edp_security_group_ids;
      [@ocaml.doc
        "The security group IDs to be used to access a VPC-based RDS DB instance. Ensure that \
         there are appropriate ingress rules set up to allow access to the RDS DB instance. This \
         attribute is used by Data Pipeline to carry out the copy operation from Amazon RDS to an \
         Amazon S3 task."]
  subnet_id : edp_subnet_id;
      [@ocaml.doc
        "The subnet ID to be used to access a VPC-based RDS DB instance. This attribute is used by \
         Data Pipeline to carry out the copy task from Amazon RDS to Amazon S3."]
  service_role : edp_service_role;
      [@ocaml.doc
        "The role (DataPipelineDefaultRole) assumed by AWS Data Pipeline service to monitor the \
         progress of the copy task from Amazon RDS to Amazon S3. For more information, see {{: \
         https://docs.aws.amazon.com/datapipeline/latest/DeveloperGuide/dp-iam-roles.html }Role \
         templates} for data pipelines."]
  resource_role : edp_resource_role;
      [@ocaml.doc
        "The role (DataPipelineDefaultResourceRole) assumed by an Amazon Elastic Compute Cloud \
         (Amazon EC2) instance to carry out the copy operation from Amazon RDS to an Amazon S3 \
         task. For more information, see {{: \
         https://docs.aws.amazon.com/datapipeline/latest/DeveloperGuide/dp-iam-roles.html }Role \
         templates} for data pipelines."]
  data_schema_uri : s3_url option;
      [@ocaml.doc "The Amazon S3 location of the {!type-rds_data_spec.data_schema}."]
  data_schema : data_schema option;
      [@ocaml.doc
        "A JSON string that represents the schema for an Amazon RDS {!type-data_source}. The \
         {!type-rds_data_spec.data_schema} defines the structure of the observation data in the \
         data file(s) referenced in the {!type-data_source}.\n\n\
        \ A {!type-rds_data_spec.data_schema} is not required if you specify a \
         {!type-rds_data_spec.data_schema_uri} \n\n\
        \ Define your {!type-rds_data_spec.data_schema} as a series of key-value pairs. \
         [attributes] and [excludedVariableNames] have an array of key-value pairs for their \
         value. Use the following format to define your {!type-rds_data_spec.data_schema}.\n\n\
        \ \\{ \"version\": \"1.0\",\n\n\
        \ \"recordAnnotationFieldName\": \"F1\",\n\n\
        \ \"recordWeightFieldName\": \"F2\",\n\n\
        \ \"targetFieldName\": \"F3\",\n\n\
        \ \"dataFormat\": \"CSV\",\n\n\
        \ \"dataFileContainsHeader\": true,\n\n\
        \ \"attributes\": \\[\n\n\
        \ \\{ \"fieldName\": \"F1\", \"fieldType\": \"TEXT\" \\}, \\{ \"fieldName\": \"F2\", \
         \"fieldType\": \"NUMERIC\" \\}, \\{ \"fieldName\": \"F3\", \"fieldType\": \"CATEGORICAL\" \
         \\}, \\{ \"fieldName\": \"F4\", \"fieldType\": \"NUMERIC\" \\}, \\{ \"fieldName\": \
         \"F5\", \"fieldType\": \"CATEGORICAL\" \\}, \\{ \"fieldName\": \"F6\", \"fieldType\": \
         \"TEXT\" \\}, \\{ \"fieldName\": \"F7\", \"fieldType\": \"WEIGHTED_INT_SEQUENCE\" \\}, \
         \\{ \"fieldName\": \"F8\", \"fieldType\": \"WEIGHTED_STRING_SEQUENCE\" \\} \\],\n\n\
        \ \"excludedVariableNames\": \\[ \"F6\" \\] \\}"]
  data_rearrangement : data_rearrangement option;
      [@ocaml.doc
        "A JSON string that represents the splitting and rearrangement processing to be applied to \
         a {!type-data_source}. If the {!type-rds_data_spec.data_rearrangement} parameter is not \
         provided, all of the input data is used to create the [Datasource].\n\n\
        \ There are multiple parameters that control what data is used to create a datasource:\n\n\
        \ \n\
         {ul {- {b  [percentBegin] } \n\n\
        \ Use [percentBegin] to indicate the beginning of the range of the data used to create the \
         Datasource. If you do not include [percentBegin] and [percentEnd], Amazon ML includes all \
         of the data when creating the datasource.} {- {b  [percentEnd] } \n\n\
        \ Use [percentEnd] to indicate the end of the range of the data used to create the \
         Datasource. If you do not include [percentBegin] and [percentEnd], Amazon ML includes all \
         of the data when creating the datasource.} {- {b  [complement] } \n\n\
        \ The [complement] parameter instructs Amazon ML to use the data that is not included in \
         the range of [percentBegin] to [percentEnd] to create a datasource. The [complement] \
         parameter is useful if you need to create complementary datasources for training and \
         evaluation. To create a complementary datasource, use the same values for [percentBegin] \
         and [percentEnd], along with the [complement] parameter.\n\n\
        \ For example, the following two datasources do not share any data, and can be used to \
         train and evaluate a model. The first datasource has 25 percent of the data, and the \
         second one has 75 percent of the data.\n\n\
        \ Datasource for evaluation: [{\"splitting\":{\"percentBegin\":0, \"percentEnd\":25}}] \n\n\
        \ Datasource for training: [{\"splitting\":{\"percentBegin\":0, \"percentEnd\":25, \
         \"complement\":\"true\"}}]} {- {b  [strategy] } \n\n\
        \ To change how Amazon ML splits the data for a datasource, use the [strategy] parameter.\n\n\
        \ The default value for the [strategy] parameter is [sequential], meaning that Amazon ML \
         takes all of the data records between the [percentBegin] and [percentEnd] parameters for \
         the datasource, in the order that the records appear in the input data.\n\n\
        \ The following two {!type-rds_data_spec.data_rearrangement} lines are examples of \
         sequentially ordered training and evaluation datasources:\n\n\
        \ Datasource for evaluation: [{\"splitting\":{\"percentBegin\":70, \"percentEnd\":100, \
         \"strategy\":\"sequential\"}}] \n\n\
        \ Datasource for training: [{\"splitting\":{\"percentBegin\":70, \"percentEnd\":100, \
         \"strategy\":\"sequential\", \"complement\":\"true\"}}] \n\n\
        \ To randomly split the input data into the proportions indicated by the percentBegin and \
         percentEnd parameters, set the [strategy] parameter to [random] and provide a string that \
         is used as the seed value for the random data splitting (for example, you can use the S3 \
         path to your data as the random seed string). If you choose the random split strategy, \
         Amazon ML assigns each row of data a pseudo-random number between 0 and 100, and then \
         selects the rows that have an assigned number between [percentBegin] and [percentEnd]. \
         Pseudo-random numbers are assigned using both the input seed string value and the byte \
         offset as a seed, so changing the data results in a different split. Any existing \
         ordering is preserved. The random splitting strategy ensures that variables in the \
         training and evaluation data are distributed similarly. It is useful in the cases where \
         the input data may have an implicit sort order, which would otherwise result in training \
         and evaluation datasources containing non-similar data records.\n\n\
        \ The following two {!type-rds_data_spec.data_rearrangement} lines are examples of \
         non-sequentially ordered training and evaluation datasources:\n\n\
        \ Datasource for evaluation: [{\"splitting\":{\"percentBegin\":70, \"percentEnd\":100, \
         \"strategy\":\"random\", \"randomSeed\"=\"s3://my_s3_path/bucket/file.csv\"}}] \n\n\
        \ Datasource for training: [{\"splitting\":{\"percentBegin\":70, \"percentEnd\":100, \
         \"strategy\":\"random\", \"randomSeed\"=\"s3://my_s3_path/bucket/file.csv\", \
         \"complement\":\"true\"}}]}}"]
  s3_staging_location : s3_url;
      [@ocaml.doc
        "The Amazon S3 location for staging Amazon RDS data. The data retrieved from Amazon RDS \
         using {!type-rds_data_spec.select_sql_query} is stored in this location."]
  database_credentials : rds_database_credentials;
      [@ocaml.doc
        "The AWS Identity and Access Management (IAM) credentials that are used connect to the \
         Amazon RDS database."]
  select_sql_query : rds_select_sql_query;
      [@ocaml.doc
        "The query that is used to retrieve the observation data for the {!type-data_source}."]
  database_information : rds_database;
      [@ocaml.doc
        "Describes the [DatabaseName] and [InstanceIdentifier] of an Amazon RDS database."]
}
[@@ocaml.doc
  "The data specification of an Amazon Relational Database Service (Amazon RDS) \
   {!type-data_source}."]

type nonrec presigned_s3_url = string [@@ocaml.doc ""]

type nonrec predictor_not_mounted_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "The exception is thrown when a predict request is made to an unmounted {!type-ml_model}."]

type nonrec details_value = string [@@ocaml.doc ""]

type nonrec details_attributes = ALGORITHM [@ocaml.doc ""] | PREDICTIVE_MODEL_TYPE [@ocaml.doc ""]
[@@ocaml.doc
  "Contains the key values of {!type-details_map}:\n\n\
  \ \n\
   {ul {- [PredictiveModelType] - Indicates the type of the {!type-ml_model}.} {- \
   {!type-algorithm} - Indicates the algorithm that was used for the {!type-ml_model}.}}"]

type nonrec details_map = (details_attributes * details_value) list
[@@ocaml.doc "Provides any additional details regarding the prediction."]

type nonrec prediction = {
  details : details_map option; [@ocaml.doc ""]
  predicted_scores : score_value_per_label_map option; [@ocaml.doc ""]
  predicted_value : float_label option;
      [@ocaml.doc "The prediction value for [REGRESSION] {!type-ml_model}."]
  predicted_label : label option;
      [@ocaml.doc "The prediction label for either a [BINARY] or [MULTICLASS] {!type-ml_model}."]
}
[@@ocaml.doc
  "The output from a [Predict] operation: \n\n\
  \ \n\
   {ul {- [Details] - Contains the following attributes: [DetailsAttributes.PREDICTIVE_MODEL_TYPE \
   - REGRESSION | BINARY | MULTICLASS] [DetailsAttributes.ALGORITHM - SGD]} {- [PredictedLabel] - \
   Present for either a [BINARY] or [MULTICLASS] {!type-ml_model} request.} {- [PredictedScores] - \
   Contains the raw classification score corresponding to each label.} {- [PredictedValue] - \
   Present for a [REGRESSION] {!type-ml_model} request.}}"]

type nonrec predict_output = { prediction : prediction option [@ocaml.doc ""] } [@@ocaml.doc ""]

type nonrec predict_input = {
  predict_endpoint : vip_ur_l; [@ocaml.doc ""]
  record : record; [@ocaml.doc ""]
  ml_model_id : entity_id; [@ocaml.doc "A unique identifier of the {!type-ml_model}."]
}
[@@ocaml.doc ""]

type nonrec limit_exceeded_exception = {
  code : error_code option; [@ocaml.doc ""]
  message : error_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The subscriber exceeded the maximum number of operations. This exception can occur when listing \
   objects such as {!type-data_source}."]

type nonrec performance_metrics_property_value = string [@@ocaml.doc ""]

type nonrec performance_metrics_property_key = string [@@ocaml.doc ""]

type nonrec performance_metrics_properties =
  (performance_metrics_property_key * performance_metrics_property_value) list
[@@ocaml.doc ""]

type nonrec performance_metrics = {
  properties : performance_metrics_properties option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "Measurements of how well the {!type-ml_model} performed on known observations. One of the \
   following metrics is returned, based on the type of the {!type-ml_model}: \n\n\
  \ \n\
   {ul {- BinaryAUC: The binary {!type-ml_model} uses the Area Under the Curve (AUC) technique to \
   measure performance.} {- RegressionRMSE: The regression {!type-ml_model} uses the Root Mean \
   Square Error (RMSE) technique to measure performance. RMSE measures the difference between \
   predicted and actual values for a single variable.} {- MulticlassAvgFScore: The multiclass \
   {!type-ml_model} uses the F1 score technique to measure performance.}}\n\
  \  For more information about performance metrics, please see the {{: \
   https://docs.aws.amazon.com/machine-learning/latest/dg }Amazon Machine Learning Developer \
   Guide}."]

type nonrec page_limit = int [@@ocaml.doc ""]

type nonrec message = string [@@ocaml.doc ""]

type nonrec aws_user_arn = string [@@ocaml.doc ""]

type nonrec ml_model_name = string [@@ocaml.doc ""]

type nonrec entity_status =
  | DELETED [@ocaml.doc ""]
  | COMPLETED [@ocaml.doc ""]
  | FAILED [@ocaml.doc ""]
  | INPROGRESS [@ocaml.doc ""]
  | PENDING [@ocaml.doc ""]
[@@ocaml.doc
  "Object status with the following possible values:\n\n\
  \ \n\
   {ul {- [PENDING]} {- [INPROGRESS]} {- [FAILED]} {- [COMPLETED]} {- [DELETED]}}"]

type nonrec long_type = Smaws_Lib.CoreTypes.Int64.t [@@ocaml.doc ""]

type nonrec algorithm = SGD [@ocaml.doc ""]
[@@ocaml.doc
  "The function used to train an {!type-ml_model}. Training choices supported by Amazon ML include \
   the following:\n\n\
  \ \n\
   {ul {- [SGD] - Stochastic Gradient Descent.} {- [RandomForest] - Random forest of decision \
   trees.}}"]

type nonrec ml_model_type =
  | MULTICLASS [@ocaml.doc ""]
  | BINARY [@ocaml.doc ""]
  | REGRESSION [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec ml_model = {
  started_at : epoch_time option; [@ocaml.doc ""]
  finished_at : epoch_time option; [@ocaml.doc ""]
  compute_time : long_type option; [@ocaml.doc ""]
  message : message option;
      [@ocaml.doc "A description of the most recent details about accessing the {!type-ml_model}."]
  score_threshold_last_updated_at : epoch_time option;
      [@ocaml.doc
        "The time of the most recent edit to the {!type-ml_model.score_threshold}. The time is \
         expressed in epoch time."]
  score_threshold : score_threshold option; [@ocaml.doc ""]
  ml_model_type : ml_model_type option;
      [@ocaml.doc
        "Identifies the {!type-ml_model} category. The following are the available types:\n\n\
        \ \n\
         {ul {- [REGRESSION] - Produces a numeric result. For example, \"What price should a house \
         be listed at?\"} {- [BINARY] - Produces one of two possible results. For example, \"Is \
         this a child-friendly web site?\".} {- [MULTICLASS] - Produces one of several possible \
         results. For example, \"Is this a HIGH-, LOW-, or MEDIUM-risk trade?\".}}"]
  algorithm : algorithm option;
      [@ocaml.doc
        "The algorithm used to train the {!type-ml_model}. The following algorithm is supported:\n\n\
        \ \n\
         {ul {- [SGD] -- Stochastic gradient descent. The goal of [SGD] is to minimize the \
         gradient of the loss function.}}"]
  input_data_location_s3 : s3_url option;
      [@ocaml.doc
        "The location of the data file or directory in Amazon Simple Storage Service (Amazon S3)."]
  training_parameters : training_parameters option;
      [@ocaml.doc
        "A list of the training parameters in the {!type-ml_model}. The list is implemented as a \
         map of key-value pairs.\n\n\
        \ The following is the current set of training parameters:\n\n\
        \ \n\
         {ul {- [sgd.maxMLModelSizeInBytes] - The maximum allowed size of the model. Depending on \
         the input data, the size of the model might affect its performance.\n\n\
        \  The value is an integer that ranges from [100000] to [2147483648]. The default value is \
         [33554432].} {- [sgd.maxPasses] - The number of times that the training process traverses \
         the observations to build the {!type-ml_model}. The value is an integer that ranges from \
         [1] to [10000]. The default value is [10].} {- [sgd.shuffleType] - Whether Amazon ML \
         shuffles the training data. Shuffling the data improves a model's ability to find the \
         optimal solution for a variety of data types. The valid values are [auto] and [none]. The \
         default value is [none].} {- [sgd.l1RegularizationAmount] - The coefficient \
         regularization L1 norm, which controls overfitting the data by penalizing large \
         coefficients. This parameter tends to drive coefficients to zero, resulting in sparse \
         feature set. If you use this parameter, start by specifying a small value, such as \
         [1.0E-08].\n\n\
        \ The value is a double that ranges from [0] to [MAX_DOUBLE]. The default is to not use L1 \
         normalization. This parameter can't be used when [L2] is specified. Use this parameter \
         sparingly.} {- [sgd.l2RegularizationAmount] - The coefficient regularization L2 norm, \
         which controls overfitting the data by penalizing large coefficients. This tends to drive \
         coefficients to small, nonzero values. If you use this parameter, start by specifying a \
         small value, such as [1.0E-08].\n\n\
        \ The value is a double that ranges from [0] to [MAX_DOUBLE]. The default is to not use L2 \
         normalization. This parameter can't be used when [L1] is specified. Use this parameter \
         sparingly.}}"]
  endpoint_info : realtime_endpoint_info option;
      [@ocaml.doc "The current endpoint of the {!type-ml_model}."]
  size_in_bytes : long_type option; [@ocaml.doc ""]
  status : entity_status option;
      [@ocaml.doc
        "The current status of an {!type-ml_model}. This element can have one of the following \
         values: \n\n\
        \ \n\
         {ul {- [PENDING] - Amazon Machine Learning (Amazon ML) submitted a request to create an \
         {!type-ml_model}.} {- [INPROGRESS] - The creation process is underway.} {- [FAILED] - The \
         request to create an {!type-ml_model} didn't run to completion. The model isn't usable.} \
         {- [COMPLETED] - The creation process completed successfully.} {- [DELETED] - The \
         {!type-ml_model} is marked as deleted. It isn't usable.}}"]
  name : ml_model_name option;
      [@ocaml.doc "A user-supplied name or description of the {!type-ml_model}."]
  last_updated_at : epoch_time option;
      [@ocaml.doc
        "The time of the most recent edit to the {!type-ml_model}. The time is expressed in epoch \
         time."]
  created_at : epoch_time option;
      [@ocaml.doc
        "The time that the {!type-ml_model} was created. The time is expressed in epoch time."]
  created_by_iam_user : aws_user_arn option;
      [@ocaml.doc
        "The AWS user account from which the {!type-ml_model} was created. The account type can be \
         either an AWS root account or an AWS Identity and Access Management (IAM) user account."]
  training_data_source_id : entity_id option;
      [@ocaml.doc
        "The ID of the training {!type-data_source}. The [CreateMLModel] operation uses the \
         {!type-ml_model.training_data_source_id}."]
  ml_model_id : entity_id option; [@ocaml.doc "The ID assigned to the {!type-ml_model} at creation."]
}
[@@ocaml.doc
  "Represents the output of a [GetMLModel] operation. \n\n\
  \ The content consists of the detailed metadata and the current status of the {!type-ml_model}."]

type nonrec ml_models = ml_model list [@@ocaml.doc ""]

type nonrec ml_model_filter_variable =
  | TRAINING_DATA_URI [@ocaml.doc ""]
  | ALGORITHM [@ocaml.doc ""]
  | ML_MODEL_TYPE [@ocaml.doc ""]
  | REAL_TIME_ENDPOINT_STATUS [@ocaml.doc ""]
  | TRAINING_DATASOURCE_ID [@ocaml.doc ""]
  | IAM_USER [@ocaml.doc ""]
  | NAME [@ocaml.doc ""]
  | STATUS [@ocaml.doc ""]
  | LAST_UPDATED_AT [@ocaml.doc ""]
  | CREATED_AT [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec invalid_tag_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc ""]

type nonrec idempotent_parameter_mismatch_exception = {
  code : error_code option; [@ocaml.doc ""]
  message : error_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "A second request to use or change an object was not allowed. This can result from retrying a \
   request using a parameter that was not present in the original request."]

type nonrec get_ml_model_output = {
  schema : data_schema option;
      [@ocaml.doc
        "The schema used by all of the data files referenced by the {!type-data_source}.\n\n\
        \  {b Note:} This parameter is provided as part of the verbose format."]
  recipe : recipe option;
      [@ocaml.doc
        "The recipe to use when training the {!type-ml_model}. The \
         {!type-get_ml_model_output.recipe} provides detailed information about the observation \
         data to use during training, and manipulations to perform on the observation data during \
         training.\n\n\
        \  {b Note:} This parameter is provided as part of the verbose format."]
  started_at : epoch_time option;
      [@ocaml.doc
        "The epoch time when Amazon Machine Learning marked the {!type-ml_model} as [INPROGRESS]. \
         {!type-get_ml_model_output.started_at} isn't available if the {!type-ml_model} is in the \
         [PENDING] state."]
  finished_at : epoch_time option;
      [@ocaml.doc
        "The epoch time when Amazon Machine Learning marked the {!type-ml_model} as [COMPLETED] or \
         [FAILED]. {!type-get_ml_model_output.finished_at} is only available when the \
         {!type-ml_model} is in the [COMPLETED] or [FAILED] state."]
  compute_time : long_type option;
      [@ocaml.doc
        "The approximate CPU time in milliseconds that Amazon Machine Learning spent processing \
         the {!type-ml_model}, normalized and scaled on computation resources. \
         {!type-get_ml_model_output.compute_time} is only available if the {!type-ml_model} is in \
         the [COMPLETED] state."]
  message : message option;
      [@ocaml.doc "A description of the most recent details about accessing the {!type-ml_model}."]
  log_uri : presigned_s3_url option;
      [@ocaml.doc "A link to the file that contains logs of the [CreateMLModel] operation."]
  score_threshold_last_updated_at : epoch_time option;
      [@ocaml.doc
        "The time of the most recent edit to the {!type-get_ml_model_output.score_threshold}. The \
         time is expressed in epoch time."]
  score_threshold : score_threshold option;
      [@ocaml.doc
        "The scoring threshold is used in binary classification {!type-ml_model} models. It marks \
         the boundary between a positive prediction and a negative prediction.\n\n\
        \ Output values greater than or equal to the threshold receive a positive result from the \
         MLModel, such as [true]. Output values less than the threshold receive a negative \
         response from the MLModel, such as [false]."]
  ml_model_type : ml_model_type option;
      [@ocaml.doc
        "Identifies the {!type-ml_model} category. The following are the available types: \n\n\
        \ \n\
         {ul {- REGRESSION -- Produces a numeric result. For example, \"What price should a house \
         be listed at?\"} {- BINARY -- Produces one of two possible results. For example, \"Is \
         this an e-commerce website?\"} {- MULTICLASS -- Produces one of several possible results. \
         For example, \"Is this a HIGH, LOW or MEDIUM risk trade?\"}}"]
  input_data_location_s3 : s3_url option;
      [@ocaml.doc
        "The location of the data file or directory in Amazon Simple Storage Service (Amazon S3)."]
  training_parameters : training_parameters option;
      [@ocaml.doc
        "A list of the training parameters in the {!type-ml_model}. The list is implemented as a \
         map of key-value pairs.\n\n\
        \ The following is the current set of training parameters:\n\n\
        \ \n\
         {ul {- [sgd.maxMLModelSizeInBytes] - The maximum allowed size of the model. Depending on \
         the input data, the size of the model might affect its performance.\n\n\
        \  The value is an integer that ranges from [100000] to [2147483648]. The default value is \
         [33554432].} {- [sgd.maxPasses] - The number of times that the training process traverses \
         the observations to build the {!type-ml_model}. The value is an integer that ranges from \
         [1] to [10000]. The default value is [10].} {- [sgd.shuffleType] - Whether Amazon ML \
         shuffles the training data. Shuffling data improves a model's ability to find the optimal \
         solution for a variety of data types. The valid values are [auto] and [none]. The default \
         value is [none]. We strongly recommend that you shuffle your data.} {- \
         [sgd.l1RegularizationAmount] - The coefficient regularization L1 norm. It controls \
         overfitting the data by penalizing large coefficients. This tends to drive coefficients \
         to zero, resulting in a sparse feature set. If you use this parameter, start by \
         specifying a small value, such as [1.0E-08].\n\n\
        \ The value is a double that ranges from [0] to [MAX_DOUBLE]. The default is to not use L1 \
         normalization. This parameter can't be used when [L2] is specified. Use this parameter \
         sparingly.} {- [sgd.l2RegularizationAmount] - The coefficient regularization L2 norm. It \
         controls overfitting the data by penalizing large coefficients. This tends to drive \
         coefficients to small, nonzero values. If you use this parameter, start by specifying a \
         small value, such as [1.0E-08].\n\n\
        \ The value is a double that ranges from [0] to [MAX_DOUBLE]. The default is to not use L2 \
         normalization. This parameter can't be used when [L1] is specified. Use this parameter \
         sparingly.}}"]
  endpoint_info : realtime_endpoint_info option;
      [@ocaml.doc "The current endpoint of the {!type-ml_model}"]
  size_in_bytes : long_type option; [@ocaml.doc ""]
  status : entity_status option;
      [@ocaml.doc
        "The current status of the {!type-ml_model}. This element can have one of the following \
         values:\n\n\
        \ \n\
         {ul {- [PENDING] - Amazon Machine Learning (Amazon ML) submitted a request to describe a \
         {!type-ml_model}.} {- [INPROGRESS] - The request is processing.} {- [FAILED] - The \
         request did not run to completion. The ML model isn't usable.} {- [COMPLETED] - The \
         request completed successfully.} {- [DELETED] - The {!type-ml_model} is marked as \
         deleted. It isn't usable.}}"]
  name : ml_model_name option;
      [@ocaml.doc "A user-supplied name or description of the {!type-ml_model}."]
  last_updated_at : epoch_time option;
      [@ocaml.doc
        "The time of the most recent edit to the {!type-ml_model}. The time is expressed in epoch \
         time."]
  created_at : epoch_time option;
      [@ocaml.doc
        "The time that the {!type-ml_model} was created. The time is expressed in epoch time."]
  created_by_iam_user : aws_user_arn option;
      [@ocaml.doc
        "The AWS user account from which the {!type-ml_model} was created. The account type can be \
         either an AWS root account or an AWS Identity and Access Management (IAM) user account."]
  training_data_source_id : entity_id option;
      [@ocaml.doc "The ID of the training {!type-data_source}."]
  ml_model_id : entity_id option;
      [@ocaml.doc
        "The MLModel ID, which is same as the {!type-get_ml_model_output.ml_model_id} in the \
         request."]
}
[@@ocaml.doc
  "Represents the output of a [GetMLModel] operation, and provides detailed information about a \
   {!type-ml_model}."]

type nonrec get_ml_model_input = {
  verbose : verbose option;
      [@ocaml.doc
        "Specifies whether the [GetMLModel] operation should return {!type-recipe}.\n\n\
        \ If true, {!type-recipe} is returned.\n\n\
        \ If false, {!type-recipe} is not returned."]
  ml_model_id : entity_id; [@ocaml.doc "The ID assigned to the {!type-ml_model} at creation."]
}
[@@ocaml.doc ""]

type nonrec get_evaluation_output = {
  started_at : epoch_time option;
      [@ocaml.doc
        "The epoch time when Amazon Machine Learning marked the {!type-evaluation} as \
         [INPROGRESS]. {!type-get_evaluation_output.started_at} isn't available if the \
         {!type-evaluation} is in the [PENDING] state."]
  finished_at : epoch_time option;
      [@ocaml.doc
        "The epoch time when Amazon Machine Learning marked the {!type-evaluation} as [COMPLETED] \
         or [FAILED]. {!type-get_evaluation_output.finished_at} is only available when the \
         {!type-evaluation} is in the [COMPLETED] or [FAILED] state."]
  compute_time : long_type option;
      [@ocaml.doc
        "The approximate CPU time in milliseconds that Amazon Machine Learning spent processing \
         the {!type-evaluation}, normalized and scaled on computation resources. \
         {!type-get_evaluation_output.compute_time} is only available if the {!type-evaluation} is \
         in the [COMPLETED] state."]
  message : message option;
      [@ocaml.doc "A description of the most recent details about evaluating the {!type-ml_model}."]
  log_uri : presigned_s3_url option;
      [@ocaml.doc "A link to the file that contains logs of the [CreateEvaluation] operation."]
  performance_metrics : performance_metrics option;
      [@ocaml.doc
        "Measurements of how well the {!type-ml_model} performed using observations referenced by \
         the {!type-data_source}. One of the following metric is returned based on the type of the \
         {!type-ml_model}: \n\n\
        \ \n\
         {ul {- BinaryAUC: A binary {!type-ml_model} uses the Area Under the Curve (AUC) technique \
         to measure performance.} {- RegressionRMSE: A regression {!type-ml_model} uses the Root \
         Mean Square Error (RMSE) technique to measure performance. RMSE measures the difference \
         between predicted and actual values for a single variable.} {- MulticlassAvgFScore: A \
         multiclass {!type-ml_model} uses the F1 score technique to measure performance.}}\n\
        \  For more information about performance metrics, please see the {{: \
         https://docs.aws.amazon.com/machine-learning/latest/dg }Amazon Machine Learning Developer \
         Guide}."]
  status : entity_status option;
      [@ocaml.doc
        "The status of the evaluation. This element can have one of the following values:\n\n\
        \ \n\
         {ul {- [PENDING] - Amazon Machine Language (Amazon ML) submitted a request to evaluate an \
         {!type-ml_model}.} {- [INPROGRESS] - The evaluation is underway.} {- [FAILED] - The \
         request to evaluate an {!type-ml_model} did not run to completion. It is not usable.} {- \
         [COMPLETED] - The evaluation process completed successfully.} {- [DELETED] - The \
         {!type-evaluation} is marked as deleted. It is not usable.}}"]
  name : entity_name option;
      [@ocaml.doc "A user-supplied name or description of the {!type-evaluation}."]
  last_updated_at : epoch_time option;
      [@ocaml.doc
        "The time of the most recent edit to the {!type-evaluation}. The time is expressed in \
         epoch time."]
  created_at : epoch_time option;
      [@ocaml.doc
        "The time that the {!type-evaluation} was created. The time is expressed in epoch time."]
  created_by_iam_user : aws_user_arn option;
      [@ocaml.doc
        "The AWS user account that invoked the evaluation. The account type can be either an AWS \
         root account or an AWS Identity and Access Management (IAM) user account."]
  input_data_location_s3 : s3_url option;
      [@ocaml.doc
        "The location of the data file or directory in Amazon Simple Storage Service (Amazon S3)."]
  evaluation_data_source_id : entity_id option;
      [@ocaml.doc "The {!type-data_source} used for this evaluation."]
  ml_model_id : entity_id option;
      [@ocaml.doc "The ID of the {!type-ml_model} that was the focus of the evaluation."]
  evaluation_id : entity_id option;
      [@ocaml.doc
        "The evaluation ID which is same as the {!type-get_evaluation_output.evaluation_id} in the \
         request."]
}
[@@ocaml.doc
  "Represents the output of a [GetEvaluation] operation and describes an {!type-evaluation}."]

type nonrec get_evaluation_input = {
  evaluation_id : entity_id;
      [@ocaml.doc
        "The ID of the {!type-evaluation} to retrieve. The evaluation of each {!type-ml_model} is \
         recorded and cataloged. The ID provides the means to access the information."]
}
[@@ocaml.doc ""]

type nonrec compute_statistics = bool [@@ocaml.doc ""]

type nonrec get_data_source_output = {
  data_source_schema : data_schema option;
      [@ocaml.doc
        "The schema used by all of the data files of this {!type-data_source}.\n\n\
        \  {b Note:} This parameter is provided as part of the verbose format."]
  started_at : epoch_time option;
      [@ocaml.doc
        "The epoch time when Amazon Machine Learning marked the {!type-data_source} as \
         [INPROGRESS]. {!type-get_data_source_output.started_at} isn't available if the \
         {!type-data_source} is in the [PENDING] state."]
  finished_at : epoch_time option;
      [@ocaml.doc
        "The epoch time when Amazon Machine Learning marked the {!type-data_source} as [COMPLETED] \
         or [FAILED]. {!type-get_data_source_output.finished_at} is only available when the \
         {!type-data_source} is in the [COMPLETED] or [FAILED] state."]
  compute_time : long_type option;
      [@ocaml.doc
        "The approximate CPU time in milliseconds that Amazon Machine Learning spent processing \
         the {!type-data_source}, normalized and scaled on computation resources. \
         {!type-get_data_source_output.compute_time} is only available if the {!type-data_source} \
         is in the [COMPLETED] state and the {!type-get_data_source_output.compute_statistics} is \
         set to true."]
  compute_statistics : compute_statistics option;
      [@ocaml.doc
        "The parameter is [true] if statistics need to be generated from the observation data."]
  role_ar_n : role_ar_n option; [@ocaml.doc ""]
  rds_metadata : rds_metadata option; [@ocaml.doc ""]
  redshift_metadata : redshift_metadata option; [@ocaml.doc ""]
  message : message option;
      [@ocaml.doc
        "The user-supplied description of the most recent details about creating the \
         {!type-data_source}."]
  log_uri : presigned_s3_url option;
      [@ocaml.doc "A link to the file containing logs of [CreateDataSourceFrom*] operations."]
  status : entity_status option;
      [@ocaml.doc
        "The current status of the {!type-data_source}. This element can have one of the following \
         values:\n\n\
        \ \n\
         {ul {- [PENDING] - Amazon ML submitted a request to create a {!type-data_source}.} {- \
         [INPROGRESS] - The creation process is underway.} {- [FAILED] - The request to create a \
         {!type-data_source} did not run to completion. It is not usable.} {- [COMPLETED] - The \
         creation process completed successfully.} {- [DELETED] - The {!type-data_source} is \
         marked as deleted. It is not usable.}}"]
  name : entity_name option;
      [@ocaml.doc "A user-supplied name or description of the {!type-data_source}."]
  number_of_files : long_type option;
      [@ocaml.doc "The number of data files referenced by the {!type-data_source}."]
  data_size_in_bytes : long_type option;
      [@ocaml.doc "The total size of observations in the data files."]
  last_updated_at : epoch_time option;
      [@ocaml.doc
        "The time of the most recent edit to the {!type-data_source}. The time is expressed in \
         epoch time."]
  created_at : epoch_time option;
      [@ocaml.doc
        "The time that the {!type-data_source} was created. The time is expressed in epoch time."]
  created_by_iam_user : aws_user_arn option;
      [@ocaml.doc
        "The AWS user account from which the {!type-data_source} was created. The account type can \
         be either an AWS root account or an AWS Identity and Access Management (IAM) user \
         account."]
  data_rearrangement : data_rearrangement option;
      [@ocaml.doc
        "A JSON string that represents the splitting and rearrangement requirement used when this \
         {!type-data_source} was created."]
  data_location_s3 : s3_url option;
      [@ocaml.doc
        "The location of the data file or directory in Amazon Simple Storage Service (Amazon S3)."]
  data_source_id : entity_id option;
      [@ocaml.doc
        "The ID assigned to the {!type-data_source} at creation. This value should be identical to \
         the value of the {!type-get_data_source_output.data_source_id} in the request."]
}
[@@ocaml.doc
  "Represents the output of a [GetDataSource] operation and describes a {!type-data_source}."]

type nonrec get_data_source_input = {
  verbose : verbose option;
      [@ocaml.doc
        "Specifies whether the [GetDataSource] operation should return [DataSourceSchema].\n\n\
        \ If true, [DataSourceSchema] is returned.\n\n\
        \ If false, [DataSourceSchema] is not returned."]
  data_source_id : entity_id; [@ocaml.doc "The ID assigned to the {!type-data_source} at creation."]
}
[@@ocaml.doc ""]

type nonrec get_batch_prediction_output = {
  invalid_record_count : long_type option;
      [@ocaml.doc
        "The number of invalid records that Amazon Machine Learning saw while processing the \
         {!type-batch_prediction}."]
  total_record_count : long_type option;
      [@ocaml.doc
        "The number of total records that Amazon Machine Learning saw while processing the \
         {!type-batch_prediction}."]
  started_at : epoch_time option;
      [@ocaml.doc
        "The epoch time when Amazon Machine Learning marked the {!type-batch_prediction} as \
         [INPROGRESS]. {!type-get_batch_prediction_output.started_at} isn't available if the \
         {!type-batch_prediction} is in the [PENDING] state."]
  finished_at : epoch_time option;
      [@ocaml.doc
        "The epoch time when Amazon Machine Learning marked the {!type-batch_prediction} as \
         [COMPLETED] or [FAILED]. {!type-get_batch_prediction_output.finished_at} is only \
         available when the {!type-batch_prediction} is in the [COMPLETED] or [FAILED] state."]
  compute_time : long_type option;
      [@ocaml.doc
        "The approximate CPU time in milliseconds that Amazon Machine Learning spent processing \
         the {!type-batch_prediction}, normalized and scaled on computation resources. \
         {!type-get_batch_prediction_output.compute_time} is only available if the \
         {!type-batch_prediction} is in the [COMPLETED] state."]
  message : message option;
      [@ocaml.doc
        "A description of the most recent details about processing the batch prediction request."]
  log_uri : presigned_s3_url option;
      [@ocaml.doc "A link to the file that contains logs of the [CreateBatchPrediction] operation."]
  output_uri : s3_url option;
      [@ocaml.doc
        "The location of an Amazon S3 bucket or directory to receive the operation results."]
  status : entity_status option;
      [@ocaml.doc
        "The status of the {!type-batch_prediction}, which can be one of the following values:\n\n\
        \ \n\
         {ul {- [PENDING] - Amazon Machine Learning (Amazon ML) submitted a request to generate \
         batch predictions.} {- [INPROGRESS] - The batch predictions are in progress.} {- [FAILED] \
         - The request to perform a batch prediction did not run to completion. It is not usable.} \
         {- [COMPLETED] - The batch prediction process completed successfully.} {- [DELETED] - The \
         {!type-batch_prediction} is marked as deleted. It is not usable.}}"]
  name : entity_name option;
      [@ocaml.doc "A user-supplied name or description of the {!type-batch_prediction}."]
  last_updated_at : epoch_time option;
      [@ocaml.doc
        "The time of the most recent edit to {!type-batch_prediction}. The time is expressed in \
         epoch time."]
  created_at : epoch_time option;
      [@ocaml.doc
        "The time when the {!type-batch_prediction} was created. The time is expressed in epoch \
         time."]
  created_by_iam_user : aws_user_arn option;
      [@ocaml.doc
        "The AWS user account that invoked the {!type-batch_prediction}. The account type can be \
         either an AWS root account or an AWS Identity and Access Management (IAM) user account."]
  input_data_location_s3 : s3_url option;
      [@ocaml.doc
        "The location of the data file or directory in Amazon Simple Storage Service (Amazon S3)."]
  batch_prediction_data_source_id : entity_id option;
      [@ocaml.doc
        "The ID of the {!type-data_source} that was used to create the {!type-batch_prediction}."]
  ml_model_id : entity_id option;
      [@ocaml.doc
        "The ID of the {!type-ml_model} that generated predictions for the \
         {!type-batch_prediction} request."]
  batch_prediction_id : entity_id option;
      [@ocaml.doc
        "An ID assigned to the {!type-batch_prediction} at creation. This value should be \
         identical to the value of the [BatchPredictionID] in the request."]
}
[@@ocaml.doc
  "Represents the output of a [GetBatchPrediction] operation and describes a \
   {!type-batch_prediction}."]

type nonrec get_batch_prediction_input = {
  batch_prediction_id : entity_id;
      [@ocaml.doc "An ID assigned to the {!type-batch_prediction} at creation."]
}
[@@ocaml.doc ""]

type nonrec evaluation = {
  started_at : epoch_time option; [@ocaml.doc ""]
  finished_at : epoch_time option; [@ocaml.doc ""]
  compute_time : long_type option; [@ocaml.doc ""]
  message : message option;
      [@ocaml.doc "A description of the most recent details about evaluating the {!type-ml_model}."]
  performance_metrics : performance_metrics option;
      [@ocaml.doc
        "Measurements of how well the {!type-ml_model} performed, using observations referenced by \
         the {!type-data_source}. One of the following metrics is returned, based on the type of \
         the {!type-ml_model}: \n\n\
        \ \n\
         {ul {- BinaryAUC: A binary {!type-ml_model} uses the Area Under the Curve (AUC) technique \
         to measure performance.} {- RegressionRMSE: A regression {!type-ml_model} uses the Root \
         Mean Square Error (RMSE) technique to measure performance. RMSE measures the difference \
         between predicted and actual values for a single variable.} {- MulticlassAvgFScore: A \
         multiclass {!type-ml_model} uses the F1 score technique to measure performance.}}\n\
        \  For more information about performance metrics, please see the {{: \
         https://docs.aws.amazon.com/machine-learning/latest/dg }Amazon Machine Learning Developer \
         Guide}."]
  status : entity_status option;
      [@ocaml.doc
        "The status of the evaluation. This element can have one of the following values:\n\n\
        \ \n\
         {ul {- [PENDING] - Amazon Machine Learning (Amazon ML) submitted a request to evaluate an \
         {!type-ml_model}.} {- [INPROGRESS] - The evaluation is underway.} {- [FAILED] - The \
         request to evaluate an {!type-ml_model} did not run to completion. It is not usable.} {- \
         [COMPLETED] - The evaluation process completed successfully.} {- [DELETED] - The \
         {!type-evaluation} is marked as deleted. It is not usable.}}"]
  name : entity_name option;
      [@ocaml.doc "A user-supplied name or description of the {!type-evaluation}."]
  last_updated_at : epoch_time option;
      [@ocaml.doc
        "The time of the most recent edit to the {!type-evaluation}. The time is expressed in \
         epoch time."]
  created_at : epoch_time option;
      [@ocaml.doc
        "The time that the {!type-evaluation} was created. The time is expressed in epoch time."]
  created_by_iam_user : aws_user_arn option;
      [@ocaml.doc
        "The AWS user account that invoked the evaluation. The account type can be either an AWS \
         root account or an AWS Identity and Access Management (IAM) user account."]
  input_data_location_s3 : s3_url option;
      [@ocaml.doc
        "The location and name of the data in Amazon Simple Storage Server (Amazon S3) that is \
         used in the evaluation."]
  evaluation_data_source_id : entity_id option;
      [@ocaml.doc
        "The ID of the {!type-data_source} that is used to evaluate the {!type-ml_model}."]
  ml_model_id : entity_id option;
      [@ocaml.doc "The ID of the {!type-ml_model} that is the focus of the evaluation."]
  evaluation_id : entity_id option;
      [@ocaml.doc "The ID that is assigned to the {!type-evaluation} at creation."]
}
[@@ocaml.doc
  "Represents the output of [GetEvaluation] operation. \n\n\
  \ The content consists of the detailed metadata and data file information and the current status \
   of the {!type-evaluation}."]

type nonrec evaluations = evaluation list [@@ocaml.doc ""]

type nonrec evaluation_filter_variable =
  | DATA_URI [@ocaml.doc ""]
  | DATASOURCE_ID [@ocaml.doc ""]
  | ML_MODEL_ID [@ocaml.doc ""]
  | IAM_USER [@ocaml.doc ""]
  | NAME [@ocaml.doc ""]
  | STATUS [@ocaml.doc ""]
  | LAST_UPDATED_AT [@ocaml.doc ""]
  | CREATED_AT [@ocaml.doc ""]
[@@ocaml.doc
  "A list of the variables to use in searching or filtering {!type-evaluation}.\n\n\
  \ \n\
   {ul {- [CreatedAt] - Sets the search criteria to {!type-evaluation} creation date.} {- [Status] \
   - Sets the search criteria to {!type-evaluation} status.} {- [Name] - Sets the search criteria \
   to the contents of {!type-evaluation}   [Name].} {- [IAMUser] - Sets the search criteria to the \
   user account that invoked an evaluation.} {- [MLModelId] - Sets the search criteria to the \
   [Predictor] that was evaluated.} {- [DataSourceId] - Sets the search criteria to the \
   {!type-data_source} used in evaluation.} {- [DataUri] - Sets the search criteria to the data \
   file(s) used in evaluation. The URL can identify either a file or an Amazon Simple Storage \
   Service (Amazon S3) bucket or directory.}}"]

type nonrec describe_tags_output = {
  tags : tag_list option; [@ocaml.doc "A list of tags associated with the ML object."]
  resource_type : taggable_resource_type option; [@ocaml.doc "The type of the tagged ML object."]
  resource_id : entity_id option; [@ocaml.doc "The ID of the tagged ML object."]
}
[@@ocaml.doc "Amazon ML returns the following elements."]

type nonrec describe_tags_input = {
  resource_type : taggable_resource_type; [@ocaml.doc "The type of the ML object."]
  resource_id : entity_id; [@ocaml.doc "The ID of the ML object. For example, [exampleModelId]."]
}
[@@ocaml.doc ""]

type nonrec describe_ml_models_output = {
  next_token : string_type option;
      [@ocaml.doc
        "The ID of the next page in the paginated results that indicates at least one more page \
         follows."]
  results : ml_models option;
      [@ocaml.doc "A list of {!type-ml_model} that meet the search criteria."]
}
[@@ocaml.doc
  "Represents the output of a [DescribeMLModels] operation. The content is essentially a list of \
   {!type-ml_model}."]

type nonrec comparator_value = string [@@ocaml.doc ""]

type nonrec describe_ml_models_input = {
  limit : page_limit option;
      [@ocaml.doc
        "The number of pages of information to include in the result. The range of acceptable \
         values is [1] through [100]. The default value is [100]."]
  next_token : string_type option; [@ocaml.doc "The ID of the page in the paginated results."]
  sort_order : sort_order option;
      [@ocaml.doc
        "A two-value parameter that determines the sequence of the resulting list of \
         {!type-ml_model}.\n\n\
        \ \n\
         {ul {- [asc] - Arranges the list in ascending order (A-Z, 0-9).} {- [dsc] - Arranges the \
         list in descending order (Z-A, 9-0).}}\n\
        \ Results are sorted by {!type-describe_ml_models_input.filter_variable}."]
  prefix : comparator_value option;
      [@ocaml.doc
        "A string that is found at the beginning of a variable, such as [Name] or [Id].\n\n\
        \ For example, an {!type-ml_model} could have the [Name] [2014-09-09-HolidayGiftMailer]. \
         To search for this {!type-ml_model}, select [Name] for the \
         {!type-describe_ml_models_input.filter_variable} and any of the following strings for the \
         {!type-describe_ml_models_input.prefix}: \n\n\
        \ \n\
         {ul {- 2014-09} {- 2014-09-09} {- 2014-09-09-Holiday}}"]
  n_e : comparator_value option;
      [@ocaml.doc
        "The not equal to operator. The {!type-ml_model} results will have \
         {!type-describe_ml_models_input.filter_variable} values not equal to the value specified \
         with {!type-describe_ml_models_input.n_e}."]
  l_e : comparator_value option;
      [@ocaml.doc
        "The less than or equal to operator. The {!type-ml_model} results will have \
         {!type-describe_ml_models_input.filter_variable} values that are less than or equal to \
         the value specified with {!type-describe_ml_models_input.l_e}."]
  g_e : comparator_value option;
      [@ocaml.doc
        "The greater than or equal to operator. The {!type-ml_model} results will have \
         {!type-describe_ml_models_input.filter_variable} values that are greater than or equal to \
         the value specified with {!type-describe_ml_models_input.g_e}."]
  l_t : comparator_value option;
      [@ocaml.doc
        "The less than operator. The {!type-ml_model} results will have \
         {!type-describe_ml_models_input.filter_variable} values that are less than the value \
         specified with {!type-describe_ml_models_input.l_t}."]
  g_t : comparator_value option;
      [@ocaml.doc
        "The greater than operator. The {!type-ml_model} results will have \
         {!type-describe_ml_models_input.filter_variable} values that are greater than the value \
         specified with {!type-describe_ml_models_input.g_t}."]
  e_q : comparator_value option;
      [@ocaml.doc
        "The equal to operator. The {!type-ml_model} results will have \
         {!type-describe_ml_models_input.filter_variable} values that exactly match the value \
         specified with {!type-describe_ml_models_input.e_q}."]
  filter_variable : ml_model_filter_variable option;
      [@ocaml.doc
        "Use one of the following variables to filter a list of {!type-ml_model}:\n\n\
        \ \n\
         {ul {- [CreatedAt] - Sets the search criteria to {!type-ml_model} creation date.} {- \
         [Status] - Sets the search criteria to {!type-ml_model} status.} {- [Name] - Sets the \
         search criteria to the contents of {!type-ml_model}   [Name].} {- [IAMUser] - Sets the \
         search criteria to the user account that invoked the {!type-ml_model} creation.} {- \
         [TrainingDataSourceId] - Sets the search criteria to the {!type-data_source} used to \
         train one or more {!type-ml_model}.} {- {!type-realtime_endpoint_status} - Sets the \
         search criteria to the {!type-ml_model} real-time endpoint status.} {- \
         {!type-ml_model_type} - Sets the search criteria to {!type-ml_model} type: binary, \
         regression, or multi-class.} {- {!type-algorithm} - Sets the search criteria to the \
         algorithm that the {!type-ml_model} uses.} {- [TrainingDataURI] - Sets the search \
         criteria to the data file(s) used in training a {!type-ml_model}. The URL can identify \
         either a file or an Amazon Simple Storage Service (Amazon S3) bucket or directory.}}"]
}
[@@ocaml.doc ""]

type nonrec describe_evaluations_output = {
  next_token : string_type option;
      [@ocaml.doc
        "The ID of the next page in the paginated results that indicates at least one more page \
         follows."]
  results : evaluations option;
      [@ocaml.doc "A list of {!type-evaluation} that meet the search criteria."]
}
[@@ocaml.doc
  "Represents the query results from a [DescribeEvaluations] operation. The content is essentially \
   a list of {!type-evaluation}."]

type nonrec describe_evaluations_input = {
  limit : page_limit option;
      [@ocaml.doc "The maximum number of {!type-evaluation} to include in the result."]
  next_token : string_type option; [@ocaml.doc "The ID of the page in the paginated results."]
  sort_order : sort_order option;
      [@ocaml.doc
        "A two-value parameter that determines the sequence of the resulting list of \
         {!type-evaluation}.\n\n\
        \ \n\
         {ul {- [asc] - Arranges the list in ascending order (A-Z, 0-9).} {- [dsc] - Arranges the \
         list in descending order (Z-A, 9-0).}}\n\
        \ Results are sorted by {!type-describe_evaluations_input.filter_variable}."]
  prefix : comparator_value option;
      [@ocaml.doc
        "A string that is found at the beginning of a variable, such as [Name] or [Id].\n\n\
        \ For example, an {!type-evaluation} could have the [Name] [2014-09-09-HolidayGiftMailer]. \
         To search for this {!type-evaluation}, select [Name] for the \
         {!type-describe_evaluations_input.filter_variable} and any of the following strings for \
         the {!type-describe_evaluations_input.prefix}: \n\n\
        \ \n\
         {ul {- 2014-09} {- 2014-09-09} {- 2014-09-09-Holiday}}"]
  n_e : comparator_value option;
      [@ocaml.doc
        "The not equal to operator. The {!type-evaluation} results will have \
         {!type-describe_evaluations_input.filter_variable} values not equal to the value \
         specified with {!type-describe_evaluations_input.n_e}."]
  l_e : comparator_value option;
      [@ocaml.doc
        "The less than or equal to operator. The {!type-evaluation} results will have \
         {!type-describe_evaluations_input.filter_variable} values that are less than or equal to \
         the value specified with {!type-describe_evaluations_input.l_e}."]
  g_e : comparator_value option;
      [@ocaml.doc
        "The greater than or equal to operator. The {!type-evaluation} results will have \
         {!type-describe_evaluations_input.filter_variable} values that are greater than or equal \
         to the value specified with {!type-describe_evaluations_input.g_e}."]
  l_t : comparator_value option;
      [@ocaml.doc
        "The less than operator. The {!type-evaluation} results will have \
         {!type-describe_evaluations_input.filter_variable} values that are less than the value \
         specified with {!type-describe_evaluations_input.l_t}."]
  g_t : comparator_value option;
      [@ocaml.doc
        "The greater than operator. The {!type-evaluation} results will have \
         {!type-describe_evaluations_input.filter_variable} values that are greater than the value \
         specified with {!type-describe_evaluations_input.g_t}."]
  e_q : comparator_value option;
      [@ocaml.doc
        "The equal to operator. The {!type-evaluation} results will have \
         {!type-describe_evaluations_input.filter_variable} values that exactly match the value \
         specified with {!type-describe_evaluations_input.e_q}."]
  filter_variable : evaluation_filter_variable option;
      [@ocaml.doc
        "Use one of the following variable to filter a list of {!type-evaluation} objects:\n\n\
        \ \n\
         {ul {- [CreatedAt] - Sets the search criteria to the {!type-evaluation} creation date.} \
         {- [Status] - Sets the search criteria to the {!type-evaluation} status.} {- [Name] - \
         Sets the search criteria to the contents of {!type-evaluation}   [Name].} {- [IAMUser] - \
         Sets the search criteria to the user account that invoked an {!type-evaluation}.} {- \
         [MLModelId] - Sets the search criteria to the {!type-ml_model} that was evaluated.} {- \
         [DataSourceId] - Sets the search criteria to the {!type-data_source} used in \
         {!type-evaluation}.} {- [DataUri] - Sets the search criteria to the data file(s) used in \
         {!type-evaluation}. The URL can identify either a file or an Amazon Simple Storage \
         Solution (Amazon S3) bucket or directory.}}"]
}
[@@ocaml.doc ""]

type nonrec data_source = {
  started_at : epoch_time option; [@ocaml.doc ""]
  finished_at : epoch_time option; [@ocaml.doc ""]
  compute_time : long_type option; [@ocaml.doc ""]
  compute_statistics : compute_statistics option;
      [@ocaml.doc
        "The parameter is [true] if statistics need to be generated from the observation data."]
  role_ar_n : role_ar_n option; [@ocaml.doc ""]
  rds_metadata : rds_metadata option; [@ocaml.doc ""]
  redshift_metadata : redshift_metadata option; [@ocaml.doc ""]
  message : message option;
      [@ocaml.doc
        "A description of the most recent details about creating the {!type-data_source}."]
  status : entity_status option;
      [@ocaml.doc
        "The current status of the {!type-data_source}. This element can have one of the following \
         values: \n\n\
        \ \n\
         {ul {- PENDING - Amazon Machine Learning (Amazon ML) submitted a request to create a \
         {!type-data_source}.} {- INPROGRESS - The creation process is underway.} {- FAILED - The \
         request to create a {!type-data_source} did not run to completion. It is not usable.} {- \
         COMPLETED - The creation process completed successfully.} {- DELETED - The \
         {!type-data_source} is marked as deleted. It is not usable.}}"]
  name : entity_name option;
      [@ocaml.doc "A user-supplied name or description of the {!type-data_source}."]
  number_of_files : long_type option;
      [@ocaml.doc "The number of data files referenced by the {!type-data_source}."]
  data_size_in_bytes : long_type option;
      [@ocaml.doc
        "The total number of observations contained in the data files that the {!type-data_source} \
         references."]
  last_updated_at : epoch_time option;
      [@ocaml.doc
        "The time of the most recent edit to the {!type-batch_prediction}. The time is expressed \
         in epoch time."]
  created_at : epoch_time option;
      [@ocaml.doc
        "The time that the {!type-data_source} was created. The time is expressed in epoch time."]
  created_by_iam_user : aws_user_arn option;
      [@ocaml.doc
        "The AWS user account from which the {!type-data_source} was created. The account type can \
         be either an AWS root account or an AWS Identity and Access Management (IAM) user \
         account."]
  data_rearrangement : data_rearrangement option;
      [@ocaml.doc
        "A JSON string that represents the splitting and rearrangement requirement used when this \
         {!type-data_source} was created."]
  data_location_s3 : s3_url option;
      [@ocaml.doc
        "The location and name of the data in Amazon Simple Storage Service (Amazon S3) that is \
         used by a {!type-data_source}."]
  data_source_id : entity_id option;
      [@ocaml.doc "The ID that is assigned to the {!type-data_source} during creation."]
}
[@@ocaml.doc
  "Represents the output of the [GetDataSource] operation. \n\n\
  \  The content consists of the detailed metadata and data file information and the current \
   status of the {!type-data_source}."]

type nonrec data_sources = data_source list [@@ocaml.doc ""]

type nonrec describe_data_sources_output = {
  next_token : string_type option;
      [@ocaml.doc
        "An ID of the next page in the paginated results that indicates at least one more page \
         follows."]
  results : data_sources option;
      [@ocaml.doc "A list of {!type-data_source} that meet the search criteria."]
}
[@@ocaml.doc
  "Represents the query results from a [DescribeDataSources] operation. The content is essentially \
   a list of {!type-data_source}."]

type nonrec data_source_filter_variable =
  | IAM_USER [@ocaml.doc ""]
  | DATA_URI [@ocaml.doc ""]
  | NAME [@ocaml.doc ""]
  | STATUS [@ocaml.doc ""]
  | LAST_UPDATED_AT [@ocaml.doc ""]
  | CREATED_AT [@ocaml.doc ""]
[@@ocaml.doc
  "A list of the variables to use in searching or filtering {!type-data_source}.\n\n\
  \ \n\
   {ul {- [CreatedAt] - Sets the search criteria to {!type-data_source} creation date.} {- \
   [Status] - Sets the search criteria to {!type-data_source} status.} {- [Name] - Sets the search \
   criteria to the contents of {!type-data_source} [Name].} {- [DataUri] - Sets the search \
   criteria to the URI of data files used to create the {!type-data_source}. The URI can identify \
   either a file or an Amazon Simple Storage Service (Amazon S3) bucket or directory.} {- \
   [IAMUser] - Sets the search criteria to the user account that invoked the {!type-data_source} \
   creation.}}\n\
  \  {b Note:} The variable names should match the variable names in the {!type-data_source}."]

type nonrec describe_data_sources_input = {
  limit : page_limit option;
      [@ocaml.doc "The maximum number of {!type-data_source} to include in the result."]
  next_token : string_type option; [@ocaml.doc "The ID of the page in the paginated results."]
  sort_order : sort_order option;
      [@ocaml.doc
        "A two-value parameter that determines the sequence of the resulting list of \
         {!type-data_source}.\n\n\
        \ \n\
         {ul {- [asc] - Arranges the list in ascending order (A-Z, 0-9).} {- [dsc] - Arranges the \
         list in descending order (Z-A, 9-0).}}\n\
        \ Results are sorted by {!type-describe_data_sources_input.filter_variable}."]
  prefix : comparator_value option;
      [@ocaml.doc
        "A string that is found at the beginning of a variable, such as [Name] or [Id].\n\n\
        \ For example, a {!type-data_source} could have the [Name] [2014-09-09-HolidayGiftMailer]. \
         To search for this {!type-data_source}, select [Name] for the \
         {!type-describe_data_sources_input.filter_variable} and any of the following strings for \
         the {!type-describe_data_sources_input.prefix}: \n\n\
        \ \n\
         {ul {- 2014-09} {- 2014-09-09} {- 2014-09-09-Holiday}}"]
  n_e : comparator_value option;
      [@ocaml.doc
        "The not equal to operator. The {!type-data_source} results will have \
         {!type-describe_data_sources_input.filter_variable} values not equal to the value \
         specified with {!type-describe_data_sources_input.n_e}."]
  l_e : comparator_value option;
      [@ocaml.doc
        "The less than or equal to operator. The {!type-data_source} results will have \
         {!type-describe_data_sources_input.filter_variable} values that are less than or equal to \
         the value specified with {!type-describe_data_sources_input.l_e}."]
  g_e : comparator_value option;
      [@ocaml.doc
        "The greater than or equal to operator. The {!type-data_source} results will have \
         {!type-describe_data_sources_input.filter_variable} values that are greater than or equal \
         to the value specified with {!type-describe_data_sources_input.g_e}."]
  l_t : comparator_value option;
      [@ocaml.doc
        "The less than operator. The {!type-data_source} results will have \
         {!type-describe_data_sources_input.filter_variable} values that are less than the value \
         specified with {!type-describe_data_sources_input.l_t}."]
  g_t : comparator_value option;
      [@ocaml.doc
        "The greater than operator. The {!type-data_source} results will have \
         {!type-describe_data_sources_input.filter_variable} values that are greater than the \
         value specified with {!type-describe_data_sources_input.g_t}."]
  e_q : comparator_value option;
      [@ocaml.doc
        "The equal to operator. The {!type-data_source} results will have \
         {!type-describe_data_sources_input.filter_variable} values that exactly match the value \
         specified with {!type-describe_data_sources_input.e_q}."]
  filter_variable : data_source_filter_variable option;
      [@ocaml.doc
        "Use one of the following variables to filter a list of {!type-data_source}:\n\n\
        \ \n\
         {ul {- [CreatedAt] - Sets the search criteria to {!type-data_source} creation dates.} {- \
         [Status] - Sets the search criteria to {!type-data_source} statuses.} {- [Name] - Sets \
         the search criteria to the contents of {!type-data_source} [Name].} {- [DataUri] - Sets \
         the search criteria to the URI of data files used to create the {!type-data_source}. The \
         URI can identify either a file or an Amazon Simple Storage Service (Amazon S3) bucket or \
         directory.} {- [IAMUser] - Sets the search criteria to the user account that invoked the \
         {!type-data_source} creation.}}"]
}
[@@ocaml.doc ""]

type nonrec batch_prediction = {
  invalid_record_count : long_type option; [@ocaml.doc ""]
  total_record_count : long_type option; [@ocaml.doc ""]
  started_at : epoch_time option; [@ocaml.doc ""]
  finished_at : epoch_time option; [@ocaml.doc ""]
  compute_time : long_type option; [@ocaml.doc ""]
  message : message option;
      [@ocaml.doc
        "A description of the most recent details about processing the batch prediction request."]
  output_uri : s3_url option;
      [@ocaml.doc
        "The location of an Amazon S3 bucket or directory to receive the operation results. The \
         following substrings are not allowed in the [s3 key] portion of the [outputURI] field: \
         ':', '//', '/./', '/../'."]
  status : entity_status option;
      [@ocaml.doc
        "The status of the {!type-batch_prediction}. This element can have one of the following \
         values:\n\n\
        \ \n\
         {ul {- [PENDING] - Amazon Machine Learning (Amazon ML) submitted a request to generate \
         predictions for a batch of observations.} {- [INPROGRESS] - The process is underway.} {- \
         [FAILED] - The request to perform a batch prediction did not run to completion. It is not \
         usable.} {- [COMPLETED] - The batch prediction process completed successfully.} {- \
         [DELETED] - The {!type-batch_prediction} is marked as deleted. It is not usable.}}"]
  name : entity_name option;
      [@ocaml.doc "A user-supplied name or description of the {!type-batch_prediction}."]
  last_updated_at : epoch_time option;
      [@ocaml.doc
        "The time of the most recent edit to the {!type-batch_prediction}. The time is expressed \
         in epoch time."]
  created_at : epoch_time option;
      [@ocaml.doc
        "The time that the {!type-batch_prediction} was created. The time is expressed in epoch \
         time."]
  created_by_iam_user : aws_user_arn option;
      [@ocaml.doc
        "The AWS user account that invoked the {!type-batch_prediction}. The account type can be \
         either an AWS root account or an AWS Identity and Access Management (IAM) user account."]
  input_data_location_s3 : s3_url option;
      [@ocaml.doc
        "The location of the data file or directory in Amazon Simple Storage Service (Amazon S3)."]
  batch_prediction_data_source_id : entity_id option;
      [@ocaml.doc
        "The ID of the {!type-data_source} that points to the group of observations to predict."]
  ml_model_id : entity_id option;
      [@ocaml.doc
        "The ID of the {!type-ml_model} that generated predictions for the \
         {!type-batch_prediction} request."]
  batch_prediction_id : entity_id option;
      [@ocaml.doc
        "The ID assigned to the {!type-batch_prediction} at creation. This value should be \
         identical to the value of the [BatchPredictionID] in the request."]
}
[@@ocaml.doc
  "Represents the output of a [GetBatchPrediction] operation.\n\n\
  \  The content consists of the detailed metadata, the status, and the data file information of a \
   [Batch Prediction]."]

type nonrec batch_predictions = batch_prediction list [@@ocaml.doc ""]

type nonrec describe_batch_predictions_output = {
  next_token : string_type option;
      [@ocaml.doc
        "The ID of the next page in the paginated results that indicates at least one more page \
         follows."]
  results : batch_predictions option;
      [@ocaml.doc "A list of {!type-batch_prediction} objects that meet the search criteria."]
}
[@@ocaml.doc
  "Represents the output of a [DescribeBatchPredictions] operation. The content is essentially a \
   list of {!type-batch_prediction}s."]

type nonrec batch_prediction_filter_variable =
  | DATA_URI [@ocaml.doc ""]
  | DATASOURCE_ID [@ocaml.doc ""]
  | ML_MODEL_ID [@ocaml.doc ""]
  | IAM_USER [@ocaml.doc ""]
  | NAME [@ocaml.doc ""]
  | STATUS [@ocaml.doc ""]
  | LAST_UPDATED_AT [@ocaml.doc ""]
  | CREATED_AT [@ocaml.doc ""]
[@@ocaml.doc
  "A list of the variables to use in searching or filtering {!type-batch_prediction}.\n\n\
  \ \n\
   {ul {- [CreatedAt] - Sets the search criteria to {!type-batch_prediction} creation date.} {- \
   [Status] - Sets the search criteria to {!type-batch_prediction} status.} {- [Name] - Sets the \
   search criteria to the contents of {!type-batch_prediction} [Name].} {- [IAMUser] - Sets the \
   search criteria to the user account that invoked the {!type-batch_prediction} creation.} {- \
   [MLModelId] - Sets the search criteria to the {!type-ml_model} used in the \
   {!type-batch_prediction}.} {- [DataSourceId] - Sets the search criteria to the \
   {!type-data_source} used in the {!type-batch_prediction}.} {- [DataURI] - Sets the search \
   criteria to the data file(s) used in the {!type-batch_prediction}. The URL can identify either \
   a file or an Amazon Simple Storage Service (Amazon S3) bucket or directory.}}"]

type nonrec describe_batch_predictions_input = {
  limit : page_limit option;
      [@ocaml.doc
        "The number of pages of information to include in the result. The range of acceptable \
         values is [1] through [100]. The default value is [100]."]
  next_token : string_type option; [@ocaml.doc "An ID of the page in the paginated results."]
  sort_order : sort_order option;
      [@ocaml.doc
        "A two-value parameter that determines the sequence of the resulting list of \
         {!type-ml_model}s.\n\n\
        \ \n\
         {ul {- [asc] - Arranges the list in ascending order (A-Z, 0-9).} {- [dsc] - Arranges the \
         list in descending order (Z-A, 9-0).}}\n\
        \ Results are sorted by {!type-describe_batch_predictions_input.filter_variable}."]
  prefix : comparator_value option;
      [@ocaml.doc
        "A string that is found at the beginning of a variable, such as [Name] or [Id].\n\n\
        \ For example, a [Batch Prediction] operation could have the [Name] \
         [2014-09-09-HolidayGiftMailer]. To search for this {!type-batch_prediction}, select \
         [Name] for the {!type-describe_batch_predictions_input.filter_variable} and any of the \
         following strings for the {!type-describe_batch_predictions_input.prefix}: \n\n\
        \ \n\
         {ul {- 2014-09} {- 2014-09-09} {- 2014-09-09-Holiday}}"]
  n_e : comparator_value option;
      [@ocaml.doc
        "The not equal to operator. The {!type-batch_prediction} results will have \
         {!type-describe_batch_predictions_input.filter_variable} values not equal to the value \
         specified with {!type-describe_batch_predictions_input.n_e}."]
  l_e : comparator_value option;
      [@ocaml.doc
        "The less than or equal to operator. The {!type-batch_prediction} results will have \
         {!type-describe_batch_predictions_input.filter_variable} values that are less than or \
         equal to the value specified with {!type-describe_batch_predictions_input.l_e}."]
  g_e : comparator_value option;
      [@ocaml.doc
        "The greater than or equal to operator. The {!type-batch_prediction} results will have \
         {!type-describe_batch_predictions_input.filter_variable} values that are greater than or \
         equal to the value specified with {!type-describe_batch_predictions_input.g_e}."]
  l_t : comparator_value option;
      [@ocaml.doc
        "The less than operator. The {!type-batch_prediction} results will have \
         {!type-describe_batch_predictions_input.filter_variable} values that are less than the \
         value specified with {!type-describe_batch_predictions_input.l_t}."]
  g_t : comparator_value option;
      [@ocaml.doc
        "The greater than operator. The {!type-batch_prediction} results will have \
         {!type-describe_batch_predictions_input.filter_variable} values that are greater than the \
         value specified with {!type-describe_batch_predictions_input.g_t}."]
  e_q : comparator_value option;
      [@ocaml.doc
        "The equal to operator. The {!type-batch_prediction} results will have \
         {!type-describe_batch_predictions_input.filter_variable} values that exactly match the \
         value specified with {!type-describe_batch_predictions_input.e_q}."]
  filter_variable : batch_prediction_filter_variable option;
      [@ocaml.doc
        "Use one of the following variables to filter a list of {!type-batch_prediction}:\n\n\
        \ \n\
         {ul {- [CreatedAt] - Sets the search criteria to the {!type-batch_prediction} creation \
         date.} {- [Status] - Sets the search criteria to the {!type-batch_prediction} status.} {- \
         [Name] - Sets the search criteria to the contents of the {!type-batch_prediction}   \
         [Name].} {- [IAMUser] - Sets the search criteria to the user account that invoked the \
         {!type-batch_prediction} creation.} {- [MLModelId] - Sets the search criteria to the \
         {!type-ml_model} used in the {!type-batch_prediction}.} {- [DataSourceId] - Sets the \
         search criteria to the {!type-data_source} used in the {!type-batch_prediction}.} {- \
         [DataURI] - Sets the search criteria to the data file(s) used in the \
         {!type-batch_prediction}. The URL can identify either a file or an Amazon Simple Storage \
         Solution (Amazon S3) bucket or directory.}}"]
}
[@@ocaml.doc ""]

type nonrec delete_tags_output = {
  resource_type : taggable_resource_type option;
      [@ocaml.doc "The type of the ML object from which tags were deleted."]
  resource_id : entity_id option;
      [@ocaml.doc "The ID of the ML object from which tags were deleted."]
}
[@@ocaml.doc "Amazon ML returns the following elements."]

type nonrec delete_tags_input = {
  resource_type : taggable_resource_type; [@ocaml.doc "The type of the tagged ML object."]
  resource_id : entity_id;
      [@ocaml.doc "The ID of the tagged ML object. For example, [exampleModelId]."]
  tag_keys : tag_key_list; [@ocaml.doc "One or more tags to delete."]
}
[@@ocaml.doc ""]

type nonrec delete_realtime_endpoint_output = {
  realtime_endpoint_info : realtime_endpoint_info option;
      [@ocaml.doc "The endpoint information of the {!type-ml_model}"]
  ml_model_id : entity_id option;
      [@ocaml.doc
        "A user-supplied ID that uniquely identifies the {!type-ml_model}. This value should be \
         identical to the value of the {!type-delete_realtime_endpoint_output.ml_model_id} in the \
         request."]
}
[@@ocaml.doc
  "Represents the output of an [DeleteRealtimeEndpoint] operation.\n\n\
  \ The result contains the {!type-delete_realtime_endpoint_output.ml_model_id} and the endpoint \
   information for the {!type-ml_model}."]

type nonrec delete_realtime_endpoint_input = {
  ml_model_id : entity_id; [@ocaml.doc "The ID assigned to the {!type-ml_model} during creation."]
}
[@@ocaml.doc ""]

type nonrec delete_ml_model_output = {
  ml_model_id : entity_id option;
      [@ocaml.doc
        "A user-supplied ID that uniquely identifies the {!type-ml_model}. This value should be \
         identical to the value of the [MLModelID] in the request."]
}
[@@ocaml.doc
  "Represents the output of a [DeleteMLModel] operation.\n\n\
  \ You can use the [GetMLModel] operation and check the value of the [Status] parameter to see \
   whether an {!type-ml_model} is marked as [DELETED]."]

type nonrec delete_ml_model_input = {
  ml_model_id : entity_id;
      [@ocaml.doc "A user-supplied ID that uniquely identifies the {!type-ml_model}."]
}
[@@ocaml.doc ""]

type nonrec delete_evaluation_output = {
  evaluation_id : entity_id option;
      [@ocaml.doc
        "A user-supplied ID that uniquely identifies the {!type-evaluation}. This value should be \
         identical to the value of the {!type-delete_evaluation_output.evaluation_id} in the \
         request."]
}
[@@ocaml.doc
  "Represents the output of a [DeleteEvaluation] operation. The output indicates that Amazon \
   Machine Learning (Amazon ML) received the request.\n\n\
  \ You can use the [GetEvaluation] operation and check the value of the [Status] parameter to see \
   whether an {!type-evaluation} is marked as [DELETED]."]

type nonrec delete_evaluation_input = {
  evaluation_id : entity_id;
      [@ocaml.doc "A user-supplied ID that uniquely identifies the {!type-evaluation} to delete."]
}
[@@ocaml.doc ""]

type nonrec delete_data_source_output = {
  data_source_id : entity_id option;
      [@ocaml.doc
        "A user-supplied ID that uniquely identifies the {!type-data_source}. This value should be \
         identical to the value of the [DataSourceID] in the request."]
}
[@@ocaml.doc "Represents the output of a [DeleteDataSource] operation."]

type nonrec delete_data_source_input = {
  data_source_id : entity_id;
      [@ocaml.doc "A user-supplied ID that uniquely identifies the {!type-data_source}."]
}
[@@ocaml.doc ""]

type nonrec delete_batch_prediction_output = {
  batch_prediction_id : entity_id option;
      [@ocaml.doc
        "A user-supplied ID that uniquely identifies the {!type-batch_prediction}. This value \
         should be identical to the value of the [BatchPredictionID] in the request."]
}
[@@ocaml.doc
  "Represents the output of a [DeleteBatchPrediction] operation.\n\n\
  \ You can use the [GetBatchPrediction] operation and check the value of the [Status] parameter \
   to see whether a {!type-batch_prediction} is marked as [DELETED]."]

type nonrec delete_batch_prediction_input = {
  batch_prediction_id : entity_id;
      [@ocaml.doc "A user-supplied ID that uniquely identifies the {!type-batch_prediction}."]
}
[@@ocaml.doc ""]

type nonrec create_realtime_endpoint_output = {
  realtime_endpoint_info : realtime_endpoint_info option;
      [@ocaml.doc "The endpoint information of the {!type-ml_model}"]
  ml_model_id : entity_id option;
      [@ocaml.doc
        "A user-supplied ID that uniquely identifies the {!type-ml_model}. This value should be \
         identical to the value of the {!type-create_realtime_endpoint_output.ml_model_id} in the \
         request."]
}
[@@ocaml.doc
  "Represents the output of an [CreateRealtimeEndpoint] operation.\n\n\
  \ The result contains the {!type-create_realtime_endpoint_output.ml_model_id} and the endpoint \
   information for the {!type-ml_model}.\n\n\
  \  {b Note:} The endpoint information includes the URI of the {!type-ml_model}; that is, the \
   location to send online prediction requests for the specified {!type-ml_model}."]

type nonrec create_realtime_endpoint_input = {
  ml_model_id : entity_id; [@ocaml.doc "The ID assigned to the {!type-ml_model} during creation."]
}
[@@ocaml.doc ""]

type nonrec create_ml_model_output = {
  ml_model_id : entity_id option;
      [@ocaml.doc
        "A user-supplied ID that uniquely identifies the {!type-ml_model}. This value should be \
         identical to the value of the {!type-create_ml_model_output.ml_model_id} in the request."]
}
[@@ocaml.doc
  "Represents the output of a [CreateMLModel] operation, and is an acknowledgement that Amazon ML \
   received the request.\n\n\
  \ The [CreateMLModel] operation is asynchronous. You can poll for status updates by using the \
   [GetMLModel] operation and checking the [Status] parameter."]

type nonrec create_ml_model_input = {
  recipe_uri : s3_url option;
      [@ocaml.doc
        "The Amazon Simple Storage Service (Amazon S3) location and file name that contains the \
         {!type-ml_model} recipe. You must specify either the recipe or its URI. If you don't \
         specify a recipe or its URI, Amazon ML creates a default."]
  recipe : recipe option;
      [@ocaml.doc
        "The data recipe for creating the {!type-ml_model}. You must specify either the recipe or \
         its URI. If you don't specify a recipe or its URI, Amazon ML creates a default."]
  training_data_source_id : entity_id;
      [@ocaml.doc "The {!type-data_source} that points to the training data."]
  parameters : training_parameters option;
      [@ocaml.doc
        "A list of the training parameters in the {!type-ml_model}. The list is implemented as a \
         map of key-value pairs.\n\n\
        \ The following is the current set of training parameters:\n\n\
        \ \n\
         {ul {- [sgd.maxMLModelSizeInBytes] - The maximum allowed size of the model. Depending on \
         the input data, the size of the model might affect its performance.\n\n\
        \  The value is an integer that ranges from [100000] to [2147483648]. The default value is \
         [33554432].} {- [sgd.maxPasses] - The number of times that the training process traverses \
         the observations to build the {!type-ml_model}. The value is an integer that ranges from \
         [1] to [10000]. The default value is [10].} {- [sgd.shuffleType] - Whether Amazon ML \
         shuffles the training data. Shuffling the data improves a model's ability to find the \
         optimal solution for a variety of data types. The valid values are [auto] and [none]. The \
         default value is [none]. We strongly recommend that you shuffle your data.} {- \
         [sgd.l1RegularizationAmount] - The coefficient regularization L1 norm. It controls \
         overfitting the data by penalizing large coefficients. This tends to drive coefficients \
         to zero, resulting in a sparse feature set. If you use this parameter, start by \
         specifying a small value, such as [1.0E-08].\n\n\
        \ The value is a double that ranges from [0] to [MAX_DOUBLE]. The default is to not use L1 \
         normalization. This parameter can't be used when [L2] is specified. Use this parameter \
         sparingly.} {- [sgd.l2RegularizationAmount] - The coefficient regularization L2 norm. It \
         controls overfitting the data by penalizing large coefficients. This tends to drive \
         coefficients to small, nonzero values. If you use this parameter, start by specifying a \
         small value, such as [1.0E-08].\n\n\
        \ The value is a double that ranges from [0] to [MAX_DOUBLE]. The default is to not use L2 \
         normalization. This parameter can't be used when [L1] is specified. Use this parameter \
         sparingly.}}"]
  ml_model_type : ml_model_type;
      [@ocaml.doc
        "The category of supervised learning that this {!type-ml_model} will address. Choose from \
         the following types:\n\n\
        \ \n\
         {ul {- Choose [REGRESSION] if the {!type-ml_model} will be used to predict a numeric \
         value.} {- Choose [BINARY] if the {!type-ml_model} result has two possible values.} {- \
         Choose [MULTICLASS] if the {!type-ml_model} result has a limited number of values.}}\n\
        \  For more information, see the {{: \
         https://docs.aws.amazon.com/machine-learning/latest/dg }Amazon Machine Learning Developer \
         Guide}."]
  ml_model_name : entity_name option;
      [@ocaml.doc "A user-supplied name or description of the {!type-ml_model}."]
  ml_model_id : entity_id;
      [@ocaml.doc "A user-supplied ID that uniquely identifies the {!type-ml_model}."]
}
[@@ocaml.doc ""]

type nonrec create_evaluation_output = {
  evaluation_id : entity_id option;
      [@ocaml.doc
        "The user-supplied ID that uniquely identifies the {!type-evaluation}. This value should \
         be identical to the value of the {!type-create_evaluation_output.evaluation_id} in the \
         request."]
}
[@@ocaml.doc
  "Represents the output of a [CreateEvaluation] operation, and is an acknowledgement that Amazon \
   ML received the request.\n\n\
  \  [CreateEvaluation] operation is asynchronous. You can poll for status updates by using the \
   [GetEvcaluation] operation and checking the [Status] parameter."]

type nonrec create_evaluation_input = {
  evaluation_data_source_id : entity_id;
      [@ocaml.doc
        "The ID of the {!type-data_source} for the evaluation. The schema of the \
         {!type-data_source} must match the schema used to create the {!type-ml_model}."]
  ml_model_id : entity_id;
      [@ocaml.doc
        "The ID of the {!type-ml_model} to evaluate.\n\n\
        \ The schema used in creating the {!type-ml_model} must match the schema of the \
         {!type-data_source} used in the {!type-evaluation}."]
  evaluation_name : entity_name option;
      [@ocaml.doc "A user-supplied name or description of the {!type-evaluation}."]
  evaluation_id : entity_id;
      [@ocaml.doc "A user-supplied ID that uniquely identifies the {!type-evaluation}."]
}
[@@ocaml.doc ""]

type nonrec create_data_source_from_s3_output = {
  data_source_id : entity_id option;
      [@ocaml.doc
        "A user-supplied ID that uniquely identifies the {!type-data_source}. This value should be \
         identical to the value of the [DataSourceID] in the request."]
}
[@@ocaml.doc
  "Represents the output of a [CreateDataSourceFromS3] operation, and is an acknowledgement that \
   Amazon ML received the request.\n\n\
  \ The [CreateDataSourceFromS3] operation is asynchronous. You can poll for updates by using the \
   [GetBatchPrediction] operation and checking the [Status] parameter."]

type nonrec create_data_source_from_s3_input = {
  compute_statistics : compute_statistics option;
      [@ocaml.doc
        "The compute statistics for a {!type-data_source}. The statistics are generated from the \
         observation data referenced by a {!type-data_source}. Amazon ML uses the statistics \
         internally during {!type-ml_model} training. This parameter must be set to [true] if the \
         DataSource needs to be used for {!type-ml_model} training."]
  data_spec : s3_data_spec;
      [@ocaml.doc
        "The data specification of a {!type-data_source}:\n\n\
        \ \n\
         {ul {- DataLocationS3 - The Amazon S3 location of the observation data.} {- \
         DataSchemaLocationS3 - The Amazon S3 location of the {!type-data_schema}.} {- DataSchema \
         - A JSON string representing the schema. This is not required if [DataSchemaUri] is \
         specified.} {- DataRearrangement - A JSON string that represents the splitting and \
         rearrangement requirements for the [Datasource]. \n\n\
        \  Sample - [ \"{\\\"splitting\\\":{\\\"percentBegin\\\":10,\\\"percentEnd\\\":60}}\"]}}"]
  data_source_name : entity_name option;
      [@ocaml.doc "A user-supplied name or description of the {!type-data_source}."]
  data_source_id : entity_id;
      [@ocaml.doc "A user-supplied identifier that uniquely identifies the {!type-data_source}."]
}
[@@ocaml.doc ""]

type nonrec create_data_source_from_redshift_output = {
  data_source_id : entity_id option;
      [@ocaml.doc
        "A user-supplied ID that uniquely identifies the datasource. This value should be \
         identical to the value of the [DataSourceID] in the request."]
}
[@@ocaml.doc
  "Represents the output of a [CreateDataSourceFromRedshift] operation, and is an acknowledgement \
   that Amazon ML received the request.\n\n\
  \ The [CreateDataSourceFromRedshift] operation is asynchronous. You can poll for updates by \
   using the [GetBatchPrediction] operation and checking the [Status] parameter."]

type nonrec create_data_source_from_redshift_input = {
  compute_statistics : compute_statistics option;
      [@ocaml.doc
        "The compute statistics for a {!type-data_source}. The statistics are generated from the \
         observation data referenced by a {!type-data_source}. Amazon ML uses the statistics \
         internally during {!type-ml_model} training. This parameter must be set to [true] if the \
         {!type-data_source} needs to be used for {!type-ml_model} training."]
  role_ar_n : role_ar_n;
      [@ocaml.doc
        "A fully specified role Amazon Resource Name (ARN). Amazon ML assumes the role on behalf \
         of the user to create the following:\n\n\
        \ \n\
         {ul {- A security group to allow Amazon ML to execute the [SelectSqlQuery] query on an \
         Amazon Redshift cluster} {- An Amazon S3 bucket policy to grant Amazon ML read/write \
         permissions on the [S3StagingLocation]}}"]
  data_spec : redshift_data_spec;
      [@ocaml.doc
        "The data specification of an Amazon Redshift {!type-data_source}:\n\n\
        \ \n\
         {ul {- DatabaseInformation -\n\n\
        \ \n\
         {ul {- [DatabaseName] - The name of the Amazon Redshift database.} {- [ \
         ClusterIdentifier] - The unique ID for the Amazon Redshift cluster.}}} {- \
         DatabaseCredentials - The AWS Identity and Access Management (IAM) credentials that are \
         used to connect to the Amazon Redshift database.} {- SelectSqlQuery - The query that is \
         used to retrieve the observation data for the [Datasource].} {- S3StagingLocation - The \
         Amazon Simple Storage Service (Amazon S3) location for staging Amazon Redshift data. The \
         data retrieved from Amazon Redshift using the [SelectSqlQuery] query is stored in this \
         location.} {- DataSchemaUri - The Amazon S3 location of the {!type-data_schema}.} {- \
         DataSchema - A JSON string representing the schema. This is not required if \
         [DataSchemaUri] is specified.} {- DataRearrangement - A JSON string that represents the \
         splitting and rearrangement requirements for the {!type-data_source}.\n\n\
        \  Sample - [ \"{\\\"splitting\\\":{\\\"percentBegin\\\":10,\\\"percentEnd\\\":60}}\"]}}"]
  data_source_name : entity_name option;
      [@ocaml.doc "A user-supplied name or description of the {!type-data_source}."]
  data_source_id : entity_id;
      [@ocaml.doc "A user-supplied ID that uniquely identifies the {!type-data_source}."]
}
[@@ocaml.doc ""]

type nonrec create_data_source_from_rds_output = {
  data_source_id : entity_id option;
      [@ocaml.doc
        "A user-supplied ID that uniquely identifies the datasource. This value should be \
         identical to the value of the [DataSourceID] in the request."]
}
[@@ocaml.doc
  "Represents the output of a [CreateDataSourceFromRDS] operation, and is an acknowledgement that \
   Amazon ML received the request.\n\n\
  \ The [CreateDataSourceFromRDS]> operation is asynchronous. You can poll for updates by using \
   the [GetBatchPrediction] operation and checking the [Status] parameter. You can inspect the \
   {!type-message} when [Status] shows up as [FAILED]. You can also check the progress of the copy \
   operation by going to the [DataPipeline] console and looking up the pipeline using the \
   [pipelineId ] from the describe call."]

type nonrec create_data_source_from_rds_input = {
  compute_statistics : compute_statistics option;
      [@ocaml.doc
        "The compute statistics for a {!type-data_source}. The statistics are generated from the \
         observation data referenced by a {!type-data_source}. Amazon ML uses the statistics \
         internally during {!type-ml_model} training. This parameter must be set to [true] if the \
         DataSource needs to be used for {!type-ml_model} training."]
  role_ar_n : role_ar_n;
      [@ocaml.doc
        "The role that Amazon ML assumes on behalf of the user to create and activate a data \
         pipeline in the user's account and copy data using the [SelectSqlQuery] query from Amazon \
         RDS to Amazon S3."]
  rds_data : rds_data_spec;
      [@ocaml.doc
        "The data specification of an Amazon RDS {!type-data_source}:\n\n\
        \ \n\
         {ul {- DatabaseInformation -\n\n\
        \ \n\
         {ul {- [DatabaseName] - The name of the Amazon RDS database.} {- [InstanceIdentifier ] - \
         A unique identifier for the Amazon RDS database instance.}}} {- DatabaseCredentials - AWS \
         Identity and Access Management (IAM) credentials that are used to connect to the Amazon \
         RDS database.} {- ResourceRole - A role (DataPipelineDefaultResourceRole) assumed by an \
         EC2 instance to carry out the copy task from Amazon RDS to Amazon Simple Storage Service \
         (Amazon S3). For more information, see {{: \
         https://docs.aws.amazon.com/datapipeline/latest/DeveloperGuide/dp-iam-roles.html }Role \
         templates} for data pipelines.} {- ServiceRole - A role (DataPipelineDefaultRole) assumed \
         by the AWS Data Pipeline service to monitor the progress of the copy task from Amazon RDS \
         to Amazon S3. For more information, see {{: \
         https://docs.aws.amazon.com/datapipeline/latest/DeveloperGuide/dp-iam-roles.html }Role \
         templates} for data pipelines.} {- SecurityInfo - The security information to use to \
         access an RDS DB instance. You need to set up appropriate ingress rules for the security \
         entity IDs provided to allow access to the Amazon RDS instance. Specify a \\[[SubnetId], \
         [SecurityGroupIds]\\] pair for a VPC-based RDS DB instance.} {- SelectSqlQuery - A query \
         that is used to retrieve the observation data for the [Datasource].} {- S3StagingLocation \
         - The Amazon S3 location for staging Amazon RDS data. The data retrieved from Amazon RDS \
         using [SelectSqlQuery] is stored in this location.} {- DataSchemaUri - The Amazon S3 \
         location of the {!type-data_schema}.} {- DataSchema - A JSON string representing the \
         schema. This is not required if [DataSchemaUri] is specified.} {- DataRearrangement - A \
         JSON string that represents the splitting and rearrangement requirements for the \
         [Datasource]. \n\n\
        \  Sample - [ \"{\\\"splitting\\\":{\\\"percentBegin\\\":10,\\\"percentEnd\\\":60}}\"]}}"]
  data_source_name : entity_name option;
      [@ocaml.doc "A user-supplied name or description of the {!type-data_source}."]
  data_source_id : entity_id;
      [@ocaml.doc
        "A user-supplied ID that uniquely identifies the {!type-data_source}. Typically, an Amazon \
         Resource Number (ARN) becomes the ID for a {!type-data_source}."]
}
[@@ocaml.doc ""]

type nonrec create_batch_prediction_output = {
  batch_prediction_id : entity_id option;
      [@ocaml.doc
        "A user-supplied ID that uniquely identifies the {!type-batch_prediction}. This value is \
         identical to the value of the {!type-create_batch_prediction_output.batch_prediction_id} \
         in the request."]
}
[@@ocaml.doc
  "Represents the output of a [CreateBatchPrediction] operation, and is an acknowledgement that \
   Amazon ML received the request.\n\n\
  \ The [CreateBatchPrediction] operation is asynchronous. You can poll for status updates by \
   using the [>GetBatchPrediction] operation and checking the [Status] parameter of the result."]

type nonrec create_batch_prediction_input = {
  output_uri : s3_url;
      [@ocaml.doc
        "The location of an Amazon Simple Storage Service (Amazon S3) bucket or directory to store \
         the batch prediction results. The following substrings are not allowed in the [s3 key] \
         portion of the [outputURI] field: ':', '//', '/./', '/../'.\n\n\
        \ Amazon ML needs permissions to store and retrieve the logs on your behalf. For \
         information about how to set permissions, see the {{: \
         https://docs.aws.amazon.com/machine-learning/latest/dg }Amazon Machine Learning Developer \
         Guide}."]
  batch_prediction_data_source_id : entity_id;
      [@ocaml.doc
        "The ID of the {!type-data_source} that points to the group of observations to predict."]
  ml_model_id : entity_id;
      [@ocaml.doc
        "The ID of the {!type-ml_model} that will generate predictions for the group of \
         observations."]
  batch_prediction_name : entity_name option;
      [@ocaml.doc
        "A user-supplied name or description of the {!type-batch_prediction}. \
         {!type-create_batch_prediction_input.batch_prediction_name} can only use the UTF-8 \
         character set."]
  batch_prediction_id : entity_id;
      [@ocaml.doc "A user-supplied ID that uniquely identifies the {!type-batch_prediction}."]
}
[@@ocaml.doc ""]

type nonrec add_tags_output = {
  resource_type : taggable_resource_type option;
      [@ocaml.doc "The type of the ML object that was tagged."]
  resource_id : entity_id option; [@ocaml.doc "The ID of the ML object that was tagged."]
}
[@@ocaml.doc "Amazon ML returns the following elements."]

type nonrec add_tags_input = {
  resource_type : taggable_resource_type; [@ocaml.doc "The type of the ML object to tag."]
  resource_id : entity_id;
      [@ocaml.doc "The ID of the ML object to tag. For example, [exampleModelId]."]
  tags : tag_list;
      [@ocaml.doc
        "The key-value pairs to use to create tags. If you specify a key without specifying a \
         value, Amazon ML creates a tag with the specified key and a value of null."]
}
[@@ocaml.doc ""]
