#!/usr/bin/env bash
set -euo pipefail
root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
out=$1
[[ $out == /* && ! -e $out ]] || exit 64
mkdir -m 700 -p "$out"
export CL_SOURCE_REGISTRY="$root/"
for control in cpu ter-u16b ter-u14n gpu; do
    until awk '/^full / {split($2,n,"="); exit !(n[2]<=5)}' /proc/pressure/memory &&
          awk '/^MemAvailable:/ {exit !($2>=4194304)}' /proc/meminfo; do sleep 1; done
    bash "$root/scripts/e2e-display.sh" "$out/display-$control" 290 299 "$TTEST_E2E_FONTCONFIG" -- \
        sbcl --script "$root/tests/bitmap-cpu-live.lisp" "$control" "$out/"
done
