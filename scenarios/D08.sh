setup() { new_history; commit "fix: a"; WITH="$APP_WITH
version: 1.0.0"; workflow; push main; wait_run; }
check() { note "lower than last: result $CONCLUSION tags: $(remote_tags); v1 at $(git rev-parse refs/tags/v1^{commit} | cut -c1-7) head $(git rev-parse origin/main | cut -c1-7), latest at $(git rev-parse refs/tags/latest^{commit} | cut -c1-7)"; }
