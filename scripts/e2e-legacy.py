import argparse
import hashlib
import json
import os
import re
from pathlib import Path
import secrets
import shutil
import subprocess
import sys
import time

ROOT = Path(__file__).resolve().parents[1]
ROLES = {'ghostty-vt': 'library', 'tmux-in-xterm': 'multiplexer'}
PHASES = ('blank', 'marker', 'restore')


def require(condition, message):
    if not condition:
        raise ValueError(message)


def digest(path):
    with path.open('rb') as stream:
        return hashlib.file_digest(stream, 'sha256').hexdigest()


def pinned(path):
    path = Path(path).resolve(strict=True)
    require(path.is_relative_to('/nix/store'), f'non-store program or library: {path}')
    return str(path)


def policy(route):
    files = ['scripts/e2e-legacy.py', 'scripts/legacy-selected.lisp', 'scripts/e2e-dispatch.py',
             'scripts/e2e-supervisor.c', 'ttest.asd', 'flake.lock', f'subjects/{route}.lisp']
    files.extend(str(path.relative_to(ROOT)) for path in sorted((ROOT / 'src').rglob('*.lisp')))
    programs = {'sbcl': pinned(shutil.which('sbcl'))}
    if route == 'ghostty-vt':
        programs['library'] = pinned(os.environ['TTEST_LIBGHOSTTY_VT'])
    else:
        for name in ('tmux', 'xterm', 'xvfb-run'):
            programs[name] = pinned(shutil.which(name))
        programs['fontconfig'] = pinned(os.environ['TTEST_E2E_FONTCONFIG'])
        files += ['subjects/tmux-in-xterm.conf', 'subjects/xterm-102.lisp', 'scripts/e2e-display.sh', 'scripts/e2e-bus.sh']
    return {'version': 1, 'route': route, 'role': ROLES[route], 'geometry': [24, 80],
            'programs': programs, 'sources': {name: digest(ROOT / name) for name in files}}


def fingerprint(value):
    return hashlib.sha256(json.dumps(value, sort_keys=True, separators=(',', ':')).encode()).hexdigest()


def check_message(message, route, generation, marker, phase, pid):
    row, col = (4, 3 + len(marker)) if phase == 'marker' else (1, 1)
    expected = dict(generation=generation, phase=phase, pid=pid, geometry=[24, 80],
                    reply=list(f'\x1b[{row};{col}R'.encode()),
                    observer='library-grid' if route == 'ghostty-vt' else 'tty')
    expected['rows'] = [''] * 24 if route == 'ghostty-vt' else []
    expected['cursor'] = [row, col] if route == 'ghostty-vt' else []
    if phase == 'marker' and route == 'ghostty-vt':
        expected['rows'][3] = '  ' + marker
    require(expected == message, f'{phase}: identity, geometry or exact IO differs')


def query(argv):
    return subprocess.check_output(argv, text=True, timeout=3)


def check_pane(tmux, pid, phase, marker):
    measured = query([*tmux, 'list-panes', '-a', '-F', '#{session_name} #{pane_id} #{pane_pid} #{pane_width} #{pane_height} #{pid}'])
    fields = measured.rstrip('\n').split(' ')
    require(len(fields) == 6 and fields[:5] == ['probe', '%0', str(pid), '80', '24'], 'wrong tmux pane or owner')
    rows = query([*tmux, 'capture-pane', '-p', '-t', '%0']).splitlines()
    expected = [''] * 24
    if phase == 'marker':
        expected[3] = '  ' + marker
    require(rows == expected, f'{phase}: wrong tmux screen')
    return int(fields[5]), rows


def wait_message(process, path, seconds):
    deadline = time.monotonic() + seconds
    while not path.exists():
        require(process.poll() is None, 'child exited before ' + path.name)
        require(time.monotonic() < deadline, 'timeout at ' + path.name)
        time.sleep(.025)
    return json.loads(path.read_text())


def run(args):
    work = args.work
    if args.route == 'tmux-in-xterm' and not args.inside:
        work.mkdir(mode=0o700)
        display = ROOT / 'scripts/e2e-display.sh'
        subprocess.run(['bash', str(display), str(work / 'display'), '310', '319', os.environ['TTEST_E2E_FONTCONFIG'],
                           '--', sys.executable, '-I', __file__, '--inside', args.route, str(work), args.standard, args.case], check=True)
        number = (work / 'display/display').read_text().strip()
        require(re.fullmatch(r':31[0-9]', number) and not Path(f'/tmp/.X{number[1:]}-lock').exists()
                and not Path(f'/tmp/.X11-unix/X{number[1:]}').exists(), 'display survived teardown')
        finalize(work / 'selected', args)
        return
    if args.inside:
        require(args.route == 'tmux-in-xterm' and re.fullmatch(r':31[0-9]', os.environ['DISPLAY'])
                and (work / 'display/display').read_text().strip() == os.environ['DISPLAY']
                and Path(os.environ['XAUTHORITY']) == work / 'display/runtime/server.auth',
                'missing owned display')
    else:
        require('DISPLAY' not in os.environ, 'unexpected display for library')
        work.mkdir(mode=0o700)
    out = work / 'selected'
    out.mkdir(mode=0o700)
    data = policy(args.route)
    generation, marker = secrets.token_hex(16), secrets.token_hex(8)
    pins = data['programs']
    tail = [str(out), args.route, args.standard, args.case, generation, marker, fingerprint(data), *args.position]
    runner = [pins['sbcl'], '--script', 'scripts/legacy-selected.lisp']
    child = [*runner, 'run', *tail]
    tmux = None
    socket = Path(os.environ['NAMESPACE']) / 'selected.sock'
    if args.inside:
        require(not socket.exists(), 'session socket already exists')
        tmux = [pins['tmux'], '-S', str(socket)]
        resources, = re.findall(r':xrm \(([^()]*)\)', (ROOT / 'subjects/xterm-102.lisp').read_text())
        xrm = [arg for value in re.findall(r'"([^"]+)"', resources) for arg in ('-xrm', value)]
        child = [pins['xterm'], *xrm, '-geometry', '80x24', '-e', *tmux, '-f', str(ROOT / 'subjects/tmux-in-xterm.conf'),
                 'new-session', '-s', 'probe', *child]
    messages = []
    owners = set()
    env = dict(os.environ)
    for key in ('TMUX', 'TMUX_PANE', 'TTEST_CAPTURE_CMD', 'TTEST_CORE'):
        env.pop(key, None)
    if not tmux:
        for key, name in [('HOME', 'home'), ('XDG_CONFIG_HOME', 'config')]:
            private = work / name
            private.mkdir(mode=0o700)
            env[key] = str(private)
    proc = subprocess.Popen(child, env=env, stdin=subprocess.DEVNULL, start_new_session=True)
    try:
        for phase in PHASES:
            message = wait_message(proc, out / f'{phase}.json', 120 if not messages else 15)
            pid = message['pid'] if tmux else proc.pid
            check_message(message, args.route, generation, marker, phase, pid)
            if tmux:
                server, rows = check_pane(tmux, pid, phase, marker)
                client = int(query([*tmux, 'list-clients', '-F', '#{client_pid}']))
                ppid = Path(f'/proc/{client}/stat').read_text().rsplit(')', 1)[1].split()[1]
                require(int(ppid) == proc.pid, 'tmux client not owned by launched xterm')
                observed = {pid, client, server, proc.pid}
                require(not owners or owners == observed, 'session changed during calibration')
                owners = observed
            else:
                maps = Path(f'/proc/{pid}/maps').read_text().splitlines()
                require(any(line.split()[-1] == pins['library'] for line in maps), 'wrong mapped library')
                owners = {pid}
            messages.append(dict(child=message, host=(dict(pane='%0', server=server, client=client, window_owner=proc.pid, rows=rows)
                                                      if tmux else dict(mapped=pins['library'], process=proc.pid))))
            (out / f'{phase}.ack').touch(exist_ok=False)
        require(proc.wait(timeout=180) == 0, 'selected process failed')
        deadline = time.monotonic() + 5
        while any(Path(f'/proc/{pid}').exists() for pid in owners):
            require(time.monotonic() < deadline, 'selected process tree survived exit')
            time.sleep(.025)
        if socket.exists():
            import socket as unix
            with unix.socket(unix.AF_UNIX) as probe:
                import errno
                require(probe.connect_ex(str(socket)) == errno.ECONNREFUSED, 'tmux server survived exit')
            socket.unlink()
        require(data == policy(args.route), 'policy changed during acquisition')
        completed = json.loads((out / 'finished.json').read_text())
        require(completed == dict(generation=generation, case=args.case, pid=pid, shard=digest(out / 'run.lisp')),
                'runner did not close the selected transport')
        evidence = dict(policy=data, generation=generation, marker=marker, selection=[args.standard, args.case],
                        phases=messages, cleanup={'exited': sorted(owners), 'socket_absent': not socket.exists()},
                        shard_sha256=digest(out / 'run.lisp'))
        validate(evidence, data, generation, marker, args.standard, args.case, digest(out / 'run.lisp'))
        (out / 'admission.json').write_text(json.dumps(evidence, sort_keys=True) + '\n')
        if not tmux:
            finalize(out, args)
    finally:
        if proc.poll() is None:
            proc.terminate()
            proc.wait(timeout=5)


def finalize(out, args):
    data = policy(args.route)
    receipt = json.loads((out / 'admission.json').read_text())
    tail = [str(out), args.route, args.standard, args.case, receipt['generation'], receipt['marker'], fingerprint(data),
            *args.position]
    subprocess.run([data['programs']['sbcl'], '--script', 'scripts/legacy-selected.lisp', 'finish', *tail],
                   check=True, timeout=60)


def roster(args):
    require(args.route == 'ghostty-vt' and args.out and args.out.is_absolute(),
            'roster acquisition needs the library route and an absolute --out')
    work = args.work
    work.mkdir(mode=0o700)
    sbcl = pinned(shutil.which('sbcl'))
    plan = work / 'plan.lisp'
    subprocess.run([sbcl, '--script', 'scripts/legacy-selected.lisp', 'plan', str(plan), args.route, args.standard,
                    *args.case], check=True, timeout=300)
    data = json.loads(Path(f'{plan}.json').read_text())
    require(data['route'] == args.route and data['standard'] == args.standard
            and set(args.case) <= {case['id'] for case in data['cases']}, 'roster plan differs from the selection')
    instances = work / 'instances'
    instances.mkdir(mode=0o700)
    for replay in (1, 2):
        (instances / str(replay)).mkdir(mode=0o700)
        completed = {}
        for ordinal, case in enumerate(data['cases'], 1):
            require(all(name in completed for name in case['assumes']), 'prerequisite not completed first')
            directory = instances / str(replay) / str(ordinal)
            run(argparse.Namespace(route=args.route, work=directory, standard=args.standard, case=case['id'], inside=False,
                                   position=[str(plan), str(replay), str(ordinal),
                                             *(str(completed[name]) for name in case['assumes'])]))
            completed[case['id']] = directory / 'selected'
    subprocess.run([sbcl, '--script', 'scripts/legacy-selected.lisp', 'publish', str(work), str(args.out)],
                   check=True, timeout=900)


def validate(record, expected_policy, generation, marker, standard, selected, shard):
    route = expected_policy['route']
    require(expected_policy['version'] == 1 and expected_policy['role'] == ROLES[route], 'wrong policy or role')
    require(record['policy'] == expected_policy and record['generation'] == generation
            and record['marker'] == marker and re.fullmatch('[0-9a-f]{32}', generation)
            and re.fullmatch('[0-9a-f]{16}', marker), 'wrong generation, policy or challenge')
    require(record['selection'] == [standard, selected] and record['shard_sha256'] == shard, 'wrong selected shard')
    require(len(record['phases']) == len(PHASES), 'incomplete calibration')
    pid = record['phases'][0]['child']['pid']
    owners = None
    for phase, pair in zip(PHASES, record['phases'], strict=True):
        check_message(pair['child'], route, generation, marker, phase, pid)
        host = pair['host']
        if route == 'ghostty-vt':
            require(host == {'mapped': expected_policy['programs']['library'], 'process': pid}, 'wrong library process')
            observed = [pid]
        else:
            observed = [pid, host['server'], host['client'], host['window_owner']]
            rows = [''] * 24
            if phase == 'marker':
                rows[3] = '  ' + marker
            require(host['pane'] == '%0' and host['rows'] == rows and len(set(observed)) == 4, 'wrong pane state')
        require(all(type(value) is int and value > 1 for value in observed), 'invalid process identity')
        require(owners is None or owners == observed, 'process changed between observations')
        owners = observed
    require(record['cleanup'] == {'exited': sorted(owners), 'socket_absent': True}, 'incomplete cleanup')


def verify_file(directory, route, standard, selected, generation, marker, expected_fingerprint):
    directory = Path(directory)
    data = policy(route)
    require(fingerprint(data) == expected_fingerprint, 'policy fingerprint changed')
    validate(json.loads((directory / 'admission.json').read_text()), data, generation, marker, standard,
             selected, digest(directory / 'run.lisp'))

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--inside', action='store_true', help=argparse.SUPPRESS)
    parser.add_argument('--roster', action='store_true')
    parser.add_argument('--out', type=Path)
    parser.add_argument('route', choices=ROLES)
    parser.add_argument('work', type=Path)
    parser.add_argument('standard')
    parser.add_argument('case', nargs='+')
    args = parser.parse_args()
    os.chdir(ROOT)
    subprocess.run([sys.executable, '-I', 'scripts/e2e-dispatch.py', '--check'], check=True)
    require(args.work.is_absolute(), 'use a fresh absolute work path')
    if args.roster:
        roster(args)
    else:
        require(len(args.case) == 1 and args.out is None, 'a standalone acquisition selects one case')
        args.case, args.position = args.case[0], []
        run(args)


if __name__ == '__main__':
    if sys.argv[1:2] == ['verify']:
        verify_file(*sys.argv[2:])
    else:
        main()
