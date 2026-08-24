(comment) @comment
(request_separator) @comment
(method) @keyword
(http_version) @keyword
(status_code) @constant.numeric
(status_text) @constant.language
(target_url) @string.special
(header name: (header_entity) @property)
(header value: (value) @string)
(variable) @variable
(variable_declaration name: (identifier) @variable)
(variable_declaration value: (value) @string)
(header name: (header_entity) @type)
(pre_request_script) @comment
(res_handler_script) @comment
(res_redirect path: (path) @string.special)
(json_body) @string.special
(xml_body) @string.special
(graphql_body) @string.special
(multipart_form_data) @string.special
(external_body) @string.special
