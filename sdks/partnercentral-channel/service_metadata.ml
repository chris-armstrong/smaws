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
                                   ("signingRegionSet", `List [ `String "*" ]);
                                 ];
                               `Assoc [ ("name", `String "sigv4") ];
                             ] );
                       ];
                   }));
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
                            R.check (String.equal partition_result.R.Partition.name "aws-us-gov")
                          in
                          let* () = R.check (not use_fips) in
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url =
                                   String.concat ""
                                     [
                                       "https://partnercentral-channel.us-gov.";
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
                                               ("name", `String "sigv4a");
                                               ("signingRegionSet", `List [ `String "*" ]);
                                             ];
                                           `Assoc
                                             [
                                               ("name", `String "sigv4");
                                               ("signingRegion", `String "us-gov-west-1");
                                             ];
                                         ] );
                                   ];
                               }));
                        (fun () ->
                          let* () =
                            R.check (String.equal partition_result.R.Partition.name "aws-us-gov")
                          in
                          let* () = R.check use_fips in
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url =
                                   String.concat ""
                                     [
                                       "https://partnercentral-channel-fips.us-gov.";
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
                                               ("name", `String "sigv4a");
                                               ("signingRegionSet", `List [ `String "*" ]);
                                             ];
                                           `Assoc
                                             [
                                               ("name", `String "sigv4");
                                               ("signingRegion", `String "us-gov-west-1");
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
                                       "https://partnercentral-channel-fips.global.";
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
                                               ("name", `String "sigv4a");
                                               ("signingRegionSet", `List [ `String "*" ]);
                                             ];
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
                                       "https://partnercentral-channel.global.";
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
                                               ("name", `String "sigv4a");
                                               ("signingRegionSet", `List [ `String "*" ]);
                                             ];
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
    namespace = "partnercentral";
    endpointPrefix = "partnercentral-channel";
    version = "2024-03-18";
    protocol = Smaws_Lib.Service.AwsJson_1_0;
    endpoint_resolver = Some resolve_endpoint;
    query_compatible = false;
  }
