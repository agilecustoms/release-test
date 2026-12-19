setup() { new_history; release_yml <<'Y'
release-gh: false
Y
commit "feat!: x"; workflow; push next; wait_run; }
check() { expect_conclusion success; expect_no_gh_release; local n; n=$(git notes --ref semantic-release show refs/tags/v2.0.0-beta.1 2>/dev/null); [ -n "$n" ] && ok "note $n" || bad "no note"; }
