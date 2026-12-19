setup() { new_history; printf '# Changelog\n\n## [1.2.3](x) (2026-01-01)\n\n* old entry\n' > CHANGELOG.md; git add -A; git commit -qm "changelog"; commit "fix: new one"; workflow; push main; wait_run; }
check() {
  expect_conclusion success
  local c; c=$(git show origin/main:CHANGELOG.md)
  [ "$(echo "$c" | head -1)" = "# Changelog" ] && ok title || bad "first line: $(echo "$c" | head -1)"
  local n o; n=$(echo "$c" | grep -n '1.2.4' | head -1 | cut -d: -f1); o=$(echo "$c" | grep -n 'old entry' | cut -d: -f1)
  [ -n "$n" ] && [ "$n" -lt "$o" ] && ok "new on top" || bad "order new=$n old=$o"
  [ "$(echo "$c" | grep -c '^# Changelog')" = 1 ] && ok "one title" || bad "title duplicated"
}
