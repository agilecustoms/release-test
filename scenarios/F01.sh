setup() {
  new_history
  release_yml <<'Y'
types:
  deps: { release: patch, section: Dependencies }
Y
  commit deps:\ bump\ x
  workflow; push main; wait_run
}
check() {
  expect_conclusion success; expect_gh_release v1.2.4 false "### Dependencies"
}
