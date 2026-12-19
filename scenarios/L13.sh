setup() { new_history; echo '{ "name": "x", "private": true }' > package.json; git add -A; git commit -qm nover; commit "fix: a"; workflow; push main; wait_run; }
check() { note "package.json w/o version: result $CONCLUSION; file now: $(git show origin/main:package.json | tr -d '\n ' | cut -c1-80)"; }
