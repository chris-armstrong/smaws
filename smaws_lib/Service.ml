type protocol = AwsJson_1_0 | AwsJson_1_1 | RestXml | Ec2Query | RestJson | AwsQuery

type descriptor = {
  namespace : string;
  endpointPrefix : string;
  version : string;
  protocol : protocol;
  endpoint_resolver : Endpoints.resolver option;
      (** Compiled from the model's endpoint rule set; [None] falls back to {!makeUri} *)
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
  signing_name : string option;
  signing_region : string option;
}

let custom_endpoint_url (config : Config.t) =
  Option.bind config.endpoint (fun endpoint -> endpoint.uri)
  |> Option.map (fun uri ->
      let uri = if Uri.scheme uri = None then Uri.with_scheme uri (Some "https") else uri in
      Uri.to_string uri)

(** Values for the endpoint built-ins this SDK can supply from its configuration. *)
let endpoint_built_ins (config : Config.t) : Endpoints.params =
  let custom_endpoint =
    custom_endpoint_url config |> Option.map (fun url -> ("SDK::Endpoint", Endpoints.String url))
  in
  [
    ("AWS::Region", Endpoints.String (config.resolveRegion ()));
    ("AWS::UseFIPS", Endpoints.Bool config.use_fips);
    ("AWS::UseDualStack", Endpoints.Bool config.use_dual_stack);
  ]
  @ Option.to_list custom_endpoint

(** Resolve the endpoint of a request. [params] are the operation's context parameters; they take
    precedence over the built-ins derived from [config]. *)
let request_endpoint ~(params : Endpoints.params) ~(config : Config.t) ~(service : descriptor) () =
  let ( let* ) = Result.bind in
  let* () = Endpoints.validate_region (config.resolveRegion ()) in
  match service.endpoint_resolver with
  | None -> (
      let uri = makeUri ~config ~service in
      match Uri.host uri with
      | Some host when host <> "" ->
          Ok { uri; headers = []; signing_name = None; signing_region = None }
      | _ -> Error ("endpoint URI has no host: " ^ Uri.to_string uri))
  | Some resolver ->
      let* endpoint = resolver (params @ endpoint_built_ins config) in
      let* () =
        if custom_endpoint_url config = Some endpoint.url then Ok ()
        else Endpoints.validate_url endpoint.url
      in
      let* uri =
        match Uri.of_string endpoint.url with
        | exception Failure _ -> Error ("invalid endpoint URI: " ^ endpoint.url)
        | uri -> (
            match Uri.host uri with
            | Some host when host <> "" -> Ok uri
            | _ -> Error ("endpoint URI has no host: " ^ endpoint.url))
      in
      let uri = if Uri.path uri = "" then Uri.with_path uri "/" else uri in
      let sigv4 = Endpoints.sigv4 endpoint in
      Ok
        {
          uri;
          headers =
            List.concat_map
              (fun (name, values) -> List.map (fun value -> (name, value)) values)
              endpoint.headers;
          signing_name = Option.bind sigv4 (fun s -> s.signing_name);
          signing_region = Option.bind sigv4 (fun s -> s.signing_region);
        }
