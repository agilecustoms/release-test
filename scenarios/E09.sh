setup() {
  new_history
  commit fix:\ a
  WITH="$APP_WITH
config: |
  tagformat: x"
  workflow; push main; wait_run
}
check() {
  expect_conclusion failure; expect_log "config input: unknown key"; expect_no_release_commit
}
