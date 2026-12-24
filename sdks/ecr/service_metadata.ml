let resolve_endpoint : Smaws_Lib.Endpoints.resolver =
 fun (params__ : Smaws_Lib.Endpoints.params) ->
  let module R = Smaws_Lib.Endpoints.Rules in
  let open R.Syntax in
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
  let region = R.string_param params__ ~name:"Region" ~built_in:(Some "AWS::Region") in
  R.resolve
    [
      (fun () ->
        let* endpoint in
        R.tree
          [
            (fun () ->
              let* () = R.check use_fips in
              Some (Error "Invalid Configuration: FIPS and custom endpoint are not supported"));
            (fun () ->
              R.tree
                [
                  (fun () ->
                    let* () = R.check use_dual_stack in
                    Some
                      (Error
                         "Invalid Configuration: Dualstack and custom endpoint are not supported"));
                  (fun () ->
                    Some (Ok { Smaws_Lib.Endpoints.url = endpoint; headers = []; properties = [] }));
                ]);
          ]);
      (fun () ->
        R.tree
          [
            (fun () ->
              let* region in
              R.tree
                [
                  (fun () ->
                    let* partition_result = R.partition region in
                    R.tree
                      [
                        (fun () ->
                          let* () =
                            R.check (String.equal partition_result.R.Partition.name "aws")
                          in
                          let* () = R.check (not use_fips) in
                          let* () = R.check (not use_dual_stack) in
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url =
                                   String.concat ""
                                     [
                                       "https://api.ecr.";
                                       region;
                                       ".";
                                       partition_result.R.Partition.dns_suffix;
                                     ];
                                 headers = [];
                                 properties = [];
                               }));
                        (fun () ->
                          let* () =
                            R.check (String.equal partition_result.R.Partition.name "aws")
                          in
                          let* () = R.check (not use_fips) in
                          let* () = R.check use_dual_stack in
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url =
                                   String.concat ""
                                     [
                                       "https://ecr.";
                                       region;
                                       ".";
                                       partition_result.R.Partition.dual_stack_dns_suffix;
                                     ];
                                 headers = [];
                                 properties = [];
                               }));
                        (fun () ->
                          let* () =
                            R.check (String.equal partition_result.R.Partition.name "aws")
                          in
                          let* () = R.check use_fips in
                          let* () = R.check (not use_dual_stack) in
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url =
                                   String.concat ""
                                     [
                                       "https://api.ecr-fips.";
                                       region;
                                       ".";
                                       partition_result.R.Partition.dns_suffix;
                                     ];
                                 headers = [];
                                 properties = [];
                               }));
                        (fun () ->
                          let* () =
                            R.check (String.equal partition_result.R.Partition.name "aws")
                          in
                          let* () = R.check use_fips in
                          let* () = R.check use_dual_stack in
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url =
                                   String.concat ""
                                     [
                                       "https://ecr-fips.";
                                       region;
                                       ".";
                                       partition_result.R.Partition.dual_stack_dns_suffix;
                                     ];
                                 headers = [];
                                 properties = [];
                               }));
                        (fun () ->
                          let* () =
                            R.check (String.equal partition_result.R.Partition.name "aws-us-gov")
                          in
                          let* () = R.check (not use_fips) in
                          let* () = R.check (not use_dual_stack) in
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url =
                                   String.concat ""
                                     [
                                       "https://api.ecr.";
                                       region;
                                       ".";
                                       partition_result.R.Partition.dns_suffix;
                                     ];
                                 headers = [];
                                 properties = [];
                               }));
                        (fun () ->
                          let* () =
                            R.check (String.equal partition_result.R.Partition.name "aws-us-gov")
                          in
                          let* () = R.check (not use_fips) in
                          let* () = R.check use_dual_stack in
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url =
                                   String.concat ""
                                     [
                                       "https://ecr.";
                                       region;
                                       ".";
                                       partition_result.R.Partition.dual_stack_dns_suffix;
                                     ];
                                 headers = [];
                                 properties = [];
                               }));
                        (fun () ->
                          let* () =
                            R.check (String.equal partition_result.R.Partition.name "aws-us-gov")
                          in
                          let* () = R.check use_fips in
                          let* () = R.check (not use_dual_stack) in
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url =
                                   String.concat ""
                                     [
                                       "https://api.ecr-fips.";
                                       region;
                                       ".";
                                       partition_result.R.Partition.dns_suffix;
                                     ];
                                 headers = [];
                                 properties = [];
                               }));
                        (fun () ->
                          let* () =
                            R.check (String.equal partition_result.R.Partition.name "aws-us-gov")
                          in
                          let* () = R.check use_fips in
                          let* () = R.check use_dual_stack in
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url =
                                   String.concat ""
                                     [
                                       "https://ecr-fips.";
                                       region;
                                       ".";
                                       partition_result.R.Partition.dual_stack_dns_suffix;
                                     ];
                                 headers = [];
                                 properties = [];
                               }));
                        (fun () ->
                          let* () =
                            R.check (String.equal partition_result.R.Partition.name "aws-cn")
                          in
                          let* () = R.check (not use_fips) in
                          let* () = R.check (not use_dual_stack) in
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url =
                                   String.concat ""
                                     [
                                       "https://api.ecr.";
                                       region;
                                       ".";
                                       partition_result.R.Partition.dns_suffix;
                                     ];
                                 headers = [];
                                 properties = [];
                               }));
                        (fun () ->
                          let* () =
                            R.check (String.equal partition_result.R.Partition.name "aws-cn")
                          in
                          let* () = R.check (not use_fips) in
                          let* () = R.check use_dual_stack in
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url =
                                   String.concat ""
                                     [
                                       "https://ecr.";
                                       region;
                                       ".";
                                       partition_result.R.Partition.dual_stack_dns_suffix;
                                     ];
                                 headers = [];
                                 properties = [];
                               }));
                        (fun () ->
                          let* () =
                            R.check (String.equal partition_result.R.Partition.name "aws-cn")
                          in
                          let* () = R.check use_fips in
                          let* () = R.check (not use_dual_stack) in
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url =
                                   String.concat ""
                                     [
                                       "https://api.ecr-fips.";
                                       region;
                                       ".";
                                       partition_result.R.Partition.dns_suffix;
                                     ];
                                 headers = [];
                                 properties = [];
                               }));
                        (fun () ->
                          let* () =
                            R.check (String.equal partition_result.R.Partition.name "aws-cn")
                          in
                          let* () = R.check use_fips in
                          let* () = R.check use_dual_stack in
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url =
                                   String.concat ""
                                     [
                                       "https://ecr-fips.";
                                       region;
                                       ".";
                                       partition_result.R.Partition.dual_stack_dns_suffix;
                                     ];
                                 headers = [];
                                 properties = [];
                               }));
                        (fun () ->
                          let* () =
                            R.check (String.equal partition_result.R.Partition.name "aws-iso")
                          in
                          let* () = R.check (not use_fips) in
                          let* () = R.check (not use_dual_stack) in
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url =
                                   String.concat ""
                                     [
                                       "https://api.ecr.";
                                       region;
                                       ".";
                                       partition_result.R.Partition.dns_suffix;
                                     ];
                                 headers = [];
                                 properties = [];
                               }));
                        (fun () ->
                          let* () =
                            R.check (String.equal partition_result.R.Partition.name "aws-iso")
                          in
                          let* () = R.check (not use_fips) in
                          let* () = R.check use_dual_stack in
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url =
                                   String.concat ""
                                     [
                                       "https://ecr.";
                                       region;
                                       ".";
                                       partition_result.R.Partition.dual_stack_dns_suffix;
                                     ];
                                 headers = [];
                                 properties = [];
                               }));
                        (fun () ->
                          let* () =
                            R.check (String.equal partition_result.R.Partition.name "aws-iso")
                          in
                          let* () = R.check use_fips in
                          let* () = R.check (not use_dual_stack) in
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url =
                                   String.concat ""
                                     [
                                       "https://api.ecr-fips.";
                                       region;
                                       ".";
                                       partition_result.R.Partition.dns_suffix;
                                     ];
                                 headers = [];
                                 properties = [];
                               }));
                        (fun () ->
                          let* () =
                            R.check (String.equal partition_result.R.Partition.name "aws-iso")
                          in
                          let* () = R.check use_fips in
                          let* () = R.check use_dual_stack in
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url =
                                   String.concat ""
                                     [
                                       "https://ecr-fips.";
                                       region;
                                       ".";
                                       partition_result.R.Partition.dual_stack_dns_suffix;
                                     ];
                                 headers = [];
                                 properties = [];
                               }));
                        (fun () ->
                          let* () =
                            R.check (String.equal partition_result.R.Partition.name "aws-iso-b")
                          in
                          let* () = R.check (not use_fips) in
                          let* () = R.check (not use_dual_stack) in
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url =
                                   String.concat ""
                                     [
                                       "https://api.ecr.";
                                       region;
                                       ".";
                                       partition_result.R.Partition.dns_suffix;
                                     ];
                                 headers = [];
                                 properties = [];
                               }));
                        (fun () ->
                          let* () =
                            R.check (String.equal partition_result.R.Partition.name "aws-iso-b")
                          in
                          let* () = R.check (not use_fips) in
                          let* () = R.check use_dual_stack in
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url =
                                   String.concat ""
                                     [
                                       "https://ecr.";
                                       region;
                                       ".";
                                       partition_result.R.Partition.dual_stack_dns_suffix;
                                     ];
                                 headers = [];
                                 properties = [];
                               }));
                        (fun () ->
                          let* () =
                            R.check (String.equal partition_result.R.Partition.name "aws-iso-b")
                          in
                          let* () = R.check use_fips in
                          let* () = R.check (not use_dual_stack) in
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url =
                                   String.concat ""
                                     [
                                       "https://api.ecr-fips.";
                                       region;
                                       ".";
                                       partition_result.R.Partition.dns_suffix;
                                     ];
                                 headers = [];
                                 properties = [];
                               }));
                        (fun () ->
                          let* () =
                            R.check (String.equal partition_result.R.Partition.name "aws-iso-b")
                          in
                          let* () = R.check use_fips in
                          let* () = R.check use_dual_stack in
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url =
                                   String.concat ""
                                     [
                                       "https://ecr-fips.";
                                       region;
                                       ".";
                                       partition_result.R.Partition.dual_stack_dns_suffix;
                                     ];
                                 headers = [];
                                 properties = [];
                               }));
                        (fun () ->
                          let* () =
                            R.check (String.equal partition_result.R.Partition.name "aws-iso-e")
                          in
                          let* () = R.check (not use_fips) in
                          let* () = R.check (not use_dual_stack) in
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url =
                                   String.concat ""
                                     [
                                       "https://api.ecr.";
                                       region;
                                       ".";
                                       partition_result.R.Partition.dns_suffix;
                                     ];
                                 headers = [];
                                 properties = [];
                               }));
                        (fun () ->
                          let* () =
                            R.check (String.equal partition_result.R.Partition.name "aws-iso-e")
                          in
                          let* () = R.check (not use_fips) in
                          let* () = R.check use_dual_stack in
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url =
                                   String.concat ""
                                     [
                                       "https://ecr.";
                                       region;
                                       ".";
                                       partition_result.R.Partition.dual_stack_dns_suffix;
                                     ];
                                 headers = [];
                                 properties = [];
                               }));
                        (fun () ->
                          let* () =
                            R.check (String.equal partition_result.R.Partition.name "aws-iso-e")
                          in
                          let* () = R.check use_fips in
                          let* () = R.check (not use_dual_stack) in
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url =
                                   String.concat ""
                                     [
                                       "https://api.ecr-fips.";
                                       region;
                                       ".";
                                       partition_result.R.Partition.dns_suffix;
                                     ];
                                 headers = [];
                                 properties = [];
                               }));
                        (fun () ->
                          let* () =
                            R.check (String.equal partition_result.R.Partition.name "aws-iso-e")
                          in
                          let* () = R.check use_fips in
                          let* () = R.check use_dual_stack in
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url =
                                   String.concat ""
                                     [
                                       "https://ecr-fips.";
                                       region;
                                       ".";
                                       partition_result.R.Partition.dual_stack_dns_suffix;
                                     ];
                                 headers = [];
                                 properties = [];
                               }));
                        (fun () ->
                          let* () =
                            R.check (String.equal partition_result.R.Partition.name "aws-iso-f")
                          in
                          let* () = R.check (not use_fips) in
                          let* () = R.check (not use_dual_stack) in
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url =
                                   String.concat ""
                                     [
                                       "https://api.ecr.";
                                       region;
                                       ".";
                                       partition_result.R.Partition.dns_suffix;
                                     ];
                                 headers = [];
                                 properties = [];
                               }));
                        (fun () ->
                          let* () =
                            R.check (String.equal partition_result.R.Partition.name "aws-iso-f")
                          in
                          let* () = R.check (not use_fips) in
                          let* () = R.check use_dual_stack in
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url =
                                   String.concat ""
                                     [
                                       "https://ecr.";
                                       region;
                                       ".";
                                       partition_result.R.Partition.dual_stack_dns_suffix;
                                     ];
                                 headers = [];
                                 properties = [];
                               }));
                        (fun () ->
                          let* () =
                            R.check (String.equal partition_result.R.Partition.name "aws-iso-f")
                          in
                          let* () = R.check use_fips in
                          let* () = R.check (not use_dual_stack) in
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url =
                                   String.concat ""
                                     [
                                       "https://api.ecr-fips.";
                                       region;
                                       ".";
                                       partition_result.R.Partition.dns_suffix;
                                     ];
                                 headers = [];
                                 properties = [];
                               }));
                        (fun () ->
                          let* () =
                            R.check (String.equal partition_result.R.Partition.name "aws-iso-f")
                          in
                          let* () = R.check use_fips in
                          let* () = R.check use_dual_stack in
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url =
                                   String.concat ""
                                     [
                                       "https://ecr-fips.";
                                       region;
                                       ".";
                                       partition_result.R.Partition.dual_stack_dns_suffix;
                                     ];
                                 headers = [];
                                 properties = [];
                               }));
                        (fun () ->
                          let* () =
                            R.check (String.equal partition_result.R.Partition.name "aws-eusc")
                          in
                          let* () = R.check (not use_fips) in
                          let* () = R.check (not use_dual_stack) in
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url =
                                   String.concat ""
                                     [
                                       "https://api.ecr.";
                                       region;
                                       ".";
                                       partition_result.R.Partition.dns_suffix;
                                     ];
                                 headers = [];
                                 properties = [];
                               }));
                        (fun () ->
                          let* () =
                            R.check (String.equal partition_result.R.Partition.name "aws-eusc")
                          in
                          let* () = R.check (not use_fips) in
                          let* () = R.check use_dual_stack in
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url =
                                   String.concat ""
                                     [
                                       "https://ecr.";
                                       region;
                                       ".";
                                       partition_result.R.Partition.dual_stack_dns_suffix;
                                     ];
                                 headers = [];
                                 properties = [];
                               }));
                        (fun () ->
                          let* () =
                            R.check (String.equal partition_result.R.Partition.name "aws-eusc")
                          in
                          let* () = R.check use_fips in
                          let* () = R.check (not use_dual_stack) in
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url =
                                   String.concat ""
                                     [
                                       "https://api.ecr-fips.";
                                       region;
                                       ".";
                                       partition_result.R.Partition.dns_suffix;
                                     ];
                                 headers = [];
                                 properties = [];
                               }));
                        (fun () ->
                          let* () =
                            R.check (String.equal partition_result.R.Partition.name "aws-eusc")
                          in
                          let* () = R.check use_fips in
                          let* () = R.check use_dual_stack in
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url =
                                   String.concat ""
                                     [
                                       "https://ecr-fips.";
                                       region;
                                       ".";
                                       partition_result.R.Partition.dual_stack_dns_suffix;
                                     ];
                                 headers = [];
                                 properties = [];
                               }));
                        (fun () ->
                          let* () = R.check use_fips in
                          let* () = R.check use_dual_stack in
                          R.tree
                            [
                              (fun () ->
                                let* () = R.check partition_result.R.Partition.supports_fips in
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
                                                   "https://api.ecr-fips.";
                                                   region;
                                                   ".";
                                                   partition_result
                                                     .R.Partition.dual_stack_dns_suffix;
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
                          let* () = R.check (not use_dual_stack) in
                          R.tree
                            [
                              (fun () ->
                                let* () = R.check partition_result.R.Partition.supports_fips in
                                R.tree
                                  [
                                    (fun () ->
                                      Some
                                        (Ok
                                           {
                                             Smaws_Lib.Endpoints.url =
                                               String.concat ""
                                                 [
                                                   "https://api.ecr-fips.";
                                                   region;
                                                   ".";
                                                   partition_result.R.Partition.dns_suffix;
                                                 ];
                                             headers = [];
                                             properties = [];
                                           }));
                                  ]);
                              (fun () ->
                                Some
                                  (Error "FIPS is enabled but this partition does not support FIPS"));
                            ]);
                        (fun () ->
                          let* () = R.check (not use_fips) in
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
                                                   "https://api.ecr.";
                                                   region;
                                                   ".";
                                                   partition_result
                                                     .R.Partition.dual_stack_dns_suffix;
                                                 ];
                                             headers = [];
                                             properties = [];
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
                                       "https://api.ecr.";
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
          ]);
    ]

let service =
  let open Smaws_Lib.Service in
  {
    namespace = "ecr";
    endpointPrefix = "api.ecr";
    version = "2015-09-21";
    protocol = Smaws_Lib.Service.AwsJson_1_1;
    endpoint_resolver = Some resolve_endpoint;
    query_compatible = false;
  }
