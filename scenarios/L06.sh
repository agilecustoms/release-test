setup() {
  new_history
  fixture python
  commit "fix: a"
  workflow; push main; wait_run
}
check() {
  expect_conclusion success; expect_file pyproject.toml "^version = \"1.2.4\""
}
