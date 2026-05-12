("(" @open
  ")" @close)

("[" @open
  "]" @close)

("{" @open
  "}" @close)

("\"" @open
  "\"" @close
  (#set! rainbow.exclude))

("do" @open
  "end" @close)

(interpolation
  "#{" @open
  "}" @close
  (#set! rainbow.exclude))

(if
  "if" @open
  "end" @close)

(_
  .
  "def" @open
  "end" @close)
