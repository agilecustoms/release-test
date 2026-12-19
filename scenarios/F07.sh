setup() {
  new_history
  release_yml <<'Y'
types:
  perf: { section: Bug Fixes }
Y
  commit fix:\ f1
  commit perf:\ p1
  workflow; push main; wait_run
}
check() {
  expect_conclusion success; local n; n=$(gh release view -R $REPO v1.2.4 --json body --jq .body | grep -c "^### Bug Fixes"); [ "$n" = 1 ] && ok "one section" || bad "$n Bug Fixes sections"; expect_gh_release v1.2.4 false p1
}
