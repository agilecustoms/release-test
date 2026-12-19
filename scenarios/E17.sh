setup() {
  new_history
  commit fix:\ a
  WITH="$APP_WITH
config: |
  floating-tags: false
  types:
    fix: { section: Fixes }"
  workflow; push main; wait_run
}
check() {
  expect_conclusion success; expect_tags latest v1 v1.2 v1.2.3 v1.2.4; expect_gh_release v1.2.4 false "### Fixes"
}
