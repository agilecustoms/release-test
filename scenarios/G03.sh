setup() { new_history; printf '## [1.2.3](x) (2026-01-01)\n\n* old entry\n' > CHANGELOG.md; git add -A; git commit -qm "changelog"; commit "fix: new one"; workflow; push main; wait_run; }
check() { expect_conclusion success; note "first lines: $(git show origin/main:CHANGELOG.md | head -3 | tr '\n' '|')"; }
