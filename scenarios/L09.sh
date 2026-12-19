setup() {
  new_history
  fixture uv
  commit "fix: a"
  workflow; push main; wait_run
}
check() {
  expect_conclusion success; expect_file pyproject.toml "^version = \"1.2.4\""; expect_file uv.lock "version = \"1.2.4\""
}
