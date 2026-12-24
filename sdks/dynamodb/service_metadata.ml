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
  let account_id =
    R.string_param params__ ~name:"AccountId" ~built_in:(Some "AWS::Auth::AccountId")
  in
  let account_id_endpoint_mode =
    R.string_param params__ ~name:"AccountIdEndpointMode"
      ~built_in:(Some "AWS::Auth::AccountIdEndpointMode")
  in
  let resource_arn = R.string_param params__ ~name:"ResourceArn" ~built_in:None in
  let resource_arn_list = R.string_array_param params__ ~name:"ResourceArnList" ~built_in:None in
  R.resolve
    [
      (fun () ->
        let* endpoint in
        let* region in
        let* partition_result = R.partition region in
        R.tree
          [
            (fun () ->
              let* () = R.check use_fips in
              Some (Error "Invalid Configuration: FIPS and custom endpoint are not supported"));
            (fun () ->
              let* () = R.check use_dual_stack in
              Some (Error "Invalid Configuration: Dualstack and custom endpoint are not supported"));
            (fun () ->
              let* () =
                R.check
                  (String.equal endpoint
                     (String.concat ""
                        [
                          "https://dynamodb.";
                          region;
                          ".";
                          partition_result.R.Partition.dual_stack_dns_suffix;
                        ]))
              in
              Some
                (Error
                   "Endpoint override is not supported for dual-stack endpoints. Please enable \
                    dual-stack functionality by enabling the configuration. For more details, see: \
                    https://docs.aws.amazon.com/sdkref/latest/guide/feature-endpoints.html"));
            (fun () ->
              Some (Ok { Smaws_Lib.Endpoints.url = endpoint; headers = []; properties = [] }));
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
                    let* () = R.check (String.equal region "local") in
                    R.tree
                      [
                        (fun () ->
                          let* () = R.check use_fips in
                          Some
                            (Error
                               "Invalid Configuration: FIPS and local endpoint are not supported"));
                        (fun () ->
                          let* () = R.check use_dual_stack in
                          Some
                            (Error
                               "Invalid Configuration: Dualstack and local endpoint are not \
                                supported"));
                        (fun () ->
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url = "http://localhost:8000";
                                 headers = [];
                                 properties =
                                   [
                                     ( "authSchemes",
                                       `List
                                         [
                                           `Assoc
                                             [
                                               ("name", `String "sigv4");
                                               ("signingName", `String "dynamodb");
                                               ("signingRegion", `String "us-east-1");
                                             ];
                                         ] );
                                   ];
                               }));
                      ]);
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
                                let* account_id_endpoint_mode in
                                let* () =
                                  R.check (String.equal account_id_endpoint_mode "required")
                                in
                                R.tree
                                  [
                                    (fun () ->
                                      Some
                                        (Error
                                           "Invalid Configuration: AccountIdEndpointMode is \
                                            required and FIPS is enabled, but FIPS account \
                                            endpoints are not supported"));
                                  ]);
                              (fun () ->
                                Some
                                  (Ok
                                     {
                                       Smaws_Lib.Endpoints.url =
                                         String.concat ""
                                           [
                                             "https://dynamodb-fips.";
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
                                let* () =
                                  R.check
                                    (String.equal partition_result.R.Partition.name "aws-us-gov")
                                in
                                R.tree
                                  [
                                    (fun () ->
                                      let* account_id_endpoint_mode in
                                      let* () =
                                        R.check (String.equal account_id_endpoint_mode "required")
                                      in
                                      R.tree
                                        [
                                          (fun () ->
                                            Some
                                              (Error
                                                 "Invalid Configuration: AccountIdEndpointMode is \
                                                  required and FIPS is enabled, but FIPS account \
                                                  endpoints are not supported"));
                                        ]);
                                    (fun () ->
                                      Some
                                        (Ok
                                           {
                                             Smaws_Lib.Endpoints.url =
                                               String.concat ""
                                                 [
                                                   "https://dynamodb.";
                                                   region;
                                                   ".";
                                                   partition_result.R.Partition.dns_suffix;
                                                 ];
                                             headers = [];
                                             properties = [];
                                           }));
                                  ]);
                              (fun () ->
                                let* account_id_endpoint_mode in
                                let* () =
                                  R.check (String.equal account_id_endpoint_mode "required")
                                in
                                R.tree
                                  [
                                    (fun () ->
                                      Some
                                        (Error
                                           "Invalid Configuration: AccountIdEndpointMode is \
                                            required and FIPS is enabled, but FIPS account \
                                            endpoints are not supported"));
                                  ]);
                              (fun () ->
                                Some
                                  (Ok
                                     {
                                       Smaws_Lib.Endpoints.url =
                                         String.concat ""
                                           [
                                             "https://dynamodb-fips.";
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
                                let* account_id_endpoint_mode in
                                let* () =
                                  R.check (not (String.equal account_id_endpoint_mode "disabled"))
                                in
                                let* () =
                                  R.check (String.equal partition_result.R.Partition.name "aws")
                                in
                                let* () = R.check (not use_fips) in
                                let* resource_arn in
                                let* parsed_arn = R.parse_arn resource_arn in
                                let* () =
                                  R.check (String.equal parsed_arn.R.Arn.service "dynamodb")
                                in
                                let* () =
                                  R.check (R.is_valid_host_label parsed_arn.R.Arn.region false)
                                in
                                let* () = R.check (String.equal parsed_arn.R.Arn.region region) in
                                let* () =
                                  R.check (R.is_valid_host_label parsed_arn.R.Arn.account_id false)
                                in
                                Some
                                  (Ok
                                     {
                                       Smaws_Lib.Endpoints.url =
                                         String.concat ""
                                           [
                                             "https://";
                                             parsed_arn.R.Arn.account_id;
                                             ".ddb.";
                                             region;
                                             ".";
                                             partition_result.R.Partition.dual_stack_dns_suffix;
                                           ];
                                       headers = [];
                                       properties = [ ("metricValues", `List [ `String "O" ]) ];
                                     }));
                              (fun () ->
                                let* account_id_endpoint_mode in
                                let* () =
                                  R.check (not (String.equal account_id_endpoint_mode "disabled"))
                                in
                                let* () =
                                  R.check (String.equal partition_result.R.Partition.name "aws")
                                in
                                let* () = R.check (not use_fips) in
                                let* resource_arn_list in
                                let* first_arn = R.nth resource_arn_list 0 in
                                let* parsed_arn = R.parse_arn first_arn in
                                let* () =
                                  R.check (String.equal parsed_arn.R.Arn.service "dynamodb")
                                in
                                let* () =
                                  R.check (R.is_valid_host_label parsed_arn.R.Arn.region false)
                                in
                                let* () = R.check (String.equal parsed_arn.R.Arn.region region) in
                                let* () =
                                  R.check (R.is_valid_host_label parsed_arn.R.Arn.account_id false)
                                in
                                Some
                                  (Ok
                                     {
                                       Smaws_Lib.Endpoints.url =
                                         String.concat ""
                                           [
                                             "https://";
                                             parsed_arn.R.Arn.account_id;
                                             ".ddb.";
                                             region;
                                             ".";
                                             partition_result.R.Partition.dual_stack_dns_suffix;
                                           ];
                                       headers = [];
                                       properties = [ ("metricValues", `List [ `String "O" ]) ];
                                     }));
                              (fun () ->
                                let* account_id_endpoint_mode in
                                let* () =
                                  R.check (not (String.equal account_id_endpoint_mode "disabled"))
                                in
                                let* () =
                                  R.check (String.equal partition_result.R.Partition.name "aws")
                                in
                                let* () = R.check (not use_fips) in
                                let* account_id in
                                R.tree
                                  [
                                    (fun () ->
                                      let* () = R.check (R.is_valid_host_label account_id false) in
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
                                                         account_id;
                                                         ".ddb.";
                                                         region;
                                                         ".";
                                                         partition_result
                                                           .R.Partition.dual_stack_dns_suffix;
                                                       ];
                                                   headers = [];
                                                   properties =
                                                     [ ("metricValues", `List [ `String "O" ]) ];
                                                 }));
                                        ]);
                                    (fun () ->
                                      Some
                                        (Error "Credentials-sourced account ID parameter is invalid"));
                                  ]);
                              (fun () ->
                                let* account_id_endpoint_mode in
                                let* () =
                                  R.check (String.equal account_id_endpoint_mode "required")
                                in
                                R.tree
                                  [
                                    (fun () ->
                                      let* () = R.check (not use_fips) in
                                      R.tree
                                        [
                                          (fun () ->
                                            let* () =
                                              R.check
                                                (String.equal partition_result.R.Partition.name
                                                   "aws")
                                            in
                                            R.tree
                                              [
                                                (fun () ->
                                                  Some
                                                    (Error
                                                       "AccountIdEndpointMode is required but no \
                                                        AccountID was provided or able to be \
                                                        loaded"));
                                              ]);
                                          (fun () ->
                                            Some
                                              (Error
                                                 "Invalid Configuration: AccountIdEndpointMode is \
                                                  required but account endpoints are not supported \
                                                  in this partition"));
                                        ]);
                                    (fun () ->
                                      Some
                                        (Error
                                           "Invalid Configuration: AccountIdEndpointMode is \
                                            required and FIPS is enabled, but FIPS account \
                                            endpoints are not supported"));
                                  ]);
                              (fun () ->
                                Some
                                  (Ok
                                     {
                                       Smaws_Lib.Endpoints.url =
                                         String.concat ""
                                           [
                                             "https://dynamodb.";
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
                    let* account_id_endpoint_mode in
                    let* () = R.check (not (String.equal account_id_endpoint_mode "disabled")) in
                    let* () = R.check (String.equal partition_result.R.Partition.name "aws") in
                    let* () = R.check (not use_fips) in
                    let* resource_arn in
                    let* parsed_arn = R.parse_arn resource_arn in
                    let* () = R.check (String.equal parsed_arn.R.Arn.service "dynamodb") in
                    let* () = R.check (R.is_valid_host_label parsed_arn.R.Arn.region false) in
                    let* () = R.check (String.equal parsed_arn.R.Arn.region region) in
                    let* () = R.check (R.is_valid_host_label parsed_arn.R.Arn.account_id false) in
                    Some
                      (Ok
                         {
                           Smaws_Lib.Endpoints.url =
                             String.concat ""
                               [
                                 "https://";
                                 parsed_arn.R.Arn.account_id;
                                 ".ddb.";
                                 region;
                                 ".";
                                 partition_result.R.Partition.dns_suffix;
                               ];
                           headers = [];
                           properties = [ ("metricValues", `List [ `String "O" ]) ];
                         }));
                  (fun () ->
                    let* account_id_endpoint_mode in
                    let* () = R.check (not (String.equal account_id_endpoint_mode "disabled")) in
                    let* () = R.check (String.equal partition_result.R.Partition.name "aws") in
                    let* () = R.check (not use_fips) in
                    let* resource_arn_list in
                    let* first_arn = R.nth resource_arn_list 0 in
                    let* parsed_arn = R.parse_arn first_arn in
                    let* () = R.check (String.equal parsed_arn.R.Arn.service "dynamodb") in
                    let* () = R.check (R.is_valid_host_label parsed_arn.R.Arn.region false) in
                    let* () = R.check (String.equal parsed_arn.R.Arn.region region) in
                    let* () = R.check (R.is_valid_host_label parsed_arn.R.Arn.account_id false) in
                    Some
                      (Ok
                         {
                           Smaws_Lib.Endpoints.url =
                             String.concat ""
                               [
                                 "https://";
                                 parsed_arn.R.Arn.account_id;
                                 ".ddb.";
                                 region;
                                 ".";
                                 partition_result.R.Partition.dns_suffix;
                               ];
                           headers = [];
                           properties = [ ("metricValues", `List [ `String "O" ]) ];
                         }));
                  (fun () ->
                    let* account_id_endpoint_mode in
                    let* () = R.check (not (String.equal account_id_endpoint_mode "disabled")) in
                    let* () = R.check (String.equal partition_result.R.Partition.name "aws") in
                    let* () = R.check (not use_fips) in
                    let* account_id in
                    R.tree
                      [
                        (fun () ->
                          let* () = R.check (R.is_valid_host_label account_id false) in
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
                                             account_id;
                                             ".ddb.";
                                             region;
                                             ".";
                                             partition_result.R.Partition.dns_suffix;
                                           ];
                                       headers = [];
                                       properties = [ ("metricValues", `List [ `String "O" ]) ];
                                     }));
                            ]);
                        (fun () ->
                          Some (Error "Credentials-sourced account ID parameter is invalid"));
                      ]);
                  (fun () ->
                    let* account_id_endpoint_mode in
                    let* () = R.check (String.equal account_id_endpoint_mode "required") in
                    R.tree
                      [
                        (fun () ->
                          let* () = R.check (not use_fips) in
                          R.tree
                            [
                              (fun () ->
                                let* () =
                                  R.check (String.equal partition_result.R.Partition.name "aws")
                                in
                                R.tree
                                  [
                                    (fun () ->
                                      Some
                                        (Error
                                           "AccountIdEndpointMode is required but no AccountID was \
                                            provided or able to be loaded"));
                                  ]);
                              (fun () ->
                                Some
                                  (Error
                                     "Invalid Configuration: AccountIdEndpointMode is required but \
                                      account endpoints are not supported in this partition"));
                            ]);
                        (fun () ->
                          Some
                            (Error
                               "Invalid Configuration: AccountIdEndpointMode is required and FIPS \
                                is enabled, but FIPS account endpoints are not supported"));
                      ]);
                  (fun () ->
                    Some
                      (Ok
                         {
                           Smaws_Lib.Endpoints.url =
                             String.concat ""
                               [
                                 "https://dynamodb.";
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
    namespace = "dynamodb";
    endpointPrefix = "dynamodb";
    version = "2012-08-10";
    protocol = Smaws_Lib.Service.AwsJson_1_0;
    endpoint_resolver = Some resolve_endpoint;
    query_compatible = false;
  }
