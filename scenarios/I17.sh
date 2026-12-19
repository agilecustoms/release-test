setup() { new_history; push_only main; commit "feat!: v2"; workflow; push next; wait_run; continue_on next; commit "fix: b"; push next; wait_run
  git checkout -q --detach v1.2.3; git merge -q --no-ff origin/next -m "Merge branch next"; push main; wait_run; }
check() {
  expect_conclusion success; expect_release_commit v2.0.0
  expect_tag_on latest; expect_tag_on v2
  local c; c=$(git show origin/main:CHANGELOG.md)
  note "changelog entries: $(echo "$c" | grep -E '^## ' | cut -c1-30 | tr '\n' '|')"
  expect_gh_release v2.0.0 false 'v2'
}
