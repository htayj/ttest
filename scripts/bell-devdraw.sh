#!/usr/bin/env bash
set -euo pipefail
parent=$PPID
[[ -n ${PLAN9:-} && -n ${TTEST_BELL_WITNESS:-} && $TTEST_BELL_WITNESS == /* ]] || exit 70
[[ $(readlink -- "/proc/$parent/exe") == "$PLAN9/bin/9term" ]] || exit 70
endpoint=/tmp/9term-text.$parent
[[ ! -e $endpoint && ! -L $endpoint ]] || exit 70
stat=$(< "/proc/$parent/stat")
read -r -a fields <<< "${stat##*) }"
launcher=${fields[1]}
stat=$(< "/proc/$launcher/stat")
read -r -a above <<< "${stat##*) }"
[[ ! -e $TTEST_BELL_WITNESS ]] || exit 70
printf '%s %s %s %s\n' "$parent" "${fields[19]}" "$launcher" "${above[19]}" > "$TTEST_BELL_WITNESS.pending"
mv -T -- "$TTEST_BELL_WITNESS.pending" "$TTEST_BELL_WITNESS"
exec -a "${1:-devdraw}" "$PLAN9/bin/devdraw" "$@"
