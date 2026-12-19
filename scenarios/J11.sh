setup() {
  new_history
  release_yml <<'Y'
tagformat: x
Y
  commit "fix: dev change"
  ENVIRONMENT=''; WITH='dev-release: true'
  workflow; push feature/i; wait_run
}
check() {
  expect_conclusion failure; expect_log "unknown key"
}
