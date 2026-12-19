setup() { new_history; mkdir app; cp "$HARNESS/fixtures/node/package.json" app/; git add -A; git commit -qm sub; commit "fix: a"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_file app/package.json '"version": "1.2.3"'; note "subdirectory manifests are not updated"; }
