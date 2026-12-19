setup() { new_history; release_yml <<'Y'
floating-tags: false
Y
commit "fix: a"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_tags latest v1 v1.2 v1.2.3 v1.2.4; for t in v1 v1.2 latest; do expect_tag_on $t v1.2.3; done; }
