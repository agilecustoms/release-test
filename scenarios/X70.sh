setup() { dist_cleanup; new_history; commit "fix: a"; PRE_STEPS='- run: mkdir -p s3'; WITH="$APP_WITH
$AWS_WITH"; workflow; push main; wait_run; }
check() { note "empty s3/: result $CONCLUSION keys [$(s3_keys | xargs)] err $(first_error 140)"; }
cleanup() { dist_cleanup; }
