setup() {
  new_history
  commit "fix: dev change"
  ENVIRONMENT=''; WITH='dev-release: true
version: 1.5.0'
  workflow; push feature/x; wait_run
}
check() {
  expect_conclusion failure; expect_log "explicit version cannot be used with dev-release"
}
