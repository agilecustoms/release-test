# unknown input release-gh: false is ignored with a warning
setup() { new_history; commit "fix: a bug"; WITH="$APP_WITH
release-gh: false"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_log 'Unexpected input'; expect_gh_release v1.2.4; }
