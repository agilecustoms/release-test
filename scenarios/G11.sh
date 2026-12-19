setup() {
  new_history
  release_yml <<'Y'
changelog: { file: ../outside.md }
Y
  commit fix:\ a
  workflow; push main; wait_run
}
check() {
  note "path outside repo: result $CONCLUSION err: $(echo "$RUN_LOG" | grep -m1 "##\[error\]" | sed "s/.*##\[error\]//" | cut -c1-120); log mentions outside.md: $(echo "$RUN_LOG" | grep -c outside.md)"
}
