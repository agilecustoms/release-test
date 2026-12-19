# main has only a prerelease of 2.0 (next merged? no): main at v1.2.3, next released v2.0.0-beta.1; maintenance 1.x.x
setup() { new_history; B=$(git rev-parse HEAD); push_only main; commit "feat!: v2"; tag_here v2.0.0-beta.1; git push -q origin --tags 2>/dev/null; push_only next
git checkout -q --detach "$B"; commit "fix: m"; workflow; push 1.x.x; wait_run; }
check() { note "1.x.x while only v2.0.0-beta.1 exists: result $CONCLUSION head $(head_msg) err $(first_error 140)"; }
