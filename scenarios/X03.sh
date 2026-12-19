setup() { new_history; release_yml <<'Y'
branches: [main, { name: next, prerelease: beta, channel: next }]
Y
commit "feat!: x"; workflow; push next; wait_run; }
check() { expect_conclusion success; expect_tags latest v1 v1.2 v1.2.3 v2.0.0-beta.1; note "channel output: $(echo "$RUN_LOG" | grep -m1 -oE 'CHANNEL: [^ ]+')"; }
