setup() { new_history; commit "just a change"; workflow; push main; wait_run; }
check() { expect_conclusion failure; expect_log 'Unable to generate new version'; expect_tags latest v1 v1.2 v1.2.3; expect_no_release_commit; }
