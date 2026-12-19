setup() { new_history; commit "fix: a"; WITH="$APP_WITH
version: 2.0.0-rc.1"; workflow; push main; wait_run; }
check() { expect_conclusion success; note "explicit prerelease on main: tags $(remote_tags); GH releases [$(gh release list -R $REPO --json tagName,isPrerelease --jq '[.[]|"\(.tagName):\(.isPrerelease)"]|join(" ")')]; latest -> $(tag_sha latest)"; }
