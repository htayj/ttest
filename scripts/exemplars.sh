#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/run-common.sh"
cd "$root"

usage="usage: exemplars.sh [PARENT-DIR]   (inside nix develop; needs xvfb-run, xdotool, import)"
xvfb_server_args='-screen 0 1280x1024x24 -nolisten tcp'
terminal_simulator_timeout=${TTEST_TERMINAL_SIMULATOR_TIMEOUT:-5}

await_vt100_window_then_run='
  for _ in $(seq 1 100); do
    window=$(xdotool search --name "^VT100\$" 2>/dev/null | head -n 1)
    [ -n "$window" ] && break
    sleep 0.1
  done
  if [ -z "$window" ]; then
    echo "exemplars.sh: no VT100 window appeared, so nothing could be captured" >"$0.stderr"
    echo 2 >"$0.exit"
    exit 2
  fi
  export TTEST_CAPTURE_WINDOW="$window"
  sleep "${TTEST_VT100_BOOT_SECONDS:-1.5}"
  "$@" 2>"$0.stderr"; echo $? >"$0.exit"'

terminal_simulator_vt100() {
  if [ -n "${TTEST_TERMINAL_SIMULATOR:-}" ]; then
    echo "$TTEST_TERMINAL_SIMULATOR"
  else
    echo "$(nix build "$root#terminal-simulator" --no-link --print-out-paths)/bin/vt100"
  fi
}

run_in_terminal_simulator() {
  local work=$1 vt100=$2 out="$1/terminal-simulator-vt100.lisp" simulator_status=0
  env -u WAYLAND_DISPLAY \
      SDL_VIDEODRIVER=x11 SDL_AUDIODRIVER=dummy VT100_XONXOFF=1 \
      XDG_STATE_HOME="$work/vt100-state" \
      "$vt100" -- sh -c "$await_vt100_window_then_run" "$out" \
      "$root/bin/ttest" run --standard dec-vt100 --subject terminal-simulator-vt100 --include-draft \
      --timeout "$terminal_simulator_timeout" --out "$out" \
      2>"$out.vt100.stderr" || simulator_status=$?
  [ "$simulator_status" = 0 ] || echo "terminal-simulator exited $simulator_status (stderr: $out.vt100.stderr)" >&2
  finish_run "$out" ""
}

run_in_xterm() {
  local work=$1 out="$1/xterm-102.lisp"
  xterm -xrm '*decTerminalID: 102' \
        -xrm '*c132: true' \
        -xrm '*allowWindowOps: true' \
        -xrm '*allowSendEvents: false' \
        -geometry 80x24 \
        -e sh -c "$record_exit" "$out" \
           "$root/bin/ttest" run --standard dec-vt102 --subject xterm-102 --include-draft --out "$out"
  finish_run "$out" ""
}

if [ "${1:-}" = --inside-x ]; then
  use_x11_capture
  case "$2" in
    terminal-simulator-vt100) run_in_terminal_simulator "$3" "$4" ;;
    xterm-102) run_in_xterm "$3" ;;
    *) echo "$usage" >&2; exit 2 ;;
  esac
  exit
fi

[ $# -le 1 ] || { echo "$usage" >&2; exit 2; }
work=$(mkdir -p "${1:-${TMPDIR:-/tmp}}" && mktemp -d "${1:-${TMPDIR:-/tmp}}/ttest-exemplars.XXXXXX")
vt100=$(terminal_simulator_vt100)
echo "work directory: $work"
echo "terminal-simulator: $vt100"

xvfb-run -a -s "$xvfb_server_args" "$0" --inside-x terminal-simulator-vt100 "$work" "$vt100"
xvfb-run -a -s "$xvfb_server_args" "$0" --inside-x xterm-102 "$work"

status=0
for run in "$work/terminal-simulator-vt100.lisp" "$work/xterm-102.lisp"; do
  "$root/bin/ttest" library --import-exemplars "$run" || status=$?
done
exit "$status"
