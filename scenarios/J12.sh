setup() { new_history; echo '{}' > .releaserc.json; git add -A; git commit -qm "old"; commit "fix: d"; ENVIRONMENT=''; WITH='dev-release: true'; workflow; push feature/r; wait_run; }
check() { expect_conclusion failure; expect_log 'releaserc.json is not read'; }
