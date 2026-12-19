# upper case types
setup() { new_history; commit "FEAT: upper"; commit "Fix: mixed"; workflow; push main; wait_run; }
check() {
  note "result: $CONCLUSION, head: $(head_msg)"
  [ "$CONCLUSION" = success ] && note "notes: $(gh release list -R $REPO --json tagName --jq '.[0].tagName') $(gh release view -R $REPO "$(gh release list -R $REPO --json tagName --jq '.[0].tagName')" --json body --jq .body | grep -cE 'upper|mixed') of 2 shown"
  [ "$CONCLUSION" = success ] && expect_release_commit v1.3.0
}
