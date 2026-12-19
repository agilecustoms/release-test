# only app-private-key
setup() { new_history; commit "fix: a bug"; WITH='app-private-key: ${{ secrets.RELEASE_APP_PRIVATE_KEY }}'; workflow; push main; wait_run; }
check() { expect_conclusion failure; expect_log "must be set together"; expect_tags latest v1 v1.2 v1.2.3; expect_no_release_commit; }
