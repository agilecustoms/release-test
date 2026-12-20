# covered <text> [status]: scenario covered by another run (status pass) or not runnable (blocked/skip)
covered() { COVERED_STATUS=${2:-pass}; COVERED_NOTE=$1; setup() { :; }; check() { note "$COVERED_NOTE"; }; }
