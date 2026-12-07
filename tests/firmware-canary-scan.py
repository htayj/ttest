import argparse
import base64
import binascii
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile


def forms(canary):
    raw = canary.encode()
    found = {raw, binascii.hexlify(raw), binascii.hexlify(raw).upper()}
    for pad in range(3):
        encoded = base64.b64encode(b'\0' * pad + raw)
        start = (pad * 4 + 2) // 3
        found.add(encoded[start:start + (len(raw) * 4) // 3 - 2])
        found.add(base64.urlsafe_b64encode(b'\0' * pad + raw)[start:start + (len(raw) * 4) // 3 - 2])
    return sorted(found)


def hits_in(data, patterns):
    return [pattern.decode() for pattern in patterns if pattern in data]


def scan_tree(root, patterns):
    files, hits = 0, []
    for directory, subdirectories, names in os.walk(root, followlinks=False):
        for name in names + subdirectories:
            path = Path(directory) / name
            relative = os.fsencode(path.relative_to(root))
            found = hits_in(relative, patterns)
            if name in names and path.is_file() and not path.is_symlink():
                files += 1
                found += hits_in(path.read_bytes(), patterns)
            if found:
                hits.append({'path': str(path), 'forms': sorted(set(found))})
    return {'files': files, 'hits': hits}


def scan_git(repository, patterns):
    objects, hits = 0, []
    index = Path(subprocess.run(['git', '-C', repository, 'rev-parse', '--path-format=absolute', '--git-path', 'index'],
                                check=True, capture_output=True, text=True).stdout.strip())
    if index.exists() and hits_in(index.read_bytes(), patterns):
        hits.append({'object': 'index', 'forms': hits_in(index.read_bytes(), patterns)})
    staged = subprocess.run(['git', '-C', repository, 'ls-files', '-s', '-z'], check=True, capture_output=True).stdout
    blobs = {line.split(b' ')[1] for line in staged.split(b'\0') if line}
    process = subprocess.Popen(['git', '-C', repository, 'cat-file', '--batch-all-objects', '--batch', '--unordered'],
                               stdout=subprocess.PIPE)
    stream = process.stdout
    while header := stream.readline():
        name, kind, size = header.split()
        data = stream.read(int(size))
        stream.read(1)
        objects += 1
        blobs.discard(name)
        found = hits_in(data, patterns)
        if found:
            hits.append({'object': name.decode(), 'type': kind.decode(), 'forms': found})
    if process.wait() != 0:
        raise SystemExit('git cat-file failed')
    if blobs:
        raise SystemExit(f'{len(blobs)} staged blobs were not scanned')
    return {'objects': objects, 'staged-blobs': len({line.split(b" ")[1] for line in staged.split(b"\0") if line}),
            'hits': hits}


def self_test():
    canary = 'f4-canary-selftest-' + os.urandom(6).hex()
    patterns = forms(canary)
    with tempfile.TemporaryDirectory() as scratch:
        root = Path(scratch)
        (root / 'clean.txt').write_text('nothing private here\n')
        assert scan_tree(root, patterns)['hits'] == []
        for index, data in enumerate((canary.encode(), canary.encode().hex().encode(), canary.encode().hex().upper().encode(),
                                      base64.b64encode(canary.encode()), base64.b64encode(b'x' + canary.encode()),
                                      base64.b64encode(b'xy' + canary.encode()))):
            (root / f'leak-{index}').write_bytes(b'prefix ' + data + b' suffix')
        (root / ('name-' + canary)).write_text('')
        assert len(scan_tree(root, patterns)['hits']) == 7, scan_tree(root, patterns)
        repository = root / 'repo'
        repository.mkdir()
        environment = dict(os.environ, GIT_CONFIG_NOSYSTEM='1', GIT_CONFIG_GLOBAL='/dev/null')
        subprocess.run(['git', 'init', '-q', str(repository)], check=True, env=environment)
        (repository / 'a.txt').write_text('clean\n')
        subprocess.run(['git', '-C', str(repository), 'add', 'a.txt'], check=True, env=environment)
        assert scan_git(str(repository), patterns)['hits'] == []
        subprocess.run(['git', '-C', str(repository), 'hash-object', '-w', '--stdin'], input=b'loose ' + canary.encode(),
                       check=True, capture_output=True, env=environment)
        assert len(scan_git(str(repository), patterns)['hits']) == 1
    print('firmware-canary-scan: self-test passed')
    return 0


def main():
    parser = argparse.ArgumentParser(description='Scan trees and Git object stores for a firmware canary.')
    parser.add_argument('--self-test', action='store_true')
    parser.add_argument('--canary')
    parser.add_argument('--tree', action='append', default=[])
    parser.add_argument('--git', action='append', default=[])
    args = parser.parse_args()
    if args.self_test:
        return self_test()
    if not args.canary or len(args.canary) < 16:
        parser.error('a canary of at least 16 characters is required')
    patterns = forms(args.canary)
    report = {'forms': len(patterns), 'trees': {}, 'git': {}}
    for tree in args.tree:
        report['trees'][tree] = scan_tree(Path(tree), patterns) if Path(tree).exists() else {'absent': True, 'hits': []}
    for repository in args.git:
        report['git'][repository] = scan_git(repository, patterns)
    leaks = sum(len(item['hits']) for group in ('trees', 'git') for item in report[group].values())
    report['leaks'] = leaks
    print(json.dumps(report, indent=1))
    return 1 if leaks else 0


if __name__ == '__main__':
    sys.exit(main())
