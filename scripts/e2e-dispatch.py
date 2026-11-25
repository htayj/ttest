#!/usr/bin/env python3
import argparse
import fcntl
import os
from pathlib import Path
import stat
import subprocess
import sys
import tempfile
import time


ROOT = Path(f'/tmp/ttest-e2e-displays-{os.getuid()}')
LOCK = ROOT / 'acquisition.lock'
ORIGIN = ROOT / 'acquisition.origin'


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
            return
        pid = parent_of(pid)
    raise ValueError('launch requires the ancestor dispatcher holding the acquisition lock')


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
                load = float(Path('/proc/loadavg').read_text().split()[0])
                some = next(line for line in Path('/proc/pressure/cpu').read_text().splitlines() if line.startswith('some '))
                psi = float(dict(word.split('=') for word in some.split()[1:])['avg10'])
                if load < 4 and psi < 10:
                    print(f'dispatch: load1={load:.2f} cpu.some.avg10={psi:.2f}', file=sys.stderr, flush=True)
                    return supervised(command[1:], lease)
                reason = f'load gate: load1={load:.2f} cpu.some.avg10={psi:.2f}'
        print('dispatch: ' + reason, file=sys.stderr, flush=True)
        if nonblocking:
            return 75
        time.sleep(30)


def main():
    parser = argparse.ArgumentParser(description='Serialize one cold generation or supervised launch.')
    group = parser.add_mutually_exclusive_group(required=True)
    group.add_argument('--init', action='store_true', help='initialize an isolated lock domain or join a cut-over inode')
    group.add_argument('--check', action='store_true', help='require the active ancestor dispatcher')
    group.add_argument('--runners', type=int, choices=[1])
    parser.add_argument('--bridge', type=Path)
    parser.add_argument('--try-lock', action='store_true', help='exit 75 rather than wait for the lock or load gate')
    parser.add_argument('command', nargs=argparse.REMAINDER)
    args = parser.parse_args()
    if args.init:
        initialize(args.bridge)
    elif args.check:
        check_owner()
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
