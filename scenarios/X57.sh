setup() { new_history; fixture node; release_yml <<'Y'
branches: [main, { name: next, prerelease: beta, channel: false }]
Y
commit "feat!: x"; workflow; push next; wait_run; }
check() { expect_conclusion success; note "channel false on next: CHANNEL=$(echo "$RUN_LOG" | grep -m1 -oE 'CHANNEL: ?[^ ]*') (npm --tag would get it)"; }
