# wrapper default config: deps type from the wrapper
setup() { ACTION=agilecustoms/gha-release@test; WRAP_WITH='app-private-key: ${{ secrets.RELEASE_APP_PRIVATE_KEY }}'; new_history; commit "deps: bump x"; WITH="$WRAP_WITH"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_release_commit v1.2.4; expect_gh_release v1.2.4 false '### Dependencies'; }
