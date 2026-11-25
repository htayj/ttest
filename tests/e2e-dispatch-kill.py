import json
import os
from pathlib import Path
import runpy
import socket
import subprocess
import sys
import time


ROOT = Path(__file__).resolve().parents[1]
DISPATCH = [sys.executable, '-I', str(ROOT / 'scripts/e2e-dispatch.py')]
DISPLAY = str(ROOT / 'scripts/e2e-display.sh')
GUEST = str(ROOT / 'scripts/e2e-guest.sh')
HOLDERS = runpy.run_path(str(ROOT / 'scripts/e2e-dispatch.py'))['holders']


def until(predicate, timeout):
    deadline = time.monotonic() + timeout
    while not predicate():
        if time.monotonic() >= deadline:
            raise RuntimeError(f'timed out: {predicate}')
        time.sleep(.02)


def inside(work, real):
    namespace = Path(os.environ['NAMESPACE'])
    display = os.environ['DISPLAY'][1:]
    assert 310 <= int(display) <= 319
    mismatch = subprocess.run([*DISPATCH, '--check'], env=dict(os.environ, NAMESPACE=str(work)), capture_output=True)
    assert mismatch.returncode and b'socket namespace' in mismatch.stderr
    lock = Path(f'/tmp/.X{display}-lock')
    resources = [lock, Path(f'/tmp/.X11-unix/X{display}'), namespace / 'probe.sock']
    processes = [int(lock.read_text())]
    xterm = subprocess.Popen(['xterm', '-title', 'dispatch-kill-test', '-e', 'sleep', '300'])
    processes.append(xterm.pid)
    until(lambda: subprocess.run(['xdotool', 'search', '--onlyvisible', '--name', '^dispatch-kill-test$'],
                                 stdout=subprocess.DEVNULL).returncode == 0, 15)
    listener = socket.socket(socket.AF_UNIX)
    listener.bind(str(resources[-1]))
    listener.listen()
    if real:
        qmp = Path(os.environ['TTEST_QMP_SOCKET'])
        acme = namespace / 'acme'
        resources.extend([qmp, acme])
        processes.append(subprocess.Popen(['bash', GUEST]).pid)
        processes.append(subprocess.Popen(['9', 'acme']).pid)
        until(lambda: qmp.is_socket() and acme.is_socket(), 20)
        with socket.socket(socket.AF_UNIX) as client:
            client.settimeout(2)
            client.connect(str(qmp))
            assert 'QMP' in json.loads(client.recv(4096))
        subprocess.run(['9', '9p', 'read', 'acme/index'], stdout=subprocess.DEVNULL, timeout=5, check=True)
    def descendants(pid):
        children = {int(child) for task in Path(f'/proc/{pid}/task').glob('*/children')
                    for child in task.read_text().split()}
        return children.union(*(descendants(child) for child in children))

    processes = sorted(set(processes) | descendants(os.getpid()))
    receipt = work / 'resources.json'
    receipt.with_suffix('.tmp').write_text(json.dumps({'pids': processes, 'paths': list(map(str, resources))}))
    receipt.with_suffix('.tmp').rename(receipt)
    time.sleep(300)


def controller(work, real):
    work.mkdir(mode=0o700)
    first = work / 'first-runtime'
    second = work / 'second-runtime'
    first.mkdir(mode=0o700)
    second.mkdir(mode=0o700)
    env = dict(os.environ, XDG_RUNTIME_DIR=str(first))
    launch = ['bash', DISPLAY, str(work / 'display'), '310', '319', os.environ['TTEST_E2E_FONTCONFIG'], '--',
              sys.executable, '-I', __file__, 'inside', str(work), *(['--real'] if real else [])]
    for helper in (launch, ['bash', GUEST]):
        refusal = subprocess.run(helper, capture_output=True, env=env)
        assert refusal.returncode and b'requires the ancestor dispatcher' in refusal.stderr, refusal
    job = subprocess.Popen([*DISPATCH, '--runners', '1', '--', *launch], env=env)
    try:
        receipt = work / 'resources.json'
        while not receipt.exists():
            if job.poll() is not None:
                raise RuntimeError(f'job failed before readiness: {job.returncode}')
            time.sleep(.1)
        resources = json.loads(receipt.read_text())
        contender = dict(env, XDG_RUNTIME_DIR=str(second), TTEST_DISPATCH_PID=str(job.pid))
        refusal = subprocess.run([*DISPATCH, '--check'], env=contender, capture_output=True)
        assert refusal.returncode and b'requires the ancestor dispatcher' in refusal.stderr
        other = subprocess.run([*DISPATCH, '--try-lock', '--runners', '1', '--', 'false'], env=contender,
                               capture_output=True, timeout=5)
        assert other.returncode == 75 and b'lock busy' in other.stderr, other
        origin = Path(f'/tmp/ttest-e2e-displays-{os.getuid()}/acquisition.origin').readlink()
        assert subprocess.run(['flock', '-n', str(origin), 'true']).returncode == 1
        job.kill()
        assert job.wait(timeout=5) == -9
        lease = os.stat(origin)
        until(lambda: all(not Path(f'/proc/{pid}').exists() for pid in resources['pids']) and
              all(not Path(path).exists() for path in resources['paths']) and not HOLDERS(lease) & {0, job.pid}, 10)
        print(json.dumps({'killed': job.pid, 'actual_qemu_acme': real, 'removed': resources}))
    finally:
        if job.poll() is None:
            job.terminate()
            job.wait(timeout=5)


if __name__ == '__main__':
    action, directory = sys.argv[1:3]
    (inside if action == 'inside' else controller)(Path(directory), '--real' in sys.argv[3:])
