import hashlib
import importlib.util
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import threading
import time

ROOT = Path(__file__).resolve().parents[1]
SERVE_REFUSAL = 'The scripted serve route requires a lease-local Unix display endpoint'
LEASE_ROOT = Path(f'/tmp/ttest-e2e-displays-{os.getuid()}')
GATE_LOAD, GATE_PSI, GATE_INTERVAL, GATE_LIMIT = 3.5, 5.0, 30, 3 * 3600
WATCHDOG = 600
GIB = 1 << 30
TMP_FLOOR = GIB
LISTEN_HEX_PORT = ':2727'
REPOSITORY_PROTECTED = ['flake.nix', 'flake.lock', 'ttest.asd', 'nix', 'scripts/dev-env', 'tests/supervisor-stop-barrier.c',
                        'scripts/check-common-term-pin.sh', 'subjects/versions.lisp', 'tests/fixtures/serve',
                        'scripts/e2e-legacy.py', 'scripts/legacy-selected.lisp', 'scripts/e2e-supervisor.c',
                        'subjects/ghostty-vt.lisp', 'subjects/tmux-in-xterm.lisp', 'subjects/tmux-in-xterm.conf',
                        'subjects/xterm-102.lisp', 'scripts/e2e-display.sh', 'scripts/e2e-bus.sh', 'src']
STORE_NAME = re.compile(r'/nix/store/[0-9a-z]{32}-[^/]+/.+')
FULL = ['record.json', 'handshake.json', 'wire.rx.bin', 'wire.tx.bin', 'wire.journal', 'pty.out.bin', 'pty.in.bin',
        'client.stderr', 'server.stderr']
R, A, S = ['record.json'], ['aux.stderr'], ['server.stderr']
W = ['wire.rx.bin', 'wire.tx.bin', 'wire.journal']
P = ['pty.out.bin', 'pty.in.bin', 'client.stderr']
C = ['cli.json', 'cli.stdout', 'cli.stderr']
ROLES = {
    'measure-r1': (0, None, FULL), 'measure-r2': (0, None, FULL), 'geom': (0, None, FULL),
    'control:telnet-ok': (0, None, FULL), 'control:supdup-ok': (0, None, FULL),
    'control:foreign': (3, 'foreign-connection', R + P + S + A),
    'control:second': (3, 'second-connection', R + W + P + S),
    'control:squat': (3, 'baseline-not-empty', R + A),
    'control:nodial': (3, 'no-connection', R + P + S),
    'control:noclose': (0, None, FULL),
    'control:flood': (3, 'bound-exceeded', R + W + P + S),
    'control:silent': (0, None, FULL), 'control:late': (0, None, FULL),
    'control:stderr': (0, None, FULL), 'control:echo-late': (0, None, FULL),
    'control:no-timing': (0, None, FULL), 'control:binary': (0, None, FULL), 'control:no-cursor': (0, None, FULL),
    'control:serve-tcp': (2, None, C), 'control:e2e-plink': (2, None, C),
}
CONTROL_MODES = {
    'telnet-ok': 'fixture-telnet:conform', 'supdup-ok': 'fixture-supdup:conform', 'foreign': 'fixture-telnet:foreign-dial',
    'second': 'fixture-telnet:second-dial', 'squat': 'fixture-telnet:squatter', 'nodial': 'fixture-telnet:no-dial',
    'noclose': 'fixture-telnet:ignore-close', 'flood': 'fixture-telnet:flood', 'silent': 'fixture-telnet:silent',
    'late': 'fixture-telnet:late', 'stderr': 'fixture-telnet:stderr-token', 'echo-late': 'fixture-telnet:echo-late',
    'no-timing': 'fixture-telnet:no-timing', 'binary': 'fixture-telnet:binary', 'no-cursor': 'fixture-supdup:no-cursor',
    'serve-tcp': 'cli:serve-tcp', 'e2e-plink': 'cli:e2e-plink',
}
CONTROL_ORDER = ['telnet-ok', 'supdup-ok', 'foreign', 'second', 'squat', 'nodial', 'noclose', 'flood', 'silent', 'late',
                 'stderr', 'echo-late', 'no-timing', 'binary', 'no-cursor', 'serve-tcp', 'e2e-plink']
PILOT_ORDER = [('inetutils-telnet', 'measure-r1'), ('inetutils-telnet', 'measure-r2'), ('plink-telnet', 'measure-r1'),
               ('plink-telnet', 'measure-r2'), ('plink-supdup', 'measure-r1'), ('plink-supdup', 'measure-r2'),
               ('plink-supdup', 'geom')]


def load_module(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def launcher():
    return load_module('serve_pilot_launcher', ROOT / 'scripts/e2e-serve-pilot.py')


def reducer():
    return load_module('serve_pilot_reduce', ROOT / 'scripts/serve-pilot-reduce.py')


def sha256_bytes(data):
    return hashlib.sha256(data).hexdigest()


def sha256_file(path):
    with open(path, 'rb') as stream:
        return hashlib.file_digest(stream, 'sha256').hexdigest()


def write_json(path, value):
    tmp = Path(str(path) + '.partial')
    with open(tmp, 'x') as stream:
        json.dump(value, stream, indent=1, sort_keys=True)
        stream.write('\n')
    os.replace(tmp, path)


def git(checkout, *argv):
    for arg in argv:
        if str(arg).startswith('/'):
            raise AssertionError(f'absolute path handed to git: {arg}')
    return subprocess.run(['git', '-C', str(checkout), *map(str, argv)], capture_output=True, text=True)


def frozen_manifest(checkout, base_tree):
    rows = None
    for name in ('telnet', 'supdup'):
        text = git(checkout, 'show', f'{base_tree}:tests/fixtures/serve/{name}.lisp').stdout
        found = re.findall(r'\("([^"]+)" "([0-9a-f]+)"\)', text)
        if rows is None:
            rows = found
        elif rows != found:
            raise ValueError('the two serve manifests disagree')
    names = [name for name, _ in rows]
    if len(set(names)) != len(names) or not all(re.fullmatch(r'[0-9a-f]{64}', d) for _, d in rows):
        raise ValueError('manifest rows are not unique 64-hex digests')
    repository, store = [], []
    for name, digest in rows:
        if name.startswith('/'):
            if not STORE_NAME.fullmatch(name) or '/../' in name:
                raise ValueError(f'unclassifiable-input {name}')
            store.append((name, digest))
        else:
            if any(part in ('', '.', '..') for part in name.split('/')):
                raise ValueError(f'unclassifiable-input {name}')
            repository.append((name, digest))
    return repository, store


def pathcheck(checkout, base_tree, candidate):
    report = {'base_tree': base_tree, 'candidate': candidate, 'failures': []}
    repository, store = frozen_manifest(checkout, base_tree)
    report['split'] = [len(repository), len(store)]
    c_sources = [line.split('\t')[1] for line in git(checkout, 'ls-tree', base_tree, 'scripts/').stdout.splitlines()
                 if line.endswith('.c')]
    protected = sorted(set(REPOSITORY_PROTECTED) | {name for name, _ in repository} | set(c_sources))
    if git(checkout, 'diff', '--quiet').returncode != 0:
        report['failures'].append('worktree differs from the index')
    untracked = git(checkout, 'ls-files', '--others', '--exclude-standard', '--', *protected).stdout.split()
    if untracked:
        report['failures'].append(f'untracked protected files {untracked}')
    changed = git(checkout, 'diff-tree', '-r', '--no-renames', '--name-only', base_tree, candidate).stdout.split()
    report['changed'] = changed
    hit = [name for name in changed if any(name == p or name.startswith(p + '/') for p in protected)]
    if hit:
        report['failures'].append(f'protected paths changed {hit}')
    objects = {}
    for path in protected:
        a = git(checkout, 'rev-parse', '--verify', '--quiet', f'{base_tree}:{path}').stdout.strip()
        b = git(checkout, 'rev-parse', '--verify', '--quiet', f'{candidate}:{path}').stdout.strip()
        objects[path] = [a, b]
        if a != b:
            report['failures'].append(f'object differs or is one-sided: {path}')
    report['objects'] = objects
    stores = []
    for name, digest in store:
        real = os.path.realpath(name)
        observed = sha256_file(real) if real.startswith('/nix/store/') and Path(real).is_file() else None
        stores.append({'name': name, 'class': 'store', 'expected': digest, 'observed': observed})
        if observed != digest:
            report['failures'].append(f'store input differs: {name}')
    report['store'] = stores
    report['verdict'] = 'pass' if not report['failures'] else 'fail'
    return report


def supply_check(info, expected_path, expected_deriver, realization, build_log=None, closure=()):
    problems = []
    if info.get('path', expected_path) != expected_path:
        problems.append('output path differs from the locked one')
    if 'sgjg6zav' in expected_path or 'sgjg6zav' in info.get('path', ''):
        problems.append('home-manager build is never used')
    signed = any(s.startswith('cache.nixos.org-1:') for s in info.get('signatures', []))
    if realization == 'substituted':
        if not signed:
            problems.append('substituted output without a cache.nixos.org-1 signature')
        if info.get('ultimate'):
            problems.append('substituted output claims to be built locally')
    elif realization == 'built-locally':
        if not info.get('ultimate'):
            problems.append('local build is not ultimate')
        if info.get('deriver') != expected_deriver:
            problems.append('local build deriver is not the locked derivation')
        if not build_log:
            problems.append('local build without a build log')
    else:
        problems.append('unknown realization')
    for item in closure:
        if not (any(s.startswith('cache.nixos.org-1:') for s in item.get('signatures', [])) or item.get('ultimate')):
            problems.append(f'closure path neither signed nor ultimate: {item.get("path")}')
    return problems


def wrapper_spec(path):
    import shlex
    data = Path(path).read_bytes()
    start = data.find(b'makeCWrapper')
    if start < 0:
        return None
    text = data[start:data.find(b'\0', start)].decode()
    words = shlex.split(text.replace('\\\n', ' '), comments=True)
    spec = {'exec': words[1], 'add_flags': [], 'set': [], 'prefix': []}
    k = 2
    while k < len(words):
        word = words[k]
        if word == '--add-flags':
            spec['add_flags'] += shlex.split(words[k + 1])
            k += 2
        elif word == '--set':
            spec['set'].append([words[k + 1], words[k + 2]])
            k += 3
        elif word in ('--prefix', '--prefix-unchecked'):
            spec['prefix'].append([words[k + 1], words[k + 2], words[k + 3], word == '--prefix'])
            k += 4
        else:
            raise ValueError(f'unsupported wrapper flag {word}')
    return spec


def classify(stderr_text, status, timed_out, output_exists, lease_left, process_named):
    lines = [line for line in stderr_text.splitlines() if line.startswith('dispatch: ')]
    passed = any(re.match(r'dispatch: load1=', line) for line in lines)
    gate = lines and re.match(r'dispatch: (acquisition lock busy|load gate: |io gate \(bound )', lines[-1])
    if status == 75 and not timed_out and gate and not passed and not output_exists and not lease_left and not process_named:
        return 'unconsumed'
    return 'consumed'


def role_files(role):
    return ROLES[role][2]


def listing(out):
    files = {}
    for path in sorted(Path(out).rglob('*')):
        if path.is_file() or path.is_symlink():
            files[str(path.relative_to(out))] = {'size': path.lstat().st_size, 'sha256': sha256_file(path)}
    return files


def files_match(role, files):
    required = set(role_files(role))
    present = {name for name in files if not name.startswith('home/')}
    return {'required_present': required <= present, 'nothing_unlisted': present <= required}


def load_record(out):
    path = Path(out) / 'record.json'
    return json.loads(path.read_text()) if path.exists() else None


def sample_ok(sample):
    return not sample['tcp'] and not sample['anomalies']


def session_checks(record, rows=(24, 80)):
    samples = {s['label']: s for s in record.get('inventory', [])}
    teardown = samples.get('teardown')
    port = (record.get('tcp_identity') or {}).get('connected', {}).get('local', [None, None])[1]
    lm = launcher()
    return {
        'baseline_empty': 'baseline' in samples and sample_ok(samples['baseline']),
        'one_listener': 'listening' in samples and len(samples['listening']['tcp']) == 1,
        'three_rows_connected': 'connected' in samples and len(samples['connected']['tcp']) == 3,
        'teardown_clean': teardown is not None and lm.teardown_clean(teardown, port),
        'client_environment': record.get('processes', {}).get('client', {}).get('environ_matches') is True,
        'server_environment': record.get('processes', {}).get('server', {}).get('environ_matches') is True,
        'pty_size': [record.get('pty', {}).get('rows'), record.get('pty', {}).get('cols')] == list(rows),
        'no_survivors': record.get('survivors') == [],
    }


def verdict_of(booking_path, booking_sha, generation, other=None):
    rm = reducer()
    try:
        rm.verdict(booking_path, booking_sha, generation, other)
        return 'evidence-ok'
    except rm.Refused as refused:
        return refused.kind


def note(record, phase, key):
    for item in record['server']['result']['phases']:
        if item['name'] == phase:
            for entry in item['notes']:
                if key in entry:
                    return entry[key]
    return None


def evidence_checks(role, out, booking_path, booking_sha, generation, booking):
    record = load_record(out)
    case = role.split(':', 1)[1] if role.startswith('control:') else role
    checks = {}
    if case in ('serve-tcp', 'e2e-plink'):
        report = json.loads((Path(out) / 'cli.json').read_text())
        stderr = (Path(out) / 'cli.stderr').read_text(errors='replace')
        checks['cli_status_2'] = report['status'] == 2
        checks['refusal_text'] = (SERVE_REFUSAL if case == 'serve-tcp' else 'Unknown E2E adapter :PLINK') in stderr
        checks['namespace_empty'] = bool(report['samples']) and all(sample_ok(s) for s in report['samples'])
        return checks
    if record is None:
        return {'record_present': False}
    if case in ('measure-r1', 'measure-r2', 'geom', 'telnet-ok', 'supdup-ok', 'noclose', 'silent', 'late', 'stderr',
                'echo-late', 'no-timing', 'binary', 'no-cursor'):
        checks.update(session_checks(record, (25, 81) if case == 'geom' else (24, 80)))
        checks['identity_recorded'] = bool(record.get('tcp_identity'))
        checks['seal_bound'] = record.get('h_seal') == sha256_file(Path(out) / 'handshake.json')
    if case in ('telnet-ok', 'supdup-ok'):
        checks['verdict_evidence_ok'] = verdict_of(booking_path, booking_sha, generation) == 'evidence-ok'
    if case == 'foreign':
        failure = record.get('identity_failure') or {}
        checks['client_end_held_by_aux'] = (failure.get('client_end_holders') == [failure.get('aux_pid')]
                                            and 'step 4' in failure.get('detail', ''))
        checks['no_wire'] = not (Path(out) / 'wire.tx.bin').exists()
    if case == 'second':
        tx = (Path(out) / 'wire.tx.bin').read_bytes()
        checks['wire_starts_do_naws'] = tx.startswith(bytes([255, 253, 31]))
        port = record['tcp_identity']['connected']['local'][1]
        client = record['tcp_identity']['connected']['owner_pid']
        second = [s for s in record['inventory'] if s['label'] == 'second-pending']
        checks['second_row_held_by_fixture'] = any(
            row['remote'] == '0100007F:2727' and row['local'] != f'0100007F:{port:04X}'
            and s.get('holders', {}).get(str(row['inode'])) == [client] for s in second for row in s['tcp'])
    if case == 'squat':
        evidence = (record.get('refusal') or {}).get('evidence', {})
        for key in ('aux_guard_ok', 'aux_listener_owned', 'pilot_bound_nothing', 'aux_environment'):
            checks[key] = evidence.get(key) is True
        checks['server_pid_null'] = record['server']['pid'] is None
        teardown = [s for s in record['inventory'] if s['label'] == 'teardown']
        checks['after_aux_stopped_none'] = bool(teardown) and all(
            row['state'] in ('06', '07') and row['inode'] == 0 for row in teardown[-1]['tcp']) and not teardown[-1]['anomalies']
    if case == 'nodial':
        waiting = [s for s in record['inventory'] if s['label'] == 'waiting']
        checks['listener_only_while_waiting'] = bool(waiting) and all(
            len(s['tcp']) == 1 and s['tcp'][0]['state'] == '0A' for s in waiting)
    if case == 'noclose':
        checks['client_forced'] = record.get('client_forced') is True
    if case == 'flood':
        size = (Path(out) / 'wire.rx.bin').stat().st_size
        checks['rx_bound'] = 65536 <= size <= 65536 + 4096
    if case == 'silent':
        checks['verdict_no_client_evidence'] = verdict_of(booking_path, booking_sha, generation) == 'no-client-evidence'
    if case == 'late':
        checks['verdict_no_client_evidence'] = verdict_of(booking_path, booking_sha, generation) == 'no-client-evidence'
        ok_generation = [g for g, e in booking['generations'].items() if e['role'] == 'control:telnet-ok']
        checks['pair_phase_attribution_differs'] = bool(ok_generation) and verdict_of(
            booking_path, booking_sha, generation, ok_generation[0]) == 'phase-attribution-differs'
    if case in ('stderr', 'echo-late'):
        witness = record.get('witness', {})
        flag = 'display-on-stderr' if case == 'stderr' else 'display-after-typing'
        checks['witness_neither'] = witness.get('display') == 'neither'
        checks['witness_flag'] = flag in witness.get('flags', [])
    if case == 'no-timing':
        checks['timing_silent'] = note(record, 'T4', 'timing_mark') == 'silent'
        checks['codec_retired'] = record['server']['result']['codec'].startswith('retired')
    if case == 'binary':
        checks['binary_data'] = note(record, 'T6', 't6_encoding') == 'binary-data'
    if case == 'no-cursor':
        checks['cursor_silent'] = note(record, 'S5', 'cursor_report') == 'silent'
    return checks


def host_listeners():
    rows = []
    for name in ('tcp', 'tcp6'):
        for line in Path(f'/proc/net/{name}').read_text().splitlines()[1:]:
            fields = line.split()
            if fields[3] == '0A':
                rows.append(fields[1])
    return rows


class HostSampler(threading.Thread):
    def __init__(self):
        super().__init__(daemon=True)
        self.samples, self.hits, self.stopped = 0, [], threading.Event()

    def run(self):
        while not self.stopped.is_set():
            rows = host_listeners()
            self.samples += 1
            self.hits += [row for row in rows if row.endswith(LISTEN_HEX_PORT)]
            self.stopped.wait(1)


def gate_sample():
    load = float(Path('/proc/loadavg').read_text().split()[0])
    some = next(line for line in Path('/proc/pressure/cpu').read_text().splitlines() if line.startswith('some '))
    psi = float(dict(word.split('=') for word in some.split()[1:])['avg10'])
    return {'t': time.time(), 'load1': load, 'cpu_some_avg10': psi, 'pass': load < GATE_LOAD and psi < GATE_PSI}


def load_gate(log, limit=GATE_LIMIT, interval=GATE_INTERVAL, sample=gate_sample, sleep=time.sleep):
    samples, end = [], time.monotonic() + limit
    while True:
        samples.append(sample())
        log(samples[-1])
        if len(samples) >= 2 and samples[-1]['pass'] and samples[-2]['pass']:
            return samples, True
        if time.monotonic() > end:
            return samples, False
        sleep(interval)


def space_ok(free=lambda path: shutil.disk_usage(path).free):
    stats = {path: free(path) for path in ('/', '/home', '/tmp')}
    return stats, stats['/'] >= 25e9 and stats['/home'] >= 25e9 and stats['/tmp'] > TMP_FLOOR


def pre_launch(log, space=space_ok, gate=load_gate):
    before, ok = space()
    if not ok:
        raise SystemExit(f'refused: space {before}')
    samples, passed = gate(log)
    if not passed:
        raise SystemExit('refused: load gate did not pass within 3 h (generation not consumed)')
    after, ok = space()
    if not ok:
        raise SystemExit(f'refused: space after the load gate {after} (generation not consumed)')
    return before, after


def ancestors():
    chain, pid = set(), os.getpid()
    while pid > 1:
        chain.add(pid)
        pid = int(Path(f'/proc/{pid}/stat').read_text().rsplit(')', 1)[1].split()[1])
    return chain


def processes_naming(text):
    found, mine = [], ancestors()
    for entry in Path('/proc').iterdir():
        if entry.name.isdecimal() and int(entry.name) not in mine:
            try:
                if text.encode() in (entry / 'cmdline').read_bytes():
                    found.append(int(entry.name))
            except OSError:
                pass
    return found


def lease_dirs():
    return sorted(p.name for p in LEASE_ROOT.glob('job-*')) if LEASE_ROOT.exists() else []


def generation(booking_path, generation_name):
    booking_bytes = Path(booking_path).read_bytes()
    booking_sha = sha256_bytes(booking_bytes)
    booking = json.loads(booking_bytes)
    entry = booking['generations'][generation_name]
    run_dir = Path(entry['out']).parent
    for key in ('NAMESPACE', 'TTEST_DISPATCH_PID', 'TTEST_DISPATCH_DIR_FD'):
        if key in os.environ:
            raise SystemExit(f'refused: {key} is set; the driver runs outside any lease')
    checkout = booking['checkout']
    if git(checkout, 'write-tree').stdout.strip() != booking['tree'] or git(checkout, 'diff', '--quiet').returncode:
        raise SystemExit('refused: the checkout is not the booked tree')
    check = pathcheck(checkout, booking['base_tree'], booking['tree'])
    if check['verdict'] != 'pass':
        raise SystemExit(f'refused: pathcheck failed {check["failures"]}')
    run_dir.parent.mkdir(parents=True, exist_ok=True)
    gate_log = []
    space, space_after_gate = pre_launch(gate_log.append)
    passed = True
    run_dir.mkdir(mode=0o700)
    cache = Path(entry['cache'])
    cache.mkdir(mode=0o700)
    if Path(entry['out']).exists():
        raise SystemExit('refused: output exists')
    pins_before = sha256_file(booking['pins_path'])
    leases_before = lease_dirs()
    sampler = HostSampler()
    sampler.start()
    verb = 'cli' if entry['mode'].startswith('cli:') else 'run'
    env = {k: v for k, v in os.environ.items() if k not in ('DISPLAY', 'WAYLAND_DISPLAY', 'XAUTHORITY')}
    env.update(TTEST_CORE='', CL_SOURCE_REGISTRY=checkout + '/', XDG_CACHE_HOME=str(cache))
    argv = ['agent-job', '--', 'scripts/dev-env', '--', 'python3', '-I', 'scripts/e2e-dispatch.py', '--runners', '1', '--',
            'ttest-e2e-netns', '--', 'python3', '-I', '-B', 'scripts/e2e-serve-pilot.py', verb, booking_path, booking_sha,
            generation_name]
    started = time.time()
    launched = time.monotonic()
    stderr_path = run_dir / 'dispatch.stderr'
    timed_out = False
    with open(stderr_path, 'xb') as stderr_file:
        process = subprocess.Popen(argv, cwd=checkout, env=env, stdin=subprocess.DEVNULL, stdout=stderr_file,
                                   stderr=subprocess.PIPE)
        pass_seen_at = None
        collected = bytearray()
        os.set_blocking(process.stderr.fileno(), False)
        while process.poll() is None:
            try:
                chunk = process.stderr.read() or b''
            except BlockingIOError:
                chunk = b''
            if chunk:
                collected += chunk
                stderr_file.write(chunk)
                stderr_file.flush()
            if pass_seen_at is None and re.search(rb'^dispatch: load1=', bytes(collected), re.M):
                pass_seen_at = time.monotonic()
            over = (time.monotonic() - pass_seen_at > WATCHDOG) if pass_seen_at else (time.monotonic() - launched > GATE_LIMIT)
            if over and not timed_out:
                timed_out = True
                process.terminate()
                try:
                    process.wait(30)
                except subprocess.TimeoutExpired:
                    process.kill()
            time.sleep(0.2)
        rest = process.stderr.read() or b''
        collected += rest
        stderr_file.write(rest)
    status = process.returncode
    sampler.stopped.set()
    sampler.join()
    pins_after = sha256_file(booking['pins_path'])
    time.sleep(1)
    out = Path(entry['out'])
    leftover = [d for d in lease_dirs() if d not in leases_before]
    named = processes_naming(generation_name)
    files = listing(out) if out.exists() else {}
    role = entry['role']
    expected_exit, expected_refusal, _ = ROLES[role]
    record = load_record(out) if out.exists() else None
    refusal = (record or {}).get('refusal')
    checks = {
        'gates_passed': passed, 'host_no_listener': not sampler.hits and sampler.samples > 0,
        'no_process': not named, 'no_lease_dir': not leftover, 'no_listener': not any(r.endswith(LISTEN_HEX_PORT) for r in host_listeners()),
        'cache_fresh': True, 'output_exclusive': out.exists(),
        'pins_match_booking': pins_before == pins_after == booking['pins_sha256'], 'pins_stable': pins_before == pins_after,
        'exit_expected': status == expected_exit and not timed_out,
        'refusal_expected': (refusal or {}).get('class') == expected_refusal if not role.endswith(('serve-tcp', 'e2e-plink')) else True,
    }
    matched = files_match(role, files)
    checks['files_match_role'] = all(matched.values())
    home_files = sorted(name[5:] for name in files if name.startswith('home/'))
    checks['home_files_recorded'] = record is None or record.get('home_files', []) == home_files
    if out.exists():
        try:
            checks.update(evidence_checks(role, out, booking_path, booking_sha, generation_name, booking))
        except (OSError, KeyError, ValueError, TypeError) as error:
            checks['evidence_readable'] = False
            checks['evidence_error'] = False
            gate_log.append({'evidence_error': repr(error)})
    outer = {
        'schema': 'h4a-outer/1', 'booking_sha256': booking_sha, 'generation': generation_name, 'mode': entry['mode'],
        'role': role, 'out': entry['out'], 'tree': booking['tree'], 'pathcheck': check['verdict'],
        'gate_samples': gate_log, 'space': space, 'space_after_gate': space_after_gate, 'dispatcher_exit': status, 'timed_out': timed_out,
        'dispatch_stderr_sha256': sha256_file(stderr_path),
        'launch': classify(collected.decode(errors='replace'), status, timed_out, out.exists(), bool(leftover), bool(named)),
        'host_samples': sampler.samples, 'host_hits': sampler.hits, 'expected_exit': expected_exit,
        'expected_refusal': expected_refusal, 'required': role_files(role), 'listing': files, 'files': matched,
        'pins_sha256_before': pins_before, 'pins_sha256_after': pins_after, 'checks': checks,
        'started': started, 'ended': time.time(),
    }
    outer['ok'] = all(value is True for value in checks.values())
    write_json(run_dir / 'outer.json', outer)
    print(json.dumps({'generation': generation_name, 'ok': outer['ok'], 'exit': status, 'launch': outer['launch'],
                      'failed': sorted(k for k, v in checks.items() if v is not True)}))
    return 0 if outer['ok'] else 1


def client_pins(plink_root, inetutils_root, supply):
    entries = {}
    for name, root, binary in (('plink', plink_root, 'bin/plink'), ('inetutils-telnet', inetutils_root, 'bin/telnet')):
        store = os.path.realpath(root)
        info = supply[name]
        locked = info.get('locked_out')
        if not locked or store != locked:
            raise SystemExit(f'{name}: GC root {root} resolves to {store}, not the locked output {locked}')
        problems = supply_check({**info, 'path': store}, locked, info['locked_drv'], info['realization'],
                                build_log=info.get('build_log'))
        if problems:
            raise SystemExit(f'{name}: supply refused: {"; ".join(problems)}')
        entries[name] = {'class': 'store', 'program': 'plink' if name == 'plink' else 'inetutils-telnet',
                         'store': store, 'file': f'{store}/{binary}', 'exe': f'{store}/{binary}',
                         'sha256': sha256_file(f'{store}/{binary}'), 'exe_sha256': sha256_file(f'{store}/{binary}'),
                         'gcroot': root, 'deriver': info['deriver'], 'locked_drv': info['locked_drv'],
                         'narHash': info['narHash'], 'realization': info['realization']}
    return entries


def make_pins(path, checkout, tree, sbcl, python, plink_root, inetutils_root, supply):
    entries = client_pins(plink_root, inetutils_root, supply)
    spec = wrapper_spec(sbcl)
    entries['sbcl'] = {'class': 'store', 'program': 'sbcl', 'store': str(Path(sbcl).parents[1]), 'file': sbcl,
                       'exe': spec['exec'], 'sha256': sha256_file(sbcl), 'exe_sha256': sha256_file(spec['exec']),
                       'gcroot': None, 'wrapper': spec}
    entries['fixture-python'] = {'class': 'store', 'program': 'python3', 'store': str(Path(python).parents[1]),
                                 'file': python, 'exe': python, 'sha256': sha256_file(python),
                                 'exe_sha256': sha256_file(python), 'gcroot': None}
    peer = launcher().REPOSITORY_ROLES['fixture-peer']
    blob = git(checkout, 'rev-parse', f'{tree}:{peer}').stdout.strip()
    entries['fixture-peer'] = {'class': 'repository', 'path': peer, 'tree': tree, 'blob': blob,
                               'sha256': sha256_file(Path(checkout) / peer)}
    write_json(path, {'schema': 'h4a-pins/1', 'entries': entries})


def blob_sha256(checkout, tree, path):
    blob = subprocess.run(['git', '-C', str(checkout), 'cat-file', 'blob', f'{tree}:{path}'], capture_output=True, check=True)
    return sha256_bytes(blob.stdout)


def make_booking(path, checkout, base_commit, bundle, pins_path):
    lm = launcher()
    tree = git(checkout, 'write-tree').stdout.strip()
    base_tree = git(checkout, 'rev-parse', f'{base_commit}^{{tree}}').stdout.strip()
    check = pathcheck(checkout, base_tree, tree)
    if check['verdict'] != 'pass':
        raise SystemExit(f'pathcheck failed: {check["failures"]}')
    check_path = Path(bundle) / f'pathcheck-{tree[:8]}.json'
    write_json(check_path, check)
    pins_bytes = Path(pins_path).read_bytes()
    entries = json.loads(pins_bytes)['entries']
    prefix = f'h4a-{tree[:8]}'
    rows = [(f'{prefix}-ctl-{case}', CONTROL_MODES[case], f'control:{case}') for case in CONTROL_ORDER]
    rows += [(f'{prefix}-{mode}-{"geom" if role == "geom" else role[-2:]}', mode, role) for mode, role in PILOT_ORDER]
    generations = {}
    for name, mode, role in rows:
        programs = [{'name': n, 'entry_sha256': lm.canonical_sha256(entries[n]), 'sha256': entries[n]['sha256']}
                    for n in lm.programs_for(mode)]
        generations[name] = {'mode': mode, 'role': role, 'out': str(Path(bundle) / name / 'output'),
                             'cache': str(Path(bundle) / name / 'cache'), 'programs': programs}
    write_json(path, {'schema': 'h4a-booking/1', 'checkout': checkout, 'base_commit': base_commit,
                      'base_tree': base_tree, 'tree': tree, 'pathcheck_sha256': sha256_file(check_path),
                      'stimulus': {'server': blob_sha256(checkout, tree, 'scripts/serve-pilot.lisp'),
                                   'launcher': blob_sha256(checkout, tree, 'scripts/e2e-serve-pilot.py')},
                      'pins_path': str(pins_path), 'pins_sha256': sha256_bytes(pins_bytes), 'watchdog': WATCHDOG,
                      'order': [row[0] for row in rows], 'generations': generations})


def main(argv):
    if argv[:1] == ['pathcheck'] and len(argv) == 4:
        report = pathcheck(*argv[1:])
        print(json.dumps(report, indent=1, sort_keys=True))
        return 0 if report['verdict'] == 'pass' else 1
    if argv[:1] == ['generation'] and len(argv) == 3:
        return generation(*argv[1:])
    if argv[:1] == ['pins'] and len(argv) == 9:
        make_pins(*argv[1:8], json.loads(Path(argv[8]).read_text()))
        return 0
    if argv[:1] == ['booking'] and len(argv) == 6:
        make_booking(*argv[1:])
        return 0
    print('usage: serve-pilot-driver.py pathcheck CHECKOUT BASE_TREE CANDIDATE | generation BOOKING G | '
          'pins OUT CHECKOUT TREE SBCL PYTHON PLINK_ROOT INETUTILS_ROOT SUPPLY_JSON | booking OUT CHECKOUT BASE BUNDLE PINS',
          file=sys.stderr)
    return 2


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
