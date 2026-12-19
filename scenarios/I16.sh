setup() { new_history; release_yml <<'Y'
branches: [main, { name: next, prerelease: "a b" }]
Y
commit "feat!: v2"; workflow; push next; wait_run; }
check() { expect_conclusion failure; expect_log 'invalid prerelease id'; }
