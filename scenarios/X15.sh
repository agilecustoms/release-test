setup() { maint_setup; printf '# Changelog\n\n## [2.1.0](x) (2026-01-01)\n\n* main entry\n\n## [1.5.5](x)\n\n* old\n' > CHANGELOG.md; git add -A; git commit -qm "changelog"; commit "fix: m"; workflow; push 1.x.x; wait_run; }
check() { expect_conclusion success; note "maintenance entry placement: $(git show origin/1.x.x:CHANGELOG.md | grep -E '^## ' | cut -c1-12 | tr '\n' '|')"; }
