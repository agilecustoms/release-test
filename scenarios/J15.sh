setup() {
  new_history
  commit "fix: dev change"
  ENVIRONMENT=''; WITH='dev-release: true
summary: CUSTOM-SUMMARY'
  workflow; push feature/s; wait_run
}
check() {
  expect_conclusion success; expect_no_log "CUSTOM-SUMMARY\" >> "
}
