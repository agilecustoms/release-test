setup() { new_history; commit "fix: a"; push_only main; git checkout -q -B pr-k04; commit "feat: in PR"; ON='pull_request:'; ENVIRONMENT=''; WITH='dry-run: true'; workflow; push pr-k04
  gh pr create -R $REPO --base main --head pr-k04 --title "feat: K04" --body "K04" >/dev/null; wait_run "$SHA" pull_request; }
check() { note "dry-run on pull_request: result $CONCLUSION err: $(first_error 140)"; }
cleanup() { gh pr close -R $REPO pr-k04 >/dev/null 2>&1; }
