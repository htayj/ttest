import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import termios
import time
import tty


PROBES = (
    (b'\x1b[6n', rb'\x1b\[3;5R'),
    (b'\x1b[5n', rb'\x1b\[0n'),
    (b'\x1b[c', rb'\x1b\[\?1;2c'),
    (b'\x1b[>c', rb'\x1b\[>1;10;0c'),
    (b'\x1b[?6n', rb'\x1b\[3;5R'),
)


def pty_child(directory, index, initial):
    os.chdir(directory)
    tty.setraw(0)
    assert termios.tcgetwinsize(0) == initial
    request, pattern = PROBES[index % len(PROBES)]
    os.write(1, b'\x1b[?25l\x1b[3;5H' + request)
    reply = bytearray()
    while not re.fullmatch(pattern, reply):
        reply += os.read(0, 1)
        assert len(reply) < 64, bytes(reply)
    scene = f'\x1b[H\x1b[31mPINNED\x1b[32m LAUNCH {index:02}\x1b[0m\r\nTest 0123456789'
    os.write(1, scene.encode())
    Path('probe').write_text(reply.hex())
    key = os.read(0, 1)
    assert key == b'z', key
    Path('key').write_text(key.hex())
    resized = wait_for(lambda: (size := termios.tcgetwinsize(0)) != initial and size)
    Path('size').write_text(json.dumps(resized))
    final = os.read(0, 1)
    assert final == b'q', final
    Path('final-key').write_text(final.hex())


def wait_for(read):
    deadline = time.monotonic() + 8
    while time.monotonic() < deadline:
        result = read()
        if result:
            return result
        time.sleep(0.01)
    raise TimeoutError(f'condition not met: {read.__code__.co_filename}:{read.__code__.co_firstlineno}')


def xdo(*args):
    return subprocess.check_output(['xdotool', *args], timeout=3, text=True).strip()


def geometry(window):
    result = xdo('getwindowgeometry', '--shell', window)
    fields = dict(line.split('=', 1) for line in result.splitlines())
    return int(fields['WIDTH']), int(fields['HEIGHT'])


def capture(window):
    path = ['import', '-silent', '-window', window, 'png:-']
    png = subprocess.check_output(path, timeout=5)
    pixels = subprocess.run(['magick', 'png:-', '-alpha', 'on', '-depth', '8', 'rgba:-'],
                            input=png, capture_output=True, check=True, timeout=5).stdout
    width, height = geometry(window)
    assert len(pixels) == 4 * width * height
    return pixels


def check_trace(case):
    written = set()
    for trace in case.glob('trace.*'):
        for line in trace.read_text().splitlines():
            if line.startswith(('--- SIG', '+++ exited with ', '+++ killed by ')):
                continue
            call = line.partition('(')[0]
            if call in ('access', 'chdir', 'execve', 'faccessat', 'faccessat2', 'getcwd',
                        'lstat', 'newfstatat', 'readlink', 'readlinkat', 'stat', 'statx'):
                continue
            assert call in ('open', 'openat', 'openat2'), line
            if not re.search(r'\bO_(WRONLY|RDWR|CREAT|TRUNC|TMPFILE)\b', line):
                continue
            target = re.search(r' = \d+<(.+)>$', line)
            assert target, line
            name = target[1]
            if re.fullmatch(r'/dev/((pts/)?ptmx|pts/\d+)<char [^>]+>|/proc/\d+/task/\d+/comm', name):
                continue
            path = Path(name)
            assert path.is_relative_to(case), f'write outside instance: {line}'
            written.add(path)
    assert {case / name for name in ('probe', 'key', 'size', 'final-key')} <= written


def compare_roles(count, paths):
    roles = []
    for path in paths:
        rows = [json.loads(line) for line in Path(path).read_text().splitlines()]
        assert [row['case'] for row in rows] == list(range(count)) and count > 0, path
        for row in rows:
            assert set(row) == {'case', 'probe', 'key', 'size', 'geometry', 'rgba', 'seconds'}, path
            del row['seconds']
        roles.append(rows)
    assert len(roles) >= 2
    for role in roles[1:]:
        for expected, observed in zip(roles[0], role, strict=True):
            assert expected == observed, (expected, observed)


def new_instance(launcher, root, index, trace):
    rows, cols = 16 + index // len(PROBES), 48 + index // len(PROBES)
    case = root / f'{index:02}'
    case.mkdir()
    env = {name: value for name, value in os.environ.items()
           if name in ('PATH', 'DISPLAY', 'XAUTHORITY', 'FONTCONFIG_FILE', 'FONTCONFIG_PATH',
                       'LC_ALL', 'TZ', 'LIBGL_ALWAYS_SOFTWARE', 'DBUS_SESSION_BUS_ADDRESS')}
    for var, directory in (('HOME', 'home'), ('XDG_CONFIG_HOME', 'config'), ('XDG_DATA_HOME', 'data'),
                           ('XDG_CACHE_HOME', 'cache'), ('XDG_RUNTIME_DIR', 'runtime'), ('TMPDIR', 'tmp')):
        target = case / directory
        target.mkdir(mode=0o700)
        env[var] = str(target)
    evidence = case / 'font-evidence'
    evidence.mkdir()
    env['LISPTERM_FONT_EVIDENCE'] = str(evidence) + '/'
    title = f'ttest-ct1-{index:02}'
    args = [launcher, '--backend', 'x11', '--renderer', 'cpu', '--class', 'ttest-ct1',
            '--title', title, '--rows', str(rows), '--columns', str(cols), '--',
            sys.executable, '-I', str(Path(__file__).resolve()), '--child', str(case),
            str(index), str(rows), str(cols), '--autolith']
    if trace:
        args = ['strace', '--seccomp-bpf', '-ff', '-yy', '-z', '-s', '4096', '-e', 'trace=%file', '-o', str(case / 'trace'), *args]
    started = time.monotonic()
    with (case / 'launcher.log').open('wb') as log:
        with subprocess.Popen(args, cwd=case, env=env, stdout=log, stderr=log) as process:
            try:
                def lookup():
                    assert process.poll() is None, (process.returncode, log.name)
                    search = subprocess.run(['xdotool', 'search', '--onlyvisible', '--name', f'^{title}$'],
                                            timeout=3, capture_output=True, text=True, check=False)
                    ids = search.stdout.split()
                    assert len(ids) <= 1, ids
                    return ids[0] if ids else None

                window = wait_for(lookup)
                dims = geometry(window)
                probe = wait_for(lambda: (case / 'probe').exists() and (case / 'probe').read_text())
                xdo('windowfocus', '--sync', window)
                xdo('key', 'z')
                key = wait_for(lambda: (case / 'key').exists() and (case / 'key').read_text())
                xdo('windowsize', '--sync', window, str(dims[0] + 64), str(dims[1] + 64))
                size = json.loads(wait_for(lambda: (case / 'size').exists() and (case / 'size').read_text()))
                assert size[0] > rows and size[1] > cols, size
                resized = geometry(window)
                assert resized == (dims[0] + 64, dims[1] + 64), resized
                pixels = capture(window)
                time.sleep(0.12)
                assert capture(window) == pixels
                assert len({pixels[i:i + 4] for i in range(0, len(pixels), 4)}) >= 4
                xdo('key', 'q')
                assert process.wait(timeout=8) == 0, log.name
            except Exception:
                print(f'{case}: {(case / "launcher.log").read_text(errors="replace")}', file=sys.stderr)
                raise
            finally:
                if process.poll() is None:
                    process.kill()
    final_key = (case / 'final-key').read_text()
    assert final_key == b'q'.hex()
    if trace:
        check_trace(case)
    assert not any((case / 'cache').iterdir())
    assert any(path.is_file() and path.stat().st_size > 0 for path in evidence.iterdir())
    return {'case': index, 'probe': probe, 'key': key + final_key, 'size': size,
            'geometry': resized, 'rgba': hashlib.sha256(pixels).hexdigest(),
            'seconds': time.monotonic() - started}


def memory_guard():
    while True:
        full = re.search(r'^full avg10=(\S+)', Path('/proc/pressure/memory').read_text(), re.M)
        available = re.search(r'^MemAvailable:\s+(\d+)', Path('/proc/meminfo').read_text(), re.M)
        if float(full[1]) <= 5 and int(available[1]) >= 4 * 1024**2:
            return
        time.sleep(2)


if __name__ == '__main__':
    if sys.argv[1] == '--child':
        assert sys.argv[6:] == ['--autolith']
        pty_child(Path(sys.argv[2]), int(sys.argv[3]), tuple(map(int, sys.argv[4:6])))
    elif sys.argv[1] == '--compare':
        compare_roles(int(sys.argv[2]), sys.argv[3:])
    else:
        _, launcher, root, count, *options = sys.argv
        assert int(count) > 0 and options in ([], ['--trace'], ['--trace-first'])
        assert re.fullmatch(r':29\d', os.environ['DISPLAY'])
        for case_index in range(int(count)):
            memory_guard()
            trace = options == ['--trace'] or (options == ['--trace-first'] and case_index == 0)
            print(json.dumps(new_instance(launcher, Path(root), case_index, trace)), flush=True)
