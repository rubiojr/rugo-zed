; RATS-style test cases: `rats "test name"`
((call
  method: (identifier) @run
  (#eq? @run "rats")
  arguments: (argument_list
    .
    (string
      (string_content) @name @RUGO_TEST_NAME))) @_rugo-test
  (#set! tag rugo-test))

; Benchmarks: `bench "name"`
((call
  method: (identifier) @run
  (#eq? @run "bench")
  arguments: (argument_list
    .
    (string
      (string_content) @name @RUGO_BENCH_NAME))) @_rugo-bench
  (#set! tag rugo-bench))
