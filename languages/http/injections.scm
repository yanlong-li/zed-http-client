; Delegate structured request bodies to the corresponding Zed language grammar.
((json_body) @injection.content
  (#set! injection.language "json"))

((xml_body) @injection.content
  (#set! injection.language "xml"))

((graphql_data) @injection.content
  (#set! injection.language "graphql"))

; Inline response handlers use JetBrains-style {% ... %} JavaScript blocks.
((res_handler_script
  (script) @injection.content)
  (#offset! @injection.content 0 2 0 -2)
  (#set! injection.language "javascript"))

; JSON and XML may be represented as raw_body when their opening token is not
; sufficient for the HTTP grammar to classify the body. Use Content-Type then.
((request
  header: (header
    name: (header_entity) @_content_type
    value: (value) @_content_type_value)
  body: (raw_body) @injection.content)
  (#match? @_content_type "(?i)^content-type$")
  (#match? @_content_type_value "(?i)^application/(?:[a-z0-9.+-]+\\+)?json")
  (#set! injection.language "json"))

((request
  header: (header
    name: (header_entity) @_content_type
    value: (value) @_content_type_value)
  body: (raw_body) @injection.content)
  (#match? @_content_type "(?i)^content-type$")
  (#match? @_content_type_value "(?i)^(?:application|text)/(?:[a-z0-9.+-]+\\+)?xml")
  (#set! injection.language "xml"))
