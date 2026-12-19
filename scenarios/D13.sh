setup() { new_history; commit "fix: on main"; tag_here v2.0.0 v2.0 v2; push_only main
git checkout -q -b m HEAD~1; commit "fix: m"; WITH="$APP_WITH
version: 2.0.0"; workflow; push 1.x.x; wait_run; }
check() { note "out of range explicit on 1.x.x: result $CONCLUSION tags: $(remote_tags); v2.0.0 at $(git rev-parse refs/tags/v2.0.0^{commit} | cut -c1-7), 1.x.x head $(git rev-parse origin/1.x.x | cut -c1-7)"; }
