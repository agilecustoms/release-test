setup() {
  new_history
  echo "cache-key-1.2.3" > meta.txt; git add -A; git commit -qm meta
  commit "fix: a"
  WITH="$APP_WITH
pre-publish-script: |
  echo \"q=\\\"\$(echo inner)\\\" s='single'\" > meta.txt"
  workflow; push main; wait_run
}
check() {
  expect_conclusion success; expect_file meta.txt "q=\"inner\" s=.single."
}
