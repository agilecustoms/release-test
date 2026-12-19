setup() { new_history; fixture node; release_yml <<'Y'
branches: [{ name: main, channel: false }]
Y
commit "fix: x"; workflow; push main; wait_run; }
check() { expect_conclusion success; note "channel false on main: CHANNEL='$(echo "$RUN_LOG" | grep -m1 -E 'CHANNEL:' | sed 's/.*CHANNEL: *//')' -> npm publish --tag '' ?"; }
