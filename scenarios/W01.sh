# release through the wrapper gha-release@test (company defaults inside the wrapper)
setup() { ACTION=agilecustoms/gha-release@test; WRAP_WITH='app-private-key: ${{ secrets.RELEASE_APP_PRIVATE_KEY }}'; new_history; commit "fix: a"; WITH="$WRAP_WITH"; POST_STEPS='- if: always()
  run: cat "$GITHUB_STEP_SUMMARY" | sed "s/^/SUMMARY| /"'; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_release_commit v1.2.4; expect_gh_release v1.2.4; expect_step 'Summary' success; expect_log 'SUMMARY: ### Released \$\{version\} :pushpin:'; expect_log 'OUT version=1\.2\.4 '; }
