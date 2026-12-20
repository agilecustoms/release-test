setup() { RUNS_ON=ubuntu-latest; new_history; commit "fix: a"; PRE_STEPS='- run: docker run --rm -v "$PWD:/w" busybox sh -c "echo root >> /w/app.txt && touch /w/rootfile"'; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_file app.txt '^root$'; }
