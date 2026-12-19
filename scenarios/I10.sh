setup() { new_history; commit "feat!: v2"; workflow; push next; wait_run; }
check() {
  expect_conclusion success; expect_release_commit v2.0.0-beta.1
  note "tags: $(remote_tags)"
  expect_gh_release v2.0.0-beta.1 true
  local n; n=$(git notes --ref semantic-release show refs/tags/v2.0.0-beta.1 2>/dev/null); [ -n "$n" ] && ok "note $n" || bad "no channel note on v2.0.0-beta.1"
}
