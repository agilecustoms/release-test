# ECR then npm, npm fails on the first attempt only (package renamed by pre-publish), re-run of the failed jobs:
# ECR is pushed again, npm publishes, one release (Dist cleaned up after the check)
setup() { RUNS_ON=ubuntu-latest; dist_cleanup; ecr_create; npm_history; commit "fix: a"; PRE_STEPS="$DOCKER_STEP"; WITH="$APP_WITH
$AWS_WITH
aws-ecr: true
$NPM_WITH
pre-publish-script: |
  if [ \"\$GITHUB_RUN_ATTEMPT\" = 1 ]; then sed -i 's#release-test\"#release-test-x69\"#' package.json; fi"; workflow; push main; wait_run
  FIRST=$CONCLUSION; FIRST_TAGS=$(ecr_tags); FIRST_TAG=$(tag_sha "v$(npm_patch)")
  gh run rerun -R $REPO "$RUN_ID" --failed >/dev/null; sleep 10
  local i; for i in $(seq 1 120); do
    st=$(gh run view -R $REPO "$RUN_ID" --json status,conclusion,attempt --jq '"\(.attempt) \(.status) \(.conclusion)"')
    case "$st" in "2 completed"*) CONCLUSION=${st##* }; break;; esac; sleep 10
  done
  RUN_LOG=$(timeout 180 gh run view -R $REPO "$RUN_ID" --attempt 2 --log 2>/dev/null); log "rerun $RUN_ID: $CONCLUSION"; fetch_remote; }
check() { local v; v=$(npm_patch)
  note "attempt 1: $FIRST, ECR tags '$FIRST_TAGS', tag v$v '${FIRST_TAG}'; attempt 2: $CONCLUSION"
  [ "$FIRST" = failure ] && ok "attempt 1 failed" || bad "attempt 1: $FIRST"
  [ -z "$FIRST_TAG" ] && ok "no git tag after attempt 1" || bad "git tag v$v after attempt 1"
  expect_conclusion success; expect_npm_published "$v"
  ecr_tags | grep -qw "$v" && ok "ECR $v" || bad "ECR tags: $(ecr_tags)"; expect_release_commit "v$v"; }
cleanup() { dist_cleanup; }
