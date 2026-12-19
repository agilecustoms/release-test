setup() { new_history; release_yml <<'Y'
branches: [{ name: main, channel: release }]
Y
commit "fix: a"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_tags latest release v1 v1.2 v1.2.3 v1.2.4; expect_tag_on release; expect_tag_on latest v1.2.3; }
