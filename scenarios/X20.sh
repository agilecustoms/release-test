setup() { new_history; release_yml <<'Y'
types:
  docs: { section: Docs }
Y
commit "docs: d"; commit "fix: f"; WITH="$APP_WITH
config: |
  types:
    docs: { release: false }"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_release_commit v1.2.4; expect_gh_release v1.2.4 false '### Docs'; }
