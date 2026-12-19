setup() {
  new_history
  commit fix:\ a
  workflow; push main; wait_run
}
check() {
  expect_conclusion success; expect_log "branches:"; expect_log 'tag-format: v[$][{]version[}]'
}
