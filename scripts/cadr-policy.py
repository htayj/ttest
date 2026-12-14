import argparse
import hashlib
import json
import os
from pathlib import Path
import pwd
import re
import stat
import subprocess
import sys
import tempfile

sys.path.insert(0, str(Path(__file__).resolve().parent))
from cadr_route import ADDRESSES, IPS, PORTS, read_config, require, validate


STATE = Path(pwd.getpwuid(os.getuid()).pw_dir) / '.local/state'


def checked_path(path):
    require(path.is_absolute() and path.resolve(strict=True) == path and
            all(33 <= ord(c) <= 126 for c in str(path)))
    return path


def private_dir(path):
    info = checked_path(path).stat()
    require(stat.S_ISDIR(info.st_mode) and stat.S_IMODE(info.st_mode) == 0o700 and info.st_uid == os.getuid())


def overlaps(a, b):
    return a.is_relative_to(b) or b.is_relative_to(a)


def check_keep_tree(path):
    for parent in path.parents:
        try:
            (parent / 'private-docs').lstat()
        except FileNotFoundError:
            continue
        raise ValueError('keep inside private checkout')
    pending = [path]
    while pending:
        with os.scandir(pending.pop()) as entries:
            for entry in entries:
                require(entry.name != 'private-docs')
                if entry.is_dir(follow_symlinks=False):
                    pending.append(entry.path)


def file_pin(path):
    checked_path(path)
    fd = os.open(path, os.O_RDONLY | os.O_NOFOLLOW | os.O_NONBLOCK)
    with os.fdopen(fd, 'rb') as stream:
        require(stat.S_ISREG(os.fstat(fd).st_mode))
        return f"{path} {hashlib.file_digest(stream, 'sha256').hexdigest()}"


def install(path, data):
    with tempfile.NamedTemporaryFile(dir=path.parent) as temp:
        temp.write(data)
        temp.flush()
        os.link(temp.name, path)


def pin(private, lease, route_class, launcher, booking, keeps):
    private_dir(private)
    private_dir(lease)
    config = read_config(private / 'chaos-route.json', route_class)
    dirs = [lease, *keeps]
    require(len(dirs) <= 8 and launcher != booking)
    forbidden = [private, Path(f'/tmp/ttest-e2e-displays-{os.getuid()}')]
    for path in dirs:
        require(checked_path(path).is_dir() and len(path.parts) > 2 and path.parts[1] in ('tmp', 'home'))
        require(not any(overlaps(path, other) for other in forbidden))
        check_keep_tree(path)
        forbidden.append(path)
    for path in (launcher, booking):
        require(any(path.is_relative_to(d) for d in [Path('/nix/store'), *dirs]))
    lines = ['ttest-cadr-relay 2', 'local {local_ip} {usim_port} {ttest_port}'.format_map(config),
             'device {local_if}'.format_map(config), 'bridge {bridge_ip} {bridge_port}'.format_map(config),
             f'launcher {file_pin(launcher)}', f'booking {file_pin(booking)}', *(f'keep {p}' for p in dirs)]
    relay = ('\n'.join(lines) + '\n').encode('ascii')
    require(len(relay) <= 4096)
    chaos = {k: config[k] for k in ('subnet', *ADDRESSES, 'reserved_addresses', 'names')}
    excluded = {str(config[k]).casefold() for k in (*IPS, *PORTS, 'local_if')}
    for name in chaos['names']:
        require(not any(re.search(r'(?<![a-z0-9])' + re.escape(v) + r'(?![a-z0-9])', name.casefold())
                        for v in excluded))
    require(not os.path.lexists(private / 'relay.conf'))
    install(lease / 'chaos.json', (json.dumps(chaos) + '\n').encode('ascii'))
    install(private / 'relay.conf', relay)


def host_check(config, links):
    link, = (row for row in links if row['ifname'] == config['local_if'])
    return dict(carrier={'UP', 'LOWER_UP'} <= set(link['flags']),
                address=any(a['family'] == 'inet' and a['local'] == config['local_ip'] for a in link['addr_info']))


def main():
    parser = argparse.ArgumentParser()
    commands = parser.add_subparsers(dest='command', required=True)
    for cmd in ('validate', 'host-check', 'pin'):
        sub = commands.add_parser(cmd)
        sub.add_argument('--private-dir', type=Path, default=STATE / 'ttest-mc')
        sub.add_argument('--class', dest='route_class', required=True, choices=('live', 'synthetic'))
        if cmd == 'pin':
            sub.add_argument('--lease-dir', type=Path, default=STATE / 'ttest-mc-lease')
            sub.add_argument('--launcher', type=Path, required=True)
            sub.add_argument('--booking', type=Path, required=True)
            sub.add_argument('--keep', type=Path, action='append', default=[])
    args = parser.parse_args()
    if args.command == 'host-check':
        try:
            private_dir(args.private_dir)
            config = read_config(args.private_dir / 'chaos-route.json', args.route_class)
            data = subprocess.check_output(['/run/current-system/sw/bin/ip', '-j', 'address', 'show'],
                                           stderr=subprocess.DEVNULL, timeout=5)
            result = host_check(config, json.loads(data))
        except (OSError, ValueError, RuntimeError, KeyError, TypeError, subprocess.SubprocessError):
            result = dict(carrier=False, address=False)
        print(json.dumps(result))
        sys.exit(0 if all(result.values()) else 1)
    try:
        if args.command == 'validate':
            private_dir(args.private_dir)
            read_config(args.private_dir / 'chaos-route.json', args.route_class)
        else:
            pin(args.private_dir, args.lease_dir, args.route_class, args.launcher, args.booking, args.keep)
    except (OSError, ValueError, RuntimeError):
        parser.exit(1, 'CADR policy refused\n')


if __name__ == '__main__':
    main()
