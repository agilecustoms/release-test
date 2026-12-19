# git's revert message form
setup() { new_history; commit "feat: x"; git revert --no-edit HEAD >/dev/null; workflow; push main; wait_run; }
check() { note "result: $CONCLUSION head: $(head_msg) tags: $(remote_tags)"; }
