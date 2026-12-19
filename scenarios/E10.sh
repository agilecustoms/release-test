setup() {
  new_history
  release_yml <<'Y'
branches: [main
tag-format: x
Y
  commit fix:\ a
  workflow; push main; wait_run
}
check() {
  expect_conclusion failure; expect_log "invalid YAML"; expect_no_release_commit
}
