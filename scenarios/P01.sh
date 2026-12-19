setup() { new_history; mkdir s3; echo a > s3/a.txt; git add -A; git commit -qm s3; commit "fix: a"; workflow; push main; wait_run; }
check() { expect_conclusion failure; expect_log 'aws-account, aws-region, and aws-role must all be provided'; expect_no_release_commit; }
