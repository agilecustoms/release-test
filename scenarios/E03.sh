setup() {
  new_history
  commit fix:\ a
  WITH="$APP_WITH
config: |
  tag-format: r\${version}"
  workflow; push main; wait_run
}
check() {
  expect_conclusion success; expect_log "tag-format: r"; note "tags $(remote_tags)"
}
