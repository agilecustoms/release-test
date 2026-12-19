setup() { new_history; release_yml <<'Y'
types:
  deps: false
Y
commit "deps: x"; WITH="$APP_WITH
config: |
  types:
    deps: { release: patch, section: Deps }"; workflow; push main; wait_run; }
check() { expect_conclusion failure; expect_log 'Unable to generate new version'; }
