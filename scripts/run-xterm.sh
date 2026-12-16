#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/run-common.sh"
cd "$root"
require_acquisition_lease

usage="usage: run-xterm.sh [SUBJECT [STANDARD]] [-- TTEST-RUN-ARGS...]   (inside nix develop)
  Starts a 1280x1024 Xvfb screen when DISPLAY is unset or smaller, so 132 columns fit.
  SUBJECT defaults to xterm-102, STANDARD to dec-vt102; resources and environment come from subjects/SUBJECT.lisp.
  Example: scripts/run-xterm.sh xterm-220 dec-vt220 -- --max-level 2"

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
for arg in "${extra[@]}"; do
  if [ "$arg" = --out ]; then
    echo 'run-xterm.sh: forwarded --out is not allowed; use TTEST_RUN_DIR to choose a scratch directory.' >&2
    exit 2
  fi
done

display_width=0
display_height=0
if [ -n "${DISPLAY:-}" ]; then
  require_owned_display
  read -r display_width display_height < <(xdotool getdisplaygeometry)
fi
if [ "$display_width" -lt 1280 ] || [ "$display_height" -lt 1024 ]; then
  exec xvfb-run -a -n "${TTEST_E2E_DISPLAY_MIN:?}" -s '-screen 0 1280x1024x24 -nolisten tcp' "$0" "${positionals[@]}" -- "${extra[@]}"
fi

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

subject_env=()
while IFS= read -r assignment; do
  subject_env+=("$assignment")
done < <(rg -o -r '$1' ':env \(([^)]*)\)' "$subject_file" | rg -o -r '$1' '"([^"]*)"' || true)

out=$(run_file_for "$subject")
known=$(known_file_for "$subject")
draft_args=()
[ "${TTEST_INCLUDE_DRAFT:-1}" = 0 ] || draft_args=(--include-draft)
run_command=("$root/bin/ttest" run --standard "$standard" --subject "$subject" "${draft_args[@]}"
             --out "$out" "${extra[@]}")
if [ -f "$known" ]; then
  run_command+=(--known "$known")
fi
mkdir -p "$(dirname "$out")"
use_x11_capture

env "${subject_env[@]}" xterm "${xrm_args[@]}" \
      -geometry 80x24 \
      -e sh -c "$record_exit" "$out" "${run_command[@]}"

finish_run "$out" "$known"
