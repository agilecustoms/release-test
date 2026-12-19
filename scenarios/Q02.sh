# GH release step fails after the push (release v1.2.4 exists elsewhere), then re-run after removing the blocker
setup() { new_history; block_release v1.2.4; commit "fix: a"; workflow; push main; wait_run; C1=$CONCLUSION
  gh release delete -R $REPO v1.2.4 -y >/dev/null 2>&1
  gh run rerun -R $REPO "$RUN_ID" >/dev/null; sleep 15; for i in $(seq 1 60); do s=$(gh run view -R $REPO "$RUN_ID" --json status,conclusion --jq '"\(.status) \(.conclusion)"'); case "$s" in completed*) CONCLUSION=${s#completed }; break;; esac; sleep 10; done
  RUN_LOG=$(timeout 180 gh run view -R $REPO "$RUN_ID" --log 2>/dev/null); fetch_remote; }
check() { note "attempt1 $C1; rerun $CONCLUSION; tags $(remote_tags); head $(head_msg); GH releases $(gh release list -R $REPO --json tagName --jq '[.[].tagName]|join(" ")'); rerun err: $(first_error 160)"; }
