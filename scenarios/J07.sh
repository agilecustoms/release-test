setup() { new_history; release_yml <<'Y'
dev-branch-prefix: ''
Y
commit "fix: d"; ENVIRONMENT=''; WITH='dev-release: true'; workflow; push main; wait_run; }
check() { note "dev-release on main w/o prefix: result $CONCLUSION version $(echo "$RUN_LOG" | grep -oE 'OUT version=[^ ]+' | tail -1); tags $(remote_tags)"; expect_no_release_commit; }
