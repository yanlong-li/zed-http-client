(
  (section
    (request
      method: (method) @run
      url: (target_url)))
  (#set! tag "http-request"))

(
  (section
    (request
      . url: (target_url) @run))
  (#set! tag "http-request"))
