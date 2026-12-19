setup() { new_history; release_yml <<'Y'
release-gh: false
Y
commit "fix: a"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_no_gh_release; expect_tags latest v1 v1.2 v1.2.3 v1.2.4; }
