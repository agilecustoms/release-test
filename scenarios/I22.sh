setup() { new_history; B=$(git rev-parse HEAD); commit "feat: main ahead"; tag_here v1.3.0 v1.3 v1 latest; push_only main
git checkout -q --detach "$B"; commit "fix: on next"; workflow; push next; wait_run; }
check() { note "next behind main: result $CONCLUSION head $(head_msg) err: $(first_error 140)"; }
