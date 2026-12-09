import contextlib
import json
import os
from pathlib import Path
import runpy
import subprocess
import sys
import tempfile
from types import SimpleNamespace
from unittest.mock import patch


SANDBOX_KEYS = set('seccomp-allowlist seccomp-denial udp-handoff landlock-abi unshare-user identity-map unshare-net loopback-up unshare-mount private-mounts tmpfs-mount tmpfs-write capabilities-dropped bindtodevice landlock-resolve-unix ok'.split())


def probe(record):
    if set(record) != SANDBOX_KEYS or any(value is not True for value in record.values()):
        raise ValueError('missing or failed sandbox probe keys')


def descriptor_controls(gate):
    pid = os.getpid()
    scope = gate['host_attribution'].__globals__
    table = b'Num RefCount Protocol Flags Type St Inode\n000: 2 0 0 1 1 123\n'
    with patch.dict(os.environ, TTEST_DISPATCH_PID=str(pid)), patch.object(Path, 'read_bytes', return_value=table), \
            patch.object(Path, 'iterdir', return_value=[]):
        for inode in (123, 456):
            with patch.dict(scope, socket_descriptors=lambda _: [(9, f'socket:[{inode}]')]):
                try:
                    gate['host_attribution'](pid, pid)
                except ValueError as exc:
                    if inode == 123 or str(exc) != 'outer socket not in UNIX table':
                        raise
                else:
                    assert inode == 123, 'unknown outer socket accepted'

    with patch.dict(scope, socket_descriptors=lambda _: [(9, 'socket:[456]')]):
        with patch('fcntl.ioctl', side_effect=lambda *args: os.open('/proc/self/ns/net', os.O_RDONLY)):
            gate['check_inner_sockets']()
        for mode in ('closed', 'genera-tap'):
            with patch.dict(scope, command=lambda *args: '', capabilities=lambda _: None,
                            check_inner_descriptors=lambda: None), \
                    patch('fcntl.ioctl', side_effect=lambda *args: os.open('/proc/self/ns/mnt', os.O_RDONLY)):
                try:
                    gate['inspect_inner'](mode)
                except ValueError as exc:
                    if str(exc) != 'foreign inner socket':
                        raise
                else:
                    raise AssertionError(f'{mode} accepted foreign socket')


def expect_refusal(call, reason):
    try:
        call()
    except ValueError as exc:
        if str(exc) != reason:
            raise
    else:
        raise AssertionError(f'accepted: {reason}')


def inherited_descriptor_controls(gate):
    scope = gate['check_inner_descriptors'].__globals__
    held = gate['held_descriptors']()
    plan = {fd: gate['identity'](status) for fd, status in held.items()}
    first = min(plan)
    with patch.dict(scope, command=lambda *args: '', capabilities=lambda _: None):
        for mode in ('closed', 'genera-tap'):
            with patch.dict(os.environ, TTEST_ACCEPTANCE_DESCRIPTORS=json.dumps(plan)):
                gate['check_inner_descriptors']()
                with tempfile.TemporaryDirectory() as scratch:
                    directory = os.open(scratch, os.O_RDONLY | os.O_DIRECTORY | os.O_CLOEXEC)
                    try:
                        expect_refusal(lambda: gate['inspect_inner'](mode), 'unexpected inner descriptor: directory')
                    finally:
                        os.close(directory)
                gate['check_inner_descriptors']()
            altered = {**plan, first: [plan[first][0], plan[first][1] + 1]}
            with patch.dict(os.environ, TTEST_ACCEPTANCE_DESCRIPTORS=json.dumps(altered)):
                expect_refusal(lambda: gate['inspect_inner'](mode), 'inner descriptor identity')
            with patch.dict(os.environ, TTEST_ACCEPTANCE_DESCRIPTORS=json.dumps({**plan, max(plan) + 64: [0, 0]})):
                expect_refusal(lambda: gate['inspect_inner'](mode), 'missing inner descriptor')


def working_directory_controls(gate):
    gate['check_working_directory']()
    root = os.stat('/')
    for mode in ('closed', 'genera-tap'):
        with tempfile.TemporaryDirectory() as scratch, contextlib.chdir(scratch):
            expect_refusal(lambda: gate['inspect_inner'](mode), 'working directory outside root')
        for dev, ino in ((root.st_dev + 1, root.st_ino), (root.st_dev, root.st_ino + 1)):
            moved = SimpleNamespace(st_dev=dev, st_ino=ino)
            with patch('os.stat', side_effect=lambda path, *args, **kwargs: root if path == '/' else moved):
                expect_refusal(lambda: gate['inspect_inner'](mode), 'working directory outside root')


def mask_controls(gate):
    masks = ('/run', '/tmp', '/home', '/var', '/root', '/nix/var', '/dev/shm')
    with patch.dict(os.environ, NAMESPACE='/tmp/lease/job'), patch('os.access', return_value=False), \
            patch('os.scandir', side_effect=PermissionError) as walk:
        for omitted in (None, *masks):
            mounts = '\n'.join(f'{i} 1 0:{i} / {path} rw - tmpfs genera-mask rw'
                               for i, path in enumerate(masks, 2) if path != omitted)
            walk.reset_mock()
            with patch.object(Path, 'read_text', return_value=mounts):
                try:
                    gate['visible_tree']()
                except ValueError as exc:
                    if omitted is None or str(exc) != 'missing private mount':
                        raise
                    walk.assert_not_called()
                else:
                    assert omitted is None, f'accepted missing mask: {omitted}'
                    walk.assert_called_once_with(Path('/'))


def mutation_verdict_controls(mutations):
    expected = 'check_inner_descriptors: ValueError: unexpected inner descriptor: socket'
    diagnostic = ('Traceback (most recent call last):\n'
                  '  File "/x/genera-host-acceptance.py", line 1, in check_inner_descriptors\n'
                  'ValueError: unexpected inner descriptor: socket\n')
    binary = Path(sys.executable)
    success = json.dumps({'closed': True, 'genera-tap': True, 'host-unchanged': True,
                          'helper-sha256': mutations['digest'](binary.read_bytes())}) + '\n'
    cases = [(1, success, diagnostic, False), (1, 'not json\n', diagnostic, False), (1, '\n', diagnostic, False),
             (0, '', diagnostic, False), (0, success, '', False), (1, '', 'dispatch: unrelated\n', False),
             (1, '', diagnostic, True)]
    for status, stdout, stderr, verdict in cases:
        result = subprocess.CompletedProcess([], status, stdout, stderr)
        with patch('subprocess.run', return_value=result):
            code, why, out = mutations['gate'](None, '/nonexistent')
        assert mutations['rejected'](code, why, out, expected) is verdict, (status, stdout, stderr)
        assert mutations['accepted'](code, out, binary) is (status == 0 and stdout == success), (status, stdout)
    sha = mutations['digest'](binary.read_bytes())
    plain = json.dumps({'cadr-udp': True, 'helper-sha256': sha, 'leases': {'lease': {}}}) + '\n'
    planted = json.dumps({'cadr-udp': True, 'helper-sha256': sha, 'leases': {'planted': {}}}) + '\n'
    for status, stdout, plant, verdict in [(0, plain, False, True), (0, planted, True, True), (0, plain, True, False),
                                           (0, planted, False, False), (1, plain, False, False),
                                           (0, plain.replace(sha, '0' * 64), False, False),
                                           (0, json.dumps({'cadr-udp': True, 'helper-sha256': sha}) + '\n', False, False)]:
        result = subprocess.CompletedProcess([], status, stdout, '')
        with patch('subprocess.run', return_value=result):
            code, _, out = mutations['cadr_gate'](None, '/nonexistent', plant)
        assert mutations['accepted_cadr'](code, out, binary, plant) is verdict, (status, stdout, plant)


if __name__ == '__main__':
    if sys.argv[1:] == ['sandbox']:
        probe(json.load(sys.stdin))
    elif sys.argv[1:] == ['self-test']:
        gate = runpy.run_path(str(Path(__file__).resolve().parents[1] / 'scripts/genera-host-acceptance.py'))
        os.chdir('/')
        working_directory_controls(gate)
        descriptor_controls(gate)
        inherited_descriptor_controls(gate)
        mask_controls(gate)
        mutation_verdict_controls(runpy.run_path(str(Path(__file__).resolve().parents[1]
                                                     / 'scripts/genera-host-mutations.py')))
        status = '\n'.join(f'{key}: {int(key in ("CapEff", "NoNewPrivs"))}'
                           for key in ('CapInh', 'CapPrm', 'CapEff', 'CapBnd', 'CapAmb', 'NoNewPrivs'))
        with patch.object(Path, 'read_text', return_value=status), patch('subprocess.check_output', return_value=''):
            try:
                gate['inspect_inner']('genera-tap')
            except ValueError as exc:
                if str(exc) != 'CapEff':
                    raise
            else:
                raise AssertionError('planted effective capability accepted')
        record = dict.fromkeys(SANDBOX_KEYS, True)
        probe(record)
        for key in SANDBOX_KEYS:
            for bad in ({k: v for k, v in record.items() if k != key}, dict(record, **{key: 'unavailable'})):
                try:
                    probe(bad)
                except ValueError:
                    continue
                raise AssertionError(key)
    else:
        sys.exit(64)
