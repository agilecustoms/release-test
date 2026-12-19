setup() { new_history; commit "fix: a"; git branch -f latest HEAD~0 >/dev/null 2>&1; push_only latest; workflow; push main; wait_run; }
check() { note "branch named latest exists: result $CONCLUSION err: $(first_error 140)"; }
