# wrapper on next: prerelease with company defaults
setup() { ACTION=agilecustoms/gha-release@test; WRAP_WITH='app-private-key: ${{ secrets.RELEASE_APP_PRIVATE_KEY }}'; new_history; commit "feat!: v2"; WITH="$WRAP_WITH"; workflow; push next; wait_run; }
check() { expect_conclusion success; expect_release_commit v2.0.0-beta.1; expect_gh_release v2.0.0-beta.1 true; }
