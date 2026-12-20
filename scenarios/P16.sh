# npm on next (default config: prerelease beta, no channel): dist-tag next, see docs/features/prerelease.md
setup() { npm_history; commit "fix: a"; WITH="$APP_WITH
$NPM_WITH"; workflow; push next; wait_run; }
check() { expect_conclusion success; expect_npm_published "$(npm_patch)-beta.1"; expect_log "Publishing to https://registry.npmjs.org/ with tag next "; }
