setup() { new_history; fixture node; release_yml <<'Y'
changelog: false
update-version-in-manifest: false
floating-tags: false
Y
commit "fix: a"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_log 'No changes to commit'; expect_tag_on v1.2.4 "$SHA"; expect_tags latest v1 v1.2 v1.2.3 v1.2.4; expect_gh_release v1.2.4; }
