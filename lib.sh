#!/usr/bin/env bash
# Harness of the release scenario tests, see release/docs/testing/scenarios.md
# A scenario file defines setup() (build the history in $WORK with the helpers below, then push) and check()
set -o pipefail
REPO=agilecustoms/release-test
HARNESS=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
WORK=${WORK:-$HARNESS/../release-test-work}
SCENARIOS_MD=${SCENARIOS_MD:-$HARNESS/../release/docs/testing/scenarios.md}
ACTION=${ACTION:-agilecustoms/release@next}
APP_WITH='app-client-id: ${{ vars.RELEASE_APP_CLIENT_ID }}
app-private-key: ${{ secrets.RELEASE_APP_PRIVATE_KEY }}'

log() { echo "[$(date +%H:%M:%S)] $*" >&2; }

# --- reset the remote: tags, releases, notes, branches (except harness), runs in progress
reset_remote() {
  local runs
  runs=$(gh run list -R $REPO --limit 50 --json databaseId,status --jq '.[] | select(.status!="completed") | .databaseId')
  for r in $runs; do gh run cancel -R $REPO "$r" >/dev/null 2>&1 || true; done
  gh release list -R $REPO --limit 300 --json tagName --jq '.[].tagName' | while read -r t; do
    gh release delete -R $REPO "$t" -y >/dev/null 2>&1 || true
  done
  local refs
  refs=$(git -C "$WORK" ls-remote origin | awk '{print $2}' | grep -E '^refs/(tags|notes)/' | grep -v '\^{}$')
  local branches
  branches=$(git -C "$WORK" ls-remote --heads origin | awk '{print $2}' | grep -vE '^refs/heads/(harness|main)$')
  # shellcheck disable=SC2086
  [ -n "$refs$branches" ] && git -C "$WORK" push -q origin $(printf ':%s ' $refs $branches) 2>/dev/null
  return 0
}

# --- local history
# new_history [base tags...]: orphan branch with an init commit tagged with the given tags (default v1.2.3 v1.2 v1 latest)
new_history() {
  cd "$WORK" || exit 1
  git checkout -q --detach 2>/dev/null
  git for-each-ref --format='%(refname)' refs/tags refs/notes | xargs -r -n1 git update-ref -d
  git checkout -q --orphan "tmp-$RANDOM"
  git rm -rfq . 2>/dev/null; git clean -fdxq
  echo "# release-test" > README.md
  echo "seed" > app.txt
  git add -A
  git commit -qm "chore: init"
  local tags=("$@")
  [ $# -eq 0 ] && tags=(v1.2.3 v1.2 v1 latest)
  for t in "${tags[@]}"; do [ "$t" = none ] || git tag "$t"; done
}
# commit <message> [file]: change a file and commit
commit() {
  echo "$1 $RANDOM" >> "${2:-app.txt}"
  git add -A
  git commit -qm "$1"
}
# tag_here <tag...>
tag_here() { for t in "$@"; do git tag -f "$t" >/dev/null; done; }
fixture() { cp -R "$HARNESS/fixtures/$1/." .; git add -A; git commit -qm "${2:-$1 fixture}"; }
release_yml() { cat > .release.yml; git add .release.yml; git commit -qm "${1:-release config}"; }

# workflow: writes .github/workflows/release.yml from env
#   WITH (yaml lines of with:, default App credentials), ENVIRONMENT (default release, '' for none),
#   CONTENTS (job permission, default read), PRE_STEPS (yaml steps before the action), CHECKOUT_WITH, ON
workflow() {
  mkdir -p .github/workflows
  local with=${WITH-$APP_WITH}
  local env_line=""
  [ -n "${ENVIRONMENT-release}" ] && env_line="    environment: ${ENVIRONMENT-release}"
  {
    echo "name: Release"
    echo "on:"
    if [ -n "${ON:-}" ]; then echo "$ON" | sed 's/^/  /'; else
      echo "  push:"
      echo "    branches-ignore: [harness]"
      echo "  workflow_dispatch:"
    fi
    echo "jobs:"
    echo "  Release:"
    echo "    runs-on: ${RUNS_ON:-ubuntu-slim}"
    [ -n "$env_line" ] && echo "$env_line"
    echo "    permissions:"
    echo "      contents: ${CONTENTS:-read}"
    echo "      id-token: write"
    echo "    steps:"
    if [ "${NO_CHECKOUT:-}" != 1 ]; then
      echo "      - uses: actions/checkout@v6"
      echo "        with:"
      echo "${CHECKOUT_WITH:-persist-credentials: false}" | sed 's/^/          /'
    fi
    [ -n "${PRE_STEPS:-}" ] && echo "$PRE_STEPS" | sed 's/^/      /'
    echo "      - id: release"
    echo "        uses: $ACTION"
    if [ -n "$with" ]; then
      echo "        with:"
      echo "$with" | sed 's/^/          /'
    fi
    echo "      - name: Outputs"
    echo "        if: always()"
    echo '        run: echo "OUT version=${{ steps.release.outputs.version }} git-tag=${{ steps.release.outputs.git-tag }}"'
    [ -n "${POST_STEPS:-}" ] && echo "$POST_STEPS" | sed 's/^/      /'
  } > .github/workflows/release.yml
  git add -A
  git commit -qm "${1:-add release workflow}"
}

# push <branch> [more refspecs]: tags first (no trigger), then the branch (trigger). Sets SHA
push() {
  local branch=$1
  if [ -n "$(git tag)" ]; then git push -q -f origin --tags 2>/dev/null || { log "tag push failed"; return 1; }; fi
  git push -q -f origin "HEAD:refs/heads/$branch" 2>/dev/null || { log "branch push failed"; return 1; }
  SHA=$(git rev-parse HEAD)
  BRANCH=$branch
}
# push_only <branch>: push a branch w/o tags and w/o recording SHA (setup of extra branches)
push_only() { git push -q -f origin "${2:-HEAD}:refs/heads/$1" 2>/dev/null; }

# --- run tracking
# wait_run [sha] [event]: waits for the run of the commit, sets RUN_ID, CONCLUSION
wait_run() {
  local sha=${1:-$SHA} event=${2:-push} i
  RUN_ID=""
  for i in $(seq 1 60); do
    RUN_ID=$(gh run list -R $REPO --commit "$sha" --event "$event" --limit 1 --json databaseId --jq '.[0].databaseId // empty')
    [ -n "$RUN_ID" ] && break
    sleep 5
  done
  [ -z "$RUN_ID" ] && { CONCLUSION=no-run; log "no run for $sha"; return 0; }
  for i in $(seq 1 180); do
    local st
    st=$(gh run view -R $REPO "$RUN_ID" --json status,conclusion --jq '"\(.status) \(.conclusion)"')
    case "$st" in completed*) CONCLUSION=${st#completed }; break;; esac
    sleep 10
  done
  RUN_URL="https://github.com/$REPO/actions/runs/$RUN_ID"
  RUN_LOG=$(timeout 180 gh run view -R $REPO "$RUN_ID" --log 2>/dev/null)
  log "run $RUN_ID: $CONCLUSION"
  fetch_remote
}
# no_run [sha]: asserts no workflow run appears within 40s
no_run() {
  sleep 40
  local n
  n=$(gh run list -R $REPO --commit "${1:-$SHA}" --limit 1 --json databaseId --jq 'length')
  [ "$n" = 0 ] && ok "no run" || bad "unexpected run for ${1:-$SHA}"
}
dispatch() { gh workflow run -R $REPO release.yml --ref "$1" >/dev/null; sleep 5; SHA=$(git rev-parse HEAD); BRANCH=$1; }
fetch_remote() {
  git for-each-ref --format='%(refname)' refs/tags refs/notes | xargs -r -n1 git update-ref -d
  git fetch -q -f origin '+refs/tags/*:refs/tags/*' '+refs/notes/*:refs/notes/*' \
    "+refs/heads/*:refs/remotes/origin/*" --prune 2>/dev/null
}

# --- assertions: collect results in FAILS
FAILS=()
NOTES=()
ok() { log "ok: $*"; }
bad() { log "FAIL: $*"; FAILS+=("$*"); }
note() { log "note: $*"; NOTES+=("$*"); }
expect_conclusion() { [ "$CONCLUSION" = "$1" ] && ok "conclusion $1" || bad "conclusion $CONCLUSION, expected $1"; }
remote_tags() { git ls-remote --tags origin | awk '{print $2}' | grep -v '\^{}$' | sed 's#refs/tags/##' | sort | xargs; }
# expect_tags <exact sorted set>
expect_tags() {
  local want got
  want=$(printf '%s\n' "$@" | sort | xargs)
  got=$(remote_tags)
  [ "$want" = "$got" ] && ok "tags: $got" || bad "tags: got [$got], expected [$want]"
}
# expect_tag_on <tag> <ref>: tag points to the commit of ref (remote branch head by default)
expect_tag_on() {
  local t c r
  t=$(git rev-parse -q --verify "refs/tags/$1^{commit}")
  r=$(git rev-parse -q --verify "${2:-origin/$BRANCH}^{commit}")
  [ -n "$t" ] && [ "$t" = "$r" ] && ok "$1 on ${2:-origin/$BRANCH}" || bad "$1 ($t) not on ${2:-origin/$BRANCH} ($r)"
}
head_msg() { git log -1 --format=%s "origin/$BRANCH"; }
expect_release_commit() {
  local m; m=$(head_msg)
  [ "$m" = "Release version $1 [skip ci]" ] && ok "release commit $1" || bad "head commit: $m"
}
expect_no_release_commit() {
  [ "$(git rev-parse "origin/$BRANCH")" = "$SHA" ] && ok "no release commit" || bad "branch moved: $(head_msg)"
}
# expect_file <path> <grep regex> (in remote branch head)
expect_file() {
  git show "origin/$BRANCH:$1" 2>/dev/null | grep -qE -- "$2" && ok "$1 has /$2/" || bad "$1 lacks /$2/"
}
expect_no_file() { git cat-file -e "origin/$BRANCH:$1" 2>/dev/null && bad "$1 exists" || ok "$1 absent"; }
expect_log() { echo "$RUN_LOG" | grep -qE -- "$1" && ok "log /$1/" || bad "log lacks /$1/"; }
# expect_step <step display name> <outcome>: outcome (success, skipped, failure) of a step of the composite action
expect_step() {
  local id o
  id=$(echo "$RUN_LOG" | grep -oE "start-action display=$1;id=[^]]+" | head -1 | sed 's/.*;id=//')
  o=$(echo "$RUN_LOG" | grep -oE "end-action id=$id;outcome=[a-z]+" | head -1 | sed 's/.*outcome=//')
  [ -n "$id" ] && [ "$o" = "$2" ] && ok "step '$1' $2" || bad "step '$1': ${o:-not found}, expected $2"
}
expect_no_log() { echo "$RUN_LOG" | grep -qE -- "$1" && bad "log has /$1/" || ok "log w/o /$1/"; }
expect_gh_release() {
  local j; j=$(gh release view -R $REPO "$1" --json tagName,isPrerelease,body 2>/dev/null)
  [ -z "$j" ] && { bad "no GH release $1"; return; }
  ok "GH release $1"
  [ -n "${2:-}" ] && { [ "$(echo "$j" | jq -r .isPrerelease)" = "$2" ] && ok "prerelease=$2" || bad "prerelease flag not $2"; }
  [ -n "${3:-}" ] && { echo "$j" | jq -r .body | grep -qE -- "$3" && ok "notes /$3/" || bad "notes lack /$3/"; }
  return 0
}
expect_no_gh_release() {
  local n; n=$(gh release list -R $REPO --json tagName --jq 'length')
  [ "$n" = 0 ] && ok "no GH release" || bad "GH releases: $(gh release list -R $REPO --json tagName --jq '[.[].tagName]|join(" ")')"
}
expect_output() { expect_log "OUT version=$1 git-tag=$2\$"; }
expect_summary() { :; } # summary is not in the log API, checked via the step log of Summary
# continue_on <branch>: continue local work from the remote head (after a release commit)
continue_on() { git checkout -q --detach "origin/$1"; }
tag_sha() { git rev-parse -q --verify "refs/tags/$1^{commit}" | cut -c1-7; }
first_error() { echo "$RUN_LOG" | grep -m1 '##\[error\]' | sed 's/.*##\[error\]//' | cut -c1-${1:-150}; }
# maint_setup: main at v2.1.0 (latest), maintenance base at v1.5.5 checked out (B = its commit)
maint_setup() {
  new_history none
  commit "feat: x"; tag_here v1.5.5 v1.5 v1; B=$(git rev-parse HEAD)
  commit "feat!: y"; tag_here v2.1.0 v2.1 v2 latest; push_only main
  git checkout -q --detach "$B"
}

# --- Dist account (allowed by the user: publish, then delete everything after each scenario)
DIST_PROFILE=ac-dist-admin
DIST_BUCKET=agilecustoms-dist
AWS_WITH='aws-account: ${{ vars.AWS_ACCOUNT_DIST }}
aws-region: us-east-1
aws-role: ci/publisher
aws-s3-bucket: agilecustoms-dist'
DOCKER_STEP='- run: printf "FROM scratch\nCOPY app.txt /\n" | docker build -q -t release-test -f - .'
s3_keys() { aws s3api list-object-versions --profile $DIST_PROFILE --bucket $DIST_BUCKET --prefix "${1:-release-test/}" \
  --query 'Versions[?IsLatest].Key' --output text 2>/dev/null | tr '\t' '\n' | grep -v '^None$' | sort; }
s3_purge() { # delete every version and delete marker under a prefix
  local p=${1:-release-test/} j
  while :; do
    j=$(aws s3api list-object-versions --profile $DIST_PROFILE --bucket $DIST_BUCKET --prefix "$p" --max-items 500 \
      --query '{Objects: [Versions, DeleteMarkers][][].{Key: Key, VersionId: VersionId}}' --output json 2>/dev/null)
    [ -z "$j" ] || [ "$(echo "$j" | jq '.Objects | length')" = 0 ] && break
    aws s3api delete-objects --profile $DIST_PROFILE --bucket $DIST_BUCKET --delete "$j" >/dev/null || break
  done
}
ecr_create() { aws ecr create-repository --profile $DIST_PROFILE --region us-east-1 --repository-name release-test >/dev/null 2>&1 || true; }
ecr_tags() { aws ecr describe-images --profile $DIST_PROFILE --region us-east-1 --repository-name release-test \
  --query 'imageDetails[].imageTags[]' --output text 2>/dev/null | tr '\t' '\n' | sort | xargs; }
ecr_delete() { aws ecr delete-repository --profile $DIST_PROFILE --region us-east-1 --repository-name release-test --force >/dev/null 2>&1 || true; }
ca_versions() { aws codeartifact list-package-versions --profile $DIST_PROFILE --region us-east-1 --domain agilecustoms \
  --repository maven --format maven --namespace com.agilecustoms.releasetest --package "${1:-release-test}" \
  --query 'versions[].version' --output text 2>/dev/null | xargs; }
ca_delete() { aws codeartifact delete-package --profile $DIST_PROFILE --region us-east-1 --domain agilecustoms --repository maven \
  --format maven --namespace com.agilecustoms.releasetest --package "${1:-release-test}" >/dev/null 2>&1 || true; }
dist_cleanup() { s3_purge release-test/; s3_purge custom-dir/; ecr_delete; ca_delete; }
# block_release <tag>: a published GH release + tag on a side commit not reachable from the branch
block_release() {
  local here; here=$(git rev-parse HEAD)
  git checkout -q --detach "$here"; commit "side commit"; local side; side=$(git rev-parse HEAD)
  git push -q -f origin "$side:refs/heads/side-block" 2>/dev/null
  gh release create -R $REPO "$1" --target side-block --notes "blocker" >/dev/null
  git checkout -q --detach "$here"
}

# --- npm: public package @agilecustoms/release-test, trusted publishing from workflow release.yml, environment release
# (infrastructure-core docs/npmjs.md). npm never takes a version twice and keeps every version public:
# npm_history starts a history at a version unique per run, NPM_BASE=1.<epoch seconds>.0, tag v$NPM_BASE
NPM_PKG=@agilecustoms/release-test
NPM_WITH='npm-publish: true'
npm_history() {
  NPM_BASE="1.$(date +%s).0"
  new_history "v$NPM_BASE"
  local url="git+https://github.com/agilecustoms/release-test.git"
  printf '{\n  "name": "%s",\n  "version": "%s",\n  "repository": { "type": "git", "url": "%s" },\n  "publishConfig": { "access": "public" }\n}\n' \
    "$NPM_PKG" "$NPM_BASE" "$url" > package.json
  git add -A; git commit -qm "npm package $NPM_BASE"
}
# npm_patch: the patch release after NPM_BASE
npm_patch() { echo "$NPM_BASE" | awk -F. '{print $1 "." $2 "." $3 + 1}'; }
# the registry shows a new version up to ~10 min later: what was published is read from the npm output in the run log
npm_published() { echo "$RUN_LOG" | grep -oE "\+ $NPM_PKG@[^ ]+" | sed "s/.*@//" | sort -u | xargs; }
expect_npm_published() { local p; p=$(npm_published); [ "$p" = "$1" ] && ok "npm published $1" || bad "npm published: '${p}', expected $1"; }
