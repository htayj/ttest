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


class Refusal(Exception):
    pass


def digest(path):
    with open(path, 'rb') as stream:
        return hashlib.file_digest(stream, 'sha256').hexdigest()


def parse(argv):
    if len(argv) < 8 or argv.count('--') < 2:
        raise Refusal('usage: ADAPTER WORK PIN CLIENT SHA256 ENV -- CLIENT-ARGS -- RUNNER...')
    adapter, work, pin, client, sha, env = argv[:6]
    if argv[6] != '--':
        raise Refusal('expected -- after the client environment')
    rest = argv[7:]
    split = rest.index('--')
    client_args, runner = rest[:split], rest[split + 1:]
    if adapter not in ADAPTERS:
        raise Refusal(f'no serve client adapter {adapter!r}')
    if not Path(work).is_absolute() or not re.fullmatch(r'[0-9a-f]{64}', pin) or not re.fullmatch(r'[0-9a-f]{64}', sha):
        raise Refusal('malformed work directory or pin')
    if not PILOT.STORE.match(client) or '/../' in client:
        raise Refusal('client is not a store file')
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
            'environment': environment, 'client_args': client_args, 'runner': runner}


def check_control(runner):
    control = runner[runner.index('--control') + 1].removeprefix('unix:')
    lease = Path(os.environ['NAMESPACE'])
    if not re.fullmatch(r'c-[0-9a-f]{16}/control', str(Path(control).relative_to(lease))):
        raise Refusal('expected lease-local control socket')
    subprocess.run([sys.executable, '-I', ROOT / 'scripts/e2e-dispatch.py', '--check-netns', '--unix', control],
                   check=True, stdin=subprocess.DEVNULL, timeout=35)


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
    check_control(args['runner'])
    work, home = args['work'], args['work'] / 'client-home'
    if os.path.realpath(args['client']) != args['client'] or digest(args['client']) != args['sha']:
        raise Refusal('client program differs from its pin')
    ok, detail = PILOT.lease_guard()
    if not ok:
        raise Refusal(f'not in the lease network namespace: {detail}')
    if not PILOT.inventory_empty(PILOT.read_inventory()):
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
        listener = PILOT.verify_listener(PILOT.read_inventory(), server, listening['fd'], pids)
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
        try:
            PILOT.verify_identity(accepted, server, client.pid, listener, PILOT.read_inventory(), pids)
        except PILOT.Refusal as refusal:
            publish(work, 'serve-identity.json', {'ok': False, 'client': client.pid})
            raise Refusal(f'foreign connection: {refusal}') from None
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
