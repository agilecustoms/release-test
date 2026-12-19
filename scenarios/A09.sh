# no token, release-gh false, branch w/o branch protection, job token contents: write
# the sandbox protects all tags (ruleset ~ALL), so the job token can't create tags: atomic rejection expected
setup() {
  new_history
  release_yml <<'Y'
branches: [stable]
release-gh: false
Y
  commit "fix: a bug"
  WITH=''; ENVIRONMENT=''; CONTENTS=write; CHECKOUT_WITH='persist-credentials: true'
  workflow; push stable; wait_run
}
check() {
  expect_conclusion failure
  expect_log "Atomic push of 'stable' and tags"
  expect_log 'refs/tags/v1.2.4.*|Cannot (create|update) this protected ref'
  expect_tags latest v1 v1.2 v1.2.3
  expect_no_release_commit
  note "job token works only where tags are unprotected: the sandbox protects all tags"
}
