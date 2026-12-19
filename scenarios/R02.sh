setup() { new_history; commit "fix: a"; WITH="$APP_WITH
summary: 'v=\${version} again \${version}'"; POST_STEPS='- if: always()
  run: cat "$GITHUB_STEP_SUMMARY" | sed "s/^/SUMMARY| /"'; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_log 'SUMMARY\| v=1\.2\.4 again 1\.2\.4$'; }
