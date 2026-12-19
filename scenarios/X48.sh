setup() { new_history; commit "fix: a"; WITH="dry-run: true
pre-publish-script: exit 1"; workflow; push main; wait_run; }
check() { expect_conclusion success; }
