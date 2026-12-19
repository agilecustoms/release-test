setup() { dist_cleanup; new_history; release_yml <<'Y'
floating-tags: false
Y
commit "fix: a"; PRE_STEPS='- run: mkdir -p s3 && echo "hello" > s3/app.txt'; WITH="$APP_WITH
$AWS_WITH
aws-s3-dir: custom-dir"; workflow; push main; wait_run; }
check() { expect_conclusion success; local k; k=$(s3_keys custom-dir/ | xargs); [ "$k" = "custom-dir/release-test/1.2.4/app.txt" ] && ok "S3 key $k" || bad "S3 keys: $k"; }
cleanup() { dist_cleanup; }
