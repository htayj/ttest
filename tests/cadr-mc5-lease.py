from collections import Counter
import errno
import hashlib
import json
import os
from pathlib import Path
import pwd
import runpy
import shutil
import socket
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
    return {'usim': (scratch / 'usim-elf').read_bytes(),
            'disk-sys-303-0.img': HERE.with_name('cadr-usim-surrogate.lisp').read_bytes() +
                    (main if main is not None else HERE.with_name('cadr-usim-main.lisp').read_bytes())}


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
    prefixes = [mode] if mode.startswith('mc6-') else ['mc5-' + label for label in labels]
    generations = {f'{prefix}-{os.urandom(4).hex()}': {'role': 'canary', 'deadline': 120 if mode == 'legs' else 300}
                   for prefix in prefixes}
    timing = {'boot': 300, 'quiet': 10, 'form': 60, 'ladder': 600} if mode == 'legs' else \
        {'boot': 120, 'quiet': 3, 'form': 6, 'ladder': 90}
    plan = {'schema': 'ttest-cadr-booking 1', 'files': {f'scripts/{n}': sha(candidate / 'scripts' / n) for n in names},
            'programs': {'helper': program(shutil.which('ttest-e2e-netns')), 'ip': program('/run/current-system/sw/bin/ip'),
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
        return synthetic_inputs(inputs, usim_surrogate(work, core) if mode == 'ladder' else None)
    candidate, booking, private, config, generations = layout(scratch, peer, cell, mode, make_inputs)
    for name in generations:
        private_file(private / 'arm' / name, f'ttest-cadr-arm 1\ngeneration {name}\nrole canary\nbooking {sha(booking)}\n'
                                             f'expires {int(time.time()) + 900}\n')
    host = runpy.run_path(str(ROOT / 'scripts/cadr-host-acceptance.py'))
    host['enter_wrapper'](scratch)
    if mode == 'legs':
        report = legs(scratch, candidate, booking, private, list(generations), host['DISPATCH'])
    else:
        report = ladder_leg(candidate, booking, private, config, list(generations)[0], host['DISPATCH'])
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
            if dest == self.address:
                self.counts['bridge'] += 1
                continue
            outbound = peer == self.usim
            if op == 1 and outbound:
                contact = bytes(data[20 + (i ^ 1)] for i in range(int.from_bytes(data[6:8], 'big') & 0xfff))
                self.rfcs.setdefault(contact.split(b' ')[0], time.monotonic())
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


def ladder_leg(candidate, booking, private, config, generation, dispatch):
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
    negotiated = {'supdup': {'variables': 5, 'width': 80, 'height': 24}, 'telnet': {'local_echo': True, 'remote_sga': True}}
    for protocol, expected in negotiated.items():
        result = record['ladders'][protocol]
        assert result['stopped'] == 'complete' and result['form'] == 2 and result['negotiated'] == expected, (protocol, result)
        assert result['accept']['source_matched'] and result['accept']['rfcs'] >= 1, (protocol, result)
        assert result['reader'] == {'window': True, 'registered': True, 'match': True, 'cells': 64}, (protocol, result)
        assert len(result['steps']) == 4 and all(result['steps']), (protocol, result)
    assert all(record['relay'][flow]['forwarded'] > 0 for flow in FLOWS), record['relay']
    assert record['gate'].get('out-rfc-ttest', 0) >= 2 and 'permission' not in record['messages'], record
    assert armed(private, generation) == (False, True)
    assert set(bridge.rfcs) >= {b'SUPDUP', b'TELNET'} and bridge.counts['in'] and bridge.counts['out'], bridge.counts
    assert not monitor.failures, monitor.failures
    for contact in (b'SUPDUP', b'TELNET'):
        assert any(t > bridge.rfcs[contact] for t in monitor.samples), (contact, len(monitor.samples), monitor.skipped)
    return {'ladder': 'ELF usim surrogate under the cell: rung-0 inventory, gate release on one L_U socket, R3 attestation, '
                      'window, focus and readiness, then SUPDUP and TELNET to rung 5 at the second keystroke form; '
                      'outer record exported with relay counts and clean teardown',
            'c7-c9': f'{len(monitor.samples)} host-side confinement and attestation samples while the surrogate was live, '
                     'including after each protocol\'s RFC',
            'record': record}


def legs(scratch, candidate, booking, private, generations, dispatch):
    canary, plant, digest_leg = generations
    report = {}
    code, lines = drive(dispatch, candidate, booking, sha(booking), canary)
    zero = {flow: {'forwarded': 0, 'drained': 0, 'empty': 0, 'error': 0} for flow in FLOWS}
    expected = {'status': 'failed', 'reason': 'input', 'role': 'canary', 'relay': zero, 'teardown': TEARDOWN}
    assert (code, [json.loads(line) for line in lines]) == (0, [expected]), (code, lines, drive.errors)
    assert armed(private, canary) == (False, True)
    report['canary'] = 'helper, relay, launcher and vault copy ran; rung-0 input refusal exported with relay counts and clean teardown'
    code, lines = drive(dispatch, candidate, booking, sha(booking), canary)
    replay = {'status': 'failed', 'reason': 'admission', 'role': 'canary', 'relay': None, 'teardown': TEARDOWN}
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


if __name__ == '__main__':
    if len(sys.argv) == 5 and sys.argv[1] in ('prepare', 'ladder'):
        prepare(Path(sys.argv[2]).resolve(), sys.argv[3], sys.argv[4], 'legs' if sys.argv[1] == 'prepare' else 'ladder')
    else:
        sys.exit(64)
