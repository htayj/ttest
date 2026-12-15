import argparse
from collections import Counter
import hashlib
import json
import os
from pathlib import Path
import pwd
import re
import runpy
import stat
import subprocess
import sys
import tempfile

sys.path.insert(0, str(Path(__file__).resolve().parent))
from cadr_route import ADDRESSES, IPS, PORTS, private_json, read_config, require, unique, validate
from private_tokens import Scanner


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


RECEIPTS = 'input-receipts.json'
FULL_COUNTS = {'disk-sys-303-0.img': {(1, 'number'): 8, (2, 'subnet'): 29},
               'ucadr.sym': {(2, 'subnet'): 3},
               'usim': {(1, 'number'): 1, (2, 'subnet'): 10}}
DRIVER_COUNTS = {'usim': {(1, 'number'): 1}}


def sessions_inputs(booking, digest):
    root = Path(__file__).resolve().parents[1]
    raw = checked_path(booking).read_bytes()
    require(len(raw) <= 1 << 20 and hashlib.sha256(raw).hexdigest() == digest)
    plan = json.loads(raw, object_pairs_hook=unique)
    runpy.run_path(str(root / 'scripts/e2e-cadr.py'))['live_plan'](plan, root, 'ladder')
    return plan['inputs']


def driver_scanner(config):
    scanner = Scanner(config)
    scanner.addresses.clear()
    scanner.words = scanner.ports
    return scanner


def driver_hits(scanner, data):
    return (hit for hit in scanner.hits(data) if hit[3] == 1 and hit[4] in ('ip', 'number'))


def input_rows(inputs):
    directory = checked_path(Path(inputs['directory']))
    verify = runpy.run_path(str(Path(__file__).with_name('cadr-inputs.py')))['verify']
    rows = verify(directory, inputs['manifest'])
    rows['MANIFEST.txt'] = ((directory / 'MANIFEST.txt').stat().st_size, inputs['manifest'])
    return rows


def checked_hits(name, hits, ruled):
    counts = Counter(ruled.get(name, {}))
    spans = set()
    for start, end, _, tier, kind in hits:
        require(kind != 'ip' and counts[tier, kind] > 0)
        counts[tier, kind] -= 1
        span = start, end, tier, kind
        require(span not in spans)
        spans.add(span)
    require(not any(counts.values()))
    return spans


def write_receipts(private, inputs, config):
    private_dir(private)
    directory = Path(inputs['directory'])
    full, narrow = Scanner(config), driver_scanner(config)
    entries, counts = {}, []
    for name, (size, digest) in sorted(input_rows(inputs).items()):
        require(size <= 512 << 20)
        fd = os.open(directory / name, os.O_RDONLY | os.O_NOFOLLOW | os.O_NONBLOCK)
        with os.fdopen(fd, 'rb') as stream:
            require(stat.S_ISREG(os.fstat(fd).st_mode))
            data = stream.read(size + 1)
        require(len(data) == size and hashlib.sha256(data).hexdigest() == digest)
        spans = checked_hits(name, full.hits(data, os.fsencode(name)), FULL_COUNTS)
        narrowed = checked_hits(name, driver_hits(narrow, data), DRIVER_COUNTS)
        require(narrowed <= spans)
        counts.append([sum(hit[2] == tier for hit in spans) for tier in (1, 2)] + [len(narrowed)])
        entries[name] = [{'sha256': digest, 'start': start, 'end': end, 'tier': tier, 'class': kind}
                         for start, end, tier, kind in sorted(spans)]
    fd = os.open(private / RECEIPTS, os.O_WRONLY | os.O_CREAT | os.O_EXCL | os.O_NOFOLLOW, 0o600)
    with os.fdopen(fd, 'w') as stream:
        os.fchmod(fd, 0o600)
        json.dump(dict(inputs=inputs, files=entries), stream)
    print(json.dumps(counts))


class InputReceipts:
    def __init__(self, private, inputs):
        private_dir(private)
        record = private_json(private / RECEIPTS, 32768)
        require(type(record) is dict and record.keys() == {'inputs', 'files'} and record['inputs'] == inputs)
        self.directory = Path(inputs['directory'])
        self.rows = input_rows(inputs)
        files = record['files']
        require(type(files) is dict and files.keys() == self.rows.keys())
        self.spans = {}
        for name, entries in files.items():
            size, digest = self.rows[name]
            require(type(entries) is list)
            hits = []
            for entry in entries:
                require(type(entry) is dict and entry.keys() == {'sha256', 'start', 'end', 'tier', 'class'})
                require(entry['sha256'] == digest and all(type(entry[k]) is int for k in ('start', 'end', 'tier'))
                        and 0 <= entry['start'] < entry['end'] <= size and type(entry['class']) is str)
                hits.append((entry['start'], entry['end'], None, entry['tier'], entry['class']))
            self.spans[name] = checked_hits(name, hits, FULL_COUNTS)

    def check(self, path, data, hits, driver=False):
        require(path.parent == self.directory and path.name in self.rows)
        require(hashlib.sha256(data).hexdigest() == self.rows[path.name][1])
        spans = checked_hits(path.name, hits, DRIVER_COUNTS if driver else FULL_COUNTS)
        require(spans <= self.spans[path.name])


def host_check(config, links):
    link, = (row for row in links if row['ifname'] == config['local_if'])
    return dict(carrier={'UP', 'LOWER_UP'} <= set(link['flags']),
                address=any(a['family'] == 'inet' and a['local'] == config['local_ip'] for a in link['addr_info']))


def main():
    parser = argparse.ArgumentParser()
    commands = parser.add_subparsers(dest='command', required=True)
    for cmd in ('validate', 'host-check', 'pin', 'input-receipts'):
        sub = commands.add_parser(cmd)
        sub.add_argument('--private-dir', type=Path, default=STATE / 'ttest-mc')
        sub.add_argument('--class', dest='route_class', required=True, choices=('live', 'synthetic'))
        if cmd == 'input-receipts':
            sub.add_argument('booking', type=Path)
            sub.add_argument('digest')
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
        if args.command == 'input-receipts':
            private_dir(args.private_dir)
            inputs = sessions_inputs(args.booking, args.digest)
            write_receipts(args.private_dir, inputs, read_config(args.private_dir / 'chaos-route.json', args.route_class))
        elif args.command == 'validate':
            private_dir(args.private_dir)
            read_config(args.private_dir / 'chaos-route.json', args.route_class)
        else:
            pin(args.private_dir, args.lease_dir, args.route_class, args.launcher, args.booking, args.keep)
    except (OSError, ValueError, RuntimeError, KeyError, TypeError, AttributeError):
        parser.exit(1, 'CADR policy refused\n')


if __name__ == '__main__':
    main()
