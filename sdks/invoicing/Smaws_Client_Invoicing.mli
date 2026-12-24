[@@@ocaml.text
"{b Amazon Web Services Invoice Configuration} \n\n\
\ You can use Amazon Web Services Invoice Configuration APIs to programmatically create, update, \
 delete, get, and list invoice units. You can also programmatically fetch the information of the \
 invoice receiver. For example, business legal name, address, and invoicing contacts. \n\n\
\ You can use Amazon Web Services Invoice Configuration to receive separate Amazon Web Services \
 invoices based your organizational needs. By using Amazon Web Services Invoice Configuration, you \
 can configure invoice units that are groups of Amazon Web Services accounts that represent your \
 business entities, and receive separate invoices for each business entity. You can also assign a \
 unique member or payer account as the invoice receiver for each invoice unit. As you create new \
 accounts within your Organizations using Amazon Web Services Invoice Configuration APIs, you can \
 automate the creation of new invoice units and subsequently automate the addition of new accounts \
 to your invoice units.\n\n\
\  {b Amazon Web Services Procurement Portal Preferences} \n\n\
\ You can use Amazon Web Services Procurement Portal Preferences APIs to programmatically create, \
 update, delete, get, and list procurement portal connections and e-invoice delivery settings. You \
 can also programmatically fetch and modify the status of procurement portal configurations. For \
 example, SAP Business Network or Coupa connections, configure e-invoice delivery and purchase \
 order retrieval features.\n\n\
\ You can use Amazon Web Services Procurement Portal Preferences to connect e-invoice delivery to \
 your procurement portals based on your organizational needs. By using Amazon Web Services \
 Procurement Portal Preferences, you can configure connections to SAP Business Network and Coupa \
 procurement portals that retrieve purchase orders and deliver Amazon Web Services invoices on the \
 same day they are generated. You can also set up testing environments to validate invoice \
 delivery without affecting live transactions, and manage contact information for portal setup and \
 support. \n\n\
\ Administrative users should understand that billing read-only policies will show all procurement \
 portal connection details. Review your IAM policies to ensure appropriate access controls are in \
 place for procurement portal preferences.\n\n\
\  {b Amazon Web Services Invoice Management} \n\n\
\ You can use Amazon Web Services Invoice Management APIs to programmatically list invoice \
 summaries and get invoice documents. You can also programmatically fetch invoice documents with \
 S3 pre-signed URLs.\n\n\
\ You can use Amazon Web Services Invoice Management to access invoice information based on your \
 organizational needs. By using Amazon Web Services Invoice Management, you can retrieve paginated \
 lists of invoice summaries that include invoice metadata such as invoice IDs, amounts, and \
 currencies without downloading documents. You can also download invoice documents in PDF format \
 using S3 pre-signed URLs with built-in expiration. As you manage invoices across your \
 organization using Amazon Web Services Invoice Management APIs, you can create invoice retrieval \
 processes and integrate invoice data into your financial systems.\n\n\
\ Service endpoint\n\n\
\ You can use the following endpoints for Amazon Web Services Invoice Configuration, Amazon Web \
 Services Procurement Portal Preferences, and Amazon Web Services Invoice Management:\n\n\
\ \n\
 {ul {- [https://invoicing.us-east-1.api.aws]}}\n\n\
 Invoicing client library built on EIO."]

open Types

(** {1:types Types} *)

module Types = Types

(** {1:builders Builders} *)

val make_validation_exception_field :
  message:basic_string -> name:basic_string -> unit -> validation_exception_field

val make_update_procurement_portal_preference_status_response :
  procurement_portal_preference_arn:procurement_portal_preference_arn_string ->
  unit ->
  update_procurement_portal_preference_status_response

val make_update_procurement_portal_preference_status_request :
  ?client_token:basic_string_without_space ->
  ?purchase_order_retrieval_preference_status_reason:basic_string ->
  ?purchase_order_retrieval_preference_status:procurement_portal_preference_status ->
  ?einvoice_delivery_preference_status_reason:basic_string ->
  ?einvoice_delivery_preference_status:procurement_portal_preference_status ->
  procurement_portal_preference_arn:procurement_portal_preference_arn_string ->
  unit ->
  update_procurement_portal_preference_status_request

val make_update_invoice_unit_response :
  ?invoice_unit_arn:invoice_unit_arn_string -> unit -> update_invoice_unit_response

val make_invoice_unit_rule :
  ?bill_source_accounts:rule_account_id_list ->
  ?linked_accounts:rule_account_id_list ->
  unit ->
  invoice_unit_rule

val make_update_invoice_unit_request :
  ?client_token:basic_string_without_space ->
  ?rule:invoice_unit_rule ->
  ?tax_inheritance_disabled:tax_inheritance_disabled_flag ->
  ?description:description_string ->
  invoice_unit_arn:invoice_unit_arn_string ->
  unit ->
  update_invoice_unit_request

val make_untag_resource_response : unit -> unit

val make_untag_resource_request :
  resource_tag_keys:resource_tag_key_list ->
  resource_arn:tagris_arn ->
  unit ->
  untag_resource_request

val make_test_env_preference_input :
  ?procurement_portal_instance_endpoint:basic_string_without_space ->
  ?procurement_portal_shared_secret:basic_string_without_space ->
  supplier_identifier:basic_string_without_space ->
  supplier_domain:supplier_domain ->
  buyer_identifier:basic_string_without_space ->
  buyer_domain:buyer_domain ->
  unit ->
  test_env_preference_input

val make_test_env_preference :
  ?purchase_order_retrieval_endpoint:basic_string_without_space ->
  ?procurement_portal_instance_endpoint:basic_string_without_space ->
  ?procurement_portal_shared_secret:basic_string_without_space ->
  supplier_identifier:basic_string_without_space ->
  supplier_domain:supplier_domain ->
  buyer_identifier:basic_string_without_space ->
  buyer_domain:buyer_domain ->
  unit ->
  test_env_preference

val make_taxes_breakdown_amount :
  ?rate:basic_string ->
  ?amount:basic_string ->
  ?description:basic_string ->
  unit ->
  taxes_breakdown_amount

val make_taxes_breakdown :
  ?total_amount:basic_string -> ?breakdown:taxes_breakdown_amount_list -> unit -> taxes_breakdown

val make_tag_resource_response : unit -> unit
val make_resource_tag : value:resource_tag_value -> key:resource_tag_key -> unit -> resource_tag

val make_tag_resource_request :
  resource_tags:resource_tag_list -> resource_arn:tagris_arn -> unit -> tag_resource_request

val make_supplemental_document :
  ?document_url_expiration_date:Smaws_Lib.Smithy_api.Types.timestamp ->
  ?document_url:string_without_new_line ->
  ?document_id:string_without_new_line ->
  ?document_type:supplemental_document_type ->
  unit ->
  supplemental_document

val make_receiver_address :
  ?postal_code:basic_string ->
  ?company_name:basic_string ->
  ?country_code:basic_string ->
  ?state_or_region:basic_string ->
  ?city:basic_string ->
  ?district_or_county:basic_string ->
  ?address_line3:basic_string ->
  ?address_line2:basic_string ->
  ?address_line1:basic_string ->
  unit ->
  receiver_address

val make_put_procurement_portal_preference_response :
  procurement_portal_preference_arn:procurement_portal_preference_arn_string ->
  unit ->
  put_procurement_portal_preference_response

val make_procurement_portal_preference_selector :
  ?seller_of_records:seller_of_records ->
  ?invoice_unit_arns:invoice_unit_arns ->
  unit ->
  procurement_portal_preference_selector

val make_purchase_order_data_source :
  ?purchase_order_data_source_type:purchase_order_data_source_type ->
  ?einvoice_delivery_document_type:einvoice_delivery_document_type ->
  unit ->
  purchase_order_data_source

val make_einvoice_delivery_preference :
  ?einvoice_delivery_attachment_types:einvoice_delivery_attachment_types ->
  einvoice_delivery_activation_date:Smaws_Lib.Smithy_api.Types.timestamp ->
  connection_testing_method:connection_testing_method ->
  purchase_order_data_sources:purchase_order_data_sources ->
  protocol:protocol ->
  einvoice_delivery_document_types:einvoice_delivery_document_types ->
  unit ->
  einvoice_delivery_preference

val make_contact : ?email:email_string -> ?name:basic_string -> unit -> contact

val make_put_procurement_portal_preference_request :
  ?client_token:basic_string_without_space ->
  ?einvoice_delivery_preference:einvoice_delivery_preference ->
  ?test_env_preference:test_env_preference_input ->
  ?procurement_portal_instance_endpoint:basic_string_without_space ->
  ?procurement_portal_shared_secret:sensitive_basic_string_without_space ->
  ?selector:procurement_portal_preference_selector ->
  contacts:contacts ->
  purchase_order_retrieval_enabled:Smaws_Lib.Smithy_api.Types.boolean_ ->
  einvoice_delivery_enabled:Smaws_Lib.Smithy_api.Types.boolean_ ->
  procurement_portal_preference_arn:procurement_portal_preference_arn_string ->
  unit ->
  put_procurement_portal_preference_request

val make_invoice_profile :
  ?tax_registration_number:sensitive_basic_string_without_space ->
  ?issuer:basic_string_without_space ->
  ?receiver_email:sensitive_basic_string_without_space ->
  ?receiver_address:receiver_address ->
  ?receiver_name:basic_string_without_space ->
  ?account_id:account_id_string ->
  unit ->
  invoice_profile

val make_procurement_portal_preference_summary :
  ?purchase_order_retrieval_preference_status_reason:basic_string ->
  ?purchase_order_retrieval_preference_status:procurement_portal_preference_status ->
  ?einvoice_delivery_preference_status_reason:basic_string ->
  ?einvoice_delivery_preference_status:procurement_portal_preference_status ->
  ?selector:procurement_portal_preference_selector ->
  last_update_date:Smaws_Lib.Smithy_api.Types.timestamp ->
  create_date:Smaws_Lib.Smithy_api.Types.timestamp ->
  version:Smaws_Lib.Smithy_api.Types.long ->
  purchase_order_retrieval_enabled:Smaws_Lib.Smithy_api.Types.boolean_ ->
  einvoice_delivery_enabled:Smaws_Lib.Smithy_api.Types.boolean_ ->
  supplier_identifier:basic_string_without_space ->
  supplier_domain:supplier_domain ->
  buyer_identifier:basic_string_without_space ->
  buyer_domain:buyer_domain ->
  procurement_portal_name:procurement_portal_name ->
  procurement_portal_preference_arn:procurement_portal_preference_arn_string ->
  aws_account_id:account_id_string ->
  unit ->
  procurement_portal_preference_summary

val make_procurement_portal_preference :
  ?purchase_order_retrieval_preference_status_reason:basic_string ->
  ?purchase_order_retrieval_preference_status:procurement_portal_preference_status ->
  ?einvoice_delivery_preference_status_reason:basic_string ->
  ?einvoice_delivery_preference_status:procurement_portal_preference_status ->
  ?contacts:contacts ->
  ?einvoice_delivery_preference:einvoice_delivery_preference ->
  ?test_env_preference:test_env_preference ->
  ?purchase_order_retrieval_endpoint:basic_string_without_space ->
  ?procurement_portal_instance_endpoint:basic_string_without_space ->
  ?procurement_portal_shared_secret:basic_string_without_space ->
  ?selector:procurement_portal_preference_selector ->
  last_update_date:Smaws_Lib.Smithy_api.Types.timestamp ->
  create_date:Smaws_Lib.Smithy_api.Types.timestamp ->
  version:Smaws_Lib.Smithy_api.Types.long ->
  purchase_order_retrieval_enabled:Smaws_Lib.Smithy_api.Types.boolean_ ->
  einvoice_delivery_enabled:Smaws_Lib.Smithy_api.Types.boolean_ ->
  supplier_identifier:basic_string_without_space ->
  supplier_domain:supplier_domain ->
  buyer_identifier:basic_string_without_space ->
  buyer_domain:buyer_domain ->
  procurement_portal_name:procurement_portal_name ->
  procurement_portal_preference_arn:procurement_portal_preference_arn_string ->
  aws_account_id:account_id_string ->
  unit ->
  procurement_portal_preference

val make_list_tags_for_resource_response :
  ?resource_tags:resource_tag_list -> unit -> list_tags_for_resource_response

val make_list_tags_for_resource_request :
  resource_arn:tagris_arn -> unit -> list_tags_for_resource_request

val make_list_procurement_portal_preferences_response :
  ?next_token:basic_string_without_space ->
  ?procurement_portal_preferences:procurement_portal_preference_summaries ->
  unit ->
  list_procurement_portal_preferences_response

val make_list_procurement_portal_preferences_request :
  ?max_results:max_results ->
  ?next_token:basic_string_without_space ->
  unit ->
  list_procurement_portal_preferences_request

val make_invoice_unit :
  ?last_modified:last_modified_timestamp ->
  ?rule:invoice_unit_rule ->
  ?tax_inheritance_disabled:tax_inheritance_disabled_flag ->
  ?description:description_string ->
  ?name:invoice_unit_name ->
  ?invoice_receiver:account_id_string ->
  ?invoice_unit_arn:invoice_unit_arn_string ->
  unit ->
  invoice_unit

val make_list_invoice_units_response :
  ?next_token:next_token_string ->
  ?invoice_units:invoice_units ->
  unit ->
  list_invoice_units_response

val make_filters :
  ?bill_source_accounts:account_id_list ->
  ?accounts:account_id_list ->
  ?invoice_receivers:account_id_list ->
  ?names:invoice_unit_names ->
  unit ->
  filters

val make_list_invoice_units_request :
  ?as_of:as_of_timestamp ->
  ?max_results:max_results_integer ->
  ?next_token:next_token_string ->
  ?filters:filters ->
  unit ->
  list_invoice_units_request

val make_entity : ?billing_entity:billing_entity -> ?invoicing_entity:basic_string -> unit -> entity
val make_billing_period : year:year -> month:month -> unit -> billing_period

val make_discounts_breakdown_amount :
  ?rate:basic_string ->
  ?amount:basic_string ->
  ?description:basic_string ->
  unit ->
  discounts_breakdown_amount

val make_discounts_breakdown :
  ?total_amount:basic_string ->
  ?breakdown:discounts_breakdown_amount_list ->
  unit ->
  discounts_breakdown

val make_fees_breakdown_amount :
  ?rate:basic_string ->
  ?amount:basic_string ->
  ?description:basic_string ->
  unit ->
  fees_breakdown_amount

val make_fees_breakdown :
  ?total_amount:basic_string -> ?breakdown:fees_breakdown_amount_list -> unit -> fees_breakdown

val make_amount_breakdown :
  ?fees:fees_breakdown ->
  ?taxes:taxes_breakdown ->
  ?discounts:discounts_breakdown ->
  ?sub_total_amount:basic_string ->
  unit ->
  amount_breakdown

val make_currency_exchange_details :
  ?rate:basic_string ->
  ?target_currency_code:basic_string ->
  ?source_currency_code:basic_string ->
  unit ->
  currency_exchange_details

val make_invoice_currency_amount :
  ?currency_exchange_details:currency_exchange_details ->
  ?amount_breakdown:amount_breakdown ->
  ?currency_code:currency_code ->
  ?total_amount_before_tax:basic_string ->
  ?total_amount:basic_string ->
  unit ->
  invoice_currency_amount

val make_invoice_summary :
  ?payment_currency_amount:invoice_currency_amount ->
  ?tax_currency_amount:invoice_currency_amount ->
  ?base_currency_amount:invoice_currency_amount ->
  ?tax_authority_status:tax_authority_status ->
  ?einvoice_delivery_status:einvoice_delivery_status ->
  ?purchase_order_number:basic_string ->
  ?original_invoice_id:basic_string ->
  ?commercial_invoice_id:basic_string ->
  ?invoice_type:invoice_type ->
  ?bill_type:bill_type ->
  ?invoice_frequency:invoice_frequency ->
  ?billing_period:billing_period ->
  ?entity:entity ->
  ?receiver_role:receiver_role ->
  ?bill_source_accounts_total_count:Smaws_Lib.Smithy_api.Types.integer ->
  ?bill_source_accounts:bill_source_account_list ->
  ?due_date:Smaws_Lib.Smithy_api.Types.timestamp ->
  ?issued_date:Smaws_Lib.Smithy_api.Types.timestamp ->
  ?invoice_id:basic_string ->
  ?account_id:account_id_string ->
  unit ->
  invoice_summary

val make_list_invoice_summaries_response :
  ?next_token:next_token_string ->
  invoice_summaries:invoice_summaries ->
  unit ->
  list_invoice_summaries_response

val make_invoice_summaries_selector :
  value:string_without_new_line ->
  resource_type:list_invoice_summaries_resource_type ->
  unit ->
  invoice_summaries_selector

val make_date_interval :
  end_date:Smaws_Lib.Smithy_api.Types.timestamp ->
  start_date:Smaws_Lib.Smithy_api.Types.timestamp ->
  unit ->
  date_interval

val make_invoice_summaries_filter :
  ?receiver_role:receiver_role ->
  ?invoicing_entity:basic_string ->
  ?billing_period:billing_period ->
  ?time_interval:date_interval ->
  unit ->
  invoice_summaries_filter

val make_list_invoice_summaries_request :
  ?max_results:invoice_summaries_max_results ->
  ?next_token:next_token_string ->
  ?filter:invoice_summaries_filter ->
  selector:invoice_summaries_selector ->
  unit ->
  list_invoice_summaries_request

val make_get_procurement_portal_preference_response :
  procurement_portal_preference:procurement_portal_preference ->
  unit ->
  get_procurement_portal_preference_response

val make_get_procurement_portal_preference_request :
  procurement_portal_preference_arn:procurement_portal_preference_arn_string ->
  unit ->
  get_procurement_portal_preference_request

val make_get_invoice_unit_response :
  ?last_modified:last_modified_timestamp ->
  ?rule:invoice_unit_rule ->
  ?tax_inheritance_disabled:tax_inheritance_disabled_flag ->
  ?description:description_string ->
  ?name:invoice_unit_name ->
  ?invoice_receiver:account_id_string ->
  ?invoice_unit_arn:invoice_unit_arn_string ->
  unit ->
  get_invoice_unit_response

val make_get_invoice_unit_request :
  ?as_of:as_of_timestamp ->
  invoice_unit_arn:invoice_unit_arn_string ->
  unit ->
  get_invoice_unit_request

val make_invoice_pd_f :
  ?supplemental_documents:supplemental_documents ->
  ?document_url_expiration_date:Smaws_Lib.Smithy_api.Types.timestamp ->
  ?document_url:string_without_new_line ->
  ?invoice_id:string_without_new_line ->
  unit ->
  invoice_pd_f

val make_get_invoice_pdf_response : ?invoice_pd_f:invoice_pd_f -> unit -> get_invoice_pdf_response

val make_get_invoice_pdf_request :
  invoice_id:string_without_new_line -> unit -> get_invoice_pdf_request

val make_delete_procurement_portal_preference_response :
  procurement_portal_preference_arn:procurement_portal_preference_arn_string ->
  unit ->
  delete_procurement_portal_preference_response

val make_delete_procurement_portal_preference_request :
  ?client_token:basic_string_without_space ->
  procurement_portal_preference_arn:procurement_portal_preference_arn_string ->
  unit ->
  delete_procurement_portal_preference_request

val make_delete_invoice_unit_response :
  ?invoice_unit_arn:invoice_unit_arn_string -> unit -> delete_invoice_unit_response

val make_delete_invoice_unit_request :
  ?client_token:basic_string_without_space ->
  invoice_unit_arn:invoice_unit_arn_string ->
  unit ->
  delete_invoice_unit_request

val make_create_procurement_portal_preference_response :
  procurement_portal_preference_arn:procurement_portal_preference_arn_string ->
  unit ->
  create_procurement_portal_preference_response

val make_create_procurement_portal_preference_request :
  ?client_token:basic_string_without_space ->
  ?resource_tags:resource_tag_list ->
  ?einvoice_delivery_preference:einvoice_delivery_preference ->
  ?test_env_preference:test_env_preference_input ->
  ?procurement_portal_instance_endpoint:basic_string_without_space ->
  ?procurement_portal_shared_secret:sensitive_basic_string_without_space ->
  ?selector:procurement_portal_preference_selector ->
  contacts:contacts ->
  purchase_order_retrieval_enabled:Smaws_Lib.Smithy_api.Types.boolean_ ->
  einvoice_delivery_enabled:Smaws_Lib.Smithy_api.Types.boolean_ ->
  supplier_identifier:basic_string_without_space ->
  supplier_domain:supplier_domain ->
  buyer_identifier:basic_string_without_space ->
  buyer_domain:buyer_domain ->
  procurement_portal_name:procurement_portal_name ->
  unit ->
  create_procurement_portal_preference_request

val make_create_invoice_unit_response :
  ?invoice_unit_arn:invoice_unit_arn_string -> unit -> create_invoice_unit_response

val make_create_invoice_unit_request :
  ?client_token:basic_string_without_space ->
  ?resource_tags:resource_tag_list ->
  ?tax_inheritance_disabled:tax_inheritance_disabled_flag ->
  ?description:description_string ->
  rule:invoice_unit_rule ->
  invoice_receiver:account_id_string ->
  name:invoice_unit_name ->
  unit ->
  create_invoice_unit_request

val make_batch_get_invoice_profile_response :
  ?profiles:profile_list -> unit -> batch_get_invoice_profile_response

val make_batch_get_invoice_profile_request :
  account_ids:account_id_list -> unit -> batch_get_invoice_profile_request
(** {1:operations Operations} *)

module BatchGetInvoiceProfile : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    batch_get_invoice_profile_request ->
    ( batch_get_invoice_profile_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    batch_get_invoice_profile_request ->
    ( batch_get_invoice_profile_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This gets the invoice profile associated with a set of accounts. The accounts must be linked \
   accounts under the requester management account organization."]

module CreateInvoiceUnit : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_invoice_unit_request ->
    ( create_invoice_unit_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerException of internal_server_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_invoice_unit_request ->
    ( create_invoice_unit_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerException of internal_server_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "This creates a new invoice unit with the provided definition."]

module CreateProcurementPortalPreference : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    create_procurement_portal_preference_request ->
    ( create_procurement_portal_preference_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `ConflictException of conflict_exception
      | `InternalServerException of internal_server_exception
      | `ServiceQuotaExceededException of service_quota_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    create_procurement_portal_preference_request ->
    ( create_procurement_portal_preference_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `ConflictException of conflict_exception
      | `InternalServerException of internal_server_exception
      | `ServiceQuotaExceededException of service_quota_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "{i  {b This feature API is subject to changing at any time. For more information, see the {{: \
   https://aws.amazon.com/service-terms/ }Amazon Web Services Service Terms} (Betas and \
   Previews).} } \n\n\
  \ Creates a procurement portal preference configuration for e-invoice delivery and purchase \
   order retrieval. This preference defines how invoices are delivered to a procurement portal and \
   how purchase orders are retrieved."]

module DeleteInvoiceUnit : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_invoice_unit_request ->
    ( delete_invoice_unit_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_invoice_unit_request ->
    ( delete_invoice_unit_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "This deletes an invoice unit with the provided invoice unit ARN."]

module DeleteProcurementPortalPreference : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    delete_procurement_portal_preference_request ->
    ( delete_procurement_portal_preference_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceQuotaExceededException of service_quota_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    delete_procurement_portal_preference_request ->
    ( delete_procurement_portal_preference_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceQuotaExceededException of service_quota_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "{i  {b This feature API is subject to changing at any time. For more information, see the {{: \
   https://aws.amazon.com/service-terms/ }Amazon Web Services Service Terms} (Betas and \
   Previews).} } \n\n\
  \ Deletes an existing procurement portal preference. This action cannot be undone. Active \
   e-invoice delivery and PO retrieval configurations will be terminated."]

module GetInvoicePDF : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_invoice_pdf_request ->
    ( get_invoice_pdf_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_invoice_pdf_request ->
    ( get_invoice_pdf_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "Returns a URL to download the invoice document and supplemental documents associated with an \
   invoice. The URLs are pre-signed and have expiration time. For special cases like Brazil, where \
   Amazon Web Services generated invoice identifiers and government provided identifiers do not \
   match, use the Amazon Web Services generated invoice identifier when making API requests. To \
   grant IAM permission to use this operation, the caller needs the [invoicing:GetInvoicePDF] \
   policy action."]

module GetInvoiceUnit : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_invoice_unit_request ->
    ( get_invoice_unit_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_invoice_unit_request ->
    ( get_invoice_unit_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "This retrieves the invoice unit definition."]

module GetProcurementPortalPreference : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    get_procurement_portal_preference_request ->
    ( get_procurement_portal_preference_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `ConflictException of conflict_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceQuotaExceededException of service_quota_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    get_procurement_portal_preference_request ->
    ( get_procurement_portal_preference_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `ConflictException of conflict_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceQuotaExceededException of service_quota_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "{i  {b This feature API is subject to changing at any time. For more information, see the {{: \
   https://aws.amazon.com/service-terms/ }Amazon Web Services Service Terms} (Betas and \
   Previews).} } \n\n\
  \ Retrieves the details of a specific procurement portal preference configuration."]

module ListInvoiceSummaries : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_invoice_summaries_request ->
    ( list_invoice_summaries_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_invoice_summaries_request ->
    ( list_invoice_summaries_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Retrieves your invoice details programmatically, without line item details."]

module ListInvoiceUnits : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_invoice_units_request ->
    ( list_invoice_units_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerException of internal_server_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_invoice_units_request ->
    ( list_invoice_units_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerException of internal_server_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "This fetches a list of all invoice unit definitions for a given account, as of the provided \
   {!Types.type-list_invoice_units_request.as_of} date."]

module ListProcurementPortalPreferences : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_procurement_portal_preferences_request ->
    ( list_procurement_portal_preferences_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `ConflictException of conflict_exception
      | `InternalServerException of internal_server_exception
      | `ServiceQuotaExceededException of service_quota_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_procurement_portal_preferences_request ->
    ( list_procurement_portal_preferences_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `ConflictException of conflict_exception
      | `InternalServerException of internal_server_exception
      | `ServiceQuotaExceededException of service_quota_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "{i  {b This feature API is subject to changing at any time. For more information, see the {{: \
   https://aws.amazon.com/service-terms/ }Amazon Web Services Service Terms} (Betas and \
   Previews).} } \n\n\
  \ Retrieves a list of procurement portal preferences associated with the Amazon Web Services \
   account."]

module ListTagsForResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    list_tags_for_resource_request ->
    ( list_tags_for_resource_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    list_tags_for_resource_request ->
    ( list_tags_for_resource_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Lists the tags for a resource."]

module PutProcurementPortalPreference : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    put_procurement_portal_preference_request ->
    ( put_procurement_portal_preference_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `ConflictException of conflict_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceQuotaExceededException of service_quota_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    put_procurement_portal_preference_request ->
    ( put_procurement_portal_preference_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `ConflictException of conflict_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceQuotaExceededException of service_quota_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "{i  {b This feature API is subject to changing at any time. For more information, see the {{: \
   https://aws.amazon.com/service-terms/ }Amazon Web Services Service Terms} (Betas and \
   Previews).} } \n\n\
  \ Updates an existing procurement portal preference configuration. This operation can modify \
   settings for e-invoice delivery and purchase order retrieval."]

module TagResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    tag_resource_request ->
    ( tag_resource_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceQuotaExceededException of service_quota_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    tag_resource_request ->
    ( tag_resource_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceQuotaExceededException of service_quota_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Adds a tag to a resource."]

module UntagResource : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    untag_resource_request ->
    ( untag_resource_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    untag_resource_request ->
    ( untag_resource_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc "Removes a tag from a resource."]

module UpdateInvoiceUnit : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_invoice_unit_request ->
    ( update_invoice_unit_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_invoice_unit_request ->
    ( update_invoice_unit_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "You can update the invoice unit configuration at any time, and Amazon Web Services will use the \
   latest configuration at the end of the month."]

(** {1:serialization Serialization and Deserialization} *)
module UpdateProcurementPortalPreferenceStatus : sig
  val error_to_string :
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ] ->
    string

  val request :
    'http_type Smaws_Lib.Context.t ->
    update_procurement_portal_preference_status_request ->
    ( update_procurement_portal_preference_status_response,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `ConflictException of conflict_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceQuotaExceededException of service_quota_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ] )
    result

  val request_with_metadata :
    'http_type Smaws_Lib.Context.t ->
    update_procurement_portal_preference_status_request ->
    ( update_procurement_portal_preference_status_response Smaws_Lib.Response.t,
      [> Smaws_Lib.Protocols.AwsJson.error
      | `AccessDeniedException of access_denied_exception
      | `ConflictException of conflict_exception
      | `InternalServerException of internal_server_exception
      | `ResourceNotFoundException of resource_not_found_exception
      | `ServiceQuotaExceededException of service_quota_exceeded_exception
      | `ThrottlingException of throttling_exception
      | `ValidationException of validation_exception ]
      * Smaws_Lib.Response.metadata )
    result
end
[@@ocaml.doc
  "{i  {b This feature API is subject to changing at any time. For more information, see the {{: \
   https://aws.amazon.com/service-terms/ }Amazon Web Services Service Terms} (Betas and \
   Previews).} } \n\n\
  \ Updates the status of a procurement portal preference, including the activation state of \
   e-invoice delivery and purchase order retrieval features."]

module Json_serializers = Json_serializers
module Json_deserializers = Json_deserializers
