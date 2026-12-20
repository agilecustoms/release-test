# ECR on ubuntu-slim (no Docker): how does the action fail?
setup() { dist_cleanup; ecr_create; new_history; commit "fix: a"; WITH="$APP_WITH
$AWS_WITH
aws-ecr: true"; workflow; push main; wait_run; }
check() { expect_conclusion failure; expect_no_release_commit; note "ECR on ubuntu-slim: err $(first_error 160); log: $(echo "$RUN_LOG" | grep -m1 -iE 'docker: command not found|Cannot connect to the Docker' | sed 's/.*Z //' | cut -c1-100)"; }
cleanup() { dist_cleanup; }
