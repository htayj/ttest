import argparse
import contextlib
import errno
import hashlib
import io
import json
import os
from pathlib import Path
import runpy
import signal
import socket
import subprocess
import sys
import tarfile
import tempfile
import time


ROOT = Path(__file__).resolve().parents[1]
KINDS = ('rom', 'nvram', 'world', 'band')


def markers(seed):
    return [hashlib.sha256((seed + kind).encode()).hexdigest() for kind in KINDS]


def fail_subject(seed):
    for kind, marker in zip(KINDS, markers(seed), strict=True):
        Path(kind).write_text(marker)
        print(marker, flush=True)
        print(marker, file=sys.stderr, flush=True)
    sys.exit(23)


def self_test():
    wrapper = ROOT / 'scripts/e2e-genera-private.sh'
    api = runpy.run_path(str(wrapper.with_suffix('.py')))
    rows = ['10 1 0:1 / /dev/shm rw - tmpfs shm rw', '11 10 0:2 / /dev/shm rw - tmpfs ttest-vault rw']
    for ordered in (rows, rows[::-1]):
        assert api['active_vault'](ordered, '11')
        assert not api['active_vault'](ordered, '10')
    for replacement in ('/wrong', 'ext4', 'somewhere-else'):
        changed = rows[1].replace({'/wrong': '/dev/shm', 'ext4': 'tmpfs', 'somewhere-else': 'ttest-vault'}[replacement], replacement)
        assert not api['active_vault']([changed], '11')
    with tempfile.TemporaryDirectory() as temp:
        vault = Path(temp)
        seed = os.urandom(16).hex()
        command = [sys.executable, '-I', __file__, 'fail', seed]
        refused = subprocess.run(['bash', wrapper, '--', *command], cwd=vault, capture_output=True,
                                 env=dict(os.environ, TTEST_VAULT=str(vault)))
        assert refused.returncode == 64 and not list(vault.iterdir())
        refused = subprocess.run(['bash', wrapper, '--', *command], cwd=vault, capture_output=True,
                                 env=dict(os.environ, TTEST_VAULT='/dev/shm'))
        assert refused.returncode and not refused.stdout and not list(vault.iterdir())
        with contextlib.redirect_stdout(io.StringIO()) as out:
            assert api['subject'](vault, command) == 1
        assert out.getvalue() == '(:status :failed)\n'
        [private] = vault.iterdir()
        verify_markers(private, seed)
        with contextlib.redirect_stdout(io.StringIO()) as out:
            assert api['subject'](vault, [sys.executable, '-I', '-c', 'print(42)']) == 0
        assert out.getvalue() == '(:status :completed)\n'
        archive_controls(vault, seed)
    print('Genera mount, unleased refusal, synthetic streams and envelopes passed')


def verify_markers(private, seed):
    for kind, marker in zip(KINDS, markers(seed), strict=True):
        assert (private / kind).read_text() == marker
        assert all(marker in (private / stream).read_text() for stream in ('subject.stdout', 'subject.stderr'))


def inside(work, seed):
    assert set(dict(socket.if_nameindex()).values()) == {'lo', 'tun0'}
    for address in ('192.0.2.1', '10.0.0.1'):
        with socket.socket() as client:
            assert client.connect_ex((address, 9)) == errno.ENETUNREACH
    assert not Path('/proc/net/route').read_text().splitlines()[1:]
    vault = Path(os.environ['TTEST_VAULT'])
    command = ['bash', ROOT / 'scripts/e2e-genera-private.sh', '--', sys.executable, '-I', __file__, 'fail', seed]
    result = subprocess.run(command, capture_output=True)
    if (result.returncode, result.stdout, result.stderr) != (1, b'(:status :failed)\n', b''):
        raise RuntimeError(f'failure envelope mismatch: exit={result.returncode}, '
                           f'stdout={len(result.stdout)} bytes, stderr={len(result.stderr)} bytes')
    bundle = work / 'failure'
    bundle.mkdir(mode=0o700)
    (bundle / 'failure.lisp').write_bytes(result.stdout)
    [private] = vault.glob('mg.*')
    verify_markers(private, seed)
    with tarfile.open(vault / 'input.tar', 'w') as archive:
        data = (markers(seed)[2] * 4096).encode()
        member = tarfile.TarInfo('synthetic-world')
        member.size = len(data)
        archive.addfile(member, io.BytesIO(data))
    with tarfile.open(vault / 'input.tar') as archive, (private / 'partial-world').open('wb') as output:
        stream = archive.extractfile('synthetic-world')
        output.write(stream.read(4096))
        output.flush()
        ready = {'dispatcher': int(os.environ['TTEST_DISPATCH_PID']), 'pid': os.getpid(), 'net': os.readlink('/proc/self/ns/net'),
                 'mnt': os.readlink('/proc/self/ns/mnt'), 'lease': os.environ['NAMESPACE'], 'private': str(private)}
        (work / 'ready.tmp').write_text(json.dumps(ready))
        (work / 'ready.tmp').rename(work / 'ready.json')
        time.sleep(120)
        raise RuntimeError('dispatcher was not killed during synthetic extraction')


def marker_patterns(seed):
    if not seed:
        raise ValueError('missing synthetic seed')
    scanner = runpy.run_path(str(ROOT / 'tests/firmware-canary-scan.py'))
    return [pattern for marker in markers(seed) for pattern in scanner['forms'](marker)]


def scan_archive(repository, seed, destination):
    patterns = marker_patterns(seed)
    tree = subprocess.check_output(['git', '-C', repository, 'write-tree'], text=True).strip()
    status = None
    count = 0
    with subprocess.Popen(['git', '-C', repository, 'archive', '--format=tar', tree], stdout=subprocess.PIPE) as proc:
        with proc.stdout as stream, tarfile.open(fileobj=stream, mode='r|') as archive:
            for entry in archive:
                if not (entry.isdir() or entry.isfile()):
                    raise ValueError('unexpected archive entry type')
                if any(pattern in os.fsencode(entry.name) for pattern in patterns):
                    raise ValueError('synthetic vault marker in archive')
                if entry.isfile():
                    data = archive.extractfile(entry).read()
                    if any(pattern in data for pattern in patterns):
                        raise ValueError('synthetic vault marker in archive')
                    if entry.name == 'mg-diagnostic/failure.lisp':
                        status = data
                    count += 1
            while stream.read(65536):
                pass
        if proc.wait():
            raise ValueError('git archive failed')
    if status != b'(:status :failed)\n':
        raise ValueError('missing or invalid archived status')
    with destination.open('xb') as output:
        output.write(status)
    print(f'Scanned {count} archived files for all four synthetic inputs')


def archive_controls(vault, seed):
    repo = vault / 'catalog'
    repo.mkdir()
    subprocess.run(['git', 'init', '-q', repo], check=True)
    diagnostic = repo / 'mg-diagnostic'
    diagnostic.mkdir()
    failure = diagnostic / 'failure.lisp'
    failure.write_bytes(b'(:status :failed)\n')
    sibling = repo / 'unexpected-export'
    sibling.write_text('clean')
    subprocess.run(['git', '-C', repo, 'add', '.'], check=True)
    scan_archive(repo, seed, vault / 'positive')
    assert (vault / 'positive').read_bytes() == failure.read_bytes()
    sibling.write_text(markers(seed)[2])
    subprocess.run(['git', '-C', repo, 'add', sibling.name], check=True)
    try:
        scan_archive(repo, seed, vault / 'negative')
    except ValueError as error:
        assert str(error) == 'synthetic vault marker in archive'
    else:
        raise AssertionError('marked sibling passed the archive scan')
    assert not (vault / 'negative').exists()


def scan(tree, seed):
    if not tree.is_dir() or tree.is_symlink() or not seed:
        raise ValueError('expected a synthetic seed and an output directory')
    scanner = runpy.run_path(str(ROOT / 'tests/firmware-canary-scan.py'))
    patterns = marker_patterns(seed)
    result = scanner['scan_tree'](tree, patterns)
    if result['hits']:
        raise ValueError('synthetic vault marker in output tree')
    for path in tree.rglob('*'):
        if path.is_symlink():
            raise ValueError('unexpected symlink in scanned output')
    print(f"Scanned {result['files']} files for all four synthetic inputs")


def watch(work):
    ready = json.loads((work / 'ready.json').read_text())
    dispatcher = ready['dispatcher']
    guard = runpy.run_path(str(ROOT / 'scripts/e2e-dispatch.py'))
    lock = guard['identity']()
    assert dispatcher in guard['holders'](lock)
    fd = os.pidfd_open(dispatcher)
    try:
        args = Path(f'/proc/{dispatcher}/cmdline').read_bytes().split(b'\0')
        assert b'scripts/e2e-dispatch.py' in args and os.fsencode(work) in args
        assert Path(f'/proc/{dispatcher}/cwd').resolve() == ROOT
        assert Path(f"/proc/{ready['pid']}/ns/net").readlink().as_posix() == ready['net'] != os.readlink('/proc/self/ns/net')
        assert ready['mnt'] != os.readlink('/proc/self/ns/mnt')
        assert not Path(ready['private']).exists()
        signal.pidfd_send_signal(fd, signal.SIGKILL)
    finally:
        os.close(fd)
    for _ in range(100):
        survivors = []
        for path in Path('/proc').glob('[0-9]*/ns'):
            try:
                if os.readlink(path / 'net') == ready['net'] or os.readlink(path / 'mnt') == ready['mnt']:
                    survivors.append(str(path))
            except (PermissionError, FileNotFoundError, ProcessLookupError):
                pass
        if not survivors and dispatcher not in guard['holders'](lock):
            break
        time.sleep(.1)
    assert not survivors and dispatcher not in guard['holders'](lock)
    assert not Path(ready['private']).exists()
    assert 'tun0' not in dict(socket.if_nameindex()).values()
    lease = Path(ready['lease'])
    if lease.exists():
        assert lease.parent == Path(f'/tmp/ttest-e2e-displays-{os.getuid()}') and lease.name.startswith('job-')
        lease.rmdir()
    print('Killed dispatcher mid-extraction; no visible namespace survivor, vault, host TAP or nonempty lease directory.')


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('action', choices=('self-test', 'fail', 'inside', 'watch', 'scan', 'scan-archive'))
    parser.add_argument('argument', nargs='?')
    parser.add_argument('seed', nargs='?')
    parser.add_argument('destination', nargs='?', type=Path)
    args = parser.parse_args()
    if args.action == 'self-test':
        self_test()
    elif args.argument is None:
        parser.error('missing argument')
    elif args.action == 'fail':
        fail_subject(args.argument)
    elif args.action == 'scan-archive':
        if args.destination is None:
            parser.error('missing archive status destination')
        scan_archive(Path(args.argument), args.seed, args.destination)
    elif args.action == 'scan':
        scan(Path(args.argument), args.seed)
    elif args.action == 'inside':
        inside(Path(args.argument), args.seed)
    else:
        watch(Path(args.argument))
