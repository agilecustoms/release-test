setup() { new_history; release_yml <<'Y'
branches: [main, { name: next, prerelease: beta, channel: one }]
Y
commit "feat!: v2"; workflow; push next; wait_run; continue_on next
release_yml <<'Y'
branches: [main, { name: next, prerelease: beta, channel: two }]
Y
commit "fix: b"; push next; wait_run; }
check() { note "channel change only: result $CONCLUSION head $(head_msg) err: $(first_error 200)"; }
