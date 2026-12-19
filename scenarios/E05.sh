setup() {
  new_history
  release_yml <<'Y'
types:
  fix: { section: Fixes }
Y
  commit fix:\ a
  WITH="$APP_WITH
config: |
  types:
    fix: { release: minor }"
  workflow; push main; wait_run
}
check() {
  expect_conclusion success; expect_release_commit v1.3.0; expect_gh_release v1.3.0 false "### Fixes"
}
