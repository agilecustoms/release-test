setup() { maint_setup; commit "fix: m"; workflow; push 1.x.x; wait_run; }
check() { expect_conclusion success; expect_release_commit v1.5.6; expect_tags latest v1 v1.5 v1.5.5 v1.5.6 v2 v2.1 v2.1.0; expect_tag_on v1.5; expect_tag_on v1; expect_tag_on latest v2.1.0; expect_gh_release v1.5.6 false; note "channel output: $(echo "$RUN_LOG" | grep -m1 -oE 'channel=[^ ]+' )"; }
