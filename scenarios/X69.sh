# publish order npm, S3, ECR: ECR fails on the first attempt only (no image built), re-run of the failed jobs:
# npm "already published" ignored, S3 uploaded again, ECR pushed, one release (Dist cleaned up after the check)
setup() { RUNS_ON=ubuntu-latest; dist_cleanup; ecr_create; npm_history; commit "fix: a"
  PRE_STEPS="- run: mkdir -p s3 && echo hello > s3/app.txt
- if: github.run_attempt != '1'
  run: printf \"FROM scratch\\nCOPY app.txt /\\n\" | docker build -q -t release-test -f - ."; WITH="$APP_WITH
$AWS_WITH
aws-ecr: true
$NPM_WITH"; workflow; push main; wait_run
  FIRST=$CONCLUSION; FIRST_NPM=$(npm_published); FIRST_S3=$(s3_keys | grep -c "/$(npm_patch)/"); FIRST_TAGS=$(ecr_tags); FIRST_TAG=$(tag_sha "v$(npm_patch)")
  gh run rerun -R $REPO "$RUN_ID" --failed >/dev/null; sleep 10
  local i st; for i in $(seq 1 120); do
    st=$(gh run view -R $REPO "$RUN_ID" --json status,conclusion,attempt --jq '"\(.attempt) \(.status) \(.conclusion)"')
    case "$st" in "2 completed"*) CONCLUSION=${st##* }; break;; esac; sleep 10
  done
  RUN_LOG=$(timeout 180 gh run view -R $REPO "$RUN_ID" --attempt 2 --log 2>/dev/null); log "rerun $RUN_ID: $CONCLUSION"; fetch_remote; }
check() { local v; v=$(npm_patch)
  note "attempt 1: $FIRST, npm '$FIRST_NPM', S3 keys of $v: $FIRST_S3, ECR '$FIRST_TAGS', tag '$FIRST_TAG'; attempt 2: $CONCLUSION"
  [ "$FIRST" = failure ] && [ "$FIRST_NPM" = "$v" ] && [ "$FIRST_S3" -gt 0 ] && [ -z "$FIRST_TAGS" ] && [ -z "$FIRST_TAG" ] \
    && ok "attempt 1: npm and S3 published, ECR failed, no git tag" || bad "attempt 1 not as set up"
  expect_conclusion success; expect_log "Ignore error 'version already exist' for run attempt 2"
  s3_keys | grep -qx "release-test/$v/app.txt" && ok "S3 $v" || bad "S3 keys: $(s3_keys | xargs)"
  ecr_tags | grep -qw "$v" && ok "ECR $v" || bad "ECR tags: $(ecr_tags)"; expect_release_commit "v$v"; }
cleanup() { dist_cleanup; }
