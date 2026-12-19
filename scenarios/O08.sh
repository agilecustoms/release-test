setup() { new_history; commit "feat!: x"; WITH="$APP_WITH
version: 2.0.0-beta.3"; workflow; push next; wait_run; continue_on next; WITH="$APP_WITH"; workflow; commit "fix: after explicit"; push next; wait_run; }
check() { note "explicit 2.0.0-beta.3 then auto on next: result $CONCLUSION head $(head_msg) err: $(first_error 140)"; }
