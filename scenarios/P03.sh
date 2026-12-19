# S3 upload in Dist, cleaned up after the check
setup() { dist_cleanup; new_history; commit "fix: a"; PRE_STEPS='- run: mkdir -p s3 && echo "hello" > s3/app.txt'; WITH="$APP_WITH
$AWS_WITH"; workflow; push main; wait_run; }
check() { expect_conclusion success; local k; k=$(s3_keys | xargs); note "keys: $k"
  [ "$k" = "release-test/1.2.4/app.txt release-test/1.2/app.txt release-test/1/app.txt release-test/latest/app.txt" ] && ok "S3 keys" || bad "S3 keys: $k"
  expect_no_file s3/app.txt; }
cleanup() { dist_cleanup; }
