#!/usr/bin/env bash
set -euo pipefail

usage="usage: capture-x11.sh [--video MS | --animation --frames N --interval-ms MS --period-ms MS --region X,Y,W,H] STEM"
if [ "${1:-}" = --animation ]; then
  shift
  exec "$(dirname "$0")/capture-animation.sh" "$@"
fi
video_ms=
if [ "${1:-}" = --video ]; then
  video_ms=${2:?$usage}
  shift 2
fi
stem=${1:?$usage}
window=${TTEST_CAPTURE_WINDOW:-${WINDOWID:-}}
if [ -z "$window" ]; then
  echo "capture-x11.sh: no window to capture (set TTEST_CAPTURE_WINDOW, or run inside xterm)" >&2
  exit 2
fi
mkdir -p "$(dirname "$stem")"

if [ -z "$video_ms" ]; then
  import -silent -window "$window" "png:$stem.png"
  exit
fi

seconds=$(printf '%d.%03d' $((video_ms / 1000)) $((video_ms % 1000)))
ffmpeg -nostdin -loglevel error -y \
       -f x11grab -draw_mouse 0 -framerate 25 -window_id "$window" -i "$DISPLAY" \
       -t "$seconds" -vf 'pad=ceil(iw/2)*2:ceil(ih/2)*2' -c:v libx264 -pix_fmt yuv420p \
       "$stem.mp4"
