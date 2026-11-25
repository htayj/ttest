#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/run-common.sh"
cd "$root"
require_acquisition_lease
require_owned_display

standard=${1:-$standard}
subject=tmux-in-xterm
socket=ttest
out=$(run_file_for "$subject")
known=$(known_file_for "$subject")
draft_args=()
[ "${TTEST_INCLUDE_DRAFT:-1}" = 0 ] || draft_args=(--include-draft)
run_command=("$root/bin/ttest" run --standard "$standard" --subject "$subject" "${draft_args[@]}"
             --out "$out")
if [ -f "$known" ]; then
  run_command+=(--known "$known")
fi
mkdir -p "$(dirname "$out")"
use_x11_capture

tmux -L "$socket" kill-server 2>/dev/null || true
trap 'tmux -L "$socket" kill-server 2>/dev/null || true' EXIT

pane_command=$(printf '%q ' sh -c "$record_exit" "$out" "${run_command[@]}")
start_tmux='exec tmux -f "$1" -L "$2" new-session -c "$3" \
  -e "WINDOWID=$WINDOWID" \
  -e "TTEST_CAPTURE_CMD=$TTEST_CAPTURE_CMD" \
  -e "TTEST_CAPTURE_SETTLE_MS=${TTEST_CAPTURE_SETTLE_MS:-}" \
  "$4"'

host_file="$root/subjects/xterm-102.lisp"
xrm_args=()
while IFS= read -r resource; do
  xrm_args+=(-xrm "$resource")
done < <(rg -o -r '$1' ':xrm \(([^)]*)\)' "$host_file" | rg -o -r '$1' '"([^"]*)"')

xterm "${xrm_args[@]}" \
      -geometry 80x24 \
      -e sh -c "$start_tmux" sh "$root/subjects/tmux-in-xterm.conf" "$socket" "$root" "$pane_command"

finish_run "$out" "$known"
