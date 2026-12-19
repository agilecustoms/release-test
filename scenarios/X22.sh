setup() { new_history; release_yml <<'Y'
branches: [main]
Y
commit "feat!: x"; WITH="$APP_WITH
config: |
  branches: [main, { name: next, prerelease: rc }]"; workflow; push next; wait_run; }
check() { expect_conclusion failure; expect_log 'not found in branches'; }
