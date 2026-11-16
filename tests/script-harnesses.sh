#!/usr/bin/env bash
set -euo pipefail
root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
work=$(mktemp -d "${1:?usage: script-harnesses.sh SCRATCH-DIRECTORY}/harnesses.XXXXXX")
trap 'rm -rf "$work"' EXIT
mkdir -p "$work/scripts" "$work/subjects" "$work/bin" "$work/mocks"
cp "$root"/scripts/{run-common,run-xterm,run-tmux,run-ghostty-vt,reference-runs}.sh "$work/scripts/"
cp "$root"/subjects/xterm-{102,220-8bit,525}.lisp "$work/subjects/"
cp "$root"/subjects/tmux-in-xterm.conf "$work/subjects/"
cat >"$work/mocks/xvfb-run" <<'SH'
#!/usr/bin/env bash
set -euo pipefail
printf '%s\n' "$@" >>"$HARNESS_LOG"
shift 3
export DISPLAY=:mock
exec "$@"
SH
cat >"$work/mocks/xdotool" <<'SH'
#!/usr/bin/env bash
if [ "${DISPLAY:-}" = :small ]; then
  echo '640 480'
else
  echo '1280 1024'
fi
SH
cat >"$work/mocks/xterm" <<'SH'
#!/usr/bin/env bash
set -euo pipefail
printf 'LANG=%s\n' "$LANG" >>"$HARNESS_LOG"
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
    while [ "$1" != --out ]; do shift; done
    printf '(run)\n' >"$2"
    printf 'scorecard\n' >"$2.card.txt"
    ;;
  library) exit 17 ;;
  score) printf 'behaviours\npass example/behaviour\n\n' ;;
esac
SH
chmod +x "$work"/mocks/* "$work/bin/ttest"
export PATH="$work/mocks:$PATH" HARNESS_LOG="$work/invocations" TTEST_LOG="$work/ttest-invocations"
unset DISPLAY
"$work/scripts/run-xterm.sh" xterm-220-8bit dec-vt220 -- --max-level 2 >"$work/run.log"
rg -q -- '-screen 0 1280x1024x24' "$HARNESS_LOG"
rg -q '^LANG=C$' "$HARNESS_LOG"
rg -q '^\*utf8: 0$' "$HARNESS_LOG"
rg -q '^\*c132: true$' "$HARNESS_LOG"
DISPLAY=:small "$work/scripts/run-xterm.sh" xterm-220-8bit dec-vt220 >"$work/small-display.log"
[ "$(rg -c -- '-screen 0 1280x1024x24' "$HARNESS_LOG")" = 2 ]
status=0
"$work/scripts/reference-runs.sh" dec-vt520 >"$work/reference.log" 2>&1 || status=$?
[ "$status" = 1 ]
rg -q 'summary: 1 reference runs, 0 run failures, 1 exemplar import failures' "$work/reference.log"
"$work/scripts/reference-runs.sh" --no-import dec-vt520 >"$work/no-import.log" 2>&1
rg -q 'summary: 1 reference runs, 0 run failures, 0 exemplar import failures' "$work/no-import.log"
rg -q -- '^--include-draft$' "$TTEST_LOG"
: >"$TTEST_LOG"
TTEST_INCLUDE_DRAFT=0 "$work/scripts/run-xterm.sh" xterm-525 dec-vt520 >"$work/verified.log"
! rg -q -- '^--include-draft$' "$TTEST_LOG"
: >"$TTEST_LOG"
: >"$HARNESS_LOG"
TTEST_INCLUDE_DRAFT=0 "$work/scripts/run-tmux.sh" ecma-48 >"$work/tmux.log"
rg -q '^ecma-48$' "$TTEST_LOG"
! rg -q -- '^--include-draft$' "$TTEST_LOG"
rg -q '^\*c132: true$' "$HARNESS_LOG"
rg -q '^\*utf8: 2$' "$HARNESS_LOG"
: >"$TTEST_LOG"
TTEST_INCLUDE_DRAFT=0 "$work/scripts/run-ghostty-vt.sh" ecma-48 >"$work/ghostty.log"
rg -q '^ecma-48$' "$TTEST_LOG"
! rg -q -- '^--include-draft$' "$TTEST_LOG"
echo 'subject harness checks passed: Xvfb geometry, subject resources, importer failures, standard selection, draft filtering'
