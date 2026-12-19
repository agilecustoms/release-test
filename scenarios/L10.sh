setup() { new_history; fixture node; fixture java; fixture uv; release_yml <<'Y'
update-version-in-manifest: false
Y
commit "fix: a"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_file package.json '"version": "1.2.3"'; expect_file pom.xml '<version>1.2.3</version>'; expect_file pyproject.toml 'version = "1.2.3"'; expect_no_log 'versions:set'; }
