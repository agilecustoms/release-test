setup() { new_history; fixture node; commit "fix: a"; WITH="$APP_WITH
npm-publish: true"; workflow; push main; wait_run; }
check() { expect_conclusion failure; expect_no_release_commit; expect_tags latest v1 v1.2 v1.2.3; note "private package: $(echo "$RUN_LOG" | grep -m1 -iE 'EPRIVATE|private' | sed 's/.*Z //' | cut -c1-120)"; }
