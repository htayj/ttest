from collections import Counter
import ctypes
import errno
import fcntl
import hashlib
import json
import os
from pathlib import Path
import pwd
import runpy
import shutil
import socket
import struct
import subprocess
import sys
import threading
import time


HERE = Path(__file__).resolve()
ROOT = HERE.parents[1]
SYNTHETIC = dict(local_ip='127.0.0.7', bridge_ip='127.0.0.8', local_if='lo', bridge_port=46123, usim_port=46124,
                 ttest_port=46125)
FLOWS = ('u-out', 'u-in', 't-out', 't-in')
TEARDOWN = dict.fromkeys(('processes', 'namespace', 'ports', 'vault', 'disk', 'lease'), True)
FAULT_LISP = b"""
(defvar *fault-held* nil)
(defun fault-window (&key respond)
  (let ((x (x-open)) (screen (make-screen)))
    (x-map x 512 200)
    (draw x screen)
    (loop
      (loop while (listen (x-stream x)) do (x-message x))
      (loop for event = (pop (x-events x)) while event
            when (and respond (= 2 (logand #x7f (aref event 0))))
              do (boot-key screen (keysym x event)) (draw x screen))
      (sleep 1/50))))
(defun fault-udp (port mode)
  (let ((socket (make-instance 'sb-bsd-sockets:inet-socket :type :datagram :protocol :udp))
        (datagram (make-array 4 :element-type 'octet :initial-element 0)))
    (ecase mode
      (:connect (sb-bsd-sockets:socket-connect socket #(127 0 0 1) port))
      (:send (sb-bsd-sockets:socket-send socket datagram nil :address (list #(127 0 0 1) port)))
      (:connect-send (sb-bsd-sockets:socket-connect socket #(127 0 0 1) port)
                     (sb-bsd-sockets:socket-send socket datagram nil)))
    (push socket *fault-held*)))
(defun fault-pair ()
  (sb-alien:with-alien ((fds (array sb-alien:int 2)))
    (unless (zerop (sb-alien:alien-funcall
                    (sb-alien:extern-alien "socketpair" (function sb-alien:int sb-alien:int sb-alien:int sb-alien:int
                                                                  (* (array sb-alien:int 2))))
                    1 1 0 (sb-alien:addr fds)))
      (error "socketpair failed"))
    (push (list (sb-alien:deref fds 0) (sb-alien:deref fds 1)) *fault-held*)))
(defmacro fault-main (&body body)
  `(handler-case (progn ,@body)
     (error (e) (format t "usim surrogate failed: ~A~%" e) (finish-output) (uiop:quit 1))))
"""
FAULTS = {
    'fault-permission': (b'(format t "usim: Operation not permitted~%") (finish-output) (uiop:quit 1)\n',
                         'permission-before-window', dict(window=False, ready=False, released=False, attested=False),
                         'none', lambda gate: gate == {}),
    'fault-display': (b'(format t "usim: SDL_CreateWindowAndRenderer failed: no available video device~%") (finish-output)'
                      b' (uiop:quit 1)\n', 'display-before-window', dict(window=False, ready=False, released=False, attested=False),
                      'none', lambda gate: gate == {}),
    'fault-mixed': (b'(format t "usim: SDL_CreateWindowAndRenderer failed: no available video device~%usim: Operation not permitted~%")'
                    b' (finish-output) (uiop:quit 1)\n', 'permission-before-window',
                    dict(window=False, ready=False, released=False, attested=False), 'none', lambda gate: gate == {}),
    'fault-wrong-port': (b'(fault-main (fault-udp 21104 :connect) (fault-window))\n', 'wrong-source-port',
                         dict(ready=False, released=False, attested=False), 'wrong-source', lambda gate: gate == {}),
    'fault-wrong-send': (b'(fault-main (fault-udp 21104 :send) (fault-window))\n', 'wrong-source-port',
                         dict(ready=False, released=False, attested=False), 'wrong-source',
                         lambda gate: gate in ({}, {'wrong-inner-peer': 1})),
    'fault-wrong-port-cell': (b'(fault-main (fault-udp 21104 :connect) (fault-window))\n', 'permission-before-window',
                              dict(window=False, ready=False, released=False, attested=False), 'none', lambda gate: gate == {}),
    'fault-other-destination': (b'(fault-main (fault-udp 21107 :connect-send) (fault-window))\n', 'containment',
                                dict(ready=False, released=False, attested=False), 'other', lambda gate: gate == {}),
    'fault-early-release': (HERE.with_name('cadr-usim-main.lisp').read_bytes(), 'subject',
                            dict(ready=False, released=True, attested=True), 'expected',
                            lambda gate: gate.get('in-op-ans', 0) > 0),
    'fault-readiness': (b'(fault-main (run (first (uiop:command-line-arguments)) :window-ready (lambda (x) (draw x (make-screen))'
                        b' (loop (loop while (listen (x-stream x)) do (x-message x)) (setf (x-events x) nil) (sleep 1/50)))))\n',
                        'not witnessed (readiness)', dict(window=True, ready=False, released=False, attested=True), 'expected',
                        lambda gate: gate.get('out-held', 0) == sum(v for k, v in gate.items() if k.startswith('out-held-'))
                        and all(k == 'out-held' or k.startswith('out-held-') for k in gate)),
    'fault-no-bind': (b'(fault-main (fault-window :respond t))\n', 'no-bind-at-ready',
                      dict(window=True, ready=True, released=False, attested=False), 'none', lambda gate: gate == {}),
    'fault-typing': (b'(let ((original #\'command)) (setf (fdefinition \'command) (lambda (line hosts) (unless *fault-held* '
                     b'(fault-pair)) (funcall original line hosts))))\n(fault-main (run (first (uiop:command-line-arguments))))\n',
                     'containment', dict(window=True, ready=True, released=True, attested=True), 'expected',
                     lambda gate: True),
    'fault-store-file': (b'(fault-main (push (open *sdl-library* :element-type \'octet) *fault-held*)'
                         b' (run (first (uiop:command-line-arguments)) :opengl t :ask-time t))\n',
                         'containment', dict(window=True, released=False, attested=False), 'expected',
                         lambda gate: all(k.startswith('out-held') for k in gate)),
}
UNCELLED = {'fault-other-destination'}
GRIDS = {'ladder': 'delayed', 'single-read': 'delayed', 'old-greeting': 'delayed',
         'never-draw': 'never', 'previous-grid': 'previous'}


def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def private_file(path, text):
    fd = os.open(path, os.O_WRONLY | os.O_CREAT | os.O_EXCL | os.O_NOFOLLOW, 0o600)
    with os.fdopen(fd, 'w') as out:
        out.write(text)


def synthetic_inputs(folder, contents=None):
    names = runpy.run_path(str(ROOT / 'scripts/cadr-inputs.py'))['NAMES']
    folder.mkdir(mode=0o700)
    rows = ['Staged path (relative to this manifest) | bytes | SHA-256 | museum source path (relative to inspection checkout)']
    for name in sorted(names):
        data = (contents or {}).get(name) or b'#!/bin/false\nsynthetic ' + name.encode() + b'\n'
        (folder / name).write_bytes(data)
        (folder / name).chmod(0o500 if name == 'usim' else 0o400)
        rows.append(f'{name} | {len(data)} | {hashlib.sha256(data).hexdigest()} | synthetic')
    (folder / 'MANIFEST.txt').write_text('\n'.join(rows) + '\n')
    (folder / 'MANIFEST.txt').chmod(0o400)
    return sha(folder / 'MANIFEST.txt')


def program(path):
    location = str(Path(path).resolve())
    return [location, sha(location)]


def usim_surrogate(scratch, peer, main=None):
    keys = runpy.run_path(str(ROOT / 'scripts/cadr-writers.py'))['KEYS']
    joined = '\\0'.join(keys)
    (scratch / 'usim-keys.h').write_text(f'#define USIM_KEYS "{joined}"\n#define USIM_CORE "{Path(peer).resolve()}"\n')
    subprocess.run([shutil.which('cc'), '-std=c11', '-O2', '-Wall', '-Wextra', '-Werror', '-I', scratch,
                    HERE.with_name('cadr-usim-surrogate.c'), '-o', scratch / 'usim-elf'], check=True)
    drawing = runpy.run_path(str(HERE.with_name('cadr-x-surrogate.py')))
    fixture = drawing['Dialogue']()
    pictures = []
    for phase in ('date', 'confirm', 'confirmed', 'listener', 'glyph'):
        fixture.phase = phase
        rects = ' '.join('(' + ' '.join(map(str, rect)) + ')' for rect in fixture.rectangles())
        pictures.append(f'(:{phase} {rects})')
    prelude = ("(setf *boot-pictures* '(" + ' '.join(pictures) + "))\n").encode()
    bands = []
    for label in ('Lisp Listener 1', 'NVT'):
        for second in range(10):
            rects = drawing['bottom_band'](label, second)
            bands.append('(' + ' '.join('(' + ' '.join(map(str, r)) + ')' for r in rects) + ')')
    prelude += ("(setf *band-pictures* '(" + ' '.join(bands) + "))\n").encode()
    return {'usim': (scratch / 'usim-elf').read_bytes(),
            'disk-sys-303-0.img': HERE.with_name('cadr-usim-surrogate.lisp').read_bytes() + prelude +
                    (main if main is not None else HERE.with_name('cadr-usim-main.lisp').read_bytes())}


INHERITED = ('inherited', 'inherited-plant')
POST_DOWN = ('post-ready-down', 'post-ready-kill')
DOWN = ('pre-ready-down', 'down-kill', 'down-foreign', *POST_DOWN)


def layout(scratch, peer, cell, mode, make_inputs):
    if scratch.exists() or ROOT in scratch.parents:
        sys.exit(64)
    scratch.mkdir(mode=0o700, parents=True)
    home, candidate, inputs = scratch / 'home', scratch / 'candidate', scratch / 'inputs'
    state = home / '.local/state'
    private, lease = state / 'ttest-mc', state / 'ttest-mc-lease'
    home.mkdir(mode=0o700)
    state.mkdir(parents=True)
    for path in (private, private / 'arm', private / 'spent', lease):
        path.mkdir(mode=0o700)
    candidate.mkdir(mode=0o700)
    shutil.copytree(ROOT / 'scripts', candidate / 'scripts', ignore=shutil.ignore_patterns('__pycache__'))
    plants = {'fault-early-release': ('e2e-cadr.py', "if fresh and boot['ready'] and not boot['released']:",
                                      "if fresh and not boot['released']:"),
              'inherited-plant': ('e2e-cadr-driver.py', '    drop_driver_capabilities()\n', ''),
              'down-kill': ('e2e-cadr-driver.py', 'lease.process.wait(timeout=1)', 'lease.kill()'),
              'down-foreign': ('e2e-cadr-driver.py', '    record = drive(plan,',
                               "    (lease_dir / 'foreign').touch(exist_ok=False)\n    record = drive(plan,"),
              'single-read': ('e2e-cadr.py', 'last = frame', 'return frame'),
              'old-greeting': ('cadr-ladder.lisp', '(:greeting "")', '(:greeting "TTEST")')}
    plants['post-ready-kill'] = plants['down-kill']
    changes = [plants[mode]] if mode in plants else []
    if mode in POST_DOWN:
        attested = 'attested = (inner, relay, pumps)'
        changes.append(('e2e-cadr-driver.py', attested, attested + '\n                    os.kill(pumps[0], 9)'))
    for filename, original, plant in changes:
        target = candidate / 'scripts' / filename
        text = target.read_text()
        assert text.count(original) == 1
        target.write_text(text.replace(original, plant))
    manifest = make_inputs(scratch, inputs, peer)
    offline = runpy.run_path(str(HERE.with_name('cadr-offline.py')))['CONFIG']
    config = dict(SYNTHETIC, **{k: offline[k] for k in ('subnet', 'bridge_address', 'usim_address', 'ttest_address',
                                                         'reserved_addresses', 'names')})
    private_file(private / 'chaos-route.json', json.dumps(config))
    reader = runpy.run_path(str(ROOT / 'scripts/e2e-ladder-reader.py'))
    names = sorted(p.name for p in (candidate / 'scripts').iterdir() if p.is_file() and
                   (p.name.startswith(('cadr', 'e2e-cadr')) or p.name in ('e2e-ladder-reader.py', 'e2e-dispatch.py',
                                                                          'e2e-device-view.py', 'private_tokens.py')))
    labels = ('canary', 'plant', 'digest') if mode == 'legs' else ('ladder',)
    prefixes = [mode] if mode.startswith('mc6-') else ['mc5-' + mode] if mode in FAULTS else \
        ['mc5-' + label for label in labels]
    generations = {f'{prefix}-{os.urandom(4).hex()}': {'role': 'canary', 'deadline': 120 if mode == 'legs' else 300}
                   for prefix in prefixes}
    timing = {'boot': 300, 'quiet': 10, 'form': 60, 'ladder': 600} if mode == 'legs' else \
        {'boot': 120, 'quiet': 3, 'form': 6, 'ladder': 90}
    plan = {'schema': 'ttest-cadr-booking 1', 'files': {f'scripts/{n}': sha(candidate / 'scripts' / n) for n in names},
            'programs': {'helper': program(shutil.which('ttest-e2e-netns')), 'ip': program('/run/current-system/sw/bin/ip'),
                         'glx': program(runpy.run_path(str(ROOT / 'scripts/cadr-display.py'))['GLX']),
                         'core': program(peer), 'xvfb': program(shutil.which('Xvfb')),
                         'xinput': program(shutil.which('ttest-e2e-xinput')), 'xdotool': [reader['XDO'], sha(Path(reader['XDO']).resolve())],
                         'import': [reader['CAPTURE'], sha(Path(reader['CAPTURE']).resolve())], 'cell': program(cell),
                         'readelf': program(shutil.which('readelf'))},
            'inputs': {'directory': str(inputs), 'manifest': manifest}, 'lease': str(lease),
            'keeps': [str(lease), str(candidate), str(inputs)], 'gate': {'mode': 'observe', 'broadcast': False, 'rate': 256},
            'timing': timing, 'generations': generations}
    booking = candidate / 'booking.json'
    booking.write_text(json.dumps(plan, indent=1))
    subprocess.run([sys.executable, '-IB', candidate / 'scripts/cadr-policy.py', 'pin', '--class', 'synthetic',
                    '--private-dir', private, '--lease-dir', lease, '--launcher', candidate / 'scripts/e2e-cadr.py',
                    '--booking', booking, '--keep', candidate, '--keep', inputs], check=True)
    entry = pwd.getpwuid(os.getuid())
    (scratch / 'passwd').write_text(f'{entry.pw_name}:x:{entry.pw_uid}:{entry.pw_gid}::{home}:{entry.pw_shell}\n')
    return candidate, booking, private, config, generations


def prepare(scratch, peer, cell, mode='legs'):
    def make_inputs(work, inputs, core):
        if mode in FAULTS:
            return synthetic_inputs(inputs, usim_surrogate(work, core, FAULT_LISP + FAULTS[mode][0]))
        if mode in GRIDS:
            main = f'(setf *grid-mode* :{GRIDS[mode]})\n'.encode() + HERE.with_name('cadr-usim-main.lisp').read_bytes()
            return synthetic_inputs(inputs, usim_surrogate(work, core, main))
        return synthetic_inputs(inputs)
    candidate, booking, private, config, generations = layout(scratch, peer, cell, mode, make_inputs)
    for name in generations:
        private_file(private / 'arm' / name, f'ttest-cadr-arm 1\ngeneration {name}\nrole canary\nbooking {sha(booking)}\n'
                                             f'expires {int(time.time()) + 900}\n')
    host = runpy.run_path(str(ROOT / 'scripts/cadr-host-acceptance.py'))
    host['enter_wrapper'](scratch)
    if mode in INHERITED:
        generation, = generations
        report = inherited_leg(mode, candidate, booking, private, generation, host['DISPATCH'])
    elif mode in DOWN:
        generation, = generations
        report = down_leg(mode, candidate, booking, private, generation, host['DISPATCH'])
    elif mode == 'legs':
        report = legs(scratch, candidate, booking, private, list(generations), host['DISPATCH'])
    elif mode in FAULTS:
        report = fault_leg(mode, candidate, booking, private, config, list(generations)[0], host['DISPATCH'])
    else:
        report = ladder_leg(mode, candidate, booking, private, config, list(generations)[0], host['DISPATCH'])
    print(json.dumps(report))


def drive(dispatch, candidate, booking, digest, generation, watch=None):
    job = subprocess.Popen([sys.executable, '-I', dispatch, '--runners', '1', '--', sys.executable, '-IB',
                            candidate / 'scripts/e2e-cadr-driver.py', booking, digest, generation, 'canary'],
                           stdout=subprocess.PIPE, stderr=subprocess.PIPE)
    if watch:
        watch(job)
    out, err = job.communicate(timeout=600)
    lines = [line for line in out.decode().splitlines() if line.startswith('{')]
    drive.errors = err.decode()[-4000:]
    return job.returncode, lines


class Bridge(threading.Thread):
    def __init__(self, config):
        super().__init__(daemon=True)
        usim, ttest = ((config['local_ip'], config[k]) for k in ('usim_port', 'ttest_port'))
        self.flows = {usim: ttest, ttest: usim}
        self.usim, self.address = usim, int(config['bridge_address'], 0)
        self.sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
        self.sock.bind((config['bridge_ip'], config['bridge_port']))
        self.sock.settimeout(.1)
        self.stop, self.counts, self.rfcs = threading.Event(), Counter(), {}

    def run(self):
        while not self.stop.is_set():
            try:
                data, peer = self.sock.recvfrom(65535)
            except TimeoutError:
                continue
            if peer not in self.flows or len(data) < 26:
                self.counts['foreign'] += 1
                continue
            op, dest = data[4], int.from_bytes(data[8:10], 'big')
            outbound = peer == self.usim
            contact = None
            if op == 1 and outbound:
                contact = bytes(data[20 + (i ^ 1)] for i in range(int.from_bytes(data[6:8], 'big') & 0xfff))
                self.rfcs.setdefault(contact.split(b' ')[0], time.monotonic())
            if dest == self.address:
                self.counts['bridge'] += 1
                if contact == b'TIME':
                    answer = runpy.run_path(str(HERE.with_name('cadr-ladder-lease.py')))['answer']
                    self.sock.sendto(answer(data, bytes(4), self.address), peer)
                    self.counts['time-answers'] += 1
                continue
            self.counts['out' if outbound else 'in'] += 1
            self.sock.sendto(data, self.flows[peer])


VANISHED = frozenset({errno.ENOENT, errno.ESRCH, errno.EINVAL, errno.EACCES, errno.EPERM})


def tree(pid):
    found, pending = [], [pid]
    while pending:
        current = pending.pop()
        found.append(current)
        try:
            pending += [int(c) for task in Path(f'/proc/{current}/task').iterdir()
                        for c in (task / 'children').read_text().split()]
        except (FileNotFoundError, ProcessLookupError, PermissionError):
            continue
        except OSError as error:
            if error.errno in VANISHED:
                continue
            raise
    return found


def cmdline(pid):
    try:
        return Path(f'/proc/{pid}/cmdline').read_bytes().split(b'\0')
    except (FileNotFoundError, ProcessLookupError):
        return []


def pipes(pid, module):
    return {t for t, _ in module['descriptors'](pid).values() if t.startswith('pipe:[')}


class Monitor(threading.Thread):
    def __init__(self, job, candidate, config, ip):
        super().__init__(daemon=True)
        self.job, self.config, self.ip = job, config, ip
        self.driver = candidate / 'scripts/e2e-cadr-driver.py'
        self.module = runpy.run_path(str(self.driver))
        self.samples, self.failures, self.skipped = [], [], Counter()

    def sample(self):
        module, pids = self.module, tree(self.job.pid)
        drivers = [p for p in pids if cmdline(p)[1:3] == [b'-IB', os.fsencode(self.driver)]]
        usims = [p for p in pids if any(a.endswith(b'/disk-sys-303-0.img') for a in cmdline(p))]
        if len(drivers) != 1 or len(usims) != 1:
            self.skipped[f'drivers {len(drivers)} usims {len(usims)}'] += 1
            return
        helpers = [p for p in module['children'](drivers[0]) if module['comm'](p) == 'ttest-e2e-netns']
        if len(helpers) != 1 or not module['socket_inodes'](usims[0]):
            self.skipped[f'helpers {len(helpers)}'] += 1
            return
        inner, relay, pumps, _ = module['lease_tree'](helpers[0])
        status, = pipes(drivers[0], module) & pipes(relay, module)
        environ = dict(e.split(b'=', 1) for e in Path(f'/proc/{drivers[0]}/environ').read_bytes().split(b'\0') if e)
        lease = Path(os.fsdecode(environ[b'NAMESPACE'])).stat()
        lock = Path(f'/proc/{drivers[0]}/root/tmp/ttest-e2e-displays-{os.getuid()}/acquisition.lock').stat()
        module['confinement'](helpers[0], int(status[6:-1]), lease, lock)
        module['attestation'](pumps, self.config, self.ip)
        module['no_inet']([self.job.pid, drivers[0], helpers[0], relay])
        if Path(f'/proc/{usims[0]}').exists():
            self.samples.append(time.monotonic())

    def run(self):
        while self.job.poll() is None:
            try:
                self.sample()
            except (FileNotFoundError, ProcessLookupError) as exc:
                self.skipped[type(exc).__name__] += 1
            except (OSError, ValueError, KeyError) as exc:
                self.failures.append(repr(exc))
            time.sleep(1)


def armed(private, name):
    return (private / 'arm' / name).exists(), (private / 'spent' / name).exists()


def remove_address(candidate, private):
    siocsifaddr = 0x8916
    with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as control:
        fcntl.ioctl(control, siocsifaddr, struct.pack('16sH22x', b'lo', socket.AF_INET))
        try:
            control.bind((SYNTHETIC['local_ip'], 0))
        except OSError as error:
            assert error.errno == errno.EADDRNOTAVAIL
        else:
            raise AssertionError('synthetic local address still available')
    check = subprocess.run([sys.executable, '-IB', candidate / 'scripts/cadr-policy.py', 'host-check',
                            '--class', 'synthetic', '--private-dir', private], capture_output=True)
    assert (check.returncode, json.loads(check.stdout), check.stderr) == (1, dict(carrier=True, address=False), b'')


def inherited_leg(mode, candidate, booking, private, generation, dispatch):
    assert socket.if_nameindex() == [(1, 'lo')]
    fields = runpy.run_path(str(ROOT / 'scripts/e2e-cadr-driver.py'))['fields']
    assert int(fields(os.getpid())['CapInh'], 16) == 0
    linux_capability_version_3 = 0x20080522
    header = (ctypes.c_uint32 * 2)(linux_capability_version_3, 0)
    data = (ctypes.c_uint32 * 3 * 2)()
    data[1][2] = 1 << (35 - 32)
    if ctypes.CDLL(None).capset(header, data):
        raise RuntimeError('cannot seed inheritable capability')
    info = fields(os.getpid())
    assert [int(info[k], 16) for k in ('CapInh', 'CapPrm', 'CapEff', 'CapAmb')] == [1 << 35, 0, 0, 0]
    code, lines = drive(dispatch, candidate, booking, sha(booking), generation)
    assert len(lines) == 1, (code, lines, drive.errors)
    record = json.loads(lines[0])
    assert record['status'] == 'failed' and record['role'] == 'canary' and record['relay_down'] is None, record
    assert record['relay'] == {flow: dict(forwarded=0, drained=0, empty=0, error=0) for flow in FLOWS}, record
    if mode == 'inherited-plant':
        assert (code, record['reason'], record['predicate']) == (1, 'containment', 'pump-privilege'), record
        assert record['teardown'] == dict(TEARDOWN, lease=False) and record['lease_leftover'] == 'helper-verifier-socket', record
    else:
        assert (code, record['reason'], record['predicate']) == (0, 'input', 'none'), record
        assert record['teardown'] == TEARDOWN and 'lease_leftover' not in record, record
    assert armed(private, generation) == (False, True)
    return {mode: record}


def down_leg(mode, candidate, booking, private, generation, dispatch):
    assert socket.if_nameindex() == [(1, 'lo')]
    if mode in POST_DOWN:
        relay = {flow: dict(forwarded=0, drained=0, empty=0, error=0) for flow in FLOWS}
        reason = 'other'
    else:
        remove_address(candidate, private)
        relay, reason = None, 'host-socket'
    code, lines = drive(dispatch, candidate, booking, sha(booking), generation)
    clean = mode in ('pre-ready-down', 'post-ready-down')
    expected = dict(status='failed', reason='state', exception='none', predicate='none', role='canary',
                    relay=relay, relay_down=reason, teardown=dict(TEARDOWN, lease=clean))
    if not clean:
        expected['lease_leftover'] = 'other' if mode == 'down-foreign' else 'helper-verifier-socket'
    expected.update(runpy.run_path(str(ROOT / 'scripts/cadr-export.py'))['boot_evidence']())
    assert (code, [json.loads(line) for line in lines]) == (0 if clean else 1, [expected]), (code, lines, drive.errors)
    assert armed(private, generation) == (False, True)
    return {mode: expected}


def ladder_leg(mode, candidate, booking, private, config, generation, dispatch):
    bridge = Bridge(config)
    bridge.start()
    monitors = []

    def watch(job):
        monitors.append(Monitor(job, candidate, config, '/run/current-system/sw/bin/ip'))
        monitors[0].start()
    try:
        code, lines = drive(dispatch, candidate, booking, sha(booking), generation, watch)
    finally:
        bridge.stop.set()
        bridge.join(2)
    monitor, = monitors
    monitor.join(5)
    assert (code, len(lines)) == (0, 1), (code, lines, drive.errors)
    record = json.loads(lines[0])
    assert record['status'] == 'ladder' and record['role'] == 'canary' and record['teardown'] == TEARDOWN, record
    assert record['inventory']['runtime'] and record['inventory']['keys'] and record['inventory']['copied_bytes'] > 0, record
    assert all(record['boot'][k] for k in ('window', 'ready', 'released', 'attested')), record['boot']
    assert record['gate'].get('out-held-rfc-TIME', 0) > 0 and b'TIME' not in bridge.rfcs, record['gate']
    negotiated = {'supdup': {'variables': 5, 'width': 80, 'height': 24}, 'telnet': {'local_echo': True, 'remote_sga': True}}
    for protocol, expected in negotiated.items():
        result = record['ladders'][protocol]
        registered = not (mode == 'old-greeting' and protocol == 'supdup')
        match = mode == 'ladder' or (mode, protocol) in {('previous-grid', 'supdup'), ('old-greeting', 'telnet')}
        assert result['stopped'] == ('complete' if match else 'reader'), (protocol, result)
        assert result['form'] == 2 and result['negotiated'] == expected, (protocol, result)
        assert result['returned'] == 2, (protocol, result)
        assert result['accept']['source_matched'] and result['accept']['rfcs'] >= 1, (protocol, result)
        assert result['reader'] == {'window': True, 'registered': registered, 'match': match,
                                    'cells': 64 if registered else 0}, (protocol, result)
        assert result['not_tried'] == [3] and len(result['steps']) == 3 and all(result['steps']), (protocol, result)
    assert all(record['relay'][flow]['forwarded'] > 0 for flow in FLOWS), record['relay']
    assert record['gate'].get('out-rfc-ttest', 0) >= 2 and 'permission' not in record['messages'], record
    assert armed(private, generation) == (False, True)
    assert set(bridge.rfcs) >= {b'SUPDUP', b'TELNET'} and bridge.counts['in'] and bridge.counts['out'], bridge.counts
    assert not monitor.failures, monitor.failures
    for contact in (b'SUPDUP', b'TELNET'):
        assert any(t > bridge.rfcs[contact] for t in monitor.samples), (contact, len(monitor.samples), monitor.skipped)
    controls = {'single-read': 'single-read plant stopped at reader before delayed draw in both protocols',
                'old-greeting': 'SUPDUP stopped at reader without registration; TELNET completed',
                'never-draw': 'registration only: both protocols stopped at reader after the full window',
                'previous-grid': 'SUPDUP completed; replaying its grid for TELNET stopped at reader'}
    return {'ladder': controls[mode] if mode in controls else
                      'Delayed-draw SDL3 ELF surrogate under the cell (opengl renderer, streaming texture, second GL context, dummy audio '
                      'stream, SDL and SBCL threads, SDL key events, blinking cursor, NVT window taking the keyboard): rung-0 '
                      'inventory, held TIME, R3 socket attestation, window, focus and readiness, then SUPDUP and TELNET to '
                      'rung 5 at the second keystroke form with a confirmed return to the listener after each form; outer '
                      'record exported with relay counts and clean teardown',
            'c7-c9': f'{len(monitor.samples)} host-side confinement and attestation samples while the surrogate was live, '
                     'including after each protocol\'s RFC',
            'record': record}


def fault_leg(mode, candidate, booking, private, config, generation, dispatch):
    _, reason, boot, socket_class, gate = FAULTS[mode]
    bridge = Bridge(config)
    bridge.start()
    try:
        code, lines = drive(dispatch, candidate, booking, sha(booking), generation)
    finally:
        bridge.stop.set()
        bridge.join(2)
    assert (code, len(lines)) == (0, 1), (code, lines, drive.errors)
    record = json.loads(lines[0])
    assert (record['status'], record['reason'], record['role'], record['teardown']) == ('failed', reason, 'canary', TEARDOWN), record
    assert record['inventory']['runtime'] and record['inventory']['keys'] and record['inventory']['copied_bytes'] > 0, record
    assert {k: record['boot'][k] for k in boot} == boot and record['socket_class'] == socket_class and gate(record['gate']), record
    if mode in ('fault-permission', 'fault-wrong-port-cell'):
        assert record['messages'] == {'permission': 1}, record
    elif mode == 'fault-mixed':
        assert record['messages'] == {'display': 1, 'permission': 1}, record
    elif mode == 'fault-display':
        assert record['messages'] == {'display': 1}, record
    else:
        assert 'permission' not in record['messages'], record
    predicates = {'fault-other-destination': 'fresh-socket', 'fault-typing': 'unix-owner', 'fault-store-file': 'attest'}
    assert record['predicate'] == predicates.get(mode, 'none'), record
    assert (record['predicate'] != 'none') == (reason == 'containment'), record
    if mode == 'fault-early-release':
        assert bridge.counts['time-answers'] and record['gate'].get('in-forwarded', 0) > 0, record
    elif mode != 'fault-typing':
        assert all(record['relay'][flow]['forwarded'] == 0 for flow in FLOWS), record['relay']
    assert armed(private, generation) == (False, True)
    return {mode: f'exported {reason} with the class-only boot fields', 'predicate': record['predicate'], 'record': record}


def legs(scratch, candidate, booking, private, generations, dispatch):
    canary, plant, digest_leg = generations
    report = {}
    code, lines = drive(dispatch, candidate, booking, sha(booking), canary)
    zero = {flow: {'forwarded': 0, 'drained': 0, 'empty': 0, 'error': 0} for flow in FLOWS}
    expected = {'status': 'failed', 'reason': 'input', 'role': 'canary', 'relay': zero, 'teardown': TEARDOWN}
    assert (code, len(lines)) == (0, 1), (code, lines, drive.errors)
    record = json.loads(lines[0])
    assert {k: record[k] for k in expected} == expected
    inputs = Path(json.loads(booking.read_bytes())['inputs']['directory'])
    unit = os.statvfs('/dev/shm').f_frsize
    need = sum((p.stat().st_size + unit - 1) // unit * unit for p in inputs.iterdir() if p.name != 'MANIFEST.txt')
    assert record['inventory'] == {'copied_bytes': need, 'keys': False, 'runtime': False}
    assert not any(record['boot'][k] for k in ('window', 'ready', 'released', 'attested'))
    assert record['socket_class'] == 'none' and not record['gate'] and not record['messages']
    assert armed(private, canary) == (False, True)
    report['canary'] = 'helper, relay, launcher and vault copy ran; rung-0 input refusal exported with relay counts and clean teardown'
    code, lines = drive(dispatch, candidate, booking, sha(booking), canary)
    replay = dict(status='failed', reason='admission', predicate='none', role='canary', relay=None, relay_down=None,
                  teardown=TEARDOWN)
    replay.update(runpy.run_path(str(ROOT / 'scripts/cadr-export.py'))['boot_evidence']())
    assert (code, [json.loads(line) for line in lines]) == (0, [replay]), (code, lines)
    report['replay'] = 'spent generation refused by the helper; admission failure exported, no relay'
    marked = candidate / 'untracked-note'
    marked.write_text(f"bridge {SYNTHETIC['bridge_ip']}\n")
    try:
        code, lines = drive(dispatch, candidate, booking, sha(booking), plant)
    finally:
        marked.unlink()
    assert (code, lines, armed(private, plant)) == (69, [], (True, False)), (code, lines)
    report['keep-plant'] = 'tier-1 value in an untracked keep file refused before the helper; arm record intact'
    code, lines = drive(dispatch, candidate, booking, '0' * 64, digest_leg)
    assert (code, lines, armed(private, digest_leg)) == (69, [], (True, False)), (code, lines)
    report['booking-digest'] = 'wrong booking digest refused before the helper; arm record intact'
    return report


KEYBOARD_LISP = b"""
(in-package #:cadr-usim)
(defvar *requests* '())
(defvar *connects* t)
(defun draw (x screen) (declare (ignore x screen)))
(defun open-connection (host request screen)
  (declare (ignore host))
  (push request *requests*)
  (setf (screen-rows screen) '() (screen-nvt screen) (if *connects* :connected :prompt))
  (and *connects* (list :conn nil)))
(defun syms (text) (map 'list #'char-code text))
(defun press (screen hosts keys)
  (let ((outcome nil))
    (dolist (sym keys outcome)
      (let ((result (key (make-x) sym screen hosts nil)))
        (when result (setf outcome result))))))
(defun boot (screen hosts)
  (press screen hosts (append (syms "6 Dec 1985 14:20:00") (list #xff0d (char-code #\\y)) (syms "x") (list #xff08)))
  (unless (and (eq (screen-phase screen) :listener) (eq (screen-window screen) :listener)) (error "boot did not reach the listener")))
(defun check (label ok) (format t "~A ~:[FAIL~;ok~]~%" label ok) (unless ok (uiop:quit 1)))
(let ((hosts (list :hosts (cons "TTEST-HOST" #o3002))))
  (let ((screen (make-screen)) (*requests* '()) (*connects* nil))
    (boot screen hosts)
    (press screen hosts (append (syms "(supdup \\"NOWHERE\\")") (list #xffbf (char-code #\\q))))
    (check "unknown host debugger keeps the keyboard" (and (null *requests*) (eq (screen-window screen) :nvt)
                                                         (eq (screen-nvt screen) :debugger))))
  (let ((screen (make-screen)) (*requests* '()) (*connects* nil))
    (boot screen hosts)
    (press screen hosts (syms "(supdup \\"TTEST-HOST\\")"))
    (check "failed connection opened the host prompt" (and (equal *requests* '(("SUPDUP" #o3002)))
                                                            (eq (screen-window screen) :nvt) (eq (screen-nvt screen) :prompt)))
    (press screen hosts (syms "(supdup #o3002)"))
    (check "old script: form 2 not evaluated" (and (= 1 (length *requests*)) (eq (screen-window screen) :nvt)))
    (press screen hosts (append (syms "(si:define-host \\"TTEST-TYPED\\" :chaos '(#o3002))") (list #xff0d)
                                (syms "(supdup \\"TTEST-TYPED\\")") (list #xff0d)))
    (check "old script: form 3 not evaluated" (and (= 1 (length *requests*)) (eq (screen-window screen) :nvt)))
    ;; the derived keys return from the host prompt
    (press screen hosts (list #xffbf (char-code #\\q)))
    (check "Network q returns from the prompt" (and (eq (screen-window screen) :listener) (eq (screen-phase screen) :done)))
    (press screen hosts (syms "(supdup #o3002)"))
    (check "form 2 evaluated after the return" (and (= 2 (length *requests*)) (equal (first *requests*) '("SUPDUP" #o3002))))
    (check "forms counted" (= (screen-forms screen) 2))
    ;; the prompt itself takes a host name or an octal address, not a form
    (press screen hosts (append (syms "3002") (list #xff0d)))
    (check "prompt accepts octal" (and (= 3 (length *requests*)) (eq (screen-nvt screen) :prompt)))
    (press screen hosts (append (syms "ttest-host") (list #xff0d)))
    (check "prompt accepts a name" (= 4 (length *requests*)))
    (press screen hosts (list #xffbf (char-code #\\x)))
    (check "Network then another key stays" (and (eq (screen-window screen) :nvt) (null (screen-escape screen))))
    (press screen hosts (list #xffbf (char-code #\\Q)))
    (check "Network Q returns" (eq (screen-window screen) :listener)))
  (let ((screen (make-screen)) (*requests* '()) (*connects* t))
    (boot screen hosts)
    (press screen hosts (append (syms "(telnet #o3002)") (list #xff0d)))
    (check "trailing Return plant reaches connected NVT" (equal (screen-outgoing screen) '(13))))
  ;; connected NVT: keys go to the remote; Network q quits and returns; a remote close leaves the prompt
  (let ((screen (make-screen)) (*requests* '()) (*connects* t))
    (boot screen hosts)
    (press screen hosts (syms "(telnet \\"TTEST-HOST\\")"))
    (check "telnet form connected" (and (equal *requests* '(("TELNET" #o3002))) (eq (screen-nvt screen) :connected)))
    (press screen hosts (syms "(telnet #o3002)"))
    (check "connected keys go to the remote" (and (= 1 (length *requests*)) (= 15 (length (screen-outgoing screen)))))
    (check "Network q quits the connection" (and (eq :quit (press screen hosts (list #xffbf (char-code #\\q))))
                                                 (eq (screen-window screen) :listener)))
    (press screen hosts (syms "(telnet #o3002)"))
    (setf (screen-nvt screen) :prompt)
    (check "after a remote close the prompt returns on Network q"
           (and (eq :quit (press screen hosts (list #xffbf (char-code #\\q)))) (eq (screen-window screen) :listener)))
    (check "telnet prompt keeps the TELNET contact" (equal (screen-contact screen) "TELNET"))))
(format t "keyboard control passed~%")
"""


def keyboard(scratch, peer):
    scratch.mkdir(mode=0o700, parents=True)
    source = scratch / 'surrogate.lisp'
    source.write_bytes(HERE.with_name('cadr-usim-surrogate.lisp').read_bytes())
    driver = scratch / 'keyboard.lisp'
    driver.write_bytes(b'(load "' + str(source).encode() + b'")\n' + KEYBOARD_LISP)
    result = subprocess.run([peer, '--noinform', '--disable-debugger', '--script', str(driver)], capture_output=True, timeout=300)
    sys.stdout.write(result.stdout.decode())
    sys.stderr.write(result.stderr.decode()[-4000:])
    assert result.returncode == 0 and result.stdout.endswith(b'keyboard control passed\n'), result.returncode
    print(json.dumps({'keyboard': 'old script plant fails against the NVT model; Network q returns from the prompt and from a '
                                  'connection; the prompt accepts a host name or octal address and not a form'}))


if __name__ == '__main__':
    if len(sys.argv) == 4 and sys.argv[1] == 'keyboard':
        keyboard(Path(sys.argv[2]).resolve(), sys.argv[3])
    elif len(sys.argv) == 5 and sys.argv[1] in ('prepare', *GRIDS, *DOWN, *INHERITED):
        prepare(Path(sys.argv[2]).resolve(), sys.argv[3], sys.argv[4], 'legs' if sys.argv[1] == 'prepare' else sys.argv[1])
    elif len(sys.argv) == 5 and sys.argv[1] in FAULTS:
        prepare(Path(sys.argv[2]).resolve(), sys.argv[3],
                shutil.which('setsid') if sys.argv[1] in UNCELLED else sys.argv[4], sys.argv[1])
    else:
        sys.exit(64)
