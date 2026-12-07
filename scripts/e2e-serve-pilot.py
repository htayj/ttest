import hashlib
import json
import os
from pathlib import Path
import re
import sys

ROOT = Path(__file__).resolve().parents[1]
REPOSITORY_ROLES = {'fixture-peer': 'tests/serve-pilot-peer.py'}
SERVER = ROOT / 'scripts/serve-pilot.lisp'
DISPATCH = ROOT / 'scripts/e2e-dispatch.py'
LISTEN_HOST, LISTEN_PORT = '127.0.0.1', 10023
LISTEN_HEX = '0100007F:2727'
CLIENT_STDERR_BOUND = 65536
PTY_BOUND = 1 << 20
SESSION_LIMIT = 90
LOAD_LIMIT = 300
CLIENT_EXIT_WAIT = 5
STORE = re.compile(r'/nix/store/[0-9a-z]{32}-[^/]+')
LEASE_VARIABLES = ('NAMESPACE', 'TTEST_DISPATCH_PID', 'TTEST_DISPATCH_DIR_FD', 'XDG_RUNTIME_DIR', 'TTEST_QMP_SOCKET')
SERVE_REFUSAL = 'The scripted serve route requires a lease-local Unix display endpoint'

MODES = {
    'inetutils-telnet': {'protocol': 'telnet', 'client': 'inetutils-telnet', 'args': ['127.0.0.1', '10023']},
    'plink-telnet': {'protocol': 'telnet', 'client': 'plink', 'args': ['-batch', '-telnet', '-P', '10023', '127.0.0.1']},
    'plink-supdup': {'protocol': 'supdup', 'client': 'plink', 'args': ['-batch', '-supdup', '-P', '10023', '127.0.0.1']},
}
FIXTURE_BEHAVIOURS = {
    'telnet': ('conform', 'foreign-dial', 'second-dial', 'squatter', 'no-dial', 'ignore-close', 'flood', 'silent',
               'late', 'stderr-token', 'echo-late', 'no-timing', 'binary'),
    'supdup': ('conform', 'no-cursor'),
}
AUXILIARY = {'foreign-dial': 'foreign-dial', 'squatter': 'squatter'}
for _protocol, _behaviours in FIXTURE_BEHAVIOURS.items():
    for _behaviour in _behaviours:
        MODES[f'fixture-{_protocol}:{_behaviour}'] = {
            'protocol': _protocol, 'client': 'fixture',
            'behaviour': 'conform' if _behaviour in AUXILIARY else _behaviour, 'aux': AUXILIARY.get(_behaviour)}
CLI_ROWS = {
    'cli:serve-tcp': ['bin/ttest', 'serve', '--protocol', 'telnet', '--listen', 'tcp:127.0.0.1:10023'],
    'cli:e2e-plink': ['bin/ttest', 'e2e', '--terminal', 'plink', '--subject', 'plink-telnet', '--standard', 'telnet-nvt',
                      '--catalog-root', 'tests/fixtures/serve-pilot/catalog', '--out', 'OUT/cli-run/run.lisp'],
}
PROGRAMS = {'plink': ['plink', 'sbcl'], 'inetutils-telnet': ['inetutils-telnet', 'sbcl'],
            'fixture': ['fixture-peer', 'fixture-python', 'sbcl']}


class Refusal(Exception):
    def __init__(self, kind, detail='', **evidence):
        super().__init__(f'{kind}: {detail}')
        self.kind, self.detail, self.evidence = kind, detail, evidence


class Abort(Exception):
    pass


def sha256_bytes(data):
    return hashlib.sha256(data).hexdigest()


def sha256_file(path):
    with open(path, 'rb') as stream:
        return hashlib.file_digest(stream, 'sha256').hexdigest()


def git_blob(data):
    return hashlib.sha1(b'blob %d\0' % len(data) + data).hexdigest()


def canonical_sha256(entry):
    return sha256_bytes(json.dumps(entry, sort_keys=True, separators=(',', ':')).encode())


def write_json(path, value):
    tmp = Path(str(path) + '.partial')
    with open(tmp, 'x') as stream:
        json.dump(value, stream, indent=1, sort_keys=True)
        stream.write('\n')
    os.replace(tmp, path)


def programs_for(mode):
    if mode in CLI_ROWS:
        return []
    return sorted(PROGRAMS[MODES[mode]['client']])


def lease_guard(python=None):
    import subprocess
    result = subprocess.run([python or sys.executable, '-I', str(DISPATCH), '--check-netns'],
                            stdin=subprocess.DEVNULL, capture_output=True, text=True, timeout=40)
    return result.returncode == 0, result.stderr.strip()


def load_booking(path, expected):
    data = Path(path).read_bytes()
    if sha256_bytes(data) != expected:
        raise Refusal('pin-mismatch', 'booking bytes differ from the passed digest')
    return json.loads(data), data


def check_store_pin(name, pin):
    store = pin.get('store', '')
    if not STORE.fullmatch(store):
        raise Refusal('pin-mismatch', f'{name}: store path is not a store output')
    for key in ('file', 'exe'):
        path = pin.get(key, '')
        if not path.startswith('/nix/store/') or '/../' in path or path.endswith('/..'):
            raise Refusal('pin-mismatch', f'{name}: {key} is not a store file')
        if not os.path.realpath(path).startswith('/nix/store/'):
            raise Refusal('pin-mismatch', f'{name}: {key} resolves outside the store')
        if not Path(os.path.realpath(path)).is_file():
            raise Refusal('pin-mismatch', f'{name}: {key} is not a regular file')
    if not (pin['file'].startswith(store + '/')):
        raise Refusal('pin-mismatch', f'{name}: file is outside its store output')
    if pin.get('gcroot') is not None and os.path.realpath(pin['gcroot']) != store:
        raise Refusal('pin-mismatch', f'{name}: gcroot does not resolve to the pinned output')
    if sha256_file(pin['file']) != pin['sha256']:
        raise Refusal('pin-mismatch', f'{name}: file digest differs from the pin')
    if sha256_file(pin['exe']) != pin['exe_sha256']:
        raise Refusal('pin-mismatch', f'{name}: executable digest differs from the pin')
    return pin['sha256']


def check_repository_pin(name, pin, booking, root):
    if Path(booking['checkout']).resolve() != Path(root).resolve():
        raise Refusal('pin-mismatch', f'{name}: launcher root is not the booked checkout')
    relative = pin.get('path', '')
    if relative != REPOSITORY_ROLES.get(name):
        raise Refusal('pin-mismatch', f'{name}: repository path is not the file the launcher runs for this role')
    parts = relative.split('/')
    if not relative or relative.startswith('/') or any(part in ('', '.', '..') for part in parts):
        raise Refusal('pin-mismatch', f'{name}: repository path is not a plain relative path')
    if pin.get('tree') != booking['tree']:
        raise Refusal('pin-mismatch', f'{name}: pinned tree is not the booked tree')
    path = Path(os.path.realpath(root)) / relative
    try:
        info = os.lstat(path)
    except OSError:
        raise Refusal('pin-mismatch', f'{name}: file absent')
    if os.path.realpath(path) != str(path) or not (path.is_file() and not path.is_symlink() and info.st_nlink >= 1):
        raise Refusal('pin-mismatch', f'{name}: not a regular file at its own path')
    data = path.read_bytes()
    if sha256_bytes(data) != pin['sha256']:
        raise Refusal('pin-mismatch', f'{name}: file digest differs from the pin')
    if git_blob(data) != pin['blob']:
        raise Refusal('pin-mismatch', f'{name}: file is not the blob of the booked tree')
    return pin['sha256'], str(path)


def check_pins(booking, generation, root=ROOT):
    entry = booking['generations'][generation]
    data = Path(booking['pins_path']).read_bytes()
    pins_sha = sha256_bytes(data)
    if pins_sha != booking['pins_sha256']:
        raise Refusal('pin-mismatch', 'pins file differs from the booking')
    entries = json.loads(data)['entries']
    booked = entry['programs']
    if sorted(item['name'] for item in booked) != programs_for(entry['mode']):
        raise Refusal('pin-mismatch', 'booked programs differ from the mode table')
    checked = {}
    for item in booked:
        pin = entries.get(item['name'])
        if pin is None:
            raise Refusal('pin-mismatch', f'{item["name"]}: missing pin entry')
        if canonical_sha256(pin) != item['entry_sha256'] or pin.get('sha256') != item['sha256']:
            raise Refusal('pin-mismatch', f'{item["name"]}: pin entry differs from the booking')
        if pin.get('class') == 'store':
            digest, path = check_store_pin(item['name'], pin), pin['file']
        elif pin.get('class') == 'repository':
            digest, path = check_repository_pin(item['name'], pin, booking, root)
        else:
            raise Refusal('pin-mismatch', f'{item["name"]}: unknown pin class')
        checked[item['name']] = {'pin': pin, 'entry_sha256': item['entry_sha256'], 'file_sha256': digest, 'path': path}
    return pins_sha, checked


def client_environment(home):
    return {'LC_ALL': 'C', 'TERM': 'dumb', 'HOME': str(home)}


def auxiliary_environment(home, namespace):
    return {'LC_ALL': 'C', 'HOME': str(home), 'NAMESPACE': namespace}


def server_environment(home, cache, namespace, python):
    return {'LC_ALL': 'C', 'HOME': str(home), 'XDG_CACHE_HOME': cache, 'NAMESPACE': namespace,
            'PATH': str(Path(python).parent), 'CL_SOURCE_REGISTRY': str(ROOT) + '/'}


def wrapped_environment(env, wrapper):
    result = dict(env)
    for name, value in wrapper['set']:
        result[name] = value
    for name, separator, value, checked in wrapper['prefix']:
        old = result.get(name)
        if old is None:
            result[name] = value
        elif checked:
            rest = [part for part in old.split(separator) if part != value]
            result[name] = separator.join([value] + rest) if rest else value
        else:
            result[name] = value + separator + old
    return result


def proc_path(proc, *parts):
    return Path(proc).joinpath(*map(str, parts))


def read_environ(pid, proc='/proc'):
    data = proc_path(proc, pid, 'environ').read_bytes()
    return dict(item.split('=', 1) for item in data.decode('utf-8', 'surrogateescape').split('\0') if item)


def read_cmdline(pid, proc='/proc'):
    data = proc_path(proc, pid, 'cmdline').read_bytes()
    return data.decode('utf-8', 'surrogateescape').split('\0')[:-1]


def start_time(pid, proc='/proc'):
    return int(proc_path(proc, pid, 'stat').read_text().rsplit(')', 1)[1].split()[19])


def parent_of(pid, proc='/proc'):
    return int(proc_path(proc, pid, 'stat').read_text().rsplit(')', 1)[1].split()[1])


def descendants(root, proc='/proc'):
    parents = {}
    for entry in Path(proc).iterdir():
        if entry.name.isdecimal():
            try:
                parents[int(entry.name)] = parent_of(entry.name, proc)
            except (FileNotFoundError, ProcessLookupError, IndexError, ValueError):
                pass
    found, frontier = set(), {root}
    while frontier:
        frontier = {pid for pid, parent in parents.items() if parent in frontier} - found
        found |= frontier
    return found


def socket_inodes(pid, proc='/proc'):
    result = {}
    try:
        entries = list(proc_path(proc, pid, 'fd').iterdir())
    except (FileNotFoundError, PermissionError):
        return result
    for link in entries:
        try:
            target = os.readlink(link)
        except OSError:
            continue
        match = re.fullmatch(r'socket:\[(\d+)\]', target)
        if match:
            result.setdefault(int(match.group(1)), []).append(int(link.name))
    return result


def holders(inode, pids, proc='/proc'):
    return sorted(pid for pid in pids if inode in socket_inodes(pid, proc))


def parse_address(text):
    host, port = text.split(':')
    if len(host) != 8:
        raise ValueError('not an IPv4 address')
    octets = bytes.fromhex(host)[::-1]
    return '.'.join(map(str, octets)), int(port, 16)


def parse_tcp(text):
    lines = text.splitlines()
    if not lines or lines[0].split()[:4] != ['sl', 'local_address', 'rem_address', 'st']:
        raise ValueError('malformed tcp table header')
    rows = []
    for line in lines[1:]:
        fields = line.split()
        if len(fields) < 10:
            raise ValueError('malformed tcp row')
        rows.append({'local': fields[1], 'remote': fields[2], 'state': fields[3], 'uid': int(fields[7]),
                     'inode': int(fields[9])})
    return rows


def parse_unix_listeners(text):
    lines = text.splitlines()
    if not lines or not lines[0].startswith('Num'):
        raise ValueError('malformed unix table header')
    listeners = []
    for line in lines[1:]:
        fields = line.split()
        if len(fields) < 7:
            raise ValueError('malformed unix row')
        if int(fields[3], 16) & 0x10000 or fields[5] == '01' and int(fields[3], 16):
            listeners.append({'inode': int(fields[6]), 'path': fields[7] if len(fields) > 7 else ''})
    return listeners


def read_inventory(proc='/proc'):
    sample = {'tcp': [], 'anomalies': []}
    for name in ('tcp', 'tcp6', 'udp', 'udp6', 'unix'):
        try:
            text = proc_path(proc, 'net', name).read_text()
        except OSError as error:
            sample['anomalies'].append(f'{name} unreadable: {error.strerror}')
            continue
        try:
            if name == 'tcp':
                sample['tcp'] = parse_tcp(text)
            elif name == 'unix':
                for listener in parse_unix_listeners(text):
                    sample['anomalies'].append(f'unix listener inode {listener["inode"]}')
            elif len(text.splitlines()) > 1:
                sample['anomalies'].append(f'{name} has {len(text.splitlines()) - 1} rows')
        except ValueError as error:
            sample['anomalies'].append(f'{name} {error}')
    return sample


def inventory_empty(sample):
    return not sample['tcp'] and not sample['anomalies']


def session_tuple_ok(row, port):
    return {row['local'], row['remote']} == {LISTEN_HEX, f'0100007F:{port:04X}'}


def teardown_clean(sample, port):
    if sample['anomalies']:
        return False
    return all(row['state'] == '06' and row['inode'] == 0 and port is not None and session_tuple_ok(row, port)
               for row in sample['tcp'])


def listener_rows(sample):
    return [row for row in sample['tcp'] if row['state'] == '0A']


def verify_listener(sample, server_pid, fd, pids, proc='/proc'):
    rows = listener_rows(sample)
    if sample['anomalies'] or len(sample['tcp']) != 1 or len(rows) != 1:
        raise Refusal('listener-anomaly', 'expected exactly one TCP row, the pilot listener', sample=sample)
    row = rows[0]
    if row['local'] != LISTEN_HEX or row['remote'] != '00000000:0000' or row['uid'] != os.getuid() or not row['inode']:
        raise Refusal('listener-anomaly', 'listener row is not 127.0.0.1:10023 owned by this user', sample=sample)
    if os.readlink(proc_path(proc, server_pid, 'fd', fd)) != f'socket:[{row["inode"]}]':
        raise Refusal('listener-anomaly', 'reported listener descriptor is not the listening socket')
    if holders(row['inode'], pids, proc) != [server_pid]:
        raise Refusal('listener-anomaly', 'listener inode is held by another process')
    return row['inode']


def ephemeral_range(proc='/proc'):
    low, high = proc_path(proc, 'sys/net/ipv4/ip_local_port_range').read_text().split()
    return int(low), int(high)


def verify_identity(accepted, server_pid, client_pid, listener_inode, sample, pids, proc='/proc'):
    step = 'step 1'
    try:
        if accepted['sockname'] != [LISTEN_HOST, LISTEN_PORT]:
            raise ValueError('accepted socket is not bound to the listener address')
        host, port = accepted['peername']
        low, high = ephemeral_range(proc)
        if host != LISTEN_HOST or port == LISTEN_PORT or not low <= port <= high:
            raise ValueError(f'peer {host}:{port} is not an ephemeral loopback port')
        step = 'step 2'
        local_port = f'0100007F:{port:04X}'
        server_rows = [r for r in sample['tcp'] if r['local'] == LISTEN_HEX and r['remote'] == local_port and r['state'] == '01']
        client_rows = [r for r in sample['tcp'] if r['local'] == local_port and r['remote'] == LISTEN_HEX and r['state'] == '01']
        if len(server_rows) != 1 or len(client_rows) != 1:
            raise ValueError('expected exactly one established row per end')
        accepted_inode, connected_inode = server_rows[0]['inode'], client_rows[0]['inode']
        step = 'step 3'
        if os.readlink(proc_path(proc, server_pid, 'fd', accepted['fd'])) != f'socket:[{accepted_inode}]':
            raise ValueError('reported descriptor does not hold the accepted socket')
        server_holders = holders(accepted_inode, pids, proc)
        if server_holders != [server_pid]:
            raise ValueError(f'accepted socket holders {server_holders}')
        step = 'step 4'
        client_holders = holders(connected_inode, pids, proc)
        if client_holders != [client_pid]:
            raise ValueError(f'client socket holders {client_holders}, expected [{client_pid}]')
        step = 'step 5'
        inodes = {accepted_inode, connected_inode, listener_inode}
        if 0 in inodes or len(inodes) != 3:
            raise ValueError('inodes are zero or not distinct')
        if connected_inode in socket_inodes(server_pid, proc) or {accepted_inode, listener_inode} & set(socket_inodes(client_pid, proc)):
            raise ValueError('a process holds the other end')
        step = 'step 6'
        if sample['anomalies'] or sorted(r['inode'] for r in sample['tcp']) != sorted(inodes):
            raise ValueError('connected inventory is not exactly listener, accepted and connected')
    except (ValueError, OSError, KeyError, TypeError) as error:
        raise Refusal('foreign-connection', f'{step}: {error}', holders_of_client_end=locals().get('client_holders'))
    return {
        'accepted': {'local': [LISTEN_HOST, LISTEN_PORT], 'remote': [LISTEN_HOST, port], 'inode': accepted_inode,
                     'owner_pid': server_pid, 'fds': socket_inodes(server_pid, proc).get(accepted_inode, []),
                     'holders': server_holders},
        'connected': {'local': [LISTEN_HOST, port], 'remote': [LISTEN_HOST, LISTEN_PORT], 'inode': connected_inode,
                      'owner_pid': client_pid, 'fds': socket_inodes(client_pid, proc).get(connected_inode, []),
                      'holders': client_holders},
        'listener_inode': listener_inode,
        'start_times': {str(server_pid): start_time(server_pid, proc), str(client_pid): start_time(client_pid, proc)},
    }


def credit_display(token, keys, pty_out, cut, pty_in_at_cut, client_stderr, rx_keys_slice, rx_all, delivered=True):
    if pty_in_at_cut:
        raise Abort('keyboard input before the display cut')
    if token.encode() in pty_in_at_cut or keys in token or token in keys:
        raise Abort('display and keys tokens are not independent')
    before = pty_out[:cut]
    found = before.find(token.encode())
    witness = {'display': 'stdout' if found >= 0 else 'neither', 'offset': found if found >= 0 else None,
               'pixel': 'not applicable: no owned window', 'display_limit': 'fd0-or-tty-indistinguishable',
               'flags': []}
    if token.encode() in client_stderr:
        witness['flags'].append('display-on-stderr')
    if found < 0 and token.encode() in pty_out[cut:]:
        witness['flags'].append('display-after-typing')
    if token.encode() in rx_all:
        witness['flags'].append('display-returned')
    position = rx_keys_slice.find(keys.encode())
    if position >= 0:
        tail = rx_keys_slice[position + len(keys):position + len(keys) + 2]
        witness['returned_input'] = {b'\r\n': 'cr-lf', b'\r\0': 'cr-nul'}.get(tail) or (
            {13: 'cr', 10: 'lf'}.get(tail[0]) if tail else 'none')
    else:
        witness['returned_input'] = 'absent'
    witness['local_echo'] = keys.encode() in pty_out[cut:]
    if not delivered:
        witness.update(returned_input=None, local_echo=None)
        witness['flags'].append('keys-undelivered')
    return witness


def phase_slices(journal_text, rx, tx):
    opens, phases, current = [], {}, None
    for line in journal_text.splitlines():
        seq, kind, *rest = line.split()
        if kind == 'open':
            current = rest[0]
            opens.append(current)
            phases[current] = {'rx': b'', 'tx': b''}
        else:
            offset, length = int(rest[0]), int(rest[1])
            data = (rx if kind == 'rx' else tx)[offset:offset + length]
            phases[current][kind] += data
    return opens, phases


def main_guard():
    ok, detail = lease_guard()
    print(json.dumps({'guard': 'ok' if ok else 'not-in-lease-netns', 'detail': detail}))
    return 0 if ok else 3


def run(booking_path, booking_sha, generation):
    booking, _ = load_booking(booking_path, booking_sha)
    entry = booking['generations'][generation]
    out = Path(entry['out'])
    if not out.is_absolute():
        raise Abort('booked output path is not absolute')
    out.mkdir(mode=0o700)
    home = out / 'home'
    home.mkdir(mode=0o700)
    record = {'schema': 'h4a-pilot/1', 'status': 'diagnostic', 'admissible': False, 'scored': False,
              'generation': generation, 'mode': entry['mode'], 'role': entry['role'], 'booking_sha256': booking_sha,
              'tree': booking['tree'], 'stage': 'entry', 'refusal': None, 'inventory': [], 'server': {'pid': None},
              'order_basis': 'server-syscall-order',
              'digests': {'launcher': sha256_file(__file__), 'server': sha256_file(SERVER)}}
    status = 0
    try:
        ok, detail = lease_guard()
        record['guard'] = {'ok': ok, 'detail': detail}
        if not ok:
            raise Refusal('not-in-lease-netns', detail)
        record['pins_sha256'], pins = check_pins(booking, generation)
        record['programs'] = {name: {'entry_sha256': item['entry_sha256'], 'file_sha256': item['file_sha256']}
                              for name, item in pins.items()}
        session = Session(entry, out, home, pins, record)
        session.execute()
    except Refusal as refusal:
        record['refusal'] = {'class': refusal.kind, 'detail': refusal.detail,
                             'phase': record.get('server', {}).get('refusal_phase'),
                             'evidence': refusal.evidence}
        status = 3
    except Abort as abort:
        record['abort'] = str(abort)
        status = 4
    finally:
        record['manifest'] = sorted(str(p.relative_to(out)) for p in out.rglob('*') if p.is_file())
        write_json(out / 'record.json', record)
    return status


class Session:
    def __init__(self, entry, out, home, pins, record):
        self.entry, self.out, self.home, self.pins, self.record = entry, out, home, pins, record
        self.mode = MODES[entry['mode']]
        self.protocol = self.mode['protocol']
        self.server = self.client = self.aux = None
        self.lines = []
        self.buffers = {}
        self.closed = set()
        self.pty_out = bytearray()
        self.pty_in = bytearray()
        self.client_stderr = bytearray()
        self.master = None
        self.port = None
        self.files = {}

    def sample(self, label):
        import time
        value = read_inventory()
        value['label'] = label
        value['t'] = round(time.monotonic(), 3)
        self.record['inventory'].append(value)
        return value

    def tree(self):
        return descendants(os.getpid()) | {os.getpid()}

    def stage(self, name):
        self.record['stage'] = name

    def spawn_peer(self, behaviour, env, stdin, stdout, stderr, session=False):
        import fcntl
        import subprocess
        import termios
        python = self.pins['fixture-python']['pin']['file']
        argv = [python, '-I', '-B', self.pins['fixture-peer']['path'], self.protocol, behaviour]
        controlling = (lambda: fcntl.ioctl(0, termios.TIOCSCTTY, 0)) if session else None
        return subprocess.Popen(argv, stdin=stdin, stdout=stdout, stderr=stderr, env=env, cwd=str(self.home),
                                close_fds=True, start_new_session=session, preexec_fn=controlling), argv

    def check_process(self, process, argv, exe, env, label):
        import time
        deadline = time.monotonic() + 2
        while True:
            try:
                actual = os.readlink(f'/proc/{process.pid}/exe')
            except OSError:
                actual = None
            if actual == exe or time.monotonic() > deadline:
                break
            time.sleep(0.01)
        observed = {'exe': actual, 'cmdline': read_cmdline(process.pid), 'environ_keys': None,
                    'cwd': os.readlink(f'/proc/{process.pid}/cwd')}
        environ = read_environ(process.pid)
        observed['environ_matches'] = environ == env
        observed['environ_keys'] = sorted(environ)
        self.record.setdefault('processes', {})[label] = {
            'pid': process.pid, 'start_time': start_time(process.pid), 'argv': argv, **observed}
        if actual != exe:
            raise Refusal('pin-mismatch', f'{label}: /proc exe {actual} is not {exe}')
        if observed['cmdline'] != argv:
            raise Refusal('pin-mismatch', f'{label}: command line differs from the mode table')
        if environ != env:
            raise Refusal('pin-mismatch', f'{label}: environment differs from its role list')

    def read_line(self, fd, deadline):
        import select
        import time
        while True:
            buffer = self.buffers.setdefault(fd, bytearray())
            if b'\n' in buffer:
                line, _, rest = bytes(buffer).partition(b'\n')
                self.buffers[fd] = bytearray(rest)
                return line.decode()
            if fd in self.closed:
                rest, self.buffers[fd] = bytes(buffer), bytearray()
                return rest.decode()
            remaining = deadline - time.monotonic()
            if remaining <= 0:
                return None
            self.pump(min(remaining, 0.1), extra=[fd])

    def pump(self, timeout, extra=()):
        import select
        readers = [fd for fd in extra if fd not in self.closed]
        if self.master is not None:
            readers.append(self.master)
        if 'stderr' in self.files:
            readers.append(self.files['stderr'])
        ready, _, _ = select.select(readers, [], [], max(0, timeout))
        for fd in ready:
            try:
                data = os.read(fd, 65536)
            except OSError:
                data = b''
            if fd == self.master:
                if not data:
                    os.close(self.master)
                    self.files['pty.out'].close()
                    self.master = None
                    continue
                self.pty_out += data
                self.files['pty.out'].write(data)
                self.files['pty.out'].flush()
                if len(self.pty_out) > PTY_BOUND:
                    raise Refusal('bound-exceeded', 'pty output exceeded 1 MiB')
            elif fd == self.files.get('stderr'):
                if not data:
                    os.close(fd)
                    del self.files['stderr']
                    continue
                self.client_stderr += data
                self.files['client.stderr'].write(data)
                self.files['client.stderr'].flush()
                if len(self.client_stderr) > CLIENT_STDERR_BOUND:
                    raise Refusal('bound-exceeded', 'client stderr exceeded 64 KiB')
            elif data:
                self.buffers.setdefault(fd, bytearray()).extend(data)
            else:
                self.closed.add(fd)

    def server_event(self, deadline):
        line = self.read_line(self.server.stdout.fileno(), deadline)
        if line is None:
            if self.server.poll() is not None:
                raise Abort(f'serve side exited with {self.server.returncode}')
            raise Abort('serve side did not answer before its deadline')
        if not line:
            raise Abort(f'serve side closed its output (exit {self.server.poll()})')
        event = json.loads(line)
        self.record['server'].setdefault('events', []).append(event.get('event'))
        return event

    def tell(self, word):
        self.server.stdin.write((word + '\n').encode())
        self.server.stdin.flush()

    def server_refusal(self, event):
        self.record['server']['result'] = event.get('result')
        self.record['server']['refusal_phase'] = event.get('phase')
        raise Refusal(event['class'], event.get('detail', ''))

    def execute(self):
        try:
            self.execute_stages()
        finally:
            self.teardown()

    def start_aux(self, behaviour, env):
        import subprocess
        import time
        stderr = open(self.out / 'aux.stderr', 'xb')
        self.aux, argv = self.spawn_peer(behaviour, env, subprocess.DEVNULL, subprocess.PIPE, stderr)
        stderr.close()
        self.check_process(self.aux, argv, os.path.realpath(self.pins['fixture-python']['pin']['exe']), env, 'aux')
        return [json.loads(line) for line in (self.read_line(self.aux.stdout.fileno(), time.monotonic() + 10)
                                              for _ in range(2 if behaviour == 'squatter' else 1)) if line]

    def baseline_squatter(self):
        namespace = os.environ['NAMESPACE']
        env = auxiliary_environment(self.home, namespace)
        lines = self.start_aux('squatter', env)
        checks = {'aux_guard_ok': bool(lines) and lines[0].get('guard') == 0,
                  'aux_environment': self.record['processes']['aux']['environ_matches']}
        sample = self.sample('baseline')
        listening = lines[1] if len(lines) > 1 else {}
        rows = sample['tcp']
        owned = False
        if listening.get('listening') and len(rows) == 1 and rows[0]['state'] == '0A' and rows[0]['local'] == LISTEN_HEX:
            try:
                owned = (os.readlink(f'/proc/{self.aux.pid}/fd/{listening["fd"]}') == f'socket:[{rows[0]["inode"]}]'
                         and holders(rows[0]['inode'], self.tree()) == [self.aux.pid])
            except OSError:
                owned = False
        checks['aux_listener_owned'] = owned
        checks['pilot_bound_nothing'] = self.server is None and not socket_inodes(os.getpid())
        self.record['aux'] = {'lines': lines, 'checks': checks}
        if not all(checks.values()):
            raise Abort(f'aux-not-established: {checks}')
        raise Refusal('baseline-not-empty', 'a listener already exists in the namespace', **checks)

    def execute_stages(self):
        import secrets
        import subprocess
        import time
        self.stage('baseline')
        if self.mode.get('aux') == 'squatter':
            self.baseline_squatter()
        if not inventory_empty(self.sample('baseline')):
            raise Refusal('baseline-not-empty', 'the namespace already has sockets')
        self.stage('listen')
        sbcl = self.pins['sbcl']['pin']
        python = os.path.realpath(sys.executable)
        env = server_environment(self.home, os.environ['XDG_CACHE_HOME'], os.environ['NAMESPACE'], python)
        argv = [sbcl['file'], '--script', str(SERVER), self.protocol, str(self.out), python, str(DISPATCH)]
        stderr = open(self.out / 'server.stderr', 'xb')
        self.server = subprocess.Popen(argv, stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=stderr,
                                       env=env, cwd=str(self.out), close_fds=True)
        stderr.close()
        self.record['server']['pid'] = self.server.pid
        event = self.server_event(time.monotonic() + LOAD_LIMIT)
        if event.get('event') != 'loaded':
            raise Abort(f'unexpected serve event {event}')
        wrapper = sbcl['wrapper']
        self.check_process(self.server, [wrapper['exec'], *wrapper['add_flags'], *argv[1:]], sbcl['exe'],
                           wrapped_environment(env, wrapper), 'server')
        self.tell('listen')
        event = self.server_event(time.monotonic() + 45)
        if event.get('event') == 'refusal':
            self.server_refusal(event)
        listener = verify_listener(self.sample('listening'), self.server.pid, event['fd'], self.tree())
        self.record['listener'] = {'inode': listener, 'fd': event['fd'], 'sockname': event['sockname'],
                                   'server_guard': event.get('guard'), 'launcher_guard': self.record['guard']['ok']}
        self.stage('spawn')
        client_env = client_environment(self.home)
        if self.mode.get('aux') == 'foreign-dial':
            lines = self.start_aux('foreign-dial', client_env)
            self.record['aux'] = {'lines': lines}
        self.spawn_client(client_env)
        self.tell('accept')
        deadline = time.monotonic() + 15
        next_sample = 0
        while True:
            if time.monotonic() >= next_sample:
                self.sample('waiting')
                next_sample = time.monotonic() + 0.5
            fd = self.server.stdout.fileno()
            line = self.read_line(fd, min(deadline, time.monotonic() + 0.5))
            if line is not None:
                event = json.loads(line)
                break
            if time.monotonic() >= deadline:
                raise Abort('serve side did not report accept')
        if event.get('event') == 'refusal':
            self.server_refusal(event)
        self.stage('identity')
        connected = self.sample('connected')
        try:
            identity = verify_identity(event, self.server.pid, self.client.pid, listener, connected, self.tree())
        except Refusal as refusal:
            self.record['identity_failure'] = {'detail': refusal.detail,
                                               'aux_pid': self.aux.pid if self.aux else None,
                                               'client_end_holders': refusal.evidence.get('holders_of_client_end')}
            self.tell('abort')
            self.server_event(time.monotonic() + 10)
            raise
        self.record['tcp_identity'] = identity
        self.port = identity['connected']['local'][1]
        token = secrets.token_hex(16)
        self.record['tokens'] = {'display': token}
        self.tell('proceed ' + token)
        self.converse(token, time.monotonic() + SESSION_LIMIT)

    def spawn_client(self, env):
        import fcntl
        import struct
        import subprocess
        import termios
        master, slave = os.openpty()
        self.master = master
        rows, cols = (25, 81) if self.entry['role'] == 'geom' else (24, 80)
        fcntl.ioctl(slave, termios.TIOCSWINSZ, struct.pack('HHHH', rows, cols, 0, 0))
        device = os.fstat(slave)
        self.record['pty'] = {'dev': device.st_dev, 'ino': device.st_ino, 'rdev': device.st_rdev,
                              'rows': rows, 'cols': cols, 'termios': {'before': termios.tcgetattr(slave)[:4]}}
        self.files['pty.out'] = open(self.out / 'pty.out.bin', 'xb')
        self.files['pty.in'] = open(self.out / 'pty.in.bin', 'xb')
        self.files['client.stderr'] = open(self.out / 'client.stderr', 'xb')
        read_end, write_end = os.pipe()
        if self.mode['client'] == 'fixture':
            behaviour = self.mode['behaviour']
            self.client, argv = self.spawn_peer(behaviour, env, slave, slave, write_end, session=True)
            exe = os.path.realpath(self.pins['fixture-python']['pin']['exe'])
        else:
            pin = self.pins[self.mode['client']]['pin']
            argv = [pin['file'], *self.mode['args']]
            self.client = subprocess.Popen(argv, stdin=slave, stdout=slave, stderr=write_end, env=env,
                                           cwd=str(self.home), close_fds=True, start_new_session=True,
                                           preexec_fn=lambda: fcntl.ioctl(0, termios.TIOCSCTTY, 0))
            exe = pin['exe']
        os.close(slave)
        os.close(write_end)
        os.set_blocking(read_end, False)
        self.files['stderr'] = read_end
        self.check_process(self.client, argv, exe, env, 'client')
        if self.record['processes']['client']['cwd'] != str(self.home):
            raise Refusal('pin-mismatch', 'client working directory is not OUT/home')

    def drain_pty(self):
        import time
        end = time.monotonic() + 0.2
        while self.master is not None and time.monotonic() < end:
            self.pump(0.02)

    def type_keys(self, data):
        written = 0
        while self.master is not None and written < len(data):
            try:
                count = os.write(self.master, data[written:])
            except OSError:
                break
            if count <= 0:
                break
            written += count
        self.pty_in += data[:written]
        self.files['pty.in'].write(data[:written])
        self.files['pty.in'].flush()
        self.record['pty']['keys_written'] = written
        return written

    def converse(self, token, deadline):
        import fcntl
        import secrets
        import struct
        import termios
        import time
        self.stage('session')
        keys = None
        while True:
            event = self.server_event(deadline)
            kind = event.get('event')
            if kind == 'need':
                what = event['what']
                if what == 'display-cut':
                    self.drain_pty()
                    cut = len(self.pty_out)
                    if self.pty_in:
                        raise Abort('keyboard input before the display cut')
                    self.record['display_cut'] = cut
                    if self.master is not None:
                        self.record['pty']['termios']['handshake'] = termios.tcgetattr(self.master)[:4]
                elif what == 'type-keys':
                    keys = secrets.token_hex(16)
                    if keys in token or token in keys:
                        raise Abort('keys token overlaps the display token')
                    self.record['tokens']['keys'] = keys
                    self.type_keys(keys.encode() + b'\r')
                elif what == 'resize':
                    if self.master is not None:
                        fcntl.ioctl(self.master, termios.TIOCSWINSZ, struct.pack('HHHH', 25, 81, 0, 0))
                    self.record['pty']['resized'] = [25, 81]
                self.tell('done')
            elif kind == 'second-pending':
                sample = self.sample('second-pending')
                pids = self.tree()
                sample['holders'] = {str(row['inode']): holders(row['inode'], pids) for row in sample['tcp'] if row['inode']}
                self.tell('ack')
            elif kind == 'refusal':
                self.server_refusal(event)
            elif kind == 'finished':
                self.record['server']['result'] = event['result']
                self.stage('end')
                return
            else:
                raise Abort(f'unexpected serve event {kind}')

    def stop(self, process, label):
        import signal
        import subprocess
        if process is None:
            return
        outcome = {'forced': False}
        try:
            outcome['status'] = process.wait(0.5)
        except subprocess.TimeoutExpired:
            outcome['forced'] = True
            outcome['signals'] = ['TERM']
            try:
                os.killpg(process.pid, signal.SIGTERM) if label == 'client' else process.terminate()
            except ProcessLookupError:
                pass
            try:
                outcome['status'] = process.wait(1)
            except subprocess.TimeoutExpired:
                outcome['signals'].append('KILL')
                try:
                    os.killpg(process.pid, signal.SIGKILL) if label == 'client' else process.kill()
                except ProcessLookupError:
                    pass
                outcome['status'] = process.wait()
        self.record.setdefault('exits', {})[label] = outcome

    def teardown(self):
        import subprocess
        import termios
        import time
        primary = None
        try:
            end = time.monotonic() + CLIENT_EXIT_WAIT
            while self.client is not None and self.client.poll() is None and time.monotonic() < end:
                self.pump(0.05)
            self.stop(self.client, 'client')
            if self.client is not None:
                self.record['client_forced'] = self.record['exits']['client']['forced']
            self.drain_pty()
            if self.master is not None:
                try:
                    self.record['pty']['termios']['after'] = termios.tcgetattr(self.master)[:4]
                except termios.error:
                    pass
            self.stop(self.aux, 'aux')
            if self.server is not None:
                try:
                    self.tell('quit')
                    self.server.stdin.close()
                except (BrokenPipeError, OSError):
                    pass
                try:
                    self.record['server']['exit'] = self.server.wait(15)
                except subprocess.TimeoutExpired:
                    self.server.kill()
                    self.record['server']['exit'] = self.server.wait()
                    self.record['server']['killed'] = True
            if self.aux is not None and self.aux.stdout:
                self.aux.stdout.close()
            sample = self.sample('teardown')
            survivors = sorted(descendants(os.getpid()))
            self.record['survivors'] = survivors
            self.record['home_files'] = sorted(str(p.relative_to(self.home)) for p in self.home.rglob('*'))
            if self.record['stage'] == 'end' and (not teardown_clean(sample, self.port) or survivors):
                primary = Refusal('teardown-residue', f'survivors {survivors}', sample=sample)
        finally:
            for name, handle in list(self.files.items()):
                if name == 'stderr':
                    os.close(handle)
                else:
                    handle.close()
            if self.master is not None:
                os.close(self.master)
                self.master = None
        if self.record['stage'] == 'end':
            self.finish_witness()
        if primary is not None:
            raise primary

    def finish_witness(self):
        journal = (self.out / 'wire.journal').read_text()
        rx = (self.out / 'wire.rx.bin').read_bytes()
        tx = (self.out / 'wire.tx.bin').read_bytes()
        opens, slices = phase_slices(journal, rx, tx)
        keys_phase = 'T7' if self.protocol == 'telnet' else 'S4'
        keys = self.record['tokens'].get('keys', '')
        challenge = keys.encode() + b'\r'
        delivered = bool(keys) and bytes(self.pty_in) == challenge and self.record['pty'].get('keys_written') == len(challenge)
        self.record['witness'] = credit_display(
            self.record['tokens']['display'], keys, bytes(self.pty_out), self.record.get('display_cut', 0), b'',
            bytes(self.client_stderr), slices.get(keys_phase, {}).get('rx', b''), rx, delivered)
        if (self.out / 'handshake.json').exists():
            self.record['h_seal'] = sha256_file(self.out / 'handshake.json')


def cli(booking_path, booking_sha, generation):
    import subprocess
    import time
    booking, _ = load_booking(booking_path, booking_sha)
    entry = booking['generations'][generation]
    out = Path(entry['out'])
    argv = list(CLI_ROWS[entry['mode']])
    out.mkdir(mode=0o700)
    argv = [str(ROOT / argv[0])] + [str(out / a[4:]) if a.startswith('OUT/') else
                                     (str(ROOT / a) if a.startswith('tests/') else a) for a in argv[1:]]
    report = {'schema': 'h4a-cli/1', 'generation': generation, 'mode': entry['mode'], 'argv': argv, 'samples': []}
    ok, detail = lease_guard()
    report['guard'] = {'ok': ok, 'detail': detail}
    status = 3
    if ok:
        report['samples'].append({'label': 'baseline', **read_inventory()})
        env = {key: value for key, value in os.environ.items() if key not in ('DISPLAY', 'WAYLAND_DISPLAY', 'XAUTHORITY')}
        env['TTEST_CORE'] = ''
        with open(out / 'cli.stdout', 'xb') as stdout, open(out / 'cli.stderr', 'xb') as stderr:
            process = subprocess.Popen(argv, stdin=subprocess.DEVNULL, stdout=stdout, stderr=stderr, env=env,
                                       cwd=str(ROOT), close_fds=True)
            while process.poll() is None:
                report['samples'].append({'label': 'running', **read_inventory()})
                time.sleep(0.1)
            status = process.returncode
        report['samples'].append({'label': 'after', **read_inventory()})
        report['stdout_sha256'] = sha256_file(out / 'cli.stdout')
        report['stderr_sha256'] = sha256_file(out / 'cli.stderr')
    report['status'] = status
    write_json(out / 'cli.json', report)
    return status


def main(argv):
    if argv[:1] == ['guard'] and len(argv) == 1:
        return main_guard()
    if argv[:1] in (['run'], ['cli']) and len(argv) == 4:
        try:
            return (run if argv[0] == 'run' else cli)(*argv[1:])
        except Refusal as refusal:
            print(f'e2e-serve-pilot: refused before the session: {refusal}', file=sys.stderr)
            return 3
        except Abort as abort:
            print(f'e2e-serve-pilot: abort: {abort}', file=sys.stderr)
            return 4
    print('usage: e2e-serve-pilot.py guard | run BOOKING BOOKING_SHA256 GENERATION | cli BOOKING BOOKING_SHA256 GENERATION',
          file=sys.stderr)
    return 2


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
