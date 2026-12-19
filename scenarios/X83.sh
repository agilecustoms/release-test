setup() { new_history; printf '# Changelog\r\n\r\n## [1.2.3](x)\r\n\r\n* old\r\n' > CHANGELOG.md; git add -A; git commit -qm crlf; commit "fix: a"; workflow; push main; wait_run; }
check() { expect_conclusion success; note "CRLF lines: $(git show origin/main:CHANGELOG.md | grep -c $'\r') of $(git show origin/main:CHANGELOG.md | wc -l | xargs)"; }
