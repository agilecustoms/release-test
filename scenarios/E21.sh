setup() { new_history; mkdir -p .github; printf 'floating-tags: false\n' > .github/release.yml; git add -A; git commit -qm "gh release.yml"; commit "fix: a"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_tags latest v1 v1.2 v1.2.3 v1.2.4; for t in v1 v1.2 latest; do expect_tag_on $t; done; }
