setup() { new_history; release_yml <<'Y'
types:
  docs: { release: false }
Y
commit "docs: only docs"; WITH="$APP_WITH
version-bump: default-patch"; workflow; push main; wait_run; }
check() { expect_conclusion success; note "head: $(head_msg) tags: $(remote_tags)"; }
