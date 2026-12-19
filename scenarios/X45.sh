setup() { new_history; B=$(git rev-parse HEAD); push_only main; commit "feat!: v2"; workflow; push next; wait_run
  git checkout -q --detach "$B"; commit "fix: m"; workflow; push main; wait_run; }
check() { expect_conclusion success; note "GH latest release: $(gh release view -R $REPO --json tagName --jq .tagName)"; }
