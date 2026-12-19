setup() { new_history; B=$(git rev-parse HEAD); push_only main; commit "feat!: x"; workflow; push 2.x.x; wait_run; }
check() { note "2.x.x ahead of main(1.2.3), feat!: result $CONCLUSION head $(head_msg) err $(first_error 140)"; }
