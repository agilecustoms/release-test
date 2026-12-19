setup() {
  new_history
  commit feat:\ squashed\ title\ \(#5\)
  workflow; push main; wait_run
}
check() {
  expect_conclusion success
  expect_release_commit v1.3.0
  expect_gh_release v1.3.0
}
