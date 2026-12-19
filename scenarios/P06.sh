setup() { new_history; commit "fix: a"; WITH="$APP_WITH
aws-ecr: true"; workflow; push main; wait_run; }
check() { expect_conclusion failure; expect_log 'aws-account, aws-region, and aws-role must all be provided'; }
