# merge commit of a branch with conventional commits
setup() {
  new_history; commit "chore(x): base"
  git checkout -q -B side; commit "feat: from side"; commit "fix: side fix"
  git checkout -q -; git merge -q --no-ff side -m "Merge pull request #1 from x/side"
  workflow; push main; wait_run
}
check() { expect_conclusion success; expect_release_commit v1.3.0; expect_gh_release v1.3.0 false 'from side'; expect_no_log 'Merge pull request'; }
