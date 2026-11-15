#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/run-common.sh"
cd "$root"

subject=xterm-102
out=$(run_file_for "$subject")
known=$(known_file_for "$subject")
run_command=("$root/bin/ttest" run --standard "$standard" --subject "$subject" --include-draft
             --out "$out")
if [ -f "$known" ]; then
  run_command+=(--known "$known")
fi
mkdir -p "$(dirname "$out")"
use_x11_capture

xterm -xrm '*decTerminalID: 102' \
      -xrm '*allowWindowOps: true' \
      -xrm '*allowSendEvents: false' \
      -geometry 80x24 \
      -e sh -c "$record_exit" "$out" "${run_command[@]}"

finish_run "$out" "$known"
