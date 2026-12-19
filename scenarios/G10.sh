setup() {
  new_history
  release_yml <<'Y'
changelog: { file: "docs/change log.md" }
Y
  commit fix:\ a
  workflow; push main; wait_run
}
check() {
  expect_conclusion success; expect_file "docs/change log.md" "1\.2\.4"
}
