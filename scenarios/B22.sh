# special characters in the subject
setup() { new_history; commit 'fix: `whoami` $(id) "q" '"'s'"' <b>bold</b> 🚀 ${HOME}'; workflow; push main; wait_run; }
check() {
  expect_conclusion success
  expect_gh_release v1.2.4 false 'whoami'
  local b; b=$(gh release view -R $REPO v1.2.4 --json body --jq .body)
  echo "$b" | grep -qF '$(id)' && ok 'literal $(id)' || bad "subject altered: $(echo "$b" | grep whoami)"
  echo "$b" | grep -qF '${HOME}' && ok 'literal ${HOME}' || bad "HOME expanded"
  expect_file CHANGELOG.md 'whoami'
}
