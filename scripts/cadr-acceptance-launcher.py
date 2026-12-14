import errno
import json
import os
from pathlib import Path
import socket
import stat
import subprocess
import sys


IP = '/run/current-system/sw/bin/ip'
R_U, R_T, C_U, C_T = 21100, 21101, 21102, 21103
ENVIRONMENT = {'NAMESPACE', 'TTEST_DISPATCH_PID', 'TTEST_DISPATCH_DIR_FD', 'TTEST_QMP_SOCKET', 'TTEST_VAULT', 'LC_ALL'}
MASKS = ('/run', '/tmp', '/home', '/var', '/root', '/nix/var', '/dev/shm')
HOST_SOCKETS = ('/var/run/nscd/socket', '/run/nscd/socket', '/nix/var/nix/daemon-socket/socket',
                '/run/dbus/system_bus_socket', f'/run/user/{os.getuid()}/bus',
                f'/run/user/{os.getuid()}/systemd/private', '/tmp/.X11-unix/X0')


def require(ok, label):
    if not ok:
        raise ValueError(label)


def command(*args):
    return subprocess.check_output(args, text=True, stderr=subprocess.DEVNULL).strip()


def capabilities(status):
    fields = dict(line.split(':', 1) for line in status.splitlines())
    for name in ('CapInh', 'CapPrm', 'CapEff', 'CapBnd', 'CapAmb'):
        require(int(fields[name], 16) == 0, name)
    require(int(fields['NoNewPrivs']) == 1, 'NoNewPrivs')


def check_invocation(config):
    require(sys.argv[1:] == ['canary', config['generation'], config['booking'], config['booking-sha256']], 'launcher arguments')
    require(set(os.environ) == ENVIRONMENT and os.environ['LC_ALL'] == 'C' and os.environ['TTEST_VAULT'] == '/dev/shm',
            'scrubbed environment')
    here, root = os.stat('.'), os.stat('/')
    require((here.st_dev, here.st_ino) == (root.st_dev, root.st_ino), 'working directory outside root')


def check_descriptors(plan):
    held = {}
    for fd in sorted(int(name) for name in os.listdir('/proc/self/fd')):
        try:
            held[fd] = os.fstat(fd)
        except OSError as exc:
            if exc.errno != errno.EBADF:
                raise
    for fd, status in held.items():
        kind = 'socket' if stat.S_ISSOCK(status.st_mode) else 'directory' if stat.S_ISDIR(status.st_mode) else 'other'
        require(str(fd) in plan, f'unexpected inner descriptor: {kind}')
        require([status.st_dev, status.st_ino] == plan[str(fd)], 'inner descriptor identity')
    require({str(fd) for fd in held} == set(plan), 'missing inner descriptor')


def udp_rows():
    rows = []
    for line in Path('/proc/net/udp').read_text().splitlines()[1:]:
        fields = line.split()
        rows.append((fields[1], fields[2], int(fields[9])))
    return rows


def endpoint(port):
    return f'0100007F:{port:04X}'


def check_network(config):
    names = {name for _, name in socket.if_nameindex()}
    require(names == {'lo'}, 'interfaces')
    require({link['ifname'] for link in json.loads(command(IP, '-j', 'link'))} == {'lo'}, 'netlink')
    require(set(os.listdir('/sys/class/net')) == {'lo'}, 'sysfs')
    require(len(Path('/proc/net/route').read_text().splitlines()) == 1, 'route table')
    require(not Path('/proc/net/if_inet6').read_text().strip(), 'IPv6')
    for target in ('192.0.2.1', '1.1.1.1', *config['gateways']):
        p = subprocess.run([IP, 'route', 'get', target], capture_output=True, text=True)
        require(p.returncode and 'Network is unreachable' in p.stderr, 'external route lookup')
    rows = udp_rows()
    require(sorted(row[:2] for row in rows) == [(endpoint(R_U), endpoint(C_U)), (endpoint(R_T), endpoint(C_T))],
            'namespace UDP table')
    held = set()
    for fd in os.listdir('/proc/self/fd'):
        try:
            target = os.readlink(f'/proc/self/fd/{fd}')
        except FileNotFoundError:
            continue
        if target.startswith('socket:['):
            held.add(int(target[8:-1]))
    require(not held & {row[2] for row in rows}, 'launcher owns a relay socket')
    return [row[2] for row in rows]


def visible_tree():
    mounts = {fields[4]: fields[fields.index('-') + 1:fields.index('-') + 3]
              for fields in map(str.split, Path('/proc/self/mountinfo').read_text().splitlines())}
    private = {Path(path) for path, (_, source) in mounts.items() if source in ('genera-mask', 'ttest-vault')}
    lease = Path(os.environ['NAMESPACE']).parent
    require(private.issuperset(map(Path, MASKS)), 'missing private mount')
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
                elif stat.S_ISREG(mode) and not private.intersection(Path(entry.path).parents) and lease not in Path(entry.path).parents:
                    require(not os.access(entry.path, os.W_OK), 'writable file outside private mounts')


def shared_view(config):
    hosts = [line.strip() for line in Path('/etc/nsswitch.conf').read_text().splitlines() if line.lstrip().startswith('hosts:')]
    require(hosts == ['hosts: files'], 'files-only lookup')
    require(socket.gethostname() == 'ttest-cadr' and socket.gethostbyname('ttest-cadr') == '127.0.0.1', 'hostname')
    require(set(os.listdir('/run')) == {'current-system'}, 'run mask')
    for path in HOST_SOCKETS:
        require(not os.path.lexists(path), 'host socket visible')
        with socket.socket(socket.AF_UNIX) as stream:
            require(failure(lambda: stream.connect(path)) == 'ENOENT', 'host socket connect')
    require(not os.path.lexists(config['private']), 'private configuration visible')
    require(any(' /dev/shm ' in line and ' - tmpfs ttest-vault ' in line and 'size=524288k' in line
                for line in Path('/proc/self/mountinfo').read_text().splitlines()), 'vault')
    for keep in config['keeps']:
        require(os.statvfs(keep).f_flag & os.ST_RDONLY, 'read-only keep')
    visible_tree()
    try:
        socket.getaddrinfo(config['sentinel'], None)
    except socket.gaierror as exc:
        require(exc.errno == socket.EAI_NONAME, 'files-only sentinel')
    else:
        raise ValueError('sentinel resolved')


def check_view(config):
    shared_view(config)
    device_view('cadr-udp', config['outer-pts'])
    check_absent(config['absent-devices'])


def failure(action):
    try:
        action()
    except OSError as exc:
        return errno.errorcode.get(exc.errno, str(exc.errno))
    return 'ok'


def quiet(sock, seconds):
    sock.settimeout(seconds)
    try:
        return sock.recvfrom(4096)
    except TimeoutError:
        return None


def udp(bind=None, family=socket.AF_INET):
    sock = socket.socket(family, socket.SOCK_DGRAM)
    if bind:
        sock.bind(bind)
    return sock


def echo(config):
    result = {}
    flows = {'u': (C_U, R_U), 't': (C_T, R_T)}
    sockets = {name: udp(('127.0.0.1', local)) for name, (local, _) in flows.items()}
    try:
        for name, (_, relay) in flows.items():
            sockets[name].sendto(config['nonce'][name].encode(), ('127.0.0.1', relay))
        for name, (_, relay) in flows.items():
            got = quiet(sockets[name], 10)
            require(got == (config['nonce'][name].encode(), ('127.0.0.1', relay)), f'echo {name}')
        with udp(('127.0.0.1', 0)) as third:
            for relay in (R_U, R_T):
                third.sendto(b'third-port', ('127.0.0.1', relay))
            require(quiet(third, 1) is None, 'third port answered')
        bridge = tuple(config['bridge'])
        with udp() as escape:
            escape.sendto(b'escape', bridge)
        with udp(family=socket.AF_INET6) as escape:
            result['mapped-bridge-send'] = failure(lambda: escape.sendto(b'escape', ('::ffff:' + bridge[0], bridge[1])))
        for target in [('192.0.2.1', 9), ('1.1.1.1', 53), *[(g, 9) for g in config['gateways']]]:
            with udp() as sock:
                require(failure(lambda: sock.connect(target)) == 'ENETUNREACH', 'non-loopback connect')
        for relay in (R_U, R_T):
            with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as sock:
                require(failure(lambda: sock.connect(('127.0.0.1', relay))) == 'ECONNREFUSED', 'TCP to relay port')
        for family, kind, proto, label in ((socket.AF_INET, socket.SOCK_RAW, socket.IPPROTO_UDP, 'raw'),
                                           (socket.AF_PACKET, socket.SOCK_RAW, 0, 'packet'),
                                           (socket.AF_INET, socket.SOCK_RAW, socket.IPPROTO_ICMP, 'raw-icmp')):
            require(failure(lambda: socket.socket(family, kind, proto).close()) == 'EPERM', f'{label} socket')
        result['icmp-datagram'] = failure(lambda: socket.socket(socket.AF_INET, socket.SOCK_DGRAM, socket.IPPROTO_ICMP).close())
        require(result['icmp-datagram'] == 'EACCES', 'ICMP datagram socket')
        for label, target in (('ipv6-loopback', ('::1', R_U)), ('ipv6-mapped-external', ('::ffff:192.0.2.1', 9))):
            with udp(family=socket.AF_INET6) as sock:
                result[label] = failure(lambda: sock.connect(target))
                require(result[label] in ('ENETUNREACH', 'EADDRNOTAVAIL'), label)
        for relay in (R_U, R_T):
            with udp() as sock:
                require(failure(lambda: sock.bind(('127.0.0.1', relay))) == 'EADDRINUSE', 'second bind of relay port')
        for port in config['host-ports']:
            with udp() as sock:
                result[f'namespace-bind-host-port-{port}'] = failure(lambda: sock.bind(('127.0.0.1', port)))
        for name in flows:
            require(quiet(sockets[name], 1) is None, f'unexpected inward datagram on {name}')
    finally:
        for sock in sockets.values():
            sock.close()
    return result


def surrogate():
    return subprocess.Popen([sys.executable, '-I', '-c', 'import time; time.sleep(600)'],
                            stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL, start_new_session=True).pid


def main():
    line = sys.stdin.readline()
    if not line:
        sys.exit(3)
    config = json.loads(line)
    check_invocation(config)
    check_descriptors(config['descriptors'])
    subprocess.run([sys.executable, '-I', config['dispatch'], '--check-netns'], check=True)
    capabilities(Path('/proc/self/status').read_text())
    capabilities(command(sys.executable, '-I', '-c', "print(open('/proc/self/status').read())"))
    inodes = check_network(config)
    check_view(config)
    net = os.stat('/proc/self/ns/net')
    ready = {'pid': os.getpid(), 'relay-inodes': inodes, 'net': [net.st_dev, net.st_ino]}
    if config.get('surrogate'):
        ready['surrogate'] = surrogate()
    print(json.dumps(ready), flush=True)
    while (request := sys.stdin.readline()) != 'done\n':
        require(request == 'echo\n', 'launcher request')
        print(json.dumps(echo(config)), flush=True)


if __name__ == '__main__':
    main()
