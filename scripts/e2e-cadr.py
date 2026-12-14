from collections import Counter
import errno
import hashlib
import json
import os
from pathlib import Path
import pwd
import re
import resource
import runpy
import select
import socket
import stat
import struct
import subprocess
import sys
import threading
import time


HERE = Path(globals().get('__file__') or sys.argv[0]).resolve().parent
DISPATCH_DIGEST = '71c3fe9a81ffa23a41a3dab4b253a9498184fe4a4ade2581eeaa5e357f3d35b4'
VAULT = Path('/dev/shm')
ENV = {'NAMESPACE', 'TTEST_DISPATCH_PID', 'TTEST_DISPATCH_DIR_FD', 'TTEST_QMP_SOCKET', 'TTEST_VAULT', 'LC_ALL'}
R_U, R_T, C_U, C_T, G_U, L_U = range(21100, 21106)
FIRST_SIGHT = 30
X_EXIT_WINDOW = 30
SAMPLE_ATTEMPTS = 5
LEAVE = 30
ROLES = ('probe', 'canary', 'acceptance', 'ladder')
PROGRAMS = {'probe': set(), 'acceptance': {'core'},
            'ladder': {'core', 'xvfb', 'xinput', 'xdotool', 'import', 'cell', 'readelf', 'glx'}}
PROGRAMS['canary'] = PROGRAMS['ladder']
LOG_LIMIT = 16 << 20
MESSAGES = (('permission', re.compile(rb'permission denied|operation not permitted|eacces|eperm', re.I)),
            ('display', re.compile(rb'sdl|x11|display|video|window', re.I)),
            ('disk', re.compile(rb'disk|t-300|image', re.I)))


def require(ok):
    if not ok:
        raise ValueError('CADR launch refused')


class Refusal(Exception):
    def __init__(self, reason, evidence=None, predicate='none'):
        super().__init__(reason)
        self.reason = reason
        self.evidence = {} if evidence is None else evidence
        self.predicate = predicate if reason == 'containment' else 'none'


def refuse(ok, reason, predicate='none'):
    if not ok:
        raise Refusal(reason, predicate=predicate)


def contain(ok, predicate):
    refuse(ok, 'containment', predicate)


def unique(pairs):
    result = dict(pairs)
    require(len(result) == len(pairs))
    return result


def digest(path):
    fd = os.open(path, os.O_RDONLY | os.O_NOFOLLOW | os.O_NONBLOCK)
    with os.fdopen(fd, 'rb') as stream:
        require(stat.S_ISREG(os.fstat(fd).st_mode))
        return hashlib.file_digest(stream, 'sha256').hexdigest()


def check_dispatch(script):
    data = script.read_bytes()
    require(hashlib.sha256(data).hexdigest() == DISPATCH_DIGEST)
    runner = "import sys;sys.argv[:]=['dispatch','--check-netns'];exec(compile(sys.stdin.buffer.read(),'dispatch','exec'))"
    subprocess.run([sys.executable, '-IB', '-c', runner], input=data, stdout=subprocess.DEVNULL,
                   stderr=subprocess.DEVNULL, timeout=35, check=True)


def check_vault():
    require(os.environ.get('TTEST_VAULT') == str(VAULT))
    fd = os.open(VAULT, os.O_PATH | os.O_DIRECTORY | os.O_NOFOLLOW)
    try:
        fields = dict(line.split(':', 1) for line in Path(f'/proc/self/fdinfo/{fd}').read_text().splitlines())
        row, = [row.split() for row in Path('/proc/self/mountinfo').read_text().splitlines()
                if row.split()[0] == fields['mnt_id'].strip()]
        require(row[3:5] == ['/', str(VAULT)] and row[row.index('-') + 1:][:2] == ['tmpfs', 'ttest-vault']
                and 'size=524288k' in row[-1].split(',') and 'rw' in row[5].split(','))
    finally:
        os.close(fd)


def check_state(names, routes, udp, held, status, private):
    require(names == {'lo'} and len(routes.splitlines()) == 1)
    expected = {('0100007F:526C', '0100007F:526E'), ('0100007F:526D', '0100007F:526F')}
    rows = [line.split() for line in udp.splitlines()[1:]]
    require(len(rows) == 2 and {(r[1], r[2]) for r in rows} == expected and
            all(r[3] == '01' and int(r[9]) > 0 and int(r[9]) not in held for r in rows))
    fields = dict(line.split(':', 1) for line in status.splitlines())
    require(all(int(fields[k], 16) == 0 for k in ('CapInh', 'CapPrm', 'CapEff', 'CapBnd', 'CapAmb')) and
            int(fields['NoNewPrivs']) == 1)
    try:
        private.lstat()
    except FileNotFoundError:
        return
    raise ValueError('CADR launch refused')


VANISHED = (FileNotFoundError, ProcessLookupError)


def tasks(pid):
    try:
        return list(Path(f'/proc/{pid}/task').iterdir())
    except VANISHED:
        return []


def descriptors(group):
    for task in group:
        try:
            files = list((task / 'fd').iterdir())
        except VANISHED:
            continue
        for fd in files:
            try:
                yield fd.name, os.readlink(fd)
            except VANISHED:
                continue


def held_sockets(pid='self'):
    return {int(target[8:-1]) for _, target in descriptors(tasks(pid)) if target.startswith('socket:[')}


def preflight(scripts):
    check_dispatch(scripts / 'e2e-dispatch.py')
    check_vault()
    require(set(os.environ) == ENV and os.environ['LC_ALL'] == 'C')
    check_state({name for _, name in socket.if_nameindex()}, Path('/proc/net/route').read_text(),
                Path('/proc/net/udp').read_text(), held_sockets(), Path('/proc/self/status').read_text(),
                Path(pwd.getpwuid(os.getuid()).pw_dir) / '.local/state/ttest-mc')
    require(not Path('/proc/net/if_inet6').read_text().strip() and socket.gethostname() == 'ttest-cadr')
    for table in ('tcp', 'tcp6', 'udp6'):
        require(len(Path('/proc/net', table).read_text().splitlines()) == 1)
    os.umask(0o077)
    resource.setrlimit(resource.RLIMIT_CORE, (0, 0))


LIVE_PROGRAMS = PROGRAMS['ladder'] | {'ip', 'helper'}
LIVE_STEPS = dict(p='probe', a='acceptance', **{f's{i}': 'ladder' for i in range(1, 6)})
ROSTER_SHA = '163a542ecbf4522938f33cc82c0b13c338a05d0ca6a0b78f0af2515a5da8f7f1'


def live_files(root):
    names = {'ttest.asd', 'scripts/e2e-dispatch.py', 'scripts/e2e-device-view.py', 'scripts/e2e-ladder-reader.py',
             'scripts/private_tokens.py', 'scripts/private-values-guard.py', 'tests/private-values-guard.py',
             'tests/script-harnesses.sh', 'scripts/e2e-supervisor.c', 'scripts/e2e-netns.c', 'nix/e2e-netns.nix',
             'scripts/rosters/wave13/mc-booking.org'}
    for pattern in ('scripts/cadr*', 'scripts/e2e-cadr*', 'tests/cadr*', 'nix/cadr*', 'src/**/*.lisp', '.githooks/*'):
        names.update(str(p.relative_to(root)) for p in root.glob(pattern) if p.is_file())
    require(hashlib.sha256('\n'.join(sorted(names)).encode()).hexdigest() == ROSTER_SHA)
    require(all(root / n == (root / n).resolve(strict=True) for n in names))
    return {name: digest(root / name) for name in sorted(names)}


def live_plan(plan, root, role, masked=False):
    require(plan.keys() == {'schema', 'files', 'programs', 'inputs', 'lease', 'keeps', 'gate', 'timing', 'generations'}
            and plan['schema'] == 'ttest-cadr-booking 1' and plan['files'] == live_files(root))
    programs = plan['programs']
    require(programs.keys() == LIVE_PROGRAMS)
    for path, sha in programs.values():
        require(program_digest(path) == sha)
    reader = runpy.run_path(str(root / 'scripts/e2e-ladder-reader.py'))
    require(programs['xdotool'][0] == reader['XDO'] and programs['import'][0] == reader['CAPTURE'])
    require(programs['glx'][0] == runpy.run_path(str(root / 'scripts/cadr-display.py'))['GLX'])
    inputs = plan['inputs']
    require(inputs.keys() == {'directory', 'manifest'} and re.fullmatch('[0-9a-f]{64}', inputs['manifest']))
    keeps = [Path(p) for p in plan['keeps']]
    directory = Path(inputs['directory'])
    if masked and role in ('probe', 'acceptance'):
        try:
            directory.lstat()
        except FileNotFoundError:
            pass
        else:
            raise ValueError('setup inputs visible')
    else:
        require(directory == directory.resolve(strict=True) and directory.is_dir())
    setup = [Path(plan['lease']), root]
    expected = setup + ([directory] if role == 'ladder' else [])
    require(directory.is_absolute() and '..' not in directory.parts and
            all(not directory.is_relative_to(p) and not p.is_relative_to(directory) for p in setup) and keeps == expected and
            all(p == p.resolve(strict=True) and p.is_dir() for p in keeps) and
            all(not a.is_relative_to(b) and not b.is_relative_to(a) for i, a in enumerate(keeps) for b in keeps[:i]))
    require(plan['timing'] == {'boot': 300, 'quiet': 10, 'form': 60, 'ladder': 600} and
            plan['gate'] == {'mode': 'observe', 'broadcast': False, 'rate': 256} and type(plan['gate']['broadcast']) is bool)
    steps, prefixes = set(), set()
    for name, spec in plan['generations'].items():
        require(re.fullmatch('[A-Za-z0-9_-]{1,250}-(?:p|a|s[1-5])', name))
        prefix, step = name.rsplit('-', 1)
        require(step not in steps and spec.keys() == {'role', 'deadline'} and spec['role'] == LIVE_STEPS[step]
                and type(spec['deadline']) is int and 30 <= spec['deadline'] <= (1800 if step == 's1' else 1440))
        steps.add(step)
        prefixes.add(prefix)
    require(steps == LIVE_STEPS.keys() and len(prefixes) == 1)


def booking(path, sha, generation, role, root, masked=False):
    raw = path.read_bytes()
    require(len(raw) <= 1 << 20 and hashlib.sha256(raw).hexdigest() == sha)
    plan = json.loads(raw, object_pairs_hook=unique)
    require(type(plan) is dict and plan.get('schema') == 'ttest-cadr-booking 1')
    if role != 'canary':
        live_plan(plan, root, role, masked)
    require(plan['generations'][generation]['role'] == role)
    deadline = plan['generations'][generation]['deadline']
    require(type(deadline) is int and 30 <= deadline <= 1800)
    files = plan['files']
    require(type(files) is dict and 'scripts/e2e-cadr.py' in files and 'scripts/e2e-cadr-driver.py' in files)
    for name, sha256 in files.items():
        require(re.fullmatch(r'[A-Za-z0-9_./-]+', name) and '..' not in name.split('/'))
        require(digest(root / name) == sha256)
    programs = plan['programs']
    require(type(programs) is dict)
    for name in PROGRAMS[role]:
        location, sha256 = programs[name]
        require(program_digest(location) == sha256)
    return plan


def program_digest(location):
    path = Path(location)
    require(type(location) is str and path.is_absolute() and path.is_relative_to('/nix/store') and
            '..' not in path.parts and len(path.parts) > 3)
    target = path.resolve(strict=True)
    require(target.is_relative_to('/nix/store'))
    return digest(target)


def pinned(plan, name):
    location, sha256 = plan['programs'][name]
    require(program_digest(location) == sha256)
    return location


def errname(action):
    try:
        action()
    except OSError as exc:
        return exc.errno
    return 0


def negatives():
    def raw():
        socket.socket(socket.AF_INET, socket.SOCK_RAW, socket.IPPROTO_ICMP).close()

    def ipv6():
        with socket.socket(socket.AF_INET6, socket.SOCK_DGRAM) as sock:
            sock.connect(('2001:db8::1', 9))

    def route():
        with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as sock:
            sock.connect(('192.0.2.1', 9))

    def tcp():
        with socket.socket() as sock:
            sock.settimeout(2)
            sock.connect(('127.0.0.1', R_U))

    def rebind():
        with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as sock:
            sock.bind(('127.0.0.1', R_U))

    return {'route': errname(route) == errno.ENETUNREACH, 'tcp': errname(tcp) == errno.ECONNREFUSED,
            'raw': errname(raw) == errno.EPERM, 'ipv6': errname(ipv6) != 0, 'rebind': errname(rebind) == errno.EADDRINUSE}


def probe(plan, wait=10):
    record = negatives()
    time.sleep(wait)
    return {'status': 'probe', 'negatives': record}


class Peer:
    def __init__(self, plan, mode, work, chaos, timeout):
        argv = [pinned(plan, 'core'), '--noinform', '--disable-debugger', '--script', str(HERE / 'cadr-ladder-main.lisp'),
                mode, str(chaos), sys.executable, str(HERE / 'e2e-dispatch.py')]
        self.process = subprocess.Popen(argv + ([str(timeout)] if timeout else []), cwd=work, stdin=subprocess.PIPE,
                                        stdout=subprocess.PIPE, stderr=subprocess.DEVNULL, bufsize=0,
                                        env=dict(os.environ, HOME=str(work), TMPDIR=str(work)))
        self.pending = b''

    def line(self, timeout):
        fd = self.process.stdout.fileno()
        while b'\n' not in self.pending:
            if not select.select([fd], [], [], timeout)[0]:
                return None
            chunk = os.read(fd, 4096)
            if not chunk:
                return []
            self.pending += chunk
            require(len(self.pending) < 4096)
        text, _, self.pending = self.pending.partition(b'\n')
        return text.decode('ascii').split()

    def reply(self, text):
        self.process.stdin.write(text.encode('ascii') + b'\n')

    def close(self):
        if self.process.poll() is None:
            self.process.kill()
        self.process.wait()


def verified(peer):
    refuse(peer.line(35) == ['verified'], 'peer')
    contain(not child_pids(peer.process.pid), 'verifier')


def acceptance(plan, work):
    sample_lease()
    peer = Peer(plan, 'ACCEPTANCE', work, Path(plan['lease']) / 'chaos.json', None)
    try:
        deadline = time.monotonic() + 60
        verified(peer)
        sample_lease(peer=peer.process.pid)
        peer.reply('proceed')
        while time.monotonic() < deadline:
            sample_lease(peer=peer.process.pid)
            words = peer.line(.25)
            if words is not None:
                break
        else:
            raise Refusal('peer')
    finally:
        peer.close()
    refuse(words and words[0] == 'acceptance' and len(words) == 4 and set(words[1:]) <= {'0', '1'}, 'peer')
    return {'status': 'acceptance', 'answers': words[1] == '1', 'name_matched': words[2] == '1', 'skew_ok': words[3] == '1'}


def udp_table():
    rows = {}
    for line in Path('/proc/net/udp').read_text().splitlines()[1:]:
        fields = line.split()
        rows[int(fields[9])] = (fields[1], fields[2])
    return rows


def udp_rows(table=None):
    if table is None:
        table = udp_table()
    for local, remote in table.values():
        if local == endpoint(L_U):
            contain(remote in (unbound(0), endpoint(G_U)), 'attest')
    return {inode: local for inode, (local, _) in table.items()}


def endpoint(port):
    return f'0100007F:{port:04X}'


def unbound(port):
    return f'00000000:{port:04X}'


def allowed_sockets(rows):
    return set(rows.values()) <= {endpoint(p) for p in (R_U, R_T, C_U, C_T, G_U, L_U)} and all(
        len(Path('/proc/net', t).read_text().splitlines()) == 1 for t in ('tcp', 'tcp6', 'udp6'))


def child_pids(pid):
    found = set()
    for task in tasks(pid):
        try:
            found.update(int(child) for child in (task / 'children').read_text().split())
        except VANISHED:
            continue
    return found


def unix_table():
    return Path('/proc/net/unix').read_text().splitlines()[1:]


def unix_peers():
    query = struct.pack('=BBH5I', socket.AF_UNIX, 0, 0, 0xffffffff, 0, 4, 0xffffffff, 0xffffffff)
    peers = {}
    with socket.socket(socket.AF_NETLINK, socket.SOCK_RAW, 4) as diag:
        diag.settimeout(2)
        diag.sendto(struct.pack('=IHHII', 16 + len(query), 20, 0x301, 1, 0) + query, (0, 0))
        while True:
            data, _, flags, sender = diag.recvmsg(65536)
            contain(sender == (0, 0) and not flags & socket.MSG_TRUNC, 'netlink')
            at = 0
            while at < len(data):
                size, kind, flags, seq, _ = struct.unpack_from('=IHHII', data, at)
                end = at + size
                contain(16 <= size and end <= len(data) and seq == 1 and not flags & 16, 'netlink')
                if kind == 3:
                    return peers
                contain(kind == 20 and size >= 32, 'netlink')
                family, sort, state, _, inode = struct.unpack_from('=BBBBI', data, at + 16)
                attr, peer = at + 32, None
                while attr < end:
                    n, tag = struct.unpack_from('=HH', data, attr)
                    contain(n >= 4 and attr + n <= end, 'netlink')
                    if tag == 2:
                        contain(n == 8, 'netlink')
                        peer, = struct.unpack_from('=I', data, attr + 4)
                    attr += (n + 3) & ~3
                if family == socket.AF_UNIX and sort == socket.SOCK_STREAM and state == 1 and peer is not None:
                    peers[inode] = peer
                at += (size + 3) & ~3


def holdings(expected, peer):
    contain(child_pids('self') <= expected, 'children')
    holders = {pid: held_sockets(pid) for pid in expected}
    verifier = set()
    for pid in expected:
        for child in child_pids(pid):
            try:
                args = Path(f'/proc/{child}/cmdline').read_bytes().rstrip(b'\0').split(b'\0')
            except VANISHED:
                continue
            contain(pid == peer and args == list(map(os.fsencode, [sys.executable, '-I', HERE / 'e2e-dispatch.py',
                                                                   '--check-netns'])) and not child_pids(child), 'verifier')
            verifier |= held_sockets(child)
    return holders, verifier, held_sockets()


def inspect_holder(read, *args, **kwargs):
    for attempt in range(51):
        try:
            return read(*args, **kwargs)
        except PermissionError:
            contain(attempt < 50, 'attest')
            time.sleep(.01)


def sample_lease(**scope):
    return inspect_holder(sample_once, **scope)


class MissingObservation(Refusal):
    def __init__(self, predicate):
        super().__init__('containment', predicate=predicate)


def x_accepted(table, queued, new, guest, peers):
    accepted = Counter()
    for line in table:
        fields = line.split(maxsplit=7)
        inode = int(fields[6])
        if not inode:
            return False
        if len(fields) == 8 and fields[4:6] == ['0001', '03'] and inode in new:
            client = peers.get(inode)
            if client in guest and peers.get(client) == inode:
                accepted[fields[7]] += 1
                new.remove(inode)
    return queued <= accepted


def sample_once(*, xserver=None, subject=None, peer=None, control=(), stand_in=None, attested=False, wrong_port=None,
                observed=None):
    expected = {pid for pid in (xserver, subject, peer) if pid is not None}
    before = holdings(expected, peer)
    if wrong_port is None and observed is None:
        rows = udp_rows()
    else:
        current = udp_table()
        rows = udp_rows(current)
        if wrong_port is not None:
            inode, row = wrong_port
            contain(inode not in current or current[inode] == row, 'fresh-socket')
            rows.pop(inode, None)
            contain(endpoint(L_U) not in rows.values(), 'fresh-socket')
    previous = unix_peers() if subject is not None and xserver is not None else {}
    table = unix_table()
    peers = unix_peers() if subject is not None else {}
    after = holdings(expected, peer)
    holders = {pid: before[0][pid] | after[0][pid] for pid in expected}
    verifier, local = before[1] | after[1], before[2] | after[2]
    guest = holders.get(subject, set())
    foreign = local.union(verifier, *(holders[p] for p in expected - {subject}))
    if wrong_port is not None:
        contain(inode not in foreign, 'udp-owner')
    missing = None
    if stand_in is not None:
        inode, address = stand_in
        contain(address == unbound(L_U) and all(a != endpoint(L_U) for i, a in rows.items() if i != inode), 'stand-in')
        if inode in rows:
            contain(rows[inode] in (address, endpoint(L_U)), 'stand-in')
            rows[inode] = endpoint(L_U)
        else:
            missing = 'stand-in'
    contain(allowed_sockets(rows) and list(rows.values()).count(endpoint(L_U)) <= 1, 'sockets')
    for inode, addr in rows.items():
        if addr == endpoint(L_U):
            contain(inode not in foreign, 'udp-owner')
            if inode not in guest:
                missing = 'stand-in' if stand_in else 'udp-owner'
            continue
        contain(inode not in guest, 'udp-owner')
        if addr in (endpoint(R_U), endpoint(R_T)):
            valid = inode not in local and all(inode not in fds for fds in holders.values())
        elif addr in (endpoint(C_U), endpoint(G_U)):
            valid = xserver is not None and inode in local
        else:
            valid = addr == endpoint(C_T) and inode in holders.get(peer, ())
        contain(valid, 'udp-owner')
    pending, queued = set(), Counter()
    names = ('/tmp/.X11-unix/X91', '@/tmp/.X11-unix/X91')
    accepted = holders.get(xserver, ())
    streams = [line.split(maxsplit=7) for line in table]
    xends = {int(f[6]) for f in streams if len(f) == 8 and f[7] in names and f[4:6] == ['0001', '03']
             and int(f[6]) in accepted}
    for fields in streams:
        inode = int(fields[6])
        if (subject is not None and inode not in foreign and len(fields) == 7 and fields[4] == '0001' and
                (inode not in after[0][subject] or inode not in peers) and
                peers.get(inode, previous.get(inode)) in xends):
            missing = missing or 'unix-owner'
            continue
        if inode in guest:
            contain(len(fields) == 7 and fields[4] == '0001' and xserver is not None, 'unix-owner')
            pending.add(inode)
            continue
        if len(fields) == 8:
            contain(fields[7] in names, 'unix-owner')
            if inode == 0 and fields[4:6] == ['0001', '02'] and guest and xserver is not None:
                queued[fields[7]] += 1
                continue
            valid = inode in holders.get(xserver, ())
        else:
            valid = inode in control or inode in verifier or inode in holders.get(xserver, ())
        contain(valid, 'unix-owner')
    known = {int(f[6]) for f in streams} if queued else set()
    for attempt in range(5):
        pending = {inode for inode in pending if peers.get(inode) not in accepted}
        if not pending and not queued:
            break
        contain(attempt < 4 and all(peers.get(i) not in guest | foreign for i in pending), 'unix-owner')
        time.sleep(.01)
        settled = unix_table() if queued else ()
        peers = unix_peers()
        accepted = held_sockets(xserver)
        if queued and x_accepted(settled, queued, accepted - known, guest, peers):
            queued.clear()
    if observed is not None:
        observed.update(udp=current, unix=guest & {int(f[6]) for f in streams})
    if attested and endpoint(L_U) not in rows.values():
        raise MissingObservation('attest')
    if missing:
        raise MissingObservation(missing)


def attest(pid, wrong_port=None, *, observed=None):
    return inspect_holder(attest_once, pid, wrong_port, observed=observed)


def unnamed_streams():
    entries = (line.split(maxsplit=7) for line in unix_table())
    return {int(fields[6]) for fields in entries if len(fields) == 7 and fields[4] == '0001'}


def attest_once(pid, wrong_port, *, observed=None):
    group = tasks(pid)
    ok, live = True, False
    for task in group:
        try:
            fields = dict(line.split(':', 1) for line in (task / 'status').read_text().splitlines())
            root = os.readlink(task / 'root')
        except VANISHED:
            continue
        live = True
        contain(all(int(fields[k], 16) == 0 for k in ('CapInh', 'CapPrm', 'CapEff', 'CapBnd', 'CapAmb')) and
                fields['NoNewPrivs'].strip() == '1' and fields['Seccomp'].strip() == '2' and root == '/', 'attest')
    prior_rows = observed['udp'] if observed is not None else {}
    prior_unix = observed['unix'] if observed is not None else set()
    early = unnamed_streams()
    before = set(descriptors(group))
    rows = udp_table()
    unix = {int(line.split()[6]) for line in unix_table()}
    after = set(descriptors(group))
    initial = {target for _, target in before}
    closed = initial - {target for _, target in after}
    late = None
    for walk in (before, after):
        inet = set()
        for fd, target in walk:
            if target.startswith('socket:['):
                inode = int(target[8:-1])
                if inode in unix:
                    continue
                if inode not in rows and inode not in prior_rows:
                    if target in closed and (inode in prior_unix or inode in early):
                        continue
                    if target not in initial:
                        if late is None:
                            late = unnamed_streams()
                        if inode in late:
                            continue
                contain(target in initial, 'attest')
                row = rows.get(inode)
                if target in closed and inode not in rows:
                    row = prior_rows.get(inode)
                if wrong_port is not None:
                    contain((inode, row) == wrong_port, 'attest')
                else:
                    allowed = ((endpoint(L_U), endpoint(G_U)), (endpoint(L_U), unbound(0)))
                    if inode in prior_rows:
                        contain(prior_rows[inode] in allowed, 'attest')
                    contain(row in allowed, 'attest')
                inet.add((fd, target))
            elif target.startswith('/'):
                ok &= '/../' not in target and Path(target).is_relative_to('/dev')
            else:
                ok &= target.startswith(('pipe:[', 'anon_inode:'))
        contain(len(inet) <= 1, 'attest')
    if not ok:
        return False
    if not live or not inet or not inet <= before:
        raise MissingObservation('attest')
    return True


class Log(threading.Thread):
    def __init__(self, source, path):
        super().__init__(daemon=True)
        self.source, self.path = source, path
        self.counts = {}

    def run(self):
        written = 0
        fd = os.open(self.path, os.O_WRONLY | os.O_CREAT | os.O_EXCL | os.O_NOFOLLOW, 0o600)
        with os.fdopen(fd, 'wb') as out, open(self.source, 'rb', buffering=0) as stream:
            pending = b''
            while chunk := stream.read(65536):
                if written < LOG_LIMIT:
                    out.write(chunk[:LOG_LIMIT - written])
                    written += min(len(chunk), LOG_LIMIT - written)
                pending += chunk
                while b'\n' in pending or len(pending) > 4096:
                    line, separator, rest = pending.partition(b'\n')
                    if not separator or len(line) > 4096:
                        line, rest = pending[:4096], pending[4096:]
                    self.classify(line)
                    pending = rest
            self.classify(pending)

    def classify(self, line):
        if not line.strip():
            return
        kind = next((name for name, pattern in MESSAGES if pattern.search(line)), 'unknown')
        self.counts[kind] = self.counts.get(kind, 0) + 1


class Typist(threading.Thread):
    def __init__(self, keys, form, accepted, check, leave=None):
        super().__init__(daemon=True)
        self.keys, self.form, self.accepted, self.check, self.leave = keys, form, accepted, check, leave
        self.changes, self.last, self.error, self.left, self.typed = [], None, None, None, False
        self.handoff, self.retrying = threading.Lock(), False

    def accept(self):
        with self.handoff:
            self.accepted.set()
            return self.retrying

    def run(self):
        try:
            if self.leave is not None:
                with self.handoff:
                    if self.accepted.is_set():
                        return
                    self.retrying = True
                self.left = self.leave(self.check)
                if not self.left:
                    return
            for i, symbols in enumerate(self.form):
                if self.accepted.is_set():
                    return

                def dispatch(send):
                    with self.handoff:
                        if not self.accepted.is_set():
                            send()
                            self.typed = True
                            if i == len(self.form) - 1:
                                self.retrying = False

                self.changes.append(self.keys(symbols, self.check, dispatch))
                self.last = time.monotonic()
        except (Refusal, OSError, ValueError, subprocess.SubprocessError) as exc:
            self.error = exc


def judge_ladder(ctx, peer, *, final=True):
    try:
        ctx['sample'](peer)
    except Refusal as error:
        if error.reason != 'subject':
            raise
        ctx['attest']()
        raise
    if final:
        ctx['attest']()


class LadderGuard:
    def __init__(self, ctx):
        self.ctx = ctx
        self.exclusive = threading.Lock()
        self.typist = None

    def check_worker(self):
        error = self.typist.error if self.typist is not None else None
        if isinstance(error, Refusal) and error.reason == 'containment':
            raise error

    def judge(self, peer):
        if not self.exclusive.acquire(blocking=False):
            return False
        try:
            judge_ladder(self.ctx, peer)
        except Refusal as error:
            if error.reason != 'subject':
                raise
        finally:
            self.exclusive.release()
        return True


def ladder_protocol(protocol, plan, ctx, forms, deadline):
    guard = LadderGuard(ctx)
    try:
        return ladder_exchange(protocol, plan, ctx, forms, deadline, guard)
    except (Refusal, OSError, ValueError, KeyError, IndexError, TypeError, subprocess.SubprocessError) as error:
        if isinstance(error, Refusal) and error.reason == 'containment':
            raise
        guard.check_worker()
        if not isinstance(error, Refusal) or error.reason in ('deadline', 'display', 'state'):
            if guard.typist is not None and guard.typist.is_alive():
                guard.typist.join(X_EXIT_WINDOW + 30)
            try:
                guard.judge(None)
            finally:
                guard.check_worker()
        raise


def ladder_exchange(protocol, plan, ctx, forms, deadline, guard):
    started = time.monotonic()
    result = {'accept': None, 'negotiated': None, 'reader': None, 'path': [], 'steps': [], 'form': 0, 'returned': 0,
              'not_tried': [1, 2, 3], 'refused': 0, 'stopped': 'not-reached', 'elapsed_ms': 0}
    keyboard = ctx['keyboard']
    if not keyboard['confirmed']:
        return dict(result, stopped='not witnessed (keyboard)')
    window = plan['timing']['form']
    peer = Peer(plan, protocol.upper(), ctx['work'], ctx['chaos'], max(30, int(deadline - time.monotonic())))
    accepted, listening, next_form, last_step = threading.Event(), False, None, None
    pending, late_accept = False, False

    def sample(*, final=False):
        with guard.exclusive:
            judge_ladder(ctx, peer.process.pid, final=final)

    def sample_stuck():
        return guard.judge(peer.process.pid)

    def join_typist():
        nonlocal sample_pending
        guard.typist.join(30)
        if guard.typist.is_alive():
            sample_pending = not sample_stuck()
            raise Refusal('deadline')

    def check():
        contain(ctx['allowed'](), 'ladder-sockets')
        alive = ctx['alive']()
        if not alive and guard.typist is not None and guard.typist.is_alive():
            accepted.set()
            join_typist()
        if not alive or (listening and (guard.typist is None or not guard.typist.is_alive())):
            sample(final=not alive)
        refuse(alive, 'subject')

    def read(rows):
        until = time.monotonic() + 10
        captures, last, limit = 0, None, deadline
        while True:
            check()
            if time.monotonic() >= limit:
                return last
            with guard.exclusive:
                frame = ctx['read'](rows)
            if time.monotonic() >= limit:
                return last
            if frame['match']:
                return frame
            last = frame
            captures += 1
            if captures == 20:
                limit = min(deadline, until)
            remaining = limit - time.monotonic()
            if remaining <= 0:
                return last
            time.sleep(min(.2, remaining))

    def collect():
        nonlocal pending, last_step
        guard.check_worker()
        refuse(not guard.typist.is_alive(), 'deadline')
        worker, guard.typist = guard.typist, None
        if worker.error is not None:
            raise worker.error if isinstance(worker.error, Refusal) else Refusal('display')
        if worker.left is not None:
            keyboard['confirmed'] = worker.left
            result['returned'] += worker.left
            pending = False
        result['steps'] += worker.changes
        if worker.typed and late_accept:
            keyboard['confirmed'] = False
        elif worker.typed:
            result['form'] += 1
            result['not_tried'].pop(0)
            pending = True
        last_step = worker.last

    sample_pending = False
    try:
        while True:
            now = time.monotonic()
            check()
            if now >= deadline:
                result['stopped'] = 'deadline'
                break
            if guard.typist is not None and not guard.typist.is_alive():
                collect()
                if not keyboard['confirmed']:
                    break
                next_form = time.monotonic() + window
            if listening and not accepted.is_set() and guard.typist is None and now >= next_form:
                if result['form'] == len(forms):
                    result['stopped'] = 'no-accept'
                    break
                guard.typist = Typist(ctx['keys'], forms[result['form']], accepted, sample, ctx['leave'] if pending else None)
                guard.typist.start()
            words = peer.line(.2)
            if words is None:
                continue
            if not words:
                break
            kind, args = words[0], words[1:]
            if kind == 'listening':
                listening, next_form = True, now
            elif kind == 'sample':
                gate = ctx['gate']
                current = guard.typist.last if guard.typist is not None and guard.typist.last else last_step
                elapsed = 0 if current is None else min(max(0, int((time.monotonic() - current) * 1000)), 7200000)
                peer.reply(f"{int(gate.previous is not None)} {elapsed} {gate.counts['out-rfc-ttest']}")
            elif kind == 'status':
                result['path'] = (result['path'] + [args == ['1']])[-360:]
            elif kind == 'accepted':
                if guard.typist is None:
                    accepted.set()
                else:
                    late_accept = guard.typist.accept()
                matched, length, elapsed, rfcs = (int(a) for a in args)
                result['accept'] = {'source_matched': matched == 1, 'argument_length': length,
                                    'elapsed_ms': min(elapsed, 7200000), 'rfcs': rfcs}
                if late_accept:
                    break
            elif kind == 'negotiated':
                values = [int(a) for a in args]
                result['negotiated'] = ({'variables': values[0], 'width': values[1] + 1, 'height': values[2]}
                                        if protocol == 'supdup' else
                                        {'local_echo': values[0] == 1, 'remote_sga': values[1] == 1})
            elif kind == 'challenge':
                rows = [row.replace('.', ' ') for row in args]
                require(len(rows) == 4 and all(re.fullmatch('[# ]{16}', r) for r in rows))
                if guard.typist is not None:
                    join_typist()
                    collect()
                result['reader'] = read(rows)
                if not result['reader'] or not result['reader']['match']:
                    break
                peer.reply('read')
            elif kind == 'refused':
                result['refused'] = int(args[0])
            elif kind == 'expired':
                result['stopped'] = 'deadline'
            elif kind != 'registration':
                result['stopped'] = 'peer'
        if guard.typist is not None:
            accepted.set()
            join_typist()
            collect()
    finally:
        accepted.set()
        try:
            if guard.typist is not None:
                guard.typist.join(30)
            if sample_pending:
                sample_stuck()
        finally:
            peer.close()
    if pending and keyboard['confirmed']:
        keyboard['confirmed'] = ctx['leave'](lambda: judge_ladder(ctx, None, final=False))
        result['returned'] += keyboard['confirmed']
    result['steps'] = result['steps'][:64]
    if result['reader'] is not None and result['reader']['match']:
        result['stopped'] = 'complete'
    elif late_accept or not keyboard['confirmed']:
        result['stopped'] = 'not witnessed (keyboard)'
    elif result['negotiated'] is not None:
        result['stopped'] = 'reader'
    elif result['accept'] is not None:
        result['stopped'] = 'negotiation'
    result['elapsed_ms'] = min(int((time.monotonic() - started) * 1000), 7200000)
    return result


def ladder(plan, work, end, synthetic=False):
    started = time.monotonic()
    vault = runpy.run_path(str(HERE / 'cadr-vault.py'))
    writers = runpy.run_path(str(HERE / 'cadr-writers.py'))
    shown = runpy.run_path(str(HERE / 'cadr-display.py'))
    gates = runpy.run_path(str(HERE / 'cadr-chaos-gate.py'))
    chaos = Path(plan['lease']) / 'chaos.json'
    inputs = plan['inputs']
    copy = vault['BootCopy'](Path(inputs['directory']), work / 'inputs', inputs['manifest'])
    codec = runpy.run_path(str(HERE / 'cadr-export.py'))
    record = codec['boot_evidence']()
    gate = None
    try:
        try:
            record['inventory']['copied_bytes'] = copy.__enter__()
        except (OSError, ValueError):
            raise Refusal('input')
        try:
            runtime, keys = vault['inventory'](work / 'inputs/usim', writers['KEYS'], pinned(plan, 'readelf'))
            record['inventory'].update(runtime=runtime, keys=keys)
            refuse(runtime and keys, 'input')
            subject = writers['place'](work, work / 'inputs')
            values, scripts = writers['write'](work, chaos.read_bytes())
            gate = gates['Gate'](own=values['usim'], peer=values['ttest'], bridge=values['bridge'], **plan['gate'])
            ladders = ladder_boot(plan, work, end, record, shown, gate, subject, chaos, scripts, synthetic)
        finally:
            try:
                copy.__exit__(None, None, None)
            except (OSError, ValueError):
                raise Refusal('disk')
    except (Refusal, OSError, ValueError, KeyError, IndexError, TypeError, subprocess.SubprocessError) as error:
        reason = error.reason if isinstance(error, Refusal) else 'state'
        if reason == 'subject':
            reason = codec['subject_reason'](record['boot'], record['messages'])
        raise Refusal(reason, record, getattr(error, 'predicate', 'none')) from error
    finally:
        record['boot']['elapsed_ms'] = min(int((time.monotonic() - started) * 1000), 7200000)
        if gate is not None:
            record['gate'] = {k: v for k, v in gate.counts.items() if v}
    del record['socket_class']
    return dict(record, status='ladder', ladders=ladders)


def task_state(task):
    fields = (task / 'stat').read_bytes().rsplit(b') ', 1)[1].split()
    return int(fields[19]), bool(int(fields[6]) & 0x4), int(fields[17])


def process_state(pid):
    start, exiting, count = task_state(Path(f'/proc/{pid}'))
    if exiting and count > 1:
        for task in tasks(pid):
            try:
                if not task_state(task)[1]:
                    return start, False
            except VANISHED:
                continue
    return start, exiting


def subject_alive(pid):
    try:
        return not inspect_holder(process_state, pid)[1]
    except VANISHED:
        return False


def ladder_observation(subject, read):
    try:
        return read()
    except MissingObservation:
        refuse(subject_alive(subject), 'subject')
        raise


class XHold:
    def __init__(self, gate):
        self.gate = gate
        self.deadline = None

    def check(self, read, **scope):
        try:
            read(**scope)
        except MissingObservation as error:
            if error.predicate != 'unix-owner':
                raise
            if self.deadline is None:
                self.deadline = time.monotonic() + X_EXIT_WINDOW
                if self.gate is not None:
                    self.gate.hold = True

    def wait(self, exited):
        if self.deadline is None:
            return False
        remaining = self.deadline - time.monotonic()
        contain(remaining > 0 or (exited and remaining == 0), 'unix-owner')
        if exited:
            return False
        time.sleep(min(.05, remaining))
        return True


def sample_ladder(subject, *, gate=None, **scope):
    halt = XHold(gate)
    while True:
        try:
            halt.check(sample_lease, subject=subject, attested=True, **scope)
            if halt.deadline is not None:
                contain(attest(subject, observed=scope.get('observed')), 'final-attest')
        except MissingObservation:
            if subject_alive(subject):
                raise
            halt.wait(True)
            raise Refusal('subject')
        alive = subject_alive(subject)
        if not halt.wait(not alive):
            refuse(alive, 'subject')
            return


def final_attest(subject, observed=None):
    contain(ladder_observation(subject, lambda: attest(subject, observed=observed)), 'final-attest')


def boot_processes():
    processes, exiting = {}, set()
    for pid in child_pids('self'):
        contain(not child_pids(pid), 'verifier')
        try:
            start, leaving = process_state(pid)
        except VANISHED:
            return None
        if leaving:
            exiting.add(pid)
        processes[pid] = start
    return processes, exiting


class BootSampler:
    def __init__(self, record, baseline, usim, release, check, siblings, gate=None):
        self.halt = XHold(gate)
        self.record, self.baseline, self.usim = record, baseline, usim
        self.release, self.check, self.sighted = release, check, None
        self.siblings = siblings
        self.wrong_port = None

    def display(self, action, *args, **kwargs):
        try:
            return action(*args, **kwargs)
        except (OSError, ValueError, subprocess.SubprocessError):
            self(final=True)
            raise

    def __call__(self, *, final=False):
        while True:
            fresh = self.sample_pair()
            if not self.halt.wait(False):
                break
        if final:
            return
        boot = self.record['boot']
        if fresh and boot['ready'] and not boot['released']:
            self.release()
            boot['released'] = True

    def sample_pair(self):
        for attempt in range(SAMPLE_ATTEMPTS):
            if attempt:
                time.sleep(.01)
            before = inspect_holder(boot_processes)
            boot = self.record['boot'].copy()
            trial = dict(self.record, boot=boot)
            failure = None
            try:
                fresh = self.observe(trial)
            except MissingObservation as error:
                failure = error
            except Refusal:
                self.record['socket_class'] = trial['socket_class']
                raise
            after = inspect_holder(boot_processes)
            if before is None or after is None:
                continue
            processes, exiting = after
            pid = self.usim.pid
            if (before[1] | exiting) - {pid} or processes.keys() - {pid} != self.siblings:
                continue
            if pid in exiting or pid not in processes or self.usim.poll() is not None:
                if before[0].keys() - {pid} == self.siblings and all(before[0][p] == processes[p] for p in self.siblings):
                    self.halt.wait(True)
                    if self.wrong_port is not None:
                        self.record['socket_class'] = 'wrong-source'
                        raise Refusal('wrong-source-port')
                    raise Refusal('subject')
                continue
            if before != after:
                continue
            self.record['socket_class'] = trial['socket_class']
            if failure is not None:
                raise failure
            self.record['boot'].update(boot)
            return fresh
        raise Refusal('containment', predicate='children')

    def observe(self, record):
        boot, usim = record['boot'], self.usim
        fresh = {i: e for i, e in udp_table().items() if i not in self.baseline}
        if self.wrong_port is not None:
            if not fresh:
                self.check()
                raise MissingObservation('attest')
            inode, row = self.wrong_port
            contain(fresh == {inode: row}, 'fresh-socket')
        if fresh:
            observed = {'unix': set()}
            if self.sighted is None:
                self.sighted = time.monotonic()
            settling = not boot['attested'] and time.monotonic() < self.sighted + FIRST_SIGHT
            owned = len(fresh) == 1 and set(fresh) <= inspect_holder(held_sockets, usim.pid)
            (address, remote), = fresh.values() if len(fresh) == 1 else (('', ''),)
            binding = settling and (address, remote) == (unbound(L_U), unbound(0))
            if not binding and (address != endpoint(L_U) or remote not in (unbound(0), endpoint(G_U))):
                record['socket_class'] = 'other'
                contain(owned and not boot['ready'] and not boot['released'], 'fresh-socket')
                local = address.startswith('0100007F:') or (address.startswith('00000000:') and remote == unbound(0))
                contain(local and address not in (endpoint(L_U), unbound(L_U)) and remote in (unbound(0), endpoint(G_U)),
                        'fresh-socket')
                self.wrong_port, = fresh.items()
                self.check(wrong_port=self.wrong_port, observed=observed)
                observed['udp'] = fresh
                if not attest(usim.pid, self.wrong_port, observed=observed):
                    contain(settling, 'attest')
                    return
                record['socket_class'] = 'wrong-source'
                raise Refusal('wrong-source-port')
            if not owned:
                record['socket_class'] = 'other'
            elif not binding:
                record['socket_class'] = 'expected'
            self.halt.check(self.check, stand_in=(next(iter(fresh)), address) if binding else None, observed=observed)
            if not owned:
                raise MissingObservation('fresh-socket')
            if binding:
                if self.halt.deadline is not None:
                    observed['udp'] = fresh
                    attest(usim.pid, next(iter(fresh.items())), observed=observed)
                return
        else:
            self.halt.check(self.check)
            if boot['attested']:
                if self.halt.deadline is not None:
                    contain(attest(usim.pid), 'attest')
                raise MissingObservation('attest')
            return
        if not boot['attested'] or boot['ready'] or self.halt.deadline is not None:
            observed['udp'] = fresh
            if not attest(usim.pid, observed=observed):
                contain(settling, 'attest')
                return
            boot['attested'] = True
        return fresh


def boot_callbacks(scope, gate, control):
    def check_lease(**observation):
        sample_lease(**scope, **observation)
        if 'wrong_port' in observation:
            contain(gate.hold and not (gate.counts['out-forwarded'] or gate.counts['in-forwarded']), 'fresh-forwarded')

    def release():
        control.sendall(b'R')
        refuse(control.recv(1) == b'R', 'state')

    return release, check_lease


def ladder_boot(plan, work, end, record, shown, gate, subject, chaos, scripts, synthetic=False):
    timing = plan['timing']
    xinput = pinned(plan, 'xinput')
    for name in ('xdotool', 'import'):
        pinned(plan, name)
    control, owned = socket.socketpair()
    ready = threading.Event()
    server = threading.Thread(target=gate.serve, args=(owned, ready.set), daemon=True)
    xserver = []
    with shown['display'](pinned(plan, 'xvfb'), work, xserver.append, pinned(plan, 'glx')) as env:
        server.start()
        refuse(ready.wait(5), 'state')
        baseline = set(udp_rows())
        reading, writing = os.pipe()
        usim = subprocess.Popen([pinned(plan, 'cell'), str(subject), '-c', str(work / 'usim.ini')], cwd=work, env=env,
                                stdin=subprocess.DEVNULL, stdout=writing, stderr=writing)
        os.close(writing)
        log = Log(reading, work / 'usim.log')
        log.start()
        ladders = {}
        try:
            boot_end = min(end, time.monotonic() + timing['boot'])
            control_inodes = {os.fstat(sock.fileno()).st_ino for sock in (control, owned)}
            scope = dict(xserver=xserver[0], subject=usim.pid, control=control_inodes)

            release, check_lease = boot_callbacks(scope, gate, control)
            sample = BootSampler(record, baseline, usim, release, check_lease, {xserver[0]}, gate)
            window = sample.display(shown['window_of'], env, usim.pid, max(0, boot_end - time.monotonic()), check=sample)
            record['boot']['window'] = window is not None
            refuse(window is not None, 'display')
            sample.display(shown['focus'], xinput, env, window, usim.pid)
            anchor = sample.display(shown['ready'], xinput, env, window, usim.pid, timing['quiet'], boot_end, scripts['boot'],
                                    synthetic=synthetic, check=sample)
            record['boot']['ready'] = bool(anchor)
            refuse(record['boot']['ready'], 'not witnessed (readiness)')
            keyboard = sample.display(shown['listener'], window, usim.pid, boot_end, anchor, check=sample) or {'confirmed': False}
            while not record['boot']['released'] and time.monotonic() < boot_end:
                sample()
                time.sleep(.1)
            refuse(record['boot']['released'], 'no-bind-at-ready')
            observed = {}
            ctx = {'work': work, 'chaos': chaos, 'gate': gate, 'keyboard': keyboard,
                   'sample': lambda peer: sample_ladder(**scope, peer=peer, gate=gate, observed=observed),
                   'allowed': lambda: allowed_sockets(udp_rows()), 'alive': lambda: subject_alive(usim.pid),
                   'attest': lambda: final_attest(usim.pid, observed),
                   'keys': lambda symbols, check, dispatch: shown['step'](xinput, env, window, usim.pid, symbols,
                                                                          check=check, dispatch=dispatch),
                   'read': lambda rows: shown['read'](window, usim.pid, rows),
                   'leave': lambda check: shown['leave'](xinput, env, window, usim.pid, sum(scripts['leave'], []), keyboard,
                                                        min(end, time.monotonic() + LEAVE), check=check)}
            for protocol in ('supdup', 'telnet'):
                ladders[protocol] = ladder_protocol(protocol, plan, ctx, scripts[protocol],
                                                    min(end, time.monotonic() + timing['ladder']))
            judge_ladder(ctx, None)
        finally:
            if usim.poll() is None:
                usim.terminate()
                try:
                    usim.wait(timeout=5)
                except subprocess.TimeoutExpired:
                    usim.kill()
                    usim.wait()
            log.join(5)
            record['messages'] = dict(log.counts)
            control.close()
            server.join(2)
            owned.close()
    return ladders


def view(plan):
    require({'scripts/e2e-device-view.py', 'scripts/cadr-acceptance-launcher.py'} <= plan['files'].keys())
    runpy.run_path(str(HERE / 'e2e-device-view.py'))['device_view']('cadr-udp')
    config = {'keeps': plan['keeps'], 'sentinel': 'ttest-cadr-unlisted.invalid',
              'private': Path(pwd.getpwuid(os.getuid()).pw_dir) / '.local/state/ttest-mc'}
    runpy.run_path(str(HERE / 'cadr-acceptance-launcher.py'))['shared_view'](config)
    contain(all(negatives().values()), 'view-negatives')
    sample_lease()


def run(role, generation, plan):
    end = time.monotonic() + plan['generations'][generation]['deadline']
    if role == 'probe':
        return probe(plan)
    work = VAULT / 'cadr'
    work.mkdir(mode=0o700)
    os.chdir(work)
    if role == 'acceptance':
        return acceptance(plan, work)
    return ladder(plan, work, end, synthetic=role == 'canary')


def main(args):
    if len(args) != 4 or args[0] not in ROLES or not re.fullmatch('[A-Za-z0-9_-]{1,255}', args[1]) or \
            not re.fullmatch('[0-9a-f]{64}', args[3]):
        return 69
    preflight(HERE)
    plan = booking(Path(args[2]), args[3], args[1], args[0], HERE.parent, True)
    codec = runpy.run_path(str(HERE / 'cadr-export.py'))
    evidence = codec['boot_evidence']() if args[0] in ('canary', 'ladder') else {}
    try:
        view(plan)
        record = run(args[0], args[1], plan)
        evidence.update({k: record[k] for k in evidence.keys() & record.keys()})
        if evidence and record.get('boot', {}).get('attested'):
            evidence['socket_class'] = 'expected'
    except Refusal as refusal:
        evidence.update(refusal.evidence)
        record = dict(evidence, status='failed', reason=refusal.reason, predicate=refusal.predicate)
        if refusal.reason == 'state':
            record['exception'] = codec['exception_type'](refusal.__cause__ or refusal)
    except (OSError, ValueError, KeyError, IndexError, TypeError, subprocess.SubprocessError) as error:
        record = dict(evidence, status='failed', reason='state', predicate='none', exception=codec['exception_type'](error))
    try:
        preflight(HERE)
        view(plan)
    except Refusal as refusal:
        record = dict(evidence, status='failed', reason='containment',
                      predicate=refusal.predicate if refusal.predicate != 'none' else 'teardown')
    except (OSError, ValueError, KeyError, subprocess.SubprocessError):
        record = dict(evidence, status='failed', reason='containment', predicate='teardown')
    data = codec['encode'](record)
    try:
        codec['inner'](data)
    except ValueError:
        data = codec['failed']('schema')
    os.write(1, data + b'\n')
    return 0 if record['status'] != 'failed' else 70


if __name__ == '__main__':
    try:
        sys.exit(main(sys.argv[1:]))
    except (OSError, ValueError, KeyError, IndexError, subprocess.SubprocessError):
        sys.exit(70)
