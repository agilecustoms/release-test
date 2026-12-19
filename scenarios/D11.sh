setup() { new_history; commit "fix: a"; WITH="$APP_WITH
version: '1.0.0;id'"; workflow; push main; wait_run; }
check() { note "result $CONCLUSION tags: $(remote_tags) err: $(echo "$RUN_LOG" | grep -m1 '##\[error\]' | sed 's/.*##\[error\]//' | cut -c1-120)"; expect_no_log 'uid=[0-9]+'; }
