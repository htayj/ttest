#!/usr/bin/env bash
set -euo pipefail

root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
cd "$root"

subject=tmux-in-xterm
socket=ttest
out="$root/results/$subject/m0-$(date -u +%Y-%m-%dT%H%M%SZ).lisp"
known="$root/results/$subject/known.lisp"
run_command=("$root/bin/ttest" run --standard dec-vt102 --subject "$subject" --include-draft
             --out "$out")
if [ -f "$known" ]; then
  run_command+=(--known "$known")
fi
mkdir -p "$(dirname "$out")"
record_exit='"$@" 2>"$0.stderr"; echo $? >"$0.exit"'

tmux -L "$socket" kill-server 2>/dev/null || true
trap 'tmux -L "$socket" kill-server 2>/dev/null || true' EXIT

xterm -xrm '*decTerminalID: 102' \
      -xrm '*allowWindowOps: true' \
      -xrm '*allowSendEvents: false' \
      -geometry 80x24 \
      -e tmux -f "$root/subjects/tmux-in-xterm.conf" -L "$socket" \
         new-session -c "$root" "$(printf '%q ' sh -c "$record_exit" "$out" "${run_command[@]}")"

for _ in $(seq 1 50); do
  [ -f "$out.exit" ] && break
  sleep 0.1
done

status=$(cat "$out.exit" 2>/dev/null || echo 2)
rm -f "$out.exit"
[ -s "$out.stderr" ] || rm -f "$out.stderr"
if [ "$status" != 0 ] || [ ! -f "$out.card.txt" ]; then
  echo "ttest run exited $status and left no scorecard for $out" >&2
  [ -f "$out.error.txt" ] && cat "$out.error.txt" >&2
  [ -s "$out.stderr" ] && cat "$out.stderr" >&2
  [ "$status" = 0 ] && status=2
  exit "$status"
fi

echo "run file: $out"
if [ -f "$known" ]; then
  status=0
  "$root/bin/ttest" score "$out" --known "$known" || status=$?
  exit "$status"
fi
cat "$out.card.txt"
