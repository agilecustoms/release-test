setup() {
  new_history
  release_yml <<'Y'
changelog: { title: "# History" }
Y
  commit fix:\ a
  workflow; push main; wait_run
}
check() {
  expect_conclusion success; expect_file CHANGELOG.md "^# History"
}
