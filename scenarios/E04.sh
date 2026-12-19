setup() {
  new_history
  release_yml <<'Y'
tag-format: file-${version}
Y
  commit fix:\ a
  WITH="$APP_WITH
config: |
  tag-format: input-\${version}"
  workflow; push main; wait_run
}
check() {
  expect_conclusion success; expect_log "tag-format: file-"; note "tags $(remote_tags)"
}
