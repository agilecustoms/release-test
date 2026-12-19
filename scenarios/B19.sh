setup() { new_history; for i in $(seq 1 200); do commit "fix: change $i"; done; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_release_commit v1.2.4; local n; n=$(gh release view -R $REPO v1.2.4 --json body --jq .body | grep -c 'change '); [ "$n" = 200 ] && ok "200 in notes" || bad "$n of 200 in notes"; }
