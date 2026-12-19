setup() { new_history; commit "$(printf 'fix: a\n\nBREAKING-CHANGE: x removed')"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_release_commit v2.0.0; expect_gh_release v2.0.0 false 'x removed'; }
