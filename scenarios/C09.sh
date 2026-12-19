# no commits since the last release except the workflow commit (ci:) -> make it w/o type: workflow commit message w/o prefix
setup() { new_history; WITH="$APP_WITH
version-bump: default-minor"; workflow "workflow"; tag_here v1.2.3 v1.2 v1 latest; push main; wait_run; }
check() { note "no commits since v1.2.3: result $CONCLUSION, tags: $(remote_tags)"; }
