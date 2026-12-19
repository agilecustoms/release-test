# token w/o write access (job token, contents: read) as github-token
setup() { new_history; commit "fix: a bug"; WITH='github-token: ${{ github.token }}'; workflow; push main; wait_run; }
check() { expect_conclusion failure; expect_tags latest v1 v1.2 v1.2.3; expect_no_release_commit; expect_no_gh_release; expect_log 'Atomic push of .main. and tags'; }
