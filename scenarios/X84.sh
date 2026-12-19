setup() { new_history; for i in $(seq 1 5000); do git commit -q --allow-empty -m "chore: c$i"; done; commit "fix: last"; workflow; push main; wait_run; }
check() { expect_conclusion success; note "5000 commits: duration $(gh run view -R $REPO "$RUN_ID" --json startedAt,updatedAt --jq '((.updatedAt|fromdate)-(.startedAt|fromdate))')s"; }
