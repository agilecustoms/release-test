setup() { new_history; release_yml <<'Y'
tag-format: ${version}
Y
commit "fix: a"; workflow; push main; wait_run; }
check() { note "format v -> bare with v-tags only: result $CONCLUSION head $(head_msg) tags $(remote_tags)"; }
