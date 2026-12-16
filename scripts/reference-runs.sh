#!/usr/bin/env bash
set -euo pipefail
shopt -s inherit_errexit
source "$(dirname "${BASH_SOURCE[0]}")/run-common.sh"
cd "$root"
require_acquisition_lease

usage="usage: reference-runs.sh [--no-import] STANDARD...   (inside nix develop; needs xvfb-run, xdotool, import)
  Runs every reference subject that 'ttest index --reference STANDARD' names, with its --max-level,
  keeps the run files in scratch storage (TTEST_RUN_DIR, or ttest-runs under your state directory),
  imports exemplars directly from those files, and prints behaviour → outcome per subject."
xvfb_server_args='-screen 0 1280x1024x24 -nolisten tcp'
terminal_simulator_timeout=${TTEST_TERMINAL_SIMULATOR_TIMEOUT:-5}

await_vt100_window_then_run='
  for _ in $(seq 1 100); do
    window=$(xdotool search --name "^VT100\$" 2>/dev/null | head -n 1)
    [ -n "$window" ] && break
    sleep 0.1
  done
  if [ -z "$window" ]; then
    echo "reference-runs.sh: no VT100 window appeared, so nothing could be captured" >"$0.stderr"
    echo 2 >"$0.exit"
    exit 2
  fi
  export TTEST_CAPTURE_WINDOW="$window"
  sleep "${TTEST_VT100_BOOT_SECONDS:-1.5}"
  "$@" 2>"$0.stderr"; echo $? >"$0.exit"'

inside_terminal_simulator() {
  local standard=$1 out=$2 vt100=$3 work simulator_status=0
  shift 3
  require_owned_display
  work=$(mktemp -d "${TMPDIR:-/tmp}/ttest-vt100-state.XXXXXX")
  use_x11_capture
  env -u WAYLAND_DISPLAY \
      SDL_VIDEODRIVER=x11 SDL_AUDIODRIVER=dummy VT100_XONXOFF=1 \
      XDG_STATE_HOME="$work" \
      "$vt100" -- sh -c "$await_vt100_window_then_run" "$out" \
      "$root/bin/ttest" run --standard "$standard" --subject terminal-simulator-vt100 --include-draft \
      --timeout "$terminal_simulator_timeout" --out "$out" "$@" \
      2>"$out.vt100.stderr" || simulator_status=$?
  [ "$simulator_status" = 0 ] || echo "terminal-simulator exited $simulator_status (stderr: $out.vt100.stderr)" >&2
  [ -s "$out.vt100.stderr" ] || rm -f "$out.vt100.stderr"
  rm -rf "$work"
  finish_run "$out" ""
}

if [ "${1:-}" = --inside-terminal-simulator ]; then
  shift
  inside_terminal_simulator "$@"
  exit
fi

reference_lines() {
  "$root/bin/ttest" index --reference "$1"
}

reference_subject() {
  local word
  for word in $(tr -c 'a-z0-9-' ' ' <<<"$1"); do
    if [ -f "$root/subjects/$word.lisp" ]; then
      echo "$word"
      return
    fi
  done
}

reference_max_level() {
  rg -o -r '$1' 'max-level[ =:]*([0-9]+)' <<<"$1" || true
}

run_reference() {
  local standard=$1 subject=$2 max_level=$3 out level_args=() status=0
  [ -n "$max_level" ] && level_args=(--max-level "$max_level")
  case "$subject" in
    xterm-*)
      xvfb-run -a -n "${TTEST_E2E_DISPLAY_MIN:?}" -s "$xvfb_server_args" "$root/scripts/run-xterm.sh" "$subject" "$standard" \
        -- "${level_args[@]}" >"$log" 2>&1 || status=$?
      out=$(rg -o -r '$1' '^run file: (.*)$' "$log" || true)
      ;;
    terminal-simulator-vt100)
      out=$(run_file_for "$subject")
      mkdir -p "$(dirname "$out")"
      xvfb-run -a -n "${TTEST_E2E_DISPLAY_MIN:?}" -s "$xvfb_server_args" "$0" --inside-terminal-simulator "$standard" "$out" "$vt100" \
        "${level_args[@]}" >"$log" 2>&1 || status=$?
      ;;
    ghostty-vt)
      out=$(run_file_for "$subject")
      mkdir -p "$(dirname "$out")"
      "$root/bin/ttest" run --backend ghostty-vt --standard "$standard" --subject "$subject" \
        --include-draft --out "$out" "${level_args[@]}" >"$log" 2>&1 || status=$?
      ;;
    *)
      echo "skip: $subject has no harness here (needs its own route, e.g. the dispatcher firmware-serial route for MAME)" >&2
      return 0
      ;;
  esac
  if [ -z "$out" ] || [ ! -f "$out" ]; then
    echo "FAILED: $subject on $standard left no run file (exit $status); log follows" >&2
    cat "$log" >&2
    failures=$((failures + 1))
    return 0
  fi
  [ "$status" = 0 ] || echo "note: $subject on $standard exited $status (a ratchet mismatch exits 1); run file kept" >&2
  echo "run file: $out"
  runs+=("$standard|$subject|$out")
}

outcome_table() {
  local standard=$1 entry run_standard subject out
  local columns=() files=()
  for entry in "${runs[@]}"; do
    IFS='|' read -r run_standard subject out <<<"$entry"
    [ "$run_standard" = "$standard" ] || continue
    columns+=("$subject")
    files+=("$("$root/bin/ttest" score "$out" | awk '/^behaviours$/ { on = 1; next } on && NF == 0 { exit } on { print $2, $1 }' \
               >"$out.outcomes"; echo "$out.outcomes")")
  done
  [ ${#columns[@]} -gt 0 ] || return 0
  echo
  echo "== $standard: behaviour → outcome per reference subject"
  awk -v header="${columns[*]}" '
    FNR == 1 { file++ }
    { outcome[$1, file] = $2; if (!($1 in seen)) { seen[$1] = 1; order[++n] = $1 } }
    END {
      printf "%-60s %s\n", "behaviour", header
      for (i = 1; i <= n; i++) {
        line = sprintf("%-60s", order[i])
        for (f = 1; f <= file; f++) line = line " " (((order[i], f) in outcome) ? outcome[order[i], f] : "-")
        print line
      }
    }' "${files[@]}"
  rm -f "${files[@]}"
}

import=1
standards=()
for arg in "$@"; do
  case "$arg" in
    --no-import) import=0 ;;
    -h|--help) echo "$usage"; exit 0 ;;
    -*) echo "$usage" >&2; exit 2 ;;
    *) standards+=("$arg") ;;
  esac
done
[ ${#standards[@]} -gt 0 ] || { echo "$usage" >&2; exit 2; }
scratch_run_directory >/dev/null

log=$(mktemp)
trap 'rm -f "$log"' EXIT
runs=()
failures=0
import_failures=0
vt100=

for standard in "${standards[@]}"; do
  lines=$(reference_lines "$standard") || { echo "ttest index --reference $standard failed" >&2; exit 2; }
  [ -n "$lines" ] || { echo "skip: $standard names no reference subject" >&2; continue; }
  while IFS= read -r line; do
    subject=$(reference_subject "$line")
    [ -n "$subject" ] || continue
    max_level=$(reference_max_level "$line")
    if [ "$subject" = terminal-simulator-vt100 ] && [ -z "$vt100" ]; then
      vt100=$("$root/scripts/run-vt100" --print-path)
    fi
    echo "== $standard on $subject${max_level:+ (--max-level $max_level)}" >&2
    run_reference "$standard" "$subject" "$max_level"
  done <<<"$lines"
done

if [ "$import" = 1 ]; then
  for entry in "${runs[@]}"; do
    IFS='|' read -r _ _ out <<<"$entry"
    if ! "$root/bin/ttest" library --import-exemplars "$out" --site "${TTEST_SITE_DIRECTORY:-$root/_site}"; then
      echo "FAILED: exemplar import for $out" >&2
      import_failures=$((import_failures + 1))
    fi
  done
fi

for standard in "${standards[@]}"; do
  outcome_table "$standard"
done

echo "summary: ${#runs[@]} reference runs, $failures run failures, $import_failures exemplar import failures"
[ "$failures" = 0 ] && [ "$import_failures" = 0 ]
