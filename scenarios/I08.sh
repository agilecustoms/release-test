# maintenance 1.x.x while main is still at 1.x
setup() { new_history; push_only main; commit "fix: m"; workflow; push 1.x.x; wait_run; }
check() { note "main and 1.x.x both at 1.2.3: result $CONCLUSION head $(head_msg) err: $(first_error 140)"; }
