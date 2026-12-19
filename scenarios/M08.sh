setup() { new_history; fixture node; commit "fix: a"; WITH="$APP_WITH
pre-publish-script: grep '\"version\"' package.json > seen.txt; git add seen.txt"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_file seen.txt '1\.2\.4'; }
