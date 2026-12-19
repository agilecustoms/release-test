setup() {
  new_history
  release_yml <<'Y'
- main
- next
Y
  commit fix:\ a
  workflow; push main; wait_run
}
check() {
  expect_conclusion failure; expect_log "expected a mapping"
}
