# caller passes its own config to the wrapper: the wrapper default (input default) is replaced, deps is gone
setup() { ACTION=agilecustoms/gha-release@test; WRAP_WITH='app-private-key: ${{ secrets.RELEASE_APP_PRIVATE_KEY }}'; new_history; commit "deps: bump x"; WITH="$WRAP_WITH
config: 'floating-tags: false'"; workflow; push main; wait_run; }
check() { note "caller config replaces the wrapper's input default: result $CONCLUSION err $(first_error 120) (company defaults belong inside the wrapper, not in an input default)"; }
