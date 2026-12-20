setup() { ACTION=agilecustoms/gha-release@test; WRAP_WITH='app-private-key: ${{ secrets.RELEASE_APP_PRIVATE_KEY }}'; new_history; commit "no type"; WITH="$WRAP_WITH
version-bump: default-minor"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_tags latest v1 v1.2 v1.2.3 v1.3 v1.3.0; }
