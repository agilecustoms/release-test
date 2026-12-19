setup() { maint_setup; commit "feat!: m"; workflow; push 1.x.x; wait_run; }
check() { expect_conclusion failure; expect_log 'out of range'; expect_no_release_commit; note "err: $(first_error)"; }
