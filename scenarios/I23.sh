setup() { new_history; release_yml <<'Y'
branches: [main, stable]
Y
push_only main; commit "fix: s"; ENVIRONMENT=''; WITH=''; workflow; push stable; DRY=1; wait_run; }
check() { note "second release branch stable (no token, so fails at GH token, version in log): $(echo "$RUN_LOG" | grep -m1 -oE 'GEN_VERSION: [^ ]+') channel $(echo "$RUN_LOG" | grep -m1 -oE 'GEN_GIT_TAGS: .*' | cut -c1-80)"; }
