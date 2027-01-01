let service =
  let open Smaws_Lib.Service in
  {
    namespace = "jsonrpc10";
    endpointPrefix = "<blank>";
    version = "2020-07-14";
    protocol = Smaws_Lib.Service.AwsJson_1_0;
    endpoint_resolver = None;
  }
