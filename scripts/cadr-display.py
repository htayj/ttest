import contextlib
import hashlib
import os
from pathlib import Path
import re
import runpy
import secrets
import socket
import struct
import subprocess
import time


READER = runpy.run_path(str(Path(__file__).with_name('e2e-ladder-reader.py')))
NUMBER = 91
GLX = '/nix/store/jg8f97fhfmkpccrm3lsxlavkivpjbs72-mesa-26.2.5/lib/libGLX_mesa.so.0.0.0'


def require(ok):
    if not ok:
        raise ValueError('display refused')


def authority(path, display):
    fields = (socket.gethostname().encode('ascii'), str(display).encode(), b'MIT-MAGIC-COOKIE-1', secrets.token_bytes(16))
    with path.open('xb') as out:
        out.write(struct.pack('!H', 256))
        for field in fields:
            out.write(struct.pack('!H', len(field)) + field)


def forking(pid):
    for task in Path(f'/proc/{pid}/task').iterdir():
        try:
            if (task / 'children').read_text().split():
                return True
        except (FileNotFoundError, ProcessLookupError):
            continue
    return False


def display_ready(server, env):
    geometry = subprocess.check_output([READER['XDO'], 'getdisplaygeometry'], env=env, timeout=5,
                                       stderr=subprocess.DEVNULL)
    require(geometry.split() == [b'1440', b'1100'] and server.poll() is None and not forking(server.pid))


@contextlib.contextmanager
def display(xvfb, work, started=lambda pid: None, glx=GLX):
    require(work == work.resolve(strict=True) and work.is_relative_to('/dev/shm') and 'DISPLAY' not in os.environ)
    mountinfo = Path('/proc/self/mountinfo').read_text().splitlines()
    require(any(' /tmp ' in row and ' - tmpfs genera-mask ' in row for row in mountinfo))
    auth = work / 'Xauthority'
    authority(auth, NUMBER)
    env = {'DISPLAY': f':{NUMBER}', 'HOME': str(work), 'TMPDIR': str(work), 'XAUTHORITY': str(auth),
           'SDL_VIDEODRIVER': 'x11', 'SDL_AUDIODRIVER': 'dummy', 'LC_ALL': 'C', 'TTEST_VAULT': '/dev/shm'}
    require(glx == GLX)
    lib = Path(glx).parent
    server_env = dict(env, LIBGL_DRIVERS_PATH=str(lib / 'dri'))
    directory = Path('/tmp/.X11-unix')
    directory.mkdir(mode=0o700, exist_ok=True)
    require(directory.resolve() == directory and directory.stat().st_uid == os.getuid() and not list(directory.iterdir()))
    with subprocess.Popen([xvfb, env['DISPLAY'], '-screen', '0', '1440x1100x24', '-nolisten', 'tcp', '-nolisten', 'local',
                           '-extension', 'MIT-SHM', '-noreset', '-auth', auth], cwd=work, env=server_env,
                          stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL,
                          stderr=subprocess.DEVNULL) as server:
        try:
            deadline = time.monotonic() + 5
            while not (directory / f'X{NUMBER}').is_socket() or forking(server.pid):
                require(server.poll() is None and time.monotonic() < deadline)
                time.sleep(.025)
            display_ready(server, env)
            os.environ.update(DISPLAY=env['DISPLAY'], XAUTHORITY=env['XAUTHORITY'])
            started(server.pid)
            yield dict(env, LD_LIBRARY_PATH=str(lib), LIBGL_DRIVERS_PATH=str(lib / 'dri'), LIBGL_ALWAYS_SOFTWARE='1',
                       GALLIUM_DRIVER='softpipe', MESA_SHADER_CACHE_DISABLE='true')
        finally:
            os.environ.pop('DISPLAY', None)
            os.environ.pop('XAUTHORITY', None)
            server.terminate()
            try:
                server.wait(timeout=2)
            except subprocess.TimeoutExpired:
                server.kill()
                server.wait()


def commands(xinput, env, rows):
    return subprocess.check_output([xinput], input='\n'.join(rows)+'\n', text=True, env=env, timeout=30,
                                   stderr=subprocess.DEVNULL).splitlines()


def window_of(env, pid, timeout, check=lambda: None):
    deadline = time.monotonic() + timeout
    while time.monotonic() < deadline:
        check()
        found = subprocess.run([READER['XDO'], 'search', '--onlyvisible', '--pid', str(pid)], env=env, timeout=5,
                               capture_output=True, text=True).stdout.split()
        if len(found) == 1 and found[0].isdecimal():
            return int(found[0])
        require(len(found) <= 1)
        time.sleep(.25)
    return None


def focus(xinput, env, window, pid):
    require(commands(xinput, env, [f'winpid {window}', f'focus-set {window}', 'focus-get']) == [str(pid), 'ok', str(window)])


def deliver(xinput, env, window, pid, symbols):
    require(type(window) is int and type(pid) is int and window > 0 and pid > 0 and 0 < len(symbols) <= 256 and
            all(re.fullmatch('[A-Za-z0-9_]{1,32}', s) for s in symbols))
    rows = [f'winpid {window}', 'focus-get'] + [f'key {d} {s}' for s in symbols for d in ('down', 'up')]
    require(commands(xinput, env, rows) == [str(pid), str(window)] + ['ok'] * (2 * len(symbols)))


def key(xinput, env, window, pid, symbol):
    deliver(xinput, env, window, pid, [symbol])


def capture(window, pid):
    require(os.environ.get('DISPLAY') == f':{NUMBER}')
    image = READER['capture'](window, pid)
    require(image is not None)
    require(len(image) > 40)
    return tuple(image)


def snapshot(window, pid):
    return capture(window, pid)[:-40]


def step(xinput, env, window, pid, symbols, settle=.15, check=lambda: None, dispatch=lambda send: send()):
    before = snapshot(window, pid)
    dispatch(lambda: deliver(xinput, env, window, pid, symbols))
    time.sleep(settle)
    check()
    return before != snapshot(window, pid)


def changed(xinput, env, window, pid, symbol):
    return step(xinput, env, window, pid, [symbol])


PROMPTS = ((30, 'd71cfab80c358fc0866d52ff29c9ef558065f19c83270f7627a3759af38c3db0',
            '941f5890358d48498229d1a272be8dcb462eedd9b2b2a30666ab18c85c9e9867'),
           (12, '71ac31d3a956078664640142fd8ce2b95355d019456561f34dc102bee4da2701',
            '77e1d84f549a4ca3287b36bd4f777970399c8ff9e592ffe5e4c3f991e07fc5eb'))


def cells(frame):
    for y, row in enumerate(frame[:-11]):
        for rect in re.finditer(b'(?<!\\x00)\\x00{8}(?!\\x00)', row):
            x = rect.start()
            if (not y or frame[y-1][x:x+8] != bytes(8)) and all(r[x:x+8] == bytes(8) for r in frame[y+1:y+12]):
                yield x, y


def block(frame, x, y, width):
    return b''.join(row[x:x+width] for row in frame[y:y+12])


def prompt(frame, index, synthetic):
    width, *digests = PROMPTS[index]
    for x, y in cells(frame):
        left = x - 8 * (width + 1)
        if left >= 0 and hashlib.sha256(block(frame, left, y, width * 8)).hexdigest() == digests[int(synthetic)]:
            return x, y
    return None


def without_cursor(frame, cursor):
    x, y = cursor
    return frame[:y] + tuple(r[:x] + bytes([255])*8 + r[x+8:] for r in frame[y:y+12]) + frame[y+12:]


def masked(frame):
    for cursor in cells(frame):
        frame = without_cursor(frame, cursor)
    return frame


def advanced(before, after, cursor):
    x, y = cursor
    if len(before) != len(after) or len(before[0]) != len(after[0]) or (x+8, y) not in cells(after):
        return False
    if block(before, x+8, y, 8) != bytes([255])*96:
        return False
    glyph = block(after, x, y, 8)
    ink = [row for i in range(0, 96, 8) if (row := glyph[i:i+8]).count(0)]
    if len(ink) < 3 or not any(0 < r.count(0) < 8 for r in ink):
        return False
    return elsewhere(before, after, cursor)


def elsewhere(before, after, cursor):
    x, y = cursor
    return len(before) == len(after) and all(a == b if not y <= n < y+12 else a[:x] == b[:x] and a[x+16:] == b[x+16:]
                                             for n, (a, b) in enumerate(zip(before, after)))


def moved_on(original, frame, cursor):
    return not elsewhere(masked(original), masked(frame), cursor)


PAUSES = (.25, .312, .474, .368, .559, .288, .421)
QUIET_PHASES = ('date', 'listener')


def ready(xinput, env, window, pid, quiet, deadline, boot, synthetic=False, clock=time.monotonic, pause=time.sleep,
          check=lambda: None):
    phase, previous, confirmed, original, cursor = 'date', None, None, None, None
    since, samples = clock(), 0
    while clock() < deadline:
        check()
        image = capture(window, pid)
        frame = image[:-40]
        stable = masked(frame)
        if stable != previous:
            previous, since = stable, clock()
        if clock() >= deadline:
            break
        if clock() - since >= (quiet if phase in QUIET_PHASES else .25):
            keys = None
            if phase == 'date' and (visible := prompt(frame, 0, synthetic)) is not None:
                keys, phase, cursor = boot[0], 'echo', visible
            elif phase == 'echo' and (cursor[0] + 8*len(boot[0]), cursor[1]) in cells(frame):
                keys, phase = boot[1], 'confirm'
            elif phase == 'confirm' and prompt(frame, 1, synthetic) is not None:
                keys, phase, confirmed = boot[2], 'listener', stable
            elif phase == 'listener' and stable != confirmed and not prompt(frame, 1, synthetic):
                cursors = list(cells(frame))
                if len(cursors) == 1 and not prompt(frame, 0, synthetic):
                    cursor, original, keys, phase = cursors[0], frame, ['x'], 'glyph'
            elif phase == 'glyph' and advanced(original, frame, cursor):
                keys, phase = ['BackSpace'], 'restored'
            elif phase == 'glyph' and moved_on(original, frame, cursor):
                keys, phase = ['BackSpace'], 'listener'
            elif phase == 'restored' and frame in (original, without_cursor(original, cursor)):
                return image[-40:]
            elif phase == 'restored' and moved_on(original, frame, cursor):
                phase = 'listener'
            if keys is not None:
                deliver(xinput, env, window, pid, keys)
                previous = None
        pause(min(PAUSES[samples % len(PAUSES)], max(0, deadline - clock())))
        samples += 1
    return False


LEAVE_QUIET = 1
LABEL_IDLE = 3


def label_rows(anchor, observed, changed):
    ink = sorted(observed | changed)
    if not changed:
        return ()
    cuts = [0, *((a + b + 1) // 2 for a, b in zip(ink, ink[1:]) if b - a > 1), len(anchor)]
    return tuple((i, anchor[i]) for a, b in zip(cuts, cuts[1:]) if changed.isdisjoint(range(a, b))
                 for i in range(a, b))


def listener(window, pid, deadline, anchor, clock=time.monotonic, pause=time.sleep, check=lambda: None):
    first, changed, observed = None, set(), set()
    started, samples, label = None, 0, None
    while clock() < deadline:
        check()
        image = capture(window, pid)
        frame, band = image[:-40], image[-40:]
        if clock() >= deadline or len(band[0]) != len(anchor[0]):
            return None
        if label is None:
            if first is None:
                first, started = band, clock()
            for i, row in enumerate(band):
                if row != first[i]:
                    changed.add(i)
                if row.count(row[:1]) != len(row):
                    observed.add(i)
            if clock() - started >= LABEL_IDLE:
                label = label_rows(anchor, observed, changed)
                if not label or not any(row.count(row[:1]) != len(row) for _, row in label):
                    return None
        else:
            if not all(band[i] == row for i, row in label):
                return None
            cursors = list(cells(frame))
            if len(cursors) == 1:
                return {'reference': frame, 'label': label, 'cursor': cursors[0], 'confirmed': True, 'returns': 0}
        pause(min(PAUSES[samples % len(PAUSES)], max(0, deadline - clock())))
        samples += 1
    return None


def returned(reference, cursor, frame):
    x, y = cursor
    cursors = list(cells(frame))
    if len(cursors) != 1 or cursors[0][0] != x or cursors[0][1] <= y or len(frame) != len(reference):
        return None
    return cursors[0] if masked(frame)[:y] == masked(reference)[:y] else None


def leave(xinput, env, window, pid, keys, state, deadline, clock=time.monotonic, pause=time.sleep, check=lambda: None):
    deliver(xinput, env, window, pid, keys)
    previous, since, samples = None, clock(), 0
    while clock() < deadline:
        check()
        image = capture(window, pid)
        frame = image[:-40]
        stable = masked(frame)
        if stable != previous:
            previous, since = stable, clock()
        elif clock() - since >= LEAVE_QUIET:
            cursor = returned(state['reference'], state['cursor'], frame)
            if cursor is not None:
                if not all(image[-40+i] == row for i, row in state['label']):
                    break
                state.update(reference=frame, cursor=cursor, returns=state['returns'] + 1)
                return True
        pause(min(PAUSES[samples % len(PAUSES)], max(0, deadline - clock())))
        samples += 1
    state['confirmed'] = False
    return False


def read(window, pid, rows):
    return READER['measure'](READER['capture'](window, pid), rows)
