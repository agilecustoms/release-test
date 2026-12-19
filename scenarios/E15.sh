setup() { new_history; printf 'tag-format: yaml-${version}\n' > .release.yaml; git add -A; git commit -qm "yaml ext"; commit "fix: a"; workflow; push main; wait_run; }
check() { note "result $CONCLUSION tags $(remote_tags); warning about .release.yaml: $(echo "$RUN_LOG" | grep -c 'release.yaml')"; }
