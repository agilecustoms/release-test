setup() {
  new_history
  release_yml <<'Y'
types:
  perf: false
Y
  commit perf:\ faster
  workflow; push main; wait_run
}
check() {
  expect_conclusion failure; expect_log "Unable to generate new version"
}
