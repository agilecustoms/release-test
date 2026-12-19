setup() { new_history; for i in $(seq 1 700); do echo "$i" >> app.txt; done; git add -A; git commit -qm "chore: bulk"
  for i in $(seq 1 600); do git commit -q --allow-empty -m "fix: $(printf 'very long subject %.0s' $(seq 1 12)) $i"; done; workflow; push main; wait_run; }
check() { note "notes $(gh release view -R $REPO v1.2.4 --json body --jq '.body|length' 2>/dev/null) chars: result $CONCLUSION err: $(first_error 160)"; }
