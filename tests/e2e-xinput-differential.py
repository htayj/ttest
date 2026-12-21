import argparse
import contextlib
import ctypes
import hashlib
import json
import math
import os
from pathlib import Path
import re
import select
import shutil
import struct
import subprocess
import sys
import time
import zlib


def wait_for(check):
    deadline = time.monotonic() + 5
    while time.monotonic() < deadline:
        if value := check():
            return value
        time.sleep(0.005)
    raise TimeoutError('receiver event deadline')


@contextlib.contextmanager
def process(argv, **kwargs):
    with subprocess.Popen(argv, text=True, **kwargs) as child:
        try:
            yield child
        finally:
            child.terminate()


def run(argv):
    return subprocess.check_output(argv, text=True, timeout=5)


def compare(directory, keys):
    with contextlib.ExitStack() as stack:
        def receiver(name):
            path = directory / (name + '.events')
            stream = stack.enter_context(path.open('x'))
            stack.enter_context(process(['ttest-e2e-xevent', name], stdout=stream))
            return path, wait_for(lambda: re.search(r'\(:ready (\d+)\)', path.read_text()))[1]

        log, window = receiver('Probe')
        _, sink = receiver('Sink')
        run(['xdotool', 'windowfocus', '--sync', sink])
        trace = directory / 'keycodes'
        stream = stack.enter_context(trace.open('x'))
        stack.enter_context(process(['stdbuf', '-oL', 'xev', '-id', window, '-event', 'keyboard', '-event', 'focus', '-event', 'property'], stdout=stream))
        helper = stack.enter_context(process(['ttest-e2e-xinput'], stdin=subprocess.PIPE, stdout=subprocess.PIPE))
        def observer_ready():
            run(['xprop', '-id', window, '-f', 'TTEST_READY', '8s', '-set', 'TTEST_READY', 'ready'])
            return 'PropertyNotify event' in trace.read_text()

        wait_for(observer_ready)
        for count, lane in enumerate(('xdotool', 'helper'), 1):
            run(['xdotool', 'windowfocus', '--sync', window])
            wait_for(lambda: trace.read_text().count('FocusIn event') == count)
            for key in keys:
                for direction in ('down', 'up'):
                    if lane == 'xdotool':
                        run(['xdotool', 'key' + direction, key])
                    else:
                        helper.stdin.write(f'key {direction} {key}\n')
                        helper.stdin.flush()
                        assert helper.stdout.readline() == 'ok\n', (direction, key)
            run(['xdotool', 'windowfocus', '--sync', sink])
            wait_for(lambda: trace.read_text().count('FocusOut event') >= count)
            wait_for(lambda: log.read_text().count('(:focus :event :out') >= count)
            assert ':keys-held 0' in run(['ttest-e2e-xevent', '--state'])
        events = re.findall(r'(\(:focus :event :in.*?\(:focus :event :out[^\n]*)', log.read_text(), re.S)
        assert len(events) == 2
        ref, candidate = [e.splitlines() for e in events]
        assert keys and len(ref) == 2 * len(keys) + 2
        def comparable(rows):
            previous = None
            for row in rows:
                if row.startswith('(:key '):
                    match = re.fullmatch(r'(.+) :time (\d+)\)', row)
                    assert match, row
                    timestamp = int(match[2])
                    assert 0 <= timestamp < 2**32
                    assert previous is None or (timestamp - previous) % 2**32 < 2**31
                    previous = timestamp
                    row = match[1] + ')'
                yield row

        for i, (a, b) in enumerate(zip(comparable(ref), comparable(candidate), strict=True)):
            assert a == b, (i, a, b)
        sections = re.findall('FocusIn event(.*?)FocusOut event', trace.read_text(), re.S)
        assert len(sections) == 2
        raw = [re.findall(r'(Key(?:Press|Release)) event[^\n]*\n[^\n]*\n\s*state (0x[0-9a-f]+), keycode (\d+)', t) for t in sections]
        for rows in raw:
            assert len(rows) == 3 * len(keys)
            for key, before, press, release in zip(keys, rows[::3], rows[1::3], rows[2::3], strict=True):
                assert (before[0], press[0], release[0]) == ('KeyRelease', 'KeyPress', 'KeyRelease'), key
                assert before[2] == press[2] == release[2], key
        assert raw[0] == raw[1], 'receiver keycodes or modifier states differ'
        print(f'{len(keys)} catalog keysyms, {len(raw[0])} raw key events and {len(ref)} receiver records identical')


def libraries():
    helper = shutil.which('ttest-e2e-xinput')
    found = dict(re.findall(r'^\s*(lib(?:X11|Xtst)\.so\.6) => (\S+)', run(['ldd', helper]), re.M))
    return ctypes.CDLL(found['libX11.so.6']), ctypes.CDLL(found['libXtst.so.6'])


class InterceptData(ctypes.Structure):
    _fields_ = [('id_base', ctypes.c_ulong), ('server_time', ctypes.c_ulong), ('client_seq', ctypes.c_ulong),
                ('category', ctypes.c_int), ('client_swapped', ctypes.c_int),
                ('data', ctypes.POINTER(ctypes.c_ubyte)), ('data_len', ctypes.c_ulong)]


class ClassHint(ctypes.Structure):
    _fields_ = [('res_name', ctypes.c_char_p), ('res_class', ctypes.c_char_p)]


RECORD_CALLBACK = ctypes.CFUNCTYPE(None, ctypes.c_void_p, ctypes.POINTER(InterceptData))
X_CHANGE_PROPERTY, X_GET_IMAGE = 18, 73


def bind(x11, xtst):
    D = P = ctypes.c_void_p
    W = UL = ctypes.c_ulong
    I, U, L = ctypes.c_int, ctypes.c_uint, ctypes.c_long
    signatures = {
        'XOpenDisplay': ([ctypes.c_char_p], D), 'XDefaultScreen': ([D], I), 'XRootWindow': ([D, I], W),
        'XDefaultVisual': ([D, I], P), 'XDefaultDepth': ([D, I], I), 'XConnectionNumber': ([D], I),
        'XCreateSimpleWindow': ([D, W, I, I, U, U, U, UL, UL], W), 'XSelectInput': ([D, W, L], I),
        'XSetClassHint': ([D, W, ctypes.POINTER(ClassHint)], I), 'XInternAtom': ([D, ctypes.c_char_p, I], UL),
        'XChangeProperty': ([D, W, UL, UL, I, I, P, I], I), 'XMapWindow': ([D, W], I), 'XUnmapWindow': ([D, W], I),
        'XDestroyWindow': ([D, W], I), 'XResizeWindow': ([D, W, U, U], I), 'XNextEvent': ([D, P], I),
        'XSync': ([D, I], I),
        'XCreatePixmap': ([D, W, U, U, U], W), 'XCreateGC': ([D, W, UL, P], P),
        'XCreateImage': ([D, P, U, I, I, P, U, U, I, I], P), 'XPutImage': ([D, W, P, P, I, I, I, I, U, U], I),
        'XCopyArea': ([D, W, W, P, I, I, U, U, I, I], I),
    }
    for name, (args, result) in signatures.items():
        function = getattr(x11, name)
        function.argtypes, function.restype = args, result
    for name, args, result in (('XRecordAllocRange', [], P),
                               ('XRecordCreateContext', [D, I, ctypes.POINTER(UL), I, ctypes.POINTER(P), I], UL),
                               ('XRecordEnableContextAsync', [D, UL, RECORD_CALLBACK, P], I),
                               ('XRecordProcessReplies', [D], None),
                               ('XRecordFreeData', [ctypes.POINTER(InterceptData)], None)):
        function = getattr(xtst, name)
        function.argtypes, function.restype = args, result


def source(spec_path):
    spec = json.loads(Path(spec_path).read_text())
    x11, xtst = libraries()
    bind(x11, xtst)
    control, data = x11.XOpenDisplay(None), x11.XOpenDisplay(None)
    assert control and data
    screen = x11.XDefaultScreen(control)
    root, visual = x11.XRootWindow(control, screen), x11.XDefaultVisual(control, screen)
    assert x11.XDefaultDepth(control, screen) == 24
    cardinal, pid_atom = 6, x11.XInternAtom(control, b'_NET_WM_PID', 0)
    marker = x11.XInternAtom(control, b'TTEST_SETTLE_FRAME', 0)

    def window(x, y, width, height, pid=True, hint=True, mapped=True):
        id = x11.XCreateSimpleWindow(control, root, x, y, width, height, 0, 0, 0x202020)
        x11.XSelectInput(control, id, (1 << 15) | (1 << 17))
        if hint:
            x11.XSetClassHint(control, id, ctypes.byref(ClassHint(b'ttestsettle', b'TtestSettle')))
        if pid:
            value = ctypes.c_ulong(os.getpid())
            x11.XChangeProperty(control, id, pid_atom, cardinal, 32, 0, ctypes.byref(value), 1)
        if mapped:
            x11.XMapWindow(control, id)
            event = ctypes.create_string_buffer(192)
            while struct.unpack_from('i', event.raw)[0] != 12:
                x11.XNextEvent(control, event)
        x11.XSync(control, 0)
        return id

    if spec['kind'] == 'identity':
        ids = {'ok': window(40, 40, 64, 48), 'nopid': window(140, 40, 64, 48, pid=False),
               'noclass': window(240, 40, 64, 48, hint=False), 'unmapped': window(340, 40, 64, 48, mapped=False),
               'destroyed': window(440, 40, 64, 48)}
        x11.XDestroyWindow(control, ids['destroyed'])
        x11.XSync(control, 0)
        print(json.dumps({'pid': os.getpid(), 'windows': ids}), flush=True)
        for line in sys.stdin:
            command, name = line.split()
            getattr(x11, {'unmap': 'XUnmapWindow', 'map': 'XMapWindow'}[command])(control, ids[name])
            x11.XSync(control, 0)
            print('ok', flush=True)
        return

    width, height, (ox, oy) = spec['width'], spec['height'], spec['offset']
    target = window(spec['x'], spec['y'], width + ox + 7, height + oy + 5)
    gc = x11.XCreateGC(control, target, 0, None)
    keep, pixmaps = [], []
    for file in spec['contents']:
        rgba = Path(file).read_bytes()
        assert len(rgba) == width * height * 4
        bgrx = bytearray(len(rgba))
        bgrx[0::4], bgrx[1::4], bgrx[2::4] = rgba[2::4], rgba[1::4], rgba[0::4]
        buffer = ctypes.create_string_buffer(bytes(bgrx), len(bgrx))
        keep.append(buffer)
        image = x11.XCreateImage(control, visual, 24, 2, 0, ctypes.cast(buffer, ctypes.c_void_p), width, height, 32, 0)
        pixmap = x11.XCreatePixmap(control, target, width, height, 24)
        x11.XPutImage(control, pixmap, gc, image, 0, 0, 0, 0, width, height)
        pixmaps.append(pixmap)
    schedule, cycle = spec['schedule'], spec['cycle']
    state = {'current': None, 'seen': [], 'pending': [], 'gone': False}

    def show(frame):
        entry = schedule[frame % len(schedule)] if cycle else schedule[min(frame, len(schedule) - 1)]
        if state['gone']:
            return
        if entry in ('destroy', 'unmap', 'shrink'):
            if entry == 'shrink':
                x11.XResizeWindow(control, target, width // 2, height // 2)
            else:
                (x11.XDestroyWindow if entry == 'destroy' else x11.XUnmapWindow)(control, target)
            state['gone'] = True
        else:
            if entry in ('reclass', 'restore'):
                hint = ClassHint(b'renamed', b'Renamed') if entry == 'reclass' else ClassHint(b'ttestsettle', b'TtestSettle')
                x11.XSetClassHint(control, target, ctypes.byref(hint))
                entry = 0
            x11.XCopyArea(control, pixmaps[entry], target, gc, 0, 0, width, height, ox, oy)
            value = ctypes.c_ulong(frame)
            x11.XChangeProperty(control, target, marker, cardinal, 32, 0, ctypes.byref(value), 1)
        x11.XSync(control, 0)

    @RECORD_CALLBACK
    def intercept(closure, pointer):
        record = pointer.contents
        if record.category == 1 and record.data_len:
            raw = ctypes.string_at(record.data, record.data_len * 4)
            if raw[0] == X_CHANGE_PROPERTY and len(raw) >= 28 and struct.unpack_from('<II', raw, 4) == (target, marker):
                state['current'] = struct.unpack_from('<I', raw, 24)[0]
            elif raw[0] == X_GET_IMAGE and len(raw) >= 8 and struct.unpack_from('<I', raw, 4)[0] == target:
                state['seen'].append(state['current'])
                state['pending'].append(len(state['seen']))
        xtst.XRecordFreeData(pointer)

    ranges = (ctypes.c_void_p * 2)(xtst.XRecordAllocRange(), xtst.XRecordAllocRange())
    for pointer, request in zip(ranges, (X_CHANGE_PROPERTY, X_GET_IMAGE)):
        ctypes.memmove(pointer, bytes([request, request]), 2)
    clients = ctypes.c_ulong(3)
    context = xtst.XRecordCreateContext(control, 0, ctypes.byref(clients), 1, ranges, 2)
    x11.XSync(control, 0)
    assert context and xtst.XRecordEnableContextAsync(data, context, intercept, None)
    fd = x11.XConnectionNumber(data)

    def pump(timeout):
        select.select([fd], [], [], timeout)
        xtst.XRecordProcessReplies(data)
        while state['pending']:
            show(state['pending'].pop(0))

    show(0)
    deadline = time.monotonic() + 5
    while state['current'] != 0:
        assert time.monotonic() < deadline, 'recorded marker missing'
        pump(0.01)
    print(json.dumps({'window': target, 'pid': os.getpid()}), flush=True)
    while True:
        readable = select.select([sys.stdin, fd], [], [], 0.05)[0]
        pump(0)
        if sys.stdin in readable:
            line = sys.stdin.readline()
            if not line:
                return
            expected = int(line.split()[1])
            deadline = time.monotonic() + 2
            while len(state['seen']) < expected and time.monotonic() < deadline:
                pump(0.01)
            quiet = time.monotonic() + 0.1
            while time.monotonic() < quiet:
                pump(0.01)
            print(json.dumps({'seen': state['seen']}), flush=True)


def png_rgba(path):
    data = Path(path).read_bytes()
    assert data[:8] == b'\x89PNG\r\n\x1a\n', path
    position, idat, header = 8, b'', None
    while position < len(data):
        length, kind = struct.unpack_from('>I4s', data, position)
        body = data[position + 8:position + 8 + length]
        position += 12 + length
        if kind == b'IHDR':
            header = struct.unpack('>IIBBBBB', body)
        elif kind == b'IDAT':
            idat += body
        elif kind == b'IEND':
            break
    width, height, depth, color, _, _, interlace = header
    assert depth == 8 and color in (0, 2, 6) and interlace == 0, (path, header)
    channels = {0: 1, 2: 3, 6: 4}[color]
    stride = width * channels
    raw = zlib.decompress(idat)
    assert len(raw) == height * (stride + 1)
    previous, out = bytearray(stride), bytearray()
    for row in range(height):
        kind = raw[row * (stride + 1)]
        line = bytearray(raw[row * (stride + 1) + 1:(row + 1) * (stride + 1)])
        if kind == 2:
            line = bytearray((x + y) & 255 for x, y in zip(line, previous))
        elif kind:
            for i in range(stride):
                a = line[i - channels] if i >= channels else 0
                b = previous[i]
                c = previous[i - channels] if i >= channels else 0
                if kind == 1:
                    predictor = a
                elif kind == 3:
                    predictor = (a + b) // 2
                else:
                    p = a + b - c
                    pa, pb, pc = abs(p - a), abs(p - b), abs(p - c)
                    predictor = a if pa <= pb and pa <= pc else b if pb <= pc else c
                line[i] = (line[i] + predictor) & 255
        if channels == 4:
            out += line
        else:
            expanded = bytearray(width * 4)
            for i in range(3):
                expanded[i::4] = line if channels == 1 else line[i::3]
            expanded[3::4] = b'\xff' * width
            out += expanded
        previous = line
    return bytes(out), width, height


class Helper:
    def __init__(self, argv, frame):
        self.frame = frame
        self.child = subprocess.Popen(argv + [str(frame)], stdin=subprocess.PIPE, stdout=subprocess.PIPE, text=True)

    def ask(self, *args):
        self.child.stdin.write(' '.join(map(str, args)) + '\n')
        self.child.stdin.flush()
        line = self.child.stdout.readline()
        if not line:
            raise EOFError(self.child.wait(timeout=5))
        return line.strip()

    def close(self):
        if self.child.poll() is not None:
            return False, self.child.returncode
        assert self.ask('xkb-root')
        self.child.stdin.close()
        return True, self.child.wait(timeout=5)


def old_path(helper, window, pid, name, crop):
    start = time.monotonic()
    deadline, previous, equal, attempts = start + 2, None, 0, 0
    while True:
        attempts += 1
        if not (helper.ask('winpid', window) == str(pid) and helper.ask('class', window, name) == 'yes'
                and helper.ask('viewable', window) == 'yes'):
            return {'verdict': 'window', 'frames': attempts - 1}
        if time.monotonic() >= deadline:
            return {'verdict': 'unstable', 'frames': attempts - 1}
        try:
            digest = helper.ask('capture', window, *crop)
        except EOFError:
            return {'verdict': 'helper-exit', 'frames': attempts - 1}
        if time.monotonic() > deadline:
            helper.frame.unlink()
            return {'verdict': 'unstable', 'frames': attempts}
        equal, previous = (equal + 1 if digest == previous else 1), digest
        if equal >= 3 and time.monotonic() - start >= 0.2:
            return {'verdict': 'stable', 'digest': digest, 'frames': attempts, 'ms': (time.monotonic() - start) * 1000}
        helper.frame.unlink()
        if time.monotonic() >= deadline:
            return {'verdict': 'unstable', 'frames': attempts}
        time.sleep(0.05)


def new_path(helper, window, pid, name, crop, command='capture-stable'):
    start = time.monotonic()
    deadline = start + 2
    if helper.ask('check-window', window, pid, name) != 'yes':
        return {'verdict': 'window', 'frames': 0}
    reply = helper.ask(command, window, *crop, math.floor((deadline - time.monotonic()) * 1000), pid, name).split()
    assert len(reply) == 2 and reply[1].isdigit(), reply
    after = helper.ask('check-window', window, pid, name)
    if re.fullmatch('[0-9a-f]{64}', reply[0]):
        assert int(reply[1]) >= 3
        if after != 'yes':
            helper.frame.unlink()
            return {'verdict': 'window', 'frames': int(reply[1]), 'after': after}
        return {'verdict': 'stable', 'digest': reply[0], 'frames': int(reply[1]), 'ms': (time.monotonic() - start) * 1000}
    assert reply[0] in ('window', 'unstable'), reply
    return {'verdict': reply[0], 'frames': int(reply[1]), 'after': after}


def frame_lock_settle(schedule):
    last = max(i for i in range(len(schedule)) if i == 0 or schedule[i] != schedule[i - 1])
    return last + 3 if last >= 2 else None


def capture_lane(directory, script, scenario, lane, helper_argv):
    work = directory / scenario['name'] / lane
    work.mkdir(parents=True)
    spec = {'kind': 'capture', 'x': 1000, 'y': 600, 'width': scenario['width'], 'height': scenario['height'],
            'offset': [3, 5], 'contents': scenario['contents'], 'schedule': scenario['schedule'],
            'cycle': scenario.get('cycle', False)}
    (work / 'spec.json').write_text(json.dumps(spec))
    crop = (3, 5, scenario['width'], scenario['height'])
    with subprocess.Popen([sys.executable, '-I', script, '--source', str(work / 'spec.json')],
                          stdin=subprocess.PIPE, stdout=subprocess.PIPE, text=True) as child:
        try:
            ready = json.loads(child.stdout.readline())
            helper = Helper(helper_argv, work / '.xinput-frame')
            args = (helper, ready['window'], ready['pid'], 'TTESTSETTLE', crop)
            if lane.endswith('old-protocol'):
                result = old_path(*args)
            else:
                result = new_path(*args, command='capture-compact' if lane == 'compact' else 'capture-stable')
            result['helper-alive'], result['helper-exit'] = helper.close()
            child.stdin.write(f"report {result['frames']}\n")
            child.stdin.flush()
            seen = json.loads(child.stdout.readline())['seen']
        finally:
            child.stdin.close()
            child.wait(timeout=10)
    schedule = scenario['schedule']
    result['seen'] = [schedule[f % len(schedule)] if spec['cycle'] else schedule[min(f, len(schedule) - 1)] for f in seen]
    assert len(seen) == result['frames'], (lane, len(seen), result)
    assert seen == list(range(len(seen))), (lane, 'a frame saw stale or skipped content', seen)
    if result['verdict'] == 'stable':
        settled = work / 'settled.png'
        (work / '.xinput-frame').rename(settled)
        pixels, w, h = png_rgba(settled)
        assert (w, h) == crop[2:]
        assert pixels == Path(scenario['contents'][result['seen'][-1]]).read_bytes(), (lane, 'settled PNG is not the frame shown')
        assert hashlib.sha256(pixels).hexdigest() == result['digest'], lane
        result['png-sha256'] = hashlib.sha256(settled.read_bytes()).hexdigest()
    else:
        assert not (work / '.xinput-frame').exists(), (lane, 'failed capture left a frame behind')
    return result


def capture_differential(directory, script, recorded, reference):
    width, height = 120, 72
    synthetic = directory / 'synthetic'
    synthetic.mkdir()

    def pattern(name, function):
        path = synthetic / (name + '.rgba')
        path.write_bytes(b''.join(bytes(function(x, y)) + b'\xff' for y in range(height) for x in range(width)))
        return str(path)

    a = pattern('a', lambda x, y: ((x * 2) & 255, (y * 3) & 255, (x ^ y) & 255))
    b = pattern('b', lambda x, y: (255 - ((x * 2) & 255), (y * 7) & 255, 40))
    c = pattern('c', lambda x, y: (10, 10, 10) if (x // 8 + y // 16) % 2 else (230, 230, 230))
    nudged = bytearray(Path(a).read_bytes())
    nudged[(37 * width + 61) * 4 + 1] ^= 1
    a1 = synthetic / 'a1.rgba'
    a1.write_bytes(bytes(nudged))
    real, sizes = [], set()
    for i, png in enumerate(recorded):
        pixels, w, h = png_rgba(png)
        path = directory / f'recorded-{i}.rgba'
        path.write_bytes(pixels)
        real.append(str(path))
        sizes.add((w, h))
    assert len(real) >= 4 and len(sizes) == 1, sizes
    assert len({Path(p).read_bytes() for p in real}) == len(real), 'recorded inputs are not distinct'
    rw, rh = sizes.pop()
    scenarios = [
        {'name': 'synthetic-static', 'contents': [a], 'schedule': [0]},
        {'name': 'synthetic-early-changes', 'contents': [a, b, c], 'schedule': [0, 1, 2]},
        {'name': 'synthetic-late-change', 'contents': [a, b], 'schedule': [0, 0, 0, 1]},
        {'name': 'synthetic-late-one-level', 'contents': [a, str(a1)], 'schedule': [0, 0, 0, 1]},
        {'name': 'synthetic-never-settles', 'contents': [a, b], 'schedule': [0, 1], 'cycle': True},
        {'name': 'synthetic-disappears', 'contents': [a], 'schedule': [0, 0, 'destroy']},
        {'name': 'synthetic-unmapped', 'contents': [a], 'schedule': [0, 0, 0, 'unmap']},
        {'name': 'recorded-changes', 'contents': real[:3], 'schedule': [0, 1, 2], 'width': rw, 'height': rh},
        {'name': 'recorded-late-change', 'contents': real[2:4], 'schedule': [0, 0, 0, 1], 'width': rw, 'height': rh},
        {'name': 'recorded-static', 'contents': real[3:4], 'schedule': [0], 'width': rw, 'height': rh},
        {'name': 'synthetic-identity-changes', 'contents': [a], 'schedule': [0, 0, 'reclass']},
        {'name': 'synthetic-identity-restored', 'contents': [a], 'schedule': [0, 0, 'reclass', 'restore', 0]},
        {'name': 'synthetic-shrinks', 'contents': [a], 'schedule': [0, 0, 'shrink']},
    ]
    lanes = [('new-binary-old-protocol', ['ttest-e2e-xinput']), ('new-binary-new-protocol', ['ttest-e2e-xinput'])]
    if reference:
        lanes.insert(0, ('reference-binary-old-protocol', [reference]))
    report = {}
    for scenario in scenarios:
        scenario.setdefault('width', width)
        scenario.setdefault('height', height)
        results = {lane: capture_lane(directory, script, scenario, lane, argv) for lane, argv in lanes}
        report[scenario['name']] = results
        new = results['new-binary-new-protocol']
        schedule = scenario['schedule']
        locked = None if scenario.get('cycle') or not all(isinstance(s, int) for s in schedule) else frame_lock_settle(schedule)
        summary = {lane: (r['verdict'], r['frames'], round(r.get('ms', 0))) for lane, r in results.items()}
        old = [r for lane, r in results.items() if lane.endswith('old-protocol')]
        if scenario['name'] == 'synthetic-shrinks':
            assert all((r['verdict'], r['frames'], r['helper-alive'], r['helper-exit']) == ('helper-exit', 2, False, 74)
                       for r in old), summary
            assert (new['verdict'], new['frames'], new['after'], new['helper-alive'], new['helper-exit']) == \
                ('window', 2, 'yes', True, 0), new
            print(scenario['name'], summary)
            continue
        for lane, result in results.items():
            assert result['helper-alive'] and result['helper-exit'] == 0, (scenario['name'], lane, result)
            assert result['verdict'] == new['verdict'], (scenario['name'], lane, result['verdict'], new['verdict'])
            if new['verdict'] == 'stable':
                assert (result['digest'], result['png-sha256'], result['seen'][-1]) == \
                    (new['digest'], new['png-sha256'], new['seen'][-1]), (scenario['name'], lane)
                if locked:
                    assert result['frames'] == new['frames'] == locked, (scenario['name'], lane, result['frames'], new['frames'])
                else:
                    assert result['frames'] == new['frames'] and result['frames'] in (4, 5), (scenario['name'], lane, result['frames'])
            elif new['verdict'] == 'window':
                gone = next(i for i, s in enumerate(schedule) if isinstance(s, str))
                assert result['frames'] == new['frames'] == gone, (scenario['name'], lane, result['frames'], new['frames'])
            else:
                assert all(x != y for x, y in zip(result['seen'], result['seen'][1:])), (scenario['name'], lane)
                assert result['frames'] >= 20, (scenario['name'], lane, result['frames'])
        if new['verdict'] == 'window':
            assert new['after'] == 'no', new
        if new['verdict'] == 'unstable':
            assert new['after'] == 'yes', new
        expected = {'synthetic-never-settles': 'unstable', 'synthetic-disappears': 'window',
                    'synthetic-identity-changes': 'window', 'synthetic-identity-restored': 'window',
                    'synthetic-unmapped': 'window'}.get(scenario['name'], 'stable')
        assert new['verdict'] == expected, (scenario['name'], new)
        if scenario['name'].endswith('late-change') or scenario['name'].endswith('late-one-level'):
            assert new['seen'][-1] == 1, (scenario['name'], new)
        print(scenario['name'], summary)
    # Exercise all 256 sample values. A single different channel in the
    # very last pixel must preserve the full original colour PNG.
    ramp = pattern('gray', lambda x, y: ((x + width * y) % 256,) * 3)
    tint = synthetic / 'tint.rgba'
    tinted = bytearray(Path(ramp).read_bytes())
    tinted[-2] ^= 1
    tint.write_bytes(tinted)
    for name, content, color in [('gray', ramp, 0), ('tint', str(tint), 6)]:
        scene = dict(name=name, contents=[content], schedule=[0], width=width, height=height)
        trials = {lane: capture_lane(directory, script, scene, lane, ['ttest-e2e-xinput'])
                  for lane in ('regular', 'compact')}
        full, compact = trials['regular'], trials['compact']
        assert full['verdict'] == compact['verdict'] == 'stable'
        assert full['digest'] == compact['digest']
        png = directory / name / 'compact' / 'settled.png'
        assert png.read_bytes()[25] == color
        if color:
            assert full['png-sha256'] == compact['png-sha256']
        else:
            assert png.stat().st_size < (directory / name / 'regular' / 'settled.png').stat().st_size
        report[name] = trials
    (directory / 'capture-differential.json').write_text(json.dumps(report, indent=1, sort_keys=True))
    return report


def identity_differential(directory, script, reference):
    spec = directory / 'identity.json'
    spec.write_text(json.dumps({'kind': 'identity'}))
    with subprocess.Popen([sys.executable, '-I', script, '--source', str(spec)],
                          stdin=subprocess.PIPE, stdout=subprocess.PIPE, text=True) as child:
        try:
            ready = json.loads(child.stdout.readline())
            pid, ids = ready['pid'], ready['windows']
            argvs = {'new-binary': ['ttest-e2e-xinput']}
            if reference:
                argvs['reference-binary'] = [reference]
            helpers = {lane: Helper(argv, directory / f'identity-{lane}.frame') for lane, argv in argvs.items()}
            rows, yes = 0, 0
            for phase in (None, ('map', 'unmapped'), ('unmap', 'ok')):
                if phase:
                    child.stdin.write(' '.join(phase) + '\n')
                    child.stdin.flush()
                    assert child.stdout.readline() == 'ok\n'
                for window in ('ok', 'nopid', 'noclass', 'unmapped', 'destroyed'):
                    for owner in (pid, pid + 1):
                        for name in ('TtestSettle', 'ttestsettle', 'TTESTSETTLE', 'Other'):
                            id = ids[window]
                            answers = [helper.ask('winpid', id) == str(owner) and helper.ask('class', id, name) == 'yes'
                                       and helper.ask('viewable', id) == 'yes' for helper in helpers.values()]
                            answers.append(helpers['new-binary'].ask('check-window', id, owner, name) == 'yes')
                            assert len(set(answers)) == 1, (phase, window, owner, name, answers)
                            rows += 1
                            yes += answers[0]
            assert yes == 12, yes
            for lane, helper in helpers.items():
                assert helper.close() == (True, 0), lane
            zero = Helper(['ttest-e2e-xinput'], directory / 'identity-zero.frame')
            try:
                zero.ask('check-window', ids['ok'], 0, 'TtestSettle')
                raise AssertionError('pid 0 was accepted')
            except EOFError as exit:
                assert exit.args[0] == 74, exit.args
        finally:
            child.stdin.close()
            child.wait(timeout=10)
    print(f'check-window: {rows} identity rows agree with winpid/class/viewable ({yes} yes)')


def recorded_inputs(root):
    chosen = []
    for subject in ('xterm-420', 'kitty', 'foot', 'alacritty'):
        files = sorted((root / 'results' / subject / 'pairs').glob('*/*.evidence/*/1/*/captures/*--demo.png'))
        assert files, subject
        chosen.append(files[0])
    return chosen


if __name__ == '__main__':
    if sys.argv[1:2] == ['--source']:
        source(sys.argv[2])
        sys.exit(0)
    parser = argparse.ArgumentParser()
    parser.add_argument('directory', type=Path)
    parser.add_argument('--reference-helper')
    parser.add_argument('--skip-keys', action='store_true')
    parser.add_argument('--recorded', nargs='*', type=Path)
    options = parser.parse_args()
    display = int(os.environ['DISPLAY'].removeprefix(':'))
    assert int(os.environ['TTEST_E2E_DISPLAY_MIN']) <= display <= int(os.environ['TTEST_E2E_DISPLAY_MAX'])
    script = str(Path(__file__).resolve())
    options.directory.mkdir(parents=True, exist_ok=True)
    identity_differential(options.directory, script, options.reference_helper)
    recorded = options.recorded or recorded_inputs(Path.cwd())
    print('recorded inputs:', *recorded)
    capture_differential(options.directory, script, recorded, options.reference_helper)
    if not options.skip_keys:
        keys = subprocess.check_output(['sbcl', '--noinform', '--non-interactive', '--eval', '(require :asdf)',
                                        '--eval', '(asdf:load-asd (truename "ttest.asd"))', '--eval', '(asdf:load-system :ttest/e2e)',
                                        '--eval', '(dolist (k ttest::*original-input-keys*) (let ((d (ttest::e2e-x11-key-designation k))) (when d (format t "KEY ~A~%" (first d)))))'], text=True)
        compare(options.directory, [line[4:] for line in keys.splitlines() if line.startswith('KEY ')])
