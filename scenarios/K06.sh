setup() { new_history; commit "fix: a"; WITH='dry-run: true'
  POST_STEPS='- if: always()
  run: n=$(git status --porcelain | wc -l); echo "DIRTYCOUNT=$((n+0))"'
  workflow; push main; wait_run; }
check() { expect_conclusion success; expect_log 'DIRTYCOUNT=0$'; }
