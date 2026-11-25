#!/usr/bin/env python3
import argparse
import collections
import hashlib
import itertools
import json
from pathlib import Path, PurePosixPath
import re
import struct
import tarfile
import subprocess
import shutil
import tempfile


SHA256 = re.compile(r'[0-9a-f]{64}')
RUN_ID = re.compile(r'\d{4}-\d\d-\d\dT\d{6}Z-[0-9a-f]+')
RUN_FILES = {'run.lisp', 'run.lisp.repeat.lisp'}
CARDS = {'run.lisp.card.md', 'run.lisp.card.txt'}
CARD_RECORDED = re.compile(rb'(, recorded )\d{4}-\d\d-\d\dT\d\d:\d\d:\d\dZ([,.])')
SEALS = {'run.lisp.complete.lisp', 'run.lisp.repeat.lisp.complete.lisp'}
LAUNCH_PREFIX = 'launch-specific hash of the launch prefix, which names the per-run window class'
RECORD_EXCLUSIONS = {
    'run :e2e :instances * :e2e :plan-hash':
        'launch-specific hash of the plan, which holds the instance id and work and admission paths',
    'run :e2e :instances * :e2e :launch-sha256':
        'launch-specific hash of argv and environment, which name the per-run window class',
    'run :e2e :instances * :e2e :semantic-config :raw-config-hashes [first="raw-launch.lisp"]': LAUNCH_PREFIX,
    'run :e2e :semantic-configs * :raw-config-hashes [first="raw-launch.lisp"]': LAUNCH_PREFIX,
    'result :ms': 'case duration',
    'result :io * :ms': 'transport timestamp',
    'result :evidence * :capture :elapsed-ms': 'capture duration',
    'result :evidence * :capture :timestamps-ms': 'animation sample timestamps',
    'result :evidence * :animation :duration-ms': 'animation capture duration',
    'result :evidence [:kind=:gif] :sha256':
        'raw GIF digest, whose frame delays come from sample timestamps; the GIF is compared by decoded frames',
    'result :evidence [:kind=:gif] :repeat :hash':
        "the other replay's raw GIF digest; that GIF is compared by decoded frames",
}
COALESCED = 'result :io'
NOT_COMPARED = (
    'manifest.json started, finished and run_label: launch time and label',
    'manifest.json files and SHA256SUMS: digest listings, each verified against the archive contents',
    'completion seals: validated by re-hashing every listed file; seal bytes not compared across runs',
)
TOKEN = re.compile(r'''\s*(?:(?P<vector>\#\()|(?P<open>\()|(?P<close>\))|(?P<string>"(?:\\.|[^"\\])*")
    |(?P<char>\#\\(?:[A-Za-z][A-Za-z0-9_-]*|.))
    |(?P<atom>(?:\|(?:\\.|[^|\\])*\||[^\s()"|#';`,])(?:\|(?:\\.|[^|\\])*\||[^\s()"|';`,])*))''',
                   re.VERBOSE | re.DOTALL)


BUNDLE = Path(__file__).resolve().parent
FIXTURE = {job['id']: job for job in json.loads((BUNDLE / 'fixture.json').read_text())}


def validate_pair(work, fixture):
    record = work / 'pilot.json'
    result = subprocess.run(['sbcl', '--script', str(BUNDLE / 'pair-records.lisp'),
                             str(work / 'run.lisp'), str(record), fixture['subject'], fixture['standard'],
                             *fixture['cases']], cwd=BUNDLE.parents[1], capture_output=True, timeout=90)
    if result.returncode:
        raise ValueError(f'Invalid sealed pair in {work.name}: {result.stderr.decode(errors="replace")[:1000]}')
    pair = json.loads(record.read_text())
    validate_captures(pair, fixture)
    return pair


def validate_captures(pair, fixture):
    if len(pair['captures']) != 2 or any(replay.keys() != pair['snapshots'].keys() for replay in pair['captures']):
        raise ValueError('Invalid replay capture roster')
    paths = set()
    for replay in pair['captures']:
        for case, captures in replay.items():
            expected = fixture['captures'].get(case)
            if expected is None and pair['snapshots'][case]:
                expected = 'png'
            if expected is None and not captures:
                continue
            if expected is None or len(captures) != 1:
                raise ValueError(f'{case}: unexpected capture roster')
            capture, = captures
            path = capture['path']
            poster = capture['poster']
            if expected == 'png':
                valid = (path.endswith('.png') and poster is None and capture['frames'] == 0)
            elif expected == 'gif-41':
                valid = (path.endswith('.gif') and isinstance(poster, str) and poster.endswith('.png')
                         and capture['frames'] == 41)
            else:
                valid = False
            if not valid or path not in pair['files'] or (poster and poster not in pair['files']):
                raise ValueError(f'{case}: missing or invalid expected {expected} capture')
            for asset in (path, poster) if poster else (path,):
                if asset in paths:
                    raise ValueError(f'{case}: reused capture path')
                paths.add(asset)


def read_forms(text):
    stack, position = [[]], 0
    while position < len(text):
        match = TOKEN.match(text, position)
        if not match:
            if text[position:].strip():
                raise ValueError(f'Unsupported record syntax at offset {position}: {text[position:position + 40]!r}')
            break
        position = match.end()
        kind = match.lastgroup
        if kind in ('vector', 'open'):
            stack.append([kind])
        elif kind == 'close':
            if len(stack) == 1:
                raise ValueError('Unbalanced record syntax')
            node = stack.pop()
            stack[-1].append(('V' if node[0] == 'vector' else 'L', tuple(node[1:])))
        else:
            stack[-1].append((kind[0].upper(), match[kind]))
    if len(stack) != 1:
        raise ValueError('Unterminated record form')
    return stack[0]


def elements(node, rule):
    if node == ('A', 'nil'):
        return ()
    if node[0] != 'L':
        raise ValueError(f'Record path {rule!r} does not reach a list')
    return node[1]


def plist_pairs(node, rule):
    items = elements(node, rule)
    if len(items) % 2 or any(key[0] != 'A' or not key[1].startswith(':') for key in items[::2]):
        raise ValueError(f'Record path {rule!r} does not reach a property list')
    keys = [key[1] for key in items[::2]]
    if len(set(keys)) != len(keys):
        raise ValueError(f'Record path {rule!r} reaches duplicate keys')
    return list(zip(keys, items[1::2]))


def plist(pairs):
    return ('L', tuple(item for key, value in pairs for item in (('A', key), value)))


def selects(selector, element, rule):
    if selector == '*':
        return True
    if selector.startswith('[first='):
        return element[0] == 'L' and element[1][:1] == (('S', selector[7:-1]),)
    key, value = selector[1:-1].split('=')
    return dict(plist_pairs(element, rule)).get(key) == ('A', value)


def exclude(node, segments, rule, removed):
    segment, rest = segments[0], segments[1:]
    if node == ('A', 'nil'):
        return node
    if segment.startswith(':'):
        kept = []
        for key, value in plist_pairs(node, rule):
            if key == segment:
                if not rest:
                    removed[rule] += 1
                    value = (('excluded', rule, len(elements(value, rule))) if key == ':timestamps-ms'
                             else ('excluded', rule))
                else:
                    value = exclude(value, rest, rule, removed)
            kept.append((key, value))
        return plist(kept)
    kept = []
    for element in elements(node, rule):
        if selects(segment, element, rule):
            if not rest:
                removed[rule] += 1
                if len(element[1]) != 2 or element[1][1][0] != 'S':
                    raise ValueError(f'Invalid launch hash entry at {rule}')
                element = ('L', (element[1][0], ('excluded', rule)))
            else:
                element = exclude(element, rest, rule, removed)
        kept.append(element)
    return ('L', tuple(kept))


def coalesce_reads(io, removed):
    merged = []
    for record in elements(io, COALESCED):
        fields = dict(plist_pairs(record, COALESCED))
        if list(fields) != [':direction', ':ms', ':octets', ':cleanup'] or fields[':octets'][0] != 'V':
            raise ValueError(f'Unexpected transport record fields: {list(fields)}')
        if (merged and fields[':direction'] == ('A', ':rx') == merged[-1][':direction']
                and fields[':cleanup'] == merged[-1][':cleanup']):
            merged[-1][':octets'] = ('V', merged[-1][':octets'][1] + fields[':octets'][1])
            removed[COALESCED] += 1
        else:
            merged.append(fields)
    return ('L', tuple(plist(fields.items()) for fields in merged))


def check_gif_bindings(body, bindings, timestamps):
    result = dict(plist_pairs(body, 'result'))
    for item in elements(result.get(':evidence', ('A', 'nil')), ':evidence'):
        fields = dict(plist_pairs(item, ':evidence'))
        if fields.get(':kind') == ('A', ':gif'):
            own, peer = bindings.pop(fields[':path'])
            repeat = dict(plist_pairs(fields[':repeat'], ':repeat'))
            if fields.get(':sha256') != own or repeat.get(':hash') != peer:
                raise ValueError('GIF digest does not identify its sealed replay capture')
            if timestamps is None:
                continue
            capture = dict(plist_pairs(fields[':capture'], ':capture'))
            samples = elements(capture[':timestamps-ms'], ':timestamps-ms')
            if any(kind != 'A' or not re.fullmatch(r'[0-9]+', value) for kind, value in samples):
                raise ValueError('Invalid GIF acquisition timestamps')
            timestamps[json.loads(fields[':path'][1])] = tuple(int(value) for _, value in samples)


def project_record(data, removed, bindings=None, timestamps=None):
    rules = [(rule, rule.split(' ')) for rule in RECORD_EXCLUSIONS]
    projected = []
    for form in read_forms(data.decode()):
        if form[0] != 'L' or not form[1] or form[1][0][0] != 'A':
            raise ValueError('Run record form has no head symbol')
        head, body = form[1][0], ('L', form[1][1:])
        if head == ('A', 'result') and bindings is not None:
            check_gif_bindings(body, bindings, timestamps)
        for rule, segments in rules:
            if segments[0] == head[1]:
                body = exclude(body, segments[1:], rule, removed)
        if head == ('A', 'result'):
            body = plist((key, coalesce_reads(value, removed) if key == ':io' else value)
                         for key, value in plist_pairs(body, COALESCED))
        projected.append(('L', (head, *body[1])))
    if bindings:
        raise ValueError('Missing GIF evidence binding')
    return hashlib.sha256(json.dumps(projected, separators=(',', ':')).encode()).hexdigest()


def lzw_indices(data, minimum, count):
    if not 2 <= minimum <= 8:
        raise ValueError('Invalid GIF LZW code size')
    clear, end = 1 << minimum, (1 << minimum) + 1
    base = [bytes([index]) for index in range(clear)] + [b'', b'']
    table, size, previous = list(base), minimum + 1, None
    output = bytearray()
    bits = width = position = 0
    while True:
        while width < size and position < len(data):
            bits |= data[position] << width
            position += 1
            width += 8
        if width < size:
            raise ValueError('Missing GIF LZW end code')
        code = bits & ((1 << size) - 1)
        bits >>= size
        width -= size
        if code == clear:
            table, size, previous = list(base), minimum + 1, None
            continue
        if code == end:
            break
        if previous is None:
            if code >= clear:
                raise ValueError('Invalid GIF LZW stream')
            entry = table[code]
        elif code < len(table):
            entry = table[code]
            if len(table) < 4096:
                table.append(previous + entry[:1])
        elif code == len(table) < 4096:
            entry = previous + previous[:1]
            table.append(entry)
        else:
            raise ValueError('Invalid GIF LZW code')
        if len(output) + len(entry) > count:
            raise ValueError('GIF frame exceeds declared pixel count')
        output += entry
        previous = entry
        if len(table) == 1 << size and size < 12:
            size += 1
    if len(output) != count:
        raise ValueError(f'GIF frame has {len(output)} pixels, expected {count}')
    return bytes(output)


def sub_blocks(data, position):
    chunks = []
    while data[position]:
        chunks.append(data[position + 1:position + 1 + data[position]])
        position += 1 + data[position]
    return b''.join(chunks), position + 1


def colour_table(data, position, flags):
    end = position + 3 * (2 << (flags & 7))
    if end > len(data):
        raise ValueError('Truncated GIF colour table')
    return data[position:end], end


def gif_frames(data, expected_frames=None):
    try:
        if data[:6] not in (b'GIF87a', b'GIF89a'):
            raise ValueError('Not a GIF')
        width, height, flags = struct.unpack('<HHB', data[6:11])
        position = 13
        global_colours = None
        if flags & 0x80:
            global_colours, position = colour_table(data, position, flags)
        if not 0 < width * height <= 2048 ** 2 or data[12] != 0:
            raise ValueError('Unsupported GIF canvas size or pixel aspect ratio')
        loops = None
        canvas = bytearray(4 * width * height)
        control = None
        digests = []
        while True:
            block = data[position]
            position += 1
            if block == 0x3B:
                break
            if block == 0x21:
                label = data[position]
                start = position + 1
                body, position = sub_blocks(data, position + 1)
                if label == 0xF9:
                    if data[start] != 4 or len(body) != 4 or body[0] & 0xe2 or control is not None:
                        raise ValueError('Invalid GIF graphic control extension')
                    control = (body[0] >> 2 & 7, body[3] if body[0] & 1 else None)
                elif label == 0xFF:
                    if (loops is not None or digests or data[start:position] !=
                            b'\x0bNETSCAPE2.0\x03\x01' + body[-2:] + b'\x00'):
                        raise ValueError('Unsupported GIF application extension')
                    loops = int.from_bytes(body[-2:], 'little')
                elif label != 0xFE:
                    raise ValueError('Unsupported GIF rendering extension')
                continue
            if block != 0x2C:
                raise ValueError(f'Unexpected GIF block 0x{block:02x}')
            left, top, frame_width, frame_height, frame_flags = struct.unpack('<HHHHB', data[position:position + 9])
            position += 9
            if not frame_width or not frame_height or left + frame_width > width or top + frame_height > height:
                raise ValueError('GIF frame outside the canvas')
            if expected_frames is not None and len(digests) >= expected_frames:
                raise ValueError('GIF exceeds declared frame count')
            colours = global_colours
            if frame_flags & 0x80:
                colours, position = colour_table(data, position, frame_flags)
            if colours is None:
                raise ValueError('GIF frame without a colour table')
            minimum = data[position]
            compressed, position = sub_blocks(data, position + 1)
            indices = lzw_indices(compressed, minimum, frame_width * frame_height)
            if max(indices) >= len(colours) // 3:
                raise ValueError('GIF index outside the colour table')
            if frame_flags & 0x40:
                order = [*range(0, frame_height, 8), *range(4, frame_height, 8),
                         *range(2, frame_height, 4), *range(1, frame_height, 2)]
                rows = dict(zip(order, (indices[row * frame_width:(row + 1) * frame_width]
                                        for row in range(frame_height))))
                indices = b''.join(rows[row] for row in range(frame_height))
            disposal, transparent = control or (0, None)
            if disposal not in (0, 1, 3):
                raise ValueError('Unsupported GIF disposal mode')
            if not digests and ((frame_width, frame_height) != (width, height)
                                or (transparent is not None and transparent in indices) or disposal == 3):
                raise ValueError('Fixture GIF requires an opaque initial canvas')
            control = None
            colours = colours.ljust(768, b'\0')
            alpha = bytes(0 if index == transparent else 255 for index in range(256))
            tables = (colours[0::3], colours[1::3], colours[2::3], alpha)
            hidden = bytes(255 - value for value in alpha)
            saved = bytes(canvas) if disposal == 3 else None
            stride = 4 * frame_width
            for row in range(frame_height):
                line = indices[row * frame_width:(row + 1) * frame_width]
                fresh = bytearray(stride)
                for channel, table in enumerate(tables):
                    fresh[channel::4] = line.translate(table)
                start = 4 * ((top + row) * width + left)
                if transparent is not None:
                    mask = bytearray(stride)
                    for channel in range(4):
                        mask[channel::4] = line.translate(hidden)
                    keep = int.from_bytes(mask)
                    fresh = ((int.from_bytes(fresh) & ~keep)
                             | (int.from_bytes(canvas[start:start + stride]) & keep)).to_bytes(stride)
                canvas[start:start + stride] = fresh
            digests.append(hashlib.sha256(canvas).hexdigest())
            if disposal == 3:
                canvas[:] = saved
        if position != len(data):
            raise ValueError('Trailing data after the GIF trailer')
    except (IndexError, struct.error) as error:
        raise ValueError(f'Malformed GIF: {error}') from error
    return width, height, digests, loops


def animation_projection(data, frames, timestamps):
    width, height, digests, loops = gif_frames(data, frames)
    if len(digests) != frames:
        raise ValueError(f'GIF has {len(digests)} frames; its run record declares {frames}')
    if len(timestamps) != frames or any(t >= u for t, u in itertools.pairwise(timestamps)):
        raise ValueError('GIF requires one increasing acquisition timestamp per frame')
    return {'width': width, 'height': height, 'frames': len(digests), 'loop-count': loops,
            'timestamps-ms': tuple(timestamps),
            'distinct-frames': set(digests),
            'runs': [(state, sum(1 for _ in run)) for state, run in itertools.groupby(digests)]}


def shared_state_order(a, b):
    first, second = ([state for state, _ in runs] for runs in (a, b))
    if first == second:
        return True
    if len(first) < len(second):
        first, second = second, first
    for size in range(len(set(first)), len(first) + 1):
        cycle = first[:size]
        if cycle[-1] == cycle[0] or any(state != cycle[i % size] for i, state in enumerate(first)):
            continue
        if any(all(state == cycle[(i + offset) % size] for i, state in enumerate(second)) for offset in range(size)):
            return len(first) - len(second) <= size
    return False


TIMESTAMP_RESOLUTION_MS = 1


def dwell_intersections(first, second):
    bounds = {state: (0, None) for state in first['distinct-frames']}
    for window in (first, second):
        times = window['timestamps-ms']
        start = 0
        for state, length in window['runs']:
            end = start + length
            lo, hi = bounds[state]
            lo = max(lo, times[end - 1] - times[start] - TIMESTAMP_RESOLUTION_MS)
            if start and end < len(times):
                ceiling = times[end] - times[start - 1] + TIMESTAMP_RESOLUTION_MS
                hi = ceiling if hi is None else min(hi, ceiling)
            bounds[state] = lo, hi
            start = end
    return bounds


def animation_match_rule(first, second):
    if any(first[key] != second[key] for key in ('width', 'height', 'frames', 'loop-count', 'distinct-frames')):
        return None
    if len(first['distinct-frames']) == 1:
        return 'single decoded state'
    if first['runs'] == second['runs'] and first['timestamps-ms'] == second['timestamps-ms']:
        return 'exact decoded sequence and acquisition timestamps'
    if shared_state_order(first['runs'], second['runs']) and all(
            hi is None or lo <= hi for lo, hi in dwell_intersections(first, second).values()):
        return 'compatible acquisition-clock dwells'
    return None


def animations_match(first, second):
    return animation_match_rule(first, second) is not None


def animation_report(name, first, second):
    intervals = []
    if len(first['distinct-frames']) > 1:
        for state, (lo, hi) in sorted(dwell_intersections(first, second).items()):
            span = (f'[{lo}, {hi if hi is not None else "∞"}] ms' if hi is None or lo <= hi else 'empty')
            intervals.append(f'{state[:12]} {span}')
    return (f'  {name}: {first["frames"]} frames, {len(first["distinct-frames"])} distinct, '
            f'runs {len(first["runs"])} / {len(second["runs"])}; {animation_match_rule(first, second)}; '
            f'dwell intersections: {", ".join(intervals) if intervals else "not applicable"}')


def normalized_content(path, run_id):
    data = path.read_bytes()
    if b'PILOT-RUN' in data:
        raise ValueError('Reserved run-id marker in artifact content')
    return data.replace(run_id.encode(), b'PILOT-RUN')


def load_artifact(path, work):
    hashes, metadata = {}, {}
    with tarfile.open(path, 'r:gz') as archive:
        names = set()
        total = 0
        for member in archive:
            name = member.name
            relative = PurePosixPath(name)
            if (relative.is_absolute() or '..' in relative.parts or relative.as_posix() != name
                    or name in names or not (member.isfile() or member.isdir())):
                raise ValueError(f'{path}: unsafe, duplicate or unsupported entry: {name!r}')
            names.add(name)
            if member.isdir():
                continue
            total += member.size
            if total > 128 * 1024**2:
                raise ValueError(f'{path}: exceeds fixture artifact size limit')
            with archive.extractfile(member) as stream:
                if name in {'manifest.json', 'SHA256SUMS'}:
                    data = stream.read()
                    metadata[name] = data
                    hashes[name] = hashlib.sha256(data).hexdigest()
                else:
                    if (len(relative.parts) < 3 or relative.parts[0] != 'pairs'
                            or relative.parts[1] not in FIXTURE or relative.parts[2] == 'pilot.json'
                            or relative.parts[2].startswith('pilot.json.')):
                        raise ValueError(f'{path}: unexpected file {name!r}')
                    output = work / name
                    output.parent.mkdir(parents=True, exist_ok=True)
                    with output.open('xb') as destination:
                        shutil.copyfileobj(stream, destination)
                    with output.open('rb') as saved:
                        hashes[name] = hashlib.file_digest(saved, 'sha256').hexdigest()
    listed = {}
    for line in metadata['SHA256SUMS'].decode().splitlines():
        digest, _, name = line.partition('  ')
        if not SHA256.fullmatch(digest) or not name or name in listed:
            raise ValueError(f'{path}: invalid SHA256SUMS line {line!r}')
        listed[name] = digest
    del hashes['SHA256SUMS']
    if listed != hashes:
        different = sorted(name for name in listed.keys() | hashes.keys() if listed.get(name) != hashes.get(name))
        raise ValueError(f'{path}: SHA256SUMS mismatch: {", ".join(different)}')
    manifest = json.loads(metadata['manifest.json'])
    del hashes['manifest.json']
    if (manifest['schema'] != 2 or not re.fullmatch(r'[0-9a-f]{40}', manifest['commit'])
            or not re.fullmatch(r'/nix/store/[a-z0-9]{32}-source', manifest['image_source']) or hashes != manifest['files']
            or set(manifest['pairs']) != FIXTURE.keys()):
        raise ValueError(f'{path}: invalid manifest schema or file list')
    canonical = {}
    covered = set()
    summary = {'exact': 0, 'card-times': 0, 'records': [], 'animations': {}, 'removed': collections.Counter()}
    for job, pair in manifest['pairs'].items():
        job_dir = work / 'pairs' / job
        if pair != validate_pair(job_dir, FIXTURE[job]):
            raise ValueError(f'{path}: manifest differs from validated pair {job}')
        run_id = pair['run_id']
        if not RUN_ID.fullmatch(run_id) or not re.fullmatch(r'[A-Za-z0-9][A-Za-z0-9_.-]*', job):
            raise ValueError(f'{path}: invalid pair job or run id')
        entries = set(pair['files'])
        if len(entries) != len(pair['files']) or not (RUN_FILES | {'run.lisp.repeat.lisp.complete.lisp'}) <= entries:
            raise ValueError(f'{path}: invalid pair roster for {job}')
        if len(pair['verdicts']) != 2 or not pair['cases'] or any(
                [case['case'] for case in replay] != pair['cases'] for replay in pair['verdicts']):
            raise ValueError(f'{path}: invalid verdict roster for {job}')
        animations = {capture['path']: capture['frames'] for replay in pair['captures']
                      for captures in replay.values() for capture in captures if capture['path'].endswith('.gif')}
        gif_bindings = [{}, {}]
        timestamps = {}
        for case, captures in pair['captures'][0].items():
            if captures and captures[0]['path'] in animations:
                paths = [replay[case][0]['path'] for replay in pair['captures']]
                digests = [('S', json.dumps(hashes[f'pairs/{job}/{p}'])) for p in paths]
                for i, p in enumerate(paths):
                    key = ('S', json.dumps(p.replace(run_id, 'PILOT-RUN')))
                    gif_bindings[i][key] = (digests[i], digests[1-i])
        for local in sorted(entries | SEALS, key=lambda name: (name not in RUN_FILES, name)):
            name = f'pairs/{job}/{local}'
            if name not in hashes or name in covered:
                raise ValueError(f'{path}: invalid declared file {name!r}')
            covered.add(name)
            if 'PILOT-RUN' in name:
                raise ValueError('Reserved run-id marker in artifact path')
            stable_name = name.replace(run_id, 'PILOT-RUN')
            if stable_name in canonical:
                raise ValueError(f'{path}: ambiguous normalized file {stable_name!r}')
            if local in SEALS:
                canonical[stable_name] = 'sealed'
            elif local in RUN_FILES:
                removed = collections.Counter()
                content = normalized_content(job_dir / local, run_id)
                canonical[stable_name] = project_record(content, removed, gif_bindings[local != 'run.lisp'], timestamps)
                for rule in RECORD_EXCLUSIONS:
                    if not rule.startswith(f'{COALESCED} '):
                        canonical[f'{stable_name} excluded {rule}'] = removed[rule]
                summary['records'].append(stable_name)
                summary['removed'].update(removed)
            elif local.endswith('.gif'):
                if local not in animations:
                    raise ValueError(f'{path}: undeclared animation {name!r}')
                canonical[stable_name] = animation_projection(
                    (job_dir / local).read_bytes(), animations.pop(local), timestamps[local.replace(run_id, 'PILOT-RUN')])
                summary['animations'][stable_name] = canonical[stable_name]
            elif local in CARDS:
                content = normalized_content(job_dir / local, run_id)
                if b'PILOT-TIME' in content:
                    raise ValueError('Reserved recording-time marker in card content')
                content, recorded = CARD_RECORDED.subn(rb'\1PILOT-TIME\2', content)
                summary['card-times'] += recorded
                canonical[stable_name] = hashlib.sha256(content).hexdigest()
                summary['exact'] += 1
            else:
                canonical[stable_name] = hashes[name]
                summary['exact'] += 1
        if animations:
            raise ValueError(f'{path}: declared animations missing: {sorted(animations)}')
        canonical[f'pairs/{job}/case-verdicts'] = pair['verdicts']
        canonical[f'pairs/{job}/capture-environments'] = pair['environments']
    if covered != hashes.keys():
        raise ValueError(f'{path}: unlisted pair files: {sorted(hashes.keys() - covered)}')
    return manifest, canonical, summary


def report(first, second):
    lines = [
        f'Byte-exact: {first["exact"]} files (still captures, posters, semantic configs, cards), case verdicts, '
        'tiers and capture environments; run ids normalised to PILOT-RUN in paths, records and cards; '
        f'card "recorded <UTC time>" stamps normalised to PILOT-TIME (run 1: {first["card-times"]}, '
        f'run 2: {second["card-times"]})',
        'Projected run records, every field exact except the allowlisted paths below:',
        *(f'  {name}' for name in sorted(first['records'])),
        f'Excluded run-record fields (values removed in run 1 / run 2; counts must match outside {COALESCED}):',
        *(f'  {rule}: {first["removed"][rule]} / {second["removed"][rule]}; {reason}'
          for rule, reason in RECORD_EXCLUSIONS.items()),
        f'Normalised: {COALESCED}: adjacent :rx reads with equal :cleanup concatenated '
        f'(run 1: {first["removed"][COALESCED]} joins, run 2: {second["removed"][COALESCED]} joins); '
        ':tx records and the tx/rx order exact',
        'Animations (shared clock): canvas size, frame count, loop count and decoded RGBA frame sets exact; '
        'single states and identical sequences with identical acquisition timestamps pass. Otherwise cyclic state '
        'order must agree up to rotation and clipped edges, not extra laps. For each state, complete dwells span '
        'at least their first to last acquisition sample and '
        'at most the surrounding samples. Both bounds widen by 1 ms (recorded timestamp resolution); partial edge '
        'dwells constrain only the lower bound. The two windows must share a non-empty interval for each state. '
        'GIF frame delays, colour tables and LZW bytes not compared:',
        *(animation_report(name, value, second['animations'][name])
          for name, value in sorted(first['animations'].items())),
        'Not compared:',
        *(f'  {line}' for line in NOT_COMPARED),
    ]
    return lines


def main():
    parser = argparse.ArgumentParser(description='Compare two sealed fixture artifacts, using acquisition-time '
                                                 'dwell intersections for animated evidence.')
    parser.add_argument('first')
    parser.add_argument('second')
    args = parser.parse_args()
    try:
        with tempfile.TemporaryDirectory(prefix='ttest-ci-compare-') as temporary:
            work = Path(temporary)
            first, a, first_summary = load_artifact(args.first, work / 'first')
            second, b, second_summary = load_artifact(args.second, work / 'second')
        for index, manifest in enumerate((first, second), 1):
            print(f'Run {index} CPU models: {", ".join(manifest["cpu"]["models"])}')
            for flags in manifest['cpu']['flags']:
                print(f'Run {index} CPU flags: {flags}')
        differences = []
        for field in ('commit', 'image_source', 'cpu', 'kernel', 'containment', 'environment_fingerprint'):
            if first[field] != second[field]:
                differences.append(f'manifest.json: {field}')
        for name in sorted(a.keys() | b.keys()):
            if name not in a or name not in b:
                side = 'first' if name not in a else 'second'
                differences.append(f'{name}: missing from {side}')
            elif name in first_summary['animations'] and name in second_summary['animations']:
                if not animations_match(a[name], b[name]):
                    differences.append(f'{name}: differs')
            elif a[name] != b[name]:
                differences.append(f'{name}: differs')
        if differences:
            print('FAIL: paired fixture artifacts differ')
            for line in differences:
                print(f'  {line}')
            return 1
        print('PASS: paired fixture verdicts, evidence and captures match under the rules below')
        for line in report(first_summary, second_summary):
            print(line)
        return 0
    except (OSError, EOFError, ValueError, KeyError, AttributeError, TypeError, subprocess.SubprocessError, tarfile.TarError) as error:
        print(f'FAIL: {error}')
        return 1


if __name__ == '__main__':
    raise SystemExit(main())
