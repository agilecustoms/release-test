setup() { new_history; commit "feat!: big"; WITH="$APP_WITH
version-bump: default-patch"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_release_commit v2.0.0; }
