setup() {
  new_history
  commit fix:\ a
  workflow; push main; wait_run
}
check() {
  expect_conclusion success; local b; b=$(gh release view -R $REPO v1.2.4 --json body --jq .body); note "header: $(echo "$b" | head -1)"; echo "$b" | head -1 | grep -qE "^## \[1\.2\.4\]\(https://github.com/agilecustoms/release-test/compare/v1\.2\.3\.\.\.v1\.2\.4\) \([0-9]{4}-[0-9]{2}-[0-9]{2}\)" && ok "header format" || bad "header format: $(echo "$b" | head -1)"
}
