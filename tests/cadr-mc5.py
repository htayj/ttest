import configparser
import errno
import hashlib
from itertools import product
import json
import os
from pathlib import Path
import runpy
import socket
import subprocess
import sys
import tempfile
import threading
import unittest
from types import SimpleNamespace
from unittest.mock import Mock, patch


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
            'form': 2, 'not_tried': [3], 'returned': 2, 'refused': 0, 'stopped': 'complete', 'elapsed_ms': 9000}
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
            plan = {'schema': 'ttest-cadr-booking 1', 'generations': {'g1': {'role': 'canary', 'deadline': 120}},
                    'files': {f'scripts/{n}': sha(root / 'scripts' / n) for n in ('e2e-cadr.py', 'e2e-cadr-driver.py')},
                    'programs': {k: [python, sha(python)] for k in STATE['PROGRAMS']['canary']}}
            path = root / 'booking.json'
            def check(data, role='canary', generation='g1'):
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
            net, *hosts = (work / 'hosts').read_text().splitlines()
            self.assertEqual(net, 'NET CHAOS, 7')
            self.assertEqual([line.split(', ')[:2] for line in hosts],
                             [[f"HOST {WRITERS['NAMES'][name]}", f'CHAOS {values[key]:o}']
                              for name, key in [('cadr', 'usim'), ('ttest', 'ttest'), ('bridge', 'bridge')]])
            sections = configparser.ConfigParser(interpolation=None)
            sections.read_string(config)
            self.assertEqual(dict(sections['usim']), {'fs_root_directory': str(work/'fs'), 'state_filename': str(work/'usim.state'),
                             'screenshot_filename': str(work/'final-framebuffer.pbm'), 'kbd': 'cadet', 'monitor': 'other',
                             'grab_keyboard': 'false', 'geometry': '0 0', 'scale': '1', 'scale_filter': 'nearest',
                             'allow_resize': 'false', 'beep_amplitude': '0', 'special_key': 'F12'})
            self.assertEqual(dict(sections['ucode']), {key: str(work/'fs/sys/ubin'/name) for key, name in
                             [('prommcr_filename', 'promh.mcr'), ('promsym_filename', 'promh.sym'), ('mcrsym_filename', 'ucadr.sym')]})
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
            self.assertEqual(scripts['boot'][1], ['Return'])
            name, address = CONFIG['names'][0], f"{int(CONFIG['ttest_address'][2:], 8):o}"
            for protocol in ('supdup', 'telnet'):
                octal, define, bare = scripts[protocol]
                for form, target in ((octal, f'#o{address}'), (define, '"TTEST-TYPED"'), (bare, f'"{name}"')):
                    self.assertEqual(form[-1], [c if c.isalnum() else WRITERS['SYMBOLS'][c]
                                                  for c in f'({protocol} {target})'])
                self.assertEqual([len(octal), len(define), len(bare)], [1, 2, 1])
            with self.assertRaises(FileExistsError):
                WRITERS['write'](work, CHAOS)
        tracked = WRITERS['TEMPLATE'].read_bytes()
        WRITERS['template'](tracked)
        plant = WRITERS['template'](tracked)
        plant['supdup'][0].append(['key', 'Return'])
        with self.assertRaises(ValueError):
            WRITERS['template'](json.dumps(plant))
        plant = WRITERS['template'](tracked)
        step = plant['telnet'][1][-1]
        text = step[1]
        for malformed in (text[:-1], text[1:], '()', '(' + 'x' * 159 + ')'):
            step[1] = malformed
            with self.subTest(form=malformed), self.assertRaises(ValueError):
                WRITERS['template'](json.dumps(plant))
        scanner = Scanner(CONFIG)
        self.assertEqual([h for h in scanner.hits(tracked) if h[3] == 1], [])
        self.assertEqual(scripts['leave'], [['F2'], ['q']])
        for planted in (tracked.replace(b'1985', b'1986'), tracked.replace(b'{TTEST_NAME}', b'museum-test-9'), tracked.replace(b'{TTEST_NAME}', b'{TTEST_PORT}'),
                        tracked.replace(b'"key", "Return"', b'"key", "Return Return"', 1),
                        tracked.replace(b'["key", "F2"], ', b''), tracked.replace(b'"q"', b'"d"'),
                        tracked.replace(b'  "leave": [["key", "F2"], ["key", "q"]],\n', b'')):
            with self.assertRaises(ValueError):
                WRITERS['template'](planted)
        for wrong in [dict(json.loads(CHAOS), extra=1), dict(json.loads(CHAOS), usim_address=CONFIG['ttest_address']),
                      dict(json.loads(CHAOS), names=['bad name']), dict(json.loads(CHAOS), subnet='0o1')]:
            with self.assertRaises(ValueError):
                WRITERS['chaos'](json.dumps(wrong).encode())

    def test_export(self):
        export, inner = CODEC['export'], CODEC['inner']
        failed = {'status': 'failed', 'reason': 'peer', 'predicate': 'none'}
        packet = dict(failed, role='ladder', relay=None, relay_down=None, teardown=TEARDOWN)
        self.assertEqual(json.loads(export(json.dumps(packet).encode())), packet)
        full = dict(ladder_record(), role='ladder', relay=RELAY, relay_down=None, teardown=TEARDOWN)
        self.assertEqual(json.loads(export(json.dumps(full).encode())), full)
        self.assertEqual(inner(json.dumps(ladder_record()).encode()), ladder_record())
        with self.assertRaises(ValueError):
            inner(json.dumps(full).encode())
        marked = 'MARKED 192.0.2.77 stderr'
        boot_failure = dict(packet, socket_class='wrong-source', **{k: full[k] for k in ('inventory', 'boot', 'gate', 'messages')})
        self.assertEqual(json.loads(export(json.dumps(boot_failure).encode())), boot_failure)
        contained = dict(packet, reason='containment', predicate='unix-owner')
        self.assertEqual(json.loads(export(json.dumps(contained).encode())), contained)
        unwitnessed = dict(full['ladders']['telnet'], accept=None, negotiated=None, reader=None, form=0, not_tried=[1, 2, 3], returned=0,
                           stopped='not witnessed (keyboard)')
        kept = dict(full, ladders=dict(full['ladders'], telnet=unwitnessed))
        self.assertEqual(json.loads(export(json.dumps(kept).encode())), kept)
        state = dict(packet, reason='state', exception='CalledProcessError')
        self.assertEqual(json.loads(export(CODEC['encode'](state))), state)
        self.assertEqual(CODEC['exception_type'](subprocess.CalledProcessError(1, marked)), 'CalledProcessError')
        self.assertEqual(CODEC['exception_type'](type(marked, (ValueError,), {})()), 'ValueError')
        plants = [dict(state, exception=marked), dict(packet, reason='state'), dict(packet, exception='none'),
                  dict(contained, predicate='lease-tree'),
                  dict(kept, ladders=dict(kept['ladders'], telnet=dict(unwitnessed, not_tried=[2, 3]))),
                  dict(boot_failure, socket_class=marked), dict(boot_failure, messages={marked: 1}),
                  dict(boot_failure, gate={marked: 1}), dict(boot_failure, stderr=marked),
                  dict(packet, stderr=marked), dict(packet, reason=marked), dict(packet, sibling=marked),
                  dict(packet, reason=False), dict(full, gate={marked: 1}), dict(full, messages={'permission': marked}),
                  dict(full, ladders=dict(full['ladders'], supdup=dict(full['ladders']['supdup'], stderr=marked))),
                  dict(full, ladders=dict(full['ladders'], telnet=dict(full['ladders']['telnet'], stopped='reader'))),
                  dict(full, ladders=dict(full['ladders'], telnet=dict(full['ladders']['telnet'], accept=None))),
                  dict(full, ladders=dict(full['ladders'], telnet=dict(full['ladders']['telnet'], returned=3))),
                  dict(full, ladders=dict(full['ladders'], telnet=dict(unwitnessed, stopped=marked))),
                  dict(full, boot=dict(full['boot'], elapsed_ms=-1)), dict(full, teardown=dict(TEARDOWN, disk='yes')),
                  dict(full, relay=dict(RELAY, extra=RELAY['u-in'])),
                  dict(packet, reason='containment'), dict(packet, reason='containment', predicate='none'),
                  dict(packet, predicate='unix-owner'), dict(contained, predicate=marked), {k: v for k, v in packet.items() if k != 'predicate'}]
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
            self.assertEqual(json.loads(record), dict(packet, reason='peer', **CODEC['boot_evidence']()))
            self.assertNotIn(b'MARKED', record)
        record = json.loads(outer(b'', 'containment', 'ladder', None, TEARDOWN, 'lease-children'))
        self.assertEqual((record['reason'], record['predicate']), ('containment', 'lease-children'))
        main = STATE['main']
        saved = {k: main.__globals__[k] for k in ('preflight', 'view', 'booking', 'run')}
        read, write = os.pipe()
        try:
            def explode(*args):
                raise ValueError(marked)
            main.__globals__.update(preflight=lambda here: None, view=lambda *_: None, booking=lambda *a: {}, run=explode)
            stdout = os.dup(1)
            os.dup2(write, 1)
            try:
                code = main(['ladder', 'g1', '/nonexistent', '0' * 64])
            finally:
                os.dup2(stdout, 1)
                os.close(stdout)
            os.close(write)
            self.assertEqual((code, json.loads(os.read(read, 4096))),
                             (70, dict(failed, reason='state', exception='ValueError', **CODEC['boot_evidence']())))
        finally:
            main.__globals__.update(saved)
            os.close(read)

    def test_before_window_evidence(self):
        for messages, expected in [({'display': 1}, 'display-before-window'),
                                   ({'permission': 1}, 'permission-before-window'),
                                   ({'display': 2, 'permission': 1}, 'permission-before-window'),
                                   ({'display': 1, 'permission': 0}, 'display-before-window'),
                                   ({'display': 0, 'permission': 0}, None), ({}, None)]:
            for window in (True, False):
                evidence = CODEC['boot_evidence']()
                evidence['messages'], evidence['boot']['window'] = messages, window
                for reason in ('permission-before-window', 'display-before-window'):
                    failed = dict(evidence, status='failed', reason=reason, predicate='none')
                    for parse, packet in [(CODEC['inner'], failed), (CODEC['export'], dict(failed, role='ladder', relay=None, relay_down=None,
                                                                                            teardown=TEARDOWN))]:
                        with self.subTest(messages=messages, window=window, reason=reason, parse=parse.__name__):
                            data = CODEC['encode'](packet)
                            if not window and reason == expected:
                                parse(data)
                            else:
                                with self.assertRaises(ValueError):
                                    parse(data)
        for reason in ('permission-before-window', 'display-before-window'):
            with self.assertRaises(ValueError):
                CODEC['inner'](CODEC['failed'](reason))

    def test_acceptance_handoff(self):
        run = STATE['acceptance']
        for mode in ('verified', 'skip', 'child', 'early answer', 'extra socket'):
            with self.subTest(mode=mode):
                peer = Mock()
                peer.process.pid = 1
                events = []
                def line(timeout):
                    if not events:
                        events.append('verified')
                        if mode != 'early answer':
                            return ['verified']
                    return ['acceptance', '1', '1', '1']

                def holdings(expected, pid):
                    if pid is not None:
                        events.append('snapshot')
                    return {p: set() for p in expected}, set(), set()

                def table():
                    transient = events == ['snapshot']
                    persistent = mode == 'extra socket' and 'verified' in events
                    return 'header\n0 0 0 0 0 0 7\n' if transient or persistent else 'header\n'

                peer.line.side_effect = line
                peer.reply.side_effect = events.append
                with patch.dict(run.__globals__, Peer=lambda *_: peer, holdings=holdings, udp_rows=lambda: {},
                                allowed_sockets=lambda _: True, child_pids=lambda _: {2} if mode == 'child' else set(),
                                verified=(lambda _: None) if mode == 'skip' else STATE['verified']), \
                        patch.object(Path, 'read_text', side_effect=table):
                    if mode == 'verified':
                        self.assertTrue(run({'lease': '.'}, None)['answers'])
                        self.assertEqual(events, ['verified', 'snapshot', 'snapshot', 'proceed', 'snapshot', 'snapshot'])
                    else:
                        with self.assertRaises(STATE['Refusal']) as caught:
                            run({'lease': '.'}, None)
                        expected = {'child': ('containment', 'verifier'), 'early answer': ('peer', 'none')}
                        self.assertEqual((caught.exception.reason, caught.exception.predicate),
                                         expected.get(mode, ('containment', 'unix-owner')))
                        peer.reply.assert_not_called()
                peer.close.assert_called_once()

    def test_verifier_verdict(self):
        holdings = STATE['holdings']
        with patch.dict(holdings.__globals__, child_pids={'self': {1}, 1: {2}}.__getitem__, held_sockets=lambda *_: set()), \
                patch.object(Path, 'read_bytes', return_value=b''), self.assertRaises(STATE['Refusal']) as caught:
            holdings({1}, 1)
        record = CODEC['inner'](CODEC['failed'](caught.exception.reason, caught.exception.predicate))
        self.assertEqual((record['reason'], record['predicate']), ('containment', 'verifier'))

    def test_driver_drain_verdict(self):
        drive = DRIVER['drive']
        evidence = CODEC['boot_evidence']()
        evidence.update(messages={'unknown': 1}, gate={'out-forwarded': 1}, socket_class='expected')
        evidence['boot'].update(window=True, attested=True, elapsed_ms=9100)
        evidence['inventory']['copied_bytes'] = 512
        data = CODEC['encode'](dict(evidence, status='failed', reason='state', predicate='none', exception='ValueError'))
        lease = Mock(records=b'ready class=synthetic\n', output=data + b'\n', status_inode=1)
        lease.process.pid = 1
        lease.process.poll.return_value = None
        lease.kill.side_effect = lambda: setattr(lease.process.poll, 'return_value', 1)
        lease.open.side_effect = [True, False]
        now = [0]
        lease.pump.side_effect = lambda delay: now.__setitem__(0, now[0] + (40 if delay else 0))
        plan = {'programs': {'helper': ['unused'], 'ip': ['unused']}, 'generations': {'g': {'deadline': 1}}}
        with patch.dict(drive.__globals__, Lease=lambda *_: lease, teardown=lambda *_: TEARDOWN,
                        confinement=Mock(side_effect=DRIVER['Refused']('lease-children'))):
            record = json.loads(drive(plan, {}, 'ladder', 'g', Mock(), None, clock=lambda: now[0]))
        self.assertGreater(now[0], 61)
        self.assertEqual(record, dict(evidence, status='failed', reason='containment', predicate='lease-children',
                                      role='ladder', relay=None, relay_down=None, teardown=TEARDOWN))
        success = ladder_record()
        record = json.loads(DRIVER['outer'](CODEC['encode'](success), 'containment', 'canary', RELAY, TEARDOWN, 'lease-pumps'))
        self.assertEqual((record['reason'], record['predicate']), ('containment', 'lease-pumps'))
        for key in ('boot', 'inventory', 'messages', 'gate'):
            self.assertEqual(record[key], success[key])
        self.assertNotIn('ladders', record)

    def test_lease_tree_predicates(self):
        tree = DRIVER['lease_tree']
        for children, pumps, role, predicate in [([], [], '', 'lease-children'), ([1, 2], [3], '', 'lease-pumps'),
                                                 ([1, 2], [3, 4, 5, 6], 'wrong', 'lease-pumps')]:
            with self.subTest(predicate=predicate), patch.dict(tree.__globals__,
                    children=lambda pid: children if pid == 0 else pumps,
                    comm=lambda pid: DRIVER['RELAY'] if pid == 1 else role), \
                    patch.object(os.path, 'samestat', return_value=False), patch.object(os, 'stat'), \
                    self.assertRaises(DRIVER['Refused']) as caught:
                tree(0)
            self.assertEqual(caught.exception.predicate, predicate)

    def test_pump_startup(self):
        tree = DRIVER['lease_tree']
        relay, pump = DRIVER['RELAY'], DRIVER['PUMP']
        for case, predicate in [('starting', None), ('late', 'lease-pumps'), ('foreign', 'lease-pumps'),
                                ('stuck', 'lease-pumps'), ('unfiltered', 'pump-filter-pending'), ('changed', 'lease-pumps')]:
            pauses = []
            def children(pid):
                if pid == 0:
                    return [1, 2]
                return [3, 4, 5, 7 if pauses and case == 'changed' else 6]
            def comm(pid):
                if pid == 1:
                    return relay
                if pid != 6 or (pauses and case != 'stuck') or case == 'unfiltered':
                    return pump
                return 'foreign' if case == 'foreign' else relay
            def fields(pid):
                pending = pid == 0 or (pid == 6 and (not pauses or case in ('stuck', 'unfiltered')))
                return {'Seccomp_filters': '1' if pending else '2'}
            clock = SimpleNamespace(sleep=pauses.append, monotonic=lambda: len(pauses) * .25)
            with self.subTest(case), patch.dict(tree.__globals__, children=children, comm=comm, fields=fields, time=clock), \
                    patch.object(os.path, 'samestat', return_value=False), patch.object(os, 'stat'):
                try:
                    result = tree(0, startup=case != 'late')
                except DRIVER['Refused'] as error:
                    result = error.predicate
                self.assertEqual(result, predicate or (2, 1, [3, 4, 5, 6], []))
                self.assertEqual(len(pauses), {'starting': 1, 'changed': 1, 'stuck': 2, 'unfiltered': 2}.get(case, 0))

    def test_driver_capability_refusal(self):
        main = DRIVER['main']
        empty = dict.fromkeys(('CapInh', 'CapPrm', 'CapEff', 'CapAmb'), '0')
        for failure in ('capset', *empty):
            info = empty if failure == 'capset' else dict(empty, **{failure: '800000000'})
            libc = Mock()
            libc.capset.return_value = -1 if failure == 'capset' else 0
            with self.subTest(failure=failure), patch('ctypes.CDLL', return_value=libc), \
                    patch.dict(main.__globals__, fields=Mock(return_value=info), preflight=Mock(side_effect=AssertionError)), \
                    patch.object(subprocess, 'run', side_effect=AssertionError), self.assertRaises(DRIVER['Refused']):
                main(['booking', 'digest', 'generation', 'canary'])
            libc.capset.assert_called_once()

    def test_pump_predicates(self):
        pumps = [3, 4, 5, 6]
        wait = DRIVER['await_filters']
        inspect = DRIVER['confinement']
        valid = dict(Seccomp='2', NoNewPrivs='1', CapInh='0', CapPrm='0', CapEff='0', CapAmb='0')
        for target in (1, *pumps):
            for count, predicate in [(0, 'pump-filter-count'), (1, 'pump-filter-pending'), (2, None), (3, 'pump-filter-count')]:
                def fields(pid):
                    return {'Seccomp_filters': str(1 if pid == 0 else count if pid == target else 2)}
                clock = Mock()
                clock.monotonic.side_effect = [0, .5]
                with self.subTest(target=target, count=count), patch.dict(wait.__globals__, fields=fields, time=clock,
                                                                         comm=lambda _: DRIVER['PUMP']):
                    if predicate is None:
                        wait(0, 1, pumps)
                        continue
                    with self.assertRaises(DRIVER['Refused']) as caught:
                        wait(0, 1, pumps)
                    self.assertEqual(caught.exception.predicate, predicate)
                    clock.sleep.assert_not_called()
                    self.assertEqual(clock.monotonic.call_count, 2 if count == 1 else 1)
            for field, value in [(None, None), ('Seccomp', '0'), ('Seccomp', '1'), ('NoNewPrivs', '0'),
                                 ('CapInh', '1'), ('CapPrm', '1'), ('CapEff', '1'), ('CapAmb', '1')]:
                def fields(pid):
                    if pid != target or not field:
                        return valid
                    return dict(valid, **{field: value})
                with self.subTest(target=target, field=field, value=value), patch.dict(inspect.__globals__, fields=fields,
                        lease_tree=lambda *_: (2, 1, pumps, []), no_inet=lambda _: None, table=lambda _: {},
                        descriptors=lambda _: {}):
                    with self.assertRaises(DRIVER['Refused']) as caught:
                        inspect(0, 0, None, None)
                    self.assertEqual(caught.exception.predicate, 'pump-privilege' if field else 'pump-descriptors')
        for predicate in ('pump-filter-count', 'pump-filter-pending', 'pump-privilege'):
            data = DRIVER['outer'](b'', 'containment', 'probe', RELAY, TEARDOWN, predicate)
            self.assertEqual(json.loads(data)['predicate'], predicate)
        with self.assertRaises(ValueError):
            DRIVER['outer'](b'', 'containment', 'probe', RELAY, TEARDOWN, 'pump-status')

    def test_boot_display_exit(self):
        for case in ('exit', 'live', 'foreign'):
            evidence = CODEC['boot_evidence']()
            evidence['boot'].update(attested=True, window=True, released=case != 'live', ready=case == 'live')
            subject = Mock(pid=7)
            subject.poll.return_value = None
            release = Mock()
            sample = STATE['BootSampler'](evidence, set(), subject, release, Mock(), {8})
            processes = {7: 1, 8: 1}
            def capture():
                if case != 'live':
                    del processes[7]
                raise subprocess.CalledProcessError(1, 'getwindowpid')
            sample.observe = Mock(return_value=True)
            if case == 'foreign':
                sample.observe.side_effect = STATE['Refusal']('containment', predicate='fresh-socket')
            with self.subTest(case), patch.dict(sample.__call__.__globals__, boot_processes=lambda: (processes.copy(), set())):
                if case == 'live':
                    with self.assertRaises(subprocess.CalledProcessError):
                        sample.display(capture)
                else:
                    with self.assertRaises((STATE['Refusal'], subprocess.CalledProcessError)) as caught:
                        sample.display(capture)
                    self.assertIsInstance(caught.exception, STATE['Refusal'])
                    self.assertEqual((caught.exception.reason, caught.exception.predicate),
                                     ('subject', 'none') if case == 'exit' else ('containment', 'fresh-socket'))
                sample.observe.assert_called_once()
                release.assert_not_called()

    def test_protocol_worker_exit(self):
        run = STATE['ladder_protocol']
        refusal = STATE['Refusal']('containment', predicate='ladder-sockets')
        accepted = ['accepted', '1', '0', '0', '1']
        negotiated = ['negotiated', '1', '1']
        challenge = ['challenge', *(['.' * 16] * 4)]
        for mode, replies in [('late refusal', []), ('unfinished', []), ('final return', [accepted, negotiated]),
                              ('complete', [accepted, negotiated, challenge]), ('between forms', [None, None]),
                              ('EOF during return', [None])]:
            with self.subTest(mode=mode):
                keys, peers = Mock(side_effect=lambda symbols, check, dispatch: dispatch(lambda: None) is None), Mock()
                leave = Mock(return_value=False)
                peer = peers.return_value
                peer.line.side_effect = [['listening'], *replies, []]

                class Worker(STATE['Typist']):
                    def start(self):
                        self.running = mode in ('late refusal', 'unfinished')
                        if not self.running:
                            self.run()

                    def is_alive(self):
                        return self.running

                    def join(self, timeout=None):
                        if mode == 'late refusal':
                            self.running, self.error = False, refusal

                keyboard = {'confirmed': True}
                ctx = dict(keyboard=keyboard, keys=keys, leave=leave, work=None, chaos=None,
                           alive=lambda: True, allowed=lambda: True, sample=lambda _: None, attest=Mock(),
                           read=lambda _: ladder_record()['ladders']['telnet']['reader'])
                with patch.dict(run.__globals__, Typist=Worker, Peer=peers, time=SimpleNamespace(monotonic=lambda: 1)):
                    args = ('telnet', {'timing': {'form': 0}}, ctx, [[['a']], [['b']]], 10)
                    if mode in ('late refusal', 'unfinished'):
                        with self.assertRaises(STATE['Refusal']) as caught:
                            run(*args)
                        if mode == 'late refusal':
                            self.assertIs(caught.exception, refusal)
                        else:
                            self.assertEqual(caught.exception.reason, 'deadline')
                            self.assertEqual(ctx['attest'].call_count, 2)
                        leave.assert_not_called()
                    else:
                        result = run(*args)
                        self.assertTrue(CODEC['ladder'](CODEC['TELNET'])(result))
                        self.assertEqual((result['form'], result['returned'], result['stopped']),
                                         (1, 0, 'complete' if mode == 'complete' else 'not witnessed (keyboard)'))
                        self.assertEqual(result['negotiated'] is not None, mode in ('final return', 'complete'))
                        self.assertFalse(keyboard['confirmed'])
                        self.assertEqual(run('supdup', *args[1:])['stopped'], 'not witnessed (keyboard)')
                        keys.assert_called_once()
                        leave.assert_called_once()
                        peers.assert_called_once()

    def test_protocol_reader_settle(self):
        run = STATE['ladder_protocol']
        rows = ['# ' * 8, ' #' * 8] * 2
        challenge = ['challenge', *(row.replace(' ', '.') for row in rows)]
        for draw, cost, deadline, stop in [(0, 0, 90, 'complete'), (9, 0, 90, 'complete'), (11, .6, 90, 'complete'),
                                           (100, 0, 90, 'reader'), (100, .6, 90, 'reader'), (1, 0, .7, 'reader'),
                                           (100, 0, 6, 'reader'), (1.0, .6, 1.0, 'reader')]:
            with self.subTest(draw=draw, cost=cost, deadline=deadline):
                now, captures, replies, samples = 0, [], [], []

                def pause(seconds):
                    nonlocal now
                    self.assertGreater(seconds, 0)
                    now += seconds

                def read(grid):
                    self.assertEqual(grid, rows)
                    self.assertFalse(replies)
                    self.assertLess(now, deadline)
                    self.assertTrue(now < 10 or len(captures) < 20)
                    captures.append(now)
                    if cost:
                        pause(cost)
                    return dict(window=True, registered=True, match=now >= draw, cells=64)

                peer = Mock()
                peer.line.side_effect = [['listening'], ['accepted', '1', '0', '0', '1'], ['negotiated', '1', '1'], challenge, []]
                peer.reply.side_effect = lambda word: replies.append((word, now))
                ctx = dict(keyboard={'confirmed': True}, work=None, chaos=None, read=read, leave=lambda check: True,
                           keys=lambda symbols, check, dispatch: dispatch(lambda: None) is None,
                           alive=lambda: True, allowed=lambda: True, sample=lambda _: samples.append(now))
                clock = SimpleNamespace(monotonic=lambda: now, sleep=pause)
                with patch.dict(run.__globals__, Peer=Mock(return_value=peer), time=clock), \
                        patch.object(STATE['Typist'], 'start', STATE['Typist'].run):
                    result = run('telnet', {'timing': {'form': 6}}, ctx, [[['a']]], deadline)
                self.assertEqual(result['stopped'], stop)
                self.assertTrue(CODEC['ladder'](CODEC['TELNET'])(result))
                self.assertEqual(captures[0], 0)
                self.assertTrue(set(captures) <= set(samples))
                if stop == 'complete':
                    self.assertEqual(replies, [('read', now)])
                    self.assertGreaterEqual(now, draw)
                    self.assertEqual(captures[-1] + cost, now)
                    self.assertTrue(all(t + cost < draw for t in captures[:-1]))
                else:
                    self.assertEqual(replies, [])
                    self.assertFalse(result['reader']['match'])
                    self.assertEqual(now, captures[-1] + cost if cost else min(10, deadline))
                    if deadline >= 10:
                        self.assertGreaterEqual(now, 10)
                        self.assertGreaterEqual(len(captures), 20)

    def test_protocol_reader_typist(self):
        run = STATE['ladder_protocol']
        for stuck in (False, True):
            with self.subTest(stuck=stuck):
                settling, release = threading.Event(), threading.Event()
                exclusive = threading.Lock()
                threads = SimpleNamespace(Event=threading.Event, Lock=Mock(side_effect=[exclusive, threading.Lock()]))
                peer, events, worker = Mock(), [], None

                class Changes(list):
                    def __iter__(self):
                        events.append('collect')
                        return super().__iter__()

                class Worker(STATE['Typist']):
                    def start(self):
                        nonlocal worker
                        worker = self
                        self.changes = Changes()
                        super().start()

                    def join(self, timeout=None):
                        events.append(('join', timeout))
                        if not stuck:
                            release.set()
                            super().join(timeout)

                def keys(symbols, check, dispatch):
                    dispatch(lambda: None)
                    settling.set()
                    if not release.wait(5):
                        raise ValueError('missing handoff')
                    check()
                    return True

                def lines():
                    yield ['listening']
                    self.assertTrue(settling.wait(5))
                    yield ['accepted', '1', '0', '0', '1']
                    yield ['negotiated', '1', '1']
                    self.assertTrue(worker.is_alive())
                    events.clear()
                    yield ['challenge', *(['.' * 16] * 4)]
                    yield []

                def sample(pid):
                    self.assertTrue(exclusive.locked())
                    events.append('sample' if threading.current_thread() is threading.main_thread() else 'typist')

                def capture(rows):
                    self.assertFalse(worker.is_alive())
                    self.assertTrue(exclusive.locked())
                    events.append('capture')
                    return dict(window=True, registered=True, match=events.count('capture') == 2, cells=64)

                peer.line.side_effect = lines()
                peer.reply.side_effect = events.append
                ctx = dict(keyboard={'confirmed': True}, work=None, chaos=None, keys=keys, read=Mock(side_effect=capture),
                           leave=lambda check: True, alive=lambda: True, allowed=lambda: True, sample=sample,
                           attest=lambda: events.append('attest'))
                args = ('telnet', {'timing': {'form': 6}}, ctx, [[['a']]], STATE['time'].monotonic() + 90)
                try:
                    with patch.dict(run.__globals__, Peer=Mock(return_value=peer), Typist=Worker, threading=threads):
                        if stuck:
                            with self.assertRaises(STATE['Refusal']) as caught:
                                run(*args)
                            self.assertEqual(caught.exception.reason, 'deadline')
                            self.assertEqual(events, [('join', 30), 'sample', 'attest', ('join', 30),
                                                      ('join', 60), 'sample', 'attest'])
                            ctx['read'].assert_not_called()
                            peer.reply.assert_not_called()
                        else:
                            self.assertEqual(run(*args)['stopped'], 'complete')
                            self.assertEqual(events[:8], [('join', 30), 'typist', 'collect', 'sample', 'capture',
                                                          'sample', 'capture', 'read'])
                            peer.reply.assert_called_once_with('read')
                finally:
                    release.set()
                    if worker is not None:
                        threading.Thread.join(worker, 5)
                        self.assertFalse(worker.is_alive())

    def test_protocol_first_refusal(self):
        run = STATE['ladder_protocol']
        for reason, predicate, stuck in [('containment', 'ladder-sockets', False), ('containment', 'udp-owner', False),
                                         ('containment', 'ladder-sockets', True), ('subject', 'none', False)]:
            with self.subTest(reason=reason, predicate=predicate, stuck=stuck):
                peer = Mock()
                peer.line.side_effect = [['listening'], None]
                class Worker(STATE['Typist']):
                    def start(self):
                        self.error = OSError('display')

                    def is_alive(self):
                        return stuck

                    def join(self, timeout):
                        pass

                def sample(_):
                    if predicate == 'udp-owner' and peer.line.call_count == 2:
                        raise STATE['Refusal']('containment', predicate=predicate)

                ctx = dict(keyboard={'confirmed': True}, keys=Mock(), leave=Mock(), work=None, chaos=None, sample=sample,
                           allowed=lambda: peer.line.call_count < 2 or predicate != 'ladder-sockets',
                           attest=Mock(), alive=lambda: peer.line.call_count < 2 or reason != 'subject')
                with patch.dict(run.__globals__, Typist=Worker, Peer=lambda *_: peer, time=SimpleNamespace(monotonic=lambda: 1)), \
                        self.assertRaises(STATE['Refusal']) as caught:
                    run('telnet', {'timing': {'form': 0}}, ctx, [[['a']]], 10)
                peer.close.assert_called_once()
                self.assertEqual((caught.exception.reason, caught.exception.predicate), (reason, predicate))

    def test_protocol_exit_callbacks(self):
        run, refusal = STATE['ladder_protocol'], STATE['Refusal']
        for site in ('check', 'read', 'keys', 'retry', 'leave'):
            with self.subTest(site=site):
                peer, samples = Mock(), []
                exiting = False
                finding = refusal('containment', predicate='final-attest')

                class Worker(STATE['Typist']):
                    def start(self):
                        self.run()

                    def join(self, timeout):
                        pass

                def lines():
                    nonlocal exiting
                    yield ['listening']
                    if site == 'read':
                        exiting = True
                        yield ['challenge', *(['.' * 16] * 4)]
                    if site == 'retry':
                        yield None
                        yield None
                    yield []

                def sample(pid):
                    if exiting:
                        samples.append(pid)
                        if site != 'check':
                            raise refusal('subject')

                def leave(check):
                    nonlocal exiting
                    exiting = True
                    check()
                    self.fail('exit not judged')

                def keys(symbols, check, dispatch):
                    if site == 'keys':
                        leave(check)
                    dispatch(lambda: None)
                    return True

                peer.line.side_effect = lines()
                exiting = site == 'check'
                ctx = dict(keyboard={'confirmed': True}, work=None, chaos=None, keys=keys, leave=leave,
                           sample=sample, allowed=lambda: True, alive=lambda: not exiting,
                           attest=Mock(side_effect=finding))
                with patch.dict(run.__globals__, Peer=lambda *_: peer, Typist=Worker), self.assertRaises(refusal) as caught:
                    run('telnet', {'timing': {'form': 0}}, ctx, [[['a']], [['b']]], STATE['time'].monotonic() + 5)
                self.assertIs(caught.exception, finding)
                self.assertEqual(samples, [None if site == 'leave' else peer.process.pid])
                ctx['attest'].assert_called_once_with()
                peer.close.assert_called_once()

    def test_protocol_final_judgement(self):
        run, refusal = STATE['ladder_protocol'], STATE['Refusal']
        failures = (refusal('display'), refusal('deadline'), refusal('state'), ValueError(), OSError())
        for error, finding in product(failures, ('none', 'unix-owner', 'final-attest', 'worker', 'during-attest')):
            with self.subTest(error=error, finding=finding):
                peer, events, worker = Mock(), [], None
                peer.line.side_effect = [['listening'], error]
                peer.close.side_effect = lambda: events.append('closed')
                late = refusal('containment', predicate='children')

                class Worker(STATE['Typist']):
                    def start(self):
                        nonlocal worker
                        worker = self

                    def join(self, timeout):
                        if finding == 'worker':
                            self.error = late

                def sample(pid):
                    if pid is None:
                        events.append('sample')
                        if finding == 'unix-owner':
                            raise refusal('containment', predicate=finding)

                def attest():
                    events.append('attest')
                    if finding == 'final-attest':
                        raise refusal('containment', predicate=finding)
                    if finding == 'during-attest':
                        worker.error = late

                ctx = dict(keyboard={'confirmed': True}, work=None, chaos=None, keys=Mock(), sample=sample,
                           attest=attest, alive=lambda: True, allowed=lambda: True)
                with patch.dict(run.__globals__, Peer=lambda *_: peer, Typist=Worker), \
                        self.assertRaises((refusal, ValueError, OSError)) as caught:
                    run('telnet', {'timing': {'form': 0}}, ctx, [[['a']]], STATE['time'].monotonic() + 5)
                if finding == 'worker':
                    self.assertIs(caught.exception, late)
                    self.assertEqual(events, ['closed'])
                else:
                    self.assertEqual(events, ['closed', 'sample'] + ([] if finding == 'unix-owner' else ['attest']))
                    if finding == 'none':
                        self.assertIs(caught.exception, error)
                    elif finding == 'during-attest':
                        self.assertIs(caught.exception, late)
                    else:
                        self.assertEqual((caught.exception.reason, caught.exception.predicate), ('containment', finding))

    def test_protocol_peer_failure_during_x_hold(self):
        run, refusal = STATE['ladder_protocol'], STATE['Refusal']
        peer, gate = Mock(), Mock(hold=False, previous=None, counts={'out-rfc-ttest': 0})
        holding, resume = threading.Event(), threading.Event()
        joins, workers = [], []
        clock = SimpleNamespace(monotonic=lambda: 0)

        class Worker(STATE['Typist']):
            def join(self, timeout):
                joins.append(timeout)
                if len(joins) == 2:
                    resume.set()
                    super().join(5)

        def wait(_):
            holding.set()
            resume.wait(5)
            clock.monotonic = lambda: STATE['X_EXIT_WINDOW'] + 1

        def lease(**scope):
            if isinstance(threading.current_thread(), Worker):
                raise STATE['MissingObservation']('unix-owner')

        def keys(symbols, check, dispatch):
            workers.append(threading.current_thread())
            check()
            dispatch(lambda: None)

        def reply(_):
            self.assertTrue(holding.wait(5))
            self.assertTrue(gate.hold)
            raise BrokenPipeError()

        clock.sleep = wait
        peer.line.side_effect = [['listening'], ['sample']]
        peer.reply.side_effect = reply
        ctx = dict(keyboard={'confirmed': True}, work=None, chaos=None, keys=keys, gate=gate,
                   sample=lambda pid: STATE['sample_ladder'](7, gate=gate, peer=pid),
                   allowed=lambda: True, alive=lambda: True, attest=Mock())
        with patch.dict(run.__globals__, Peer=lambda *_: peer, Typist=Worker, time=clock, sample_lease=lease,
                        subject_alive=lambda _: True, attest=lambda *a, **kw: True):
            try:
                with self.assertRaises(refusal) as caught:
                    run('telnet', {'timing': {'form': 0}}, ctx, [[['a']]], 90)
            finally:
                resume.set()
                for worker in workers:
                    threading.Thread.join(worker, 5)
        self.assertEqual((caught.exception.reason, caught.exception.predicate), ('containment', 'unix-owner'))
        self.assertEqual(joins[0], 30)
        self.assertGreater(joins[1], STATE['X_EXIT_WINDOW'])
        ctx['attest'].assert_called_once_with()
        peer.close.assert_called_once_with()

    def test_protocol_exit_during_helper(self):
        run = STATE['ladder_protocol']
        peer, running, finish = Mock(), threading.Event(), threading.Event()
        peer.process.pid = None
        idle = [sys.executable, '-IBc', 'import sys; sys.stdin.read(1)']
        samples = []

        class Worker(STATE['Typist']):
            def join(self, timeout=None):
                finish.set()
                super().join(timeout)

        def deliver():
            with subprocess.Popen(idle, stdin=subprocess.PIPE) as helper:
                subject.communicate(timeout=5)
                running.set()
                finish.wait(5)
                helper.communicate(timeout=5)

        def keys(symbols, check, dispatch):
            dispatch(deliver)
            return True

        def lines():
            yield ['listening']
            self.assertTrue(running.wait(5))
            self.assertEqual(len(STATE['child_pids']('self')), 1)
            yield None

        def sample(pid):
            if running.is_set():
                samples.append(STATE['child_pids']('self'))
                STATE['sample_ladder'](subject.pid, peer=pid)

        peer.line.side_effect = lines()
        ctx = dict(keyboard={'confirmed': True}, keys=keys, work=None, chaos=None, sample=sample,
                   attest=Mock(), allowed=lambda: True, alive=lambda: STATE['subject_alive'](subject.pid))
        with subprocess.Popen(idle, stdin=subprocess.PIPE) as subject, \
                patch.dict(run.__globals__, Typist=Worker, Peer=lambda *_: peer, allowed_sockets=lambda _: True,
                           udp_rows=lambda: {}, unix_table=lambda: [], unix_peers=lambda: {}), \
                self.assertRaises(STATE['Refusal']) as caught:
            run('telnet', {'timing': {'form': 0}}, ctx, [[['a']]], STATE['time'].monotonic() + 15)
        self.assertEqual((caught.exception.reason, caught.exception.predicate), ('subject', 'none'))
        self.assertEqual(samples, [set()])
        peer.close.assert_called_once()

    def test_protocol_typist_containment(self):
        run, refusal = STATE['ladder_protocol'], STATE['Refusal']
        for when in ('finished', 'joining'):
            with self.subTest(when=when):
                peer, observed = Mock(), threading.Event()
                finding = refusal('containment', predicate='unix-owner')
                worker = None

                def keys(_, check, dispatch):
                    nonlocal worker
                    worker = threading.current_thread()
                    try:
                        check()
                    finally:
                        observed.set()
                        if when == 'joining':
                            worker.accepted.wait(5)

                def sample(_):
                    if threading.current_thread() is worker:
                        raise finding
                    if observed.is_set():
                        raise refusal('subject')

                def line(_):
                    if peer.line.call_count == 1:
                        return ['listening']
                    self.assertTrue(observed.wait(5))
                    if when == 'finished':
                        worker.join(5)
                        self.assertIs(worker.error, finding)

                peer.line.side_effect = line
                ctx = dict(keyboard={'confirmed': True}, work=None, chaos=None, allowed=lambda: True,
                           alive=lambda: not observed.is_set(), sample=sample, keys=keys, attest=Mock())
                with patch.dict(run.__globals__, Peer=lambda *_: peer), self.assertRaises(refusal) as caught:
                    run('telnet', {'timing': {'form': 0}}, ctx, [[['a']]], STATE['time'].monotonic() + 5)
                self.assertIs(caught.exception, finding)
                peer.close.assert_called_once()

    def test_protocol_stuck_exit(self):
        run, refusal = STATE['ladder_protocol'], STATE['Refusal']
        cases = ('clear', 'subject', 'helper', 'before', 'after', 'busy', 'freed', 'sockets', 'challenge', 'end', 'attest')
        for case, live in product(cases, (False, True)):
            with self.subTest(case=case, live=live):
                peer, exclusive = Mock(), threading.Lock()
                threads = SimpleNamespace(Event=threading.Event, Lock=Mock(side_effect=[exclusive, threading.Lock()]))
                finding = refusal('containment', predicate='unix-owner')
                joins, samples = [], []
                challenge = ['challenge', *(['.' * 16] * 4)]
                response = [] if case == 'end' or (live and case != 'sockets') else None
                peer.line.side_effect = [['listening'], challenge if case == 'challenge' else response]

                class Worker(STATE['Typist']):
                    def start(self):
                        if case in ('busy', 'freed'):
                            exclusive.acquire()
                        if case == 'before':
                            self.error = finding

                    def is_alive(self):
                        return True

                    def join(self, timeout):
                        joins.append((timeout, self.accepted.is_set()))
                        if len(joins) == 2:
                            if case == 'after':
                                self.error = finding
                            if case == 'freed':
                                exclusive.release()

                def sample(pid):
                    if peer.line.call_count != 2:
                        return
                    self.assertTrue(exclusive.locked())
                    samples.append(pid)
                    if case in ('helper', 'freed'):
                        STATE['holdings']({pid}, pid)
                    if case == 'subject':
                        raise refusal('subject')

                def attest():
                    self.assertTrue(exclusive.locked())
                    if case == 'attest':
                        raise refusal('containment', predicate='final-attest')

                ctx = dict(keyboard={'confirmed': True}, work=None, chaos=None, keys=Mock(), sample=sample, attest=attest,
                           allowed=lambda: case != 'sockets' or peer.line.call_count < 2,
                           alive=lambda: live or peer.line.call_count < 2)
                with patch.dict(run.__globals__, Peer=lambda *_: peer, Typist=Worker, threading=threads,
                                child_pids=lambda _: {99}), self.assertRaises(refusal) as caught:
                    run('telnet', {'timing': {'form': 0}}, ctx, [[['a']]], STATE['time'].monotonic() + 5)
                peer.close.assert_called_once()
                expected = [] if case in ('busy', 'sockets') else [peer.process.pid]
                if case in ('clear', 'subject', 'challenge', 'end'):
                    expected.append(None)
                self.assertEqual(samples, expected)
                if case in ('before', 'after'):
                    self.assertIs(caught.exception, finding)
                else:
                    predicate = {'helper': 'children', 'freed': 'children', 'sockets': 'ladder-sockets',
                                 'attest': 'final-attest'}.get(case, 'none')
                    reason = 'deadline' if predicate == 'none' else 'containment'
                    self.assertEqual((caught.exception.reason, caught.exception.predicate), (reason, predicate))
                if case != 'sockets':
                    expected_joins = [(30, case != 'challenge'), (30, True)]
                    if caught.exception.reason == 'deadline':
                        expected_joins.append((60, True))
                    self.assertEqual(joins, expected_joins)

    def test_protocol_late_accept(self):
        run = STATE['ladder_protocol']
        for when in ('before', 'during', 'after', 'partial', 'submitted'):
            with self.subTest(when=when):
                peer, waiting, sent, leaves = Mock(), threading.Event(), [], []

                def pause_at(point):
                    if when == point:
                        waiting.set()
                        if not worker.accepted.wait(5):
                            raise ValueError('accept missing')

                class Worker(STATE['Typist']):
                    def start(self):
                        nonlocal worker
                        worker = self
                        if self.leave is None:
                            self.run()
                        else:
                            super().start()
                            if not waiting.wait(5):
                                raise ValueError('worker did not reach handoff')

                    def run(self):
                        if self.leave is not None:
                            pause_at('before')
                        super().run()

                def leave(check):
                    leaves.append(threading.current_thread())
                    pause_at('during')
                    return True

                def keys(symbols, check, dispatch):
                    if symbols == ['b']:
                        pause_at('after')
                    dispatch(lambda: sent.append(symbols))
                    if symbols == ['b']:
                        pause_at('partial')
                    if symbols == ['parenright']:
                        pause_at('submitted')
                    return True

                worker = None
                peer.line.side_effect = [['listening'], None, ['accepted', '1', '0', '0', '1'], ['negotiated', '1', '1'], []]
                ctx = dict(keyboard={'confirmed': True}, keys=keys, leave=leave, work=None, chaos=None,
                           alive=lambda: True, allowed=lambda: True, sample=lambda _: None)
                with patch.dict(run.__globals__, Typist=Worker, Peer=lambda *_: peer, time=SimpleNamespace(monotonic=lambda: 1)):
                    result = run('telnet', {'timing': {'form': 0}}, ctx, [[['a']], [['b'], ['parenright']], [['c']]], 10)
                self.assertTrue(CODEC['ladder'](CODEC['TELNET'])(result))
                late = when in ('during', 'after', 'partial')
                self.assertEqual(result['stopped'], 'not witnessed (keyboard)' if late else 'reader')
                self.assertIsNotNone(result['accept'])
                self.assertEqual(result['form'], 2 if when == 'submitted' else 1)
                self.assertEqual(result['returned'], result['form'])
                self.assertEqual(sent, [['a'], ['b'], ['parenright']][:1+(when == 'partial')+2*(when == 'submitted')])
                self.assertEqual(len(leaves), result['form'])
                self.assertEqual(ctx['keyboard']['confirmed'], when != 'partial')
                self.assertEqual(leaves[0] is threading.main_thread(), when == 'before')

    def test_form_submission(self):
        dialogue = runpy.run_path(str(Path(__file__).with_name('cadr-x-surrogate.py')))['Dialogue']
        scripts = WRITERS['render'](WRITERS['template'](), WRITERS['chaos'](CHAOS))
        symbols = {name: ord(c) for c, name in WRITERS['SYMBOLS'].items()}
        symbols['Return'] = 0xff0d
        for protocol in ('supdup', 'telnet'):
            for form in scripts[protocol]:
                screen = dialogue()
                screen.phase = 'listener'
                for i, step in enumerate(form):
                    for symbol in step:
                        screen.key(symbols[symbol] if symbol in symbols else ord(symbol))
                    self.assertEqual(screen.forms, i + 1)
                self.assertEqual((screen.phase, screen.nvt_returns), ('nvt', 0))
                screen.key(0xff0d)
                self.assertEqual(screen.nvt_returns, 1)

    def test_unknown_name(self):
        run = STATE['ladder_protocol']
        dialogue = runpy.run_path(str(Path(__file__).with_name('cadr-x-surrogate.py')))['Dialogue']
        scripts = WRITERS['render'](WRITERS['template'](), WRITERS['chaos'](CHAOS))
        symbols = {name: ord(c) for c, name in WRITERS['SYMBOLS'].items()}
        symbols.update(Return=0xff0d, F2=0xffbf)
        class Worker(STATE['Typist']):
            def start(self):
                self.run()

        for old in (False, True):
            with self.subTest(old_order=old):
                screen = dialogue(unknown=CONFIG['names'][0])
                screen.phase = 'listener'
                peers = Mock()
                peers.return_value.line.side_effect = [['listening'], None, None, None]
                def press(keys):
                    for k in keys:
                        screen.key(symbols[k] if k in symbols else ord(k))

                def keys(step, check, dispatch):
                    dispatch(lambda: press(step))
                    return True

                def leave(check):
                    press(sum(scripts['leave'], []))
                    return screen.phase == 'listener'

                ctx = dict(keyboard={'confirmed': True}, keys=keys, leave=leave, work=None, chaos=None,
                           alive=lambda: True, allowed=lambda: True, sample=lambda _: None)
                with patch.dict(run.__globals__, Typist=Worker, Peer=peers, time=SimpleNamespace(monotonic=lambda: 1)):
                    for protocol, n in [('supdup', 1 if old else 3), ('telnet', 0)]:
                        a, b, c = scripts[protocol]
                        result = run(protocol, {'timing': {'form': 0}}, ctx, [c, a, b] if old else [a, b, c], 10)
                        self.assertTrue(CODEC['ladder'](CODEC[protocol.upper()])(result))
                        self.assertEqual((result['form'], result['returned'], result['stopped']),
                                         (n, max(0, n-1), 'not witnessed (keyboard)'))
                        self.assertEqual(result['not_tried'], list(range(n+1, 4)))
                self.assertEqual((screen.phase, screen.forms), ('debugger', 1 if old else 4))
                peers.assert_called_once()

    def test_probe_export(self):
        negatives = dict.fromkeys(('route', 'tcp', 'raw', 'ipv6', 'rebind'), True)
        zero = {k: dict.fromkeys(counts, 0) for k, counts in RELAY.items()}
        for checks, relay, success in [(negatives, zero, True), (negatives, None, False),
                                       (dict(negatives, tcp=False), zero, False),
                                       (negatives, dict(zero, **{'t-in': dict(zero['t-in'], forwarded=1)}), False),
                                       (negatives, dict(zero, **{'u-out': dict(zero['u-out'], drained=1)}), False)]:
            inner = {'status': 'probe', 'negatives': checks}
            record = DRIVER['outer'](json.dumps(inner).encode(), 'state', 'probe', relay, TEARDOWN)
            expected = inner if success else {'status': 'failed', 'reason': 'containment', 'predicate': 'probe'}
            self.assertEqual(json.loads(record), dict(expected, role='probe', relay=relay, relay_down=None, teardown=TEARDOWN))

    def test_typing_step_sample(self):
        step = runpy.run_path(str(SCRIPTS / 'cadr-display.py'))['step']
        events = []
        def frame(*_):
            events.append('capture')
            return len(events)
        def check():
            events.append('sample')
            raise STATE['Refusal']('containment')
        with patch.dict(step.__globals__, snapshot=frame, deliver=lambda *_: events.append('type')), \
                self.assertRaisesRegex(STATE['Refusal'], 'containment'):
            step(None, None, 1, 1, ['x'], settle=0, check=check)
        self.assertEqual(events, ['capture', 'type', 'sample'])

    def test_leave(self):
        shown = runpy.run_path(str(SCRIPTS / 'cadr-display.py'))

        def frame(ink, cursor=None):
            image = [bytearray([255]) * 64 for _ in range(100)]
            for x, y, w, h in ink + ([(cursor[0], cursor[1], 8, 12)] if cursor else []):
                for row in image[y:y + h]:
                    row[x:x + w] = bytes(w)
            return tuple(map(bytes, image))
        herald = [(2 + 3 * i, 4 + 8 * j, 2, 2) for i in range(12) for j in range(3)]
        echo = [(2 + 4 * i, 42, 2, 4) for i in range(10)]
        reference = frame(herald, (8, 40))
        after = frame(herald + echo, (8, 68))
        returned = shown['returned']
        self.assertEqual(returned(reference, (8, 40), after), (8, 68))
        self.assertEqual(returned(reference, (8, 40), frame(herald + echo + echo, (8, 82))), (8, 82))
        for label, bad in [('NVT top rows', frame(echo, (8, 68))), ('cursor not below', frame(herald, (16, 40))),
                           ('stray echo moved the cursor right', frame(herald + echo, (24, 68))),
                           ('cursor off', frame(herald + echo)), ('two cursors', frame(herald + echo + [(40, 68, 8, 12)], (8, 68))),
                           ('herald changed', frame(herald[1:] + echo, (8, 68))), ('short frame', after[:-1])]:
            with self.subTest(label):
                self.assertIsNone(returned(reference, (8, 40), bad))
        for label, frames, outcome in [('returns after the NVT leaves', [frame(echo, (8, 68))] * 3 + [frame(herald + echo), after], True),
                                       ('NVT stays', [frame(echo, (8, 68))], False),
                                       ('cursor only moves right', [frame(herald, (16, 40))], False),
                                       ('keys echoed by a listener that kept the keyboard', [frame(herald + echo, (24, 68))], False)]:
            with self.subTest(label):
                now, keys, shots = [0], [], iter(frames)
                last = frames[-1]
                state = {'reference': reference, 'label': ((0, b'label'),), 'cursor': (8, 40), 'confirmed': True, 'returns': 1}
                with patch.dict(shown['leave'].__globals__, deliver=lambda *a: keys.extend(a[-1]),
                                capture=lambda *_: next(shots, last) + (b'label',) * 40):
                    result = shown['leave'](None, None, 1, 1, ['F2', 'q'], state, 20, clock=lambda: now[0],
                                            pause=lambda dt: now.__setitem__(0, now[0] + dt))
                self.assertEqual((result, keys, state['confirmed'], state['returns']), (outcome, ['F2', 'q'], outcome, 1 + outcome))
                if outcome:
                    self.assertEqual((state['reference'], state['cursor']), (after, (8, 68)))
                else:
                    self.assertGreaterEqual(now[0], 20)

    def test_listener_identity(self):
        shown = runpy.run_path(str(SCRIPTS / 'cadr-display.py'))
        drawing = runpy.run_path(str(Path(__file__).with_name('cadr-x-surrogate.py')))
        now = [0]
        def image(label, tick, cursor):
            rows = [bytearray([255]) * 768 for _ in range(140)]
            rectangles = drawing['bottom_band'](label, tick, len(rows), len(rows[0]))
            if cursor:
                rectangles.append((2, cursor, 8, 12))
            for x, y, w, h in rectangles:
                for row in rows[y:y+h]:
                    row[x:x+w] = bytes(w)
            return tuple(map(bytes, rows))
        one = 'Lisp Listener 1'
        anchor = image(one, 0, 24)[-40:]
        self.assertEqual([i-40 for i, row in enumerate(anchor) if len(set(row)) == 1], [-24, -12])
        def initial(label, cursor=24, idle=3, volatile=False):
            now[0] = 0
            def capture(*_):
                tick = int(now[0])
                result = image(label, tick, cursor)
                return result[:-40] + (bytes([tick]) * 768,) * 40 if volatile else result
            with patch.dict(shown['listener'].__globals__, capture=capture, LABEL_IDLE=idle):
                return shown['listener'](1, 1, 9, anchor, clock=lambda: now[0],
                                         pause=lambda dt: now.__setitem__(0, now[0]+dt))
        for label in ('Lisp Listener 2', 'NVT', one):
            with self.subTest(label=label):
                self.assertEqual(initial(label) is not None, label == one)
                state = initial(one)
                self.assertGreaterEqual(now[0], 3)
                self.assertIsNotNone(state)
                self.assertEqual(state['label'], tuple(enumerate(anchor[:28])))
                with patch.dict(shown['leave'].__globals__, deliver=lambda *_: None,
                                capture=lambda *_: image(label, 8, 48)):
                    self.assertEqual(shown['leave'](None, None, 1, 1, ['F2', 'q'], state, 15, clock=lambda: now[0],
                                                    pause=lambda dt: now.__setitem__(0, now[0]+dt)), label == one)
                self.assertEqual(state['confirmed'], label == one)
        self.assertIsNone(initial(one, cursor=None))
        self.assertIsNone(initial(one, idle=0))
        self.assertIsNone(initial(one, volatile=True))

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

    def test_readiness_surrogates(self):
        ready = runpy.run_path(str(SCRIPTS / 'cadr-display.py'))['ready']
        fixture = runpy.run_path(str(Path(__file__).with_name('cadr-x-surrogate.py')))
        boot = WRITERS['render'](WRITERS['template'](), WRITERS['chaos'](CHAOS))['boot']
        named = {'space': 32, 'colon': 58, 'Return': 0xff0d, 'BackSpace': 0xff08}
        expected = sum(boot, []) + ['x', 'BackSpace']

        def drive(mode, deadline=12, overhead=0, locked=None, plant=None, banner=0, quiet=1):
            dialogue = fixture['Dialogue'](mode != 'no-confirm', banner)
            now, attempts = [0], []
            def pause(dt):
                now[0] += dt if locked is None else locked
            def capture(*_):
                now[0] += overhead
                dialogue.settle(now[0])
                image = [bytearray([255])*512 for _ in range(120)]
                if now[0] >= 3 and mode not in ('silent', 'clock-only'):
                    for x, y, w, h in dialogue.rectangles(cursor=mode != 'blink' or int(now[0] / .25) % 2 == 0):
                        for r in image[y:y+h]:
                            r[x:x+w] = bytes(w)
                image[-40][:] = bytes([int(now[0]*4)%256])*512
                return tuple(map(bytes, image))
            def key(*args):
                attempts.extend(args[-1])
                for sym in args[-1]:
                    if (mode, sym) not in (('no-glyph', 'x'), ('no-erase', 'BackSpace')):
                        dialogue.key(named[sym] if sym in named else ord(sym), now[0])
            with patch.dict(ready.__globals__['READER'], capture=capture), patch.dict(os.environ, DISPLAY=':91'), \
                    patch.dict(ready.__globals__, deliver=key, **(plant or {})):
                result = ready(None, None, 1, 1, quiet, deadline, boot, synthetic=True, clock=lambda: now[0], pause=pause)
            return bool(result), attempts, now[0], dialogue

        for mode in ('late', 'silent', 'no-confirm', 'no-glyph', 'no-erase', 'clock-only'):
            with self.subTest(mode=mode):
                result, attempts, now, _ = drive(mode)
                self.assertEqual(result, mode == 'late')
                self.assertEqual(attempts, {'silent': [], 'clock-only': [], 'no-confirm': expected[:-3],
                                            'no-glyph': expected[:-1]}.get(mode, expected))
                if mode != 'late':
                    self.assertEqual(now, 12)
        retried = expected + ['x', 'BackSpace']
        for label, banner, plant, outcome in [('banner inside the quiet window', 2, None, (True, expected)),
                                              ('banner after the quiet window', 6, None, (True, retried)),
                                              ('banner after, no re-baseline plant', 6, {'moved_on': lambda *_: False},
                                               (False, expected[:-1])),
                                              ('banner inside, short listener wait plant', 2, {'QUIET_PHASES': ('date',)},
                                               (True, retried))]:
            with self.subTest(label):
                result, attempts, now, dialogue = drive('late', deadline=40, plant=plant, banner=banner, quiet=3)
                self.assertEqual((result, attempts), outcome)
                self.assertEqual((dialogue.phase, dialogue.pending), ('listener' if result else 'glyph', []))
                if not result:
                    self.assertGreaterEqual(now, 40)
        alternating, off = dict(deadline=40, overhead=.25, locked=.5), dict(deadline=40, overhead=.25)
        for label, timing, plant in [('alternating', alternating, None), ('always off', off, None),
                                     ('alternating, unmasked plant', alternating, {'masked': lambda frame: frame}),
                                     ('always off, undithered plant', off, {'PAUSES': (.25,)})]:
            with self.subTest(label):
                result, attempts, now, _ = drive('blink', plant=plant, **timing)
                self.assertEqual((result, attempts), (True, expected) if plant is None else (False, []))
                if plant is not None:
                    self.assertGreaterEqual(now, 40)

    def test_vanished_processes(self):
        child = subprocess.Popen([sys.executable, '-I', '-c', 'pass'])
        child.wait()
        self.assertEqual((STATE['child_pids'](child.pid), STATE['held_sockets'](child.pid)), (set(), set()))
        holdings = STATE['holdings']
        with patch.dict(holdings.__globals__, child_pids=lambda pid: {child.pid} if pid == 'peer' else set(),
                        held_sockets=lambda pid='self': set()):
            self.assertEqual(holdings({'peer'}, 'peer'), ({'peer': set()}, set(), set()))
        with patch.dict(holdings.__globals__, child_pids=lambda pid: {os.getpid()} if pid == 'peer' else set(),
                        held_sockets=lambda pid='self': set()), self.assertRaises(STATE['Refusal']):
            holdings({'peer'}, 'peer')
        sample = STATE['sample_lease']
        for failures, raises in [(3, False), (10 ** 6, True)]:
            calls = []

            def once(**scope):
                calls.append(scope)
                if len(calls) <= failures:
                    raise PermissionError(errno.EACCES, 'unreadable')
            with self.subTest(failures=failures), patch.dict(sample.__globals__, sample_once=once), \
                    patch.object(STATE['time'], 'sleep', lambda _: None):
                if raises:
                    with self.assertRaises(STATE['Refusal']) as caught:
                        sample(subject=1)
                    self.assertEqual((caught.exception.reason, caught.exception.predicate), ('containment', 'attest'))
                    self.assertEqual(len(calls), 51)
                else:
                    sample(subject=1)
                    self.assertEqual(calls, [{'subject': 1}] * 4)

    def test_unreadable_holder(self):
        script = '''import ctypes, os, socket
pair = socket.socketpair()
assert ctypes.CDLL(None).prctl(4, 0, 0, 0, 0) == 0
print(os.fstat(pair[0].fileno()).st_ino, flush=True)
os.read(0, 1)
'''
        sampler = STATE['BootSampler']
        with subprocess.Popen([sys.executable, '-IB', '-c', script], stdin=subprocess.PIPE, stdout=subprocess.PIPE) as child:
            try:
                inode = int(child.stdout.readline())
                self.assertIn(inode, {int(line.split()[6]) for line in STATE['unix_table']()})
                release = Mock()
                def check(**scope):
                    STATE['sample_lease'](subject=child.pid, **scope)
                boot = sampler(CODEC['boot_evidence'](), set(), child, release, check, set())
                row = (STATE['endpoint'](STATE['L_U']), STATE['unbound'](0))
                for phase, sample, rows in [('boot', boot, {}), ('fresh', boot, {1: row}),
                                            ('ladder', lambda: STATE['sample_ladder'](child.pid), {}),
                                            ('final', lambda: STATE['final_attest'](child.pid), {})]:
                    with self.subTest(phase=phase), patch.dict(sampler.__call__.__globals__, udp_table=lambda: rows), \
                            patch.object(STATE['time'], 'sleep') as pause:
                        with self.assertRaises(STATE['Refusal']) as caught:
                            sample()
                        self.assertEqual((caught.exception.reason, caught.exception.predicate), ('containment', 'attest'))
                        self.assertEqual(pause.call_count, 50)
                release.assert_not_called()
            finally:
                child.stdin.close()

    def test_x_accept_settles(self):
        sample = STATE['sample_once']
        for accept_at in (2, 5):
            with self.subTest(accept_at=accept_at), socket.socket(socket.AF_UNIX) as listener, \
                    socket.socket(socket.AF_UNIX) as client:
                listener.bind('')
                listener.listen()
                inode = os.fstat(client.fileno()).st_ino
                holders = {'self': set(), 'subject': {inode}, 'server': set()}
                pauses = []
                def delay(seconds):
                    pauses.append(seconds)
                    if len(pauses) == 1:
                        client.connect(listener.getsockname())
                    if len(pauses) == accept_at:
                        accepted, _ = listener.accept()
                        self.addCleanup(accepted.close)
                        holders['server'].add(os.fstat(accepted.fileno()).st_ino)
                def table():
                    return [line for line in STATE['unix_table']() if int(line.split()[6]) == inode]
                with patch.dict(sample.__globals__, child_pids=lambda _: set(), held_sockets=lambda pid='self': holders[pid],
                                udp_rows=lambda: {}, allowed_sockets=lambda _: True, unix_table=table), \
                        patch.object(STATE['time'], 'sleep', delay):
                    if accept_at == 2:
                        sample(subject='subject', xserver='server')
                        self.assertEqual(pauses, [.01] * 2)
                    else:
                        with self.assertRaises(STATE['Refusal']) as caught:
                            sample(subject='subject', xserver='server')
                        self.assertEqual((caught.exception.reason, caught.exception.predicate), ('containment', 'unix-owner'))
                        self.assertEqual(pauses, [.01] * 4)
                        delay(.01)
                        sample(subject='subject', xserver='server')

    def test_x_queued_endpoint(self):
        sample = STATE['sample_once']
        name = '@/tmp/.X11-unix/X91'
        waiting = f'0: 2 0 0 0001 02 0 {name}'
        accepted = f'0: 2 0 0 0001 03 9 {name}'
        client = '0: 2 0 0 0001 03 8'
        for case in ('accepted', 'missing', 'old', 'different', 'unheld', 'foreign', 'persistent', 'two'):
            with self.subTest(case=case):
                initial = [client, waiting]
                if case == 'old':
                    initial.append(accepted)
                if case == 'two':
                    initial.append(waiting)
                final = [client, accepted]
                if case == 'persistent':
                    final.append(waiting)
                if case == 'missing':
                    final.remove(accepted)
                if case == 'different':
                    final[1] = accepted.replace('@', '')
                tables = Mock(side_effect=[initial] + [final] * 4)
                holders = {'self': set(), 'subject': {8}, 'server': set() if case == 'unheld' else {9}}
                peers = {8: 9, 9: 7 if case == 'foreign' else 8}
                with patch.dict(sample.__globals__, child_pids=lambda _: set(), held_sockets=lambda pid='self': holders[pid],
                                udp_rows=lambda: {}, allowed_sockets=lambda _: True, unix_table=tables, unix_peers=lambda: peers), \
                        patch.object(STATE['time'], 'sleep'):
                    if case == 'accepted':
                        sample(subject='subject', xserver='server')
                        self.assertEqual(tables.call_count, 2)
                    else:
                        with self.assertRaises(STATE['Refusal']) as caught:
                            sample(subject='subject', xserver='server')
                        self.assertEqual((caught.exception.reason, caught.exception.predicate), ('containment', 'unix-owner'))

    def test_x_exit(self):
        sampler = STATE['BootSampler']
        client = '0: 2 0 0 0001 03 8'
        server = '0: 2 0 0 0001 03 9 @/tmp/.X11-unix/X91'
        rows = {5: (STATE['endpoint'](STATE['L_U']), STATE['unbound'](0))}
        for case in ('ownerless', 'closed', 'settled', 'peer-gone', 'foreign', 'non-x', 'named', 'datagram', 'unheld',
                     'listener', 'unlinked', 'also-foreign', 'other-holder', 'closed-foreign', 'closed-pair',
                     'ownerless-pair', 'closed-queued', 'ownerless-queued'):
            for phase in ('boot', 'ladder'):
                for alive in (True, False):
                    with self.subTest(case=case, phase=phase, alive=alive):
                        held = {9} if case != 'unheld' else set()
                        local = {8} if case == 'other-holder' else set()
                        pair = {11, 12} if case.endswith('-pair') else set()
                        def snapshot(guest):
                            return ({7: {5} | guest | pair, 10: held}, set(), local)
                        owned = case.startswith('closed') or case in ('settled', 'peer-gone', 'foreign')
                        before = snapshot({8} if owned else set())
                        after = snapshot({8} if case == 'peer-gone' else set())
                        linked = {8: 9, 9: 8}
                        if pair:
                            linked.update({11: 12, 12: 11})
                        initial = {} if case == 'unlinked' else linked
                        current = {'closed': {}, 'peer-gone': {}, 'foreign': {8: 5}}.get(case, initial)
                        settled = case in ('closed', 'peer-gone', 'settled') and alive
                        peers = Mock(side_effect=[initial, current] + [current] * 4)
                        table = [client, server]
                        if case == 'named':
                            table[0] += ' @other'
                        if case == 'non-x':
                            table[1] = server.replace('X91', 'X92')
                        if case == 'datagram':
                            table[0] = client.replace('0001', '0002')
                        if case == 'listener':
                            table[1] = server.replace('03', '01')
                        if pair:
                            table.extend(f'0: 2 0 0 0001 03 {inode}' for inode in sorted(pair))
                        if case.endswith('-queued'):
                            table.append('0: 2 0 0 0001 02 0 @/tmp/.X11-unix/X91')
                        if case in ('also-foreign', 'closed-foreign'):
                            table.append('0: 2 0 0 0001 03 99')
                        record, release = CODEC['boot_evidence'](), Mock()
                        record['boot'].update(ready=True, attested=True)
                        def check(**scope):
                            STATE['sample_lease'](subject=7, xserver=10, **scope)
                        child = SimpleNamespace(pid=7, poll=lambda: None)
                        boot = sampler(record, set(), child, release, check, {10})
                        processes = ({7: 1, 10: 2}, set() if alive else {7})
                        with patch.dict(sampler.__call__.__globals__, boot_processes=lambda: processes,
                                        subject_alive=lambda _: alive, holdings=Mock(side_effect=[before, after] * 2),
                                        held_sockets=lambda _: {5}, udp_table=lambda: rows, allowed_sockets=lambda _: True,
                                        unix_table=Mock(side_effect=[table, [server]] if settled else [table] * 5),
                                        unix_peers=peers, attest=lambda _, observed: True), \
                                patch.object(STATE['time'], 'sleep') as pause, \
                                patch.object(STATE['time'], 'monotonic', lambda: 30 * pause.call_count):
                            sample = boot if phase == 'boot' else lambda: STATE['sample_ladder'](7, xserver=10)
                            with self.assertRaises(STATE['Refusal']) as caught:
                                sample()
                        absent = case in ('ownerless', 'closed', 'settled', 'peer-gone')
                        expected = ('subject', 'none') if absent and not alive else ('containment', 'unix-owner')
                        self.assertEqual((caught.exception.reason, caught.exception.predicate), expected)
                        if absent:
                            self.assertEqual(peers.call_count, 4 if alive else 2)
                        else:
                            self.assertNotIsInstance(caught.exception, STATE['MissingObservation'])
                        release.assert_not_called()

    def test_x_hold(self):
        sampler = STATE['BootSampler']
        rows = {5: (STATE['endpoint'](STATE['L_U']), STATE['unbound'](0))}
        for phase, case in product(('boot', 'ladder'), ('exit', 'timeout', 'late', 'foreign', 'file', 'missing')):
            with self.subTest(phase=phase, case=case):
                now, checks, walks = 0, [], []
                gate, release, send = SimpleNamespace(hold=False), Mock(), Mock()
                record = CODEC['boot_evidence']()
                record['boot'].update(ready=case != 'file', attested=True)
                def alive():
                    return now < 20 if case == 'exit' else now < 31
                def pause(delay):
                    nonlocal now
                    self.assertTrue(gate.hold)
                    self.assertGreater(delay, 0)
                    self.assertLessEqual(delay, .1)
                    now += 31 if case == 'late' else 10
                def check(**scope):
                    checks.append(now)
                    if now == 0 or (now == 10 and case == 'timeout'):
                        raise STATE['MissingObservation']('unix-owner')
                    if case == 'foreign':
                        raise STATE['Refusal']('containment', predicate='udp-owner')
                    if case == 'missing':
                        raise STATE['MissingObservation']('attest')
                def attest(pid, *, observed):
                    walks.append(now)
                    return not (now and case == 'file')
                child = SimpleNamespace(pid=7, poll=lambda: None)
                boot = sampler(record, set(), child, release, check, set(), gate)
                with patch.dict(sampler.__call__.__globals__, boot_processes=lambda: ({7: 1}, set() if alive() else {7}),
                                subject_alive=lambda _: alive(), sample_lease=check, udp_table=lambda: rows,
                                held_sockets=lambda _: {5}, attest=attest), \
                        patch.object(STATE['time'], 'monotonic', lambda: now), patch.object(STATE['time'], 'sleep', pause), \
                        self.assertRaises(STATE['Refusal']) as caught:
                    if phase == 'boot':
                        boot()
                    else:
                        STATE['sample_ladder'](7, gate=gate, observed={})
                    send()
                pred = {'foreign': 'udp-owner', 'file': 'attest' if phase == 'boot' else 'final-attest',
                        'missing': 'attest'}.get(case, 'unix-owner')
                expected = ('subject', 'none') if case == 'exit' else ('containment', pred)
                self.assertEqual((caught.exception.reason, caught.exception.predicate), expected)
                self.assertEqual(checks, {'exit': [0, 10, 20], 'timeout': [0, 10, 20, 30], 'late': [0, 31]}.get(case, [0, 10]))
                self.assertEqual(walks, [0] if case in ('foreign', 'missing') else checks)
                self.assertTrue(gate.hold)
                release.assert_not_called()
                send.assert_not_called()

    def test_x_hold_boot_rows(self):
        sampler = STATE['BootSampler']
        for phase in ('prebind', 'gone', 'before-bind'):
            with self.subTest(phase=phase):
                record, release = CODEC['boot_evidence'](), Mock()
                record['boot']['attested'] = phase == 'gone'
                rows = {5: (STATE['unbound'](STATE['L_U']), STATE['unbound'](0))} if phase == 'prebind' else {}
                check = Mock(side_effect=[STATE['MissingObservation']('unix-owner'), None])
                failure = STATE['Refusal']('containment', predicate='attest')
                attest = Mock(side_effect=failure if rows else None, return_value=False)
                child = SimpleNamespace(pid=7, poll=lambda: None)
                boot = sampler(record, set(), child, release, check, set())
                live, dead = ({7: 1}, set()), ({7: 1}, {7})
                with patch.dict(sampler.__call__.__globals__, boot_processes=Mock(side_effect=[live, live, live, dead]),
                                held_sockets=lambda _: {5}, udp_table=lambda: rows, attest=attest), \
                        patch.object(STATE['time'], 'sleep'), self.assertRaises(STATE['Refusal']) as caught:
                    boot()
                before = phase == 'before-bind'
                self.assertEqual((caught.exception.reason, caught.exception.predicate),
                                 ('subject', 'none') if before else ('containment', 'attest'))
                self.assertEqual(check.call_count, 2 if before else 1)
                self.assertEqual(attest.call_count, 0 if before else 1)
                if rows:
                    self.assertEqual(attest.call_args.args, (7, (5, rows[5])))
                release.assert_not_called()

    def test_x_and_udp_absence(self):
        sample = STATE['sample_once']
        row = {5: (STATE['endpoint'](STATE['L_U']), STATE['unbound'](0))}
        for rows in (row, {}):
            with self.subTest(owned=bool(rows)), patch.dict(sample.__globals__,
                    holdings=lambda *_: ({7: set(), 10: {9}}, set(), set()), udp_table=lambda: rows,
                    unix_table=lambda: ['0: 2 0 0 0001 03 8', '0: 2 0 0 0001 03 9 @/tmp/.X11-unix/X91'],
                    unix_peers=lambda: {8: 9}, allowed_sockets=lambda _: True), \
                    self.assertRaises(STATE['MissingObservation']) as caught:
                sample(subject=7, xserver=10, attested=True, observed={})
            self.assertEqual(caught.exception.predicate, 'udp-owner' if rows else 'attest')

    def test_settling_objects(self):
        sampler = STATE['BootSampler']
        status = ''.join(f'{key}: 0\n' for key in ('CapInh', 'CapPrm', 'CapEff', 'CapBnd', 'CapAmb'))
        status += 'NoNewPrivs: 1\nSeccomp: 2\n'
        row = {5: (STATE['endpoint'](STATE['L_U']), STATE['unbound'](0))}
        udp = ('3', 'socket:[5]')
        ordinary = ('/lib/library', '/dev/../other', 'unknown')
        for phase, walk, target, alive in product(('settling', 'passed', 'expired'), (0, 1),
                (*ordinary, 'socket:[6]', 'socket:[5]', 'late-udp'), (False, True)):
            if target == 'late-udp' and not walk:
                continue
            with self.subTest(phase=phase, walk=walk, target=target, alive=alive):
                fds = [[udp], [udp]]
                if target == 'late-udp':
                    fds[0].clear()
                else:
                    fds[walk].append(('4', target))
                record, release = CODEC['boot_evidence'](), Mock()
                record['boot'].update(ready=True, attested=phase == 'passed')
                boot = sampler(record, set(), SimpleNamespace(pid=7, poll=lambda: None), release, Mock(), set())
                boot.sighted = 0
                pair = ({7: 1}, set())
                after = pair if alive else ({7: 1}, {7})
                with patch.dict(sampler.__call__.__globals__, boot_processes=Mock(side_effect=[pair, after]),
                                tasks=lambda _: [Path('task')], descriptors=Mock(side_effect=fds),
                                held_sockets=lambda _: {5}, udp_table=lambda: row, unix_table=lambda: []), \
                        patch.object(STATE['time'], 'monotonic', return_value=30 if phase == 'expired' else 29), \
                        patch.object(Path, 'read_text', return_value=status), patch.object(os, 'readlink', return_value='/'):
                    settling = phase == 'settling' and target in ordinary
                    try:
                        boot()
                    except STATE['Refusal'] as error:
                        outcome = error.reason, error.predicate
                    else:
                        outcome = 'waiting', 'none'
                        self.assertFalse(record['boot']['attested'])
                    expected = ('waiting' if alive else 'subject', 'none') if settling else ('containment', 'attest')
                    self.assertEqual(outcome, expected)
                release.assert_not_called()

    def test_attest_exit(self):
        sampler = STATE['BootSampler']
        status = ''.join(f'{key}: 0\n' for key in ('CapInh', 'CapPrm', 'CapEff', 'CapBnd', 'CapAmb'))
        status += 'NoNewPrivs: 1\nSeccomp: 2\n'
        good = ('3', 'socket:[5]')
        for case in ('no-socket', 'no-task', 'closed', 'closed-unlisted', 'foreign', 'early-close', 'prior-foreign',
                     'still-held', 'bad-file', 'opened',
                     'late-file', 'late-foreign', 'duplicate-first', 'duplicate-last', 'replaced', 'late-udp'):
            phases = ('final',) if case in ('early-close', 'prior-foreign', 'still-held') else ('boot', 'final')
            for phase in phases:
                for alive in (True, False):
                    with self.subTest(case=case, phase=phase, alive=alive):
                        rows = {5: (STATE['endpoint'](STATE['L_U']), STATE['unbound'](0))}
                        prior = rows.copy()
                        before = [] if case == 'no-socket' else [good]
                        after = before.copy()
                        if case in ('closed', 'early-close', 'foreign', 'bad-file', 'replaced'):
                            after.clear()
                        if case in ('early-close', 'still-held'):
                            rows.clear()
                        if case == 'prior-foreign':
                            prior[5] = (rows[5][0], STATE['endpoint'](1))
                        if case == 'foreign':
                            rows[5] = (rows[5][0], STATE['endpoint'](1))
                        if case == 'late-foreign':
                            rows[6] = (rows[5][0], STATE['endpoint'](1))
                        if case == 'late-udp':
                            before.clear()
                        if case in ('bad-file', 'late-file'):
                            (before if case == 'bad-file' else after).append(('4', '/other'))
                        if case == 'closed-unlisted':
                            before.append(('4', 'socket:[6]'))
                        if case in ('opened', 'late-foreign'):
                            after.append(('4', 'socket:[6]'))
                        if case in ('duplicate-first', 'duplicate-last', 'replaced'):
                            (before if case == 'duplicate-first' else after).append(('4', good[1]))
                        record, release = CODEC['boot_evidence'](), Mock()
                        record['boot'].update(ready=True, attested=True)
                        processes = ({7: 1}, set() if alive else {7})
                        group = [] if case == 'no-task' else [Path('task')]
                        walks = Mock(side_effect=[before, after])
                        with patch.dict(sampler.__call__.__globals__, boot_processes=lambda: processes,
                                        subject_alive=lambda _: alive, tasks=lambda _: group, descriptors=walks,
                                        held_sockets=lambda _: {5}, udp_table=Mock(side_effect=[prior, rows] if phase == 'boot' else [rows]),
                                        unix_table=lambda: []), \
                                patch.object(Path, 'read_text', return_value=status), patch.object(os, 'readlink', return_value='/'), \
                                self.assertRaises(STATE['Refusal']) as caught:
                            if phase == 'boot':
                                sampler(record, set(), SimpleNamespace(pid=7, poll=lambda: None), release, Mock(), set())()
                            else:
                                STATE['final_attest'](7, dict(udp=prior, unix=set()))
                        absent = case in ('no-socket', 'no-task', 'closed', 'early-close', 'replaced')
                        invalid = case in ('bad-file', 'late-file')
                        predicate = 'final-attest' if phase == 'final' and invalid else 'attest'
                        expected = ('subject', 'none') if absent and not alive else ('containment', predicate)
                        self.assertEqual((caught.exception.reason, caught.exception.predicate), expected)
                        self.assertEqual(walks.call_count, 2)
                        release.assert_not_called()

    def test_boot_early_close(self):
        sampler = STATE['BootSampler']
        status = ''.join(f'{key}: 0\n' for key in ('CapInh', 'CapPrm', 'CapEff', 'CapBnd', 'CapAmb'))
        status += 'NoNewPrivs: 1\nSeccomp: 2\n'
        for phase, alive, kind in product(('first', 'ready', 'wrong'), (True, False), ('udp', 'unix', 'held')):
            with self.subTest(phase=phase, alive=alive, kind=kind):
                port = 21107 if phase == 'wrong' else STATE['L_U']
                rows = {5: (STATE['endpoint'](port), STATE['unbound'](0))}
                current = rows if kind == 'unix' else {}
                tables = Mock(side_effect=[rows, current, current])
                udp, stream = ('3', 'socket:[5]'), ('4', 'socket:[6]')
                walks = Mock(side_effect=[[udp, stream], [] if kind == 'udp' else [udp]])
                processes = ({7: 1, 8: 2}, set() if alive else {7})
                child = SimpleNamespace(pid=7, poll=lambda: None)
                record, release = CODEC['boot_evidence'](), Mock()
                record['boot'].update(ready=phase == 'ready', attested=phase == 'ready')
                gate = SimpleNamespace(hold=True, counts={'out-forwarded': 0, 'in-forwarded': 0})
                _, check = STATE['boot_callbacks'](dict(subject=7, xserver=8), gate, None)
                boot = sampler(record, set(), child, release, check, {8})
                with patch.dict(sampler.__call__.__globals__, boot_processes=lambda: processes, tasks=lambda _: [Path('task')],
                                descriptors=walks, held_sockets=lambda _: {5, 6}, udp_table=tables, allowed_sockets=lambda _: True,
                                holdings=lambda *_: ({7: {5, 6}, 8: {9}}, set(), set()), unix_peers=lambda: {6: 9},
                                unix_table=Mock(side_effect=[['0: 2 0 0 0001 03 6'], [], []])), \
                        patch.object(Path, 'read_text', return_value=status), patch.object(os, 'readlink', return_value='/'):
                    if alive and kind == 'unix' and phase != 'wrong':
                        boot()
                        self.assertTrue(record['boot']['attested'])
                        self.assertEqual(release.call_count, int(phase == 'ready'))
                    else:
                        with self.assertRaises(STATE['Refusal']) as caught:
                            boot()
                        expected = ('containment', 'attest') if kind == 'held' or (alive and kind == 'udp') else (
                            'wrong-source-port' if phase == 'wrong' else 'subject', 'none')
                        self.assertEqual((caught.exception.reason, caught.exception.predicate), expected)
                        self.assertEqual(isinstance(caught.exception, STATE['MissingObservation']), alive and kind == 'udp')
                        release.assert_not_called()
                self.assertEqual(walks.call_count, 2)

    def test_live_descriptor_close(self):
        script = """from contextlib import ExitStack
import os, socket, tempfile
udp = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
udp.bind(('127.0.0.1', 0))
udp.connect(('127.0.0.1', 21108))
print(os.fstat(udp.fileno()).st_ino, udp.getsockname()[1], flush=True)
while kind := os.read(0, 1):
    with ExitStack() as opened:
        if kind == b'f':
            opened.enter_context(tempfile.TemporaryFile(dir='/dev/shm'))
        elif kind == b'u':
            extra = opened.enter_context(socket.socket(socket.AF_INET, socket.SOCK_DGRAM))
            extra.bind(('127.0.0.1', 0))
        elif kind == b'p':
            for fd in os.pipe():
                opened.callback(os.close, fd)
        elif kind == b'a':
            opened.callback(os.close, os.eventfd(0))
        else:
            opened.enter_context(socket.socket(socket.AF_UNIX))
        os.write(1, kind)
        assert os.read(0, 1) == b'c'
    os.write(1, b'c')
"""
        sampler = STATE['BootSampler']
        status = ''.join(f'{key}: 0\n' for key in ('CapInh', 'CapPrm', 'CapEff', 'CapBnd', 'CapAmb'))
        status += 'NoNewPrivs: 1\nSeccomp: 2\n'
        with subprocess.Popen([sys.executable, '-IB', '-c', script], stdin=subprocess.PIPE, stdout=subprocess.PIPE,
                              stderr=subprocess.DEVNULL) as child:
            try:
                inode, port = map(int, child.stdout.readline().split())
                rows = {inode: STATE['udp_table']()[inode]}
                self.assertEqual(rows[inode], (STATE['endpoint'](port), STATE['endpoint'](21108)))
                def step(message):
                    child.stdin.write(message)
                    child.stdin.flush()
                    self.assertEqual(child.stdout.read(1), message)
                for kind in (b'f', b'p', b'a', b's', b'u'):
                    for phase in ('first', 'ready', 'final'):
                        record, release = CODEC['boot_evidence'](), Mock()
                        boot = sampler(record, set(), child, release, Mock(), set())
                        record['boot'].update(ready=phase != 'first', attested=phase != 'first')
                        walks = []
                        early_close = kind == b's' and phase == 'final'
                        step(kind)
                        observed = None
                        if early_close:
                            observed = {}
                            guest = STATE['held_sockets'](child.pid)
                            stream, = guest - {inode}
                            table = [line for line in STATE['unix_table']() if int(line.split()[6]) == stream]
                            with patch.dict(sampler.__call__.__globals__, L_U=port, G_U=21108, udp_table=lambda: rows,
                                            holdings=lambda *_: ({child.pid: guest, 7: {8}}, set(), set()),
                                            unix_table=lambda: table, unix_peers=lambda: {stream: 8}, allowed_sockets=lambda _: True):
                                STATE['sample_ladder'](child.pid, xserver=7, observed=observed)
                        def descriptors(group):
                            if walks and not early_close:
                                step(b'c')
                            walks.append(set(STATE['descriptors'](group)))
                            if early_close and len(walks) == 1:
                                step(b'c')
                            return walks[-1]
                        read_text = Path.read_text
                        with self.subTest(kind=kind, phase=phase), patch.dict(sampler.__call__.__globals__,
                                L_U=port, G_U=21108, udp_table=lambda: STATE['udp_table']() if walks else rows,
                                boot_processes=lambda: ({child.pid: 1}, set()), held_sockets=lambda _: {inode},
                                descriptors=descriptors), \
                                patch.object(Path, 'read_text', lambda p: status if p.name == 'status' else read_text(p)):
                            try:
                                if phase == 'final':
                                    STATE['final_attest'](child.pid, observed)
                                else:
                                    boot()
                            except STATE['Refusal'] as error:
                                self.assertEqual(kind, b'u')
                                self.assertNotIsInstance(error, STATE['MissingObservation'])
                                self.assertEqual((error.reason, error.predicate), ('containment', 'attest'))
                                release.assert_not_called()
                            else:
                                self.assertNotEqual(kind, b'u')
                                self.assertTrue(record['boot']['attested'])
                                self.assertEqual(release.call_count, int(phase == 'ready'))
                            self.assertEqual(len(walks), 2)
                            self.assertGreater(walks[0], walks[1])
            finally:
                child.stdin.close()
            self.assertEqual(child.wait(timeout=5), 0)

    def test_attest_x_stream_race(self):
        attest = STATE['attest']
        status = ''.join(f'{key}: 0\n' for key in ('CapInh', 'CapPrm', 'CapEff', 'CapBnd', 'CapAmb'))
        status += 'NoNewPrivs: 1\nSeccomp: 2\n'
        udp, client = ('3', 'socket:[5]'), ('4', 'socket:[6]')
        for opening, kind in product((True, False), ('stream', 'datagram', 'named', 'unlisted', 'inet')):
            walks = Mock(side_effect=[[udp], [udp, client]] if opening else [[udp, client], [udp]])
            rows = {5: (STATE['endpoint'](STATE['L_U']), STATE['unbound'](0))}
            if kind == 'inet':
                rows[6] = (STATE['endpoint'](1), STATE['unbound'](0))
            def table():
                if walks.call_count != (2 if opening else 0) or kind in ('unlisted', 'inet'):
                    return []
                if kind == 'datagram':
                    return ['0: 2 0 0 0002 03 6']
                if kind == 'named':
                    return ['0: 2 0 0 0001 03 6 @other']
                return ['0: 2 0 0 0001 03 6', '0: 2 0 0 0001 03 9 @/tmp/.X11-unix/X91']
            with self.subTest(opening=opening, kind=kind), patch.dict(attest.__globals__, tasks=lambda _: [Path('task')],
                    descriptors=walks, udp_table=lambda: rows, unix_table=table), \
                    patch.object(Path, 'read_text', return_value=status), patch.object(os, 'readlink', return_value='/'):
                if kind == 'stream':
                    self.assertTrue(attest(7, observed=dict(udp={5: rows[5]}, unix=set())))
                else:
                    self.assert_presence(lambda: attest(7), 'attest')

    def test_thread_group_attestation(self):
        attest = STATE['attest']
        group = [Path('/proc/7/task') / str(tid) for tid in (7, 8, 9)]
        status = ''.join(f'{name}: 0\n' for name in ('CapInh', 'CapPrm', 'CapEff', 'CapBnd', 'CapAmb'))
        status += 'NoNewPrivs: 1\nSeccomp: 2\n'
        leader = {Path('/proc/7'), group[0]}
        def links(fd):
            if fd.parent in leader:
                raise FileNotFoundError
            return '/' if fd.name == 'root' else 'socket:[' + fd.name + ']'
        def files(folder):
            return [] if folder.parent in leader else [folder / '1', folder / '2']
        table = []
        rows = {1: (STATE['endpoint'](STATE['L_U']), STATE['endpoint'](STATE['G_U']))}
        with patch.dict(attest.__globals__, tasks=lambda _: group, udp_table=lambda: rows, unix_table=lambda: table), \
                patch.object(Path, 'read_text', return_value=status), patch.object(Path, 'iterdir', files), \
                patch.object(os, 'readlink', links):
            self.assert_presence(lambda: attest(7), 'attest')
            table.append('0: 2 0 0 0001 03 2')
            self.assertTrue(attest(7))
            rows[1] = (STATE['endpoint'](STATE['L_U']), STATE['endpoint'](1))
            with self.assertRaises(STATE['Refusal']) as caught:
                attest(7)
            self.assertEqual((caught.exception.reason, caught.exception.predicate), ('containment', 'attest'))

    def test_boot_exit_between_snapshots(self):
        sampler = STATE['BootSampler']
        with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as sock:
            sock.bind(('127.0.0.1', 0))
            port, inode = sock.getsockname()[1], os.fstat(sock.fileno()).st_ino
            script = 'import os; os.read(0, 1); os._exit(1)'
            with subprocess.Popen([sys.executable, '-IB', '-c', script], stdin=subprocess.PIPE, stdout=sock) as child:
                sock.close()
                record = CODEC['boot_evidence']()
                record['boot'].update(attested=True, released=True)
                record['socket_class'] = 'expected'
                release, check = Mock(), Mock()

                def table():
                    row = STATE['udp_table']()[inode]
                    self.assertEqual(row[0], STATE['endpoint'](port))
                    self.assertIn(inode, STATE['held_sockets'](child.pid))
                    child.stdin.close()
                    os.waitid(os.P_PID, child.pid, os.WEXITED | os.WNOWAIT)
                    self.assertNotIn(inode, STATE['held_sockets'](child.pid))
                    self.assertNotIn(inode, STATE['udp_table']())
                    return {inode: row}

                with patch.dict(sampler.__call__.__globals__, L_U=port, udp_table=table), self.assertRaises(STATE['Refusal']) as caught:
                    sampler(record, set(), child, release, check, set())()
                self.assertEqual((caught.exception.reason, caught.exception.predicate), ('subject', 'none'))
                self.assertEqual((child.wait(), record['socket_class']), (1, 'expected'))
                release.assert_not_called()
                check.assert_called_once()

    def test_boot_live_worker(self):
        sampler = STATE['BootSampler']
        script = '''import ctypes, os, subprocess, sys, threading

def worker():
    if sys.argv[1] == 'grandchild':
        child = subprocess.Popen([sys.executable, '-IB', '-c', 'import os; os.read(0, 1)'], stdin=subprocess.PIPE)
    os.write(1, b'R')
    os.read(0, 1)
    if sys.argv[1] == 'grandchild':
        child.stdin.close()
        child.wait()
    os._exit(0)

threading.Thread(target=worker).start()
ctypes.CDLL(None).pthread_exit(None)
'''
        for case, predicate in [('foreign', 'fresh-socket'), ('grandchild', 'verifier')]:
            with self.subTest(case=case), socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as expected, \
                    socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as foreign:
                for sock in (expected, foreign):
                    sock.bind(('127.0.0.1', 0))
                port = expected.getsockname()[1]
                inodes = {os.fstat(sock.fileno()).st_ino for sock in (expected, foreign)}
                with subprocess.Popen([sys.executable, '-IB', '-c', script, case], stdin=subprocess.PIPE,
                                      stdout=subprocess.PIPE, pass_fds=(expected.fileno(), foreign.fileno())) as child:
                    expected.close()
                    foreign.close()
                    try:
                        self.assertEqual(child.stdout.read(1), b'R')
                        end = STATE['time'].monotonic() + 2
                        while Path(f'/proc/{child.pid}/stat').read_bytes().rsplit(b') ', 1)[1][:1] != b'Z':
                            self.assertLess(STATE['time'].monotonic(), end)
                            STATE['time'].sleep(.001)
                        rows = STATE['udp_table']()
                        table = Mock(return_value={i: rows[i] for i in inodes})
                        record = CODEC['boot_evidence']()
                        record['boot']['attested'] = True
                        record['socket_class'] = 'expected'
                        release = Mock()
                        with patch.dict(sampler.__call__.__globals__, L_U=port, udp_table=table), \
                                self.assertRaises(STATE['Refusal']) as caught:
                            sampler(record, set(), child, release, Mock(), set())()
                        self.assertEqual((caught.exception.reason, caught.exception.predicate), ('containment', predicate))
                        self.assertIsNone(child.poll())
                        self.assertEqual(table.call_count, int(case == 'foreign'))
                        self.assertEqual(record['socket_class'], 'other' if case == 'foreign' else 'expected')
                        release.assert_not_called()
                    finally:
                        child.stdin.close()

    def test_boot_owned_before_exit(self):
        sampler = STATE['BootSampler']
        with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as sock:
            sock.bind(('127.0.0.1', 0))
            inode = os.fstat(sock.fileno()).st_ino
            port = sock.getsockname()[1]
            with subprocess.Popen([sys.executable, '-IB', '-c', 'import os; os.read(0, 1)'],
                                  stdin=subprocess.PIPE, stdout=sock) as child:
                sock.close()
                record = CODEC['boot_evidence']()
                record['boot']['attested'] = True
                record['socket_class'] = 'expected'
                release = Mock()

                def held(pid):
                    found = STATE['held_sockets'](pid)
                    self.assertIn(inode, found)
                    child.stdin.close()
                    os.waitid(os.P_PID, child.pid, os.WEXITED | os.WNOWAIT)
                    return found

                def table():
                    return {i: row for i, row in STATE['udp_table']().items() if i == inode}

                with patch.dict(sampler.__call__.__globals__, L_U=port ^ 1, held_sockets=held, udp_table=table), \
                        self.assertRaises(STATE['Refusal']) as caught:
                    sampler(record, set(), child, release, Mock(), set())()
                self.assertEqual((caught.exception.reason, caught.exception.predicate, record['socket_class']),
                                 ('wrong-source-port', 'none', 'wrong-source'))
                release.assert_not_called()

    def test_wrong_port(self):
        sampler, endpoint, unbound = STATE['BootSampler'], STATE['endpoint'], STATE['unbound']
        bridge, wrong = endpoint(STATE['G_U']), endpoint(21107)
        for case in ('connected', 'unconnected', 'autobind', 'exiting', 'foreign', 'destination', 'ready', 'unix',
                     'shared', 'other-address', 'other-family', 'changed'):
            with self.subTest(case=case):
                record, release = CODEC['boot_evidence'](), Mock()
                record['boot']['ready'] = case == 'ready'
                local = {'autobind': unbound(21107), 'other-address': '0200007F:5273'}.get(case, wrong)
                remote = unbound(0) if case in ('unconnected', 'autobind') else endpoint(21108) if case == 'destination' else bridge
                rows = {5: (local, remote)}
                table = Mock(side_effect=[rows, {5: (local, endpoint(21108))} if case == 'changed' else rows])
                guest = set() if case == 'foreign' else {5}
                server = {5} if case in ('foreign', 'shared') else set()
                children = ({7: 1, 8: 2}, {7} if case == 'exiting' else set())
                unix = Mock(return_value=['0: 2 0 0 1 1 77'] if case == 'unix' else [])
                def check(**scope):
                    STATE['sample_once'](subject=7, xserver=8, **scope)
                with patch.dict(sampler.__call__.__globals__, boot_processes=lambda: children, udp_table=table,
                                held_sockets=lambda pid: guest, holdings=lambda *_: ({7: guest, 8: server}, set(), set()),
                                unix_table=unix, unix_peers=lambda: {}, allowed_sockets=lambda rows: not rows and case != 'other-family',
                                attest=lambda pid, wrong, observed: wrong == (5, rows[5])), self.assertRaises(STATE['Refusal']) as caught:
                    sampler(record, set(), SimpleNamespace(pid=7, poll=lambda: None), release, check, {8})()
                if case in ('connected', 'unconnected', 'autobind', 'exiting'):
                    expected = 'wrong-source-port', 'none', 'wrong-source'
                    unix.assert_called_once()
                else:
                    predicate = {'unix': 'unix-owner', 'shared': 'udp-owner', 'other-family': 'sockets'}.get(case, 'fresh-socket')
                    expected = 'containment', predicate, 'other'
                self.assertEqual((caught.exception.reason, caught.exception.predicate, record['socket_class']), expected)
                self.assertFalse(record['boot']['attested'] or record['boot']['released'])
                release.assert_not_called()

    def test_wrong_port_forwarding(self):
        zero = {k: dict.fromkeys(counts, 0) for k, counts in RELAY.items()}
        for flow in (None, 'missing', 'in-forwarded', 'out-forwarded', *RELAY):
            with self.subTest(flow=flow):
                inner = dict(CODEC['boot_evidence'](), status='failed', reason='wrong-source-port',
                             predicate='none', socket_class='wrong-source')
                relay = None if flow == 'missing' else zero.copy()
                if flow in RELAY:
                    relay[flow] = RELAY[flow]
                elif flow in ('in-forwarded', 'out-forwarded'):
                    inner['gate'][flow] = 1
                record = json.loads(DRIVER['outer'](CODEC['encode'](inner), 'state', 'canary', relay, TEARDOWN))
                expected = ('containment', 'fresh-forwarded', 'other') if flow else ('wrong-source-port', 'none', 'wrong-source')
                self.assertEqual((record['reason'], record['predicate'], record['socket_class']), expected)

    def test_boot_lease_failure_during_change(self):
        sampler, refusal = STATE['BootSampler'], STATE['Refusal']
        both, single = ({7: 1, 8: 2}, set()), ({7: 1}, set())
        for predicate in ('children', 'verifier', 'netlink', 'sockets', 'udp-owner', 'unix-owner', 'stand-in'):
            with self.subTest(predicate=predicate):
                record = CODEC['boot_evidence']()
                record['boot']['ready'] = True
                child = SimpleNamespace(pid=7, poll=lambda: None)
                check = Mock(side_effect=[refusal('containment', predicate=predicate), None])
                release = Mock()
                processes = Mock(side_effect=[both, single, both, both])
                address = STATE['unbound'](STATE['L_U']) if predicate == 'stand-in' else STATE['endpoint'](STATE['L_U'])
                with patch.dict(sampler.__call__.__globals__, boot_processes=processes, held_sockets=lambda pid: {5},
                                udp_table=lambda: {5: (address, STATE['unbound'](0))}, attest=lambda pid, observed: True), \
                        self.assertRaises(refusal) as caught:
                    sampler(record, set(), child, release, check, {8})()
                self.assertEqual((caught.exception.reason, caught.exception.predicate), ('containment', predicate))
                self.assertEqual(check.call_count, 1)
                self.assertFalse(record['boot']['attested'] or record['boot']['released'])
                release.assert_not_called()

    def test_boot_exitwindow(self):
        sampler, refusal = STATE['BootSampler'], STATE['Refusal']
        with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as foreign:
            foreign.bind(('127.0.0.1', 0))
            port, inode = foreign.getsockname()[1], os.fstat(foreign.fileno()).st_ino
            for case in ('exiting', 'reaped', 'unix', 'expected', 'binding', 'missing', 'absent'):
                with self.subTest(case=case), subprocess.Popen([sys.executable, '-IB', '-c', 'pass']) as child:
                    os.waitid(os.P_PID, child.pid, os.WEXITED | os.WNOWAIT)
                    self.assertIn(child.pid, STATE['boot_processes']()[1])
                    if case == 'reaped':
                        child.wait()
                    record = CODEC['boot_evidence']()
                    record['boot'].update(attested=case != 'binding', ready=True)
                    row = STATE['udp_table']()[inode]
                    if case == 'binding':
                        row = (STATE['unbound'](port), STATE['unbound'](0))
                    observed = 78 if case in ('unix', 'missing') else inode
                    rows = {} if case == 'absent' else {observed: row}
                    table, release = Mock(return_value=rows), Mock()
                    unix = Mock(return_value=['0: 2 0 0 1 1 77'] if case == 'unix' else [])
                    def check(**scope):
                        STATE['sample_once'](subject=child.pid, **scope)
                    with patch.dict(sampler.__call__.__globals__, udp_table=table, unix_table=unix, unix_peers=lambda: {},
                                    allowed_sockets=lambda _: True, L_U=port ^ (case in ('exiting', 'reaped'))), \
                            self.assertRaises(refusal) as caught:
                        sampler(record, set(), child, release, check, set())()
                    if case in ('exiting', 'reaped'):
                        expected = 'containment', 'fresh-socket'
                    elif case in ('expected', 'binding'):
                        expected = 'containment', 'udp-owner'
                    elif case == 'unix':
                        expected = 'containment', 'unix-owner'
                    else:
                        expected = 'subject', 'none'
                    self.assertEqual((caught.exception.reason, caught.exception.predicate), expected)
                    self.assertTrue(table.called)
                    if case not in ('exiting', 'reaped'):
                        unix.assert_called_once()
                    release.assert_not_called()

    def test_ladder_exitwindow(self):
        run, refusal = STATE['ladder_protocol'], STATE['Refusal']
        script = 'import os; os.read(0, 1)'
        with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as sock:
            sock.bind(('127.0.0.1', 0))
            port, inode = sock.getsockname()[1], os.fstat(sock.fileno()).st_ino
            with subprocess.Popen([sys.executable, '-IB', '-c', script], stdin=subprocess.PIPE, stdout=sock) as server, \
                    subprocess.Popen([sys.executable, '-IB', '-c', script], stdin=subprocess.PIPE) as child:
                sock.close()
                try:
                    scope = dict(subject=child.pid, xserver=server.pid)
                    table = Mock(return_value={inode: STATE['udp_table']()[inode]})
                    peer, release = Mock(), Mock()
                    ctx = dict(keyboard={'confirmed': True}, work=None, chaos=None, allowed=lambda: True,
                               alive=lambda: STATE['subject_alive'](child.pid), sample=lambda _: STATE['sample_ladder'](**scope))
                    def check(**observation):
                        STATE['sample_once'](**scope, **observation)
                    with patch.dict(run.__globals__, Peer=lambda *_: peer, L_U=port, udp_table=table,
                                    unix_table=lambda: [], unix_peers=lambda: {}, allowed_sockets=lambda _: True):
                        for exiting in (False, True):
                            if exiting:
                                child.stdin.close()
                                os.waitid(os.P_PID, child.pid, os.WEXITED | os.WNOWAIT)
                            self.assertEqual(ctx['alive'](), not exiting)
                            boot = STATE['BootSampler'](CODEC['boot_evidence'](), set(), child, release, check, {server.pid})
                            for phase, sample in [('boot', boot), ('ladder', lambda: ctx['sample'](None))]:
                                with self.subTest(phase=phase, exiting=exiting):
                                    with self.assertRaises(refusal) as caught:
                                        sample()
                                    self.assertEqual((caught.exception.reason, caught.exception.predicate),
                                                     ('containment', 'udp-owner'))
                        with self.assertRaises(refusal) as caught:
                            run('telnet', {'timing': {'form': 0}}, ctx, [], STATE['time'].monotonic() + 5)
                        self.assertEqual((caught.exception.reason, caught.exception.predicate), ('containment', 'udp-owner'))
                        peer.close.assert_called_once()
                        release.assert_not_called()
                finally:
                    server.stdin.close()
                    child.stdin.close()

    def test_ladder_destination(self):
        sample = STATE['sample_ladder']
        for alive, observed in product((False, True), (None, {})):
            rows = {5: (STATE['endpoint'](STATE['L_U']), STATE['endpoint'](1))}
            with self.subTest(alive=alive, observed=observed), patch.dict(sample.__globals__, subject_alive=lambda _: alive,
                    holdings=lambda *_: ({7: {5}}, set(), set()), udp_table=lambda: rows, unix_table=lambda: [],
                    unix_peers=lambda: {}, allowed_sockets=lambda _: True):
                self.assert_presence(lambda: sample(7, observed=observed), 'attest')

    def test_settled_attestation(self):
        sample = STATE['sample_ladder']
        status = ''.join(f'{key}: 0\n' for key in ('CapInh', 'CapPrm', 'CapEff', 'CapBnd', 'CapAmb'))
        status += 'NoNewPrivs: 1\nSeccomp: 2\n'
        local = STATE['endpoint'](STATE['L_U'])
        for case in ('early-close', 'prior-foreign'):
            observed, rows = {}, {5: (local, STATE['unbound'](0))}
            peers = Mock(side_effect=[{}, {}, {}, {6: 9}])
            with self.subTest(case=case), patch.dict(sample.__globals__, subject_alive=lambda _: True,
                    holdings=lambda *_: ({7: {5, 6}, 8: set()}, set(), set()), held_sockets=lambda _: {9},
                    udp_table=lambda: rows, allowed_sockets=lambda _: True, unix_peers=peers,
                    unix_table=lambda: ['0: 2 0 0 0001 03 6']), patch.object(STATE['time'], 'sleep') as pause:
                sample(7, xserver=8, observed=observed)
                self.assertEqual(pause.call_count, 2)
                self.assertEqual(observed, dict(udp=rows, unix={6}))
                good = [('3', 'socket:[5]')]
                closed = case == 'early-close'
                if not closed:
                    observed['udp'][5] = (local, STATE['endpoint'](1))
                with patch.dict(sample.__globals__, subject_alive=lambda _: False, tasks=lambda _: [Path('task')],
                                descriptors=Mock(side_effect=[good, [] if closed else good]), unix_table=lambda: [],
                                udp_table=lambda: {} if closed else {5: (local, STATE['endpoint'](STATE['G_U']))}), \
                        patch.object(Path, 'read_text', return_value=status), patch.object(os, 'readlink', return_value='/'), \
                        self.assertRaises(STATE['Refusal']) as caught:
                    STATE['final_attest'](7, observed)
                self.assertEqual((caught.exception.reason, caught.exception.predicate),
                                 ('subject', 'none') if closed else ('containment', 'attest'))

    def test_ladder_missing_attested(self):
        sample = STATE['sample_ladder']
        rows = {i: (STATE['endpoint'](STATE[name]), STATE['unbound'](0))
                for i, name in enumerate(('R_U', 'R_T', 'C_U', 'C_T', 'G_U'), 1)}
        for alive, table in product((True, False), ({}, rows)):
            holders = {7: set(), 8: set(), 9: {4} & table.keys()}
            with self.subTest(alive=alive, rows=len(table)), patch.dict(sample.__globals__, subject_alive=lambda _: alive,
                    holdings=lambda *_: (holders, set(), {3, 5} & table.keys()), udp_table=lambda: table, unix_table=lambda: [],
                    unix_peers=lambda: {}, allowed_sockets=lambda _: True):
                with self.assertRaises(STATE['Refusal']) as caught:
                    sample(7, xserver=8, peer=9)
                self.assertEqual((caught.exception.reason, caught.exception.predicate),
                                 ('containment', 'attest') if alive else ('subject', 'none'))

    def test_ladder_exiting_descriptors(self):
        from contextlib import nullcontext
        script = '''import mmap, os, socket, sys
udp = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
udp.bind(('127.0.0.1', 0))
if sys.argv[1] == 'extra':
    extra = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
elif sys.argv[1] == 'file':
    extra = open(sys.argv[2])
# Populate many page tables over the same backing pages to stretch exit_mm before exit_files.
fd = os.memfd_create('exit')
os.ftruncate(fd, 1 << 20)
maps = [mmap.mmap(fd, 0, flags=mmap.MAP_SHARED | mmap.MAP_POPULATE, trackfd=False) for _ in range(4096)]
os.close(fd)
print(os.fstat(udp.fileno()).st_ino, udp.getsockname()[1], flush=True)
os.read(0, 1)
'''
        boot, refusal = STATE['ladder_boot'], STATE['Refusal']
        status = ''.join(f'{key}: 0\n' for key in ('CapInh', 'CapPrm', 'CapEff', 'CapBnd', 'CapAmb'))
        status += 'NoNewPrivs: 1\nSeccomp: 2\n'
        read_text = Path.read_text
        for site, kind in product(('guard', 'end', 'check'), ('extra', 'file', 'clean')):
            with self.subTest(site=site, kind=kind), tempfile.TemporaryDirectory() as work, \
                    subprocess.Popen([sys.executable, '-IB', '-c', script, kind, __file__], stdin=subprocess.PIPE,
                                     stdout=subprocess.PIPE, stderr=subprocess.DEVNULL) as child:
                try:
                    inode, port = map(int, child.stdout.readline().split())
                    rows = {inode: STATE['udp_table']()[inode]}
                    def files():
                        return set(STATE['descriptors'](STATE['tasks'](child.pid)))
                    original = files()
                    self.assertEqual(len(original), 4 + (kind != 'clean'))
                    def start_exit():
                        child.kill()
                        until = STATE['time'].monotonic() + 2
                        while STATE['subject_alive'](child.pid):
                            self.assertLess(STATE['time'].monotonic(), until)
                        self.assertEqual(files(), original)
                    def peer(*args):
                        start_exit()
                        return SimpleNamespace(process=SimpleNamespace(pid=None), close=Mock())
                    def exchange(protocol, *args):
                        if protocol != 'telnet':
                            return
                        start_exit()
                        if site == 'guard':
                            raise refusal('deadline')
                    def display(_, work, register, glx):
                        register(0)
                        return nullcontext({})
                    shown = dict(display=display, window_of=1, focus=None, ready=True, listener={'confirmed': True})
                    record = ladder_record()
                    gate = SimpleNamespace(serve=lambda sock, ready: ready())
                    sampler = SimpleNamespace(display=lambda result, *a, **kw: result)
                    plan = {'timing': dict(boot=1, quiet=1, ladder=1, form=0)}
                    protocol = {'Peer': peer} if site == 'check' else {'ladder_exchange': exchange}
                    with patch.dict(boot.__globals__, **protocol, pinned=lambda _, name: name, BootSampler=lambda *_: sampler,
                                    L_U=port, udp_table=lambda: rows, unix_table=lambda: [],
                                    unix_peers=lambda: {}, allowed_sockets=lambda _: True), \
                            patch.object(subprocess, 'Popen', return_value=child), \
                            patch.object(Path, 'read_text', lambda p: status if p.name == 'status' else read_text(p)), \
                            self.assertRaises(refusal) as caught:
                        boot(plan, Path(work), STATE['time'].monotonic() + 5, record, shown, gate, None, None,
                             dict(boot=[], supdup=[], telnet=[]))
                    expected = ('deadline' if site == 'guard' else 'subject', 'none') if kind == 'clean' else (
                        'containment', 'attest' if kind == 'extra' else 'final-attest')
                    self.assertEqual((caught.exception.reason, caught.exception.predicate), expected)
                finally:
                    child.stdin.close()

    def test_ladder_final_attest(self):
        final, refusal = STATE['final_attest'], STATE['Refusal']
        for error, expected in [(STATE['MissingObservation']('attest'), ('subject', 'none')),
                                (refusal('containment', predicate='attest'), ('containment', 'attest')),
                                (None, ('containment', 'final-attest'))]:
            with self.subTest(expected=expected), patch.dict(final.__globals__, subject_alive=lambda _: False,
                    attest=Mock(side_effect=error, return_value=False)):
                with self.assertRaises(refusal) as caught:
                    final(7)
                self.assertEqual((caught.exception.reason, caught.exception.predicate), expected)

    def test_boot_missing_attested(self):
        sampler = STATE['BootSampler']
        for stable, ready in product((True, False), repeat=2):
            with self.subTest(stable=stable, ready=ready):
                record = CODEC['boot_evidence']()
                record['boot'].update(attested=True, ready=ready)
                release, check = Mock(), Mock()
                child = SimpleNamespace(pid=7, poll=lambda: None)
                snapshots = Mock(side_effect=[({7: 1, 8: tick}, set()) for tick in ([1, 1] if stable else [1, 2] * 5)])
                with patch.dict(sampler.__call__.__globals__, boot_processes=snapshots, udp_table=lambda: {}), \
                        self.assertRaises(STATE['Refusal']) as caught:
                    sampler(record, set(), child, release, check, {8})()
                self.assertEqual((caught.exception.reason, caught.exception.predicate),
                                 ('containment', 'attest' if stable else 'children'))
                self.assertEqual(check.call_count, 1 if stable else 5)
                self.assertFalse(record['boot']['released'])
                release.assert_not_called()

    def test_boot_and_ladder_worker_exit(self):
        script = '''import ctypes, os, threading
resident = bytearray(168 << 20)
def worker():
    os.write(1, str(threading.get_native_id()).encode() + b"\\n")
    os.read(0, 1)
    os._exit(0)
for _ in range(2):
    threading.Thread(target=worker).start()
ctypes.CDLL(None).pthread_exit(None)
'''
        sampler, refusal = STATE['BootSampler'], STATE['Refusal']
        for phase in ('boot', 'ladder'):
            with self.subTest(phase=phase), socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as sock:
                sock.bind(('127.0.0.1', 0))
                port, inode = sock.getsockname()[1], os.fstat(sock.fileno()).st_ino
                with subprocess.Popen([sys.executable, '-IB', '-c', script], stdin=subprocess.PIPE, stdout=subprocess.PIPE,
                                      pass_fds=(sock.fileno(),)) as child:
                    sock.close()
                    try:
                        workers = [int(child.stdout.readline()) for _ in range(2)]
                        end = STATE['time'].monotonic() + 2
                        while not STATE['task_state'](Path(f'/proc/{child.pid}'))[1] or list(Path(f'/proc/{child.pid}/fd').iterdir()):
                            self.assertLess(STATE['time'].monotonic(), end)
                            STATE['time'].sleep(.001)
                        for tid in workers:
                            pages = int(Path(f'/proc/{child.pid}/task/{tid}/statm').read_text().split()[1])
                            self.assertGreaterEqual(pages * os.sysconf('SC_PAGE_SIZE'), 160 << 20)
                        def table():
                            return {i: row for i, row in STATE['udp_table']().items() if i == inode}
                        def check(**scope):
                            STATE['sample_once'](subject=child.pid, **scope)
                        record, release = CODEC['boot_evidence'](), Mock()
                        record['boot'].update(attested=True, released=True)
                        sample = (sampler(record, set(), child, release, check, set()) if phase == 'boot' else
                                  lambda: STATE['sample_ladder'](subject=child.pid))
                        with patch.dict(sampler.__call__.__globals__, L_U=port, udp_table=table, unix_table=lambda: [],
                                        unix_peers=lambda: {}, allowed_sockets=lambda _: True):
                            sample()
                            self.assertEqual(STATE['held_sockets'](child.pid), {inode})
                            self.assertEqual(DRIVER['socket_inodes'](child.pid), {inode})
                            self.assertIsNone(child.poll())
                            child.stdin.close()
                            with self.assertRaises(refusal) as caught:
                                while STATE['time'].monotonic() < end:
                                    sample()
                        self.assertEqual((caught.exception.reason, caught.exception.predicate), ('subject', 'none'))
                        release.assert_not_called()
                    finally:
                        child.stdin.close()

    def test_boot_sampler(self):
        sampler, refusal = STATE['BootSampler'], STATE['Refusal']
        expected, ready, pre, G = STATE['endpoint'](21105), STATE['endpoint'](21104), STATE['unbound'](21105), STATE['unbound'](0)
        module = sampler.__call__.__globals__

        class Fixture:
            def __init__(self, rows, attests, clock=0):
                self.rows, self.attests, self.now, self.calls = rows, list(attests), clock, []
                self.record = {'boot': {'window': False, 'ready': False, 'released': False, 'attested': False}, 'socket_class': 'none'}
                self.usim = type('Usim', (), {'pid': 7, 'poll': lambda _: None})()
                self.sampler = sampler(self.record, {1}, self.usim, lambda: self.calls.append('release'), self.check, {8})

            def check(self, stand_in=None, observed=None):
                self.calls.append(('check', stand_in))

            def attest(self, pid, address=None, *, observed):
                self.calls.append(('attest', address))
                return self.attests.pop(0) if len(self.attests) > 1 else self.attests[0]

            def run(self, advance=0, processes=lambda: ({7: 1, 8: 2}, set())):
                self.now += advance
                with patch.dict(module, boot_processes=processes,
                                udp_table=lambda: {**self.rows, 1: (STATE['endpoint'](21100), STATE['endpoint'](21102))},
                                held_sockets=lambda pid: {5} if pid == 7 else set(), attest=self.attest), \
                        patch.object(module['time'], 'monotonic', lambda: self.now):
                    self.sampler()
                return self.record['boot']['attested'], self.record['socket_class']

        pending = Fixture({5: (pre, G)}, [True])
        self.assertEqual(pending.run(), (False, 'none'))
        self.assertEqual(pending.calls, [('check', (5, pre))])
        pending.rows[5] = (expected, ready)
        self.assertEqual(pending.run(1), (True, 'expected'))
        self.assertEqual(pending.calls[1:], [('check', None), ('attest', None)])
        transient = Fixture({5: (expected, ready)}, [False, False, True])
        self.assertEqual((transient.run(), transient.run(5), transient.run(5)), ((False, 'expected'),) * 2 + ((True, 'expected'),))
        self.assertEqual(transient.calls.count(('attest', None)), 3)
        persistent = Fixture({5: (expected, ready)}, [False])
        persistent.run()
        persistent.run(STATE['FIRST_SIGHT'] - 1)
        with self.assertRaises(refusal) as caught:
            persistent.run(1)
        self.assertEqual(caught.exception.reason, 'containment')
        stuck = Fixture({5: (pre, G)}, [True])
        stuck.run()
        with self.assertRaises(refusal) as caught:
            stuck.run(STATE['FIRST_SIGHT'])
        self.assertEqual((caught.exception.reason, stuck.record['socket_class']), ('containment', 'other'))
        settled = Fixture({5: (expected, ready)}, [True])
        settled.run()
        settled.record['boot']['ready'] = True
        settled.attests[0] = False
        with self.assertRaises(refusal) as caught:
            settled.run(1)
        self.assertEqual((caught.exception.reason, settled.calls.count('release')), ('containment', 0))
        wrong = Fixture({5: ('0100007F:B000', ready)}, [False, True])
        wrong.sampler.check = Mock()
        self.assertEqual(wrong.run(), (False, 'other'))
        with self.assertRaises(refusal) as caught:
            wrong.run(1)
        self.assertEqual((caught.exception.reason, wrong.record['socket_class']), ('wrong-source-port', 'wrong-source'))
        self.assertEqual(wrong.sampler.check.call_count, 2)
        stuck_port = Fixture(wrong.rows, [False])
        stuck_port.sampler.check = Mock()
        stuck_port.run()
        with self.assertRaises(refusal) as caught:
            stuck_port.run(STATE['FIRST_SIGHT'])
        self.assertEqual((caught.exception.reason, caught.exception.predicate), ('containment', 'attest'))
        foreign = Fixture({9: (expected, ready)}, [True])
        with self.assertRaises(refusal) as caught:
            foreign.run()
        self.assertEqual((caught.exception.reason, caught.exception.predicate, foreign.record['socket_class']),
                         ('containment', 'fresh-socket', 'other'))
        exiting = Fixture({9: (expected, ready)}, [True])
        with self.assertRaises(refusal) as caught:
            exiting.run(processes=lambda: None)
        self.assertEqual((caught.exception.reason, caught.exception.predicate), ('containment', 'children'))
        self.assertEqual((exiting.calls, exiting.record['socket_class']), ([('check', None)] * 5, 'none'))
        changed = Fixture({5: (expected, ready)}, [True])
        changed.record['boot']['ready'] = True
        both, single = ({7: 1, 8: 2}, set()), ({7: 1}, set())
        self.assertEqual(changed.run(processes=Mock(side_effect=[both, single, both, both])), (True, 'expected'))
        self.assertEqual(changed.calls, [('check', None), ('attest', None)] * 2 + ['release'])
        churn = Fixture({5: (expected, ready)}, [True])
        churn.record['boot']['ready'] = True
        with self.assertRaises(refusal) as caught:
            churn.run(processes=Mock(side_effect=[single, both] * 5))
        self.assertEqual((caught.exception.reason, caught.exception.predicate), ('containment', 'children'))
        self.assertEqual(churn.calls, [('check', None), ('attest', None)] * 5)
        self.assertFalse(churn.record['boot']['attested'] or churn.record['boot']['released'])
        self.assertEqual(churn.record['socket_class'], 'none')
        released = Fixture({5: (expected, ready)}, [True])
        released.record['boot']['ready'] = True
        self.assertEqual((released.run(), released.record['boot']['released'], released.calls[-1]), ((True, 'expected'), True, 'release'))

    def test_stand_in(self):
        once, refusal = STATE['sample_once'], STATE['Refusal']
        module = once.__globals__
        expected, pre = STATE['endpoint'](21105), STATE['unbound'](21105)
        relay = {1: STATE['endpoint'](21100), 2: STATE['endpoint'](21101)}

        def run(rows, stand_in, held):
            unix = type('Unix', (), {'read_text': lambda _: 'Num RefCount Protocol Flags Type St Inode Path\n'})()
            with patch.dict(module, udp_rows=lambda: dict(rows), unix_peers=lambda: {}, Path=lambda *_: unix,
                            allowed_sockets=lambda rows: set(rows.values()) <= {expected, *relay.values()},
                            holdings=lambda expected, peer: ({7: set(held)}, set(), set())):
                once(subject=7, stand_in=stand_in)

        run({**relay, 5: pre}, (5, pre), {5})
        run({**relay, 5: expected}, (5, pre), {5})
        for rows, stand_in, held in [({**relay, 5: '0100007F:B000'}, (5, '0100007F:B000'), {5}),
                                     ({**relay, 5: pre}, (5, pre), set()), ({**relay, 5: pre}, None, {5}),
                                     ({**relay, 5: pre, 6: expected}, (5, pre), {5, 6}),
                                     ({**relay, 5: expected}, (5, '0100007F:B000'), {5}),
                                     ({**relay, 5: '0100007F:B000'}, (5, pre), {5})]:
            with self.subTest(rows=rows, stand_in=stand_in), self.assertRaises(refusal):
                run(rows, stand_in, held)

    def assert_presence(self, sample, predicate):
        with self.assertRaises(STATE['Refusal']) as caught:
            sample()
        self.assertEqual((caught.exception.reason, caught.exception.predicate), ('containment', predicate))
        self.assertNotIsInstance(caught.exception, STATE['MissingObservation'])

    def exit_samples(self, phases=('boot', 'ladder'), peer=None):
        sampler = STATE['BootSampler']
        for phase in phases:
            for exit_state in ('exiting', 'vanished'):
                processes = ({7: 1}, {7}) if exit_state == 'exiting' else ({}, set())
                def state(pid):
                    if exit_state == 'vanished':
                        raise ProcessLookupError
                    return 1, True
                release = Mock()
                child = SimpleNamespace(pid=7, poll=lambda: None)
                def check(**scope):
                    STATE['sample_lease'](subject=7, **scope)
                boot = sampler(CODEC['boot_evidence'](), set(), child, release, check, set())
                with patch.dict(sampler.__call__.__globals__,
                        boot_processes=lambda: processes, process_state=state, child_pids=lambda _: set(),
                        held_sockets=lambda pid='self': set(), udp_table=lambda: {}, unix_table=lambda: []):
                    yield self.subTest(phase=phase, exit_state=exit_state), boot if phase == 'boot' else lambda: STATE['sample_ladder'](7, peer=peer)
                    release.assert_not_called()

    def test_sampler_children(self):
        holdings = STATE['holdings']
        command = b'\0'.join(map(os.fsencode, [sys.executable, '-I', SCRIPTS / 'e2e-dispatch.py', '--check-netns']))
        with patch.dict(holdings.__globals__, child_pids=lambda _: {7}):
            self.assert_presence(STATE['boot_processes'], 'verifier')
        for case in ('extra', 'parent', 'command', 'grandchild'):
            peer = None if case == 'parent' else 8
            children = {'self': {7, 9} if case == 'extra' else {7}, peer or 7: {9}, 9: {10} if case == 'grandchild' else set()}
            for scenario, sample in self.exit_samples(('ladder',), peer=peer):
                with scenario, self.subTest(case=case), patch.dict(holdings.__globals__, child_pids=lambda pid: children.get(pid, set())), \
                        patch.object(Path, 'read_bytes', return_value=b'other' if case == 'command' else command):
                    self.assert_presence(sample, 'children' if case == 'extra' else 'verifier')

    def test_holder_exit(self):
        for scenario, sample in self.exit_samples():
            with scenario, patch.dict(STATE['holdings'].__globals__, held_sockets=Mock(side_effect=PermissionError)), \
                    patch.object(STATE['time'], 'sleep') as pause:
                self.assert_presence(sample, 'attest')
                self.assertEqual(pause.call_count, 50)

    def test_unix_diagnostics(self):
        pack = STATE['struct'].pack
        for case in ('sender', 'truncated', 'size', 'sequence', 'interrupted', 'kind', 'attribute', 'peer'):
            body = pack('=BBBBI', socket.AF_UNIX, socket.SOCK_STREAM, 1, 0, 8) + bytes(8)
            body += pack('=HHI', 12 if case in ('attribute', 'peer') else 8, 1 if case == 'attribute' else 2, 9)
            if case == 'peer':
                body += bytes(4)
            header = pack('=IHHII', 44 if case == 'size' else 16 + len(body), {'size': 3, 'kind': 21}.get(case, 20),
                          16 if case == 'interrupted' else 0, 2 if case == 'sequence' else 1, 0)
            flags, sender = (socket.MSG_TRUNC if case == 'truncated' else 0), (int(case == 'sender'), 0)
            for scenario, sample in self.exit_samples():
                with scenario, self.subTest(case=case), patch.object(socket, 'socket') as sock:
                    sock.return_value.__enter__.return_value.recvmsg.side_effect = [
                        (header + body, [], flags, sender), (pack('=IHHII', 16, 3, 0, 1, 0), [], 0, (0, 0))]
                    self.assert_presence(sample, 'netlink')

    def test_wrong_port_exit(self):
        endpoint = STATE['endpoint']
        row = (endpoint(21107), endpoint(STATE['G_U']))
        other = (row[0], endpoint(21108))
        for case in ('destination', 'shared', 'changed', 'snapshot', 'expired', 'hold', 'in-forwarded', 'out-forwarded'):
            for scenario, boot in self.exit_samples(('boot',)):
                counts = {k: int(case == k) for k in ('in-forwarded', 'out-forwarded')}
                gate = SimpleNamespace(hold=case != 'hold', counts=counts)
                _, boot.check = STATE['boot_callbacks']({'subject': 7}, gate, Mock())
                if case == 'snapshot':
                    boot.wrong_port = (6, row)
                if case == 'expired':
                    boot.sighted = STATE['time'].monotonic() - STATE['FIRST_SIGHT']
                table = Mock(side_effect=[{5: other if case == 'destination' else row}, {5: other if case == 'changed' else row}])
                predicate = {'shared': 'udp-owner', 'expired': 'attest', 'hold': 'fresh-forwarded',
                             'in-forwarded': 'fresh-forwarded', 'out-forwarded': 'fresh-forwarded'}.get(case, 'fresh-socket')
                with scenario, self.subTest(case=case), patch.dict(boot.__call__.__globals__, udp_table=table,
                        held_sockets=lambda pid='self': {5} if pid == 7 or case == 'shared' else set(),
                        unix_peers=lambda: {}, allowed_sockets=lambda rows: not rows, attest=lambda *_, observed: case != 'expired'):
                    self.assert_presence(boot, predicate)

    def test_release_ack(self):
        for ack in (b'R', b'', b'X'):
            control = Mock()
            control.recv.return_value = ack
            release, _ = STATE['boot_callbacks']({}, None, control)
            with self.subTest(ack=ack):
                if ack == b'R':
                    release()
                else:
                    with self.assertRaises(STATE['Refusal']) as caught:
                        release()
                    self.assertEqual((caught.exception.reason, caught.exception.predicate), ('state', 'none'))
                control.sendall.assert_called_once_with(b'R')
                control.recv.assert_called_once_with(1)

    def test_unix_refusals(self):
        sample = STATE['sample_once']
        for case in ('named', 'datagram', 'no-server', 'other-peer', 'unheld', 'wrong-name',
                     'queue-no-guest', 'queue-kind', 'queue-state'):
            name = '@/tmp/.X11-unix/X91'
            client = '0: 2 0 0 0001 03 8'
            if case == 'named':
                client += ' ' + name
            if case == 'datagram':
                client = client.replace('0001', '0002')
            if case == 'unheld':
                client = f'0: 2 0 0 0001 03 99 {name}'
            if case == 'wrong-name':
                client = '0: 2 0 0 0001 03 9 @other'
            if case.startswith('queue'):
                kind = '0002' if case == 'queue-kind' else '0001'
                state = '03' if case == 'queue-state' else '02'
                client = f'0: 2 0 0 {kind} {state} 0 {name}'
            held = set() if case == 'queue-no-guest' else {8}
            links = {8: 7 if case == 'other-peer' else 9}
            with self.subTest(case=case), patch.dict(sample.__globals__, udp_rows=lambda: {}, allowed_sockets=lambda _: True,
                    holdings=lambda *_: ({7: held, 10: {9}}, set(), {7}), unix_peers=lambda: links,
                    unix_table=lambda: [client], held_sockets=lambda _: {9}), patch.object(STATE['time'], 'sleep') as wait, \
                    self.assertRaises(STATE['Refusal']) as caught:
                sample(subject=7, xserver=None if case == 'no-server' else 10)
            self.assertEqual(caught.exception.predicate, 'unix-owner')
            self.assertNotIsInstance(caught.exception, STATE['MissingObservation'])
            wait.assert_not_called()

    def test_ladder_group_exit(self):
        sample = STATE['sample_ladder']
        for case in ('worker', 'leaving', 'gone'):
            def state(task):
                if case == 'gone':
                    raise ProcessLookupError
                return 1, task != 'worker' or case == 'leaving', 2
            with self.subTest(case=case), patch.dict(sample.__globals__, task_state=state, tasks=lambda _: ['worker'],
                                                    sample_lease=Mock()):
                if case == 'worker':
                    sample(7)
                else:
                    with self.assertRaises(STATE['Refusal']) as caught:
                        sample(7)
                    self.assertEqual(caught.exception.reason, 'subject')

    def test_boot_identity(self):
        sampler = STATE['BootSampler']
        both = ({7: 1, 8: 2}, set())
        leaving, missing = ({7: 1, 8: 2}, {8}), ({7: 1}, set())
        for case, first, last in [('before', None, both), ('after', both, None),
                                  ('leaving', leaving, leaving), ('missing', missing, missing),
                                  ('exit-churn', both, ({8: 3}, set())), ('exit-extra', ({7: 1, 8: 2, 9: 3}, set()), ({8: 2}, set())),
                                  ('exiting', both, ({7: 1, 8: 2}, {7})), ('gone', both, ({8: 2}, set())), ('poll', both, both)]:
            release, check = Mock(), Mock()
            child = SimpleNamespace(pid=7, poll=lambda: 0 if case == 'poll' else None)
            with self.subTest(case=case), patch.dict(sampler.__call__.__globals__, udp_table=lambda: {},
                    boot_processes=Mock(side_effect=[first, last] * 5)), patch.object(STATE['time'], 'sleep'), \
                    self.assertRaises(STATE['Refusal']) as caught:
                sampler(CODEC['boot_evidence'](), set(), child, release, check, {8})()
            exited = case in ('exiting', 'gone', 'poll')
            self.assertEqual((caught.exception.reason, caught.exception.predicate),
                             ('subject', 'none') if exited else ('containment', 'children'))
            self.assertEqual(check.call_count, 1 if exited else 5)
            release.assert_not_called()

    def test_wrong_port_snapshot(self):
        sampler = STATE['BootSampler']
        row = (STATE['endpoint'](21107), STATE['unbound'](0))
        for case in ('gone', 'changed', 'exiting', 'released', 'multiple'):
            rows = {} if case in ('gone', 'exiting') else {6: row}
            if case == 'multiple':
                rows[5] = row
            child = SimpleNamespace(pid=7, poll=lambda: None)
            record, release, check = CODEC['boot_evidence'](), Mock(), Mock()
            record['boot']['released'] = case == 'released'
            boot = sampler(record, set(), child, release, check, set())
            if case not in ('released', 'multiple'):
                boot.wrong_port = (5, row)
            with self.subTest(case=case), patch.dict(sampler.__call__.__globals__, udp_table=lambda: rows,
                    boot_processes=lambda: ({7: 1}, {7} if case == 'exiting' else set()),
                    held_sockets=lambda _: {5, 6}, attest=lambda *_, observed: True), self.assertRaises(STATE['Refusal']) as caught:
                boot()
            expected = {'gone': ('containment', 'attest'), 'exiting': ('wrong-source-port', 'none')}
            self.assertEqual((caught.exception.reason, caught.exception.predicate), expected.get(case, ('containment', 'fresh-socket')))
            self.assertEqual(check.call_count, int(case in ('gone', 'exiting')))
            release.assert_not_called()

    def test_missing_row_with_presence(self):
        initial = {5: (STATE['unbound'](STATE['L_U']), STATE['unbound'](0))}
        foreign = {6: (STATE['endpoint'](1), STATE['unbound'](0))}
        for phase, udp in (('ladder', False), ('boot', False), ('boot', True)):
            tables = [initial] if phase == 'boot' else []
            tables.append(foreign if udp else {})
            for scenario, sample in self.exit_samples((phase,)):
                with scenario, self.subTest(udp=udp), patch.dict(STATE['sample_once'].__globals__,
                        held_sockets=lambda pid: {5}, holdings=lambda *_: ({7: {6}}, set(), set()),
                        udp_table=Mock(side_effect=tables), unix_peers=lambda: {},
                        unix_table=lambda: [] if udp else ['0: 2 0 0 0002 03 6']), \
                        patch.object(Path, 'read_text', return_value='header\n'):
                    self.assert_presence(sample, 'sockets' if udp else 'unix-owner')

    def test_udp_snapshot_owners(self):
        sample = STATE['sample_once']
        for owner, first in product(('guest', 'server', 'verifier', 'local'), (True, False)):
            gate = owner == 'guest'
            rows = {5: STATE['endpoint'](STATE['G_U'] if gate else STATE['L_U'])}
            clean = ({7: set() if gate else {5}, 8: set(), 9: set()}, set(), {5} if gate else set())
            shared = ({7: {5}, 8: {5} if owner == 'server' else set(), 9: set()},
                      {5} if owner == 'verifier' else set(), {5} if gate or owner == 'local' else set())
            snapshots = [shared, clean] if first else [clean, shared]
            with self.subTest(owner=owner, first=first), patch.dict(sample.__globals__,
                    holdings=Mock(side_effect=snapshots), udp_rows=lambda: rows, unix_table=lambda: [], unix_peers=lambda: {}), \
                    patch.object(Path, 'read_text', return_value='header\n'):
                self.assert_presence(lambda: sample(subject=7, xserver=8, peer=9), 'udp-owner')

    def test_udp_refusals(self):
        sample, endpoint = STATE['sample_once'], STATE['endpoint']
        expected, pre = endpoint(STATE['L_U']), STATE['unbound'](STATE['L_U'])
        wrong = (5, (endpoint(21107), STATE['unbound'](0)))
        for case, rows, guest, local, peer, scope, predicate in [
                ('pre-gone', {}, {5}, set(), set(), dict(stand_in=(5, pre)), 'stand-in'),
                ('pre-owner', {5: pre}, set(), set(), set(), dict(stand_in=(5, pre)), 'stand-in'),
                ('pre-clash', {5: pre, 6: expected}, {5, 6}, set(), set(), dict(stand_in=(5, pre)), 'stand-in'),
                ('pre-changed', {5: endpoint(1)}, {5}, set(), set(), dict(stand_in=(5, pre)), 'stand-in'),
                ('duplicate', {5: expected, 6: expected}, {5, 6}, set(), set(), {}, 'sockets'),
                ('missing-owner', {5: expected}, set(), set(), set(), {}, 'udp-owner'),
                ('shared', {5: expected}, {5}, {5}, set(), {}, 'udp-owner'),
                ('shared-local', {5: endpoint(STATE['C_U'])}, {5}, {5}, set(), {}, 'udp-owner'),
                ('shared-peer', {5: endpoint(STATE['C_T'])}, {5}, set(), {5}, {}, 'udp-owner'),
                ('relay-local', {5: endpoint(STATE['R_U'])}, set(), {5}, set(), {}, 'udp-owner'),
                ('relay-peer', {5: endpoint(STATE['R_T'])}, set(), set(), {5}, {}, 'udp-owner'),
                ('no-local', {5: endpoint(STATE['G_U'])}, set(), set(), set(), {}, 'udp-owner'),
                ('no-peer', {5: endpoint(STATE['C_T'])}, set(), set(), set(), {}, 'udp-owner'),
                ('wrong-plus-expected', {5: wrong[1][0], 6: expected}, {5, 6}, set(), set(), dict(wrong_port=wrong), 'fresh-socket'),
                ('unexpected', {5: endpoint(1)}, set(), set(), set(), {}, 'sockets')]:
            with self.subTest(case=case), patch.dict(sample.__globals__, unix_table=lambda: [], unix_peers=lambda: {},
                    udp_table=lambda: {i: (a, STATE['unbound'](0)) for i, a in rows.items()},
                    holdings=lambda *_: ({7: guest, 8: set(), 9: peer}, set(), local)), \
                    patch.object(Path, 'read_text', return_value='header\n'), self.assertRaises(STATE['Refusal']) as caught:
                sample(subject=7, xserver=8, peer=9, **scope)
            self.assertEqual((caught.exception.reason, caught.exception.predicate), ('containment', predicate))
            self.assertEqual(isinstance(caught.exception, STATE['MissingObservation']),
                             case in ('pre-gone', 'pre-owner', 'missing-owner'))
        for family in ('tcp', 'tcp6', 'udp6'):
            def read(path):
                return 'header\nrow\n' if path.name == family else 'header\n'
            with self.subTest(family=family), patch.object(Path, 'read_text', read):
                self.assertFalse(STATE['allowed_sockets']({}))

    def test_attest_limits(self):
        attest = STATE['attest']
        flags = dict.fromkeys(('CapInh', 'CapPrm', 'CapEff', 'CapBnd', 'CapAmb'), 0)
        flags.update(NoNewPrivs=1, Seccomp=2)
        row = (STATE['endpoint'](STATE['L_U']), STATE['unbound'](0))
        for case in (*flags, 'root', 'duplicate', 'unknown', '/dev/../other', '/other', 'wrong-port', 'unlisted'):
            fields = flags.copy()
            if case in fields:
                fields[case] ^= 1
            status = ''.join(f'{key}: {value}\n' for key, value in fields.items())
            fds = [('3', 'socket:[5]')]
            if case in ('unknown', '/dev/../other', '/other'):
                fds.append(('4', case))
            if case == 'duplicate':
                fds.append(('4', 'socket:[5]'))
            with self.subTest(case=case), patch.dict(attest.__globals__, tasks=lambda _: [Path('task')],
                    udp_table=lambda: {} if case == 'unlisted' else {5: row}, unix_table=lambda: [], descriptors=lambda _: fds), \
                    patch.object(Path, 'read_text', return_value=status), \
                    patch.object(os, 'readlink', return_value='/other' if case == 'root' else '/'):
                if case not in ('unknown', '/dev/../other', '/other'):
                    with self.assertRaises(STATE['Refusal']) as caught:
                        attest(7, (6, row) if case == 'wrong-port' else None)
                    self.assertEqual(caught.exception.predicate, 'attest')
                    self.assertNotIsInstance(caught.exception, STATE['MissingObservation'])
                else:
                    self.assertFalse(attest(7))

    def test_keep_symlink_escape(self):
        with tempfile.TemporaryDirectory() as d:
            keep = Path(d, 'keep')
            keep.mkdir()
            target = keep / 'public'
            target.write_text('public')
            link = keep / 'link'
            link.symlink_to(target)
            DRIVER['keep_scan']([keep], CONFIG)
            outside = Path(d, 'outside')
            target.rename(outside)
            link.unlink()
            link.symlink_to(outside)
            with self.assertRaises(ValueError):
                DRIVER['keep_scan']([keep], CONFIG)

    def test_lease_leftover(self):
        failed = dict(TEARDOWN, lease=False)
        with tempfile.TemporaryDirectory() as d, socket.socket(socket.AF_UNIX) as verifier:
            lease = Path(d, 'lease')
            path = lease / 'netns-123.sock'
            def check(expected, helper=123):
                leftover = DRIVER['lease_leftover'](lease, helper)
                self.assertEqual(leftover, expected)
                data = DRIVER['outer'](b'', 'containment', 'probe', RELAY, failed, 'pump-privilege', leftover=leftover)
                record = json.loads(data)
                self.assertEqual(record['teardown'], failed)
                self.assertEqual(record['lease_leftover'], expected)
                return record
            check('none')
            lease.mkdir()
            record = check('none')
            with self.assertRaises(ValueError):
                CODEC['export'](CODEC['encode'](dict(record, lease_leftover=None)))
            path.touch()
            check('other')
            path.unlink()
            verifier.bind(str(path))
            check('helper-verifier-socket')
            if os.geteuid() != 0:
                mode = lease.stat().st_mode
                lease.chmod(0o600)
                try:
                    check('other')
                finally:
                    lease.chmod(mode)
            check('other', 124)
            extra = lease / 'extra'
            extra.touch()
            check('other')
            extra.unlink()
            target = path.rename(Path(d, 'socket'))
            path.symlink_to(target)
            check('other')
        for cleanup, leftover in [(TEARDOWN, 'none'), (failed, None), (failed, 'netns-123.sock'), (failed, True)]:
            with self.subTest(leftover=leftover), self.assertRaises(ValueError):
                DRIVER['outer'](b'', 'admission', 'probe', None, cleanup, leftover=leftover)

    def test_relay_down(self):
        drive = DRIVER['drive']
        plan = {'programs': {'helper': ['unused'], 'ip': ['unused']}, 'generations': {'g': {'deadline': 60}}}
        classes = ('relay-setup', 'host-socket', 'host-drain', 'inner-socket', 'inner-drain', 'pump-start')
        for reason in (*classes, 'unlisted'):
            with self.subTest(reason=reason):
                lease = Mock(records=f'down reason={reason} value=12345\n'.encode(), output=b'')
                lease.process.poll.return_value = None
                lease.open.return_value = False
                lease.process.wait.side_effect = [subprocess.TimeoutExpired('helper', 1), -9]
                lease.kill.side_effect = lambda: setattr(lease.process.poll, 'return_value', -9)
                with patch.dict(drive.__globals__, Lease=lambda *_: lease, teardown=lambda *_: TEARDOWN):
                    data = drive(plan, {}, 'probe', 'g', Mock(), None)
                self.assertEqual(lease.process.wait.call_args_list[0].kwargs, {'timeout': 1})
                expected = reason if reason in classes else 'other'
                self.assertEqual(json.loads(data), dict(status='failed', reason='state', exception='none', predicate='none',
                                                       role='probe', relay=None, relay_down=expected, teardown=TEARDOWN))
        for value in ('unlisted', 'host-socket value=12345', 12345, False):
            with self.assertRaises(ValueError):
                CODEC['export'](CODEC['encode'](dict(json.loads(data), relay_down=value)))

    def test_driver(self):
        parse = DRIVER['parse_status']
        ready = 'ready class=live\n' + ''.join(f'count flow={k} forwarded=1 drained=0 empty=0 error=0\n' for k in RELAY)
        self.assertEqual(parse(ready), (True, RELAY, None))
        self.assertEqual(parse(ready + 'down reason=pump-exit flow=u-in value=1\n'), (True, RELAY, 'other'))
        self.assertEqual(parse('down reason=host-socket value=13\n'), (False, None, 'host-socket'))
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
                self.assertEqual(record['predicate'], 'lease-children' if expected == 'containment' else 'none')
            zero = {k: dict.fromkeys(('forwarded', 'drained', 'empty', 'error'), 0) for k in RELAY}
            quiet = 'ready class=synthetic\n' + ''.join(f'count flow={k} forwarded=0 drained=0 empty=0 error=0\n' for k in RELAY)
            fakes = {}
            for name, line in [('done', f'print({probe!r},flush=True)\n'), ('running', '')]:
                fakes[name] = root / f'helper-{name}'
                fakes[name].write_text(f'#!{python} -I\nimport os,sys,time\nfd=int(sys.argv[sys.argv.index("--status-fd")+1])\n'
                                       f'os.write(fd,{quiet.encode()!r})\n{line}time.sleep(30)\n')
                fakes[name].chmod(0o700)
            inner, relay, *pumps = os.getpid(), *range(10 ** 7 + 2, 10 ** 7 + 7)
            full = {'helper': [inner, relay], relay: pumps}
            cases = [('exits', 'done', full, 'probe'),
                     ('relay gone after the record', 'done', {'helper': [inner]}, 'probe'),
                     ('pump gone after the record', 'done', {'helper': [inner, relay], relay: pumps[1:]}, 'probe'),
                     ('relay gone before the record', 'running', {'helper': [inner]}, 'containment'),
                     ('full tree after the record', 'done', full, 'containment'),
                     ('extra child after the record', 'done', {'helper': [inner, relay, 10 ** 7 + 9], relay: pumps}, 'containment')]
            for label, fake, tree, expected in cases:
                plan['programs']['helper'] = [str(fakes[fake]), sha(fakes[fake])]
                calls = []

                def confinement(helper, *_):
                    calls.append(helper)
                    if len(calls) == 1:
                        return inner, relay, pumps
                    if label == 'exits':
                        os.kill(helper, 9)
                        os.waitid(os.P_PID, helper, os.WEXITED | os.WNOWAIT)
                    elif expected == 'probe' and len(calls) == 2:
                        threading.Timer(.3, os.kill, (helper, 9)).start()
                    raise DRIVER['Refused']('pump-descriptors')

                def children(pid):
                    return tree.get('helper' if pid == calls[0] else pid, [])
                ticks = iter(range(0, 10 ** 6, 3))
                with self.subTest(label), \
                        patch.dict(DRIVER['drive'].__globals__, confinement=confinement, attestation=lambda *_: None,
                                   no_inet=lambda *_: None, teardown=lambda *_: TEARDOWN, children=children), \
                        patch.dict(os.environ, TTEST_DISPATCH_PID='1'):
                    record = json.loads(DRIVER['drive'](plan, CONFIG, 'probe', 'g1', lease, lock.stat(), lambda: next(ticks)))
                    self.assertGreaterEqual(len(calls), 2)
                    self.assertEqual((record['status'], record.get('reason'), record['relay'], record.get('predicate')),
                                     ('probe', None, zero, None) if expected == 'probe' else
                                     ('failed', 'containment', zero, 'pump-descriptors'))


if __name__ == '__main__':
    unittest.main()
