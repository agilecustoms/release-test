# pre-publish renames the package: no trusted publisher for that name, npm refuses, nothing is pushed
setup() { npm_history; commit "fix: a"; WITH="$APP_WITH
$NPM_WITH
pre-publish-script: |
  sed -i 's#\"name\": \"@agilecustoms/release-test\"#\"name\": \"@agilecustoms/release-test-x67\"#' package.json"; workflow; push main; wait_run; }
check() { note "renamed package: result $CONCLUSION, npm published '$(npm_published)', error: $(first_error)"
  expect_conclusion failure; expect_no_release_commit
  [ -z "$(tag_sha "v$(npm_patch)")" ] && ok "no tag v$(npm_patch)" || bad "tag v$(npm_patch) pushed"
  echo "$RUN_LOG" | grep -qE "\+ @agilecustoms/release-test-x67@" && bad "published @agilecustoms/release-test-x67" || ok "nothing published"; }
