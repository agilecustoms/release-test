# a commit lands on main while the release runs (sleep step before the action)
setup() { new_history; commit "fix: a"; PRE_STEPS='- run: sleep 45'; workflow; push main; R1=$SHA
  sleep 20; commit "fix: b"; git push -q origin HEAD:refs/heads/main 2>/dev/null; R2=$(git rev-parse HEAD)
  wait_run "$R1"; C1=$CONCLUSION; L1=$RUN_LOG; U1=$RUN_URL; wait_run "$R2"; }
check() {
  [ "$C1" = failure ] && ok "first run failed" || bad "first run: $C1"
  echo "$L1" | grep -q "changed during release" && ok "clear message" || bad "no 'changed during release' message"
  expect_conclusion success; expect_tags latest v1 v1.2 v1.2.3 v1.2.4
  note "first run $U1"
}
