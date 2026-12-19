setup() { new_history; commit "fix: a"; WITH="$APP_WITH
version-bump: major"; workflow; push main; wait_run; }
check() { expect_conclusion failure; expect_log 'Invalid version-bump'; expect_no_release_commit; }
