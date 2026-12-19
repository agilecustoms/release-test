setup() { maint_setup; release_yml <<'Y'
rules:
  - { scope: api, release: major }
Y
commit "fix(api): m"; workflow; push 1.x.x; wait_run; }
check() { expect_conclusion failure; note "err: $(first_error 200)"; }
