setup() { new_history; commit "fix: a"; WITH="$APP_WITH
version: 1.5.0
version-bump: default-minor"; workflow; push main; wait_run; }
check() { note "result $CONCLUSION tags: $(remote_tags)"; }
