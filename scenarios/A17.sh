# no checkout step
setup() { new_history; commit "fix: a bug"; NO_CHECKOUT=1; workflow; push main; wait_run; }
check() {
  expect_conclusion failure; expect_tags latest v1 v1.2 v1.2.3
  note "error: $(echo "$RUN_LOG" | grep -m1 -E '##\[error\]' | sed 's/.*##\[error\]//' | cut -c1-150)"
}
