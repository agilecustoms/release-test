setup() { new_history; release_yml <<'Y'
branches: [main, { name: next, prerelease: alpha, channel: demo }]
Y
commit "feat!: v2"; workflow; push next; wait_run; }
check() { expect_conclusion success; expect_release_commit v2.0.0-alpha.1; expect_tag_on demo; }
