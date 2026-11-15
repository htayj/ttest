#!/usr/bin/env bash
set -euo pipefail
frames= interval= period= region=
while [ $# -gt 1 ]; do
  case "$1" in
    --frames) [ -z "$frames" ]; frames=$2 ;;
    --interval-ms) [ -z "$interval" ]; interval=$2 ;;
    --period-ms) [ -z "$period" ]; period=$2 ;;
    --region) [ -z "$region" ]; region=$2 ;;
    *) echo "unknown animation option: $1" >&2; exit 2 ;;
  esac
  shift 2
done
stem=${1:?missing capture stem}
[[ $frames =~ ^[0-9]+$ && $interval =~ ^[0-9]+$ && $period =~ ^[0-9]+$ ]]
(( frames >= 2 && frames <= 601 && interval >= 10 && interval <= 1000 && period > 0 && period <= 30000 ))
(( (frames - 1) * interval >= 2 * period ))
[[ $region =~ ^[0-9]+,[0-9]+,[0-9]+,[0-9]+$ ]]
IFS=, read -r x y width height <<< "$region"
(( width > 0 && height > 0 ))
window=${TTEST_CAPTURE_WINDOW:-${WINDOWID:-}}
[ -n "$window" ] || { echo 'no capture window' >&2; exit 2; }
mkdir -p "$(dirname "$stem")"
rm -f "$stem.gif" "$stem-poster.png" "$stem.animation.lisp"
scratch=$(mktemp -d "${TMPDIR:-/tmp}/ttest-animation.XXXXXXXX")
trap 'rm -rf "$scratch"' EXIT
geometry() { xwininfo -id "$window" | awk '/Width:/{w=$2}/Height:/{print w "x" $2}'; }
size=$(geometry)
IFS=x read -r window_width window_height <<< "$size"
(( x + width <= window_width && y + height <= window_height )) || { echo 'animation region outside window' >&2; exit 2; }
seconds=$(awk -v n="$((frames + 1))" -v ms="$interval" 'BEGIN {printf "%.3f", n*ms/1000}')
ffmpeg -nostdin -loglevel error -y -f x11grab -draw_mouse 0 \
  -framerate "1000/$interval" -window_id "$window" -i "$DISPLAY" \
  -t "$seconds" -c:v ffv1 -threads 1 "$scratch/stream.nut"
[ "$(geometry)" = "$size" ] || { echo 'window resized during capture' >&2; exit 2; }
ffprobe -v error -select_streams v:0 -show_entries frame=pts_time -of csv=p=0 "$scratch/stream.nut" > "$scratch/timestamps"
coverage=$(awk -v n="$frames" 'NR==1{first=$1}NR<=n{last=$1}END{printf "%.0f",(last-first)*1000}' "$scratch/timestamps")
(( coverage >= (frames - 1) * interval )) || { echo "short animation capture: $coverage ms" >&2; exit 2; }
ffmpeg -nostdin -loglevel error -i "$scratch/stream.nut" -frames:v "$frames" -fps_mode passthrough -threads 1 "$scratch/frame-%04d.png"
shopt -s nullglob
images=("$scratch"/frame-*.png)
[ "${#images[@]}" = "$frames" ] || { echo 'wrong animation frame count' >&2; exit 2; }
for image in "${images[@]}"; do
  [ "$(identify -format '%wx%h' "$image")" = "$size" ] || { echo 'capture dimensions changed' >&2; exit 2; }
done
crop="${width}x${height}+${x}+${y}"
changed_pixels() {
  convert "$1" "$2" -alpha off -compose difference -composite \
    -separate -evaluate-sequence max -threshold 0 -precision 17 -format '%[fx:mean*w*h]' info: |
    awk '{printf "%.0f", $1}'
}
changed=0 window_changed=0 best=0 best_score=-1
: > "$scratch/signatures"
for i in "${!images[@]}"; do
  convert "${images[$i]}" -crop "$crop" +repage -colorspace sRGB -alpha on -depth 8 rgba:- | sha256sum >> "$scratch/signatures"
  convert "${images[$i]}" -crop "$crop" +repage "$scratch/target.png"
  if [ "$i" = 0 ]; then cp "$scratch/target.png" "$scratch/first.png"; fi
  count=$(changed_pixels "$scratch/first.png" "$scratch/target.png")
  whole=$(changed_pixels "${images[0]}" "${images[$i]}")
  (( count > changed )) && changed=$count
  (( whole > window_changed )) && window_changed=$whole
  score=$(convert "$scratch/target.png" -colorspace gray -format '%[fx:standard_deviation*1000000]' info: | awk '{printf "%.0f",$1}')
  if (( score > best_score )); then best=$i; best_score=$score; fi
done
distinct=$(sort -u "$scratch/signatures" | wc -l)
convert "${images[@]}" -append -colors 256 -unique-colors "$scratch/palette.png"
mapfile -t delays < <(awk -v n="$frames" -v ms="$interval" 'NR>1 && NR<=n {printf "%.0f\n",($1-prev)*100} {prev=$1} END {printf "%.0f\n",ms/10}' "$scratch/timestamps")
arguments=()
for i in "${!images[@]}"; do
  (( delays[i] > 0 )) || { echo 'frame delay below GIF timing resolution' >&2; exit 2; }
  arguments+=(-delay "${delays[$i]}" "${images[$i]}")
done
convert "${arguments[@]}" +dither -remap "$scratch/palette.png" -loop 0 -strip -layers Optimize "$scratch/output.gif"
convert "$scratch/output.gif" -coalesce "$scratch/decoded-%04d.png"
: > "$scratch/encoded-signatures"
for image in "$scratch"/decoded-*.png; do
  convert "$image" -crop "$crop" +repage -colorspace sRGB -alpha on -depth 8 rgba:- | sha256sum >> "$scratch/encoded-signatures"
done
encoded_distinct=$(sort -u "$scratch/encoded-signatures" | wc -l)
if (( distinct > 1 && encoded_distinct < 2 )); then echo 'GIF encoding erased target motion' >&2; exit 2; fi
limit=${TTEST_ANIMATION_MAX_BYTES:-524288}
bytes=$(wc -c < "$scratch/output.gif")
(( bytes <= limit )) || { echo "animation exceeds size ceiling: $bytes > $limit bytes" >&2; exit 2; }
status=no-change
(( distinct > 1 )) && status=change-seen
convert "${images[$best]}" -strip "png:$stem-poster.png"
cp "$scratch/output.gif" "$stem.gif"
printf '(:frames %d :interval-ms %d :duration-ms %d :period-ms %d :region (%d %d %d %d) :distinct-frames %d :changed-pixels %d :window-changed-pixels %d :status :%s)\n' \
  "$frames" "$interval" "$coverage" "$period" "$x" "$y" "$width" "$height" "$distinct" "$changed" "$window_changed" "$status" > "$stem.animation.lisp"
