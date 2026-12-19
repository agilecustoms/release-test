setup() {
  new_history
  commit "fix: dev change"
  ENVIRONMENT=''; WITH='dev-release: true'
  workflow; push bugfix/x; wait_run
}
check() {
  expect_conclusion failure; expect_log "must start with .feature/."; expect_log "Release generation"
}
