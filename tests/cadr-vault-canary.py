import base64
import contextlib
import io
import json
import os
from pathlib import Path
import time
import runpy
import secrets
import shlex
import shutil
import subprocess
import sys
import tarfile
import tempfile
from unittest.mock import patch


HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
SCRIPTS = ROOT / 'scripts'
sys.path.insert(0, str(SCRIPTS))
from cadr_route import validate
from private_tokens import BOUNDARY, Scanner

LEASE = runpy.run_path(str(HERE / 'cadr-mc5-lease.py'))
VAULT = runpy.run_path(str(SCRIPTS / 'cadr-vault.py'))
WRITERS = runpy.run_path(str(SCRIPTS / 'cadr-writers.py'))
LAUNCH = runpy.run_path(str(SCRIPTS / 'e2e-cadr.py'))
DRIVER = runpy.run_path(str(SCRIPTS / 'e2e-cadr-driver.py'))
FORMS = runpy.run_path(str(HERE / 'firmware-canary-scan.py'))['forms']
CONFIG = validate(dict(local_ip='192.0.2.237', bridge_ip='198.51.100.239', local_if='canarynic', bridge_port=57149,
                       usim_port=57173, ttest_port=57191, subnet='0o327', bridge_address='0o153725',
                       usim_address='0o153726', ttest_address='0o153727', reserved_addresses=['0o153724'],
                       names=['canary-node-zq']), 'live')


def strings(config):
    return [str(item) for value in config.values() for item in (value if isinstance(value, list) else [value])]


class Leaked(ValueError):
    pass


class Scan:
    def __init__(self, markers):
        self.forms = {form for marker in markers for form in FORMS(marker)}
        self.scanner = Scanner(CONFIG)

    def data(self, raw):
        lower = raw.lower()
        if any(p in raw for p in self.forms) or self.scanner.vector.search(lower):
            raise Leaked('synthetic data in public output')
        for line in lower.splitlines():
            for text in {line, BOUNDARY.sub(lambda m: b'!' * len(m[0]), line)}:
                if any(kind != 'prefix' for _, _, _, kind in self.scanner.line_hits(text, True)):
                    raise Leaked('synthetic value in public output')

    def tree(self, directory):
        assert directory.is_dir() and not directory.is_symlink()
        for path in directory.rglob('*'):
            self.data(os.fsencode(path.relative_to(directory)))
            assert not path.is_symlink()
            if not path.is_dir():
                assert path.is_file()
                self.data(path.read_bytes())

    def archive(self, repo, envelope):
        def git(*args):
            return subprocess.check_output(['git', '-C', repo, *args])
        raw = git('archive', '--format=tar', git('write-tree').strip())
        self.data(raw)
        with tarfile.open(fileobj=io.BytesIO(raw)) as archive:
            for entry in archive:
                self.data(os.fsencode(entry.name))
                assert entry.isdir() or entry.isfile()
                if entry.isfile():
                    self.data(archive.extractfile(entry).read())
            assert archive.extractfile('diagnostic/failed.json').read() == envelope


def trailers():
    return {name: 'MC6-SYNTHETIC-' + secrets.token_hex(16) for name in sorted(VAULT['INPUTS']['NAMES'])}


def expect_leak(check, *args):
    try:
        check(*args)
    except Leaked:
        return
    raise AssertionError('marked negative control passed')


def emitter(values, callback):
    return (HERE / 'cadr-canary-emitter.lisp').read_text() + '\n(cl-user::mc6-emit ' + callback + " '(" + \
        ' '.join(json.dumps(v) for v in values) + '))\n'


def unit_launcher(root):
    work = root / 'vault'
    plan = {'lease': str(root / 'keep'), 'generations': {'unit': {'deadline': 20}},
            'inputs': {'directory': str(root / 'inputs'), 'manifest': LEASE['sha'](root / 'inputs/MANIFEST.txt')},
            'timing': {'boot': 10}, 'gate': {}, 'files': {'scripts/e2e-device-view.py': '0' * 64}}
    config = json.loads((root / 'document.json').read_bytes())
    (work / 'emitter.lisp').write_text(emitter(strings(config), '(lambda (text) (with-open-file (out "wm-name" '
                                              ':direction :output :if-exists :error) (write-line text out)))') + '(sb-ext:exit :code 23)')
    cell = root / 'unit-cell'
    cell.write_text('#!' + shutil.which('bash') + '\nexec sbcl --script ' + shlex.quote(str(work / 'emitter.lisp')) + '\n')
    cell.chmod(0o700)
    class Gate:
        def __init__(self, **_): self.counts = {}
        def serve(self, owned, ready): ready()
    @contextlib.contextmanager
    def display(_, work, started, glx):
        with subprocess.Popen([sys.executable, '-IB', '-c', 'import os; os.read(0, 1)'], stdin=subprocess.PIPE) as server:
            started(server.pid)
            yield os.environ.copy()

    def no_window(env, pid, timeout, check):
        deadline = time.monotonic() + timeout
        while time.monotonic() < deadline:
            check()
            time.sleep(.05)
    def load(path):
        modules = {'cadr-vault.py': dict(VAULT, inventory=lambda *_: (True, True)), 'cadr-writers.py': WRITERS,
                   'cadr-display.py': {'display': display, 'window_of': no_window},
                   'cadr-chaos-gate.py': {'Gate': Gate}, 'cadr-export.py': DRIVER['CODEC'],
                   'e2e-device-view.py': {'device_view': lambda mode: None}}
        return modules[Path(path).name]
    module = LAUNCH['main'].__globals__
    with patch.dict(module, view=lambda *_: None, preflight=lambda *_: None, booking=lambda *_: plan, pinned=lambda *_: str(cell),
                    sample_lease=lambda **_: None, allowed_sockets=lambda *_: True, udp_table=lambda: {}, VAULT=root), \
         patch.dict(WRITERS['write'].__globals__, VAULT=root), patch.object(runpy, 'run_path', load):
        return LAUNCH['main'](['canary', 'unit', 'unit', '0' * 64])


def package(root, record, scan):
    repo = root / 'catalog'
    repo.mkdir()
    git = lambda *args: subprocess.check_output(['git', '-C', repo, *args])
    git('init', '-q')
    (repo / 'diagnostic').mkdir()
    (repo / 'diagnostic/failed.json').write_bytes(record)
    (repo / 'standards').mkdir()
    for name in ('index', 'sources'):
        (repo / 'standards' / (name + '.lisp')).touch()
    sibling = repo / 'sibling'
    sibling.write_bytes(b'clean')
    git('add', '.')
    scan.archive(repo, record)
    return repo, sibling


def dry_run(root, repo, scan):
    home = root / 'home'
    home.mkdir()
    env = dict(os.environ, HOME=str(home), XDG_CACHE_HOME=str(home / 'cache'), TTEST_CORE='',
               GIT_CONFIG_NOSYSTEM='1', GIT_CONFIG_GLOBAL='/dev/null', GIT_ALLOW_PROTOCOL='file',
               GIT_AUTHOR_NAME='fixture', GIT_AUTHOR_EMAIL='fixture@invalid', GIT_COMMITTER_NAME='fixture',
               GIT_COMMITTER_EMAIL='fixture@invalid', CL_SOURCE_REGISTRY=str(repo) + '/')
    for name in ('bin', 'src', 'scripts', 'third_party/unicode'):
        shutil.copytree(ROOT / name, repo / name)
    cli = repo / 'bin/ttest'
    cli.rename(cli.with_suffix('.sh'))
    cli.write_text('#!' + shutil.which('bash') + '\nexec bash "${0}.sh" "$@"\n')
    cli.chmod(0o700)
    shutil.copyfile(ROOT / 'ttest.asd', repo / 'ttest.asd')
    def git(*args):
        return subprocess.check_output(['git', '-C', repo, *args], env=env).strip()
    git('update-ref', 'HEAD', git('commit-tree', git('write-tree'), '-m', 'synthetic catalogue'))
    subprocess.run(['bash', repo / 'bin/ttest', 'site', '--out', root / 'site'], cwd=repo, env=env,
                   stdout=subprocess.DEVNULL, check=True)
    assert (root / 'site/index.html').is_file()
    scan.tree(root / 'site')
    dest = root / 'destination.git'
    git('init', '-q', '--bare', dest)
    tools = root / 'observe'
    tools.mkdir()
    real_git = shutil.which('git')
    wrapper = tools / 'git'
    wrapper.write_text('#!' + shutil.which('bash') + '\nset -eu\nif [[ "$*" == "diff --cached --stat" ]]; then\n'
                       '  "$REAL_GIT" checkout-index --all --prefix="$STAGED/"\nfi\nexec "$REAL_GIT" "$@"\n')
    wrapper.chmod(0o700)
    staged = root / 'pages'
    staged.mkdir()
    result = subprocess.run(['bash', repo / 'scripts/publish-pages.sh', '--allow-dirty', '--remote', dest],
                            cwd=repo, env=dict(env, PATH=str(tools) + ':' + env['PATH'], REAL_GIT=real_git,
                                               STAGED=str(staged)), stdout=subprocess.PIPE, check=True)
    assert b'publish-pages: dry run;' in result.stdout and (staged / 'index.html').is_file()
    assert not git('--git-dir', dest, 'for-each-ref')
    scan.tree(staged)


def unit(root):
    markers = trailers()
    scan = Scan(markers.values())
    lease = root / 'lease'
    lease.mkdir()
    work = root / 'vault'
    work.mkdir()
    LEASE['synthetic_inputs'](root / 'inputs', {k: v.encode() for k, v in markers.items()})
    (root / 'document.json').write_text(json.dumps(CONFIG))
    (root / 'keep').mkdir()
    (root / 'keep/chaos.json').write_text(json.dumps({k: CONFIG[k] for k in WRITERS['CHAOS_KEYS']}))
    child = subprocess.run([sys.executable, '-IB', __file__, 'launcher', root], env=dict(os.environ, NAMESPACE=str(lease)),
                           capture_output=True, timeout=40)
    if child.returncode != 70:
        raise RuntimeError(f'unit launcher exit {child.returncode}; stderr size {len(child.stderr)}')
    failed = DRIVER['CODEC']['inner'](child.stdout)
    assert failed['status'] == 'failed' and failed['reason'] == 'subject' and not child.stderr, 'wrong failure envelope'
    assert failed['inventory']['keys'] and failed['inventory']['runtime'] and failed['inventory']['copied_bytes'] > 0
    assert not any(failed['boot'][k] for k in ('window', 'released', 'attested', 'ready'))
    assert failed['socket_class'] == 'none' and not failed['gate'] and failed['messages'] == {'unknown': 2}
    private = root / 'cadr'
    payload = (private / 'surrogate-output').read_bytes()
    assert set(payload.decode().split()) == {*markers.values(), *strings(CONFIG)}
    assert (private / 'wm-name').read_bytes() == payload and (private / 'usim.log').read_bytes() == payload * 2
    record = DRIVER['outer'](child.stdout, 'state', 'canary',
                             {flow: dict(forwarded=0, drained=0, error=0, empty=0) for flow in LEASE['FLOWS']}, LEASE['TEARDOWN'])
    scan.data(record)
    scan.tree(lease)
    repo, sibling = package(root, record, scan)
    for marker in markers.values():
        for data in (marker.encode(), marker.encode().hex().encode(), base64.b64encode(b'x' + marker.encode())):
            expect_leak(scan.data, data)
    for value in strings(CONFIG):
        expect_leak(scan.data, value.encode())
    sibling.write_text(next(iter(markers.values())))
    subprocess.run(['git', '-C', repo, 'add', sibling.name], check=True)
    expect_leak(scan.archive, repo, record)
    sibling.write_bytes(b'clean')
    subprocess.run(['git', '-C', repo, 'add', sibling.name], check=True)
    dry_run(root, repo, scan)
    print('MC-6 unit: seven marked inputs, failure envelope, archive sibling refused, site and Pages dry run clean')


if __name__ == '__main__':
    if sys.argv[1:] == ['unit']:
        with tempfile.TemporaryDirectory() as directory:
            unit(Path(directory))
    elif len(sys.argv) == 3 and sys.argv[1] == 'launcher':
        sys.exit(unit_launcher(Path(sys.argv[2])))
    else:
        sys.exit(64)
