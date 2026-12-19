setup() {
  new_history
  release_yml <<'Y'
changelog: { file: docs/CHANGELOG.md }
Y
  commit fix:\ a
  workflow; push main; wait_run
}
check() {
  expect_conclusion success; expect_file docs/CHANGELOG.md "1\.2\.4"
}
