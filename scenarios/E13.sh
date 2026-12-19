setup() {
  new_history
  release_yml <<'Y'
floating-tags: yes
Y
  commit fix:\ a
  workflow; push main; wait_run
}
check() {
  expect_conclusion failure; expect_log "floating-tags: expected true or false"
}
