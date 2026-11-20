#!/usr/bin/env bash
set -euo pipefail
[[ $# == 2 && $2 == /* && ! -e $2 ]] || exit 64
: "${XDG_CACHE_HOME:?task-specific cache required}" "${TTEST_E2E_DISPLAY_MIN:?}" "${TTEST_E2E_DISPLAY_MAX:?}"
root=$(cd -- "$(dirname -- "$0")/.." && pwd -P)
core=$(realpath -e -- "$1")
out=$2
mkdir -p "$out/stale"
cd "$root"
cp -r --parents bin/ttest scripts/build-core.lisp src ttest.asd flake.lock flake.nix "$out/stale/"
TTEST_CORE="$core" "$out/stale/bin/ttest" help > /dev/null
printf '\n' >> "$out/stale/src/cli.lisp"
if TTEST_CORE="$core" "$out/stale/bin/ttest" help > "$out/stale.log" 2>&1; then exit 1; fi
rg -q 'source hash mismatch' "$out/stale.log"
if [[ -n ${TTEST_LIBGHOSTTY_VT:-} ]]; then
    TTEST_CORE="$core" bin/ttest run --backend ghostty-vt --subject ghostty-vt --standard dec-vt102 \
        --out "$out/backend.lisp" > "$out/backend.log"
fi
for mode in script core; do
    mkdir "$out/$mode"
    export TTEST_CORE=
    if [[ $mode == core ]]; then TTEST_CORE=$core; fi
    bin/ttest e2e --terminal xterm --subject xterm-420 --standard wcwidth-spec --include-draft --max-level 4 \
        --case 'wcwidth-spec/width/narrow#u000020' --out "$out/$mode/run.lisp"
done
sbcl --script tests/e2e-core-pins.lisp "$out/" "$(dirname "$(dirname "$core")")"
