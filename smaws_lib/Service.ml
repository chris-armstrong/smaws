type protocol = AwsJson_1_0 | AwsJson_1_1 | RestXml | Ec2Query | RestJson | AwsQuery

type descriptor = {
  namespace : string;
  endpointPrefix : string;
  version : string;
  protocol : protocol;
  endpoint_resolver : Endpoints.resolver option;
      (** Compiled from the model's endpoint rule set; [None] falls back to {!makeUri} *)
  query_compatible : bool;
      (** The service carries [aws.protocols#awsQueryCompatible]: awsJson requests send
          [x-amzn-query-mode: true] and error responses report their awsQuery code in
          [x-amzn-query-error] *)
}

let makeUri ~(config : Config.t) ~(service : descriptor) =
  let default_uri =
    Uri.make ~scheme:"https"
      ~host:(Printf.sprintf "%s.%s.amazonaws.com" service.endpointPrefix (config.resolveRegion ()))
      ~path:"/" ()
  in
  match config.endpoint with
  | Some endpoint_config ->
      endpoint_config.uri
      |> Option.map (fun uri -> Uri.resolve "https" default_uri uri)
      |> Option.value ~default:default_uri
  | None -> default_uri

type endpoint = {
  uri : Uri.t;
  headers : (string * string) list;
  auth_scheme : Endpoints.auth_scheme;
      (** The scheme the request must be signed with; SigV4 with the service's signing name and the
          configured region by default *)
  credentials : Auth.t;
      (** Resolved before the endpoint, as the endpoint can depend on the account id *)
}

(** Values for the endpoint built-ins this SDK can supply from its configuration and credentials. *)
let endpoint_built_ins (config : Config.t) (credentials : Auth.t) : Endpoints.params =
  let custom_endpoint =
    Option.bind config.endpoint (fun endpoint -> endpoint.uri)
    |> Option.map (fun uri ->
        let uri = if Uri.scheme uri = None then Uri.with_scheme uri (Some "https") else uri in
        ("SDK::Endpoint", Endpoints.String (Uri.to_string uri)))
  in
  [
    ("AWS::Region", Endpoints.String (config.resolveRegion ()));
    ("AWS::UseFIPS", Endpoints.Bool config.use_fips);
    ("AWS::UseDualStack", Endpoints.Bool config.use_dual_stack);
    ( "AWS::Auth::AccountIdEndpointMode",
      Endpoints.String (Config.string_of_account_id_endpoint_mode config.account_id_endpoint_mode)
    );
    ("AWS::STS::UseGlobalEndpoint", Endpoints.Bool config.sts_use_global_endpoint);
  ]
  @ Option.to_list custom_endpoint
  @ (credentials.account_id
    |> Option.map (fun account_id -> ("AWS::Auth::AccountId", Endpoints.String account_id))
    |> Option.to_list)

let default_auth_scheme = Endpoints.Sigv4 { signing_name = None; signing_region = None }

(** Resolve the endpoint of a request. [params] are the operation's context parameters; they take
    precedence over the built-ins derived from [config]. *)
let request_endpoint ~(params : Endpoints.params) ~(config : Config.t) ~(service : descriptor) () =
  let credentials = config.resolveAuth () in
  match service.endpoint_resolver with
  | None -> (
      let uri = makeUri ~config ~service in
      match Uri.host uri with
      | Some host when host <> "" ->
          Ok { uri; headers = []; auth_scheme = default_auth_scheme; credentials }
      | _ -> Error ("endpoint URI has no host: " ^ Uri.to_string uri))
  | Some resolver ->
      let ( let* ) = Result.bind in
      let* endpoint = resolver (params @ endpoint_built_ins config credentials) in
      let* auth_scheme = Endpoints.auth_scheme endpoint in
      let* uri =
        match Uri.of_string endpoint.url with
        | exception Failure _ -> Error ("invalid endpoint URI: " ^ endpoint.url)
        | uri -> (
            match Uri.host uri with
            | Some host when host <> "" -> Ok uri
            | _ -> Error ("endpoint URI has no host: " ^ endpoint.url))
      in
      let uri = if Uri.path uri = "" then Uri.with_path uri "/" else uri in
      Ok
        {
          uri;
          headers =
            List.concat_map
              (fun (name, values) -> List.map (fun value -> (name, value)) values)
              endpoint.headers;
          auth_scheme = Option.value auth_scheme ~default:default_auth_scheme;
          credentials;
        }
