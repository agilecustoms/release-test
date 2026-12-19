setup() {
  new_history
  release_yml <<'Y'
types:
  perf: { release: patch }
Y
  commit perf:\ faster
  WITH="$APP_WITH
config: |
  types:
    perf: false"
  workflow; push main; wait_run
}
check() {
  expect_conclusion success; expect_release_commit v1.2.4; note "notes: $(gh release view -R $REPO v1.2.4 --json body --jq .body | grep -E "^###|faster" | xargs)"
}
