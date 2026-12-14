from io import StringIO
from pathlib import Path
from unittest.mock import patch
import hashlib
import json
import os
import runpy
import subprocess
import sys
import tempfile
import unittest


ROOT = Path(__file__).resolve().parents[1]
SCRIPT = ROOT / 'scripts/cadr-policy.py'
POLICY = runpy.run_path(str(SCRIPT))
INPUT = runpy.run_path(str(ROOT / 'scripts/cadr-inputs.py'))
CONFIG = dict(bridge_ip='127.0.0.2', local_ip='127.0.0.1', local_if='lo', bridge_port=32103,
              usim_port=32101, ttest_port=32102, subnet='0o247', bridge_address='0o123441',
              ttest_address='0o123442', usim_address='0o123443', reserved_addresses=['0o123440'],
              names=['museum-test'])


def fixture(private, lease):
    route = private / 'chaos-route.json'
    route.write_text(json.dumps(CONFIG)); route.chmod(0o600)
    for name in ('launcher', 'booking'):
        (lease / name).write_bytes(name.encode())
    subprocess.run([sys.executable, '-IB', SCRIPT, 'pin', '--class', 'synthetic', '--private-dir', private,
                    '--lease-dir', lease, '--launcher', lease / 'launcher', '--booking', lease / 'booking'], check=True)


class Offline(unittest.TestCase):
    def test_policy(self):
        validate = POLICY['validate']
        live = dict(CONFIG, local_ip='192.0.2.10', bridge_ip='192.0.2.1', local_if='eth0')
        self.assertEqual(validate(live, 'live'), live)
        for config, route_class in ((CONFIG, 'live'), (live, 'synthetic'), (dict(CONFIG, local_if='eth0'), 'synthetic'),
                                    (dict(live, local_if='lo'), 'live')):
            with self.assertRaises(ValueError):
                validate(config, route_class)
        for key, value in [('bridge_port', 53), ('usim_port', True), ('usim_port', CONFIG['ttest_port']),
                           ('bridge_ip', 'bridge.example'), ('bridge_ip', '::1'), ('bridge_ip', '224.0.0.1'),
                           ('bridge_ip', '0.0.0.0'), ('subnet', '0o250'), ('ttest_address', '0o123440'),
                           ('usim_address', CONFIG['ttest_address']), ('bridge_address', CONFIG['ttest_address']),
                           ('local_ip', live['local_ip']), ('local_if', 'Lo'), ('extra', False), ('names', []),
                           ('reserved_addresses', [False]), *((k, p) for k in ('bridge_port', 'ttest_port', 'usim_port')
                                                              for p in range(21100, 21106))]:
            with self.subTest(key=key, value=value), self.assertRaises(ValueError):
                validate(dict(CONFIG, **{key: value}), 'synthetic')

    def test_host_check(self):
        link = dict(ifname=CONFIG['local_if'], flags=['UP', 'LOWER_UP'],
                    addr_info=[dict(family='inet', local=CONFIG['local_ip'])])
        other = dict(link, ifname='other')
        for row, carrier, address in [(link, True, True), (dict(link, flags=['UP']), False, True),
                                      (dict(link, addr_info=[]), True, False),
                                      (dict(link, addr_info=[dict(family='inet', local=CONFIG['bridge_ip'])]), True, False)]:
            self.assertEqual(POLICY['host_check'](CONFIG, [other, row]), dict(carrier=carrier, address=address))
        with self.assertRaises(ValueError):
            POLICY['host_check'](CONFIG, [other])

    def test_host_check_missing_address(self):
        link = dict(ifname=CONFIG['local_if'], flags=['UP', 'LOWER_UP'], addr_info=[])
        with tempfile.TemporaryDirectory() as private:
            route = Path(private) / 'chaos-route.json'
            route.write_text(json.dumps(CONFIG))
            route.chmod(0o600)
            argv = [str(SCRIPT), 'host-check', '--class', 'synthetic', '--private-dir', private]
            with (patch.object(sys, 'argv', argv), patch.object(sys, 'stdout', StringIO()) as output,
                  patch.object(subprocess, 'check_output', return_value=json.dumps([link]).encode()),
                  self.assertRaises(SystemExit) as exit_status):
                POLICY['main']()
        self.assertEqual(exit_status.exception.code, 1)
        self.assertEqual(json.loads(output.getvalue()), dict(carrier=True, address=False))

    def test_host_check_missing_route(self):
        with tempfile.TemporaryDirectory() as private:
            result = subprocess.run([sys.executable, '-IB', SCRIPT, 'host-check', '--class', 'synthetic',
                                     '--private-dir', private], capture_output=True)
        self.assertEqual(result.returncode, 1)
        self.assertEqual(result.stderr, b'')
        status = json.loads(result.stdout)
        self.assertEqual(set(status), {'carrier', 'address'})
        self.assertIs(status['carrier'], False)
        self.assertIs(status['address'], False)

    def test_pin(self):
        with tempfile.TemporaryDirectory(dir='/tmp') as root:
            private, lease = (Path(root) / name for name in ('private', 'lease'))
            for path in (private, lease):
                path.mkdir(mode=0o700)
            fixture(private, lease)
            relay, chaos = private / 'relay.conf', lease / 'chaos.json'
            for path in (relay, chaos):
                self.assertEqual(path.stat().st_mode & 0o7777, 0o600)
                self.assertEqual(path.stat().st_nlink, 1)
            self.assertEqual(json.loads(chaos.read_bytes()), {k: CONFIG[k] for k in
                             ('subnet', 'bridge_address', 'usim_address', 'ttest_address', 'reserved_addresses', 'names')})
            self.assertEqual(relay.read_text().splitlines(), ['ttest-cadr-relay 2', 'local 127.0.0.1 32101 32102',
                             'device lo', 'bridge 127.0.0.2 32103',
                             *(f'{n} {lease / n} {hashlib.sha256(n.encode()).hexdigest()}' for n in ('launcher', 'booking')),
                             f'keep {lease}'])
            def pin(keeps):
                POLICY['pin'](private, lease, 'synthetic', lease / 'launcher', lease / 'booking', keeps)

            with self.assertRaises(ValueError):
                pin([])
            relay.unlink()
            with self.assertRaises(FileExistsError):
                pin([])
            chaos.unlink()
            for keep in (private, lease, Path(root), lease / 'launcher'):
                with self.subTest(keep=keep), self.assertRaises(ValueError):
                    pin([keep])
            container = Path(root) / 'projects'
            checkout = container / 'checkout'
            docs = checkout / 'private-docs'
            for path in (docs / 'x', checkout / 'scripts'):
                path.mkdir(parents=True)
            for keep in (checkout, docs, docs / 'x', checkout / 'scripts', container):
                with self.subTest(keep=keep):
                    with self.assertRaises(ValueError):
                        pin([keep])
                    self.assertFalse(os.path.lexists(relay))
                    self.assertFalse(os.path.lexists(chaos))
                relay.unlink(missing_ok=True)
                chaos.unlink(missing_ok=True)
            clean = container / 'clean'
            clean.mkdir()
            pin([clean])
            self.assertIn(f'keep {clean}', relay.read_text().splitlines())
            relay.unlink()
            chaos.unlink()
            for field in ('bridge_ip', 'local_ip', 'bridge_port', 'ttest_port', 'usim_port', 'local_if'):
                config = dict(CONFIG, names=[f"node-{CONFIG[field]}"])
                (private / 'chaos-route.json').write_text(json.dumps(config))
                with self.subTest(field=field), self.assertRaises(ValueError):
                    pin([])
            self.assertFalse(relay.exists() or chaos.exists())

    def test_file(self):
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / 'route'
            with self.assertRaises(FileNotFoundError):
                POLICY['read_config'](path)
            path.write_text(json.dumps(CONFIG)); path.chmod(0o600)
            self.assertEqual(CONFIG, POLICY['read_config'](path))
            link = path.with_name('link'); link.symlink_to(path)
            with self.assertRaises(OSError):
                POLICY['read_config'](link)
            path.chmod(0o640)
            with self.assertRaises(ValueError):
                POLICY['read_config'](path)
            path.chmod(0o600); path.write_text(json.dumps(CONFIG)[:-1] + ',"subnet":"0o247"}')
            with self.assertRaises(ValueError):
                POLICY['read_config'](path)

    def test_inputs(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            rows = ['Staged path (relative to this manifest) | bytes | SHA-256 | museum source path (relative to inspection checkout)']
            for name in sorted(INPUT['NAMES']):
                f = root / name; data = name.encode(); f.write_bytes(data); f.chmod(0o500 if name == 'usim' else 0o400)
                rows.append(f'{name} | {len(data)} | {hashlib.sha256(data).hexdigest()} | unused')
            m = root / 'MANIFEST.txt'; m.write_text('\n'.join(rows)); m.chmod(0o400)
            digest = hashlib.sha256(m.read_bytes()).hexdigest(); verify = INPUT['verify']
            self.assertEqual(set(verify(root, digest)), INPUT['NAMES'])
            with self.assertRaises(ValueError):
                verify(root, '0' * 64)
            f = root / 'ucadr.sym'; f.chmod(0o600); f.write_bytes(b'x' * f.stat().st_size); f.chmod(0o400)
            with self.assertRaises(ValueError):
                verify(root, digest)
            f.unlink(); f.symlink_to(root / 'usim')
            with self.assertRaises(OSError):
                verify(root, digest)


if __name__ == '__main__':
    unittest.main()
