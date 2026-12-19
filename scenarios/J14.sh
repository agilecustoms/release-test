setup() {
  new_history
  commit "fix: dev change"
  ENVIRONMENT=''; WITH='dev-release: true
dry-run: true'
  workflow; push feature/d; wait_run
}
check() {
  expect_conclusion success; note "summary lines in log: $(echo "$RUN_LOG" | grep -cE "Dry run summary|### Released")"
}
