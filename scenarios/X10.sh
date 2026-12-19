setup() { new_history; commit "no type"; WITH="version-bump: default-patch"; workflow; push main; wait_run; }
check() { note "version-bump w/o conventional commits, no token: result $CONCLUSION err $(first_error 140)"; }
