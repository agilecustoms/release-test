setup() { new_history; release_yml <<'Y'
breaking: patch
rules:
  - { scope: api, release: minor }
Y
commit "feat(api)!: x"; workflow; push main; wait_run; }
check() { note "breaking patch + rule minor + feat!: -> $(head_msg)"; }
