setup() { new_history; release_yml <<'Y'
branches: [main, { name: "feature/*", prerelease: true }]
Y
commit "feat: x"; ENVIRONMENT=''; WITH='dev-release: true'; workflow; push feature/x54; wait_run; }
check() { expect_conclusion success; expect_output feature-x54 feature-x54; }
