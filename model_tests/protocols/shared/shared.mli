open Types

(** {1:types Types} *)

module Types = Types

(** {1:builders Builders} *)

val make_greeting_struct : ?hi:Smaws_Lib.Smithy_api.Types.string_ -> unit -> greeting_struct
(** {1:serialization Serialization and Deserialization} *)

module Query_serializers = Query_serializers
module Query_deserializers = Query_deserializers
module Json_serializers = Json_serializers
module Json_deserializers = Json_deserializers
