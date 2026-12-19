setup() {
  new_history
  release_yml <<'Y'
branches: [main, a, b, c]
Y
  commit fix:\ a
  workflow; push main; wait_run
}
check() {
  expect_conclusion failure; expect_log "1 to 3 release branches"
}
