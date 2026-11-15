#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/run-common.sh"
cd "$root"

subject=tmux-in-xterm
socket=ttest
out=$(run_file_for "$subject")
known=$(known_file_for "$subject")
run_command=("$root/bin/ttest" run --standard "$standard" --subject "$subject" --include-draft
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

xterm -xrm '*decTerminalID: 102' \
      -xrm '*allowWindowOps: true' \
      -xrm '*allowSendEvents: false' \
      -geometry 80x24 \
      -e sh -c "$start_tmux" sh "$root/subjects/tmux-in-xterm.conf" "$socket" "$root" "$pane_command"

finish_run "$out" "$known"
