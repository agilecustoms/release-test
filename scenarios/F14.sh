setup() {
  new_history
  release_yml <<'Y'
rules:
  - { scope: api, release: patch }
  - { type: fix, scope: api, release: minor }
Y
  commit fix\(api\):\ x
  workflow; push main; wait_run
}
check() {
  expect_conclusion success; expect_release_commit v1.3.0
}
