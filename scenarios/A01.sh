# push to main, App credentials, fix: commit
setup() {
  new_history
  commit "fix: a bug"
  workflow
  push main
  wait_run
}
check() {
  expect_conclusion success
  expect_tags latest v1 v1.2 v1.2.3 v1.2.4
  for t in v1.2.4 v1.2 v1 latest; do expect_tag_on $t; done
  expect_release_commit v1.2.4
  expect_file CHANGELOG.md '^## \[1\.2\.4\]'
  expect_gh_release v1.2.4 false 'a bug'
  expect_output 1.2.4 v1.2.4
}
