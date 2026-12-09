import json
import os
from pathlib import Path
import runpy
import sys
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
            with patch.dict(scope, command=lambda *args: '', capabilities=lambda _: None), \
                    patch('fcntl.ioctl', side_effect=lambda *args: os.open('/proc/self/ns/mnt', os.O_RDONLY)):
                try:
                    gate['inspect_inner'](mode)
                except ValueError as exc:
                    if str(exc) != 'foreign inner socket':
                        raise
                else:
                    raise AssertionError(f'{mode} accepted foreign socket')


if __name__ == '__main__':
    if sys.argv[1:] == ['sandbox']:
        probe(json.load(sys.stdin))
    elif sys.argv[1:] == ['self-test']:
        gate = runpy.run_path(str(Path(__file__).resolve().parents[1] / 'scripts/genera-host-acceptance.py'))
        descriptor_controls(gate)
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
