setup() {
  new_history
  release_yml <<'Y'
breaking: minor
Y
  commit feat!:\ big
  workflow; push main; wait_run
}
check() {
  expect_conclusion success; expect_release_commit v1.3.0; expect_gh_release v1.3.0 false "BREAKING CHANGES"
}
