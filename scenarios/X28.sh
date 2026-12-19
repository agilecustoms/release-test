setup() { new_history; commit "fix: a"; WITH="$APP_WITH
pre-publish-script: git tag v1.2.4 HEAD~1"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_tag_on v1.2.4; }
