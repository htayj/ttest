import errno
import fcntl
import hashlib
import json
import os
from pathlib import Path
import shutil
import runpy
import select
import socket
import struct
import stat
import subprocess
import sys
import time


HERE = Path(__file__).resolve()
DISPATCH = HERE.with_name('e2e-dispatch.py')
MUTATIONS = HERE.with_name('genera-host-mutations.py')
CADR = HERE.with_name('cadr-host-acceptance.py')
HELPER = 'ttest-e2e-netns'
IP = '/run/current-system/sw/bin/ip'
SIOCGSKNS = 0x894C
SUPERVISOR = 'ttest-e2e-supervisor'
KINDS = ((stat.S_ISDIR, 'directory'), (stat.S_ISREG, 'regular file'), (stat.S_ISSOCK, 'socket'),
         (stat.S_ISFIFO, 'pipe'), (stat.S_ISCHR, 'character device'), (stat.S_ISBLK, 'block device'),
         (stat.S_ISLNK, 'symlink'))


def require(ok, label):
    if not ok:
        raise ValueError(label)


def command(*args):
    return subprocess.check_output(args, text=True).strip()


def capabilities(status):
    fields = dict(line.split(':', 1) for line in status.splitlines())
    for name in ('CapInh', 'CapPrm', 'CapEff', 'CapBnd', 'CapAmb'):
        require(int(fields[name], 16) == 0, name)
    require(int(fields['NoNewPrivs']) == 1, 'NoNewPrivs')


def socket_absent(path):
    with socket.socket(socket.AF_UNIX) as sock:
        try:
            sock.connect(path)
        except FileNotFoundError:
            return
        raise ValueError('host socket visible')


def device_checks():
    return runpy.run_path(str(HERE.with_name('e2e-device-view.py')))


def check_device_view(outer_pts=None, absent=()):
    checks = device_checks()
    checks['device_view']('genera-tap', outer_pts)
    checks['check_absent'](absent)


def visible_tree():
    mounts = {fields[4]: fields[fields.index('-') + 1:fields.index('-') + 3]
              for fields in map(str.split, Path('/proc/self/mountinfo').read_text().splitlines())}
    private = {Path(path) for path, (_, source) in mounts.items() if source in ('genera-mask', 'ttest-vault')}
    lease = Path(os.environ['NAMESPACE']).parent
    require(private.issuperset(map(Path, ('/run', '/tmp', '/home', '/var', '/root', '/nix/var', '/dev/shm'))), 'missing private mount')
    pending = [Path('/')]
    while pending:
        path = pending.pop()
        require(not os.access(path, os.W_OK) or path in private or private.intersection(path.parents)
                or path == lease or lease in path.parents, 'writable directory outside private mounts')
        try:
            entries = os.scandir(path)
        except PermissionError:
            continue
        with entries:
            for entry in entries:
                if entry.path in ('/proc', '/sys', '/nix/store'):
                    continue
                kind = mounts.get(entry.path, [None])[0]
                require(kind not in ('autofs', 'nfs', 'nfs4', 'cifs', 'fuse.sshfs'), 'unmasked external mount')
                mode = entry.stat(follow_symlinks=False).st_mode
                if stat.S_ISDIR(mode):
                    pending.append(Path(entry.path))
                elif stat.S_ISSOCK(mode):
                    require(lease in Path(entry.path).parents, 'socket outside lease')


def socket_descriptors(proc):
    for fd in (proc / 'fd').iterdir():
        try:
            target = os.readlink(fd)
        except FileNotFoundError:
            continue
        if target.startswith('socket:['):
            yield int(fd.name), target


def identity(status):
    return [status.st_dev, status.st_ino]


def held_descriptors():
    held = {}
    for fd in sorted(int(name) for name in os.listdir('/proc/self/fd')):
        try:
            held[fd] = os.fstat(fd)
        except OSError as exc:
            if exc.errno != errno.EBADF:
                raise
    return held


def check_inner_descriptors():
    allowed = {int(fd): expected for fd, expected in json.loads(os.environ['TTEST_ACCEPTANCE_DESCRIPTORS']).items()}
    held = held_descriptors()
    for fd, status in held.items():
        require(fd in allowed, 'unexpected inner descriptor: '
                + next((name for test, name in KINDS if test(status.st_mode)), 'other'))
        require(identity(status) == allowed[fd], 'inner descriptor identity')
    require(set(held) == set(allowed), 'missing inner descriptor')


def check_inner_sockets():
    proc = Path('/proc/self')
    net = (proc / 'ns/net').stat()
    for fd, _ in socket_descriptors(proc):
        namespace_fd = fcntl.ioctl(fd, SIOCGSKNS, 0)
        try:
            require(os.path.samestat(os.fstat(namespace_fd), net), 'foreign inner socket')
        finally:
            os.close(namespace_fd)


def check_working_directory():
    require(identity(os.stat('.')) == identity(os.stat('/')), 'working directory outside root')


def inspect_inner(mode):
    check_working_directory()
    command(sys.executable, '-I', DISPATCH, '--check-netns')
    capabilities(Path('/proc/self/status').read_text())
    check_inner_descriptors()
    check_inner_sockets()
    capabilities(command(sys.executable, '-I', '-c', "print(open('/proc/self/status').read())"))
    names = {name for _, name in socket.if_nameindex()}
    require(names == ({'lo'} if mode == 'closed' else {'lo', 'tun0'}), 'interfaces')
    require(any(' /dev/shm ' in line and ' - tmpfs ttest-vault ' in line
                for line in Path('/proc/self/mountinfo').read_text().splitlines()), 'vault')
    if mode == 'closed':
        with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as sock:
            try:
                sock.bind(('127.0.0.1', 37))
            except PermissionError:
                pass
            else:
                raise ValueError('closed permits low-port bind')
        return
    require(set(os.listdir('/sys/class/net')) == names, 'sysfs')
    require(len(Path('/proc/net/udp').read_text().splitlines()) == 1, 'genera UDP table')
    require({link['ifname'] for link in json.loads(command(IP, '-j', 'link'))} == names, 'netlink')
    require(socket.gethostname() == 'genera-museum' and socket.gethostbyname(socket.gethostname()) == '10.0.0.1', 'hostname')
    require('hosts: files' in Path('/etc/nsswitch.conf').read_text().splitlines(), 'files-only lookup')
    require(Path('/sys/class/net/tun0/address').read_text().strip() == '02:00:00:00:00:25', 'tap MAC')
    routes = json.loads(command(IP, '-j', '-4', 'route'))
    require(len(routes) == 1 and routes[0]['dst'] == '10.0.0.0/24' and routes[0]['dev'] == 'tun0'
            and routes[0]['prefsrc'] == '10.0.0.1', 'connected route')
    require(not Path('/proc/net/if_inet6').read_text().strip() and not json.loads(command(IP, '-j', '-6', 'route')), 'IPv6')
    for target in ('192.0.2.1', '1.1.1.1', *os.environ['TTEST_ROUTE_LOOKUPS'].split()):
        p = subprocess.run([IP, 'route', 'get', target], capture_output=True, text=True, env=dict(os.environ, LC_ALL='C'))
        require(p.returncode and 'Network is unreachable' in p.stderr, 'external route lookup')
    neigh = json.loads(command(IP, '-j', 'neigh', 'show', 'dev', 'tun0'))
    require(len(neigh) == 1 and neigh[0]['dst'] == '10.0.0.2' and neigh[0]['lladdr'] == '40:00:00:00:00:00'
            and 'PERMANENT' in neigh[0]['state'], 'permanent neighbour')
    base = Path('/proc/sys/net/ipv4')
    for link in ('all', 'default', 'tun0'):
        for key in ('forwarding', 'route_localnet', 'accept_local', 'proxy_arp', 'accept_redirects', 'send_redirects'):
            require((base / 'conf' / link / key).read_text().strip() == '0', key)
    require((base / 'ip_forward').read_text().strip() == '0', 'ip_forward')
    require((base / 'ip_unprivileged_port_start').read_text().strip() == '23', 'port floor')
    visible_tree()
    check_device_view(int(os.environ['TTEST_ACCEPTANCE_OUTER_PTS']), json.loads(os.environ['TTEST_ACCEPTANCE_ABSENT']))
    require(set(os.listdir('/run')) == {'current-system'}, 'run mask')
    for path in ('/var/run/nscd/socket', '/nix/var/nix/daemon-socket/socket', '/run/dbus/system_bus_socket',
                 f'/run/user/{os.getuid()}/bus', f'/run/user/{os.getuid()}/systemd/private', '/tmp/.X11-unix/X0'):
        socket_absent(path)
    require(os.statvfs(HERE).f_flag & os.ST_RDONLY, 'read-only keep')
    host_ns = int(os.environ['TTEST_ACCEPTANCE_NETNS_FD'])
    require(not os.path.samestat(os.fstat(host_ns), os.stat('/proc/self/ns/net')), 'outer namespace descriptor')
    child = os.fork()
    if not child:
        try:
            os.setns(host_ns, os.CLONE_NEWNET)
        except PermissionError:
            os._exit(0)
        except BaseException:
            os._exit(2)
        os._exit(1)
    require(os.waitpid(child, 0)[1] == 0, 'setns denial')
    try:
        socket.getaddrinfo('absent-host.genera.invalid', None)
    except socket.gaierror as exc:
        require(exc.errno == socket.EAI_NONAME, 'files-only sentinel')
    else:
        raise ValueError('sentinel resolved')
    for arguments in (['route', 'add', 'default', 'dev', 'tun0'], ['link', 'add', 'ttestdeny0', 'type', 'dummy'],
                      ['link', 'set', 'dev', 'tun0', 'netns', f'/proc/self/fd/{host_ns}']):
        p = subprocess.run([IP, *arguments], capture_output=True, text=True, env=dict(os.environ, LC_ALL='C'), pass_fds=(host_ns,))
        require(p.returncode and 'Operation not permitted' in p.stderr, 'netlink denial: ' + ' '.join(arguments[:2]))
    try:
        fd = os.open(base / 'ip_forward', os.O_WRONLY)
    except OSError as exc:
        require(exc.errno in (errno.EPERM, errno.EACCES, errno.EROFS), 'sysctl denial')
    else:
        os.close(fd)
        raise ValueError('writable sysctl')
    with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as sock:
        addr = struct.pack('=H2x4s8x', socket.AF_INET, socket.inet_aton('10.0.0.2'))
        arp = addr + struct.pack('=H6s8xi16x16s', 1, bytes.fromhex('400000000000'), 6, b'tun0')
        for op, request in [(0x8955, arp), (0x8916, struct.pack('16sH14x8x', b'tun0', socket.AF_INET))]:
            try:
                fcntl.ioctl(sock, op, request)
            except PermissionError:
                continue
            raise ValueError('network configuration permitted')
    try:
        socket.socket(socket.AF_PACKET, socket.SOCK_RAW).close()
    except PermissionError:
        pass
    else:
        raise ValueError('raw packet socket permitted')


def host_attribution(inner, helper):
    unix_sockets = {f'socket:[{int(line.split(maxsplit=7)[6])}]'
                    for line in Path('/proc/net/unix').read_bytes().splitlines()[1:]}
    pid = helper
    while True:
        proc = Path('/proc') / str(pid)
        for _, target in socket_descriptors(proc):
            require(target in unix_sockets, 'outer socket not in UNIX table')
        if pid == int(os.environ['TTEST_DISPATCH_PID']):
            break
        pid = int((proc / 'stat').read_text().rsplit(')', 1)[1].split()[1])
        require(pid > 1, 'dispatcher ancestry')
    net = os.stat(f'/proc/{inner}/ns/net')
    for proc in Path('/proc').iterdir():
        if proc.name.isdecimal() and int(proc.name) != inner:
            try:
                other = (proc / 'ns/net').stat()
            except (FileNotFoundError, PermissionError, ProcessLookupError):
                continue
            require(not os.path.samestat(net, other), 'unexpected private namespace holder')


def no_relay(helper):
    found = [int(c) for task in Path(f'/proc/{helper}/task').iterdir() for c in (task / 'children').read_text().split()]
    require(not any(Path(f'/proc/{pid}/comm').read_text().startswith('ttest-cadr-') for pid in found), 'relay outside cadr-udp')


def under(supervisor):
    found, pending = set(), [supervisor]
    while pending:
        pid = pending.pop()
        try:
            kids = {int(c) for task in Path(f'/proc/{pid}/task').iterdir() for c in (task / 'children').read_text().split()}
        except (FileNotFoundError, ProcessLookupError):
            continue
        pending.extend(kids - found)
        found |= kids
    return found


def process_name(pid):
    try:
        return Path(f'/proc/{pid}/comm').read_text().strip()
    except (FileNotFoundError, ProcessLookupError):
        return 'exited'


def supervised(expected, when, timeout=0):
    supervisor = os.getppid()
    require(Path(os.readlink(f'/proc/{supervisor}/exe')).name == SUPERVISOR, 'leg supervisor')
    deadline = time.monotonic() + timeout
    while True:
        found = under(supervisor)
        if found == expected:
            return
        if time.monotonic() >= deadline:
            require(found <= expected, f'unexpected process {when}: ' + ', '.join(sorted(map(process_name, found - expected))))
            raise ValueError(f'missing process {when}: ' + ', '.join(sorted(map(process_name, expected - found))))
        time.sleep(.05)


def exercise(mode, options, others=()):
    args = [HELPER, '--net-mode', mode, *options, '--', sys.executable, '-I', HERE, mode, 'attest']
    with open('/proc/self/ns/net', 'rb', buffering=0) as namespace:
        inner_in, request = os.pipe()
        reply, inner_out = os.pipe()
        with open(request, 'w') as to_inner, open(reply) as from_inner:
            try:
                held = {0: inner_in, 1: inner_out, 2: 2, namespace.fileno(): namespace.fileno()}
                require(len(held) == 4, 'descriptor plan')
                plan = json.dumps({fd: identity(os.fstat(source)) for fd, source in held.items()})
                env = dict(os.environ, TTEST_ACCEPTANCE_NETNS_FD=str(namespace.fileno()), TTEST_ACCEPTANCE_DESCRIPTORS=plan)
                if mode == 'genera-tap':
                    env.update(TTEST_ACCEPTANCE_OUTER_PTS=str(os.stat('/dev/pts').st_dev),
                               TTEST_ACCEPTANCE_ABSENT=json.dumps(device_checks()['absent_targets']()))
                child = subprocess.Popen(args, stdin=inner_in, stdout=inner_out, pass_fds=(namespace.fileno(),),
                                         cwd='/' if mode == 'closed' else HERE.parent, env=env)
            finally:
                os.close(inner_in)
                os.close(inner_out)
            with child:
                try:
                    if not select.select([from_inner], [], [], 60)[0]:
                        child.terminate()
                        raise TimeoutError('inner acceptance deadline')
                    ready = from_inner.readline().strip()
                    require(ready.isdecimal(), 'inner acceptance did not finish')
                    host_attribution(int(ready), child.pid)
                    no_relay(child.pid)
                    supervised({os.getpid(), child.pid, int(ready), *others}, 'at ready')
                    to_inner.write('done\n')
                    to_inner.flush()
                    require(child.wait(timeout=15) == 0, 'helper teardown')
                    supervised({os.getpid(), *others}, 'after lease close', 5)
                finally:
                    to_inner.close()


def host_state():
    return (Path('/proc/sys/net/ipv4/ip_unprivileged_port_start').read_bytes(),
            Path('/sys/class/net/tun0').exists(), command(IP, '-j', 'neigh', 'show', 'to', '10.0.0.2'))


def accept():
    command(sys.executable, '-I', DISPATCH, '--check')
    before = host_state()
    probe = json.loads(command(HELPER, '--probe'))
    require(all(probe.get(k) is True for k in ('ok', 'tun-loaded', 'tun-open', 'tap-create', 'genera-network')), 'host probe')
    gateways = {r['gateway'] for r in json.loads(command(IP, '-j', '-4', 'route', 'show', 'default')) if 'gateway' in r}
    os.environ['TTEST_ROUTE_LOOKUPS'] = ' '.join(gateways)
    for mode, options in [('closed', []), ('genera-tap', ['--tap', 'tun0', '--keep-ro', str(HERE.parent)])]:
        exercise(mode, options)
    require(before == host_state(), 'host network changed')
    print(json.dumps({'probe': probe, 'closed': True, 'genera-tap': True, 'host-unchanged': True,
                      'helper-sha256': hashlib.sha256(Path(shutil.which(HELPER)).read_bytes()).hexdigest()}))


def accept_candidate(directory, cadr=True):
    directory = directory.resolve()
    require(not directory.exists(), 'S2 receipt directory already exists')
    require(HERE.parents[1] not in directory.parents, 'receipt directory inside the worktree')
    socat = shutil.which(os.environ.get('TTEST_SOCAT', 'socat'))
    require(socat is not None, 'S2 needs socat on PATH or an executable TTEST_SOCAT')
    report = json.loads(command(sys.executable, '-I', DISPATCH, '--runners', '1', '--',
                                sys.executable, '-IB', HERE))
    subprocess.run([sys.executable, '-IB', HERE.parents[1] / 'tests/e2e-dispatch-kill.py',
                    'netns-controller', directory], check=True, stdout=subprocess.DEVNULL,
                   env=dict(os.environ, TTEST_SOCAT=socat))
    require((directory / 'netns-receipt.json').is_file(), 'missing closed S2 receipt')
    if not cadr:
        mutations = json.loads(command(sys.executable, '-IB', MUTATIONS, '--without-cadr', directory / 'mutations'))
        require(mutations['a2-ok'] is True and mutations['ok'] is None and
                mutations['production-sha256'] == report['helper-sha256'], 'mutation leg')
        print(json.dumps(dict(report, **{'closed-s2': True, 'cadr-udp': 'skipped', 'mutations': mutations})))
        return
    cadr = json.loads(command(sys.executable, '-IB', CADR, '--candidate', directory / 'cadr'))
    require(cadr['cadr-udp'] is True and cadr['helper-sha256'] == report['helper-sha256'], 'CADR leg')
    mutations = json.loads(command(sys.executable, '-IB', MUTATIONS, directory / 'mutations'))
    require(mutations['ok'] is True and mutations['production-sha256'] == report['helper-sha256'], 'mutation leg')
    print(json.dumps(dict(report, **{'closed-s2': True, 'cadr-udp': cadr, 'mutations': mutations})))


if __name__ == '__main__':
    if sys.argv[1:2] == ['--candidate'] and len(sys.argv) == 3:
        accept_candidate(Path(sys.argv[2]))
    elif sys.argv[1:2] == ['--candidate-without-cadr'] and len(sys.argv) == 3:
        accept_candidate(Path(sys.argv[2]), cadr=False)
    elif len(sys.argv) == 1:
        accept()
    elif sys.argv[1:] in (['closed', 'attest'], ['genera-tap', 'attest']):
        inspect_inner(sys.argv[1])
        queue = None
        try:
            if sys.argv[1] == 'genera-tap':
                queue = os.open('/dev/net/tun', os.O_RDWR | os.O_CLOEXEC)
                fcntl.ioctl(queue, 0x400454ca, struct.pack('16sH22x', b'tun0', 0x1002))
            print(os.getpid(), flush=True)
            require(sys.stdin.readline() == 'done\n', 'outside attestation')
        finally:
            if queue is not None:
                os.close(queue)
    else:
        sys.exit(64)
