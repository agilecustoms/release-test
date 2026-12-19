setup() { dist_cleanup; ecr_create; new_history; commit "fix: a"; WITH="$APP_WITH
$AWS_WITH
aws-ecr: true"; workflow; push main; wait_run; }
check() { expect_conclusion failure; expect_no_release_commit; note "no local image: err $(first_error 160); log: $(echo "$RUN_LOG" | grep -m1 -iE 'No such image|does not exist|reference does not exist' | sed 's/.*Z //' | cut -c1-120)"; }
cleanup() { dist_cleanup; }
