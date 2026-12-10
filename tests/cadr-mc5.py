import errno
import hashlib
import json
import os
from pathlib import Path
import runpy
import subprocess
import sys
import tempfile
import unittest
from unittest.mock import patch


ROOT = Path(__file__).resolve().parents[1]
SCRIPTS = ROOT / 'scripts'
sys.path.insert(0, str(SCRIPTS))
from private_tokens import Scanner

STATE = runpy.run_path(str(SCRIPTS / 'e2e-cadr.py'))
VAULT = runpy.run_path(str(SCRIPTS / 'cadr-vault.py'))
CODEC = runpy.run_path(str(SCRIPTS / 'cadr-export.py'))
DRIVER = runpy.run_path(str(SCRIPTS / 'e2e-cadr-driver.py'))
WRITERS = runpy.run_path(str(SCRIPTS / 'cadr-writers.py'))
CONFIG = runpy.run_path(str(Path(__file__).with_name('cadr-offline.py')))['CONFIG']
CHAOS = json.dumps({k: CONFIG[k] for k in ('subnet', 'bridge_address', 'usim_address', 'ttest_address',
                                           'reserved_addresses', 'names')}).encode()
LIVE = dict(CONFIG, local_ip='192.0.2.10', bridge_ip='192.0.2.1', local_if='eth0')
TIER1 = [LIVE['bridge_ip'], LIVE['local_ip'], *(str(LIVE[k]) for k in ('bridge_port', 'usim_port', 'ttest_port'))]
RELAY = {k: {'forwarded': 1, 'drained': 0, 'empty': 0, 'error': 0} for k in ('u-out', 'u-in', 't-out', 't-in')}
TEARDOWN = dict.fromkeys(('processes', 'namespace', 'ports', 'vault', 'disk', 'lease'), True)


def inputs(folder):
    folder.mkdir(mode=0o700)
    rows = ['Staged path (relative to this manifest) | bytes | SHA-256 | museum source path (relative to inspection checkout)']
    for name in VAULT['INPUTS']['NAMES']:
        p = folder / name
        data = b'synthetic ' + name.encode()
        p.write_bytes(data)
        p.chmod(0o500 if name == 'usim' else 0o400)
        rows.append(f'{name} | {len(data)} | {hashlib.sha256(data).hexdigest()} | fixture')
    manifest = folder / 'MANIFEST.txt'
    manifest.write_text('\n'.join(rows))
    manifest.chmod(0o400)
    return hashlib.sha256(manifest.read_bytes()).hexdigest()


def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def ladder_record():
    side = {'accept': {'source_matched': True, 'argument_length': 0, 'elapsed_ms': 1200, 'rfcs': 1},
            'reader': {'window': True, 'registered': True, 'match': True, 'cells': 64}, 'path': [True], 'steps': [True, False],
            'form': 2, 'refused': 0, 'stopped': 'complete', 'elapsed_ms': 9000}
    return {'status': 'ladder', 'inventory': {'copied_bytes': 1 << 20, 'runtime': True, 'keys': True},
            'boot': {'window': True, 'ready': True, 'released': True, 'attested': True, 'elapsed_ms': 20000},
            'ladders': {'supdup': dict(side, negotiated={'variables': 6, 'width': 80, 'height': 24}),
                        'telnet': dict(side, negotiated={'local_echo': True, 'remote_sga': False})},
            'gate': {'out-forwarded': 3, 'out-rfc-ttest': 1}, 'messages': {'unknown': 2}}


class Offline(unittest.TestCase):
    def test_launcher_state(self):
        status = '\n'.join(k + ': 0' for k in ('CapInh', 'CapPrm', 'CapEff', 'CapBnd', 'CapAmb')) + '\nNoNewPrivs: 1'
        row = lambda a, b, i: f'0: 0100007F:{a:04X} 0100007F:{b:04X} 01 0 0 0 0 0 {i}\n'
        udp = 'head\n' + row(21100, 21102, 1) + row(21101, 21103, 2)
        with tempfile.TemporaryDirectory() as d:
            private = Path(d, 'masked')
            args = [{'lo'}, 'head\n', udp, set(), status, private]
            check = STATE['check_state']
            check(*args)
            for i, wrong in [(0, {'lo', 'eth0'}), (1, 'head\nroute\n'), (2, 'head\n'), (2, udp + row(21105, 21104, 3)),
                             (3, {2}), (4, status.replace('CapBnd: 0', 'CapBnd: 1')),
                             (4, status.replace('NoNewPrivs: 1', 'NoNewPrivs: 0')), (5, Path(d))]:
                with self.subTest(i=i), self.assertRaises(ValueError):
                    check(*args[:i], wrong, *args[i+1:])
            refusal = subprocess.run([sys.executable, '-IB', SCRIPTS/'e2e-cadr.py', 'ladder', 'synthetic-test', private, '0'*64],
                                     capture_output=True, timeout=40)
            self.assertEqual((refusal.returncode, refusal.stdout, refusal.stderr), (70, b'', b''))
            opened = []
            main = STATE['main']
            saved = {k: main.__globals__[k] for k in ('booking', 'check_dispatch', 'check_vault')}
            try:
                main.__globals__['booking'] = lambda *a: opened.append(a)
                main.__globals__['check_dispatch'] = lambda script: None
                main.__globals__['check_vault'] = lambda: None
                with patch.dict(os.environ, dict.fromkeys(STATE['ENV'], 'C'), clear=True), \
                        self.assertRaises((ValueError, OSError, KeyError)):
                    main(['ladder', 'synthetic-test', str(private), '0'*64])
            finally:
                main.__globals__.update(saved)
            self.assertEqual(opened, [])

    def test_launcher_booking(self):
        with tempfile.TemporaryDirectory() as d:
            root = Path(d)
            (root / 'scripts').mkdir()
            for name in ('e2e-cadr.py', 'e2e-cadr-driver.py'):
                (root / 'scripts' / name).write_text(name)
            python = str(Path(sys.executable).resolve())
            plan = {'schema': 'ttest-cadr-booking 1', 'generations': {'g1': {'role': 'acceptance', 'deadline': 120}},
                    'files': {f'scripts/{n}': sha(root / 'scripts' / n) for n in ('e2e-cadr.py', 'e2e-cadr-driver.py')},
                    'programs': {'core': [python, sha(python)]}}
            path = root / 'booking.json'
            def check(data, role='acceptance', generation='g1'):
                path.write_text(json.dumps(data))
                return STATE['booking'](path, sha(path), generation, role, root)
            self.assertEqual(check(plan), plan)
            for wrong in [dict(plan, schema='other'), dict(plan, files=dict(plan['files'], **{'scripts/e2e-cadr.py': '0'*64})),
                          dict(plan, programs={'core': [python, '0'*64]}), dict(plan, programs={'core': [d, '0'*64]}),
                          dict(plan, files=dict(plan['files'], **{'../x': '0'*64})),
                          dict(plan, generations={'g1': {'role': 'acceptance', 'deadline': 5}})]:
                with self.subTest(wrong=wrong), self.assertRaises((ValueError, OSError, KeyError)):
                    check(wrong)
            for role, generation in (('ladder', 'g1'), ('acceptance', 'g2')):
                with self.assertRaises((ValueError, KeyError)):
                    check(plan, role, generation)
            path.write_text(json.dumps(plan))
            with self.assertRaises(ValueError):
                STATE['booking'](path, '0'*64, 'g1', 'acceptance', root)

    def test_disk(self):
        disk = VAULT['DISK']
        with tempfile.TemporaryDirectory() as d:
            root = Path(d)
            source = root/'inputs'
            manifest = inputs(source)
            inode, before = (source/disk).stat(), sha(source/disk)
            for n in range(2):
                dest = root/str(n)
                with VAULT['BootCopy'](source, dest, manifest) as size:
                    self.assertGreater(size, 0)
                    self.assertFalse(os.path.samestat(inode, (dest/disk).stat()))
                    self.assertEqual((dest/disk).stat().st_nlink, 1)
                    self.assertEqual((dest/disk).read_bytes(), (source/disk).read_bytes())
                    (dest/disk).write_bytes(b'boot writes')
                self.assertTrue(os.path.samestat(inode, (source/disk).stat()))
                self.assertEqual(sha(source/disk), before)
            for name, fault in [('short', lambda *args: 0), ('full', OSError(errno.ENOSPC, 'full'))]:
                with patch('os.write', side_effect=fault), self.assertRaises((ValueError, OSError)):
                    with VAULT['BootCopy'](source, root/name, manifest):
                        self.fail('writable boot on incomplete copy')
            with self.assertRaises(FileExistsError):
                with VAULT['BootCopy'](source, dest, manifest):
                    self.fail('reused boot copy')
            copy = VAULT['BootCopy']
            saved = copy.__enter__.__globals__['BUDGET']
            try:
                copy.__enter__.__globals__['BUDGET'] = 1024
                with self.assertRaises(ValueError):
                    with copy(source, root/'budget', manifest):
                        self.fail('copy over budget')
            finally:
                copy.__enter__.__globals__['BUDGET'] = saved
            self.assertFalse((root/'budget').exists())
            (source/disk).chmod(0o600)
            (source/disk).write_bytes(b'synthetic ' + b'x' * len(disk))
            (source/disk).chmod(0o400)
            with self.assertRaises(ValueError):
                with copy(source, root/'changed', manifest):
                    self.fail('changed source accepted')

    def test_inventory(self):
        with tempfile.TemporaryDirectory() as d:
            binary = Path(d, 'usim')
            binary.write_bytes(b'\0'.join(k.encode() for k in WRITERS['KEYS']) + b'\0')
            python = Path(sys.executable).resolve()
            elf = {'-l': f'      [Requesting program interpreter: {python}]\n',
                   '-d': f' 0x1d (RUNPATH) Library runpath: [{python.parent}]\n 0x1 (NEEDED) Shared library: [{python.name}]\n'}
            def fake(argv, **kwargs):
                return elf[argv[2]]
            inventory = VAULT['inventory']
            with patch('subprocess.check_output', side_effect=fake):
                self.assertEqual(inventory(binary, WRITERS['KEYS'], 'readelf'), (True, True))
                self.assertEqual(inventory(binary, WRITERS['KEYS'] + ('unknown_key',), 'readelf'), (True, False))
                elf['-l'] = '      [Requesting program interpreter: /nix/store/missing-ld.so]\n'
                self.assertEqual(inventory(binary, WRITERS['KEYS'], 'readelf')[0], False)
                elf['-l'] = ''
                self.assertEqual(inventory(binary, WRITERS['KEYS'], 'readelf')[0], False)

    def test_writers(self):
        with tempfile.TemporaryDirectory(dir='/dev/shm') as vault, tempfile.TemporaryDirectory() as outside:
            work = Path(vault).resolve()
            with self.assertRaises(ValueError):
                WRITERS['write'](Path(outside).resolve(), CHAOS)
            self.assertEqual(os.listdir(outside), [])
            values, scripts = WRITERS['write'](work, CHAOS)
            self.assertEqual(sorted(os.listdir(work)), ['hosts', 'keystrokes.json', 'usim.ini'])
            config = (work / 'usim.ini').read_text()
            self.assertEqual(WRITERS['emitted'](config), WRITERS['KEYS'])
            self.assertIn('bridgeip = 127.0.0.1\n', config)
            self.assertIn(f"bridgechaos = {int(CONFIG['bridge_address'][2:], 8):o}\n", config)
            for name in os.listdir(work):
                data = (work / name).read_text()
                for value in TIER1:
                    self.assertNotIn(value, data, name)
            argv = ['cell', str(work / 'inputs/usim'), '-c', str(work / 'usim.ini')]
            env = {'DISPLAY': ':91', 'HOME': str(work), 'TMPDIR': str(work), 'XAUTHORITY': str(work / 'Xauthority'),
                   'SDL_VIDEODRIVER': 'x11', 'SDL_AUDIODRIVER': 'dummy', 'LC_ALL': 'C', 'TTEST_VAULT': '/dev/shm'}
            for value in TIER1:
                self.assertFalse(any(value in a for a in argv + list(env.values())))
            self.assertEqual([len(scripts[p]) for p in ('supdup', 'telnet')], [3, 3])
            self.assertEqual(scripts['supdup'][0][1], ['Return'])
            name, address = CONFIG['names'][0], f"{int(CONFIG['ttest_address'][2:], 8):o}"
            self.assertEqual(scripts['supdup'][0][0], [c if c.isalnum() else WRITERS['SYMBOLS'][c]
                                                       for c in f'(supdup "{name}")'])
            self.assertEqual(scripts['telnet'][1][0], [c if c.isalnum() else WRITERS['SYMBOLS'][c]
                                                       for c in f'(telnet #o{address})'])
            with self.assertRaises(FileExistsError):
                WRITERS['write'](work, CHAOS)
        tracked = WRITERS['TEMPLATE'].read_bytes()
        WRITERS['template'](tracked)
        scanner = Scanner(CONFIG)
        self.assertEqual([h for h in scanner.hits(tracked) if h[3] == 1], [])
        for planted in (tracked.replace(b'{TTEST_NAME}', b'museum-test-9'), tracked.replace(b'{TTEST_NAME}', b'{TTEST_PORT}'),
                        tracked.replace(b'"key", "Return"', b'"key", "Return Return"', 1)):
            with self.assertRaises(ValueError):
                WRITERS['template'](planted)
        for wrong in [dict(json.loads(CHAOS), extra=1), dict(json.loads(CHAOS), usim_address=CONFIG['ttest_address']),
                      dict(json.loads(CHAOS), names=['bad name']), dict(json.loads(CHAOS), subnet='0o1')]:
            with self.assertRaises(ValueError):
                WRITERS['chaos'](json.dumps(wrong).encode())

    def test_export(self):
        export, inner = CODEC['export'], CODEC['inner']
        failed = {'status': 'failed', 'reason': 'state'}
        packet = dict(failed, role='ladder', relay=None, teardown=TEARDOWN)
        self.assertEqual(json.loads(export(json.dumps(packet).encode())), packet)
        full = dict(ladder_record(), role='ladder', relay=RELAY, teardown=TEARDOWN)
        self.assertEqual(json.loads(export(json.dumps(full).encode())), full)
        self.assertEqual(inner(json.dumps(ladder_record()).encode()), ladder_record())
        with self.assertRaises(ValueError):
            inner(json.dumps(full).encode())
        marked = 'MARKED 192.0.2.77 stderr'
        plants = [dict(packet, stderr=marked), dict(packet, reason=marked), dict(packet, sibling=marked),
                  dict(packet, reason=False), dict(full, gate={marked: 1}), dict(full, messages={'permission': marked}),
                  dict(full, ladders=dict(full['ladders'], supdup=dict(full['ladders']['supdup'], stderr=marked))),
                  dict(full, ladders=dict(full['ladders'], telnet=dict(full['ladders']['telnet'], stopped='reader'))),
                  dict(full, ladders=dict(full['ladders'], telnet=dict(full['ladders']['telnet'], accept=None))),
                  dict(full, boot=dict(full['boot'], elapsed_ms=-1)), dict(full, teardown=dict(TEARDOWN, disk='yes')),
                  dict(full, relay=dict(RELAY, extra=RELAY['u-in']))]
        for plant in plants:
            with self.subTest(plant=plant), self.assertRaises(ValueError):
                export(json.dumps(plant).encode())
        for data in (b'{"status":"failed","reason":"MARKED","reason":"state"}', b'[]', b'', b'{"status": NaN}',
                     json.dumps(dict(packet, pad='x' * CODEC['MAX_RECORD'])).encode()):
            with self.assertRaises(ValueError):
                export(data)
        outer = DRIVER['outer']
        for data in (json.dumps(dict(failed, stderr=marked)).encode(), marked.encode(), b''):
            record = outer(data, 'peer', 'ladder', None, TEARDOWN)
            self.assertEqual(json.loads(record), dict(packet, reason='peer'))
            self.assertNotIn(b'MARKED', record)
        main = STATE['main']
        saved = {k: main.__globals__[k] for k in ('preflight', 'booking', 'run')}
        read, write = os.pipe()
        try:
            def explode(*args):
                raise ValueError(marked)
            main.__globals__.update(preflight=lambda here: None, booking=lambda *a: {}, run=explode)
            stdout = os.dup(1)
            os.dup2(write, 1)
            try:
                code = main(['ladder', 'g1', '/nonexistent', '0' * 64])
            finally:
                os.dup2(stdout, 1)
                os.close(stdout)
            os.close(write)
            self.assertEqual((code, os.read(read, 4096)), (70, b'{"reason":"state","status":"failed"}\n'))
        finally:
            main.__globals__.update(saved)
            os.close(read)

    def test_keeps(self):
        with tempfile.TemporaryDirectory() as root:
            path = Path(root, 'untracked')
            path.write_text('public')
            scan = DRIVER['keep_scan']
            scan([Path(root)], CONFIG)
            for plant in (CONFIG['bridge_ip'], str(CONFIG['usim_port']), f"#x{CONFIG['ttest_port']:x}"):
                path.write_text(plant)
                with self.assertRaises(ValueError):
                    scan([Path(root)], CONFIG)
            path.write_text('public')
            path.rename(path.with_name(CONFIG['bridge_ip']))
            with self.assertRaises(ValueError):
                scan([Path(root)], CONFIG)

    def test_driver(self):
        parse = DRIVER['parse_status']
        ready = 'ready class=live\n' + ''.join(f'count flow={k} forwarded=1 drained=0 empty=0 error=0\n' for k in RELAY)
        self.assertEqual(parse(ready), (True, RELAY, False))
        self.assertEqual(parse(ready + 'down reason=pump-exit flow=u-in value=1\n')[2], True)
        self.assertEqual(parse('down reason=host-socket value=13\n'), (False, None, True))
        self.assertEqual(parse(ready.rsplit('count', 1)[0])[1], None)
        with self.assertRaises(ValueError):
            parse(ready + 'count flow=x forwarded=1 drained=0 empty=0 error=0\n')
        with tempfile.TemporaryDirectory() as d:
            root = Path(d)
            (root / 'scripts').mkdir()
            for name in ('e2e-cadr.py', 'e2e-cadr-driver.py'):
                (root / 'scripts' / name).write_text(name)
            python = str(Path(sys.executable).resolve())
            program = [python, sha(python)]
            plan = {'files': {f'scripts/{n}': sha(root / 'scripts' / n) for n in ('e2e-cadr.py', 'e2e-cadr-driver.py')},
                    'programs': {'helper': program, 'ip': program}, 'gate': {'mode': 'observe', 'broadcast': False, 'rate': 256},
                    'timing': {'boot': 300, 'quiet': 10, 'form': 60, 'ladder': 600}}
            DRIVER['pins'](plan, 'probe', root)
            for wrong in [dict(plan, programs=dict(plan['programs'], ip=[python, '0' * 64])),
                          dict(plan, programs=dict(plan['programs'], ip=[d, sha(python)])),
                          dict(plan, files=dict(plan['files'], **{'scripts/e2e-cadr.py': '0' * 64})),
                          dict(plan, gate=dict(plan['gate'], mode='open')), dict(plan, timing=dict(plan['timing'], boot=0))]:
                with self.subTest(wrong=wrong), self.assertRaises((ValueError, OSError)):
                    DRIVER['pins'](wrong, 'probe', root)
            with self.assertRaises(KeyError):
                DRIVER['pins'](plan, 'acceptance', root)
            lease, lock = root / 'lease', root / 'lock'
            lease.mkdir()
            lock.touch()
            state = {'pids': {2 ** 22 + 7}, 'net': None, 'mnt': None}
            self.assertEqual(DRIVER['teardown'](state, CONFIG, {}, 'probe', lease, 0), TEARDOWN)
            (lease / 'left').touch()
            self.assertFalse(DRIVER['teardown'](state, CONFIG, {}, 'probe', lease, 0)['lease'])
            (lease / 'left').unlink()
            self.assertFalse(DRIVER['teardown'](dict(state, pids={os.getpid()}), CONFIG, {}, 'probe', lease, 0)['processes'])
            probe = json.dumps({'status': 'probe', 'negatives': dict.fromkeys(('route', 'tcp', 'raw', 'ipv6', 'rebind'), True)})
            for records, expected in [('', 'admission'), ('down reason=host-socket value=13\n', 'state'), (ready, 'containment')]:
                fake = root / f'helper-{expected}'
                fake.write_text(f'#!{python} -I\nimport os,sys,time\nfd=int(sys.argv[sys.argv.index("--status-fd")+1])\n'
                                f'os.write(fd,{records.encode()!r})\nprint({probe!r},flush=True)\ntime.sleep(2)\n')
                fake.chmod(0o700)
                plan['programs']['helper'] = [str(fake), sha(fake)]
                plan['generations'] = {'g1': {'role': 'probe', 'deadline': 60}}
                record = json.loads(DRIVER['drive'](plan, CONFIG, 'probe', 'g1', lease, lock.stat()))
                self.assertEqual(record['status'], 'failed', expected)
                self.assertEqual(record['reason'], expected)
                self.assertEqual(record['relay'], RELAY if expected == 'containment' else None)


if __name__ == '__main__':
    unittest.main()
