# dev-release through the wrapper: S3 with ci/publisher-dev
setup() { ACTION=agilecustoms/gha-release@test; WRAP_WITH='app-private-key: ${{ secrets.RELEASE_APP_PRIVATE_KEY }}'; dist_cleanup; new_history; commit "fix: d"; ENVIRONMENT=''; PRE_STEPS='- run: mkdir -p s3 && echo dev > s3/app.txt'; WITH='dev-release: true'; workflow; push feature/w05; wait_run; }
check() { expect_conclusion success; local k; k=$(s3_keys | xargs); [ "$k" = "release-test/feature-w05/app.txt" ] && ok "S3 $k" || bad "S3 $k"; }
cleanup() { dist_cleanup; }
