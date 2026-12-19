setup() { new_history; release_yml <<'Y'
branches: [{ name: main, channel: main }]
Y
commit "fix: a"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_tags latest v1 v1.2 v1.2.3 v1.2.4; note "git_tags/tags in log: $(echo "$RUN_LOG" | grep -m1 -E 'GEN_TAGS:' | sed 's/.*GEN_TAGS://')"; }
