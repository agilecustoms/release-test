setup() {
  new_history
  commit "fix: dev change"
  ENVIRONMENT=''; WITH='dev-release: true
npm-publish: true'
  workflow; push feature/n; wait_run
}
check() {
  expect_conclusion success; expect_no_log "npm publish"
}
