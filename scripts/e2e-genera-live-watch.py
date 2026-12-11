import contextlib
import ctypes
import mmap
import os
from pathlib import Path
import re
import runpy
import signal
import socket
import stat
import struct
import threading
import time


accept = runpy.run_path(str(Path(__file__).with_name('genera-host-acceptance.py')))
require = accept['require']
DISPATCH_PYTHON = '/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/bin/python3'
DISPATCH_SCRIPT = '/nix/store/bq9v4bqyjwg1f84zjxyl1hnpz9gdzwq4-e2e-dispatch.py'
CAPABILITIES = ('CapInh', 'CapPrm', 'CapEff', 'CapBnd', 'CapAmb', 'NoNewPrivs', 'Uid', 'Gid', 'Groups')


def status_fields(path):
    return dict(line.split(':', 1) for line in (path / 'status').read_text().splitlines() if ':' in line)


def vanished(path, patience=.1):
    deadline = time.monotonic() + patience
    while True:
        try:
            if status_fields(path)['State'].split()[0] in 'ZX':
                return True
        except (FileNotFoundError, ProcessLookupError):
            return True
        if time.monotonic() >= deadline:
            return False
        time.sleep(.005)


def settled(path, read, attempts=3):
    for _ in range(attempts):
        before = (path / 'cmdline').read_bytes()
        value = read()
        if (path / 'cmdline').read_bytes() == before:
            return before, value
    return None, None


def outer_verifier(child, helper, inner, proc=Path('/proc')):
    path, parent = proc / str(child), proc / str(helper)
    try:
        before, status = settled(path, lambda: status_fields(path))
        owner = status_fields(parent)
        clone = (parent / 'cmdline').read_bytes()
    except (FileNotFoundError, ProcessLookupError):
        return vanished(path)
    if before is None or int(status['PPid']) != helper or child == inner or int(status['TracerPid']):
        return False
    if status['State'].split()[0] == 'Z':
        return before == b''
    if any(status[k] != owner[k] for k in CAPABILITIES) or any(int(status[k], 16) for k in ('CapPrm', 'CapEff', 'CapAmb')):
        return False
    verifier = b'\0'.join(map(os.fsencode, (DISPATCH_PYTHON, '-I', DISPATCH_SCRIPT, '--verify-netns', str(inner)))) + b'\0'
    return ((status['Name'].strip(), before) in (('python3', verifier), ('python3', b'')) or
            (status['Name'], before) in ((owner['Name'], clone), (owner['Name'], b'')))


def staged(child, tools, scripts, clones, now, proc=Path('/proc')):
    path = proc / str(child)
    try:
        status = status_fields(path)
        parent = proc / status['PPid'].strip()
        argv, exe = settled(path, lambda: (path / 'exe').stat())
        clone = argv is not None and os.path.samestat(exe, (parent / 'exe').stat()) and argv == (parent / 'cmdline').read_bytes()
    except (FileNotFoundError, ProcessLookupError):
        return vanished(path)
    except PermissionError:
        return outer_verifier(child, os.getppid(), os.getpid(), proc)
    if argv is None:
        return False
    known = any(os.path.samestat(exe, tool) for tool in tools)
    if clone or not argv and (known or any(os.path.samestat(exe, interpreter) for interpreter, _ in scripts)):
        return now - clones.setdefault(child, now) < 2
    words = argv.split(b'\0')[:-1]
    return known or any(os.path.samestat(exe, interpreter) and match(words) for interpreter, match in scripts)


class Monitor:
    def __init__(self, tools, scripts, interval=.025):
        def stats(paths):
            for path in paths:
                with contextlib.suppress(FileNotFoundError):
                    yield os.stat(path)
        self.tools = list(stats(tools))
        self.scripts = [(s, match) for path, match in scripts for s in stats([path])]
        self.lock = threading.RLock()
        self.pids, self.responder, self.ready, self.clones = {os.getpid()}, None, False, {}
        self.interval, self.samples, self.failure = interval, 0, []
        self.done = threading.Event()
        self.sample()
        self.thread = threading.Thread(target=self.loop, daemon=True)
        self.thread.start()

    def sample(self):
        with self.lock:
            now = time.monotonic()
            r2(os.getppid(), self.pids, self.responder, optional_responder=not self.ready,
               children=lambda child: staged(child, self.tools, self.scripts, self.clones, now))
            self.samples += 1

    def loop(self):
        while not self.done.wait(self.interval):
            try:
                self.sample()
            except Exception as exc:
                self.failure.append(exc)
                for pid in accept['under'](os.getpid()):
                    with contextlib.suppress(ProcessLookupError):
                        os.kill(pid, signal.SIGKILL)
                return

    def check(self):
        if self.failure:
            raise ValueError('staging sample') from self.failure[0]

    def close(self):
        self.done.set()
        self.thread.join()
        self.check()


def sock_inodes(proc):
    found = set()
    for fd in (proc / 'fd').iterdir():
        with contextlib.suppress(FileNotFoundError):
            if m := re.fullmatch(r'socket:\[(\d+)\]', os.readlink(fd)):
                found.add(int(m[1]))
    return found


def rows(net, family):
    return [line.split() for line in (net / family).read_text().splitlines()[1:]]


def subreaper():
    libc = ctypes.CDLL(None, use_errno=True)
    PR_SET_CHILD_SUBREAPER = 36
    if libc.prctl(PR_SET_CHILD_SUBREAPER, 1, 0, 0, 0) != 0:
        raise OSError(ctypes.get_errno(), 'cannot adopt lease descendants')


def namespaces(path):
    return {name: (path / name).stat() for name in ('net/dev', 'ns/net', 'ns/mnt')}


def holds(path, identities):
    for name, identity in identities.items():
        try:
            if os.path.samestat((path / name).stat(), identity):
                return True
        except PermissionError:
            if name == 'net/dev':
                raise
        except (FileNotFoundError, ProcessLookupError):
            continue
    return False


def holders(proc, identities):
    return {int(name) for name in os.listdir(proc) if name.isdecimal() and holds(proc / name, identities)}


class LeaseProcessError(ValueError):
    pass


def check_holders(proc, identities, tree):
    outside = holders(proc, identities) - tree()
    for pid in outside:
        if holds(proc / str(pid), identities) and pid not in tree():
            raise LeaseProcessError('outside lease tree')


def evict(allowed, proc=Path('/proc'), patience=2):
    identities = namespaces(proc / 'self')
    found = holders(proc, identities) - allowed
    for pid in found:
        with contextlib.suppress(ProcessLookupError):
            fd = os.pidfd_open(pid)
            try:
                if holds(proc / str(pid), identities):
                    signal.pidfd_send_signal(fd, signal.SIGKILL)
            finally:
                os.close(fd)
    require(all(vanished(proc / str(pid), patience) for pid in found), 'lease process eviction')
    return bool(found)


class JobScope:
    def __init__(self, proc, anchor):
        self.proc = proc
        self.group = (proc / str(anchor) / 'cgroup').read_bytes().rstrip(b'\n')
        require(re.fullmatch(rb'0::/[^\n]+/agentjobs\.slice/[^/\n]+\.scope', self.group), 'dedicated lease job required')
        self.control = set()
        while anchor and self.member(anchor):
            require(anchor not in self.control, 'invalid lease ancestry')
            self.control.add(anchor)
            anchor = int(status_fields(proc / str(anchor))['PPid'])

    def member(self, pid):
        try:
            group = (self.proc / str(pid) / 'cgroup').read_bytes().rstrip(b'\n')
        except (FileNotFoundError, ProcessLookupError):
            return False
        return group == self.group or group.startswith(self.group + b'/')

    def check(self, allowed):
        members = {int(name) for name in os.listdir(self.proc) if name.isdecimal() and self.member(name)}
        members -= self.control
        for pid in members - allowed():
            if self.member(pid) and pid not in allowed():
                raise LeaseProcessError('unaccounted lease job member')
        return members


def reap_children(limit=2):
    deadline = time.monotonic() + limit
    clean = True
    while True:
        try:
            pid, _ = os.waitpid(-1, os.WNOHANG)
        except ChildProcessError:
            return clean
        clean = False
        if not pid:
            for task in Path('/proc/self/task').iterdir():
                for child in (task / 'children').read_text().split():
                    with contextlib.suppress(ProcessLookupError):
                        fd = os.pidfd_open(int(child))
                        try:
                            if int(status_fields(Path('/proc') / child)['PPid']) == os.getpid():
                                signal.pidfd_send_signal(fd, signal.SIGKILL)
                        finally:
                            os.close(fd)
            time.sleep(.01)
        require(time.monotonic() < deadline, 'lease cleanup deadline')


def process_set(helper, pids, children, proc):
    check_holders(proc, namespaces(proc / 'self'), lambda: accept['under'](helper))
    scope = JobScope(proc, helper)
    scope.check(lambda: accept['under'](helper))
    observed = accept['under'](helper)
    require(set(pids) <= observed and all(scope.member(pid) for pid in pids), 'missing lease process')
    extra = observed - set(pids)
    if extra and not (children and all(children(pid) for pid in extra)):
        raise LeaseProcessError('lease process set')


def r2(helper, pids, responder=None, gateway=None, port=None, proc=Path('/proc'), optional_gateway=False, children=None,
       optional_responder=False):
    process_set(helper, pids, children, proc)
    net = proc / 'self/net'
    for family in ('tcp6', 'udp6', 'raw', 'raw6', 'packet'):
        require(not rows(net, family), 'unexpected socket family')
    for family in ('udp', 'tcp'):
        if family == 'udp':
            pid, address = responder, '00000000:0025'
        else:
            pid = gateway
            require(port in (23, 95) if pid else port is None, 'gateway rung')
            address = f'0100000A:{port:04X}' if pid else None
        listeners, owned = stable_listeners(net, family, proc / str(pid) if pid is not None else None)
        if (optional_gateway if family == 'tcp' else optional_responder) and pid is not None and not listeners:
            continue
        require(len(listeners) == int(pid is not None), 'listener count')
        if pid is not None:
            row, = listeners
            require(row[1] == address and row[2] == '00000000:0000' and int(row[9]) in owned,
                    'listener address or owner')


def stable_listeners(net, family, owner, attempts=3):
    listening = lambda: [r for r in rows(net, family) if family == 'udp' or r[3] == '0A']
    for _ in range(attempts):
        before = listening()
        owned = sock_inodes(owner) if owner is not None and before else set()
        if listening() == before:
            return before, owned
    raise ValueError('listener changed while observed')


def unix_peers():
    peers = {}
    with socket.socket(socket.AF_NETLINK, socket.SOCK_RAW, 4) as sock:
        sock.settimeout(1)
        request = struct.pack('=BBH5I', socket.AF_UNIX, 0, 0, 0xffffffff, 0, 4, 0xffffffff, 0xffffffff)
        sock.sendto(struct.pack('=IHHII', 16 + len(request), 20, 0x301, 1, 0) + request, (0, 0))
        while True:
            data, _, flags, sender = sock.recvmsg(1 << 18)
            require(sender[0] == 0 and not flags, 'unix diag sender')
            while data:
                size, kind, flags, seq, _ = struct.unpack_from('=IHHII', data)
                require(16 <= size <= len(data) and seq == 1 and not flags & 16, 'unix diag header')
                msg, data = data[16:size], data[(size+3) & ~3:]
                if kind == 3:
                    require(not any(msg), 'unix diag done')
                    return peers
                require(kind == 20 and len(msg) >= 16, 'unix diag message')
                family, socktype, state, _, inode, _, _ = struct.unpack_from('=4BIII', msg)
                attrs = msg[16:]
                while attrs:
                    n, k = struct.unpack_from('=HH', attrs)
                    require(4 <= n <= len(attrs), 'unix diag attribute')
                    if k == 2 and n == 8 and (family, socktype, state) == (socket.AF_UNIX, socket.SOCK_STREAM, 1):
                        peers[inode], = struct.unpack_from('=I', attrs, 4)
                    attrs = attrs[(n+3) & ~3:]


def mount_id(info):
    return int(next(v for k, v in (line.split(':', 1) for line in info.splitlines()) if k == 'mnt_id'))


def inet_datagram(pid, number, inode):
    pidfd = os.pidfd_open(pid)
    try:
        fd = ctypes.CDLL(None).pidfd_getfd(pidfd, number, 0)
        require(fd >= 0, 'subject socket inaccessible')
        try:
            identity = os.fstat(fd)
            require(stat.S_ISSOCK(identity.st_mode) and identity.st_ino == inode, 'subject socket changed')
            with socket.fromfd(fd, socket.AF_INET, socket.SOCK_DGRAM) as sock:
                return (sock.getsockopt(socket.SOL_SOCKET, socket.SO_DOMAIN) == socket.AF_INET and
                        sock.getsockopt(socket.SOL_SOCKET, socket.SO_TYPE) == socket.SOCK_DGRAM)
        finally:
            os.close(fd)
    finally:
        os.close(pidfd)


def fd_class(number, target, info, mode, vault, vault_id, xsockets, datagram):
    if number == 0 and target == '/dev/null' and stat.S_ISCHR(mode):
        return 'stdin'
    if target == '/dev/net/tun' and stat.S_ISCHR(mode) and re.search(r'^iff:\s*tun0$', info, re.M):
        return 'tun'
    if stat.S_ISREG(mode) and mount_id(info) == vault_id and vault in Path(target).parents:
        return 'vault'
    if stat.S_ISSOCK(mode) and (m := re.fullmatch(r'socket:\[(\d+)\]', target)):
        inode = int(m[1])
        if inode in xsockets:
            return 'display'
        if datagram(number, inode):
            return 'datagram'
    raise ValueError('unclassified subject descriptor')


def r3(vlm, xvfb, vault, images, membership, proc=Path('/proc'), peers=unix_peers):
    membership()
    subject = proc / str(vlm)
    accept['capabilities']((subject / 'status').read_text())
    require(os.path.samestat((subject / 'exe').stat(), images[0].stat()), 'subject loader')
    mounts = [line.split() for line in (subject / 'mountinfo').read_text().splitlines()]
    writable = [row for row in mounts if 'rw' in row[5].split(',')]
    require(len(writable) == 1 and writable[0][4] == '/dev/shm' and
            writable[0][writable[0].index('-') + 1:][:2] == ['tmpfs', 'ttest-vault'], 'subject writable mounts')
    mappings = {(f[3], int(f[4]), f[5]) for line in (subject / 'maps').read_text().splitlines()
                if len(f := line.split(None, 5)) == 6 and 'x' in f[1]}
    for image in images:
        with image.open('rb') as file, mmap.mmap(file.fileno(), 1, access=mmap.ACCESS_COPY) as mapping:
            address = ctypes.addressof(ctypes.c_char.from_buffer(mapping))
            for line in Path('/proc/self/maps').read_text().splitlines():
                fields = line.split(None, 5)
                lo, hi = (int(v, 16) for v in fields[0].split('-'))
                if lo <= address < hi:
                    require(len(fields) == 6 and fields[5] == str(image) and
                            (fields[3], int(fields[4]), fields[5]) in mappings, 'subject image')
                    break
            else:
                raise ValueError('reference image')
    datagram = lambda number, inode: inet_datagram(vlm, number, inode)
    server = sock_inodes(proc / str(xvfb))
    xsockets = {i for i, peer in peers().items() if peer in server}
    fd = os.open(vault, os.O_PATH | os.O_DIRECTORY)
    try:
        vault_id = mount_id(Path(f'/proc/self/fdinfo/{fd}').read_text())
        subject_vault = int(writable[0][0])
        device = os.fstat(fd).st_dev
        require(writable[0][2:4] == [f'{os.major(device)}:{os.minor(device)}', '/'], 'subject vault device')
        kinds = {}
        for item in (subject / 'fd').iterdir():
            try:
                target, info, mode = os.readlink(item), (subject / 'fdinfo' / item.name).read_text(), item.stat().st_mode
            except FileNotFoundError:
                if vanished(subject, 0):
                    raise
                continue
            expected = subject_vault if stat.S_ISREG(mode) and mount_id(info) == subject_vault else vault_id
            kinds[int(item.name)] = fd_class(int(item.name), target, info, mode, vault, expected, xsockets, datagram)
        require(kinds.get(0) == 'stdin' and all(kinds.get(i) == 'vault' for i in (1, 2)), 'subject stdio')
    finally:
        os.close(fd)
