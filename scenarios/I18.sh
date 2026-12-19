setup() { new_history; push_only main; commit "feat!: v2"; workflow; push next; wait_run; git checkout -q --detach origin/next; push main; SHA=$(git rev-parse HEAD); }
check() { no_run; }
