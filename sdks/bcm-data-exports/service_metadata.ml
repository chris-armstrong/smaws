let resolve_endpoint : Smaws_Lib.Endpoints.resolver =
 fun (params__ : Smaws_Lib.Endpoints.params) ->
  let module R = Smaws_Lib.Endpoints.Rules in
  let open R.Syntax in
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
              Some (Ok { Smaws_Lib.Endpoints.url = endpoint; headers = []; properties = [] }));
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
                            R.check (String.equal partition_result.R.Partition.name "aws-iso")
                          in
                          let* () = R.check (not use_fips) in
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url =
                                   "https://bcm-data-exports.us-iso-east-1.c2s.ic.gov";
                                 headers = [];
                                 properties =
                                   [
                                     ( "authSchemes",
                                       `List
                                         [
                                           `Assoc
                                             [
                                               ("name", `String "sigv4");
                                               ("signingRegion", `String "us-iso-east-1");
                                             ];
                                         ] );
                                   ];
                               }));
                        (fun () ->
                          let* () =
                            R.check (String.equal partition_result.R.Partition.name "aws-iso-b")
                          in
                          let* () = R.check (not use_fips) in
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url =
                                   "https://bcm-data-exports.us-isob-east-1.sc2s.sgov.gov";
                                 headers = [];
                                 properties =
                                   [
                                     ( "authSchemes",
                                       `List
                                         [
                                           `Assoc
                                             [
                                               ("name", `String "sigv4");
                                               ("signingRegion", `String "us-isob-east-1");
                                             ];
                                         ] );
                                   ];
                               }));
                        (fun () ->
                          let* () =
                            R.check (String.equal partition_result.R.Partition.name "aws-iso-e")
                          in
                          let* () = R.check (not use_fips) in
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url =
                                   "https://bcm-data-exports.eu-isoe-west-1.cloud.adc-e.uk";
                                 headers = [];
                                 properties =
                                   [
                                     ( "authSchemes",
                                       `List
                                         [
                                           `Assoc
                                             [
                                               ("name", `String "sigv4");
                                               ("signingRegion", `String "eu-isoe-west-1");
                                             ];
                                         ] );
                                   ];
                               }));
                        (fun () ->
                          let* () =
                            R.check (String.equal partition_result.R.Partition.name "aws-iso-f")
                          in
                          let* () = R.check (not use_fips) in
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url =
                                   "https://bcm-data-exports.us-isof-south-1.csp.hci.ic.gov";
                                 headers = [];
                                 properties =
                                   [
                                     ( "authSchemes",
                                       `List
                                         [
                                           `Assoc
                                             [
                                               ("name", `String "sigv4");
                                               ("signingRegion", `String "us-isof-south-1");
                                             ];
                                         ] );
                                   ];
                               }));
                        (fun () ->
                          let* () = R.check use_fips in
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url =
                                   String.concat ""
                                     [
                                       "https://bcm-data-exports-fips.";
                                       partition_result.R.Partition.implicit_global_region;
                                       ".";
                                       partition_result.R.Partition.dual_stack_dns_suffix;
                                     ];
                                 headers = [];
                                 properties =
                                   [
                                     ( "authSchemes",
                                       `List
                                         [
                                           `Assoc
                                             [
                                               ("name", `String "sigv4");
                                               ( "signingRegion",
                                                 `String
                                                   partition_result
                                                     .R.Partition.implicit_global_region );
                                             ];
                                         ] );
                                   ];
                               }));
                        (fun () ->
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url =
                                   String.concat ""
                                     [
                                       "https://bcm-data-exports.";
                                       partition_result.R.Partition.implicit_global_region;
                                       ".";
                                       partition_result.R.Partition.dual_stack_dns_suffix;
                                     ];
                                 headers = [];
                                 properties =
                                   [
                                     ( "authSchemes",
                                       `List
                                         [
                                           `Assoc
                                             [
                                               ("name", `String "sigv4");
                                               ( "signingRegion",
                                                 `String
                                                   partition_result
                                                     .R.Partition.implicit_global_region );
                                             ];
                                         ] );
                                   ];
                               }));
                      ]);
                ]);
            (fun () -> Some (Error "Invalid Configuration: Missing Region"));
          ]);
    ]

let service =
  let open Smaws_Lib.Service in
  {
    namespace = "bcm-data-exports";
    endpointPrefix = "bcm-data-exports";
    version = "2023-11-26";
    protocol = Smaws_Lib.Service.AwsJson_1_1;
    endpoint_resolver = Some resolve_endpoint;
    query_compatible = false;
  }
