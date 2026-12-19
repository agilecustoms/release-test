setup() { new_history; commit "feat: x"; WITH="$APP_WITH
version: 2.0.0-beta.5"; workflow; push next; wait_run; }
check() { expect_conclusion success; note "tags: $(remote_tags); notes ref: $(git notes --ref semantic-release list 2>/dev/null | wc -l | xargs) entries; releases: $(gh release list -R $REPO --json tagName,isPrerelease --jq '[.[]|"\(.tagName):\(.isPrerelease)"]|join(" ")')"; }
