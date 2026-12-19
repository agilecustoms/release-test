setup() { maint_setup; release_yml <<'Y'
branches: [main, { name: 1.x.x, channel: latest }]
Y
commit "fix: m"; workflow; push 1.x.x; wait_run; }
check() { note "maintenance channel latest: result $CONCLUSION; latest -> $(tag_sha latest), v2.1.0 -> $(tag_sha v2.1.0)"; }
