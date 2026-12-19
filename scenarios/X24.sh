setup() { new_history; release_yml <<'Y'
changelog: false
Y
commit "fix: a"; WITH="$APP_WITH
config: 'changelog: { file: A.md }'"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_no_file A.md; expect_no_file CHANGELOG.md; }
