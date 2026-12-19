setup() {
  new_history
  release_yml <<'Y'
rules:
  - { type: deps, scope: x, release: minor }
Y
  commit deps\(x\):\ y
  workflow; push main; wait_run
}
check() {
  note "rule on unknown type: result $CONCLUSION head $(head_msg)"
}
