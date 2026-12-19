setup() { new_history; commit "$(printf 'no type here\n\nBREAKING CHANGE: big')"; workflow; push main; wait_run; }
check() { note "footer only, no type: result $CONCLUSION head $(head_msg)"; }
