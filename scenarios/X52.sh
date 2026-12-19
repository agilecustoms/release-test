setup() { new_history; printf 'tag-format: r${version}\n' > .release.yml; git add -A; git commit -q --amend -m "chore: init"; git tag -f v1.2.3 >/dev/null; git tag -f v1.2 >/dev/null; git tag -f v1 >/dev/null; git tag -f latest >/dev/null
  git rm -q .release.yml; git commit -qm "fix: remove config"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_release_commit v1.2.4; }
