setup() { new_history; mkdir dist; echo old > dist/index.js; git add -A; git commit -qm dist; commit "fix: a"; PRE_STEPS='- run: echo built > dist/index.js'; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_file dist/index.js '^built$'; }
