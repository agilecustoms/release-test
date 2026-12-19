setup() { dist_cleanup; new_history; fixture java-ca; commit "fix: a"; WITH="$APP_WITH
$AWS_WITH
aws-codeartifact-maven: banana
aws-codeartifact-domain: agilecustoms"; workflow; push main; wait_run; }
check() { note "aws-codeartifact-maven: banana -> result $CONCLUSION, published: $(ca_versions), validation error: $(first_error 100)"; }
cleanup() { dist_cleanup; }
