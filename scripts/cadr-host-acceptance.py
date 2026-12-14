from collections import Counter
import ctypes
import errno
import fcntl
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import pwd
import re
import runpy
import select
import shutil
import signal
import socket
import stat
import struct
import subprocess
import sys
import time


HERE = Path(__file__).resolve()
ROOT = HERE.parents[1]
DISPATCH = HERE.with_name('e2e-dispatch.py')
LAUNCHER = HERE.with_name('cadr-acceptance-launcher.py')
GENERA = HERE.with_name('genera-host-acceptance.py')
HELPER = 'ttest-e2e-netns'
IP = '/run/current-system/sw/bin/ip'
LOCAL = '127.0.0.1'
PORTS = (32101, 32102)
BRIDGE = ('127.0.0.2', 32103)
DECOYS = (('127.0.0.2', 32104), ('127.0.0.3', 32103))
FLOWS = ('u-out', 'u-in', 't-out', 't-in')
PLANT = 'TTEST_CADR_PLANT'
RELAY = 'ttest-cadr-relay'[:15]
MS_BIND, MS_REC, MS_PRIVATE, MS_NOSUID, MS_NODEV = 4096, 16384, 1 << 18, 2, 4
ETH_P_ALL, ETH_P_IP, ETH_P_IPV6 = 0x0003, 0x0800, 0x86dd
PACKET_HOST, PACKET_OUTGOING = 0, 4
NS_GET_PARENT = 0xb702
SUPERVISOR = 'ttest-e2e-supervisor'


def require(ok, label):
    if not ok:
        raise ValueError(label)


def digest(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def until(predicate, timeout, label):
    deadline = time.monotonic() + timeout
    while not predicate():
        require(time.monotonic() < deadline, label)
        time.sleep(.02)


def errname(action):
    try:
        action()
    except OSError as exc:
        return errno.errorcode.get(exc.errno, str(exc.errno))
    return 'ok'


def write_private(path, text):
    fd = os.open(path, os.O_WRONLY | os.O_CREAT | os.O_EXCL | os.O_NOFOLLOW, 0o600)
    with open(fd, 'w') as file:
        file.write(text)


def relay_conf(keep, launcher_sha, booking_sha):
    return (f'ttest-cadr-relay 2\nlocal {LOCAL} {PORTS[0]} {PORTS[1]}\ndevice lo\nbridge {BRIDGE[0]} {BRIDGE[1]}\n'
            f'launcher {keep}/launcher.py {launcher_sha}\nbooking {keep}/booking {booking_sha}\nkeep {keep}\n')


def embedded_dispatcher(helper):
    found = set(re.findall(rb'/nix/store/[a-z0-9]{32}-e2e-dispatch\.py', Path(helper).read_bytes()))
    require(len(found) == 1, 'helper embeds one dispatcher')
    return found.pop().decode()


def children(pid):
    try:
        return [int(c) for task in Path(f'/proc/{pid}/task').iterdir() for c in (task / 'children').read_text().split()]
    except (FileNotFoundError, ProcessLookupError):
        return []


def comm(pid):
    return Path(f'/proc/{pid}/comm').read_text().strip()


def name(pid):
    try:
        return comm(pid)
    except (FileNotFoundError, ProcessLookupError):
        return 'exited'


def parent(pid):
    return int(Path(f'/proc/{pid}/stat').read_text().rsplit(')', 1)[1].split()[1])


def descendants(pid):
    found, pending = set(), [pid]
    while pending:
        for child in children(pending.pop()):
            if child not in found:
                found.add(child)
                pending.append(child)
    return found


def within(path, user):
    fd = os.open(path, os.O_RDONLY | os.O_CLOEXEC)
    try:
        while not os.path.samestat(os.fstat(fd), user):
            try:
                upper = fcntl.ioctl(fd, NS_GET_PARENT)
            except PermissionError:
                return False
            os.close(fd)
            fd = upper
        return True
    finally:
        os.close(fd)


def members(supervisor=None):
    user, net = os.stat('/proc/self/ns/user'), os.stat('/proc/self/ns/net')
    found = descendants(supervisor) if supervisor else set()
    for proc in Path('/proc').iterdir():
        if proc.name.isdecimal():
            try:
                if os.path.samestat((proc / 'ns/net').stat(), net) or within(proc / 'ns/user', user):
                    found.add(int(proc.name))
            except (FileNotFoundError, PermissionError, ProcessLookupError):
                continue
    return found


def exact_processes(expected, when, supervisor=None, timeout=0):
    deadline = time.monotonic() + timeout
    while True:
        found = members(supervisor)
        if found == expected:
            return len(found)
        if time.monotonic() >= deadline:
            require(found <= expected, f'unexpected process {when}: ' + ', '.join(sorted(map(name, found - expected))))
            raise ValueError(f'missing process {when}: ' + ', '.join(sorted(map(name, expected - found))))
        time.sleep(.05)


def status_fields(pid):
    return dict(line.split(':', 1) for line in Path(f'/proc/{pid}/status').read_text().splitlines())


def descriptors(pid):
    found = {}
    for fd in Path(f'/proc/{pid}/fd').iterdir():
        try:
            found[int(fd.name)] = (os.readlink(fd), os.stat(fd))
        except FileNotFoundError:
            continue
    return found


socket_inodes = runpy.run_path(str(HERE.with_name('e2e-cadr.py')))['held_sockets']


def unix_table():
    return {int(line.split()[6]) for line in Path('/proc/net/unix').read_text().splitlines()[1:]}


def unix_types():
    return {int(fields[6]): fields[4] for fields in map(str.split, Path('/proc/net/unix').read_text().splitlines()[1:])}


def access_mode(pid, fd):
    flags = next(line for line in Path(f'/proc/{pid}/fdinfo/{fd}').read_text().splitlines() if line.startswith('flags:'))
    return int(flags.split()[1], 8) & os.O_ACCMODE


def udp_table():
    rows = {}
    for line in Path('/proc/net/udp').read_text().splitlines()[1:]:
        fields = line.split()
        rows[int(fields[9])] = (fields[1], fields[2])
    return rows


def hex_endpoint(address, port):
    return f'{socket.inet_aton(address)[::-1].hex().upper()}:{port:04X}'


def lock_holders():
    lock = Path(f'/tmp/ttest-e2e-displays-{os.getuid()}/acquisition.lock').stat()
    owners = set()
    for line in Path('/proc/locks').read_text().splitlines():
        fields = line.split()
        if fields[1:4] == ['FLOCK', 'ADVISORY', 'WRITE']:
            major, minor, inode = fields[5].split(':')
            if (os.makedev(int(major, 16), int(minor, 16)), int(inode)) == (lock.st_dev, lock.st_ino):
                owners.add(int(fields[4]))
    return owners


class Bridge:
    def __init__(self):
        self.process = subprocess.Popen([sys.executable, '-IB', HERE, 'bridge'], stdin=subprocess.PIPE,
                                        stdout=subprocess.PIPE, text=True)
        require(self.ask('ping') == {'ok': True}, 'fake bridge start')

    def ask(self, request):
        self.process.stdin.write(request + '\n')
        self.process.stdin.flush()
        require(select.select([self.process.stdout], [], [], 10)[0], 'fake bridge reply')
        return json.loads(self.process.stdout.readline())

    def close(self):
        self.process.stdin.close()
        self.process.wait(timeout=10)


def serve_bridge():
    def bound(address):
        sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
        sock.bind(address)
        return sock
    echo, decoys = bound(BRIDGE), [bound(address) for address in DECOYS]
    log = {'echo': [], 'decoys': [[], []]}
    while True:
        for ready in select.select([sys.stdin, echo, *decoys], [], [])[0]:
            if ready is sys.stdin:
                words = sys.stdin.readline().split()
                if not words:
                    return
                reply = {'ok': True}
                if words[0] == 'spoof':
                    for decoy in decoys:
                        for port in PORTS:
                            decoy.sendto(b'spoof', (LOCAL, port))
                elif words[0] == 'rebind':
                    reply = {'rebind': []}
                    for port in PORTS:
                        with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as sock:
                            reply['rebind'].append(errname(lambda: sock.bind((LOCAL, port))))
                elif words[0] == 'plant':
                    decoys[1].sendto(b'planted', (LOCAL, PORTS[int(words[1])]))
                elif words[0] == 'report':
                    reply = log
                print(json.dumps(reply), flush=True)
            else:
                data, source = ready.recvfrom(4096)
                entry = [source[0], source[1], data.hex()]
                if ready is echo:
                    log['echo'].append(entry)
                    echo.sendto(data, source)
                else:
                    log['decoys'][decoys.index(ready)].append(entry)


class Lease:
    def __init__(self, generation, config):
        status_read, status_write = os.pipe()
        inner_in, request = os.pipe()
        reply, inner_out = os.pipe()
        self.status = status_read
        args = [HELPER, '--net-mode', 'cadr-udp', '--role', 'canary', '--generation', generation,
                '--status-fd', str(status_write)]
        try:
            if config is not None:
                plan = {str(fd): [s.st_dev, s.st_ino] for fd, s in ((0, os.fstat(inner_in)), (1, os.fstat(inner_out)),
                                                                   (2, os.fstat(2)))}
                os.write(request, (json.dumps(dict(config, descriptors=plan)) + '\n').encode())
            self.process = subprocess.Popen(args, stdin=inner_in, stdout=inner_out, pass_fds=(status_write,), cwd='/')
        finally:
            for fd in (inner_in, inner_out, status_write):
                os.close(fd)
        self.request = open(request, 'w')
        self.reply = open(reply)
        self.records = ''

    def read_line(self, timeout):
        if not select.select([self.reply], [], [], timeout)[0]:
            return None
        return self.reply.readline()

    def drain_status(self):
        while self.status is not None and select.select([self.status], [], [], 0)[0]:
            chunk = os.read(self.status, 65536)
            if not chunk:
                break
            self.records += chunk.decode()
        return self.records.splitlines()

    def down(self):
        for line in self.drain_status():
            if line.startswith('down '):
                fields = dict(word.split('=', 1) for word in line.split()[1:])
                return f"{fields['reason']} value={fields.get('value', '')}"
        return None

    def ask(self, request, timeout=60):
        self.request.write(request + '\n')
        self.request.flush()
        line = self.read_line(timeout)
        require(line, f'launcher did not answer {request}')
        return json.loads(line)

    def close(self, timeout=20):
        try:
            self.request.close()
        except BrokenPipeError:
            pass
        try:
            code = self.process.wait(timeout=timeout)
        finally:
            if self.process.poll() is None:
                self.process.kill()
                self.process.wait()
        until(lambda: self.status_eof(), 10, 'status pipe stays open after teardown')
        os.set_blocking(self.reply.fileno(), False)
        try:
            self.leftover = self.reply.read() or ''
        except BlockingIOError:
            self.leftover = ''
        self.reply.close()
        os.close(self.status)
        self.status = None
        return code

    def status_eof(self):
        if not select.select([self.status], [], [], 0)[0]:
            return False
        chunk = os.read(self.status, 65536)
        self.records += chunk.decode()
        return not chunk


def status_counts(records, drained):
    require(records and records[0] == 'ready class=synthetic', 'ready record')
    final = {}
    for line in records[1:]:
        require(line.startswith('count '), f'status record {line.split()[0]}')
        fields = dict(word.split('=', 1) for word in line.split()[1:])
        flow = fields.pop('flow')
        final[flow] = {k: int(v) for k, v in fields.items()}
    for flow in FLOWS:
        require(final.get(flow) == {'forwarded': 1, 'drained': drained.get(flow, 0), 'empty': 0, 'error': 0},
                f'status counts {flow}')
    return final


def lease_processes(helper, inner):
    found = children(helper)
    relays = [pid for pid in found if comm(pid) == RELAY]
    require(sorted(found) == sorted([inner, *relays]) and len(relays) == 1, 'helper children')
    pumps = children(relays[0])
    require(len(pumps) == 4 and all(comm(pid) == 'ttest-cadr-pump' for pid in pumps), 'pump processes')
    return relays[0], pumps


def relay_confinement(helper, relay, pumps, inner_inodes, status):
    host_rows, unix = udp_table(), unix_table()
    pump_pipes = set()
    lock = Path(f'/tmp/ttest-e2e-displays-{os.getuid()}/acquisition.lock').stat()
    lease = Path(os.environ['NAMESPACE']).stat()
    for pid in (relay, *pumps):
        fields = status_fields(pid)
        require(fields['Seccomp'].strip() == '2' and fields['NoNewPrivs'].strip() == '1', 'seccomp filter mode')
        require(all(int(fields[k], 16) == 0 for k in ('CapInh', 'CapPrm', 'CapEff', 'CapAmb')), 'relay capabilities')
    for pid in pumps:
        held = descriptors(pid)
        require(len(held) == 3, 'pump descriptor count')
        kinds = sorted('socket' if t.startswith('socket:[') else 'pipe' if t.startswith('pipe:[') else 'other'
                       for t, _ in held.values())
        require(kinds == ['pipe', 'socket', 'socket'], 'pump descriptor kinds')
        inodes = socket_inodes(pid)
        require(len(inodes & set(host_rows)) == 1 and len(inodes & set(inner_inodes)) == 1, 'pump socket pair')
        pump_pipes |= {target for target, _ in held.values() if target.startswith('pipe:[')}
    held = descriptors(relay)
    sockets = socket_inodes(relay)
    pipes = {fd: target for fd, (target, _) in held.items() if target.startswith('pipe:[')}
    status_pipe = f'pipe:[{os.fstat(status).st_ino}]'
    require(len(held) == 6 and len(sockets) == 1 and len(pipes) == 5, 'relay descriptor set')
    require(len(pump_pipes) == 4 and sorted(pipes.values()) == sorted([status_pipe, *pump_pipes]), 'relay pipes')
    require(all(access_mode(relay, fd) == (os.O_WRONLY if target == status_pipe else os.O_RDONLY)
                for fd, target in pipes.items()), 'relay pipe directions')
    require(sockets <= unix and unix_types()[next(iter(sockets))] == '0005' and not sockets & socket_inodes(helper),
            'relay sockets')
    for target, info in held.values():
        require(not stat.S_ISDIR(info.st_mode) and not os.path.samestat(info, lock) and not os.path.samestat(info, lease),
                'relay holds a lease descriptor')


def host_sockets(pumps):
    rows = udp_table()
    owned = sorted(rows[inode] for pid in pumps for inode in socket_inodes(pid) if inode in rows)
    expected = sorted((hex_endpoint(LOCAL, port), hex_endpoint(*BRIDGE)) for port in PORTS for _ in (0, 1))
    require(owned == expected, 'host socket rows')
    route = json.loads(subprocess.check_output([IP, '-j', 'route', 'get', BRIDGE[0], 'from', LOCAL]))
    require(len(route) == 1 and route[0]['dev'] == 'lo', 'route lookup device')


def no_inet(pids):
    unix = unix_table()
    for pid in pids:
        require(socket_inodes(pid) <= unix, 'INET socket outside the relay')


def bridge_log(bridge, nonces, clean):
    log = bridge.ask('report')
    expected = sorted([LOCAL, port, nonce.encode().hex()] for port, nonce in zip(PORTS, nonces))
    require(sorted(log['echo']) == expected, 'bridge saw other datagrams')
    require(log['decoys'] == [[], []] or not clean, 'decoy received a datagram')
    return log


def consumed(private, generation):
    require(not (private / 'arm' / generation).exists(), 'arm record not consumed')
    require((private / 'spent' / generation).is_file(), 'generation not in spent')


def arm(private, generation, booking_sha, role='canary'):
    write_private(private / 'arm' / generation,
                  f'ttest-cadr-arm 1\ngeneration {generation}\nrole {role}\nbooking {booking_sha}\n'
                  f'expires {int(time.time()) + 600}\n')


def generation(label):
    return f'host-{label}-{os.urandom(4).hex()}'


def snapshot(path):
    return (path.stat().st_ino, path.read_bytes()) if path.exists() else None


def refused(private, name, code, label):
    files = (private / 'arm' / name, private / 'spent' / name)
    before = [snapshot(path) for path in files]
    lease = Lease(name, None)
    status = lease.close()
    require(status == code and before == [snapshot(path) for path in files] and not lease.leftover,
            f'{label} not refused')
    return status


class Gate:
    def __init__(self, scratch, fresh=True):
        self.scratch = scratch
        self.home = scratch / 'home'
        self.keep = scratch / 'keep'
        self.private = self.home / '.local/state/ttest-mc'
        require(Path(pwd.getpwuid(os.getuid()).pw_dir) == self.home, 'passwd home is not the scratch home')
        if fresh:
            require(not os.path.lexists(self.private), 'existing relay configuration directory')
            (self.home / '.local/state').mkdir(parents=True)
            for path in (self.private, self.private / 'arm', self.private / 'spent'):
                path.mkdir(mode=0o700)
        else:
            require(self.private.is_dir() and not self.private.is_symlink(), 'missing scratch relay configuration')
        self.launcher_sha = digest(self.keep / 'launcher.py')
        self.booking_sha = digest(self.keep / 'booking')
        self.conf = self.private / 'relay.conf'
        self.set_conf(self.launcher_sha, self.booking_sha)
        self.helper = shutil.which(HELPER)
        self.dispatch = embedded_dispatcher(self.helper)
        self.supervisor, self.base = None, set()
        gateways = json.loads(subprocess.check_output([IP, '-j', '-4', 'route', 'show', 'default']))
        self.gateways = sorted({r['gateway'] for r in gateways if 'gateway' in r})

    def supervise(self, bridge):
        dispatcher, supervisor = int(os.environ['TTEST_DISPATCH_PID']), os.getppid()
        require(Path(os.readlink(f'/proc/{supervisor}/exe')).name == SUPERVISOR and parent(supervisor) == dispatcher,
                'leg supervisor')
        self.supervisor = supervisor
        self.base = {dispatcher, supervisor, os.getpid(), bridge.process.pid}

    def at_ready(self, lease, ready, relay, pumps):
        return exact_processes(self.base | {lease.process.pid, ready['pid'], relay, *pumps}, 'at ready', self.supervisor)

    def settled(self):
        return exact_processes(self.base, 'after lease close', self.supervisor, 5)

    def refused(self, name, code, label):
        status = refused(self.private, name, code, label)
        self.settled()
        return status

    def set_conf(self, launcher_sha, booking_sha):
        if self.conf.exists():
            self.conf.unlink()
        write_private(self.conf, relay_conf(self.keep, launcher_sha, booking_sha))

    def config(self, name, surrogate=False):
        return {'generation': name, 'booking': str(self.keep / 'booking'), 'booking-sha256': self.booking_sha,
                'dispatch': self.dispatch, 'gateways': self.gateways, 'private': str(self.private),
                'outer-pts': os.stat('/dev/pts').st_dev,
                'absent-devices': runpy.run_path(str(HERE.with_name('e2e-device-view.py')))['absent_targets'](),
                'keeps': [str(self.keep)], 'sentinel': 'absent-host.cadr.invalid', 'bridge': list(BRIDGE),
                'host-ports': list(PORTS), 'nonce': {'u': os.urandom(8).hex(), 't': os.urandom(8).hex()},
                'surrogate': surrogate}

    def start(self, label, surrogate=False):
        name = generation(label)
        arm(self.private, name, self.booking_sha)
        config = self.config(name, surrogate)
        return name, config, Lease(name, config)

    def await_ready(self, lease):
        line = lease.read_line(60)
        if not line:
            down = lease.down()
            require(down is None, f'relay down: {down}')
            raise ValueError('inner acceptance did not finish')
        return json.loads(line)

    def cross_mode(self, bridge):
        spec = importlib.util.spec_from_file_location('genera_gate', GENERA)
        genera = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(genera)
        os.environ['TTEST_ROUTE_LOOKUPS'] = ' '.join(self.gateways)
        self.conf.chmod(0)
        try:
            genera.exercise('closed', [], (bridge.process.pid,))
            genera.exercise('genera-tap', ['--tap', 'tun0', '--keep-ro', str(GENERA.parent)], (bridge.process.pid,))
        finally:
            self.conf.chmod(0o600)
        self.settled()
        return {'closed': 'passed with relay.conf mode 0000', 'genera-tap': 'passed with relay.conf mode 0000'}

    def admission(self):
        results = {}
        name = generation('no-arm')
        results['argv-alone'] = self.refused(name, 69, 'argv alone')
        name = generation('conf-mode')
        arm(self.private, name, self.booking_sha)
        self.conf.chmod(0o640)
        try:
            results['relay-conf-0640'] = self.refused(name, 70, 'relay.conf mode 0640')
        finally:
            self.conf.chmod(0o600)
        (self.private / 'arm' / name).unlink()
        return results

    def positive(self, bridge, plant=False):
        name, config, lease = self.start('positive')
        namespace = Path(os.environ['NAMESPACE'])
        before = set(os.listdir(namespace))
        drained = {}
        try:
            if plant:
                drained = self.plant(lease, bridge)
            ready = self.await_ready(lease)
            inner = ready['pid']
            relay, pumps = lease_processes(lease.process.pid, inner)
            require(set(os.listdir(namespace)) == before | {f'netns-{lease.process.pid}.sock'}, 'lease directory')
            relay_confinement(lease.process.pid, relay, pumps, ready['relay-inodes'], lease.status)
            host_sockets(pumps)
            no_inet([int(os.environ['TTEST_DISPATCH_PID']), os.getppid(), os.getpid(), lease.process.pid, relay])
            processes = self.at_ready(lease, ready, relay, pumps)
            bridge.ask('spoof')
            rebind = bridge.ask('rebind')['rebind']
            require(rebind == ['EADDRINUSE', 'EADDRINUSE'], 'second host bind')
            echo = lease.ask('echo')
            log = bridge_log(bridge, (config['nonce']['u'], config['nonce']['t']), True)
            lease.request.write('done\n')
            lease.request.flush()
            code = lease.close()
            require(code == 0, 'helper teardown')
            counts = status_counts(lease.records.splitlines(), drained)
        except ValueError as error:
            down = lease.down()
            if down:
                raise ValueError(f'relay down: {down}') from error
            raise
        finally:
            if lease.process.poll() is None:
                lease.process.kill()
                lease.process.wait()
        require(set(os.listdir(namespace)) == before, 'lease directory after teardown')
        consumed(self.private, name)
        return name, {'echo': echo, 'counts': counts, 'second-host-bind': rebind, 'bridge': log,
                      'processes': {'at-ready': processes, 'after-close': self.settled()}}

    def plant(self, lease, bridge):
        planted = set()
        deadline = time.monotonic() + 30
        while len(planted) < 2:
            require(time.monotonic() < deadline, 'relay never paused')
            relays = [pid for pid in children(lease.process.pid) if comm(pid) == RELAY]
            if relays and status_fields(relays[0])['State'].split()[0] in ('T', 't'):
                rows = udp_table().values()
                for index, port in enumerate(PORTS):
                    if index not in planted and (hex_endpoint(LOCAL, port), '00000000:0000') in rows:
                        bridge.ask(f'plant {index}')
                        planted.add(index)
                os.kill(relays[0], signal.SIGCONT)
            time.sleep(.02)
        return {'u-in': 1, 't-in': 1}

    def replay(self, name):
        results = {'replay': self.refused(name, 69, 'replay of a spent generation')}
        arm(self.private, name, self.booking_sha)
        results['reissued'] = self.refused(name, 70, 'reissued spent generation')
        (self.private / 'arm' / name).unlink()
        return results

    def mismatch(self):
        results = {}
        for label in ('launcher.py', 'booking'):
            path = self.keep / label
            original = path.read_bytes()
            path.write_bytes(original[:-1] + bytes([original[-1] ^ 1]))
            try:
                name, _, lease = self.start(f'{label.split(".")[0]}-digest')
                require(lease.read_line(60) == '', f'{label} digest mismatch ran the launcher')
                code = lease.close()
                require(code == 70 and not any(r.startswith('down ') for r in lease.records.splitlines()),
                        f'{label} digest mismatch exit')
                consumed(self.private, name)
                self.settled()
                results[label] = code
            finally:
                path.write_bytes(original)
        require(digest(self.keep / 'launcher.py') == self.launcher_sha and digest(self.keep / 'booking') == self.booking_sha,
                'pinned files restored')
        return results

    def pump_kill(self):
        name, _, lease = self.start('pump-kill')
        try:
            ready = self.await_ready(lease)
            relay, pumps = lease_processes(lease.process.pid, ready['pid'])
            self.at_ready(lease, ready, relay, pumps)
            os.kill(pumps[0], signal.SIGKILL)
            code = lease.process.wait(timeout=15)
            lease.close()
        finally:
            if lease.process.poll() is None:
                lease.process.kill()
                lease.process.wait()
        require(code == 70, 'pump death did not end the lease')
        require(lease.down() and lease.down().startswith('pump-signal value=9'), 'pump death record')
        require(not Path(f"/proc/{ready['pid']}").exists(), 'launcher survived pump death')
        consumed(self.private, name)
        self.settled()
        return {'exit': code, 'down': lease.down()}

    def kill_after_ready(self, target, bridge):
        name, _, lease = self.start(f'kill-{target}')
        held = []
        try:
            ready = self.await_ready(lease)
            relay, pumps = lease_processes(lease.process.pid, ready['pid'])
            self.at_ready(lease, ready, relay, pumps)
            for pid in (relay, *pumps, ready['pid']):
                held.append(os.pidfd_open(pid))
            os.kill(relay if target == 'relay' else lease.process.pid, signal.SIGKILL)
            deadline = time.monotonic() + 5
            while len(select.select(held, [], [], 0)[0]) != len(held) or bridge.ask('rebind')['rebind'] != ['ok', 'ok']:
                require(time.monotonic() < deadline, f'{target} kill left live lease resources')
                time.sleep(.02)
            code = lease.close()
            require(code == (70 if target == 'relay' else -signal.SIGKILL), f'{target} kill exit')
            consumed(self.private, name)
            self.settled()
            return {'exit': code, 'dead': len(held), 'ports-free': True}
        finally:
            for fd in held:
                try:
                    signal.pidfd_send_signal(fd, signal.SIGKILL)
                except ProcessLookupError:
                    pass
                finally:
                    os.close(fd)
            if lease.process.poll() is None:
                lease.process.kill()
                lease.process.wait()

    def relay_killed_before_ready(self):
        name, _, lease = self.start('relay-killed')
        deadline = time.monotonic() + 30
        while True:
            require(time.monotonic() < deadline, 'relay never paused')
            relays = [pid for pid in children(lease.process.pid) if comm(pid) == RELAY]
            if relays and status_fields(relays[0])['State'].split()[0] in ('T', 't'):
                os.kill(relays[0], signal.SIGKILL)
                break
            time.sleep(.02)
        require(lease.read_line(30) == '', 'launcher ran without a relay')
        code = lease.close()
        require(code == 70, 'relay death before ready')
        consumed(self.private, name)
        self.settled()
        return {'exit': code}


def leases(scratch):
    gate = Gate(scratch)
    bridge = Bridge()
    report = {'helper-sha256': digest(gate.helper)}
    try:
        gate.supervise(bridge)
        report['base-processes'] = gate.settled()
        report['admission'] = gate.admission()
        if os.environ.get(PLANT) == '1':
            _, report['planted'] = gate.positive(bridge, plant=True)
            report['relay-killed-before-ready'] = gate.relay_killed_before_ready()
        else:
            report['cross-mode'] = gate.cross_mode(bridge)
            name, report['lease'] = gate.positive(bridge)
            report['arming'] = gate.replay(name)
            report['digest-mismatch'] = gate.mismatch()
            report['pump-kill'] = gate.pump_kill()
            for target in ('relay', 'helper'):
                report[f'{target}-kill-after-ready'] = gate.kill_after_ready(target, bridge)
    finally:
        bridge.close()
    print(json.dumps(report))


def kill_inside(scratch):
    gate = Gate(scratch, fresh=False)
    bridge = Bridge()
    name, _, lease = gate.start('dispatcher-kill', surrogate=True)
    ready = gate.await_ready(lease)
    relay, pumps = lease_processes(lease.process.pid, ready['pid'])
    print(json.dumps({'pids': [os.getppid(), os.getpid(), lease.process.pid, relay, *pumps, ready['pid'],
                               ready['surrogate'], bridge.process.pid],
                      'dispatcher': int(os.environ['TTEST_DISPATCH_PID']), 'net': ready['net'],
                      'namespace': os.environ['NAMESPACE'], 'generation': name}), flush=True)
    time.sleep(600)


def enter_wrapper(scratch):
    uid, gid = os.getuid(), os.getgid()
    os.unshare(os.CLONE_NEWUSER | os.CLONE_NEWNS | os.CLONE_NEWNET)
    for name, text in (('setgroups', 'deny'), ('uid_map', f'{uid} {uid} 1\n'), ('gid_map', f'{gid} {gid} 1\n')):
        fd = os.open(f'/proc/self/{name}', os.O_WRONLY)
        try:
            os.write(fd, text.encode())
        finally:
            os.close(fd)
    require(socket.if_nameindex() == [(1, 'lo')], 'wrapper has a non-loopback interface')
    with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as control:
        siocgifflags, siocsifflags, iff_up = 0x8913, 0x8914, 1
        request = struct.pack('16sh22x', b'lo', 0)
        _, flags = struct.unpack('16sh22x', fcntl.ioctl(control, siocgifflags, request))
        fcntl.ioctl(control, siocsifflags, struct.pack('16sh22x', b'lo', flags | iff_up))
    libc = ctypes.CDLL(None, use_errno=True)

    def mount(source, target, kind, flags, data):
        if libc.mount(source, target, kind, ctypes.c_ulong(flags), data):
            code = ctypes.get_errno()
            raise OSError(code, os.strerror(code), target)
    mount(None, b'/', None, MS_REC | MS_PRIVATE, None)
    mount(os.fsencode(scratch / 'passwd'), b'/etc/passwd', None, MS_BIND, None)
    ms_remount, ms_rdonly, ms_noexec = 32, 1, 8
    mount(None, b'/etc/passwd', None, MS_BIND | ms_remount | ms_rdonly | MS_NOSUID | MS_NODEV | ms_noexec, None)
    if os.path.isdir('/run/nscd'):
        mount(b'ttest-cadr-nscd', b'/run/nscd', b'tmpfs', MS_NOSUID | MS_NODEV, b'mode=0755')


def wrapped(scratch, mode, **kwargs):
    return subprocess.Popen([sys.executable, '-I', DISPATCH, '--runners', '1', '--', sys.executable, '-IB', HERE,
                             mode, scratch], **kwargs)


def kill_leg(scratch):
    job = wrapped(scratch, 'kill-inside', stdout=subprocess.PIPE, text=True)
    try:
        require(select.select([job.stdout], [], [], 180)[0], 'kill leg readiness')
        line = job.stdout.readline()
        require(line, 'kill leg did not start')
        lease = json.loads(line)
        require(lease['dispatcher'] == job.pid, 'dispatcher identity')
        job.kill()
        require(job.wait(timeout=10) == -signal.SIGKILL, 'dispatcher kill')
        namespace = Path(lease['namespace'])

        def clean():
            if any(Path(f'/proc/{pid}').exists() for pid in lease['pids']):
                return False
            for proc in Path('/proc').iterdir():
                if proc.name.isdecimal():
                    try:
                        info = (proc / 'ns/net').stat()
                    except (FileNotFoundError, PermissionError, ProcessLookupError):
                        continue
                    if [info.st_dev, info.st_ino] == lease['net']:
                        return False
            bound = {row[0] for row in udp_table().values()}
            return (not bound & {hex_endpoint(LOCAL, port) for port in PORTS} and not lock_holders()
                    and (not namespace.exists() or not any(namespace.iterdir())))
        until(clean, 20, 'dispatcher kill left lease resources')
        if namespace.exists():
            namespace.rmdir()
        require((scratch / 'home/.local/state/ttest-mc/spent' / lease['generation']).is_file(), 'kill leg generation')
        return {'killed': job.pid, 'processes': len(lease['pids']), 'ports-free': True, 'lock-released': True,
                'namespace-empty': True}
    finally:
        if job.poll() is None:
            job.kill()
            job.wait()


def ipv4(packet):
    require(len(packet) >= 20 and packet[0] >> 4 == 4, 'invalid captured IPv4 header')
    offset = (packet[0] & 15) * 4
    require(not int.from_bytes(packet[6:8], 'big') & 0x3fff and 20 <= offset <= len(packet)
            and int.from_bytes(packet[2:4], 'big') == len(packet), 'fragmented or truncated IPv4 packet')
    return packet[9], socket.inet_ntoa(packet[12:16]), socket.inet_ntoa(packet[16:20]), packet[offset:]


def udp(source, destination, body):
    require(len(body) >= 8, 'truncated UDP header')
    sport, dport, length = struct.unpack_from('!HHH', body)
    require(length == len(body), 'captured UDP length')
    return (source, sport), (destination, dport), body[8:]


def outer_key(packet):
    protocol, source, destination, body = ipv4(packet)
    if protocol == socket.IPPROTO_UDP:
        return 'udp', udp(source, destination, body)
    if protocol == socket.IPPROTO_ICMP and len(body) > 8 and body[:2] == b'\x03\x03':
        quoted, inner_source, inner_destination, inner = ipv4(body[8:])
        if quoted == socket.IPPROTO_UDP:
            return 'port-unreachable', (source, destination, udp(inner_source, inner_destination, inner))
    return protocol, packet


def expected_outer(lease, plant):
    expected = Counter()
    if lease is None:
        return expected
    for ip, port, nonce in lease['bridge']['echo']:
        local = (ip, port)
        expected['udp', (local, BRIDGE, bytes.fromhex(nonce))] += 1
        expected['udp', (BRIDGE, local, bytes.fromhex(nonce))] += 1
        for decoy in DECOYS:
            expected['udp', (decoy, local, b'spoof')] += 1
            expected['port-unreachable', (local[0], decoy[0], (decoy, local, b'spoof'))] += 1
        if plant:
            expected['udp', (DECOYS[1], local, b'planted')] += 1
    return expected


def check_frames(frames, expected):
    unexpected = {'udp': 'unexpected outer UDP datagram', 'port-unreachable': 'unexpected outer ICMP message',
                  socket.IPPROTO_ICMP: 'unexpected outer ICMP message'}
    remaining = {kind: Counter(expected) for kind in (PACKET_HOST, PACKET_OUTGOING)}
    for packet, protocol, kind in frames:
        require(kind in remaining, 'unexpected captured frame direction')
        require(protocol != ETH_P_IPV6, 'outer IPv6 frame')
        require(protocol == ETH_P_IP, f'unexpected outer frame type {protocol:#06x}')
        key = outer_key(packet)
        require(remaining[kind][key] > 0, unexpected.get(key[0], f'unexpected outer IPv4 protocol {key[0]}'))
        remaining[kind][key] -= 1
    require(not any(any(left.values()) for left in remaining.values()), 'incomplete outer capture')
    return sum(kind == PACKET_HOST for _, _, kind in frames)


def capture_outer(capture, lease=None, plant=False):
    frames = []
    while select.select([capture], [], [], 0)[0]:
        packet, (_, protocol, kind, _, _) = capture.recvfrom(65535)
        frames.append((packet, protocol, kind))
    sol_packet, packet_statistics = 263, 6
    _, dropped = struct.unpack('II', capture.getsockopt(sol_packet, packet_statistics, 8))
    require(not dropped, 'outer capture dropped frames')
    return check_frames(frames, expected_outer(lease, plant))


def candidate(scratch):
    scratch = scratch.resolve()
    require(not scratch.exists(), 'scratch directory already exists')
    require(ROOT not in scratch.parents and Path('/tmp') in scratch.parents, 'scratch must be under /tmp and outside the worktree')
    helper = shutil.which(HELPER)
    require(helper is not None, f'{HELPER} not on PATH')
    entry = pwd.getpwuid(os.getuid())
    scratch.mkdir(mode=0o700, parents=True)
    home, keep = scratch / 'home', scratch / 'keep'
    home.mkdir(mode=0o700)
    keep.mkdir(mode=0o700)
    (keep / 'launcher.py').write_bytes(HERE.with_name('e2e-device-view.py').read_bytes() + b'\n' + LAUNCHER.read_bytes())
    (keep / 'booking').write_bytes(b'synthetic booking ' + os.urandom(16).hex().encode() + b'\n')
    passwd = [entry.pw_name, 'x', str(entry.pw_uid), str(entry.pw_gid), '', str(home), entry.pw_shell]
    (scratch / 'passwd').write_text(':'.join(passwd) + '\n')
    report = {}
    enter_wrapper(scratch)
    plant = os.environ.get(PLANT) == '1'
    with socket.socket(socket.AF_PACKET, socket.SOCK_DGRAM, socket.htons(ETH_P_ALL)) as capture:
        capture.bind(('lo', ETH_P_ALL))
        job = wrapped(scratch, 'leases', stdout=subprocess.PIPE, text=True)
        out, _ = job.communicate(timeout=900)
        require(job.returncode == 0, 'CADR lease leg')
        report['leases'] = json.loads(out.strip().splitlines()[-1])
        require(report['leases']['helper-sha256'] == digest(helper), 'helper changed during the gate')
        lease = report['leases']['planted' if plant else 'lease']
        report['outer-frame-count'] = capture_outer(capture, lease, plant)
        report['wrapper-processes'] = exact_processes({os.getpid()}, 'after the lease leg', timeout=5)
        if not plant:
            report['dispatcher-kill'] = kill_leg(scratch)
            report['dispatcher-kill']['outer-frame-count'] = capture_outer(capture)
            report['dispatcher-kill']['wrapper-processes'] = exact_processes({os.getpid()}, 'after the dispatcher kill',
                                                                             timeout=5)
    report.update({'cadr-udp': True, 'helper-sha256': digest(helper)})
    print(json.dumps(report))


if __name__ == '__main__':
    if sys.argv[1:2] == ['--candidate'] and len(sys.argv) == 3:
        candidate(Path(sys.argv[2]))
    elif sys.argv[1:2] == ['leases'] and len(sys.argv) == 3:
        leases(Path(sys.argv[2]))
    elif sys.argv[1:2] == ['kill-inside'] and len(sys.argv) == 3:
        kill_inside(Path(sys.argv[2]))
    elif sys.argv[1:] == ['bridge']:
        serve_bridge()
    else:
        sys.exit(64)
