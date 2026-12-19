setup() {
  new_history
  release_yml <<'Y'
branches: []
Y
  commit fix:\ a
  workflow; push main; wait_run
}
check() {
  expect_conclusion failure; note "err: $(echo "$RUN_LOG" | grep -m1 "##\[error\]" | sed "s/.*##\[error\]//" | cut -c1-140)"
}
