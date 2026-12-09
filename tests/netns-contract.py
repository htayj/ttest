import json
from pathlib import Path
import runpy
import sys
from unittest.mock import patch


SANDBOX_KEYS = set('seccomp-allowlist seccomp-denial udp-handoff landlock-abi unshare-user identity-map unshare-net loopback-up unshare-mount private-mounts tmpfs-mount tmpfs-write capabilities-dropped bindtodevice landlock-resolve-unix ok'.split())


def probe(record):
    if set(record) != SANDBOX_KEYS or any(value is not True for value in record.values()):
        raise ValueError('missing or failed sandbox probe keys')


if __name__ == '__main__':
    if sys.argv[1:] == ['sandbox']:
        probe(json.load(sys.stdin))
    elif sys.argv[1:] == ['self-test']:
        gate = runpy.run_path(str(Path(__file__).resolve().parents[1] / 'scripts/genera-host-acceptance.py'))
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
