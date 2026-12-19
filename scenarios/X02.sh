# maintenance branch 1.x with bare tags: tag 1.x? branch glob
setup() { maint_setup; release_yml <<'Y'
branches: [main, { name: 1.x, range: 1.x.x }]
Y
commit "fix: m"; workflow; push 1.x; wait_run; }
check() { note "branch 1.x: result $CONCLUSION head $(head_msg) tags $(remote_tags) err $(first_error 140)"; }
