# explicit version: npm gets it, unique per run like NPM_BASE
setup() { npm_history; commit "fix: a"; V="2.${NPM_BASE#1.}"; WITH="$APP_WITH
$NPM_WITH
version: $V"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_npm_published "$V"; expect_file package.json "\"version\": \"$V\""; expect_tag_on "v$V"; }
