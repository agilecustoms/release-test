setup() { new_history; fixture node; commit "fix: a"; WITH="$APP_WITH
pre-publish-script: npm version 9.9.9 --no-git-tag-version"; workflow; push main; wait_run; }
check() { expect_conclusion success; note "package.json committed as $(git show origin/main:package.json | grep '"version"' | xargs) for release v1.2.4 (no guard)"; }
