let resolve_endpoint : Smaws_Lib.Endpoints.resolver =
 fun (params__ : Smaws_Lib.Endpoints.params) ->
  let module R = Smaws_Lib.Endpoints.Rules in
  let open R.Syntax in
  match R.string_param params__ ~name:"Region" ~built_in:(Some "AWS::Region") with
  | None -> R.missing "Region"
  | Some region -> (
      let endpoint = R.string_param params__ ~name:"Endpoint" ~built_in:(Some "SDK::Endpoint") in
      let use_fips =
        Option.value
          (R.bool_param params__ ~name:"UseFIPS" ~built_in:(Some "AWS::UseFIPS"))
          ~default:false
      in
      let use_dual_stack =
        Option.value
          (R.bool_param params__ ~name:"UseDualStack" ~built_in:(Some "AWS::UseDualStack"))
          ~default:false
      in
      match R.string_param params__ ~name:"ServiceType" ~built_in:None with
      | None -> R.missing "ServiceType"
      | Some service_type ->
          R.resolve
            [
              (fun () ->
                let* endpoint in
                Some (Ok { Smaws_Lib.Endpoints.url = endpoint; headers = []; properties = [] }));
              (fun () ->
                let* partition_result = R.partition region in
                R.tree
                  [
                    (fun () ->
                      let* () = R.check (String.equal service_type "ACM-ACME") in
                      R.tree
                        [
                          (fun () ->
                            let* endpoint in
                            Some
                              (Ok
                                 {
                                   Smaws_Lib.Endpoints.url = endpoint;
                                   headers = [];
                                   properties = [];
                                 }));
                          (fun () ->
                            let* () =
                              R.check (String.equal partition_result.R.Partition.name "aws")
                            in
                            R.tree
                              [
                                (fun () ->
                                  let* () = R.check use_fips in
                                  Some
                                    (Error "FIPS endpoints are not available for ACME operations"));
                                (fun () ->
                                  Some
                                    (Ok
                                       {
                                         Smaws_Lib.Endpoints.url =
                                           String.concat ""
                                             [
                                               "https://acm-acme.";
                                               region;
                                               ".";
                                               partition_result.R.Partition.dual_stack_dns_suffix;
                                             ];
                                         headers = [];
                                         properties = [];
                                       }));
                              ]);
                          (fun () ->
                            Some
                              (Error
                                 "ACME operations are only available in commercial AWS partitions"));
                        ]);
                    (fun () ->
                      R.tree
                        [
                          (fun () ->
                            let* () = R.check use_fips in
                            let* () = R.check use_dual_stack in
                            Some
                              (Ok
                                 {
                                   Smaws_Lib.Endpoints.url =
                                     String.concat ""
                                       [
                                         "https://acm-fips.";
                                         region;
                                         ".";
                                         partition_result.R.Partition.dual_stack_dns_suffix;
                                       ];
                                   headers = [];
                                   properties = [];
                                 }));
                          (fun () ->
                            let* () = R.check use_fips in
                            R.tree
                              [
                                (fun () ->
                                  let* () =
                                    R.check
                                      (String.equal partition_result.R.Partition.name "aws-us-gov")
                                  in
                                  Some
                                    (Ok
                                       {
                                         Smaws_Lib.Endpoints.url =
                                           String.concat ""
                                             [ "https://acm."; region; ".amazonaws.com" ];
                                         headers = [];
                                         properties = [];
                                       }));
                                (fun () ->
                                  Some
                                    (Ok
                                       {
                                         Smaws_Lib.Endpoints.url =
                                           String.concat ""
                                             [
                                               "https://acm-fips.";
                                               region;
                                               ".";
                                               partition_result.R.Partition.dns_suffix;
                                             ];
                                         headers = [];
                                         properties = [];
                                       }));
                              ]);
                          (fun () ->
                            let* () = R.check use_dual_stack in
                            Some
                              (Ok
                                 {
                                   Smaws_Lib.Endpoints.url =
                                     String.concat ""
                                       [
                                         "https://acm.";
                                         region;
                                         ".";
                                         partition_result.R.Partition.dual_stack_dns_suffix;
                                       ];
                                   headers = [];
                                   properties = [];
                                 }));
                          (fun () ->
                            Some
                              (Ok
                                 {
                                   Smaws_Lib.Endpoints.url =
                                     String.concat ""
                                       [
                                         "https://acm.";
                                         region;
                                         ".";
                                         partition_result.R.Partition.dns_suffix;
                                       ];
                                   headers = [];
                                   properties = [];
                                 }));
                        ]);
                  ]);
              (fun () -> Some (Error "Region must be set to resolve an endpoint."));
            ])

let service =
  let open Smaws_Lib.Service in
  {
    namespace = "acm";
    endpointPrefix = "acm";
    version = "2015-12-08";
    protocol = Smaws_Lib.Service.AwsJson_1_1;
    endpoint_resolver = Some resolve_endpoint;
    query_compatible = false;
  }
