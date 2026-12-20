setup() { RUNS_ON=ubuntu-latest; dist_cleanup; ecr_create; new_history; commit "fix: a"; PRE_STEPS="$DOCKER_STEP"; WITH="$APP_WITH
$AWS_WITH
aws-ecr: TRUE"; workflow; push main; wait_run; }
check() { note "aws-ecr: TRUE -> result $CONCLUSION, ECR tags: [$(ecr_tags)], login step ran: $(echo "$RUN_LOG" | grep -c 'amazon-ecr-login')"; }
cleanup() { dist_cleanup; }
