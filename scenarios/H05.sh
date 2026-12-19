setup() { new_history; release_yml <<'Y'
tag-format: release-${version}
Y
commit "fix: a"; workflow; push main; wait_run; }
check() { note "v-tags exist, format release-: result $CONCLUSION tags: $(remote_tags) (first release under the new format?)"; }
