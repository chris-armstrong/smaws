type nonrec year = int [@@ocaml.doc ""]

type nonrec validation_exception_reason =
  | OTHER [@ocaml.doc ""]
  | UNKNOWN_OPERATION [@ocaml.doc ""]
  | CANNOT_PARSE [@ocaml.doc ""]
  | FIELD_VALIDATION_FAILED [@ocaml.doc ""]
  | INVALID_INPUT [@ocaml.doc ""]
  | INVALID_NEXT_TOKEN [@ocaml.doc ""]
  | EXPIRED_NEXT_TOKEN [@ocaml.doc ""]
  | TAX_SETTINGS_ERROR [@ocaml.doc ""]
  | ACCOUNT_MEMBERSHIP_ERROR [@ocaml.doc ""]
  | MUTUAL_EXCLUSION_ERROR [@ocaml.doc ""]
  | DUPLICATE_INVOICE_UNIT [@ocaml.doc ""]
  | MAX_INVOICE_UNITS_EXCEEDED [@ocaml.doc ""]
  | MAX_ACCOUNTS_EXCEEDED [@ocaml.doc ""]
  | NON_MEMBERS_PRESENT [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec basic_string = string [@@ocaml.doc ""]

type nonrec validation_exception_field = {
  message : basic_string;
      [@ocaml.doc
        "The input fails to satisfy the constraints specified by an Amazon Web Services service."]
  name : basic_string;
      [@ocaml.doc
        "The input fails to satisfy the constraints specified by an Amazon Web Services service."]
}
[@@ocaml.doc
  "The input fails to satisfy the constraints specified by an Amazon Web Services service."]

type nonrec validation_exception_field_list = validation_exception_field list [@@ocaml.doc ""]

type nonrec invoice_unit_arn_string = string [@@ocaml.doc ""]

type nonrec validation_exception = {
  field_list : validation_exception_field_list option;
      [@ocaml.doc
        "The input fails to satisfy the constraints specified by an Amazon Web Services service."]
  reason : validation_exception_reason option;
      [@ocaml.doc "You don't have sufficient access to perform this action."]
  resource_name : invoice_unit_arn_string option;
      [@ocaml.doc "You don't have sufficient access to perform this action."]
  message : basic_string option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The input fails to satisfy the constraints specified by an Amazon Web Services service."]

type nonrec procurement_portal_preference_arn_string = string [@@ocaml.doc ""]

type nonrec update_procurement_portal_preference_status_response = {
  procurement_portal_preference_arn : procurement_portal_preference_arn_string;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the procurement portal preference with updated status."]
}
[@@ocaml.doc ""]

type nonrec procurement_portal_preference_status =
  | SUSPENDED [@ocaml.doc ""]
  | ACTIVE [@ocaml.doc ""]
  | TEST_FAILED [@ocaml.doc ""]
  | TEST_INITIALIZATION_FAILED [@ocaml.doc ""]
  | TEST_INITIALIZED [@ocaml.doc ""]
  | PENDING_VERIFICATION [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec basic_string_without_space = string [@@ocaml.doc ""]

type nonrec update_procurement_portal_preference_status_request = {
  client_token : basic_string_without_space option;
      [@ocaml.doc
        "A unique, case-sensitive identifier that you provide to ensure idempotency of the request."]
  purchase_order_retrieval_preference_status_reason : basic_string option;
      [@ocaml.doc
        "The reason for the purchase order retrieval preference status update, providing context \
         for the change."]
  purchase_order_retrieval_preference_status : procurement_portal_preference_status option;
      [@ocaml.doc "The updated status of the purchase order retrieval preference."]
  einvoice_delivery_preference_status_reason : basic_string option;
      [@ocaml.doc
        "The reason for the e-invoice delivery preference status update, providing context for the \
         change."]
  einvoice_delivery_preference_status : procurement_portal_preference_status option;
      [@ocaml.doc "The updated status of the e-invoice delivery preference."]
  procurement_portal_preference_arn : procurement_portal_preference_arn_string;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the procurement portal preference to update."]
}
[@@ocaml.doc ""]

type nonrec throttling_exception = { message : basic_string option [@ocaml.doc ""] }
[@@ocaml.doc "The request was denied due to request throttling."]

type nonrec service_quota_exceeded_exception = { message : basic_string [@ocaml.doc ""] }
[@@ocaml.doc
  "The request was rejected because it attempted to create resources beyond the current Amazon Web \
   Services account limits. The error message describes the limit exceeded."]

type nonrec resource_not_found_exception = {
  resource_name : invoice_unit_arn_string option; [@ocaml.doc "The resource could not be found."]
  message : basic_string option; [@ocaml.doc ""]
}
[@@ocaml.doc "The resource could not be found."]

type nonrec internal_server_exception = {
  message : basic_string option; [@ocaml.doc ""]
  retry_after_seconds : Smaws_Lib.Smithy_api.Types.integer option;
      [@ocaml.doc
        "The processing request failed because of an unknown error, exception, or failure."]
}
[@@ocaml.doc "The processing request failed because of an unknown error, exception, or failure."]

type nonrec conflict_exception = {
  resource_type : basic_string option; [@ocaml.doc "The type of resource that caused the conflict."]
  resource_id : basic_string option;
      [@ocaml.doc "The identifier of the resource that caused the conflict."]
  message : basic_string option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The request could not be completed due to a conflict with the current state of the resource. \
   This exception occurs when a concurrent modification is detected during an update operation, or \
   when attempting to create a resource that already exists."]

type nonrec access_denied_exception = {
  resource_name : invoice_unit_arn_string option;
      [@ocaml.doc "You don't have sufficient access to perform this action."]
  message : basic_string option; [@ocaml.doc ""]
}
[@@ocaml.doc "You don't have sufficient access to perform this action."]

type nonrec update_invoice_unit_response = {
  invoice_unit_arn : invoice_unit_arn_string option;
      [@ocaml.doc
        "The ARN to identify an invoice unit. This information can't be modified or deleted."]
}
[@@ocaml.doc ""]

type nonrec description_string = string [@@ocaml.doc ""]

type nonrec tax_inheritance_disabled_flag = bool [@@ocaml.doc ""]

type nonrec account_id_string = string [@@ocaml.doc ""]

type nonrec rule_account_id_list = account_id_string list [@@ocaml.doc ""]

type nonrec invoice_unit_rule = {
  bill_source_accounts : rule_account_id_list option;
      [@ocaml.doc
        "A list of Amazon Web Services account IDs that have delegated their billing \
         responsibility to the receiver account through transfer billing. Unlike linked accounts, \
         these bill source accounts can be payer accounts from other organizations that have \
         authorized billing transfer to this account."]
  linked_accounts : rule_account_id_list option;
      [@ocaml.doc
        "The list of [LINKED_ACCOUNT] IDs where charges are included within the invoice unit."]
}
[@@ocaml.doc
  "This is used to categorize the invoice unit. Values are Amazon Web Services account IDs. \
   Currently, the only supported rule is [LINKED_ACCOUNT]."]

type nonrec update_invoice_unit_request = {
  client_token : basic_string_without_space option;
      [@ocaml.doc
        "A unique, case-sensitive identifier that you provide to ensure idempotency of the request."]
  rule : invoice_unit_rule option;
      [@ocaml.doc "The {!type-invoice_unit_rule} object used to update invoice units."]
  tax_inheritance_disabled : tax_inheritance_disabled_flag option;
      [@ocaml.doc
        "Whether the invoice unit based tax inheritance is/ should be enabled or disabled."]
  description : description_string option;
      [@ocaml.doc
        "The assigned description for an invoice unit. This information can't be modified or \
         deleted."]
  invoice_unit_arn : invoice_unit_arn_string;
      [@ocaml.doc
        "The ARN to identify an invoice unit. This information can't be modified or deleted."]
}
[@@ocaml.doc ""]

type nonrec untag_resource_response = unit [@@ocaml.doc ""]

type nonrec tagris_arn = string [@@ocaml.doc ""]

type nonrec resource_tag_key = string [@@ocaml.doc ""]

type nonrec resource_tag_key_list = resource_tag_key list [@@ocaml.doc ""]

type nonrec untag_resource_request = {
  resource_tag_keys : resource_tag_key_list; [@ocaml.doc "Keys for the tags to be removed."]
  resource_arn : tagris_arn; [@ocaml.doc "The Amazon Resource Name (ARN) to untag."]
}
[@@ocaml.doc ""]

type nonrec buyer_domain = NetworkID [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec supplier_domain = NetworkID [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec test_env_preference_input = {
  procurement_portal_instance_endpoint : basic_string_without_space option;
      [@ocaml.doc "The endpoint URL where e-invoices will be delivered in the test environment."]
  procurement_portal_shared_secret : basic_string_without_space option;
      [@ocaml.doc
        "The shared secret or authentication credential to use for secure communication in the \
         test environment."]
  supplier_identifier : basic_string_without_space;
      [@ocaml.doc "The unique identifier to use for the supplier in the test environment."]
  supplier_domain : supplier_domain;
      [@ocaml.doc "The domain identifier to use for the supplier in the test environment."]
  buyer_identifier : basic_string_without_space;
      [@ocaml.doc "The unique identifier to use for the buyer in the test environment."]
  buyer_domain : buyer_domain;
      [@ocaml.doc "The domain identifier to use for the buyer in the test environment."]
}
[@@ocaml.doc
  "Input parameters for configuring test environment preferences for a procurement portal."]

type nonrec test_env_preference = {
  purchase_order_retrieval_endpoint : basic_string_without_space option;
      [@ocaml.doc "The endpoint URL used for retrieving purchase orders in the test environment."]
  procurement_portal_instance_endpoint : basic_string_without_space option;
      [@ocaml.doc "The endpoint URL where e-invoices are delivered in the test environment."]
  procurement_portal_shared_secret : basic_string_without_space option;
      [@ocaml.doc
        "The shared secret or authentication credential used for secure communication with the \
         test environment."]
  supplier_identifier : basic_string_without_space;
      [@ocaml.doc
        "The unique identifier for the supplier in the test environment of the procurement portal."]
  supplier_domain : supplier_domain;
      [@ocaml.doc
        "The domain identifier for the supplier in the test environment of the procurement portal."]
  buyer_identifier : basic_string_without_space;
      [@ocaml.doc
        "The unique identifier for the buyer in the test environment of the procurement portal."]
  buyer_domain : buyer_domain;
      [@ocaml.doc
        "The domain identifier for the buyer in the test environment of the procurement portal."]
}
[@@ocaml.doc
  "Contains configuration settings for testing the procurement portal integration in a \
   non-production environment."]

type nonrec taxes_breakdown_amount = {
  rate : basic_string option; [@ocaml.doc "The details of the tax rate."]
  amount : basic_string option; [@ocaml.doc "The tax amount."]
  description : basic_string option; [@ocaml.doc "The details of the taxes."]
}
[@@ocaml.doc "The tax amount."]

type nonrec taxes_breakdown_amount_list = taxes_breakdown_amount list [@@ocaml.doc ""]

type nonrec taxes_breakdown = {
  total_amount : basic_string option; [@ocaml.doc "The total amount for your taxes."]
  breakdown : taxes_breakdown_amount_list option; [@ocaml.doc "A list of tax information."]
}
[@@ocaml.doc "The details of the taxes."]

type nonrec tax_authority_status = CANCELLED [@ocaml.doc ""] | ISSUED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec tag_resource_response = unit [@@ocaml.doc ""]

type nonrec resource_tag_value = string [@@ocaml.doc ""]

type nonrec resource_tag = {
  value : resource_tag_value; [@ocaml.doc "The specific value of the resource tag."]
  key : resource_tag_key; [@ocaml.doc "The object key of your of your resource tag."]
}
[@@ocaml.doc "The tag structure that contains a tag key and value."]

type nonrec resource_tag_list = resource_tag list [@@ocaml.doc ""]

type nonrec tag_resource_request = {
  resource_tags : resource_tag_list; [@ocaml.doc "Adds a tag to a resource."]
  resource_arn : tagris_arn; [@ocaml.doc "The Amazon Resource Name (ARN) of the tags."]
}
[@@ocaml.doc ""]

type nonrec supplemental_document_type =
  | SUPPLEMENT [@ocaml.doc ""]
  | PAYMENT_RECEIPT [@ocaml.doc ""]
  | TAX_E_INVOICE [@ocaml.doc ""]
  | GOVERNMENT_INVOICE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec string_without_new_line = string [@@ocaml.doc ""]

type nonrec supplemental_document = {
  document_url_expiration_date : Smaws_Lib.Smithy_api.Types.timestamp option;
      [@ocaml.doc "The pre-signed URL expiration date of invoice supplemental document."]
  document_url : string_without_new_line option;
      [@ocaml.doc "The pre-signed URL to download invoice supplemental document."]
  document_id : string_without_new_line option; [@ocaml.doc "The ID of the supplemental document."]
  document_type : supplemental_document_type option;
      [@ocaml.doc "The type of supplemental document."]
}
[@@ocaml.doc "Supplemental document associated with the invoice."]

type nonrec supplemental_documents = supplemental_document list [@@ocaml.doc ""]

type nonrec sensitive_basic_string_without_space = string [@@ocaml.doc ""]

type nonrec seller_of_records = basic_string_without_space list [@@ocaml.doc ""]

type nonrec receiver_role =
  | BUYER [@ocaml.doc ""]
  | RESELLER [@ocaml.doc ""]
  | SELLER [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec receiver_address = {
  postal_code : basic_string option; [@ocaml.doc "The postal code associated with the address."]
  company_name : basic_string option; [@ocaml.doc "A unique company name."]
  country_code : basic_string option;
      [@ocaml.doc "The country code for the country the address is in."]
  state_or_region : basic_string option;
      [@ocaml.doc "The state, region, or province the address is located."]
  city : basic_string option; [@ocaml.doc "The city that the address is in."]
  district_or_county : basic_string option;
      [@ocaml.doc "The district or country the address is located in."]
  address_line3 : basic_string option; [@ocaml.doc "The third line of the address, if applicable."]
  address_line2 : basic_string option; [@ocaml.doc "The second line of the address, if applicable."]
  address_line1 : basic_string option; [@ocaml.doc "The first line of the address."]
}
[@@ocaml.doc "The details of the address associated with the receiver."]

type nonrec put_procurement_portal_preference_response = {
  procurement_portal_preference_arn : procurement_portal_preference_arn_string;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the updated procurement portal preference."]
}
[@@ocaml.doc ""]

type nonrec invoice_unit_arns = invoice_unit_arn_string list [@@ocaml.doc ""]

type nonrec procurement_portal_preference_selector = {
  seller_of_records : seller_of_records option;
      [@ocaml.doc "The list of seller of record IDs to which this preference applies."]
  invoice_unit_arns : invoice_unit_arns option;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of invoice unit identifiers to which this preference \
         applies."]
}
[@@ocaml.doc
  "Specifies criteria for selecting which invoices should be processed using a particular \
   procurement portal preference."]

type nonrec einvoice_delivery_document_type =
  | AWS_REQUEST_FOR_PAYMENT [@ocaml.doc ""]
  | AWS_MARKETPLACE_CREDIT_MEMO [@ocaml.doc ""]
  | AWS_MARKETPLACE_INVOICE [@ocaml.doc ""]
  | AWS_CLOUD_CREDIT_MEMO [@ocaml.doc ""]
  | AWS_CLOUD_INVOICE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec einvoice_delivery_document_types = einvoice_delivery_document_type list [@@ocaml.doc ""]

type nonrec einvoice_delivery_attachment_type =
  | RFP_PDF [@ocaml.doc ""]
  | INVOICE_PDF [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec einvoice_delivery_attachment_types = einvoice_delivery_attachment_type list
[@@ocaml.doc ""]

type nonrec protocol = CXML [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec purchase_order_data_source_type =
  | PURCHASE_ORDER_NOT_REQUIRED [@ocaml.doc ""]
  | ASSOCIATED_PURCHASE_ORDER_REQUIRED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec purchase_order_data_source = {
  purchase_order_data_source_type : purchase_order_data_source_type option;
      [@ocaml.doc "The type of source for purchase order data."]
  einvoice_delivery_document_type : einvoice_delivery_document_type option;
      [@ocaml.doc "The type of e-invoice document that requires purchase order data."]
}
[@@ocaml.doc "Specifies the source configuration for retrieving purchase order data."]

type nonrec purchase_order_data_sources = purchase_order_data_source list [@@ocaml.doc ""]

type nonrec connection_testing_method =
  | TEST_ENV_REPLAY_TEST [@ocaml.doc ""]
  | PROD_ENV_DOLLAR_TEST [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec einvoice_delivery_preference = {
  einvoice_delivery_activation_date : Smaws_Lib.Smithy_api.Types.timestamp;
      [@ocaml.doc "The date when e-invoice delivery should be activated for this preference."]
  connection_testing_method : connection_testing_method;
      [@ocaml.doc "The method to use for testing the connection to the procurement portal."]
  purchase_order_data_sources : purchase_order_data_sources;
      [@ocaml.doc
        "The sources of purchase order data to use for e-invoice generation and delivery."]
  protocol : protocol; [@ocaml.doc "The communication protocol to use for e-invoice delivery."]
  einvoice_delivery_attachment_types : einvoice_delivery_attachment_types option;
      [@ocaml.doc "The types of attachments to include with the e-invoice delivery."]
  einvoice_delivery_document_types : einvoice_delivery_document_types;
      [@ocaml.doc "The types of e-invoice documents to be delivered."]
}
[@@ocaml.doc
  "Specifies the preferences for e-invoice delivery, including document types, attachment types, \
   and customization settings."]

type nonrec email_string = string [@@ocaml.doc ""]

type nonrec contact = {
  email : email_string option; [@ocaml.doc "The email address of the contact person or role."]
  name : basic_string option; [@ocaml.doc "The name of the contact person or role."]
}
[@@ocaml.doc
  "Represents contact information for a person or role associated with the procurement portal \
   preference."]

type nonrec contacts = contact list [@@ocaml.doc ""]

type nonrec put_procurement_portal_preference_request = {
  client_token : basic_string_without_space option;
      [@ocaml.doc
        "A unique, case-sensitive identifier that you provide to ensure idempotency of the request."]
  contacts : contacts;
      [@ocaml.doc
        "Updated list of contact information for portal administrators and technical contacts."]
  purchase_order_retrieval_enabled : Smaws_Lib.Smithy_api.Types.boolean_;
      [@ocaml.doc
        "Updated flag indicating whether purchase order retrieval is enabled for this procurement \
         portal preference."]
  einvoice_delivery_preference : einvoice_delivery_preference option;
      [@ocaml.doc
        "Updated e-invoice delivery configuration including document types, attachment types, and \
         customization settings for the portal."]
  einvoice_delivery_enabled : Smaws_Lib.Smithy_api.Types.boolean_;
      [@ocaml.doc
        "Updated flag indicating whether e-invoice delivery is enabled for this procurement portal \
         preference."]
  test_env_preference : test_env_preference_input option;
      [@ocaml.doc
        "Updated configuration settings for the test environment of the procurement portal."]
  procurement_portal_instance_endpoint : basic_string_without_space option;
      [@ocaml.doc
        "The updated endpoint URL where e-invoices will be delivered to the procurement portal. \
         Must be a valid HTTPS URL."]
  procurement_portal_shared_secret : sensitive_basic_string_without_space option;
      [@ocaml.doc
        "The updated shared secret or authentication credential for the procurement portal. This \
         value must be encrypted at rest."]
  selector : procurement_portal_preference_selector option; [@ocaml.doc ""]
  procurement_portal_preference_arn : procurement_portal_preference_arn_string;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the procurement portal preference to update."]
}
[@@ocaml.doc ""]

type nonrec invoice_profile = {
  tax_registration_number : sensitive_basic_string_without_space option;
      [@ocaml.doc "Your Tax Registration Number (TRN) information."]
  issuer : basic_string_without_space option;
      [@ocaml.doc "This specifies the issuing entity of the invoice."]
  receiver_email : sensitive_basic_string_without_space option;
      [@ocaml.doc "The email address for the invoice profile receiver."]
  receiver_address : receiver_address option;
      [@ocaml.doc "The address of the receiver that will be printed on the invoice."]
  receiver_name : basic_string_without_space option;
      [@ocaml.doc "The name of the person receiving the invoice profile."]
  account_id : account_id_string option;
      [@ocaml.doc "The account ID the invoice profile is generated for."]
}
[@@ocaml.doc "Contains high-level information about the invoice receiver."]

type nonrec profile_list = invoice_profile list [@@ocaml.doc ""]

type nonrec procurement_portal_name = COUPA [@ocaml.doc ""] | SAP_BUSINESS_NETWORK [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec procurement_portal_preference_summary = {
  last_update_date : Smaws_Lib.Smithy_api.Types.timestamp;
      [@ocaml.doc "The date and time when the procurement portal preference was last updated."]
  create_date : Smaws_Lib.Smithy_api.Types.timestamp;
      [@ocaml.doc "The date and time when the procurement portal preference was created."]
  version : Smaws_Lib.Smithy_api.Types.long;
      [@ocaml.doc
        "The version number of the procurement portal preference configuration in this summary."]
  purchase_order_retrieval_preference_status_reason : basic_string option;
      [@ocaml.doc
        "The reason for the current purchase order retrieval preference status in this summary."]
  purchase_order_retrieval_preference_status : procurement_portal_preference_status option;
      [@ocaml.doc "The current status of the purchase order retrieval preference in this summary."]
  einvoice_delivery_preference_status_reason : basic_string option;
      [@ocaml.doc
        "The reason for the current e-invoice delivery preference status in this summary."]
  einvoice_delivery_preference_status : procurement_portal_preference_status option;
      [@ocaml.doc "The current status of the e-invoice delivery preference in this summary."]
  purchase_order_retrieval_enabled : Smaws_Lib.Smithy_api.Types.boolean_;
      [@ocaml.doc
        "Indicates whether purchase order retrieval is enabled for this procurement portal \
         preference."]
  einvoice_delivery_enabled : Smaws_Lib.Smithy_api.Types.boolean_;
      [@ocaml.doc
        "Indicates whether e-invoice delivery is enabled for this procurement portal preference."]
  selector : procurement_portal_preference_selector option; [@ocaml.doc ""]
  supplier_identifier : basic_string_without_space;
      [@ocaml.doc "The unique identifier for the supplier in the procurement portal."]
  supplier_domain : supplier_domain;
      [@ocaml.doc "The domain identifier for the supplier in the procurement portal."]
  buyer_identifier : basic_string_without_space;
      [@ocaml.doc "The unique identifier for the buyer in the procurement portal."]
  buyer_domain : buyer_domain;
      [@ocaml.doc "The domain identifier for the buyer in the procurement portal."]
  procurement_portal_name : procurement_portal_name;
      [@ocaml.doc "The name of the procurement portal."]
  procurement_portal_preference_arn : procurement_portal_preference_arn_string;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the procurement portal preference."]
  aws_account_id : account_id_string;
      [@ocaml.doc
        "The Amazon Web Services account ID associated with this procurement portal preference \
         summary."]
}
[@@ocaml.doc
  "Provides a summary of a procurement portal preference, including key identifiers and status \
   information."]

type nonrec procurement_portal_preference_summaries = procurement_portal_preference_summary list
[@@ocaml.doc ""]

type nonrec procurement_portal_preference = {
  last_update_date : Smaws_Lib.Smithy_api.Types.timestamp;
      [@ocaml.doc "The date and time when the procurement portal preference was last updated."]
  create_date : Smaws_Lib.Smithy_api.Types.timestamp;
      [@ocaml.doc "The date and time when the procurement portal preference was created."]
  version : Smaws_Lib.Smithy_api.Types.long;
      [@ocaml.doc "The version number of the procurement portal preference configuration."]
  purchase_order_retrieval_preference_status_reason : basic_string option;
      [@ocaml.doc "The reason for the current purchase order retrieval preference status."]
  purchase_order_retrieval_preference_status : procurement_portal_preference_status option;
      [@ocaml.doc "The current status of the purchase order retrieval preference."]
  einvoice_delivery_preference_status_reason : basic_string option;
      [@ocaml.doc "The reason for the current e-invoice delivery preference status."]
  einvoice_delivery_preference_status : procurement_portal_preference_status option;
      [@ocaml.doc "The current status of the e-invoice delivery preference."]
  contacts : contacts option;
      [@ocaml.doc "List of contact information for portal administrators and technical contacts."]
  purchase_order_retrieval_enabled : Smaws_Lib.Smithy_api.Types.boolean_;
      [@ocaml.doc
        "Indicates whether purchase order retrieval is enabled for this procurement portal \
         preference."]
  einvoice_delivery_preference : einvoice_delivery_preference option;
      [@ocaml.doc
        "The configuration settings that specify how e-invoices are delivered to the procurement \
         portal."]
  einvoice_delivery_enabled : Smaws_Lib.Smithy_api.Types.boolean_;
      [@ocaml.doc
        "Indicates whether e-invoice delivery is enabled for this procurement portal preference."]
  test_env_preference : test_env_preference option;
      [@ocaml.doc "Configuration on settings for the test environment of the procurement portal."]
  purchase_order_retrieval_endpoint : basic_string_without_space option;
      [@ocaml.doc
        "The endpoint URL used for retrieving purchase orders from the procurement portal."]
  procurement_portal_instance_endpoint : basic_string_without_space option;
      [@ocaml.doc "The endpoint URL where e-invoices are delivered to the procurement portal."]
  procurement_portal_shared_secret : basic_string_without_space option;
      [@ocaml.doc
        "The shared secret or authentication credential used for secure communication with the \
         procurement portal."]
  selector : procurement_portal_preference_selector option; [@ocaml.doc ""]
  supplier_identifier : basic_string_without_space;
      [@ocaml.doc "The unique identifier for the supplier in the procurement portal."]
  supplier_domain : supplier_domain;
      [@ocaml.doc "The domain identifier for the supplier in the procurement portal."]
  buyer_identifier : basic_string_without_space;
      [@ocaml.doc "The unique identifier for the buyer in the procurement portal."]
  buyer_domain : buyer_domain;
      [@ocaml.doc "The domain identifier for the buyer in the procurement portal."]
  procurement_portal_name : procurement_portal_name;
      [@ocaml.doc "The name of the procurement portal."]
  procurement_portal_preference_arn : procurement_portal_preference_arn_string;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the procurement portal preference."]
  aws_account_id : account_id_string;
      [@ocaml.doc
        "The Amazon Web Services account ID associated with this procurement portal preference."]
}
[@@ocaml.doc
  "Represents the full configuration of a procurement portal preference, including settings for \
   e-invoice delivery and purchase order retrieval."]

type nonrec next_token_string = string [@@ocaml.doc ""]

type nonrec month = int [@@ocaml.doc ""]

type nonrec max_results_integer = int [@@ocaml.doc ""]

type nonrec max_results = int [@@ocaml.doc ""]

type nonrec list_tags_for_resource_response = {
  resource_tags : resource_tag_list option; [@ocaml.doc "Adds a tag to a resource."]
}
[@@ocaml.doc ""]

type nonrec list_tags_for_resource_request = {
  resource_arn : tagris_arn; [@ocaml.doc "The Amazon Resource Name (ARN) of tags to list."]
}
[@@ocaml.doc ""]

type nonrec list_procurement_portal_preferences_response = {
  next_token : basic_string_without_space option;
      [@ocaml.doc
        "The token to use to retrieve the next set of results, or null if there are no more \
         results."]
  procurement_portal_preferences : procurement_portal_preference_summaries option;
      [@ocaml.doc
        "The list of procurement portal preferences associated with the Amazon Web Services \
         account."]
}
[@@ocaml.doc ""]

type nonrec list_procurement_portal_preferences_request = {
  max_results : max_results option;
      [@ocaml.doc
        "The maximum number of results to return in a single call. To retrieve the remaining \
         results, make another call with the returned NextToken value."]
  next_token : basic_string_without_space option;
      [@ocaml.doc
        "The token for the next set of results. (You received this token from a previous call.)"]
}
[@@ocaml.doc ""]

type nonrec invoice_unit_name = string [@@ocaml.doc ""]

type nonrec last_modified_timestamp = Smaws_Lib.CoreTypes.Timestamp.t [@@ocaml.doc ""]

type nonrec invoice_unit = {
  last_modified : last_modified_timestamp option;
      [@ocaml.doc
        "The last time the invoice unit was updated. This is important to determine the version of \
         invoice unit configuration used to create the invoices. Any invoice created after this \
         modified time will use this invoice unit configuration."]
  rule : invoice_unit_rule option;
      [@ocaml.doc "An {!type-invoice_unit_rule} object used the categorize invoice units."]
  tax_inheritance_disabled : tax_inheritance_disabled_flag option;
      [@ocaml.doc
        "Whether the invoice unit based tax inheritance is/ should be enabled or disabled."]
  description : description_string option;
      [@ocaml.doc
        "The assigned description for an invoice unit. This information can't be modified or \
         deleted."]
  name : invoice_unit_name option;
      [@ocaml.doc "A unique name that is distinctive within your Amazon Web Services."]
  invoice_receiver : account_id_string option;
      [@ocaml.doc "The account that receives invoices related to the invoice unit."]
  invoice_unit_arn : invoice_unit_arn_string option;
      [@ocaml.doc "ARN to identify an invoice unit. This information can't be modified or deleted."]
}
[@@ocaml.doc
  "An invoice unit is a set of mutually exclusive accounts that correspond to your business \
   entity. Invoice units allow you separate Amazon Web Services account costs and configures your \
   invoice for each business entity going forward."]

type nonrec invoice_units = invoice_unit list [@@ocaml.doc ""]

type nonrec list_invoice_units_response = {
  next_token : next_token_string option;
      [@ocaml.doc "The next token used to indicate where the returned list should start from."]
  invoice_units : invoice_units option;
      [@ocaml.doc
        "An invoice unit is a set of mutually exclusive accounts that correspond to your business \
         entity."]
}
[@@ocaml.doc ""]

type nonrec invoice_unit_names = invoice_unit_name list [@@ocaml.doc ""]

type nonrec account_id_list = account_id_string list [@@ocaml.doc ""]

type nonrec filters = {
  bill_source_accounts : account_id_list option;
      [@ocaml.doc
        "A list of Amazon Web Services account IDs used to filter invoice units. These are payer \
         accounts from other Organizations that have delegated their billing responsibility to the \
         receiver account through the billing transfer feature."]
  accounts : account_id_list option;
      [@ocaml.doc
        "You can specify a list of Amazon Web Services account IDs inside filters to return \
         invoice units that match only the specified accounts. If multiple accounts are provided, \
         the result is an [OR] condition (match any) of the specified accounts. The specified \
         account IDs are matched with either the receiver or the linked accounts in the rules."]
  invoice_receivers : account_id_list option;
      [@ocaml.doc
        "You can specify a list of Amazon Web Services account IDs inside filters to return \
         invoice units that match only the specified accounts. If multiple accounts are provided, \
         the result is an [OR] condition (match any) of the specified accounts. This filter only \
         matches the specified accounts on the invoice receivers of the invoice units."]
  names : invoice_unit_names option;
      [@ocaml.doc
        "An optional input to the list API. You can specify a list of invoice unit names inside \
         filters to return invoice units that match only the specified invoice unit names. If \
         multiple names are provided, the result is an [OR] condition (match any) of the specified \
         invoice unit names."]
}
[@@ocaml.doc
  "An optional input to the list API. If multiple filters are specified, the returned list will be \
   a configuration that match all of the provided filters. Supported filter types are \
   {!type-filters.invoice_receivers}, {!type-filters.names}, and {!type-filters.accounts}."]

type nonrec as_of_timestamp = Smaws_Lib.CoreTypes.Timestamp.t [@@ocaml.doc ""]

type nonrec list_invoice_units_request = {
  as_of : as_of_timestamp option;
      [@ocaml.doc
        "The state of an invoice unit at a specified time. You can see legacy invoice units that \
         are currently deleted if the {!type-list_invoice_units_request.as_of} time is set to \
         before it was deleted. If an {!type-list_invoice_units_request.as_of} is not provided, \
         the default value is the current time."]
  max_results : max_results_integer option;
      [@ocaml.doc "The maximum number of invoice units that can be returned."]
  next_token : next_token_string option;
      [@ocaml.doc "The next token used to indicate where the returned list should start from."]
  filters : filters option;
      [@ocaml.doc
        "An optional input to the list API. If multiple filters are specified, the returned list \
         will be a configuration that match all of the provided filters. Supported filter types \
         are [InvoiceReceivers], [Names], and [Accounts]."]
}
[@@ocaml.doc ""]

type nonrec bill_source_account_list = account_id_string list [@@ocaml.doc ""]

type nonrec billing_entity = AWS_MARKETPLACE [@ocaml.doc ""] | AWS [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec entity = {
  billing_entity : billing_entity option;
      [@ocaml.doc
        "Helps you identify whether your invoices are for Amazon Web Services Marketplace or for \
         purchases of other Amazon Web Services services."]
  invoicing_entity : basic_string option;
      [@ocaml.doc "The name of the entity that issues the Amazon Web Services invoice."]
}
[@@ocaml.doc "The organization name providing Amazon Web Services services."]

type nonrec billing_period = {
  year : year; [@ocaml.doc "The billing period year."]
  month : month; [@ocaml.doc "The billing period month."]
}
[@@ocaml.doc "The billing period for which you want to retrieve invoice-related documents."]

type nonrec invoice_frequency = RECURRING [@ocaml.doc ""] | ONE_TIME [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec bill_type =
  | REFUND [@ocaml.doc ""]
  | PURCHASE [@ocaml.doc ""]
  | ANNIVERSARY [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec invoice_type =
  | PAYMENT_RECEIPT [@ocaml.doc ""]
  | CREDIT_MEMO [@ocaml.doc ""]
  | INVOICE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec einvoice_delivery_status = NOT_DELIVERED [@ocaml.doc ""] | DELIVERED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec currency_code = string [@@ocaml.doc ""]

type nonrec discounts_breakdown_amount = {
  rate : basic_string option; [@ocaml.doc "The details for the discount rate.."]
  amount : basic_string option; [@ocaml.doc "The discounted amount."]
  description : basic_string option; [@ocaml.doc "The list of discounts information."]
}
[@@ocaml.doc "The discounted amount."]

type nonrec discounts_breakdown_amount_list = discounts_breakdown_amount list [@@ocaml.doc ""]

type nonrec discounts_breakdown = {
  total_amount : basic_string option; [@ocaml.doc "The discount's total amount."]
  breakdown : discounts_breakdown_amount_list option;
      [@ocaml.doc "The list of discounts information."]
}
[@@ocaml.doc "The discounts details."]

type nonrec fees_breakdown_amount = {
  rate : basic_string option; [@ocaml.doc "Details about the rate amount."]
  amount : basic_string option; [@ocaml.doc "The fee amount."]
  description : basic_string option; [@ocaml.doc "The list of fees information."]
}
[@@ocaml.doc "The fee amount."]

type nonrec fees_breakdown_amount_list = fees_breakdown_amount list [@@ocaml.doc ""]

type nonrec fees_breakdown = {
  total_amount : basic_string option; [@ocaml.doc "The total amount of fees."]
  breakdown : fees_breakdown_amount_list option; [@ocaml.doc "The list of fees information."]
}
[@@ocaml.doc "The details of fees."]

type nonrec amount_breakdown = {
  fees : fees_breakdown option; [@ocaml.doc "The fee amount."]
  taxes : taxes_breakdown option; [@ocaml.doc "The tax amount."]
  discounts : discounts_breakdown option; [@ocaml.doc "The discounted amount."]
  sub_total_amount : basic_string option; [@ocaml.doc "The total of a set of the breakdown."]
}
[@@ocaml.doc "Details about how the total amount was calculated and categorized."]

type nonrec currency_exchange_details = {
  rate : basic_string option; [@ocaml.doc "The currency exchange rate."]
  target_currency_code : basic_string option; [@ocaml.doc "The exchange target currency."]
  source_currency_code : basic_string option; [@ocaml.doc "The exchange source currency."]
}
[@@ocaml.doc "The details of currency exchange."]

type nonrec invoice_currency_amount = {
  currency_exchange_details : currency_exchange_details option;
      [@ocaml.doc "The details of currency exchange."]
  amount_breakdown : amount_breakdown option;
      [@ocaml.doc "Details about the invoice currency amount."]
  currency_code : currency_code option;
      [@ocaml.doc "The currency dominion of the invoice document."]
  total_amount_before_tax : basic_string option;
      [@ocaml.doc "Details about the invoice total amount before tax."]
  total_amount : basic_string option; [@ocaml.doc "The invoice currency amount."]
}
[@@ocaml.doc "The amount charged after taxes, in the preferred currency."]

type nonrec invoice_summary = {
  payment_currency_amount : invoice_currency_amount option;
      [@ocaml.doc "The summary with the customer configured currency."]
  tax_currency_amount : invoice_currency_amount option;
      [@ocaml.doc "The summary with the tax currency."]
  base_currency_amount : invoice_currency_amount option;
      [@ocaml.doc "The summary with the product and service currency."]
  tax_authority_status : tax_authority_status option;
      [@ocaml.doc
        "The current status of an invoice as reported to the tax authority. This captures \
         scenarios where an invoice may be cancelled after issuance."]
  einvoice_delivery_status : einvoice_delivery_status option;
      [@ocaml.doc "The e-invoice delivery status."]
  purchase_order_number : basic_string option;
      [@ocaml.doc "The purchase order number associated to the invoice."]
  original_invoice_id : basic_string option; [@ocaml.doc "The initial or original invoice ID."]
  commercial_invoice_id : basic_string option;
      [@ocaml.doc
        "The commercial invoice ID. This is only applicable for tax invoices and identifies the \
         associated commercial invoice."]
  invoice_type : invoice_type option; [@ocaml.doc "The type of invoice."]
  bill_type : bill_type option; [@ocaml.doc "The type of the bill."]
  invoice_frequency : invoice_frequency option; [@ocaml.doc "The frequency of the invoice."]
  billing_period : billing_period option;
      [@ocaml.doc "The billing period of the invoice-related document."]
  entity : entity option;
      [@ocaml.doc "The organization name providing Amazon Web Services services."]
  receiver_role : receiver_role option; [@ocaml.doc "The role of the invoice receiver."]
  bill_source_accounts_total_count : Smaws_Lib.Smithy_api.Types.integer option;
      [@ocaml.doc "The total number of accounts that are the bill source of the invoice."]
  bill_source_accounts : bill_source_account_list option;
      [@ocaml.doc
        "The list of Amazon Web Services account IDs that are the bill source of the invoice. \
         Currently, only a single bill source account is returned."]
  due_date : Smaws_Lib.Smithy_api.Types.timestamp option; [@ocaml.doc "The invoice due date."]
  issued_date : Smaws_Lib.Smithy_api.Types.timestamp option;
      [@ocaml.doc "The issued date of the invoice."]
  invoice_id : basic_string option; [@ocaml.doc "The invoice ID."]
  account_id : account_id_string option; [@ocaml.doc "The Amazon Web Services account ID."]
}
[@@ocaml.doc "The invoice that the API retrieved."]

type nonrec invoice_summaries = invoice_summary list [@@ocaml.doc ""]

type nonrec list_invoice_summaries_response = {
  next_token : next_token_string option;
      [@ocaml.doc
        "The token to use to retrieve the next set of results, or null if there are no more \
         results."]
  invoice_summaries : invoice_summaries;
      [@ocaml.doc "List of key (summary level) invoice details without line item details."]
}
[@@ocaml.doc ""]

type nonrec list_invoice_summaries_resource_type =
  | INVOICE_ID [@ocaml.doc ""]
  | ACCOUNT_ID [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec invoice_summaries_selector = {
  value : string_without_new_line; [@ocaml.doc "The value of the query identifier."]
  resource_type : list_invoice_summaries_resource_type;
      [@ocaml.doc "The query identifier type ([INVOICE_ID] or [ACCOUNT_ID])."]
}
[@@ocaml.doc "Specifies the invoice summary."]

type nonrec date_interval = {
  end_date : Smaws_Lib.Smithy_api.Types.timestamp;
      [@ocaml.doc
        "The end of the time period that you want invoice-related documents for. The end date is \
         exclusive. For example, if [end] is [2019-01-10], Amazon Web Services retrieves \
         invoice-related documents from the start date up to, but not including, [2018-01-10]."]
  start_date : Smaws_Lib.Smithy_api.Types.timestamp;
      [@ocaml.doc
        "The beginning of the time period that you want invoice-related documents for. The start \
         date is inclusive. For example, if [start] is [2019-01-01], AWS retrieves invoices \
         starting at [2019-01-01] up to the end date."]
}
[@@ocaml.doc "The time period that you want invoice-related documents for."]

type nonrec invoice_summaries_filter = {
  receiver_role : receiver_role option;
      [@ocaml.doc
        "The role of the invoice receiver to filter by.\n\n\
        \  When {!type-invoice_summaries_filter.receiver_role} is specified:\n\n\
        \ \n\
         {ul {- Data is available starting [2025-06-01]. Queries for periods before [2025-06-01] \
         return a validation error.} {- {!type-invoice_summaries_filter.time_interval} supports a \
         time interval of up to 5 years. Without {!type-invoice_summaries_filter.receiver_role}, \
         {!type-invoice_summaries_filter.time_interval} is limited to one month.}}"]
  invoicing_entity : basic_string option;
      [@ocaml.doc "The name of the entity that issues the Amazon Web Services invoice."]
  billing_period : billing_period option;
      [@ocaml.doc "The billing period associated with the invoice documents."]
  time_interval : date_interval option; [@ocaml.doc "The date range for invoice summary retrieval."]
}
[@@ocaml.doc "Filters for your invoice summaries."]

type nonrec invoice_summaries_max_results = int [@@ocaml.doc ""]

type nonrec list_invoice_summaries_request = {
  max_results : invoice_summaries_max_results option;
      [@ocaml.doc "The maximum number of invoice summaries a paginated response can contain."]
  next_token : next_token_string option;
      [@ocaml.doc
        "The token for the next set of results. (You received this token from a previous call.)"]
  filter : invoice_summaries_filter option;
      [@ocaml.doc "Filters you can use to customize your invoice summary."]
  selector : invoice_summaries_selector;
      [@ocaml.doc
        "The option to retrieve details for a specific invoice by providing its unique ID. \
         Alternatively, access information for all invoices linked to the account by providing an \
         account ID."]
}
[@@ocaml.doc ""]

type nonrec get_procurement_portal_preference_response = {
  procurement_portal_preference : procurement_portal_preference;
      [@ocaml.doc "The detailed configuration of the requested procurement portal preference."]
}
[@@ocaml.doc ""]

type nonrec get_procurement_portal_preference_request = {
  procurement_portal_preference_arn : procurement_portal_preference_arn_string;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the procurement portal preference to retrieve."]
}
[@@ocaml.doc ""]

type nonrec get_invoice_unit_response = {
  last_modified : last_modified_timestamp option;
      [@ocaml.doc "The most recent date the invoice unit response was updated."]
  rule : invoice_unit_rule option; [@ocaml.doc ""]
  tax_inheritance_disabled : tax_inheritance_disabled_flag option;
      [@ocaml.doc
        "Whether the invoice unit based tax inheritance is/ should be enabled or disabled."]
  description : description_string option;
      [@ocaml.doc "The assigned description for an invoice unit."]
  name : invoice_unit_name option;
      [@ocaml.doc "The unique name of the invoice unit that is shown on the generated invoice."]
  invoice_receiver : account_id_string option;
      [@ocaml.doc
        "The Amazon Web Services account ID chosen to be the receiver of an invoice unit. All \
         invoices generated for that invoice unit will be sent to this account ID."]
  invoice_unit_arn : invoice_unit_arn_string option;
      [@ocaml.doc
        "The ARN to identify an invoice unit. This information can't be modified or deleted."]
}
[@@ocaml.doc ""]

type nonrec get_invoice_unit_request = {
  as_of : as_of_timestamp option;
      [@ocaml.doc
        "The state of an invoice unit at a specified time. You can see legacy invoice units that \
         are currently deleted if the {!type-get_invoice_unit_request.as_of} time is set to before \
         it was deleted. If an {!type-get_invoice_unit_request.as_of} is not provided, the default \
         value is the current time."]
  invoice_unit_arn : invoice_unit_arn_string;
      [@ocaml.doc
        "The ARN to identify an invoice unit. This information can't be modified or deleted."]
}
[@@ocaml.doc ""]

type nonrec invoice_pd_f = {
  supplemental_documents : supplemental_documents option;
      [@ocaml.doc "List of supplemental documents associated with the invoice."]
  document_url_expiration_date : Smaws_Lib.Smithy_api.Types.timestamp option;
      [@ocaml.doc "The pre-signed URL expiration date of the invoice document."]
  document_url : string_without_new_line option;
      [@ocaml.doc "The pre-signed URL to download the invoice document."]
  invoice_id : string_without_new_line option; [@ocaml.doc "Your unique invoice ID."]
}
[@@ocaml.doc "Invoice document data."]

type nonrec get_invoice_pdf_response = {
  invoice_pd_f : invoice_pd_f option;
      [@ocaml.doc "The invoice document and supplemental documents associated with the invoice."]
}
[@@ocaml.doc ""]

type nonrec get_invoice_pdf_request = {
  invoice_id : string_without_new_line; [@ocaml.doc "Your unique invoice ID."]
}
[@@ocaml.doc ""]

type nonrec delete_procurement_portal_preference_response = {
  procurement_portal_preference_arn : procurement_portal_preference_arn_string;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the deleted procurement portal preference."]
}
[@@ocaml.doc ""]

type nonrec delete_procurement_portal_preference_request = {
  client_token : basic_string_without_space option;
      [@ocaml.doc
        "A unique, case-sensitive identifier that you provide to ensure idempotency of the request."]
  procurement_portal_preference_arn : procurement_portal_preference_arn_string;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the procurement portal preference to delete."]
}
[@@ocaml.doc ""]

type nonrec delete_invoice_unit_response = {
  invoice_unit_arn : invoice_unit_arn_string option;
      [@ocaml.doc
        "The ARN to identify an invoice unit. This information can't be modified or deleted."]
}
[@@ocaml.doc ""]

type nonrec delete_invoice_unit_request = {
  client_token : basic_string_without_space option;
      [@ocaml.doc
        "A unique, case-sensitive identifier that you provide to ensure idempotency of the request."]
  invoice_unit_arn : invoice_unit_arn_string;
      [@ocaml.doc
        "The ARN to identify an invoice unit. This information can't be modified or deleted."]
}
[@@ocaml.doc ""]

type nonrec create_procurement_portal_preference_response = {
  procurement_portal_preference_arn : procurement_portal_preference_arn_string;
      [@ocaml.doc "The Amazon Resource Name (ARN) of the created procurement portal preference."]
}
[@@ocaml.doc ""]

type nonrec create_procurement_portal_preference_request = {
  client_token : basic_string_without_space option;
      [@ocaml.doc
        "A unique, case-sensitive identifier that you provide to ensure idempotency of the request."]
  resource_tags : resource_tag_list option;
      [@ocaml.doc
        "The tags to apply to this procurement portal preference resource. Each tag consists of a \
         key and an optional value."]
  contacts : contacts;
      [@ocaml.doc
        "List of contact information for portal administrators and technical contacts responsible \
         for the e-invoice integration."]
  purchase_order_retrieval_enabled : Smaws_Lib.Smithy_api.Types.boolean_;
      [@ocaml.doc
        "Indicates whether purchase order retrieval is enabled for this procurement portal \
         preference. Set to true to enable PO retrieval, false to disable."]
  einvoice_delivery_preference : einvoice_delivery_preference option;
      [@ocaml.doc
        "Specifies the e-invoice delivery configuration including document types, attachment \
         types, and customization settings for the portal."]
  einvoice_delivery_enabled : Smaws_Lib.Smithy_api.Types.boolean_;
      [@ocaml.doc
        "Indicates whether e-invoice delivery is enabled for this procurement portal preference. \
         Set to true to enable e-invoice delivery, false to disable."]
  test_env_preference : test_env_preference_input option;
      [@ocaml.doc
        "Configuration settings for the test environment of the procurement portal. Includes test \
         credentials and endpoints that are used for validation before production deployment."]
  procurement_portal_instance_endpoint : basic_string_without_space option;
      [@ocaml.doc
        "The endpoint URL where e-invoices will be delivered to the procurement portal. Must be a \
         valid HTTPS URL."]
  procurement_portal_shared_secret : sensitive_basic_string_without_space option;
      [@ocaml.doc
        "The shared secret or authentication credential used to establish secure communication \
         with the procurement portal. This value must be encrypted at rest."]
  selector : procurement_portal_preference_selector option; [@ocaml.doc ""]
  supplier_identifier : basic_string_without_space;
      [@ocaml.doc "The unique identifier for the supplier in the procurement portal."]
  supplier_domain : supplier_domain;
      [@ocaml.doc "The domain identifier for the supplier in the procurement portal."]
  buyer_identifier : basic_string_without_space;
      [@ocaml.doc "The unique identifier for the buyer in the procurement portal."]
  buyer_domain : buyer_domain;
      [@ocaml.doc "The domain identifier for the buyer in the procurement portal."]
  procurement_portal_name : procurement_portal_name;
      [@ocaml.doc "The name of the procurement portal."]
}
[@@ocaml.doc ""]

type nonrec create_invoice_unit_response = {
  invoice_unit_arn : invoice_unit_arn_string option;
      [@ocaml.doc
        "The ARN to identify an invoice unit. This information can't be modified or deleted."]
}
[@@ocaml.doc ""]

type nonrec create_invoice_unit_request = {
  client_token : basic_string_without_space option;
      [@ocaml.doc
        "A unique, case-sensitive identifier that you provide to ensure idempotency of the request."]
  resource_tags : resource_tag_list option;
      [@ocaml.doc "The tag structure that contains a tag key and value."]
  rule : invoice_unit_rule;
      [@ocaml.doc "The {!type-invoice_unit_rule} object used to create invoice units."]
  tax_inheritance_disabled : tax_inheritance_disabled_flag option;
      [@ocaml.doc
        "Whether the invoice unit based tax inheritance is/ should be enabled or disabled."]
  description : description_string option;
      [@ocaml.doc "The invoice unit's description. This can be changed at a later time."]
  invoice_receiver : account_id_string;
      [@ocaml.doc
        "The Amazon Web Services account ID chosen to be the receiver of an invoice unit. All \
         invoices generated for that invoice unit will be sent to this account ID."]
  name : invoice_unit_name;
      [@ocaml.doc
        "The unique name of the invoice unit that is shown on the generated invoice. This can't be \
         changed once it is set. To change this name, you must delete the invoice unit recreate."]
}
[@@ocaml.doc ""]

type nonrec batch_get_invoice_profile_response = {
  profiles : profile_list option;
      [@ocaml.doc "A list of invoice profiles corresponding to the requested accounts."]
}
[@@ocaml.doc ""]

type nonrec batch_get_invoice_profile_request = {
  account_ids : account_id_list;
      [@ocaml.doc "Retrieves the corresponding invoice profile data for these account IDs."]
}
[@@ocaml.doc ""]
