import contextlib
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


def require(ok):
    if not ok:
        raise ValueError('display refused')


def authority(path, display):
    fields = (socket.gethostname().encode('ascii'), str(display).encode(), b'MIT-MAGIC-COOKIE-1', secrets.token_bytes(16))
    with path.open('xb') as out:
        out.write(struct.pack('!H', 256))
        for field in fields:
            out.write(struct.pack('!H', len(field)) + field)


@contextlib.contextmanager
def display(xvfb, work):
    require(work == work.resolve(strict=True) and work.is_relative_to('/dev/shm') and 'DISPLAY' not in os.environ)
    mountinfo = Path('/proc/self/mountinfo').read_text().splitlines()
    require(any(' /tmp ' in row and ' - tmpfs genera-mask ' in row for row in mountinfo))
    auth = work / 'Xauthority'
    authority(auth, NUMBER)
    env = {'DISPLAY': f':{NUMBER}', 'HOME': str(work), 'TMPDIR': str(work), 'XAUTHORITY': str(auth),
           'SDL_VIDEODRIVER': 'x11', 'SDL_AUDIODRIVER': 'dummy', 'LC_ALL': 'C', 'TTEST_VAULT': '/dev/shm'}
    directory = Path('/tmp/.X11-unix')
    directory.mkdir(mode=0o700, exist_ok=True)
    require(directory.resolve() == directory and directory.stat().st_uid == os.getuid() and not list(directory.iterdir()))
    with subprocess.Popen([xvfb, env['DISPLAY'], '-screen', '0', '1440x1100x24', '-nolisten', 'tcp', '-extension', 'MIT-SHM',
                           '-auth', auth], cwd=work, env=env, stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL,
                          stderr=subprocess.DEVNULL) as server:
        try:
            deadline = time.monotonic() + 5
            while not (directory / f'X{NUMBER}').is_socket():
                require(server.poll() is None and time.monotonic() < deadline)
                time.sleep(.025)
            os.environ.update(DISPLAY=env['DISPLAY'], XAUTHORITY=env['XAUTHORITY'])
            yield env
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


def window_of(env, pid, timeout):
    deadline = time.monotonic() + timeout
    while time.monotonic() < deadline:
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


def snapshot(window, pid):
    require(os.environ.get('DISPLAY') == f':{NUMBER}')
    image = READER['capture'](window, pid)
    require(image is not None)
    return b''.join(image)


def step(xinput, env, window, pid, symbols, settle=.15):
    before = snapshot(window, pid)
    deliver(xinput, env, window, pid, symbols)
    time.sleep(settle)
    return before != snapshot(window, pid)


def changed(xinput, env, window, pid, symbol):
    return step(xinput, env, window, pid, [symbol])


def ready(xinput, env, window, pid, quiet, deadline, harmless='space', clock=time.monotonic, pause=time.sleep):
    recent = []
    while clock() < deadline:
        recent = (recent + [snapshot(window, pid)])[-(quiet + 1):]
        if len(recent) > quiet and len(set(recent)) <= 2:
            settled = set(recent)
            deliver(xinput, env, window, pid, [harmless])
            pause(.5)
            return snapshot(window, pid) not in settled
        pause(1)
    return False


def read(window, pid, rows):
    return READER['measure'](READER['capture'](window, pid), rows)
