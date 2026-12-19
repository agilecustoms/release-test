setup() { new_history; commit "change w/o prefix"; commit "feat: real"; WITH="$APP_WITH
version-bump: default-patch"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_release_commit v1.3.0; expect_gh_release v1.3.0 false real; }
