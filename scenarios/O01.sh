setup() { new_history; release_yml <<'Y'
changelog: false
Y
commit "fix: a"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_log 'No changes to commit'; expect_tag_on v1.2.4 "$SHA"; }
