setup() {
  new_history
  commit "fix: dev change"
  ENVIRONMENT=''; WITH='dev-release: true
pre-publish-script: echo PRE-PUBLISH-RAN'
  workflow; push feature/p; wait_run
}
check() {
  expect_conclusion success; expect_no_log "^[^#]*PRE-PUBLISH-RAN$"
}
