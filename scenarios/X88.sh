setup() { new_history; release_yml <<'Y'
types:
  feat: false
Y
commit "feat!: x"; workflow; push main; wait_run; }
check() { note "feat removed + feat!: result $CONCLUSION head $(head_msg) err $(first_error 100)"; }
