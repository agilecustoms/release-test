# github-token instead of App: token minted by a pre-step from the App key, passed as github-token
setup() {
  new_history; commit "fix: a bug"
  PRE_STEPS='- id: tok
  uses: actions/create-github-app-token@v3
  with:
    client-id: ${{ vars.RELEASE_APP_CLIENT_ID }}
    private-key: ${{ secrets.RELEASE_APP_PRIVATE_KEY }}
    permission-contents: write'
  WITH='github-token: ${{ steps.tok.outputs.token }}'
  workflow; push main; wait_run
}
check() {
  expect_conclusion success
  expect_tags latest v1 v1.2 v1.2.3 v1.2.4
  expect_release_commit v1.2.4
  expect_gh_release v1.2.4 false
}
