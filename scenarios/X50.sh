setup() { new_history; commit "$(printf 'change\n\nBREAKING CHANGE: big')"; WITH="$APP_WITH
version-bump: default-patch"; workflow; push next; wait_run; }
check() { note "footer-only breaking w/o type + version-bump on next: result $CONCLUSION head $(head_msg)"; }
