# npm on main: dist-tag latest
setup() { npm_history; commit "fix: a"; WITH="$APP_WITH
$NPM_WITH"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_npm_published "$(npm_patch)"; expect_log "Publishing to https://registry.npmjs.org/ with tag latest "; }
