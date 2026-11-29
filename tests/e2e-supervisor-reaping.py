import json
import os
import pathlib
import signal
import socket
import subprocess
import sys
import time

SUPERVISOR = 'ttest-e2e-supervisor'


def wait_for(predicate, seconds=10, message='condition'):
    deadline = time.monotonic() + seconds
    while not predicate():
        if time.monotonic() >= deadline:
            raise AssertionError('Timed out waiting for ' + message)
        time.sleep(0.005)


def state(pid):
    try:
        return pathlib.Path(f'/proc/{pid}/stat').read_text().rsplit(')', 1)[1].split()[0]
    except OSError:
        return 'X'


def gone(pid):
    return state(pid) == 'X'


def parent_of(pid):
    return int(pathlib.Path(f'/proc/{pid}/stat').read_text().rsplit(')', 1)[1].split()[1])


def wakeups(pid):
    for line in pathlib.Path(f'/proc/{pid}/status').read_text().splitlines():
        if line.startswith('voluntary_ctxt_switches:'):
            return int(line.split()[1])
    raise AssertionError('No context switch count for ' + str(pid))


def run(*command):
    process = subprocess.Popen([SUPERVISOR, '--', *command], stdin=subprocess.DEVNULL)
    _, status, usage = os.wait4(process.pid, 0)
    process.returncode = os.waitstatus_to_exitcode(status)
    return process.returncode, usage


def signal_masks(text):
    return {line.split(':')[0]: line.split()[1] for line in text.splitlines()
            if line.startswith(('SigBlk:', 'SigIgn:'))}


def exit_statuses():
    assert run('sh', '-c', 'exit 7')[0] == 7
    assert run('sh', '-c', 'kill -KILL $$')[0] == 137
    assert run('/nonexistent/program')[0] == 127
    def status(*prefix, preexec_fn=None):
        return subprocess.run([*prefix, 'cat', '/proc/self/status'], stdin=subprocess.DEVNULL,
                              stdout=subprocess.PIPE, check=True, text=True, timeout=5, preexec_fn=preexec_fn).stdout
    masks = signal_masks(status(SUPERVISOR, '--'))
    assert masks == signal_masks(status()), masks
    def ignore_chld():
        signal.signal(signal.SIGCHLD, signal.SIG_IGN)
    ignored = signal_masks(status(SUPERVISOR, '--', preexec_fn=ignore_chld))
    assert ignored == signal_masks(status(preexec_fn=ignore_chld)), ignored
    return {'ignored_child_masks': ignored, 'exit': 7, 'killed': 137, 'missing': 127, 'child_masks': masks}


def inherited_mask():
    blocked = {signal.SIGCHLD, signal.SIGTERM, signal.SIGINT, signal.SIGHUP}
    expected = sum(1 << (number - 1) for number in blocked)
    for command in (('cat', '/proc/self/status'), ('sleep', '0.2')):
        started = time.monotonic()
        process = subprocess.Popen([SUPERVISOR, '--', *command],
                                   stdin=subprocess.DEVNULL, stdout=subprocess.PIPE, text=True,
                                   preexec_fn=lambda: signal.pthread_sigmask(signal.SIG_BLOCK, blocked))
        output = process.communicate(timeout=5)[0]
        elapsed = time.monotonic() - started
        assert process.returncode == 0 and elapsed < 2, (process.returncode, elapsed)
        if command[0] == 'cat':
            assert int(signal_masks(output)['SigBlk'], 16) == expected, output
    process = subprocess.Popen([SUPERVISOR, '--', 'sh', '-c', 'echo $$; exec sleep 60'],
                               stdin=subprocess.DEVNULL, stdout=subprocess.PIPE,
                               preexec_fn=lambda: signal.pthread_sigmask(signal.SIG_BLOCK, blocked))
    try:
        child = int(process.stdout.readline())
        process.send_signal(signal.SIGTERM)
        assert process.wait(timeout=5) == 0
        wait_for(lambda: gone(child), 5, 'blocked-mask child teardown')
    finally:
        if process.poll() is None:
            process.kill()
            process.wait()
    return {'child_blocked': hex(expected), 'seconds': round(elapsed, 3)}


def short_child():
    status, usage = run('sleep', '1')
    assert status == 0
    assert usage.ru_nvcsw < 25, usage.ru_nvcsw
    fastest = None
    for _ in range(100):
        started = time.monotonic()
        assert run('true')[0] == 0
        elapsed = time.monotonic() - started
        fastest = elapsed if fastest is None else min(fastest, elapsed)
        if fastest < 0.009:
            break
    assert fastest < 0.009, fastest
    return {'sleep_wakeups': usage.ru_nvcsw, 'true_seconds': round(fastest, 4)}


def orphans(count, lifetime, killed=False):
    script = f'for i in $(seq {count}); do (sleep {lifetime} & echo $!); done; read -r release'
    process = subprocess.Popen([SUPERVISOR, '--', 'sh', '-c', script],
                               stdin=subprocess.PIPE, stdout=subprocess.PIPE)
    try:
        pids = [int(process.stdout.readline()) for _ in range(count)]
        for pid in pids:
            wait_for(lambda: parent_of(pid) == process.pid, 5, 'adoption by the supervisor')
        before = wakeups(process.pid)
        if killed:
            process.send_signal(signal.SIGSTOP)
            try:
                wait_for(lambda: state(process.pid) == 'T', 5, 'supervisor stop')
                for pid in pids:
                    os.kill(pid, signal.SIGKILL)
                wait_for(lambda: all(state(pid) == 'Z' for pid in pids), 5, 'coalesced child exits')
            finally:
                process.send_signal(signal.SIGCONT)
        wait_for(lambda: all(gone(pid) for pid in pids), 10, 'orphaned grandchildren to be reaped')
        assert process.poll() is None
        time.sleep(0.5)
        quiet = wakeups(process.pid) - before
        assert quiet < 25 + count, quiet
        process.stdin.write(b'\n')
        process.stdin.close()
        assert process.wait(timeout=5) == 0
        return {'orphans': count, 'killed': killed, 'reaped_while_child_alive': True, 'wakeups': quiet}
    finally:
        if process.poll() is None:
            process.kill()
            process.wait()


def resistant_orphan(prefix=(SUPERVISOR,), expected=0):
    script = "(trap '' HUP TERM; echo $BASHPID; exec sleep 60) & read -r release"
    process = subprocess.Popen([*prefix, '--', 'bash', '-c', script],
                               stdin=subprocess.PIPE, stdout=subprocess.PIPE)
    try:
        orphan = int(process.stdout.readline())
        started = time.monotonic()
        process.stdin.write(b'\n')
        process.stdin.close()
        assert process.wait(timeout=5) == expected
        elapsed = time.monotonic() - started
        assert gone(orphan)
        assert 0.25 <= elapsed < 3, elapsed
        return {'teardown_seconds': round(elapsed, 3)}
    finally:
        if process.poll() is None:
            process.kill()
            process.wait()


def stop_signals():
    results = {}
    for number in (signal.SIGTERM, signal.SIGINT, signal.SIGHUP):
        process = subprocess.Popen([SUPERVISOR, '--', 'sh', '-c', 'echo $$; exec sleep 60'],
                                   stdin=subprocess.DEVNULL, stdout=subprocess.PIPE)
        try:
            child = int(process.stdout.readline())
            time.sleep(0.05)
            started = time.monotonic()
            process.send_signal(number)
            assert process.wait(timeout=5) == 0
            elapsed = time.monotonic() - started
            assert gone(child)
            assert elapsed < 1, elapsed
            results[number.name] = round(elapsed, 3)
        finally:
            if process.poll() is None:
                process.kill()
                process.wait()
    return results


def process_checks(work):
    work.mkdir(parents=True)
    result = {'status': 'passed', 'exit': exit_statuses(), 'short_child': short_child(),
              'orphan': orphans(1, 1), 'expired': orphans(20, 1), 'coalesced': orphans(20, 60, True),
              'inherited': inherited_mask(),
              'resistant': resistant_orphan(), 'stop': stop_signals()}
    (work / 'result.json').write_text(json.dumps(result))
    print(json.dumps(result))


def supervisor_ancestor():
    pid = os.getpid()
    while pid > 1:
        pid = parent_of(pid)
        try:
            if pathlib.Path(f'/proc/{pid}/exe').resolve().name == SUPERVISOR:
                return pid
        except OSError:
            pass
    raise AssertionError('No supervisor ancestor')


def payload(work, mode):
    number = os.environ['DISPLAY'][1:]
    lock = pathlib.Path(f'/tmp/.X{number}-lock')
    sock = pathlib.Path(f'/tmp/.X11-unix/X{number}')
    supervisor = supervisor_ancestor()
    server = int(lock.read_text().split()[0])
    def held_lock_fds():
        held = []
        for entry in pathlib.Path(f'/proc/{supervisor}/fd').iterdir():
            try:
                if entry.samefile(lock):
                    held.append(entry.name)
            except FileNotFoundError:
                pass
        return held
    wait_for(held_lock_fds, 5, 'owned display lock capture')
    held = held_lock_fds()
    before = wakeups(supervisor)
    time.sleep(1)
    quiet = wakeups(supervisor) - before
    record = {'display': number, 'supervisor': supervisor, 'server': server, 'lock_fds': held, 'wakeups': quiet}
    if mode == 'kill':
        assert held and parent_of(parent_of(server)) == supervisor
        assert pathlib.Path(f'/proc/{server}/comm').read_text().strip() == 'Xvfb'
        os.kill(server, signal.SIGKILL)
        wait_for(lambda: state(server) in 'XZ', 10, 'Xvfb death')
        record['stale_lock'] = lock.exists()
        record['stale_socket'] = sock.exists()
    (work / (mode + '.json')).write_text(json.dumps(record))


def display_check(root, work, mode):
    work.mkdir(parents=True)
    with (work / (mode + '.log')).open('w') as log:
        process = subprocess.run(['bash', str(root / 'scripts/e2e-display.sh'), str(work / mode), '310', '319',
                                  os.environ['TTEST_E2E_FONTCONFIG'], '--',
                                  'python3', '-I', str(pathlib.Path(__file__).resolve()), 'payload', str(work), mode],
                                 stdout=log, stderr=log, timeout=60)
    record = json.loads((work / (mode + '.json')).read_text())
    assert record['lock_fds'], record
    assert record['wakeups'] < 25, record
    assert not pathlib.Path(f'/tmp/.X{record["display"]}-lock').exists(), record
    assert not pathlib.Path(f'/tmp/.X11-unix/X{record["display"]}').exists(), record
    assert gone(record['server']) and gone(record['supervisor']), record
    if mode == 'kill':
        assert process.returncode == 1, process.returncode
        assert record['stale_lock'] and record['stale_socket'], record
    else:
        assert process.returncode == 0, process.returncode
    record['returncode'] = process.returncode
    result = {'status': 'passed', mode: record}
    (work / 'result.json').write_text(json.dumps(result))
    print(json.dumps(result))


if sys.argv[1] == 'process':
    process_checks(pathlib.Path(sys.argv[2]))
elif sys.argv[1] == 'wait-error':
    work = pathlib.Path(sys.argv[2]).resolve()
    work.mkdir(mode=0o700)
    os.chdir(work)
    with socket.socket(socket.AF_UNIX) as sock:
        sock.bind('stale.sock')
    print(resistant_orphan((sys.argv[3], '--cleanup-root', str(work)), 70))
    assert not (work / 'stale.sock').exists()
elif sys.argv[1] in ('clean', 'kill'):
    display_check(pathlib.Path(sys.argv[2]).resolve(), pathlib.Path(sys.argv[3]), sys.argv[1])
elif sys.argv[1] == 'payload':
    payload(pathlib.Path(sys.argv[2]), sys.argv[3])
else:
    raise SystemExit(64)
