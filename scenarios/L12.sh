setup() { new_history; fixture node; fixture java; fixture uv; commit "fix: a"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_file package.json '"version": "1.2.4"'; expect_file pom.xml '<version>1.2.4</version>'; expect_file pyproject.toml '^version = "1.2.4"'; expect_file uv.lock 'version = "1.2.4"'; }
