setup() { new_history; release_yml <<'Y'
dev-branch-prefix: dev/
Y
commit "fix: d"; ENVIRONMENT=''; WITH='dev-release: true
config: "dev-branch-prefix: feature/"'; workflow; push dev/x; wait_run; }
check() { expect_conclusion success; expect_output dev-x dev-x; }
