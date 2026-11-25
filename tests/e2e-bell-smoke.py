import argparse
import ctypes as C
import json
import os
from pathlib import Path
import re
import secrets
import shlex
import socket
import stat
import struct
import subprocess
import sys
import termios
import time


LIMIT = 65536
FRAME = b'B0-BEGIN\nBell smoke: caf\xc3\xa9 \xf0\x9f\x8c\x90\nB0-END\n'


def require(condition, reason):
    if not condition:
        raise RuntimeError(reason)


def process(pid):
    fields = Path(f'/proc/{pid}/stat').read_text().rsplit(')', 1)[1].split()
    return int(fields[1]), int(fields[19])


def descended(pid, ancestor):
    while pid > 1:
        if pid == ancestor:
            return True
        pid, _ = process(pid)
    return False


def missing(path):
    return not os.path.lexists(path)


def wait_for(probe, description, seconds=15):
    deadline = time.monotonic() + seconds
    while time.monotonic() < deadline:
        result = probe()
        if result is not None:
            return result
        time.sleep(.05)
    raise RuntimeError(f'timed out waiting for {description}')


def socket_info(path):
    info = path.lstat()
    require(stat.S_ISSOCK(info.st_mode) and info.st_uid == os.getuid(), f'not an owned socket: {path}')
    return info


def peer(client):
    pid, uid, _ = struct.unpack('3i', client.getsockopt(socket.SOL_SOCKET, socket.SO_PEERCRED, 12))
    require(uid == os.getuid() and pid > 1, 'wrong socket peer credentials')
    return pid


def connect(path, validate):
    before = socket_info(path)
    client = socket.socket(socket.AF_UNIX)
    try:
        client.settimeout(2)
        client.connect(str(path))
        pid = peer(client)
        require(os.path.samestat(before, socket_info(path)) and validate(pid), f'wrong endpoint identity: {path}')
        return client, pid
    except BaseException:
        client.close()
        raise


def fixture(control, nonce):
    tty = os.ttyname(1)
    require(tty.startswith('/dev/pts/') and os.ttyname(0) == tty == os.ttyname(2), 'not on one PTY')
    attrs = termios.tcgetattr(1)
    attrs[1] &= ~termios.OPOST
    termios.tcsetattr(1, termios.TCSANOW, attrs)
    attrs = termios.tcgetattr(1)
    require(not attrs[1] & termios.OPOST and attrs[3] & termios.ECHO and attrs[3] & termios.ICANON,
            'unexpected PTY flags')
    with socket.socket(socket.AF_UNIX) as client:
        client.settimeout(45)
        client.connect(control)
        env = {key: os.environ.get(key) for key in ('TERM', 'NAMESPACE', 'HOME', 'text9term', 'winid')}
        client.sendall(json.dumps(dict(env, tty=tty, pid=os.getpid())).encode() + b'\n')
        require(client.recv(1) == b'W', 'missing write request')
        payload = FRAME + nonce.encode() + b'\n'
        require(os.write(1, payload) == len(payload), 'short PTY write')
        require(client.recv(1) == b'Q', 'missing exit request')


class ClientSpec(C.Structure):
    _fields_ = [('client', C.c_ulong), ('mask', C.c_uint)]


class ClientValue(C.Structure):
    _fields_ = [('spec', ClientSpec), ('length', C.c_long), ('value', C.c_void_p)]


def api(library, name, result, *args):
    call = getattr(library, name)
    call.argtypes = args
    call.restype = result
    return call


def window_pid(library, drawable):
    xres = C.CDLL(str(library))
    display = api(xres, 'XOpenDisplay', C.c_void_p, C.c_char_p)(None)
    require(display, 'cannot open owned X display')
    count, values = C.c_long(), C.POINTER(ClientValue)()
    try:
        query = api(xres, 'XResQueryClientIds', C.c_int, C.c_void_p, C.c_long, C.POINTER(ClientSpec),
                    C.POINTER(C.c_long), C.POINTER(C.POINTER(ClientValue)))
        require(query(display, 1, C.byref(ClientSpec(drawable, 2)), C.byref(count), C.byref(values)) == 0
                and count.value == 1, 'no unique XRes client PID')
        return api(xres, 'XResGetClientPid', C.c_int, C.POINTER(ClientValue))(values)
    finally:
        if values:
            api(xres, 'XResClientIdsDestroy', None, C.c_long, C.POINTER(ClientValue))(count, values)
        api(xres, 'XCloseDisplay', C.c_int, C.c_void_p)(display)


def command(argv, **kwargs):
    return subprocess.check_output(argv, timeout=3, **kwargs)


def root_children(tree):
    counts = re.findall(rb'^\s*([0-9]+) child(?:ren)?[.:]\s*$', tree, re.M)
    ids = re.findall(rb'^ +(?:0x)([0-9a-f]+) ', tree, re.M)
    require(len(counts) == 1 and int(counts[0]) == len(ids) == len(set(ids)), 'incomplete X root child list')
    return [b'0x' + xid for xid in ids]


def owned_window(owner_pid, devdraw, xres):
    tree = command(['xwininfo', '-root', '-children'])
    viewable = [xid for xid in root_children(tree)
                if b'Map State: IsViewable' in command(['xwininfo', '-id', xid])]
    if not viewable:
        return None
    require(len(viewable) == 1, f'expected one viewable root child, got {viewable}')
    xid = int(viewable[0], 16)
    pid = window_pid(xres, xid)
    require(Path(f'/proc/{pid}/exe').resolve(strict=True) == devdraw and descended(pid, owner_pid),
            'drawable is not owned by the supervised devdraw')
    return dict(xid=hex(xid), pid=pid, start=process(pid)[1])


def owns_listener(path, pid, identity):
    if process(pid)[1] != identity:
        return False
    owned = set()
    for fd in Path(f'/proc/{pid}/fd').iterdir():
        try:
            owned.add(os.readlink(fd))
        except FileNotFoundError:
            continue
    listeners = []
    for row in Path('/proc/net/unix').read_text().splitlines()[1:]:
        fields = row.split(maxsplit=7)
        if len(fields) == 8 and fields[7] == str(path) and fields[3:6] == ['00010000', '0001', '01']:
            listeners.append(f'socket:[{fields[6]}]')
    return len(listeners) == 1 and listeners[0] in owned


def service_owner(path, executable, root):
    socket_info(path)
    pending = [root]
    seen = set()
    while pending:
        pid = pending.pop()
        if pid in seen:
            continue
        seen.add(pid)
        try:
            if Path(f'/proc/{pid}/exe').resolve(strict=True) == executable:
                identity = process(pid)[1]
                if owns_listener(path, pid, identity) and descended(pid, root):
                    return pid, identity
            for children in Path(f'/proc/{pid}/task').glob('*/children'):
                try:
                    pending.extend(map(int, children.read_text().split()))
                except FileNotFoundError:
                    continue
        except (FileNotFoundError, ProcessLookupError):
            continue
    return None


def raw_text(path, owner_pid, identity):
    require(owns_listener(path, owner_pid, identity), '9term does not own the text listener')
    client, _ = connect(path, lambda pid: pid == owner_pid and process(pid)[1] == identity)
    deadline = time.monotonic() + 2
    with client:
        data = bytearray()
        while len(data) <= LIMIT:
            remaining = deadline - time.monotonic()
            require(remaining > 0, 'text9term read timed out')
            client.settimeout(remaining)
            chunk = client.recv(min(4096, LIMIT + 1 - len(data)))
            if not chunk:
                return bytes(data)
            data.extend(chunk)
    raise RuntimeError('oversize text9term snapshot')


def index_names(data):
    names = {}
    for row in data.splitlines():
        fields = row.split(maxsplit=5)
        require(len(fields) == 6 and all(field.isdigit() for field in fields[:5]), 'invalid acme index')
        winid = fields[0].decode('ascii')
        require(winid not in names, 'duplicate winid')
        names[winid] = fields[5].split(b' ', 1)[0]
    return names


def attached_body(data, baseline, winid, label):
    require(winid not in baseline, 'fixture reported an existing winid')
    names = index_names(data)
    require(all(names.get(key) == name for key, name in baseline.items()), 'startup body changed')
    require(set(names) - set(baseline) <= {winid}, 'unexpected body in acme index')
    return True if names.get(winid) == label else None


def preflight_endpoint(path):
    require(missing(path), f'refusing to launch against pre-existing endpoint: {path}')


def check_display():
    command([sys.executable, '-I', str(Path(__file__).resolve().parents[1] / 'scripts/e2e-dispatch.py'), '--check'])
    display = os.environ['DISPLAY']
    require(re.fullmatch(r':31[0-9]', display), f'not an owned display slot: {display}')
    xserver = int(Path(f'/tmp/.X{display[1:]}-lock').read_text())
    require(descended(xserver, int(os.environ['TTEST_DISPATCH_PID'])), 'X server is not under the dispatcher')
    return display, xserver


def smoke(subject, package, xres, receipt):
    started_ns = time.monotonic_ns()
    display, xserver = check_display()
    namespace = Path(os.environ['NAMESPACE'])
    require(namespace.stat().st_mode == stat.S_IFDIR | 0o700 and not list(namespace.iterdir()),
            'expected an empty private namespace')
    require(Path(os.environ['HOME']).stat().st_mode == stat.S_IFDIR | 0o700, 'HOME is not private')
    plan9 = package / 'plan9'
    launcher = str(package / 'bin/9')
    font = str(plan9 / 'font/lucsans/unicode.8.font')
    fixed = str(plan9 / 'font/lucsans/typeunicode.7.font')
    env = dict(os.environ, PLAN9=str(plan9), tabstop='4', TERM='b0-not-yet-dumb')
    for key in ('text9term', 'winid', 'font', 'DEVDRAW', 'wsysid', '__CFBundleIdentifier', 'NOLIBTHREADDAEMONIZE', 'LIBTHREAD'):
        env.pop(key, None)
    control = namespace / 'control'
    service = namespace / 'acme'
    nonce = 'B0-CHALLENGE-' + secrets.token_hex(16)
    child = [sys.executable, '-I', __file__, 'fixture', str(control), nonce]
    jobs = []

    def launch(*args):
        job = subprocess.Popen([launcher, *args], cwd=namespace, stdin=subprocess.DEVNULL, stdout=sys.stderr, env=env)
        jobs.append(job)
        return job

    watched = {xserver: process(xserver)[1]}
    endpoint = None
    with socket.socket(socket.AF_UNIX) as listener:
        listener.bind(str(control))
        listener.listen(1)
        listener.settimeout(15)
        try:
            geometry = '700x460@20,20'
            if subject == '9term':
                home = Path(env['HOME'])
                guard = home / 'devdraw-preflight'
                witness = home / '9term-identity'
                args = [sys.executable, '-I', str(Path(__file__).resolve()), 'before-devdraw', str(witness)]
                guard.write_text('#!/bin/sh\nexec ' + shlex.join(args) + ' "$@"\n')
                guard.chmod(0o700)
                env['DEVDRAW'] = str(guard)
                owner = subprocess.Popen([sys.executable, '-I', __file__, 'launch-9term', launcher,
                                          '-f', font, '-W', geometry, *child],
                                         stdin=subprocess.DEVNULL, stdout=sys.stderr, env=env)
                jobs.append(owner)
                wait_for(lambda: True if witness.exists() else None, '9term preflight')
                owner_pid, identity = json.loads(witness.read_bytes())
                require(process(owner_pid)[1] == identity, '9term identity changed after preflight')
                shell_pid = owner_pid
            else:
                owner = launch('acme', '-c', '1', '-f', font, '-F', fixed, '-W', geometry)

                owner_pid = owner.pid
                identity = process(owner_pid)[1]

                def acme_ready():
                    if missing(service):
                        return None
                    owner_info = service_owner(service, plan9 / 'bin/9pserve', int(env['TTEST_DISPATCH_PID']))
                    if owner_info is None:
                        return None
                    pid, start = owner_info
                    client, _ = connect(service, lambda peer_pid: peer_pid == pid and process(pid)[1] == start)
                    client.close()
                    watched[pid] = start
                    return pid

                endpoint_pid = wait_for(acme_ready, 'owned acme service')
                service_stat = socket_info(service)

                def read_acme(file):
                    require(os.path.samestat(service_stat, socket_info(service))
                            and owns_listener(service, endpoint_pid, watched[endpoint_pid]), 'acme service was replaced')
                    data = command([launcher, '9p', 'read', file], env=env)
                    require(len(data) <= LIMIT and os.path.samestat(service_stat, socket_info(service)),
                            'oversize read or replaced acme service')
                    return data

                cwd = os.fsencode(namespace)

                def startup_body():
                    names = index_names(read_acme('acme/index'))
                    if not names:
                        return None
                    require(list(names.values()) == [cwd + b'/'], 'unexpected acme startup body')
                    return names

                baseline = wait_for(startup_body, 'private acme startup index')
                label = 'b0-' + nonce.rsplit('-', 1)[1]
                shell = launch('win', '-n', label, *child)

                shell_pid = shell.pid

            watched[owner_pid] = identity
            window = wait_for(lambda: owned_window(owner_pid, plan9 / 'bin/devdraw', xres), 'owned drawable')
            conn, _ = listener.accept()
            with conn, conn.makefile('rb') as messages:
                conn.settimeout(3)
                child_pid = peer(conn)
                view = json.loads(messages.readline(4096))
                require(view['pid'] == child_pid and descended(child_pid, shell_pid), 'wrong fixture lineage')
                require(view['TERM'] == 'dumb' and view['NAMESPACE'] == str(namespace)
                        and view['HOME'] == env['HOME'], 'wrong fixture environment')
                watched[child_pid] = process(child_pid)[1]
                if subject == '9term':
                    endpoint = Path(f'/tmp/9term-text.{owner_pid}')
                    require(view['text9term'] == f'unix!{endpoint}', 'wrong text9term path')
                    endpoint_pid = owner_pid
                    read = lambda: raw_text(endpoint, owner_pid, identity)
                else:
                    endpoint = service
                    winid = view['winid']
                    require(isinstance(winid, str) and re.fullmatch('[1-9][0-9]*', winid), 'invalid winid')
                    expected = cwd + b'/-' + label.encode()
                    wait_for(lambda: attached_body(read_acme('acme/index'), baseline, winid, expected),
                             'fixture winid and label in the acme index', seconds=3)
                    read = lambda: read_acme(f'acme/{winid}/body')

                require(read() == b'', 'fixture transcript is not empty before marker write')
                conn.sendall(b'W')
                previous = None

                def stable():
                    nonlocal previous
                    data = read()
                    if data == previous and data.endswith(nonce.encode() + b'\n'):
                        return data
                    previous = data
                    return None

                raw = wait_for(stable, 'two identical challenge-bound endpoint reads')
                require(raw == FRAME + nonce.encode() + b'\n', f'wrong snapshot: {raw!r}')
                require(owned_window(owner_pid, plan9 / 'bin/devdraw', xres) == window, 'drawable identity changed')
                watched[window['pid']] = window['start']
                if subject == 'win':
                    watched[shell_pid] = process(shell_pid)[1]
                conn.sendall(b'Q')
                if subject == 'win':
                    require(shell.wait(timeout=5) == 0, 'win did not exit cleanly after fixture')
            if subject == '9term':
                require(owner.wait(timeout=5) == 0, '9term launcher failed')
                wait_for(lambda: True if missing(endpoint) else None, '9term endpoint teardown', seconds=5)
            receipt.write_text(json.dumps(dict(subject=subject, namespace=str(namespace), display=display,
                                               window=window, pids=watched, fixture=view, raw_hex=raw.hex(),
                                               nonce=nonce, start_ns=started_ns, endpoint=str(endpoint), endpoint_pid=endpoint_pid,
                                               subject_seconds=(time.monotonic_ns() - started_ns) / 1e9), indent=2) + '\n')
        finally:
            if subject == '9term' and jobs and jobs[0].poll() is None:
                try:
                    jobs[0].wait(timeout=5)
                except subprocess.TimeoutExpired:
                    pass
            for job in reversed(jobs):
                if job.poll() is None:
                    job.terminate()
            control.unlink()


def main():
    if sys.argv[1:2] == ['fixture']:
        fixture(*sys.argv[2:])
    elif sys.argv[1:2] == ['launch-9term']:
        check_display()
        os.environ['B0_LAUNCH_PID'] = str(os.getpid())
        os.execv(sys.argv[2], [sys.argv[2], '9term', *sys.argv[3:]])
    elif sys.argv[1:2] == ['before-devdraw']:
        check_display()
        pid = os.getppid()
        binaries = Path(os.environ['PLAN9']) / 'bin'
        require(descended(pid, int(os.environ['B0_LAUNCH_PID'])) and
                Path(f'/proc/{pid}/exe').resolve(strict=True) == binaries / '9term', 'wrong devdraw parent')
        preflight_endpoint(Path(f'/tmp/9term-text.{pid}'))
        witness = Path(sys.argv[2])
        pending = witness.with_suffix('.pending')
        pending.write_text(json.dumps([pid, process(pid)[1]]))
        pending.rename(witness)
        os.execv(binaries / 'devdraw', [sys.argv[3], *sys.argv[3:]])
    else:
        parser = argparse.ArgumentParser()
        parser.add_argument('subject', choices=('9term', 'win'))
        parser.add_argument('package', type=Path)
        parser.add_argument('xres', type=Path)
        parser.add_argument('receipt', type=Path)
        args = parser.parse_args()
        smoke(args.subject, args.package, args.xres, args.receipt)


if __name__ == '__main__':
    main()
