setup() {
  new_history
  fixture node-lock
  commit "fix: a"
  workflow; push main; wait_run
}
check() {
  expect_conclusion success; expect_file package.json "\"version\": \"1.2.4\""; local n; n=$(git show origin/main:package-lock.json | grep -c "\"version\": \"1.2.4\""); [ "$n" = 2 ] && ok "lock updated twice" || bad "lock has $n x 1.2.4"
}
