setup() {
  new_history; mkdir docs; echo x > docs/README.md; git add -A; git commit -qm "docs dir"
  release_yml <<'Y'
changelog: { file: "docs/change log.md" }
Y
  commit fix:\ a
  workflow; push main; wait_run
}
check() {
  expect_conclusion success; expect_file "docs/change log.md" "1\.2\.4"
}
