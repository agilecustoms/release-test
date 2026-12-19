setup() { new_history; commit "fix: a"; workflow; push main; wait_run
  gh run rerun -R $REPO "$RUN_ID" >/dev/null; sleep 15; for i in $(seq 1 60); do s=$(gh run view -R $REPO "$RUN_ID" --json status,conclusion --jq '"\(.status) \(.conclusion)"'); case "$s" in completed*) CONCLUSION=${s#completed }; break;; esac; sleep 10; done
  RUN_LOG=$(timeout 180 gh run view -R $REPO "$RUN_ID" --log 2>/dev/null); fetch_remote; }
check() { note "re-run of a successful release: $CONCLUSION; tags $(remote_tags); head $(head_msg); err $(first_error 160)"; }
