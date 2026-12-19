setup() { new_history; commit "fix: a"; WITH="$APP_WITH
pre-publish-script: test \"\$GITHUB_RUN_ATTEMPT\" != 1"; workflow; push main; wait_run
  [ "$CONCLUSION" = failure ] && ok "attempt 1 failed" || bad "attempt 1: $CONCLUSION"
  gh run rerun -R $REPO "$RUN_ID" >/dev/null; sleep 15; local i; for i in $(seq 1 60); do s=$(gh run view -R $REPO "$RUN_ID" --json status,conclusion --jq '"\(.status) \(.conclusion)"'); case "$s" in completed*) CONCLUSION=${s#completed }; break;; esac; sleep 10; done; fetch_remote; }
check() { expect_conclusion success; expect_tags latest v1 v1.2 v1.2.3 v1.2.4; expect_release_commit v1.2.4; }
