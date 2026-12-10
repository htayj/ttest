import os
from pathlib import Path
import pwd
import runpy
import hashlib
import subprocess
import tempfile
import time


def exercise(root, keep):
    arm = root / 'arm'
    spent = root / 'spent'
    arm.mkdir(mode=0o700)
    spent.mkdir(mode=0o700)
    conf = root / 'relay.conf'
    generation = 'sandbox-canary'
    record = arm / generation
    ledger = spent / generation
    keep = Path(keep)
    runpy.run_path(str(Path(__file__).with_name('cadr-offline.py')))['fixture'](root, keep)
    digest = hashlib.sha256((keep / 'booking').read_bytes()).hexdigest()
    pins = conf.read_bytes()
    conf.unlink()
    (keep / 'launcher').unlink()
    grant = (f'ttest-cadr-arm 1\ngeneration {generation}\nrole canary\nbooking {digest}\n'
             f'expires {int(time.time()) + 600}\n').encode()

    def attempt(label, code, role='canary'):
        read, write = os.pipe()
        try:
            result = subprocess.run(['ttest-e2e-netns', '--net-mode', 'cadr-udp', '--role', role,
                                     '--generation', generation, '--status-fd', str(write)],
                                    pass_fds=(write,), capture_output=True, timeout=15)
        finally:
            os.close(write)
            os.close(read)
        if result.returncode != code:
            raise ValueError(f'{label}: expected {code}, got {result.returncode}')

    def refused(label, code=70, role='canary'):
        before = (record.stat().st_ino, record.read_bytes())
        attempt(label, code, role)
        if before != (record.stat().st_ino, record.read_bytes()) or ledger.exists():
            raise ValueError(f'{label}: changed grant')

    record.write_bytes(grant)
    record.chmod(0o600)
    refused('missing relay.conf', 69)
    conf.write_bytes(pins)
    conf.chmod(0o600)
    for path, bad, good in ((root, 0o750, 0o700), (arm, 0o710, 0o700), (spent, 0o755, 0o700),
                            (conf, 0o640, 0o600), (record, 0o644, 0o600)):
        path.chmod(bad)
        refused('wrong mode')
        path.chmod(good)
    for path in (conf, record):
        extra = root / 'extra'
        os.link(path, extra)
        refused('hard link')
        extra.unlink()
        path.rename(extra)
        path.symlink_to(extra)
        refused('symlink')
        path.unlink()
        extra.rename(path)
    for old, new in ((b'relay 2', b'relay 1'), (b'local ', b'local  '), (b'127.0.0.1', b'127.1'),
                     (b'device lo', b'device lo\n'), (b'device lo', b'device eth0'), (b'32101', b'21100'),
                     (b'32101', b'65536'), (b'32102', b'32101'), (b'32103', b'32102'),
                     (b'launcher ', b'booking '), (b'booking /', b'booking ./'), (digest.encode(), b'z' * 64),
                     (b'keep ', b'xkeep '), (b'keep /', b'keep /does-not-exist/'), (b'32103', b'21105'),
                     (b'bridge 127.0.0.2', b'bridge 192.0.2.1'), (b'local 127.0.0.1', b'local 192.0.2.10'),
                     (b'bridge 127.0.0.2', b'bridge 224.0.0.1'), (b'bridge 127.0.0.2', b'bridge 169.254.1.1'),
                     (b'bridge 127.0.0.2', b'bridge 0.0.0.0'), (b'local 127.0.0.1', b'local 255.255.255.255')):
        conf.write_bytes(pins.replace(old, new, 1))
        refused('malformed relay field')
    live = pins.replace(b'local 127.0.0.1', b'local 192.0.2.10').replace(b'bridge 127.0.0.2', b'bridge 192.0.2.1')
    conf.write_bytes(live.replace(b'device lo', b'device eth0'))
    refused('live class with role canary')
    conf.write_bytes(pins)
    record.write_bytes(grant.replace(b'role canary', b'role ladder'))
    refused('synthetic class with role ladder', role='ladder')
    record.write_bytes(grant)
    for malformed in (pins.rstrip(b'\n'), pins + b'\x00\n', pins + b'#\n', pins + b' ' * 4097,
                      pins[:pins.index(b'keep ')], pins + (f'keep {keep}\n'.encode())):
        conf.write_bytes(malformed)
        refused('malformed relay record')
    conf.write_bytes(pins)
    for old, new in ((b'arm 1', b'arm 2'), (generation.encode(), b'wrong'), (b'canary', b'ladder'),
                     (digest.encode(), b'b' * 64), (grant.split()[-1], b'1')):
        record.write_bytes(grant.replace(old, new, 1))
        refused('malformed arm record')
    record.unlink()
    attempt('argv alone', 69)
    record.write_bytes(grant)
    record.chmod(0o600)
    inode = record.stat().st_ino
    attempt('valid grant, lease cannot complete in the sandbox view', 70)
    if record.exists() or ledger.stat().st_ino != inode or ledger.read_bytes() != grant:
        raise ValueError('one-use grant not moved intact')
    attempt('replay', 69)
    record.write_bytes(grant)
    record.chmod(0o600)
    attempt('spent generation reissued', 70)
    if not record.exists() or ledger.stat().st_ino != inode:
        raise ValueError('ledger overwritten')


def main():
    home = Path(pwd.getpwuid(os.getuid()).pw_dir).resolve(strict=True)
    if home != Path('/build') or home != Path(os.environ['NIX_BUILD_TOP']).resolve(strict=True) or home.stat().st_uid != os.getuid():
        raise SystemExit('requires sandbox passwd home')
    root = home / '.local/state/ttest-mc'
    root.mkdir(mode=0o700, parents=True, exist_ok=False)
    with tempfile.TemporaryDirectory(dir='/tmp') as keep:
        exercise(root, keep)
    print('CADR admission: malformed inputs, missing grant, atomic spend and replay passed')


main()
