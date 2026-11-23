#!/usr/bin/env bash
set -euo pipefail
umask 077
source_root=${TTEST_CI_SOURCE:?}
if [[ ${1-} == compare && $# == 3 ]]; then
    export TMPDIR=/work
    mkdir -p -- "$HOME" "$XDG_CACHE_HOME"
    exec python3 -I "$source_root/scripts/ci/compare.py" "$2" "$3"
fi
[[ $# == 0 && ${RUN_LABEL-} =~ ^[A-Za-z0-9][A-Za-z0-9_.-]*$ ]] || {
    echo 'Set RUN_LABEL for acquisition, or use compare FIRST SECOND' >&2
    exit 64
}
[[ $UID == 10001 && $(id -g) == 10001 ]] || { echo 'Expected UID/GID 10001:10001' >&2; exit 64; }
cd -- "$source_root"
mkdir -- "$HOME" "$XDG_CACHE_HOME" "$XDG_CONFIG_HOME" "$XDG_DATA_HOME" "$XDG_STATE_HOME" "$XDG_RUNTIME_DIR"
mkdir -p -- /work/out
work=$(mktemp -d /work/ttest-ci.XXXXXXXX)
partial=''
cleanup() {
    rm -rf -- "$work"
    if [[ -n $partial ]]; then rm -f -- "$partial"; fi
}
trap cleanup EXIT
trap 'exit 130' INT
trap 'exit 143' TERM
export TTEST_E2E_DISPLAY_MIN=300 TTEST_E2E_DISPLAY_MAX=309
started=$(date -u +%Y-%m-%dT%H:%M:%SZ)
python3 -IB -c 'import runpy, sys; sys.path.insert(0, sys.argv[1]); del sys.argv[1]; runpy.run_module("acquire", run_name="__main__")' "$source_root/scripts/ci" "$source_root" "$work/payload" \
    "$TTEST_CATALOG_REV" "$RUN_LABEL" "$started"
artifact=/work/out/ttest-ci-artifact.tar.gz
partial=$(mktemp /work/out/.ttest-ci.XXXXXXXX)
tar -C "$work/payload" -czf "$partial" -- manifest.json SHA256SUMS pairs
ln -- "$partial" "$artifact"
stat -c 'Artifact: %n (%s bytes)' "$artifact"
sha256sum -- "$artifact"
