setup() {
  new_history
  commit fix\!:\ a
  workflow; push main; wait_run
}
check() {
  expect_conclusion success
  expect_release_commit v2.0.0
  expect_gh_release v2.0.0
}
