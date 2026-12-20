# npm fails (package renamed by pre-publish, no trusted publisher for the name) with Maven, S3 and ECR configured:
# npm goes first, so nothing is published anywhere (Dist cleaned up after the check)
setup() { RUNS_ON=ubuntu-latest; dist_cleanup; ecr_create; npm_history; fixture java-ca; commit "fix: a"
  PRE_STEPS="- run: mkdir -p s3 && echo hello > s3/app.txt
$DOCKER_STEP"; WITH="$APP_WITH
$AWS_WITH
aws-ecr: true
aws-codeartifact-maven: publish
aws-codeartifact-domain: agilecustoms
$NPM_WITH
pre-publish-script: |
  sed -i 's#release-test\"#release-test-x91\"#' package.json"; workflow; push main; wait_run; }
check() { note "npm fails first: result $CONCLUSION, error: $(first_error)"
  expect_conclusion failure; expect_npm_published ''
  [ -z "$(s3_keys)" ] && ok "S3 empty" || bad "S3 keys: $(s3_keys | xargs)"
  [ -z "$(ecr_tags)" ] && ok "ECR empty" || bad "ECR tags: $(ecr_tags)"
  [ -z "$(ca_versions)" ] && ok "CodeArtifact empty" || bad "CodeArtifact versions: $(ca_versions)"
  expect_no_release_commit; [ -z "$(tag_sha "v$(npm_patch)")" ] && ok "no tag" || bad "tag v$(npm_patch) pushed"; }
cleanup() { dist_cleanup; }
