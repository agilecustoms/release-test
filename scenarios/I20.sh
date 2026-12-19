setup() { new_history; commit "fix: a"; ENVIRONMENT=''; WITH=''; workflow; push random; wait_run; }
check() { expect_conclusion failure; expect_log 'not found in branches'; expect_tags latest v1 v1.2 v1.2.3; }
