setup() { maint_setup; git checkout -q --detach v2.1.0; commit "fix: shared bug" shared-fix.txt; push_only main; F=$(git rev-parse HEAD); git checkout -q --detach v1.5.5; git cherry-pick "$F" >/dev/null; workflow; push 1.x.x; wait_run; }
check() { expect_conclusion success; expect_release_commit v1.5.6; }
