setup() {
  new_history
  release_yml <<'Y'
x-common: &c { release: patch, section: Misc2 }
types:
  fix: *c
Y
  commit fix:\ a
  workflow; push main; wait_run
}
check() {
  note "anchors with a helper key: result $CONCLUSION, err: $(echo "$RUN_LOG" | grep -m1 "##\[error\]" | sed "s/.*##\[error\]//" | cut -c1-120)"
}
