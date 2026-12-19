# two pushes 5 s apart: two runs race
setup() { new_history; commit "fix: a"; workflow; push main; R1=$SHA; sleep 5; commit "fix: b"; git push -q origin HEAD:refs/heads/main 2>/dev/null; R2=$(git rev-parse HEAD)
  wait_run "$R1"; C1=$CONCLUSION; wait_run "$R2"; }
check() { note "run1 $C1 run2 $CONCLUSION tags $(remote_tags) head $(head_msg)"; expect_tags latest v1 v1.2 v1.2.3 v1.2.4; }
