setup() { new_history; commit "fix: a"; WITH="dry-run: true
summary: CUSTOM-X49"; POST_STEPS='- if: always()
  run: cat "$GITHUB_STEP_SUMMARY" | sed "s/^/SUMMARY| /"'; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_log 'SUMMARY\| ### Dry run'; expect_no_log 'SUMMARY\| CUSTOM-X49'; }
