setup() { maint_setup; commit "fix: m"; workflow; push 1.5.x; wait_run; }
check() { expect_conclusion success; expect_release_commit v1.5.6; expect_tag_on v1.5; expect_tag_on v1 v1.5.5; }
