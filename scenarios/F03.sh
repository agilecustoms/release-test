setup() {
  new_history
  release_yml <<'Y'
types:
  deps: { release: patch }
Y
  commit deps:\ bump\ x
  workflow; push main; wait_run
}
check() {
  expect_conclusion success; expect_release_commit v1.2.4; note "notes: $(gh release view -R $REPO v1.2.4 --json body --jq .body | tr "
  " " " | cut -c1-200)"
}
