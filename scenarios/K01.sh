setup() { new_history; commit "fix: a"; WITH="$APP_WITH
dry-run: true"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_tags latest v1 v1.2 v1.2.3; expect_no_release_commit; expect_no_gh_release; expect_log 'Dry run summary'; expect_log '1\.2\.4'; expect_output 1.2.4 v1.2.4; }
