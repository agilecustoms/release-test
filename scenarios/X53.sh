setup() { new_history; commit "fix: a"; printf 'floating-tags: true\n' > .release.yml; git add -A; git commit -qm "cfg"; WITH="$APP_WITH
pre-publish-script: |
  echo 'release-gh: true' >> .release.yml"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_file .release.yml 'release-gh: true'; }
