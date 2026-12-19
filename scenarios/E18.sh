setup() {
  new_history
  commit fix:\ a
  WITH="$APP_WITH
config: |
  {\"floating-tags\": false}"
  workflow; push main; wait_run
}
check() {
  expect_conclusion success; expect_tags latest v1 v1.2 v1.2.3 v1.2.4
}
