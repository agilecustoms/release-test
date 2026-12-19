setup() {
  new_history
  commit feat:\ a
  workflow; push main; wait_run
}
check() {
  expect_conclusion success
  expect_release_commit v1.3.0
  expect_tags latest v1 v1.2 v1.2.3 v1.3 v1.3.0
  expect_gh_release v1.3.0
}
