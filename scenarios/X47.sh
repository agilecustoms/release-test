setup() { new_history; commit "feat!: x"; workflow; push next; wait_run; continue_on next; commit "fix: b"; WITH="$APP_WITH
dry-run: true"; workflow; push next; wait_run; }
check() { expect_conclusion success; expect_log '2\.0\.0-beta\.2'; expect_tags latest v1 v1.2 v1.2.3 v2.0.0-beta.1; }
