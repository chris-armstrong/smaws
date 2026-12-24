type metadata = {
  request_id : string option;
  error_code : string option;
      (** For error responses, the error code exposed to callers: the awsQuery code (from
          [x-amzn-query-error] on awsQuery-compatible services), otherwise the error shape name *)
  error_type : string option;  (** For error responses, the awsQuery fault: [Sender] or [Receiver] *)
}

type 'a t = { response : 'a; metadata : metadata }

let make_metadata ?error_code ?error_type request_id = { request_id; error_code; error_type }
let map ~f { response; metadata } = { response = f response; metadata }
