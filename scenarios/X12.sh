setup() { new_history; commit "fix: a"; ENVIRONMENT=''; WITH="dry-run: true
dev-release: true"; workflow; push bugfix/x; wait_run; }
check() { note "dry-run + dev-release on non-feature branch: result $CONCLUSION err $(first_error 140)"; }
