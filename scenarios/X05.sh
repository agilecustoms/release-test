setup() { new_history; release_yml <<'Y'
branches: [{ name: main, channel: v1.2.3 }]
Y
B=$(git rev-parse HEAD~1); commit "fix: a"; workflow; push main; wait_run; }
check() { note "channel = existing version tag v1.2.3: result $CONCLUSION; v1.2.3 now -> $(tag_sha v1.2.3) (base $(echo $B | cut -c1-7), head $(git rev-parse origin/main | cut -c1-7))"; [ "$(tag_sha v1.2.3)" = "$(echo $B | cut -c1-7)" ] && ok "v1.2.3 kept" || bad "channel tag overwrote release tag v1.2.3"; }
