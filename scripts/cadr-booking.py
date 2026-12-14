import argparse
import json
from pathlib import Path
import runpy
import sys


HERE = Path(__file__).resolve().parent
L = runpy.run_path(str(HERE / 'e2e-cadr.py'))
ROOT = HERE.parent


def pins(programs):
    return {'files': L['live_files'](ROOT), 'programs': {name: [path, L['program_digest'](path)]
            for name, path in programs.items()}}


def booking(pinned, scope, prefix, deadlines, lease, directory, manifest):
    role = 'ladder' if scope == 'sessions' else 'probe'
    L['require'](scope in ('setup', 'sessions') and directory == directory.resolve(strict=True)
                 and L['digest'](directory / 'MANIFEST.txt') == manifest)
    steps = L['LIVE_STEPS']
    plan = dict(pinned, schema='ttest-cadr-booking 1', lease=str(lease),
                keeps=list(map(str, [lease, ROOT] + ([directory] if scope == 'sessions' else []))),
                inputs={'directory': str(directory), 'manifest': manifest},
                generations={f'{prefix}-{k}': {'role': r, 'deadline': d} for (k, r), d in zip(steps.items(), deadlines, strict=True)},
                timing={'boot': 300, 'quiet': 10, 'form': 60, 'ladder': 600},
                gate={'mode': 'observe', 'broadcast': False, 'rate': 256})
    L['live_plan'](plan, ROOT, role)
    return plan


def main():
    parser = argparse.ArgumentParser()
    commands = parser.add_subparsers(dest='command', required=True)
    p = commands.add_parser('pins')
    for name in sorted(L['LIVE_PROGRAMS']):
        p.add_argument('--' + name, required=True)
    b = commands.add_parser('booking')
    b.add_argument('pins', type=Path)
    b.add_argument('scope', choices=('setup', 'sessions'))
    b.add_argument('prefix')
    b.add_argument('lease', type=Path)
    b.add_argument('directory', type=Path)
    b.add_argument('manifest')
    b.add_argument('deadlines', nargs=7, type=int)
    i = commands.add_parser('inventory')
    i.add_argument('usim', type=Path)
    i.add_argument('readelf')
    r = commands.add_parser('roster')
    r.add_argument('--exact', action='store_true')
    args = parser.parse_args()
    if args.command == 'roster':
        names = L['live_files'](ROOT)
        if args.exact:
            for path in ROOT.rglob('*'):
                L['require'](not path.is_symlink() and
                             (path.is_dir() or path.parent == ROOT or str(path.relative_to(ROOT)) in names))
        print('\n'.join(names))
        return 0
    if args.command == 'inventory':
        L['program_digest'](args.readelf)
        writers = runpy.run_path(str(HERE / 'cadr-writers.py'))
        vault = runpy.run_path(str(HERE / 'cadr-vault.py'))
        runtime, keys = vault['inventory'](args.usim, writers['KEYS'], args.readelf)
        print(json.dumps(dict(runtime=runtime, keys=keys)))
        return 0 if runtime and keys else 1
    if args.command == 'pins':
        record = pins({k: getattr(args, k) for k in L['LIVE_PROGRAMS']})
    else:
        pinned = json.loads(args.pins.read_bytes(), object_pairs_hook=L['unique'])
        record = booking(pinned, args.scope, args.prefix, args.deadlines, args.lease, args.directory, args.manifest)
    print(json.dumps(record, sort_keys=True))
    return 0


if __name__ == '__main__':
    try:
        sys.exit(main())
    except (OSError, ValueError, TypeError, KeyError):
        sys.exit('CADR booking refused')
