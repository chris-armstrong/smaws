let dummy : Smaws_Lib.Config.t =
  {
    resolveAuth =
      (fun () ->
        {
          access_key_id = "hello";
          secret_access_key = "world";
          session_token = None;
          account_id = None;
        });
    resolveRegion = (fun () -> "us-east-1");
    endpoint = None;
    use_fips = false;
    use_dual_stack = false;
    account_id_endpoint_mode = Preferred;
    sts_use_global_endpoint = false;
  }
