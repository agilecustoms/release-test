setup() { new_history; : > .release.yml; printf '# only a comment\n' > .release2.yml; git add -A; git commit -qm "empty config"; commit "fix: a"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_release_commit v1.2.4; }
