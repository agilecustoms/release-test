setup() { new_history; commit "fix: a"; WITH="$APP_WITH
aws-account: '123456789012'
aws-region: us-east-1
aws-role: ci/publisher
aws-codeartifact-maven: publish"; workflow; push main; wait_run; }
check() { expect_conclusion failure; expect_log 'aws-codeartifact-domain must be provided'; }
