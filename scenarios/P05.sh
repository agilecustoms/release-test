setup() { dist_cleanup; new_history; commit "fix: d"; ENVIRONMENT=''; PRE_STEPS='- run: mkdir -p s3 && echo "dev" > s3/app.txt'; WITH="dev-release: true
${AWS_WITH/ci\/publisher/ci/publisher-dev}"; workflow; push feature/s3; wait_run; }
check() { expect_conclusion success; local k; k=$(s3_keys | xargs); [ "$k" = "release-test/feature-s3/app.txt" ] && ok "S3 key $k" || bad "S3 keys: $k"
  note "tagging: $(aws s3api get-object-tagging --profile $DIST_PROFILE --bucket $DIST_BUCKET --key release-test/feature-s3/app.txt --query 'TagSet' --output text 2>/dev/null | xargs)"; }
cleanup() { dist_cleanup; }
