setup() { new_history; release_yml <<'Y'
branches: [main, { name: next, prerelease: alpha }]
Y
commit "feat!: v2"; workflow; push next; wait_run; continue_on next
release_yml <<'Y'
branches: [main, { name: next, prerelease: beta }]
Y
commit "fix: b"; push next; wait_run; }
check() { expect_conclusion success; expect_release_commit v2.0.0-beta.1; }
