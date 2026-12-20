# package.json keeps its version: the release must not publish another version than it tags
setup() { npm_history; release_yml <<'Y'
update-version-in-manifest: false
Y
commit "fix: a"; WITH="$APP_WITH
$NPM_WITH"; workflow; push main; wait_run; }
check() { note "update-version-in-manifest false: result $CONCLUSION, release v$(npm_patch), package.json $NPM_BASE, npm published '$(npm_published)', error: $(first_error)"
  expect_npm_published "$(npm_patch)"; }
