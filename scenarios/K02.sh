setup() { new_history; commit "fix: a"; WITH='dry-run: true'; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_no_release_commit; }
