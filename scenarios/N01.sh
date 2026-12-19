setup() { new_history; commit "fix: a"; commit "feat: b"; workflow; push main; wait_run; }
check() {
  expect_conclusion success
  local b c; b=$(gh release view -R $REPO v1.3.0 --json body --jq .body | sed '/^$/d'); c=$(git show origin/main:CHANGELOG.md | sed '1d' | sed '/^$/d')
  [ "$b" = "$c" ] && ok "GH notes == changelog entry" || bad "GH notes differ from the changelog entry"
}
