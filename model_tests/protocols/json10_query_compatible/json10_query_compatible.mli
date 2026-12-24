[@@@ocaml.text "Query Compatible JSON RPC 10 client library built on EIO."]

open Types

(** {1:types Types} *)

module Types = Types

(** {1:builders Builders} *)

(** {1:operations Operations} *)

(** {1:service Service metadata and endpoint resolution} *)
module QueryCompatibleOperation : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `CustomCodeError of custom_code_error
    | `NoCustomCodeError of no_custom_code_error ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    ( Smaws_Lib.Smithy_api.Types.unit_,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `CustomCodeError of custom_code_error
      | `NoCustomCodeError of no_custom_code_error ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    Smaws_Lib.Smithy_api.Types.unit_ ->
    ( Smaws_Lib.Smithy_api.Types.unit_ Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `CustomCodeError of custom_code_error
      | `NoCustomCodeError of no_custom_code_error ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc ""]

module Service_metadata = Service_metadata

(** {1:serialization Serialization and Deserialization} *)

module Json_serializers = Json_serializers
module Json_deserializers = Json_deserializers
