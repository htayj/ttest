import errno
import fcntl
import hashlib
import json
import os
from pathlib import Path
import shutil
import select
import socket
import struct
import stat
import subprocess
import sys


HERE = Path(__file__).resolve()
DISPATCH = HERE.with_name('e2e-dispatch.py')
HELPER = 'ttest-e2e-netns'
IP = '/run/current-system/sw/bin/ip'
SIOCGSKNS = 0x894C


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


def check_inner_sockets():
    proc = Path('/proc/self')
    net = (proc / 'ns/net').stat()
    for fd, _ in socket_descriptors(proc):
        namespace_fd = fcntl.ioctl(fd, SIOCGSKNS, 0)
        try:
            require(os.path.samestat(os.fstat(namespace_fd), net), 'foreign inner socket')
        finally:
            os.close(namespace_fd)


def inspect_inner(mode):
    command(sys.executable, '-I', DISPATCH, '--check-netns')
    capabilities(Path('/proc/self/status').read_text())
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


def exercise(mode, options):
    args = [HELPER, '--net-mode', mode, *options, '--', sys.executable, '-I', HERE, mode, 'attest']
    with open('/proc/self/ns/net', 'rb', buffering=0) as namespace, subprocess.Popen(
            args, stdin=subprocess.PIPE, stdout=subprocess.PIPE, text=True, pass_fds=(namespace.fileno(),),
            env=dict(os.environ, TTEST_ACCEPTANCE_NETNS_FD=str(namespace.fileno()))) as child:
        try:
            if not select.select([child.stdout], [], [], 60)[0]:
                child.terminate()
                raise TimeoutError('inner acceptance deadline')
            ready = child.stdout.readline().strip()
            require(ready.isdecimal(), 'inner acceptance did not finish')
            host_attribution(int(ready), child.pid)
            child.stdin.write('done\n')
            child.stdin.flush()
            require(child.wait(timeout=15) == 0, 'helper teardown')
        finally:
            child.stdin.close()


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


def accept_candidate(directory):
    directory = directory.resolve()
    require(not directory.exists(), 'S2 receipt directory already exists')
    report = json.loads(command(sys.executable, '-I', DISPATCH, '--runners', '1', '--',
                                sys.executable, '-IB', HERE))
    subprocess.run([sys.executable, '-IB', HERE.parents[1] / 'tests/e2e-dispatch-kill.py',
                    'netns-controller', directory], check=True, stdout=subprocess.DEVNULL)
    require((directory / 'netns-receipt.json').is_file(), 'missing closed S2 receipt')
    print(json.dumps(dict(report, **{'closed-s2': True})))


if __name__ == '__main__':
    if sys.argv[1:2] == ['--candidate'] and len(sys.argv) == 3:
        accept_candidate(Path(sys.argv[2]))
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
