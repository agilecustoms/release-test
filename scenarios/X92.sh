# two pushes to main a few seconds apart, npm: both runs compute the same version, npm takes it once.
# Either the older run publishes and its git push is rejected (main moved), or the newer one releases first:
# one release at most, the other run fails with a hint to release the next version, never a bare npm error
setup() { npm_history; commit "fix: a"; WITH="$APP_WITH
$NPM_WITH"; workflow; push main; local first=$SHA
  sleep 5; commit "fix: b"; push main; local second=$SHA
  wait_run "$first"; LOG1=$RUN_LOG; C1=$CONCLUSION; URL1=$RUN_URL
  wait_run "$second"; LOG2=$RUN_LOG; C2=$CONCLUSION; RUN_LOG="$LOG1
$LOG2"; }
check() { local v; v=$(npm_patch)
  note "run 1 ($URL1): $C1, run 2: $C2, npm published '$(npm_published)', head: $(head_msg)"
  [ "$(npm_published)" = "$v" ] && ok "npm published $v once" || bad "npm published: '$(npm_published)'"
  [ "$C1" = success ] && [ "$C2" = success ] && bad "both runs succeeded"
  expect_log "release the next version: explicit input version"
  if [ "$C1" = success ] || [ "$C2" = success ]; then
    [ "$(head_msg)" = "Release version v$v [skip ci]" ] && ok "released v$v" || bad "head: $(head_msg)"
  fi; }
