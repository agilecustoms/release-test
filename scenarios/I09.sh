# maintenance branch 3.x.x with no release in range (main at 2.1.0)
setup() { maint_setup; git checkout -q main 2>/dev/null || git checkout -q --detach "$(git rev-parse HEAD)"; git checkout -q --detach v2.1.0; commit "fix: m"; workflow; push 3.x.x; wait_run; }
check() { note "3.x.x above main: result $CONCLUSION head $(head_msg) err: $(first_error 140)"; }
