setup() {
  new_history
  echo "cache-key-1.2.3" > meta.txt; git add -A; git commit -qm meta
  commit "fix: a"
  WITH="$APP_WITH
pre-publish-script: |
  echo boom; exit 1"
  workflow; push main; wait_run
}
check() {
  expect_conclusion failure; expect_no_release_commit; expect_tags latest v1 v1.2 v1.2.3
}
