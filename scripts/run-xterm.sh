#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/run-common.sh"
cd "$root"

usage="usage: run-xterm.sh [SUBJECT [STANDARD]] [-- TTEST-RUN-ARGS...]   (under xvfb-run -a, inside nix develop)
  SUBJECT defaults to xterm-102, STANDARD to dec-vt102; the -xrm resources come from subjects/SUBJECT.lisp.
  Example: xvfb-run -a scripts/run-xterm.sh xterm-220 dec-vt220 -- --max-level 2"

positionals=()
extra=()
while [ $# -gt 0 ]; do
  case "$1" in
    --) shift; extra=("$@"); break ;;
    -h|--help) echo "$usage"; exit 0 ;;
    -*) echo "$usage" >&2; exit 2 ;;
    *) positionals+=("$1"); shift ;;
  esac
done
[ ${#positionals[@]} -le 2 ] || { echo "$usage" >&2; exit 2; }

subject=${positionals[0]:-xterm-102}
standard=${positionals[1]:-$standard}
subject_file="$root/subjects/$subject.lisp"
[ -f "$subject_file" ] || { echo "run-xterm.sh: no subject file $subject_file" >&2; exit 2; }
rg -q ':program "xterm"' "$subject_file" || { echo "run-xterm.sh: $subject is not an xterm subject" >&2; exit 2; }

xrm_args=()
while IFS= read -r resource; do
  xrm_args+=(-xrm "$resource")
done < <(rg -o -r '$1' ':xrm \(([^)]*)\)' "$subject_file" | rg -o -r '$1' '"([^"]*)"')
[ ${#xrm_args[@]} -gt 0 ] || { echo "run-xterm.sh: $subject_file has no :xrm resources" >&2; exit 2; }

out=$(run_file_for "$subject")
known=$(known_file_for "$subject")
run_command=("$root/bin/ttest" run --standard "$standard" --subject "$subject" --include-draft
             --out "$out" "${extra[@]}")
if [ -f "$known" ]; then
  run_command+=(--known "$known")
fi
mkdir -p "$(dirname "$out")"
use_x11_capture

xterm "${xrm_args[@]}" \
      -geometry 80x24 \
      -e sh -c "$record_exit" "$out" "${run_command[@]}"

finish_run "$out" "$known"
