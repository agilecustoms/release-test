setup() { new_history; commit "feat!: drop api"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_tags latest v1 v1.2 v1.2.3 v2 v2.0 v2.0.0; expect_release_commit v2.0.0; expect_gh_release v2.0.0 false 'BREAKING CHANGES'; expect_file CHANGELOG.md 'BREAKING CHANGES'; }
