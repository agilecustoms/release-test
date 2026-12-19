setup() { new_history; commit "no type"; WITH="$APP_WITH
version-bump: default-minor"; workflow; push next; wait_run; }
check() { expect_conclusion success; expect_release_commit v1.3.0-beta.1; }
