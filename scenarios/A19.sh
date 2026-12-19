# workflow_dispatch on a tag ref (not a branch); no environment (release env allows branches only)
setup() {
  new_history; commit "fix: a bug"
  ON='workflow_dispatch:'; ENVIRONMENT=''; WITH='config: "release-gh: false"'
  workflow; tag_here t-a19; git push -q -f origin --tags 2>/dev/null; push_only main
  gh workflow run -R $REPO release.yml --ref t-a19 >/dev/null; SHA=$(git rev-parse HEAD); BRANCH=main
  wait_run "$SHA" workflow_dispatch
}
check() {
  expect_conclusion failure
  expect_tags latest t-a19 v1 v1.2 v1.2.3
  note "error: $(first_error 200)"
}
