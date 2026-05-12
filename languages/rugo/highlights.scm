; Variables
[
  (identifier)
  (global_variable)
] @variable

; Keywords — definition
[
  "def"
] @keyword.function

; Keywords — conditional
[
  "case"
  "else"
  "elsif"
  "if"
  "then"
] @keyword.control.conditional

; Keywords — loop
[
  "do"
  "for"
  "while"
] @keyword.control.repeat

; Keywords — flow return/jump
[
  "break"
  "next"
  "return"
] @keyword.control.return

; Keywords — general
[
  "end"
  "in"
] @keyword

; Function calls
(call
  method: [
    (identifier)
    (constant)
  ] @function.method)

; Function definitions
(method
  name: [
    (identifier)
    (constant)
  ] @function.method)

(singleton_method
  name: [
    (identifier)
    (constant)
  ] @function.method)

(method_parameters
  [
    (identifier) @variable.parameter
    (optional_parameter
      name: (identifier) @variable.parameter)
  ])

; Identifiers
(constant) @type

((constant) @constant
  (#match? @constant "^[A-Z\\d_]+$"))

(self) @variable.special

; Rugo-specific keyword identifiers (placed after the generic patterns so
; they override the @variable / @function.method captures).
((identifier) @keyword.control.conditional
  (#any-of? @keyword.control.conditional "of"))

((identifier) @keyword.function
  (#any-of? @keyword.function "fn" "struct"))

((identifier) @keyword.control.exception
  (#any-of? @keyword.control.exception "try" "or" "raise"))

((identifier) @keyword
  (#any-of? @keyword "spawn" "parallel"))

((identifier) @keyword.import
  (#any-of? @keyword.import "use" "import" "require" "embed" "as" "with"))

; Builtins
((identifier) @function.builtin
  (#any-of? @function.builtin
    "puts" "print" "len" "append" "raise" "type_of" "exit"))

; Literals
[
  (string)
  (bare_string)
  (subshell)
] @string

(escape_sequence) @string.escape

[
  (integer)
  (float)
] @number

[
  (true)
  (false)
] @boolean

(nil) @constant.builtin

(comment) @comment

; Operators
[
  "!"
  "+"
  "-"
  "*"
  "/"
  "%"
  ">"
  "<"
  "<="
  ">="
  "=="
  "!="
  "||"
  "&&"
  "="
  "*="
  "/="
  "%="
  "+="
  "-="
  "=>"
  "->"
  (operator)
] @operator

[
  ","
  ";"
  "."
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(interpolation
  "#{" @punctuation.special
  "}" @punctuation.special) @embedded
