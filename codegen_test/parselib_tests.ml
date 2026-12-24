let () =
  Alcotest.run "Codegen"
    [
      ("SafeNames", SafeNames_test.test_suite);
      ("Docs", Docs_test.test_suite);
      ("Printing", Printing_test.test_suite);
    ]
