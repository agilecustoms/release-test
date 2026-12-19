setup() { new_history; release_yml <<'Y'
dev-branch-prefix: feature
Y
commit "fix: d"; ENVIRONMENT=''; WITH='dev-release: true'; workflow; push featureX; wait_run; }
check() { note "prefix w/o slash: branch featureX -> $CONCLUSION"; }
