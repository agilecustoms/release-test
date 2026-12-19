setup() { new_history; release_yml <<'Y'
floating-tags: false
branches: [{ name: main, channel: stable }]
Y
commit "fix: a"; workflow; push main; wait_run; }
check() { expect_conclusion success; note "floating-tags false + channel: tags $(remote_tags)"; }
