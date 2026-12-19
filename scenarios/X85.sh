setup() { maint_setup; git checkout -q --detach v2.1.0; commit "fix: shared bug"; push_only main; F=$(git rev-parse HEAD); git checkout -q --detach v1.5.5; git cherry-pick -q "$F"; workflow; push 1.x.x; wait_run; }
check() { expect_conclusion success; expect_release_commit v1.5.6; }
