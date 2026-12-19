setup() {
  new_history
  fixture node
  commit "fix: a"
  workflow; push main; wait_run
}
check() {
  expect_conclusion success; expect_file package.json "\"version\": \"1.2.4\""
}
