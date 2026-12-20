setup() { RUNS_ON=ubuntu-latest; dist_cleanup; ecr_create; new_history; release_yml <<'Y'
branches: [{ name: main, channel: main }]
Y
commit "fix: a"; PRE_STEPS="$DOCKER_STEP"; WITH="$APP_WITH
$AWS_WITH
aws-ecr: true"; workflow; push main; wait_run; }
check() { expect_conclusion success; note "ECR tags: $(ecr_tags); git tags: $(remote_tags)"; }
cleanup() { dist_cleanup; }
