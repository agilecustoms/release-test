# workflow_dispatch on main
setup() {
  new_history; commit "fix: a bug"
  ON='workflow_dispatch:'
  workflow; push main
  sleep 3; dispatch main; wait_run "$SHA" workflow_dispatch
}
check() {
  expect_conclusion success
  expect_tags latest v1 v1.2 v1.2.3 v1.2.4
  expect_release_commit v1.2.4
}
