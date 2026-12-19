setup() {
  new_history
  release_yml <<'Y'
floating-tags: true
floating-tags: false
Y
  commit fix:\ a
  workflow; push main; wait_run
}
check() {
  note "duplicate key: result $CONCLUSION tags $(remote_tags) err: $(echo "$RUN_LOG" | grep -m1 "##\[error\]" | sed "s/.*##\[error\]//" | cut -c1-120)"
}
