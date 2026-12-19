setup() { new_history; commit "docs: d1"; commit "fix: f1"; commit "feat: n1"; workflow; push main; wait_run; }
check() {
  expect_conclusion success; expect_release_commit v1.3.0
  local body; body=$(gh release view -R $REPO v1.3.0 --json body --jq .body)
  local order; order=$(echo "$body" | grep -E '^### ' | xargs)
  [ "$order" = "### Features ### Bug Fixes ### Documentation" ] && ok "sections $order" || bad "sections: $order"
}
