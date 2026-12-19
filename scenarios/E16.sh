setup() {
  new_history
  release_yml <<'Y'
# yaml-language-server: $schema=https://raw.githubusercontent.com/agilecustoms/release-gen/main/release.schema.json
floating-tags: false
Y
  commit fix:\ a
  workflow; push main; wait_run
}
check() {
  expect_conclusion success; expect_tags latest v1 v1.2 v1.2.3 v1.2.4
}
