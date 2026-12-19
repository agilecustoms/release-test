setup() {
  new_history
  release_yml <<'Y'
tagformat: x
Y
  commit fix:\ a
  workflow; push main; wait_run
}
check() {
  expect_conclusion failure; expect_log "unknown key \"tagformat\""; expect_no_release_commit
}
