open Smaws_Lib.Json.DeserializeHelpers
open Types

let timestamp_of_yojson = string_of_yojson
let double_of_yojson = double_of_yojson

let data_point_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     value = option_of_yojson (value_for_key double_of_yojson "Value") _list path;
     timestamp = option_of_yojson (value_for_key timestamp_of_yojson "Timestamp") _list path;
   }
    : data_point)

let time_series_of_yojson tree path = list_of_yojson data_point_of_yojson tree path
let statistic_of_yojson = string_of_yojson
let error_message_of_yojson = string_of_yojson

let resource_not_found_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : resource_not_found_exception)

let resource_in_use_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : resource_in_use_exception)

let predictions_of_yojson tree path =
  map_of_yojson statistic_of_yojson time_series_of_yojson tree path

let forecast_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ predictions = option_of_yojson (value_for_key predictions_of_yojson "Predictions") _list path }
    : forecast)

let query_what_if_forecast_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ forecast = option_of_yojson (value_for_key forecast_of_yojson "Forecast") _list path }
    : query_what_if_forecast_response)

let long_arn_of_yojson = string_of_yojson
let date_time_of_yojson = string_of_yojson
let attribute_value_of_yojson = string_of_yojson
let attribute_name_of_yojson = string_of_yojson

let filters_of_yojson tree path =
  map_of_yojson attribute_name_of_yojson attribute_value_of_yojson tree path

let next_token_of_yojson = string_of_yojson

let query_what_if_forecast_request_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_token = option_of_yojson (value_for_key next_token_of_yojson "NextToken") _list path;
     filters = value_for_key_or ~default:[] filters_of_yojson "Filters" _list path;
     end_date = option_of_yojson (value_for_key date_time_of_yojson "EndDate") _list path;
     start_date = option_of_yojson (value_for_key date_time_of_yojson "StartDate") _list path;
     what_if_forecast_arn =
       value_for_key_or ~default:"" long_arn_of_yojson "WhatIfForecastArn" _list path;
   }
    : query_what_if_forecast_request)

let limit_exceeded_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : limit_exceeded_exception)

let invalid_next_token_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : invalid_next_token_exception)

let invalid_input_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : invalid_input_exception)

let query_forecast_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ forecast = option_of_yojson (value_for_key forecast_of_yojson "Forecast") _list path }
    : query_forecast_response)

let arn_of_yojson = string_of_yojson

let query_forecast_request_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_token = option_of_yojson (value_for_key next_token_of_yojson "NextToken") _list path;
     filters = value_for_key_or ~default:[] filters_of_yojson "Filters" _list path;
     end_date = option_of_yojson (value_for_key date_time_of_yojson "EndDate") _list path;
     start_date = option_of_yojson (value_for_key date_time_of_yojson "StartDate") _list path;
     forecast_arn = value_for_key_or ~default:"" arn_of_yojson "ForecastArn" _list path;
   }
    : query_forecast_request)
