# repo .release.yml changes one field of the wrapper's type
setup() { ACTION=agilecustoms/gha-release@test; WRAP_WITH='app-private-key: ${{ secrets.RELEASE_APP_PRIVATE_KEY }}'; new_history; release_yml <<'Y'
types:
  deps: { section: Deps }
Y
commit "deps: bump x"; WITH="$WRAP_WITH"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_release_commit v1.2.4; expect_gh_release v1.2.4 false '### Deps$'; }
