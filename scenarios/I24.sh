setup() { new_history; release_yml <<'Y'
branches: [{ name: main, prerelease: rc }]
Y
commit "fix: a"; workflow; push main; wait_run; }
check() { note "prerelease on main only: result $CONCLUSION head $(head_msg) err: $(first_error 140)"; }
