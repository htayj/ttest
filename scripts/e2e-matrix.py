#!/usr/bin/env python3
import argparse
import collections
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import time


ROOT = Path(__file__).resolve().parents[1]
CGROUP = Path('/sys/fs/cgroup')
MIB = 1024**2
FLOOR = 4 * 1024 * MIB
POLL = 0.2
DISPATCH = ROOT / 'scripts/e2e-dispatch.py'


def write_json(path, value):
    path.write_text(json.dumps(value, indent=2) + '\n')


def read_fields(path):
    return dict(line.split()[:2] for line in path.read_text().splitlines())


def host_memory():
    psi = read_fields(Path('/proc/pressure/memory'))['full']
    return int(read_fields(Path('/proc/meminfo'))['MemAvailable:']) * 1024, float(psi.split('=')[1])


def scope_path():
    entry = next(line for line in Path('/proc/self/cgroup').read_text().splitlines() if line.startswith('0::/'))
    path = CGROUP / entry[4:]
    if path.parent.name != 'agentjobs.slice':
        raise RuntimeError('worker is not directly bounded by agent-job')
    return path


def worker(directory, argv):
    subprocess.run(['python3', '-I', str(DISPATCH), '--check'], check=True)
    scope = scope_path()
    (directory / 'scope').write_text(str(scope))
    start = time.monotonic()
    peak_resident = 0
    with subprocess.Popen([str(ROOT / 'bin/ttest'), 'e2e', '--display-base', os.environ['TTEST_E2E_DISPLAY_MIN'],
                           '--out', str(directory / 'run.lisp'), *argv]) as process:
        while True:
            stat = read_fields(scope / 'memory.stat')
            peak_resident = max(peak_resident, int(stat['anon']) + int(stat['file_mapped']) + int(stat['shmem']))
            try:
                status = process.wait(timeout=POLL)
            except subprocess.TimeoutExpired:
                continue
            break
    write_json(directory / 'execution.json', {
        'seconds': time.monotonic() - start, 'exit': status, 'peak_resident_sample_bytes': peak_resident,
        'peak_cgroup_bytes': int((scope / 'memory.peak').read_text()),
        'memory_events': {key: int(value) for key, value in read_fields(scope / 'memory.events').items()},
    })
    return status if status >= 0 else 128 - status


def load_manifest(path):
    entries = json.loads(path.read_text())
    if not isinstance(entries, list) or not entries:
        raise ValueError('manifest must contain a nonempty list of jobs')
    seen = set()
    jobs = []
    for entry in entries:
        if type(entry.get('runners', 1)) is not int or entry.get('runners', 1) != 1:
            raise ValueError('acquisition requires exactly one runner')
        label = entry['id']
        if not re.fullmatch(r'[a-zA-Z0-9][a-zA-Z0-9_.-]*', label) or label in seen:
            raise ValueError(f'invalid or duplicate job id: {label!r}')
        seen.add(label)
        argv = []
        for key in ('terminal', 'subject', 'standard'):
            value = entry[key]
            if not re.fullmatch(r'[a-zA-Z0-9][a-zA-Z0-9_.-]*', value):
                raise ValueError(f'{label}: invalid {key}')
            argv.extend(('--' + key, value))
        if entry.get('include_draft', False):
            argv.append('--include-draft')
        if 'max_level' in entry:
            argv.extend(('--max-level', str(entry['max_level'])))
        if 'watchdog' in entry:
            watchdog = entry['watchdog']
            if type(watchdog) is not int or watchdog <= 0:
                raise ValueError(f'{label}: watchdog must be a positive whole number of seconds')
            argv.extend(('--watchdog', str(watchdog)))
        cases = entry['cases']
        if not isinstance(cases, list) or not cases or len(set(cases)) != len(cases):
            raise ValueError(f'{label}: cases must be a nonempty list of unique ids')
        for case in cases:
            if not isinstance(case, str) or not case or case.startswith('-'):
                raise ValueError(f'{label}: invalid case id')
            argv.extend(('--case', case))
        jobs.append((label, argv))
    return jobs


def remaining_reservation(directory, budget):
    try:
        current = int((Path((directory / 'scope').read_text()) / 'memory.current').read_text())
    except (OSError, ValueError):
        current = 0
    return max(0, budget - current)


def without_display(environment):
    return {key: value for key, value in environment.items()
            if key not in ('DISPLAY', 'WAYLAND_DISPLAY', 'SWAYSOCK', 'DBUS_SESSION_BUS_ADDRESS', 'XAUTHORITY')}


def matrix_environment(dev_shell):
    if dev_shell is None:
        command = [str(ROOT / 'scripts/dev-env'), '--']
    else:
        command = ['nix', 'develop', '--offline', str(dev_shell), '-c']
    raw = subprocess.check_output([*command, 'env', '-0'], cwd=ROOT, env=without_display(os.environ))
    return without_display(dict(os.fsdecode(entry).split('=', 1) for entry in raw.split(b'\0') if entry))


def run_matrix(args, jobs):
    args.out.mkdir(parents=True)
    args.cache.mkdir(parents=True, exist_ok=True)
    worker_env = matrix_environment(args.dev_shell)
    pending = collections.deque(jobs)
    running = {}
    completed = []
    budget = args.memory_max * MIB
    start = time.monotonic()
    wait_seconds = 0.0
    pressure_violation = False
    interrupted = False
    with (args.out / 'pressure.ndjson').open('w', buffering=1) as samples:
        while pending or running:
            try:
                now = time.monotonic()
                available, psi = host_memory()
                active = [label for _, label, _ in running.values()]
                pressure = available < FLOOR or psi > 5
                pressure_violation |= bool(active) and pressure
                samples.write(json.dumps({'seconds': now - start, 'available_bytes': available,
                                          'full_avg10': psi, 'active': active}) + '\n')
                for slot, (process, label, directory) in list(running.items()):
                    status = process.poll()
                    if status is not None:
                        completed.append({'id': label, 'slot': slot + 1, 'exit': status})
                        del running[slot]
                        print(f'{label}: exit {status}', flush=True)
                reservation = sum(remaining_reservation(directory, budget) for _, _, directory in running.values())
                for slot in range(args.runners):
                    if not pending or pressure or available - reservation - budget < FLOOR:
                        break
                    if slot in running:
                        continue
                    label, argv = pending[0]
                    slot_root = args.out / f'runner-{slot + 1}'
                    directory = slot_root / label
                    directory.mkdir(parents=True)
                    cache = args.cache / slot_root.name
                    cache.mkdir(exist_ok=True)
                    env = dict(worker_env, XDG_CACHE_HOME=str(cache))
                    command = ['ttest-e2e-supervisor', '--parent', str(os.getpid()), '--',
                               'agent-job', '--memory-high', f'{args.memory_high}M', '--memory-max',
                               f'{args.memory_max}M', '--swap-max', '0', '--',
                               'python3', '-I', str(DISPATCH), '--runners', '1', '--',
                               'python3', '-I', __file__, '_worker', str(directory), *argv]
                    with (directory / 'tool.log').open('w') as log:
                        process = subprocess.Popen(command, cwd=ROOT, env=env, stdin=subprocess.DEVNULL,
                                                   stdout=log, stderr=subprocess.STDOUT, start_new_session=True)
                    running[slot] = process, label, directory
                    pending.popleft()
                    reservation += budget
                if pending or running:
                    waiting = bool(pending) and not running
                    time.sleep(POLL)
                    if waiting:
                        wait_seconds += time.monotonic() - now
            except KeyboardInterrupt:
                pending.clear()
                interrupted = True
    write_json(args.out / 'matrix.json', {'seconds': time.monotonic() - start, 'guard_seconds': wait_seconds,
                                         'active_pressure_violation': pressure_violation,
                                         'interrupted': interrupted, 'jobs': completed})
    return int(interrupted or pressure_violation or any(job['exit'] for job in completed))


def main():
    if sys.argv[1:2] == ['_worker']:
        return worker(Path(sys.argv[2]), sys.argv[3:])
    parser = argparse.ArgumentParser(description='Run explicit cold e2e rosters in isolated agent-job scopes.')
    parser.add_argument('manifest', type=Path, help='JSON list of {id, terminal, subject, standard, cases, include_draft?, max_level?, watchdog?}')
    parser.add_argument('--out', type=lambda value: Path(value).resolve(), required=True, help='fresh output directory')
    parser.add_argument('--cache', type=lambda value: Path(value).resolve(), required=True, help='private cache root')
    parser.add_argument('--dev-shell', type=lambda value: Path(value).resolve(), help='previously pinned nix develop profile')
    parser.add_argument('--runners', type=int, choices=[1], required=True)
    parser.add_argument('--memory-high', type=int, required=True, help='per-scope memory.high in MiB')
    parser.add_argument('--memory-max', type=int, required=True, help='per-scope memory.max in MiB')
    args = parser.parse_args()
    if not 0 < args.memory_high <= args.memory_max:
        parser.error('require 0 < memory-high <= memory-max')
    jobs = load_manifest(args.manifest)
    return run_matrix(args, jobs)


if __name__ == '__main__':
    sys.exit(main())
