setup() {
  new_history
  release_yml <<'Y'
rules:
  - { scope: api, release: major }
Y
  commit fix\(api\):\ x
  workflow; push main; wait_run
}
check() {
  expect_conclusion success; expect_release_commit v2.0.0
}
