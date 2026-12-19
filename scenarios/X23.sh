setup() { new_history; release_yml <<'Y'
changelog: { title: "# X" }
Y
commit "fix: a"; WITH="$APP_WITH
config: 'changelog: false'"; workflow; push main; wait_run; }
check() { note "config changelog:false + file title only: result $CONCLUSION, CHANGELOG.md: $(git show origin/main:CHANGELOG.md 2>/dev/null | head -1), effective: $(echo "$RUN_LOG" | grep -m1 -A3 '^.*changelog:' | sed 's/.*Z //' | tr '\n' '|' | cut -c1-80)"; }
