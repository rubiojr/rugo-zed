; Method definition without modifier, e.g. `def foo`
(body_statement
  (method
    "def" @context
    name: (_) @name) @item)

; Root method definition without modifier, e.g. `def foo`
(program
  (method
    "def" @context
    name: (_) @name) @item)

; Root singleton method definition, e.g. `def Point.distance`
(program
  (singleton_method
    "def" @context
    object: (_) @context
    "." @context
    name: (_) @name) @item)

; Singleton method definition without modifier
(body_statement
  (singleton_method
    "def" @context
    object: (_) @context
    "." @context
    name: (_) @name) @item)

; Constant assignment
(assignment
  left: (constant) @name) @item

; Root RATS-style test methods: `rats "name"`
(program
  (call
    method: (identifier) @_run @name
    (#any-of? @_run "rats" "test" "bench")
    arguments: (argument_list
      .
      (string) @name)) @item)
