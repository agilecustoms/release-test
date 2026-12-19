setup() { new_history 1.2.3 1.2 1; release_yml <<'Y'
tag-format: ${version}
branches: [{ name: main, channel: "1" }]
Y
commit "feat!: x"; workflow; push main; wait_run; }
check() { note "channel 1 with bare tags: result $CONCLUSION tags $(remote_tags); tag 1 -> $(tag_sha 1) head $(git rev-parse origin/main | cut -c1-7); GEN_GIT_TAGS: $(echo "$RUN_LOG" | grep -m1 -oE 'GEN_GIT_TAGS: .*' | cut -c1-80)"; }
