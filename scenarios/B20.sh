# a newer tag on a side branch is not reachable from main
setup() {
  new_history; git checkout -q -b side; commit "feat: side"; tag_here v1.5.0; push_only side
  git checkout -q -; commit "fix: main"; workflow; push main; wait_run
}
check() { expect_conclusion success; expect_release_commit v1.2.4; note "tags: $(remote_tags)"; }
