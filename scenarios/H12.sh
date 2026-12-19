# floating tag v1 points to a commit not on the branch
setup() { new_history v1.2.3 v1.2 latest; git checkout -q -b side; commit "side"; tag_here v1; push_only side; git checkout -q -; commit "fix: a"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_tag_on v1; }
