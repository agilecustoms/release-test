setup() {
  new_history
  release_yml <<'Y'
rules:
  - { type: fix, release: minor }
Y
  commit fix:\ x
  workflow; push main; wait_run
}
check() {
  expect_conclusion failure; note "err: $(echo "$RUN_LOG" | grep -m1 "##\[error\]" | sed "s/.*##\[error\]//" | cut -c1-120)"
}
