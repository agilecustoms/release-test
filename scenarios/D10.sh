setup() { new_history; commit "fix: a"; WITH="$APP_WITH
version: 1.5.0"; ENVIRONMENT=''; WITH='version: 1.5.0
release-gh: false'; WITH='version: 1.5.0'; workflow; push other; wait_run; }
check() { expect_conclusion failure; expect_log 'not found in branches'; expect_tags latest v1 v1.2 v1.2.3; }
