setup() { new_history; commit "feat!: x"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_tags latest v1 v1.2 v1.2.3 v2 v2.0 v2.0.0; expect_tag_on v1 v1.2.3; expect_tag_on v1.2 v1.2.3; expect_tag_on latest; }
