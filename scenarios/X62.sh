setup() { RUNS_ON=ubuntu-latest; dist_cleanup; ecr_create; new_history; commit "feat!: x"; PRE_STEPS="$DOCKER_STEP"; WITH="$APP_WITH
$AWS_WITH
aws-ecr: true"; workflow; push next; wait_run; }
check() { expect_conclusion success; note "ECR tags: $(ecr_tags)"; }
cleanup() { dist_cleanup; }
