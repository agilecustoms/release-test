setup() { new_history; release_yml <<'Y'
branches: [main, next, { name: next, prerelease: rc }]
Y
commit "feat!: x"; workflow; push next; wait_run; }
check() { note "next listed twice: result $CONCLUSION head $(head_msg) err $(first_error 140)"; }
