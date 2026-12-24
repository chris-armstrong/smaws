open Types

module DescribeStream : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    describe_stream_input ->
    ( describe_stream_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    describe_stream_input ->
    ( describe_stream_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns information about a stream, including the current status of the stream, its Amazon \
   Resource Name (ARN), the composition of its shards, and its corresponding DynamoDB table.\n\n\
  \  You can call {!module-DescribeStream} at a maximum rate of 10 times per second.\n\n\
  \  Each shard in the stream has a {!Types.type-sequence_number_range} associated with it. If the \
   {!Types.type-sequence_number_range} has a [StartingSequenceNumber] but no \
   [EndingSequenceNumber], then the shard is still open (able to receive more stream records). If \
   both [StartingSequenceNumber] and [EndingSequenceNumber] are present, then that shard is closed \
   and can no longer receive more data."]

module GetRecords : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ExpiredIteratorException of expired_iterator_exception
    | `InternalServerError of internal_server_error
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TrimmedDataAccessException of trimmed_data_access_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_records_input ->
    ( get_records_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ExpiredIteratorException of expired_iterator_exception
      | `InternalServerError of internal_server_error
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `TrimmedDataAccessException of trimmed_data_access_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_records_input ->
    ( get_records_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `ExpiredIteratorException of expired_iterator_exception
      | `InternalServerError of internal_server_error
      | `LimitExceededException of limit_exceeded_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `TrimmedDataAccessException of trimmed_data_access_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Retrieves the stream records from a given shard.\n\n\
  \ Specify a shard iterator using the {!Types.type-get_records_input.shard_iterator} parameter. \
   The shard iterator specifies the position in the shard from which you want to start reading \
   stream records sequentially. If there are no stream records available in the portion of the \
   shard that the iterator points to, {!module-GetRecords} returns an empty list. Note that it \
   might take multiple calls to get to a portion of the shard that contains stream records.\n\n\
  \   {!module-GetRecords} can retrieve a maximum of 1 MB of data or 1000 stream records, \
   whichever comes first."]

module GetShardIterator : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `ResourceNotFoundException of resource_not_found_exception
    | `TrimmedDataAccessException of trimmed_data_access_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_shard_iterator_input ->
    ( get_shard_iterator_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `ResourceNotFoundException of resource_not_found_exception
      | `TrimmedDataAccessException of trimmed_data_access_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_shard_iterator_input ->
    ( get_shard_iterator_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `ResourceNotFoundException of resource_not_found_exception
      | `TrimmedDataAccessException of trimmed_data_access_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a shard iterator. A shard iterator provides information about how to retrieve the \
   stream records from within a shard. Use the shard iterator in a subsequent {!module-GetRecords} \
   request to read the stream records from the shard.\n\n\
  \  A shard iterator expires 15 minutes after it is returned to the requester."]

module ListStreams : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerError of internal_server_error
    | `ResourceNotFoundException of resource_not_found_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_streams_input ->
    ( list_streams_output,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `ResourceNotFoundException of resource_not_found_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_streams_input ->
    ( list_streams_output Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `InternalServerError of internal_server_error
      | `ResourceNotFoundException of resource_not_found_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns an array of stream ARNs associated with the current account and endpoint. If the \
   {!Types.type-list_streams_input.table_name} parameter is present, then {!module-ListStreams} \
   will return only the streams ARNs for that table.\n\n\
  \  You can call {!module-ListStreams} at a maximum rate of 5 times per second."]
