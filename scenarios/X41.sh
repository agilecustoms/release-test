setup() { new_history none; commit "fix: first"; workflow; push 1.x.x; wait_run; }
check() { note "first release on 1.x.x (no tags): result $CONCLUSION head $(head_msg) err $(first_error 140)"; }
