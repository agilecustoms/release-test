setup() { new_history; commit "fix: a"; workflow; push main; wait_run; }
check() { expect_conclusion success; note "release commit author: $(git log -1 --format='%an <%ae>' origin/main), committer: $(git log -1 --format='%cn' origin/main)"; }
