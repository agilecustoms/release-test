setup() { new_history; commit "fix(parser): handle x"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_release_commit v1.2.4; expect_gh_release v1.2.4 false '\*\*parser:\*\* handle x'; }
