import errno
import json
import os
from pathlib import Path
import runpy
import shutil
import socket
import subprocess
import sys
import tempfile
import time


ROOT = Path(__file__).resolve().parents[1]
DISPATCH = [sys.executable, '-I', str(ROOT / 'scripts/e2e-dispatch.py')]
DISPLAY = str(ROOT / 'scripts/e2e-display.sh')
GUEST = str(ROOT / 'scripts/e2e-guest.sh')
HOLDERS = runpy.run_path(str(ROOT / 'scripts/e2e-dispatch.py'))['holders']
HELPER = 'ttest-e2e-netns'
TAP = 'ttests2tap'
LEASE = ('TTEST_DISPATCH_PID', 'NAMESPACE', 'TTEST_DISPATCH_DIR_FD', 'TTEST_QMP_SOCKET')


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


def tcp_listeners():
    found = set()
    for name in ('tcp', 'tcp6'):
        for line in Path(f'/proc/net/{name}').read_text().splitlines()[1:]:
            fields = line.split()
            if fields[3] == '0A':
                found.add(f'{name}:{fields[1]}')
    return found


def interfaces():
    return {name for _, name in socket.if_nameindex()}


def namespace(pid, kind):
    info = os.stat(f'/proc/{pid}/ns/{kind}')
    return [info.st_dev, info.st_ino]


def own_processes():
    for entry in Path('/proc').iterdir():
        if entry.name.isdecimal():
            try:
                yield int(entry.name), namespace(entry.name, 'net'), namespace(entry.name, 'mnt')
            except (FileNotFoundError, PermissionError, ProcessLookupError):
                pass


def run(command, **kwargs):
    return subprocess.run(command, capture_output=True, timeout=60, **kwargs)


def refused(result, *texts):
    stderr = result.stderr if isinstance(result.stderr, str) else result.stderr.decode()
    assert result.returncode and any(text in stderr for text in texts), result
    return stderr.strip().splitlines()[-1]


def write_json(path, value):
    path.with_suffix('.tmp').write_text(json.dumps(value))
    path.with_suffix('.tmp').rename(path)


def await_json(path, timeout=60, process=None):
    def ready():
        if process is not None and process.poll() is not None and not path.exists():
            raise RuntimeError(f'{process.args} exited {process.returncode} before writing {path.name}')
        return path.exists()
    until(ready, timeout)
    return json.loads(path.read_text())


def mapped_unshare(*flags):
    return ['unshare', '--user', f'--map-user={os.getuid()}', f'--map-group={os.getgid()}', *flags, '--']


def checked(path, command):
    result = run(command)
    write_json(path, {'returncode': result.returncode, 'stderr': result.stderr.decode()})


def netns_inside(work):
    helper = os.getppid()
    assert Path(f'/proc/{helper}/comm').read_text() == HELPER + '\n'
    status = dict(line.split(':\t', 1) for line in Path('/proc/self/status').read_text().splitlines() if ':\t' in line)
    capabilities = {key: status[key].strip() for key in ('CapInh', 'CapPrm', 'CapEff', 'CapBnd', 'CapAmb', 'NoNewPrivs')}
    assert all(int(capabilities[key], 16) == 0 for key in ('CapInh', 'CapPrm', 'CapEff', 'CapBnd', 'CapAmb'))
    assert capabilities['NoNewPrivs'] == '1', capabilities
    assert (os.getuid(), os.getgid()) == (int(os.environ['NETNS_UID']), int(os.environ['NETNS_GID']))
    vault = Path(os.environ['TTEST_VAULT'])
    mount = [fields for fields in map(str.split, Path('/proc/self/mountinfo').read_text().splitlines())
             if fields[4] == str(vault)][-1]
    assert mount[mount.index('-') + 1:mount.index('-') + 3] == ['tmpfs', 'ttest-vault'], mount
    assert interfaces() == {'lo', TAP}
    check = [*DISPATCH, '--check-netns']
    assert run(check).returncode == 0, run(check)
    lease = Path(os.environ['NAMESPACE'])
    other = Path(os.environ['NETNS_OTHER_LEASE'])
    escape = lease / 'escape'
    escape.symlink_to('/tmp')
    try:
        unix = {'accepted': run([*check, '--unix', str(lease / 'route.sock')]).returncode}
        for label, path in (('outside', '/tmp/route.sock'), ('vault', str(vault / 'route.sock')),
                            ('other-lease', str(other / 'route.sock')), ('relative', 'route.sock'),
                            ('abstract', '@route'), ('dot-dot', f'{lease}/../{other.name}/route.sock'),
                            ('dot-dot-within', f'{lease}/within/../route.sock'),
                            ('process-root', f'/proc/{os.getpid()}/root{lease}/route.sock'),
                            ('symlink-parent', str(escape / 'route.sock')), ('symlink', str(escape))):
            unix[label] = refused(run([*check, '--unix', path]), 'socket path')
    finally:
        escape.unlink()
    assert unix['accepted'] == 0
    nested = {'plain-check': refused(run([*DISPATCH, '--check']), 'Permission denied'),
              'below-helper': refused(run([*mapped_unshare('--net'), *check]),
                                      'not in the lease private network namespace', 'other than its private one'),
              'nested-user': refused(run([*mapped_unshare(), *check]), 'private user and mount namespaces'),
              'nested-mount': refused(run(['unshare', '--user', '--map-root-user', '--mount', '--', *check, '--unix',
                                           str(lease / 'route.sock')]), 'private user and mount namespaces')}
    canary = vault / f'canary-{os.getpid()}'
    canary.write_text('vault canary')
    listener = socket.socket()
    listener.bind(('127.0.0.1', 0))
    listener.listen()
    port = listener.getsockname()[1]
    inner = tcp_listeners()
    assert inner == {f'tcp:0100007F:{port:04X}'}, inner
    outward = {}
    if os.environ['NETNS_HOST_PORT']:
        with socket.socket() as client:
            outward['host-listener'] = client.connect_ex(('127.0.0.1', int(os.environ['NETNS_HOST_PORT'])))
        assert outward['host-listener'] == errno.ECONNREFUSED, outward
    with socket.socket() as client:
        outward['documentation-address'] = client.connect_ex(('192.0.2.1', 9))
    assert outward['documentation-address'] == errno.ENETUNREACH, outward
    write_json(work / 'inside-ready.json', {
        'helper': helper, 'pid': os.getpid(), 'port': port, 'canary': canary.name, 'listeners': sorted(inner),
        'outward': outward, 'unix': unix, 'nested': nested, 'net': namespace('self', 'net'), 'mnt': namespace('self', 'mnt'),
        'user': namespace('self', 'user'), 'vault': mount, 'capabilities': capabilities})
    for phase in ('sibling', 'second', 'clear'):
        until((work / f'phase-{phase}').exists, 120)
        checked(work / f'inside-{phase}.json', check)
    until((work / 'phase-finish').exists, 300)
    listener.close()


def netns_bystander(work, name):
    checked(work / f'{name}-check.json', [*DISPATCH, '--check-netns'])
    write_json(work / f'{name}-ready.json', {'net': namespace('self', 'net')})
    until((work / f'{name}-stop').exists, 120)


def write_script(path, text):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(f'#!{sys.executable} -I\n' + text)
    path.chmod(0o755)


FAKE_MAME = r"""import json, os, pathlib, socket, sys, time
arguments = sys.argv[1:]
if '-verifyroms' in arguments or '-listroms' in arguments:
    sys.exit(1 if '-verifyroms' in arguments and os.environ.get('MAME_FIXTURE_UNVERIFIED') else 0)
work = pathlib.Path(os.environ['MAME_FIXTURE'])
host, port = arguments[arguments.index('-bitb') + 1].removeprefix('socket.').split(':')
deadline = time.monotonic() + 10
while True:
    listeners = set()
    for name in ('tcp', 'tcp6'):
        for line in pathlib.Path(f'/proc/net/{name}').read_text().splitlines()[1:]:
            fields = line.split()
            if fields[3] == '0A':
                listeners.add(f'{name}:{fields[1]}')
    if listeners or time.monotonic() > deadline:
        break
    time.sleep(.05)
state = pathlib.Path(arguments[arguments.index('-nvram_directory') + 1]) / 'state'
state.write_text('machine state')
(work / 'mame-started.json').write_text(json.dumps({
    'listeners': sorted(listeners), 'port': int(port), 'host': host, 'cwd': os.getcwd(), 'state': str(state),
    'cfg': arguments[arguments.index('-cfg_directory') + 1]}))
line = socket.create_connection((host, int(port)))
while data := line.recv(64):
    if b'ping' in data:
        line.sendall(b'pong\n')
"""

FAKE_TTEST = r"""import json, os, pathlib, select, sys, time
arguments = sys.argv[1:]
if arguments[0] != 'run':
    sys.exit(0)
work = pathlib.Path(os.environ['MAME_FIXTURE'])
tty, out = arguments[arguments.index('--tty') + 1], arguments[arguments.index('--out') + 1]
line = os.open(tty, os.O_RDWR | os.O_NOCTTY)
os.write(line, b'ping\n')
reply = b''
deadline = time.monotonic() + 10
while b'pong' not in reply and time.monotonic() < deadline:
    if select.select([line], [], [], .1)[0]:
        reply += os.read(line, 64)
net = os.stat('/proc/self/ns/net')
(work / 'mame-ready.json').write_text(json.dumps({
    'tty': tty, 'target': os.path.realpath(tty), 'reply': reply.decode(), 'vault': os.environ.get('TTEST_VAULT'),
    'net': [net.st_dev, net.st_ino]}))
while not (work / 'mame-go').exists():
    time.sleep(.05)
pathlib.Path(out).write_text('(run)\n')
pathlib.Path(out + '.card.txt').write_text('scorecard\n')
"""


def netns_mame(work, before):
    root = work / 'mame-root'
    (root / 'scripts').mkdir(parents=True)
    for name in ('run-common.sh', 'run-mame.sh', 'mame-bridge.sh', 'e2e-dispatch.py'):
        shutil.copy(ROOT / 'scripts' / name, root / 'scripts' / name)
    write_script(root / 'bin/ttest', FAKE_TTEST)
    write_script(work / 'fake-mame/bin/mame-ttest', FAKE_MAME)
    mocks = work / 'mame-mocks'
    mocks.mkdir()
    (mocks / 'xdotool').write_text(f'#!{shutil.which("bash")}\n[ "$1" != search ] || echo 4242\n')
    (mocks / 'xdotool').chmod(0o755)
    (work / 'roms').mkdir()
    temporary = work / 'mame-tmp'
    temporary.mkdir()
    env = dict(os.environ, PATH=f'{mocks}:{os.environ["PATH"]}', DISPLAY=':310', TMPDIR=str(temporary),
               TTEST_MAME=str(work / 'fake-mame/bin/mame-ttest'), TTEST_MAME_ROMPATH=str(work / 'roms'),
               TTEST_MAME_BOOT_SECONDS='0', MAME_FIXTURE=str(work))
    with open(work / 'mame.stdout', 'w') as stdout, open(work / 'mame.stderr', 'w') as stderr:
        process = subprocess.Popen(['bash', str(root / 'scripts/run-mame.sh'), 'vt52'], env=env,
                                   stdout=stdout, stderr=stderr)
    try:
        started = await_json(work / 'mame-started.json', 120, process)
        ready = await_json(work / 'mame-ready.json', 120, process)
        during = tcp_listeners()
        with socket.socket() as client:
            host_connect = client.connect_ex(('127.0.0.1', started['port']))
        (work / 'mame-go').touch()
        process.wait(timeout=60)
    finally:
        if process.poll() is None:
            process.kill()
            process.wait()
    assert process.returncode == 0, (work / 'mame.stderr').read_text()
    assert f'tcp:0100007F:{started["port"]:04X}' not in before
    assert started['listeners'] == [f'tcp:0100007F:{started["port"]:04X}'], started
    assert started['state'].startswith(ready['vault'] + '/ttest-mame-vt52.'), started
    assert ready['reply'].strip() == 'pong' and ready['target'].startswith('/dev/pts/'), ready
    assert ready['net'] != namespace('self', 'net')
    assert during == before and host_connect == errno.ECONNREFUSED, (during ^ before, host_connect)
    assert not list(temporary.iterdir()) and not list(Path('/dev/shm').glob('ttest-mame-*'))
    assert not any(net == ready['net'] for _, net, _ in own_processes())
    (root / 'roms').mkdir()
    unstarted = work / 'mame-refused'
    unstarted.mkdir()
    inner = [HELPER, '--', 'bash', str(root / 'scripts/run-mame.sh'), '--inside', 'vt52']
    refusals = {}
    for label, text, changes in (
            ('inside-repository', 'inside the repository', {'TTEST_MAME_ROMPATH': str(root / 'roms')}),
            ('missing', 'is not a directory', {'TTEST_MAME_ROMPATH': str(work / 'absent')}),
            ('unverified', 'does not verify', {'MAME_FIXTURE_UNVERIFIED': '1'})):
        result = run(inner, env=dict(env, MAME_FIXTURE=str(unstarted), **changes))
        assert result.returncode == 3, result
        refusals[label] = next(line for line in result.stderr.decode().splitlines() if text in line)
    assert not list(unstarted.iterdir()) and not list(temporary.iterdir())
    return {'started': started, 'ready': ready, 'host-connect': host_connect,
            'stdout': (work / 'mame.stdout').read_text(), 'inside-stage-refusals': refusals}


def netns_outer(work):
    before = tcp_listeners()
    host_names = interfaces()
    check = [*DISPATCH, '--check']
    assert run(check).returncode == 0
    receipt = {
        'host-namespace': refused(run([*DISPATCH, '--check-netns']), 'network namespace helper'),
        'root-mapped': refused(run(['unshare', '--user', '--map-root-user', '--net', '--', *check]),
                               'ttest-e2e-displays-0', 'unsafe display lease'),
        'pid-namespace': refused(run([*mapped_unshare('--pid', '--fork'), *check]),
                                 'requires the ancestor dispatcher')}
    other = Path(tempfile.mkdtemp(dir=f'/tmp/ttest-e2e-displays-{os.getuid()}', prefix='job-'))
    host_port = next((int(entry.rsplit(':', 1)[1], 16) for entry in sorted(before)
                      if entry.split(':')[1] in ('0100007F', '00000000')), None)
    env = dict(os.environ, NETNS_UID=str(os.getuid()), NETNS_GID=str(os.getgid()), NETNS_OTHER_LEASE=str(other),
               NETNS_HOST_PORT=str(host_port or ''))
    inner = subprocess.Popen([HELPER, '--tap', TAP, '--', sys.executable, '-I', __file__, 'netns-inside', str(work)],
                             env=env)
    try:
        ready = await_json(work / 'inside-ready.json', 120, inner)
        receipt['inside'] = ready
        assert ready['net'] != namespace('self', 'net') and ready['helper'] == inner.pid
        assert f'tcp:0100007F:{ready["port"]:04X}' not in before
        assert tcp_listeners() == before and TAP not in interfaces()
        with socket.socket() as client:
            receipt['host-connect-in'] = client.connect_ex(('127.0.0.1', ready['port']))
        assert receipt['host-connect-in'] == errno.ECONNREFUSED
        for name, command in (('sibling', mapped_unshare('--net')), ('second', [HELPER, '--'])):
            bystander = subprocess.Popen([*command, sys.executable, '-I', __file__, 'netns-bystander', str(work), name])
            bystander_ready = await_json(work / f'{name}-ready.json', 60, bystander)
            assert bystander_ready['net'] not in (ready['net'], namespace('self', 'net'))
            receipt[name] = refused(recorded(work / f'{name}-check.json'),
                                    'network namespace helper' if name == 'sibling' else 'other than its private one')
            (work / f'phase-{name}').touch()
            receipt[f'inside-while-{name}'] = refused(recorded(awaited(work / f'inside-{name}.json')),
                                                      'other than its private one')
            (work / f'{name}-stop').touch()
            assert bystander.wait(timeout=30) == 0
        (work / 'phase-clear').touch()
        assert recorded(awaited(work / 'inside-clear.json')).returncode == 0
        write_json(work / 'outer-ready.json', {key: os.environ[key] for key in LEASE} |
                   {'TTEST_NETNS': ':'.join(map(str, ready['net']))})
        until((work / 'controller-done').exists, 300)
        (work / 'phase-finish').touch()
        assert inner.wait(timeout=30) == 0
    finally:
        if inner.poll() is None:
            inner.kill()
            inner.wait()
        other.rmdir()
    until(lambda: not any(net == ready['net'] for _, net, _ in own_processes()), 10)
    assert not (Path('/dev/shm') / ready['canary']).exists() and interfaces() == host_names
    receipt['mame'] = netns_mame(work, before)
    bridge = run([HELPER, '--', 'timeout', '-k', '5', '20', 'bash', str(ROOT / 'tests/mame-bridge.sh')], check=True)
    receipt['fixture-bridge'] = bridge.stdout.decode().splitlines()
    assert tcp_listeners() == before
    write_json(work / 'outer.json', receipt)


def awaited(path):
    until(path.exists, 120)
    return path


def recorded(path):
    value = json.loads(path.read_text())
    return subprocess.CompletedProcess([], value['returncode'], stderr=value['stderr'])


def netns_stale(work):
    stale = json.loads((work / 'outer-ready.json').read_text())
    genuine = run([*DISPATCH, '--check-netns'])
    assert genuine.returncode == 0, genuine
    copied = run([*DISPATCH, '--check-netns'], env=dict(os.environ, **stale))
    write_json(work / 'stale.json', {'genuine': genuine.returncode, 'stale': refused(
        copied, 'cannot reach the network namespace helper')})


def netns_kill_inside(work):
    sleeper = subprocess.Popen(['sleep', '300'])
    canary = Path(os.environ['TTEST_VAULT']) / f'canary-{os.getpid()}'
    canary.write_text('vault canary')
    write_json(work / 'kill-ready.json', {
        'pids': [os.getppid(), os.getpid(), sleeper.pid], 'canary': canary.name, 'namespace': os.environ['NAMESPACE'],
        'net': namespace('self', 'net'), 'mnt': namespace('self', 'mnt'), 'interfaces': sorted(interfaces())})
    time.sleep(300)


def netns_controller(work):
    assert os.access(os.environ['TTEST_SOCAT'], os.X_OK)
    work.mkdir(mode=0o700)
    host_names = interfaces()
    marker = work / 'unleased'
    receipt = {'no-lease': {
        'helper': refused(run([HELPER, '--tap', TAP, '--', 'touch', str(marker)]), 'requires the ancestor dispatcher'),
        'probe': refused(run([HELPER, '--probe']), 'requires the ancestor dispatcher'),
        'check-netns': refused(run([*DISPATCH, '--check-netns']), 'network namespace helper')}}
    assert not marker.exists() and interfaces() == host_names
    job = subprocess.Popen([*DISPATCH, '--runners', '1', '--', sys.executable, '-I', __file__, 'netns-outer', str(work)])
    try:
        lease = await_json(work / 'outer-ready.json', 3600, job)
        copied = dict(os.environ, **lease)
        receipt['outside-lease'] = {
            'copied-environment': refused(run([*DISPATCH, '--check-netns'], env=copied),
                                          'network namespace helper'),
            'unrelated-namespace': refused(run([*mapped_unshare('--net'), *DISPATCH, '--check-netns'], env=copied),
                                           'network namespace helper'),
            'unrelated-helper': refused(run([HELPER, '--', *DISPATCH, '--check-netns'], env=copied),
                                        'requires the ancestor dispatcher')}
        (work / 'controller-done').touch()
        assert job.wait(timeout=600) == 0
    finally:
        if job.poll() is None:
            job.terminate()
            job.wait(timeout=5)
    receipt['lease'] = json.loads((work / 'outer.json').read_text())
    assert subprocess.run([*DISPATCH, '--runners', '1', '--', HELPER, '--', sys.executable, '-I', __file__,
                           'netns-stale', str(work)], timeout=3600).returncode == 0
    receipt['stale'] = json.loads((work / 'stale.json').read_text())
    late = work / 'late-helper'
    receipt['after-lease'] = {
        'check-netns': refused(run([*DISPATCH, '--check-netns'], env=dict(os.environ, **lease)),
                               'network namespace helper'),
        'helper': refused(run([HELPER, '--parent', str(os.getpid()), '--', 'touch', str(late)],
                              env=dict(os.environ, **lease)), 'requires the ancestor dispatcher')}
    assert not late.exists()
    job = subprocess.Popen([*DISPATCH, '--runners', '1', '--', HELPER, '--tap', TAP, '--', sys.executable, '-I',
                            __file__, 'netns-kill', str(work)])
    try:
        ready = await_json(work / 'kill-ready.json', 3600, job)
        before, host_names = tcp_listeners(), interfaces()
        assert ready['interfaces'] == sorted(['lo', TAP]) and TAP not in host_names
        origin = Path(f'/tmp/ttest-e2e-displays-{os.getuid()}/acquisition.origin').readlink()
        job.kill()
        assert job.wait(timeout=5) == -9
        lease_identity = os.stat(origin)
        until(lambda: all(not Path(f'/proc/{pid}').exists() for pid in ready['pids']) and
              not any(net == ready['net'] or mnt == ready['mnt'] for _, net, mnt in own_processes()) and
              not HOLDERS(lease_identity) & {0, job.pid}, 10)
    finally:
        if job.poll() is None:
            job.terminate()
            job.wait(timeout=5)
    assert TAP not in interfaces() and interfaces() == host_names
    assert not (Path('/dev/shm') / ready['canary']).exists()
    assert not any(path.name == ready['canary'] for path in work.rglob('*'))
    survivor = Path(ready['namespace'])
    survived = survivor.exists()
    if survived:
        survivor.rmdir()
    assert tcp_listeners() == before
    receipt['kill'] = {'killed': job.pid, 'removed': ready, 'empty-namespace-directory-survived': survived}
    write_json(work / 'netns-receipt.json', receipt)
    print(json.dumps(receipt))


if __name__ == '__main__':
    action, directory = sys.argv[1:3]
    if action == 'netns-bystander':
        netns_bystander(Path(directory), sys.argv[3])
    elif action.startswith('netns-'):
        {'netns-controller': netns_controller, 'netns-outer': netns_outer, 'netns-inside': netns_inside,
         'netns-stale': netns_stale, 'netns-kill': netns_kill_inside}[action](Path(directory))
    else:
        (inside if action == 'inside' else controller)(Path(directory), '--real' in sys.argv[3:])
