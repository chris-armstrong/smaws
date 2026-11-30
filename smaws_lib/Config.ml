type custom_endpoint = { uri : Uri.t option; headers : (string * string) list option }

type account_id_endpoint_mode =
  | Preferred  (** Use account-based endpoints when the account id is known *)
  | Disabled  (** Never use account-based endpoints *)
  | Required  (** Fail when the account id is unknown *)

type t = {
  resolveAuth : unit -> Auth.t;
  resolveRegion : unit -> string;
  endpoint : custom_endpoint option;
  use_fips : bool;  (** Bound to the [AWS::UseFIPS] endpoint built-in *)
  use_dual_stack : bool;  (** Bound to the [AWS::UseDualStack] endpoint built-in *)
  account_id_endpoint_mode : account_id_endpoint_mode;
      (** Bound to the [AWS::Auth::AccountIdEndpointMode] endpoint built-in *)
  sts_use_global_endpoint : bool;
      (** Bound to the [AWS::STS::UseGlobalEndpoint] endpoint built-in: whether STS requests in the
          legacy global regions go to the global endpoint ([sts.amazonaws.com]) *)
}

let string_of_account_id_endpoint_mode = function
  | Preferred -> "preferred"
  | Disabled -> "disabled"
  | Required -> "required"

(* Empty values count as unset. *)
let env_setting name =
  Option.bind (Sys.getenv_opt name) (fun value ->
      match String.lowercase_ascii (String.trim value) with "" -> None | value -> Some value)

let invalid_setting name value =
  invalid_arg (Printf.sprintf "Invalid value %S for the %s environment variable" value name)

let env_flag name = env_setting name |> Option.map (( = ) "true") |> Option.value ~default:false
let default_use_fips () = env_flag "AWS_USE_FIPS_ENDPOINT"
let default_use_dual_stack () = env_flag "AWS_USE_DUALSTACK_ENDPOINT"

(** [AWS_ACCOUNT_ID_ENDPOINT_MODE], [preferred] by default. *)
let default_account_id_endpoint_mode () =
  let name = "AWS_ACCOUNT_ID_ENDPOINT_MODE" in
  env_setting name
  |> Option.map (function
    | "preferred" -> Preferred
    | "disabled" -> Disabled
    | "required" -> Required
    | value -> invalid_setting name value)
  |> Option.value ~default:Preferred

(** [AWS_STS_REGIONAL_ENDPOINTS]: [legacy] selects the global endpoint, [regional] (the default) the
    regional ones. *)
let default_sts_use_global_endpoint () =
  let name = "AWS_STS_REGIONAL_ENDPOINTS" in
  env_setting name
  |> Option.map (function
    | "legacy" -> true
    | "regional" -> false
    | value -> invalid_setting name value)
  |> Option.value ~default:false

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
    account_id_endpoint_mode = default_account_id_endpoint_mode ();
    sts_use_global_endpoint = default_sts_use_global_endpoint ();
  }

let make ?endpoint ?(use_fips = default_use_fips ()) ?(use_dual_stack = default_use_dual_stack ())
    ?(account_id_endpoint_mode = default_account_id_endpoint_mode ())
    ?(sts_use_global_endpoint = default_sts_use_global_endpoint ()) ~resolveRegion ~resolveAuth () =
  {
    resolveAuth;
    resolveRegion;
    endpoint;
    use_fips;
    use_dual_stack;
    account_id_endpoint_mode;
    sts_use_global_endpoint;
  }
