setup() { new_history; fixture java; commit "fix: a"; WITH="$APP_WITH
java-cache: ''"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_step 'Restore maven cache' skipped; }
