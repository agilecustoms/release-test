setup() {
  new_history
  release_yml <<'Y'
breaking: patch
Y
  commit feat!:\ big
  workflow; push main; wait_run
}
check() {
  expect_conclusion success; note "breaking: patch + feat!: -> $(head_msg) (feat type itself is minor: which wins?)"
}
