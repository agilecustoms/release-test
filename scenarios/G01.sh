setup() {
  new_history
  commit fix:\ a
  workflow; push main; wait_run
}
check() {
  expect_conclusion success; expect_file CHANGELOG.md "^# Changelog"; expect_file CHANGELOG.md "^## \[1\.2\.4\]"
}
