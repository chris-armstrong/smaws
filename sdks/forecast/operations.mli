open Types

module CreateAutoPredictor : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceAlreadyExistsException of resource_already_exists_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_auto_predictor_request ->
    ( create_auto_predictor_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceAlreadyExistsException of resource_already_exists_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_auto_predictor_request ->
    ( create_auto_predictor_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceAlreadyExistsException of resource_already_exists_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates an Amazon Forecast predictor.\n\n\
  \ Amazon Forecast creates predictors with AutoPredictor, which involves applying the optimal \
   combination of algorithms to each time series in your datasets. You can use \
   {!module-CreateAutoPredictor} to create new predictors or upgrade/retrain existing predictors.\n\n\
  \  {b Creating new predictors} \n\n\
  \ The following parameters are required when creating a new predictor:\n\n\
  \ \n\
   {ul {- {!Types.type-create_auto_predictor_request.predictor_name} - A unique name for the \
   predictor.} {- [DatasetGroupArn] - The ARN of the dataset group used to train the predictor.} \
   {- {!Types.type-create_auto_predictor_request.forecast_frequency} - The granularity of your \
   forecasts (hourly, daily, weekly, etc).} {- \
   {!Types.type-create_auto_predictor_request.forecast_horizon} - The number of time-steps that \
   the model predicts. The forecast horizon is also called the prediction length.}}\n\
  \ When creating a new predictor, do not specify a value for \
   {!Types.type-create_auto_predictor_request.reference_predictor_arn}.\n\n\
  \  {b Upgrading and retraining predictors} \n\n\
  \ The following parameters are required when retraining or upgrading a predictor:\n\n\
  \ \n\
   {ul {- {!Types.type-create_auto_predictor_request.predictor_name} - A unique name for the \
   predictor.} {- {!Types.type-create_auto_predictor_request.reference_predictor_arn} - The ARN of \
   the predictor to retrain or upgrade.}}\n\
  \ When upgrading or retraining a predictor, only specify values for the \
   {!Types.type-create_auto_predictor_request.reference_predictor_arn} and \
   {!Types.type-create_auto_predictor_request.predictor_name}."]

module CreateDataset : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceAlreadyExistsException of resource_already_exists_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_dataset_request ->
    ( create_dataset_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceAlreadyExistsException of resource_already_exists_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_dataset_request ->
    ( create_dataset_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceAlreadyExistsException of resource_already_exists_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates an Amazon Forecast dataset. The information about the dataset that you provide helps \
   Forecast understand how to consume the data for model training. This includes the following:\n\n\
  \ \n\
   {ul {- {i  {!Types.type-create_dataset_request.data_frequency} } - How frequently your \
   historical time-series data is collected.} {- {i  {!Types.type-create_dataset_request.domain} } \
   and {i  {!Types.type-create_dataset_request.dataset_type} } - Each dataset has an associated \
   dataset domain and a type within the domain. Amazon Forecast provides a list of predefined \
   domains and types within each domain. For each unique dataset domain and type within the \
   domain, Amazon Forecast requires your data to include a minimum set of predefined fields.} {- \
   {i  {!Types.type-create_dataset_request.schema} } - A schema specifies the fields in the \
   dataset, including the field name and data type.}}\n\
  \ After creating a dataset, you import your training data into it and add the dataset to a \
   dataset group. You use the dataset group to create a predictor. For more information, see {{: \
   https://docs.aws.amazon.com/forecast/latest/dg/howitworks-datasets-groups.html }Importing \
   datasets}.\n\n\
  \ To get a list of all your datasets, use the {{: \
   https://docs.aws.amazon.com/forecast/latest/dg/API_ListDatasets.html }ListDatasets} operation.\n\n\
  \ For example Forecast datasets, see the {{: \
   https://github.com/aws-samples/amazon-forecast-samples }Amazon Forecast Sample GitHub \
   repository}.\n\n\
  \  The {!Types.type-status} of a dataset must be [ACTIVE] before you can import training data. \
   Use the {{: https://docs.aws.amazon.com/forecast/latest/dg/API_DescribeDataset.html \
   }DescribeDataset} operation to get the status."]

module CreateDatasetGroup : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceAlreadyExistsException of resource_already_exists_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_dataset_group_request ->
    ( create_dataset_group_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceAlreadyExistsException of resource_already_exists_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_dataset_group_request ->
    ( create_dataset_group_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceAlreadyExistsException of resource_already_exists_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates a dataset group, which holds a collection of related datasets. You can add datasets to \
   the dataset group when you create the dataset group, or later by using the {{: \
   https://docs.aws.amazon.com/forecast/latest/dg/API_UpdateDatasetGroup.html }UpdateDatasetGroup} \
   operation.\n\n\
  \ After creating a dataset group and adding datasets, you use the dataset group when you create \
   a predictor. For more information, see {{: \
   https://docs.aws.amazon.com/forecast/latest/dg/howitworks-datasets-groups.html }Dataset \
   groups}.\n\n\
  \ To get a list of all your datasets groups, use the {{: \
   https://docs.aws.amazon.com/forecast/latest/dg/API_ListDatasetGroups.html }ListDatasetGroups} \
   operation.\n\n\
  \  The {!Types.type-status} of a dataset group must be [ACTIVE] before you can use the dataset \
   group to create a predictor. To get the status, use the {{: \
   https://docs.aws.amazon.com/forecast/latest/dg/API_DescribeDatasetGroup.html \
   }DescribeDatasetGroup} operation."]

module CreateDatasetImportJob : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceAlreadyExistsException of resource_already_exists_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_dataset_import_job_request ->
    ( create_dataset_import_job_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceAlreadyExistsException of resource_already_exists_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_dataset_import_job_request ->
    ( create_dataset_import_job_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceAlreadyExistsException of resource_already_exists_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Imports your training data to an Amazon Forecast dataset. You provide the location of your \
   training data in an Amazon Simple Storage Service (Amazon S3) bucket and the Amazon Resource \
   Name (ARN) of the dataset that you want to import the data to.\n\n\
  \ You must specify a {{: https://docs.aws.amazon.com/forecast/latest/dg/API_DataSource.html \
   }DataSource} object that includes an Identity and Access Management (IAM) role that Amazon \
   Forecast can assume to access the data, as Amazon Forecast makes a copy of your data and \
   processes it in an internal Amazon Web Services system. For more information, see {{: \
   https://docs.aws.amazon.com/forecast/latest/dg/aws-forecast-iam-roles.html }Set up \
   permissions}.\n\n\
  \ The training data must be in CSV or Parquet format. The delimiter must be a comma (,).\n\n\
  \ You can specify the path to a specific file, the S3 bucket, or to a folder in the S3 bucket. \
   For the latter two cases, Amazon Forecast imports all files up to the limit of 10,000 files.\n\n\
  \ Because dataset imports are not aggregated, your most recent dataset import is the one that is \
   used when training a predictor or generating a forecast. Make sure that your most recent \
   dataset import contains all of the data you want to model off of, and not just the new data \
   collected since the previous import.\n\n\
  \ To get a list of all your dataset import jobs, filtered by specified criteria, use the {{: \
   https://docs.aws.amazon.com/forecast/latest/dg/API_ListDatasetImportJobs.html \
   }ListDatasetImportJobs} operation."]

module CreateExplainability : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceAlreadyExistsException of resource_already_exists_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_explainability_request ->
    ( create_explainability_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceAlreadyExistsException of resource_already_exists_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_explainability_request ->
    ( create_explainability_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceAlreadyExistsException of resource_already_exists_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Explainability is only available for Forecasts and Predictors generated from an AutoPredictor \
   ({!module-CreateAutoPredictor})\n\n\
  \  Creates an Amazon Forecast Explainability.\n\n\
  \ Explainability helps you better understand how the attributes in your datasets impact \
   forecast. Amazon Forecast uses a metric called Impact scores to quantify the relative impact of \
   each attribute and determine whether they increase or decrease forecast values.\n\n\
  \ To enable Forecast Explainability, your predictor must include at least one of the following: \
   related time series, item metadata, or additional datasets like Holidays and the Weather \
   Index.\n\n\
  \ CreateExplainability accepts either a Predictor ARN or Forecast ARN. To receive aggregated \
   Impact scores for all time series and time points in your datasets, provide a Predictor ARN. To \
   receive Impact scores for specific time series and time points, provide a Forecast ARN.\n\n\
  \  {b CreateExplainability with a Predictor ARN} \n\n\
  \  You can only have one Explainability resource per predictor. If you already enabled \
   [ExplainPredictor] in {!module-CreateAutoPredictor}, that predictor already has an \
   Explainability resource.\n\n\
  \  The following parameters are required when providing a Predictor ARN:\n\n\
  \ \n\
   {ul {- {!Types.type-create_explainability_request.explainability_name} - A unique name for the \
   Explainability.} {- {!Types.type-create_explainability_request.resource_arn} - The Arn of the \
   predictor.} {- {!Types.type-time_point_granularity} - Must be set to \
   \226\128\156ALL\226\128\157.} {- {!Types.type-time_series_granularity} - Must be set to \
   \226\128\156ALL\226\128\157.}}\n\
  \ Do not specify a value for the following parameters:\n\n\
  \ \n\
   {ul {- {!Types.type-create_explainability_request.data_source} - Only valid when \
   TimeSeriesGranularity is \226\128\156SPECIFIC\226\128\157.} {- \
   {!Types.type-create_explainability_request.schema} - Only valid when TimeSeriesGranularity is \
   \226\128\156SPECIFIC\226\128\157.} {- \
   {!Types.type-create_explainability_request.start_date_time} - Only valid when \
   TimePointGranularity is \226\128\156SPECIFIC\226\128\157.} {- \
   {!Types.type-create_explainability_request.end_date_time} - Only valid when \
   TimePointGranularity is \226\128\156SPECIFIC\226\128\157.}}\n\
  \  {b CreateExplainability with a Forecast ARN} \n\n\
  \  You can specify a maximum of 50 time series and 500 time points.\n\n\
  \  The following parameters are required when providing a Predictor ARN:\n\n\
  \ \n\
   {ul {- {!Types.type-create_explainability_request.explainability_name} - A unique name for the \
   Explainability.} {- {!Types.type-create_explainability_request.resource_arn} - The Arn of the \
   forecast.} {- {!Types.type-time_point_granularity} - Either \226\128\156ALL\226\128\157 or \
   \226\128\156SPECIFIC\226\128\157.} {- {!Types.type-time_series_granularity} - Either \
   \226\128\156ALL\226\128\157 or \226\128\156SPECIFIC\226\128\157.}}\n\
  \ If you set TimeSeriesGranularity to \226\128\156SPECIFIC\226\128\157, you must also provide \
   the following:\n\n\
  \ \n\
   {ul {- {!Types.type-create_explainability_request.data_source} - The S3 location of the CSV \
   file specifying your time series.} {- {!Types.type-create_explainability_request.schema} - The \
   Schema defines the attributes and attribute types listed in the Data Source.}}\n\
  \ If you set TimePointGranularity to \226\128\156SPECIFIC\226\128\157, you must also provide the \
   following:\n\n\
  \ \n\
   {ul {- {!Types.type-create_explainability_request.start_date_time} - The first timestamp in the \
   range of time points.} {- {!Types.type-create_explainability_request.end_date_time} - The last \
   timestamp in the range of time points.}}"]

module CreateExplainabilityExport : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceAlreadyExistsException of resource_already_exists_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_explainability_export_request ->
    ( create_explainability_export_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceAlreadyExistsException of resource_already_exists_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_explainability_export_request ->
    ( create_explainability_export_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceAlreadyExistsException of resource_already_exists_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Exports an Explainability resource created by the {!module-CreateExplainability} operation. \
   Exported files are exported to an Amazon Simple Storage Service (Amazon S3) bucket.\n\n\
  \ You must specify a {!Types.type-data_destination} object that includes an Amazon S3 bucket and \
   an Identity and Access Management (IAM) role that Amazon Forecast can assume to access the \
   Amazon S3 bucket. For more information, see [aws-forecast-iam-roles].\n\n\
  \  The {!Types.type-status} of the export job must be [ACTIVE] before you can access the export \
   in your Amazon S3 bucket. To get the status, use the {!module-DescribeExplainabilityExport} \
   operation."]

module CreateForecast : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceAlreadyExistsException of resource_already_exists_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_forecast_request ->
    ( create_forecast_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceAlreadyExistsException of resource_already_exists_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_forecast_request ->
    ( create_forecast_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceAlreadyExistsException of resource_already_exists_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates a forecast for each item in the [TARGET_TIME_SERIES] dataset that was used to train the \
   predictor. This is known as inference. To retrieve the forecast for a single item at low \
   latency, use the operation. To export the complete forecast into your Amazon Simple Storage \
   Service (Amazon S3) bucket, use the {!module-CreateForecastExportJob} operation.\n\n\
  \ The range of the forecast is determined by the [ForecastHorizon] value, which you specify in \
   the {!module-CreatePredictor} request. When you query a forecast, you can request a specific \
   date range within the forecast.\n\n\
  \ To get a list of all your forecasts, use the {!module-ListForecasts} operation.\n\n\
  \  The forecasts generated by Amazon Forecast are in the same time zone as the dataset that was \
   used to create the predictor.\n\n\
  \  For more information, see [howitworks-forecast].\n\n\
  \  The {!Types.type-status} of the forecast must be [ACTIVE] before you can query or export the \
   forecast. Use the {!module-DescribeForecast} operation to get the status.\n\n\
  \  By default, a forecast includes predictions for every item ([item_id]) in the dataset group \
   that was used to train the predictor. However, you can use the \
   {!Types.type-create_forecast_request.time_series_selector} object to generate a forecast on a \
   subset of time series. Forecast creation is skipped for any time series that you specify that \
   are not in the input dataset. The forecast export file will not contain these time series or \
   their forecasted values."]

module CreateForecastExportJob : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceAlreadyExistsException of resource_already_exists_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_forecast_export_job_request ->
    ( create_forecast_export_job_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceAlreadyExistsException of resource_already_exists_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_forecast_export_job_request ->
    ( create_forecast_export_job_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceAlreadyExistsException of resource_already_exists_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Exports a forecast created by the {!module-CreateForecast} operation to your Amazon Simple \
   Storage Service (Amazon S3) bucket. The forecast file name will match the following \
   conventions:\n\n\
  \ <forecastexportjobname>_<exporttimestamp>_<partnumber>\n\n\
  \ where the <exporttimestamp> component is in Java SimpleDateFormat (yyyy-MM-ddTHH-mm-ssZ).\n\n\
  \ You must specify a {!Types.type-data_destination} object that includes an Identity and Access \
   Management (IAM) role that Amazon Forecast can assume to access the Amazon S3 bucket. For more \
   information, see [aws-forecast-iam-roles].\n\n\
  \ For more information, see [howitworks-forecast].\n\n\
  \ To get a list of all your forecast export jobs, use the {!module-ListForecastExportJobs} \
   operation.\n\n\
  \  The {!Types.type-status} of the forecast export job must be [ACTIVE] before you can access \
   the forecast in your Amazon S3 bucket. To get the status, use the \
   {!module-DescribeForecastExportJob} operation."]

module CreateMonitor : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceAlreadyExistsException of resource_already_exists_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_monitor_request ->
    ( create_monitor_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceAlreadyExistsException of resource_already_exists_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_monitor_request ->
    ( create_monitor_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceAlreadyExistsException of resource_already_exists_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Creates a predictor monitor resource for an existing auto predictor. Predictor monitoring \
   allows you to see how your predictor's performance changes over time. For more information, see \
   {{: https://docs.aws.amazon.com/forecast/latest/dg/predictor-monitoring.html }Predictor \
   Monitoring}."]

module CreatePredictor : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceAlreadyExistsException of resource_already_exists_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_predictor_request ->
    ( create_predictor_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceAlreadyExistsException of resource_already_exists_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_predictor_request ->
    ( create_predictor_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceAlreadyExistsException of resource_already_exists_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This operation creates a legacy predictor that does not include all the predictor \
   functionalities provided by Amazon Forecast. To create a predictor that is compatible with all \
   aspects of Forecast, use {!module-CreateAutoPredictor}.\n\n\
  \  Creates an Amazon Forecast predictor.\n\n\
  \ In the request, provide a dataset group and either specify an algorithm or let Amazon Forecast \
   choose an algorithm for you using AutoML. If you specify an algorithm, you also can override \
   algorithm-specific hyperparameters.\n\n\
  \ Amazon Forecast uses the algorithm to train a predictor using the latest version of the \
   datasets in the specified dataset group. You can then generate a forecast using the \
   {!module-CreateForecast} operation.\n\n\
  \  To see the evaluation metrics, use the {!module-GetAccuracyMetrics} operation. \n\n\
  \ You can specify a featurization configuration to fill and aggregate the data fields in the \
   [TARGET_TIME_SERIES] dataset to improve model training. For more information, see \
   {!Types.type-create_predictor_request.featurization_config}.\n\n\
  \ For RELATED_TIME_SERIES datasets, {!module-CreatePredictor} verifies that the [DataFrequency] \
   specified when the dataset was created matches the [ForecastFrequency]. TARGET_TIME_SERIES \
   datasets don't have this restriction. Amazon Forecast also verifies the delimiter and timestamp \
   format. For more information, see [howitworks-datasets-groups].\n\n\
  \ By default, predictors are trained and evaluated at the 0.1 (P10), 0.5 (P50), and 0.9 (P90) \
   quantiles. You can choose custom forecast types to train and evaluate your predictor by setting \
   the {!Types.type-create_predictor_request.forecast_types}. \n\n\
  \  {b AutoML} \n\n\
  \ If you want Amazon Forecast to evaluate each algorithm and choose the one that minimizes the \
   [objective function], set {!Types.type-create_predictor_request.perform_auto_m_l} to [true]. \
   The [objective function] is defined as the mean of the weighted losses over the forecast types. \
   By default, these are the p10, p50, and p90 quantile losses. For more information, see \
   {!Types.type-evaluation_result}.\n\n\
  \ When AutoML is enabled, the following properties are disallowed:\n\n\
  \ \n\
   {ul {- {!Types.type-create_predictor_request.algorithm_arn}} {- \
   {!Types.type-create_predictor_request.hpo_config}} {- \
   {!Types.type-create_predictor_request.perform_hp_o}} {- \
   {!Types.type-create_predictor_request.training_parameters}}}\n\
  \ To get a list of all of your predictors, use the {!module-ListPredictors} operation.\n\n\
  \  Before you can use the predictor to create a forecast, the {!Types.type-status} of the \
   predictor must be [ACTIVE], signifying that training has completed. To get the status, use the \
   {!module-DescribePredictor} operation."]

module CreatePredictorBacktestExportJob : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceAlreadyExistsException of resource_already_exists_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_predictor_backtest_export_job_request ->
    ( create_predictor_backtest_export_job_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceAlreadyExistsException of resource_already_exists_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_predictor_backtest_export_job_request ->
    ( create_predictor_backtest_export_job_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceAlreadyExistsException of resource_already_exists_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Exports backtest forecasts and accuracy metrics generated by the {!module-CreateAutoPredictor} \
   or {!module-CreatePredictor} operations. Two folders containing CSV or Parquet files are \
   exported to your specified S3 bucket.\n\n\
  \  The export file names will match the following conventions:\n\n\
  \  [__.csv] \n\n\
  \ The <exporttimestamp> component is in Java SimpleDate format (yyyy-MM-ddTHH-mm-ssZ).\n\n\
  \ You must specify a {!Types.type-data_destination} object that includes an Amazon S3 bucket and \
   an Identity and Access Management (IAM) role that Amazon Forecast can assume to access the \
   Amazon S3 bucket. For more information, see [aws-forecast-iam-roles].\n\n\
  \  The {!Types.type-status} of the export job must be [ACTIVE] before you can access the export \
   in your Amazon S3 bucket. To get the status, use the \
   {!module-DescribePredictorBacktestExportJob} operation."]

module CreateWhatIfAnalysis : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceAlreadyExistsException of resource_already_exists_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_what_if_analysis_request ->
    ( create_what_if_analysis_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceAlreadyExistsException of resource_already_exists_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_what_if_analysis_request ->
    ( create_what_if_analysis_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceAlreadyExistsException of resource_already_exists_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "What-if analysis is a scenario modeling technique where you make a hypothetical change to a \
   time series and compare the forecasts generated by these changes against the baseline, \
   unchanged time series. It is important to remember that the purpose of a what-if analysis is to \
   understand how a forecast can change given different modifications to the baseline time \
   series.\n\n\
  \ For example, imagine you are a clothing retailer who is considering an end of season sale to \
   clear space for new styles. After creating a baseline forecast, you can use a what-if analysis \
   to investigate how different sales tactics might affect your goals.\n\n\
  \ You could create a scenario where everything is given a 25% markdown, and another where \
   everything is given a fixed dollar markdown. You could create a scenario where the sale lasts \
   for one week and another where the sale lasts for one month. With a what-if analysis, you can \
   compare many different scenarios against each other.\n\n\
  \ Note that a what-if analysis is meant to display what the forecasting model has learned and \
   how it will behave in the scenarios that you are evaluating. Do not blindly use the results of \
   the what-if analysis to make business decisions. For instance, forecasts might not be accurate \
   for novel scenarios where there is no reference available to determine whether a forecast is \
   good.\n\n\
  \ The {!Types.type-create_what_if_analysis_request.time_series_selector} object defines the \
   items that you want in the what-if analysis."]

module CreateWhatIfForecast : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceAlreadyExistsException of resource_already_exists_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_what_if_forecast_request ->
    ( create_what_if_forecast_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceAlreadyExistsException of resource_already_exists_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_what_if_forecast_request ->
    ( create_what_if_forecast_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceAlreadyExistsException of resource_already_exists_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "A what-if forecast is a forecast that is created from a modified version of the baseline \
   forecast. Each what-if forecast incorporates either a replacement dataset or a set of \
   transformations to the original dataset."]

module CreateWhatIfForecastExport : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceAlreadyExistsException of resource_already_exists_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_what_if_forecast_export_request ->
    ( create_what_if_forecast_export_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceAlreadyExistsException of resource_already_exists_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_what_if_forecast_export_request ->
    ( create_what_if_forecast_export_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceAlreadyExistsException of resource_already_exists_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Exports a forecast created by the {!module-CreateWhatIfForecast} operation to your Amazon \
   Simple Storage Service (Amazon S3) bucket. The forecast file name will match the following \
   conventions:\n\n\
  \  [\226\137\136__] \n\n\
  \ The <exporttimestamp> component is in Java SimpleDateFormat (yyyy-MM-ddTHH-mm-ssZ).\n\n\
  \ You must specify a {!Types.type-data_destination} object that includes an Identity and Access \
   Management (IAM) role that Amazon Forecast can assume to access the Amazon S3 bucket. For more \
   information, see [aws-forecast-iam-roles].\n\n\
  \ For more information, see [howitworks-forecast].\n\n\
  \ To get a list of all your what-if forecast export jobs, use the \
   {!module-ListWhatIfForecastExports} operation.\n\n\
  \  The {!Types.type-status} of the forecast export job must be [ACTIVE] before you can access \
   the forecast in your Amazon S3 bucket. To get the status, use the \
   {!module-DescribeWhatIfForecastExport} operation."]

module DeleteDataset : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_dataset_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_dataset_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes an Amazon Forecast dataset that was created using the {{: \
   https://docs.aws.amazon.com/forecast/latest/dg/API_CreateDataset.html }CreateDataset} \
   operation. You can only delete datasets that have a status of [ACTIVE] or [CREATE_FAILED]. To \
   get the status use the {{: \
   https://docs.aws.amazon.com/forecast/latest/dg/API_DescribeDataset.html }DescribeDataset} \
   operation.\n\n\
  \  Forecast does not automatically update any dataset groups that contain the deleted dataset. \
   In order to update the dataset group, use the {{: \
   https://docs.aws.amazon.com/forecast/latest/dg/API_UpdateDatasetGroup.html }UpdateDatasetGroup} \
   operation, omitting the deleted dataset's ARN."]

module DeleteDatasetGroup : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_dataset_group_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_dataset_group_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes a dataset group created using the {{: \
   https://docs.aws.amazon.com/forecast/latest/dg/API_CreateDatasetGroup.html }CreateDatasetGroup} \
   operation. You can only delete dataset groups that have a status of [ACTIVE], [CREATE_FAILED], \
   or [UPDATE_FAILED]. To get the status, use the {{: \
   https://docs.aws.amazon.com/forecast/latest/dg/API_DescribeDatasetGroup.html \
   }DescribeDatasetGroup} operation.\n\n\
  \ This operation deletes only the dataset group, not the datasets in the group."]

module DeleteDatasetImportJob : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_dataset_import_job_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_dataset_import_job_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes a dataset import job created using the {{: \
   https://docs.aws.amazon.com/forecast/latest/dg/API_CreateDatasetImportJob.html \
   }CreateDatasetImportJob} operation. You can delete only dataset import jobs that have a status \
   of [ACTIVE] or [CREATE_FAILED]. To get the status, use the {{: \
   https://docs.aws.amazon.com/forecast/latest/dg/API_DescribeDatasetImportJob.html \
   }DescribeDatasetImportJob} operation."]

module DeleteExplainability : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_explainability_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_explainability_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes an Explainability resource.\n\n\
  \ You can delete only predictor that have a status of [ACTIVE] or [CREATE_FAILED]. To get the \
   status, use the {!module-DescribeExplainability} operation."]

module DeleteExplainabilityExport : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_explainability_export_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_explainability_export_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Deletes an Explainability export."]

module DeleteForecast : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_forecast_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_forecast_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes a forecast created using the {!module-CreateForecast} operation. You can delete only \
   forecasts that have a status of [ACTIVE] or [CREATE_FAILED]. To get the status, use the \
   {!module-DescribeForecast} operation.\n\n\
  \ You can't delete a forecast while it is being exported. After a forecast is deleted, you can \
   no longer query the forecast."]

module DeleteForecastExportJob : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_forecast_export_job_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_forecast_export_job_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes a forecast export job created using the {!module-CreateForecastExportJob} operation. \
   You can delete only export jobs that have a status of [ACTIVE] or [CREATE_FAILED]. To get the \
   status, use the {!module-DescribeForecastExportJob} operation."]

module DeleteMonitor : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_monitor_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_monitor_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes a monitor resource. You can only delete a monitor resource with a status of [ACTIVE], \
   [ACTIVE_STOPPED], [CREATE_FAILED], or [CREATE_STOPPED]."]

module DeletePredictor : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_predictor_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_predictor_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes a predictor created using the {!module-DescribePredictor} or {!module-CreatePredictor} \
   operations. You can delete only predictor that have a status of [ACTIVE] or [CREATE_FAILED]. To \
   get the status, use the {!module-DescribePredictor} operation."]

module DeletePredictorBacktestExportJob : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_predictor_backtest_export_job_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_predictor_backtest_export_job_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Deletes a predictor backtest export job."]

module DeleteResourceTree : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_resource_tree_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_resource_tree_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes an entire resource tree. This operation will delete the parent resource and its child \
   resources.\n\n\
  \ Child resources are resources that were created from another resource. For example, when a \
   forecast is generated from a predictor, the forecast is the child resource and the predictor is \
   the parent resource.\n\n\
  \ Amazon Forecast resources possess the following parent-child resource hierarchies:\n\n\
  \ \n\
   {ul {- {b Dataset}: dataset import jobs} {- {b Dataset Group}: predictors, predictor backtest \
   export jobs, forecasts, forecast export jobs} {- {b Predictor}: predictor backtest export jobs, \
   forecasts, forecast export jobs} {- {b Forecast}: forecast export jobs}}\n\
  \   {!module-DeleteResourceTree} will only delete Amazon Forecast resources, and will not delete \
   datasets or exported files stored in Amazon S3."]

module DeleteWhatIfAnalysis : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_what_if_analysis_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_what_if_analysis_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes a what-if analysis created using the {!module-CreateWhatIfAnalysis} operation. You can \
   delete only what-if analyses that have a status of [ACTIVE] or [CREATE_FAILED]. To get the \
   status, use the {!module-DescribeWhatIfAnalysis} operation. \n\n\
  \ You can't delete a what-if analysis while any of its forecasts are being exported."]

module DeleteWhatIfForecast : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_what_if_forecast_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_what_if_forecast_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes a what-if forecast created using the {!module-CreateWhatIfForecast} operation. You can \
   delete only what-if forecasts that have a status of [ACTIVE] or [CREATE_FAILED]. To get the \
   status, use the {!module-DescribeWhatIfForecast} operation. \n\n\
  \ You can't delete a what-if forecast while it is being exported. After a what-if forecast is \
   deleted, you can no longer query the what-if analysis."]

module DeleteWhatIfForecastExport : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_what_if_forecast_export_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_what_if_forecast_export_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Deletes a what-if forecast export created using the {!module-CreateWhatIfForecastExport} \
   operation. You can delete only what-if forecast exports that have a status of [ACTIVE] or \
   [CREATE_FAILED]. To get the status, use the {!module-DescribeWhatIfForecastExport} operation."]

module DescribeAutoPredictor : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_auto_predictor_request ->
    ( describe_auto_predictor_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_auto_predictor_request ->
    ( describe_auto_predictor_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Describes a predictor created using the CreateAutoPredictor operation."]

module DescribeDataset : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_dataset_request ->
    ( describe_dataset_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_dataset_request ->
    ( describe_dataset_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Describes an Amazon Forecast dataset created using the {{: \
   https://docs.aws.amazon.com/forecast/latest/dg/API_CreateDataset.html }CreateDataset} \
   operation.\n\n\
  \ In addition to listing the parameters specified in the {!module-CreateDataset} request, this \
   operation includes the following dataset properties:\n\n\
  \ \n\
   {ul {- {!Types.type-describe_dataset_response.creation_time}} {- \
   {!Types.type-describe_dataset_response.last_modification_time}} {- \
   {!Types.type-describe_dataset_response.status}}}"]

module DescribeDatasetGroup : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_dataset_group_request ->
    ( describe_dataset_group_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_dataset_group_request ->
    ( describe_dataset_group_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Describes a dataset group created using the {{: \
   https://docs.aws.amazon.com/forecast/latest/dg/API_CreateDatasetGroup.html }CreateDatasetGroup} \
   operation.\n\n\
  \ In addition to listing the parameters provided in the {!module-CreateDatasetGroup} request, \
   this operation includes the following properties:\n\n\
  \ \n\
   {ul {- {!Types.type-describe_dataset_group_response.dataset_arns} - The datasets belonging to \
   the group.} {- {!Types.type-describe_dataset_group_response.creation_time}} {- \
   {!Types.type-describe_dataset_group_response.last_modification_time}} {- \
   {!Types.type-describe_dataset_group_response.status}}}"]

module DescribeDatasetImportJob : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_dataset_import_job_request ->
    ( describe_dataset_import_job_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_dataset_import_job_request ->
    ( describe_dataset_import_job_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Describes a dataset import job created using the {{: \
   https://docs.aws.amazon.com/forecast/latest/dg/API_CreateDatasetImportJob.html \
   }CreateDatasetImportJob} operation.\n\n\
  \ In addition to listing the parameters provided in the {!module-CreateDatasetImportJob} \
   request, this operation includes the following properties:\n\n\
  \ \n\
   {ul {- {!Types.type-describe_dataset_import_job_response.creation_time}} {- \
   {!Types.type-describe_dataset_import_job_response.last_modification_time}} {- \
   {!Types.type-describe_dataset_import_job_response.data_size}} {- \
   {!Types.type-describe_dataset_import_job_response.field_statistics}} {- \
   {!Types.type-describe_dataset_import_job_response.status}} {- \
   {!Types.type-describe_dataset_import_job_response.message} - If an error occurred, information \
   about the error.}}"]

module DescribeExplainability : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_explainability_request ->
    ( describe_explainability_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_explainability_request ->
    ( describe_explainability_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Describes an Explainability resource created using the {!module-CreateExplainability} operation."]

module DescribeExplainabilityExport : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_explainability_export_request ->
    ( describe_explainability_export_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_explainability_export_request ->
    ( describe_explainability_export_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Describes an Explainability export created using the {!module-CreateExplainabilityExport} \
   operation."]

module DescribeForecast : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_forecast_request ->
    ( describe_forecast_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_forecast_request ->
    ( describe_forecast_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Describes a forecast created using the {!module-CreateForecast} operation.\n\n\
  \ In addition to listing the properties provided in the {!module-CreateForecast} request, this \
   operation lists the following properties:\n\n\
  \ \n\
   {ul {- {!Types.type-describe_forecast_response.dataset_group_arn} - The dataset group that \
   provided the training data.} {- {!Types.type-describe_forecast_response.creation_time}} {- \
   {!Types.type-describe_forecast_response.last_modification_time}} {- \
   {!Types.type-describe_forecast_response.status}} {- \
   {!Types.type-describe_forecast_response.message} - If an error occurred, information about the \
   error.}}"]

module DescribeForecastExportJob : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_forecast_export_job_request ->
    ( describe_forecast_export_job_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_forecast_export_job_request ->
    ( describe_forecast_export_job_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Describes a forecast export job created using the {!module-CreateForecastExportJob} operation.\n\n\
  \ In addition to listing the properties provided by the user in the \
   {!module-CreateForecastExportJob} request, this operation lists the following properties:\n\n\
  \ \n\
   {ul {- {!Types.type-describe_forecast_export_job_response.creation_time}} {- \
   {!Types.type-describe_forecast_export_job_response.last_modification_time}} {- \
   {!Types.type-describe_forecast_export_job_response.status}} {- \
   {!Types.type-describe_forecast_export_job_response.message} - If an error occurred, information \
   about the error.}}"]

module DescribeMonitor : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_monitor_request ->
    ( describe_monitor_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_monitor_request ->
    ( describe_monitor_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Describes a monitor resource. In addition to listing the properties provided in the \
   {!module-CreateMonitor} request, this operation lists the following properties:\n\n\
  \ \n\
   {ul {- {!Types.type-describe_monitor_response.baseline}} {- \
   {!Types.type-describe_monitor_response.creation_time}} {- \
   {!Types.type-describe_monitor_response.last_evaluation_time}} {- \
   {!Types.type-describe_monitor_response.last_evaluation_state}} {- \
   {!Types.type-describe_monitor_response.last_modification_time}} {- \
   {!Types.type-describe_monitor_response.message}} {- \
   {!Types.type-describe_monitor_response.status}}}"]

module DescribePredictor : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_predictor_request ->
    ( describe_predictor_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_predictor_request ->
    ( describe_predictor_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This operation is only valid for legacy predictors created with CreatePredictor. If you are not \
   using a legacy predictor, use {!module-DescribeAutoPredictor}.\n\n\
  \  Describes a predictor created using the {!module-CreatePredictor} operation.\n\n\
  \ In addition to listing the properties provided in the {!module-CreatePredictor} request, this \
   operation lists the following properties:\n\n\
  \ \n\
   {ul {- {!Types.type-describe_predictor_response.dataset_import_job_arns} - The dataset import \
   jobs used to import training data.} {- \
   {!Types.type-describe_predictor_response.auto_ml_algorithm_arns} - If AutoML is performed, the \
   algorithms that were evaluated.} {- {!Types.type-describe_predictor_response.creation_time}} {- \
   {!Types.type-describe_predictor_response.last_modification_time}} {- \
   {!Types.type-describe_predictor_response.status}} {- \
   {!Types.type-describe_predictor_response.message} - If an error occurred, information about the \
   error.}}"]

module DescribePredictorBacktestExportJob : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_predictor_backtest_export_job_request ->
    ( describe_predictor_backtest_export_job_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_predictor_backtest_export_job_request ->
    ( describe_predictor_backtest_export_job_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Describes a predictor backtest export job created using the \
   {!module-CreatePredictorBacktestExportJob} operation.\n\n\
  \ In addition to listing the properties provided by the user in the \
   {!module-CreatePredictorBacktestExportJob} request, this operation lists the following \
   properties:\n\n\
  \ \n\
   {ul {- {!Types.type-describe_predictor_backtest_export_job_response.creation_time}} {- \
   {!Types.type-describe_predictor_backtest_export_job_response.last_modification_time}} {- \
   {!Types.type-describe_predictor_backtest_export_job_response.status}} {- \
   {!Types.type-describe_predictor_backtest_export_job_response.message} (if an error occurred)}}"]

module DescribeWhatIfAnalysis : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_what_if_analysis_request ->
    ( describe_what_if_analysis_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_what_if_analysis_request ->
    ( describe_what_if_analysis_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Describes the what-if analysis created using the {!module-CreateWhatIfAnalysis} operation.\n\n\
  \ In addition to listing the properties provided in the {!module-CreateWhatIfAnalysis} request, \
   this operation lists the following properties:\n\n\
  \ \n\
   {ul {- {!Types.type-describe_what_if_analysis_response.creation_time}} {- \
   {!Types.type-describe_what_if_analysis_response.last_modification_time}} {- \
   {!Types.type-describe_what_if_analysis_response.message} - If an error occurred, information \
   about the error.} {- {!Types.type-describe_what_if_analysis_response.status}}}"]

module DescribeWhatIfForecast : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_what_if_forecast_request ->
    ( describe_what_if_forecast_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_what_if_forecast_request ->
    ( describe_what_if_forecast_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Describes the what-if forecast created using the {!module-CreateWhatIfForecast} operation.\n\n\
  \ In addition to listing the properties provided in the {!module-CreateWhatIfForecast} request, \
   this operation lists the following properties:\n\n\
  \ \n\
   {ul {- {!Types.type-describe_what_if_forecast_response.creation_time}} {- \
   {!Types.type-describe_what_if_forecast_response.last_modification_time}} {- \
   {!Types.type-describe_what_if_forecast_response.message} - If an error occurred, information \
   about the error.} {- {!Types.type-describe_what_if_forecast_response.status}}}"]

module DescribeWhatIfForecastExport : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_what_if_forecast_export_request ->
    ( describe_what_if_forecast_export_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_what_if_forecast_export_request ->
    ( describe_what_if_forecast_export_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Describes the what-if forecast export created using the {!module-CreateWhatIfForecastExport} \
   operation.\n\n\
  \ In addition to listing the properties provided in the {!module-CreateWhatIfForecastExport} \
   request, this operation lists the following properties:\n\n\
  \ \n\
   {ul {- {!Types.type-describe_what_if_forecast_export_response.creation_time}} {- \
   {!Types.type-describe_what_if_forecast_export_response.last_modification_time}} {- \
   {!Types.type-describe_what_if_forecast_export_response.message} - If an error occurred, \
   information about the error.} {- \
   {!Types.type-describe_what_if_forecast_export_response.status}}}"]

module GetAccuracyMetrics : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_accuracy_metrics_request ->
    ( get_accuracy_metrics_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_accuracy_metrics_request ->
    ( get_accuracy_metrics_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Provides metrics on the accuracy of the models that were trained by the \
   {!module-CreatePredictor} operation. Use metrics to see how well the model performed and to \
   decide whether to use the predictor to generate a forecast. For more information, see {{: \
   https://docs.aws.amazon.com/forecast/latest/dg/metrics.html }Predictor Metrics}.\n\n\
  \ This operation generates metrics for each backtest window that was evaluated. The number of \
   backtest windows ([NumberOfBacktestWindows]) is specified using the \
   {!Types.type-evaluation_parameters} object, which is optionally included in the \
   {!module-CreatePredictor} request. If [NumberOfBacktestWindows] isn't specified, the number \
   defaults to one.\n\n\
  \ The parameters of the [filling] method determine which items contribute to the metrics. If you \
   want all items to contribute, specify [zero]. If you want only those items that have complete \
   data in the range being evaluated to contribute, specify [nan]. For more information, see \
   {!Types.type-featurization_method}.\n\n\
  \  Before you can get accuracy metrics, the {!Types.type-status} of the predictor must be \
   [ACTIVE], signifying that training has completed. To get the status, use the \
   {!module-DescribePredictor} operation."]

module ListDatasetGroups : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidNextTokenException of invalid_next_token_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_dataset_groups_request ->
    ( list_dataset_groups_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidNextTokenException of invalid_next_token_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_dataset_groups_request ->
    ( list_dataset_groups_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidNextTokenException of invalid_next_token_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a list of dataset groups created using the {{: \
   https://docs.aws.amazon.com/forecast/latest/dg/API_CreateDatasetGroup.html }CreateDatasetGroup} \
   operation. For each dataset group, this operation returns a summary of its properties, \
   including its Amazon Resource Name (ARN). You can retrieve the complete set of properties by \
   using the dataset group ARN with the {{: \
   https://docs.aws.amazon.com/forecast/latest/dg/API_DescribeDatasetGroup.html \
   }DescribeDatasetGroup} operation."]

module ListDatasetImportJobs : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `InvalidNextTokenException of invalid_next_token_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_dataset_import_jobs_request ->
    ( list_dataset_import_jobs_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `InvalidNextTokenException of invalid_next_token_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_dataset_import_jobs_request ->
    ( list_dataset_import_jobs_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `InvalidNextTokenException of invalid_next_token_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a list of dataset import jobs created using the {{: \
   https://docs.aws.amazon.com/forecast/latest/dg/API_CreateDatasetImportJob.html \
   }CreateDatasetImportJob} operation. For each import job, this operation returns a summary of \
   its properties, including its Amazon Resource Name (ARN). You can retrieve the complete set of \
   properties by using the ARN with the {{: \
   https://docs.aws.amazon.com/forecast/latest/dg/API_DescribeDatasetImportJob.html \
   }DescribeDatasetImportJob} operation. You can filter the list by providing an array of {{: \
   https://docs.aws.amazon.com/forecast/latest/dg/API_Filter.html }Filter} objects."]

module ListDatasets : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidNextTokenException of invalid_next_token_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_datasets_request ->
    ( list_datasets_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidNextTokenException of invalid_next_token_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_datasets_request ->
    ( list_datasets_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidNextTokenException of invalid_next_token_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a list of datasets created using the {{: \
   https://docs.aws.amazon.com/forecast/latest/dg/API_CreateDataset.html }CreateDataset} \
   operation. For each dataset, a summary of its properties, including its Amazon Resource Name \
   (ARN), is returned. To retrieve the complete set of properties, use the ARN with the {{: \
   https://docs.aws.amazon.com/forecast/latest/dg/API_DescribeDataset.html }DescribeDataset} \
   operation."]

module ListExplainabilities : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `InvalidNextTokenException of invalid_next_token_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_explainabilities_request ->
    ( list_explainabilities_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `InvalidNextTokenException of invalid_next_token_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_explainabilities_request ->
    ( list_explainabilities_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `InvalidNextTokenException of invalid_next_token_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a list of Explainability resources created using the {!module-CreateExplainability} \
   operation. This operation returns a summary for each Explainability. You can filter the list \
   using an array of {!Types.type-filter} objects.\n\n\
  \ To retrieve the complete set of properties for a particular Explainability resource, use the \
   ARN with the {!module-DescribeExplainability} operation."]

module ListExplainabilityExports : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `InvalidNextTokenException of invalid_next_token_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_explainability_exports_request ->
    ( list_explainability_exports_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `InvalidNextTokenException of invalid_next_token_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_explainability_exports_request ->
    ( list_explainability_exports_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `InvalidNextTokenException of invalid_next_token_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a list of Explainability exports created using the {!module-CreateExplainabilityExport} \
   operation. This operation returns a summary for each Explainability export. You can filter the \
   list using an array of {!Types.type-filter} objects.\n\n\
  \ To retrieve the complete set of properties for a particular Explainability export, use the ARN \
   with the {!module-DescribeExplainability} operation."]

module ListForecastExportJobs : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `InvalidNextTokenException of invalid_next_token_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_forecast_export_jobs_request ->
    ( list_forecast_export_jobs_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `InvalidNextTokenException of invalid_next_token_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_forecast_export_jobs_request ->
    ( list_forecast_export_jobs_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `InvalidNextTokenException of invalid_next_token_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a list of forecast export jobs created using the {!module-CreateForecastExportJob} \
   operation. For each forecast export job, this operation returns a summary of its properties, \
   including its Amazon Resource Name (ARN). To retrieve the complete set of properties, use the \
   ARN with the {!module-DescribeForecastExportJob} operation. You can filter the list using an \
   array of {!Types.type-filter} objects."]

module ListForecasts : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `InvalidNextTokenException of invalid_next_token_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_forecasts_request ->
    ( list_forecasts_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `InvalidNextTokenException of invalid_next_token_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_forecasts_request ->
    ( list_forecasts_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `InvalidNextTokenException of invalid_next_token_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a list of forecasts created using the {!module-CreateForecast} operation. For each \
   forecast, this operation returns a summary of its properties, including its Amazon Resource \
   Name (ARN). To retrieve the complete set of properties, specify the ARN with the \
   {!module-DescribeForecast} operation. You can filter the list using an array of \
   {!Types.type-filter} objects."]

module ListMonitorEvaluations : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_monitor_evaluations_request ->
    ( list_monitor_evaluations_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_monitor_evaluations_request ->
    ( list_monitor_evaluations_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `InvalidNextTokenException of invalid_next_token_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a list of the monitoring evaluation results and predictor events collected by the \
   monitor resource during different windows of time.\n\n\
  \ For information about monitoring see [predictor-monitoring]. For more information about \
   retrieving monitoring results see {{: \
   https://docs.aws.amazon.com/forecast/latest/dg/predictor-monitoring-results.html }Viewing \
   Monitoring Results}."]

module ListMonitors : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `InvalidNextTokenException of invalid_next_token_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_monitors_request ->
    ( list_monitors_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `InvalidNextTokenException of invalid_next_token_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_monitors_request ->
    ( list_monitors_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `InvalidNextTokenException of invalid_next_token_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a list of monitors created with the {!module-CreateMonitor} operation and \
   {!module-CreateAutoPredictor} operation. For each monitor resource, this operation returns of a \
   summary of its properties, including its Amazon Resource Name (ARN). You can retrieve a \
   complete set of properties of a monitor resource by specify the monitor's ARN in the \
   {!module-DescribeMonitor} operation."]

module ListPredictorBacktestExportJobs : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `InvalidNextTokenException of invalid_next_token_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_predictor_backtest_export_jobs_request ->
    ( list_predictor_backtest_export_jobs_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `InvalidNextTokenException of invalid_next_token_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_predictor_backtest_export_jobs_request ->
    ( list_predictor_backtest_export_jobs_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `InvalidNextTokenException of invalid_next_token_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a list of predictor backtest export jobs created using the \
   {!module-CreatePredictorBacktestExportJob} operation. This operation returns a summary for each \
   backtest export job. You can filter the list using an array of {!Types.type-filter} objects.\n\n\
  \ To retrieve the complete set of properties for a particular backtest export job, use the ARN \
   with the {!module-DescribePredictorBacktestExportJob} operation."]

module ListPredictors : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `InvalidNextTokenException of invalid_next_token_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_predictors_request ->
    ( list_predictors_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `InvalidNextTokenException of invalid_next_token_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_predictors_request ->
    ( list_predictors_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `InvalidNextTokenException of invalid_next_token_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a list of predictors created using the {!module-CreateAutoPredictor} or \
   {!module-CreatePredictor} operations. For each predictor, this operation returns a summary of \
   its properties, including its Amazon Resource Name (ARN). \n\n\
  \ You can retrieve the complete set of properties by using the ARN with the \
   {!module-DescribeAutoPredictor} and {!module-DescribePredictor} operations. You can filter the \
   list using an array of {!Types.type-filter} objects."]

module ListTagsForResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_tags_for_resource_request ->
    ( list_tags_for_resource_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_tags_for_resource_request ->
    ( list_tags_for_resource_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Lists the tags for an Amazon Forecast resource."]

module ListWhatIfAnalyses : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `InvalidNextTokenException of invalid_next_token_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_what_if_analyses_request ->
    ( list_what_if_analyses_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `InvalidNextTokenException of invalid_next_token_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_what_if_analyses_request ->
    ( list_what_if_analyses_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `InvalidNextTokenException of invalid_next_token_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a list of what-if analyses created using the {!module-CreateWhatIfAnalysis} operation. \
   For each what-if analysis, this operation returns a summary of its properties, including its \
   Amazon Resource Name (ARN). You can retrieve the complete set of properties by using the \
   what-if analysis ARN with the {!module-DescribeWhatIfAnalysis} operation."]

module ListWhatIfForecastExports : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `InvalidNextTokenException of invalid_next_token_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_what_if_forecast_exports_request ->
    ( list_what_if_forecast_exports_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `InvalidNextTokenException of invalid_next_token_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_what_if_forecast_exports_request ->
    ( list_what_if_forecast_exports_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `InvalidNextTokenException of invalid_next_token_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a list of what-if forecast exports created using the \
   {!module-CreateWhatIfForecastExport} operation. For each what-if forecast export, this \
   operation returns a summary of its properties, including its Amazon Resource Name (ARN). You \
   can retrieve the complete set of properties by using the what-if forecast export ARN with the \
   {!module-DescribeWhatIfForecastExport} operation."]

module ListWhatIfForecasts : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `InvalidNextTokenException of invalid_next_token_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_what_if_forecasts_request ->
    ( list_what_if_forecasts_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `InvalidNextTokenException of invalid_next_token_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_what_if_forecasts_request ->
    ( list_what_if_forecasts_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `InvalidNextTokenException of invalid_next_token_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a list of what-if forecasts created using the {!module-CreateWhatIfForecast} operation. \
   For each what-if forecast, this operation returns a summary of its properties, including its \
   Amazon Resource Name (ARN). You can retrieve the complete set of properties by using the \
   what-if forecast ARN with the {!module-DescribeWhatIfForecast} operation."]

module ResumeResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    resume_resource_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    resume_resource_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Resumes a stopped monitor resource."]

module StopResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    stop_resource_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    stop_resource_request ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Stops a resource.\n\n\
  \ The resource undergoes the following states: [CREATE_STOPPING] and [CREATE_STOPPED]. You \
   cannot resume a resource once it has been stopped.\n\n\
  \ This operation can be applied to the following resources (and their corresponding child \
   resources):\n\n\
  \ \n\
   {ul {- Dataset Import Job} {- Predictor Job} {- Forecast Job} {- Forecast Export Job} {- \
   Predictor Backtest Export Job} {- Explainability Job} {- Explainability Export Job}}"]

module TagResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    tag_resource_request ->
    ( tag_resource_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    tag_resource_request ->
    ( tag_resource_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Associates the specified tags to a resource with the specified [resourceArn]. If existing tags \
   on a resource are not specified in the request parameters, they are not changed. When a \
   resource is deleted, the tags associated with that resource are also deleted."]

module UntagResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    untag_resource_request ->
    ( untag_resource_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    untag_resource_request ->
    ( untag_resource_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Deletes the specified tags from a resource."]

module UpdateDatasetGroup : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidInputException of invalid_input_exception
    | `ResourceInUseException of resource_in_use_exception
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_dataset_group_request ->
    ( update_dataset_group_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_dataset_group_request ->
    ( update_dataset_group_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InvalidInputException of invalid_input_exception
      | `ResourceInUseException of resource_in_use_exception
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Replaces the datasets in a dataset group with the specified datasets.\n\n\
  \  The {!Types.type-status} of the dataset group must be [ACTIVE] before you can use the dataset \
   group to create a predictor. Use the {{: \
   https://docs.aws.amazon.com/forecast/latest/dg/API_DescribeDatasetGroup.html \
   }DescribeDatasetGroup} operation to get the status."]
