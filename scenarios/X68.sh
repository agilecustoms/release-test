# every target in one release: S3, ECR, CodeArtifact Maven, npm (Dist cleaned up after the check)
setup() { RUNS_ON=ubuntu-latest; dist_cleanup; ecr_create; npm_history; fixture java-ca; commit "fix: a"
  PRE_STEPS="- run: mkdir -p s3 && echo hello > s3/app.txt
$DOCKER_STEP"; WITH="$APP_WITH
$AWS_WITH
aws-ecr: true
aws-codeartifact-maven: publish
aws-codeartifact-domain: agilecustoms
$NPM_WITH"; workflow; push main; wait_run; }
check() { local v; v=$(npm_patch); expect_conclusion success; expect_npm_published "$v"
  s3_keys | grep -qx "release-test/$v/app.txt" && ok "S3 $v" || bad "S3 keys: $(s3_keys | xargs)"
  ecr_tags | grep -qw "$v" && ok "ECR $v" || bad "ECR tags: $(ecr_tags)"
  [ "$(ca_versions)" = "$v" ] && ok "CodeArtifact $v" || bad "CodeArtifact versions: $(ca_versions)"
  expect_release_commit "v$v"; }
cleanup() { dist_cleanup; }
