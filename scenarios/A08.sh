# no App, no github-token, release-gh default
setup() { new_history; commit "fix: a bug"; WITH=''; workflow; push main; wait_run; }
check() { expect_conclusion failure; expect_log "required to create GH release"; expect_tags latest v1 v1.2 v1.2.3; expect_no_release_commit; }
