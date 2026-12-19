setup() { new_history; echo '{"branches":["main"]}' > .releaserc.json; git add -A; git commit -qm "old config"; commit "fix: a"; workflow; push main; wait_run; }
check() { expect_conclusion failure; expect_log "releaserc.json is not read"; expect_no_release_commit; }
