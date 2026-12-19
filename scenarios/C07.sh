setup() { new_history none; commit "change"; WITH="$APP_WITH
version-bump: default-patch"; workflow; push main; wait_run; }
check() { note "result $CONCLUSION tags: $(remote_tags)"; }
