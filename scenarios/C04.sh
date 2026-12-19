setup() { new_history; commit "fix: small"; WITH="$APP_WITH
version-bump: default-minor"; workflow; push main; wait_run; }
check() { expect_conclusion success; note "default-minor + fix: gives $(remote_tags | tr ' ' '\n' | grep -E '^v[0-9]+\.[0-9]+\.[0-9]+$' | sort -V | tail -1) (docs: 'if no conventional commits' -> expect v1.2.4)"; expect_release_commit v1.2.4; }
