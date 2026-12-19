setup() {
  new_history
  release_yml <<'Y'
rules:
  - { type: build, scope: deps, release: minor }
Y
  commit build\(deps\):\ bump\ x
  workflow; push main; wait_run
}
check() {
  expect_conclusion success; expect_release_commit v1.3.0
}
