[@@@ocaml.text
"Definition of the public APIs exposed by Amazon Machine Learning\n\n\
 Machine Learning client library built on EIO."]

open Types

(** {1:types Types} *)

module Types = Types

(** {1:builders Builders} *)

val make_update_ml_model_output : ?ml_model_id:entity_id -> unit -> update_ml_model_output

val make_update_ml_model_input :
  ?score_threshold:score_threshold ->
  ?ml_model_name:entity_name ->
  ml_model_id:entity_id ->
  unit ->
  update_ml_model_input

val make_update_evaluation_output : ?evaluation_id:entity_id -> unit -> update_evaluation_output

val make_update_evaluation_input :
  evaluation_name:entity_name -> evaluation_id:entity_id -> unit -> update_evaluation_input

val make_update_data_source_output : ?data_source_id:entity_id -> unit -> update_data_source_output

val make_update_data_source_input :
  data_source_name:entity_name -> data_source_id:entity_id -> unit -> update_data_source_input

val make_update_batch_prediction_output :
  ?batch_prediction_id:entity_id -> unit -> update_batch_prediction_output

val make_update_batch_prediction_input :
  batch_prediction_name:entity_name ->
  batch_prediction_id:entity_id ->
  unit ->
  update_batch_prediction_input

val make_tag : ?value:tag_value -> ?key:tag_key -> unit -> tag

val make_s3_data_spec :
  ?data_schema_location_s3:s3_url ->
  ?data_schema:data_schema ->
  ?data_rearrangement:data_rearrangement ->
  data_location_s3:s3_url ->
  unit ->
  s3_data_spec

val make_redshift_database :
  cluster_identifier:redshift_cluster_identifier ->
  database_name:redshift_database_name ->
  unit ->
  redshift_database

val make_redshift_metadata :
  ?select_sql_query:redshift_select_sql_query ->
  ?database_user_name:redshift_database_username ->
  ?redshift_database:redshift_database ->
  unit ->
  redshift_metadata

val make_redshift_database_credentials :
  password:redshift_database_password ->
  username:redshift_database_username ->
  unit ->
  redshift_database_credentials

val make_redshift_data_spec :
  ?data_schema_uri:s3_url ->
  ?data_schema:data_schema ->
  ?data_rearrangement:data_rearrangement ->
  s3_staging_location:s3_url ->
  database_credentials:redshift_database_credentials ->
  select_sql_query:redshift_select_sql_query ->
  database_information:redshift_database ->
  unit ->
  redshift_data_spec

val make_realtime_endpoint_info :
  ?endpoint_status:realtime_endpoint_status ->
  ?endpoint_url:vip_ur_l ->
  ?created_at:epoch_time ->
  ?peak_requests_per_second:integer_type ->
  unit ->
  realtime_endpoint_info

val make_rds_database :
  database_name:rds_database_name ->
  instance_identifier:rds_instance_identifier ->
  unit ->
  rds_database

val make_rds_metadata :
  ?data_pipeline_id:edp_pipeline_id ->
  ?service_role:edp_service_role ->
  ?resource_role:edp_resource_role ->
  ?select_sql_query:rds_select_sql_query ->
  ?database_user_name:rds_database_username ->
  ?database:rds_database ->
  unit ->
  rds_metadata

val make_rds_database_credentials :
  password:rds_database_password ->
  username:rds_database_username ->
  unit ->
  rds_database_credentials

val make_rds_data_spec :
  ?data_schema_uri:s3_url ->
  ?data_schema:data_schema ->
  ?data_rearrangement:data_rearrangement ->
  security_group_ids:edp_security_group_ids ->
  subnet_id:edp_subnet_id ->
  service_role:edp_service_role ->
  resource_role:edp_resource_role ->
  s3_staging_location:s3_url ->
  database_credentials:rds_database_credentials ->
  select_sql_query:rds_select_sql_query ->
  database_information:rds_database ->
  unit ->
  rds_data_spec

val make_prediction :
  ?details:details_map ->
  ?predicted_scores:score_value_per_label_map ->
  ?predicted_value:float_label ->
  ?predicted_label:label ->
  unit ->
  prediction

val make_predict_output : ?prediction:prediction -> unit -> predict_output

val make_predict_input :
  predict_endpoint:vip_ur_l -> record:record -> ml_model_id:entity_id -> unit -> predict_input

val make_performance_metrics :
  ?properties:performance_metrics_properties -> unit -> performance_metrics

val make_ml_model :
  ?started_at:epoch_time ->
  ?finished_at:epoch_time ->
  ?compute_time:long_type ->
  ?message:message ->
  ?score_threshold_last_updated_at:epoch_time ->
  ?score_threshold:score_threshold ->
  ?ml_model_type:ml_model_type ->
  ?algorithm:algorithm ->
  ?input_data_location_s3:s3_url ->
  ?training_parameters:training_parameters ->
  ?endpoint_info:realtime_endpoint_info ->
  ?size_in_bytes:long_type ->
  ?status:entity_status ->
  ?name:ml_model_name ->
  ?last_updated_at:epoch_time ->
  ?created_at:epoch_time ->
  ?created_by_iam_user:aws_user_arn ->
  ?training_data_source_id:entity_id ->
  ?ml_model_id:entity_id ->
  unit ->
  ml_model

val make_get_ml_model_output :
  ?schema:data_schema ->
  ?recipe:recipe ->
  ?started_at:epoch_time ->
  ?finished_at:epoch_time ->
  ?compute_time:long_type ->
  ?message:message ->
  ?log_uri:presigned_s3_url ->
  ?score_threshold_last_updated_at:epoch_time ->
  ?score_threshold:score_threshold ->
  ?ml_model_type:ml_model_type ->
  ?input_data_location_s3:s3_url ->
  ?training_parameters:training_parameters ->
  ?endpoint_info:realtime_endpoint_info ->
  ?size_in_bytes:long_type ->
  ?status:entity_status ->
  ?name:ml_model_name ->
  ?last_updated_at:epoch_time ->
  ?created_at:epoch_time ->
  ?created_by_iam_user:aws_user_arn ->
  ?training_data_source_id:entity_id ->
  ?ml_model_id:entity_id ->
  unit ->
  get_ml_model_output

val make_get_ml_model_input :
  ?verbose:verbose -> ml_model_id:entity_id -> unit -> get_ml_model_input

val make_get_evaluation_output :
  ?started_at:epoch_time ->
  ?finished_at:epoch_time ->
  ?compute_time:long_type ->
  ?message:message ->
  ?log_uri:presigned_s3_url ->
  ?performance_metrics:performance_metrics ->
  ?status:entity_status ->
  ?name:entity_name ->
  ?last_updated_at:epoch_time ->
  ?created_at:epoch_time ->
  ?created_by_iam_user:aws_user_arn ->
  ?input_data_location_s3:s3_url ->
  ?evaluation_data_source_id:entity_id ->
  ?ml_model_id:entity_id ->
  ?evaluation_id:entity_id ->
  unit ->
  get_evaluation_output

val make_get_evaluation_input : evaluation_id:entity_id -> unit -> get_evaluation_input

val make_get_data_source_output :
  ?data_source_schema:data_schema ->
  ?started_at:epoch_time ->
  ?finished_at:epoch_time ->
  ?compute_time:long_type ->
  ?compute_statistics:compute_statistics ->
  ?role_ar_n:role_ar_n ->
  ?rds_metadata:rds_metadata ->
  ?redshift_metadata:redshift_metadata ->
  ?message:message ->
  ?log_uri:presigned_s3_url ->
  ?status:entity_status ->
  ?name:entity_name ->
  ?number_of_files:long_type ->
  ?data_size_in_bytes:long_type ->
  ?last_updated_at:epoch_time ->
  ?created_at:epoch_time ->
  ?created_by_iam_user:aws_user_arn ->
  ?data_rearrangement:data_rearrangement ->
  ?data_location_s3:s3_url ->
  ?data_source_id:entity_id ->
  unit ->
  get_data_source_output

val make_get_data_source_input :
  ?verbose:verbose -> data_source_id:entity_id -> unit -> get_data_source_input

val make_get_batch_prediction_output :
  ?invalid_record_count:long_type ->
  ?total_record_count:long_type ->
  ?started_at:epoch_time ->
  ?finished_at:epoch_time ->
  ?compute_time:long_type ->
  ?message:message ->
  ?log_uri:presigned_s3_url ->
  ?output_uri:s3_url ->
  ?status:entity_status ->
  ?name:entity_name ->
  ?last_updated_at:epoch_time ->
  ?created_at:epoch_time ->
  ?created_by_iam_user:aws_user_arn ->
  ?input_data_location_s3:s3_url ->
  ?batch_prediction_data_source_id:entity_id ->
  ?ml_model_id:entity_id ->
  ?batch_prediction_id:entity_id ->
  unit ->
  get_batch_prediction_output

val make_get_batch_prediction_input :
  batch_prediction_id:entity_id -> unit -> get_batch_prediction_input

val make_evaluation :
  ?started_at:epoch_time ->
  ?finished_at:epoch_time ->
  ?compute_time:long_type ->
  ?message:message ->
  ?performance_metrics:performance_metrics ->
  ?status:entity_status ->
  ?name:entity_name ->
  ?last_updated_at:epoch_time ->
  ?created_at:epoch_time ->
  ?created_by_iam_user:aws_user_arn ->
  ?input_data_location_s3:s3_url ->
  ?evaluation_data_source_id:entity_id ->
  ?ml_model_id:entity_id ->
  ?evaluation_id:entity_id ->
  unit ->
  evaluation

val make_describe_tags_output :
  ?tags:tag_list ->
  ?resource_type:taggable_resource_type ->
  ?resource_id:entity_id ->
  unit ->
  describe_tags_output

val make_describe_tags_input :
  resource_type:taggable_resource_type -> resource_id:entity_id -> unit -> describe_tags_input

val make_describe_ml_models_output :
  ?next_token:string_type -> ?results:ml_models -> unit -> describe_ml_models_output

val make_describe_ml_models_input :
  ?limit:page_limit ->
  ?next_token:string_type ->
  ?sort_order:sort_order ->
  ?prefix:comparator_value ->
  ?n_e:comparator_value ->
  ?l_e:comparator_value ->
  ?g_e:comparator_value ->
  ?l_t:comparator_value ->
  ?g_t:comparator_value ->
  ?e_q:comparator_value ->
  ?filter_variable:ml_model_filter_variable ->
  unit ->
  describe_ml_models_input

val make_describe_evaluations_output :
  ?next_token:string_type -> ?results:evaluations -> unit -> describe_evaluations_output

val make_describe_evaluations_input :
  ?limit:page_limit ->
  ?next_token:string_type ->
  ?sort_order:sort_order ->
  ?prefix:comparator_value ->
  ?n_e:comparator_value ->
  ?l_e:comparator_value ->
  ?g_e:comparator_value ->
  ?l_t:comparator_value ->
  ?g_t:comparator_value ->
  ?e_q:comparator_value ->
  ?filter_variable:evaluation_filter_variable ->
  unit ->
  describe_evaluations_input

val make_data_source :
  ?started_at:epoch_time ->
  ?finished_at:epoch_time ->
  ?compute_time:long_type ->
  ?compute_statistics:compute_statistics ->
  ?role_ar_n:role_ar_n ->
  ?rds_metadata:rds_metadata ->
  ?redshift_metadata:redshift_metadata ->
  ?message:message ->
  ?status:entity_status ->
  ?name:entity_name ->
  ?number_of_files:long_type ->
  ?data_size_in_bytes:long_type ->
  ?last_updated_at:epoch_time ->
  ?created_at:epoch_time ->
  ?created_by_iam_user:aws_user_arn ->
  ?data_rearrangement:data_rearrangement ->
  ?data_location_s3:s3_url ->
  ?data_source_id:entity_id ->
  unit ->
  data_source

val make_describe_data_sources_output :
  ?next_token:string_type -> ?results:data_sources -> unit -> describe_data_sources_output

val make_describe_data_sources_input :
  ?limit:page_limit ->
  ?next_token:string_type ->
  ?sort_order:sort_order ->
  ?prefix:comparator_value ->
  ?n_e:comparator_value ->
  ?l_e:comparator_value ->
  ?g_e:comparator_value ->
  ?l_t:comparator_value ->
  ?g_t:comparator_value ->
  ?e_q:comparator_value ->
  ?filter_variable:data_source_filter_variable ->
  unit ->
  describe_data_sources_input

val make_batch_prediction :
  ?invalid_record_count:long_type ->
  ?total_record_count:long_type ->
  ?started_at:epoch_time ->
  ?finished_at:epoch_time ->
  ?compute_time:long_type ->
  ?message:message ->
  ?output_uri:s3_url ->
  ?status:entity_status ->
  ?name:entity_name ->
  ?last_updated_at:epoch_time ->
  ?created_at:epoch_time ->
  ?created_by_iam_user:aws_user_arn ->
  ?input_data_location_s3:s3_url ->
  ?batch_prediction_data_source_id:entity_id ->
  ?ml_model_id:entity_id ->
  ?batch_prediction_id:entity_id ->
  unit ->
  batch_prediction

val make_describe_batch_predictions_output :
  ?next_token:string_type -> ?results:batch_predictions -> unit -> describe_batch_predictions_output

val make_describe_batch_predictions_input :
  ?limit:page_limit ->
  ?next_token:string_type ->
  ?sort_order:sort_order ->
  ?prefix:comparator_value ->
  ?n_e:comparator_value ->
  ?l_e:comparator_value ->
  ?g_e:comparator_value ->
  ?l_t:comparator_value ->
  ?g_t:comparator_value ->
  ?e_q:comparator_value ->
  ?filter_variable:batch_prediction_filter_variable ->
  unit ->
  describe_batch_predictions_input

val make_delete_tags_output :
  ?resource_type:taggable_resource_type -> ?resource_id:entity_id -> unit -> delete_tags_output

val make_delete_tags_input :
  resource_type:taggable_resource_type ->
  resource_id:entity_id ->
  tag_keys:tag_key_list ->
  unit ->
  delete_tags_input

val make_delete_realtime_endpoint_output :
  ?realtime_endpoint_info:realtime_endpoint_info ->
  ?ml_model_id:entity_id ->
  unit ->
  delete_realtime_endpoint_output

val make_delete_realtime_endpoint_input :
  ml_model_id:entity_id -> unit -> delete_realtime_endpoint_input

val make_delete_ml_model_output : ?ml_model_id:entity_id -> unit -> delete_ml_model_output
val make_delete_ml_model_input : ml_model_id:entity_id -> unit -> delete_ml_model_input
val make_delete_evaluation_output : ?evaluation_id:entity_id -> unit -> delete_evaluation_output
val make_delete_evaluation_input : evaluation_id:entity_id -> unit -> delete_evaluation_input
val make_delete_data_source_output : ?data_source_id:entity_id -> unit -> delete_data_source_output
val make_delete_data_source_input : data_source_id:entity_id -> unit -> delete_data_source_input

val make_delete_batch_prediction_output :
  ?batch_prediction_id:entity_id -> unit -> delete_batch_prediction_output

val make_delete_batch_prediction_input :
  batch_prediction_id:entity_id -> unit -> delete_batch_prediction_input

val make_create_realtime_endpoint_output :
  ?realtime_endpoint_info:realtime_endpoint_info ->
  ?ml_model_id:entity_id ->
  unit ->
  create_realtime_endpoint_output

val make_create_realtime_endpoint_input :
  ml_model_id:entity_id -> unit -> create_realtime_endpoint_input

val make_create_ml_model_output : ?ml_model_id:entity_id -> unit -> create_ml_model_output

val make_create_ml_model_input :
  ?recipe_uri:s3_url ->
  ?recipe:recipe ->
  ?parameters:training_parameters ->
  ?ml_model_name:entity_name ->
  training_data_source_id:entity_id ->
  ml_model_type:ml_model_type ->
  ml_model_id:entity_id ->
  unit ->
  create_ml_model_input

val make_create_evaluation_output : ?evaluation_id:entity_id -> unit -> create_evaluation_output

val make_create_evaluation_input :
  ?evaluation_name:entity_name ->
  evaluation_data_source_id:entity_id ->
  ml_model_id:entity_id ->
  evaluation_id:entity_id ->
  unit ->
  create_evaluation_input

val make_create_data_source_from_s3_output :
  ?data_source_id:entity_id -> unit -> create_data_source_from_s3_output

val make_create_data_source_from_s3_input :
  ?compute_statistics:compute_statistics ->
  ?data_source_name:entity_name ->
  data_spec:s3_data_spec ->
  data_source_id:entity_id ->
  unit ->
  create_data_source_from_s3_input

val make_create_data_source_from_redshift_output :
  ?data_source_id:entity_id -> unit -> create_data_source_from_redshift_output

val make_create_data_source_from_redshift_input :
  ?compute_statistics:compute_statistics ->
  ?data_source_name:entity_name ->
  role_ar_n:role_ar_n ->
  data_spec:redshift_data_spec ->
  data_source_id:entity_id ->
  unit ->
  create_data_source_from_redshift_input

val make_create_data_source_from_rds_output :
  ?data_source_id:entity_id -> unit -> create_data_source_from_rds_output

val make_create_data_source_from_rds_input :
  ?compute_statistics:compute_statistics ->
  ?data_source_name:entity_name ->
  role_ar_n:role_ar_n ->
  rds_data:rds_data_spec ->
  data_source_id:entity_id ->
  unit ->
  create_data_source_from_rds_input

val make_create_batch_prediction_output :
  ?batch_prediction_id:entity_id -> unit -> create_batch_prediction_output

val make_create_batch_prediction_input :
  ?batch_prediction_name:entity_name ->
  output_uri:s3_url ->
  batch_prediction_data_source_id:entity_id ->
  ml_model_id:entity_id ->
  batch_prediction_id:entity_id ->
  unit ->
  create_batch_prediction_input

val make_add_tags_output :
  ?resource_type:taggable_resource_type -> ?resource_id:entity_id -> unit -> add_tags_output

val make_add_tags_input :
  resource_type:taggable_resource_type ->
  resource_id:entity_id ->
  tags:tag_list ->
  unit ->
  add_tags_input
(** {1:operations Operations} *)

module AddTags : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `InvalidInputException of invalid_input_exception
    | `InvalidTagException of invalid_tag_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TagLimitExceededException of tag_limit_exceeded_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    add_tags_input ->
    ( add_tags_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception
      | `InvalidTagException of invalid_tag_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `TagLimitExceededException of tag_limit_exceeded_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    add_tags_input ->
    ( add_tags_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception
      | `InvalidTagException of invalid_tag_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `TagLimitExceededException of tag_limit_exceeded_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Adds one or more tags to an object, up to a limit of 10. Each tag consists of a key and an \
   optional value. If you add a tag using a key that is already associated with the ML object, \
   {!module-AddTags} updates the tag's value."]

module CreateBatchPrediction : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
    | `InternalServerException of internal_server_exception
    | `InvalidInputException of invalid_input_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_batch_prediction_input ->
    ( create_batch_prediction_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_batch_prediction_input ->
    ( create_batch_prediction_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Generates predictions for a group of observations. The observations to process exist in one or \
   more data files referenced by a {!Types.type-data_source}. This operation creates a new \
   {!Types.type-batch_prediction}, and uses an {!Types.type-ml_model} and the data files \
   referenced by the {!Types.type-data_source} as information sources. \n\n\
  \  {!module-CreateBatchPrediction} is an asynchronous operation. In response to \
   {!module-CreateBatchPrediction}, Amazon Machine Learning (Amazon ML) immediately returns and \
   sets the {!Types.type-batch_prediction} status to [PENDING]. After the \
   {!Types.type-batch_prediction} completes, Amazon ML sets the status to [COMPLETED]. \n\n\
  \ You can poll for status updates by using the {!module-GetBatchPrediction} operation and \
   checking the [Status] parameter of the result. After the [COMPLETED] status appears, the \
   results are available in the location specified by the \
   {!Types.type-create_batch_prediction_input.output_uri} parameter."]

module CreateDataSourceFromRDS : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
    | `InternalServerException of internal_server_exception
    | `InvalidInputException of invalid_input_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_data_source_from_rds_input ->
    ( create_data_source_from_rds_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_data_source_from_rds_input ->
    ( create_data_source_from_rds_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates a {!Types.type-data_source} object from an {{: http://aws.amazon.com/rds/ } Amazon \
   Relational Database Service} (Amazon RDS). A {!Types.type-data_source} references data that can \
   be used to perform {!module-CreateMLModel}, {!module-CreateEvaluation}, or \
   {!module-CreateBatchPrediction} operations.\n\n\
  \  {!module-CreateDataSourceFromRDS} is an asynchronous operation. In response to \
   {!module-CreateDataSourceFromRDS}, Amazon Machine Learning (Amazon ML) immediately returns and \
   sets the {!Types.type-data_source} status to [PENDING]. After the {!Types.type-data_source} is \
   created and ready for use, Amazon ML sets the [Status] parameter to [COMPLETED]. \
   {!Types.type-data_source} in the [COMPLETED] or [PENDING] state can be used only to perform \
   [>CreateMLModel]>, {!module-CreateEvaluation}, or {!module-CreateBatchPrediction} operations. \n\n\
  \  If Amazon ML cannot accept the input source, it sets the [Status] parameter to [FAILED] and \
   includes an error message in the {!Types.type-message} attribute of the {!module-GetDataSource} \
   operation response."]

module CreateDataSourceFromRedshift : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
    | `InternalServerException of internal_server_exception
    | `InvalidInputException of invalid_input_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_data_source_from_redshift_input ->
    ( create_data_source_from_redshift_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_data_source_from_redshift_input ->
    ( create_data_source_from_redshift_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates a {!Types.type-data_source} from a database hosted on an Amazon Redshift cluster. A \
   {!Types.type-data_source} references data that can be used to perform either \
   {!module-CreateMLModel}, {!module-CreateEvaluation}, or {!module-CreateBatchPrediction} \
   operations.\n\n\
  \  {!module-CreateDataSourceFromRedshift} is an asynchronous operation. In response to \
   {!module-CreateDataSourceFromRedshift}, Amazon Machine Learning (Amazon ML) immediately returns \
   and sets the {!Types.type-data_source} status to [PENDING]. After the {!Types.type-data_source} \
   is created and ready for use, Amazon ML sets the [Status] parameter to [COMPLETED]. \
   {!Types.type-data_source} in [COMPLETED] or [PENDING] states can be used to perform only \
   {!module-CreateMLModel}, {!module-CreateEvaluation}, or {!module-CreateBatchPrediction} \
   operations. \n\n\
  \  If Amazon ML can't accept the input source, it sets the [Status] parameter to [FAILED] and \
   includes an error message in the {!Types.type-message} attribute of the {!module-GetDataSource} \
   operation response. \n\n\
  \ The observations should be contained in the database hosted on an Amazon Redshift cluster and \
   should be specified by a [SelectSqlQuery] query. Amazon ML executes an [Unload] command in \
   Amazon Redshift to transfer the result set of the [SelectSqlQuery] query to \
   [S3StagingLocation].\n\n\
  \ After the {!Types.type-data_source} has been created, it's ready for use in evaluations and \
   batch predictions. If you plan to use the {!Types.type-data_source} to train an \
   {!Types.type-ml_model}, the {!Types.type-data_source} also requires a recipe. A recipe \
   describes how each input variable will be used in training an {!Types.type-ml_model}. Will the \
   variable be included or excluded from training? Will the variable be manipulated; for example, \
   will it be combined with another variable or will it be split apart into word combinations? The \
   recipe provides answers to these questions.\n\n\
  \ You can't change an existing datasource, but you can copy and modify the settings from an \
   existing Amazon Redshift datasource to create a new datasource. To do so, call \
   {!module-GetDataSource} for an existing datasource and copy the values to a [CreateDataSource] \
   call. Change the settings that you want to change and make sure that all required fields have \
   the appropriate values."]

module CreateDataSourceFromS3 : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
    | `InternalServerException of internal_server_exception
    | `InvalidInputException of invalid_input_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_data_source_from_s3_input ->
    ( create_data_source_from_s3_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_data_source_from_s3_input ->
    ( create_data_source_from_s3_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates a {!Types.type-data_source} object. A {!Types.type-data_source} references data that \
   can be used to perform {!module-CreateMLModel}, {!module-CreateEvaluation}, or \
   {!module-CreateBatchPrediction} operations.\n\n\
  \  {!module-CreateDataSourceFromS3} is an asynchronous operation. In response to \
   {!module-CreateDataSourceFromS3}, Amazon Machine Learning (Amazon ML) immediately returns and \
   sets the {!Types.type-data_source} status to [PENDING]. After the {!Types.type-data_source} has \
   been created and is ready for use, Amazon ML sets the [Status] parameter to [COMPLETED]. \
   {!Types.type-data_source} in the [COMPLETED] or [PENDING] state can be used to perform only \
   {!module-CreateMLModel}, {!module-CreateEvaluation} or {!module-CreateBatchPrediction} \
   operations. \n\n\
  \  If Amazon ML can't accept the input source, it sets the [Status] parameter to [FAILED] and \
   includes an error message in the {!Types.type-message} attribute of the {!module-GetDataSource} \
   operation response. \n\n\
  \ The observation data used in a {!Types.type-data_source} should be ready to use; that is, it \
   should have a consistent structure, and missing data values should be kept to a minimum. The \
   observation data must reside in one or more .csv files in an Amazon Simple Storage Service \
   (Amazon S3) location, along with a schema that describes the data items by name and type. The \
   same schema must be used for all of the data files referenced by the {!Types.type-data_source}. \
   \n\n\
  \ After the {!Types.type-data_source} has been created, it's ready to use in evaluations and \
   batch predictions. If you plan to use the {!Types.type-data_source} to train an \
   {!Types.type-ml_model}, the {!Types.type-data_source} also needs a recipe. A recipe describes \
   how each input variable will be used in training an {!Types.type-ml_model}. Will the variable \
   be included or excluded from training? Will the variable be manipulated; for example, will it \
   be combined with another variable or will it be split apart into word combinations? The recipe \
   provides answers to these questions."]

module CreateEvaluation : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
    | `InternalServerException of internal_server_exception
    | `InvalidInputException of invalid_input_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_evaluation_input ->
    ( create_evaluation_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_evaluation_input ->
    ( create_evaluation_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates a new {!Types.type-evaluation} of an {!Types.type-ml_model}. An {!Types.type-ml_model} \
   is evaluated on a set of observations associated to a {!Types.type-data_source}. Like a \
   {!Types.type-data_source} for an {!Types.type-ml_model}, the {!Types.type-data_source} for an \
   {!Types.type-evaluation} contains values for the [Target Variable]. The \
   {!Types.type-evaluation} compares the predicted result for each observation to the actual \
   outcome and provides a summary so that you know how effective the {!Types.type-ml_model} \
   functions on the test data. Evaluation generates a relevant performance metric, such as \
   BinaryAUC, RegressionRMSE or MulticlassAvgFScore based on the corresponding \
   {!Types.type-ml_model_type}: [BINARY], [REGRESSION] or [MULTICLASS]. \n\n\
  \  {!module-CreateEvaluation} is an asynchronous operation. In response to \
   {!module-CreateEvaluation}, Amazon Machine Learning (Amazon ML) immediately returns and sets \
   the evaluation status to [PENDING]. After the {!Types.type-evaluation} is created and ready for \
   use, Amazon ML sets the status to [COMPLETED]. \n\n\
  \ You can use the {!module-GetEvaluation} operation to check progress of the evaluation during \
   the creation operation."]

module CreateMLModel : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
    | `InternalServerException of internal_server_exception
    | `InvalidInputException of invalid_input_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_ml_model_input ->
    ( create_ml_model_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_ml_model_input ->
    ( create_ml_model_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `IdempotentParameterMismatchException of idempotent_parameter_mismatch_exception
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates a new {!Types.type-ml_model} using the {!Types.type-data_source} and the recipe as \
   information sources. \n\n\
  \ An {!Types.type-ml_model} is nearly immutable. Users can update only the \
   {!Types.type-create_ml_model_input.ml_model_name} and the {!Types.type-score_threshold} in an \
   {!Types.type-ml_model} without creating a new {!Types.type-ml_model}. \n\n\
  \  {!module-CreateMLModel} is an asynchronous operation. In response to {!module-CreateMLModel}, \
   Amazon Machine Learning (Amazon ML) immediately returns and sets the {!Types.type-ml_model} \
   status to [PENDING]. After the {!Types.type-ml_model} has been created and ready is for use, \
   Amazon ML sets the status to [COMPLETED]. \n\n\
  \ You can use the {!module-GetMLModel} operation to check the progress of the \
   {!Types.type-ml_model} during the creation operation.\n\n\
  \  {!module-CreateMLModel} requires a {!Types.type-data_source} with computed statistics, which \
   can be created by setting {!Types.type-compute_statistics} to [true] in \
   {!module-CreateDataSourceFromRDS}, {!module-CreateDataSourceFromS3}, or \
   {!module-CreateDataSourceFromRedshift} operations."]

module CreateRealtimeEndpoint : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_realtime_endpoint_input ->
    ( create_realtime_endpoint_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_realtime_endpoint_input ->
    ( create_realtime_endpoint_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates a real-time endpoint for the {!Types.type-ml_model}. The endpoint contains the URI of \
   the {!Types.type-ml_model}; that is, the location to send real-time prediction requests for the \
   specified {!Types.type-ml_model}."]

module DeleteBatchPrediction : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_batch_prediction_input ->
    ( delete_batch_prediction_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_batch_prediction_input ->
    ( delete_batch_prediction_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Assigns the DELETED status to a {!Types.type-batch_prediction}, rendering it unusable.\n\n\
  \ After using the {!module-DeleteBatchPrediction} operation, you can use the \
   {!module-GetBatchPrediction} operation to verify that the status of the \
   {!Types.type-batch_prediction} changed to DELETED.\n\n\
  \  {b Caution:} The result of the {!module-DeleteBatchPrediction} operation is irreversible."]

module DeleteDataSource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_data_source_input ->
    ( delete_data_source_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_data_source_input ->
    ( delete_data_source_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Assigns the DELETED status to a {!Types.type-data_source}, rendering it unusable.\n\n\
  \ After using the {!module-DeleteDataSource} operation, you can use the {!module-GetDataSource} \
   operation to verify that the status of the {!Types.type-data_source} changed to DELETED.\n\n\
  \  {b Caution:} The results of the {!module-DeleteDataSource} operation are irreversible."]

module DeleteEvaluation : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_evaluation_input ->
    ( delete_evaluation_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_evaluation_input ->
    ( delete_evaluation_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Assigns the [DELETED] status to an {!Types.type-evaluation}, rendering it unusable.\n\n\
  \ After invoking the {!module-DeleteEvaluation} operation, you can use the \
   {!module-GetEvaluation} operation to verify that the status of the {!Types.type-evaluation} \
   changed to [DELETED].\n\n\
  \  {b Caution:} The results of the {!module-DeleteEvaluation} operation are irreversible."]

module DeleteMLModel : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_ml_model_input ->
    ( delete_ml_model_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_ml_model_input ->
    ( delete_ml_model_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Assigns the [DELETED] status to an {!Types.type-ml_model}, rendering it unusable.\n\n\
  \ After using the {!module-DeleteMLModel} operation, you can use the {!module-GetMLModel} \
   operation to verify that the status of the {!Types.type-ml_model} changed to DELETED.\n\n\
  \  {b Caution:} The result of the {!module-DeleteMLModel} operation is irreversible."]

module DeleteRealtimeEndpoint : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_realtime_endpoint_input ->
    ( delete_realtime_endpoint_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_realtime_endpoint_input ->
    ( delete_realtime_endpoint_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Deletes a real time endpoint of an {!Types.type-ml_model}."]

module DeleteTags : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `InvalidInputException of invalid_input_exception
    | `InvalidTagException of invalid_tag_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_tags_input ->
    ( delete_tags_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception
      | `InvalidTagException of invalid_tag_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_tags_input ->
    ( delete_tags_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception
      | `InvalidTagException of invalid_tag_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes the specified tags associated with an ML object. After this operation is complete, you \
   can't recover deleted tags.\n\n\
  \ If you specify a tag that doesn't exist, Amazon ML ignores it."]

module DescribeBatchPredictions : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `InvalidInputException of invalid_input_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_batch_predictions_input ->
    ( describe_batch_predictions_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_batch_predictions_input ->
    ( describe_batch_predictions_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a list of {!Types.type-batch_prediction} operations that match the search criteria in \
   the request."]

module DescribeDataSources : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `InvalidInputException of invalid_input_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_data_sources_input ->
    ( describe_data_sources_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_data_sources_input ->
    ( describe_data_sources_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a list of {!Types.type-data_source} that match the search criteria in the request."]

module DescribeEvaluations : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `InvalidInputException of invalid_input_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_evaluations_input ->
    ( describe_evaluations_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_evaluations_input ->
    ( describe_evaluations_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a list of {!module-DescribeEvaluations} that match the search criteria in the request."]

module DescribeMLModels : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `InvalidInputException of invalid_input_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_ml_models_input ->
    ( describe_ml_models_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_ml_models_input ->
    ( describe_ml_models_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a list of {!Types.type-ml_model} that match the search criteria in the request."]

module DescribeTags : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_tags_input ->
    ( describe_tags_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_tags_input ->
    ( describe_tags_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Describes one or more of the tags for your Amazon ML object."]

module GetBatchPrediction : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_batch_prediction_input ->
    ( get_batch_prediction_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_batch_prediction_input ->
    ( get_batch_prediction_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a {!Types.type-batch_prediction} that includes detailed metadata, status, and data file \
   information for a [Batch Prediction] request."]

module GetDataSource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_data_source_input ->
    ( get_data_source_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_data_source_input ->
    ( get_data_source_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a {!Types.type-data_source} that includes metadata and data file information, as well \
   as the current status of the {!Types.type-data_source}.\n\n\
  \  {!module-GetDataSource} provides results in normal or verbose format. The verbose format adds \
   the schema description and the list of files pointed to by the DataSource to the normal format."]

module GetEvaluation : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_evaluation_input ->
    ( get_evaluation_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_evaluation_input ->
    ( get_evaluation_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns an {!Types.type-evaluation} that includes metadata as well as the current status of the \
   {!Types.type-evaluation}."]

module GetMLModel : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_ml_model_input ->
    ( get_ml_model_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_ml_model_input ->
    ( get_ml_model_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns an {!Types.type-ml_model} that includes detailed metadata, data source information, and \
   the current status of the {!Types.type-ml_model}.\n\n\
  \  {!module-GetMLModel} provides results in normal or verbose format."]

module Predict : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `InvalidInputException of invalid_input_exception
    | `LimitExceededException of limit_exceeded_exception
    | `PredictorNotMountedException of predictor_not_mounted_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    predict_input ->
    ( predict_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception
      | `LimitExceededException of limit_exceeded_exception
      | `PredictorNotMountedException of predictor_not_mounted_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    predict_input ->
    ( predict_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception
      | `LimitExceededException of limit_exceeded_exception
      | `PredictorNotMountedException of predictor_not_mounted_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Generates a prediction for the observation using the specified [ML Model].\n\n\
  \  {b Note:} Not all response parameters will be populated. Whether a response parameter is \
   populated depends on the type of model requested."]

module UpdateBatchPrediction : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_batch_prediction_input ->
    ( update_batch_prediction_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_batch_prediction_input ->
    ( update_batch_prediction_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Updates the {!Types.type-update_batch_prediction_input.batch_prediction_name} of a \
   {!Types.type-batch_prediction}.\n\n\
  \ You can use the {!module-GetBatchPrediction} operation to view the contents of the updated \
   data element."]

module UpdateDataSource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_data_source_input ->
    ( update_data_source_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_data_source_input ->
    ( update_data_source_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Updates the {!Types.type-update_data_source_input.data_source_name} of a \
   {!Types.type-data_source}.\n\n\
  \ You can use the {!module-GetDataSource} operation to view the contents of the updated data \
   element."]

module UpdateEvaluation : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_evaluation_input ->
    ( update_evaluation_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_evaluation_input ->
    ( update_evaluation_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Updates the {!Types.type-update_evaluation_input.evaluation_name} of an \
   {!Types.type-evaluation}.\n\n\
  \ You can use the {!module-GetEvaluation} operation to view the contents of the updated data \
   element."]

(** {1:serialization Serialization and Deserialization} *)
module UpdateMLModel : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_ml_model_input ->
    ( update_ml_model_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_ml_model_input ->
    ( update_ml_model_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerException of internal_server_exception
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Updates the {!Types.type-update_ml_model_input.ml_model_name} and the \
   {!Types.type-update_ml_model_input.score_threshold} of an {!Types.type-ml_model}.\n\n\
  \ You can use the {!module-GetMLModel} operation to view the contents of the updated data \
   element."]

module Json_serializers = Json_serializers
module Json_deserializers = Json_deserializers
