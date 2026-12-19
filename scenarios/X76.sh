setup() { new_history; commit "fix: a"; ON='push:
  tags: ["go-*"]'; ENVIRONMENT=''; WITH='config: "release-gh: false"'; workflow; push_only main; tag_here go-1; git push -q origin go-1 2>/dev/null; SHA=$(git rev-parse HEAD); BRANCH=main; wait_run; }
check() { expect_conclusion failure; note "tag push trigger: err $(first_error 160)"; }
