# a newer tag on a side branch is not reachable from main
setup() {
  new_history; local b; b=$(git branch --show-current); git checkout -q -B side; commit "feat: side"; tag_here v1.5.0; push_only side
  git checkout -q "$b"; commit "fix: main"; workflow; push main; wait_run
}
check() { expect_conclusion success; expect_release_commit v1.2.4; note "tags: $(remote_tags)"; }
