setup() {
  new_history
  release_yml <<'Y'
tag-format: r${version}
Y
  commit fix:\ a
  workflow; push main; wait_run
}
check() {
  expect_conclusion success; note "tags $(remote_tags)"; expect_log "tag-format: r"
}
