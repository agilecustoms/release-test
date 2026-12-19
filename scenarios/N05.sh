# a published GH release v1.2.4 exists on a side commit, not reachable from main
setup() { new_history; block_release v1.2.4; commit "fix: a"; workflow; push main; wait_run; }
check() { note "pre-existing GH release v1.2.4 elsewhere: result $CONCLUSION, head $(head_msg), v1.2.4 now on head: $( [ "$(tag_sha v1.2.4)" = "$(git rev-parse origin/main | cut -c1-7)" ] && echo yes || echo no ), err: $(first_error 160)"; }
