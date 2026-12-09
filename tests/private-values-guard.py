import contextlib
import io
import ipaddress
import json
import os
from pathlib import Path
import re
import runpy
import shutil
import subprocess
import sys
import tempfile
from unittest.mock import patch

ROOT = Path(__file__).resolve().parents[1]
SCRIPT = ROOT / 'scripts/private-values-guard.py'
api = runpy.run_path(str(SCRIPT))
Guard, Scanner = api['Guard'], api['Scanner']
from cadr_route import IPS, octal, validate


def configuration():
    net = 240 - 7
    prefix = [127, 193, 231]
    ip = lambda n: '.'.join(map(str, [*prefix, n]))
    addr = lambda n: oct((net << 8) + n)
    return dict(bridge_ip=ip(197), local_ip=ip(199), local_if='-'.join(['mock', 'wire', 'test']),
                bridge_port=57400 - 29, usim_port=61000 - 17, ttest_port=61000 - 29,
                subnet=oct(net), bridge_address=addr(147), usim_address=addr(157), ttest_address=addr(151),
                reserved_addresses=[addr(153)], names=['-'.join(['mock', 'node', 'private'])])


def representation(n, base):
    digits = '0123456789abcdefghijklmnopqrstuvwxyz'
    return (representation(n // base, base) if n >= base else '') + digits[n % base]


def spellings(config):
    t1 = set()
    t2 = set()
    for k in IPS:
        ip = ipaddress.IPv4Address(config[k])
        a, b, c, d = ip.packed
        t1.update((str(ip), str(ip) + '/24', str(ip) + ':17', ip.reverse_pointer,
                   '::ffff:' + str(ip), str(ipaddress.IPv6Address('::ffff:' + str(ip))),
                   ipaddress.IPv6Address('::ffff:' + str(ip)).exploded,
                   f'{a}.{(b << 16) + (c << 8) + d}', f'{a}.{b}.{(c << 8) + d}',
                   '.'.join('%03d' % v for v in ip.packed), '.'.join('0%o' % v for v in ip.packed),
                   '.'.join(hex(v) for v in ip.packed), f'#({a} {b} {c} {d})',
                   f'[{a}, {b}, {c}, {d}]', f'{{{a},{b},{c},{d}}}'))
        t1.update((f'{ip}.trace', f'capture.{ip}.log', f'capture_{ip}.log', f'capture_{ip}_log',
                   f'[{a},{b},{c},{d},]', f'{{{a},{b},{c},{d},}}', f'({a},{b},{c},{d},)'))
        for order in '@=<>!':
            t1.add(f'struct.pack("{order}4B", {a}, {b}, {c}, {d},)')
        hex_fields = [format(v, '02X') for v in ip.packed]
        t1.update((f'({a}, {b}, {c}, {d})', f"'({a} {b} {c} {d})", f"struct.pack('4B', {a}, {b}, {c}, {d})",
                   '{' + ', '.join('0x' + field for field in hex_fields) + '}',
                   '#(' + ' '.join('#x' + field for field in hex_fields) + ')',
                   "b'" + ''.join('\\x' + field for field in hex_fields) + "'", '%2F' + str(ip), r'\t' + str(ip)))
        for order in ('big', 'little'):
            n = int.from_bytes(ip.packed, order)
            t1.update((str(n), hex(n), hex(n) + 'UL', format(n, 'X'), '#o' + format(n, 'o'), '#2r' + format(n, 'b')))
        prefix = f'{a}.{b}.{c}'
        t2.update(prefix + suffix for suffix in ('', '.0/24', '.105', '.x'))
    reserved = config['reserved_addresses']
    chaos = {octal(x, 65535) for x in[config[k] for k in ('bridge_address', 'usim_address', 'ttest_address')] + reserved}
    ports = {config[k] for k in ('bridge_port', 'usim_port', 'ttest_port')}
    for n in ports:
        t1.update((format(n, '_d'), hex(n) + 'u', str(n) + 'UL', '-p' + str(n)))
        t1.update(prefix + str(n) for prefix in (r'\n', r'\r', r'\x20', r' ', '%3A'))
        t1.update(str(n) + sign + width for sign in 'ui' for width in ('8', '16', '32', '64', 'size'))
    for n in chaos:
        t1.update(('0' + format(n, 'o') + 'u', oct(n) + 'u16'))
    for name in config['names']:
        t1.update((r'\n' + name, '%20' + name))
    for n in ports | chaos:
        t1.update((str(n), '000' + str(n), '0' + format(n, 'o')))
        if n in chaos:
            t1.add(format(n, 'o'))
        for base, letter in [(2, 'b'), (8, 'o'), (16, 'x')]:
            for prefix in ['#', '0']:
                for case in [letter, letter.upper()]:
                    t1.add(prefix + case + '00' + representation(n, base))
        for base in range(2, 37):
            t1.add(f'#0{base}R00' + representation(n, base))
        t2.add(format(n, 'x'))
        hi, lo = divmod(n, 256)
        t2.update((f'{hi}, {lo}', f'{lo} {hi}'))
    net = octal(config['subnet'], 255)
    for base in range(2, 37):
        digits = representation(net, base)
        t2.update((digits, f'#0{base}R00' + digits))
    for base, letter in [(2, 'b'), (8, 'o'), (16, 'x')]:
        for prefix in ('#', '0'):
            for case in (letter, letter.upper()):
                t2.add(prefix + case + '00' + representation(net, base))
    t2.add('0' + format(net, 'o'))
    t1.update(name.swapcase() for name in [*config['names'], config['local_if']])
    return [[s.encode() for s in sorted(items)] for items in (t1, t2)]


def expected_token(value):
    filename = re.fullmatch(rb'(?:capture[._])?([\d.]+?)[._](?:log|trace)', value)
    if filename:
        return filename.start(1), filename[1]
    for prefix in (b'-p', rb'\n', rb'\t', rb'\r', rb'\x20', rb' ', b'%2F', b'%20', b'%3A'):
        if value.startswith(prefix):
            return len(prefix), value[len(prefix):]
    return 0, value.removesuffix(b'/24').removesuffix(b':17')


def scanner_controls(config, t1, t2):
    scanner = Scanner(config)
    for val in t1:
        assert any(h[3] == 1 for h in scanner.hits(val)), val
    for val in t2:
        for data, path, message in [(b'bridge\na\nb\n' + val, b'', False), (val, b'a/local-addresses/b', False),
                                    (b'{"chudp":"' + val + b'"}', b'', False), (b'CADR\n' + b'z\n'*9 + val, b'', True)]:
            assert any(h[3] == 2 for h in scanner.hits(data, path, message)), val
    ip = ipaddress.IPv4Address(config['bridge_ip'])
    a, b, c, d = ip.packed
    vector = f'[{a},\n {b}, {c}, {d}]'.encode()
    assert (2, 2 + len(vector), 2, 1, 'ip') in scanner.hits(b'z\n' + vector)
    for near in (f'[{a}, {b}, {c}, {d}, 1]', f'#({a} {b} {c} {d + 1})', f'{{{a},{b},{c},{d}]',
                 f'{a}.{b}.{c}.x', f'bridge {a}.{b}.{c}.x.extra'):
        assert not list(scanner.hits(near.encode())), near
    n = str(config['usim_port']).encode()
    for data in [n.rjust(64, b'a'), n + b'000', b'_' + n, n + b'abc', str(config['usim_port']+1).encode(),
                 str(config['usim_port']-1).encode(), (config['bridge_ip']+'.3').encode(),
                 format(int(config['bridge_address'], 8), 'x').encode(), config['subnet'].encode(),
                 b'bridge\nx\nx\nx\n' + config['subnet'].encode()]:
        assert not list(scanner.hits(data)), data
    for prefix in ('#o', '#O', '0o', '0O'):
        copy = {**config, 'usim_address': prefix + '00' + config['usim_address'][2:]}
        validate(copy)
        assert list(scanner.hits(copy['usim_address'].encode()))


def padded_controls(config):
    small = validate({**config, **{k: '.'.join(map(str, [127, 8, 57, i + 4])) for i, k in enumerate(IPS)}})
    scanner = Scanner(small)
    for k in IPS:
        packed = ipaddress.IPv4Address(small[k]).packed
        padded = '.'.join(f'{v:03d}' for v in packed).encode()
        octal_form = '.'.join('0%o' % v for v in packed).encode()
        for value in (padded, octal_form):
            assert (0, len(value), 1, 1, 'ip') in scanner.hits(value)
        with patch('private_tokens.decimal_quad', return_value=None):
            assert not list(scanner.hits(padded))
            assert (0, len(octal_form), 1, 1, 'ip') in scanner.hits(octal_form)


def git(*args, data=None):
    return subprocess.check_output(['git', *args], input=data, stderr=subprocess.PIPE).strip()


def run_matrix(config, t1, t2):
    git('init', '-q')
    git('config', 'user.name', 'fixture')
    git('config', 'user.email', 'fixture@invalid')
    git('config', 'core.hooksPath', '/dev/null')
    Path('original-name').write_bytes(b'unchanged content')
    git('add', 'original-name'); git('commit', '-qm', 'base')
    base = git('rev-parse', 'HEAD').decode()
    vals = t1 + t2
    def payload():
        return b'\n'.join(b'bridge: ' + v for v in vals)
    class Matrix(Guard):
        def __init__(self):
            super().__init__(config, set(), 'test')
            self.coverage = {}
            original = self.scanner.hits
            def capture(data, path=b'', message=False):
                for h in original(data, path, message):
                    self.coverage.setdefault(path, set()).add(data[h[0]:h[1]].lower())
                    yield h
            self.scanner.hits = capture
        def covered(self, path, subset=vals):
            observed = self.coverage[path]
            for val in subset:
                assert expected_token(val)[1].lower() in observed, (path, val)
    def exercise(action):
        guard = Matrix()
        with contextlib.redirect_stderr(io.StringIO()):
            action(guard)
        return guard
    staged = Path('staged')
    working = Path('working')
    staged.write_bytes(payload()); working.write_bytes(b'clean')
    git('add', 'staged', 'working')
    staged.write_bytes(b'clean'); working.write_bytes(payload())
    paths = []
    for i, val in enumerate(vals):
        path = b'bridge/' + str(i).encode() + b'/' + val
        p = Path(os.fsdecode(path)); p.parent.mkdir(parents=True, exist_ok=True); p.touch()
        link = Path('links/bridge') / str(i); link.parent.mkdir(parents=True, exist_ok=True); link.symlink_to(os.fsdecode(val))
        paths.append((path, os.fsencode(link), val))
    git('add', 'bridge', 'links')
    renamed = 'renamed-' + config['local_if']
    git('mv', 'original-name', renamed)
    guard = exercise(lambda g: g.staged())
    guard.covered(b'staged'); guard.covered(b'working')
    for path, link, val in paths:
        guard.covered(path, [val]); guard.covered(link, [val])
    Path(renamed).unlink()
    for path, _, _ in paths:
        Path(os.fsdecode(path)).unlink()
    guard = exercise(lambda g: g.staged())
    guard.covered(os.fsencode(renamed), [config['local_if'].encode()])
    for path, _, val in paths:
        guard.covered(path, [val])
    boundary = bytearray()
    for v in vals:
        prefix = b' bridge: '
        boundary.extend(b'x' * ((-1 - len(boundary) - len(prefix)) % 4096) + prefix + v + b'\n')
    for filename, data in [('bin', b'\0' + payload().replace(b'\n', b'\0') + b'\0'), ('boundary', boundary)]:
        p = Path('artifacts') / filename; p.parent.mkdir(exist_ok=True); p.write_bytes(data)
    guard = exercise(lambda g: g.tree('artifacts'))
    guard.covered(b'bin'); guard.covered(b'boundary')
    Path('ephemeral').write_bytes(payload()); git('add', 'ephemeral'); git('commit', '-qm', 'temporary')
    git('rm', '-q', 'ephemeral'); git('commit', '-qm', 'removed')
    main = git('rev-parse', 'HEAD')
    git('restore', 'working', 'staged')
    git('checkout', '-qb', 'side', base)
    Path('side').write_bytes(payload()); git('add', 'side'); git('commit', '-qm', 'side')
    side = git('rev-parse', 'HEAD')
    Path('side').unlink(); Path('resolution').write_bytes(payload()); git('add', '-A', '--', 'resolution', 'side')
    git('restore', '--staged', '--source', main, ':(top)staged')
    tree = git('write-tree')
    subject = b'bridge ' + b';'.join(vals)
    msg = subject + b'\n\n' + payload() + b'\n\nFinal: ' + subject + b'\n'
    merge = git('commit-tree', tree, '-p', main, '-p', side, data=msg).decode()
    git('tag', '-a', 'fixture', merge, '-F', '-', data=msg)
    git('notes', '--ref=other', 'add', '-F', '-', merge, data=msg)
    clean = git('commit-tree', base + '^{tree}', '-p', merge, '-m', 'clean tip').decode()
    guard = exercise(lambda g: g.history(main.decode(), clean))
    guard.covered(b'staged')
    guard = exercise(lambda g: g.history(base, clean))
    guard.covered(os.fsencode(renamed), [config['local_if'].encode()])
    for path, link, val in paths:
        guard.covered(path, [val]); guard.covered(link, [val])
    for path in (b'ephemeral', b'side', b'resolution', b'<commit>', b'<tag>', b'<note>/' + merge.encode()):
        guard.covered(path)
    for data in (subject, b'plain\n\n' + subject, b'plain\n\nTrailer: ' + subject):
        guard = exercise(lambda g: g.check(data, b'<message>', message=True))
        guard.covered(b'<message>')


def differential_controls(config):
    git('init', '-qb', 'master'); git('config', 'user.name', 'fixture'); git('config', 'user.email', 'fixture@invalid')
    git('config', 'core.hooksPath', '/dev/null')
    net = octal(config['subnet'], 255)
    inherited = b'\n'.join(sorted({representation(net, base).encode() for base in range(2, 37)}))
    git('commit', '--allow-empty', '-qm', 'common ancestor'); master = git('rev-parse', 'HEAD').decode()
    git('checkout', '-qb', 'topic')
    path = Path('site/subnet'); path.parent.mkdir(); path.write_bytes(inherited)
    git('add', '.'); git('commit', '-qm', 'baseline'); base = git('rev-parse', 'HEAD').decode()
    def count(scope, action):
        guard = Guard(config, set(), scope)
        with contextlib.redirect_stderr(io.StringIO()):
            action(guard)
        return guard.count
    def pages(guard):
        guard.base_tree(base + ':site'); guard.tree('site')
    def checks(staged, page, tree):
        assert count('staged', lambda g: g.staged()) == staged
        assert count('pages', pages) == page
        assert count('tree', lambda g: g.tree('site')) == tree
    n = len(inherited.splitlines())
    Path('unrelated').touch(); git('add', 'unrelated')
    checks(0, 0, n)
    assert count('merge', lambda g: g.staged()) == 0
    assert count('range', lambda g: g.history(master, base)) == 2*n
    path.write_bytes(inherited + b'\n' + str(net).encode())
    git('add', path); checks(2*(n+1), n+1, n+1)
    modified = git('commit-tree', git('write-tree'), '-p', base, '-m', 'append').decode()
    assert count('range', lambda g: g.history(base, modified)) == 2*(n+1)
    git('restore', '--source', base, '--staged', '--worktree', path)
    new = Path('site/other-subnet'); new.write_bytes(inherited)
    git('add', new); checks(2*n, n, 2*n)
    git('commit', '-qm', 'copy'); tip = git('rev-parse', 'HEAD').decode()
    assert count('range', lambda g: g.history(base, tip)) == 2*n
    assert count('message', lambda g: g.check(inherited, b'subnet', message=True)) == n
    absolute = b'\n'.join((config['bridge_ip'].encode(), config['usim_address'].encode(),
                           config['subnet'].encode(), str(config['usim_port']).encode(),
                           b', '.join(str(v).encode() for v in divmod(octal(config['usim_address'], 65535), 256))))
    path.write_bytes(absolute); new.unlink(); git('add', '-A'); git('commit', '-qm', 'absolute fixture')
    base = git('rev-parse', 'HEAD').decode()
    assert count('staged', lambda g: g.staged()) >= 10
    assert count('pages', pages) >= 5
    assert count('range', lambda g: g.history(base, base)) >= 5


def candidate_control(config):
    git('init', '-q')
    guard = Guard(config, set(), 'candidate')
    if (ROOT/'.git').exists():
        os.chdir(ROOT); guard.staged()
    else:
        source = Path(os.environ['src']).resolve(strict=True)
        git('init', '-q')
        git('--work-tree', source, 'add', '-f', '--all')
        guard.base_tree(git('write-tree'))
        guard.tree(ROOT)
    assert guard.count == 0, guard.count


def settings_controls(home, repo, config):
    env = {**os.environ, 'HOME': str(home), 'GIT_CONFIG_GLOBAL': '/dev/null'}
    def call(args):
        return subprocess.run([sys.executable, '-IB', SCRIPT, *args], cwd=repo, env=env, capture_output=True)
    git('config', 'ttest.privateGuard', 'required')
    hooks = ROOT / '.githooks'
    if hooks.is_dir():
        git('config', 'core.hooksPath', str(hooks))
        (repo/'scripts').mkdir()
        for script in (SCRIPT, ROOT/'scripts/private_tokens.py', ROOT/'scripts/cadr_route.py'):
            shutil.copy(script, repo/'scripts')
        tools = repo/'mock-bin'; tools.mkdir()
        (tools/'gitleaks').write_text('#!/bin/sh\nexit 0\n')
        (tools/'gitleaks').chmod(0o755)
        env['PATH'] = str(tools) + os.pathsep + env['PATH']
    inputs = [['staged'], ['merge'], ['range', '-', 'HEAD'], ['tree', 'artifacts'], ['pages', 'artifacts', '.', '-'], ['message', 'working']]
    path = home / '.local/state/ttest-mc/chaos-route.json'; path.parent.mkdir(parents=True)
    for invalid in (None, b'{}', b'not json'):
        if invalid:
            path.write_bytes(invalid); path.chmod(0o600)
        if hooks.is_dir():
            for hook in (['pre-commit'], ['pre-merge-commit'], ['commit-msg', '--', 'working'], ['pre-push', '--', 'origin']):
                result = subprocess.run(['git', 'hook', 'run', *hook], cwd=repo, env=env, input=b'', capture_output=True)
                assert result.returncode and b'could not verify' in result.stderr, (hook, result)
        for args in inputs:
            result = call(args)
            assert result.returncode and b'could not verify' in result.stderr, (args, result)
    path.write_text(json.dumps(config)); path.chmod(0o600)
    value = config['bridge_ip'].encode(); dest = Path('test-message'); dest.write_bytes(value)
    result = call(['message', str(dest)])
    assert result.returncode and value not in result.stderr and b'tier=1' in result.stderr
    receipts = path.with_name('guard-receipts.json')
    def receipt(data):
        return dict(oid=git('hash-object', '--stdin', data=data).decode(), path='<message>', start=0,
                    end=len(data), field='coincidence: synthetic fixture', reviewer='tester')
    def save(entries):
        receipts.write_text(json.dumps(entries)); receipts.chmod(0o600)
    save([receipt(value)]); assert b'could not verify' in call(['message', str(dest)]).stderr
    data = str(octal(config['subnet'], 255)).encode()
    filename = 'subnet-receipt'
    folder = repo / 'receipt-tree'; folder.mkdir(); (folder/filename).write_bytes(data)
    entry = {**receipt(data), 'path': filename}
    tree_args = ['tree', str(folder)]
    save([entry]); assert call(tree_args).returncode == 0
    for key, changed in [('oid', 'a'*40), ('path', 'another'), ('start', 1), ('end', len(data)-1)]:
        save([{**entry, key: changed}]); assert call(tree_args).returncode
    content = b'fixture\n' + str(config['usim_port']).encode() + b'\n' + data
    full = {**receipt(content), 'path': filename}
    whole = {k: v for k, v in full.items() if k not in ('start', 'end')}
    for record in (whole, full):
        (folder/filename).write_bytes(content)
        save([record]); assert call(tree_args).returncode == 0
        (folder/filename).write_bytes(content + b'\n')
        assert b'tier=1' in call(tree_args).stderr
        (folder/filename).write_bytes(content); (folder/'other-subnet').write_bytes(content)
        assert b'other-subnet' in call(tree_args).stderr
        (folder/'other-subnet').unlink()
        oid = git('hash-object', '-w', '--stdin', data=content)
        tree_id = git('mktree', data=b'100644 blob ' + oid + b'\t' + filename.encode() + b'\n')
        tip = git('commit-tree', tree_id, '-m', 'fixture').decode()
        assert call(['range', '-', tip]).returncode == 0
        save([]); assert b'tier=1' in call(['range', '-', tip]).stderr
    save([whole]*16); assert call(tree_args).returncode == 0
    for entries in ([whole]*17, [{**whole, 'start': 0}], [{**whole, 'end': len(content)}],
                    [{**whole, 'field': 'coincidence:  '}], [{**whole, 'reviewer': ''}],
                    [{**whole, 'oid': 'invalid'}], [{**whole, 'typo': ''}], [{**full, 'end': True}]):
        save(entries); assert b'could not verify' in call(tree_args).stderr
    (folder/filename).write_bytes(value)
    save([{**receipt(value), 'path': filename}]); assert b'could not verify' in call(tree_args).stderr
    receipts.unlink()
    if hooks.is_dir():
        blob = git('hash-object', '-w', '--stdin', data=b'chaos subnet ' + data)
        tree = git('mktree', data=b'100644 blob ' + blob + b'\tplain\n')
        tip = git('commit-tree', tree, '-m', 'fixture')
        git('update-ref', 'refs/heads/master', tip)
        update = b' '.join([b'refs/heads/master', tip, b'refs/heads/release', b'0' * len(tip)]) + b'\n'
        result = subprocess.run([hooks/'pre-push', 'origin'], cwd=repo, env=env, input=update, capture_output=True)
        assert result.returncode == 1 and b'range ' in result.stderr and b'tier=2' in result.stderr, result
        empty = git('mktree', data=b'')
        clean = git('commit-tree', empty, '-m', 'clean')
        def push(src, dst, oid=clean):
            update = b' '.join((src, oid, dst, clean)) + b'\n'
            return subprocess.run([hooks/'pre-push', 'origin'], cwd=repo, env=env, input=update, capture_output=True)
        src, dst = b'refs/heads/fixture', b'refs/tags/release'
        assert push(src, dst).returncode == 0
        for source, target in ((src + b'-' + value, dst), (src, dst + b'-' + value)):
            result = push(source, target)
            assert result.returncode == 1 and b'<ref>' in result.stderr and b'tier=1' in result.stderr and value not in result.stderr
        tagname = b'fixture-' + value
        git('tag', '-a', tagname, clean, '-m', 'clean annotation')
        oid = git('rev-parse', tagname); git('tag', '-d', tagname)
        result = push(dst, dst, oid)
        assert result.returncode == 1 and b'<tag-name>' in result.stderr and b'tier=1' in result.stderr and value not in result.stderr
    site = repo/'pages-fixture'; site.mkdir()
    page = site/'index.html'
    for val in (b'http://fixture.invalid/%2F' + value, rb'{"bound":"log\n' + str(config['bridge_port']).encode() + b'"}'):
        page.write_bytes(val)
        result = call(['pages', str(site), '.', '-'])
        assert result.returncode == 1 and b'tier=1' in result.stderr, val
    marker = '-'.join(['alternate', 'audit', 'fixture'])
    path.write_text(json.dumps({**config, 'names': [*config['names'], marker]}))
    injections = sum(map(len, spellings(config)))
    for text, hits in [(b'plain', 0), (marker.encode(), 1)]:
        blob = git('hash-object', '-w', '--stdin', data=text)
        tree = git('mktree', data=b'100644 blob ' + blob + b'\tREADME.md\n')
        tip = git('commit-tree', tree, '-m', 'fixture')
        result = subprocess.run([sys.executable, '-IB', __file__, '--audit', tip], cwd=repo, env=env, capture_output=True)
        assert result.returncode == hits and not result.stderr, result
        record = re.fullmatch(rb'tree=([0-9a-f]+) unexplained=(\d+) injections=(\d+) missed=0\n', result.stdout)
        assert record and record[1] == tree and bool(int(record[2])) == bool(hits) and int(record[3]) == injections, result


def audit(revision):
    from cadr_route import CONFIG, read_config
    config = read_config()
    tip = git('rev-parse', '--verify', '--end-of-options', revision + '^{commit}').decode()
    tree = git('rev-parse', tip + '^{tree}').decode()
    receipts = api['private_receipts'](CONFIG.with_name('guard-receipts.json'))
    guard = Guard(config, receipts, 'range')
    candidate = Guard(config, receipts, 'tree')
    with open(os.devnull, 'w') as sink, contextlib.redirect_stderr(sink):
        guard.history('-', tip)
        with candidate.objects() as read:
            candidate.commit_tree(tip, read)
    unexplained = guard.count + candidate.count
    original = api['git']('cat-file', 'blob', tip + ':README.md') + b'\n'
    synthetic = validate(configuration())
    scanner = Scanner(synthetic)
    misses = total = 0
    for tier, values in enumerate(spellings(synthetic), 1):
        prefix = original + (b'bridge: ' if tier == 2 else b'')
        for value in values:
            total += 1
            offset, token = expected_token(value)
            if not any(start == len(prefix) + offset and end == start + len(token) and level == tier
                       for start, end, _, level, _ in scanner.hits(prefix + value, b'README.md')):
                misses += 1
    print(f'tree={tree} unexplained={unexplained} injections={total} missed={misses}')
    return int(bool(unexplained or misses))


def main():
    if len(sys.argv) == 3 and sys.argv[1] == '--audit':
        try:
            status = audit(sys.argv[2])
        except Exception:
            sys.exit('private audit: input or history could not be verified')
        sys.exit(status)
    config = configuration(); t1, t2 = spellings(config)
    scanner_controls(config, t1, t2)
    padded_controls(config)
    import private_tokens
    original = private_tokens.RADIX
    try:
        private_tokens.RADIX = re.compile(rb'(?!)')
        private_tokens.decode.cache_clear()
        try:
            scanner_controls(config, t1, t2)
        except AssertionError:
            pass
        else:
            raise AssertionError('radix mutation survived')
    finally:
        private_tokens.RADIX = original
        private_tokens.decode.cache_clear()
    with tempfile.TemporaryDirectory() as tmp:
        work = Path(tmp); repo = work/'repo'; repo.mkdir(); os.chdir(repo)
        run_matrix(config, t1, t2)
        settings_controls(work/'home', repo, config)
        diff = work/'diff'; diff.mkdir(); os.chdir(diff)
        differential_controls(config)
        candidate = work/'candidate'; candidate.mkdir(); os.chdir(candidate)
        if '--candidate' in sys.argv or not (ROOT/'.git').exists():
            candidate_control(config)
        os.chdir(ROOT)
    print(f'private guard: {len(t1)} tier-1 and {len(t2)} tier-2 spellings checked')


if __name__ == '__main__':
    main()
