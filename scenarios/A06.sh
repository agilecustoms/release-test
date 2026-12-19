# only app-client-id
setup() { new_history; commit "fix: a bug"; WITH='app-client-id: ${{ vars.RELEASE_APP_CLIENT_ID }}'; workflow; push main; wait_run; }
check() { expect_conclusion failure; expect_log "must be set together"; expect_tags latest v1 v1.2 v1.2.3; expect_no_release_commit; }
