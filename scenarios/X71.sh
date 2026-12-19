setup() { new_history; echo "not a dir" > s3; git add -A; git commit -qm "s3 file"; commit "fix: a"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_no_log 'configure-aws-credentials'; }
