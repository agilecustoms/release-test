setup() { new_history; commit "fix: a"; WITH="$APP_WITH
version: ' 1.5.0 '"; workflow; push main; wait_run; }
check() { note "version with spaces: result $CONCLUSION tags $(remote_tags) err $(first_error 120)"; }
