setup() { new_history; fixture python; sed -i '' 's/^version = .*/dynamic = ["version"]/' pyproject.toml; git add -A; git commit -qm dyn; commit "fix: a"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_file pyproject.toml 'dynamic = \["version"\]'; }
