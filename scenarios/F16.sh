setup() {
  new_history
  release_yml <<'Y'
rules:
  - { scope: wip, release: false }
Y
  commit fix\(wip\):\ x
  workflow; push main; wait_run
}
check() {
  note "rule release:false: result $CONCLUSION head $(head_msg) err: $(echo "$RUN_LOG" | grep -m1 "##\[error\]" | sed "s/.*##\[error\]//" | cut -c1-100)"
}
