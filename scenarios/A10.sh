# no token, release-gh false, protected main: ruleset rejects the job token push
setup() {
  new_history
  release_yml <<'Y'
release-gh: false
Y
  commit "fix: a bug"
  WITH=''; CONTENTS=write; CHECKOUT_WITH='persist-credentials: true'
  workflow; push main; wait_run
}
check() {
  expect_conclusion failure
  expect_log "Atomic push of 'main' and tags"
  expect_tags latest v1 v1.2 v1.2.3
  expect_no_release_commit
}
