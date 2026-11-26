#!/usr/bin/env bash
set -euo pipefail

[[ $# == 2 && $1 == /* && $2 == /nix/store/* ]] || {
    echo 'Usage: contour-page-controls.sh FRESH-ABSOLUTE-WORK LOCKED-CONTOUR-PACKAGE' >&2
    exit 64
}
work=$1 package=$2
root=$(cd "$(dirname "$0")/.." && pwd)
python3 -I "$root/scripts/e2e-dispatch.py" --check
[[ -x $package/bin/.contour-wrapped && -x $package/bin/contour ]]
mkdir -m 700 -- "$work"
bash "$root/scripts/e2e-display.sh" "$work" 310 319 "$TTEST_E2E_FONTCONFIG" -- \
    env QT_QPA_PLATFORM=xcb XDG_DATA_HOME="$work/data" XDG_STATE_HOME="$work/state" \
    timeout 90 "$package/bin/contour" terminal early-exit-threshold 0 \
    execute "$(command -v python3)" -I "$root/tests/contour-page-controls.py" \
    "$work/receipt.json" "$package/bin/.contour-wrapped" "$root/scripts/e2e-dispatch.py"
jq -e '.observations.matches != null' "$work/receipt.json"
