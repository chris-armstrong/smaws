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
  let stream_id = R.string_param params__ ~name:"StreamId" ~built_in:None in
  let stream_arn = R.string_param params__ ~name:"StreamARN" ~built_in:None in
  let operation_type = R.string_param params__ ~name:"OperationType" ~built_in:None in
  let consumer_arn = R.string_param params__ ~name:"ConsumerARN" ~built_in:None in
  let resource_arn = R.string_param params__ ~name:"ResourceARN" ~built_in:None in
  R.resolve
    [
      (fun () ->
        let* stream_id in
        let* stream_id_delimiter_value = R.substring stream_id 20 21 false in
        let* () = R.check (String.equal stream_id_delimiter_value "-") in
        let* stream_id_delimiter_reversed_value = R.substring stream_id 3 4 true in
        let* () = R.check (String.equal stream_id_delimiter_reversed_value "-") in
        let* stream_id_prefix_value = R.substring stream_id 0 20 false in
        let* stream_id_suffix_value = R.substring stream_id 21 24 false in
        let* region in
        let* partition_result = R.partition region in
        let* () = R.check (not (String.equal partition_result.R.Partition.name "aws-iso")) in
        let* () = R.check (not (String.equal partition_result.R.Partition.name "aws-iso-b")) in
        R.tree
          [
            (fun () ->
              let* operation_type in
              R.tree
                [
                  (fun () ->
                    let* endpoint in
                    let* https_custom_endpoint_delimiter_value = R.substring endpoint 15 16 false in
                    let* () = R.check (String.equal https_custom_endpoint_delimiter_value "-") in
                    let* https_endpoint_delimiter_value = R.substring endpoint 20 21 false in
                    let* () = R.check (String.equal https_endpoint_delimiter_value ".") in
                    let* https_custom_endpoint_suffix_value = R.substring endpoint 15 20 false in
                    R.tree
                      [
                        (fun () ->
                          let* () = R.check use_fips in
                          let* () = R.check use_dual_stack in
                          R.tree
                            [
                              (fun () ->
                                let* () = R.check partition_result.R.Partition.supports_fips in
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
                                                         stream_id_prefix_value;
                                                         ".";
                                                         stream_id_suffix_value;
                                                         ".";
                                                         operation_type;
                                                         "-kinesis";
                                                         https_custom_endpoint_suffix_value;
                                                         "-fips.";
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
                                           "DualStack is enabled, but this partition does not \
                                            support DualStack."));
                                  ]);
                              (fun () ->
                                Some
                                  (Error
                                     "FIPS is enabled, but this partition does not support FIPS."));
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
                                      Some
                                        (Ok
                                           {
                                             Smaws_Lib.Endpoints.url =
                                               String.concat ""
                                                 [
                                                   "https://";
                                                   stream_id_prefix_value;
                                                   ".";
                                                   stream_id_suffix_value;
                                                   ".";
                                                   operation_type;
                                                   "-kinesis";
                                                   https_custom_endpoint_suffix_value;
                                                   "-fips.";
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
                                                   stream_id_prefix_value;
                                                   ".";
                                                   stream_id_suffix_value;
                                                   ".";
                                                   operation_type;
                                                   "-kinesis";
                                                   https_custom_endpoint_suffix_value;
                                                   ".";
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
                                       "https://";
                                       stream_id_prefix_value;
                                       ".";
                                       stream_id_suffix_value;
                                       ".";
                                       operation_type;
                                       "-kinesis";
                                       https_custom_endpoint_suffix_value;
                                       ".";
                                       region;
                                       ".";
                                       partition_result.R.Partition.dns_suffix;
                                     ];
                                 headers = [];
                                 properties = [];
                               }));
                      ]);
                  (fun () ->
                    let* endpoint in
                    let* plain_custom_endpoint_delimiter_value = R.substring endpoint 7 8 false in
                    let* () = R.check (String.equal plain_custom_endpoint_delimiter_value "-") in
                    let* plain_endpoint_delimiter_value = R.substring endpoint 12 13 false in
                    let* () = R.check (String.equal plain_endpoint_delimiter_value ".") in
                    let* plain_custom_endpoint_suffix_value = R.substring endpoint 7 12 false in
                    R.tree
                      [
                        (fun () ->
                          let* () = R.check use_fips in
                          let* () = R.check use_dual_stack in
                          R.tree
                            [
                              (fun () ->
                                let* () = R.check partition_result.R.Partition.supports_fips in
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
                                                         stream_id_prefix_value;
                                                         ".";
                                                         stream_id_suffix_value;
                                                         ".";
                                                         operation_type;
                                                         "-kinesis";
                                                         plain_custom_endpoint_suffix_value;
                                                         "-fips.";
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
                                           "DualStack is enabled, but this partition does not \
                                            support DualStack."));
                                  ]);
                              (fun () ->
                                Some
                                  (Error
                                     "FIPS is enabled, but this partition does not support FIPS."));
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
                                      Some
                                        (Ok
                                           {
                                             Smaws_Lib.Endpoints.url =
                                               String.concat ""
                                                 [
                                                   "https://";
                                                   stream_id_prefix_value;
                                                   ".";
                                                   stream_id_suffix_value;
                                                   ".";
                                                   operation_type;
                                                   "-kinesis";
                                                   plain_custom_endpoint_suffix_value;
                                                   "-fips.";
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
                                                   stream_id_prefix_value;
                                                   ".";
                                                   stream_id_suffix_value;
                                                   ".";
                                                   operation_type;
                                                   "-kinesis";
                                                   plain_custom_endpoint_suffix_value;
                                                   ".";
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
                                       "https://";
                                       stream_id_prefix_value;
                                       ".";
                                       stream_id_suffix_value;
                                       ".";
                                       operation_type;
                                       "-kinesis";
                                       plain_custom_endpoint_suffix_value;
                                       ".";
                                       region;
                                       ".";
                                       partition_result.R.Partition.dns_suffix;
                                     ];
                                 headers = [];
                                 properties = [];
                               }));
                      ]);
                  (fun () ->
                    let* () = R.check use_fips in
                    let* () = R.check use_dual_stack in
                    R.tree
                      [
                        (fun () ->
                          let* () = R.check partition_result.R.Partition.supports_fips in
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
                                                   stream_id_prefix_value;
                                                   ".";
                                                   stream_id_suffix_value;
                                                   ".";
                                                   operation_type;
                                                   "-kinesis-fips.";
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
                                     "DualStack is enabled, but this partition does not support \
                                      DualStack."));
                            ]);
                        (fun () ->
                          Some (Error "FIPS is enabled, but this partition does not support FIPS."));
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
                                Some
                                  (Ok
                                     {
                                       Smaws_Lib.Endpoints.url =
                                         String.concat ""
                                           [
                                             "https://";
                                             stream_id_prefix_value;
                                             ".";
                                             stream_id_suffix_value;
                                             ".";
                                             operation_type;
                                             "-kinesis-fips.";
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
                                             "https://";
                                             stream_id_prefix_value;
                                             ".";
                                             stream_id_suffix_value;
                                             ".";
                                             operation_type;
                                             "-kinesis.";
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
                                 "https://";
                                 stream_id_prefix_value;
                                 ".";
                                 stream_id_suffix_value;
                                 ".";
                                 operation_type;
                                 "-kinesis.";
                                 region;
                                 ".";
                                 partition_result.R.Partition.dns_suffix;
                               ];
                           headers = [];
                           properties = [];
                         }));
                ]);
            (fun () ->
              Some (Error "Operation Type is not set. Please contact service team for resolution."));
          ]);
      (fun () ->
        let* stream_arn in
        let* () = R.check (not (Option.is_some endpoint)) in
        let* region in
        let* partition_result = R.partition region in
        let* () = R.check (not (String.equal partition_result.R.Partition.name "aws-iso")) in
        let* () = R.check (not (String.equal partition_result.R.Partition.name "aws-iso-b")) in
        R.tree
          [
            (fun () ->
              let* arn = R.parse_arn stream_arn in
              R.tree
                [
                  (fun () ->
                    let* () = R.check (R.is_valid_host_label arn.R.Arn.account_id false) in
                    R.tree
                      [
                        (fun () ->
                          let* () = R.check (R.is_valid_host_label arn.R.Arn.region false) in
                          R.tree
                            [
                              (fun () ->
                                let* () = R.check (String.equal arn.R.Arn.service "kinesis") in
                                R.tree
                                  [
                                    (fun () ->
                                      let* arn_type = R.nth arn.R.Arn.resource_id 0 in
                                      let* () = R.check (not (String.equal arn_type "")) in
                                      R.tree
                                        [
                                          (fun () ->
                                            let* () = R.check (String.equal arn_type "stream") in
                                            R.tree
                                              [
                                                (fun () ->
                                                  let* () =
                                                    R.check
                                                      (String.equal
                                                         partition_result.R.Partition.name
                                                         arn.R.Arn.partition)
                                                  in
                                                  R.tree
                                                    [
                                                      (fun () ->
                                                        let* operation_type in
                                                        R.tree
                                                          [
                                                            (fun () ->
                                                              let* () = R.check use_fips in
                                                              let* () = R.check use_dual_stack in
                                                              R.tree
                                                                [
                                                                  (fun () ->
                                                                    let* () =
                                                                      R.check
                                                                        partition_result
                                                                          .R.Partition.supports_fips
                                                                    in
                                                                    R.tree
                                                                      [
                                                                        (fun () ->
                                                                          let* () =
                                                                            R.check
                                                                              partition_result
                                                                                .R.Partition
                                                                                 .supports_dual_stack
                                                                          in
                                                                          R.tree
                                                                            [
                                                                              (fun () ->
                                                                                Some
                                                                                  (Ok
                                                                                     {
                                                                                       Smaws_Lib
                                                                                       .Endpoints
                                                                                       .url =
                                                                                         String
                                                                                         .concat ""
                                                                                           [
                                                                                             "https://";
                                                                                             arn
                                                                                               .R
                                                                                                .Arn
                                                                                                .account_id;
                                                                                             ".";
                                                                                             operation_type;
                                                                                             "-kinesis-fips.";
                                                                                             region;
                                                                                             ".";
                                                                                             partition_result
                                                                                               .R
                                                                                                .Partition
                                                                                                .dual_stack_dns_suffix;
                                                                                           ];
                                                                                       headers = [];
                                                                                       properties =
                                                                                         [];
                                                                                     }));
                                                                            ]);
                                                                        (fun () ->
                                                                          Some
                                                                            (Error
                                                                               "DualStack is \
                                                                                enabled, but this \
                                                                                partition does not \
                                                                                support DualStack."));
                                                                      ]);
                                                                  (fun () ->
                                                                    Some
                                                                      (Error
                                                                         "FIPS is enabled, but \
                                                                          this partition does not \
                                                                          support FIPS."));
                                                                ]);
                                                            (fun () ->
                                                              let* () = R.check use_fips in
                                                              R.tree
                                                                [
                                                                  (fun () ->
                                                                    let* () =
                                                                      R.check
                                                                        partition_result
                                                                          .R.Partition.supports_fips
                                                                    in
                                                                    R.tree
                                                                      [
                                                                        (fun () ->
                                                                          Some
                                                                            (Ok
                                                                               {
                                                                                 Smaws_Lib.Endpoints
                                                                                 .url =
                                                                                   String.concat ""
                                                                                     [
                                                                                       "https://";
                                                                                       arn
                                                                                         .R.Arn
                                                                                          .account_id;
                                                                                       ".";
                                                                                       operation_type;
                                                                                       "-kinesis-fips.";
                                                                                       region;
                                                                                       ".";
                                                                                       partition_result
                                                                                         .R
                                                                                          .Partition
                                                                                          .dns_suffix;
                                                                                     ];
                                                                                 headers = [];
                                                                                 properties = [];
                                                                               }));
                                                                      ]);
                                                                  (fun () ->
                                                                    Some
                                                                      (Error
                                                                         "FIPS is enabled but this \
                                                                          partition does not \
                                                                          support FIPS"));
                                                                ]);
                                                            (fun () ->
                                                              let* () = R.check use_dual_stack in
                                                              R.tree
                                                                [
                                                                  (fun () ->
                                                                    let* () =
                                                                      R.check
                                                                        partition_result
                                                                          .R.Partition
                                                                           .supports_dual_stack
                                                                    in
                                                                    R.tree
                                                                      [
                                                                        (fun () ->
                                                                          Some
                                                                            (Ok
                                                                               {
                                                                                 Smaws_Lib.Endpoints
                                                                                 .url =
                                                                                   String.concat ""
                                                                                     [
                                                                                       "https://";
                                                                                       arn
                                                                                         .R.Arn
                                                                                          .account_id;
                                                                                       ".";
                                                                                       operation_type;
                                                                                       "-kinesis.";
                                                                                       region;
                                                                                       ".";
                                                                                       partition_result
                                                                                         .R
                                                                                          .Partition
                                                                                          .dual_stack_dns_suffix;
                                                                                     ];
                                                                                 headers = [];
                                                                                 properties = [];
                                                                               }));
                                                                      ]);
                                                                  (fun () ->
                                                                    Some
                                                                      (Error
                                                                         "DualStack is enabled but \
                                                                          this partition does not \
                                                                          support DualStack"));
                                                                ]);
                                                            (fun () ->
                                                              Some
                                                                (Ok
                                                                   {
                                                                     Smaws_Lib.Endpoints.url =
                                                                       String.concat ""
                                                                         [
                                                                           "https://";
                                                                           arn.R.Arn.account_id;
                                                                           ".";
                                                                           operation_type;
                                                                           "-kinesis.";
                                                                           region;
                                                                           ".";
                                                                           partition_result
                                                                             .R.Partition.dns_suffix;
                                                                         ];
                                                                     headers = [];
                                                                     properties = [];
                                                                   }));
                                                          ]);
                                                      (fun () ->
                                                        Some
                                                          (Error
                                                             "Operation Type is not set. Please \
                                                              contact service team for resolution."));
                                                    ]);
                                                (fun () ->
                                                  Some
                                                    (Error
                                                       (String.concat ""
                                                          [
                                                            "Partition: ";
                                                            arn.R.Arn.partition;
                                                            " from ARN doesn't match with \
                                                             partition name: ";
                                                            partition_result.R.Partition.name;
                                                            ".";
                                                          ])));
                                              ]);
                                          (fun () ->
                                            Some
                                              (Error
                                                 (String.concat ""
                                                    [
                                                      "Invalid ARN: Kinesis ARNs don't support `";
                                                      arn_type;
                                                      "` arn types.";
                                                    ])));
                                        ]);
                                    (fun () -> Some (Error "Invalid ARN: No ARN type specified"));
                                  ]);
                              (fun () ->
                                Some
                                  (Error
                                     (String.concat ""
                                        [
                                          "Invalid ARN: The ARN was not for the Kinesis service, \
                                           found: ";
                                          arn.R.Arn.service;
                                          ".";
                                        ])));
                            ]);
                        (fun () -> Some (Error "Invalid ARN: Invalid region."));
                      ]);
                  (fun () -> Some (Error "Invalid ARN: Invalid account id."));
                ]);
            (fun () -> Some (Error "Invalid ARN: Failed to parse ARN."));
          ]);
      (fun () ->
        let* consumer_arn in
        let* () = R.check (not (Option.is_some endpoint)) in
        let* region in
        let* partition_result = R.partition region in
        let* () = R.check (not (String.equal partition_result.R.Partition.name "aws-iso")) in
        let* () = R.check (not (String.equal partition_result.R.Partition.name "aws-iso-b")) in
        R.tree
          [
            (fun () ->
              let* arn = R.parse_arn consumer_arn in
              R.tree
                [
                  (fun () ->
                    let* () = R.check (R.is_valid_host_label arn.R.Arn.account_id false) in
                    R.tree
                      [
                        (fun () ->
                          let* () = R.check (R.is_valid_host_label arn.R.Arn.region false) in
                          R.tree
                            [
                              (fun () ->
                                let* () = R.check (String.equal arn.R.Arn.service "kinesis") in
                                R.tree
                                  [
                                    (fun () ->
                                      let* arn_type = R.nth arn.R.Arn.resource_id 0 in
                                      let* () = R.check (not (String.equal arn_type "")) in
                                      R.tree
                                        [
                                          (fun () ->
                                            let* () = R.check (String.equal arn_type "stream") in
                                            R.tree
                                              [
                                                (fun () ->
                                                  let* () =
                                                    R.check
                                                      (String.equal
                                                         partition_result.R.Partition.name
                                                         arn.R.Arn.partition)
                                                  in
                                                  R.tree
                                                    [
                                                      (fun () ->
                                                        let* operation_type in
                                                        R.tree
                                                          [
                                                            (fun () ->
                                                              let* () = R.check use_fips in
                                                              let* () = R.check use_dual_stack in
                                                              R.tree
                                                                [
                                                                  (fun () ->
                                                                    let* () =
                                                                      R.check
                                                                        partition_result
                                                                          .R.Partition.supports_fips
                                                                    in
                                                                    R.tree
                                                                      [
                                                                        (fun () ->
                                                                          let* () =
                                                                            R.check
                                                                              partition_result
                                                                                .R.Partition
                                                                                 .supports_dual_stack
                                                                          in
                                                                          R.tree
                                                                            [
                                                                              (fun () ->
                                                                                Some
                                                                                  (Ok
                                                                                     {
                                                                                       Smaws_Lib
                                                                                       .Endpoints
                                                                                       .url =
                                                                                         String
                                                                                         .concat ""
                                                                                           [
                                                                                             "https://";
                                                                                             arn
                                                                                               .R
                                                                                                .Arn
                                                                                                .account_id;
                                                                                             ".";
                                                                                             operation_type;
                                                                                             "-kinesis-fips.";
                                                                                             region;
                                                                                             ".";
                                                                                             partition_result
                                                                                               .R
                                                                                                .Partition
                                                                                                .dual_stack_dns_suffix;
                                                                                           ];
                                                                                       headers = [];
                                                                                       properties =
                                                                                         [];
                                                                                     }));
                                                                            ]);
                                                                        (fun () ->
                                                                          Some
                                                                            (Error
                                                                               "DualStack is \
                                                                                enabled, but this \
                                                                                partition does not \
                                                                                support DualStack."));
                                                                      ]);
                                                                  (fun () ->
                                                                    Some
                                                                      (Error
                                                                         "FIPS is enabled, but \
                                                                          this partition does not \
                                                                          support FIPS."));
                                                                ]);
                                                            (fun () ->
                                                              let* () = R.check use_fips in
                                                              R.tree
                                                                [
                                                                  (fun () ->
                                                                    let* () =
                                                                      R.check
                                                                        partition_result
                                                                          .R.Partition.supports_fips
                                                                    in
                                                                    R.tree
                                                                      [
                                                                        (fun () ->
                                                                          Some
                                                                            (Ok
                                                                               {
                                                                                 Smaws_Lib.Endpoints
                                                                                 .url =
                                                                                   String.concat ""
                                                                                     [
                                                                                       "https://";
                                                                                       arn
                                                                                         .R.Arn
                                                                                          .account_id;
                                                                                       ".";
                                                                                       operation_type;
                                                                                       "-kinesis-fips.";
                                                                                       region;
                                                                                       ".";
                                                                                       partition_result
                                                                                         .R
                                                                                          .Partition
                                                                                          .dns_suffix;
                                                                                     ];
                                                                                 headers = [];
                                                                                 properties = [];
                                                                               }));
                                                                      ]);
                                                                  (fun () ->
                                                                    Some
                                                                      (Error
                                                                         "FIPS is enabled but this \
                                                                          partition does not \
                                                                          support FIPS"));
                                                                ]);
                                                            (fun () ->
                                                              let* () = R.check use_dual_stack in
                                                              R.tree
                                                                [
                                                                  (fun () ->
                                                                    let* () =
                                                                      R.check
                                                                        partition_result
                                                                          .R.Partition
                                                                           .supports_dual_stack
                                                                    in
                                                                    R.tree
                                                                      [
                                                                        (fun () ->
                                                                          Some
                                                                            (Ok
                                                                               {
                                                                                 Smaws_Lib.Endpoints
                                                                                 .url =
                                                                                   String.concat ""
                                                                                     [
                                                                                       "https://";
                                                                                       arn
                                                                                         .R.Arn
                                                                                          .account_id;
                                                                                       ".";
                                                                                       operation_type;
                                                                                       "-kinesis.";
                                                                                       region;
                                                                                       ".";
                                                                                       partition_result
                                                                                         .R
                                                                                          .Partition
                                                                                          .dual_stack_dns_suffix;
                                                                                     ];
                                                                                 headers = [];
                                                                                 properties = [];
                                                                               }));
                                                                      ]);
                                                                  (fun () ->
                                                                    Some
                                                                      (Error
                                                                         "DualStack is enabled but \
                                                                          this partition does not \
                                                                          support DualStack"));
                                                                ]);
                                                            (fun () ->
                                                              Some
                                                                (Ok
                                                                   {
                                                                     Smaws_Lib.Endpoints.url =
                                                                       String.concat ""
                                                                         [
                                                                           "https://";
                                                                           arn.R.Arn.account_id;
                                                                           ".";
                                                                           operation_type;
                                                                           "-kinesis.";
                                                                           region;
                                                                           ".";
                                                                           partition_result
                                                                             .R.Partition.dns_suffix;
                                                                         ];
                                                                     headers = [];
                                                                     properties = [];
                                                                   }));
                                                          ]);
                                                      (fun () ->
                                                        Some
                                                          (Error
                                                             "Operation Type is not set. Please \
                                                              contact service team for resolution."));
                                                    ]);
                                                (fun () ->
                                                  Some
                                                    (Error
                                                       (String.concat ""
                                                          [
                                                            "Partition: ";
                                                            arn.R.Arn.partition;
                                                            " from ARN doesn't match with \
                                                             partition name: ";
                                                            partition_result.R.Partition.name;
                                                            ".";
                                                          ])));
                                              ]);
                                          (fun () ->
                                            Some
                                              (Error
                                                 (String.concat ""
                                                    [
                                                      "Invalid ARN: Kinesis ARNs don't support `";
                                                      arn_type;
                                                      "` arn types.";
                                                    ])));
                                        ]);
                                    (fun () -> Some (Error "Invalid ARN: No ARN type specified"));
                                  ]);
                              (fun () ->
                                Some
                                  (Error
                                     (String.concat ""
                                        [
                                          "Invalid ARN: The ARN was not for the Kinesis service, \
                                           found: ";
                                          arn.R.Arn.service;
                                          ".";
                                        ])));
                            ]);
                        (fun () -> Some (Error "Invalid ARN: Invalid region."));
                      ]);
                  (fun () -> Some (Error "Invalid ARN: Invalid account id."));
                ]);
            (fun () -> Some (Error "Invalid ARN: Failed to parse ARN."));
          ]);
      (fun () ->
        let* resource_arn in
        let* () = R.check (not (Option.is_some endpoint)) in
        let* region in
        let* partition_result = R.partition region in
        let* () = R.check (not (String.equal partition_result.R.Partition.name "aws-iso")) in
        let* () = R.check (not (String.equal partition_result.R.Partition.name "aws-iso-b")) in
        R.tree
          [
            (fun () ->
              let* arn = R.parse_arn resource_arn in
              R.tree
                [
                  (fun () ->
                    let* () = R.check (R.is_valid_host_label arn.R.Arn.account_id false) in
                    R.tree
                      [
                        (fun () ->
                          let* () = R.check (R.is_valid_host_label arn.R.Arn.region false) in
                          R.tree
                            [
                              (fun () ->
                                let* () = R.check (String.equal arn.R.Arn.service "kinesis") in
                                R.tree
                                  [
                                    (fun () ->
                                      let* arn_type = R.nth arn.R.Arn.resource_id 0 in
                                      let* () = R.check (not (String.equal arn_type "")) in
                                      R.tree
                                        [
                                          (fun () ->
                                            let* () = R.check (String.equal arn_type "stream") in
                                            R.tree
                                              [
                                                (fun () ->
                                                  let* () =
                                                    R.check
                                                      (String.equal
                                                         partition_result.R.Partition.name
                                                         arn.R.Arn.partition)
                                                  in
                                                  R.tree
                                                    [
                                                      (fun () ->
                                                        let* operation_type in
                                                        R.tree
                                                          [
                                                            (fun () ->
                                                              let* () = R.check use_fips in
                                                              let* () = R.check use_dual_stack in
                                                              R.tree
                                                                [
                                                                  (fun () ->
                                                                    let* () =
                                                                      R.check
                                                                        partition_result
                                                                          .R.Partition.supports_fips
                                                                    in
                                                                    R.tree
                                                                      [
                                                                        (fun () ->
                                                                          let* () =
                                                                            R.check
                                                                              partition_result
                                                                                .R.Partition
                                                                                 .supports_dual_stack
                                                                          in
                                                                          R.tree
                                                                            [
                                                                              (fun () ->
                                                                                Some
                                                                                  (Ok
                                                                                     {
                                                                                       Smaws_Lib
                                                                                       .Endpoints
                                                                                       .url =
                                                                                         String
                                                                                         .concat ""
                                                                                           [
                                                                                             "https://";
                                                                                             arn
                                                                                               .R
                                                                                                .Arn
                                                                                                .account_id;
                                                                                             ".";
                                                                                             operation_type;
                                                                                             "-kinesis-fips.";
                                                                                             region;
                                                                                             ".";
                                                                                             partition_result
                                                                                               .R
                                                                                                .Partition
                                                                                                .dual_stack_dns_suffix;
                                                                                           ];
                                                                                       headers = [];
                                                                                       properties =
                                                                                         [];
                                                                                     }));
                                                                            ]);
                                                                        (fun () ->
                                                                          Some
                                                                            (Error
                                                                               "DualStack is \
                                                                                enabled, but this \
                                                                                partition does not \
                                                                                support DualStack."));
                                                                      ]);
                                                                  (fun () ->
                                                                    Some
                                                                      (Error
                                                                         "FIPS is enabled, but \
                                                                          this partition does not \
                                                                          support FIPS."));
                                                                ]);
                                                            (fun () ->
                                                              let* () = R.check use_fips in
                                                              R.tree
                                                                [
                                                                  (fun () ->
                                                                    let* () =
                                                                      R.check
                                                                        partition_result
                                                                          .R.Partition.supports_fips
                                                                    in
                                                                    R.tree
                                                                      [
                                                                        (fun () ->
                                                                          Some
                                                                            (Ok
                                                                               {
                                                                                 Smaws_Lib.Endpoints
                                                                                 .url =
                                                                                   String.concat ""
                                                                                     [
                                                                                       "https://";
                                                                                       arn
                                                                                         .R.Arn
                                                                                          .account_id;
                                                                                       ".";
                                                                                       operation_type;
                                                                                       "-kinesis-fips.";
                                                                                       region;
                                                                                       ".";
                                                                                       partition_result
                                                                                         .R
                                                                                          .Partition
                                                                                          .dns_suffix;
                                                                                     ];
                                                                                 headers = [];
                                                                                 properties = [];
                                                                               }));
                                                                      ]);
                                                                  (fun () ->
                                                                    Some
                                                                      (Error
                                                                         "FIPS is enabled but this \
                                                                          partition does not \
                                                                          support FIPS"));
                                                                ]);
                                                            (fun () ->
                                                              let* () = R.check use_dual_stack in
                                                              R.tree
                                                                [
                                                                  (fun () ->
                                                                    let* () =
                                                                      R.check
                                                                        partition_result
                                                                          .R.Partition
                                                                           .supports_dual_stack
                                                                    in
                                                                    R.tree
                                                                      [
                                                                        (fun () ->
                                                                          Some
                                                                            (Ok
                                                                               {
                                                                                 Smaws_Lib.Endpoints
                                                                                 .url =
                                                                                   String.concat ""
                                                                                     [
                                                                                       "https://";
                                                                                       arn
                                                                                         .R.Arn
                                                                                          .account_id;
                                                                                       ".";
                                                                                       operation_type;
                                                                                       "-kinesis.";
                                                                                       region;
                                                                                       ".";
                                                                                       partition_result
                                                                                         .R
                                                                                          .Partition
                                                                                          .dual_stack_dns_suffix;
                                                                                     ];
                                                                                 headers = [];
                                                                                 properties = [];
                                                                               }));
                                                                      ]);
                                                                  (fun () ->
                                                                    Some
                                                                      (Error
                                                                         "DualStack is enabled but \
                                                                          this partition does not \
                                                                          support DualStack"));
                                                                ]);
                                                            (fun () ->
                                                              Some
                                                                (Ok
                                                                   {
                                                                     Smaws_Lib.Endpoints.url =
                                                                       String.concat ""
                                                                         [
                                                                           "https://";
                                                                           arn.R.Arn.account_id;
                                                                           ".";
                                                                           operation_type;
                                                                           "-kinesis.";
                                                                           region;
                                                                           ".";
                                                                           partition_result
                                                                             .R.Partition.dns_suffix;
                                                                         ];
                                                                     headers = [];
                                                                     properties = [];
                                                                   }));
                                                          ]);
                                                      (fun () ->
                                                        Some
                                                          (Error
                                                             "Operation Type is not set. Please \
                                                              contact service team for resolution."));
                                                    ]);
                                                (fun () ->
                                                  Some
                                                    (Error
                                                       (String.concat ""
                                                          [
                                                            "Partition: ";
                                                            arn.R.Arn.partition;
                                                            " from ARN doesn't match with \
                                                             partition name: ";
                                                            partition_result.R.Partition.name;
                                                            ".";
                                                          ])));
                                              ]);
                                          (fun () ->
                                            Some
                                              (Error
                                                 (String.concat ""
                                                    [
                                                      "Invalid ARN: Kinesis ARNs don't support `";
                                                      arn_type;
                                                      "` arn types.";
                                                    ])));
                                        ]);
                                    (fun () -> Some (Error "Invalid ARN: No ARN type specified"));
                                  ]);
                              (fun () ->
                                Some
                                  (Error
                                     (String.concat ""
                                        [
                                          "Invalid ARN: The ARN was not for the Kinesis service, \
                                           found: ";
                                          arn.R.Arn.service;
                                          ".";
                                        ])));
                            ]);
                        (fun () -> Some (Error "Invalid ARN: Invalid region."));
                      ]);
                  (fun () -> Some (Error "Invalid ARN: Invalid account id."));
                ]);
            (fun () -> Some (Error "Invalid ARN: Failed to parse ARN."));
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
                                             "https://kinesis-fips.";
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
                                           [ "https://kinesis."; region; ".amazonaws.com" ];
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
                                             "https://kinesis-fips.";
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
                                             "https://kinesis.";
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
                                 "https://kinesis.";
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
    namespace = "kinesis";
    endpointPrefix = "kinesis";
    version = "2013-12-02";
    protocol = Smaws_Lib.Service.AwsJson_1_1;
    endpoint_resolver = Some resolve_endpoint;
    query_compatible = false;
  }
