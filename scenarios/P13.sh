setup() { new_history; commit "fix: a"; WITH="$APP_WITH
gcp-artifact-repository: x"; workflow; push main; wait_run; }
check() { expect_conclusion failure; expect_log 'gcp-project, gcp-region, gcp-service-account and gcp-workload-identity-provider must be provided'; }
