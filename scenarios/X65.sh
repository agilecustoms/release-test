# npm-publish with update-version-in-manifest false: fails right after the version generation, nothing published (F18)
setup() { npm_history; release_yml <<'Y'
update-version-in-manifest: false
Y
commit "fix: a"; WITH="$APP_WITH
$NPM_WITH"; workflow; push main; wait_run; }
check() { expect_conclusion failure; expect_log 'Error: npm-publish needs update-version-in-manifest: true'
  expect_npm_published ''; expect_no_release_commit
  [ -z "$(tag_sha "v$(npm_patch)")" ] && ok "no tag v$(npm_patch)" || bad "tag v$(npm_patch) pushed"; }
