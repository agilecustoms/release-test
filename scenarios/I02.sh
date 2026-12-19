setup() { maint_setup; commit "feat: m"; workflow; push 1.x.x; wait_run; }
check() { expect_conclusion success; expect_release_commit v1.6.0; expect_tag_on v1; }
