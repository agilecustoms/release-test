setup() { new_history; commit "fix: a"; POST_STEPS='- if: always()
  run: cat "$GITHUB_STEP_SUMMARY" | sed "s/^/SUMMARY| /"'; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_log 'SUMMARY\| ### Released 1\.2\.4$'; }
