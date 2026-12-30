module Http = Smaws_Lib.Http
module Client = Http.Http_Client_Eio

let test_unresolvable_host () =
  Eio_main.run @@ fun env ->
  Eio.Switch.run @@ fun sw ->
  let http = Client.make_eio_client ~sw env in
  (* RFC 6761 reserves .invalid, so this name never resolves *)
  let uri = Uri.of_string "https://smaws.invalid/" in
  match Client.request ~method_:`GET ~uri http with
  | Error Http.NameLookupFailure -> ()
  | Error e -> Alcotest.failf "unexpected failure: %a" Http.pp_http_failure e
  | Ok _ -> Alcotest.fail "expected the lookup to fail"

let () =
  Alcotest.run "name lookup"
    [ ("lookup", [ Alcotest.test_case "unresolvable host" `Quick test_unresolvable_host ]) ]
