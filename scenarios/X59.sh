setup() { dist_cleanup; new_history; release_yml <<'Y'
floating-tags: false
branches: [{ name: main, channel: stable }]
Y
commit "fix: a"; PRE_STEPS='- run: mkdir -p s3 && echo hi > s3/app.txt'; WITH="$APP_WITH
$AWS_WITH"; workflow; push main; wait_run; }
check() { expect_conclusion success; note "S3: $(s3_keys | xargs)"; }
cleanup() { dist_cleanup; }
