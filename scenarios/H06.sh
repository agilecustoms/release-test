setup() { new_history; release_yml <<'Y'
tag-format: v1
Y
commit "fix: a"; workflow; push main; wait_run; }
check() { expect_conclusion failure; expect_log 'expected a format with'; }
