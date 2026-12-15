#!/usr/bin/env python3
import argparse
from contextlib import contextmanager
import hashlib
import hmac
import json
import os
from pathlib import Path
import re
import runpy
import stat
import subprocess
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
import cadr_route
from cadr_route import CONFIG, parse_config, private_bytes, require, unique
import private_tokens
from private_tokens import CONTEXT, Scanner


SOURCES = tuple(Path(f).resolve() for f in (__file__, private_tokens.__file__, cadr_route.__file__))
RECEIPTS = CONFIG.with_name('guard-receipts.json')
ENV = {**os.environ, 'GIT_NO_REPLACE_OBJECTS': '1', 'GIT_NO_LAZY_FETCH': '1', 'GIT_TERMINAL_PROMPT': '0'}
OID = re.compile(rb'(?:[0-9a-f]{40}|[0-9a-f]{64})')
MODES = {b'100644', b'100755', b'120000'}
CONVERSIONS = (b'filter', b'ident', b'text', b'crlf', b'eol', b'working-tree-encoding')


def git(*args):
    return subprocess.check_output(['git', *args], stderr=subprocess.DEVNULL, env=ENV)


def zitems(data):
    if data:
        require(data.endswith(b'\0'))
        yield from data[:-1].split(b'\0')


def optional_bytes(path, limit):
    try:
        return private_bytes(path, limit)
    except FileNotFoundError:
        return None


def private_receipts(data):
    if data is None:
        return set()
    entries = json.loads(data, object_pairs_hook=unique)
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


def context_key(config, receipts, sources):
    digest = hashlib.sha256(b'ttest-private-guard-admission-key 3\0')
    for part in (sys.version.encode(), config, b'absent' if receipts is None else b'present\0' + receipts,
                 *(Path(s).read_bytes() for s in sources)):
        digest.update(b'%d\0' % len(part) + part)
    return digest.digest()


class AdmissionCache:
    MAGIC = b'ttest-private-guard-admissions 3\n'
    LIMIT = 64 << 20
    KEEP = 8
    SEAL = 32

    def __init__(self, directory, key):
        self.directory = Path(directory)
        self.key = key
        self.file = self.directory / ('admitted-' + self.tag(b'file', b'', b'')[:12].hex())
        self.header = self.MAGIC + self.tag(b'context', b'', b'')
        self.entries = self.load()
        self.added = set()

    def tag(self, kind, oid, path):
        return hmac.new(self.key, kind + b'\0' + oid + b'\0' + path, 'sha256').digest()

    def seal(self, body):
        return hmac.new(self.key, b'seal\0' + body, 'sha256').digest()

    def admits(self, kind, oid, path):
        tag = self.tag(kind, oid, path)
        return tag in self.entries or tag in self.added

    def add(self, kind, oid, path):
        self.added.add(self.tag(kind, oid, path))

    def usable(self):
        try:
            info = os.lstat(self.directory)
        except FileNotFoundError:
            return False
        return stat.S_ISDIR(info.st_mode) and info.st_uid == os.getuid() and stat.S_IMODE(info.st_mode) == 0o700

    def load(self):
        if not self.usable():
            return set()
        try:
            fd = os.open(self.file, os.O_RDONLY | os.O_NOFOLLOW | os.O_NONBLOCK)
        except OSError:
            return set()
        with os.fdopen(fd, 'rb') as stream:
            info = os.fstat(fd)
            if not (stat.S_ISREG(info.st_mode) and stat.S_IMODE(info.st_mode) == 0o600 and
                    info.st_uid == os.getuid() and info.st_nlink == 1 and info.st_size <= self.LIMIT):
                return set()
            data = stream.read(self.LIMIT + 1)
        body, seal = data[:-self.SEAL], data[-self.SEAL:]
        if (len(data) != info.st_size or len(body) < len(self.header) or not body.startswith(self.header) or
                (len(body) - len(self.header)) % 32 or not hmac.compare_digest(self.seal(body), seal)):
            return set()
        return {body[i:i + 32] for i in range(len(self.header), len(body), 32)}

    def save(self):
        try:
            self.store()
        except OSError:
            pass

    def store(self):
        if not self.added - self.entries:
            return
        try:
            os.mkdir(self.directory, 0o700)
        except FileExistsError:
            pass
        if not self.usable():
            return
        room = (self.LIMIT - len(self.header) - self.SEAL) // 32
        kept = sorted((self.load() | self.entries) - self.added)
        body = self.header + b''.join([*sorted(self.added), *kept][:room])
        temporary = self.file.with_name(f'.{self.file.name}.{os.getpid()}')
        fd = os.open(temporary, os.O_WRONLY | os.O_CREAT | os.O_EXCL | os.O_NOFOLLOW, 0o600)
        try:
            with os.fdopen(fd, 'wb') as stream:
                stream.write(body + self.seal(body))
            os.replace(temporary, self.file)
        except BaseException:
            temporary.unlink(missing_ok=True)
            raise
        others = sorted(self.directory.glob('admitted-*'), key=lambda p: p.lstat().st_mtime_ns, reverse=True)
        for stale in others[self.KEEP:]:
            stale.unlink(missing_ok=True)


class Guard:
    def __init__(self, config, receipts, scope, cache=None):
        self.scanner = Scanner(config)
        self.receipts = receipts
        self.scope = scope
        self.cache = cache
        self.count = 0
        self.clean = set()
        self.baseline = {}
        self.base_dirs = set()
        self.base_id = None
        self.algorithm = git('rev-parse', '--show-object-format').strip().decode()

    def base_commit(self, commit):
        self.base_tree(commit)
        self.base_id = git('rev-parse', '--verify', commit + b'^{tree}').strip()

    def base_tree(self, tree, repo='.'):
        entries = zitems(git('-C', repo, 'ls-tree', '-rtz', tree))
        self.base_id = None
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
        self.base_id = None
        if target is None:
            return
        bases = subprocess.run(['git', 'merge-base', '--all', target, tip], capture_output=True, env=ENV)
        if bases.returncode == 1 and not bases.stdout:
            return
        require(bases.returncode == 0)
        if len(bases.stdout.splitlines()) == 1:
            self.base_commit(bases.stdout.strip())

    def admitted_tree(self, commit):
        if self.cache is None:
            return None
        for tree in git('rev-list', '--first-parent', '--no-commit-header', '--format=%T', '--end-of-options', commit).splitlines():
            require(OID.fullmatch(tree))
            if self.cache.admits(b'tree', tree, b''):
                return tree
        return None

    def unchanged(self, commit):
        tree = self.admitted_tree(commit)
        if tree is None:
            return {}
        if tree == self.base_id:
            return self.baseline
        result = {}
        for entry in zitems(git('ls-tree', '-rz', tree)):
            meta, path = entry.split(b'\t', 1)
            _, kind, oid = meta.split()
            if kind == b'blob' and self.baseline.get(path) == oid:
                result[path] = oid
        return result

    def admit_tree(self, tree):
        if self.cache is not None and self.count == 0:
            self.cache.add(b'tree', tree, b'')

    def tree_id(self, entries):
        root = {}
        for path, mode, oid in entries:
            *dirs, name = path.split(b'/')
            node = root
            for d in dirs:
                node = node.setdefault(d, {})
                require(type(node) is dict)
            require(name not in node)
            node[name] = (mode, oid)
        def build(node):
            rows = []
            for name, value in node.items():
                if type(value) is dict:
                    rows.append((name + b'/', b'40000 ' + name + b'\0' + bytes.fromhex(build(value).decode())))
                else:
                    rows.append((name, value[0] + b' ' + name + b'\0' + bytes.fromhex(value[1].decode())))
            data = b''.join(row for _, row in sorted(rows))
            return hashlib.new(self.algorithm, b'tree %d\0' % len(data) + data).hexdigest().encode()
        return build(root)

    def conversions(self, paths):
        autocrlf = subprocess.run(['git', 'config', '--get', 'core.autocrlf'], capture_output=True, env=ENV)
        require(autocrlf.returncode in (0, 1))
        if autocrlf.returncode == 0 and autocrlf.stdout.strip().lower() != b'false':
            return set(paths)
        if not paths:
            return set()
        rows = list(zitems(subprocess.check_output(['git', 'check-attr', '-z', '--stdin', *CONVERSIONS],
                                                   input=b''.join(p + b'\0' for p in paths), stderr=subprocess.DEVNULL, env=ENV)))
        require(len(rows) == 3 * len(CONVERSIONS) * len(paths))
        result = set()
        for i in range(0, len(rows), 3):
            row = i // 3
            path = paths[row // len(CONVERSIONS)]
            require(rows[i] == path and rows[i + 1] == CONVERSIONS[row % len(CONVERSIONS)])
            if rows[i + 2] != b'unspecified':
                result.add(path)
        return result

    def key(self, path, oid, message):
        return oid, bool(CONTEXT.search(path)), message, self.baseline.get(path) == oid

    def admitted(self, memo, oid, path, inherited):
        return self.cache is not None and (self.cache.admits(memo, oid, path) or
                                           inherited and self.cache.admits(memo + b'-inherited', oid, path))

    def check(self, data, path, oid=None, message=False, inherited=False, memo=None):
        key = self.key(path, oid, message)
        if oid and key in self.clean or memo and self.admitted(memo, oid or b'', path, inherited):
            return
        blob_receipt = not message and oid is not None and (
            (oid, path, None, None) in self.receipts or (oid, path, 0, len(data)) in self.receipts)
        found = False
        kinds = set()
        for start, end, line, tier, kind in self.scanner.hits(data, path, message):
            kinds.add(kind)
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
        if memo and self.cache is not None and (not kinds or kinds == {'subnet'} and not message):
            self.cache.add(memo + b'-inherited' if kinds else memo, b'' if memo == b'path' else oid, path)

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
        memo = b'message' if message else b'blob'
        self.check(path, path, inherited=inherited, memo=b'path')
        if self.key(path, oid, message) not in self.clean and not self.admitted(memo, oid, path, inherited):
            self.check(read(oid, b'blob'), path, oid, message, inherited, memo)

    def workfile(self, path, parent, name, inputs=None):
        info = os.stat(name, dir_fd=parent, follow_symlinks=False)
        require(inputs is None or stat.S_ISREG(info.st_mode))
        if stat.S_ISLNK(info.st_mode):
            data = os.readlink(name, dir_fd=parent)
        else:
            require(stat.S_ISREG(info.st_mode))
            fd = os.open(name, os.O_RDONLY | os.O_NOFOLLOW | os.O_NONBLOCK, dir_fd=parent)
            with os.fdopen(fd, 'rb') as stream:
                require(os.path.samestat(info, os.fstat(fd)))
                data = stream.read()
                require(len(data) == info.st_size and os.fstat(fd).st_mtime_ns == info.st_mtime_ns)
        if inputs is not None:
            self.check(path, path)
            inputs.check(inputs.directory / os.fsdecode(path), data, self.scanner.hits(data, path))
            return
        oid = hashlib.new(self.algorithm, b'blob %d\0' % len(data) + data).hexdigest().encode()
        inherited = self.baseline.get(path) == oid
        self.check(path, path, inherited=inherited, memo=b'path')
        self.check(data, path, oid, inherited=inherited, memo=b'blob')

    def staged(self):
        head = subprocess.run(['git', 'rev-parse', '--verify', '--quiet', 'HEAD'], capture_output=True, env=ENV)
        require(head.returncode in (0, 1))
        skip = {}
        if head.returncode == 0:
            self.base_commit(head.stdout.strip())
            skip = self.unchanged(head.stdout.strip())
        index = []
        for entry in zitems(git('ls-files', '-z', '--stage', '-v')):
            meta, path = entry.split(b'\t', 1)
            tag, mode, oid, stage = meta.split()
            require(stage == b'0' and mode in MODES and len(tag) == 1)
            index.append((path, mode, oid, tag != b'H'))
        dirty = set(zitems(git('-c', 'core.checkStat=default', '-c', 'core.trustctime=true', '-c', 'core.fsmonitor=false',
                               '-c', 'core.ignoreStat=false', 'diff-files', '-z', '--name-only')))
        converted = self.conversions([path for path, _, oid, flagged in index
                                      if not flagged and path not in dirty and self.baseline.get(path) == oid])
        with self.objects() as read:
            for path, _, oid, flagged in index:
                before = self.count
                if skip.get(path) != oid:
                    self.blob(path, oid, read)
                if not (flagged or path in dirty or path in converted or self.baseline.get(path) != oid or self.count != before):
                    continue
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
        self.admit_tree(self.tree_id([(path, mode, oid) for path, mode, oid, _ in index]))

    def tree(self, root, inputs=None):
        def fail(error):
            raise error
        require(not os.path.islink(root) and os.path.isdir(root))
        if inputs is not None:
            require(self.scope == 'tree' and Path(root) == inputs.directory == Path(root).resolve(strict=True))
        for directory, dirs, files, parent in os.fwalk(os.fsencode(root), onerror=fail):
            if inputs is not None:
                require(not dirs and set(map(os.fsdecode, files)) == inputs.rows.keys())
            for name in [*dirs, *files]:
                path = os.path.relpath(os.path.join(directory, name), os.fsencode(root))
                if name in files or stat.S_ISLNK(os.stat(name, dir_fd=parent, follow_symlinks=False).st_mode):
                    self.workfile(path, parent, name, inputs)
                else:
                    self.check(path, path, inherited=path in self.base_dirs, memo=b'path')

    def commit_tree(self, tip, read, notes_ref=False):
        skip = {} if notes_ref else self.unchanged(tip)
        for entry in zitems(git('ls-tree', '-rz', tip)):
            meta, path = entry.split(b'\t', 1)
            mode, kind, oid = meta.split()
            require(mode in MODES and kind == b'blob')
            if skip.get(path) != oid:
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
                self.check(read(commit, b'commit').split(b'\n\n', 1)[1], b'<commit>', commit, True, memo=b'message')
            changes = subprocess.check_output(['git', 'diff-tree', '--stdin', '-r', '-m', '--root', '--raw', '--no-abbrev',
                                               '--no-renames', '--diff-filter=ACMT', '-z'], input=b''.join(c + b'\n' for c in commits),
                                              stderr=subprocess.DEVNULL, env=ENV)
            items = iter(zitems(changes))
            for meta in items:
                if not meta.startswith(b':'):
                    require(meta in commits)
                    continue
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
                        self.check(message, b'<tag>', tag, True, memo=b'message')
                        tagged.add(tag)
            for ref in git('for-each-ref', '--format=%(refname)', 'refs/notes').splitlines():
                for row in git('notes', b'--ref=' + ref, 'list').splitlines():
                    note, obj = row.split()
                    if obj in tagged:
                        self.blob(b'<note>/' + obj, note, read, True)
        if not notes_ref:
            self.admit_tree(git('rev-parse', '--verify', tip + b'^{tree}').strip())


def main():
    parser = argparse.ArgumentParser()
    subs = parser.add_subparsers(dest='scope', required=True)
    subs.add_parser('settings')
    subs.add_parser('refs').add_argument('names', nargs=2)
    subs.add_parser('staged')
    subs.add_parser('merge')
    subs.add_parser('message').add_argument('file')
    tree = subs.add_parser('tree')
    tree.add_argument('directory')
    tree.add_argument('--inputs-booking', nargs=2, metavar=('BOOKING', 'SHA256'))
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
        source = private_bytes(CONFIG, 4096)
    except FileNotFoundError:
        require(setting.stdout.strip() != b'required' and not (args.scope == 'tree' and args.inputs_booking))
        print('private guard: no values held', file=sys.stderr)
        return 0
    config = parse_config(source)
    raw_receipts = optional_bytes(RECEIPTS, 32768)
    receipts = private_receipts(raw_receipts)
    cache = None
    if args.scope in ('staged', 'merge', 'range', 'tree', 'pages'):
        cache = AdmissionCache(CONFIG.with_name('cache'), context_key(source, raw_receipts, SOURCES))
    guard = Guard(config, receipts, args.scope, cache)
    if args.scope in ('staged', 'merge'):
        guard.staged()
        if args.scope == 'merge':
            path = Path(os.fsdecode(git('rev-parse', '--git-path', 'MERGE_MSG').strip()))
            if path.exists():
                guard.check(path.read_bytes(), b'<message>', message=True)
    elif args.scope in ('tree', 'pages'):
        if args.scope == 'pages' and args.base != '-':
            guard.base_tree(args.base, args.repo)
        inputs = None
        if args.scope == 'tree' and args.inputs_booking:
            booking, digest = args.inputs_booking
            policy = runpy.run_path(str(Path(__file__).with_name('cadr-policy.py')))
            booked = policy['sessions_inputs'](Path(booking), digest)
            inputs = policy['InputReceipts'](CONFIG.parent, booked)
        guard.tree(args.directory, inputs)
    elif args.scope == 'message':
        guard.check(Path(args.file).read_bytes(), b'<message>', message=True)
    elif args.scope == 'refs':
        for name in args.names:
            guard.check(os.fsencode(name), b'<ref>', message=True)
    elif args.scope == 'range':
        guard.history(args.target, args.candidate, args.notes)
    if cache is not None:
        cache.save()
    return int(bool(guard.count))


if __name__ == '__main__':
    try:
        sys.exit(main())
    except (ValueError, OSError, RuntimeError, subprocess.SubprocessError, IndexError, KeyError, TypeError, StopIteration):
        sys.exit('private guard: could not verify scope or private settings')
