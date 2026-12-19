setup() { new_history v1.2.3-x v1.2-x v1-x latest; release_yml <<'Y'
tag-format: v${version}-x
Y
commit "fix: a"; workflow; push main; wait_run; }
check() { note "suffix format: result $CONCLUSION tags: $(remote_tags) err: $(first_error 120)"; }
