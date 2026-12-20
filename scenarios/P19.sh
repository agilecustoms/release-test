# npm 10 (Node 22) can't use trusted publishing: npm publishes first, so the release fails w/o anything pushed
setup() { npm_history; commit "fix: a"; PRE_STEPS='- uses: actions/setup-node@v7
  with:
    node-version: 22
- run: echo "NPM-VERSION $(npm -v)"'; WITH="$APP_WITH
$NPM_WITH"; workflow; push main; wait_run; }
check() { note "$(echo "$RUN_LOG" | grep -m1 -oE 'NPM-VERSION [0-9.]+'), error: $(echo "$RUN_LOG" | grep -m1 -E 'npm error (code|[0-9]{3})' | sed 's/.*npm error //' | cut -c1-160)"
  expect_conclusion failure; expect_npm_published ''; expect_no_release_commit
  [ -z "$(tag_sha "v$(npm_patch)")" ] && ok "no tag" || bad "tag v$(npm_patch) pushed"; }
