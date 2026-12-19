setup() { new_history; commit "change w/o prefix"; WITH="$APP_WITH
version-bump: default-patch"; workflow "workflow"; push main; wait_run; }
check() { expect_conclusion success; expect_no_file CHANGELOG.md; }
