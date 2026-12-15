from contextlib import nullcontext, redirect_stderr, redirect_stdout
from copy import deepcopy
from io import StringIO
import ipaddress
import json
import os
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

    def test_input_receipts(self):
        driver = runpy.run_path(str(ROOT / 'scripts/e2e-cadr-driver.py'))
        policy = driver['POLICY']
        names = runpy.run_path(str(ROOT / 'scripts/cadr-inputs.py'))['NAMES']
        programs = dict.fromkeys(L['LIVE_PROGRAMS'], str(Path(sys.executable).resolve()))
        reader = runpy.run_path(str(ROOT / 'scripts/e2e-ladder-reader.py'))
        programs.update(glx=runpy.run_path(str(ROOT / 'scripts/cadr-display.py'))['GLX'],
                        xdotool=reader['XDO'], **{'import': reader['CAPTURE']})
        pins = BOOK['pins'](programs)
        with tempfile.TemporaryDirectory() as d:
            root = Path(d).resolve()
            private = root / '.local/state/ttest-mc'
            inputs, lease, booking = root / 'inputs', root / 'lease', root / 'sessions.json'
            for directory in (private, inputs, lease):
                directory.mkdir(mode=0o700, parents=True)
            route = private / 'chaos-route.json'
            receipt = private / 'input-receipts.json'
            tool = [sys.executable, '-IB', ROOT / 'scripts/cadr-policy.py', 'input-receipts', '--class', 'synthetic',
                    '--private-dir', private]
            guard = [sys.executable, '-IB', ROOT / 'scripts/private-values-guard.py', 'tree']
            subnet = str(int(CONFIG['subnet'], 8)) + ' '
            port = str(CONFIG['usim_port'])
            disk = 'chaos ' + (CONFIG['bridge_address'] + ' ') * 8 + subnet * 29
            usim = 'chaos ' + subnet * 10 + port
            symbols = subnet * 3
            data = dict.fromkeys(names, 'clean')
            data.update({'disk-sys-303-0.img': disk, 'ucadr.sym': symbols, 'usim': usim})

            def book():
                rows = ['Staged path (relative to this manifest) | bytes | SHA-256 | museum source path (relative to inspection checkout)']
                for name, contents in sorted(data.items()):
                    path = inputs / name
                    path.touch(exist_ok=True)
                    path.chmod(0o600)
                    path.write_text(contents)
                    path.chmod(0o500 if name == 'usim' else 0o400)
                    rows.append(f'{name} | {path.stat().st_size} | {L["digest"](path)} | synthetic')
                manifest = inputs / 'MANIFEST.txt'
                manifest.touch(exist_ok=True)
                manifest.chmod(0o600)
                manifest.write_text('\n'.join(rows))
                manifest.chmod(0o400)
                plan = BOOK['booking'](pins, 'sessions', 'example', [60] * 7, lease, inputs, L['digest'](manifest))
                booking.write_text(json.dumps(plan))
                return plan['inputs']

            env = {k: v for k, v in os.environ.items() if not k.startswith('GIT_')}
            env.update(HOME=str(root), GIT_CONFIG_NOSYSTEM='1', GIT_CONFIG_GLOBAL=os.devnull)

            def run(args):
                return subprocess.run(args, cwd=root, env=env, capture_output=True)

            def refuse_writer(path, digest):
                result = run([*tool, path, digest])
                self.assertEqual((result.returncode, result.stdout, result.stderr), (1, b'', b'CADR policy refused\n'))
                self.assertFalse(receipt.exists())

            def check_guard(ok, path, digest, directory=inputs):
                result = run([*guard, directory, '--inputs-booking', path, digest])
                self.assertEqual(result.returncode, 0 if ok else 1)
                self.assertEqual((result.stdout, result.stderr),
                                 (b'', b'' if ok else b'private guard: could not verify scope or private settings\n'))

            def check(ok, directory=inputs):
                check_guard(ok, booking, L['digest'](booking), directory)
                out, err = StringIO(), StringIO()
                expected = nullcontext() if ok else self.assertRaises(ValueError)
                with redirect_stdout(out), redirect_stderr(err), expected:
                    receipts = policy['InputReceipts'](private, booked)
                    driver['keep_scan']([inputs, lease], CONFIG, receipts)
                self.assertEqual((out.getvalue(), err.getvalue()), ('', ''))

            self.assertEqual(run(['git', 'init', '-q']).returncode, 0)
            book()
            result = run([*guard, inputs])
            self.assertEqual((result.returncode, result.stdout, result.stderr), (0, b'', b'private guard: no values held\n'))
            check_guard(False, booking, L['digest'](booking))
            route.write_text(json.dumps(CONFIG))
            route.chmod(0o600)
            scanner = policy['Scanner'](CONFIG)
            self.assertEqual(list(scanner.hits(symbols.encode())), [])
            self.assertEqual([hit[3:] for hit in scanner.hits(symbols.encode(), b'ucadr.sym')], [(2, 'subnet')] * 3)
            for name, plant in [('usim', usim + ' ' + port), ('usim', usim.replace(port, CONFIG['bridge_address'])),
                                ('promh.sym', CONFIG['local_ip']), ('disk-sys-303-0.img', disk + subnet),
                                ('ucadr.sym', subnet * 2), ('ucadr.sym', subnet * 4)]:
                with self.subTest(name=name, size=len(plant)), patch.dict(data, {name: plant}):
                    book()
                    refuse_writer(booking, L['digest'](booking))
            booked = book()
            setup = root / 'setup.json'
            setup.write_text(json.dumps(BOOK['booking'](pins, 'setup', 'example', [60] * 7, lease, inputs, booked['manifest'])))
            invalid = [(booking, '0' * 64), (setup, L['digest'](setup))]
            for path, digest in invalid:
                with self.subTest(writer=path.name):
                    refuse_writer(path, digest)
            result = run([*tool, booking, L['digest'](booking)])
            counts = [[0, 0, 0], [8, 29, 0]] + [[0, 0, 0]] * 4 + [[0, 3, 0], [1, 10, 1]]
            self.assertEqual((result.returncode, result.stdout, result.stderr), (0, (json.dumps(counts) + '\n').encode(), b''))
            self.assertEqual(receipt.stat().st_mode & 0o7777, 0o600)
            original = receipt.read_bytes()
            for path, digest in invalid:
                with self.subTest(guard=path.name):
                    check_guard(False, path, digest)
            result = run([*tool, booking, L['digest'](booking)])
            self.assertEqual((result.returncode, result.stdout, result.stderr), (1, b'', b'CADR policy refused\n'))
            self.assertEqual(receipt.read_bytes(), original)
            check(True)
            with patch.dict(data, {'promh.sym': 'clean2'}):
                booked = book()
                check(False)
            booked = book()
            check(True)
            self.assertEqual(run([*guard, inputs]).returncode, 1)
            with self.assertRaises(ValueError):
                driver['keep_scan']([inputs], CONFIG)
            for change in [{'start': 0}, {'end': len(usim) - 1}, {'tier': True}, {'class': 'ip'}, {'sha256': '0' * 64}]:
                with self.subTest(field=next(iter(change))):
                    record = json.loads(original)
                    record['files']['usim'][-1].update(change)
                    receipt.write_text(json.dumps(record))
                    check(False)
            with self.subTest(field='tier/class swap'):
                record = json.loads(original)
                entries = record['files']['usim']
                number, = (entry for entry in entries if entry['tier'] == 1)
                subnet_entry = next(entry for entry in entries if entry['tier'] == 2)
                for key in ('tier', 'class'):
                    number[key], subnet_entry[key] = subnet_entry[key], number[key]
                receipt.write_text(json.dumps(record))
                policy['InputReceipts'](private, booked)
                check(False)
            receipt.write_bytes(original)
            receipt.chmod(0o644)
            check(False)
            receipt.chmod(0o600)
            shutil.copytree(inputs, lease, dirs_exist_ok=True)
            check(False, lease)
            for path in lease.iterdir():
                path.unlink()
            receipts = policy['InputReceipts'](private, booked)
            changed = usim.encode() + b' '
            with self.assertRaises(ValueError):
                receipts.check(inputs / 'usim', changed, policy['Scanner'](CONFIG).hits(changed, b'usim'))
            with self.assertRaises(ValueError):
                receipts.check(inputs / 'usim', changed, policy['driver_hits'](policy['driver_scanner'](CONFIG), changed), driver=True)
            (inputs / 'usim').chmod(0o600)
            (inputs / 'usim').write_text(usim + ' ')
            (inputs / 'usim').chmod(0o500)
            check(False)
            data['usim'] += ' '
            booked = book()
            check(False)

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
