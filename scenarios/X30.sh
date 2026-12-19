setup() { new_history; commit "fix: a"; WITH="$APP_WITH
summary: 'tok \${{ github.token }} \${version}'"; POST_STEPS='- if: always()
  run: cat "$GITHUB_STEP_SUMMARY" | sed "s/^/SUMMARY| /"'; workflow; push main; wait_run; }
check() { expect_conclusion success; note "summary line: $(echo "$RUN_LOG" | grep -m1 'SUMMARY| tok' | sed 's/.*SUMMARY| //')"; }
