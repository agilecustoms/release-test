setup() { ACTION=agilecustoms/gha-release@test; WRAP_WITH='app-private-key: ${{ secrets.RELEASE_APP_PRIVATE_KEY }}'; new_history; commit "fix: a"; WITH="$WRAP_WITH
dry-run: true"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_no_release_commit; expect_log 'Dry run summary'; }
