# npm on maintenance branch 1.x.x (main at 2.x): dist-tag release-1.x.x (npm refuses a range, F20), `latest` stays with main
setup() { npm_history; local b; b=$(git rev-parse HEAD); commit "feat!: y"; tag_here "v2.${NPM_BASE#1.}"; push_only main
  git checkout -q --detach "$b"; commit "fix: m"; WITH="$APP_WITH
$NPM_WITH"; workflow; push 1.x.x; wait_run; }
check() { note "npm tag: $(echo "$RUN_LOG" | grep -oE 'with tag [^ ]+' | head -1)"
  expect_conclusion success; expect_npm_published "$(npm_patch)"; expect_log "Publishing to https://registry.npmjs.org/ with tag release-1.x.x "; }
