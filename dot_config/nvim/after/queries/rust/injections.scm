(macro_invocation
  macro: (identifier) @_macro
  (#any-of? @_macro "edn" "query")
  (token_tree) @injection.content
  (#set! injection.language "clojure")
  (#offset! @injection.content 0 1 0 -1))
