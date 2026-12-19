setup() { new_history; commit "fix: a"; WITH="$APP_WITH
summary: 'x \$(id) \`whoami\` \${version}'"; POST_STEPS='- if: always()
  run: cat "$GITHUB_STEP_SUMMARY" | sed "s/^/SUMMARY| /"'; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_log 'SUMMARY\| x \$\(id\) `whoami` 1\.2\.4$'; expect_no_log 'uid=[0-9]'; }
