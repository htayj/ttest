import contextlib
import fcntl
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import re
import select
import signal
import stat
import struct
import subprocess
import sys
import termios
import time

ROOT = Path(__file__).resolve().parents[1]
_SPEC = importlib.util.spec_from_file_location('serve_pilot', ROOT / 'scripts/e2e-serve-pilot.py')
PILOT = importlib.util.module_from_spec(_SPEC)
_SPEC.loader.exec_module(PILOT)

REVIEWED = {
    'plink': {'client': '/nix/store/cxvgsr4q2pyj8jvnn13rqbk56qqc2rnp-putty-0.85/bin/plink',
              'sha256': 'ab7563791db09ade8da6c7d02eea26b91950a21d6c41d1370ac974c196ddb006',
              'args': ['-batch', '-telnet', '-P', '10023', '127.0.0.1'],
              'environment': {'LC_ALL': 'C', 'TERM': 'dumb'}},
    'inetutils-telnet': {'client': '/nix/store/5jayl13zm9pwq11vg1qhp141yipwa0sx-inetutils-2.7/bin/telnet',
                         'sha256': 'd419baabf75a0143697f0adc8fb09ffd93580ffdbfe0831e409036999702dbc3',
                         'args': ['127.0.0.1', '10023'],
                         'environment': {'LC_ALL': 'C', 'TERM': 'dumb'}},
}
ADAPTERS = tuple(REVIEWED)
CLIENT_ENVIRONMENT = ('LC_ALL', 'TERM')
STDOUT_BOUND = 1 << 20
STDERR_BOUND = 65536
SESSION_LIMIT = 120
WAIT_LIMIT = 20
TYPE_BOUND = 4096
CONNECTION_RECORD = 'serve-connection.json'
TIME_WAIT = '06'


class Refusal(Exception):
    pass


def digest(path):
    with open(path, 'rb') as stream:
        return hashlib.file_digest(stream, 'sha256').hexdigest()


def parse(argv):
    if len(argv) < 10 or argv.count('--') < 2:
        raise Refusal('usage: ADAPTER WORK PIN CLIENT SHA256 ENV HARNESS ENTRY -- CLIENT-ARGS -- RUNNER...')
    adapter, work, pin, client, sha, env, harness, entry = argv[:8]
    if argv[8] != '--':
        raise Refusal('expected -- after the control entry identity')
    rest = argv[9:]
    split = rest.index('--')
    client_args, runner = rest[:split], rest[split + 1:]
    if adapter not in ADAPTERS:
        raise Refusal(f'no serve client adapter {adapter!r}')
    if not Path(work).is_absolute() or not re.fullmatch(r'[0-9a-f]{64}', pin) or not re.fullmatch(r'[0-9a-f]{64}', sha):
        raise Refusal('malformed work directory or pin')
    if not PILOT.STORE.match(client) or '/../' in client:
        raise Refusal('client is not a store file')
    identity = re.fullmatch(r'([1-9][0-9]*):([0-9]+)', harness)
    if not identity:
        raise Refusal('malformed harness identity')
    bound = re.fullmatch(r'([0-9]+):([1-9][0-9]*)', entry)
    if not bound:
        raise Refusal('malformed control entry identity')
    environment = {}
    for item in env.split(' ') if env else []:
        name, _, value = item.partition('=')
        if name not in CLIENT_ENVIRONMENT or name in environment or not value:
            raise Refusal(f'unexpected client environment {item!r}')
        environment[name] = value
    reviewed = REVIEWED[adapter]
    if (client, sha, client_args, environment) != (reviewed['client'], reviewed['sha256'], reviewed['args'],
                                                   reviewed['environment']):
        raise Refusal(f'client program or invocation is not the reviewed {adapter} pin')
    if (runner[:2] != ['bash', str(ROOT / 'scripts/e2e-child.sh')] or
            runner[2:7] != [str(Path(work) / 'exit'), str(Path(work) / 'child.stderr'), '--', str(ROOT / 'bin/ttest'), 'run']):
        raise Refusal('expected the selected child suffix')
    return {'adapter': adapter, 'work': Path(work), 'pin': pin, 'client': client, 'sha': sha,
            'environment': environment, 'client_args': client_args, 'runner': runner,
            'harness': (int(identity.group(1)), int(identity.group(2))),
            'entry': (int(bound.group(1)), int(bound.group(2)))}


def control_path(runner, lease):
    position = runner.index('--control') + 1 if '--control' in runner else len(runner)
    if position >= len(runner) or not runner[position].startswith('unix:'):
        raise Refusal('expected a Unix control address')
    control = runner[position].removeprefix('unix:')
    try:
        relative = Path(control).relative_to(lease)
    except ValueError:
        raise Refusal('expected lease-local control socket') from None
    if not re.fullmatch(r'c-[0-9a-f]{16}/control', str(relative)) or control != str(lease / relative):
        raise Refusal('expected lease-local control socket')
    return control


def check_control(runner):
    control = control_path(runner, Path(os.environ['NAMESPACE']))
    subprocess.run([sys.executable, '-I', ROOT / 'scripts/e2e-dispatch.py', '--check-netns', '--unix', control],
                   check=True, stdin=subprocess.DEVNULL, timeout=35)
    return control


def ancestors(proc='/proc'):
    chain, pid = [], os.getppid()
    try:
        while pid > 0:
            chain.append(pid)
            pid = PILOT.parent_of(pid, proc)
    except (OSError, IndexError, ValueError):
        raise Refusal('cannot read the launching process chain') from None
    return chain


def private_entry(path, kind, mode):
    try:
        info = os.lstat(path)
    except OSError:
        raise Refusal(f'missing control entry {path}') from None
    if not kind(info.st_mode) or info.st_uid != os.getuid() or stat.S_IMODE(info.st_mode) != mode:
        raise Refusal(f'control entry {path} is not private to this user')
    return info


def verify_control(control, harness, entry, rows, proc='/proc'):
    path = Path(control)
    private_entry(path.parent.parent, stat.S_ISDIR, 0o700)
    private_entry(path.parent, stat.S_ISDIR, 0o700)
    socket_entry = private_entry(path, stat.S_ISSOCK, 0o600)
    if (socket_entry.st_dev, socket_entry.st_ino) != entry:
        raise Refusal('the control path is not the entry the harness bound')
    if [row['path'] for row in rows] != [control]:
        raise Refusal('a Unix listener other than the verified control socket is in the namespace')
    inode = rows[0]['inode']
    visible = {int(item.name) for item in Path(proc).iterdir() if item.name.isdecimal()}
    pid, start = harness
    try:
        started = PILOT.start_time(pid, proc)
    except (OSError, IndexError, ValueError):
        raise Refusal('the declared harness is not running') from None
    if pid not in ancestors(proc) or started != start:
        raise Refusal('the declared harness is not the launching process')
    if PILOT.holders(inode, visible, proc) != [pid]:
        raise Refusal('the control listener is not held by the declared harness alone')
    return inode


def loopback_endpoint(value):
    return (isinstance(value, list) and len(value) == 2 and value[0] == PILOT.LISTEN_HOST
            and type(value[1]) is int and 0 < value[1] < 65536)


def instance_name(run, replay, ordinal):
    return f'{run}/{replay}/{ordinal}'


def connection_tuple(record, run, replay, ordinal):
    if not isinstance(record, dict) or set(record) != {'run', 'instance', 'local', 'remote'}:
        raise Refusal('malformed connection record')
    local, remote = record['local'], record['remote']
    if (not loopback_endpoint(local) or not loopback_endpoint(remote) or local[1] != PILOT.LISTEN_PORT
            or remote[1] == PILOT.LISTEN_PORT):
        raise Refusal('malformed connection record')
    if record['run'] != run or record['instance'] != instance_name(run, replay, ordinal):
        raise Refusal('connection record is not bound to this generation and instance')
    return (tuple(local), tuple(remote))


def record_connection(work, instance, identity):
    accepted = identity['accepted']
    record = {'run': instance[0], 'instance': instance_name(*instance),
              'local': accepted['local'], 'remote': accepted['remote']}
    connection_tuple(record, *instance)
    publish(work, CONNECTION_RECORD, record)


def private_directory(path):
    try:
        info = os.lstat(path)
    except OSError:
        raise Refusal(f'missing instance directory {path}') from None
    if not stat.S_ISDIR(info.st_mode) or info.st_uid != os.getuid():
        raise Refusal(f'instance directory {path} is not a private directory')


def private_text(path):
    try:
        descriptor = os.open(path, os.O_RDONLY | os.O_NOFOLLOW | os.O_CLOEXEC | os.O_NONBLOCK)
    except FileNotFoundError:
        return None
    except OSError:
        raise Refusal(f'instance file {path} is not a private regular file') from None
    with open(descriptor, 'rb') as stream:
        info = os.fstat(descriptor)
        if not stat.S_ISREG(info.st_mode) or info.st_uid != os.getuid() or info.st_nlink != 1:
            raise Refusal(f'instance file {path} is not a private regular file')
        try:
            return stream.read().decode()
        except UnicodeDecodeError:
            raise Refusal(f'instance file {path} is not text') from None


def instance_entries(directory):
    for entry in os.scandir(directory):
        if entry.name.isdecimal():
            private_directory(entry.path)
            yield int(entry.name), Path(entry.path)


def generation_run(work, replay, ordinal):
    plan = private_text(work / 'plan.lisp') or ''
    runs = re.findall(r':schema 1 :run "([^"\\]+)" :instance "([^"\\]+)"', plan)
    if len(runs) != 1 or runs[0][1] != instance_name(runs[0][0], replay, ordinal):
        raise Refusal('cannot identify the generation of this instance')
    return runs[0][0]


def completed(directory, run, replay, ordinal):
    cleanup = private_text(directory / 'cleanup.lisp')
    return cleanup is not None and re.fullmatch(
        r'\(:instance "%s" :cleanup :verified :cleanup-scope \([a-z: ]*\)\)\n?'
        % re.escape(instance_name(run, replay, ordinal)), cleanup) is not None


def generation_instance(work):
    instances = work.parent.parent
    if instances.name != 'instances' or not (work.name.isdecimal() and work.parent.name.isdecimal()):
        raise Refusal('work directory is not a generation instance directory')
    for directory in (instances, work.parent, work):
        private_directory(directory)
    replay, ordinal = int(work.parent.name), int(work.name)
    return generation_run(work, replay, ordinal), replay, ordinal


def earlier_connections(work, instance):
    if os.path.lexists(work / CONNECTION_RECORD):
        raise Refusal('this instance already recorded a connection')
    run, current = instance[0], instance[1:]
    recorded = set()
    for replay, replay_directory in instance_entries(work.parent.parent):
        for ordinal, directory in instance_entries(replay_directory):
            if (replay, ordinal) >= current:
                continue
            text = private_text(directory / CONNECTION_RECORD)
            if text is None or not completed(directory, run, replay, ordinal):
                continue
            try:
                recorded.add(connection_tuple(json.loads(text), run, replay, ordinal))
            except ValueError:
                raise Refusal('malformed connection record') from None
    return frozenset(recorded)


def lingering(row, earlier):
    try:
        endpoints = (PILOT.parse_address(row['local']), PILOT.parse_address(row['remote']))
    except ValueError:
        return False
    return row['state'] == TIME_WAIT and row['inode'] == 0 and endpoints in earlier


def read_inventory(control, harness, entry, proc='/proc', earlier=frozenset()):
    sample = PILOT.read_inventory(proc)
    try:
        rows = PILOT.parse_unix_listeners(PILOT.proc_path(proc, 'net', 'unix').read_text())
    except (OSError, ValueError) as error:
        raise Refusal(f'unreadable Unix socket table: {error}') from None
    marker = f'unix listener inode {verify_control(control, harness, entry, rows, proc)}'
    if sample['anomalies'].count(marker) != 1:
        raise Refusal('the control listener changed between inventory reads')
    return {**sample, 'tcp': [row for row in sample['tcp'] if not lingering(row, earlier)],
            'anomalies': [anomaly for anomaly in sample['anomalies'] if anomaly != marker]}


def publish(work, name, value):
    tmp = work / (name + '.tmp')
    with open(tmp, 'x') as stream:
        json.dump(value, stream)
    os.replace(tmp, work / name)


def await_json(work, name, child, deadline):
    path = work / name
    while not path.exists():
        if child.poll() is not None or time.monotonic() > deadline:
            raise Refusal(f'runner did not publish {name}')
        time.sleep(0.01)
    return json.loads(path.read_text())


def answer(request, master):
    op = request.get('op')
    if op == 'type' and set(request) == {'op', 'hex'} and re.fullmatch(r'(?:[0-9a-f]{2}){1,%d}' % TYPE_BOUND, request['hex']):
        data = bytes.fromhex(request['hex'])
        written = 0
        while written < len(data):
            written += os.write(master, data[written:])
        return {'ok': True}
    if op == 'termios' and set(request) == {'op'}:
        iflag, _oflag, cflag, lflag = termios.tcgetattr(master)[:4]
        rows, cols, _x, _y = struct.unpack('HHHH', fcntl.ioctl(master, termios.TIOCGWINSZ, b'\0' * 8))
        return {'ok': True, 'iflag': iflag, 'cflag': cflag, 'lflag': lflag, 'rows': rows, 'cols': cols}
    raise Refusal(f'malformed runner request {request!r}')


def run(argv):
    args = parse(argv)
    control = check_control(args['runner'])
    work, home = args['work'], args['work'] / 'client-home'
    if os.path.realpath(args['client']) != args['client'] or digest(args['client']) != args['sha']:
        raise Refusal('client program differs from its pin')
    ok, detail = PILOT.lease_guard()
    if not ok:
        raise Refusal(f'not in the lease network namespace: {detail}')
    instance = generation_instance(work)
    earlier = earlier_connections(work, instance)
    if not PILOT.inventory_empty(read_inventory(control, args['harness'], args['entry'], earlier=earlier)):
        raise Refusal('the namespace already has sockets')
    os.umask(0o077)
    home.mkdir(mode=0o700)
    with contextlib.ExitStack() as stack:
        stdout = stack.enter_context(open(work / 'client.stdout', 'xb', buffering=0))
        stderr = stack.enter_context(open(work / 'client.stderr', 'xb', buffering=0))
        env = dict(os.environ, TTEST_SERVE_LISTEN='tcp:127.0.0.1:10023', TTEST_SERVE_PIN=args['pin'],
                   TTEST_SERVE_WORK=str(work))
        child = subprocess.Popen(args['runner'], stdin=subprocess.DEVNULL, env=env, close_fds=True)
        stack.callback(lambda: stop(child))
        deadline = time.monotonic() + WAIT_LIMIT
        listening = await_json(work, 'serve-listening.json', child, deadline)
        server = listening['pid']
        pids = PILOT.descendants(os.getpid()) | {os.getpid()}
        if server not in pids:
            raise Refusal('listener is not held by the selected runner')
        listener = PILOT.verify_listener(read_inventory(control, args['harness'], args['entry'], earlier=earlier),
                                         server, listening['fd'], pids)
        master, slave = os.openpty()
        stack.callback(os.close, master)
        fcntl.ioctl(slave, termios.TIOCSWINSZ, struct.pack('HHHH', 24, 80, 0, 0))
        device = os.fstat(slave)
        read_end, write_end = os.pipe()
        client_env = {**args['environment'], 'HOME': str(home)}
        client = subprocess.Popen([args['client'], *args['client_args']], stdin=slave, stdout=slave, stderr=write_end,
                                  env=client_env, cwd=str(home), close_fds=True, start_new_session=True,
                                  preexec_fn=lambda: fcntl.ioctl(0, termios.TIOCSCTTY, 0))
        stack.callback(lambda: stop(client))
        os.close(slave)
        os.close(write_end)
        os.set_blocking(read_end, False)
        publish(work, 'serve-peer.json', {'pid': client.pid, 'dev': device.st_dev, 'ino': device.st_ino,
                                          'rdev': device.st_rdev, 'rows': 24, 'cols': 80})
        accepted = await_json(work, 'serve-accepted.json', child, deadline)
        pids = PILOT.descendants(os.getpid()) | {os.getpid()}
        sample = read_inventory(control, args['harness'], args['entry'], earlier=earlier)
        try:
            identity = PILOT.verify_identity(accepted, server, client.pid, listener, sample, pids)
        except PILOT.Refusal as refusal:
            publish(work, 'serve-identity.json', {'ok': False, 'client': client.pid})
            raise Refusal(f'foreign connection: {refusal}') from None
        record_connection(work, instance, identity)
        publish(work, 'serve-identity.json', {'ok': True, 'client': client.pid})
        written = stderr_written = handled = 0
        typed = closed = False
        session_end = time.monotonic() + SESSION_LIMIT
        while child.poll() is None:
            if time.monotonic() > session_end:
                raise Refusal('selected client deadline')
            readable = select.select([master, read_end], [], [], 0.02)[0]
            if master in readable:
                try:
                    piece = os.read(master, 4096)
                except OSError:
                    piece = b''
                if written + len(piece) > STDOUT_BOUND:
                    raise Refusal('client output exceeded its bound')
                stdout.write(piece)
                written += len(piece)
            if read_end in readable:
                piece = os.read(read_end, 4096)
                if stderr_written + len(piece) > STDERR_BOUND:
                    raise Refusal('client stderr exceeded its bound')
                stderr.write(piece)
                stderr_written += len(piece)
            request = work / f'req-{handled + 1}.json'
            if request.exists():
                publish(work, f'req-{handled + 1}.done', answer(json.loads(request.read_text()), master))
                handled += 1
            keys = work / 'serve.keys'
            if not typed and keys.exists():
                data = keys.read_bytes()
                if re.fullmatch(rb'[a-f0-9]{32}', data) is None:
                    raise Refusal('invalid controlled input')
                os.write(master, data + b'\r')
                typed = True
            if not closed and client.poll() is not None:
                with open(work / 'serve.closed', 'x') as receipt:
                    receipt.write(str(client.pid))
                closed = True
        if child.returncode:
            raise Refusal(f'runner exited with {child.returncode}')


def stop(process):
    if process.poll() is None:
        process.terminate()
        try:
            process.wait(1)
        except subprocess.TimeoutExpired:
            process.kill()
    process.wait()


def terminated(signum, frame):
    raise SystemExit(128 + signum)


if __name__ == '__main__':
    signal.signal(signal.SIGTERM, terminated)
    try:
        run(sys.argv[1:])
    except Refusal as refusal:
        print(f'e2e-serve-client: refused: {refusal}', file=sys.stderr)
        sys.exit(3)
