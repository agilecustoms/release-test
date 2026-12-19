setup() { new_history; commit "no type"; WITH='dry-run: true'; workflow; push main; wait_run; }
check() { note "dry-run, nothing to release: result $CONCLUSION err: $(first_error 140)"; }
