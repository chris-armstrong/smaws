type t = Auth_common.t

exception AuthError of string

type resolver = unit -> t

module Profile = Auth_from_profile
module Environment = Auth_from_environment
module Dummy = Auth_from_dummy

val make :
  ?session_token:string ->
  ?account_id:string ->
  access_key_id:string ->
  secret_access_key:string ->
  unit ->
  t
