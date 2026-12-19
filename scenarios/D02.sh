setup() { new_history; commit "fix: a"; WITH="$APP_WITH
version: 'v1.5.0'"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_tags latest v1 v1.2 v1.2.3 v1.5 v1.5.0; note "head: $(head_msg); gh releases: $(gh release list -R $REPO --json tagName --jq '[.[].tagName]|join(\" \")')"; expect_no_file CHANGELOG.md; }
