setup() { new_history; fixture java; fixture node; commit "fix: a"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_file pom.xml '<version>1.2.4</version>'; expect_file package.json '"version": "1.2.4"'; }
