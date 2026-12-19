setup() {
  new_history
  release_yml <<'Y'
types:
  deps: { section: Dependencies }
Y
  commit deps:\ bump\ x
  workflow; push main; wait_run
}
check() {
  expect_conclusion failure; expect_log "release: required"
}
