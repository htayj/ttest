#!/usr/bin/env python3
import argparse
import fcntl
import json
import math
import os
from pathlib import Path
import socket
import stat
import struct
import subprocess
import sys
import tempfile
import time


ROOT = Path(f'/tmp/ttest-e2e-displays-{os.getuid()}')
LOCK = ROOT / 'acquisition.lock'
ORIGIN = ROOT / 'acquisition.origin'
LOADAVG = Path('/proc/loadavg')
CPU_PRESSURE = Path('/proc/pressure/cpu')
IO_PRESSURE = Path('/proc/pressure/io')
IO_PRESSURE_BOUND = 8.0
NETNS_HELPER = 'ttest-e2e-netns'
NS_GET_PARENT = 0xb702
NS_GET_OWNER_UID = 0xb704


def check_root():
    info = ROOT.lstat()
    if info.st_uid != os.getuid() or info.st_mode != stat.S_IFDIR | 0o700:
        raise ValueError('unsafe display lease directory')


def initialize(bridge):
    ROOT.mkdir(mode=0o700, exist_ok=True)
    check_root()
    origin = bridge or LOCK
    if not origin.is_absolute():
        raise ValueError('bridge must be an absolute path')
    if bridge:
        try:
            os.link(bridge, LOCK, follow_symlinks=False)
        except FileExistsError:
            pass
    else:
        os.close(os.open(LOCK, os.O_NOFOLLOW | os.O_CREAT | os.O_RDONLY, 0o600))
    if not os.path.samestat(origin.lstat(), LOCK.lstat()):
        raise ValueError('refusing to replace an existing lock inode')
    try:
        ORIGIN.symlink_to(origin)
    except FileExistsError:
        pass
    if ORIGIN.readlink() != origin:
        raise ValueError('refusing to change the active cut-over')
    identity()


def identity():
    check_root()
    info = LOCK.lstat()
    if (not stat.S_ISREG(info.st_mode) or info.st_uid != os.getuid() or info.st_mode & 0o022
            or not os.path.samestat(info, ORIGIN.readlink().lstat())):
        raise ValueError('acquisition inode or cut-over origin changed')
    return info


def holders(info):
    owners = set()
    for line in Path('/proc/locks').read_text().splitlines():
        fields = line.split()
        if fields[1:4] != ['FLOCK', 'ADVISORY', 'WRITE'] or fields[6:] != ['0', 'EOF']:
            continue
        major, minor, inode = fields[5].split(':')
        if (os.makedev(int(major, 16), int(minor, 16)), int(inode)) == (info.st_dev, info.st_ino):
            owners.add(int(fields[4]))
    return owners


def parent_of(pid):
    return int(Path(f'/proc/{pid}/stat').read_text().rsplit(')', 1)[1].split()[1])


def check_nesting(info):
    owners = holders(info)
    pid = os.getpid()
    while pid > 0:
        if pid in owners:
            raise ValueError('this process tree already holds the acquisition lock; nesting would wait forever')
        pid = parent_of(pid)


def check_owner():
    owners = holders(identity())
    pid = os.getppid()
    while pid > 0:
        if pid in owners and str(pid) == os.environ.get('TTEST_DISPATCH_PID'):
            namespace = Path(os.environ.get('NAMESPACE', ''))
            fd = os.environ.get('TTEST_DISPATCH_DIR_FD', '')
            if (namespace.parent != ROOT or not fd.isdecimal() or
                    not os.path.samestat(namespace.lstat(), Path(f'/proc/{pid}/fd/{fd}').stat()) or
                    os.environ.get('TTEST_QMP_SOCKET') != str(namespace / 'qmp.sock')):
                raise ValueError('launch does not own this socket namespace')
            return pid
        pid = parent_of(pid)
    raise ValueError('launch requires the ancestor dispatcher holding the acquisition lock')


def check_unix(paths):
    namespace = Path(os.environ['NAMESPACE'])
    for path in map(Path, paths):
        if (not path.is_absolute() or path.name in ('', '.', '..') or len(os.fsencode(path)) >= 108 or
                path.is_symlink()):
            raise ValueError(f'unsafe socket path {path}')
        if (namespace not in path.parents or Path(os.path.realpath(path.parent)) !=
                Path(os.path.realpath(namespace)) / path.parent.relative_to(namespace)):
            raise ValueError(f'socket path {path} is outside this lease namespace')


def namespace_of(pid, kind):
    info = os.stat(f'/proc/{pid}/ns/{kind}')
    return info.st_dev, info.st_ino


def task_namespaces(pid, kind):
    spaces = set()
    try:
        tasks = list(Path(f'/proc/{pid}/task').iterdir())
    except FileNotFoundError:
        return spaces
    for task in tasks:
        try:
            info = (task / 'ns' / kind).stat()
        except FileNotFoundError:
            continue
        spaces.add((info.st_dev, info.st_ino))
    return spaces


def descendants(root):
    parents = {}
    for entry in Path('/proc').iterdir():
        if entry.name.isdecimal():
            try:
                parents[int(entry.name)] = parent_of(entry.name)
            except FileNotFoundError:
                pass
    found, frontier = {root}, {root}
    while frontier:
        frontier = {pid for pid, parent in parents.items() if parent in frontier} - found
        found |= frontier
    return found


def netns_helper_p(pid):
    return Path(f'/proc/{pid}/comm').read_text() == NETNS_HELPER + '\n'


def peer_of(connection):
    pid, uid, _ = struct.unpack('3i', connection.getsockopt(socket.SOL_SOCKET, socket.SO_PEERCRED, 12))
    return pid, uid


def receive(connection):
    data = b''
    while chunk := connection.recv(65536):
        data += chunk
        if len(data) > 65536:
            raise ValueError('oversized namespace request')
    return data


def check_netns(paths):
    chain = []
    pid = os.getppid()
    while pid > 0:
        chain.append(pid)
        pid = parent_of(pid)
    helpers = [pid for pid in chain if netns_helper_p(pid)]
    if len(helpers) != 1:
        raise ValueError('launch requires exactly one network namespace helper among its ancestors')
    path = Path(os.environ.get('NAMESPACE', '/nonexistent')) / f'netns-{helpers[0]}.sock'
    with socket.socket(socket.AF_UNIX) as connection:
        connection.settimeout(30)
        try:
            connection.connect(str(path))
        except OSError as error:
            raise ValueError(f'cannot reach the network namespace helper at {path}: {error}')
        if peer_of(connection) != (helpers[0], os.getuid()):
            raise ValueError('the namespace verifier is not the ancestor helper')
        connection.sendall(json.dumps({'unix': paths}).encode())
        connection.shutdown(socket.SHUT_WR)
        reply = receive(connection).decode()
    if reply != 'ok\n':
        raise ValueError(reply.strip() or 'the network namespace helper gave no answer')


def verify_netns_peer(inner, peer, paths):
    holder = check_owner()
    helper = os.getppid()
    if not netns_helper_p(helper) or parent_of(inner) != helper:
        raise ValueError('the verifier does not belong to the namespace helper')
    chain = [peer]
    while chain[-1] != holder:
        if chain[-1] <= 1:
            raise ValueError('the caller is not below the dispatcher')
        chain.append(parent_of(chain[-1]))
    if inner not in chain or [pid for pid in chain if netns_helper_p(pid)] != [helper]:
        raise ValueError('the caller is not below this lease network namespace helper')
    private, outer = namespace_of(inner, 'net'), namespace_of(holder, 'net')
    if namespace_of(peer, 'net') != private or private == outer or namespace_of(helper, 'net') != outer:
        raise ValueError('the caller is not in the lease private network namespace')
    if any(namespace_of(peer, kind) != namespace_of(inner, kind) for kind in ('user', 'mnt')):
        raise ValueError('the caller is not in the lease private user and mount namespaces')
    if set().union(*(task_namespaces(pid, 'net') for pid in descendants(holder))) != {private, outer}:
        raise ValueError('the lease holds a network namespace other than its private one')
    user = namespace_of(holder, 'user')
    if any(namespace_of(pid, 'user') != user for pid in chain[chain.index(helper):]):
        raise ValueError('the namespace helper is not in the dispatcher user namespace')
    with open(f'/proc/{inner}/ns/user', 'rb') as space:
        parent = fcntl.ioctl(space, NS_GET_PARENT)
        try:
            parent_identity = os.fstat(parent)
        finally:
            os.close(parent)
        owner = bytearray(4)
        fcntl.ioctl(space, NS_GET_OWNER_UID, owner, True)
    if (parent_identity.st_dev, parent_identity.st_ino) != user:
        raise ValueError('the private user namespace is not a child of the dispatcher user namespace')
    if int.from_bytes(owner, sys.byteorder) != os.getuid():
        raise ValueError('the private user namespace has a different owner')
    check_unix(paths)


def verify_netns(inner):
    with socket.socket(fileno=os.dup(0)) as connection:
        connection.settimeout(10)
        try:
            peer, uid = peer_of(connection)
            if uid != os.getuid():
                raise ValueError('the caller runs as a different user')
            verify_netns_peer(inner, peer, json.loads(receive(connection))['unix'])
            reply = 'ok\n'
        except (OSError, ValueError, KeyError, TypeError, RecursionError) as error:
            reply = f'refused: {error}\n'
        connection.sendall(reply.encode())


def supervised(command, lease):
    runtime = tempfile.mkdtemp(dir=ROOT, prefix='job-')
    env = dict(os.environ, TTEST_DISPATCH_PID=str(os.getpid()), NAMESPACE=runtime, XDG_RUNTIME_DIR=runtime,
               TTEST_QMP_SOCKET=runtime + '/qmp.sock', TTEST_E2E_DISPLAY_MIN='310', TTEST_E2E_DISPLAY_MAX='319')
    for key in ('DISPLAY', 'XAUTHORITY', 'WAYLAND_DISPLAY', 'SWAYSOCK', 'DBUS_SESSION_BUS_ADDRESS',
                'KITTY_LISTEN_ON', 'WEZTERM_UNIX_SOCKET', 'ALACRITTY_SOCKET', 'WINDOWID'):
        env.pop(key, None)
    directory = os.open(runtime, os.O_DIRECTORY | os.O_NOFOLLOW)
    try:
        env['TTEST_DISPATCH_DIR_FD'] = str(directory)
        with subprocess.Popen(['ttest-e2e-supervisor', '--parent', str(os.getpid()),
                               '--cleanup-root', runtime, '--', *command],
                              env=env, pass_fds=(lease.fileno(),)) as process:
            try:
                status = process.wait()
            except KeyboardInterrupt:
                process.terminate()
                process.wait()
                status = 130
    finally:
        os.close(directory)
    os.rmdir(runtime)
    return status if status >= 0 else 128 - status


def io_pressure():
    try:
        text = IO_PRESSURE.read_text()
    except FileNotFoundError:
        return None
    lines = [line.split() for line in text.splitlines() if line.startswith('some ')]
    if len(lines) != 1:
        raise ValueError(f'malformed {IO_PRESSURE}: expected exactly one "some" line')
    try:
        fields = dict(word.split('=') for word in lines[0][1:])
        values = tuple(float(fields[key]) for key in ('avg10', 'avg60'))
    except (KeyError, ValueError):
        raise ValueError(f'malformed {IO_PRESSURE}: unreadable "some" averages')
    if not all(math.isfinite(value) and 0 <= value <= 100 for value in values):
        raise ValueError(f'malformed {IO_PRESSURE}: averages outside 0-100')
    return values


def run(command, nonblocking):
    if not command or command[0] != '--' or len(command) < 2:
        raise ValueError('expected -- COMMAND [ARGS...]')
    check_nesting(identity())
    while True:
        info = identity()
        with LOCK.open('rb') as lease:
            if not os.path.samestat(info, os.fstat(lease.fileno())):
                raise ValueError('acquisition inode replaced')
            try:
                fcntl.flock(lease, fcntl.LOCK_EX | fcntl.LOCK_NB)
            except BlockingIOError:
                reason = 'acquisition lock busy'
            else:
                if not os.path.samestat(identity(), info):
                    raise ValueError('acquisition inode replaced')
                load = float(LOADAVG.read_text().split()[0])
                some = next(line for line in CPU_PRESSURE.read_text().splitlines() if line.startswith('some '))
                psi = float(dict(word.split('=') for word in some.split()[1:])['avg10'])
                io = io_pressure()
                measured = f'load1={load:.2f} cpu.some.avg10={psi:.2f}'
                measured += (' io.some=absent' if io is None else
                             f' io.some.avg10={io[0]:.2f} io.some.avg60={io[1]:.2f}')
                if io is not None and max(io) >= IO_PRESSURE_BOUND:
                    reason = f'io gate (bound {IO_PRESSURE_BOUND:g}): {measured}'
                elif load < 4 and psi < 10:
                    print(f'dispatch: {measured}', file=sys.stderr, flush=True)
                    return supervised(command[1:], lease)
                else:
                    reason = f'load gate: {measured}'
        print('dispatch: ' + reason, file=sys.stderr, flush=True)
        if nonblocking:
            return 75
        time.sleep(30)


def main():
    parser = argparse.ArgumentParser(description='Serialize one cold generation or supervised launch.')
    group = parser.add_mutually_exclusive_group(required=True)
    group.add_argument('--init', action='store_true', help='initialize an isolated lock domain or join a cut-over inode')
    group.add_argument('--check', action='store_true', help='require the active ancestor dispatcher')
    group.add_argument('--check-netns', action='store_true',
                       help='also require the lease private network namespace made by ttest-e2e-netns')
    group.add_argument('--verify-netns', type=int, metavar='INNER', help=argparse.SUPPRESS)
    group.add_argument('--runners', type=int, choices=[1])
    parser.add_argument('--bridge', type=Path)
    parser.add_argument('--try-lock', action='store_true', help='exit 75 rather than wait for the lock or load gate')
    parser.add_argument('--unix', action='append', default=[], metavar='PATH',
                        help='with --check or --check-netns, require a Unix socket path inside the lease namespace')
    parser.add_argument('command', nargs=argparse.REMAINDER)
    args = parser.parse_args()
    if args.unix and not (args.check or args.check_netns):
        parser.error('socket paths are checked only with --check or --check-netns')
    if args.init:
        initialize(args.bridge)
    elif args.check:
        check_owner()
        check_unix(args.unix)
    elif args.check_netns:
        check_netns(args.unix)
    elif args.verify_netns:
        verify_netns(args.verify_netns)
    else:
        if args.bridge:
            parser.error('select the bridge once, at initialization')
        return run(args.command, args.try_lock)
    return 0


if __name__ == '__main__':
    try:
        sys.exit(main())
    except (OSError, ValueError) as error:
        sys.exit(f'dispatch: {error}')
