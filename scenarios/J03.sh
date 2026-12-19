setup() {
  new_history
  release_yml <<'Y'
dev-branch-prefix: ''
Y
  commit "fix: dev change"
  ENVIRONMENT=''; WITH='dev-release: true'
  workflow; push bugfix/x; wait_run
}
check() {
  expect_conclusion success; expect_output bugfix-x bugfix-x
}
