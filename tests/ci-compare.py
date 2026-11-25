import collections
import hashlib
import importlib.util
import io
import json
import re
from pathlib import Path
import struct
import subprocess
import sys
import tarfile


ROOT = Path(__file__).resolve().parents[1]
COMPARATOR = ROOT / 'scripts/ci/compare.py'
SPEC = importlib.util.spec_from_file_location('ci_comparator', COMPARATOR)
compare = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(compare)
BLINK = 'ecma-48-sgr-sgr-five-selects-blink--demo.gif'
UNDERLINE = 'ecma-48-sgr-sgr-four-selects-underline--demo.png'


def sha(data):
    return hashlib.sha256(data).hexdigest()


def repack(path, files, manifest):
    manifest['files'] = {name: sha(data) for name, data in files.items()}
    files['manifest.json'] = json.dumps(manifest).encode()
    files['SHA256SUMS'] = ''.join(f'{sha(data)}  {name}\n' for name, data in files.items()).encode()
    with tarfile.open(path, 'w:gz') as archive:
        for name, data in files.items():
            member = tarfile.TarInfo(name)
            member.size = len(data)
            archive.addfile(member, io.BytesIO(data))


def unpack(path):
    with tarfile.open(path, 'r:gz') as archive:
        files = {member.name: archive.extractfile(member).read() for member in archive if member.isfile()}
    manifest = json.loads(files.pop('manifest.json'))
    del files['SHA256SUMS']
    return files, manifest


def reseal(files, changes):
    pending = dict(changes)
    while pending:
        name, data = pending.popitem()
        old = files[name]
        files[name] = data
        prefix = '/'.join(name.split('/')[:2]) + '/'
        relative = name.removeprefix(prefix)
        old_record = f'"{relative}" :size {len(old)} :sha256 "{sha(old)}"'.encode()
        new_record = f'"{relative}" :size {len(data)} :sha256 "{sha(data)}"'.encode()
        for other in files:
            if other.startswith(prefix) and other.endswith(('.lisp', '.md', '.txt')):
                current = pending.get(other, files[other])
                updated = current.replace(old_record, new_record).replace(sha(old).encode(), sha(data).encode())
                if updated != current:
                    pending[other] = updated


def tampered(work, label, source, changes):
    files, manifest = unpack(source)
    reseal(files, changes(files))
    path = work / f'{label}.tar.gz'
    repack(path, files, manifest)
    return path


def assert_comparison(first, second, status, *diagnostics):
    result = subprocess.run([sys.executable, '-I', str(COMPARATOR), first, second],
                            capture_output=True, text=True)
    assert result.returncode == status and all(line in result.stdout for line in diagnostics), (
        result.stdout, result.stderr)
    return result.stdout


def lzw_encode(indices, minimum):
    clear = 1 << minimum
    table = {bytes([index]): index for index in range(clear)}
    size, following, current = minimum + 1, clear + 2, b''
    codes = [(clear, size)]
    for index in indices:
        candidate = current + bytes([index])
        if candidate in table:
            current = candidate
            continue
        codes.append((table[current], size))
        if following >= 1 << size and size < 12:
            size += 1
        table[candidate] = following
        following += 1
        if following == 4096:
            codes.append((clear, size))
            table = {bytes([index]): index for index in range(clear)}
            size, following = minimum + 1, clear + 2
        current = bytes([index])
    codes.append((table[current], size))
    if following >= 1 << size and size < 12:
        size += 1
    codes.append((clear + 1, size))
    bits = offset = 0
    for code, width in codes:
        bits |= code << offset
        offset += width
    data = bits.to_bytes((offset + 7) // 8, 'little')
    return b''.join(bytes([len(data[start:start + 255])]) + data[start:start + 255]
                    for start in range(0, len(data), 255)) + b'\0'


def image_block(left, top, width, height, indices, minimum):
    return (b'\x2c' + struct.pack('<HHHHB', left, top, width, height, 0) + bytes([minimum])
            + lzw_encode(indices, minimum))


def graphic_control(delay, disposal=1, transparent=None):
    flags = disposal << 2 | (transparent is not None)
    return b'\x21\xf9\x04' + struct.pack('<BHB', flags, delay, transparent or 0) + b'\0'


def synthetic_gif(width, height, colours, frames):
    header = b'GIF89a' + struct.pack('<HHBBB', width, height, 0x81, 0, 0) + colours
    return header + b''.join(graphic_control(delay) + image_block(0, 0, width, height, indices, 2)
                             for indices, delay in frames) + b';'


def gif_segments(data):
    flags = data[10]
    position = 13 + (3 * (2 << (flags & 7)) if flags & 0x80 else 0)
    segments = [data[:position]]
    while data[position] != 0x3B:
        start = position
        if data[position] == 0x21:
            position += 2
        else:
            assert not data[position + 9] & 0x80
            position += 11
        while data[position]:
            position += 1 + data[position]
        position += 1
        segments.append(data[start:position])
    assert data[position:] == b';'
    return segments + [b';']


def block_indices(segment):
    left, top, width, height = struct.unpack('<HHHH', segment[1:9])
    payload, _ = compare.sub_blocks(segment, 11)
    return (left, top, width, height), segment[10], compare.lzw_indices(payload, segment[10], width * height)


def test_capture_roster():
    fixture = compare.FIXTURE['xterm-420']
    still, animation = fixture['captures']
    png = {'path': 'still.png', 'poster': None, 'frames': 0}
    gif = {'path': 'animation.gif', 'poster': 'poster.png', 'frames': 41}
    complete = {still: [png], animation: [gif]}
    other = {still: [{**png, 'path': 'other.png'}],
             animation: [{**gif, 'path': 'other.gif', 'poster': 'other-poster.png'}]}
    pair = {'captures': [complete, other], 'snapshots': {still: ['default'], animation: ['default']},
            'files': ['still.png', 'animation.gif', 'poster.png', 'other.png', 'other.gif', 'other-poster.png']}
    compare.validate_captures(pair, fixture)
    for replay in (complete, {**other, animation: []}, {**other, animation: [{**other[animation][0], 'frames': 40}]}):
        try:
            compare.validate_captures({**pair, 'captures': [complete, replay]}, fixture)
        except ValueError:
            continue
        raise AssertionError('Incomplete capture roster accepted')


def test_record_projection():
    base = ('(run :id "R" :e2e (:instances ((:id "R/1/1" :e2e (:plan-hash "a1" :launch-sha256 "b1" '
            ':raw-config-hashes (("kitty.conf" "c0")) :semantic-config (:sha256 "d1" :raw-config-hashes '
            '(("raw-launch.lisp" "e1") ("kitty.conf" "c1")))))) :semantic-configs ((:raw-config-hashes '
            '(("raw-launch.lisp" "e1") ("kitty.conf" "c1"))))) :plan-hash "f1")\n'
            '(result :test "t" :ms 5 :tier 1 :observed (:ms 7) :io ((:direction :tx :ms 0 :octets #(1 2) '
            ':cleanup nil) (:direction :rx :ms 1 :octets #(3) :cleanup nil) (:direction :rx :ms 2 :octets #(4) '
            ':cleanup nil)) :evidence ((:kind :gif :sha256 "g1" :repeat (:hash "h1" :source-hash "s1") '
            ':animation (:frames 41 :duration-ms 4000 :distinct-frames 2 :status :change-seen) '
            ':capture (:elapsed-ms 3 :timestamps-ms (0 100))) (:kind :png :sha256 "p1" :repeat (:hash "q1") '
            ':capture (:elapsed-ms 9))))\n')

    def projected(text):
        return compare.project_record(text.encode(), collections.Counter())

    removed = collections.Counter()
    compare.project_record(base.encode(), removed)
    assert removed == collections.Counter({rule: 1 for rule in compare.RECORD_EXCLUSIONS} | {
        'result :io * :ms': 3, 'result :evidence * :capture :elapsed-ms': 2, compare.COALESCED: 1}), removed
    expected = projected(base)
    for old, new in (('"a1"', '"a2"'), ('"b1"', '"b2"'), ('"e1"', '"e2"'), (':ms 5', ':ms 6'),
                     (':ms 2 :octets', ':ms 9 :octets'), (':elapsed-ms 3', ':elapsed-ms 4'),
                     ('(0 100)', '(0 101)'), (':duration-ms 4000', ':duration-ms 4001'),
                     ('"g1"', '"g2"'), ('"h1"', '"h2"'),
                     ('#(3) :cleanup nil) (:direction :rx :ms 2 :octets #(4) :cleanup nil)', '#(3 4) :cleanup nil)')):
        assert old in base and projected(base.replace(old, new)) == expected, old
    for old, new in ((':plan-hash "f1"', ':plan-hash "f2"'), (':observed (:ms 7)', ':observed (:ms 8)'),
                     ('(0 100)', '(0)'), (':tier 1', ':tier 2'), ('#(4)', '#(5)'), ('#(1 2)', '#(1) :cleanup nil) (:direction :tx :ms 1 :octets #(2)'),
                     ('"c0"', '"c9"'), ('("kitty.conf" "c1"))))))', '("kitty.conf" "c2"))))))'), ('"p1"', '"p2"'), ('"q1"', '"q2"'), ('"s1"', '"s2"'),
                     (':distinct-frames 2', ':distinct-frames 3'), (':change-seen', ':no-change'),
                     ('(:direction :tx :ms 0 :octets #(1 2) :cleanup nil) (:direction :rx :ms 1 :octets #(3) :cleanup nil)',
                      '(:direction :rx :ms 1 :octets #(3) :cleanup nil) (:direction :tx :ms 0 :octets #(1 2) :cleanup nil)'),
                     (':cleanup nil)) :evidence', ':cleanup t)) :evidence')):
        assert base.count(old) == 1 and projected(base.replace(old, new)) != expected, old
    assert projected('(result :test "a" :ms 0)(result :test "b")') != projected(
        '(result :test "a")(result :test "b" :ms 0)')
    for broken in (base.replace('"e1")', '"e1" :extra t)'), base.replace(':ms 5', ":ms '5"), base.replace(':ms 5', ':ms #.5'), base + '(',
                   base.replace(':direction :tx', ':direction :tx :extra 1')):
        try:
            projected(broken)
        except ValueError:
            continue
        raise AssertionError(f'Unsupported record accepted: {broken[-60:]!r}')


def blink_samples(*lengths):
    return ''.join('ab'[i % 2] * length for i, length in enumerate(lengths))


def sampled_clock(epoch, shifts):
    times = [6 * t + shifts.get(t, 0) for t in range(41)]
    samples = ''.join('ab'[(t - epoch) % 87 >= 48] for t in times)
    return samples, [20 * t for t in times]


def test_animation_projection():
    colours = bytes([0, 0, 0, 205, 0, 0, 0, 205, 0, 229, 229, 229])
    off = bytes(12)
    on = bytes([0, 0, 0, 0, 0, 3, 3, 0, 0, 0, 0, 0])
    width, height, digests, loops = compare.gif_frames(synthetic_gif(4, 3, colours, [(off, 10), (on, 10)]))
    assert loops is None
    rgba = [b''.join(colours[3 * index:3 * index + 3] + b'\xff' for index in frame) for frame in (off, on)]
    assert (width, height, digests) == (4, 3, [sha(frame) for frame in rgba])

    def projection(frames, delay=10, times=None):
        return compare.animation_projection(synthetic_gif(4, 3, colours, [(frame, delay) for frame in frames]),
                                            len(frames), range(0, len(frames) * 100, 100) if times is None else times)

    sequence = [off, off, on, on, on, off, off, off, on, on]
    expected = projection(sequence)
    assert expected['distinct-frames'] == set(digests)
    assert compare.animations_match(expected, projection(sequence[3:] + sequence[:3], delay=7))
    assert compare.animations_match(expected, projection(sequence, delay=7))
    constant = projection([off] * len(sequence))
    assert compare.animations_match(constant, projection([off] * len(sequence), delay=7))
    assert not compare.animations_match(constant, projection([on] * len(sequence)))
    for key, value in {'width': 5, 'height': 4, 'frames': 11, 'loop-count': 0}.items():
        assert not compare.animations_match(expected, {**expected, key: value}), key

    changed = on[:1] + b'\x01' + on[2:]
    for frames in ([changed if frame == on else frame for frame in sequence],
                   [changed if index == 2 else frame for index, frame in enumerate(sequence)],
                   [off] * len(sequence)):
        assert not compare.animations_match(expected, projection(frames))

    assert compare.animations_match(expected, projection(sorted(sequence)))
    assert not compare.animations_match(expected, projection(sorted(sequence), times=range(0, 2000, 200)))

    states = {'a': off, 'b': on, 'c': changed}

    def blink(samples, times=None):
        return projection([states[state] for state in samples], times=times)

    alternating = blink(('ab' * 21)[:41])
    half_speed = blink(('aabb' * 11)[:41])
    assert all(lo <= hi for lo, hi in compare.dwell_intersections(alternating, half_speed).values())
    assert not compare.animations_match(alternating, half_speed)

    fast = blink('abba', [0, 10, 20, 100])
    touching = blink('abba', [0, 10, 112, 150])
    assert compare.animations_match(fast, touching)
    assert set(compare.dwell_intersections(fast, touching).values()) == {(101, 101), (0, None)}
    assert not compare.animations_match(fast, blink('abba', [0, 10, 113, 150]))

    release = (
        ('aabbbbbbaaaaaabbbbbbaaaaaaabbbbbaaaaaaabb', 'aaabbbbbbaaaaaabbbbbbaaaaaabbbbbbaaaaaabb'),
        ('aaabbbbbbaaaaaabbbbbbaaaaaabbbbbbaaaaaabb', 'aabbbbbbaaaaaaabbbbbbaaaaaabbbbbbaaaaaabb'),
    )
    for a, b in release:
        assert compare.animations_match(blink(a), blink(b)), (a, b)
        assert compare.animations_match(blink(b), blink(a)), (b, a)

    for cycle in ('aaaaaabbbbbb', 'aaaabbbbbbbb'):
        for frames, counts in ((41, {7, 8}), (11, {2, 3})):
            windows = [blink((cycle * 5)[phase:phase + frames]) for phase in range(len(cycle))]
            assert {len(window['runs']) for window in windows} == counts
            for i, first in enumerate(windows):
                for j, second in enumerate(windows):
                    assert compare.animations_match(first, second), (cycle, frames, i, j)

    for a_ticks, b_ticks, interval in ((10, 2, 1), (21, 4, 2), (40, 41, 2), (64, 65, 2)):
        period = a_ticks + b_ticks
        samples = {''.join('ab'[(t * interval + phase) % period >= a_ticks] for t in range(41))
                   for phase in range(period)}
        windows = [blink(sample) for sample in sorted(samples)]
        for first in windows:
            for second in windows:
                assert compare.animations_match(first, second), (a_ticks, b_ticks, first, second)

    def at_jittered_intervals(early):
        times = [100 * t - 25 * int(t in early) for t in range(41)]
        return blink(''.join('ab'[(t // 600) % 2] for t in times), times)

    jittered = [at_jittered_intervals(early)
                for early in ({6, 18, 30}, {12, 24, 36}, {6, 18, 36}, {12}, {6, 12})]
    for first in jittered:
        for second in jittered:
            assert compare.animations_match(first, second)

    regular = blink_samples(7, 7, 7, 7, 7, 6)
    irregular = blink_samples(7, 5, 7, 5, 6, 7, 4)
    for before, after, expected_match in (
            (irregular, irregular, True),
            (blink_samples(5, 5, 3, 5, 4, 5, 3, 5, 4, 2), blink_samples(4, 5, 3, 5, 4, 5, 3, 5, 4, 3), True),
            (regular, blink_samples(6, 6, 6, 6, 6, 6, 5), True),
            (regular, blink_samples(12, 7, 7, 7, 7, 1), False),
            (regular, blink_samples(1, 7, 7, 7, 7, 12), False),
            (regular, blink_samples(8, 7, 7, 7, 7, 5), True),
            (regular, blink_samples(9, 7, 7, 7, 7, 4), True),
            (blink_samples(6, 5), blink_samples(3, 6, 2), True),
            (blink_samples(2, 9), blink_samples(3, 6, 2), False)):
        assert len(before) == len(after)
        assert compare.animations_match(blink(before), blink(after)) == expected_match, (before, after)
        assert compare.animations_match(blink(after), blink(before)) == expected_match, (after, before)

    edge = blink_samples(9, 7, 7, 7, 7, 4)
    a, ta = sampled_clock(-10, {13: -2, 35: 2})
    b, tb = sampled_clock(2, {0: 2, 15: -2, 37: 2})
    assert (a, b) == (regular, edge)
    assert compare.animations_match(blink(a, ta), blink(b, tb))
    stalled = [100 * t + 30 * (t == 8) for t in range(41)]
    assert not compare.animations_match(blink(regular), blink(edge, stalled))
    assert not compare.animations_match(blink(regular), blink(regular, [t*200 for t in range(41)]))
    assert compare.animations_match(constant, {**constant, 'timestamps-ms': tuple(range(len(sequence)))})
    assert not compare.animations_match(blink(irregular), blink(irregular, range(0, 8200, 200)))

    baseline = release[0][1]
    gross_changes = {
        'period-halved': ('aaabbb' * 7)[:41],
        'period-doubled': (('a' * 12 + 'b' * 12) * 2)[:41],
        'regrouped': ''.join(sorted(baseline)),
        'long-run': 'a' + 'b' * 6 + 'a' * 6 + 'b' * 6 + 'a' * 9 + 'b' * 6 + 'a' * 6 + 'b',
        'phase-swap-extra-state': 'c' + baseline[1:].translate(str.maketrans('ab', 'ba')),
    }
    for label, samples in gross_changes.items():
        assert len(samples) == len(baseline)
        assert set(samples) == (set('abc') if label == 'phase-swap-extra-state' else set(baseline))
        assert not compare.animations_match(blink(baseline), blink(samples)), label
        assert not compare.animations_match(blink(samples), blink(baseline)), label

    assert not compare.animations_match(blink('abcabcabc'), blink('acbacbacb'))
    assert compare.animations_match(blink('aaaabbaabbaaaa'), blink('abbaabbaabbaaa'))
    assert compare.animations_match(blink('aaaabbbcccaa'), blink('bbbcccaaaaaa'))
    assert not compare.animations_match(blink('abcba'), blink('cbcba'))
    try:
        compare.animation_projection(synthetic_gif(4, 3, colours, [(frame, 10) for frame in sequence]), 41, range(41))
    except ValueError:
        pass
    else:
        raise AssertionError('Animation frame count mismatch accepted')


def test_synthetic_seal(work):
    archive = work / 'invalid-seal.tar.gz'
    files = {f'pairs/{job}/{name}': b'not a seal' for job in compare.FIXTURE for name in compare.SEALS}
    pairs = {job: {} for job in compare.FIXTURE}
    repack(archive, files, {'schema': 2, 'commit': '1' * 40, 'image_source': '/nix/store/' + 'a' * 32 + '-source',
                            'pairs': pairs})
    assert_comparison(archive, archive, 1, 'FAIL:')


def blink_variants(data):
    segments = gif_segments(data)
    images = [index for index, segment in enumerate(segments) if segment[:1] == b'\x2c']
    _, _, digests, _ = compare.gif_frames(data)
    off, on = digests[0], next(digest for digest in digests if digest != digests[0])
    switches = [images[frame] for frame in range(1, len(digests))
                if digests[frame] == on and digests[frame - 1] == off]
    assert len(switches) > 1 and len({segments[index] for index in switches}) == 1
    rectangle, minimum, indices = block_indices(segments[switches[0]])
    control = segments[switches[0] - 1]
    transparent = control[6] if control[3] & 1 else None
    colours = segments[0][13:]

    def rebuild(replacements):
        return b''.join(replacements.get(index, segment) for index, segment in enumerate(segments))

    def recoloured(position):
        for value in range(len(colours) // 3):
            if value != transparent and colours[3 * value:3 * value + 3] != colours[3 * indices[position]:3 * indices[position] + 3]:
                return image_block(*rectangle, indices[:position] + bytes([value]) + indices[position + 1:], minimum)

    for position in range(len(indices)):
        if indices[position] == transparent:
            continue
        block = recoloured(position)
        if block is None:
            continue
        everywhere = rebuild({index: block for index in switches})
        distinct = set(compare.gif_frames(everywhere)[2])
        if len(distinct) == 2 and off in distinct and on not in distinct:
            once = rebuild({switches[0]: block})
            assert len(set(compare.gif_frames(once)[2])) == 3
            break
    else:
        raise AssertionError('No blink pixel changes only the on frame')
    still = rebuild({index: segments[images[1] - 1] + segments[images[1]]
                     for index in images[2:]} | {index - 1: b'' for index in images[2:]})
    assert struct.unpack('<HH', segments[images[1]][5:9]) == (1, 1) and set(compare.gif_frames(still)[2]) == {off}
    retimed = rebuild({index: segment[:4] + b'\x07\x00' + segment[6:] for index, segment in enumerate(segments)
                       if segment[:2] == b'\x21\xf9'})
    finite = data.replace(b'NETSCAPE2.0\x03\x01\x00\x00', b'NETSCAPE2.0\x03\x01\x01\x00')
    assert finite != data
    transitions = {(digests[i-1], digests[i]): segments[index-1] + segments[index]
                   for i, index in enumerate(images) if i}

    def resample(*lengths):
        samples = [off if state == 'a' else on for state in blink_samples(*lengths)]
        assert len(samples) == len(digests)
        result = (b''.join(segments[:images[0]+1])
                  + b''.join(transitions[pair] for pair in zip(samples, samples[1:])) + b';')
        assert compare.gif_frames(result)[2] == samples
        return result

    return {'finite': finite, 'retimed': retimed, 'changed-pixel': everywhere, 'extra-frame': once,
            'missing-frame': still, 'regular': resample(7, 7, 7, 7, 7, 6), 'stall': resample(12, 7, 7, 7, 7, 1),
            'irregular': resample(7, 5, 7, 5, 6, 7, 4), 'edge': resample(9, 7, 7, 7, 7, 4),
            'faster': resample(6, 6, 6, 6, 6, 6, 5),
            'asymmetric': resample(10, 2, 10, 2, 10, 2, 5), 'shifted': resample(2, 2, 10, 2, 10, 2, 10, 2, 1)}


def test_artifact_controls(work, first, second):
    output = assert_comparison(first, second, 0, 'match under the rules below', 'Animations (shared clock):',
                               *compare.RECORD_EXCLUSIONS, compare.COALESCED, *compare.NOT_COMPARED)
    animations = [line for line in output.splitlines() if f'{BLINK}: 41 frames, 2 distinct' in line]
    assert len(animations) == 2 and all('runs ' in line and 'dwell intersections:' in line and '] ms' in line
                                        for line in animations), output
    print('\n'.join(animations), flush=True)
    files, manifest = unpack(second)
    blink = next(name for name in files if name.endswith(f'/1/8/captures/{BLINK}'))
    variants = blink_variants(files[blink])

    def retime_record(record, times):
        pattern = rb':timestamps-ms \([0-9]+(?: [0-9]+)*\)'
        previous, = re.findall(pattern, record)
        old_times = [int(t) for t in re.findall(rb'[0-9]+', previous)]
        duration = old_times[-1] - old_times[0]
        stamp = (':timestamps-ms (' + ' '.join(map(str, times)) + ')').encode()
        old_duration = f':duration-ms {duration} '.encode()
        assert record.count(old_duration) == 1
        return record.replace(previous, stamp).replace(
            old_duration, f':duration-ms {times[-1] - times[0]} '.encode())

    def variant(label, times=None, save_as=None):
        changes = {blink: variants[label]}
        if times is not None:
            record = 'pairs/xterm-420/run.lisp'
            changes[record] = retime_record(files[record], times)
        return tampered(work, save_as or label, second, lambda _: changes)

    assert_comparison(first, variant('retimed'), 0, 'PASS:')
    irregular = variant('irregular')
    assert_comparison(irregular, irregular, 0, 'PASS:', 'exact decoded sequence')
    regular = variant('regular')
    assert_comparison(regular, variant('stall'), 1, f'{BLINK}: differs')
    assert_comparison(variant('regular', list(range(0, 4100, 100)), 'uniform-regular'),
                      variant('faster', list(range(0, 4100, 100)), 'uniform-faster'), 0, 'PASS:')
    _, ta = sampled_clock(-10, {13: -2, 35: 2})
    _, tb = sampled_clock(2, {0: 2, 15: -2, 37: 2})
    timed = variant('regular', ta, 'clock-regular')
    assert_comparison(timed, variant('edge', tb, 'clock-edge'), 0, 'PASS:')
    assert_comparison(timed, variant('edge', [t + (500 if i >= 8 else 0) for i, t in enumerate(tb)], 'clock-stall'),
                      1, f'/1/8/captures/{BLINK}: differs')
    assert_comparison(timed, variant('regular', [2 * t for t in ta], 'clock-slow'),
                      1, f'/1/8/captures/{BLINK}: differs')
    assert_comparison(variant('asymmetric'), variant('shifted'), 0, 'PASS:')
    for label in ('finite', 'changed-pixel', 'extra-frame', 'missing-frame'):
        assert_comparison(first, variant(label), 1, f'{BLINK}: differs')

    repeat = 'pairs/xterm-420/run.lisp.repeat.lisp'
    slow_repeat = tampered(work, 'slow-repeat-clock', second, lambda current: {
        repeat: retime_record(current[repeat], list(range(0, 8200, 200)))})
    assert_comparison(second, slow_repeat, 1, f'/2/8/captures/{BLINK}: differs')

    name = 'pairs/xterm-420/run.lisp'
    peer = next(n for n in files if n.endswith(f'/2/8/captures/{BLINK}'))
    before = f':hash "{sha(files[peer])}"'.encode()
    assert files[name].count(before) == 1
    assert_comparison(first, tampered(work, 'wrong-peer', second, lambda _: {
        name: files[name].replace(before, f':hash "{sha(files[blink])}"'.encode())}),
        1, 'GIF digest does not identify its sealed replay capture')

    def reducer(current):
        name = 'pairs/xterm-420/run.lisp'
        old = b':distinct-frames 2 :changed-pixels 458 :window-changed-pixels 458 :status :change-seen'
        assert current[name].count(old) == 1
        return {name: current[name].replace(old, b':distinct-frames 1 :changed-pixels 0 '
                                                 b':window-changed-pixels 0 :status :no-change')}

    assert_comparison(first, tampered(work, 'reducer', second, reducer), 1, 'pairs/xterm-420/run.lisp: differs')

    def still(current):
        names = [name for name in current if name.endswith(f'/captures/{UNDERLINE}')]
        assert len(names) == 2
        return {name: current[name][:-20] + bytes([current[name][-20] ^ 1]) + current[name][-19:] for name in names}

    assert_comparison(first, tampered(work, 'still', second, still), 1, f'{UNDERLINE}: differs')
    for seal in sorted(compare.SEALS):
        name = f'pairs/xterm-420/{seal}'
        bad = work / f'invalid-{seal}.tar.gz'
        repack(bad, {**files, name: b'not a seal'}, manifest.copy())
        assert_comparison(first, bad, 1, 'Invalid sealed pair')
    bad = work / 'missing-capture.tar.gz'
    repack(bad, {key: value for key, value in files.items() if key != blink}, manifest.copy())
    assert_comparison(first, bad, 1, 'Invalid sealed pair')


def test_card_times():
    card = (b'- Run `X`, whole run, recorded 2026-11-23T19:30:33Z.\n'
            b'- Run `Y`, whole run, recorded 2026-11-23T19:31:42Z, level limit 2.\n'
            b'Recorded at 2026-11-23T19:30:33Z by hand\n')
    normalised, count = compare.CARD_RECORDED.subn(rb'\1PILOT-TIME\2', card)
    assert count == 2, count
    assert normalised == (b'- Run `X`, whole run, recorded PILOT-TIME.\n'
                          b'- Run `Y`, whole run, recorded PILOT-TIME, level limit 2.\n'
                          b'Recorded at 2026-11-23T19:30:33Z by hand\n'), normalised


work = Path(sys.argv[1])
test_card_times()
test_capture_roster()
test_record_projection()
test_animation_projection()
test_synthetic_seal(work)
if len(sys.argv) == 4:
    test_artifact_controls(work, *sys.argv[2:])
print('OCI comparator controls passed')
