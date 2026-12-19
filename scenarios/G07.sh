setup() { new_history; echo CHANGELOG.md > .gitignore; git add -A; git commit -qm "ignore"; commit "fix: a"; workflow; push main; wait_run; }
check() { note "ignored changelog: result $CONCLUSION, committed: $(git cat-file -e origin/main:CHANGELOG.md 2>/dev/null && echo yes || echo no)"; }
