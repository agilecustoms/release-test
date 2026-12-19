setup() {
  new_history
  release_yml <<'Y'
types:
  fix: { release: patch, section: Bug Fixes }
  feat: { release: minor, section: Features }
Y
  commit feat:\ n1
  commit fix:\ f1
  workflow; push main; wait_run
}
check() {
  expect_conclusion success; local o; o=$(gh release view -R $REPO v1.3.0 --json body --jq .body | grep -E "^### " | xargs); note "order with fix listed first in .release.yml: $o (types merged into built-in order?)"
}
