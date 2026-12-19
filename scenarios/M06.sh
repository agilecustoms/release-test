setup() {
  new_history
  echo "cache-key-1.2.3" > meta.txt; git add -A; git commit -qm meta
  commit "fix: a"
  WITH="$APP_WITH
pre-publish-script: |
  git rm -q meta.txt"
  workflow; push main; wait_run
}
check() {
  expect_conclusion success; expect_no_file meta.txt
}
