# a manual tag v1.2.4 on a side commit, not reachable from main
setup() { new_history; here=$(git rev-parse HEAD); commit "side"; tag_here v1.2.4; S=$(git rev-parse HEAD); git push -q -f origin "$S:refs/heads/side-x43" 2>/dev/null
  git checkout -q --detach "$here"; commit "fix: a"; workflow; push main; wait_run; }
check() { note "existing unreachable v1.2.4: result $CONCLUSION; v1.2.4 now -> $(tag_sha v1.2.4) (side $(echo $S | cut -c1-7), head $(git rev-parse origin/main | cut -c1-7))"; [ "$(tag_sha v1.2.4)" = "$(echo $S | cut -c1-7)" ] && ok "existing tag kept" || bad "existing tag v1.2.4 force-moved silently"; }
