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
  let use_control_plane_endpoint =
    R.bool_param params__ ~name:"UseControlPlaneEndpoint" ~built_in:None
  in
  R.resolve
    [
      (fun () ->
        let* use_control_plane_endpoint in
        let* () = R.check use_control_plane_endpoint in
        let* region in
        let* () = R.check (not use_fips) in
        let* () = R.check (not (Option.is_some endpoint)) in
        let* partition_result = R.partition region in
        let* () = R.check (String.equal partition_result.R.Partition.name "aws-cn") in
        R.tree
          [
            (fun () ->
              Some
                (Ok
                   {
                     Smaws_Lib.Endpoints.url =
                       String.concat ""
                         [
                           "https://arc-region-switch-control-plane.cn-north-1.";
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
                                   ("signingName", `String "arc-region-switch");
                                   ("signingRegion", `String "cn-north-1");
                                 ];
                             ] );
                       ];
                   }));
          ]);
      (fun () ->
        let* () = R.check (not (Option.is_some endpoint)) in
        let* use_control_plane_endpoint in
        let* () = R.check use_control_plane_endpoint in
        let* region in
        let* () = R.check use_fips in
        let* partition_result = R.partition region in
        R.tree
          [
            (fun () ->
              let* () = R.check (String.equal partition_result.R.Partition.name "aws-cn") in
              Some (Error "Invalid Configuration: FIPS is not supported in this partition"));
            (fun () ->
              R.tree
                [
                  (fun () ->
                    Some
                      (Ok
                         {
                           Smaws_Lib.Endpoints.url =
                             String.concat ""
                               [
                                 "https://arc-region-switch-control-plane-fips.";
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
                                         ("signingName", `String "arc-region-switch");
                                         ( "signingRegion",
                                           `String
                                             partition_result.R.Partition.implicit_global_region );
                                       ];
                                   ] );
                             ];
                         }));
                ]);
          ]);
      (fun () ->
        let* use_control_plane_endpoint in
        let* () = R.check use_control_plane_endpoint in
        let* region in
        let* () = R.check (not use_fips) in
        let* () = R.check (not (Option.is_some endpoint)) in
        let* partition_result = R.partition region in
        R.tree
          [
            (fun () ->
              Some
                (Ok
                   {
                     Smaws_Lib.Endpoints.url =
                       String.concat ""
                         [
                           "https://arc-region-switch-control-plane.";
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
                                   ("signingName", `String "arc-region-switch");
                                   ( "signingRegion",
                                     `String partition_result.R.Partition.implicit_global_region );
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
                          let* () = R.check use_fips in
                          Some
                            (Ok
                               {
                                 Smaws_Lib.Endpoints.url =
                                   String.concat ""
                                     [
                                       "https://arc-region-switch-fips.";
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
                                       "https://arc-region-switch.";
                                       region;
                                       ".";
                                       partition_result.R.Partition.dual_stack_dns_suffix;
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
    namespace = "arc-region-switch";
    endpointPrefix = "arc-region-switch";
    version = "2022-07-26";
    protocol = Smaws_Lib.Service.AwsJson_1_0;
    endpoint_resolver = Some resolve_endpoint;
    query_compatible = false;
  }
