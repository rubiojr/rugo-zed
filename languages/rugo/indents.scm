(method
  "end" @end) @indent

(singleton_method
  "end" @end) @indent

(if
  "end" @end) @indent

(case
  "end" @end) @indent

; `while` and `for` wrap their body in a `do` block which holds the `end` token.
(do
  "end" @end) @indent

(do_block
  "end" @end) @indent

[
  (else)
  (elsif)
] @outdent

(_
  "["
  "]" @end) @indent

(_
  "{"
  "}" @end) @indent

(_
  "("
  ")" @end) @indent
