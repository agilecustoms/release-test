setup() { RUNS_ON=ubuntu-latest; dist_cleanup; ecr_create; new_history; commit "fix: d"; ENVIRONMENT=''; PRE_STEPS="$DOCKER_STEP"; WITH="dev-release: true
${AWS_WITH/ci\/publisher/ci/publisher-dev}
aws-ecr: true"; workflow; push feature/ecr; wait_run; C1=$CONCLUSION; D1=$(aws ecr describe-images --profile $DIST_PROFILE --region us-east-1 --repository-name release-test --query 'imageDetails[0].imageDigest' --output text 2>/dev/null)
  commit "fix: d2"; push feature/ecr; wait_run; }
check() { note "dev-release ECR twice: run1 $C1 run2 $CONCLUSION tags $(ecr_tags); images $(aws ecr describe-images --profile $DIST_PROFILE --region us-east-1 --repository-name release-test --query 'length(imageDetails)' --output text 2>/dev/null)"; }
cleanup() { dist_cleanup; }
