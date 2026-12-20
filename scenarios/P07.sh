setup() { RUNS_ON=ubuntu-latest; dist_cleanup; ecr_create; new_history; commit "fix: a"; PRE_STEPS="$DOCKER_STEP"; WITH="$APP_WITH
$AWS_WITH
aws-ecr: true"; workflow; push main; wait_run; }
check() { expect_conclusion success; local t; t=$(ecr_tags); [ "$t" = "1 1.2 1.2.4 latest" ] && ok "ECR tags $t" || bad "ECR tags: $t"; }
cleanup() { dist_cleanup; }
