setup() { new_history; fixture node; commit "fix: d"; ENVIRONMENT=''; WITH='dev-release: true
npm-publish: true'; workflow; push feature/x35; wait_run; }
check() { expect_conclusion success; expect_no_log 'npm version'; expect_no_log 'npm publish --tag'; }
