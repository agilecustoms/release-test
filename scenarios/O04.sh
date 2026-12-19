# the caller modifies a tracked file before the action (e.g. a build step)
setup() { new_history; commit "fix: a"; PRE_STEPS='- run: echo "built by caller" >> README.md'; workflow; push main; wait_run; }
check() { expect_conclusion success; note "caller change committed in the release commit: $(git show origin/main:README.md | grep -c 'built by caller')"; }
