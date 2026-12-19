setup() { new_history; printf '\xef\xbb\xbffloating-tags: false\r\ntag-format: v${version}\r\n' > .release.yml; git add -A; git commit -qm "bom crlf"; commit "fix: a"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_tags latest v1 v1.2 v1.2.3 v1.2.4; }
