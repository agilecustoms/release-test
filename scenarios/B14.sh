# prefix w/o space
setup() { new_history; commit "fix:nospace"; workflow; push main; wait_run; }
check() { note "result: $CONCLUSION, head: $(head_msg)"; }
