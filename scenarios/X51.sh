setup() { new_history; commit "fix: a"; release_yml "fix: config in the released commit" <<'Y'
tag-format: r${version}
Y
workflow; push main; wait_run; }
check() { note "config changed in the released range: result $CONCLUSION tags $(remote_tags)"; }
