import errno
import hashlib
import json
import os
from pathlib import Path
import pwd
import re
import resource
import runpy
import select
import socket
import stat
import subprocess
import sys
import threading
import time


HERE = Path(globals().get('__file__') or sys.argv[0]).resolve().parent
DISPATCH_DIGEST = '71c3fe9a81ffa23a41a3dab4b253a9498184fe4a4ade2581eeaa5e357f3d35b4'
VAULT = Path('/dev/shm')
ENV = {'NAMESPACE', 'TTEST_DISPATCH_PID', 'TTEST_DISPATCH_DIR_FD', 'TTEST_QMP_SOCKET', 'TTEST_VAULT', 'LC_ALL'}
R_U, R_T, C_U, C_T, G_U, L_U = range(21100, 21106)
ROLES = ('probe', 'canary', 'acceptance', 'ladder')
PROGRAMS = {'probe': set(), 'acceptance': {'core'},
            'ladder': {'core', 'xvfb', 'xinput', 'xdotool', 'import', 'cell', 'readelf'}}
PROGRAMS['canary'] = PROGRAMS['ladder']
LOG_LIMIT = 16 << 20
MESSAGES = (('permission', re.compile(rb'permission denied|operation not permitted|eacces|eperm', re.I)),
            ('display', re.compile(rb'sdl|x11|display|video|window', re.I)),
            ('disk', re.compile(rb'disk|t-300|image', re.I)))


def require(ok):
    if not ok:
        raise ValueError('CADR launch refused')


class Refusal(Exception):
    def __init__(self, reason):
        super().__init__(reason)
        self.reason = reason


def refuse(ok, reason):
    if not ok:
        raise Refusal(reason)


def unique(pairs):
    result = dict(pairs)
    require(len(result) == len(pairs))
    return result


def digest(path):
    fd = os.open(path, os.O_RDONLY | os.O_NOFOLLOW | os.O_NONBLOCK)
    with os.fdopen(fd, 'rb') as stream:
        require(stat.S_ISREG(os.fstat(fd).st_mode))
        return hashlib.file_digest(stream, 'sha256').hexdigest()


def check_dispatch(script):
    data = script.read_bytes()
    require(hashlib.sha256(data).hexdigest() == DISPATCH_DIGEST)
    runner = "import sys;sys.argv[:]=['dispatch','--check-netns'];exec(compile(sys.stdin.buffer.read(),'dispatch','exec'))"
    subprocess.run([sys.executable, '-IB', '-c', runner], input=data, stdout=subprocess.DEVNULL,
                   stderr=subprocess.DEVNULL, timeout=35, check=True)


def check_vault():
    require(os.environ.get('TTEST_VAULT') == str(VAULT))
    fd = os.open(VAULT, os.O_PATH | os.O_DIRECTORY | os.O_NOFOLLOW)
    try:
        fields = dict(line.split(':', 1) for line in Path(f'/proc/self/fdinfo/{fd}').read_text().splitlines())
        row, = [row.split() for row in Path('/proc/self/mountinfo').read_text().splitlines()
                if row.split()[0] == fields['mnt_id'].strip()]
        require(row[3:5] == ['/', str(VAULT)] and row[row.index('-') + 1:][:2] == ['tmpfs', 'ttest-vault']
                and 'size=524288k' in row[-1].split(',') and 'rw' in row[5].split(','))
    finally:
        os.close(fd)


def check_state(names, routes, udp, held, status, private):
    require(names == {'lo'} and len(routes.splitlines()) == 1)
    expected = {('0100007F:526C', '0100007F:526E'), ('0100007F:526D', '0100007F:526F')}
    rows = [line.split() for line in udp.splitlines()[1:]]
    require(len(rows) == 2 and {(r[1], r[2]) for r in rows} == expected and
            all(r[3] == '01' and int(r[9]) > 0 and int(r[9]) not in held for r in rows))
    fields = dict(line.split(':', 1) for line in status.splitlines())
    require(all(int(fields[k], 16) == 0 for k in ('CapInh', 'CapPrm', 'CapEff', 'CapBnd', 'CapAmb')) and
            int(fields['NoNewPrivs']) == 1)
    try:
        private.lstat()
    except FileNotFoundError:
        return
    raise ValueError('CADR launch refused')


def held_sockets(pid='self'):
    held = set()
    for fd in Path(f'/proc/{pid}/fd').iterdir():
        try:
            target = os.readlink(fd)
        except FileNotFoundError:
            continue
        if target.startswith('socket:['):
            held.add(int(target[8:-1]))
    return held


def preflight(scripts):
    check_dispatch(scripts / 'e2e-dispatch.py')
    check_vault()
    require(set(os.environ) == ENV and os.environ['LC_ALL'] == 'C')
    check_state({name for _, name in socket.if_nameindex()}, Path('/proc/net/route').read_text(),
                Path('/proc/net/udp').read_text(), held_sockets(), Path('/proc/self/status').read_text(),
                Path(pwd.getpwuid(os.getuid()).pw_dir) / '.local/state/ttest-mc')
    require(not Path('/proc/net/if_inet6').read_text().strip() and socket.gethostname() == 'ttest-cadr')
    for table in ('tcp', 'tcp6', 'udp6'):
        require(len(Path('/proc/net', table).read_text().splitlines()) == 1)
    os.umask(0o077)
    resource.setrlimit(resource.RLIMIT_CORE, (0, 0))


def booking(path, sha, generation, role, root):
    raw = path.read_bytes()
    require(len(raw) <= 1 << 20 and hashlib.sha256(raw).hexdigest() == sha)
    plan = json.loads(raw, object_pairs_hook=unique)
    require(type(plan) is dict and plan.get('schema') == 'ttest-cadr-booking 1')
    require(plan['generations'][generation]['role'] == role)
    deadline = plan['generations'][generation]['deadline']
    require(type(deadline) is int and 30 <= deadline <= 1800)
    files = plan['files']
    require(type(files) is dict and 'scripts/e2e-cadr.py' in files and 'scripts/e2e-cadr-driver.py' in files)
    for name, sha256 in files.items():
        require(re.fullmatch(r'[A-Za-z0-9_./-]+', name) and '..' not in name.split('/'))
        require(digest(root / name) == sha256)
    programs = plan['programs']
    require(type(programs) is dict)
    for name in PROGRAMS[role]:
        location, sha256 = programs[name]
        require(program_digest(location) == sha256)
    return plan


def program_digest(location):
    path = Path(location)
    require(type(location) is str and path.is_absolute() and path.is_relative_to('/nix/store') and
            '..' not in path.parts and len(path.parts) > 3)
    target = path.resolve(strict=True)
    require(target.is_relative_to('/nix/store'))
    return digest(target)


def pinned(plan, name):
    location, sha256 = plan['programs'][name]
    require(program_digest(location) == sha256)
    return location


def errname(action):
    try:
        action()
    except OSError as exc:
        return exc.errno
    return 0


def probe(plan, wait=10):
    def raw():
        socket.socket(socket.AF_INET, socket.SOCK_RAW, socket.IPPROTO_ICMP).close()

    def ipv6():
        with socket.socket(socket.AF_INET6, socket.SOCK_DGRAM) as sock:
            sock.connect(('2001:db8::1', 9))

    def route():
        with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as sock:
            sock.connect(('192.0.2.1', 9))

    def tcp():
        with socket.socket() as sock:
            sock.settimeout(2)
            sock.connect(('127.0.0.1', R_U))

    def rebind():
        with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as sock:
            sock.bind(('127.0.0.1', R_U))

    record = {'route': errname(route) == errno.ENETUNREACH, 'tcp': errname(tcp) == errno.ECONNREFUSED,
              'raw': errname(raw) == errno.EPERM, 'ipv6': errname(ipv6) != 0, 'rebind': errname(rebind) == errno.EADDRINUSE}
    time.sleep(wait)
    return {'status': 'probe', 'negatives': record}


class Peer:
    def __init__(self, plan, mode, work, chaos, timeout):
        argv = [pinned(plan, 'core'), '--noinform', '--disable-debugger', '--script', str(HERE / 'cadr-ladder-main.lisp'),
                mode, str(chaos), sys.executable, str(HERE / 'e2e-dispatch.py')]
        self.process = subprocess.Popen(argv + ([str(timeout)] if timeout else []), cwd=work, stdin=subprocess.PIPE,
                                        stdout=subprocess.PIPE, stderr=subprocess.DEVNULL, bufsize=0,
                                        env=dict(os.environ, HOME=str(work), TMPDIR=str(work)))
        self.pending = b''

    def line(self, timeout):
        fd = self.process.stdout.fileno()
        while b'\n' not in self.pending:
            if not select.select([fd], [], [], timeout)[0]:
                return None
            chunk = os.read(fd, 4096)
            if not chunk:
                return []
            self.pending += chunk
            require(len(self.pending) < 4096)
        text, _, self.pending = self.pending.partition(b'\n')
        return text.decode('ascii').split()

    def reply(self, text):
        self.process.stdin.write(text.encode('ascii') + b'\n')

    def close(self):
        if self.process.poll() is None:
            self.process.kill()
        self.process.wait()


def acceptance(plan, work):
    peer = Peer(plan, 'ACCEPTANCE', work, Path(plan['lease']) / 'chaos.json', None)
    try:
        words = peer.line(60)
    finally:
        peer.close()
    refuse(words and words[0] == 'acceptance' and len(words) == 4 and set(words[1:]) <= {'0', '1'}, 'peer')
    return {'status': 'acceptance', 'answers': words[1] == '1', 'name_matched': words[2] == '1', 'skew_ok': words[3] == '1'}


def udp_rows():
    rows = {}
    for line in Path('/proc/net/udp').read_text().splitlines()[1:]:
        fields = line.split()
        rows[int(fields[9])] = fields[1]
    return rows


def endpoint(port):
    return f'0100007F:{port:04X}'


def allowed_sockets(rows):
    return set(rows.values()) <= {endpoint(p) for p in (R_U, R_T, C_U, C_T, G_U, L_U)} and all(
        len(Path('/proc/net', t).read_text().splitlines()) == 1 for t in ('tcp', 'tcp6', 'udp6'))


def attest(pid):
    fields = dict(line.split(':', 1) for line in Path(f'/proc/{pid}/status').read_text().splitlines())
    ok = (all(int(fields[k], 16) == 0 for k in ('CapInh', 'CapPrm', 'CapEff', 'CapBnd', 'CapAmb')) and
          fields['NoNewPrivs'].strip() == '1' and fields['Seccomp'].strip() == '2' and
          os.readlink(f'/proc/{pid}/root') == '/')
    rows = udp_rows()
    unix = {int(line.split()[6]) for line in Path('/proc/net/unix').read_text().splitlines()[1:]}
    inet = 0
    for fd in Path(f'/proc/{pid}/fd').iterdir():
        try:
            target = os.readlink(fd)
        except FileNotFoundError:
            continue
        if target.startswith('socket:['):
            inode = int(target[8:-1])
            inet += inode in rows
            ok &= inode in unix or rows.get(inode) == endpoint(L_U)
        elif target.startswith('/'):
            ok &= '/../' not in target and Path(target).is_relative_to('/dev')
        else:
            ok &= target.startswith(('pipe:[', 'anon_inode:'))
    return ok and inet == 1


class Log(threading.Thread):
    def __init__(self, source, path):
        super().__init__(daemon=True)
        self.source, self.path = source, path
        self.counts = {}

    def run(self):
        written = 0
        fd = os.open(self.path, os.O_WRONLY | os.O_CREAT | os.O_EXCL | os.O_NOFOLLOW, 0o600)
        with os.fdopen(fd, 'wb') as out, open(self.source, 'rb', buffering=0) as stream:
            pending = b''
            while chunk := stream.read(65536):
                if written < LOG_LIMIT:
                    out.write(chunk[:LOG_LIMIT - written])
                    written += min(len(chunk), LOG_LIMIT - written)
                pending += chunk
                while b'\n' in pending or len(pending) > 4096:
                    line, separator, rest = pending.partition(b'\n')
                    if not separator or len(line) > 4096:
                        line, rest = pending[:4096], pending[4096:]
                    self.classify(line)
                    pending = rest
            self.classify(pending)

    def classify(self, line):
        if not line.strip():
            return
        kind = next((name for name, pattern in MESSAGES if pattern.search(line)), 'unknown')
        self.counts[kind] = self.counts.get(kind, 0) + 1


class Typist(threading.Thread):
    def __init__(self, keys, form, accepted):
        super().__init__(daemon=True)
        self.keys, self.form, self.accepted = keys, form, accepted
        self.changes, self.last, self.error = [], None, None

    def run(self):
        try:
            for symbols in self.form:
                if self.accepted.is_set():
                    return
                self.changes.append(self.keys(symbols))
                self.last = time.monotonic()
        except (OSError, ValueError, subprocess.SubprocessError) as exc:
            self.error = exc


def ladder_protocol(protocol, plan, ctx, forms, deadline):
    started = time.monotonic()
    result = {'accept': None, 'negotiated': None, 'reader': None, 'path': [], 'steps': [], 'form': 0, 'refused': 0,
              'stopped': 'not-reached', 'elapsed_ms': 0}
    window = plan['timing']['form']
    peer = Peer(plan, protocol.upper(), ctx['work'], ctx['chaos'], max(30, int(deadline - time.monotonic())))
    accepted, typist, listening, next_form, last_step = threading.Event(), None, False, None, None
    try:
        while True:
            now = time.monotonic()
            refuse(ctx['allowed'](), 'containment')
            refuse(ctx['alive'](), 'subject')
            if now >= deadline:
                result['stopped'] = 'deadline'
                break
            if typist is not None and not typist.is_alive():
                if typist.error is not None:
                    raise Refusal('display')
                result['steps'] += typist.changes
                last_step, typist, next_form = typist.last, None, time.monotonic() + window
            if listening and not accepted.is_set() and typist is None and now >= next_form:
                if result['form'] == len(forms):
                    result['stopped'] = 'no-accept'
                    break
                typist = Typist(ctx['keys'], forms[result['form']], accepted)
                result['form'] += 1
                typist.start()
            words = peer.line(.2)
            if words is None:
                continue
            if not words:
                break
            kind, args = words[0], words[1:]
            if kind == 'listening':
                listening, next_form = True, now
            elif kind == 'sample':
                gate = ctx['gate']
                current = typist.last if typist is not None and typist.last else last_step
                elapsed = 0 if current is None else min(max(0, int((time.monotonic() - current) * 1000)), 7200000)
                peer.reply(f"{int(gate.previous is not None)} {elapsed} {gate.counts['out-rfc-ttest']}")
            elif kind == 'status':
                result['path'] = (result['path'] + [args == ['1']])[-360:]
            elif kind == 'accepted':
                accepted.set()
                matched, length, elapsed, rfcs = (int(a) for a in args)
                result['accept'] = {'source_matched': matched == 1, 'argument_length': length,
                                    'elapsed_ms': min(elapsed, 7200000), 'rfcs': rfcs}
            elif kind == 'negotiated':
                values = [int(a) for a in args]
                result['negotiated'] = ({'variables': values[0], 'width': values[1] + 1, 'height': values[2]}
                                        if protocol == 'supdup' else
                                        {'local_echo': values[0] == 1, 'remote_sga': values[1] == 1})
            elif kind == 'challenge':
                rows = [row.replace('.', ' ') for row in args]
                require(len(rows) == 4 and all(re.fullmatch('[# ]{16}', r) for r in rows))
                result['reader'] = ctx['read'](rows)
                peer.reply('read')
            elif kind == 'refused':
                result['refused'] = int(args[0])
            elif kind == 'expired':
                result['stopped'] = 'deadline'
            elif kind != 'registration':
                result['stopped'] = 'peer'
    finally:
        accepted.set()
        peer.close()
        if typist is not None:
            typist.join(30)
            result['steps'] += typist.changes
    result['steps'] = result['steps'][:64]
    if result['reader'] is not None:
        result['stopped'] = 'complete' if result['reader']['match'] else 'reader'
    elif result['negotiated'] is not None:
        result['stopped'] = 'reader'
    elif result['accept'] is not None:
        result['stopped'] = 'negotiation'
    result['elapsed_ms'] = min(int((time.monotonic() - started) * 1000), 7200000)
    return result


def ladder(plan, work, end):
    started = time.monotonic()
    vault = runpy.run_path(str(HERE / 'cadr-vault.py'))
    writers = runpy.run_path(str(HERE / 'cadr-writers.py'))
    shown = runpy.run_path(str(HERE / 'cadr-display.py'))
    gates = runpy.run_path(str(HERE / 'cadr-chaos-gate.py'))
    chaos = Path(plan['lease']) / 'chaos.json'
    inputs = plan['inputs']
    timing = plan['timing']
    copy = vault['BootCopy'](Path(inputs['directory']), work / 'inputs', inputs['manifest'])
    try:
        copied = copy.__enter__()
    except (OSError, ValueError):
        raise Refusal('input')
    record = {'status': 'ladder', 'inventory': {'copied_bytes': copied, 'runtime': False, 'keys': False},
              'boot': {'window': False, 'ready': False, 'released': False, 'attested': False, 'elapsed_ms': 0},
              'ladders': {}, 'gate': {}, 'messages': {}}
    try:
        runtime, keys = vault['inventory'](work / 'inputs/usim', writers['KEYS'], pinned(plan, 'readelf'))
        record['inventory'].update(runtime=runtime, keys=keys)
        refuse(runtime and keys, 'input')
        subject = writers['place'](work, work / 'inputs')
        values, scripts = writers['write'](work, chaos.read_bytes())
        gate = gates['Gate'](own=values['usim'], peer=values['ttest'], bridge=values['bridge'], **plan['gate'])
        record['ladders'] = ladder_boot(plan, work, end, record, shown, gate, subject, chaos, scripts)
    finally:
        try:
            copy.__exit__(None, None, None)
        except (OSError, ValueError):
            raise Refusal('disk')
    record['boot']['elapsed_ms'] = min(int((time.monotonic() - started) * 1000), 7200000)
    record['gate'] = {k: v for k, v in gate.counts.items() if v}
    return record


def ladder_boot(plan, work, end, record, shown, gate, subject, chaos, scripts):
    timing = plan['timing']
    xinput = pinned(plan, 'xinput')
    for name in ('xdotool', 'import'):
        pinned(plan, name)
    control, owned = socket.socketpair()
    ready = threading.Event()
    server = threading.Thread(target=gate.serve, args=(owned, ready.set), daemon=True)
    with shown['display'](pinned(plan, 'xvfb'), work) as env:
        server.start()
        refuse(ready.wait(5), 'state')
        baseline = set(udp_rows())
        reading, writing = os.pipe()
        usim = subprocess.Popen([pinned(plan, 'cell'), str(subject), '-c', str(work / 'usim.ini')], cwd=work, env=env,
                                stdin=subprocess.DEVNULL, stdout=writing, stderr=writing)
        os.close(writing)
        log = Log(reading, work / 'usim.log')
        log.start()
        ladders = {}
        try:
            boot_end = min(end, time.monotonic() + timing['boot'])
            while not record['boot']['released'] and time.monotonic() < boot_end and usim.poll() is None:
                rows = udp_rows()
                fresh = {i: e for i, e in rows.items() if i not in baseline}
                refuse(allowed_sockets(rows), 'containment')
                if fresh:
                    refuse(len(fresh) == 1 and set(fresh.values()) == {endpoint(L_U)} and set(fresh) <= held_sockets(usim.pid),
                           'containment')
                    control.sendall(b'R')
                    refuse(control.recv(1) == b'R', 'state')
                    record['boot']['released'] = True
                time.sleep(.1)
            refuse(record['boot']['released'], 'subject')
            record['boot']['attested'] = attest(usim.pid)
            refuse(record['boot']['attested'], 'containment')
            window = shown['window_of'](env, usim.pid, max(1, boot_end - time.monotonic()))
            record['boot']['window'] = window is not None
            refuse(window is not None, 'display')
            shown['focus'](xinput, env, window, usim.pid)
            record['boot']['ready'] = shown['ready'](xinput, env, window, usim.pid, timing['quiet'], boot_end)
            refuse(record['boot']['ready'], 'subject')
            ctx = {'work': work, 'chaos': chaos, 'gate': gate,
                   'allowed': lambda: allowed_sockets(udp_rows()), 'alive': lambda: usim.poll() is None,
                   'keys': lambda symbols: shown['step'](xinput, env, window, usim.pid, symbols),
                   'read': lambda rows: shown['read'](window, usim.pid, rows)}
            for protocol in ('supdup', 'telnet'):
                ladders[protocol] = ladder_protocol(protocol, plan, ctx, scripts[protocol],
                                                    min(end, time.monotonic() + timing['ladder']))
            refuse(attest(usim.pid), 'containment')
        finally:
            if usim.poll() is None:
                usim.terminate()
                try:
                    usim.wait(timeout=5)
                except subprocess.TimeoutExpired:
                    usim.kill()
                    usim.wait()
            log.join(5)
            record['messages'] = dict(log.counts)
            control.close()
            server.join(2)
            owned.close()
    return ladders


def run(role, generation, plan):
    require('scripts/e2e-device-view.py' in plan['files'])
    runpy.run_path(str(HERE / 'e2e-device-view.py'))['device_view']('cadr-udp')
    end = time.monotonic() + plan['generations'][generation]['deadline']
    if role == 'probe':
        return probe(plan)
    work = VAULT / 'cadr'
    work.mkdir(mode=0o700)
    os.chdir(work)
    if role == 'acceptance':
        return acceptance(plan, work)
    return ladder(plan, work, end)


def main(args):
    if len(args) != 4 or args[0] not in ROLES or not re.fullmatch('[A-Za-z0-9_-]{1,255}', args[1]) or \
            not re.fullmatch('[0-9a-f]{64}', args[3]):
        return 69
    preflight(HERE)
    plan = booking(Path(args[2]), args[3], args[1], args[0], HERE.parent)
    codec = runpy.run_path(str(HERE / 'cadr-export.py'))
    try:
        record = run(args[0], args[1], plan)
    except Refusal as refusal:
        record = {'status': 'failed', 'reason': refusal.reason}
    except (OSError, ValueError, KeyError, IndexError, TypeError, subprocess.SubprocessError):
        record = {'status': 'failed', 'reason': 'state'}
    data = codec['encode'](record)
    try:
        codec['inner'](data)
    except ValueError:
        data = codec['failed']('schema')
    os.write(1, data + b'\n')
    return 0 if record['status'] != 'failed' else 70


if __name__ == '__main__':
    try:
        sys.exit(main(sys.argv[1:]))
    except (OSError, ValueError, KeyError, IndexError, subprocess.SubprocessError):
        sys.exit(70)
