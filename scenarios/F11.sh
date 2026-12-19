setup() { new_history v0.3.0 v0.3 v0 latest; commit "feat!: big"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_release_commit v1.0.0; }
