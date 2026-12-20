#!/usr/bin/env bash
set -euo pipefail
if [[ ${1:-} == --admitted ]]; then
  shift
  exec python3 -I - "$@" <<'PY'
import argparse, hashlib, json, os, pathlib, subprocess, tempfile, time

parser = argparse.ArgumentParser()
for name in ('frames', 'interval-ms', 'period-ms', 'epoch'):
    parser.add_argument('--' + name, type=int, required=True)
source = parser.add_mutually_exclusive_group(required=True)
source.add_argument('--window')
source.add_argument('--geometry')
for name in ('region', 'crop'):
    parser.add_argument('--' + name, required=True)
parser.add_argument('--encode-limit', type=int, default=30)
parser.add_argument('stem')
a = parser.parse_args()
frames, interval, period = a.frames, a.interval_ms, a.period_ms
crop = tuple(map(int, a.crop.split(',')))
region = tuple(map(int, a.region.split(',')))
assert 2 <= frames <= 601 and 10 <= interval <= 1000 and 0 < period <= 30000
assert (frames - 1) * interval >= 2 * period and a.epoch >= 0
assert len(crop) == len(region) == 4 and min(crop + region) >= 0
cx, cy, width, height = crop
x, y, rw, rh = region
if a.geometry is not None:
    assert os.environ.get('WAYLAND_DISPLAY'), 'owned Wayland display required'
    gx, gy, gw, gh = map(int, a.geometry.split(','))
    assert min(gx, gy) >= 0 and (cx, cy, width, height) == (0, 0, gw, gh)
    grim_geometry = f'{gx},{gy} {gw}x{gh}'
assert min(width, height, rw, rh) > 0 and x + rw <= width and y + rh <= height
assert frames * width * height * 3 <= 256 * 1024 * 1024, 'animation raw-byte ceiling'
stem = pathlib.Path(a.stem)
stem.parent.mkdir(parents=True, exist_ok=True)
for suffix in ('.gif', '-poster.png', '.animation.lisp', '.timing.json', '.timestamps.lisp'):
    assert not pathlib.Path(str(stem) + suffix).exists(), 'capture name already exists'

def run(argv, limit=4):
    result = subprocess.run(argv, stdout=subprocess.PIPE, stderr=subprocess.PIPE, timeout=limit)
    if result.returncode:
        raise RuntimeError(f'{argv[0]} exited {result.returncode}: {result.stderr.decode(errors="replace")}')
    return result.stdout

def parse_ppm_p6(raw, expected_w, expected_h):
    n = len(raw)
    i = 0
    tokens = []
    while len(tokens) < 4:
        while i < n and raw[i] in b' \t\r\n':
            i += 1
        if i < n and raw[i] == ord('#'):
            while i < n and raw[i] != ord('\n'):
                i += 1
            continue
        start = i
        while i < n and raw[i] not in b' \t\r\n#':
            i += 1
        if i == start:
            raise AssertionError('truncated PPM header')
        tokens.append(raw[start:i])
    assert tokens[0] == b'P6', 'unexpected PPM magic'
    w, h, maxval = int(tokens[1]), int(tokens[2]), int(tokens[3])
    assert w == expected_w and h == expected_h, 'capture dimensions changed'
    assert maxval == 255, 'unexpected PPM maxval'
    assert i < n and raw[i] in b' \t\r\n', 'missing PPM header terminator'
    rgb = raw[i + 1:]
    assert len(rgb) == expected_w * expected_h * 3, 'capture dimensions changed'
    return rgb

def target(rgb):
    return b''.join(rgb[((y + row) * width + x) * 3:((y + row) * width + x + rw) * 3]
                    for row in range(rh))

def changed(left, right):
    if left == right:
        return 0
    return sum(left[i:i+3] != right[i:i+3] for i in range(0, len(left), 3))

started = time.monotonic_ns()
wall_started = time.time_ns()
images, samples = [], []
for index in range(frames):
    if samples:
        origin = samples[0]['end_ns'] if index == frames - 1 else samples[0]['start_ns']
        delay = (origin + index * interval * 1000000 - time.monotonic_ns()) / 1e9
        if delay > 0:
            time.sleep(delay)
    begin = time.monotonic_ns()
    if a.geometry is not None:
        ppm = run(['grim', '-s', '1', '-t', 'ppm', '-g', grim_geometry, '-'])
        end = time.monotonic_ns()
        rgb = parse_ppm_p6(ppm, width, height)
    else:
        rgb = run(['import', '-silent', '-window', a.window, '-crop',
                   f'{width}x{height}+{cx}+{cy}', '+repage', '-depth', '8', 'RGB:-'])
        end = time.monotonic_ns()
    assert len(rgb) == width * height * 3, 'capture dimensions changed'
    images.append(rgb)
    samples.append(dict(start_ns=begin, end_ns=end, wall_ns=time.time_ns(),
                        rgb_sha256=hashlib.sha256(rgb).hexdigest()))
acquired = time.monotonic_ns()
regions = [target(rgb) for rgb in images]
distinct = len(set(regions))
changed_pixels = max(changed(regions[0], rgb) for rgb in set(regions))
window_changed = max(changed(images[0], rgb) for rgb in set(images))
times = [sample['end_ns'] // 1000000 for sample in samples]
coverage = times[-1] - times[0]
assert coverage >= (frames - 1) * interval, 'short animation capture'
assert all(left < right for left, right in zip(times, times[1:])), 'non-monotonic frame timestamps'
# Keep all samples, including identical first samples; GIF optimization must not merge them.
with tempfile.TemporaryDirectory(prefix='animation-', dir=stem.parent) as directory:
    work = pathlib.Path(directory)
    paths = []
    for index, rgb in enumerate(images):
        path = work / f'frame-{index:04d}.ppm'
        path.write_bytes(f'P6\n{width} {height}\n255\n'.encode() + rgb)
        paths.append(str(path))
    palette = str(work / 'palette.png')
    palette_paths = list(dict(zip(images, paths)).values())
    run(['magick', *palette_paths, '-append', '-colors', '256', '-unique-colors', palette], a.encode_limit)
    command = ['magick']
    for index, path in enumerate(paths):
        delay = times[index + 1] - times[index] if index + 1 < frames else interval
        command += ['-delay', str(max(1, round(delay / 10))), path]
    output = str(work / 'output.gif')
    run(command + ['+dither', '-remap', palette, '-loop', '0', '-strip', '-layers', 'OptimizeFrame', output], a.encode_limit)
    encoded = run(['magick', output, '-coalesce', '-alpha', 'off', '-depth', '8', 'RGB:-'], a.encode_limit)
    size = width * height * 3
    assert len(encoded) == frames * size, 'GIF frame count changed'
    encoded_regions = [target(encoded[i:i+size]) for i in range(0, len(encoded), size)]
    assert distinct == 1 or len(set(encoded_regions)) > 1, 'GIF encoding erased target motion'
    assert len(set(encoded_regions)) <= distinct, 'GIF encoding invented target motion'
    data = pathlib.Path(output).read_bytes()
    assert len(data) <= int(os.environ.get('TTEST_ANIMATION_MAX_BYTES', '524288')), 'animation size ceiling'
    best = max(range(frames), key=lambda i: len(set(regions[i])))
    run(['magick', paths[best], '-strip', 'PNG32:' + str(stem) + '-poster.png'], a.encode_limit)
    pathlib.Path(str(stem) + '.gif').write_bytes(data)
ended = time.monotonic_ns()
status = 'change-seen' if distinct > 1 else 'no-change'
pathlib.Path(str(stem) + '.animation.lisp').write_text(
    f'(:frames {frames} :interval-ms {interval} :duration-ms {coverage} :period-ms {period} '
    f':region ({x} {y} {rw} {rh}) :distinct-frames {distinct} :changed-pixels {changed_pixels} '
    f':window-changed-pixels {window_changed} :status :{status})\n')
pathlib.Path(str(stem) + '.timestamps.lisp').write_text('(' + ' '.join(map(str, times)) + ')\n')
pathlib.Path(str(stem) + '.timing.json').write_text(json.dumps(dict(
    clock='CLOCK_MONOTONIC', geometry_epoch=a.epoch, crop=crop, started_ns=started,
    **(dict(geometry=(gx, gy, gw, gh)) if a.geometry is not None else {}),
    wall_started_ns=wall_started, acquisition_end_ns=acquired, completed_ns=ended,
    samples=samples, encoding_ms=(ended-acquired)/1e6,
    diagnostic='Sample times bracket acquisition, not terminal writes. Encoding delays the next DSL step; '
               'no universal hold timeout or pixel conformance is inferred.'), indent=2) + '\n')
PY
fi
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
