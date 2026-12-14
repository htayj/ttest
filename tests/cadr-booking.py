from copy import deepcopy
import ipaddress
import json
from pathlib import Path
import runpy
import shutil
import subprocess
import sys
import tempfile
import time
import unittest
from unittest.mock import patch


ROOT = Path(__file__).resolve().parents[1]
BOOK = runpy.run_path(str(ROOT / 'scripts/cadr-booking.py'))
L = BOOK['L']
CONFIG = runpy.run_path(str(ROOT / 'tests/cadr-offline.py'))['CONFIG']
DOCUMENTATION = ipaddress.IPv4Address('198.51.100.0')
ABSENT = dict(local_ip=str(DOCUMENTATION + 77), bridge_ip=str(DOCUMENTATION + 78), local_if='eth0',
              bridge_port=47000 + 11, usim_port=47000 + 12, ttest_port=47000 + 13)


class Booking(unittest.TestCase):
    def test_roster_export_preflight(self):
        roster = L['live_files'](ROOT)
        listed = subprocess.run([sys.executable, '-IB', ROOT / 'scripts/cadr-booking.py', 'roster'], capture_output=True,
                                text=True, check=True)
        self.assertEqual(listed.stdout.splitlines(), sorted(roster))
        exe = str(Path(sys.executable).resolve())
        reader = runpy.run_path(str(ROOT / 'scripts/e2e-ladder-reader.py'))
        glx = runpy.run_path(str(ROOT / 'scripts/cadr-display.py'))['GLX']
        with tempfile.TemporaryDirectory() as d:
            root = Path(d).resolve()
            export, lease, inputs, private = root / 'candidate', root / 'lease', root / 'inputs', root / 'private'
            for name in roster:
                (export / name).parent.mkdir(parents=True, exist_ok=True)
                shutil.copyfile(ROOT / name, export / name)
            lease.mkdir()
            inputs.mkdir()
            private.mkdir(mode=0o700)
            manifest = inputs / 'MANIFEST.txt'
            manifest.write_text('synthetic')
            book = [sys.executable, '-IB', export / 'scripts/cadr-booking.py']
            exact = subprocess.run(book + ['roster', '--exact'], capture_output=True, text=True)
            self.assertEqual((exact.returncode, exact.stdout.splitlines()), (0, sorted(roster)))
            programs = [f'--{k}={exe}' for k in sorted(L['LIVE_PROGRAMS'] - {'glx', 'xdotool', 'import'})]
            programs += [f'--glx={glx}', f"--xdotool={reader['XDO']}", f"--import={reader['CAPTURE']}"]
            pins = export / 'pins.json'
            pins.write_bytes(subprocess.run(book + ['pins', *programs], capture_output=True, check=True).stdout)
            self.assertEqual(json.loads(pins.read_bytes())['files'], roster)
            booking = export / 'booking.json'
            deadlines = [str(n) for n in (60, 90, 1800, 1200, 1200, 1200, 1200)]
            booking.write_bytes(subprocess.run(book + ['booking', pins, 'setup', 'example', lease, inputs, L['digest'](manifest),
                                                       *deadlines], capture_output=True, check=True).stdout)
            plan = json.loads(booking.read_bytes())
            self.assertEqual(plan['keeps'], [str(lease), str(export)])
            self.assertEqual(subprocess.run(book + ['roster', '--exact'], capture_output=True).returncode, 0)
            digest = L['digest'](booking)
            driver = runpy.run_path(str(export / 'scripts/e2e-cadr-driver.py'))
            config = dict(CONFIG, **ABSENT)
            relay = ['ttest-cadr-relay 2', 'local {local_ip} {usim_port} {ttest_port}'.format_map(config), 'device eth0',
                     'bridge {bridge_ip} {bridge_port}'.format_map(config),
                     'launcher ' + driver['POLICY']['file_pin'](export / 'scripts/e2e-cadr.py'), f'booking {booking} {digest}',
                     *('keep ' + p for p in plan['keeps'])]
            started = time.monotonic()
            with patch.dict(driver['preflight'].__globals__, read_config=lambda *_: config,
                            private_bytes=lambda *_: '\n'.join(relay).encode()):
                self.assertEqual(driver['preflight'](booking, digest, 'example-p', 'probe', private), (plan, config))
            elapsed = time.monotonic() - started
            files = [p for p in export.rglob('*') if p.is_file()]
            print(f'roster export preflight with the real keep scan: {len(files)} files, '
                  f'{sum(p.stat().st_size for p in files)} bytes, {elapsed:.1f} s', file=sys.stderr)
            self.assertLess(elapsed, 120)
            for plant in (export / 'results/run.lisp', export / 'scripts/stray.py'):
                plant.parent.mkdir(exist_ok=True)
                plant.write_text('(run)')
                with self.subTest(plant=plant):
                    self.assertEqual(subprocess.run(book + ['roster', '--exact'], capture_output=True).returncode, 1)
                plant.unlink()
            self.assertEqual(subprocess.run(book + ['roster', '--exact'], capture_output=True).returncode, 0)
    def test_inventory_command(self):
        supported = ('fs_root_directory state_filename screenshot_filename kbd monitor grab_keyboard geometry scale '
                     'scale_filter allow_resize beep_amplitude special_key prommcr_filename promsym_filename mcrsym_filename '
                     'hosts backend myname bridgeip bridgeport bridgeport_local bridgechaos disk0').split()
        with tempfile.TemporaryDirectory() as d:
            binary = Path(d, 'subject')
            check = [sys.executable, '-IB', ROOT / 'scripts/cadr-booking.py', 'inventory', binary,
                     Path(shutil.which('readelf')).resolve()]
            for keys, expected in [(supported, True), (supported[:-1], False)]:
                literals = '\\0'.join(keys)
                source = f'const char keys[] = "{literals}"; int main(void) {{ return 99; }}'
                subprocess.run(['cc', '-x', 'c', '-', '-o', binary], input=source, text=True, check=True)
                result = subprocess.run(check, capture_output=True)
                self.assertEqual((result.returncode, json.loads(result.stdout)),
                                 (0 if expected else 1, {'runtime': True, 'keys': expected}))

    def test_scopes_and_omissions(self):
        exe = str(Path(sys.executable).resolve())
        reader = runpy.run_path(str(ROOT / 'scripts/e2e-ladder-reader.py'))
        programs = dict.fromkeys(L['LIVE_PROGRAMS'], exe)
        programs.update(glx=runpy.run_path(str(ROOT / 'scripts/cadr-display.py'))['GLX'], xdotool=reader['XDO'], **{'import': reader['CAPTURE']})
        pins = BOOK['pins'](programs)
        with tempfile.TemporaryDirectory() as d:
            lease, inputs = Path(d, 'lease'), Path(d, 'inputs')
            lease.mkdir()
            inputs.mkdir()
            manifest = inputs / 'MANIFEST.txt'
            manifest.write_text('synthetic')
            deadlines = [60, 90, 1800, 1200, 1200, 1200, 1200]
            with self.assertRaises(ValueError):
                BOOK['booking'](pins, 'setup', 'example', deadlines, lease, inputs, '0' * 64)
            for scope, step in [('setup', 'p'), ('sessions', 's1')]:
                plan = BOOK['booking'](pins, scope, 'example', deadlines, lease, inputs, L['digest'](manifest))
                def check(p):
                    path = Path(d, 'booking')
                    path.write_text(json.dumps(p))
                    return L['booking'](path, L['digest'](path), 'example-' + step, L['LIVE_STEPS'][step], ROOT)
                self.assertEqual(check(plan), plan)
                self.assertEqual(str(inputs) in plan['keeps'], scope == 'sessions')
                wrong = deepcopy(plan)
                if scope == 'sessions':
                    wrong['keeps'].remove(str(inputs))
                    with self.assertRaises(ValueError):
                        check(wrong)
                else:
                    nested = lease / 'nested'
                    nested.mkdir()
                    alias = Path(d, 'alias')
                    alias.symlink_to(ROOT / 'scripts', target_is_directory=True)
                    for path in (nested, ROOT / 'scripts', alias):
                        candidate = deepcopy(plan)
                        candidate['inputs']['directory'] = str(path)
                        with self.subTest(path=path), self.assertRaises(ValueError):
                            check(candidate)
                    hidden, dangling = deepcopy(plan), deepcopy(plan)
                    hidden['inputs']['directory'] = str(Path(d, 'hidden'))
                    dangling['inputs']['directory'] = str(Path(d, 'dangling'))
                    Path(d, 'dangling').symlink_to(Path(d, 'hidden'), target_is_directory=True)
                    for role in ('probe', 'acceptance'):
                        for visible in (plan, dangling):
                            with self.subTest(role=role, inputs=visible['inputs']['directory']), self.assertRaises(ValueError):
                                L['live_plan'](visible, ROOT, role, masked=True)
                        L['live_plan'](hidden, ROOT, role, masked=True)
                    unpinned = deepcopy(plan)
                    unpinned['programs']['glx'] = [exe, L['digest'](Path(exe))]
                    with self.assertRaises(ValueError):
                        check(unpinned)
                    wrong['keeps'].append(str(inputs))
                    private = Path(d, 'private')
                    private.mkdir(mode=0o700)
                    driver = runpy.run_path(str(ROOT / 'scripts/e2e-cadr-driver.py'))
                    preflight = driver['preflight']
                    config = dict(local_ip='127.0.0.1', bridge_ip='127.0.0.2', local_if='lo',
                                  bridge_port=30001, usim_port=30002, ttest_port=30003)
                    for gen in ('p', 'a'):
                        role = L['LIVE_STEPS'][gen]
                        for candidate in (plan, wrong):
                            path = Path(d, 'booking')
                            path.write_text(json.dumps(candidate))
                            digest = L['digest'](path)
                            args = path, digest, 'example-' + gen, role
                            relay = ['ttest-cadr-relay 2', 'local 127.0.0.1 30002 30003', 'device lo',
                                     'bridge 127.0.0.2 30001', 'launcher ' + driver['POLICY']['file_pin'](ROOT / 'scripts/e2e-cadr.py'),
                                     f'booking {path} {digest}', *('keep ' + p for p in candidate['keeps'])]
                            with patch.dict(preflight.__globals__, read_config=lambda *_: config,
                                            private_bytes=lambda *_: '\n'.join(relay).encode(), keep_scan=lambda *_: None):
                                if candidate is plan:
                                    self.assertEqual(preflight(*args, private), (plan, config))
                                else:
                                    with self.assertRaises(ValueError):
                                        L['booking'](*args, ROOT)
                                    with self.assertRaises(ValueError):
                                        preflight(*args, private)
                for group, key in [('files', 'ttest.asd'), ('files', 'scripts/cadr-writers.py'), ('files', 'src/serve.lisp'),
                                   ('programs', 'cell'), ('generations', 'example-s5'), ('inputs', 'manifest')]:
                    wrong = deepcopy(plan)
                    del wrong[group][key]
                    with self.subTest(group=group, key=key), self.assertRaises((ValueError, KeyError)):
                        check(wrong)
                for field, value in [('deadline', 1801), ('role', 'acceptance')]:
                    wrong = deepcopy(plan)
                    wrong['generations']['example-s1'][field] = value
                    with self.assertRaises(ValueError):
                        check(wrong)


if __name__ == '__main__':
    unittest.main()
