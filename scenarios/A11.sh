# wrong App private key
setup() {
  new_history; commit "fix: a bug"
  WITH='app-client-id: ${{ vars.RELEASE_APP_CLIENT_ID }}
app-private-key: not-a-key'
  workflow; push main; wait_run
}
check() { expect_conclusion failure; expect_tags latest v1 v1.2 v1.2.3; expect_no_release_commit; expect_log 'GitHub App token|private'; }
