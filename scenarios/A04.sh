# trigger pull_request
setup() {
  new_history; commit "fix: a bug"; push_only main
  git checkout -q -b pr-a04
  commit "feat: in PR"
  ON='pull_request:'
  ENVIRONMENT=''
  workflow; push pr-a04
  gh pr create -R $REPO --base main --head pr-a04 --title "feat: A04" --body "scenario A04" >/dev/null
  wait_run "$SHA" pull_request
}
check() {
  expect_conclusion failure
  expect_log "doesn't support on: pull_request"
  expect_tags latest v1 v1.2 v1.2.3
  expect_no_log 'Release generation.*##\[group\]'
}
cleanup() { gh pr close -R $REPO pr-a04 >/dev/null 2>&1; }
