setup() { maint_setup; release_yml <<'Y'
branches: [main, { name: release/1.x, range: 1.x.x }]
Y
commit "fix: m"; ENVIRONMENT=''; WITH=''; CONTENTS=write; workflow; push release/1.x; wait_run; }
check() { note "slash branch: result $CONCLUSION; reached version: $(echo "$RUN_LOG" | grep -m1 -oE 'GEN_VERSION: [^ ]+'); err: $(first_error 120)"; }
