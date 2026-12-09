#!/usr/bin/env python3
import argparse
from contextlib import contextmanager
import hashlib
import os
from pathlib import Path
import re
import stat
import subprocess
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
from cadr_route import CONFIG, private_json, read_config, require
from private_tokens import CONTEXT, Scanner


ENV = {**os.environ, 'GIT_NO_REPLACE_OBJECTS': '1', 'GIT_NO_LAZY_FETCH': '1', 'GIT_TERMINAL_PROMPT': '0'}
OID = re.compile(rb'(?:[0-9a-f]{40}|[0-9a-f]{64})')
MODES = {b'100644', b'100755', b'120000'}


def git(*args):
    return subprocess.check_output(['git', *args], stderr=subprocess.DEVNULL, env=ENV)


def zitems(data):
    if data:
        require(data.endswith(b'\0'))
        yield from data[:-1].split(b'\0')


def private_receipts(path):
    try:
        entries = private_json(path, 32768)
    except FileNotFoundError:
        return set()
    require(type(entries) is list and len(entries) <= 16)
    result = set()
    for entry in entries:
        fields = {'oid', 'path', 'field', 'reviewer'}
        require(type(entry) is dict and set(entry) in (fields, fields | {'start', 'end'}))
        require(all(type(entry[k]) is str and entry[k].strip() for k in fields))
        require(OID.fullmatch(entry['oid'].encode()) and entry['field'].startswith('coincidence: ') and
                entry['field'][len('coincidence: '):].strip())
        if 'start' in entry:
            require(all(type(entry[k]) is int for k in ('start', 'end')) and 0 <= entry['start'] < entry['end'])
        result.add((entry['oid'].encode(), os.fsencode(entry['path']), entry.get('start'), entry.get('end')))
    return result


class Guard:
    def __init__(self, config, receipts, scope):
        self.scanner = Scanner(config)
        self.receipts = receipts
        self.scope = scope
        self.count = 0
        self.clean = set()
        self.baseline = {}
        self.base_dirs = set()
        self.algorithm = git('rev-parse', '--show-object-format').strip().decode()

    def base_tree(self, tree, repo='.'):
        entries = zitems(git('-C', repo, 'ls-tree', '-rtz', tree))
        self.baseline = {}
        self.base_dirs = set()
        for entry in entries:
            meta, path = entry.split(b'\t', 1)
            _, kind, oid = meta.split()
            if kind == b'tree':
                self.base_dirs.add(path)
            else:
                self.baseline[path] = oid

    def merge_base(self, tip, target):
        self.baseline = {}
        self.base_dirs = set()
        if target is None:
            return
        bases = subprocess.run(['git', 'merge-base', '--all', target, tip], capture_output=True, env=ENV)
        if bases.returncode == 1 and not bases.stdout:
            return
        require(bases.returncode == 0)
        if len(bases.stdout.splitlines()) == 1:
            self.base_tree(bases.stdout.strip())

    def key(self, path, oid, message):
        return oid, bool(CONTEXT.search(path)), message, self.baseline.get(path) == oid

    def check(self, data, path, oid=None, message=False, inherited=False):
        key = self.key(path, oid, message)
        if oid and key in self.clean:
            return
        blob_receipt = not message and oid is not None and (
            (oid, path, None, None) in self.receipts or (oid, path, 0, len(data)) in self.receipts)
        found = False
        for start, end, line, tier, kind in self.scanner.hits(data, path, message):
            if kind == 'subnet' and inherited:
                continue
            found = True
            if oid is None:
                oid = hashlib.new(self.algorithm, b'blob %d\0' % len(data) + data).hexdigest().encode()
            if blob_receipt:
                require(kind != 'ip')
            elif (oid, path, start, end) in self.receipts:
                require(kind == 'subnet' and self.scope == 'tree')
            else:
                self.count += 1
                if self.count <= 32:
                    label = 'redacted-path' if next(self.scanner.hits(path, path), None) else ascii(os.fsdecode(path))
                    print(f'{self.scope} {oid.decode()} {label} line={line} tier={tier}', file=sys.stderr)
        if not found and oid:
            self.clean.add(key)

    @contextmanager
    def objects(self):
        with subprocess.Popen(['git', 'cat-file', '--batch'], stdin=subprocess.PIPE, stdout=subprocess.PIPE,
                              stderr=subprocess.DEVNULL, env=ENV) as proc:
            def read(oid, kind):
                require(OID.fullmatch(oid))
                proc.stdin.write(oid + b'\n')
                proc.stdin.flush()
                actual, typ, size = proc.stdout.readline().split()
                require(actual == oid and typ == kind)
                data = proc.stdout.read(int(size))
                require(len(data) == int(size) and proc.stdout.read(1) == b'\n')
                return data
            try:
                yield read
            finally:
                proc.stdin.close()
                proc.stdout.close()
            require(proc.wait() == 0)

    def blob(self, path, oid, read, message=False):
        inherited = self.baseline.get(path) == oid and not message
        self.check(path, path, inherited=inherited)
        if self.key(path, oid, message) not in self.clean:
            self.check(read(oid, b'blob'), path, oid, message, inherited)

    def workfile(self, path, parent, name):
        info = os.stat(name, dir_fd=parent, follow_symlinks=False)
        if stat.S_ISLNK(info.st_mode):
            data = os.readlink(name, dir_fd=parent)
        else:
            require(stat.S_ISREG(info.st_mode))
            fd = os.open(name, os.O_RDONLY | os.O_NOFOLLOW | os.O_NONBLOCK, dir_fd=parent)
            with os.fdopen(fd, 'rb') as stream:
                require(os.path.samestat(info, os.fstat(fd)))
                data = stream.read()
                require(len(data) == info.st_size and os.fstat(fd).st_mtime_ns == info.st_mtime_ns)
        oid = hashlib.new(self.algorithm, b'blob %d\0' % len(data) + data).hexdigest().encode()
        inherited = self.baseline.get(path) == oid
        self.check(path, path, inherited=inherited)
        self.check(data, path, oid, inherited=inherited)

    def staged(self):
        head = subprocess.run(['git', 'rev-parse', '--verify', '--quiet', 'HEAD'], capture_output=True, env=ENV)
        require(head.returncode in (0, 1))
        if head.returncode == 0:
            self.base_tree(head.stdout.strip())
        with self.objects() as read:
            for entry in zitems(git('ls-files', '-z', '--stage')):
                meta, path = entry.split(b'\t', 1)
                mode, oid, stage = meta.split()
                require(stage == b'0' and mode in MODES)
                self.blob(path, oid, read)
                parent = os.open(b'.', os.O_RDONLY | os.O_DIRECTORY)
                try:
                    *dirs, name = path.split(b'/')
                    for d in dirs:
                        child = os.open(d, os.O_RDONLY | os.O_DIRECTORY | os.O_NOFOLLOW, dir_fd=parent)
                        os.close(parent)
                        parent = child
                    self.workfile(path, parent, name)
                except FileNotFoundError:
                    pass
                finally:
                    os.close(parent)

    def tree(self, root):
        def fail(error):
            raise error
        require(not os.path.islink(root) and os.path.isdir(root))
        for directory, dirs, files, parent in os.fwalk(os.fsencode(root), onerror=fail):
            for name in [*dirs, *files]:
                path = os.path.relpath(os.path.join(directory, name), os.fsencode(root))
                if name in files or stat.S_ISLNK(os.stat(name, dir_fd=parent, follow_symlinks=False).st_mode):
                    self.workfile(path, parent, name)
                else:
                    self.check(path, path, inherited=path in self.base_dirs)

    def commit_tree(self, tip, read, notes_ref=False):
        for entry in zitems(git('ls-tree', '-rz', tip)):
            meta, path = entry.split(b'\t', 1)
            mode, kind, oid = meta.split()
            require(mode in MODES and kind == b'blob')
            self.blob(path, oid, read, notes_ref)

    def history(self, target, candidate, notes_ref=False):
        require(git('rev-parse', '--is-shallow-repository').strip() == b'false')
        require(not Path(os.fsdecode(git('rev-parse', '--git-path', 'info/grafts').strip())).exists())
        def resolve(ref, suffix):
            oid = git('rev-parse', '--verify', '--end-of-options', ref + suffix).strip()
            require(OID.fullmatch(oid))
            return oid
        tip = resolve(candidate, '^{commit}')
        self.merge_base(tip, None if target == '-' else target)
        revisions = [tip] if target == '-' else [tip, b'^' + resolve(target, '^{commit}')]
        commits = set(git('rev-list', *revisions).splitlines())
        tagged = set(git('rev-list', '--objects', '--no-object-names', '--missing=error', *revisions).splitlines()) | {tip}
        verified = subprocess.check_output(['git', 'cat-file', '--batch-check=%(objecttype)'],
                                           input=b'\n'.join(tagged) + b'\n', stderr=subprocess.DEVNULL, env=ENV).splitlines()
        require(len(verified) == len(tagged) and set(verified) <= {b'blob', b'tree', b'commit', b'tag'})
        with self.objects() as read:
            for commit in commits:
                self.check(read(commit, b'commit').split(b'\n\n', 1)[1], b'<commit>', commit, True)
                items = iter(zitems(git('diff-tree', '--no-commit-id', '-r', '-m', '--root', '--raw', '--no-abbrev',
                                        '--no-renames', '--diff-filter=ACMT', '-z', commit)))
                for meta in items:
                    _, mode, _, oid, _ = meta.split()
                    require(mode in MODES)
                    self.blob(next(items), oid, read, notes_ref)
            self.commit_tree(tip, read, notes_ref)
            tags = git('for-each-ref', '--format=%(objectname) %(objecttype)', 'refs/tags').splitlines()
            direct = resolve(candidate, '^{}')
            if direct != resolve(candidate, ''):
                tags.append(resolve(candidate, '') + b' tag')
            for row in tags:
                oid, kind = row.split()
                if kind != b'tag':
                    continue
                chain = []
                while kind == b'tag':
                    data = read(oid, b'tag')
                    meta, message = data.split(b'\n\n', 1)
                    obj, typ, header = meta.splitlines()[:3]
                    require(header.startswith(b'tag '))
                    chain.append((oid, header[4:], message))
                    oid, kind = obj.removeprefix(b'object '), typ.removeprefix(b'type ')
                if oid in tagged:
                    for tag, name, message in chain:
                        self.check(name, b'<tag-name>', message=True)
                        self.check(message, b'<tag>', tag, True)
                        tagged.add(tag)
            for ref in git('for-each-ref', '--format=%(refname)', 'refs/notes').splitlines():
                for row in git('notes', b'--ref=' + ref, 'list').splitlines():
                    note, obj = row.split()
                    if obj in tagged:
                        self.blob(b'<note>/' + obj, note, read, True)


def main():
    parser = argparse.ArgumentParser()
    subs = parser.add_subparsers(dest='scope', required=True)
    subs.add_parser('settings')
    subs.add_parser('refs').add_argument('names', nargs=2)
    subs.add_parser('staged')
    subs.add_parser('merge')
    subs.add_parser('message').add_argument('file')
    subs.add_parser('tree').add_argument('directory')
    pages = subs.add_parser('pages')
    pages.add_argument('directory')
    pages.add_argument('repo')
    pages.add_argument('base')
    history = subs.add_parser('range')
    history.add_argument('--notes', action='store_true')
    history.add_argument('target', help='base revision, or - for all ancestry')
    history.add_argument('candidate')
    args = parser.parse_args()
    git('rev-parse', '--git-dir')
    setting = subprocess.run(['git', 'config', '--get-all', 'ttest.privateGuard'], capture_output=True, env=ENV)
    require(setting.returncode == 1 or setting.returncode == 0 and setting.stdout.splitlines() == [b'required'])
    try:
        config = read_config()
    except FileNotFoundError:
        require(setting.stdout.strip() != b'required')
        print('private guard: no values held', file=sys.stderr)
        return 0
    guard = Guard(config, private_receipts(CONFIG.with_name('guard-receipts.json')), args.scope)
    if args.scope in ('staged', 'merge'):
        guard.staged()
        if args.scope == 'merge':
            path = Path(os.fsdecode(git('rev-parse', '--git-path', 'MERGE_MSG').strip()))
            if path.exists():
                guard.check(path.read_bytes(), b'<message>', message=True)
    elif args.scope in ('tree', 'pages'):
        if args.scope == 'pages' and args.base != '-':
            guard.base_tree(args.base, args.repo)
        guard.tree(args.directory)
    elif args.scope == 'message':
        guard.check(Path(args.file).read_bytes(), b'<message>', message=True)
    elif args.scope == 'refs':
        for name in args.names:
            guard.check(os.fsencode(name), b'<ref>', message=True)
    elif args.scope == 'range':
        guard.history(args.target, args.candidate, args.notes)
    return int(bool(guard.count))


if __name__ == '__main__':
    try:
        sys.exit(main())
    except (ValueError, OSError, RuntimeError, subprocess.SubprocessError, IndexError, KeyError, TypeError, StopIteration):
        sys.exit('private guard: could not verify scope or private settings')
