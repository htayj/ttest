#!/usr/bin/env bash
set -euo pipefail
root=$(cd "$(dirname "$0")/.." && pwd)
work=$(mktemp -d "${TMPDIR:-/tmp}/ttest-animation-test.XXXXXXXX")
trap 'rm -rf "$work"' EXIT
mkdir "$work/bin"
export TTEST_TEST_FFMPEG
TTEST_TEST_FFMPEG=$(command -v ffmpeg)
export TTEST_TEST_CONVERT
TTEST_TEST_CONVERT=$(command -v convert)
export TTEST_TEST_STREAM="$work/fixture.nut"
cat > "$work/bin/xwininfo" <<'EOF'
#!/usr/bin/env bash
printf 'Width: 32\nHeight: 16\n'
EOF
cat > "$work/bin/ffmpeg" <<'EOF'
#!/usr/bin/env bash
if [[ " $* " = *' x11grab '* ]]; then cp "$TTEST_TEST_STREAM" "${@: -1}"; else exec "$TTEST_TEST_FFMPEG" "$@"; fi
EOF
cat > "$work/bin/convert" <<'EOF'
#!/usr/bin/env bash
if [ "${TTEST_TEST_COLLAPSE:-}" = 1 ] && [[ ${*: -1} = */output.gif ]]; then
  exec "$TTEST_TEST_CONVERT" -size 32x16 xc:black "${@: -1}"
fi
exec "$TTEST_TEST_CONVERT" "$@"
EOF
chmod +x "$work/bin/"*
export PATH="$work/bin:$PATH" TTEST_CAPTURE_WINDOW=1
fixture() {
  "$TTEST_TEST_CONVERT" -size 32x16 xc:black "$work/first.png"
  "$TTEST_TEST_CONVERT" -size 32x16 xc:black -fill white -draw "$1" "$work/second.png"
  "$TTEST_TEST_CONVERT" -delay 10 "$work/first.png" "$work/second.png" -loop 0 "$work/input.gif"
  "$TTEST_TEST_FFMPEG" -nostdin -loglevel error -y -stream_loop -1 -i "$work/input.gif" -frames:v 42 -c:v ffv1 -threads 1 "$TTEST_TEST_STREAM"
}
capture() {
  "$root/scripts/capture-animation.sh" --frames 41 --interval-ms 100 --period-ms 2000 --region 0,0,8,8 "$work/evidence" > "$work/log" 2>&1
}
fixture 'rectangle 0,0 7,7'
capture
rg -q ':distinct-frames 2 :changed-pixels 64 .*:status :change-seen' "$work/evidence.animation.lisp"
[ -s "$work/evidence.gif" ] && [ -s "$work/evidence-poster.png" ]
echo 'PASS target-region change: 2 distinct frames, 64 changed pixels'
TTEST_TEST_COLLAPSE=1
export TTEST_TEST_COLLAPSE
if capture; then echo 'encoding collapse incorrectly accepted' >&2; exit 1; fi
rg -q 'GIF encoding erased target motion' "$work/log"
[ ! -f "$work/evidence.gif" ] && [ ! -f "$work/evidence-poster.png" ] && [ ! -f "$work/evidence.animation.lisp" ]
echo 'PASS encoding collapse refused and stale outputs removed'
unset TTEST_TEST_COLLAPSE
"$TTEST_TEST_CONVERT" -size 32x16 'xc:gray(100)' "$work/first.png"
"$TTEST_TEST_CONVERT" -size 32x16 'xc:gray(150)' "$work/second.png"
"$TTEST_TEST_CONVERT" -delay 10 "$work/first.png" "$work/second.png" -loop 0 "$work/input.gif"
"$TTEST_TEST_FFMPEG" -nostdin -loglevel error -y -stream_loop -1 -i "$work/input.gif" -frames:v 42 -c:v ffv1 -threads 1 "$TTEST_TEST_STREAM"
capture
rg -q ':distinct-frames 2 :changed-pixels 64 :window-changed-pixels 512 :status :change-seen' "$work/evidence.animation.lisp"
echo 'PASS subtle grayscale differences count pixels, not fractional AE'
fixture 'rectangle 16,0 23,7'
capture
rg -q ':distinct-frames 1 :changed-pixels 0 :window-changed-pixels [1-9][0-9]* :status :no-change' "$work/evidence.animation.lisp" || { cat "$work/evidence.animation.lisp"; exit 1; }
echo 'PASS changes outside target remain no-change'
fixture 'rectangle 0,0 0,0'
cp "$work/first.png" "$work/second.png"
"$TTEST_TEST_FFMPEG" -nostdin -loglevel error -y -loop 1 -framerate 10 -i "$work/first.png" -frames:v 42 -c:v ffv1 -threads 1 "$TTEST_TEST_STREAM"
capture
rg -q ':distinct-frames 1 :changed-pixels 0 :window-changed-pixels 0 :status :no-change' "$work/evidence.animation.lisp"
echo 'PASS identical frames remain diagnostic no-change'
if TTEST_ANIMATION_MAX_BYTES=1 capture; then echo 'size ceiling incorrectly ignored' >&2; exit 1; fi
rg -q 'animation exceeds size ceiling' "$work/log"
echo 'PASS size ceiling enforced'
if "$root/scripts/capture-animation.sh" --frames 41 --interval-ms 100 --period-ms 2000 --region 30,0,8,8 "$work/outside" > "$work/log" 2>&1; then
  echo 'invalid region incorrectly accepted' >&2; exit 1
fi
rg -q 'animation region outside window' "$work/log"
echo 'PASS out-of-window region refused'
"$TTEST_TEST_FFMPEG" -nostdin -loglevel error -y -loop 1 -framerate 10 -i "$work/first.png" -frames:v 20 -c:v ffv1 -threads 1 "$TTEST_TEST_STREAM"
if capture; then echo 'short capture incorrectly accepted' >&2; exit 1; fi
rg -q 'short animation capture' "$work/log"
echo 'PASS short stream refused'
