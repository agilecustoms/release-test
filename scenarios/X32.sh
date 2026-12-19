setup() { new_history; fixture node; commit "fix: a"; workflow; push main; wait_run; }
check() { expect_conclusion success; local h; h=$(gh release view -R $REPO v1.2.4 --json body --jq .body | head -1); echo "$h" | grep -q 'github.com/agilecustoms/release-test/compare' && ok "compare link" || bad "header: $h"; }
