# foreign tags next to semver ones
setup() { new_history v1.2.3 v1.2 v1 latest foo 1.9.9 v1.9.9-x; commit "fix: a"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_release_commit v1.2.4; }
