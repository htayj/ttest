import json
import os
import pathlib
import signal
import socket
import subprocess
import sys
import time

root = pathlib.Path(sys.argv[1]).absolute()


def bound(directory, name, kind=socket.SOCK_STREAM, listening=False):
    fd = os.open(directory, os.O_RDONLY | os.O_DIRECTORY | os.O_NOFOLLOW)
    connection = socket.socket(socket.AF_UNIX, kind)
    try:
        connection.bind(f'/proc/self/fd/{fd}/{name}')
        if listening and kind != socket.SOCK_DGRAM:
            connection.listen(4)
    finally:
        os.close(fd)
    return connection


def sweep(work, command=('true',)):
    return subprocess.run(['ttest-e2e-supervisor', '--cleanup-root', str(work), '--', *command]).returncode


if len(sys.argv) == 3 and sys.argv[2] == '--mount-child':
    foreign = root / 'foreign'
    work = root / 'work'
    foreign.mkdir(mode=0o700)
    work.mkdir(mode=0o700)
    target = work / 'mounted'
    target.mkdir()
    bound(foreign, 'foreign.sock').close()
    bound(work, 'owned.sock').close()
    subprocess.run(['mount', '--bind', str(foreign), str(target)], check=True)
    try:
        assert sweep(work) == 70
        assert (foreign / 'foreign.sock').exists()
        assert (target / 'foreign.sock').exists()
        assert not (work / 'owned.sock').exists()
    finally:
        subprocess.run(['umount', str(target)], check=True)
        (foreign / 'foreign.sock').unlink()
    print('actual bind-mount retained; owned inactive socket removed; exit 70')
    raise SystemExit(0)

root.mkdir(mode=0o700)
rows = []
try:
    for name, command, expected in [
            ('success', ['true'], 0), ('case-error', ['bash', '-c', 'exit 23'], 23),
            ('child-SIGKILL', ['python3', '-I', '-c', 'import os,signal;os.kill(os.getpid(),signal.SIGKILL)'], 137)]:
        work = root / name
        foreign = root / (name + '-foreign')
        work.mkdir(mode=0o700)
        foreign.mkdir(mode=0o700)
        (work / 'foreign-link').symlink_to(foreign, target_is_directory=True)
        bound(foreign, 'foreign.sock').close()
        live = []
        try:
            for kind, suffix in [(socket.SOCK_STREAM, 'stream'), (socket.SOCK_DGRAM, 'datagram'),
                                 (socket.SOCK_SEQPACKET, 'seqpacket')]:
                bound(work, 'dead-' + suffix).close()
                live.append((bound(work, 'live-' + suffix, kind, True), suffix, kind))
            assert sweep(work, command) == expected
            assert (foreign / 'foreign.sock').exists()
            assert (work / 'foreign-link').is_symlink()
            for connection, suffix, kind in live:
                assert not (work / ('dead-' + suffix)).exists()
                fd = os.open(work, os.O_DIRECTORY)
                check = socket.socket(socket.AF_UNIX, kind)
                try:
                    check.connect(f'/proc/self/fd/{fd}/live-{suffix}')
                finally:
                    check.close()
                    os.close(fd)
            rows.append({'guard': name, 'status': 'done', 'exit': expected,
                         'live-stream/datagram/seqpacket': 'preserved', 'foreign-symlink': 'preserved'})
        finally:
            for connection, suffix, kind in live:
                connection.close()
                (work / ('live-' + suffix)).unlink(missing_ok=True)
            (foreign / 'foreign.sock').unlink(missing_ok=True)
    original = root / 'original'
    original.mkdir(mode=0o700)
    ready = root / 'ready'
    process = subprocess.Popen(['ttest-e2e-supervisor', '--cleanup-root', str(original), '--',
                                'bash', '-c', 'touch "$1"; read -r answer', 'child', str(ready)],
                               stdin=subprocess.PIPE)
    try:
        deadline = time.monotonic() + 5
        while not ready.exists() and time.monotonic() < deadline:
            time.sleep(.005)
        assert ready.exists()
        moved = root / 'moved'
        original.rename(moved)
        original.mkdir(mode=0o700)
        bound(moved, 'owned.sock').close()
        bound(original, 'replacement.sock').close()
        process.communicate(b'finish\n', timeout=5)
        assert process.returncode == 0
        assert not (moved / 'owned.sock').exists()
        assert (original / 'replacement.sock').exists()
        rows.append({'guard': 'retained-root-FD', 'status': 'done'})
    finally:
        if process.poll() is None:
            process.kill()
            process.wait()
        (original / 'replacement.sock').unlink(missing_ok=True)
    alias = root / 'root-link'
    alias.symlink_to(original, target_is_directory=True)
    assert sweep(alias) == 70
    rows.append({'guard': 'root-no-follow', 'status': 'done'})
    mountroot = root / 'mount-namespace'
    mountroot.mkdir(mode=0o700)
    command = ['unshare', '-rm', 'python3', '-I', str(pathlib.Path(__file__).resolve()), str(mountroot), '--mount-child']
    result = subprocess.run(command, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
    rows.append({'guard': 'actual-foreign-bind-mount', 'status': 'done' if result.returncode == 0 else 'blocked',
                 'command': command, 'exit': result.returncode, 'stdout': result.stdout, 'stderr': result.stderr})
    if result.returncode:
        probe = subprocess.run(['unshare', '-rm', 'true'], capture_output=True, text=True)
        rows[-1]['namespace-probe'] = {'exit': probe.returncode, 'stderr': probe.stderr}
        assert probe.returncode != 0, 'Namespace works but actual mount guard failed'
except Exception as error:
    rows.append({'status': 'partial', 'error': repr(error)})
finally:
    (root / 'result.json').write_text(json.dumps(rows, indent=2))
print(json.dumps(rows, indent=2))
raise SystemExit(0 if all(row['status'] == 'done' for row in rows) else 69)
