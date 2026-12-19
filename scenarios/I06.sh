setup() { maint_setup; release_yml <<'Y'
branches:
  - main
  - { name: support, range: 1.x.x }
Y
commit "fix: m"; ENVIRONMENT=''; WITH="$APP_WITH"; PRE_STEPS=''; workflow; push support; wait_run; }
check() { note "support branch is outside the release env policy: App secret unavailable -> result $CONCLUSION err: $(first_error 120)"; }
