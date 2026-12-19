setup() { new_history; mkdir s3; echo a > s3/a.txt; git add -A; git commit -qm s3; commit "fix: a"; WITH="$APP_WITH
aws-account: '123456789012'
aws-region: us-east-1
aws-role: ci/publisher"; workflow; push main; wait_run; }
check() { expect_conclusion failure; expect_log 'aws-s3-bucket must be provided'; }
