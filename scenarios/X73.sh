setup() { new_history; cp "$HARNESS/fixtures/uv/uv.lock" .; git add -A; git commit -qm lock; commit "fix: a"; workflow; push main; wait_run; }
check() { note "uv.lock w/o pyproject: result $CONCLUSION err $(first_error 140)"; }
