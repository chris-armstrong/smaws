type custom_endpoint = { uri : Uri.t option; headers : (string * string) list option }

type t = {
  resolveAuth : unit -> Auth.t;
  resolveRegion : unit -> string;
  endpoint : custom_endpoint option;
  use_fips : bool;  (** Bound to the [AWS::UseFIPS] endpoint built-in *)
  use_dual_stack : bool;  (** Bound to the [AWS::UseDualStack] endpoint built-in *)
}

let env_flag name =
  Sys.getenv_opt name
  |> Option.map (fun value -> String.lowercase_ascii (String.trim value) = "true")
  |> Option.value ~default:false

let default_use_fips () = env_flag "AWS_USE_FIPS_ENDPOINT"
let default_use_dual_stack () = env_flag "AWS_USE_DUALSTACK_ENDPOINT"

(** Create a default configuration which derives the region and authorization from the environment
*)
let defaultConfig () =
  let resolveRegion () =
    let region = Sys.getenv_opt "AWS_DEFAULT_REGION" |> Option.value ~default:"us-east-1" in
    region
  in
  let resolveAuth () =
    let auth = Auth.Environment.resolve () in
    auth
  in
  {
    resolveRegion;
    resolveAuth;
    endpoint = None;
    use_fips = default_use_fips ();
    use_dual_stack = default_use_dual_stack ();
  }

let make ?endpoint ?(use_fips = default_use_fips ()) ?(use_dual_stack = default_use_dual_stack ())
    ~resolveRegion ~resolveAuth () =
  { resolveAuth; resolveRegion; endpoint; use_fips; use_dual_stack }
