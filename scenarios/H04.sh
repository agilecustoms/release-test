setup() { new_history 1.2.3 1.2 1 latest; release_yml <<'Y'
tag-format: ${version}
Y
commit "fix: a"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_tags 1 1.2 1.2.3 1.2.4 latest; expect_output 1.2.4 1.2.4; expect_gh_release 1.2.4; }
