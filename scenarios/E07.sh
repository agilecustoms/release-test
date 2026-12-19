setup() {
  new_history
  release_yml <<'Y'
changelog: { file: HISTORY.md }
Y
  commit fix:\ a
  WITH="$APP_WITH
config: |
  changelog: { title: \"# History\" }"
  workflow; push main; wait_run
}
check() {
  expect_conclusion success; expect_file HISTORY.md "^# History"; expect_no_file CHANGELOG.md
}
