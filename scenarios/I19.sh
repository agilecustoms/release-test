# two prerelease branches: next (beta) and alpha (alpha), both from v1.2.3
setup() { new_history; B=$(git rev-parse HEAD); release_yml <<'Y'
branches: [main, { name: next, prerelease: beta }, { name: alpha, prerelease: alpha }]
Y
C=$(git rev-parse HEAD); commit "feat!: v2"; workflow; push next; wait_run; NEXT=$CONCLUSION
git checkout -q --detach "$C"; commit "feat: a"; workflow; push alpha; wait_run; }
check() { expect_conclusion success; [ "$NEXT" = success ] && ok "next released" || bad "next: $NEXT"; expect_tags latest v1 v1.2 v1.2.3 v2.0.0-beta.1 v1.3.0-alpha.1; }
