#!/usr/bin/env bash
set -euo pipefail
root=$(cd "$(dirname "$0")/.." && pwd)
work=$(mktemp -d "${TMPDIR:-/tmp}/ttest-foot-animation-test.XXXXXXXX")
trap 'rm -rf "$work"' EXIT
mkdir "$work/bin"
export TTEST_TEST_MAGICK
TTEST_TEST_MAGICK=$(command -v magick)
export work

cat > "$work/bin/grim" <<'EOF'
#!/usr/bin/env bash
if [[ "$*" != *"-s 1 -t ppm -g 10,20 32x16 -"* ]]; then
  echo "unexpected grim args: $*" >&2
  exit 9
fi
count=$(cat "$work/foot-frame-count" 2>/dev/null || echo 0)
echo $((count + 1)) > "$work/foot-frame-count"
case "${TTEST_TEST_GRIM_MODE:-toggle}" in
  bad-magic) printf 'P5\n32 16\n255\n'; head -c $((32 * 16 * 3)) /dev/zero ;;
  bad-size) printf 'P6\n16 16\n255\n'; head -c $((16 * 16 * 3)) /dev/zero ;;
  truncated) printf 'P6\n32 16\n255\n'; head -c 100 /dev/zero ;;
  static) printf 'P6\n32 16\n255\n'; head -c $((32 * 16 * 3)) /dev/zero ;;
  outside)
    python3 -I - "$count" <<'PY'
import sys
count = int(sys.argv[1])
buf = bytearray(32 * 16 * 3)
if count % 2 == 1:
    for row in range(8):
        for col in range(16, 24):
            idx = (row * 32 + col) * 3
            buf[idx:idx+3] = b'\xff\xff\xff'
sys.stdout.buffer.write(b'P6\n32 16\n255\n' + bytes(buf))
PY
    ;;
  toggle)
    printf 'P6\n32 16\n255\n'
    if [ $((count % 2)) = 0 ]; then
      head -c $((32 * 16 * 3)) /dev/zero
    else
      head -c $((32 * 16 * 3)) /dev/zero | tr '\0' '\377'
    fi
    ;;
esac
EOF

cat > "$work/bin/magick" <<'EOF'
#!/usr/bin/env bash
if [ -n "${TTEST_TEST_MAGICK_SLEEP:-}" ]; then
  sleep "$TTEST_TEST_MAGICK_SLEEP"
fi
if [ "${TTEST_TEST_FOOT_COLLAPSE:-}" = 1 ] && [[ ${*: -1} = */output.gif ]]; then
  exec "$TTEST_TEST_MAGICK" -size 32x16 xc:black -delay 10 -duplicate 4 "${@: -1}"
fi
exec "$TTEST_TEST_MAGICK" "$@"
EOF

chmod +x "$work/bin/grim" "$work/bin/magick"
export PATH="$work/bin:$PATH"

foot_admitted() {
  WAYLAND_DISPLAY=wayland-test "$root/scripts/capture-animation.sh" --admitted \
    --geometry 10,20,32,16 --crop 0,0,32,16 --epoch 0 \
    --frames 5 --interval-ms 20 --period-ms 40 --region 0,0,8,8 "$@" "$work/foot" > "$work/log" 2>&1
}

rm -f "$work/foot-frame-count" "$work"/foot*
foot_admitted
rg -q ':distinct-frames 2 :changed-pixels 64 :window-changed-pixels 512 :status :change-seen' "$work/foot.animation.lisp"
[ -s "$work/foot.gif" ] && [ -s "$work/foot-poster.png" ] && [ -s "$work/foot.timestamps.lisp" ] && [ -s "$work/foot.timing.json" ]
echo 'PASS foot grim PPM target-region motion acquired and verified'

if foot_admitted; then echo 'foot overwrite incorrectly accepted' >&2; exit 1; fi
rg -q 'capture name already exists' "$work/log"
echo 'PASS foot refuses overwriting existing capture files'

rm -f "$work/foot-frame-count" "$work"/foot*
TTEST_TEST_GRIM_MODE=static foot_admitted
rg -q ':distinct-frames 1 :changed-pixels 0 :window-changed-pixels 0 :status :no-change' "$work/foot.animation.lisp"
echo 'PASS foot static frames remain diagnostic no-change'

rm -f "$work/foot-frame-count" "$work"/foot*
TTEST_TEST_GRIM_MODE=outside foot_admitted
rg -q ':distinct-frames 1 :changed-pixels 0 :window-changed-pixels 64 :status :no-change' "$work/foot.animation.lisp"
echo 'PASS foot motion outside target region remains no-change'

rm -f "$work/foot-frame-count" "$work"/foot*
if TTEST_TEST_FOOT_COLLAPSE=1 foot_admitted; then echo 'foot GIF collapse incorrectly accepted' >&2; exit 1; fi
rg -q 'GIF encoding erased target motion' "$work/log"
[ ! -f "$work/foot.gif" ] && [ ! -f "$work/foot-poster.png" ] && [ ! -f "$work/foot.animation.lisp" ]
echo 'PASS foot GIF encoding collapse refused'

for mode in bad-magic bad-size truncated; do
  rm -f "$work/foot-frame-count" "$work"/foot*
  if TTEST_TEST_GRIM_MODE="$mode" foot_admitted; then echo "foot $mode incorrectly accepted" >&2; exit 1; fi
done
echo 'PASS foot invalid/truncated PPM outputs refused'

rm -f "$work/foot-frame-count" "$work"/foot*
if env -u WAYLAND_DISPLAY "$root/scripts/capture-animation.sh" --admitted \
    --geometry 10,20,32,16 --crop 0,0,32,16 --epoch 0 \
    --frames 5 --interval-ms 20 --period-ms 40 --region 0,0,8,8 "$work/foot" > "$work/log" 2>&1; then
  echo 'foot missing WAYLAND_DISPLAY incorrectly accepted' >&2; exit 1
fi
rg -q 'owned Wayland display required' "$work/log"
echo 'PASS foot missing WAYLAND_DISPLAY refused'

if "$root/scripts/capture-animation.sh" --geometry 10,20,32,16 --frames 5 "$work/foot" > "$work/log" 2>&1; then
  echo 'foot unadmitted mode incorrectly accepted' >&2; exit 1
fi
rg -q 'unknown animation option: --geometry' "$work/log"
echo 'PASS foot requires --admitted mode'

rm -f "$work/foot-frame-count" "$work"/foot*
if TTEST_ANIMATION_MAX_BYTES=1 foot_admitted; then echo 'foot size ceiling incorrectly ignored' >&2; exit 1; fi
rg -q 'animation size ceiling' "$work/log"
echo 'PASS foot size ceiling enforced'

rm -f "$work/foot-frame-count" "$work"/foot*
if TTEST_TEST_MAGICK_SLEEP=3 foot_admitted --encode-limit 1; then
  echo 'foot encode limit incorrectly ignored' >&2; exit 1
fi
rg -q 'TimeoutExpired|magick exited' "$work/log"
echo 'PASS foot encode limit bounds a stalled encoder'
