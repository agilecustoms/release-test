#!/usr/bin/env bash
# run.sh <ID...>: runs scenarios in order, updates their rows in scenarios.md (status + notes)
HARNESS=$(cd "$(dirname "$0")" && pwd)
for id in "$@"; do
  (
    source "$HARNESS/lib.sh"; source "$HARNESS/alias.sh"
    f="$HARNESS/scenarios/$id.sh"
    [ -f "$f" ] || { log "no scenario $id"; exit 2; }
    unset -f setup check cleanup
    source "$f"
    log "=== $id"
    reset_remote
    setup
    check
    declare -F cleanup >/dev/null && cleanup
    status=${COVERED_STATUS:-pass}
    [ ${#FAILS[@]} -gt 0 ] && status=fail
    msg="$(IFS='; '; echo "${FAILS[*]}${FAILS[*]:+; }${NOTES[*]}")"
    [ -n "${RUN_URL:-}" ] && msg="[run]($RUN_URL) $msg"
    python3 "$HARNESS/status.py" "$SCENARIOS_MD" "$id" "$status" "$msg"
    echo "$(date '+%F %T') $id $status $msg" >> "$HARNESS/results.log"
    log "=== $id: $status"
  )
done
