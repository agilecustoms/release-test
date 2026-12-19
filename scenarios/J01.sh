setup() {
  new_history
  commit "fix: dev change"
  ENVIRONMENT=''; WITH='dev-release: true'
  workflow; push feature/login; wait_run
}
check() {
  expect_conclusion success; expect_tags latest v1 v1.2 v1.2.3; expect_no_release_commit; expect_no_gh_release; expect_output feature-login feature-login
}
