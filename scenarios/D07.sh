setup() { new_history; commit "fix: a"; WITH="$APP_WITH
version: 1.2.3"; workflow; push main; wait_run; }
check() { note "result $CONCLUSION; v1.2.3 now on release commit: $(git rev-parse refs/tags/v1.2.3^{commit} 2>/dev/null | cut -c1-7) vs head $(git rev-parse origin/main | cut -c1-7)"; }
