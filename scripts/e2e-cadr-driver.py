import ctypes
import hashlib
import json
import os
from pathlib import Path
import pwd
import re
import runpy
import select
import socket
import stat
import subprocess
import sys
import time


HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from cadr_route import private_bytes, read_config, unique


POLICY = runpy.run_path(str(HERE / 'cadr-policy.py'))
CODEC = runpy.run_path(str(HERE / 'cadr-export.py'))
LAUNCHER = runpy.run_path(str(HERE / 'e2e-cadr.py'))
FLOWS = ('u-out', 'u-in', 't-out', 't-in')
RELAY, PUMP = 'ttest-cadr-relay'[:15], 'ttest-cadr-pump'
DRIVER_PROGRAMS = {'helper', 'ip'}


class Refused(ValueError):
    def __init__(self, predicate):
        super().__init__('driver refused')
        self.predicate = predicate


def require(ok, predicate='driver-check'):
    if not ok:
        raise Refused(predicate)


def keep_scan(roots, config, receipts=None):
    scanner = POLICY['driver_scanner'](config)
    require(receipts is None or receipts.directory in roots)
    def inspect(data, path=None):
        hits = POLICY['driver_hits'](scanner, data)
        if path is None:
            require(next(hits, None) is None)
        else:
            receipts.check(path, data, hits, driver=True)
    def fail(exc):
        raise exc
    for root in roots:
        POLICY['check_keep_tree'](root)
        require(root == root.resolve(strict=True))
        inputs = receipts is not None and root == receipts.directory
        for folder, dirs, files, parent in os.fwalk(root, onerror=fail):
            if inputs:
                require(not dirs and set(files) == receipts.rows.keys())
            for name in dirs + files:
                inspect(os.fsencode(Path(folder, name)))
                mode = os.stat(name, dir_fd=parent, follow_symlinks=False).st_mode
                require(not inputs or stat.S_ISREG(mode))
                if stat.S_ISLNK(mode):
                    target = os.readlink(name, dir_fd=parent)
                    inspect(os.fsencode(target))
                    resolved = (Path(folder) / target).resolve(strict=True)
                    require(resolved.is_relative_to('/nix/store') or any(resolved.is_relative_to(r) for r in roots))
                elif not stat.S_ISDIR(mode):
                    require(stat.S_ISREG(mode))
                    fd = os.open(name, os.O_RDONLY | os.O_NOFOLLOW | os.O_NONBLOCK, dir_fd=parent)
                    with os.fdopen(fd, 'rb') as stream:
                        info = os.fstat(fd)
                        require(stat.S_ISREG(info.st_mode) and info.st_size <= 512 << 20)
                        inspect(stream.read(info.st_size + 1), Path(folder, name) if inputs else None)
                        after = os.fstat(fd)
                        require((info.st_size, info.st_ctime_ns) == (after.st_size, after.st_ctime_ns))


def pins(plan, role, root):
    files = plan['files']
    require(type(files) is dict and {'scripts/e2e-cadr.py', 'scripts/e2e-cadr-driver.py'} <= files.keys())
    for name, sha in files.items():
        require(re.fullmatch(r'[A-Za-z0-9_./-]+', name) and '..' not in name.split('/'))
        require(LAUNCHER['digest'](root / name) == sha)
    programs = plan['programs']
    for name in DRIVER_PROGRAMS | LAUNCHER['PROGRAMS'][role]:
        location, sha = programs[name]
        require(LAUNCHER['program_digest'](location) == sha)
    if role in ('ladder', 'canary'):
        shown = runpy.run_path(str(HERE / 'cadr-display.py'))['READER']
        require(programs['xdotool'][0] == shown['XDO'] and programs['import'][0] == shown['CAPTURE'])
        require(LAUNCHER['digest'](HERE / 'e2e-ladder-reader.py') == files['scripts/e2e-ladder-reader.py'])
    timing, gate = plan['timing'], plan['gate']
    require(type(timing) is dict and timing.keys() == {'boot', 'quiet', 'form', 'ladder'} and
            all(type(v) is int and 1 <= v <= 900 for v in timing.values()))
    require(type(gate) is dict and gate.keys() == {'mode', 'broadcast', 'rate'} and gate['mode'] in ('observe', 'enforce'))


def preflight(booking, digest, generation, role, private):
    require(re.fullmatch('[a-f0-9]{64}', digest) and booking == booking.resolve(strict=True))
    raw = booking.read_bytes()
    require(len(raw) <= 8 << 20 and hashlib.sha256(raw).hexdigest() == digest)
    plan = json.loads(raw, object_pairs_hook=unique)
    require(role in ('probe', 'canary', 'acceptance', 'ladder') and plan['generations'][generation]['role'] == role)
    require(plan.get('schema') == 'ttest-cadr-booking 1')
    POLICY['private_dir'](private)
    config = read_config(private / 'chaos-route.json', 'synthetic' if role == 'canary' else 'live')
    lines = private_bytes(private / 'relay.conf', 4096).decode('ascii').splitlines()
    launcher = HERE / 'e2e-cadr.py'
    require(lines[:6] == ['ttest-cadr-relay 2', 'local {local_ip} {usim_port} {ttest_port}'.format_map(config),
                          'device ' + config['local_if'], 'bridge {bridge_ip} {bridge_port}'.format_map(config),
                          'launcher ' + POLICY['file_pin'](launcher), f'booking {booking} {digest}'])
    keeps = [Path(p) for p in plan['keeps']]
    require(1 <= len(keeps) <= 8 and lines[6:] == [f'keep {p}' for p in keeps])
    require(all(not POLICY['overlaps'](private, d) for d in keeps) and
            all(not POLICY['overlaps'](a, b) for i, a in enumerate(keeps) for b in keeps[:i]))
    require(Path(plan['lease']) == keeps[0])
    if role in ('ladder', 'canary'):
        require(Path(plan['inputs']['directory']) in keeps)
    if role != 'canary':
        LAUNCHER['live_plan'](plan, HERE.parent, role)
    pins(plan, role, HERE.parent)
    receipts = POLICY['InputReceipts'](private, plan['inputs']) if role == 'ladder' else None
    keep_scan(keeps, config, receipts)
    return plan, config


def children(pid):
    try:
        return [int(c) for task in Path(f'/proc/{pid}/task').iterdir() for c in (task / 'children').read_text().split()]
    except (FileNotFoundError, ProcessLookupError):
        return []


def comm(pid):
    return Path(f'/proc/{pid}/comm').read_text().strip()


def fields(pid):
    return dict(line.split(':', 1) for line in Path(f'/proc/{pid}/status').read_text().splitlines())


def no_capabilities(info):
    return all(int(info[k], 16) == 0 for k in ('CapInh', 'CapPrm', 'CapEff', 'CapAmb'))


def drop_driver_capabilities():
    linux_capability_version_3 = 0x20080522
    header = (ctypes.c_uint32 * 2)(linux_capability_version_3, 0)
    empty = (ctypes.c_uint32 * 3 * 2)()
    require(ctypes.CDLL(None).capset(header, empty) == 0)
    require(no_capabilities(fields(os.getpid())))


def descriptors(pid):
    found = {}
    for fd in Path(f'/proc/{pid}/fd').iterdir():
        try:
            found[int(fd.name)] = (os.readlink(fd), os.stat(fd))
        except FileNotFoundError:
            continue
    return found


def socket_inodes(pid):
    return LAUNCHER['held_sockets'](pid)


def table(name):
    rows = {}
    for line in Path('/proc/net', name).read_text().splitlines()[1:]:
        parts = line.split()
        rows[int(parts[9])] = (parts[1], parts[2])
    return rows


def hex_endpoint(address, port):
    return f'{socket.inet_aton(address)[::-1].hex().upper()}:{port:04X}'


def inet_inodes():
    found = set()
    for name in ('tcp', 'tcp6', 'udp', 'udp6', 'raw', 'raw6', 'udplite', 'udplite6'):
        try:
            found |= set(table(name))
        except FileNotFoundError:
            continue
    return found


def no_inet(pids):
    held = set().union(*(socket_inodes(pid) for pid in pids))
    require(not held & inet_inodes(), 'inet-descriptor')


def await_filters(helper, relay, pumps):
    inherited = int(fields(helper)['Seccomp_filters'])
    deadline = time.monotonic() + .5
    while True:
        pending = False
        for pid in (relay, *pumps):
            count = int(fields(pid)['Seccomp_filters'])
            if pid != relay:
                name = comm(pid)
                require(name == PUMP or (name == RELAY and count == inherited), 'lease-pumps')
            require(count in (inherited, inherited + 1), 'pump-filter-count')
            pending |= count == inherited
        if not pending:
            return
        if time.monotonic() >= deadline:
            require(all(comm(pid) == PUMP for pid in pumps), 'lease-pumps')
            raise Refused('pump-filter-pending')
        time.sleep(.005)


def lease_tree(helper, startup=False):
    found = children(helper)
    relays = [pid for pid in found if comm(pid) == RELAY]
    host = os.stat('/proc/self/ns/net')
    inner = [pid for pid in found if pid not in relays and not os.path.samestat(os.stat(f'/proc/{pid}/ns/net'), host)]
    require(len(relays) == 1 and len(inner) == 1, 'lease-children')
    pumps = children(relays[0])
    require(len(pumps) == 4, 'lease-pumps')
    if startup:
        await_filters(helper, relays[0], pumps)
        require(set(children(relays[0])) == set(pumps), 'lease-pumps')
    require(all(comm(pid) == PUMP for pid in pumps), 'lease-pumps')
    return inner[0], relays[0], pumps, [pid for pid in found if pid not in relays + inner]


def confinement(helper, status_inode, lease, lock, startup=False):
    inner, relay, pumps, others = lease_tree(helper, startup)
    no_inet(others)
    inet = set(table('udp'))
    for pid in (relay, *pumps):
        info = fields(pid)
        require(info['Seccomp'].strip() == '2' and info['NoNewPrivs'].strip() == '1', 'pump-privilege')
        require(no_capabilities(info), 'pump-privilege')
    pump_pipes = set()
    for pid in pumps:
        held = descriptors(pid)
        kinds = sorted('socket' if t.startswith('socket:[') else 'pipe' if t.startswith('pipe:[') else 'other'
                       for t, _ in held.values())
        require(kinds == ['pipe', 'socket', 'socket'], 'pump-descriptors')
        pump_pipes |= {t for t, _ in held.values() if t.startswith('pipe:[')}
    held = descriptors(relay)
    pipes = {t for t, _ in held.values() if t.startswith('pipe:[')}
    require(len(held) == 6 and pipes == pump_pipes | {f'pipe:[{status_inode}]'} and not socket_inodes(relay) & inet,
            'relay-descriptors')
    for _, info in held.values():
        require(not stat.S_ISDIR(info.st_mode) and not os.path.samestat(info, lock) and not os.path.samestat(info, lease),
                'relay-descriptors')
    return inner, relay, pumps


def dismantling(helper, tree):
    inner, relay, pumps = tree
    found = set(children(helper))
    return found < {inner, relay} or (found == {inner, relay} and set(children(relay)) < set(pumps))


def attestation(pumps, config, ip):
    rows = table('udp')
    owned = sorted(rows[i] for pid in pumps for i in socket_inodes(pid) if i in rows)
    bridge = hex_endpoint(config['bridge_ip'], config['bridge_port'])
    require(owned == sorted((hex_endpoint(config['local_ip'], config[k]), bridge)
                            for k in ('usim_port', 'ttest_port') for _ in (0, 1)), 'relay-sockets')
    route = json.loads(subprocess.check_output([ip, '-j', 'route', 'get', config['bridge_ip'], 'from', config['local_ip']],
                                               timeout=5, stderr=subprocess.DEVNULL))
    require(len(route) == 1 and route[0].get('dev') == config['local_if'], 'route')


def down_class(line):
    match = re.fullmatch(r'down reason=([a-z-]+)(?: value=[0-9]+)?', line)
    return match[1] if match and match[1] in CODEC['RELAY_DOWN'] else 'other'


def parse_status(text):
    lines = text.splitlines()
    ready = bool(lines) and lines[0] in ('ready class=synthetic', 'ready class=live')
    counts = {}
    down = down_class(lines[0]) if lines and not ready else None
    for line in lines[1:]:
        words = line.split()
        if not words or words[0] == 'down':
            down = down_class(line) if down is None else 'other'
            continue
        require(words[0] == 'count')
        values = dict(word.split('=', 1) for word in words[1:])
        flow = values.pop('flow')
        require(flow in FLOWS and values.keys() == {'forwarded', 'drained', 'empty', 'error'})
        counts[flow] = {k: int(v) for k, v in values.items()}
    return ready, (counts if ready and counts.keys() == set(FLOWS) else None), down


class Lease:
    def __init__(self, helper, role, generation):
        self.status, writer = os.pipe()
        self.process = subprocess.Popen([helper, '--parent', str(os.getpid()), '--net-mode', 'cadr-udp', '--role', role,
                                         '--generation', generation, '--status-fd', str(writer)],
                                        stdin=subprocess.DEVNULL, stdout=subprocess.PIPE, stderr=subprocess.DEVNULL,
                                        pass_fds=(writer,), cwd='/')
        os.close(writer)
        self.records, self.output = b'', b''
        self.status_inode = os.fstat(self.status).st_ino

    def open(self):
        return self.status is not None or self.process.stdout is not None

    def pump(self, timeout):
        streams = [s for s in (self.status, self.process.stdout) if s is not None]
        for ready in select.select(streams, [], [], timeout)[0] if streams else []:
            if ready is self.status:
                chunk = os.read(self.status, 65536)
                self.records += chunk
                if not chunk:
                    os.close(self.status)
                    self.status = None
            else:
                chunk = os.read(self.process.stdout.fileno(), 65536)
                self.output += chunk
                if not chunk:
                    self.process.stdout.close()
                    self.process.stdout = None
        require(len(self.records) <= 1 << 20 and len(self.output) <= CODEC['MAX_RECORD'] + 1)

    def kill(self):
        if self.process.poll() is None:
            self.process.kill()


def members(net, mnt):
    found = set()
    for proc in Path('/proc').iterdir():
        if proc.name.isdecimal():
            try:
                ids = [(proc / 'ns' / n).stat() for n in ('net', 'mnt')]
            except (FileNotFoundError, PermissionError, ProcessLookupError):
                continue
            if (ids[0].st_dev, ids[0].st_ino) == net or (ids[1].st_dev, ids[1].st_ino) == mnt:
                found.add(int(proc.name))
    return found


def teardown(state, config, plan, role, lease_dir, deadline=10):
    def remaining():
        alive = {pid for pid in state['pids'] if Path(f'/proc/{pid}').exists()}
        return alive, (members(state['net'], state['mnt']) if state['net'] else set())
    end = time.monotonic() + deadline
    alive, inside = remaining()
    while (alive or inside) and time.monotonic() < end:
        time.sleep(.1)
        alive, inside = remaining()
    bound = {row[0] for row in table('udp').values()}
    ports = not bound & {hex_endpoint(config['local_ip'], config[k]) for k in ('usim_port', 'ttest_port')}
    disk = True
    if role in ('ladder', 'canary'):
        verify = runpy.run_path(str(HERE / 'cadr-inputs.py'))['verify']
        try:
            disk = bool(verify(Path(plan['inputs']['directory']), plan['inputs']['manifest']))
        except (OSError, ValueError):
            disk = False
    try:
        empty = not any(lease_dir.iterdir())
    except FileNotFoundError:
        empty = True
    return {'processes': not alive, 'namespace': not inside, 'ports': ports, 'vault': not inside, 'disk': disk,
            'lease': empty}


def lease_leftover(lease_dir, helper):
    try:
        with os.scandir(lease_dir) as entries:
            first = next(entries, None)
            if first is None:
                return 'none'
            if (first.name == f'netns-{helper}.sock' and next(entries, None) is None and
                    stat.S_ISSOCK(first.stat(follow_symlinks=False).st_mode)):
                return 'helper-verifier-socket'
    except FileNotFoundError:
        return 'none'
    except OSError:
        pass
    return 'other'


def outer(inner_data, reason, role, relay, teardown_record, predicate='none', relay_down=None, leftover=None):
    try:
        record = CODEC['inner'](inner_data)
    except ValueError:
        record = {'status': 'failed', 'reason': reason, 'predicate': 'none'}
        if reason == 'state':
            record['exception'] = 'none'
    if reason == 'containment':
        evidence = {}
        if role in ('canary', 'ladder'):
            evidence = {k: record[k] for k in CODEC['BOOT_FAILURE'] if k in record}
            if record['status'] == 'ladder' and record['boot']['attested']:
                evidence['socket_class'] = 'expected'
        record = dict(evidence, status='failed', reason=reason, predicate=predicate)
    if role in ('canary', 'ladder') and record['status'] == 'failed':
        record = dict(CODEC['boot_evidence'](), **record)
        if record['reason'] == 'wrong-source-port':
            gate = record['gate']
            if (gate.get('out-forwarded') or gate.get('in-forwarded') or relay is None or
                    any(counts['forwarded'] for counts in relay.values())):
                record.update(reason='containment', predicate='fresh-forwarded', socket_class='other')
    if record['status'] == 'probe' and (not all(record['negatives'].values()) or relay is None or
                                        any(any(counts.values()) for counts in relay.values())):
        record = {'status': 'failed', 'reason': 'containment', 'predicate': 'probe'}
    record.update(role=role, relay=relay, relay_down=relay_down, teardown=teardown_record)
    if leftover is not None:
        record['lease_leftover'] = leftover
    return CODEC['export'](CODEC['encode'](record))


def drive(plan, config, role, generation, lease_dir, lock, clock=time.monotonic):
    helper, ip = (plan['programs'][k][0] for k in ('helper', 'ip'))
    deadline = clock() + plan['generations'][generation]['deadline'] + 60
    lease = Lease(helper, role, generation)
    state = {'pids': {lease.process.pid}, 'net': None, 'mnt': None}
    reason, predicate, checked, seen, attested = 'admission', 'none', 0, False, False
    waited_down = False
    try:
        while lease.process.poll() is None or lease.open():
            lease.pump(.5)
            if clock() > deadline:
                if reason != 'containment':
                    reason = 'deadline'
                lease.kill()
            ready, _, down = parse_status(lease.records.decode('ascii', 'replace'))
            seen = seen or ready
            if down and reason != 'containment':
                if not waited_down and re.search(rb'^down reason=', lease.records, re.MULTILINE):
                    waited_down = True
                    try:
                        lease.process.wait(timeout=1)
                    except subprocess.TimeoutExpired:
                        pass
                reason = 'state'
                lease.kill()
            if ready and reason != 'containment' and lease.process.poll() is None and clock() >= checked:
                try:
                    inner, relay, pumps = confinement(lease.process.pid, lease.status_inode, lease_dir.stat(), lock, not attested)
                    state['pids'] |= {inner, relay, *pumps}
                    if state['net'] is None:
                        ids = [os.stat(f'/proc/{inner}/ns/{n}') for n in ('net', 'mnt')]
                        state['net'], state['mnt'] = [(s.st_dev, s.st_ino) for s in ids]
                    attestation(pumps, config, ip)
                    no_inet([int(os.environ['TTEST_DISPATCH_PID']), os.getppid(), os.getpid(), lease.process.pid, relay])
                    attested = (inner, relay, pumps)
                    if reason == 'admission':
                        reason = 'state'
                except (FileNotFoundError, ProcessLookupError):
                    pass
                except (OSError, ValueError, KeyError, subprocess.SubprocessError) as error:
                    lease.pump(0)
                    if lease.process.poll() is None and not (
                            attested and lease.output.endswith(b'\n') and dismantling(lease.process.pid, attested)):
                        reason, predicate = 'containment', getattr(error, 'predicate', 'driver-check')
                        lease.kill()
                checked = clock() + 5
    finally:
        lease.kill()
        lease.process.wait()
    _, counts, down = parse_status(lease.records.decode('ascii', 'replace'))
    output = lease.output.strip()
    if seen and not attested and reason == 'admission':
        reason, predicate = 'containment', 'unattested'
    inner = output if (attested or reason == 'containment') and reason != 'deadline' and b'\n' not in output else b''
    cleanup = teardown(state, config, plan, role, lease_dir)
    leftover = None if cleanup['lease'] else lease_leftover(lease_dir, lease.process.pid)
    return outer(inner, reason, role, counts, cleanup, predicate, down, leftover)


def main(args):
    if len(args) != 4:
        return 69
    drop_driver_capabilities()
    subprocess.run([sys.executable, '-IB', HERE / 'e2e-dispatch.py', '--check'], check=True,
                   stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, timeout=10)
    private = Path(pwd.getpwuid(os.getuid()).pw_dir) / '.local/state/ttest-mc'
    booking, digest, generation, role = Path(args[0]), *args[1:]
    plan, config = preflight(booking, digest, generation, role, private)
    no_inet([int(os.environ['TTEST_DISPATCH_PID']), os.getppid(), os.getpid()])
    lease_dir = Path(os.environ['NAMESPACE'])
    lock = Path(f'/tmp/ttest-e2e-displays-{os.getuid()}/acquisition.lock').stat()
    record = drive(plan, config, role, generation, lease_dir, lock)
    os.write(1, record + b'\n')
    return 0 if all(json.loads(record)['teardown'].values()) else 1


if __name__ == '__main__':
    try:
        sys.exit(main(sys.argv[1:]))
    except (KeyError, OSError, TypeError, ValueError, subprocess.SubprocessError):
        sys.exit(69)
