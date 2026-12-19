setup() { new_history; fixture java; commit "fix: a"; workflow; push main; wait_run; }
check() { expect_conclusion success; note "duration $(gh run view -R $REPO "$RUN_ID" --json startedAt,updatedAt --jq '((.updatedAt|fromdate)-(.startedAt|fromdate))')s with pom.xml"; }
