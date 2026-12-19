setup() { new_history; commit "fix: a"; WITH="$APP_WITH
version: 2.0.0-beta.1"; workflow; push main; wait_run; }
check() { expect_conclusion success; note "tags: $(remote_tags) (docs: no floating versions, only the channel tag)"; expect_tags latest v1 v1.2 v1.2.3 v2.0.0-beta.1; }
