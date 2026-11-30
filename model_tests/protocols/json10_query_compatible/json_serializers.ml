open Smaws_Lib.Json.SerializeHelpers
open Types

let no_custom_code_error_to_yojson (x : no_custom_code_error) =
  assoc_to_yojson
    [
      ("message", option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.message);
    ]

let custom_code_error_to_yojson (x : custom_code_error) =
  assoc_to_yojson
    [
      ("message", option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.message);
    ]
