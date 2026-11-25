#!/usr/bin/env bash
set -euo pipefail
if [[ ${1:-} == --check-no-xres ]]; then
    xwininfo -root >/dev/null
    for mode in connected disconnected; do
        prefix=()
        [[ $mode != disconnected ]] || prefix=(env -u DISPLAY)
        status=0
        "${prefix[@]}" ttest-e2e-xres 4194305 > "$TMPDIR/xres-output" || status=$?
        [[ $status == 69 && ! -s $TMPDIR/xres-output ]]
        printf 'ttest-e2e-xres refused with 69 (%s)\n' "$mode"
    done
    exit 0
fi
root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
out=$1
[[ $out == /* && ! -e $out ]] || exit 64
mkdir -m 700 -p "$out"
export CL_SOURCE_REGISTRY="$root/"
run_display() {
    until awk '/^full / {split($2,n,"="); exit !(n[2]<=5)}' /proc/pressure/memory &&
          awk '/^MemAvailable:/ {exit !($2>=4194304)}' /proc/meminfo; do sleep 1; done
    python3 -I "$root/scripts/e2e-dispatch.py" --runners 1 -- bash "$root/scripts/e2e-display.sh" "$out/$1" 310 319 "$TTEST_E2E_FONTCONFIG" "${@:2}"
}
run_display display -- sbcl --script "$root/tests/common-term-adapter-live.lisp" "$out/"
run_display no-xres --without-x-resource -- bash "$root/tests/common-term-adapter-live.sh" --check-no-xres
