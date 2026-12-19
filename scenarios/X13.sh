setup() { new_history; release_yml <<'Y'
branches: [main]
Y
commit "fix: a"; ENVIRONMENT=''; WITH='dev-release: true'; workflow; push feature/x13; wait_run; }
check() { expect_conclusion success; expect_output feature-x13 feature-x13; }
