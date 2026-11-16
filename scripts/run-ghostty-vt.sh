#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/run-common.sh"
cd "$root"

standard=${1:-$standard}
subject=ghostty-vt
out=$(run_file_for "$subject")
known=$(known_file_for "$subject")
draft_args=()
[ "${TTEST_INCLUDE_DRAFT:-1}" = 0 ] || draft_args=(--include-draft)
run_command=("$root/bin/ttest" run --backend ghostty-vt --standard "$standard" --subject "$subject"
             "${draft_args[@]}" --out "$out")
if [ -f "$known" ]; then
  run_command+=(--known "$known")
fi
mkdir -p "$(dirname "$out")"

sh -c "$record_exit" "$out" "${run_command[@]}" >/dev/null

finish_run "$out" "$known"
