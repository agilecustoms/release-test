setup() {
  new_history
  commit "fix: dev change"
  ENVIRONMENT=''; WITH='dev-release: true'
  workflow; push feature/ABC_1.2#x; wait_run
}
check() {
  note "special chars: result $CONCLUSION output $(echo "$RUN_LOG" | grep -oE "OUT version=.*" | tail -1)"
}
