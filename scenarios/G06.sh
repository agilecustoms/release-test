setup() {
  new_history
  release_yml <<'Y'
changelog: false
Y
  commit fix:\ a
  workflow; push main; wait_run
}
check() {
  expect_conclusion success; expect_no_file CHANGELOG.md; expect_gh_release v1.2.4 false "### Bug Fixes"
}
