type nonrec error_message = string [@@ocaml.doc ""]

type nonrec match_field_type =
  | ALL_QUERY_ARGS [@ocaml.doc ""]
  | SINGLE_QUERY_ARG [@ocaml.doc ""]
  | BODY [@ocaml.doc ""]
  | METHOD [@ocaml.doc ""]
  | HEADER [@ocaml.doc ""]
  | QUERY_STRING [@ocaml.doc ""]
  | URI [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec match_field_data = string [@@ocaml.doc ""]

type nonrec field_to_match = {
  data : match_field_data option;
      [@ocaml.doc
        "When the value of {!type-field_to_match.type_} is [HEADER], enter the name of the header \
         that you want AWS WAF to search, for example, [User-Agent] or [Referer]. The name of the \
         header is not case sensitive.\n\n\
        \ When the value of {!type-field_to_match.type_} is [SINGLE_QUERY_ARG], enter the name of \
         the parameter that you want AWS WAF to search, for example, [UserName] or [SalesRegion]. \
         The parameter name is not case sensitive.\n\n\
        \ If the value of {!type-field_to_match.type_} is any other value, omit \
         {!type-field_to_match.data}."]
  type_ : match_field_type;
      [@ocaml.doc
        "The part of the web request that you want AWS WAF to search for a specified string. Parts \
         of a request that you can search include the following:\n\n\
        \ \n\
         {ul {- [HEADER]: A specified request header, for example, the value of the [User-Agent] \
         or [Referer] header. If you choose [HEADER] for the type, specify the name of the header \
         in {!type-field_to_match.data}.} {- [METHOD]: The HTTP method, which indicated the type \
         of operation that the request is asking the origin to perform. Amazon CloudFront supports \
         the following methods: [DELETE], [GET], [HEAD], [OPTIONS], [PATCH], [POST], and [PUT].} \
         {- [QUERY_STRING]: A query string, which is the part of a URL that appears after a [?] \
         character, if any.} {- [URI]: The part of a web request that identifies a resource, for \
         example, [/images/daily-ad.jpg].} {- [BODY]: The part of a request that contains any \
         additional data that you want to send to your web server as the HTTP request body, such \
         as data from a form. The request body immediately follows the request headers. Note that \
         only the first [8192] bytes of the request body are forwarded to AWS WAF for inspection. \
         To allow or block requests based on the length of the body, you can create a size \
         constraint set. For more information, see [CreateSizeConstraintSet].} {- \
         [SINGLE_QUERY_ARG]: The parameter in the query string that you will inspect, such as {i \
         UserName} or {i SalesRegion}. The maximum length for [SINGLE_QUERY_ARG] is 30 \
         characters.} {- [ALL_QUERY_ARGS]: Similar to [SINGLE_QUERY_ARG], but rather than \
         inspecting a single parameter, AWS WAF will inspect all parameters within the query for \
         the value or regex pattern that you specify in [TargetString].}}"]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Specifies where in a web request to look for [TargetString]."]

type nonrec text_transformation =
  | URL_DECODE [@ocaml.doc ""]
  | CMD_LINE [@ocaml.doc ""]
  | LOWERCASE [@ocaml.doc ""]
  | HTML_ENTITY_DECODE [@ocaml.doc ""]
  | COMPRESS_WHITE_SPACE [@ocaml.doc ""]
  | NONE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec xss_match_tuple = {
  text_transformation : text_transformation;
      [@ocaml.doc
        "Text transformations eliminate some of the unusual formatting that attackers use in web \
         requests in an effort to bypass AWS WAF. If you specify a transformation, AWS WAF \
         performs the transformation on {!type-xss_match_tuple.field_to_match} before inspecting \
         it for a match.\n\n\
        \ You can only specify a single type of TextTransformation.\n\n\
        \  {b CMD_LINE} \n\n\
        \ When you're concerned that attackers are injecting an operating system command line \
         command and using unusual formatting to disguise some or all of the command, use this \
         option to perform the following transformations:\n\n\
        \ \n\
         {ul {- Delete the following characters: \\ \" ' ^} {- Delete spaces before the following \
         characters: / (} {- Replace the following characters with a space: , ;} {- Replace \
         multiple spaces with one space} {- Convert uppercase letters (A-Z) to lowercase (a-z)}}\n\
        \  {b COMPRESS_WHITE_SPACE} \n\n\
        \ Use this option to replace the following characters with a space character (decimal 32):\n\n\
        \ \n\
         {ul {- \\f, formfeed, decimal 12} {- \\t, tab, decimal 9} {- \\n, newline, decimal 10} {- \
         \\r, carriage return, decimal 13} {- \\v, vertical tab, decimal 11} {- non-breaking \
         space, decimal 160}}\n\
        \  [COMPRESS_WHITE_SPACE] also replaces multiple spaces with one space.\n\n\
        \  {b HTML_ENTITY_DECODE} \n\n\
        \ Use this option to replace HTML-encoded characters with unencoded characters. \
         [HTML_ENTITY_DECODE] performs the following operations:\n\n\
        \ \n\
         {ul {- Replaces [(ampersand)quot;] with [\"]} {- Replaces [(ampersand)nbsp;] with a \
         non-breaking space, decimal 160} {- Replaces [(ampersand)lt;] with a \"less than\" \
         symbol} {- Replaces [(ampersand)gt;] with [>]} {- Replaces characters that are \
         represented in hexadecimal format, [(ampersand)#xhhhh;], with the corresponding \
         characters} {- Replaces characters that are represented in decimal format, \
         [(ampersand)#nnnn;], with the corresponding characters}}\n\
        \  {b LOWERCASE} \n\n\
        \ Use this option to convert uppercase letters (A-Z) to lowercase (a-z).\n\n\
        \  {b URL_DECODE} \n\n\
        \ Use this option to decode a URL-encoded value.\n\n\
        \  {b NONE} \n\n\
        \ Specify [NONE] if you don't want to perform any text transformations."]
  field_to_match : field_to_match;
      [@ocaml.doc "Specifies where in a web request to look for cross-site scripting attacks."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Specifies the part of a web request that you want AWS WAF to inspect for cross-site scripting \
   attacks and, if you want AWS WAF to inspect a header, the name of the header."]

type nonrec xss_match_tuples = xss_match_tuple list [@@ocaml.doc ""]

type nonrec change_action = DELETE [@ocaml.doc ""] | INSERT [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec xss_match_set_update = {
  xss_match_tuple : xss_match_tuple;
      [@ocaml.doc
        "Specifies the part of a web request that you want AWS WAF to inspect for cross-site \
         scripting attacks and, if you want AWS WAF to inspect a header, the name of the header."]
  action : change_action;
      [@ocaml.doc
        "Specify [INSERT] to add an {!type-xss_match_set_update} to an {!type-xss_match_set}. Use \
         [DELETE] to remove an {!type-xss_match_set_update} from an {!type-xss_match_set}."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Specifies the part of a web request that you want to inspect for cross-site scripting attacks \
   and indicates whether you want to add the specification to an {!type-xss_match_set} or delete \
   it from an {!type-xss_match_set}."]

type nonrec xss_match_set_updates = xss_match_set_update list [@@ocaml.doc ""]

type nonrec resource_id = string [@@ocaml.doc ""]

type nonrec resource_name = string [@@ocaml.doc ""]

type nonrec xss_match_set_summary = {
  name : resource_name;
      [@ocaml.doc "The name of the {!type-xss_match_set}, if any, specified by [Id]."]
  xss_match_set_id : resource_id;
      [@ocaml.doc
        "A unique identifier for an {!type-xss_match_set}. You use \
         {!type-xss_match_set_summary.xss_match_set_id} to get information about a \
         {!type-xss_match_set} (see [GetXssMatchSet]), update an {!type-xss_match_set} (see \
         [UpdateXssMatchSet]), insert an {!type-xss_match_set} into a {!type-rule} or delete one \
         from a {!type-rule} (see [UpdateRule]), and delete an {!type-xss_match_set} from AWS WAF \
         (see [DeleteXssMatchSet]).\n\n\
        \  {!type-xss_match_set_summary.xss_match_set_id} is returned by [CreateXssMatchSet] and \
         by [ListXssMatchSets]."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  The [Id] and {!type-xss_match_set_summary.name} of an {!type-xss_match_set}."]

type nonrec xss_match_set_summaries = xss_match_set_summary list [@@ocaml.doc ""]

type nonrec xss_match_set = {
  xss_match_tuples : xss_match_tuples;
      [@ocaml.doc
        "Specifies the parts of web requests that you want to inspect for cross-site scripting \
         attacks."]
  name : resource_name option; [@ocaml.doc "The name, if any, of the {!type-xss_match_set}."]
  xss_match_set_id : resource_id;
      [@ocaml.doc
        "A unique identifier for an {!type-xss_match_set}. You use \
         {!type-xss_match_set.xss_match_set_id} to get information about an {!type-xss_match_set} \
         (see [GetXssMatchSet]), update an {!type-xss_match_set} (see [UpdateXssMatchSet]), insert \
         an {!type-xss_match_set} into a {!type-rule} or delete one from a {!type-rule} (see \
         [UpdateRule]), and delete an {!type-xss_match_set} from AWS WAF (see \
         [DeleteXssMatchSet]).\n\n\
        \  {!type-xss_match_set.xss_match_set_id} is returned by [CreateXssMatchSet] and by \
         [ListXssMatchSets]."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  A complex type that contains {!type-xss_match_tuple} objects, which specify the parts of web \
   requests that you want AWS WAF to inspect for cross-site scripting attacks and, if you want AWS \
   WAF to inspect a header, the name of the header. If a {!type-xss_match_set} contains more than \
   one {!type-xss_match_tuple} object, a request needs to include cross-site scripting attacks in \
   only one of the specified parts of the request to be considered a match."]

type nonrec rule_priority = int [@@ocaml.doc ""]

type nonrec waf_action_type =
  | COUNT [@ocaml.doc ""]
  | ALLOW [@ocaml.doc ""]
  | BLOCK [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec waf_action = {
  type_ : waf_action_type;
      [@ocaml.doc
        "Specifies how you want AWS WAF to respond to requests that match the settings in a \
         {!type-rule}. Valid settings include the following:\n\n\
        \ \n\
         {ul {- [ALLOW]: AWS WAF allows requests} {- [BLOCK]: AWS WAF blocks requests} {- [COUNT]: \
         AWS WAF increments a counter of the requests that match all of the conditions in the \
         rule. AWS WAF then continues to inspect the web request based on the remaining rules in \
         the web ACL. You can't specify [COUNT] for the default action for a {!type-web_ac_l}.}}"]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  For the action that is associated with a rule in a {!type-web_ac_l}, specifies the action \
   that you want AWS WAF to perform when a web request matches all of the conditions in a rule. \
   For the default action in a {!type-web_ac_l}, specifies the action that you want AWS WAF to \
   take when a web request doesn't match all of the conditions in any of the rules in a \
   {!type-web_ac_l}."]

type nonrec waf_override_action_type = COUNT [@ocaml.doc ""] | NONE [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec waf_override_action = {
  type_ : waf_override_action_type;
      [@ocaml.doc
        "[COUNT] overrides the action specified by the individual rule within a {!type-rule_group} \
         . If set to [NONE], the rule's action will take place."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  The action to take if any rule within the {!type-rule_group} matches a request."]

type nonrec waf_rule_type =
  | GROUP [@ocaml.doc ""]
  | RATE_BASED [@ocaml.doc ""]
  | REGULAR [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec excluded_rule = {
  rule_id : resource_id;
      [@ocaml.doc "The unique identifier for the rule to exclude from the rule group."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  The rule to exclude from a rule group. This is applicable only when the \
   {!type-activated_rule} refers to a {!type-rule_group}. The rule must belong to the \
   {!type-rule_group} that is specified by the {!type-activated_rule}."]

type nonrec excluded_rules = excluded_rule list [@@ocaml.doc ""]

type nonrec activated_rule = {
  excluded_rules : excluded_rules option;
      [@ocaml.doc
        "An array of rules to exclude from a rule group. This is applicable only when the \
         {!type-activated_rule} refers to a {!type-rule_group}.\n\n\
        \ Sometimes it is necessary to troubleshoot rule groups that are blocking traffic \
         unexpectedly (false positives). One troubleshooting technique is to identify the specific \
         rule within the rule group that is blocking the legitimate traffic and then disable \
         (exclude) that particular rule. You can exclude rules from both your own rule groups and \
         AWS Marketplace rule groups that have been associated with a web ACL.\n\n\
        \ Specifying {!type-activated_rule.excluded_rules} does not remove those rules from the \
         rule group. Rather, it changes the action for the rules to [COUNT]. Therefore, requests \
         that match an {!type-excluded_rule} are counted but not blocked. The {!type-rule_group} \
         owner will receive COUNT metrics for each {!type-excluded_rule}.\n\n\
        \ If you want to exclude rules from a rule group that is already associated with a web \
         ACL, perform the following steps:\n\n\
        \ \n\
         {ol {- Use the AWS WAF logs to identify the IDs of the rules that you want to exclude. \
         For more information about the logs, see {{: \
         https://docs.aws.amazon.com/waf/latest/developerguide/logging.html }Logging Web ACL \
         Traffic Information}.} {- Submit an [UpdateWebACL] request that has two actions:\n\n\
        \ \n\
         {ul {- The first action deletes the existing rule group from the web ACL. That is, in the \
         [UpdateWebACL] request, the first [Updates:Action] should be [DELETE] and \
         [Updates:ActivatedRule:RuleId] should be the rule group that contains the rules that you \
         want to exclude.} {- The second action inserts the same rule group back in, but \
         specifying the rules to exclude. That is, the second [Updates:Action] should be [INSERT], \
         [Updates:ActivatedRule:RuleId] should be the rule group that you just removed, and \
         {!type-activated_rule.excluded_rules} should contain the rules that you want to \
         exclude.}}}}"]
  type_ : waf_rule_type option;
      [@ocaml.doc
        "The rule type, either [REGULAR], as defined by {!type-rule}, [RATE_BASED], as defined by \
         {!type-rate_based_rule}, or [GROUP], as defined by {!type-rule_group}. The default is \
         REGULAR. Although this field is optional, be aware that if you try to add a RATE_BASED \
         rule to a web ACL without setting the type, the [UpdateWebACL] request will fail because \
         the request tries to add a REGULAR rule with the specified ID, which does not exist."]
  override_action : waf_override_action option;
      [@ocaml.doc
        "Use the {!type-activated_rule.override_action} to test your {!type-rule_group}.\n\n\
        \ Any rule in a {!type-rule_group} can potentially block a request. If you set the \
         {!type-activated_rule.override_action} to [None], the {!type-rule_group} will block a \
         request if any individual rule in the {!type-rule_group} matches the request and is \
         configured to block that request. However if you first want to test the \
         {!type-rule_group}, set the {!type-activated_rule.override_action} to [Count]. The \
         {!type-rule_group} will then override any block action specified by individual rules \
         contained within the group. Instead of blocking matching requests, those requests will be \
         counted. You can view a record of counted requests using [GetSampledRequests]. \n\n\
        \  [ActivatedRule|OverrideAction] applies only when updating or adding a \
         {!type-rule_group} to a {!type-web_ac_l}. In this case you do not use \
         [ActivatedRule|Action]. For all other update requests, [ActivatedRule|Action] is used \
         instead of [ActivatedRule|OverrideAction]."]
  action : waf_action option;
      [@ocaml.doc
        "Specifies the action that CloudFront or AWS WAF takes when a web request matches the \
         conditions in the {!type-rule}. Valid values for {!type-activated_rule.action} include \
         the following:\n\n\
        \ \n\
         {ul {- [ALLOW]: CloudFront responds with the requested object.} {- [BLOCK]: CloudFront \
         responds with an HTTP 403 (Forbidden) status code.} {- [COUNT]: AWS WAF increments a \
         counter of requests that match the conditions in the rule and then continues to inspect \
         the web request based on the remaining rules in the web ACL.}}\n\
        \  [ActivatedRule|OverrideAction] applies only when updating or adding a \
         {!type-rule_group} to a {!type-web_ac_l}. In this case, you do not use \
         [ActivatedRule|Action]. For all other update requests, [ActivatedRule|Action] is used \
         instead of [ActivatedRule|OverrideAction]."]
  rule_id : resource_id;
      [@ocaml.doc
        "The {!type-activated_rule.rule_id} for a {!type-rule}. You use \
         {!type-activated_rule.rule_id} to get more information about a {!type-rule} (see \
         [GetRule]), update a {!type-rule} (see [UpdateRule]), insert a {!type-rule} into a \
         {!type-web_ac_l} or delete a one from a {!type-web_ac_l} (see [UpdateWebACL]), or delete \
         a {!type-rule} from AWS WAF (see [DeleteRule]).\n\n\
        \  {!type-activated_rule.rule_id} is returned by [CreateRule] and by [ListRules]."]
  priority : rule_priority;
      [@ocaml.doc
        "Specifies the order in which the [Rules] in a {!type-web_ac_l} are evaluated. Rules with \
         a lower value for {!type-activated_rule.priority} are evaluated before [Rules] with a \
         higher value. The value must be a unique integer. If you add multiple [Rules] to a \
         {!type-web_ac_l}, the values don't need to be consecutive."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  The {!type-activated_rule} object in an [UpdateWebACL] request specifies a {!type-rule} that \
   you want to insert or delete, the priority of the {!type-rule} in the {!type-web_ac_l}, and the \
   action that you want AWS WAF to take when a web request matches the {!type-rule} ([ALLOW], \
   [BLOCK], or [COUNT]).\n\n\
  \ To specify whether to insert or delete a {!type-rule}, use the {!type-activated_rule.action} \
   parameter in the {!type-web_acl_update} data type."]

type nonrec web_acl_update = {
  activated_rule : activated_rule;
      [@ocaml.doc
        "The {!type-web_acl_update.activated_rule} object in an [UpdateWebACL] request specifies a \
         {!type-rule} that you want to insert or delete, the priority of the {!type-rule} in the \
         {!type-web_ac_l}, and the action that you want AWS WAF to take when a web request matches \
         the {!type-rule} ([ALLOW], [BLOCK], or [COUNT])."]
  action : change_action;
      [@ocaml.doc
        "Specifies whether to insert a {!type-rule} into or delete a {!type-rule} from a \
         {!type-web_ac_l}."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Specifies whether to insert a {!type-rule} into or delete a {!type-rule} from a \
   {!type-web_ac_l}."]

type nonrec web_acl_updates = web_acl_update list [@@ocaml.doc ""]

type nonrec web_acl_summary = {
  name : resource_name;
      [@ocaml.doc
        "A friendly name or description of the {!type-web_ac_l}. You can't change the name of a \
         {!type-web_ac_l} after you create it."]
  web_acl_id : resource_id;
      [@ocaml.doc
        "A unique identifier for a {!type-web_ac_l}. You use {!type-web_acl_summary.web_acl_id} to \
         get information about a {!type-web_ac_l} (see [GetWebACL]), update a {!type-web_ac_l} \
         (see [UpdateWebACL]), and delete a {!type-web_ac_l} from AWS WAF (see [DeleteWebACL]).\n\n\
        \  {!type-web_acl_summary.web_acl_id} is returned by [CreateWebACL] and by [ListWebACLs]."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Contains the identifier and the name or description of the {!type-web_ac_l}."]

type nonrec web_acl_summaries = web_acl_summary list [@@ocaml.doc ""]

type nonrec metric_name = string [@@ocaml.doc ""]

type nonrec activated_rules = activated_rule list [@@ocaml.doc ""]

type nonrec resource_arn = string [@@ocaml.doc ""]

type nonrec web_ac_l = {
  web_acl_arn : resource_arn option; [@ocaml.doc "Tha Amazon Resource Name (ARN) of the web ACL."]
  rules : activated_rules;
      [@ocaml.doc
        "An array that contains the action for each {!type-rule} in a {!type-web_ac_l}, the \
         priority of the {!type-rule}, and the ID of the {!type-rule}."]
  default_action : waf_action;
      [@ocaml.doc
        "The action to perform if none of the {!type-web_ac_l.rules} contained in the \
         {!type-web_ac_l} match. The action is specified by the {!type-waf_action} object."]
  metric_name : metric_name option;
      [@ocaml.doc
        "A friendly name or description for the metrics for this {!type-web_ac_l}. The name can \
         contain only alphanumeric characters (A-Z, a-z, 0-9), with maximum length 128 and minimum \
         length one. It can't contain whitespace or metric names reserved for AWS WAF, including \
         \"All\" and \"Default_Action.\" You can't change {!type-web_ac_l.metric_name} after you \
         create the {!type-web_ac_l}."]
  name : resource_name option;
      [@ocaml.doc
        "A friendly name or description of the {!type-web_ac_l}. You can't change the name of a \
         {!type-web_ac_l} after you create it."]
  web_acl_id : resource_id;
      [@ocaml.doc
        "A unique identifier for a {!type-web_ac_l}. You use {!type-web_ac_l.web_acl_id} to get \
         information about a {!type-web_ac_l} (see [GetWebACL]), update a {!type-web_ac_l} (see \
         [UpdateWebACL]), and delete a {!type-web_ac_l} from AWS WAF (see [DeleteWebACL]).\n\n\
        \  {!type-web_ac_l.web_acl_id} is returned by [CreateWebACL] and by [ListWebACLs]."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Contains the {!type-web_ac_l.rules} that identify the requests that you want to allow, block, \
   or count. In a {!type-web_ac_l}, you also specify a default action ([ALLOW] or [BLOCK]), and \
   the action for each {!type-rule} that you add to a {!type-web_ac_l}, for example, block \
   requests from specified IP addresses or block requests from specified referrers. You also \
   associate the {!type-web_ac_l} with a CloudFront distribution to identify the requests that you \
   want AWS WAF to filter. If you add more than one {!type-rule} to a {!type-web_ac_l}, a request \
   needs to match only one of the specifications to be allowed, blocked, or counted. For more \
   information, see [UpdateWebACL]."]

type nonrec waf_unavailable_entity_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "The operation failed because the entity referenced is temporarily unavailable. Retry your \
   request."]

type nonrec waf_tag_operation_internal_error_exception = {
  message : error_message option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec waf_tag_operation_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc ""]

type nonrec waf_subscription_not_found_exception = {
  message : error_message option; [@ocaml.doc ""]
}
[@@ocaml.doc "The specified subscription does not exist."]

type nonrec waf_stale_data_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "The operation failed because you tried to create, update, or delete an object by using a change \
   token that has already been used."]

type nonrec waf_service_linked_role_error_exception = {
  message : error_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "AWS WAF is not able to access the service linked role. This can be caused by a previous \
   [PutLoggingConfiguration] request, which can lock the service linked role for about 20 seconds. \
   Please try your request again. The service linked role can also be locked by a previous \
   [DeleteServiceLinkedRole] request, which can lock the role for 15 minutes or more. If you \
   recently made a [DeleteServiceLinkedRole], wait at least 15 minutes and try the request again. \
   If you receive this same exception again, you will have to wait additional time until the role \
   is unlocked."]

type nonrec waf_referenced_item_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "The operation failed because you tried to delete an object that is still in use. For example:\n\n\
  \ \n\
   {ul {- You tried to delete a {!type-byte_match_set} that is still referenced by a \
   {!type-rule}.} {- You tried to delete a {!type-rule} that is still referenced by a \
   {!type-web_ac_l}.}}"]

type nonrec waf_nonexistent_item_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc "The operation failed because the referenced object doesn't exist."]

type nonrec waf_nonexistent_container_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "The operation failed because you tried to add an object to or delete an object from another \
   object that doesn't exist. For example:\n\n\
  \ \n\
   {ul {- You tried to add a {!type-rule} to or delete a {!type-rule} from a {!type-web_ac_l} that \
   doesn't exist.} {- You tried to add a {!type-byte_match_set} to or delete a \
   {!type-byte_match_set} from a {!type-rule} that doesn't exist.} {- You tried to add an IP \
   address to or delete an IP address from an {!type-ip_set} that doesn't exist.} {- You tried to \
   add a {!type-byte_match_tuple} to or delete a {!type-byte_match_tuple} from a \
   {!type-byte_match_set} that doesn't exist.}}"]

type nonrec waf_non_empty_entity_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "The operation failed because you tried to delete an object that isn't empty. For example:\n\n\
  \ \n\
   {ul {- You tried to delete a {!type-web_ac_l} that still contains one or more {!type-rule} \
   objects.} {- You tried to delete a {!type-rule} that still contains one or more \
   {!type-byte_match_set} objects or other predicates.} {- You tried to delete a \
   {!type-byte_match_set} that contains one or more {!type-byte_match_tuple} objects.} {- You \
   tried to delete an {!type-ip_set} that references one or more IP addresses.}}"]

type nonrec waf_limits_exceeded_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "The operation exceeds a resource limit, for example, the maximum number of {!type-web_ac_l} \
   objects that you can create for an AWS account. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/limits.html }Limits} in the {i AWS WAF \
   Developer Guide}."]

type nonrec waf_invalid_regex_pattern_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "The regular expression (regex) you specified in {!type-regex_pattern_string} is invalid."]

type nonrec waf_invalid_permission_policy_exception = {
  message : error_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The operation failed because the specified policy is not in the proper format. \n\n\
  \ The policy is subject to the following restrictions:\n\n\
  \ \n\
   {ul {- You can attach only one policy with each [PutPermissionPolicy] request.} {- The policy \
   must include an [Effect], {!type-action} and [Principal].} {- [Effect] must specify [Allow].} \
   {- The {!type-action} in the policy must be [waf:UpdateWebACL], [waf-regional:UpdateWebACL], \
   [waf:GetRuleGroup] and [waf-regional:GetRuleGroup] . Any extra or wildcard actions in the \
   policy will be rejected.} {- The policy cannot include a [Resource] parameter.} {- The ARN in \
   the request must be a valid WAF RuleGroup ARN and the RuleGroup must exist in the same region.} \
   {- The user making the request must be the owner of the RuleGroup.} {- Your policy must be \
   composed using IAM Policy version 2012-10-17.}}"]

type nonrec parameter_exception_field =
  | TAG_KEYS [@ocaml.doc ""]
  | TAGS [@ocaml.doc ""]
  | RESOURCE_ARN [@ocaml.doc ""]
  | NEXT_MARKER [@ocaml.doc ""]
  | RULE_TYPE [@ocaml.doc ""]
  | RATE_KEY [@ocaml.doc ""]
  | GEO_MATCH_LOCATION_VALUE [@ocaml.doc ""]
  | GEO_MATCH_LOCATION_TYPE [@ocaml.doc ""]
  | SIZE_CONSTRAINT_COMPARISON_OPERATOR [@ocaml.doc ""]
  | BYTE_MATCH_POSITIONAL_CONSTRAINT [@ocaml.doc ""]
  | BYTE_MATCH_TEXT_TRANSFORMATION [@ocaml.doc ""]
  | SQL_INJECTION_MATCH_FIELD_TYPE [@ocaml.doc ""]
  | BYTE_MATCH_FIELD_TYPE [@ocaml.doc ""]
  | IPSET_TYPE [@ocaml.doc ""]
  | PREDICATE_TYPE [@ocaml.doc ""]
  | WAF_OVERRIDE_ACTION [@ocaml.doc ""]
  | WAF_ACTION [@ocaml.doc ""]
  | CHANGE_ACTION [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec parameter_exception_parameter = string [@@ocaml.doc ""]

type nonrec parameter_exception_reason =
  | INVALID_TAG_KEY [@ocaml.doc ""]
  | ILLEGAL_ARGUMENT [@ocaml.doc ""]
  | ILLEGAL_COMBINATION [@ocaml.doc ""]
  | INVALID_OPTION [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec waf_invalid_parameter_exception = {
  reason : parameter_exception_reason option; [@ocaml.doc ""]
  parameter : parameter_exception_parameter option; [@ocaml.doc ""]
  field : parameter_exception_field option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The operation failed because AWS WAF didn't recognize a parameter in the request. For example:\n\n\
  \ \n\
   {ul {- You specified an invalid parameter name.} {- You specified an invalid value.} {- You \
   tried to update an object ({!type-byte_match_set}, {!type-ip_set}, {!type-rule}, or \
   {!type-web_ac_l}) using an action other than [INSERT] or [DELETE].} {- You tried to create a \
   {!type-web_ac_l} with a [DefaultAction] [Type] other than [ALLOW], [BLOCK], or [COUNT].} {- You \
   tried to create a {!type-rate_based_rule} with a {!type-rate_key} value other than [IP].} {- \
   You tried to update a {!type-web_ac_l} with a {!type-waf_action} [Type] other than [ALLOW], \
   [BLOCK], or [COUNT].} {- You tried to update a {!type-byte_match_set} with a \
   {!type-field_to_match} [Type] other than HEADER, METHOD, QUERY_STRING, URI, or BODY.} {- You \
   tried to update a {!type-byte_match_set} with a [Field] of [HEADER] but no value for [Data].} \
   {- Your request references an ARN that is malformed, or corresponds to a resource with which a \
   web ACL cannot be associated.}}"]

type nonrec waf_invalid_operation_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "The operation failed because there was nothing to do. For example:\n\n\
  \ \n\
   {ul {- You tried to remove a {!type-rule} from a {!type-web_ac_l}, but the {!type-rule} isn't \
   in the specified {!type-web_ac_l}.} {- You tried to remove an IP address from an \
   {!type-ip_set}, but the IP address isn't in the specified {!type-ip_set}.} {- You tried to \
   remove a {!type-byte_match_tuple} from a {!type-byte_match_set}, but the \
   {!type-byte_match_tuple} isn't in the specified {!type-web_ac_l}.} {- You tried to add a \
   {!type-rule} to a {!type-web_ac_l}, but the {!type-rule} already exists in the specified \
   {!type-web_ac_l}.} {- You tried to add a {!type-byte_match_tuple} to a {!type-byte_match_set}, \
   but the {!type-byte_match_tuple} already exists in the specified {!type-web_ac_l}.}}"]

type nonrec waf_invalid_account_exception = unit [@@ocaml.doc ""]

type nonrec waf_internal_error_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc
  "The operation failed because of a system problem, even though the request was valid. Retry your \
   request."]

type nonrec migration_error_type =
  | S3_INTERNAL_ERROR [@ocaml.doc ""]
  | S3_BUCKET_INVALID_REGION [@ocaml.doc ""]
  | S3_BUCKET_NOT_FOUND [@ocaml.doc ""]
  | S3_BUCKET_NOT_ACCESSIBLE [@ocaml.doc ""]
  | S3_BUCKET_NO_PERMISSION [@ocaml.doc ""]
  | ENTITY_NOT_FOUND [@ocaml.doc ""]
  | ENTITY_NOT_SUPPORTED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec error_reason = string [@@ocaml.doc ""]

type nonrec waf_entity_migration_exception = {
  migration_error_reason : error_reason option; [@ocaml.doc ""]
  migration_error_type : migration_error_type option; [@ocaml.doc ""]
  message : error_message option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "The operation failed due to a problem with the migration. The failure cause is provided in the \
   exception, in the {!type-waf_entity_migration_exception.migration_error_type}: \n\n\
  \ \n\
   {ul {- [ENTITY_NOT_SUPPORTED] - The web ACL has an unsupported entity but the \
   {!type-ignore_unsupported_type} is not set to true.} {- [ENTITY_NOT_FOUND] - The web ACL \
   doesn't exist.} {- [S3_BUCKET_NO_PERMISSION] - You don't have permission to perform the \
   [PutObject] action to the specified Amazon S3 bucket.} {- [S3_BUCKET_NOT_ACCESSIBLE] - The \
   bucket policy doesn't allow AWS WAF to perform the [PutObject] action in the bucket.} {- \
   [S3_BUCKET_NOT_FOUND] - The S3 bucket doesn't exist.} {- [S3_BUCKET_INVALID_REGION] - The S3 \
   bucket is not in the same Region as the web ACL.} {- [S3_INTERNAL_ERROR] - AWS WAF failed to \
   create the template in the S3 bucket for another reason.}}"]

type nonrec waf_disallowed_name_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc "The name specified is invalid."]

type nonrec waf_bad_request_exception = { message : error_message option [@ocaml.doc ""] }
[@@ocaml.doc ""]

type nonrec change_token = string [@@ocaml.doc ""]

type nonrec update_xss_match_set_response = {
  change_token : change_token option;
      [@ocaml.doc
        "The {!type-update_xss_match_set_response.change_token} that you used to submit the \
         [UpdateXssMatchSet] request. You can also use this value to query the status of the \
         request. For more information, see [GetChangeTokenStatus]."]
}
[@@ocaml.doc "The response to an [UpdateXssMatchSets] request."]

type nonrec update_xss_match_set_request = {
  updates : xss_match_set_updates;
      [@ocaml.doc
        "An array of {!type-xss_match_set_update} objects that you want to insert into or delete \
         from an {!type-xss_match_set}. For more information, see the applicable data types:\n\n\
        \ \n\
         {ul {- {!type-xss_match_set_update}: Contains {!type-action} and {!type-xss_match_tuple}} \
         {- {!type-xss_match_tuple}: Contains {!type-field_to_match} and \
         {!type-text_transformation}} {- {!type-field_to_match}: Contains [Data] and [Type]}}"]
  change_token : change_token;
      [@ocaml.doc "The value returned by the most recent call to [GetChangeToken]."]
  xss_match_set_id : resource_id;
      [@ocaml.doc
        "The {!type-update_xss_match_set_request.xss_match_set_id} of the {!type-xss_match_set} \
         that you want to update. {!type-update_xss_match_set_request.xss_match_set_id} is \
         returned by [CreateXssMatchSet] and by [ListXssMatchSets]."]
}
[@@ocaml.doc "A request to update an {!type-xss_match_set}."]

type nonrec update_web_acl_response = {
  change_token : change_token option;
      [@ocaml.doc
        "The {!type-update_web_acl_response.change_token} that you used to submit the \
         [UpdateWebACL] request. You can also use this value to query the status of the request. \
         For more information, see [GetChangeTokenStatus]."]
}
[@@ocaml.doc ""]

type nonrec update_web_acl_request = {
  default_action : waf_action option;
      [@ocaml.doc
        "A default action for the web ACL, either ALLOW or BLOCK. AWS WAF performs the default \
         action if a request doesn't match the criteria in any of the rules in a web ACL."]
  updates : web_acl_updates option;
      [@ocaml.doc
        "An array of updates to make to the {!type-web_ac_l}.\n\n\
        \ An array of {!type-web_acl_update} objects that you want to insert into or delete from a \
         {!type-web_ac_l}. For more information, see the applicable data types:\n\n\
        \ \n\
         {ul {- {!type-web_acl_update}: Contains {!type-action} and {!type-activated_rule}} {- \
         {!type-activated_rule}: Contains {!type-action}, [OverrideAction], [Priority], [RuleId], \
         and [Type]. [ActivatedRule|OverrideAction] applies only when updating or adding a \
         {!type-rule_group} to a {!type-web_ac_l}. In this case, you do not use \
         [ActivatedRule|Action]. For all other update requests, [ActivatedRule|Action] is used \
         instead of [ActivatedRule|OverrideAction].} {- {!type-waf_action}: Contains [Type]}}"]
  change_token : change_token;
      [@ocaml.doc "The value returned by the most recent call to [GetChangeToken]."]
  web_acl_id : resource_id;
      [@ocaml.doc
        "The {!type-update_web_acl_request.web_acl_id} of the {!type-web_ac_l} that you want to \
         update. {!type-update_web_acl_request.web_acl_id} is returned by [CreateWebACL] and by \
         [ListWebACLs]."]
}
[@@ocaml.doc ""]

type nonrec update_sql_injection_match_set_response = {
  change_token : change_token option;
      [@ocaml.doc
        "The {!type-update_sql_injection_match_set_response.change_token} that you used to submit \
         the [UpdateSqlInjectionMatchSet] request. You can also use this value to query the status \
         of the request. For more information, see [GetChangeTokenStatus]."]
}
[@@ocaml.doc "The response to an [UpdateSqlInjectionMatchSets] request."]

type nonrec sql_injection_match_tuple = {
  text_transformation : text_transformation;
      [@ocaml.doc
        "Text transformations eliminate some of the unusual formatting that attackers use in web \
         requests in an effort to bypass AWS WAF. If you specify a transformation, AWS WAF \
         performs the transformation on {!type-sql_injection_match_tuple.field_to_match} before \
         inspecting it for a match.\n\n\
        \ You can only specify a single type of TextTransformation.\n\n\
        \  {b CMD_LINE} \n\n\
        \ When you're concerned that attackers are injecting an operating system command line \
         command and using unusual formatting to disguise some or all of the command, use this \
         option to perform the following transformations:\n\n\
        \ \n\
         {ul {- Delete the following characters: \\ \" ' ^} {- Delete spaces before the following \
         characters: / (} {- Replace the following characters with a space: , ;} {- Replace \
         multiple spaces with one space} {- Convert uppercase letters (A-Z) to lowercase (a-z)}}\n\
        \  {b COMPRESS_WHITE_SPACE} \n\n\
        \ Use this option to replace the following characters with a space character (decimal 32):\n\n\
        \ \n\
         {ul {- \\f, formfeed, decimal 12} {- \\t, tab, decimal 9} {- \\n, newline, decimal 10} {- \
         \\r, carriage return, decimal 13} {- \\v, vertical tab, decimal 11} {- non-breaking \
         space, decimal 160}}\n\
        \  [COMPRESS_WHITE_SPACE] also replaces multiple spaces with one space.\n\n\
        \  {b HTML_ENTITY_DECODE} \n\n\
        \ Use this option to replace HTML-encoded characters with unencoded characters. \
         [HTML_ENTITY_DECODE] performs the following operations:\n\n\
        \ \n\
         {ul {- Replaces [(ampersand)quot;] with [\"]} {- Replaces [(ampersand)nbsp;] with a \
         non-breaking space, decimal 160} {- Replaces [(ampersand)lt;] with a \"less than\" \
         symbol} {- Replaces [(ampersand)gt;] with [>]} {- Replaces characters that are \
         represented in hexadecimal format, [(ampersand)#xhhhh;], with the corresponding \
         characters} {- Replaces characters that are represented in decimal format, \
         [(ampersand)#nnnn;], with the corresponding characters}}\n\
        \  {b LOWERCASE} \n\n\
        \ Use this option to convert uppercase letters (A-Z) to lowercase (a-z).\n\n\
        \  {b URL_DECODE} \n\n\
        \ Use this option to decode a URL-encoded value.\n\n\
        \  {b NONE} \n\n\
        \ Specify [NONE] if you don't want to perform any text transformations."]
  field_to_match : field_to_match;
      [@ocaml.doc "Specifies where in a web request to look for snippets of malicious SQL code."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Specifies the part of a web request that you want AWS WAF to inspect for snippets of \
   malicious SQL code and, if you want AWS WAF to inspect a header, the name of the header."]

type nonrec sql_injection_match_set_update = {
  sql_injection_match_tuple : sql_injection_match_tuple;
      [@ocaml.doc
        "Specifies the part of a web request that you want AWS WAF to inspect for snippets of \
         malicious SQL code and, if you want AWS WAF to inspect a header, the name of the header."]
  action : change_action;
      [@ocaml.doc
        "Specify [INSERT] to add a {!type-sql_injection_match_set_update} to a \
         {!type-sql_injection_match_set}. Use [DELETE] to remove a \
         {!type-sql_injection_match_set_update} from a {!type-sql_injection_match_set}."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Specifies the part of a web request that you want to inspect for snippets of malicious SQL \
   code and indicates whether you want to add the specification to a \
   {!type-sql_injection_match_set} or delete it from a {!type-sql_injection_match_set}."]

type nonrec sql_injection_match_set_updates = sql_injection_match_set_update list [@@ocaml.doc ""]

type nonrec update_sql_injection_match_set_request = {
  updates : sql_injection_match_set_updates;
      [@ocaml.doc
        "An array of {!type-sql_injection_match_set_update} objects that you want to insert into \
         or delete from a {!type-sql_injection_match_set}. For more information, see the \
         applicable data types:\n\n\
        \ \n\
         {ul {- {!type-sql_injection_match_set_update}: Contains {!type-action} and \
         {!type-sql_injection_match_tuple}} {- {!type-sql_injection_match_tuple}: Contains \
         {!type-field_to_match} and {!type-text_transformation}} {- {!type-field_to_match}: \
         Contains [Data] and [Type]}}"]
  change_token : change_token;
      [@ocaml.doc "The value returned by the most recent call to [GetChangeToken]."]
  sql_injection_match_set_id : resource_id;
      [@ocaml.doc
        "The {!type-update_sql_injection_match_set_request.sql_injection_match_set_id} of the \
         {!type-sql_injection_match_set} that you want to update. \
         {!type-update_sql_injection_match_set_request.sql_injection_match_set_id} is returned by \
         [CreateSqlInjectionMatchSet] and by [ListSqlInjectionMatchSets]."]
}
[@@ocaml.doc "A request to update a {!type-sql_injection_match_set}."]

type nonrec update_size_constraint_set_response = {
  change_token : change_token option;
      [@ocaml.doc
        "The {!type-update_size_constraint_set_response.change_token} that you used to submit the \
         [UpdateSizeConstraintSet] request. You can also use this value to query the status of the \
         request. For more information, see [GetChangeTokenStatus]."]
}
[@@ocaml.doc ""]

type nonrec comparison_operator =
  | GT [@ocaml.doc ""]
  | GE [@ocaml.doc ""]
  | LT [@ocaml.doc ""]
  | LE [@ocaml.doc ""]
  | NE [@ocaml.doc ""]
  | EQ [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec size = Smaws_Lib.CoreTypes.Int64.t [@@ocaml.doc ""]

type nonrec size_constraint = {
  size : size;
      [@ocaml.doc
        "The size in bytes that you want AWS WAF to compare against the size of the specified \
         {!type-size_constraint.field_to_match}. AWS WAF uses this in combination with \
         {!type-size_constraint.comparison_operator} and {!type-size_constraint.field_to_match} to \
         build an expression in the form of \"{!type-size_constraint.size} \
         {!type-size_constraint.comparison_operator} size in bytes of \
         {!type-size_constraint.field_to_match}\". If that expression is true, the \
         {!type-size_constraint} is considered to match.\n\n\
        \ Valid values for size are 0 - 21474836480 bytes (0 - 20 GB).\n\n\
        \ If you specify [URI] for the value of [Type], the / in the URI counts as one character. \
         For example, the URI [/logo.jpg] is nine characters long."]
  comparison_operator : comparison_operator;
      [@ocaml.doc
        "The type of comparison you want AWS WAF to perform. AWS WAF uses this in combination with \
         the provided {!type-size_constraint.size} and {!type-size_constraint.field_to_match} to \
         build an expression in the form of \"{!type-size_constraint.size} \
         {!type-size_constraint.comparison_operator} size in bytes of \
         {!type-size_constraint.field_to_match}\". If that expression is true, the \
         {!type-size_constraint} is considered to match.\n\n\
        \  {b EQ}: Used to test if the {!type-size_constraint.size} is equal to the size of the \
         {!type-size_constraint.field_to_match} \n\n\
        \  {b NE}: Used to test if the {!type-size_constraint.size} is not equal to the size of \
         the {!type-size_constraint.field_to_match} \n\n\
        \  {b LE}: Used to test if the {!type-size_constraint.size} is less than or equal to the \
         size of the {!type-size_constraint.field_to_match} \n\n\
        \  {b LT}: Used to test if the {!type-size_constraint.size} is strictly less than the size \
         of the {!type-size_constraint.field_to_match} \n\n\
        \  {b GE}: Used to test if the {!type-size_constraint.size} is greater than or equal to \
         the size of the {!type-size_constraint.field_to_match} \n\n\
        \  {b GT}: Used to test if the {!type-size_constraint.size} is strictly greater than the \
         size of the {!type-size_constraint.field_to_match}"]
  text_transformation : text_transformation;
      [@ocaml.doc
        "Text transformations eliminate some of the unusual formatting that attackers use in web \
         requests in an effort to bypass AWS WAF. If you specify a transformation, AWS WAF \
         performs the transformation on {!type-size_constraint.field_to_match} before inspecting \
         it for a match.\n\n\
        \ You can only specify a single type of TextTransformation.\n\n\
        \ Note that if you choose [BODY] for the value of [Type], you must choose [NONE] for \
         {!type-size_constraint.text_transformation} because CloudFront forwards only the first \
         8192 bytes for inspection. \n\n\
        \  {b NONE} \n\n\
        \ Specify [NONE] if you don't want to perform any text transformations.\n\n\
        \  {b CMD_LINE} \n\n\
        \ When you're concerned that attackers are injecting an operating system command line \
         command and using unusual formatting to disguise some or all of the command, use this \
         option to perform the following transformations:\n\n\
        \ \n\
         {ul {- Delete the following characters: \\ \" ' ^} {- Delete spaces before the following \
         characters: / (} {- Replace the following characters with a space: , ;} {- Replace \
         multiple spaces with one space} {- Convert uppercase letters (A-Z) to lowercase (a-z)}}\n\
        \  {b COMPRESS_WHITE_SPACE} \n\n\
        \ Use this option to replace the following characters with a space character (decimal 32):\n\n\
        \ \n\
         {ul {- \\f, formfeed, decimal 12} {- \\t, tab, decimal 9} {- \\n, newline, decimal 10} {- \
         \\r, carriage return, decimal 13} {- \\v, vertical tab, decimal 11} {- non-breaking \
         space, decimal 160}}\n\
        \  [COMPRESS_WHITE_SPACE] also replaces multiple spaces with one space.\n\n\
        \  {b HTML_ENTITY_DECODE} \n\n\
        \ Use this option to replace HTML-encoded characters with unencoded characters. \
         [HTML_ENTITY_DECODE] performs the following operations:\n\n\
        \ \n\
         {ul {- Replaces [(ampersand)quot;] with [\"]} {- Replaces [(ampersand)nbsp;] with a \
         non-breaking space, decimal 160} {- Replaces [(ampersand)lt;] with a \"less than\" \
         symbol} {- Replaces [(ampersand)gt;] with [>]} {- Replaces characters that are \
         represented in hexadecimal format, [(ampersand)#xhhhh;], with the corresponding \
         characters} {- Replaces characters that are represented in decimal format, \
         [(ampersand)#nnnn;], with the corresponding characters}}\n\
        \  {b LOWERCASE} \n\n\
        \ Use this option to convert uppercase letters (A-Z) to lowercase (a-z).\n\n\
        \  {b URL_DECODE} \n\n\
        \ Use this option to decode a URL-encoded value."]
  field_to_match : field_to_match;
      [@ocaml.doc "Specifies where in a web request to look for the size constraint."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Specifies a constraint on the size of a part of the web request. AWS WAF uses the \
   {!type-size_constraint.size}, {!type-size_constraint.comparison_operator}, and \
   {!type-size_constraint.field_to_match} to build an expression in the form of \
   \"{!type-size_constraint.size} {!type-size_constraint.comparison_operator} size in bytes of \
   {!type-size_constraint.field_to_match}\". If that expression is true, the \
   {!type-size_constraint} is considered to match."]

type nonrec size_constraint_set_update = {
  size_constraint : size_constraint;
      [@ocaml.doc
        "Specifies a constraint on the size of a part of the web request. AWS WAF uses the \
         {!type-size}, {!type-comparison_operator}, and {!type-field_to_match} to build an \
         expression in the form of \"{!type-size} {!type-comparison_operator} size in bytes of \
         {!type-field_to_match}\". If that expression is true, the \
         {!type-size_constraint_set_update.size_constraint} is considered to match."]
  action : change_action;
      [@ocaml.doc
        "Specify [INSERT] to add a {!type-size_constraint_set_update} to a \
         {!type-size_constraint_set}. Use [DELETE] to remove a {!type-size_constraint_set_update} \
         from a {!type-size_constraint_set}."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Specifies the part of a web request that you want to inspect the size of and indicates \
   whether you want to add the specification to a {!type-size_constraint_set} or delete it from a \
   {!type-size_constraint_set}."]

type nonrec size_constraint_set_updates = size_constraint_set_update list [@@ocaml.doc ""]

type nonrec update_size_constraint_set_request = {
  updates : size_constraint_set_updates;
      [@ocaml.doc
        "An array of {!type-size_constraint_set_update} objects that you want to insert into or \
         delete from a {!type-size_constraint_set}. For more information, see the applicable data \
         types:\n\n\
        \ \n\
         {ul {- {!type-size_constraint_set_update}: Contains {!type-action} and \
         {!type-size_constraint}} {- {!type-size_constraint}: Contains {!type-field_to_match}, \
         {!type-text_transformation}, {!type-comparison_operator}, and {!type-size}} {- \
         {!type-field_to_match}: Contains [Data] and [Type]}}"]
  change_token : change_token;
      [@ocaml.doc "The value returned by the most recent call to [GetChangeToken]."]
  size_constraint_set_id : resource_id;
      [@ocaml.doc
        "The {!type-update_size_constraint_set_request.size_constraint_set_id} of the \
         {!type-size_constraint_set} that you want to update. \
         {!type-update_size_constraint_set_request.size_constraint_set_id} is returned by \
         [CreateSizeConstraintSet] and by [ListSizeConstraintSets]."]
}
[@@ocaml.doc ""]

type nonrec update_rule_response = {
  change_token : change_token option;
      [@ocaml.doc
        "The {!type-update_rule_response.change_token} that you used to submit the [UpdateRule] \
         request. You can also use this value to query the status of the request. For more \
         information, see [GetChangeTokenStatus]."]
}
[@@ocaml.doc ""]

type nonrec negated = bool [@@ocaml.doc ""]

type nonrec predicate_type =
  | REGEX_MATCH [@ocaml.doc ""]
  | XSS_MATCH [@ocaml.doc ""]
  | SIZE_CONSTRAINT [@ocaml.doc ""]
  | GEO_MATCH [@ocaml.doc ""]
  | SQL_INJECTION_MATCH [@ocaml.doc ""]
  | BYTE_MATCH [@ocaml.doc ""]
  | IP_MATCH [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec predicate = {
  data_id : resource_id;
      [@ocaml.doc
        "A unique identifier for a predicate in a {!type-rule}, such as [ByteMatchSetId] or \
         [IPSetId]. The ID is returned by the corresponding [Create] or [List] command."]
  type_ : predicate_type;
      [@ocaml.doc "The type of predicate in a {!type-rule}, such as [ByteMatch] or {!type-ip_set}."]
  negated : negated;
      [@ocaml.doc
        "Set {!type-predicate.negated} to [False] if you want AWS WAF to allow, block, or count \
         requests based on the settings in the specified {!type-byte_match_set}, {!type-ip_set}, \
         {!type-sql_injection_match_set}, {!type-xss_match_set}, {!type-regex_match_set}, \
         {!type-geo_match_set}, or {!type-size_constraint_set}. For example, if an {!type-ip_set} \
         includes the IP address [192.0.2.44], AWS WAF will allow or block requests based on that \
         IP address.\n\n\
        \ Set {!type-predicate.negated} to [True] if you want AWS WAF to allow or block a request \
         based on the negation of the settings in the {!type-byte_match_set}, {!type-ip_set}, \
         {!type-sql_injection_match_set}, {!type-xss_match_set}, {!type-regex_match_set}, \
         {!type-geo_match_set}, or {!type-size_constraint_set}. For example, if an {!type-ip_set} \
         includes the IP address [192.0.2.44], AWS WAF will allow, block, or count requests based \
         on all IP addresses {i except} [192.0.2.44]."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Specifies the {!type-byte_match_set}, {!type-ip_set}, {!type-sql_injection_match_set}, \
   {!type-xss_match_set}, {!type-regex_match_set}, {!type-geo_match_set}, and \
   {!type-size_constraint_set} objects that you want to add to a {!type-rule} and, for each \
   object, indicates whether you want to negate the settings, for example, requests that do NOT \
   originate from the IP address 192.0.2.44."]

type nonrec rule_update = {
  predicate : predicate;
      [@ocaml.doc
        "The ID of the {!type-rule_update.predicate} (such as an {!type-ip_set}) that you want to \
         add to a {!type-rule}."]
  action : change_action;
      [@ocaml.doc
        "Specify [INSERT] to add a {!type-rule_update.predicate} to a {!type-rule}. Use [DELETE] \
         to remove a {!type-rule_update.predicate} from a {!type-rule}."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Specifies a {!type-rule_update.predicate} (such as an {!type-ip_set}) and indicates whether \
   you want to add it to a {!type-rule} or delete it from a {!type-rule}."]

type nonrec rule_updates = rule_update list [@@ocaml.doc ""]

type nonrec update_rule_request = {
  updates : rule_updates;
      [@ocaml.doc
        "An array of {!type-rule_update} objects that you want to insert into or delete from a \
         {!type-rule}. For more information, see the applicable data types:\n\n\
        \ \n\
         {ul {- {!type-rule_update}: Contains {!type-action} and {!type-predicate}} {- \
         {!type-predicate}: Contains [DataId], {!type-negated}, and [Type]} {- \
         {!type-field_to_match}: Contains [Data] and [Type]}}"]
  change_token : change_token;
      [@ocaml.doc "The value returned by the most recent call to [GetChangeToken]."]
  rule_id : resource_id;
      [@ocaml.doc
        "The {!type-update_rule_request.rule_id} of the {!type-rule} that you want to update. \
         {!type-update_rule_request.rule_id} is returned by [CreateRule] and by [ListRules]."]
}
[@@ocaml.doc ""]

type nonrec update_rule_group_response = {
  change_token : change_token option;
      [@ocaml.doc
        "The {!type-update_rule_group_response.change_token} that you used to submit the \
         [UpdateRuleGroup] request. You can also use this value to query the status of the \
         request. For more information, see [GetChangeTokenStatus]."]
}
[@@ocaml.doc ""]

type nonrec rule_group_update = {
  activated_rule : activated_rule;
      [@ocaml.doc
        "The {!type-rule_group_update.activated_rule} object specifies a {!type-rule} that you \
         want to insert or delete, the priority of the {!type-rule} in the {!type-web_ac_l}, and \
         the action that you want AWS WAF to take when a web request matches the {!type-rule} \
         ([ALLOW], [BLOCK], or [COUNT])."]
  action : change_action;
      [@ocaml.doc
        "Specify [INSERT] to add an {!type-rule_group_update.activated_rule} to a \
         {!type-rule_group}. Use [DELETE] to remove an {!type-rule_group_update.activated_rule} \
         from a {!type-rule_group}."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Specifies an {!type-rule_group_update.activated_rule} and indicates whether you want to add \
   it to a {!type-rule_group} or delete it from a {!type-rule_group}."]

type nonrec rule_group_updates = rule_group_update list [@@ocaml.doc ""]

type nonrec update_rule_group_request = {
  change_token : change_token;
      [@ocaml.doc "The value returned by the most recent call to [GetChangeToken]."]
  updates : rule_group_updates;
      [@ocaml.doc
        "An array of {!type-rule_group_update} objects that you want to insert into or delete from \
         a {!type-rule_group}.\n\n\
        \ You can only insert [REGULAR] rules into a rule group.\n\n\
        \  [ActivatedRule|OverrideAction] applies only when updating or adding a \
         {!type-rule_group} to a {!type-web_ac_l}. In this case you do not use \
         [ActivatedRule|Action]. For all other update requests, [ActivatedRule|Action] is used \
         instead of [ActivatedRule|OverrideAction]."]
  rule_group_id : resource_id;
      [@ocaml.doc
        "The {!type-update_rule_group_request.rule_group_id} of the {!type-rule_group} that you \
         want to update. {!type-update_rule_group_request.rule_group_id} is returned by \
         [CreateRuleGroup] and by [ListRuleGroups]."]
}
[@@ocaml.doc ""]

type nonrec update_regex_pattern_set_response = {
  change_token : change_token option;
      [@ocaml.doc
        "The {!type-update_regex_pattern_set_response.change_token} that you used to submit the \
         [UpdateRegexPatternSet] request. You can also use this value to query the status of the \
         request. For more information, see [GetChangeTokenStatus]."]
}
[@@ocaml.doc ""]

type nonrec regex_pattern_string = string [@@ocaml.doc ""]

type nonrec regex_pattern_set_update = {
  regex_pattern_string : regex_pattern_string;
      [@ocaml.doc
        "Specifies the regular expression (regex) pattern that you want AWS WAF to search for, \
         such as [B\\[a@\\]dB\\[o0\\]t]."]
  action : change_action;
      [@ocaml.doc
        "Specifies whether to insert or delete a \
         {!type-regex_pattern_set_update.regex_pattern_string}."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  In an [UpdateRegexPatternSet] request, {!type-regex_pattern_set_update} specifies whether to \
   insert or delete a {!type-regex_pattern_set_update.regex_pattern_string} and includes the \
   settings for the {!type-regex_pattern_set_update.regex_pattern_string}."]

type nonrec regex_pattern_set_updates = regex_pattern_set_update list [@@ocaml.doc ""]

type nonrec update_regex_pattern_set_request = {
  change_token : change_token;
      [@ocaml.doc "The value returned by the most recent call to [GetChangeToken]."]
  updates : regex_pattern_set_updates;
      [@ocaml.doc
        "An array of {!type-regex_pattern_set_update} objects that you want to insert into or \
         delete from a {!type-regex_pattern_set}."]
  regex_pattern_set_id : resource_id;
      [@ocaml.doc
        "The {!type-update_regex_pattern_set_request.regex_pattern_set_id} of the \
         {!type-regex_pattern_set} that you want to update. \
         {!type-update_regex_pattern_set_request.regex_pattern_set_id} is returned by \
         [CreateRegexPatternSet] and by [ListRegexPatternSets]."]
}
[@@ocaml.doc ""]

type nonrec update_regex_match_set_response = {
  change_token : change_token option;
      [@ocaml.doc
        "The {!type-update_regex_match_set_response.change_token} that you used to submit the \
         [UpdateRegexMatchSet] request. You can also use this value to query the status of the \
         request. For more information, see [GetChangeTokenStatus]."]
}
[@@ocaml.doc ""]

type nonrec regex_match_tuple = {
  regex_pattern_set_id : resource_id;
      [@ocaml.doc
        "The {!type-regex_match_tuple.regex_pattern_set_id} for a {!type-regex_pattern_set}. You \
         use {!type-regex_match_tuple.regex_pattern_set_id} to get information about a \
         {!type-regex_pattern_set} (see [GetRegexPatternSet]), update a {!type-regex_pattern_set} \
         (see [UpdateRegexPatternSet]), insert a {!type-regex_pattern_set} into a \
         {!type-regex_match_set} or delete one from a {!type-regex_match_set} (see \
         [UpdateRegexMatchSet]), and delete an {!type-regex_pattern_set} from AWS WAF (see \
         [DeleteRegexPatternSet]).\n\n\
        \  {!type-regex_match_tuple.regex_pattern_set_id} is returned by [CreateRegexPatternSet] \
         and by [ListRegexPatternSets]."]
  text_transformation : text_transformation;
      [@ocaml.doc
        "Text transformations eliminate some of the unusual formatting that attackers use in web \
         requests in an effort to bypass AWS WAF. If you specify a transformation, AWS WAF \
         performs the transformation on {!type-regex_pattern_set} before inspecting a request for \
         a match.\n\n\
        \ You can only specify a single type of TextTransformation.\n\n\
        \  {b CMD_LINE} \n\n\
        \ When you're concerned that attackers are injecting an operating system commandline \
         command and using unusual formatting to disguise some or all of the command, use this \
         option to perform the following transformations:\n\n\
        \ \n\
         {ul {- Delete the following characters: \\ \" ' ^} {- Delete spaces before the following \
         characters: / (} {- Replace the following characters with a space: , ;} {- Replace \
         multiple spaces with one space} {- Convert uppercase letters (A-Z) to lowercase (a-z)}}\n\
        \  {b COMPRESS_WHITE_SPACE} \n\n\
        \ Use this option to replace the following characters with a space character (decimal 32):\n\n\
        \ \n\
         {ul {- \\f, formfeed, decimal 12} {- \\t, tab, decimal 9} {- \\n, newline, decimal 10} {- \
         \\r, carriage return, decimal 13} {- \\v, vertical tab, decimal 11} {- non-breaking \
         space, decimal 160}}\n\
        \  [COMPRESS_WHITE_SPACE] also replaces multiple spaces with one space.\n\n\
        \  {b HTML_ENTITY_DECODE} \n\n\
        \ Use this option to replace HTML-encoded characters with unencoded characters. \
         [HTML_ENTITY_DECODE] performs the following operations:\n\n\
        \ \n\
         {ul {- Replaces [(ampersand)quot;] with [\"]} {- Replaces [(ampersand)nbsp;] with a \
         non-breaking space, decimal 160} {- Replaces [(ampersand)lt;] with a \"less than\" \
         symbol} {- Replaces [(ampersand)gt;] with [>]} {- Replaces characters that are \
         represented in hexadecimal format, [(ampersand)#xhhhh;], with the corresponding \
         characters} {- Replaces characters that are represented in decimal format, \
         [(ampersand)#nnnn;], with the corresponding characters}}\n\
        \  {b LOWERCASE} \n\n\
        \ Use this option to convert uppercase letters (A-Z) to lowercase (a-z).\n\n\
        \  {b URL_DECODE} \n\n\
        \ Use this option to decode a URL-encoded value.\n\n\
        \  {b NONE} \n\n\
        \ Specify [NONE] if you don't want to perform any text transformations."]
  field_to_match : field_to_match;
      [@ocaml.doc "Specifies where in a web request to look for the {!type-regex_pattern_set}."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  The regular expression pattern that you want AWS WAF to search for in web requests, the \
   location in requests that you want AWS WAF to search, and other settings. Each \
   {!type-regex_match_tuple} object contains: \n\n\
  \ \n\
   {ul {- The part of a web request that you want AWS WAF to inspect, such as a query string or \
   the value of the [User-Agent] header.} {- The identifier of the pattern (a regular expression) \
   that you want AWS WAF to look for. For more information, see {!type-regex_pattern_set}.} {- \
   Whether to perform any conversions on the request, such as converting it to lowercase, before \
   inspecting it for the specified string.}}"]

type nonrec regex_match_set_update = {
  regex_match_tuple : regex_match_tuple;
      [@ocaml.doc
        "Information about the part of a web request that you want AWS WAF to inspect and the \
         identifier of the regular expression (regex) pattern that you want AWS WAF to search for. \
         If you specify [DELETE] for the value of {!type-regex_match_set_update.action}, the \
         {!type-regex_match_set_update.regex_match_tuple} values must exactly match the values in \
         the {!type-regex_match_set_update.regex_match_tuple} that you want to delete from the \
         {!type-regex_match_set}."]
  action : change_action;
      [@ocaml.doc
        "Specifies whether to insert or delete a {!type-regex_match_set_update.regex_match_tuple}."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  In an [UpdateRegexMatchSet] request, {!type-regex_match_set_update} specifies whether to \
   insert or delete a {!type-regex_match_set_update.regex_match_tuple} and includes the settings \
   for the {!type-regex_match_set_update.regex_match_tuple}."]

type nonrec regex_match_set_updates = regex_match_set_update list [@@ocaml.doc ""]

type nonrec update_regex_match_set_request = {
  change_token : change_token;
      [@ocaml.doc "The value returned by the most recent call to [GetChangeToken]."]
  updates : regex_match_set_updates;
      [@ocaml.doc
        "An array of {!type-regex_match_set_update} objects that you want to insert into or delete \
         from a {!type-regex_match_set}. For more information, see {!type-regex_match_tuple}."]
  regex_match_set_id : resource_id;
      [@ocaml.doc
        "The {!type-update_regex_match_set_request.regex_match_set_id} of the \
         {!type-regex_match_set} that you want to update. \
         {!type-update_regex_match_set_request.regex_match_set_id} is returned by \
         [CreateRegexMatchSet] and by [ListRegexMatchSets]."]
}
[@@ocaml.doc ""]

type nonrec update_rate_based_rule_response = {
  change_token : change_token option;
      [@ocaml.doc
        "The {!type-update_rate_based_rule_response.change_token} that you used to submit the \
         [UpdateRateBasedRule] request. You can also use this value to query the status of the \
         request. For more information, see [GetChangeTokenStatus]."]
}
[@@ocaml.doc ""]

type nonrec rate_limit = Smaws_Lib.CoreTypes.Int64.t [@@ocaml.doc ""]

type nonrec update_rate_based_rule_request = {
  rate_limit : rate_limit;
      [@ocaml.doc
        "The maximum number of requests, which have an identical value in the field specified by \
         the {!type-rate_key}, allowed in a five-minute period. If the number of requests exceeds \
         the {!type-update_rate_based_rule_request.rate_limit} and the other predicates specified \
         in the rule are also met, AWS WAF triggers the action that is specified for this rule."]
  updates : rule_updates;
      [@ocaml.doc
        "An array of {!type-rule_update} objects that you want to insert into or delete from a \
         {!type-rate_based_rule}."]
  change_token : change_token;
      [@ocaml.doc "The value returned by the most recent call to [GetChangeToken]."]
  rule_id : resource_id;
      [@ocaml.doc
        "The {!type-update_rate_based_rule_request.rule_id} of the {!type-rate_based_rule} that \
         you want to update. {!type-update_rate_based_rule_request.rule_id} is returned by \
         [CreateRateBasedRule] and by [ListRateBasedRules]."]
}
[@@ocaml.doc ""]

type nonrec update_ip_set_response = {
  change_token : change_token option;
      [@ocaml.doc
        "The {!type-update_ip_set_response.change_token} that you used to submit the [UpdateIPSet] \
         request. You can also use this value to query the status of the request. For more \
         information, see [GetChangeTokenStatus]."]
}
[@@ocaml.doc ""]

type nonrec ip_set_descriptor_type = IPV6 [@ocaml.doc ""] | IPV4 [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec ip_set_descriptor_value = string [@@ocaml.doc ""]

type nonrec ip_set_descriptor = {
  value : ip_set_descriptor_value;
      [@ocaml.doc
        "Specify an IPv4 address by using CIDR notation. For example:\n\n\
        \ \n\
         {ul {- To configure AWS WAF to allow, block, or count requests that originated from the \
         IP address 192.0.2.44, specify [192.0.2.44/32].} {- To configure AWS WAF to allow, block, \
         or count requests that originated from IP addresses from 192.0.2.0 to 192.0.2.255, \
         specify [192.0.2.0/24].}}\n\
        \ For more information about CIDR notation, see the Wikipedia entry {{: \
         https://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing }Classless Inter-Domain \
         Routing}.\n\n\
        \ Specify an IPv6 address by using CIDR notation. For example:\n\n\
        \ \n\
         {ul {- To configure AWS WAF to allow, block, or count requests that originated from the \
         IP address 1111:0000:0000:0000:0000:0000:0000:0111, specify \
         [1111:0000:0000:0000:0000:0000:0000:0111/128].} {- To configure AWS WAF to allow, block, \
         or count requests that originated from IP addresses \
         1111:0000:0000:0000:0000:0000:0000:0000 to 1111:0000:0000:0000:ffff:ffff:ffff:ffff, \
         specify [1111:0000:0000:0000:0000:0000:0000:0000/64].}}"]
  type_ : ip_set_descriptor_type; [@ocaml.doc "Specify [IPV4] or [IPV6]."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Specifies the IP address type ([IPV4] or [IPV6]) and the IP address range (in CIDR format) \
   that web requests originate from."]

type nonrec ip_set_update = {
  ip_set_descriptor : ip_set_descriptor;
      [@ocaml.doc
        "The IP address type ([IPV4] or [IPV6]) and the IP address range (in CIDR notation) that \
         web requests originate from."]
  action : change_action;
      [@ocaml.doc "Specifies whether to insert or delete an IP address with [UpdateIPSet]."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Specifies the type of update to perform to an {!type-ip_set} with [UpdateIPSet]."]

type nonrec ip_set_updates = ip_set_update list [@@ocaml.doc ""]

type nonrec update_ip_set_request = {
  updates : ip_set_updates;
      [@ocaml.doc
        "An array of {!type-ip_set_update} objects that you want to insert into or delete from an \
         {!type-ip_set}. For more information, see the applicable data types:\n\n\
        \ \n\
         {ul {- {!type-ip_set_update}: Contains {!type-action} and {!type-ip_set_descriptor}} {- \
         {!type-ip_set_descriptor}: Contains [Type] and [Value]}}\n\
        \ You can insert a maximum of 1000 addresses in a single request."]
  change_token : change_token;
      [@ocaml.doc "The value returned by the most recent call to [GetChangeToken]."]
  ip_set_id : resource_id;
      [@ocaml.doc
        "The {!type-update_ip_set_request.ip_set_id} of the {!type-ip_set} that you want to \
         update. {!type-update_ip_set_request.ip_set_id} is returned by [CreateIPSet] and by \
         [ListIPSets]."]
}
[@@ocaml.doc ""]

type nonrec update_geo_match_set_response = {
  change_token : change_token option;
      [@ocaml.doc
        "The {!type-update_geo_match_set_response.change_token} that you used to submit the \
         [UpdateGeoMatchSet] request. You can also use this value to query the status of the \
         request. For more information, see [GetChangeTokenStatus]."]
}
[@@ocaml.doc ""]

type nonrec geo_match_constraint_type = Country [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec geo_match_constraint_value =
  | ZW [@ocaml.doc ""]
  | ZM [@ocaml.doc ""]
  | YE [@ocaml.doc ""]
  | EH [@ocaml.doc ""]
  | WF [@ocaml.doc ""]
  | VI [@ocaml.doc ""]
  | VG [@ocaml.doc ""]
  | VN [@ocaml.doc ""]
  | VE [@ocaml.doc ""]
  | VU [@ocaml.doc ""]
  | UZ [@ocaml.doc ""]
  | UY [@ocaml.doc ""]
  | UM [@ocaml.doc ""]
  | US [@ocaml.doc ""]
  | GB [@ocaml.doc ""]
  | AE [@ocaml.doc ""]
  | UA [@ocaml.doc ""]
  | UG [@ocaml.doc ""]
  | TV [@ocaml.doc ""]
  | TC [@ocaml.doc ""]
  | TM [@ocaml.doc ""]
  | TR [@ocaml.doc ""]
  | TN [@ocaml.doc ""]
  | TT [@ocaml.doc ""]
  | TO [@ocaml.doc ""]
  | TK [@ocaml.doc ""]
  | TG [@ocaml.doc ""]
  | TL [@ocaml.doc ""]
  | TH [@ocaml.doc ""]
  | TZ [@ocaml.doc ""]
  | TJ [@ocaml.doc ""]
  | TW [@ocaml.doc ""]
  | SY [@ocaml.doc ""]
  | CH [@ocaml.doc ""]
  | SE [@ocaml.doc ""]
  | SZ [@ocaml.doc ""]
  | SJ [@ocaml.doc ""]
  | SR [@ocaml.doc ""]
  | SD [@ocaml.doc ""]
  | LK [@ocaml.doc ""]
  | ES [@ocaml.doc ""]
  | SS [@ocaml.doc ""]
  | GS [@ocaml.doc ""]
  | ZA [@ocaml.doc ""]
  | SO [@ocaml.doc ""]
  | SB [@ocaml.doc ""]
  | SI [@ocaml.doc ""]
  | SK [@ocaml.doc ""]
  | SX [@ocaml.doc ""]
  | SG [@ocaml.doc ""]
  | SL [@ocaml.doc ""]
  | SC [@ocaml.doc ""]
  | RS [@ocaml.doc ""]
  | SN [@ocaml.doc ""]
  | SA [@ocaml.doc ""]
  | ST [@ocaml.doc ""]
  | SM [@ocaml.doc ""]
  | WS [@ocaml.doc ""]
  | VC [@ocaml.doc ""]
  | PM [@ocaml.doc ""]
  | MF [@ocaml.doc ""]
  | LC [@ocaml.doc ""]
  | KN [@ocaml.doc ""]
  | SH [@ocaml.doc ""]
  | BL [@ocaml.doc ""]
  | RW [@ocaml.doc ""]
  | RU [@ocaml.doc ""]
  | RO [@ocaml.doc ""]
  | RE [@ocaml.doc ""]
  | QA [@ocaml.doc ""]
  | PR [@ocaml.doc ""]
  | PT [@ocaml.doc ""]
  | PL [@ocaml.doc ""]
  | PN [@ocaml.doc ""]
  | PH [@ocaml.doc ""]
  | PE [@ocaml.doc ""]
  | PY [@ocaml.doc ""]
  | PG [@ocaml.doc ""]
  | PA [@ocaml.doc ""]
  | PS [@ocaml.doc ""]
  | PW [@ocaml.doc ""]
  | PK [@ocaml.doc ""]
  | OM [@ocaml.doc ""]
  | NO [@ocaml.doc ""]
  | MP [@ocaml.doc ""]
  | NF [@ocaml.doc ""]
  | NU [@ocaml.doc ""]
  | NG [@ocaml.doc ""]
  | NE [@ocaml.doc ""]
  | NI [@ocaml.doc ""]
  | NZ [@ocaml.doc ""]
  | NC [@ocaml.doc ""]
  | NL [@ocaml.doc ""]
  | NP [@ocaml.doc ""]
  | NR [@ocaml.doc ""]
  | NA [@ocaml.doc ""]
  | MM [@ocaml.doc ""]
  | MZ [@ocaml.doc ""]
  | MA [@ocaml.doc ""]
  | MS [@ocaml.doc ""]
  | ME [@ocaml.doc ""]
  | MN [@ocaml.doc ""]
  | MC [@ocaml.doc ""]
  | MD [@ocaml.doc ""]
  | FM [@ocaml.doc ""]
  | MX [@ocaml.doc ""]
  | YT [@ocaml.doc ""]
  | MU [@ocaml.doc ""]
  | MR [@ocaml.doc ""]
  | MQ [@ocaml.doc ""]
  | MH [@ocaml.doc ""]
  | MT [@ocaml.doc ""]
  | ML [@ocaml.doc ""]
  | MV [@ocaml.doc ""]
  | MY [@ocaml.doc ""]
  | MW [@ocaml.doc ""]
  | MG [@ocaml.doc ""]
  | MK [@ocaml.doc ""]
  | MO [@ocaml.doc ""]
  | LU [@ocaml.doc ""]
  | LT [@ocaml.doc ""]
  | LI [@ocaml.doc ""]
  | LY [@ocaml.doc ""]
  | LR [@ocaml.doc ""]
  | LS [@ocaml.doc ""]
  | LB [@ocaml.doc ""]
  | LV [@ocaml.doc ""]
  | LA [@ocaml.doc ""]
  | KG [@ocaml.doc ""]
  | KW [@ocaml.doc ""]
  | KR [@ocaml.doc ""]
  | KP [@ocaml.doc ""]
  | KI [@ocaml.doc ""]
  | KE [@ocaml.doc ""]
  | KZ [@ocaml.doc ""]
  | JO [@ocaml.doc ""]
  | JE [@ocaml.doc ""]
  | JP [@ocaml.doc ""]
  | JM [@ocaml.doc ""]
  | IT [@ocaml.doc ""]
  | IL [@ocaml.doc ""]
  | IM [@ocaml.doc ""]
  | IE [@ocaml.doc ""]
  | IQ [@ocaml.doc ""]
  | IR [@ocaml.doc ""]
  | ID [@ocaml.doc ""]
  | IN [@ocaml.doc ""]
  | IS [@ocaml.doc ""]
  | HU [@ocaml.doc ""]
  | HK [@ocaml.doc ""]
  | HN [@ocaml.doc ""]
  | VA [@ocaml.doc ""]
  | HM [@ocaml.doc ""]
  | HT [@ocaml.doc ""]
  | GY [@ocaml.doc ""]
  | GW [@ocaml.doc ""]
  | GN [@ocaml.doc ""]
  | GG [@ocaml.doc ""]
  | GT [@ocaml.doc ""]
  | GU [@ocaml.doc ""]
  | GP [@ocaml.doc ""]
  | GD [@ocaml.doc ""]
  | GL [@ocaml.doc ""]
  | GR [@ocaml.doc ""]
  | GI [@ocaml.doc ""]
  | GH [@ocaml.doc ""]
  | DE [@ocaml.doc ""]
  | GE [@ocaml.doc ""]
  | GM [@ocaml.doc ""]
  | GA [@ocaml.doc ""]
  | TF [@ocaml.doc ""]
  | PF [@ocaml.doc ""]
  | GF [@ocaml.doc ""]
  | FR [@ocaml.doc ""]
  | FI [@ocaml.doc ""]
  | FJ [@ocaml.doc ""]
  | FO [@ocaml.doc ""]
  | FK [@ocaml.doc ""]
  | ET [@ocaml.doc ""]
  | EE [@ocaml.doc ""]
  | ER [@ocaml.doc ""]
  | GQ [@ocaml.doc ""]
  | SV [@ocaml.doc ""]
  | EG [@ocaml.doc ""]
  | EC [@ocaml.doc ""]
  | DO [@ocaml.doc ""]
  | DM [@ocaml.doc ""]
  | DJ [@ocaml.doc ""]
  | DK [@ocaml.doc ""]
  | CZ [@ocaml.doc ""]
  | CY [@ocaml.doc ""]
  | CW [@ocaml.doc ""]
  | CU [@ocaml.doc ""]
  | HR [@ocaml.doc ""]
  | CI [@ocaml.doc ""]
  | CR [@ocaml.doc ""]
  | CK [@ocaml.doc ""]
  | CD [@ocaml.doc ""]
  | CG [@ocaml.doc ""]
  | KM [@ocaml.doc ""]
  | CO [@ocaml.doc ""]
  | CC [@ocaml.doc ""]
  | CX [@ocaml.doc ""]
  | CN [@ocaml.doc ""]
  | CL [@ocaml.doc ""]
  | TD [@ocaml.doc ""]
  | CF [@ocaml.doc ""]
  | KY [@ocaml.doc ""]
  | CV [@ocaml.doc ""]
  | CA [@ocaml.doc ""]
  | CM [@ocaml.doc ""]
  | KH [@ocaml.doc ""]
  | BI [@ocaml.doc ""]
  | BF [@ocaml.doc ""]
  | BG [@ocaml.doc ""]
  | BN [@ocaml.doc ""]
  | IO [@ocaml.doc ""]
  | BR [@ocaml.doc ""]
  | BV [@ocaml.doc ""]
  | BW [@ocaml.doc ""]
  | BA [@ocaml.doc ""]
  | BQ [@ocaml.doc ""]
  | BO [@ocaml.doc ""]
  | BT [@ocaml.doc ""]
  | BM [@ocaml.doc ""]
  | BJ [@ocaml.doc ""]
  | BZ [@ocaml.doc ""]
  | BE [@ocaml.doc ""]
  | BY [@ocaml.doc ""]
  | BB [@ocaml.doc ""]
  | BD [@ocaml.doc ""]
  | BH [@ocaml.doc ""]
  | BS [@ocaml.doc ""]
  | AZ [@ocaml.doc ""]
  | AT [@ocaml.doc ""]
  | AU [@ocaml.doc ""]
  | AW [@ocaml.doc ""]
  | AM [@ocaml.doc ""]
  | AR [@ocaml.doc ""]
  | AG [@ocaml.doc ""]
  | AQ [@ocaml.doc ""]
  | AI [@ocaml.doc ""]
  | AO [@ocaml.doc ""]
  | AD [@ocaml.doc ""]
  | AS [@ocaml.doc ""]
  | DZ [@ocaml.doc ""]
  | AL [@ocaml.doc ""]
  | AX [@ocaml.doc ""]
  | AF [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec geo_match_constraint = {
  value : geo_match_constraint_value;
      [@ocaml.doc "The country that you want AWS WAF to search for."]
  type_ : geo_match_constraint_type;
      [@ocaml.doc
        "The type of geographical area you want AWS WAF to search for. Currently {!type-country} \
         is the only valid value."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  The country from which web requests originate that you want AWS WAF to search for."]

type nonrec geo_match_set_update = {
  geo_match_constraint : geo_match_constraint;
      [@ocaml.doc
        "The country from which web requests originate that you want AWS WAF to search for."]
  action : change_action;
      [@ocaml.doc "Specifies whether to insert or delete a country with [UpdateGeoMatchSet]."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Specifies the type of update to perform to an {!type-geo_match_set} with [UpdateGeoMatchSet]."]

type nonrec geo_match_set_updates = geo_match_set_update list [@@ocaml.doc ""]

type nonrec update_geo_match_set_request = {
  updates : geo_match_set_updates;
      [@ocaml.doc
        "An array of {!type-geo_match_set_update} objects that you want to insert into or delete \
         from an {!type-geo_match_set}. For more information, see the applicable data types:\n\n\
        \ \n\
         {ul {- {!type-geo_match_set_update}: Contains {!type-action} and \
         {!type-geo_match_constraint}} {- {!type-geo_match_constraint}: Contains [Type] and \
         [Value] \n\n\
        \ You can have only one [Type] and [Value] per {!type-geo_match_constraint}. To add \
         multiple countries, include multiple {!type-geo_match_set_update} objects in your \
         request.}}"]
  change_token : change_token;
      [@ocaml.doc "The value returned by the most recent call to [GetChangeToken]."]
  geo_match_set_id : resource_id;
      [@ocaml.doc
        "The {!type-update_geo_match_set_request.geo_match_set_id} of the {!type-geo_match_set} \
         that you want to update. {!type-update_geo_match_set_request.geo_match_set_id} is \
         returned by [CreateGeoMatchSet] and by [ListGeoMatchSets]."]
}
[@@ocaml.doc ""]

type nonrec update_byte_match_set_response = {
  change_token : change_token option;
      [@ocaml.doc
        "The {!type-update_byte_match_set_response.change_token} that you used to submit the \
         [UpdateByteMatchSet] request. You can also use this value to query the status of the \
         request. For more information, see [GetChangeTokenStatus]."]
}
[@@ocaml.doc ""]

type nonrec byte_match_target_string = bytes [@@ocaml.doc ""]

type nonrec positional_constraint =
  | CONTAINS_WORD [@ocaml.doc ""]
  | CONTAINS [@ocaml.doc ""]
  | ENDS_WITH [@ocaml.doc ""]
  | STARTS_WITH [@ocaml.doc ""]
  | EXACTLY [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec byte_match_tuple = {
  positional_constraint : positional_constraint;
      [@ocaml.doc
        "Within the portion of a web request that you want to search (for example, in the query \
         string, if any), specify where you want AWS WAF to search. Valid values include the \
         following:\n\n\
        \  {b CONTAINS} \n\n\
        \ The specified part of the web request must include the value of \
         {!type-byte_match_tuple.target_string}, but the location doesn't matter.\n\n\
        \  {b CONTAINS_WORD} \n\n\
        \ The specified part of the web request must include the value of \
         {!type-byte_match_tuple.target_string}, and {!type-byte_match_tuple.target_string} must \
         contain only alphanumeric characters or underscore (A-Z, a-z, 0-9, or _). In addition, \
         {!type-byte_match_tuple.target_string} must be a word, which means one of the following:\n\n\
        \ \n\
         {ul {- {!type-byte_match_tuple.target_string} exactly matches the value of the specified \
         part of the web request, such as the value of a header.} {- \
         {!type-byte_match_tuple.target_string} is at the beginning of the specified part of the \
         web request and is followed by a character other than an alphanumeric character or \
         underscore (_), for example, [BadBot;].} {- {!type-byte_match_tuple.target_string} is at \
         the end of the specified part of the web request and is preceded by a character other \
         than an alphanumeric character or underscore (_), for example, [;BadBot].} {- \
         {!type-byte_match_tuple.target_string} is in the middle of the specified part of the web \
         request and is preceded and followed by characters other than alphanumeric characters or \
         underscore (_), for example, [-BadBot;].}}\n\
        \  {b EXACTLY} \n\n\
        \ The value of the specified part of the web request must exactly match the value of \
         {!type-byte_match_tuple.target_string}.\n\n\
        \  {b STARTS_WITH} \n\n\
        \ The value of {!type-byte_match_tuple.target_string} must appear at the beginning of the \
         specified part of the web request.\n\n\
        \  {b ENDS_WITH} \n\n\
        \ The value of {!type-byte_match_tuple.target_string} must appear at the end of the \
         specified part of the web request."]
  text_transformation : text_transformation;
      [@ocaml.doc
        "Text transformations eliminate some of the unusual formatting that attackers use in web \
         requests in an effort to bypass AWS WAF. If you specify a transformation, AWS WAF \
         performs the transformation on {!type-byte_match_tuple.field_to_match} before inspecting \
         it for a match.\n\n\
        \ You can only specify a single type of TextTransformation.\n\n\
        \  {b CMD_LINE} \n\n\
        \ When you're concerned that attackers are injecting an operating system command line \
         command and using unusual formatting to disguise some or all of the command, use this \
         option to perform the following transformations:\n\n\
        \ \n\
         {ul {- Delete the following characters: \\ \" ' ^} {- Delete spaces before the following \
         characters: / (} {- Replace the following characters with a space: , ;} {- Replace \
         multiple spaces with one space} {- Convert uppercase letters (A-Z) to lowercase (a-z)}}\n\
        \  {b COMPRESS_WHITE_SPACE} \n\n\
        \ Use this option to replace the following characters with a space character (decimal 32):\n\n\
        \ \n\
         {ul {- \\f, formfeed, decimal 12} {- \\t, tab, decimal 9} {- \\n, newline, decimal 10} {- \
         \\r, carriage return, decimal 13} {- \\v, vertical tab, decimal 11} {- non-breaking \
         space, decimal 160}}\n\
        \  [COMPRESS_WHITE_SPACE] also replaces multiple spaces with one space.\n\n\
        \  {b HTML_ENTITY_DECODE} \n\n\
        \ Use this option to replace HTML-encoded characters with unencoded characters. \
         [HTML_ENTITY_DECODE] performs the following operations:\n\n\
        \ \n\
         {ul {- Replaces [(ampersand)quot;] with [\"]} {- Replaces [(ampersand)nbsp;] with a \
         non-breaking space, decimal 160} {- Replaces [(ampersand)lt;] with a \"less than\" \
         symbol} {- Replaces [(ampersand)gt;] with [>]} {- Replaces characters that are \
         represented in hexadecimal format, [(ampersand)#xhhhh;], with the corresponding \
         characters} {- Replaces characters that are represented in decimal format, \
         [(ampersand)#nnnn;], with the corresponding characters}}\n\
        \  {b LOWERCASE} \n\n\
        \ Use this option to convert uppercase letters (A-Z) to lowercase (a-z).\n\n\
        \  {b URL_DECODE} \n\n\
        \ Use this option to decode a URL-encoded value.\n\n\
        \  {b NONE} \n\n\
        \ Specify [NONE] if you don't want to perform any text transformations."]
  target_string : byte_match_target_string;
      [@ocaml.doc
        "The value that you want AWS WAF to search for. AWS WAF searches for the specified string \
         in the part of web requests that you specified in \
         {!type-byte_match_tuple.field_to_match}. The maximum length of the value is 50 bytes.\n\n\
        \ Valid values depend on the values that you specified for \
         {!type-byte_match_tuple.field_to_match}:\n\n\
        \ \n\
         {ul {- [HEADER]: The value that you want AWS WAF to search for in the request header that \
         you specified in {!type-byte_match_tuple.field_to_match}, for example, the value of the \
         [User-Agent] or [Referer] header.} {- [METHOD]: The HTTP method, which indicates the type \
         of operation specified in the request. CloudFront supports the following methods: \
         [DELETE], [GET], [HEAD], [OPTIONS], [PATCH], [POST], and [PUT].} {- [QUERY_STRING]: The \
         value that you want AWS WAF to search for in the query string, which is the part of a URL \
         that appears after a [?] character.} {- [URI]: The value that you want AWS WAF to search \
         for in the part of a URL that identifies a resource, for example, \
         [/images/daily-ad.jpg].} {- [BODY]: The part of a request that contains any additional \
         data that you want to send to your web server as the HTTP request body, such as data from \
         a form. The request body immediately follows the request headers. Note that only the \
         first [8192] bytes of the request body are forwarded to AWS WAF for inspection. To allow \
         or block requests based on the length of the body, you can create a size constraint set. \
         For more information, see [CreateSizeConstraintSet].} {- [SINGLE_QUERY_ARG]: The \
         parameter in the query string that you will inspect, such as {i UserName} or {i \
         SalesRegion}. The maximum length for [SINGLE_QUERY_ARG] is 30 characters.} {- \
         [ALL_QUERY_ARGS]: Similar to [SINGLE_QUERY_ARG], but instead of inspecting a single \
         parameter, AWS WAF inspects all parameters within the query string for the value or regex \
         pattern that you specify in {!type-byte_match_tuple.target_string}.}}\n\
        \ If {!type-byte_match_tuple.target_string} includes alphabetic characters A-Z and a-z, \
         note that the value is case sensitive.\n\n\
        \  {b If you're using the AWS WAF API} \n\n\
        \ Specify a base64-encoded version of the value. The maximum length of the value before \
         you base64-encode it is 50 bytes.\n\n\
        \ For example, suppose the value of [Type] is [HEADER] and the value of [Data] is \
         [User-Agent]. If you want to search the [User-Agent] header for the value [BadBot], you \
         base64-encode [BadBot] using MIME base64-encoding and include the resulting value, \
         [QmFkQm90], in the value of {!type-byte_match_tuple.target_string}.\n\n\
        \  {b If you're using the AWS CLI or one of the AWS SDKs} \n\n\
        \ The value that you want AWS WAF to search for. The SDK automatically base64 encodes the \
         value."]
  field_to_match : field_to_match;
      [@ocaml.doc
        "The part of a web request that you want AWS WAF to search, such as a specified header or \
         a query string. For more information, see {!type-byte_match_tuple.field_to_match}."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  The bytes (typically a string that corresponds with ASCII characters) that you want AWS WAF \
   to search for in web requests, the location in requests that you want AWS WAF to search, and \
   other settings."]

type nonrec byte_match_set_update = {
  byte_match_tuple : byte_match_tuple;
      [@ocaml.doc
        "Information about the part of a web request that you want AWS WAF to inspect and the \
         value that you want AWS WAF to search for. If you specify [DELETE] for the value of \
         {!type-byte_match_set_update.action}, the {!type-byte_match_set_update.byte_match_tuple} \
         values must exactly match the values in the \
         {!type-byte_match_set_update.byte_match_tuple} that you want to delete from the \
         {!type-byte_match_set}."]
  action : change_action;
      [@ocaml.doc
        "Specifies whether to insert or delete a {!type-byte_match_set_update.byte_match_tuple}."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  In an [UpdateByteMatchSet] request, {!type-byte_match_set_update} specifies whether to insert \
   or delete a {!type-byte_match_set_update.byte_match_tuple} and includes the settings for the \
   {!type-byte_match_set_update.byte_match_tuple}."]

type nonrec byte_match_set_updates = byte_match_set_update list [@@ocaml.doc ""]

type nonrec update_byte_match_set_request = {
  updates : byte_match_set_updates;
      [@ocaml.doc
        "An array of {!type-byte_match_set_update} objects that you want to insert into or delete \
         from a {!type-byte_match_set}. For more information, see the applicable data types:\n\n\
        \ \n\
         {ul {- {!type-byte_match_set_update}: Contains {!type-action} and \
         {!type-byte_match_tuple}} {- {!type-byte_match_tuple}: Contains {!type-field_to_match}, \
         {!type-positional_constraint}, [TargetString], and {!type-text_transformation}} {- \
         {!type-field_to_match}: Contains [Data] and [Type]}}"]
  change_token : change_token;
      [@ocaml.doc "The value returned by the most recent call to [GetChangeToken]."]
  byte_match_set_id : resource_id;
      [@ocaml.doc
        "The {!type-update_byte_match_set_request.byte_match_set_id} of the {!type-byte_match_set} \
         that you want to update. {!type-update_byte_match_set_request.byte_match_set_id} is \
         returned by [CreateByteMatchSet] and by [ListByteMatchSets]."]
}
[@@ocaml.doc ""]

type nonrec untag_resource_response = unit [@@ocaml.doc ""]

type nonrec tag_key = string [@@ocaml.doc ""]

type nonrec tag_key_list = tag_key list [@@ocaml.doc ""]

type nonrec untag_resource_request = {
  tag_keys : tag_key_list; [@ocaml.doc ""]
  resource_ar_n : resource_arn; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec uri_string = string [@@ocaml.doc ""]

type nonrec timestamp = Smaws_Lib.CoreTypes.Timestamp.t [@@ocaml.doc ""]

type nonrec time_window = {
  end_time : timestamp;
      [@ocaml.doc
        "The end of the time range from which you want [GetSampledRequests] to return a sample of \
         the requests that your AWS resource received. You must specify the date and time in \
         Coordinated Universal Time (UTC) format. UTC format includes the special designator, [Z]. \
         For example, [\"2016-09-27T14:50Z\"]. You can specify any time range in the previous \
         three hours."]
  start_time : timestamp;
      [@ocaml.doc
        "The beginning of the time range from which you want [GetSampledRequests] to return a \
         sample of the requests that your AWS resource received. You must specify the date and \
         time in Coordinated Universal Time (UTC) format. UTC format includes the special \
         designator, [Z]. For example, [\"2016-09-27T14:50Z\"]. You can specify any time range in \
         the previous three hours."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  In a [GetSampledRequests] request, the {!type-time_window.start_time} and \
   {!type-time_window.end_time} objects specify the time range for which you want AWS WAF to \
   return a sample of web requests.\n\n\
  \ You must specify the times in Coordinated Universal Time (UTC) format. UTC format includes the \
   special designator, [Z]. For example, [\"2016-09-27T14:50Z\"]. \n\n\
  \ In a [GetSampledRequests] response, the {!type-time_window.start_time} and \
   {!type-time_window.end_time} objects specify the time range for which AWS WAF actually returned \
   a sample of web requests. AWS WAF gets the specified number of requests from among the first \
   5,000 requests that your AWS resource receives during the specified time period. If your \
   resource receives more than 5,000 requests during that period, AWS WAF stops sampling after the \
   5,000th request. In that case, {!type-time_window.end_time} is the time that AWS WAF received \
   the 5,000th request."]

type nonrec tag_value = string [@@ocaml.doc ""]

type nonrec tag_resource_response = unit [@@ocaml.doc ""]

type nonrec tag = { value : tag_value; [@ocaml.doc ""] key : tag_key [@ocaml.doc ""] }
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  A tag associated with an AWS resource. Tags are key:value pairs that you can use to \
   categorize and manage your resources, for purposes like billing. For example, you might set the \
   tag key to \"customer\" and the value to the customer name or ID. You can specify one or more \
   tags to add to each AWS resource, up to 50 tags for a resource.\n\n\
  \ Tagging is only available through the API, SDKs, and CLI. You can't manage or view tags \
   through the AWS WAF Classic console. You can tag the AWS resources that you manage through AWS \
   WAF Classic: web ACLs, rule groups, and rules."]

type nonrec tag_list = tag list [@@ocaml.doc ""]

type nonrec tag_resource_request = {
  tags : tag_list; [@ocaml.doc ""]
  resource_ar_n : resource_arn; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec tag_info_for_resource = {
  tag_list : tag_list option; [@ocaml.doc ""]
  resource_ar_n : resource_arn option; [@ocaml.doc ""]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Information for a tag associated with an AWS resource. Tags are key:value pairs that you can \
   use to categorize and manage your resources, for purposes like billing. For example, you might \
   set the tag key to \"customer\" and the value to the customer name or ID. You can specify one \
   or more tags to add to each AWS resource, up to 50 tags for a resource.\n\n\
  \ Tagging is only available through the API, SDKs, and CLI. You can't manage or view tags \
   through the AWS WAF Classic console. You can tag the AWS resources that you manage through AWS \
   WAF Classic: web ACLs, rule groups, and rules."]

type nonrec subscribed_rule_group_summary = {
  metric_name : metric_name;
      [@ocaml.doc
        "A friendly name or description for the metrics for this {!type-rule_group}. The name can \
         contain only alphanumeric characters (A-Z, a-z, 0-9), with maximum length 128 and minimum \
         length one. It can't contain whitespace or metric names reserved for AWS WAF, including \
         \"All\" and \"Default_Action.\" You can't change the name of the metric after you create \
         the {!type-rule_group}."]
  name : resource_name;
      [@ocaml.doc
        "A friendly name or description of the {!type-rule_group}. You can't change the name of a \
         {!type-rule_group} after you create it."]
  rule_group_id : resource_id; [@ocaml.doc "A unique identifier for a {!type-rule_group}."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  A summary of the rule groups you are subscribed to."]

type nonrec subscribed_rule_group_summaries = subscribed_rule_group_summary list [@@ocaml.doc ""]

type nonrec sql_injection_match_tuples = sql_injection_match_tuple list [@@ocaml.doc ""]

type nonrec sql_injection_match_set_summary = {
  name : resource_name;
      [@ocaml.doc "The name of the {!type-sql_injection_match_set}, if any, specified by [Id]."]
  sql_injection_match_set_id : resource_id;
      [@ocaml.doc
        "A unique identifier for a {!type-sql_injection_match_set}. You use \
         {!type-sql_injection_match_set_summary.sql_injection_match_set_id} to get information \
         about a {!type-sql_injection_match_set} (see [GetSqlInjectionMatchSet]), update a \
         {!type-sql_injection_match_set} (see [UpdateSqlInjectionMatchSet]), insert a \
         {!type-sql_injection_match_set} into a {!type-rule} or delete one from a {!type-rule} \
         (see [UpdateRule]), and delete a {!type-sql_injection_match_set} from AWS WAF (see \
         [DeleteSqlInjectionMatchSet]).\n\n\
        \  {!type-sql_injection_match_set_summary.sql_injection_match_set_id} is returned by \
         [CreateSqlInjectionMatchSet] and by [ListSqlInjectionMatchSets]."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  The [Id] and {!type-sql_injection_match_set_summary.name} of a \
   {!type-sql_injection_match_set}."]

type nonrec sql_injection_match_set_summaries = sql_injection_match_set_summary list
[@@ocaml.doc ""]

type nonrec sql_injection_match_set = {
  sql_injection_match_tuples : sql_injection_match_tuples;
      [@ocaml.doc
        "Specifies the parts of web requests that you want to inspect for snippets of malicious \
         SQL code."]
  name : resource_name option;
      [@ocaml.doc "The name, if any, of the {!type-sql_injection_match_set}."]
  sql_injection_match_set_id : resource_id;
      [@ocaml.doc
        "A unique identifier for a {!type-sql_injection_match_set}. You use \
         {!type-sql_injection_match_set.sql_injection_match_set_id} to get information about a \
         {!type-sql_injection_match_set} (see [GetSqlInjectionMatchSet]), update a \
         {!type-sql_injection_match_set} (see [UpdateSqlInjectionMatchSet]), insert a \
         {!type-sql_injection_match_set} into a {!type-rule} or delete one from a {!type-rule} \
         (see [UpdateRule]), and delete a {!type-sql_injection_match_set} from AWS WAF (see \
         [DeleteSqlInjectionMatchSet]).\n\n\
        \  {!type-sql_injection_match_set.sql_injection_match_set_id} is returned by \
         [CreateSqlInjectionMatchSet] and by [ListSqlInjectionMatchSets]."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  A complex type that contains {!type-sql_injection_match_tuple} objects, which specify the \
   parts of web requests that you want AWS WAF to inspect for snippets of malicious SQL code and, \
   if you want AWS WAF to inspect a header, the name of the header. If a \
   {!type-sql_injection_match_set} contains more than one {!type-sql_injection_match_tuple} \
   object, a request needs to include snippets of SQL code in only one of the specified parts of \
   the request to be considered a match."]

type nonrec size_constraints = size_constraint list [@@ocaml.doc ""]

type nonrec size_constraint_set_summary = {
  name : resource_name; [@ocaml.doc "The name of the {!type-size_constraint_set}, if any."]
  size_constraint_set_id : resource_id;
      [@ocaml.doc
        "A unique identifier for a {!type-size_constraint_set}. You use \
         {!type-size_constraint_set_summary.size_constraint_set_id} to get information about a \
         {!type-size_constraint_set} (see [GetSizeConstraintSet]), update a \
         {!type-size_constraint_set} (see [UpdateSizeConstraintSet]), insert a \
         {!type-size_constraint_set} into a {!type-rule} or delete one from a {!type-rule} (see \
         [UpdateRule]), and delete a {!type-size_constraint_set} from AWS WAF (see \
         [DeleteSizeConstraintSet]).\n\n\
        \  {!type-size_constraint_set_summary.size_constraint_set_id} is returned by \
         [CreateSizeConstraintSet] and by [ListSizeConstraintSets]."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  The [Id] and {!type-size_constraint_set_summary.name} of a {!type-size_constraint_set}."]

type nonrec size_constraint_set_summaries = size_constraint_set_summary list [@@ocaml.doc ""]

type nonrec size_constraint_set = {
  size_constraints : size_constraints;
      [@ocaml.doc "Specifies the parts of web requests that you want to inspect the size of."]
  name : resource_name option; [@ocaml.doc "The name, if any, of the {!type-size_constraint_set}."]
  size_constraint_set_id : resource_id;
      [@ocaml.doc
        "A unique identifier for a {!type-size_constraint_set}. You use \
         {!type-size_constraint_set.size_constraint_set_id} to get information about a \
         {!type-size_constraint_set} (see [GetSizeConstraintSet]), update a \
         {!type-size_constraint_set} (see [UpdateSizeConstraintSet]), insert a \
         {!type-size_constraint_set} into a {!type-rule} or delete one from a {!type-rule} (see \
         [UpdateRule]), and delete a {!type-size_constraint_set} from AWS WAF (see \
         [DeleteSizeConstraintSet]).\n\n\
        \  {!type-size_constraint_set.size_constraint_set_id} is returned by \
         [CreateSizeConstraintSet] and by [ListSizeConstraintSets]."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  A complex type that contains {!type-size_constraint} objects, which specify the parts of web \
   requests that you want AWS WAF to inspect the size of. If a {!type-size_constraint_set} \
   contains more than one {!type-size_constraint} object, a request only needs to match one \
   constraint to be considered a match."]

type nonrec ip_string = string [@@ocaml.doc ""]

type nonrec country = string [@@ocaml.doc ""]

type nonrec http_method = string [@@ocaml.doc ""]

type nonrec http_version = string [@@ocaml.doc ""]

type nonrec header_name = string [@@ocaml.doc ""]

type nonrec header_value = string [@@ocaml.doc ""]

type nonrec http_header = {
  value : header_value option;
      [@ocaml.doc "The value of one of the headers in the sampled web request."]
  name : header_name option;
      [@ocaml.doc "The name of one of the headers in the sampled web request."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  The response from a [GetSampledRequests] request includes an {!type-http_header} complex type \
   that appears as [Headers] in the response syntax. {!type-http_header} contains the names and \
   values of all of the headers that appear in one of the web requests that were returned by \
   [GetSampledRequests]."]

type nonrec http_headers = http_header list [@@ocaml.doc ""]

type nonrec http_request = {
  headers : http_headers option;
      [@ocaml.doc
        "A complex type that contains two values for each header in the sampled web request: the \
         name of the header and the value of the header."]
  http_version : http_version option;
      [@ocaml.doc "The HTTP version specified in the sampled web request, for example, [HTTP/1.1]."]
  method_ : http_method option;
      [@ocaml.doc
        "The HTTP method specified in the sampled web request. CloudFront supports the following \
         methods: [DELETE], [GET], [HEAD], [OPTIONS], [PATCH], [POST], and [PUT]."]
  ur_i : uri_string option;
      [@ocaml.doc
        "The part of a web request that identifies the resource, for example, \
         [/images/daily-ad.jpg]."]
  country : country option;
      [@ocaml.doc
        "The two-letter country code for the country that the request originated from. For a \
         current list of country codes, see the Wikipedia entry {{: \
         https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2 }ISO 3166-1 alpha-2}."]
  client_i_p : ip_string option;
      [@ocaml.doc
        "The IP address that the request originated from. If the {!type-web_ac_l} is associated \
         with a CloudFront distribution, this is the value of one of the following fields in \
         CloudFront access logs:\n\n\
        \ \n\
         {ul {- [c-ip], if the viewer did not use an HTTP proxy or a load balancer to send the \
         request} {- [x-forwarded-for], if the viewer did use an HTTP proxy or a load balancer to \
         send the request}}"]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  The response from a [GetSampledRequests] request includes an {!type-http_request} complex \
   type that appears as [Request] in the response syntax. {!type-http_request} contains \
   information about one of the web requests that were returned by [GetSampledRequests]."]

type nonrec sample_weight = Smaws_Lib.CoreTypes.Int64.t [@@ocaml.doc ""]

type nonrec action = string [@@ocaml.doc ""]

type nonrec sampled_http_request = {
  rule_within_rule_group : resource_id option;
      [@ocaml.doc
        "This value is returned if the [GetSampledRequests] request specifies the ID of a \
         {!type-rule_group} rather than the ID of an individual rule. \
         {!type-sampled_http_request.rule_within_rule_group} is the rule within the specified \
         {!type-rule_group} that matched the request listed in the response."]
  action : action option;
      [@ocaml.doc
        "The action for the {!type-rule} that the request matched: [ALLOW], [BLOCK], or [COUNT]."]
  timestamp : timestamp option;
      [@ocaml.doc
        "The time at which AWS WAF received the request from your AWS resource, in Unix time \
         format (in seconds)."]
  weight : sample_weight;
      [@ocaml.doc
        "A value that indicates how one result in the response relates proportionally to other \
         results in the response. A result that has a weight of [2] represents roughly twice as \
         many CloudFront web requests as a result that has a weight of [1]."]
  request : http_request;
      [@ocaml.doc "A complex type that contains detailed information about the request."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  The response from a [GetSampledRequests] request includes a {!type-sampled_http_requests} \
   complex type that appears as [SampledRequests] in the response syntax. \
   {!type-sampled_http_requests} contains one {!type-sampled_http_request} object for each web \
   request that is returned by [GetSampledRequests]."]

type nonrec sampled_http_requests = sampled_http_request list [@@ocaml.doc ""]

type nonrec s3_object_url = string [@@ocaml.doc ""]

type nonrec s3_bucket_name = string [@@ocaml.doc ""]

type nonrec rule_summary = {
  name : resource_name;
      [@ocaml.doc
        "A friendly name or description of the {!type-rule}. You can't change the name of a \
         {!type-rule} after you create it."]
  rule_id : resource_id;
      [@ocaml.doc
        "A unique identifier for a {!type-rule}. You use {!type-rule_summary.rule_id} to get more \
         information about a {!type-rule} (see [GetRule]), update a {!type-rule} (see \
         [UpdateRule]), insert a {!type-rule} into a {!type-web_ac_l} or delete one from a \
         {!type-web_ac_l} (see [UpdateWebACL]), or delete a {!type-rule} from AWS WAF (see \
         [DeleteRule]).\n\n\
        \  {!type-rule_summary.rule_id} is returned by [CreateRule] and by [ListRules]."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Contains the identifier and the friendly name or description of the {!type-rule}."]

type nonrec rule_summaries = rule_summary list [@@ocaml.doc ""]

type nonrec rule_group_summary = {
  name : resource_name;
      [@ocaml.doc
        "A friendly name or description of the {!type-rule_group}. You can't change the name of a \
         {!type-rule_group} after you create it."]
  rule_group_id : resource_id;
      [@ocaml.doc
        "A unique identifier for a {!type-rule_group}. You use \
         {!type-rule_group_summary.rule_group_id} to get more information about a \
         {!type-rule_group} (see [GetRuleGroup]), update a {!type-rule_group} (see \
         [UpdateRuleGroup]), insert a {!type-rule_group} into a {!type-web_ac_l} or delete one \
         from a {!type-web_ac_l} (see [UpdateWebACL]), or delete a {!type-rule_group} from AWS WAF \
         (see [DeleteRuleGroup]).\n\n\
        \  {!type-rule_group_summary.rule_group_id} is returned by [CreateRuleGroup] and by \
         [ListRuleGroups]."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Contains the identifier and the friendly name or description of the {!type-rule_group}."]

type nonrec rule_group_summaries = rule_group_summary list [@@ocaml.doc ""]

type nonrec rule_group = {
  metric_name : metric_name option;
      [@ocaml.doc
        "A friendly name or description for the metrics for this {!type-rule_group}. The name can \
         contain only alphanumeric characters (A-Z, a-z, 0-9), with maximum length 128 and minimum \
         length one. It can't contain whitespace or metric names reserved for AWS WAF, including \
         \"All\" and \"Default_Action.\" You can't change the name of the metric after you create \
         the {!type-rule_group}."]
  name : resource_name option;
      [@ocaml.doc
        "The friendly name or description for the {!type-rule_group}. You can't change the name of \
         a {!type-rule_group} after you create it."]
  rule_group_id : resource_id;
      [@ocaml.doc
        "A unique identifier for a {!type-rule_group}. You use {!type-rule_group.rule_group_id} to \
         get more information about a {!type-rule_group} (see [GetRuleGroup]), update a \
         {!type-rule_group} (see [UpdateRuleGroup]), insert a {!type-rule_group} into a \
         {!type-web_ac_l} or delete a one from a {!type-web_ac_l} (see [UpdateWebACL]), or delete \
         a {!type-rule_group} from AWS WAF (see [DeleteRuleGroup]).\n\n\
        \  {!type-rule_group.rule_group_id} is returned by [CreateRuleGroup] and by \
         [ListRuleGroups]."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  A collection of predefined rules that you can add to a web ACL.\n\n\
  \ Rule groups are subject to the following limits:\n\n\
  \ \n\
   {ul {- Three rule groups per account. You can request an increase to this limit by contacting \
   customer support.} {- One rule group per web ACL.} {- Ten rules per rule group.}}"]

type nonrec predicates = predicate list [@@ocaml.doc ""]

type nonrec rule = {
  predicates : predicates;
      [@ocaml.doc
        "The {!type-rule.predicates} object contains one {!type-predicate} element for each \
         {!type-byte_match_set}, {!type-ip_set}, or {!type-sql_injection_match_set} object that \
         you want to include in a {!type-rule}."]
  metric_name : metric_name option;
      [@ocaml.doc
        "A friendly name or description for the metrics for this {!type-rule}. The name can \
         contain only alphanumeric characters (A-Z, a-z, 0-9), with maximum length 128 and minimum \
         length one. It can't contain whitespace or metric names reserved for AWS WAF, including \
         \"All\" and \"Default_Action.\" You can't change {!type-rule.metric_name} after you \
         create the {!type-rule}."]
  name : resource_name option;
      [@ocaml.doc
        "The friendly name or description for the {!type-rule}. You can't change the name of a \
         {!type-rule} after you create it."]
  rule_id : resource_id;
      [@ocaml.doc
        "A unique identifier for a {!type-rule}. You use {!type-rule.rule_id} to get more \
         information about a {!type-rule} (see [GetRule]), update a {!type-rule} (see \
         [UpdateRule]), insert a {!type-rule} into a {!type-web_ac_l} or delete a one from a \
         {!type-web_ac_l} (see [UpdateWebACL]), or delete a {!type-rule} from AWS WAF (see \
         [DeleteRule]).\n\n\
        \  {!type-rule.rule_id} is returned by [CreateRule] and by [ListRules]."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  A combination of {!type-byte_match_set}, {!type-ip_set}, and/or \
   {!type-sql_injection_match_set} objects that identify the web requests that you want to allow, \
   block, or count. For example, you might create a {!type-rule} that includes the following \
   predicates:\n\n\
  \ \n\
   {ul {- An {!type-ip_set} that causes AWS WAF to search for web requests that originate from the \
   IP address [192.0.2.44]} {- A {!type-byte_match_set} that causes AWS WAF to search for web \
   requests for which the value of the [User-Agent] header is [BadBot].}}\n\
  \ To match the settings in this {!type-rule}, a request must originate from [192.0.2.44] AND \
   include a [User-Agent] header for which the value is [BadBot]."]

type nonrec resource_type =
  | API_GATEWAY [@ocaml.doc ""]
  | APPLICATION_LOAD_BALANCER [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec resource_arns = resource_arn list [@@ocaml.doc ""]

type nonrec regex_pattern_strings = regex_pattern_string list [@@ocaml.doc ""]

type nonrec regex_pattern_set_summary = {
  name : resource_name;
      [@ocaml.doc
        "A friendly name or description of the {!type-regex_pattern_set}. You can't change \
         {!type-regex_pattern_set_summary.name} after you create a {!type-regex_pattern_set}."]
  regex_pattern_set_id : resource_id;
      [@ocaml.doc
        "The {!type-regex_pattern_set_summary.regex_pattern_set_id} for a \
         {!type-regex_pattern_set}. You use {!type-regex_pattern_set_summary.regex_pattern_set_id} \
         to get information about a {!type-regex_pattern_set}, update a {!type-regex_pattern_set}, \
         remove a {!type-regex_pattern_set} from a {!type-regex_match_set}, and delete a \
         {!type-regex_pattern_set} from AWS WAF.\n\n\
        \  {!type-regex_pattern_set_summary.regex_pattern_set_id} is returned by \
         [CreateRegexPatternSet] and by [ListRegexPatternSets]."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Returned by [ListRegexPatternSets]. Each {!type-regex_pattern_set_summary} object includes \
   the {!type-regex_pattern_set_summary.name} and \
   {!type-regex_pattern_set_summary.regex_pattern_set_id} for one {!type-regex_pattern_set}."]

type nonrec regex_pattern_set_summaries = regex_pattern_set_summary list [@@ocaml.doc ""]

type nonrec regex_pattern_set = {
  regex_pattern_strings : regex_pattern_strings;
      [@ocaml.doc
        "Specifies the regular expression (regex) patterns that you want AWS WAF to search for, \
         such as [B\\[a@\\]dB\\[o0\\]t]."]
  name : resource_name option;
      [@ocaml.doc
        "A friendly name or description of the {!type-regex_pattern_set}. You can't change \
         {!type-regex_pattern_set.name} after you create a {!type-regex_pattern_set}."]
  regex_pattern_set_id : resource_id;
      [@ocaml.doc
        "The identifier for the {!type-regex_pattern_set}. You use \
         {!type-regex_pattern_set.regex_pattern_set_id} to get information about a \
         {!type-regex_pattern_set}, update a {!type-regex_pattern_set}, remove a \
         {!type-regex_pattern_set} from a {!type-regex_match_set}, and delete a \
         {!type-regex_pattern_set} from AWS WAF.\n\n\
        \  [RegexMatchSetId] is returned by [CreateRegexPatternSet] and by [ListRegexPatternSets]."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  The {!type-regex_pattern_set} specifies the regular expression (regex) pattern that you want \
   AWS WAF to search for, such as [B\\[a@\\]dB\\[o0\\]t]. You can then configure AWS WAF to reject \
   those requests."]

type nonrec regex_match_tuples = regex_match_tuple list [@@ocaml.doc ""]

type nonrec regex_match_set_summary = {
  name : resource_name;
      [@ocaml.doc
        "A friendly name or description of the {!type-regex_match_set}. You can't change \
         {!type-regex_match_set_summary.name} after you create a {!type-regex_match_set}."]
  regex_match_set_id : resource_id;
      [@ocaml.doc
        "The {!type-regex_match_set_summary.regex_match_set_id} for a {!type-regex_match_set}. You \
         use {!type-regex_match_set_summary.regex_match_set_id} to get information about a \
         {!type-regex_match_set}, update a {!type-regex_match_set}, remove a \
         {!type-regex_match_set} from a {!type-rule}, and delete a {!type-regex_match_set} from \
         AWS WAF.\n\n\
        \  {!type-regex_match_set_summary.regex_match_set_id} is returned by [CreateRegexMatchSet] \
         and by [ListRegexMatchSets]."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Returned by [ListRegexMatchSets]. Each {!type-regex_match_set_summary} object includes the \
   {!type-regex_match_set_summary.name} and {!type-regex_match_set_summary.regex_match_set_id} for \
   one {!type-regex_match_set}."]

type nonrec regex_match_set_summaries = regex_match_set_summary list [@@ocaml.doc ""]

type nonrec regex_match_set = {
  regex_match_tuples : regex_match_tuples option;
      [@ocaml.doc
        "Contains an array of {!type-regex_match_tuple} objects. Each {!type-regex_match_tuple} \
         object contains: \n\n\
        \ \n\
         {ul {- The part of a web request that you want AWS WAF to inspect, such as a query string \
         or the value of the [User-Agent] header.} {- The identifier of the pattern (a regular \
         expression) that you want AWS WAF to look for. For more information, see \
         {!type-regex_pattern_set}.} {- Whether to perform any conversions on the request, such as \
         converting it to lowercase, before inspecting it for the specified string.}}"]
  name : resource_name option;
      [@ocaml.doc
        "A friendly name or description of the {!type-regex_match_set}. You can't change \
         {!type-regex_match_set.name} after you create a {!type-regex_match_set}."]
  regex_match_set_id : resource_id option;
      [@ocaml.doc
        "The {!type-regex_match_set.regex_match_set_id} for a {!type-regex_match_set}. You use \
         {!type-regex_match_set.regex_match_set_id} to get information about a \
         {!type-regex_match_set} (see [GetRegexMatchSet]), update a {!type-regex_match_set} (see \
         [UpdateRegexMatchSet]), insert a {!type-regex_match_set} into a {!type-rule} or delete \
         one from a {!type-rule} (see [UpdateRule]), and delete a {!type-regex_match_set} from AWS \
         WAF (see [DeleteRegexMatchSet]).\n\n\
        \  {!type-regex_match_set.regex_match_set_id} is returned by [CreateRegexMatchSet] and by \
         [ListRegexMatchSets]."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  In a [GetRegexMatchSet] request, {!type-regex_match_set} is a complex type that contains the \
   {!type-regex_match_set.regex_match_set_id} and {!type-regex_match_set.name} of a \
   {!type-regex_match_set}, and the values that you specified when you updated the \
   {!type-regex_match_set}.\n\n\
  \  The values are contained in a {!type-regex_match_tuple} object, which specify the parts of \
   web requests that you want AWS WAF to inspect and the values that you want AWS WAF to search \
   for. If a {!type-regex_match_set} contains more than one {!type-regex_match_tuple} object, a \
   request needs to match the settings in only one {!type-byte_match_tuple} to be considered a \
   match."]

type nonrec redacted_fields = field_to_match list [@@ocaml.doc ""]

type nonrec rate_key = IP [@ocaml.doc ""] [@@ocaml.doc ""]

type nonrec rate_based_rule = {
  rate_limit : rate_limit;
      [@ocaml.doc
        "The maximum number of requests, which have an identical value in the field specified by \
         the {!type-rate_based_rule.rate_key}, allowed in a five-minute period. If the number of \
         requests exceeds the {!type-rate_based_rule.rate_limit} and the other predicates \
         specified in the rule are also met, AWS WAF triggers the action that is specified for \
         this rule."]
  rate_key : rate_key;
      [@ocaml.doc
        "The field that AWS WAF uses to determine if requests are likely arriving from single \
         source and thus subject to rate monitoring. The only valid value for \
         {!type-rate_based_rule.rate_key} is [IP]. [IP] indicates that requests arriving from the \
         same IP address are subject to the {!type-rate_based_rule.rate_limit} that is specified \
         in the {!type-rate_based_rule}."]
  match_predicates : predicates;
      [@ocaml.doc
        "The {!type-predicates} object contains one {!type-predicate} element for each \
         {!type-byte_match_set}, {!type-ip_set}, or {!type-sql_injection_match_set} object that \
         you want to include in a {!type-rate_based_rule}."]
  metric_name : metric_name option;
      [@ocaml.doc
        "A friendly name or description for the metrics for a {!type-rate_based_rule}. The name \
         can contain only alphanumeric characters (A-Z, a-z, 0-9), with maximum length 128 and \
         minimum length one. It can't contain whitespace or metric names reserved for AWS WAF, \
         including \"All\" and \"Default_Action.\" You can't change the name of the metric after \
         you create the {!type-rate_based_rule}."]
  name : resource_name option;
      [@ocaml.doc
        "A friendly name or description for a {!type-rate_based_rule}. You can't change the name \
         of a {!type-rate_based_rule} after you create it."]
  rule_id : resource_id;
      [@ocaml.doc
        "A unique identifier for a {!type-rate_based_rule}. You use \
         {!type-rate_based_rule.rule_id} to get more information about a {!type-rate_based_rule} \
         (see [GetRateBasedRule]), update a {!type-rate_based_rule} (see [UpdateRateBasedRule]), \
         insert a {!type-rate_based_rule} into a {!type-web_ac_l} or delete one from a \
         {!type-web_ac_l} (see [UpdateWebACL]), or delete a {!type-rate_based_rule} from AWS WAF \
         (see [DeleteRateBasedRule])."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  A {!type-rate_based_rule} is identical to a regular {!type-rule}, with one addition: a \
   {!type-rate_based_rule} counts the number of requests that arrive from a specified IP address \
   every five minutes. For example, based on recent requests that you've seen from an attacker, \
   you might create a {!type-rate_based_rule} that includes the following conditions: \n\n\
  \ \n\
   {ul {- The requests come from 192.0.2.44.} {- They contain the value [BadBot] in the \
   [User-Agent] header.}}\n\
  \ In the rule, you also define the rate limit as 1,000.\n\n\
  \ Requests that meet both of these conditions and exceed 1,000 requests every five minutes \
   trigger the rule's action (block or count), which is defined in the web ACL."]

type nonrec put_permission_policy_response = unit [@@ocaml.doc ""]

type nonrec policy_string = string [@@ocaml.doc ""]

type nonrec put_permission_policy_request = {
  policy : policy_string; [@ocaml.doc "The policy to attach to the specified RuleGroup."]
  resource_arn : resource_arn;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the RuleGroup to which you want to attach the policy."]
}
[@@ocaml.doc ""]

type nonrec log_destination_configs = resource_arn list [@@ocaml.doc ""]

type nonrec logging_configuration = {
  redacted_fields : redacted_fields option;
      [@ocaml.doc
        "The parts of the request that you want redacted from the logs. For example, if you redact \
         the cookie field, the cookie field in the firehose will be [xxx]."]
  log_destination_configs : log_destination_configs;
      [@ocaml.doc "An array of Amazon Kinesis Data Firehose ARNs."]
  resource_arn : resource_arn;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the web ACL that you want to associate with \
         {!type-logging_configuration.log_destination_configs}."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  The Amazon Kinesis Data Firehose, {!type-logging_configuration.redacted_fields} information, \
   and the web ACL Amazon Resource Name (ARN)."]

type nonrec put_logging_configuration_response = {
  logging_configuration : logging_configuration option;
      [@ocaml.doc
        "The {!type-put_logging_configuration_response.logging_configuration} that you submitted \
         in the request."]
}
[@@ocaml.doc ""]

type nonrec put_logging_configuration_request = {
  logging_configuration : logging_configuration;
      [@ocaml.doc
        "The Amazon Kinesis Data Firehose that contains the inspected traffic information, the \
         redacted fields details, and the Amazon Resource Name (ARN) of the web ACL to monitor.\n\n\
        \  When specifying [Type] in {!type-redacted_fields}, you must use one of the following \
         values: [URI], [QUERY_STRING], [HEADER], or [METHOD]."]
}
[@@ocaml.doc ""]

type nonrec population_size = Smaws_Lib.CoreTypes.Int64.t [@@ocaml.doc ""]

type nonrec pagination_limit = int [@@ocaml.doc ""]

type nonrec next_marker = string [@@ocaml.doc ""]

type nonrec managed_key = string [@@ocaml.doc ""]

type nonrec managed_keys = managed_key list [@@ocaml.doc ""]

type nonrec logging_configurations = logging_configuration list [@@ocaml.doc ""]

type nonrec list_xss_match_sets_response = {
  xss_match_sets : xss_match_set_summaries option;
      [@ocaml.doc "An array of {!type-xss_match_set_summary} objects."]
  next_marker : next_marker option;
      [@ocaml.doc
        "If you have more {!type-xss_match_set} objects than the number that you specified for \
         [Limit] in the request, the response includes a \
         {!type-list_xss_match_sets_response.next_marker} value. To list more \
         {!type-xss_match_set} objects, submit another [ListXssMatchSets] request, and specify the \
         {!type-list_xss_match_sets_response.next_marker} value from the response in the \
         {!type-list_xss_match_sets_response.next_marker} value in the next request."]
}
[@@ocaml.doc "The response to a [ListXssMatchSets] request."]

type nonrec list_xss_match_sets_request = {
  limit : pagination_limit option;
      [@ocaml.doc
        "Specifies the number of {!type-xss_match_set} objects that you want AWS WAF to return for \
         this request. If you have more {!type-xss_match_set} objects than the number you specify \
         for {!type-list_xss_match_sets_request.limit}, the response includes a \
         {!type-list_xss_match_sets_request.next_marker} value that you can use to get another \
         batch of [Rules]."]
  next_marker : next_marker option;
      [@ocaml.doc
        "If you specify a value for {!type-list_xss_match_sets_request.limit} and you have more \
         {!type-xss_match_set} objects than the value of \
         {!type-list_xss_match_sets_request.limit}, AWS WAF returns a \
         {!type-list_xss_match_sets_request.next_marker} value in the response that allows you to \
         list another group of [XssMatchSets]. For the second and subsequent [ListXssMatchSets] \
         requests, specify the value of {!type-list_xss_match_sets_request.next_marker} from the \
         previous response to get information about another batch of [XssMatchSets]."]
}
[@@ocaml.doc
  "A request to list the {!type-xss_match_set} objects created by the current AWS account."]

type nonrec list_web_ac_ls_response = {
  web_ac_ls : web_acl_summaries option; [@ocaml.doc "An array of {!type-web_acl_summary} objects."]
  next_marker : next_marker option;
      [@ocaml.doc
        "If you have more {!type-web_ac_l} objects than the number that you specified for [Limit] \
         in the request, the response includes a {!type-list_web_ac_ls_response.next_marker} \
         value. To list more {!type-web_ac_l} objects, submit another [ListWebACLs] request, and \
         specify the {!type-list_web_ac_ls_response.next_marker} value from the response in the \
         {!type-list_web_ac_ls_response.next_marker} value in the next request."]
}
[@@ocaml.doc ""]

type nonrec list_web_ac_ls_request = {
  limit : pagination_limit option;
      [@ocaml.doc
        "Specifies the number of {!type-web_ac_l} objects that you want AWS WAF to return for this \
         request. If you have more {!type-web_ac_l} objects than the number that you specify for \
         {!type-list_web_ac_ls_request.limit}, the response includes a \
         {!type-list_web_ac_ls_request.next_marker} value that you can use to get another batch of \
         {!type-web_ac_l} objects."]
  next_marker : next_marker option;
      [@ocaml.doc
        "If you specify a value for {!type-list_web_ac_ls_request.limit} and you have more \
         {!type-web_ac_l} objects than the number that you specify for \
         {!type-list_web_ac_ls_request.limit}, AWS WAF returns a \
         {!type-list_web_ac_ls_request.next_marker} value in the response that allows you to list \
         another group of {!type-web_ac_l} objects. For the second and subsequent [ListWebACLs] \
         requests, specify the value of {!type-list_web_ac_ls_request.next_marker} from the \
         previous response to get information about another batch of {!type-web_ac_l} objects."]
}
[@@ocaml.doc ""]

type nonrec list_tags_for_resource_response = {
  tag_info_for_resource : tag_info_for_resource option; [@ocaml.doc ""]
  next_marker : next_marker option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec list_tags_for_resource_request = {
  resource_ar_n : resource_arn; [@ocaml.doc ""]
  limit : pagination_limit option; [@ocaml.doc ""]
  next_marker : next_marker option; [@ocaml.doc ""]
}
[@@ocaml.doc ""]

type nonrec list_subscribed_rule_groups_response = {
  rule_groups : subscribed_rule_group_summaries option;
      [@ocaml.doc "An array of {!type-rule_group} objects."]
  next_marker : next_marker option;
      [@ocaml.doc
        "If you have more objects than the number that you specified for [Limit] in the request, \
         the response includes a {!type-list_subscribed_rule_groups_response.next_marker} value. \
         To list more objects, submit another [ListSubscribedRuleGroups] request, and specify the \
         {!type-list_subscribed_rule_groups_response.next_marker} value from the response in the \
         {!type-list_subscribed_rule_groups_response.next_marker} value in the next request."]
}
[@@ocaml.doc ""]

type nonrec list_subscribed_rule_groups_request = {
  limit : pagination_limit option;
      [@ocaml.doc
        "Specifies the number of subscribed rule groups that you want AWS WAF to return for this \
         request. If you have more objects than the number you specify for \
         {!type-list_subscribed_rule_groups_request.limit}, the response includes a \
         {!type-list_subscribed_rule_groups_request.next_marker} value that you can use to get \
         another batch of objects."]
  next_marker : next_marker option;
      [@ocaml.doc
        "If you specify a value for {!type-list_subscribed_rule_groups_request.limit} and you have \
         more [ByteMatchSets]subscribed rule groups than the value of \
         {!type-list_subscribed_rule_groups_request.limit}, AWS WAF returns a \
         {!type-list_subscribed_rule_groups_request.next_marker} value in the response that allows \
         you to list another group of subscribed rule groups. For the second and subsequent \
         {!type-list_subscribed_rule_groups_request} requests, specify the value of \
         {!type-list_subscribed_rule_groups_request.next_marker} from the previous response to get \
         information about another batch of subscribed rule groups."]
}
[@@ocaml.doc ""]

type nonrec list_sql_injection_match_sets_response = {
  sql_injection_match_sets : sql_injection_match_set_summaries option;
      [@ocaml.doc "An array of {!type-sql_injection_match_set_summary} objects."]
  next_marker : next_marker option;
      [@ocaml.doc
        "If you have more {!type-sql_injection_match_set} objects than the number that you \
         specified for [Limit] in the request, the response includes a \
         {!type-list_sql_injection_match_sets_response.next_marker} value. To list more \
         {!type-sql_injection_match_set} objects, submit another [ListSqlInjectionMatchSets] \
         request, and specify the {!type-list_sql_injection_match_sets_response.next_marker} value \
         from the response in the {!type-list_sql_injection_match_sets_response.next_marker} value \
         in the next request."]
}
[@@ocaml.doc "The response to a [ListSqlInjectionMatchSets] request."]

type nonrec list_sql_injection_match_sets_request = {
  limit : pagination_limit option;
      [@ocaml.doc
        "Specifies the number of {!type-sql_injection_match_set} objects that you want AWS WAF to \
         return for this request. If you have more {!type-sql_injection_match_set} objects than \
         the number you specify for {!type-list_sql_injection_match_sets_request.limit}, the \
         response includes a {!type-list_sql_injection_match_sets_request.next_marker} value that \
         you can use to get another batch of [Rules]."]
  next_marker : next_marker option;
      [@ocaml.doc
        "If you specify a value for {!type-list_sql_injection_match_sets_request.limit} and you \
         have more {!type-sql_injection_match_set} objects than the value of \
         {!type-list_sql_injection_match_sets_request.limit}, AWS WAF returns a \
         {!type-list_sql_injection_match_sets_request.next_marker} value in the response that \
         allows you to list another group of [SqlInjectionMatchSets]. For the second and \
         subsequent [ListSqlInjectionMatchSets] requests, specify the value of \
         {!type-list_sql_injection_match_sets_request.next_marker} from the previous response to \
         get information about another batch of [SqlInjectionMatchSets]."]
}
[@@ocaml.doc
  "A request to list the {!type-sql_injection_match_set} objects created by the current AWS \
   account."]

type nonrec list_size_constraint_sets_response = {
  size_constraint_sets : size_constraint_set_summaries option;
      [@ocaml.doc "An array of {!type-size_constraint_set_summary} objects."]
  next_marker : next_marker option;
      [@ocaml.doc
        "If you have more {!type-size_constraint_set} objects than the number that you specified \
         for [Limit] in the request, the response includes a \
         {!type-list_size_constraint_sets_response.next_marker} value. To list more \
         {!type-size_constraint_set} objects, submit another [ListSizeConstraintSets] request, and \
         specify the {!type-list_size_constraint_sets_response.next_marker} value from the \
         response in the {!type-list_size_constraint_sets_response.next_marker} value in the next \
         request."]
}
[@@ocaml.doc ""]

type nonrec list_size_constraint_sets_request = {
  limit : pagination_limit option;
      [@ocaml.doc
        "Specifies the number of {!type-size_constraint_set} objects that you want AWS WAF to \
         return for this request. If you have more [SizeConstraintSets] objects than the number \
         you specify for {!type-list_size_constraint_sets_request.limit}, the response includes a \
         {!type-list_size_constraint_sets_request.next_marker} value that you can use to get \
         another batch of {!type-size_constraint_set} objects."]
  next_marker : next_marker option;
      [@ocaml.doc
        "If you specify a value for {!type-list_size_constraint_sets_request.limit} and you have \
         more [SizeConstraintSets] than the value of \
         {!type-list_size_constraint_sets_request.limit}, AWS WAF returns a \
         {!type-list_size_constraint_sets_request.next_marker} value in the response that allows \
         you to list another group of [SizeConstraintSets]. For the second and subsequent \
         [ListSizeConstraintSets] requests, specify the value of \
         {!type-list_size_constraint_sets_request.next_marker} from the previous response to get \
         information about another batch of [SizeConstraintSets]."]
}
[@@ocaml.doc ""]

type nonrec list_rules_response = {
  rules : rule_summaries option; [@ocaml.doc "An array of {!type-rule_summary} objects."]
  next_marker : next_marker option;
      [@ocaml.doc
        "If you have more {!type-list_rules_response.rules} than the number that you specified for \
         [Limit] in the request, the response includes a {!type-list_rules_response.next_marker} \
         value. To list more {!type-list_rules_response.rules}, submit another [ListRules] \
         request, and specify the {!type-list_rules_response.next_marker} value from the response \
         in the {!type-list_rules_response.next_marker} value in the next request."]
}
[@@ocaml.doc ""]

type nonrec list_rules_request = {
  limit : pagination_limit option;
      [@ocaml.doc
        "Specifies the number of [Rules] that you want AWS WAF to return for this request. If you \
         have more [Rules] than the number that you specify for {!type-list_rules_request.limit}, \
         the response includes a {!type-list_rules_request.next_marker} value that you can use to \
         get another batch of [Rules]."]
  next_marker : next_marker option;
      [@ocaml.doc
        "If you specify a value for {!type-list_rules_request.limit} and you have more [Rules] \
         than the value of {!type-list_rules_request.limit}, AWS WAF returns a \
         {!type-list_rules_request.next_marker} value in the response that allows you to list \
         another group of [Rules]. For the second and subsequent [ListRules] requests, specify the \
         value of {!type-list_rules_request.next_marker} from the previous response to get \
         information about another batch of [Rules]."]
}
[@@ocaml.doc ""]

type nonrec list_rule_groups_response = {
  rule_groups : rule_group_summaries option; [@ocaml.doc "An array of {!type-rule_group} objects."]
  next_marker : next_marker option;
      [@ocaml.doc
        "If you have more {!type-list_rule_groups_response.rule_groups} than the number that you \
         specified for [Limit] in the request, the response includes a \
         {!type-list_rule_groups_response.next_marker} value. To list more \
         {!type-list_rule_groups_response.rule_groups}, submit another [ListRuleGroups] request, \
         and specify the {!type-list_rule_groups_response.next_marker} value from the response in \
         the {!type-list_rule_groups_response.next_marker} value in the next request."]
}
[@@ocaml.doc ""]

type nonrec list_rule_groups_request = {
  limit : pagination_limit option;
      [@ocaml.doc
        "Specifies the number of [RuleGroups] that you want AWS WAF to return for this request. If \
         you have more [RuleGroups] than the number that you specify for \
         {!type-list_rule_groups_request.limit}, the response includes a \
         {!type-list_rule_groups_request.next_marker} value that you can use to get another batch \
         of [RuleGroups]."]
  next_marker : next_marker option;
      [@ocaml.doc
        "If you specify a value for {!type-list_rule_groups_request.limit} and you have more \
         [RuleGroups] than the value of {!type-list_rule_groups_request.limit}, AWS WAF returns a \
         {!type-list_rule_groups_request.next_marker} value in the response that allows you to \
         list another group of [RuleGroups]. For the second and subsequent [ListRuleGroups] \
         requests, specify the value of {!type-list_rule_groups_request.next_marker} from the \
         previous response to get information about another batch of [RuleGroups]."]
}
[@@ocaml.doc ""]

type nonrec list_resources_for_web_acl_response = {
  resource_arns : resource_arns option;
      [@ocaml.doc
        "An array of ARNs (Amazon Resource Names) of the resources associated with the specified \
         web ACL. An array with zero elements is returned if there are no resources associated \
         with the web ACL."]
}
[@@ocaml.doc ""]

type nonrec list_resources_for_web_acl_request = {
  resource_type : resource_type option;
      [@ocaml.doc
        "The type of resource to list, either an application load balancer or Amazon API Gateway."]
  web_acl_id : resource_id;
      [@ocaml.doc
        "The unique identifier (ID) of the web ACL for which to list the associated resources."]
}
[@@ocaml.doc ""]

type nonrec list_regex_pattern_sets_response = {
  regex_pattern_sets : regex_pattern_set_summaries option;
      [@ocaml.doc "An array of {!type-regex_pattern_set_summary} objects."]
  next_marker : next_marker option;
      [@ocaml.doc
        "If you have more {!type-regex_pattern_set} objects than the number that you specified for \
         [Limit] in the request, the response includes a \
         {!type-list_regex_pattern_sets_response.next_marker} value. To list more \
         {!type-regex_pattern_set} objects, submit another [ListRegexPatternSets] request, and \
         specify the {!type-list_regex_pattern_sets_response.next_marker} value from the response \
         in the {!type-list_regex_pattern_sets_response.next_marker} value in the next request."]
}
[@@ocaml.doc ""]

type nonrec list_regex_pattern_sets_request = {
  limit : pagination_limit option;
      [@ocaml.doc
        "Specifies the number of {!type-regex_pattern_set} objects that you want AWS WAF to return \
         for this request. If you have more {!type-regex_pattern_set} objects than the number you \
         specify for {!type-list_regex_pattern_sets_request.limit}, the response includes a \
         {!type-list_regex_pattern_sets_request.next_marker} value that you can use to get another \
         batch of {!type-regex_pattern_set} objects."]
  next_marker : next_marker option;
      [@ocaml.doc
        "If you specify a value for {!type-list_regex_pattern_sets_request.limit} and you have \
         more {!type-regex_pattern_set} objects than the value of \
         {!type-list_regex_pattern_sets_request.limit}, AWS WAF returns a \
         {!type-list_regex_pattern_sets_request.next_marker} value in the response that allows you \
         to list another group of {!type-regex_pattern_set} objects. For the second and subsequent \
         [ListRegexPatternSets] requests, specify the value of \
         {!type-list_regex_pattern_sets_request.next_marker} from the previous response to get \
         information about another batch of {!type-regex_pattern_set} objects."]
}
[@@ocaml.doc ""]

type nonrec list_regex_match_sets_response = {
  regex_match_sets : regex_match_set_summaries option;
      [@ocaml.doc "An array of {!type-regex_match_set_summary} objects."]
  next_marker : next_marker option;
      [@ocaml.doc
        "If you have more {!type-regex_match_set} objects than the number that you specified for \
         [Limit] in the request, the response includes a \
         {!type-list_regex_match_sets_response.next_marker} value. To list more \
         {!type-regex_match_set} objects, submit another [ListRegexMatchSets] request, and specify \
         the {!type-list_regex_match_sets_response.next_marker} value from the response in the \
         {!type-list_regex_match_sets_response.next_marker} value in the next request."]
}
[@@ocaml.doc ""]

type nonrec list_regex_match_sets_request = {
  limit : pagination_limit option;
      [@ocaml.doc
        "Specifies the number of {!type-regex_match_set} objects that you want AWS WAF to return \
         for this request. If you have more {!type-regex_match_set} objects than the number you \
         specify for {!type-list_regex_match_sets_request.limit}, the response includes a \
         {!type-list_regex_match_sets_request.next_marker} value that you can use to get another \
         batch of {!type-regex_match_set} objects."]
  next_marker : next_marker option;
      [@ocaml.doc
        "If you specify a value for {!type-list_regex_match_sets_request.limit} and you have more \
         {!type-regex_match_set} objects than the value of \
         {!type-list_regex_match_sets_request.limit}, AWS WAF returns a \
         {!type-list_regex_match_sets_request.next_marker} value in the response that allows you \
         to list another group of [ByteMatchSets]. For the second and subsequent \
         [ListRegexMatchSets] requests, specify the value of \
         {!type-list_regex_match_sets_request.next_marker} from the previous response to get \
         information about another batch of {!type-regex_match_set} objects."]
}
[@@ocaml.doc ""]

type nonrec list_rate_based_rules_response = {
  rules : rule_summaries option; [@ocaml.doc "An array of {!type-rule_summary} objects."]
  next_marker : next_marker option;
      [@ocaml.doc
        "If you have more {!type-list_rate_based_rules_response.rules} than the number that you \
         specified for [Limit] in the request, the response includes a \
         {!type-list_rate_based_rules_response.next_marker} value. To list more \
         {!type-list_rate_based_rules_response.rules}, submit another [ListRateBasedRules] \
         request, and specify the {!type-list_rate_based_rules_response.next_marker} value from \
         the response in the {!type-list_rate_based_rules_response.next_marker} value in the next \
         request."]
}
[@@ocaml.doc ""]

type nonrec list_rate_based_rules_request = {
  limit : pagination_limit option;
      [@ocaml.doc
        "Specifies the number of [Rules] that you want AWS WAF to return for this request. If you \
         have more [Rules] than the number that you specify for \
         {!type-list_rate_based_rules_request.limit}, the response includes a \
         {!type-list_rate_based_rules_request.next_marker} value that you can use to get another \
         batch of [Rules]."]
  next_marker : next_marker option;
      [@ocaml.doc
        "If you specify a value for {!type-list_rate_based_rules_request.limit} and you have more \
         [Rules] than the value of {!type-list_rate_based_rules_request.limit}, AWS WAF returns a \
         {!type-list_rate_based_rules_request.next_marker} value in the response that allows you \
         to list another group of [Rules]. For the second and subsequent [ListRateBasedRules] \
         requests, specify the value of {!type-list_rate_based_rules_request.next_marker} from the \
         previous response to get information about another batch of [Rules]."]
}
[@@ocaml.doc ""]

type nonrec list_logging_configurations_response = {
  next_marker : next_marker option;
      [@ocaml.doc
        "If you have more {!type-list_logging_configurations_response.logging_configurations} than \
         the number that you specified for [Limit] in the request, the response includes a \
         {!type-list_logging_configurations_response.next_marker} value. To list more \
         {!type-list_logging_configurations_response.logging_configurations}, submit another \
         [ListLoggingConfigurations] request, and specify the \
         {!type-list_logging_configurations_response.next_marker} value from the response in the \
         {!type-list_logging_configurations_response.next_marker} value in the next request."]
  logging_configurations : logging_configurations option;
      [@ocaml.doc "An array of {!type-logging_configuration} objects."]
}
[@@ocaml.doc ""]

type nonrec list_logging_configurations_request = {
  limit : pagination_limit option;
      [@ocaml.doc
        "Specifies the number of {!type-logging_configurations} that you want AWS WAF to return \
         for this request. If you have more {!type-logging_configurations} than the number that \
         you specify for {!type-list_logging_configurations_request.limit}, the response includes \
         a {!type-list_logging_configurations_request.next_marker} value that you can use to get \
         another batch of {!type-logging_configurations}."]
  next_marker : next_marker option;
      [@ocaml.doc
        "If you specify a value for {!type-list_logging_configurations_request.limit} and you have \
         more {!type-logging_configurations} than the value of \
         {!type-list_logging_configurations_request.limit}, AWS WAF returns a \
         {!type-list_logging_configurations_request.next_marker} value in the response that allows \
         you to list another group of {!type-logging_configurations}. For the second and \
         subsequent [ListLoggingConfigurations] requests, specify the value of \
         {!type-list_logging_configurations_request.next_marker} from the previous response to get \
         information about another batch of [ListLoggingConfigurations]."]
}
[@@ocaml.doc ""]

type nonrec ip_set_summary = {
  name : resource_name;
      [@ocaml.doc
        "A friendly name or description of the {!type-ip_set}. You can't change the name of an \
         {!type-ip_set} after you create it."]
  ip_set_id : resource_id;
      [@ocaml.doc
        "The {!type-ip_set_summary.ip_set_id} for an {!type-ip_set}. You can use \
         {!type-ip_set_summary.ip_set_id} in a [GetIPSet] request to get detailed information \
         about an {!type-ip_set}."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Contains the identifier and the name of the {!type-ip_set}."]

type nonrec ip_set_summaries = ip_set_summary list [@@ocaml.doc ""]

type nonrec list_ip_sets_response = {
  ip_sets : ip_set_summaries option; [@ocaml.doc "An array of {!type-ip_set_summary} objects."]
  next_marker : next_marker option;
      [@ocaml.doc
        "To list more {!type-ip_set} objects, submit another [ListIPSets] request, and in the next \
         request use the {!type-list_ip_sets_response.next_marker} response value as the \
         {!type-list_ip_sets_response.next_marker} value."]
}
[@@ocaml.doc ""]

type nonrec list_ip_sets_request = {
  limit : pagination_limit option;
      [@ocaml.doc
        "Specifies the number of {!type-ip_set} objects that you want AWS WAF to return for this \
         request. If you have more {!type-ip_set} objects than the number you specify for \
         {!type-list_ip_sets_request.limit}, the response includes a \
         {!type-list_ip_sets_request.next_marker} value that you can use to get another batch of \
         {!type-ip_set} objects."]
  next_marker : next_marker option;
      [@ocaml.doc
        "AWS WAF returns a {!type-list_ip_sets_request.next_marker} value in the response that \
         allows you to list another group of [IPSets]. For the second and subsequent [ListIPSets] \
         requests, specify the value of {!type-list_ip_sets_request.next_marker} from the previous \
         response to get information about another batch of [IPSets]."]
}
[@@ocaml.doc ""]

type nonrec geo_match_set_summary = {
  name : resource_name;
      [@ocaml.doc
        "A friendly name or description of the {!type-geo_match_set}. You can't change the name of \
         an {!type-geo_match_set} after you create it."]
  geo_match_set_id : resource_id;
      [@ocaml.doc
        "The {!type-geo_match_set_summary.geo_match_set_id} for an {!type-geo_match_set}. You can \
         use {!type-geo_match_set_summary.geo_match_set_id} in a [GetGeoMatchSet] request to get \
         detailed information about an {!type-geo_match_set}."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Contains the identifier and the name of the {!type-geo_match_set}."]

type nonrec geo_match_set_summaries = geo_match_set_summary list [@@ocaml.doc ""]

type nonrec list_geo_match_sets_response = {
  geo_match_sets : geo_match_set_summaries option;
      [@ocaml.doc "An array of {!type-geo_match_set_summary} objects."]
  next_marker : next_marker option;
      [@ocaml.doc
        "If you have more {!type-geo_match_set} objects than the number that you specified for \
         [Limit] in the request, the response includes a \
         {!type-list_geo_match_sets_response.next_marker} value. To list more \
         {!type-geo_match_set} objects, submit another [ListGeoMatchSets] request, and specify the \
         {!type-list_geo_match_sets_response.next_marker} value from the response in the \
         {!type-list_geo_match_sets_response.next_marker} value in the next request."]
}
[@@ocaml.doc ""]

type nonrec list_geo_match_sets_request = {
  limit : pagination_limit option;
      [@ocaml.doc
        "Specifies the number of {!type-geo_match_set} objects that you want AWS WAF to return for \
         this request. If you have more {!type-geo_match_set} objects than the number you specify \
         for {!type-list_geo_match_sets_request.limit}, the response includes a \
         {!type-list_geo_match_sets_request.next_marker} value that you can use to get another \
         batch of {!type-geo_match_set} objects."]
  next_marker : next_marker option;
      [@ocaml.doc
        "If you specify a value for {!type-list_geo_match_sets_request.limit} and you have more \
         {!type-geo_match_set}s than the value of {!type-list_geo_match_sets_request.limit}, AWS \
         WAF returns a {!type-list_geo_match_sets_request.next_marker} value in the response that \
         allows you to list another group of {!type-geo_match_set} objects. For the second and \
         subsequent [ListGeoMatchSets] requests, specify the value of \
         {!type-list_geo_match_sets_request.next_marker} from the previous response to get \
         information about another batch of {!type-geo_match_set} objects."]
}
[@@ocaml.doc ""]

type nonrec byte_match_set_summary = {
  name : resource_name;
      [@ocaml.doc
        "A friendly name or description of the {!type-byte_match_set}. You can't change \
         {!type-byte_match_set_summary.name} after you create a {!type-byte_match_set}."]
  byte_match_set_id : resource_id;
      [@ocaml.doc
        "The {!type-byte_match_set_summary.byte_match_set_id} for a {!type-byte_match_set}. You \
         use {!type-byte_match_set_summary.byte_match_set_id} to get information about a \
         {!type-byte_match_set}, update a {!type-byte_match_set}, remove a {!type-byte_match_set} \
         from a {!type-rule}, and delete a {!type-byte_match_set} from AWS WAF.\n\n\
        \  {!type-byte_match_set_summary.byte_match_set_id} is returned by [CreateByteMatchSet] \
         and by [ListByteMatchSets]."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Returned by [ListByteMatchSets]. Each {!type-byte_match_set_summary} object includes the \
   {!type-byte_match_set_summary.name} and {!type-byte_match_set_summary.byte_match_set_id} for \
   one {!type-byte_match_set}."]

type nonrec byte_match_set_summaries = byte_match_set_summary list [@@ocaml.doc ""]

type nonrec list_byte_match_sets_response = {
  byte_match_sets : byte_match_set_summaries option;
      [@ocaml.doc "An array of {!type-byte_match_set_summary} objects."]
  next_marker : next_marker option;
      [@ocaml.doc
        "If you have more {!type-byte_match_set} objects than the number that you specified for \
         [Limit] in the request, the response includes a \
         {!type-list_byte_match_sets_response.next_marker} value. To list more \
         {!type-byte_match_set} objects, submit another [ListByteMatchSets] request, and specify \
         the {!type-list_byte_match_sets_response.next_marker} value from the response in the \
         {!type-list_byte_match_sets_response.next_marker} value in the next request."]
}
[@@ocaml.doc ""]

type nonrec list_byte_match_sets_request = {
  limit : pagination_limit option;
      [@ocaml.doc
        "Specifies the number of {!type-byte_match_set} objects that you want AWS WAF to return \
         for this request. If you have more [ByteMatchSets] objects than the number you specify \
         for {!type-list_byte_match_sets_request.limit}, the response includes a \
         {!type-list_byte_match_sets_request.next_marker} value that you can use to get another \
         batch of {!type-byte_match_set} objects."]
  next_marker : next_marker option;
      [@ocaml.doc
        "If you specify a value for {!type-list_byte_match_sets_request.limit} and you have more \
         [ByteMatchSets] than the value of {!type-list_byte_match_sets_request.limit}, AWS WAF \
         returns a {!type-list_byte_match_sets_request.next_marker} value in the response that \
         allows you to list another group of [ByteMatchSets]. For the second and subsequent \
         [ListByteMatchSets] requests, specify the value of \
         {!type-list_byte_match_sets_request.next_marker} from the previous response to get \
         information about another batch of [ByteMatchSets]."]
}
[@@ocaml.doc ""]

type nonrec list_activated_rules_in_rule_group_response = {
  activated_rules : activated_rules option;
      [@ocaml.doc
        "An array of {!type-list_activated_rules_in_rule_group_response.activated_rules} objects."]
  next_marker : next_marker option;
      [@ocaml.doc
        "If you have more {!type-list_activated_rules_in_rule_group_response.activated_rules} than \
         the number that you specified for [Limit] in the request, the response includes a \
         {!type-list_activated_rules_in_rule_group_response.next_marker} value. To list more \
         {!type-list_activated_rules_in_rule_group_response.activated_rules}, submit another \
         [ListActivatedRulesInRuleGroup] request, and specify the \
         {!type-list_activated_rules_in_rule_group_response.next_marker} value from the response \
         in the {!type-list_activated_rules_in_rule_group_response.next_marker} value in the next \
         request."]
}
[@@ocaml.doc ""]

type nonrec list_activated_rules_in_rule_group_request = {
  limit : pagination_limit option;
      [@ocaml.doc
        "Specifies the number of {!type-activated_rules} that you want AWS WAF to return for this \
         request. If you have more {!type-activated_rules} than the number that you specify for \
         {!type-list_activated_rules_in_rule_group_request.limit}, the response includes a \
         {!type-list_activated_rules_in_rule_group_request.next_marker} value that you can use to \
         get another batch of {!type-activated_rules}."]
  next_marker : next_marker option;
      [@ocaml.doc
        "If you specify a value for {!type-list_activated_rules_in_rule_group_request.limit} and \
         you have more {!type-activated_rules} than the value of \
         {!type-list_activated_rules_in_rule_group_request.limit}, AWS WAF returns a \
         {!type-list_activated_rules_in_rule_group_request.next_marker} value in the response that \
         allows you to list another group of {!type-activated_rules}. For the second and \
         subsequent [ListActivatedRulesInRuleGroup] requests, specify the value of \
         {!type-list_activated_rules_in_rule_group_request.next_marker} from the previous response \
         to get information about another batch of {!type-activated_rules}."]
  rule_group_id : resource_id option;
      [@ocaml.doc
        "The {!type-list_activated_rules_in_rule_group_request.rule_group_id} of the \
         {!type-rule_group} for which you want to get a list of {!type-activated_rule} objects."]
}
[@@ocaml.doc ""]

type nonrec ignore_unsupported_type = bool [@@ocaml.doc ""]

type nonrec ip_set_descriptors = ip_set_descriptor list [@@ocaml.doc ""]

type nonrec ip_set = {
  ip_set_descriptors : ip_set_descriptors;
      [@ocaml.doc
        "The IP address type ([IPV4] or [IPV6]) and the IP address range (in CIDR notation) that \
         web requests originate from. If the {!type-web_ac_l} is associated with a CloudFront \
         distribution and the viewer did not use an HTTP proxy or a load balancer to send the \
         request, this is the value of the c-ip field in the CloudFront access logs."]
  name : resource_name option;
      [@ocaml.doc
        "A friendly name or description of the {!type-ip_set}. You can't change the name of an \
         {!type-ip_set} after you create it."]
  ip_set_id : resource_id;
      [@ocaml.doc
        "The {!type-ip_set.ip_set_id} for an {!type-ip_set}. You use {!type-ip_set.ip_set_id} to \
         get information about an {!type-ip_set} (see [GetIPSet]), update an {!type-ip_set} (see \
         [UpdateIPSet]), insert an {!type-ip_set} into a {!type-rule} or delete one from a \
         {!type-rule} (see [UpdateRule]), and delete an {!type-ip_set} from AWS WAF (see \
         [DeleteIPSet]).\n\n\
        \  {!type-ip_set.ip_set_id} is returned by [CreateIPSet] and by [ListIPSets]."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Contains one or more IP addresses or blocks of IP addresses specified in Classless \
   Inter-Domain Routing (CIDR) notation. AWS WAF supports IPv4 address ranges: /8 and any range \
   between /16 through /32. AWS WAF supports IPv6 address ranges: /24, /32, /48, /56, /64, and \
   /128.\n\n\
  \ To specify an individual IP address, you specify the four-part IP address followed by a [/32], \
   for example, 192.0.2.0/32. To block a range of IP addresses, you can specify /8 or any range \
   between /16 through /32 (for IPv4) or /24, /32, /48, /56, /64, or /128 (for IPv6). For more \
   information about CIDR notation, see the Wikipedia entry {{: \
   https://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing }Classless Inter-Domain Routing}."]

type nonrec get_xss_match_set_response = {
  xss_match_set : xss_match_set option;
      [@ocaml.doc
        "Information about the {!type-get_xss_match_set_response.xss_match_set} that you specified \
         in the [GetXssMatchSet] request. For more information, see the following topics:\n\n\
        \ \n\
         {ul {- {!type-get_xss_match_set_response.xss_match_set}: Contains [Name], \
         [XssMatchSetId], and an array of {!type-xss_match_tuple} objects} {- \
         {!type-xss_match_tuple}: Each {!type-xss_match_tuple} object contains \
         {!type-field_to_match} and {!type-text_transformation}} {- {!type-field_to_match}: \
         Contains [Data] and [Type]}}"]
}
[@@ocaml.doc "The response to a [GetXssMatchSet] request."]

type nonrec get_xss_match_set_request = {
  xss_match_set_id : resource_id;
      [@ocaml.doc
        "The {!type-get_xss_match_set_request.xss_match_set_id} of the {!type-xss_match_set} that \
         you want to get. {!type-get_xss_match_set_request.xss_match_set_id} is returned by \
         [CreateXssMatchSet] and by [ListXssMatchSets]."]
}
[@@ocaml.doc "A request to get an {!type-xss_match_set}."]

type nonrec get_web_acl_response = {
  web_ac_l : web_ac_l option;
      [@ocaml.doc
        "Information about the {!type-get_web_acl_response.web_ac_l} that you specified in the \
         [GetWebACL] request. For more information, see the following topics:\n\n\
        \ \n\
         {ul {- {!type-get_web_acl_response.web_ac_l}: Contains [DefaultAction], \
         {!type-metric_name}, [Name], an array of {!type-rule} objects, and [WebACLId]} {- \
         [DefaultAction] (Data type is {!type-waf_action}): Contains [Type]} {- [Rules]: Contains \
         an array of {!type-activated_rule} objects, which contain {!type-action}, [Priority], and \
         [RuleId]} {- {!type-action}: Contains [Type]}}"]
}
[@@ocaml.doc ""]

type nonrec get_web_acl_request = {
  web_acl_id : resource_id;
      [@ocaml.doc
        "The {!type-get_web_acl_request.web_acl_id} of the {!type-web_ac_l} that you want to get. \
         {!type-get_web_acl_request.web_acl_id} is returned by [CreateWebACL] and by \
         [ListWebACLs]."]
}
[@@ocaml.doc ""]

type nonrec get_web_acl_for_resource_response = {
  web_acl_summary : web_acl_summary option;
      [@ocaml.doc
        "Information about the web ACL that you specified in the [GetWebACLForResource] request. \
         If there is no associated resource, a null WebACLSummary is returned."]
}
[@@ocaml.doc ""]

type nonrec get_web_acl_for_resource_request = {
  resource_arn : resource_arn;
      [@ocaml.doc
        "The ARN (Amazon Resource Name) of the resource for which to get the web ACL, either an \
         application load balancer or Amazon API Gateway stage.\n\n\
        \ The ARN should be in one of the following formats:\n\n\
        \ \n\
         {ul {- For an Application Load Balancer: \
         [arn:aws:elasticloadbalancing:region:account-id:loadbalancer/app/load-balancer-name/load-balancer-id \
         ]} {- For an Amazon API Gateway stage: \
         [arn:aws:apigateway:region::/restapis/api-id/stages/stage-name ]}}"]
}
[@@ocaml.doc ""]

type nonrec get_sql_injection_match_set_response = {
  sql_injection_match_set : sql_injection_match_set option;
      [@ocaml.doc
        "Information about the \
         {!type-get_sql_injection_match_set_response.sql_injection_match_set} that you specified \
         in the [GetSqlInjectionMatchSet] request. For more information, see the following \
         topics:\n\n\
        \ \n\
         {ul {- {!type-get_sql_injection_match_set_response.sql_injection_match_set}: Contains \
         [Name], [SqlInjectionMatchSetId], and an array of {!type-sql_injection_match_tuple} \
         objects} {- {!type-sql_injection_match_tuple}: Each {!type-sql_injection_match_tuple} \
         object contains {!type-field_to_match} and {!type-text_transformation}} {- \
         {!type-field_to_match}: Contains [Data] and [Type]}}"]
}
[@@ocaml.doc "The response to a [GetSqlInjectionMatchSet] request."]

type nonrec get_sql_injection_match_set_request = {
  sql_injection_match_set_id : resource_id;
      [@ocaml.doc
        "The {!type-get_sql_injection_match_set_request.sql_injection_match_set_id} of the \
         {!type-sql_injection_match_set} that you want to get. \
         {!type-get_sql_injection_match_set_request.sql_injection_match_set_id} is returned by \
         [CreateSqlInjectionMatchSet] and by [ListSqlInjectionMatchSets]."]
}
[@@ocaml.doc "A request to get a {!type-sql_injection_match_set}."]

type nonrec get_size_constraint_set_response = {
  size_constraint_set : size_constraint_set option;
      [@ocaml.doc
        "Information about the {!type-get_size_constraint_set_response.size_constraint_set} that \
         you specified in the [GetSizeConstraintSet] request. For more information, see the \
         following topics:\n\n\
        \ \n\
         {ul {- {!type-get_size_constraint_set_response.size_constraint_set}: Contains \
         [SizeConstraintSetId], {!type-size_constraints}, and [Name]} {- {!type-size_constraints}: \
         Contains an array of {!type-size_constraint} objects. Each {!type-size_constraint} object \
         contains {!type-field_to_match}, {!type-text_transformation}, \
         {!type-comparison_operator}, and {!type-size}} {- {!type-field_to_match}: Contains [Data] \
         and [Type]}}"]
}
[@@ocaml.doc ""]

type nonrec get_size_constraint_set_request = {
  size_constraint_set_id : resource_id;
      [@ocaml.doc
        "The {!type-get_size_constraint_set_request.size_constraint_set_id} of the \
         {!type-size_constraint_set} that you want to get. \
         {!type-get_size_constraint_set_request.size_constraint_set_id} is returned by \
         [CreateSizeConstraintSet] and by [ListSizeConstraintSets]."]
}
[@@ocaml.doc ""]

type nonrec get_sampled_requests_response = {
  time_window : time_window option;
      [@ocaml.doc
        "Usually, {!type-get_sampled_requests_response.time_window} is the time range that you \
         specified in the [GetSampledRequests] request. However, if your AWS resource received \
         more than 5,000 requests during the time range that you specified in the request, \
         [GetSampledRequests] returns the time range for the first 5,000 requests. Times are in \
         Coordinated Universal Time (UTC) format."]
  population_size : population_size option;
      [@ocaml.doc
        "The total number of requests from which [GetSampledRequests] got a sample of [MaxItems] \
         requests. If {!type-get_sampled_requests_response.population_size} is less than \
         [MaxItems], the sample includes every request that your AWS resource received during the \
         specified time range."]
  sampled_requests : sampled_http_requests option;
      [@ocaml.doc
        "A complex type that contains detailed information about each of the requests in the \
         sample."]
}
[@@ocaml.doc ""]

type nonrec get_sampled_requests_max_items = Smaws_Lib.CoreTypes.Int64.t [@@ocaml.doc ""]

type nonrec get_sampled_requests_request = {
  max_items : get_sampled_requests_max_items;
      [@ocaml.doc
        "The number of requests that you want AWS WAF to return from among the first 5,000 \
         requests that your AWS resource received during the time range. If your resource received \
         fewer requests than the value of {!type-get_sampled_requests_request.max_items}, \
         [GetSampledRequests] returns information about all of them."]
  time_window : time_window;
      [@ocaml.doc
        "The start date and time and the end date and time of the range for which you want \
         [GetSampledRequests] to return a sample of requests. You must specify the times in \
         Coordinated Universal Time (UTC) format. UTC format includes the special designator, [Z]. \
         For example, [\"2016-09-27T14:50Z\"]. You can specify any time range in the previous \
         three hours."]
  rule_id : resource_id;
      [@ocaml.doc
        "{!type-get_sampled_requests_request.rule_id} is one of three values:\n\n\
        \ \n\
         {ul {- The {!type-get_sampled_requests_request.rule_id} of the {!type-rule} or the \
         [RuleGroupId] of the {!type-rule_group} for which you want [GetSampledRequests] to return \
         a sample of requests.} {- [Default_Action], which causes [GetSampledRequests] to return a \
         sample of the requests that didn't match any of the rules in the specified \
         {!type-web_ac_l}.}}"]
  web_acl_id : resource_id;
      [@ocaml.doc
        "The [WebACLId] of the {!type-web_ac_l} for which you want [GetSampledRequests] to return \
         a sample of requests."]
}
[@@ocaml.doc ""]

type nonrec get_rule_response = {
  rule : rule option;
      [@ocaml.doc
        "Information about the {!type-get_rule_response.rule} that you specified in the [GetRule] \
         request. For more information, see the following topics:\n\n\
        \ \n\
         {ul {- {!type-get_rule_response.rule}: Contains {!type-metric_name}, [Name], an array of \
         {!type-predicate} objects, and [RuleId]} {- {!type-predicate}: Each {!type-predicate} \
         object contains [DataId], {!type-negated}, and [Type]}}"]
}
[@@ocaml.doc ""]

type nonrec get_rule_request = {
  rule_id : resource_id;
      [@ocaml.doc
        "The {!type-get_rule_request.rule_id} of the {!type-rule} that you want to get. \
         {!type-get_rule_request.rule_id} is returned by [CreateRule] and by [ListRules]."]
}
[@@ocaml.doc ""]

type nonrec get_rule_group_response = {
  rule_group : rule_group option;
      [@ocaml.doc
        "Information about the {!type-get_rule_group_response.rule_group} that you specified in \
         the [GetRuleGroup] request."]
}
[@@ocaml.doc ""]

type nonrec get_rule_group_request = {
  rule_group_id : resource_id;
      [@ocaml.doc
        "The {!type-get_rule_group_request.rule_group_id} of the {!type-rule_group} that you want \
         to get. {!type-get_rule_group_request.rule_group_id} is returned by [CreateRuleGroup] and \
         by [ListRuleGroups]."]
}
[@@ocaml.doc ""]

type nonrec get_regex_pattern_set_response = {
  regex_pattern_set : regex_pattern_set option;
      [@ocaml.doc
        "Information about the {!type-get_regex_pattern_set_response.regex_pattern_set} that you \
         specified in the [GetRegexPatternSet] request, including the identifier of the pattern \
         set and the regular expression patterns you want AWS WAF to search for."]
}
[@@ocaml.doc ""]

type nonrec get_regex_pattern_set_request = {
  regex_pattern_set_id : resource_id;
      [@ocaml.doc
        "The {!type-get_regex_pattern_set_request.regex_pattern_set_id} of the \
         {!type-regex_pattern_set} that you want to get. \
         {!type-get_regex_pattern_set_request.regex_pattern_set_id} is returned by \
         [CreateRegexPatternSet] and by [ListRegexPatternSets]."]
}
[@@ocaml.doc ""]

type nonrec get_regex_match_set_response = {
  regex_match_set : regex_match_set option;
      [@ocaml.doc
        "Information about the {!type-get_regex_match_set_response.regex_match_set} that you \
         specified in the [GetRegexMatchSet] request. For more information, see \
         {!type-regex_match_tuple}."]
}
[@@ocaml.doc ""]

type nonrec get_regex_match_set_request = {
  regex_match_set_id : resource_id;
      [@ocaml.doc
        "The {!type-get_regex_match_set_request.regex_match_set_id} of the {!type-regex_match_set} \
         that you want to get. {!type-get_regex_match_set_request.regex_match_set_id} is returned \
         by [CreateRegexMatchSet] and by [ListRegexMatchSets]."]
}
[@@ocaml.doc ""]

type nonrec get_rate_based_rule_response = {
  rule : rate_based_rule option;
      [@ocaml.doc
        "Information about the {!type-rate_based_rule} that you specified in the \
         [GetRateBasedRule] request."]
}
[@@ocaml.doc ""]

type nonrec get_rate_based_rule_request = {
  rule_id : resource_id;
      [@ocaml.doc
        "The {!type-get_rate_based_rule_request.rule_id} of the {!type-rate_based_rule} that you \
         want to get. {!type-get_rate_based_rule_request.rule_id} is returned by \
         [CreateRateBasedRule] and by [ListRateBasedRules]."]
}
[@@ocaml.doc ""]

type nonrec get_rate_based_rule_managed_keys_response = {
  next_marker : next_marker option; [@ocaml.doc "A null value and not currently used."]
  managed_keys : managed_keys option;
      [@ocaml.doc
        "An array of IP addresses that currently are blocked by the specified \
         {!type-rate_based_rule}."]
}
[@@ocaml.doc ""]

type nonrec get_rate_based_rule_managed_keys_request = {
  next_marker : next_marker option;
      [@ocaml.doc "A null value and not currently used. Do not include this in your request."]
  rule_id : resource_id;
      [@ocaml.doc
        "The {!type-get_rate_based_rule_managed_keys_request.rule_id} of the \
         {!type-rate_based_rule} for which you want to get a list of {!type-managed_keys}. \
         {!type-get_rate_based_rule_managed_keys_request.rule_id} is returned by \
         [CreateRateBasedRule] and by [ListRateBasedRules]."]
}
[@@ocaml.doc ""]

type nonrec get_permission_policy_response = {
  policy : policy_string option; [@ocaml.doc "The IAM policy attached to the specified RuleGroup."]
}
[@@ocaml.doc ""]

type nonrec get_permission_policy_request = {
  resource_arn : resource_arn;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the RuleGroup for which you want to get the policy."]
}
[@@ocaml.doc ""]

type nonrec get_logging_configuration_response = {
  logging_configuration : logging_configuration option;
      [@ocaml.doc
        "The {!type-get_logging_configuration_response.logging_configuration} for the specified \
         web ACL."]
}
[@@ocaml.doc ""]

type nonrec get_logging_configuration_request = {
  resource_arn : resource_arn;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the web ACL for which you want to get the \
         {!type-logging_configuration}."]
}
[@@ocaml.doc ""]

type nonrec get_ip_set_response = {
  ip_set : ip_set option;
      [@ocaml.doc
        "Information about the {!type-get_ip_set_response.ip_set} that you specified in the \
         [GetIPSet] request. For more information, see the following topics:\n\n\
        \ \n\
         {ul {- {!type-get_ip_set_response.ip_set}: Contains {!type-ip_set_descriptors}, \
         [IPSetId], and [Name]} {- {!type-ip_set_descriptors}: Contains an array of \
         {!type-ip_set_descriptor} objects. Each {!type-ip_set_descriptor} object contains [Type] \
         and [Value]}}"]
}
[@@ocaml.doc ""]

type nonrec get_ip_set_request = {
  ip_set_id : resource_id;
      [@ocaml.doc
        "The {!type-get_ip_set_request.ip_set_id} of the {!type-ip_set} that you want to get. \
         {!type-get_ip_set_request.ip_set_id} is returned by [CreateIPSet] and by [ListIPSets]."]
}
[@@ocaml.doc ""]

type nonrec geo_match_constraints = geo_match_constraint list [@@ocaml.doc ""]

type nonrec geo_match_set = {
  geo_match_constraints : geo_match_constraints;
      [@ocaml.doc
        "An array of {!type-geo_match_constraint} objects, which contain the country that you want \
         AWS WAF to search for."]
  name : resource_name option;
      [@ocaml.doc
        "A friendly name or description of the {!type-geo_match_set}. You can't change the name of \
         an {!type-geo_match_set} after you create it."]
  geo_match_set_id : resource_id;
      [@ocaml.doc
        "The {!type-geo_match_set.geo_match_set_id} for an {!type-geo_match_set}. You use \
         {!type-geo_match_set.geo_match_set_id} to get information about a {!type-geo_match_set} \
         (see {!type-geo_match_set}), update a {!type-geo_match_set} (see [UpdateGeoMatchSet]), \
         insert a {!type-geo_match_set} into a {!type-rule} or delete one from a {!type-rule} (see \
         [UpdateRule]), and delete a {!type-geo_match_set} from AWS WAF (see \
         [DeleteGeoMatchSet]).\n\n\
        \  {!type-geo_match_set.geo_match_set_id} is returned by [CreateGeoMatchSet] and by \
         [ListGeoMatchSets]."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  Contains one or more countries that AWS WAF will search for."]

type nonrec get_geo_match_set_response = {
  geo_match_set : geo_match_set option;
      [@ocaml.doc
        "Information about the {!type-get_geo_match_set_response.geo_match_set} that you specified \
         in the [GetGeoMatchSet] request. This includes the [Type], which for a \
         [GeoMatchContraint] is always {!type-country}, as well as the [Value], which is the \
         identifier for a specific country."]
}
[@@ocaml.doc ""]

type nonrec get_geo_match_set_request = {
  geo_match_set_id : resource_id;
      [@ocaml.doc
        "The {!type-get_geo_match_set_request.geo_match_set_id} of the {!type-geo_match_set} that \
         you want to get. {!type-get_geo_match_set_request.geo_match_set_id} is returned by \
         [CreateGeoMatchSet] and by [ListGeoMatchSets]."]
}
[@@ocaml.doc ""]

type nonrec change_token_status =
  | INSYNC [@ocaml.doc ""]
  | PENDING [@ocaml.doc ""]
  | PROVISIONED [@ocaml.doc ""]
[@@ocaml.doc ""]

type nonrec get_change_token_status_response = {
  change_token_status : change_token_status option; [@ocaml.doc "The status of the change token."]
}
[@@ocaml.doc ""]

type nonrec get_change_token_status_request = {
  change_token : change_token;
      [@ocaml.doc
        "The change token for which you want to get the status. This change token was previously \
         returned in the [GetChangeToken] response."]
}
[@@ocaml.doc ""]

type nonrec get_change_token_response = {
  change_token : change_token option;
      [@ocaml.doc
        "The {!type-get_change_token_response.change_token} that you used in the request. Use this \
         value in a [GetChangeTokenStatus] request to get the current status of the request."]
}
[@@ocaml.doc ""]

type nonrec get_change_token_request = unit [@@ocaml.doc ""]

type nonrec byte_match_tuples = byte_match_tuple list [@@ocaml.doc ""]

type nonrec byte_match_set = {
  byte_match_tuples : byte_match_tuples;
      [@ocaml.doc
        "Specifies the bytes (typically a string that corresponds with ASCII characters) that you \
         want AWS WAF to search for in web requests, the location in requests that you want AWS \
         WAF to search, and other settings."]
  name : resource_name option;
      [@ocaml.doc
        "A friendly name or description of the {!type-byte_match_set}. You can't change \
         {!type-byte_match_set.name} after you create a {!type-byte_match_set}."]
  byte_match_set_id : resource_id;
      [@ocaml.doc
        "The {!type-byte_match_set.byte_match_set_id} for a {!type-byte_match_set}. You use \
         {!type-byte_match_set.byte_match_set_id} to get information about a \
         {!type-byte_match_set} (see [GetByteMatchSet]), update a {!type-byte_match_set} (see \
         [UpdateByteMatchSet]), insert a {!type-byte_match_set} into a {!type-rule} or delete one \
         from a {!type-rule} (see [UpdateRule]), and delete a {!type-byte_match_set} from AWS WAF \
         (see [DeleteByteMatchSet]).\n\n\
        \  {!type-byte_match_set.byte_match_set_id} is returned by [CreateByteMatchSet] and by \
         [ListByteMatchSets]."]
}
[@@ocaml.doc
  "This is {b AWS WAF Classic} documentation. For more information, see {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/classic-waf-chapter.html }AWS WAF \
   Classic} in the developer guide.\n\n\
  \  {b For the latest version of AWS WAF}, use the AWS WAFV2 API and see the {{: \
   https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html }AWS WAF Developer \
   Guide}. With the latest version, AWS WAF has a single set of endpoints for regional and global \
   use. \n\n\
  \  In a [GetByteMatchSet] request, {!type-byte_match_set} is a complex type that contains the \
   {!type-byte_match_set.byte_match_set_id} and {!type-byte_match_set.name} of a \
   {!type-byte_match_set}, and the values that you specified when you updated the \
   {!type-byte_match_set}. \n\n\
  \ A complex type that contains {!type-byte_match_tuple} objects, which specify the parts of web \
   requests that you want AWS WAF to inspect and the values that you want AWS WAF to search for. \
   If a {!type-byte_match_set} contains more than one {!type-byte_match_tuple} object, a request \
   needs to match the settings in only one {!type-byte_match_tuple} to be considered a match."]

type nonrec get_byte_match_set_response = {
  byte_match_set : byte_match_set option;
      [@ocaml.doc
        "Information about the {!type-get_byte_match_set_response.byte_match_set} that you \
         specified in the [GetByteMatchSet] request. For more information, see the following \
         topics:\n\n\
        \ \n\
         {ul {- {!type-get_byte_match_set_response.byte_match_set}: Contains [ByteMatchSetId], \
         {!type-byte_match_tuples}, and [Name]} {- {!type-byte_match_tuples}: Contains an array of \
         {!type-byte_match_tuple} objects. Each {!type-byte_match_tuple} object contains \
         {!type-field_to_match}, {!type-positional_constraint}, [TargetString], and \
         {!type-text_transformation}} {- {!type-field_to_match}: Contains [Data] and [Type]}}"]
}
[@@ocaml.doc ""]

type nonrec get_byte_match_set_request = {
  byte_match_set_id : resource_id;
      [@ocaml.doc
        "The {!type-get_byte_match_set_request.byte_match_set_id} of the {!type-byte_match_set} \
         that you want to get. {!type-get_byte_match_set_request.byte_match_set_id} is returned by \
         [CreateByteMatchSet] and by [ListByteMatchSets]."]
}
[@@ocaml.doc ""]

type nonrec disassociate_web_acl_response = unit [@@ocaml.doc ""]

type nonrec disassociate_web_acl_request = {
  resource_arn : resource_arn;
      [@ocaml.doc
        "The ARN (Amazon Resource Name) of the resource from which the web ACL is being removed, \
         either an application load balancer or Amazon API Gateway stage.\n\n\
        \ The ARN should be in one of the following formats:\n\n\
        \ \n\
         {ul {- For an Application Load Balancer: \
         [arn:aws:elasticloadbalancing:region:account-id:loadbalancer/app/load-balancer-name/load-balancer-id \
         ]} {- For an Amazon API Gateway stage: \
         [arn:aws:apigateway:region::/restapis/api-id/stages/stage-name ]}}"]
}
[@@ocaml.doc ""]

type nonrec delete_xss_match_set_response = {
  change_token : change_token option;
      [@ocaml.doc
        "The {!type-delete_xss_match_set_response.change_token} that you used to submit the \
         [DeleteXssMatchSet] request. You can also use this value to query the status of the \
         request. For more information, see [GetChangeTokenStatus]."]
}
[@@ocaml.doc "The response to a request to delete an {!type-xss_match_set} from AWS WAF."]

type nonrec delete_xss_match_set_request = {
  change_token : change_token;
      [@ocaml.doc "The value returned by the most recent call to [GetChangeToken]."]
  xss_match_set_id : resource_id;
      [@ocaml.doc
        "The {!type-delete_xss_match_set_request.xss_match_set_id} of the {!type-xss_match_set} \
         that you want to delete. {!type-delete_xss_match_set_request.xss_match_set_id} is \
         returned by [CreateXssMatchSet] and by [ListXssMatchSets]."]
}
[@@ocaml.doc "A request to delete an {!type-xss_match_set} from AWS WAF."]

type nonrec delete_web_acl_response = {
  change_token : change_token option;
      [@ocaml.doc
        "The {!type-delete_web_acl_response.change_token} that you used to submit the \
         [DeleteWebACL] request. You can also use this value to query the status of the request. \
         For more information, see [GetChangeTokenStatus]."]
}
[@@ocaml.doc ""]

type nonrec delete_web_acl_request = {
  change_token : change_token;
      [@ocaml.doc "The value returned by the most recent call to [GetChangeToken]."]
  web_acl_id : resource_id;
      [@ocaml.doc
        "The {!type-delete_web_acl_request.web_acl_id} of the {!type-web_ac_l} that you want to \
         delete. {!type-delete_web_acl_request.web_acl_id} is returned by [CreateWebACL] and by \
         [ListWebACLs]."]
}
[@@ocaml.doc ""]

type nonrec delete_sql_injection_match_set_response = {
  change_token : change_token option;
      [@ocaml.doc
        "The {!type-delete_sql_injection_match_set_response.change_token} that you used to submit \
         the [DeleteSqlInjectionMatchSet] request. You can also use this value to query the status \
         of the request. For more information, see [GetChangeTokenStatus]."]
}
[@@ocaml.doc "The response to a request to delete a {!type-sql_injection_match_set} from AWS WAF."]

type nonrec delete_sql_injection_match_set_request = {
  change_token : change_token;
      [@ocaml.doc "The value returned by the most recent call to [GetChangeToken]."]
  sql_injection_match_set_id : resource_id;
      [@ocaml.doc
        "The {!type-delete_sql_injection_match_set_request.sql_injection_match_set_id} of the \
         {!type-sql_injection_match_set} that you want to delete. \
         {!type-delete_sql_injection_match_set_request.sql_injection_match_set_id} is returned by \
         [CreateSqlInjectionMatchSet] and by [ListSqlInjectionMatchSets]."]
}
[@@ocaml.doc "A request to delete a {!type-sql_injection_match_set} from AWS WAF."]

type nonrec delete_size_constraint_set_response = {
  change_token : change_token option;
      [@ocaml.doc
        "The {!type-delete_size_constraint_set_response.change_token} that you used to submit the \
         [DeleteSizeConstraintSet] request. You can also use this value to query the status of the \
         request. For more information, see [GetChangeTokenStatus]."]
}
[@@ocaml.doc ""]

type nonrec delete_size_constraint_set_request = {
  change_token : change_token;
      [@ocaml.doc "The value returned by the most recent call to [GetChangeToken]."]
  size_constraint_set_id : resource_id;
      [@ocaml.doc
        "The {!type-delete_size_constraint_set_request.size_constraint_set_id} of the \
         {!type-size_constraint_set} that you want to delete. \
         {!type-delete_size_constraint_set_request.size_constraint_set_id} is returned by \
         [CreateSizeConstraintSet] and by [ListSizeConstraintSets]."]
}
[@@ocaml.doc ""]

type nonrec delete_rule_response = {
  change_token : change_token option;
      [@ocaml.doc
        "The {!type-delete_rule_response.change_token} that you used to submit the [DeleteRule] \
         request. You can also use this value to query the status of the request. For more \
         information, see [GetChangeTokenStatus]."]
}
[@@ocaml.doc ""]

type nonrec delete_rule_request = {
  change_token : change_token;
      [@ocaml.doc "The value returned by the most recent call to [GetChangeToken]."]
  rule_id : resource_id;
      [@ocaml.doc
        "The {!type-delete_rule_request.rule_id} of the {!type-rule} that you want to delete. \
         {!type-delete_rule_request.rule_id} is returned by [CreateRule] and by [ListRules]."]
}
[@@ocaml.doc ""]

type nonrec delete_rule_group_response = {
  change_token : change_token option;
      [@ocaml.doc
        "The {!type-delete_rule_group_response.change_token} that you used to submit the \
         [DeleteRuleGroup] request. You can also use this value to query the status of the \
         request. For more information, see [GetChangeTokenStatus]."]
}
[@@ocaml.doc ""]

type nonrec delete_rule_group_request = {
  change_token : change_token;
      [@ocaml.doc "The value returned by the most recent call to [GetChangeToken]."]
  rule_group_id : resource_id;
      [@ocaml.doc
        "The {!type-delete_rule_group_request.rule_group_id} of the {!type-rule_group} that you \
         want to delete. {!type-delete_rule_group_request.rule_group_id} is returned by \
         [CreateRuleGroup] and by [ListRuleGroups]."]
}
[@@ocaml.doc ""]

type nonrec delete_regex_pattern_set_response = {
  change_token : change_token option;
      [@ocaml.doc
        "The {!type-delete_regex_pattern_set_response.change_token} that you used to submit the \
         [DeleteRegexPatternSet] request. You can also use this value to query the status of the \
         request. For more information, see [GetChangeTokenStatus]."]
}
[@@ocaml.doc ""]

type nonrec delete_regex_pattern_set_request = {
  change_token : change_token;
      [@ocaml.doc "The value returned by the most recent call to [GetChangeToken]."]
  regex_pattern_set_id : resource_id;
      [@ocaml.doc
        "The {!type-delete_regex_pattern_set_request.regex_pattern_set_id} of the \
         {!type-regex_pattern_set} that you want to delete. \
         {!type-delete_regex_pattern_set_request.regex_pattern_set_id} is returned by \
         [CreateRegexPatternSet] and by [ListRegexPatternSets]."]
}
[@@ocaml.doc ""]

type nonrec delete_regex_match_set_response = {
  change_token : change_token option;
      [@ocaml.doc
        "The {!type-delete_regex_match_set_response.change_token} that you used to submit the \
         [DeleteRegexMatchSet] request. You can also use this value to query the status of the \
         request. For more information, see [GetChangeTokenStatus]."]
}
[@@ocaml.doc ""]

type nonrec delete_regex_match_set_request = {
  change_token : change_token;
      [@ocaml.doc "The value returned by the most recent call to [GetChangeToken]."]
  regex_match_set_id : resource_id;
      [@ocaml.doc
        "The {!type-delete_regex_match_set_request.regex_match_set_id} of the \
         {!type-regex_match_set} that you want to delete. \
         {!type-delete_regex_match_set_request.regex_match_set_id} is returned by \
         [CreateRegexMatchSet] and by [ListRegexMatchSets]."]
}
[@@ocaml.doc ""]

type nonrec delete_rate_based_rule_response = {
  change_token : change_token option;
      [@ocaml.doc
        "The {!type-delete_rate_based_rule_response.change_token} that you used to submit the \
         [DeleteRateBasedRule] request. You can also use this value to query the status of the \
         request. For more information, see [GetChangeTokenStatus]."]
}
[@@ocaml.doc ""]

type nonrec delete_rate_based_rule_request = {
  change_token : change_token;
      [@ocaml.doc "The value returned by the most recent call to [GetChangeToken]."]
  rule_id : resource_id;
      [@ocaml.doc
        "The {!type-delete_rate_based_rule_request.rule_id} of the {!type-rate_based_rule} that \
         you want to delete. {!type-delete_rate_based_rule_request.rule_id} is returned by \
         [CreateRateBasedRule] and by [ListRateBasedRules]."]
}
[@@ocaml.doc ""]

type nonrec delete_permission_policy_response = unit [@@ocaml.doc ""]

type nonrec delete_permission_policy_request = {
  resource_arn : resource_arn;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the RuleGroup from which you want to delete the policy.\n\n\
        \ The user making the request must be the owner of the RuleGroup."]
}
[@@ocaml.doc ""]

type nonrec delete_logging_configuration_response = unit [@@ocaml.doc ""]

type nonrec delete_logging_configuration_request = {
  resource_arn : resource_arn;
      [@ocaml.doc
        "The Amazon Resource Name (ARN) of the web ACL from which you want to delete the \
         {!type-logging_configuration}."]
}
[@@ocaml.doc ""]

type nonrec delete_ip_set_response = {
  change_token : change_token option;
      [@ocaml.doc
        "The {!type-delete_ip_set_response.change_token} that you used to submit the [DeleteIPSet] \
         request. You can also use this value to query the status of the request. For more \
         information, see [GetChangeTokenStatus]."]
}
[@@ocaml.doc ""]

type nonrec delete_ip_set_request = {
  change_token : change_token;
      [@ocaml.doc "The value returned by the most recent call to [GetChangeToken]."]
  ip_set_id : resource_id;
      [@ocaml.doc
        "The {!type-delete_ip_set_request.ip_set_id} of the {!type-ip_set} that you want to \
         delete. {!type-delete_ip_set_request.ip_set_id} is returned by [CreateIPSet] and by \
         [ListIPSets]."]
}
[@@ocaml.doc ""]

type nonrec delete_geo_match_set_response = {
  change_token : change_token option;
      [@ocaml.doc
        "The {!type-delete_geo_match_set_response.change_token} that you used to submit the \
         [DeleteGeoMatchSet] request. You can also use this value to query the status of the \
         request. For more information, see [GetChangeTokenStatus]."]
}
[@@ocaml.doc ""]

type nonrec delete_geo_match_set_request = {
  change_token : change_token;
      [@ocaml.doc "The value returned by the most recent call to [GetChangeToken]."]
  geo_match_set_id : resource_id;
      [@ocaml.doc
        "The [GeoMatchSetID] of the {!type-geo_match_set} that you want to delete. \
         {!type-delete_geo_match_set_request.geo_match_set_id} is returned by [CreateGeoMatchSet] \
         and by [ListGeoMatchSets]."]
}
[@@ocaml.doc ""]

type nonrec delete_byte_match_set_response = {
  change_token : change_token option;
      [@ocaml.doc
        "The {!type-delete_byte_match_set_response.change_token} that you used to submit the \
         [DeleteByteMatchSet] request. You can also use this value to query the status of the \
         request. For more information, see [GetChangeTokenStatus]."]
}
[@@ocaml.doc ""]

type nonrec delete_byte_match_set_request = {
  change_token : change_token;
      [@ocaml.doc "The value returned by the most recent call to [GetChangeToken]."]
  byte_match_set_id : resource_id;
      [@ocaml.doc
        "The {!type-delete_byte_match_set_request.byte_match_set_id} of the {!type-byte_match_set} \
         that you want to delete. {!type-delete_byte_match_set_request.byte_match_set_id} is \
         returned by [CreateByteMatchSet] and by [ListByteMatchSets]."]
}
[@@ocaml.doc ""]

type nonrec create_xss_match_set_response = {
  change_token : change_token option;
      [@ocaml.doc
        "The {!type-create_xss_match_set_response.change_token} that you used to submit the \
         [CreateXssMatchSet] request. You can also use this value to query the status of the \
         request. For more information, see [GetChangeTokenStatus]."]
  xss_match_set : xss_match_set option;
      [@ocaml.doc "An {!type-create_xss_match_set_response.xss_match_set}."]
}
[@@ocaml.doc "The response to a [CreateXssMatchSet] request."]

type nonrec create_xss_match_set_request = {
  change_token : change_token;
      [@ocaml.doc "The value returned by the most recent call to [GetChangeToken]."]
  name : resource_name;
      [@ocaml.doc
        "A friendly name or description for the {!type-xss_match_set} that you're creating. You \
         can't change {!type-create_xss_match_set_request.name} after you create the \
         {!type-xss_match_set}."]
}
[@@ocaml.doc "A request to create an {!type-xss_match_set}."]

type nonrec create_web_acl_response = {
  change_token : change_token option;
      [@ocaml.doc
        "The {!type-create_web_acl_response.change_token} that you used to submit the \
         [CreateWebACL] request. You can also use this value to query the status of the request. \
         For more information, see [GetChangeTokenStatus]."]
  web_ac_l : web_ac_l option;
      [@ocaml.doc
        "The {!type-create_web_acl_response.web_ac_l} returned in the [CreateWebACL] response."]
}
[@@ocaml.doc ""]

type nonrec create_web_acl_request = {
  tags : tag_list option; [@ocaml.doc ""]
  change_token : change_token;
      [@ocaml.doc "The value returned by the most recent call to [GetChangeToken]."]
  default_action : waf_action;
      [@ocaml.doc
        "The action that you want AWS WAF to take when a request doesn't match the criteria \
         specified in any of the {!type-rule} objects that are associated with the \
         {!type-web_ac_l}."]
  metric_name : metric_name;
      [@ocaml.doc
        "A friendly name or description for the metrics for this {!type-web_ac_l}.The name can \
         contain only alphanumeric characters (A-Z, a-z, 0-9), with maximum length 128 and minimum \
         length one. It can't contain whitespace or metric names reserved for AWS WAF, including \
         \"All\" and \"Default_Action.\" You can't change \
         {!type-create_web_acl_request.metric_name} after you create the {!type-web_ac_l}."]
  name : resource_name;
      [@ocaml.doc
        "A friendly name or description of the {!type-web_ac_l}. You can't change \
         {!type-create_web_acl_request.name} after you create the {!type-web_ac_l}."]
}
[@@ocaml.doc ""]

type nonrec create_web_acl_migration_stack_response = {
  s3_object_url : s3_object_url; [@ocaml.doc "The URL of the template created in Amazon S3."]
}
[@@ocaml.doc ""]

type nonrec create_web_acl_migration_stack_request = {
  ignore_unsupported_type : ignore_unsupported_type;
      [@ocaml.doc
        "Indicates whether to exclude entities that can't be migrated or to stop the migration. \
         Set this to true to ignore unsupported entities in the web ACL during the migration. \
         Otherwise, if AWS WAF encounters unsupported entities, it stops the process and throws an \
         exception."]
  s3_bucket_name : s3_bucket_name;
      [@ocaml.doc
        "The name of the Amazon S3 bucket to store the CloudFormation template in. The S3 bucket \
         must be configured as follows for the migration: \n\n\
        \ \n\
         {ul {- The bucket name must start with [aws-waf-migration-]. For example, \
         [aws-waf-migration-my-web-acl].} {- The bucket must be in the Region where you are \
         deploying the template. For example, for a web ACL in us-west-2, you must use an Amazon \
         S3 bucket in us-west-2 and you must deploy the template stack to us-west-2.} {- The \
         bucket policies must permit the migration process to write data. For listings of the \
         bucket policies, see the Examples section.}}"]
  web_acl_id : resource_id;
      [@ocaml.doc "The UUID of the WAF Classic web ACL that you want to migrate to WAF v2."]
}
[@@ocaml.doc ""]

type nonrec create_sql_injection_match_set_response = {
  change_token : change_token option;
      [@ocaml.doc
        "The {!type-create_sql_injection_match_set_response.change_token} that you used to submit \
         the [CreateSqlInjectionMatchSet] request. You can also use this value to query the status \
         of the request. For more information, see [GetChangeTokenStatus]."]
  sql_injection_match_set : sql_injection_match_set option;
      [@ocaml.doc "A {!type-create_sql_injection_match_set_response.sql_injection_match_set}."]
}
[@@ocaml.doc "The response to a [CreateSqlInjectionMatchSet] request."]

type nonrec create_sql_injection_match_set_request = {
  change_token : change_token;
      [@ocaml.doc "The value returned by the most recent call to [GetChangeToken]."]
  name : resource_name;
      [@ocaml.doc
        "A friendly name or description for the {!type-sql_injection_match_set} that you're \
         creating. You can't change {!type-create_sql_injection_match_set_request.name} after you \
         create the {!type-sql_injection_match_set}."]
}
[@@ocaml.doc "A request to create a {!type-sql_injection_match_set}."]

type nonrec create_size_constraint_set_response = {
  change_token : change_token option;
      [@ocaml.doc
        "The {!type-create_size_constraint_set_response.change_token} that you used to submit the \
         [CreateSizeConstraintSet] request. You can also use this value to query the status of the \
         request. For more information, see [GetChangeTokenStatus]."]
  size_constraint_set : size_constraint_set option;
      [@ocaml.doc
        "A {!type-create_size_constraint_set_response.size_constraint_set} that contains no \
         {!type-size_constraint} objects."]
}
[@@ocaml.doc ""]

type nonrec create_size_constraint_set_request = {
  change_token : change_token;
      [@ocaml.doc "The value returned by the most recent call to [GetChangeToken]."]
  name : resource_name;
      [@ocaml.doc
        "A friendly name or description of the {!type-size_constraint_set}. You can't change \
         {!type-create_size_constraint_set_request.name} after you create a \
         {!type-size_constraint_set}."]
}
[@@ocaml.doc ""]

type nonrec create_rule_response = {
  change_token : change_token option;
      [@ocaml.doc
        "The {!type-create_rule_response.change_token} that you used to submit the [CreateRule] \
         request. You can also use this value to query the status of the request. For more \
         information, see [GetChangeTokenStatus]."]
  rule : rule option;
      [@ocaml.doc "The {!type-create_rule_response.rule} returned in the [CreateRule] response."]
}
[@@ocaml.doc ""]

type nonrec create_rule_request = {
  tags : tag_list option; [@ocaml.doc ""]
  change_token : change_token;
      [@ocaml.doc "The value returned by the most recent call to [GetChangeToken]."]
  metric_name : metric_name;
      [@ocaml.doc
        "A friendly name or description for the metrics for this {!type-rule}. The name can \
         contain only alphanumeric characters (A-Z, a-z, 0-9), with maximum length 128 and minimum \
         length one. It can't contain whitespace or metric names reserved for AWS WAF, including \
         \"All\" and \"Default_Action.\" You can't change the name of the metric after you create \
         the {!type-rule}."]
  name : resource_name;
      [@ocaml.doc
        "A friendly name or description of the {!type-rule}. You can't change the name of a \
         {!type-rule} after you create it."]
}
[@@ocaml.doc ""]

type nonrec create_rule_group_response = {
  change_token : change_token option;
      [@ocaml.doc
        "The {!type-create_rule_group_response.change_token} that you used to submit the \
         [CreateRuleGroup] request. You can also use this value to query the status of the \
         request. For more information, see [GetChangeTokenStatus]."]
  rule_group : rule_group option;
      [@ocaml.doc "An empty {!type-create_rule_group_response.rule_group}."]
}
[@@ocaml.doc ""]

type nonrec create_rule_group_request = {
  tags : tag_list option; [@ocaml.doc ""]
  change_token : change_token;
      [@ocaml.doc "The value returned by the most recent call to [GetChangeToken]."]
  metric_name : metric_name;
      [@ocaml.doc
        "A friendly name or description for the metrics for this {!type-rule_group}. The name can \
         contain only alphanumeric characters (A-Z, a-z, 0-9), with maximum length 128 and minimum \
         length one. It can't contain whitespace or metric names reserved for AWS WAF, including \
         \"All\" and \"Default_Action.\" You can't change the name of the metric after you create \
         the {!type-rule_group}."]
  name : resource_name;
      [@ocaml.doc
        "A friendly name or description of the {!type-rule_group}. You can't change \
         {!type-create_rule_group_request.name} after you create a {!type-rule_group}."]
}
[@@ocaml.doc ""]

type nonrec create_regex_pattern_set_response = {
  change_token : change_token option;
      [@ocaml.doc
        "The {!type-create_regex_pattern_set_response.change_token} that you used to submit the \
         [CreateRegexPatternSet] request. You can also use this value to query the status of the \
         request. For more information, see [GetChangeTokenStatus]."]
  regex_pattern_set : regex_pattern_set option;
      [@ocaml.doc
        "A {!type-create_regex_pattern_set_response.regex_pattern_set} that contains no objects."]
}
[@@ocaml.doc ""]

type nonrec create_regex_pattern_set_request = {
  change_token : change_token;
      [@ocaml.doc "The value returned by the most recent call to [GetChangeToken]."]
  name : resource_name;
      [@ocaml.doc
        "A friendly name or description of the {!type-regex_pattern_set}. You can't change \
         {!type-create_regex_pattern_set_request.name} after you create a \
         {!type-regex_pattern_set}."]
}
[@@ocaml.doc ""]

type nonrec create_regex_match_set_response = {
  change_token : change_token option;
      [@ocaml.doc
        "The {!type-create_regex_match_set_response.change_token} that you used to submit the \
         [CreateRegexMatchSet] request. You can also use this value to query the status of the \
         request. For more information, see [GetChangeTokenStatus]."]
  regex_match_set : regex_match_set option;
      [@ocaml.doc
        "A {!type-create_regex_match_set_response.regex_match_set} that contains no \
         {!type-regex_match_tuple} objects."]
}
[@@ocaml.doc ""]

type nonrec create_regex_match_set_request = {
  change_token : change_token;
      [@ocaml.doc "The value returned by the most recent call to [GetChangeToken]."]
  name : resource_name;
      [@ocaml.doc
        "A friendly name or description of the {!type-regex_match_set}. You can't change \
         {!type-create_regex_match_set_request.name} after you create a {!type-regex_match_set}."]
}
[@@ocaml.doc ""]

type nonrec create_rate_based_rule_response = {
  change_token : change_token option;
      [@ocaml.doc
        "The {!type-create_rate_based_rule_response.change_token} that you used to submit the \
         [CreateRateBasedRule] request. You can also use this value to query the status of the \
         request. For more information, see [GetChangeTokenStatus]."]
  rule : rate_based_rule option;
      [@ocaml.doc
        "The {!type-rate_based_rule} that is returned in the [CreateRateBasedRule] response."]
}
[@@ocaml.doc ""]

type nonrec create_rate_based_rule_request = {
  tags : tag_list option; [@ocaml.doc ""]
  change_token : change_token;
      [@ocaml.doc
        "The {!type-create_rate_based_rule_request.change_token} that you used to submit the \
         [CreateRateBasedRule] request. You can also use this value to query the status of the \
         request. For more information, see [GetChangeTokenStatus]."]
  rate_limit : rate_limit;
      [@ocaml.doc
        "The maximum number of requests, which have an identical value in the field that is \
         specified by {!type-create_rate_based_rule_request.rate_key}, allowed in a five-minute \
         period. If the number of requests exceeds the \
         {!type-create_rate_based_rule_request.rate_limit} and the other predicates specified in \
         the rule are also met, AWS WAF triggers the action that is specified for this rule."]
  rate_key : rate_key;
      [@ocaml.doc
        "The field that AWS WAF uses to determine if requests are likely arriving from a single \
         source and thus subject to rate monitoring. The only valid value for \
         {!type-create_rate_based_rule_request.rate_key} is [IP]. [IP] indicates that requests \
         that arrive from the same IP address are subject to the \
         {!type-create_rate_based_rule_request.rate_limit} that is specified in the \
         {!type-rate_based_rule}."]
  metric_name : metric_name;
      [@ocaml.doc
        "A friendly name or description for the metrics for this {!type-rate_based_rule}. The name \
         can contain only alphanumeric characters (A-Z, a-z, 0-9), with maximum length 128 and \
         minimum length one. It can't contain whitespace or metric names reserved for AWS WAF, \
         including \"All\" and \"Default_Action.\" You can't change the name of the metric after \
         you create the {!type-rate_based_rule}."]
  name : resource_name;
      [@ocaml.doc
        "A friendly name or description of the {!type-rate_based_rule}. You can't change the name \
         of a {!type-rate_based_rule} after you create it."]
}
[@@ocaml.doc ""]

type nonrec create_ip_set_response = {
  change_token : change_token option;
      [@ocaml.doc
        "The {!type-create_ip_set_response.change_token} that you used to submit the [CreateIPSet] \
         request. You can also use this value to query the status of the request. For more \
         information, see [GetChangeTokenStatus]."]
  ip_set : ip_set option;
      [@ocaml.doc
        "The {!type-create_ip_set_response.ip_set} returned in the [CreateIPSet] response."]
}
[@@ocaml.doc ""]

type nonrec create_ip_set_request = {
  change_token : change_token;
      [@ocaml.doc "The value returned by the most recent call to [GetChangeToken]."]
  name : resource_name;
      [@ocaml.doc
        "A friendly name or description of the {!type-ip_set}. You can't change \
         {!type-create_ip_set_request.name} after you create the {!type-ip_set}."]
}
[@@ocaml.doc ""]

type nonrec create_geo_match_set_response = {
  change_token : change_token option;
      [@ocaml.doc
        "The {!type-create_geo_match_set_response.change_token} that you used to submit the \
         [CreateGeoMatchSet] request. You can also use this value to query the status of the \
         request. For more information, see [GetChangeTokenStatus]."]
  geo_match_set : geo_match_set option;
      [@ocaml.doc
        "The {!type-create_geo_match_set_response.geo_match_set} returned in the \
         [CreateGeoMatchSet] response. The {!type-create_geo_match_set_response.geo_match_set} \
         contains no {!type-geo_match_constraints}."]
}
[@@ocaml.doc ""]

type nonrec create_geo_match_set_request = {
  change_token : change_token;
      [@ocaml.doc "The value returned by the most recent call to [GetChangeToken]."]
  name : resource_name;
      [@ocaml.doc
        "A friendly name or description of the {!type-geo_match_set}. You can't change \
         {!type-create_geo_match_set_request.name} after you create the {!type-geo_match_set}."]
}
[@@ocaml.doc ""]

type nonrec create_byte_match_set_response = {
  change_token : change_token option;
      [@ocaml.doc
        "The {!type-create_byte_match_set_response.change_token} that you used to submit the \
         [CreateByteMatchSet] request. You can also use this value to query the status of the \
         request. For more information, see [GetChangeTokenStatus]."]
  byte_match_set : byte_match_set option;
      [@ocaml.doc
        "A {!type-create_byte_match_set_response.byte_match_set} that contains no \
         {!type-byte_match_tuple} objects."]
}
[@@ocaml.doc ""]

type nonrec create_byte_match_set_request = {
  change_token : change_token;
      [@ocaml.doc "The value returned by the most recent call to [GetChangeToken]."]
  name : resource_name;
      [@ocaml.doc
        "A friendly name or description of the {!type-byte_match_set}. You can't change \
         {!type-create_byte_match_set_request.name} after you create a {!type-byte_match_set}."]
}
[@@ocaml.doc ""]

type nonrec associate_web_acl_response = unit [@@ocaml.doc ""]

type nonrec associate_web_acl_request = {
  resource_arn : resource_arn;
      [@ocaml.doc
        "The ARN (Amazon Resource Name) of the resource to be protected, either an application \
         load balancer or Amazon API Gateway stage. \n\n\
        \ The ARN should be in one of the following formats:\n\n\
        \ \n\
         {ul {- For an Application Load Balancer: \
         [arn:aws:elasticloadbalancing:region:account-id:loadbalancer/app/load-balancer-name/load-balancer-id \
         ]} {- For an Amazon API Gateway stage: \
         [arn:aws:apigateway:region::/restapis/api-id/stages/stage-name ]}}"]
  web_acl_id : resource_id; [@ocaml.doc "A unique identifier (ID) for the web ACL."]
}
[@@ocaml.doc ""]
