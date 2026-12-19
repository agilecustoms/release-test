setup() { new_history; fixture java; commit "fix: d"; ENVIRONMENT=''; WITH='dev-release: true'; workflow; push feature/j; wait_run; }
check() { expect_conclusion success; expect_no_log 'Setup Java'; expect_no_release_commit; }
