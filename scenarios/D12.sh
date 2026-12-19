setup() { new_history; release_yml <<'Y'
floating-tags: false
Y
commit "fix: a"; WITH="$APP_WITH
version: 1.5.0"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_tags latest v1 v1.2 v1.2.3 v1.5.0; expect_tag_on v1 v1.2.3; expect_tag_on latest v1.2.3; }
