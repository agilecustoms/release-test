setup() { new_history; echo '{ "name": "x", ' > package.json; git add -A; git commit -qm broken; commit "fix: a"; workflow; push main; wait_run; }
check() { note "invalid package.json: result $CONCLUSION err $(first_error 160)"; }
