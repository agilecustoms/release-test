setup() { dist_cleanup; new_history; commit "fix: a"; PRE_STEPS='- run: mkdir -p s3 && echo hi > s3/app.txt'; WITH="$APP_WITH
$AWS_WITH
version: '2.1'"; workflow; push main; wait_run; }
check() { expect_conclusion success; local k; k=$(s3_keys | xargs); [ "$k" = "release-test/2.1/app.txt release-test/2/app.txt release-test/latest/app.txt" ] && ok "S3 $k" || bad "S3 $k"; }
cleanup() { dist_cleanup; }
