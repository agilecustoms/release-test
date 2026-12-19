# first release ever, feat!:
setup() { new_history none; commit "feat!: first"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_tags latest v1 v1.0 v1.0.0; expect_release_commit v1.0.0; expect_gh_release v1.0.0; }
