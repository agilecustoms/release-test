setup() {
  new_history
  release_yml <<'Y'
types:
  fix: { section: false }
Y
  commit fix:\ hidden
  commit feat:\ shown
  workflow; push main; wait_run
}
check() {
  expect_conclusion success; expect_release_commit v1.3.0; local b; b=$(gh release view -R $REPO v1.3.0 --json body --jq .body); echo "$b" | grep -q hidden && bad "hidden fix shown" || ok "fix hidden"
}
