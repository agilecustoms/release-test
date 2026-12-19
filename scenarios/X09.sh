setup() { new_history; commit "fix: a"; WITH="version: 1.5.0"; workflow; push main; wait_run; }
check() { note "explicit version, release-gh default, no token: result $CONCLUSION err $(first_error 140) (no GH release would be created anyway)"; }
