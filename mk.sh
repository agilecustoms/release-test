#!/usr/bin/env bash
# mk.sh ID "commit;commit" version [tags...]: writes a simple scenario: main from v1.2.3, expected release
id=$1 commits=$2 ver=$3; shift 3
{ echo "setup() {"; echo "  new_history"
  IFS=';' read -ra cs <<< "$commits"; for c in "${cs[@]}"; do printf '  commit %q\n' "$c"; done
  echo "  workflow; push main; wait_run"; echo "}"
  echo "check() {"
  echo "  expect_conclusion success"
  echo "  expect_release_commit v$ver"
  [ $# -gt 0 ] && echo "  expect_tags $*"
  echo "  expect_gh_release v$ver"
  echo "}"; } > "$(dirname "$0")/scenarios/$id.sh"
