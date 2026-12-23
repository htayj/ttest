#!/usr/bin/env bash
set -euo pipefail
root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
python3 -IB "$root/tests/private-values-guard.py"
python3 -IB "$root/tests/cadr-offline.py"
python3 -IB "$root/tests/cadr-mc5.py"
python3 -IB "$root/tests/cadr-vault-canary.py" unit
python3 -IB "$root/tests/cadr-canary-generation.py" unit
python3 -IB "$root/tests/cadr-gate.py"
python3 -IB "$root/tests/e2e-legacy.py"
python3 -IB "$root/tests/e2e-dispatch-io-gate.py"
python3 -IB "$root/tests/matrix-acquire.py"
python3 -IB "$root/tests/foot-text.py"
python3 -IB "$root/tests/evidence.py"
python3 -IB "$root/tests/serve-pilot.py"
python3 -IB "$root/tests/serve-client-launcher.py"
(cd "$root" && sbcl --script tests/serve-pilot.lisp)
python3 -IB "$root/tests/test-fake-mame-ttest.py" -v
python3 -IB "$root/tests/mame-route-launcher.py"
python3 -IB "$root/tests/firmware-canary-scan.py" --self-test
work=$(mktemp -d "${1:?usage: script-harnesses.sh SCRATCH-DIRECTORY}/harnesses.XXXXXX")
trap 'rm -rf "$work"' EXIT
export XDG_STATE_HOME="$work/state"
unset TTEST_RUN_DIR
mkdir -p "$work/scripts" "$work/subjects" "$work/bin" "$work/mocks"
if [[ $(uname -s) == Linux ]]; then
    python3 -IB "$root/tests/shortcut-child.py"
    mkdir "$work/vt100-text"
    cc -Wall -Wextra -Werror -O2 "$root/tests/vt100-text.c" -o "$work/vt100-text/check"
    (cd "$work/vt100-text" && ./check)
    python3 -IB "$root/tests/netns-contract.py" self-test
    python3 -IB "$root/tests/genera-vault-canary.py" self-test
    python3 -IB "$root/tests/genera-tap-canary.py" pure
    python3 -IB "$root/tests/genera-i3.py" pure
    python3 -IB "$root/tests/genera-i4.py" pure
    python3 -IB "$root/tests/genera-live.py" attribution
    timeout 60 python3 -IB "$root/tests/e2e-supervisor-reaping.py" process "$work/supervisor-reaping"
fi
cp "$root"/scripts/{run-common,run-xterm,run-tmux,run-ghostty-vt,reference-runs,exemplars,run-mame}.sh "$work/scripts/"
printf 'import sys\nsys.exit(sys.argv[1:] != ["--check"])\n' >"$work/scripts/e2e-dispatch.py"
cp "$root"/subjects/xterm-{102,220-8bit,525}.lisp "$work/subjects/"
cp "$root"/subjects/tmux-in-xterm.conf "$work/subjects/"
cat >"$work/mocks/xvfb-run" <<'SH'
#!/usr/bin/env bash
set -euo pipefail
printf '%s\n' "$@" >>"$HARNESS_LOG"
[ "$1" = -a ] && [ "$2" = -n ] && [ "$4" = -s ] || exit 64
export DISPLAY=":$3"
shift 5
exec "$@"
SH
cat >"$work/mocks/xdotool" <<'SH'
#!/usr/bin/env bash
if [ "${DISPLAY:-}" = :311 ]; then
  echo '640 480'
else
  echo '1280 1024'
fi
SH
cat >"$work/mocks/xterm" <<'SH'
#!/usr/bin/env bash
set -euo pipefail
printf 'LANG=%s\n' "${LANG-}" >>"$HARNESS_LOG"
printf '%s\n' "$@" >>"$HARNESS_LOG"
while [ "$1" != -e ]; do shift; done
shift
export WINDOWID=1
exec "$@"
SH
cat >"$work/mocks/tmux" <<'SH'
#!/usr/bin/env bash
set -euo pipefail
[[ "$*" != *kill-server* ]] || exit 0
exec bash -c "${!#}"
SH
cat >"$work/bin/ttest" <<'SH'
#!/usr/bin/env bash
set -euo pipefail
printf '%s\n' "$@" >>"$TTEST_LOG"
case "$1" in
  index) echo 'xterm-525 stand-in --max-level 5' ;;
  run)
    out=
    while [ $# -gt 0 ]; do
      if [ "$1" = --out ]; then
        out=$2
        shift
      fi
      shift
    done
    [ -n "$out" ] || exit 64
    printf '(run)\n' >"$out"
    printf 'scorecard\n' >"$out.card.txt"
    ;;
  library) exit "${TTEST_MOCK_LIBRARY_STATUS:-0}" ;;
  score) printf 'behaviours\npass example/behaviour\n\n' ;;
esac
SH
chmod +x "$work"/mocks/* "$work/bin/ttest"
if [ ! -x /usr/bin/env ]; then
  for script in "$work"/mocks/* "$work"/bin/ttest "$work"/scripts/*.sh; do
    sed -i "1s|^#!/usr/bin/env bash|#!$(command -v bash)|" "$script"
  done
fi
export PATH="$work/mocks:$PATH" HARNESS_LOG="$work/invocations" TTEST_LOG="$work/ttest-invocations"
export TTEST_E2E_DISPLAY_MIN=310
unset DISPLAY
mv "$work/scripts/e2e-dispatch.py" "$work/scripts/e2e-dispatch.stub"
cp "$root/scripts/e2e-dispatch.py" "$work/scripts/"
for launcher in run-xterm run-tmux reference-runs exemplars; do
  status=0
  env -u TTEST_DISPATCH_PID "$work/scripts/$launcher.sh" dec-vt520 >"$work/unleased.log" 2>&1 || status=$?
  [ "$status" != 0 ] && rg -q '^dispatch: ' "$work/unleased.log" || { cat "$work/unleased.log" >&2; exit 1; }
done
mame_sets=$(mktemp -d "$work/mame-sets.XXXXXX")
for stage in "" --inside; do
  for lease in unset set; do
    status=0
    if [ "$lease" = set ]; then
      TTEST_DISPATCH_PID=$$ TTEST_MAME_ROMPATH="$mame_sets" "$work/scripts/run-mame.sh" $stage vt52 >"$work/mame.log" 2>&1 || status=$?
    else
      env -u TTEST_DISPATCH_PID TTEST_MAME_ROMPATH="$mame_sets" "$work/scripts/run-mame.sh" $stage vt52 >"$work/mame.log" 2>&1 || status=$?
    fi
    [ "$status" = 3 ] && rg -q '^run-mame.sh: refused' "$work/mame.log" || { cat "$work/mame.log" >&2; exit 1; }
  done
done
[ ! -e "$HARNESS_LOG" ] || exit 1
[ ! -e "$TTEST_LOG" ] || exit 1
mv "$work/scripts/e2e-dispatch.stub" "$work/scripts/e2e-dispatch.py"
for launcher in run-xterm run-tmux; do
  status=0
  DISPLAY=:0 "$work/scripts/$launcher.sh" >"$work/foreign.log" 2>&1 || status=$?
  [ "$status" = 70 ] && rg -q 'owned display' "$work/foreign.log" || { cat "$work/foreign.log" >&2; exit 1; }
done
[ ! -e "$HARNESS_LOG" ] || exit 1
[ ! -e "$TTEST_LOG" ] || exit 1
mkdir -p "$work/results/xterm-102"
status=0
"$work/scripts/run-xterm.sh" xterm-102 dec-vt102 -- --out results/xterm-102/run-local.lisp >"$work/forwarded-out.log" 2>&1 || status=$?
[ "$status" = 2 ]
rg -q -- 'forwarded --out is not allowed' "$work/forwarded-out.log"
[ ! -e "$HARNESS_LOG" ]
[ ! -e "$TTEST_LOG" ]
rmdir "$work/results/xterm-102" "$work/results"
assert_run_outputs() {
  local subject=$1 count=$2 out
  local -a outputs
  mapfile -t outputs < <(awk '$0 == "--out" { getline; print }' "$TTEST_LOG")
  [ "${#outputs[@]}" -eq "$count" ]
  for out in "${outputs[@]}"; do
    [[ $out = "$XDG_STATE_HOME/ttest-runs/$subject/"run-*.lisp ]]
    [ "$(cat "$out")" = '(run)' ]
    [ "$(stat -c %a "$(dirname "$out")")" = 700 ]
  done
  [ ! -e "$work/results" ]
}

assert_reference_run() {
  local out
  assert_run_outputs xterm-525 1
  out=$(awk '$0 == "--out" { getline; print }' "$TTEST_LOG")
  [ "$(awk '$0 == "--import-exemplars" { getline; print }' "$TTEST_LOG")" = "$out" ]
  [ "$(awk '$0 == "score" { getline; print }' "$TTEST_LOG")" = "$out" ]
}

"$work/scripts/run-xterm.sh" xterm-220-8bit dec-vt220 -- --max-level 2 >"$work/run.log"
rg -q -- '-screen 0 1280x1024x24' "$HARNESS_LOG"
rg -qx -- '-n' "$HARNESS_LOG"
rg -qx 310 "$HARNESS_LOG"
rg -q '^LANG=C$' "$HARNESS_LOG"
rg -q '^\*utf8: 0$' "$HARNESS_LOG"
rg -q '^\*c132: true$' "$HARNESS_LOG"
DISPLAY=:311 "$work/scripts/run-xterm.sh" xterm-220-8bit dec-vt220 >"$work/small-display.log"
[ "$(rg -c -- '-screen 0 1280x1024x24' "$HARNESS_LOG")" = 2 ]
assert_run_outputs xterm-220-8bit 2
: >"$TTEST_LOG"
TTEST_MOCK_LIBRARY_STATUS=0 "$work/scripts/reference-runs.sh" dec-vt520 >"$work/reference-ok.log" 2>&1
rg -qx 'summary: 1 reference runs, 0 run failures, 0 exemplar import failures' "$work/reference-ok.log"
assert_reference_run
: >"$TTEST_LOG"
status=0
TTEST_MOCK_LIBRARY_STATUS=17 "$work/scripts/reference-runs.sh" dec-vt520 >"$work/reference.log" 2>&1 || status=$?
[ "$status" = 1 ]
rg -q 'summary: 1 reference runs, 0 run failures, 1 exemplar import failures' "$work/reference.log" || { cat "$work/reference.log" >&2; exit 1; }
assert_reference_run
: >"$TTEST_LOG"
"$work/scripts/reference-runs.sh" --no-import dec-vt520 >"$work/no-import.log" 2>&1
rg -q 'summary: 1 reference runs, 0 run failures, 0 exemplar import failures' "$work/no-import.log"
assert_run_outputs xterm-525 1
rg -q -- '^--include-draft$' "$TTEST_LOG"
: >"$TTEST_LOG"
TTEST_INCLUDE_DRAFT=0 "$work/scripts/run-xterm.sh" xterm-525 dec-vt520 >"$work/verified.log"
assert_run_outputs xterm-525 1
! rg -q -- '^--include-draft$' "$TTEST_LOG"
: >"$TTEST_LOG"
: >"$HARNESS_LOG"
DISPLAY=:310 TTEST_INCLUDE_DRAFT=0 "$work/scripts/run-tmux.sh" ecma-48 >"$work/tmux.log"
assert_run_outputs tmux-in-xterm 1
rg -q '^ecma-48$' "$TTEST_LOG"
! rg -q -- '^--include-draft$' "$TTEST_LOG"
rg -q '^\*c132: true$' "$HARNESS_LOG"
rg -q '^\*utf8: 2$' "$HARNESS_LOG"
: >"$TTEST_LOG"
TTEST_INCLUDE_DRAFT=0 "$work/scripts/run-ghostty-vt.sh" ecma-48 >"$work/ghostty.log"
rg -q '^ecma-48$' "$TTEST_LOG"
! rg -q -- '^--include-draft$' "$TTEST_LOG"
assert_run_outputs ghostty-vt 1
: >"$TTEST_LOG"
TTEST_RUN_DIR="$work/elsewhere" "$work/scripts/run-ghostty-vt.sh" ecma-48 >"$work/override.log"
override=$(awk '$0 == "--out" { getline; print }' "$TTEST_LOG")
[[ $override = "$work/elsewhere/ghostty-vt/"run-*.lisp ]]
[ "$(cat "$override")" = '(run)' ]
[ ! -e "$work/results" ]
mkdir "$work/results"
ln -s "$work/results" "$work/results-alias"
mkdir "$work/unrelated"
ln -s "$work/elsewhere" "$work/unrelated/results"
for override in "$work/results" "$work/results-alias/child" "$work/unrelated/results" relative; do
  for launcher in run-ghostty-vt reference-runs; do
    : >"$TTEST_LOG"
    status=0
    TTEST_RUN_DIR="$override" "$work/scripts/$launcher.sh" dec-vt520 >"$work/refused-output.log" 2>&1 || status=$?
    [ "$status" = 2 ]
    rg -q 'A loose run under bundled results cannot be scored or imported' "$work/refused-output.log"
    [ ! -s "$TTEST_LOG" ]
  done
done
rmdir "$work/results"
[ ! -e "$work/relative" ]
echo 'subject harness checks passed: Xvfb geometry, subject resources, scratch runs, exemplar imports, standard selection, draft filtering'
python3 -I - "$root" "$work" <<'PY'
import hashlib
import json
import pathlib
import runpy
import sys

module = runpy.run_path(str(pathlib.Path(sys.argv[1]) / 'scripts/evidence-inventory.py'))
inventory = module['inventory']
root = pathlib.Path(sys.argv[2]) / 'inventory'
(root / 'results').mkdir(parents=True)
(root / 'library').mkdir()
(root / 'site').mkdir()
(root / 'results/a.png').write_bytes(b'old')
(root / 'library/a.png').write_bytes(b'old')
(root / 'library/b.png').write_bytes(b'new image')
(root / 'site/index.html').write_text('site', encoding='utf-8')
oid = hashlib.sha1(b'blob 3\0old').hexdigest()
def fake_git(root, *args, data=None):
    if args[0] == 'rev-parse':
        return b'sha1\n'
    if args[0] == 'ls-tree':
        return ('100644 blob ' + oid + '\tresults/a.png\0').encode()
    if args[0] == 'count-objects':
        return b'size-pack: 2\n'
    raise AssertionError(args)
inventory.__globals__['git'] = fake_git
result = inventory(root, root / 'site')
assert result == inventory(root, root / 'site')
assert result['file_count'] == 3
assert result['logical_bytes'] == 15
assert result['unique_content_bytes'] == 12
assert result['new_unique_bytes'] == 9
assert result['git_size_pack_bytes'] == 2048
assert result['projected_pack_growth_bytes'] > 9
assert result['site_bytes'] == 4 and result['site_budget_ok']
assert inventory(root)['site_budget_ok'] is None
baseline = root / 'baseline.json'
baseline.write_text(json.dumps({'schema': 1, 'revision': 'a' * 40,
                                'sha256': [hashlib.sha256(b'old').hexdigest()]}))
def no_git(*args, **kwargs):
    raise AssertionError('Git used with pinned baseline')
inventory.__globals__['git'] = no_git
pinned = inventory(root, root / 'site', baseline)
assert pinned['new_unique_bytes'] == result['new_unique_bytes']
assert pinned['unique_content_bytes'] == result['unique_content_bytes']
assert pinned['projected_pack_growth_bytes'] == result['projected_pack_growth_bytes']
assert pinned['git_size_pack_bytes'] is None and pinned['projected_pack_bytes'] is None
assert pinned['baseline'] == 'a' * 40
baseline.write_text('{"schema": 0}')
try:
    inventory(root, root / 'site', baseline)
except ValueError:
    pass
else:
    raise AssertionError('invalid baseline accepted')
inventory.__globals__['git'] = fake_git
(root / 'library/large.gif').write_bytes(b'x' * (512 * 1024 + 1))
assert inventory(root)['oversized_files'] == ['library/large.gif']
problems = module['storage_problems']
assert not list(problems(pinned))
assert list(problems(inventory(root))) == [
    'site measurement is required', 'library/large.gif exceeds the 524288 byte file limit']
over = dict(pinned, new_media_budget_ok=False, new_unique_bytes=104857601,
            site_budget_ok=False, site_bytes=module['SITE_BYTE_LIMIT'] + 1)
messages = list(problems(over))
assert len(messages) == 2 and '104857601 new media bytes' in messages[0]
assert pinned['baseline'] in messages[0] and '104857600 byte limit' in messages[0]
assert 'site bytes exceed' in messages[1] and 'measurement is required' not in messages[1]
(root / 'results/link.png').symlink_to(root / 'library/b.png')
try:
    inventory(root)
except ValueError:
    pass
else:
    raise AssertionError('symlink accepted')
print('evidence inventory checks passed: 22')
PY

python3 -IB "$root/tests/ci-compare.py" "$work"
python3 -IB "$root/tests/ci-acquire.py"

mkdir -p "$work/sim/bin" "$work/sim-flat/bin"
cat >"$work/mocks/nix" <<'SH'
#!/usr/bin/env bash
set -eu
case "$2" in
  *'#terminal-simulator') printf '%s\n' "$VT100_TEST_ROOT/sim" ;;
  *'#terminal-simulator-flat') printf '%s\n' "$VT100_TEST_ROOT/sim-flat" ;;
  *) exit 2 ;;
esac
SH
cat >"$work/sim-flat/bin/vt100" <<'SH'
#!/usr/bin/env bash
printf '%s\n' "$0" "$@"
SH
chmod +x "$work/mocks/nix" "$work/sim-flat/bin/vt100"
if [ ! -x /usr/bin/env ]; then
  for script in "$work/mocks/nix" "$work/sim-flat/bin/vt100"; do
    sed -i "1s|^#!/usr/bin/env bash|#!$(command -v bash)|" "$script"
  done
fi
export VT100_TEST_ROOT="$work"
unset TTEST_TERMINAL_SIMULATOR
[ "$(bash "$root/scripts/run-vt100" --print-path)" = "$work/sim/bin/vt100" ]
[ "$(bash "$root/scripts/run-vt100" --render-profile m3-static --print-path)" = "$work/sim/bin/vt100" ]
export TTEST_TERMINAL_SIMULATOR="$work/custom-crt"
[ "$(bash "$root/scripts/run-vt100" --print-path)" = "$work/custom-crt" ]
[ "$(bash "$root/scripts/run-vt100" --render-profile m4-glyph -- probe 'one argument')" = \
  "$(printf '%s\n' "$work/sim-flat/bin/vt100" -- probe 'one argument')" ]
mkdir "$work/legacy-mocks"
cat >"$work/legacy-mocks/python3" <<'SH'
#!/usr/bin/env bash
if [[ $# -eq 7 && $1 = -IB && $2 = "$LEGACY_EVIDENCE_SCRIPT" && $3 = --results &&
      $(realpath -- "$4") = "$LEGACY_RESULTS_ROOT" &&
      $5 = check && $6 = --materialized && $7 = --reader ]]; then
  exec "$LEGACY_REAL_PYTHON" "$@"
fi
[[ ${1-} = -I && ${2-} = scripts/e2e-legacy.py && ${3-} = verify ]] || exit 64
printf '%s\n' "${*:4}" >>"$LEGACY_VERIFY_LOG"
SH
chmod +x "$work/legacy-mocks/python3"
if [ ! -x /usr/bin/env ]; then
  sed -i "1s|^#!/usr/bin/env bash|#!$(command -v bash)|" "$work/legacy-mocks/python3"
fi
(
  cd "$root"
  export LEGACY_VERIFY_LOG="$work/legacy-verify.log" LEGACY_EVIDENCE_SCRIPT="$root/scripts/evidence.py"
  export LEGACY_REAL_PYTHON=$(command -v python3)
  export LEGACY_RESULTS_ROOT=$(realpath "$root/results") LEGACY_ROSTER_SCRATCH="$work/legacy-roster/"
  export PATH="$work/legacy-mocks:$PATH"
  assert_legacy_refused() {
    local status=0
    python3 -IB "$LEGACY_EVIDENCE_SCRIPT" --results "$@" || status=$?
    [ "$status" = 64 ]
  }
  assert_legacy_refused "$LEGACY_RESULTS_ROOT/" check --materialized --reader extra
  assert_legacy_refused "$work" check --materialized --reader
  assert_legacy_refused "$LEGACY_RESULTS_ROOT/" check --materialized
  assert_legacy_refused "$LEGACY_RESULTS_ROOT/" materialize --materialized --reader
  sbcl --script tests/legacy-roster.lisp
)

dev_root="$work/dev env root"
mkdir -p "$dev_root/scripts/xkb/symbols" "$dev_root/nix" "$dev_root/tests" "$dev_root/results" "$work/dev-env-bin"
cp "$root/scripts/dev-env" "$dev_root/scripts/dev-env"
printf '{ }\n' >"$dev_root/flake.nix"
printf '{}\n' >"$dev_root/flake.lock"
printf '{ }\n' >"$dev_root/nix/one.nix"
printf 'int main(void){return 0;}\n' >"$dev_root/scripts/e2e-xinput.c"
printf 'fixture\n' >"$dev_root/scripts/xkb/symbols/ttest"
printf '#!/bin/sh\n' >"$dev_root/scripts/check-common-term-pin.sh"
printf 'pass\n' >"$dev_root/scripts/e2e-dispatch.py"
printf 'int x;\n' >"$dev_root/tests/supervisor-stop-barrier.c"
printf 'large\n' >"$dev_root/results/run.lisp"
printf 'store\n' >"$work/dev-env-store-path"
cat >"$work/dev-env-bin/nix" <<'SH'
#!/usr/bin/env bash
set -euo pipefail
printf '%s\n' "$*" >>"$DEV_ENV_NIX_LOG"
[ "$1" = print-dev-env ] && [ "$2" = --offline ] && [ "$3" = --profile ] && [ "$#" -eq 5 ] || exit 64
profile=$4
case "$5" in path:*'#default') ;; *) exit 65 ;; esac
url=${5#path:}
url=${url%#default}
case "$url" in *[!A-Za-z0-9/._~%-]*) exit 67 ;; esac
flake=$(printf '%b' "${url//%/\\x}")
[ -f "$flake/flake.nix" ] && [ -f "$flake/nix/one.nix" ] && [ -f "$flake/scripts/e2e-dispatch.py" ] &&
  [ -f "$flake/scripts/xkb/symbols/ttest" ] &&
  [ ! -e "$flake/results" ] || exit 66
[ -z "${DEV_ENV_NIX_FAIL:-}" ] || exit 9
generation=1
for link in "$profile"-*-link; do
  [ -L "$link" ] || continue
  number=${link%-link}
  number=${number##*-}
  [ "$number" -lt "$generation" ] || generation=$((number + 1))
done
ln -s "$DEV_ENV_STORE_PATH" "$profile-$generation-link"
ln -sfn "${profile##*/}-$generation-link" "$profile"
sleep 1
printf 'DEV_ENV_MARK=from-cache\nexport DEV_ENV_MARK\n'
printf "out='%s/outputs/out'\nexport out\n" "$(pwd -P)"
SH
chmod +x "$work/dev-env-bin/nix"
if [ ! -x /usr/bin/env ]; then
  sed -i "1s|^#!/usr/bin/env bash|#!$(command -v bash)|" "$work/dev-env-bin/nix"
fi
export DEV_ENV_NIX_LOG="$work/dev-env-nix.log"
export DEV_ENV_STORE_PATH="$work/dev-env-store-path"
export XDG_CACHE_HOME="$work/dev env cache's"
dev_env() { PATH="$work/dev-env-bin:$PATH" bash "$dev_root/scripts/dev-env" "$@"; }
nix_calls() { wc -l <"$DEV_ENV_NIX_LOG"; }
: >"$DEV_ENV_NIX_LOG"
dev_env -- bash -c 'echo one' >"$work/dev-env-a.out" &
first=$!
dev_env -- bash -c 'echo two' >"$work/dev-env-b.out" &
second=$!
wait "$first" "$second"
[ "$(nix_calls)" -eq 1 ]
[ "$(cat "$work/dev-env-a.out")" = one ]
[ "$(cat "$work/dev-env-b.out")" = two ]
key=$(dev_env --print-key)
cache="$XDG_CACHE_HOME/ttest-dev-env/$key"
[ "$(dev_env -- bash -c 'printf %s "$DEV_ENV_MARK"')" = from-cache ]
[ "$(nix_calls)" -eq 1 ]
other="$work/other dir's"
mkdir -p "$other"
[ "$(cd "$other" && dev_env -- bash -c 'printf %s "$out"')" = "$(cd "$other" && pwd -P)/outputs/out" ]
status=0
dev_env -- bash -c 'exit 3' || status=$?
[ "$status" -eq 3 ]
[ "$(dev_env -- printf '%s|' 'a b' "it's" '"q"' '' '$HOME' '*')" = "a b|it's|\"q\"||\$HOME|*|" ]
[ "$(printf 'piped\n' | dev_env -- cat)" = piped ]
[ "$(root=mine dir=mine dev_env -- bash -c 'printf %s "$root/$dir"')" = mine/mine ]
[ "$(dev_env -- printenv NIX_GCROOT)" = "$(readlink -f "$DEV_ENV_STORE_PATH")" ]
[ "$(nix_calls)" -eq 1 ]
printf '{"nodes":{}}\n' >"$dev_root/flake.lock"
[ "$(dev_env --print-key)" != "$key" ]
printf '{}\n' >"$dev_root/flake.lock"
[ "$(dev_env --print-key)" = "$key" ]
printf '{ x = 1; }\n' >"$dev_root/nix/one.nix"
[ "$(dev_env --print-key)" != "$key" ]
printf '{ }\n' >"$dev_root/nix/one.nix"
printf '{ }\n' >"$dev_root/nix/two.nix"
[ "$(dev_env --print-key)" != "$key" ]
rm "$dev_root/nix/two.nix"
printf 'int y;\n' >"$dev_root/tests/supervisor-stop-barrier.c"
[ "$(dev_env --print-key)" != "$key" ]
printf 'int x;\n' >"$dev_root/tests/supervisor-stop-barrier.c"
printf 'fail\n' >"$dev_root/scripts/e2e-dispatch.py"
[ "$(dev_env --print-key)" != "$key" ]
printf 'pass\n' >"$dev_root/scripts/e2e-dispatch.py"
printf 'changed\n' >"$dev_root/scripts/xkb/symbols/ttest"
[ "$(dev_env --print-key)" != "$key" ]
printf 'fixture\n' >"$dev_root/scripts/xkb/symbols/ttest"
printf 'changed\n' >"$dev_root/results/run.lisp"
[ "$(dev_env --print-key)" = "$key" ]
printf 'garbage\n' >"$cache/env.sh"
[ "$(dev_env -- bash -c 'printf %s "$DEV_ENV_MARK"')" = from-cache ]
[ "$(nix_calls)" -eq 2 ]
rm "$cache/profile"
[ "$(dev_env -- bash -c 'printf %s "$DEV_ENV_MARK"')" = from-cache ]
[ "$(nix_calls)" -eq 3 ]
[ "$(readlink "$cache/profile")" = profile-3-link ]
[ ! -L "$cache/profile-2-link" ]
dev_env --refresh
[ "$(nix_calls)" -eq 4 ]
[ "$(readlink "$cache/profile")" = profile-4-link ]
[ ! -L "$cache/profile-3-link" ]
[ "$(dev_env -- bash -c 'printf %s "$DEV_ENV_MARK"')" = from-cache ]
[ "$(nix_calls)" -eq 4 ]
[ "$(cd "$work" && HOME="$work/home" XDG_CACHE_HOME=relative dev_env -- bash -c 'printf %s "$DEV_ENV_MARK"')" = from-cache ]
[ -L "$work/home/.cache/ttest-dev-env/$key/profile" ]
[ ! -e "$work/relative" ]
printf 'garbage\n' >"$cache/env.sh"
status=0
DEV_ENV_NIX_FAIL=1 dev_env -- true 2>/dev/null || status=$?
[ "$status" -eq 9 ]
[ "$(cat "$cache/env.sh")" = garbage ]
leftovers=("$cache"/build.*)
[ ! -e "${leftovers[0]}" ]
