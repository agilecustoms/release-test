setup() { new_history; commit "fix: a"; WITH="$APP_WITH
summary: ''"; POST_STEPS='- if: always()
  run: wc -c < "$GITHUB_STEP_SUMMARY" | sed "s/^/SUMMARYSIZE=/"'; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_log 'SUMMARYSIZE= *0$'; }
