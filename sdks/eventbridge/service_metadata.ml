let resolve_endpoint : Smaws_Lib.Endpoints.resolver =
 fun (params__ : Smaws_Lib.Endpoints.params) ->
  let module R = Smaws_Lib.Endpoints.Rules in
  let open R.Syntax in
  let region = R.string_param params__ ~name:"Region" ~built_in:(Some "AWS::Region") in
  let use_dual_stack =
    Option.value
      (R.bool_param params__ ~name:"UseDualStack" ~built_in:(Some "AWS::UseDualStack"))
      ~default:false
  in
  let use_fips =
    Option.value
      (R.bool_param params__ ~name:"UseFIPS" ~built_in:(Some "AWS::UseFIPS"))
      ~default:false
  in
  let endpoint = R.string_param params__ ~name:"Endpoint" ~built_in:(Some "SDK::Endpoint") in
  let endpoint_id = R.string_param params__ ~name:"EndpointId" ~built_in:None in
  R.resolve
    [
      (fun () ->
        let* () = R.check (not (Option.is_some endpoint)) in
        let* region in
        let* partition_result = R.partition region in
        let* () = R.check (String.equal partition_result.R.Partition.name "aws-us-gov") in
        let* () = R.check use_fips in
        let* () = R.check use_dual_stack in
        Some
          (Ok
             {
               Smaws_Lib.Endpoints.url =
                 String.concat ""
                   [
                     "https://events.";
                     region;
                     ".";
                     partition_result.R.Partition.dual_stack_dns_suffix;
                   ];
               headers = [];
               properties = [];
             }));
      (fun () ->
        let* endpoint_id in
        let* region in
        let* partition_result = R.partition region in
        R.tree
          [
            (fun () ->
              let* () = R.check (R.is_valid_host_label endpoint_id true) in
              R.tree
                [
                  (fun () ->
                    let* () = R.check (not use_fips) in
                    R.tree
                      [
                        (fun () ->
                          let* endpoint in
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url = endpoint;
                                 headers = [];
                                 properties =
                                   [
                                     ( "authSchemes",
                                       `List
                                         [
                                           `Assoc
                                             [
                                               ("name", `String "sigv4a");
                                               ("signingName", `String "events");
                                               ("signingRegionSet", `List [ `String "*" ]);
                                             ];
                                         ] );
                                   ];
                               }));
                        (fun () ->
                          let* () = R.check use_dual_stack in
                          R.tree
                            [
                              (fun () ->
                                let* () =
                                  R.check partition_result.R.Partition.supports_dual_stack
                                in
                                R.tree
                                  [
                                    (fun () ->
                                      Some
                                        (Ok
                                           {
                                             Smaws_Lib.Endpoints.url =
                                               String.concat ""
                                                 [
                                                   "https://";
                                                   endpoint_id;
                                                   ".endpoint.events.";
                                                   partition_result
                                                     .R.Partition.dual_stack_dns_suffix;
                                                 ];
                                             headers = [];
                                             properties =
                                               [
                                                 ( "authSchemes",
                                                   `List
                                                     [
                                                       `Assoc
                                                         [
                                                           ("name", `String "sigv4a");
                                                           ("signingName", `String "events");
                                                           ( "signingRegionSet",
                                                             `List [ `String "*" ] );
                                                         ];
                                                     ] );
                                               ];
                                           }));
                                  ]);
                              (fun () ->
                                Some
                                  (Error
                                     "DualStack is enabled but this partition does not support \
                                      DualStack"));
                            ]);
                        (fun () ->
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url =
                                   String.concat ""
                                     [
                                       "https://";
                                       endpoint_id;
                                       ".endpoint.events.";
                                       partition_result.R.Partition.dns_suffix;
                                     ];
                                 headers = [];
                                 properties =
                                   [
                                     ( "authSchemes",
                                       `List
                                         [
                                           `Assoc
                                             [
                                               ("name", `String "sigv4a");
                                               ("signingName", `String "events");
                                               ("signingRegionSet", `List [ `String "*" ]);
                                             ];
                                         ] );
                                   ];
                               }));
                      ]);
                  (fun () ->
                    Some
                      (Error
                         "Invalid Configuration: FIPS is not supported with EventBridge \
                          multi-region endpoints."));
                ]);
            (fun () -> Some (Error "EndpointId must be a valid host label."));
          ]);
      (fun () ->
        let* endpoint in
        R.tree
          [
            (fun () ->
              let* () = R.check use_fips in
              Some (Error "Invalid Configuration: FIPS and custom endpoint are not supported"));
            (fun () ->
              let* () = R.check use_dual_stack in
              Some (Error "Invalid Configuration: Dualstack and custom endpoint are not supported"));
            (fun () ->
              Some (Ok { Smaws_Lib.Endpoints.url = endpoint; headers = []; properties = [] }));
          ]);
      (fun () ->
        let* region in
        R.tree
          [
            (fun () ->
              let* partition_result = R.partition region in
              R.tree
                [
                  (fun () ->
                    let* () = R.check use_fips in
                    let* () = R.check use_dual_stack in
                    R.tree
                      [
                        (fun () ->
                          let* () = R.check partition_result.R.Partition.supports_fips in
                          let* () = R.check partition_result.R.Partition.supports_dual_stack in
                          R.tree
                            [
                              (fun () ->
                                Some
                                  (Ok
                                     {
                                       Smaws_Lib.Endpoints.url =
                                         String.concat ""
                                           [
                                             "https://events-fips.";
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
                               "FIPS and DualStack are enabled, but this partition does not \
                                support one or both"));
                      ]);
                  (fun () ->
                    let* () = R.check use_fips in
                    R.tree
                      [
                        (fun () ->
                          let* () = R.check partition_result.R.Partition.supports_fips in
                          R.tree
                            [
                              (fun () ->
                                let* () = R.check (String.equal region "us-gov-east-1") in
                                Some
                                  (Ok
                                     {
                                       Smaws_Lib.Endpoints.url =
                                         "https://events.us-gov-east-1.amazonaws.com";
                                       headers = [];
                                       properties = [];
                                     }));
                              (fun () ->
                                let* () = R.check (String.equal region "us-gov-west-1") in
                                Some
                                  (Ok
                                     {
                                       Smaws_Lib.Endpoints.url =
                                         "https://events.us-gov-west-1.amazonaws.com";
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
                                             "https://events-fips.";
                                             region;
                                             ".";
                                             partition_result.R.Partition.dns_suffix;
                                           ];
                                       headers = [];
                                       properties = [];
                                     }));
                            ]);
                        (fun () ->
                          Some (Error "FIPS is enabled but this partition does not support FIPS"));
                      ]);
                  (fun () ->
                    let* () = R.check use_dual_stack in
                    R.tree
                      [
                        (fun () ->
                          let* () = R.check partition_result.R.Partition.supports_dual_stack in
                          R.tree
                            [
                              (fun () ->
                                Some
                                  (Ok
                                     {
                                       Smaws_Lib.Endpoints.url =
                                         String.concat ""
                                           [
                                             "https://events.";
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
                               "DualStack is enabled but this partition does not support DualStack"));
                      ]);
                  (fun () ->
                    Some
                      (Ok
                         {
                           Smaws_Lib.Endpoints.url =
                             String.concat ""
                               [
                                 "https://events.";
                                 region;
                                 ".";
                                 partition_result.R.Partition.dns_suffix;
                               ];
                           headers = [];
                           properties = [];
                         }));
                ]);
          ]);
      (fun () -> Some (Error "Invalid Configuration: Missing Region"));
    ]

let service =
  let open Smaws_Lib.Service in
  {
    namespace = "events";
    endpointPrefix = "events";
    version = "2015-10-07";
    protocol = Smaws_Lib.Service.AwsJson_1_1;
    endpoint_resolver = Some resolve_endpoint;
    query_compatible = false;
  }
