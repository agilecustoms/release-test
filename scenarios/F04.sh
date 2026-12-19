setup() {
  new_history
  release_yml <<'Y'
types:
  docs: { release: false }
Y
  commit docs:\ only\ docs
  workflow; push main; wait_run
}
check() {
  expect_conclusion failure; expect_log "Unable to generate new version"
}
