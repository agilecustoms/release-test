setup() { new_history; commit "fix: a"; WITH="$APP_WITH
pre-publish-script: echo 'EDITED BY SCRIPT' >> CHANGELOG.md"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_file CHANGELOG.md 'EDITED BY SCRIPT'; note "CHANGELOG is a new file: git add -u + explicit add of CHANGELOG_FILE"; }
