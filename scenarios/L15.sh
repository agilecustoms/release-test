setup() { new_history; fixture java; commit "fix: a"; WITH="$APP_WITH
java-version: '21'
java-distribution: corretto"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_log 'corretto|Corretto'; expect_file pom.xml '<version>1.2.4</version>'; }
