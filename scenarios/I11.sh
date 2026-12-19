setup() { new_history; commit "feat!: v2"; workflow; push next; wait_run; continue_on next; commit "fix: b"; push next; wait_run; }
check() { expect_conclusion success; expect_release_commit v2.0.0-beta.2; }
