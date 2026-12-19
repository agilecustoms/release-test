setup() { new_history; mkdir s3; echo x > s3/a.txt; git add -A; git commit -qm "s3 dir"; commit "fix: a"; WITH='dry-run: true
aws-account: "123456789012"
aws-region: us-east-1
aws-role: ci/none
aws-s3-bucket: none
aws-ecr: true'; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_no_log 'configure-aws-credentials'; expect_no_release_commit; }
