setup() { new_history; release_yml <<'Y'
floating-tags: false
branches: [main, { name: next, prerelease: beta, channel: beta }]
Y
commit "feat!: x"; workflow; push next; wait_run; }
check() { expect_conclusion success; note "prerelease + floating false + channel beta: tags $(remote_tags)"; }
