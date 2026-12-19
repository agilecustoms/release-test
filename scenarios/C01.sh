setup() { new_history; commit "change w/o prefix"; WITH="$APP_WITH
version-bump: default-patch"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_tags latest v1 v1.2 v1.2.3 v1.2.4; expect_no_gh_release; expect_no_file CHANGELOG.md; note "head: $(head_msg)"; }
