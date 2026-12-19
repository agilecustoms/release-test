setup() {
  new_history
  release_yml <<'Y'
types:
  my-type: { release: patch, section: Mine }
Y
  commit my-type:\ x
  commit Feat:\ y
  workflow; push main; wait_run
}
check() {
  note "result $CONCLUSION head $(head_msg) notes: $(gh release list -R $REPO --json tagName --jq ".[0].tagName" | xargs -I{} gh release view -R $REPO {} --json body --jq .body | grep -E "^###|x|y" | tr "
  " " " | cut -c1-200)"
}
