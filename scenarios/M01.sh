setup() {
  new_history
  echo "cache-key-1.2.3" > meta.txt; git add -A; git commit -qm meta
  commit "fix: a"
  WITH="$APP_WITH
pre-publish-script: |
  sed -i \"s/cache-key-.*/cache-key-\$version/\" meta.txt"
  workflow; push main; wait_run
}
check() {
  expect_conclusion success; expect_file meta.txt "cache-key-1.2.4"
}
