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
  let use_global_endpoint =
    Option.value
      (R.bool_param params__ ~name:"UseGlobalEndpoint"
         ~built_in:(Some "AWS::STS::UseGlobalEndpoint"))
      ~default:false
  in
  R.resolve
    [
      (fun () ->
        let* () = R.check use_global_endpoint in
        let* () = R.check (not (Option.is_some endpoint)) in
        let* region in
        let* partition_result = R.partition region in
        let* () = R.check (not use_fips) in
        let* () = R.check (not use_dual_stack) in
        R.tree
          [
            (fun () ->
              let* () = R.check (String.equal region "ap-northeast-1") in
              Some
                (Ok
                   {
                     Smaws_Lib.Endpoints.url = "https://sts.amazonaws.com";
                     headers = [];
                     properties =
                       [
                         ( "authSchemes",
                           `List
                             [
                               `Assoc
                                 [
                                   ("name", `String "sigv4");
                                   ("signingName", `String "sts");
                                   ("signingRegion", `String "us-east-1");
                                 ];
                             ] );
                       ];
                   }));
            (fun () ->
              let* () = R.check (String.equal region "ap-south-1") in
              Some
                (Ok
                   {
                     Smaws_Lib.Endpoints.url = "https://sts.amazonaws.com";
                     headers = [];
                     properties =
                       [
                         ( "authSchemes",
                           `List
                             [
                               `Assoc
                                 [
                                   ("name", `String "sigv4");
                                   ("signingName", `String "sts");
                                   ("signingRegion", `String "us-east-1");
                                 ];
                             ] );
                       ];
                   }));
            (fun () ->
              let* () = R.check (String.equal region "ap-southeast-1") in
              Some
                (Ok
                   {
                     Smaws_Lib.Endpoints.url = "https://sts.amazonaws.com";
                     headers = [];
                     properties =
                       [
                         ( "authSchemes",
                           `List
                             [
                               `Assoc
                                 [
                                   ("name", `String "sigv4");
                                   ("signingName", `String "sts");
                                   ("signingRegion", `String "us-east-1");
                                 ];
                             ] );
                       ];
                   }));
            (fun () ->
              let* () = R.check (String.equal region "ap-southeast-2") in
              Some
                (Ok
                   {
                     Smaws_Lib.Endpoints.url = "https://sts.amazonaws.com";
                     headers = [];
                     properties =
                       [
                         ( "authSchemes",
                           `List
                             [
                               `Assoc
                                 [
                                   ("name", `String "sigv4");
                                   ("signingName", `String "sts");
                                   ("signingRegion", `String "us-east-1");
                                 ];
                             ] );
                       ];
                   }));
            (fun () ->
              let* () = R.check (String.equal region "aws-global") in
              Some
                (Ok
                   {
                     Smaws_Lib.Endpoints.url = "https://sts.amazonaws.com";
                     headers = [];
                     properties =
                       [
                         ( "authSchemes",
                           `List
                             [
                               `Assoc
                                 [
                                   ("name", `String "sigv4");
                                   ("signingName", `String "sts");
                                   ("signingRegion", `String "us-east-1");
                                 ];
                             ] );
                       ];
                   }));
            (fun () ->
              let* () = R.check (String.equal region "ca-central-1") in
              Some
                (Ok
                   {
                     Smaws_Lib.Endpoints.url = "https://sts.amazonaws.com";
                     headers = [];
                     properties =
                       [
                         ( "authSchemes",
                           `List
                             [
                               `Assoc
                                 [
                                   ("name", `String "sigv4");
                                   ("signingName", `String "sts");
                                   ("signingRegion", `String "us-east-1");
                                 ];
                             ] );
                       ];
                   }));
            (fun () ->
              let* () = R.check (String.equal region "eu-central-1") in
              Some
                (Ok
                   {
                     Smaws_Lib.Endpoints.url = "https://sts.amazonaws.com";
                     headers = [];
                     properties =
                       [
                         ( "authSchemes",
                           `List
                             [
                               `Assoc
                                 [
                                   ("name", `String "sigv4");
                                   ("signingName", `String "sts");
                                   ("signingRegion", `String "us-east-1");
                                 ];
                             ] );
                       ];
                   }));
            (fun () ->
              let* () = R.check (String.equal region "eu-north-1") in
              Some
                (Ok
                   {
                     Smaws_Lib.Endpoints.url = "https://sts.amazonaws.com";
                     headers = [];
                     properties =
                       [
                         ( "authSchemes",
                           `List
                             [
                               `Assoc
                                 [
                                   ("name", `String "sigv4");
                                   ("signingName", `String "sts");
                                   ("signingRegion", `String "us-east-1");
                                 ];
                             ] );
                       ];
                   }));
            (fun () ->
              let* () = R.check (String.equal region "eu-west-1") in
              Some
                (Ok
                   {
                     Smaws_Lib.Endpoints.url = "https://sts.amazonaws.com";
                     headers = [];
                     properties =
                       [
                         ( "authSchemes",
                           `List
                             [
                               `Assoc
                                 [
                                   ("name", `String "sigv4");
                                   ("signingName", `String "sts");
                                   ("signingRegion", `String "us-east-1");
                                 ];
                             ] );
                       ];
                   }));
            (fun () ->
              let* () = R.check (String.equal region "eu-west-2") in
              Some
                (Ok
                   {
                     Smaws_Lib.Endpoints.url = "https://sts.amazonaws.com";
                     headers = [];
                     properties =
                       [
                         ( "authSchemes",
                           `List
                             [
                               `Assoc
                                 [
                                   ("name", `String "sigv4");
                                   ("signingName", `String "sts");
                                   ("signingRegion", `String "us-east-1");
                                 ];
                             ] );
                       ];
                   }));
            (fun () ->
              let* () = R.check (String.equal region "eu-west-3") in
              Some
                (Ok
                   {
                     Smaws_Lib.Endpoints.url = "https://sts.amazonaws.com";
                     headers = [];
                     properties =
                       [
                         ( "authSchemes",
                           `List
                             [
                               `Assoc
                                 [
                                   ("name", `String "sigv4");
                                   ("signingName", `String "sts");
                                   ("signingRegion", `String "us-east-1");
                                 ];
                             ] );
                       ];
                   }));
            (fun () ->
              let* () = R.check (String.equal region "sa-east-1") in
              Some
                (Ok
                   {
                     Smaws_Lib.Endpoints.url = "https://sts.amazonaws.com";
                     headers = [];
                     properties =
                       [
                         ( "authSchemes",
                           `List
                             [
                               `Assoc
                                 [
                                   ("name", `String "sigv4");
                                   ("signingName", `String "sts");
                                   ("signingRegion", `String "us-east-1");
                                 ];
                             ] );
                       ];
                   }));
            (fun () ->
              let* () = R.check (String.equal region "us-east-1") in
              Some
                (Ok
                   {
                     Smaws_Lib.Endpoints.url = "https://sts.amazonaws.com";
                     headers = [];
                     properties =
                       [
                         ( "authSchemes",
                           `List
                             [
                               `Assoc
                                 [
                                   ("name", `String "sigv4");
                                   ("signingName", `String "sts");
                                   ("signingRegion", `String "us-east-1");
                                 ];
                             ] );
                       ];
                   }));
            (fun () ->
              let* () = R.check (String.equal region "us-east-2") in
              Some
                (Ok
                   {
                     Smaws_Lib.Endpoints.url = "https://sts.amazonaws.com";
                     headers = [];
                     properties =
                       [
                         ( "authSchemes",
                           `List
                             [
                               `Assoc
                                 [
                                   ("name", `String "sigv4");
                                   ("signingName", `String "sts");
                                   ("signingRegion", `String "us-east-1");
                                 ];
                             ] );
                       ];
                   }));
            (fun () ->
              let* () = R.check (String.equal region "us-west-1") in
              Some
                (Ok
                   {
                     Smaws_Lib.Endpoints.url = "https://sts.amazonaws.com";
                     headers = [];
                     properties =
                       [
                         ( "authSchemes",
                           `List
                             [
                               `Assoc
                                 [
                                   ("name", `String "sigv4");
                                   ("signingName", `String "sts");
                                   ("signingRegion", `String "us-east-1");
                                 ];
                             ] );
                       ];
                   }));
            (fun () ->
              let* () = R.check (String.equal region "us-west-2") in
              Some
                (Ok
                   {
                     Smaws_Lib.Endpoints.url = "https://sts.amazonaws.com";
                     headers = [];
                     properties =
                       [
                         ( "authSchemes",
                           `List
                             [
                               `Assoc
                                 [
                                   ("name", `String "sigv4");
                                   ("signingName", `String "sts");
                                   ("signingRegion", `String "us-east-1");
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
                         [ "https://sts."; region; "."; partition_result.R.Partition.dns_suffix ];
                     headers = [];
                     properties =
                       [
                         ( "authSchemes",
                           `List
                             [
                               `Assoc
                                 [
                                   ("name", `String "sigv4");
                                   ("signingName", `String "sts");
                                   ("signingRegion", `String region);
                                 ];
                             ] );
                       ];
                   }));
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
                                             "https://sts-fips.";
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
                                Some
                                  (Ok
                                     {
                                       Smaws_Lib.Endpoints.url =
                                         String.concat ""
                                           [ "https://sts."; region; ".amazonaws.com" ];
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
                                             "https://sts-fips.";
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
                                             "https://sts.";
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
                    let* () = R.check (String.equal region "aws-global") in
                    Some
                      (Ok
                         {
                           Smaws_Lib.Endpoints.url = "https://sts.amazonaws.com";
                           headers = [];
                           properties =
                             [
                               ( "authSchemes",
                                 `List
                                   [
                                     `Assoc
                                       [
                                         ("name", `String "sigv4");
                                         ("signingName", `String "sts");
                                         ("signingRegion", `String "us-east-1");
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
                                 "https://sts.";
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
    namespace = "sts";
    endpointPrefix = "sts";
    version = "2011-06-15";
    protocol = Smaws_Lib.Service.AwsQuery;
    endpoint_resolver = Some resolve_endpoint;
    query_compatible = false;
  }
