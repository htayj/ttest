import hashlib
import importlib.util
import json
import os
from pathlib import Path
import re
import shutil
import socket
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[1]
FAILURES = []
CHECKS = [0]


def load(name, relative):
    spec = importlib.util.spec_from_file_location(name, ROOT / relative)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


L = load('pilot_launcher', 'scripts/e2e-serve-pilot.py')
RD = load('pilot_reduce', 'scripts/serve-pilot-reduce.py')
D = load('pilot_driver', 'scripts/serve-pilot-driver.py')
PEER = load('pilot_peer', 'tests/serve-pilot-peer.py')


def check(label, ok):
    CHECKS[0] += 1
    if not ok:
        FAILURES.append(label)
        print('FAIL', label)


def refused(label, kind, function, *args, module=L, exception=None):
    exception = exception or module.Refusal
    try:
        function(*args)
    except exception as error:
        check(f'{label} -> {kind}', error.kind == kind)
        if error.kind != kind:
            print('   got', error.kind, error.detail)
        return
    check(f'{label} -> {kind} (nothing raised)', False)


def sha(data):
    return hashlib.sha256(data).hexdigest()


WORK = Path(tempfile.mkdtemp(prefix='serve-pilot-test-'))


def fresh(name):
    path = WORK / name
    path.mkdir(parents=True)
    return path


HEADER = '  sl  local_address rem_address   st tx_queue rx_queue tr tm->when retrnsmt   uid  timeout inode\n'
UID = os.getuid()


def tcp_row(local, remote, state, inode, uid=UID):
    return f'   0: {local} {remote} {state} 00000000:00000000 00:00000000 00000000  {uid}        0 {inode} 1 0\n'


def canned_proc(name, tcp_rows='', tables=None, processes=None, port_range='32768 60999'):
    proc = fresh(name)
    (proc / 'net').mkdir()
    (proc / 'net/tcp').write_text(HEADER + tcp_rows)
    for table in ('tcp6', 'udp', 'udp6'):
        (proc / 'net' / table).write_text((tables or {}).get(table, HEADER))
    (proc / 'net/unix').write_text((tables or {}).get('unix', 'Num       RefCount Protocol Flags    Type St Inode Path\n'))
    (proc / 'sys/net/ipv4').mkdir(parents=True)
    (proc / 'sys/net/ipv4/ip_local_port_range').write_text(port_range + '\n')
    for pid, (parent, sockets) in (processes or {}).items():
        (proc / str(pid) / 'fd').mkdir(parents=True)
        (proc / str(pid) / 'stat').write_text(f'{pid} (x) S {parent} ' + ' '.join(['0'] * 17) + f' {pid * 10} 0\n')
        for fd, inode in sockets.items():
            os.symlink(f'socket:[{inode}]', proc / str(pid) / 'fd' / str(fd))
    return proc


empty = canned_proc('inv-empty')
check('inventory: empty namespace is empty', L.inventory_empty(L.read_inventory(empty)))
listener = tcp_row(L.LISTEN_HEX, '00000000:0000', '0A', 100)
check('inventory: exact listener row parsed',
      L.read_inventory(canned_proc('inv-listen', listener))['tcp'][0]['inode'] == 100)
two = L.read_inventory(canned_proc('inv-two', listener + tcp_row('0100007F:2728', '00000000:0000', '0A', 101)))
check('inventory: a second listener is visible', len(L.listener_rows(two)) == 2)
check('inventory: a listener on 0.0.0.0 is not the pilot listener', L.read_inventory(
    canned_proc('inv-any', tcp_row('00000000:2727', '00000000:0000', '0A', 5)))['tcp'][0]['local'] != L.LISTEN_HEX)
for table in ('tcp6', 'udp', 'udp6'):
    sample = L.read_inventory(canned_proc(f'inv-{table}', tables={table: HEADER + '   0: 00000000000000000000000000000000:2727 x\n'}))
    check(f'inventory: a {table} row is an anomaly', not L.inventory_empty(sample))
unix_listener = 'Num       RefCount Protocol Flags    Type St Inode Path\n0000: 00000002 00000000 00010000 0001 01 777 /x\n'
check('inventory: a Unix listener is an anomaly',
      not L.inventory_empty(L.read_inventory(canned_proc('inv-unix', tables={'unix': unix_listener}))))
broken = canned_proc('inv-broken')
(broken / 'net/tcp').write_text('garbage\n')
check('inventory: malformed header is an anomaly', not L.inventory_empty(L.read_inventory(broken)))
missing = canned_proc('inv-missing')
(missing / 'net/udp').unlink()
check('inventory: an unreadable table is never empty', not L.inventory_empty(L.read_inventory(missing)))
tw = {'tcp': [{'local': L.LISTEN_HEX, 'remote': '0100007F:9C40', 'state': '06', 'inode': 0}], 'anomalies': []}
check('teardown: TIME_WAIT with the session tuple is tolerated', L.teardown_clean(tw, 0x9C40))
check('teardown: TIME_WAIT with another tuple is refused', not L.teardown_clean(tw, 0x9C41))
check('teardown: a live row is refused', not L.teardown_clean(
    {'tcp': [{'local': L.LISTEN_HEX, 'remote': '00000000:0000', 'state': '0A', 'inode': 9}], 'anomalies': []}, None))

SERVER, CLIENT, OTHER, LAUNCHER = 4000, 4001, 4002, 3999
PORT = 40000
P_HEX = f'0100007F:{PORT:04X}'
CONNECTED_ROWS = (listener + tcp_row(L.LISTEN_HEX, P_HEX, '01', 200) + tcp_row(P_HEX, L.LISTEN_HEX, '01', 300))
ACCEPTED = {'fd': 7, 'sockname': ['127.0.0.1', 10023], 'peername': ['127.0.0.1', PORT]}


def identity_case(name, rows=CONNECTED_ROWS, server=None, client=None, other=None, accepted=ACCEPTED):
    processes = {SERVER: (LAUNCHER, server if server is not None else {6: 100, 7: 200}),
                 CLIENT: (LAUNCHER, client if client is not None else {3: 300})}
    if other is not None:
        processes[OTHER] = (LAUNCHER, other)
    proc = canned_proc(name, rows, processes=processes)
    sample = L.read_inventory(proc)
    return lambda: L.verify_identity(accepted, SERVER, CLIENT, 100, sample, set(processes), proc)


ok_identity = identity_case('id-ok')()
check('identity: conforming connection passes', ok_identity['accepted']['inode'] == 200 and ok_identity['connected']['inode'] == 300)
refused('identity: owners swapped', 'foreign-connection', identity_case('id-swap', server={6: 100, 7: 300}, client={3: 200}))
refused('identity: client also holds the accepted end', 'foreign-connection', identity_case('id-both', client={3: 300, 4: 200}))
refused('identity: a third pid holds the client end', 'foreign-connection', identity_case('id-third', other={5: 300}))
refused('identity: the auxiliary holds the client end', 'foreign-connection', identity_case('id-aux', client={}, other={5: 300}))
refused('identity: iA equals iC', 'foreign-connection', identity_case(
    'id-same', rows=listener + tcp_row(L.LISTEN_HEX, P_HEX, '01', 300) + tcp_row(P_HEX, L.LISTEN_HEX, '01', 300),
    server={6: 100, 7: 300}))
refused('identity: iA is zero', 'foreign-connection', identity_case(
    'id-zero', rows=listener + tcp_row(L.LISTEN_HEX, P_HEX, '01', 0) + tcp_row(P_HEX, L.LISTEN_HEX, '01', 300)))
refused('identity: tuples not mirrored', 'foreign-connection', identity_case(
    'id-mirror', accepted={**ACCEPTED, 'sockname': ['127.0.0.1', 10024]}))
refused('identity: a fourth row', 'foreign-connection', identity_case(
    'id-fourth', rows=CONNECTED_ROWS + tcp_row('0100007F:9C41', L.LISTEN_HEX, '01', 400)))
refused('identity: peer port not ephemeral', 'foreign-connection', identity_case(
    'id-port', accepted={**ACCEPTED, 'peername': ['127.0.0.1', 1000]}))

PY = os.path.realpath(sys.executable)
STORE = '/'.join(PY.split('/')[:4])
roots = fresh('pins')
gcroot = roots / 'gcroot'
os.symlink(STORE, gcroot)
checkout = fresh('checkout')
(checkout / 'tests').mkdir()
peer_bytes = (ROOT / 'tests/serve-pilot-peer.py').read_bytes()
(checkout / 'tests/serve-pilot-peer.py').write_bytes(peer_bytes)
TREE = 'f' * 40


def store_pin(**changes):
    pin = {'class': 'store', 'program': 'python3', 'store': STORE, 'file': PY, 'exe': PY, 'sha256': L.sha256_file(PY),
           'exe_sha256': L.sha256_file(PY), 'gcroot': str(gcroot)}
    pin.update(changes)
    return pin


def repo_pin(**changes):
    pin = {'class': 'repository', 'path': 'tests/serve-pilot-peer.py', 'tree': TREE, 'blob': L.git_blob(peer_bytes),
           'sha256': sha(peer_bytes)}
    pin.update(changes)
    return pin


def booking_for(entries, mode='fixture-telnet:conform', root=checkout, booked=None, name='g1', pins_bytes=None):
    directory = fresh(f'booking-{len(list(WORK.iterdir()))}')
    pins_path = directory / 'pins.json'
    data = pins_bytes or json.dumps({'entries': entries}).encode()
    pins_path.write_bytes(data)
    programs = booked if booked is not None else [
        {'name': n, 'entry_sha256': L.canonical_sha256(entries[n]), 'sha256': entries[n]['sha256']}
        for n in L.programs_for(mode) if n in entries]
    booking = {'checkout': str(root), 'tree': TREE, 'pins_path': str(pins_path), 'pins_sha256': sha(data),
               'generations': {name: {'mode': mode, 'role': 'control:telnet-ok', 'out': str(directory / 'out'),
                                      'cache': str(directory / 'cache'), 'programs': programs}}}
    return booking, directory


fixture_entries = {'fixture-python': store_pin(), 'fixture-peer': repo_pin(), 'sbcl': store_pin(program='sbcl')}
booking, _ = booking_for(fixture_entries)
pins_sha, checked = L.check_pins(booking, 'g1', checkout)
check('pins: a conforming fixture booking passes the complete pre-spawn check',
      set(checked) == {'fixture-python', 'fixture-peer', 'sbcl'} and checked['fixture-peer']['file_sha256'] == sha(peer_bytes))
refused('pins: missing entry', 'pin-mismatch', lambda: L.check_pins(booking_for(
    {k: v for k, v in fixture_entries.items() if k != 'sbcl'},
    booked=[{'name': n, 'entry_sha256': 'x', 'sha256': 'x'} for n in ('fixture-peer', 'fixture-python', 'sbcl')])[0], 'g1', checkout))
refused('pins: file digest mismatch', 'pin-mismatch', lambda: L.check_pins(booking_for(
    {**fixture_entries, 'sbcl': store_pin(sha256='0' * 64)})[0], 'g1', checkout))
refused('pins: file outside its store output', 'pin-mismatch', lambda: L.check_pins(booking_for(
    {**fixture_entries, 'sbcl': store_pin(store='/nix/store/' + 'a' * 32 + '-other')})[0], 'g1', checkout))
refused('pins: gcroot points elsewhere', 'pin-mismatch', lambda: L.check_pins(booking_for(
    {**fixture_entries, 'sbcl': store_pin(gcroot=str(roots))})[0], 'g1', checkout))
refused('pins: executable digest mismatch (wrapper without its exe pin)', 'pin-mismatch', lambda: L.check_pins(booking_for(
    {**fixture_entries, 'sbcl': store_pin(exe_sha256='0' * 64)})[0], 'g1', checkout))
refused('pins: repository file digest differs', 'pin-mismatch', lambda: L.check_pins(booking_for(
    {**fixture_entries, 'fixture-peer': repo_pin(sha256='0' * 64)})[0], 'g1', checkout))
refused('pins: repository blob is not the booked tree blob', 'pin-mismatch', lambda: L.check_pins(booking_for(
    {**fixture_entries, 'fixture-peer': repo_pin(blob='0' * 40)})[0], 'g1', checkout))
refused('pins: repository pin from another tree', 'pin-mismatch', lambda: L.check_pins(booking_for(
    {**fixture_entries, 'fixture-peer': repo_pin(tree='e' * 40)})[0], 'g1', checkout))
refused('pins: launcher root is not the booked checkout', 'pin-mismatch', lambda: L.check_pins(booking, 'g1', ROOT / 'tests'))
refused('pins: repository path escapes', 'pin-mismatch', lambda: L.check_pins(booking_for(
    {**fixture_entries, 'fixture-peer': repo_pin(path='../serve-pilot-peer.py')})[0], 'g1', checkout))
link_checkout = fresh('checkout-link')
(link_checkout / 'tests').mkdir()
os.symlink(checkout / 'tests/serve-pilot-peer.py', link_checkout / 'tests/serve-pilot-peer.py')
refused('pins: a symlinked fixture is refused', 'pin-mismatch', lambda: L.check_pins(
    booking_for(fixture_entries, root=link_checkout)[0], 'g1', link_checkout))
changed_booking, changed_dir = booking_for(fixture_entries)
(changed_dir / 'pins.json').write_bytes((changed_dir / 'pins.json').read_bytes() + b' ')
refused('pins: pins file with one byte changed', 'pin-mismatch', lambda: L.check_pins(changed_booking, 'g1', checkout))
refused('pins: booking names another entry digest', 'pin-mismatch', lambda: L.check_pins(booking_for(
    fixture_entries, booked=[{'name': n, 'entry_sha256': '1' * 64 if n == 'sbcl' else L.canonical_sha256(fixture_entries[n]),
                              'sha256': fixture_entries[n]['sha256']} for n in L.programs_for('fixture-telnet:conform')])[0],
    'g1', checkout))
refused('pins: a plink row booked with the inetutils entry', 'pin-mismatch', lambda: L.check_pins(booking_for(
    {'inetutils-telnet': store_pin(), 'sbcl': store_pin()}, mode='plink-telnet',
    booked=[{'name': n, 'entry_sha256': L.canonical_sha256(store_pin()), 'sha256': store_pin()['sha256']}
            for n in ('inetutils-telnet', 'sbcl')])[0], 'g1', checkout))
PEER_FILE = L.ROOT / L.REPOSITORY_ROLES['fixture-peer']
check('finding 1: the checked peer path is the booked checkout file, not the launcher copy',
      checked['fixture-peer']['path'] == os.path.realpath(checkout / 'tests/serve-pilot-peer.py')
      and checked['fixture-peer']['path'] != str(PEER_FILE))
spawned = []


class FakeProcess:
    pid = 0


saved_popen = subprocess.Popen
subprocess.Popen = lambda argv, **kw: spawned.append(argv) or FakeProcess()
try:
    peer_session = L.Session({'mode': 'fixture-telnet:conform', 'role': 'control:telnet-ok'}, WORK, WORK, checked, {})
    _, peer_argv = peer_session.spawn_peer('conform', {}, None, None, None)
finally:
    subprocess.Popen = saved_popen
check('finding 1: the fixture argv runs exactly the verified peer file',
      peer_argv[3] == checked['fixture-peer']['path'] and spawned == [peer_argv])
other_checkout = fresh('checkout-other')
(other_checkout / 'tests').mkdir()
other_bytes = b'print("other")\n'
(other_checkout / 'tests/other.py').write_bytes(other_bytes)
(other_checkout / 'tests/serve-pilot-peer.py').write_bytes(b'different peer bytes\n')
refused('finding 1: a pin for another script while the literal peer has other bytes', 'pin-mismatch',
        lambda: L.check_pins(booking_for({**fixture_entries, 'fixture-peer': repo_pin(
            path='tests/other.py', blob=L.git_blob(other_bytes), sha256=sha(other_bytes))}, root=other_checkout)[0],
            'g1', other_checkout))
refused('finding 1: the right pin while the literal peer has other bytes', 'pin-mismatch',
        lambda: L.check_pins(booking_for(fixture_entries, root=other_checkout)[0], 'g1', other_checkout))
dir_link = fresh('checkout-dirlink')
os.symlink(checkout / 'tests', dir_link / 'tests')
refused('finding 1: a peer reached through a symlinked directory', 'pin-mismatch',
        lambda: L.check_pins(booking_for(fixture_entries, root=dir_link)[0], 'g1', dir_link))
absent_checkout = fresh('checkout-absent')
refused('finding 1: an absent peer file', 'pin-mismatch',
        lambda: L.check_pins(booking_for(fixture_entries, root=absent_checkout)[0], 'g1', absent_checkout))
booking_bytes_path = WORK / 'booking.json'
booking_bytes_path.write_text(json.dumps(booking))
refused('booking bytes not matching the passed digest', 'pin-mismatch',
        lambda: L.load_booking(booking_bytes_path, '0' * 64))

home = WORK / 'home'
client_env = L.client_environment(home)
check('env: client list is exactly LC_ALL, TERM, HOME', client_env == {'LC_ALL': 'C', 'TERM': 'dumb', 'HOME': str(home)})
check('env: client list has no lease variable', not set(client_env) & set(L.LEASE_VARIABLES))
aux_env = L.auxiliary_environment(home, '/lease')
check('env: auxiliary list adds only NAMESPACE', aux_env == {'LC_ALL': 'C', 'HOME': str(home), 'NAMESPACE': '/lease'})
check('env: only the squatter row maps to the guard-bearing environment',
      [m for m, row in L.MODES.items() if row.get('aux') == 'squatter'] == ['fixture-telnet:squatter'])
WRAPPER = {'exec': '/nix/store/x-sbcl/bin/sbcl', 'add_flags': ['--dynamic-space-size', '3000'],
           'set': [['ASDF', '/a/asdf.fasl']],
           'prefix': [['CL_SOURCE_REGISTRY', ':', '/deps//:', False], ['LD_LIBRARY_PATH', ':', '/ffi', True],
                      ['PATH', ':', '/pkgbin', True]]}
server_env = {'LC_ALL': 'C', 'CL_SOURCE_REGISTRY': '/root/', 'PATH': '/py/bin', 'NAMESPACE': '/lease'}
wrapped = L.wrapped_environment(server_env, WRAPPER)
check('env: wrapper sets ASDF', wrapped['ASDF'] == '/a/asdf.fasl')
check('env: unchecked prefix prepends to a set variable', wrapped['CL_SOURCE_REGISTRY'] == '/deps//::/root/')
check('env: an unset prefixed variable becomes the value', wrapped['LD_LIBRARY_PATH'] == '/ffi')
check('env: checked prefix moves an existing element to the front',
      L.wrapped_environment({'LD_LIBRARY_PATH': '/x:/ffi:/y'}, WRAPPER)['LD_LIBRARY_PATH'] == '/ffi:/x:/y')
check('env: checked prefix keeps an exact match', L.wrapped_environment({'LD_LIBRARY_PATH': '/ffi'}, WRAPPER)['LD_LIBRARY_PATH'] == '/ffi')
check('env: empty unchecked variable gains a trailing separator',
      L.wrapped_environment({'CL_SOURCE_REGISTRY': ''}, WRAPPER)['CL_SOURCE_REGISTRY'] == '/deps//::')
check('env: the server is checked against the post-wrapper list, not the launch list', wrapped != server_env)
check('env: the client check stays the literal list (no wrapper keys)', 'ASDF' not in client_env)
spec_file = WORK / 'fake-wrapper'
spec_file.write_bytes(b'\x7fELF\0junk\0makeCWrapper \'/nix/store/x-sbcl/bin/sbcl\' \\\n    --add-flags \'--dynamic-space-size 3000\' \\\n'
                      b'    --set \'ASDF\' \'/a/asdf.fasl\' \\\n    --prefix-unchecked \'CL_SOURCE_REGISTRY\' \':\' \'/deps//:\' \\\n'
                      b'    --prefix \'LD_LIBRARY_PATH\' \':\' \'/ffi\' \\\n    --prefix \'PATH\' \':\' \'/pkgbin\'\n\n# comment\0tail')
check('wrapper spec parsed from the binary text', D.wrapper_spec(spec_file) == WRAPPER)

calls = []
guard_booking, guard_dir = booking_for(fixture_entries)
guard_path = guard_dir / 'booking.json'
guard_path.write_text(json.dumps(guard_booking))
saved = (L.lease_guard, socket.socket, subprocess.Popen, os.fork, os.posix_spawn, os.openpty)


def forbidden(name):
    def call(*args, **kwargs):
        calls.append(name)
        raise AssertionError(name)
    return call


L.lease_guard = lambda python=None: (False, 'stubbed: not in a lease')
socket.socket, subprocess.Popen = forbidden('socket'), forbidden('Popen')
os.fork, os.posix_spawn, os.openpty = forbidden('fork'), forbidden('posix_spawn'), forbidden('openpty')
try:
    status = L.run(str(guard_path), L.sha256_file(guard_path), 'g1')
finally:
    L.lease_guard, socket.socket, subprocess.Popen, os.fork, os.posix_spawn, os.openpty = saved
record = json.loads((guard_dir / 'out/record.json').read_text())
check('guard: run outside the lease refuses with exit 3', status == 3 and record['refusal']['class'] == 'not-in-lease-netns')
check('guard: no socket, spawn, fork or pty was attempted', calls == [])
check('guard: the guard entry names no session code',
      not {'Session', 'socket', 'pty', 'openpty'} & set(L.main_guard.__code__.co_names + L.lease_guard.__code__.co_names))
check('guard: verdict has no proposal path', 'proposal' not in RD.verdict.__code__.co_names
      and 'proposal' not in RD.evidence.__code__.co_names and 'proposal' not in RD.compare.__code__.co_names)
launcher_source = (ROOT / 'scripts/e2e-serve-pilot.py').read_text()
check('launcher has no reference to subjects/, results/ or admission',
      not any(word in launcher_source for word in ('subjects/', 'results/', 'admission')))
outside = subprocess.run([sys.executable, '-I', str(ROOT / 'scripts/e2e-serve-pilot.py'), 'guard'], capture_output=True, text=True)
check('guard entry outside any lease exits 3', outside.returncode == 3 and 'not-in-lease-netns' in outside.stdout)
usage = subprocess.run([sys.executable, '-I', str(ROOT / 'scripts/e2e-serve-pilot.py'), 'run', 'a', 'b'], capture_output=True)
check('launcher: a wrong argument count is a usage error', usage.returncode == 2)

check('fixture rows: spawned peer path absolute', Path(checked['fixture-peer']['path']).is_absolute())
empty_dir = fresh('empty-cwd')
good = subprocess.run([PY, '-I', '-B', str(PEER_FILE), 'check', 'telnet', 'conform'], cwd=empty_dir,
                      env=L.client_environment(empty_dir), capture_output=True)
check('fixture check word from an empty directory exits 0', good.returncode == 0)
bad = subprocess.run([PY, '-I', '-B', 'tests/serve-pilot-peer.py', 'check', 'telnet', 'conform'], cwd=empty_dir,
                     env=L.client_environment(empty_dir), capture_output=True, text=True)
check('control: the relative fixture path cannot start from the empty directory',
      bad.returncode == 2 and "can't open file" in bad.stderr)
check('fixture check refuses an unknown behaviour', subprocess.run(
    [PY, '-I', '-B', str(PEER_FILE), 'check', 'telnet', 'nonsense'], capture_output=True).returncode == 2)

TOKEN, KEYS = 'a' * 32, 'b' * 32
w = L.credit_display(TOKEN, KEYS, b'xx' + TOKEN.encode() + b'\r\n', 40, b'', b'', KEYS.encode() + b'\r\n', b'')
check('witness: token before the cut is stdout', w['display'] == 'stdout' and w['returned_input'] == 'cr-lf')
w = L.credit_display(TOKEN, KEYS, b'', 0, b'', TOKEN.encode(), b'', b'')
check('witness: token only on stderr is neither with a flag', w['display'] == 'neither' and 'display-on-stderr' in w['flags'])
w = L.credit_display(TOKEN, KEYS, b'zz' + TOKEN.encode(), 2, b'', b'', b'', b'')
check('witness: token only after the cut', w['display'] == 'neither' and 'display-after-typing' in w['flags'])
w = L.credit_display(TOKEN, KEYS, TOKEN.encode(), 32, b'', TOKEN.encode(), b'', b'')
check('witness: stdout and stderr credits stdout and flags stderr', w['display'] == 'stdout' and 'display-on-stderr' in w['flags'])
w = L.credit_display(TOKEN, KEYS, b'.' * 40 + KEYS.encode(), 40, b'', b'', b'', b'')
check('witness: echoed keys after the cut are local echo, not display', w['local_echo'] and w['display'] == 'neither')
try:
    L.credit_display(TOKEN, KEYS, b'', 0, TOKEN.encode(), b'', b'', b'')
    check('witness: display token in pty input aborts', False)
except L.Abort:
    check('witness: display token in pty input aborts', True)
check('witness: the record states the fd0/tty limit', w['display_limit'] == 'fd0-or-tty-indistinguishable')


def type_keys_into(label, master=True, writes=()):
    out = fresh(f'type-keys-{label}')
    session = L.Session({'mode': 'fixture-telnet:conform', 'role': 'control:telnet-ok'}, out, out, {}, {'pty': {}})
    session.files['pty.in'] = open(out / 'pty.in.bin', 'xb')
    read_end, write_end = os.pipe()
    session.master = write_end if master else None
    real_write, plan = os.write, list(writes)

    def scripted(fd, data):
        step = plan.pop(0) if plan else None
        if step == 'eio':
            raise OSError(5, 'Input/output error')
        return real_write(fd, data if step is None else data[:step])
    L.os.write = scripted
    try:
        written = session.type_keys(KEYS.encode() + b'\r')
    finally:
        L.os.write = real_write
        session.files['pty.in'].close()
        os.close(write_end)
    received = b''
    while chunk := os.read(read_end, 4096):
        received += chunk
    os.close(read_end)
    return written, (out / 'pty.in.bin').read_bytes(), bytes(session.pty_in), session.record['pty'].get('keys_written'), received


CHALLENGE = KEYS.encode() + b'\r'
check('keys: an open master takes the whole challenge and pty.in.bin records it',
      type_keys_into('full') == (len(CHALLENGE), CHALLENGE, CHALLENGE, len(CHALLENGE), CHALLENGE))
check('keys: a short write followed by the rest delivers and records the whole challenge',
      type_keys_into('short-then-rest', writes=(5,)) == (len(CHALLENGE), CHALLENGE, CHALLENGE, len(CHALLENGE), CHALLENGE))
check('keys: a closed master (the reviewer case) writes nothing and records nothing',
      type_keys_into('closed', master=False) == (0, b'', b'', 0, b''))
check('keys: a write failing at once records nothing',
      type_keys_into('eio', writes=('eio',)) == (0, b'', b'', 0, b''))
check('keys: a short write then a failure records only the five delivered bytes',
      type_keys_into('short-then-eio', writes=(5, 'eio')) == (5, CHALLENGE[:5], CHALLENGE[:5], 5, CHALLENGE[:5]))
w = L.credit_display(TOKEN, KEYS, b'xx' + TOKEN.encode() + b'\r\n' + KEYS.encode(), 36, b'', b'', KEYS.encode() + b'\r\n', b'',
                     delivered=False)
check('keys: an undelivered challenge leaves returned input and local echo uncredited',
      w['returned_input'] is None and w['local_echo'] is None and 'keys-undelivered' in w['flags'] and w['display'] == 'stdout')
w = L.credit_display(TOKEN, KEYS, b'xx' + TOKEN.encode() + b'\r\n' + KEYS.encode(), 36, b'', b'', KEYS.encode() + b'\r\n', b'')
check('keys: a delivered challenge credits both',
      w['returned_input'] == 'cr-lf' and w['local_echo'] is True and 'keys-undelivered' not in w['flags'])

def peer_pair(cls, behaviour, **kw):
    a, b = socket.socketpair()
    shown = []
    session = cls(a, behaviour, lambda data, fd: shown.append((fd, bytes(data))), size=lambda: (24, 80), **kw)
    b.settimeout(0.5)
    return session, b, shown


def recv_all(sock):
    data = b''
    try:
        while True:
            chunk = sock.recv(4096)
            if not chunk:
                break
            data += chunk
            sock.settimeout(0.05)
    except (TimeoutError, socket.timeout):
        pass
    sock.settimeout(0.5)
    return data


t, other, shown = peer_pair(PEER.Telnet, 'conform')
t.server(bytes([255, 253, 31]))
check('peer: DO NAWS -> WILL NAWS and 80x24', recv_all(other) == bytes([255, 251, 31, 255, 250, 31, 0, 80, 0, 24, 255, 240]))
t.server(bytes([255, 253, 24, 255, 250, 24, 1, 255, 240]))
check('peer: TTYPE WILL then IS DUMB', recv_all(other) == bytes([255, 251, 24, 255, 250, 24, 0]) + b'DUMB' + bytes([255, 240]))
t.server(b'hello\r\n' + bytes([255, 253, 99]))
check('peer: data shown on fd 1 and unknown option refused', shown == [(1, b'hello\r\n')] and recv_all(other) == bytes([255, 252, 99]))
t, other, shown = peer_pair(PEER.Telnet, 'silent')
t.server(bytes([255, 253, 31]) + b'tok')
check('peer: silent writes nothing and shows nothing', recv_all(other) == b'' and shown == [])
t, other, shown = peer_pair(PEER.Telnet, 'stderr-token')
t.server(b'tok')
check('peer: stderr-token shows on fd 2', shown == [(2, b'tok')])
t, other, shown = peer_pair(PEER.Telnet, 'echo-late')
t.server(b'tok')
check('peer: echo-late holds the display', shown == [])
t.keyboard(b'k\n')
check('peer: echo-late shows after typing and sends CR LF', shown == [(1, b'tok')] and recv_all(other) == b'k\r\n')
t, other, shown = peer_pair(PEER.Telnet, 'no-timing')
t.server(bytes([255, 253, 6]))
check('peer: no-timing ignores DO TIMING-MARK', recv_all(other) == b'')
t, other, shown = peer_pair(PEER.Telnet, 'binary')
t.start()
check('peer: binary asks DO BINARY first', recv_all(other) == bytes([255, 253, 0]))
dials = []
t, other, shown = peer_pair(PEER.Telnet, 'second-dial', dial=lambda: dials.append(1))
t.server(bytes([255, 253, 31]))
check('peer: second-dial dials only after DO NAWS', dials == [1])
s, other, shown = peer_pair(PEER.Supdup, 'conform')
s.start()
block = recv_all(other)
check('peer: SUPDUP block is six words of six bits', len(block) == 36 and all(b < 64 for b in block))
s.server(bytes([0o210]) + b'tok' + bytes([0o217, 3, 4, 0o214]))
check('peer: SUPDUP text shown, cursor report returned', shown == [(1, b'tok')] and recv_all(other) == bytes([0o34, 0o20, 3, 4]))
s, other, shown = peer_pair(PEER.Supdup, 'no-cursor')
s.server(bytes([0o217, 3, 4, 0o214]))
check('peer: no-cursor never reports', recv_all(other) == b'')

NAWS_OK = bytes([255, 251, 31, 255, 250, 31, 0, 80, 0, 24, 255, 240])
IS_DUMB = bytes([255, 250, 24, 0]) + b'DUMB' + bytes([255, 240])
D_PHASES_T = ['T6', 'T7', 'T8', 'T4', 'T5', 'T9']


def telnet_phases(t1=(), t2=(('tx', bytes([255, 253, 31])), ('rx', NAWS_OK)),
                  t3a=(('tx', bytes([255, 253, 24])), ('rx', bytes([255, 251, 24]))),
                  t3b=(('tx', RD.SEND), ('rx', IS_DUMB))):
    phases = [('T1', list(t1)), ('T2', list(t2)), ('T3a', list(t3a)), ('T3b', list(t3b))]
    keys = KEYS.encode()
    phases += [('T6', [('tx', TOKEN.encode() + b'\r\n')]), ('T7', [('rx', keys + b'\r\n')]), ('T8', []),
               ('T4', [('tx', bytes([255, 253, 6])), ('rx', bytes([255, 251, 6]))]),
               ('T5', [('tx', bytes([255, 253, 99])), ('rx', bytes([255, 252, 99]))]), ('T9', [])]
    return phases


def supdup_words(*values):
    return b''.join(bytes((v >> s) & 63 for s in (30, 24, 18, 12, 6, 0)) for v in values)


SUPDUP_BLOCK = supdup_words((2**18 - 5) << 18, 7, 0o50, 24, 79, 0)


def supdup_phases(s1=(('rx', SUPDUP_BLOCK),), s2=(('tx', bytes([0o210])),), s5=()):
    return [('S1', list(s1)), ('S2', list(s2)), ('S3', [('tx', TOKEN.encode())]), ('S4', [('rx', KEYS.encode() + b'\n')]),
            ('S5', list(s5)), ('S6', [])]


def cursor_exchange(first, second, replies=None):
    replies = replies or (first, second)
    chunks = []
    for (row, column), reply in zip((first, second), replies):
        chunks += [('tx', bytes([RD.MV0, row, column])), ('tx', bytes([RD.ORS]))]
        if reply is not None:
            chunks.append(('rx', bytes([0o34, 0o20, *reply])))
    return chunks


STIMULUS = {'server': 'd' * 64, 'launcher': 'e' * 64}
PTY_OUT = TOKEN.encode() + b'\r\n' + KEYS.encode() + b'\r\n'
CUT = len(TOKEN) + 2


def derived_texts(protocol, phases):
    view = {name: {'rx': b''.join(d for k, d in chunks if k == 'rx'), 'tx': b''.join(d for k, d in chunks if k == 'tx')}
            for name, chunks in phases}
    try:
        derived = RD.telnet_h_events(view) if protocol == 'telnet' else RD.supdup_h_events(view)
    except (RD.Refused, KeyError):
        return {}
    return {name: [RD.lisp_text(e) for e in evs] for name, evs in derived.items()}


def make_run(name, protocol, phases, journal=None, boundary=None, record_edit=None, cursor=None, witness=None,
             events=None, captures=None, timing='will', seal_edit=None):
    out = fresh(name)
    files = {'pty.out.bin': PTY_OUT, 'pty.in.bin': KEYS.encode() + b'\r', 'client.stderr': b'', **(captures or {})}
    for file_name, data in files.items():
        if data is not None:
            (out / file_name).write_bytes(data)
    rx, tx, lines, seq = b'', b'', [], 0
    records = []
    events = {**derived_texts(protocol, phases), **(events or {})}
    for phase, chunks in phases:
        seq += 1
        lines.append(f'{seq} open {phase}')
        prx, ptx = b'', b''
        for kind, data in chunks:
            if not data:
                continue
            seq += 1
            if kind == 'rx':
                lines.append(f'{seq} rx {len(rx)} {len(data)}')
                rx += data
                prx += data
            else:
                lines.append(f'{seq} tx {len(tx)} {len(data)}')
                tx += data
                ptx += data
        tier = 'h' if phase in RD.TELNET_H + RD.SUPDUP_H else 'd'
        h_events = events.get(phase, [])
        notes = []
        if phase == 'S5' and cursor:
            notes.append(cursor)
        if phase == 'T4' and timing:
            notes.append({'timing_mark': timing})
        records.append({'name': phase, 'tier': tier, 'rx_hex': prx.hex(), 'tx_hex': ptx.hex(), 'events': h_events,
                        'notes': notes, 'boundary': {'pending': 0, 'state': 'open', 'cr': False} if tier == 'h' else None})
    (out / 'wire.rx.bin').write_bytes(rx)
    (out / 'wire.tx.bin').write_bytes(tx)
    (out / 'wire.journal').write_text(journal if journal is not None else '\n'.join(lines) + '\n')
    h = [dict(r, boundary=(boundary or {}).get(r['name'], r['boundary'])) for r in records if r['tier'] == 'h']
    h = json.loads(json.dumps(h))
    if seal_edit:
        seal_edit(h)
    (out / 'handshake.json').write_text(json.dumps({'phases': h}))
    record = {
        'generation': name, 'mode': 'plink-supdup' if protocol == 'supdup' else 'plink-telnet', 'refusal': None,
        'server': {'pid': SERVER, 'result': {'phases': records, 'codec': 'live'}},
        'processes': {'client': {'pid': CLIENT}},
        'tcp_identity': {'accepted': {'local': ['127.0.0.1', 10023], 'remote': ['127.0.0.1', PORT], 'inode': 200,
                                      'owner_pid': SERVER, 'fds': [7], 'holders': [SERVER]},
                         'connected': {'local': ['127.0.0.1', PORT], 'remote': ['127.0.0.1', 10023], 'inode': 300,
                                       'owner_pid': CLIENT, 'fds': [3], 'holders': [CLIENT]},
                         'listener_inode': 100},
        'inventory': [{'label': 'connected', 'tcp': [{'inode': 100}, {'inode': 200}, {'inode': 300}], 'anomalies': []}],
        'witness': witness or {'display': 'stdout', 'returned_input': 'lf' if protocol == 'supdup' else 'cr-lf',
                               'local_echo': True},
        'tokens': {'display': TOKEN, 'keys': KEYS}, 'display_cut': CUT,
        'digests': STIMULUS, 'tree': TREE, 'h_seal': L.sha256_file(out / 'handshake.json'),
        'pins_sha256': None, 'booking_sha256': None, 'programs': {},
    }
    if record_edit:
        record_edit(record)
    (out / 'record.json').write_text(json.dumps(record))
    return out


def verdict_of(out):
    try:
        RD.evidence(out)
        return 'evidence-ok'
    except RD.Refused as error:
        return error.kind


def pair_of(a, b):
    try:
        RD.pair(a, b)
        return 'equal'
    except RD.Refused as error:
        return error.kind


ok_run = make_run('r-ok', 'telnet', telnet_phases())
check('reducer: conforming telnet run is evidence-ok', verdict_of(ok_run) == 'evidence-ok')
silent = make_run('r-silent', 'telnet', telnet_phases(t2=[('tx', bytes([255, 253, 31]))], t3a=[('tx', bytes([255, 253, 24]))], t3b=[]))
check('reducer: silent peer -> no-client-evidence', verdict_of(silent) == 'no-client-evidence')
wont = make_run('r-wont', 'telnet', telnet_phases(t2=[('tx', bytes([255, 253, 31])), ('rx', bytes([255, 252, 31]))],
                                                    t3a=[('tx', bytes([255, 253, 24])), ('rx', bytes([255, 252, 24]))], t3b=[]))
check('reducer: WONT-only -> no-client-evidence', verdict_of(wont) == 'no-client-evidence')
ttype_only = make_run('r-ttype', 'telnet', telnet_phases(t2=[('tx', bytes([255, 253, 31])), ('rx', bytes([255, 252, 31]))]))
check('finding 4: WONT NAWS with journal-ordered SEND/IS across T3a/T3b qualifies', verdict_of(ttype_only) == 'evidence-ok')
check('finding 4: the qualifying path is terminal-type-send-is', RD.evidence(ttype_only)[2]['paths'] == ['terminal-type-send-is'])
ttype_no_is = make_run('r-ttype-no-is', 'telnet', telnet_phases(
    t2=[('tx', bytes([255, 253, 31])), ('rx', bytes([255, 252, 31]))], t3b=[('tx', RD.SEND)]))
check('finding 4 negative: WONT NAWS and SEND without IS -> no-client-evidence', verdict_of(ttype_no_is) == 'no-client-evidence')
naws_only = make_run('r-naws-only', 'telnet', telnet_phases(t3a=[('tx', bytes([255, 253, 24])), ('rx', bytes([255, 252, 24]))], t3b=[]))
check('finding 4: negotiated NAWS alone qualifies', RD.evidence(naws_only)[2]['paths'] == ['negotiated-naws'])
naws_no_value = make_run('r-naws-novalue', 'telnet', telnet_phases(
    t2=[('tx', bytes([255, 253, 31])), ('rx', bytes([255, 251, 31]))],
    t3a=[('tx', bytes([255, 253, 24])), ('rx', bytes([255, 252, 24]))], t3b=[]))
check('finding 4 negative: WILL NAWS without its value -> no-client-evidence', verdict_of(naws_no_value) == 'no-client-evidence')

late = make_run('r-late', 'telnet', telnet_phases(t2=[('tx', bytes([255, 253, 31]))],
                                                   t3a=[('tx', bytes([255, 253, 24])), ('rx', NAWS_OK + bytes([255, 251, 24]))]))
check('reducer: late NAWS answer -> no-client-evidence alone', verdict_of(late) == 'no-client-evidence')
late_ex = RD.exchanges('telnet', RD.phase_view(RD.parse_journal((late / 'wire.journal').read_text(), len((late / 'wire.rx.bin').read_bytes()),
                                                                len((late / 'wire.tx.bin').read_bytes())),
                                               (late / 'wire.rx.bin').read_bytes(), (late / 'wire.tx.bin').read_bytes(),
                                               RD.TELNET_H + RD.TELNET_D)[1])
ok_ex = RD.exchanges('telnet', RD.evidence(ok_run)[1])
check('reducer: same totals, different split', b''.join(e[2] for e in late_ex) == b''.join(e[2] for e in ok_ex) and late_ex != ok_ex)
check('reducer: pair with NAWS answer in T3a -> phase-attribution-differs',
      pair_of(make_run('r-late-pair', 'telnet', telnet_phases(
          t2=[('tx', bytes([255, 253, 31])), ('rx', bytes([255, 251, 31]))],
          t3a=[('tx', bytes([255, 253, 24])), ('rx', NAWS_OK[3:] + bytes([255, 251, 24]))])), ok_run) == 'phase-attribution-differs')
chunked = make_run('r-chunked', 'telnet', telnet_phases(t2=[('tx', bytes([255, 253, 31])), ('rx', NAWS_OK[:4]), ('rx', NAWS_OK[4:])]))
check('reducer: different read chunking compares equal', pair_of(chunked, ok_run) == 'equal')
check('reducer: a run compared with itself is equal', pair_of(ok_run, ok_run) == 'equal')

check('reducer: record octets disagreeing with the raw slice -> journal-invalid', verdict_of(make_run(
    'r-disagree', 'telnet', telnet_phases(),
    record_edit=lambda r: r['server']['result']['phases'][1].update(rx_hex='00'))) == 'journal-invalid')
good_journal = (ok_run / 'wire.journal').read_text().splitlines()
rx_lines = [i for i, l in enumerate(good_journal) if l.split()[1] == 'rx']
gap = list(good_journal)
gap_fields = gap[rx_lines[1]].split()
gap[rx_lines[1]] = ' '.join(gap_fields[:2] + [str(int(gap_fields[2]) + 1), gap_fields[3]])
for label, lines in (('gap', gap),
                     ('repeated seq', good_journal[:3] + [good_journal[2]] + good_journal[3:]),
                     ('missing open', [l for l in good_journal if 'open T3a' not in l]),
                     ('not covering', good_journal[:-3])):
    check(f'reducer: journal {label} -> journal-invalid',
          verdict_of(make_run(f'r-journal-{label}', 'telnet', telnet_phases(), journal='\n'.join(lines) + '\n')) == 'journal-invalid')
overlap = [l.replace(' tx 3 3', ' tx 2 3') for l in good_journal]
check('reducer: journal overlap -> journal-invalid',
      verdict_of(make_run('r-journal-overlap', 'telnet', telnet_phases(), journal='\n'.join(overlap) + '\n')) == 'journal-invalid')

for label, suffix in (('IAC', b'\xff'), ('IAC WILL', b'\xff\xfb'), ('open NAWS', bytes([255, 250, 31, 0, 80])),
                      ('open TTYPE', bytes([255, 250, 24, 0, 65, 255])), ('CR', b'\r')):
    check(f'boundary: valid IS plus {label} -> handshake-mid-frame', verdict_of(make_run(
        f'r-suffix-{label}', 'telnet', telnet_phases(t3b=[('tx', RD.SEND), ('rx', IS_DUMB + suffix)]))) == 'handshake-mid-frame')
check('boundary: control without the suffix is evidence-ok', verdict_of(ok_run) == 'evidence-ok')
for label, s1 in (('lone 0300', SUPDUP_BLOCK + bytes([0o300])), ('open location', SUPDUP_BLOCK + bytes([0o300, 0o302, 65])),
                  ('short block', SUPDUP_BLOCK[:-6])):
    check(f'boundary: SUPDUP {label} -> handshake-mid-frame',
          verdict_of(make_run(f'r-s-{label}', 'supdup', supdup_phases(s1=[('rx', s1)]))) == 'handshake-mid-frame')
check('boundary: raw clean but the seal reports pending -> boundary-disagreement', verdict_of(make_run(
    'r-seal-pending', 'telnet', telnet_phases(), boundary={'T2': {'pending': 1, 'state': 'open'}})) == 'boundary-disagreement')
check('boundary: boundary object absent -> refused', verdict_of(make_run(
    'r-seal-absent', 'telnet', telnet_phases(), boundary={'T2': None})) == 'handshake-mid-frame')

order_a = make_run('r-order-a', 'telnet', telnet_phases())
journal_b = (order_a / 'wire.journal').read_text().splitlines()
send_index = next(i for i, l in enumerate(journal_b) if l.endswith(f' tx 6 {len(RD.SEND)}'))
is_index = send_index + 1
seq_send, seq_is = journal_b[send_index].split()[0], journal_b[is_index].split()[0]
journal_b[send_index], journal_b[is_index] = (f'{seq_send} ' + ' '.join(journal_b[is_index].split()[1:]),
                                              f'{seq_is} ' + ' '.join(journal_b[send_index].split()[1:]))
order_b = make_run('r-order-b', 'telnet', telnet_phases(), journal='\n'.join(journal_b) + '\n')
check('order: A+A -> equal', pair_of(order_a, order_a) == 'equal')
check('order: B (IS read before SEND written) -> reply-before-request', verdict_of(order_b) == 'reply-before-request')
check('order: A+B -> no proposal', pair_of(order_a, order_b) == 'reply-before-request')
honest_b = make_run('r-order-honest', 'telnet', telnet_phases(
    t3a=[('tx', bytes([255, 253, 24])), ('rx', bytes([255, 251, 24]) + IS_DUMB)], t3b=[('tx', RD.SEND)]))
check('order: honest B with IS inside T3a -> reply-before-request', verdict_of(honest_b) == 'reply-before-request')

drained = make_run('r-drain', 'telnet', telnet_phases(t1=[('rx', bytes([255, 251, 3])), ('tx', bytes([255, 253, 3])),
                                                           ('rx', bytes([255, 251, 0])), ('tx', bytes([255, 253, 0]))]))
check('finding 3: octets drained before open T2 belong to T1 and the record reduces', verdict_of(drained) == 'evidence-ok')
check('finding 3: the drained pair compares equal with itself and differs from the undrained run',
      pair_of(drained, drained) == 'equal' and pair_of(drained, ok_run) == 'exchanges-differ')
drain_forged = (drained / 'wire.journal').read_text().splitlines()
open_t2 = next(i for i, l in enumerate(drain_forged) if l.endswith('open T2'))
drain_forged.insert(open_t2 - 2, drain_forged.pop(open_t2))
renumbered = [f'{i + 1} ' + ' '.join(l.split()[1:]) for i, l in enumerate(drain_forged)]
check('finding 3 negative: drained octets journaled after a premature open T2 fail the server-action check',
      verdict_of(make_run('r-drain-forged', 'telnet', telnet_phases(t1=[('rx', bytes([255, 251, 3])), ('tx', bytes([255, 253, 3])),
                                                                         ('rx', bytes([255, 251, 0])), ('tx', bytes([255, 253, 0]))]),
                          journal='\n'.join(renumbered) + '\n',
                          record_edit=lambda r: None)) in ('journal-invalid', 'server-action-mismatch', 'reply-before-request'))

s_ok = make_run('r-s-ok', 'supdup', supdup_phases())
check('reducer: conforming SUPDUP run is evidence-ok', verdict_of(s_ok) == 'evidence-ok')
s_nogreet = make_run('r-s-nogreet', 'supdup', supdup_phases(s2=[]))
check('finding 5: SUPDUP pair without the 0210 write -> no expectation',
      verdict_of(s_nogreet) == 'server-action-mismatch' and pair_of(s_nogreet, s_nogreet) == 'server-action-mismatch')
check('finding 5: S2 writing anything else is refused', verdict_of(make_run(
    'r-s-extra', 'supdup', supdup_phases(s2=[('tx', bytes([0o210, 65]))]))) == 'server-action-mismatch')
check('finding 5: TELNET T2 request missing while NAWS is off', verdict_of(make_run(
    'r-t2-missing', 'telnet', telnet_phases(t2=[('rx', NAWS_OK)]))) == 'server-action-mismatch')
check('finding 5: TELNET T2 request written although T1 enabled NAWS', verdict_of(make_run(
    'r-t2-skip', 'telnet', telnet_phases(t1=[('rx', NAWS_OK[:3]), ('tx', bytes([255, 253, 31])), ('rx', NAWS_OK[3:])]))) == 'server-action-mismatch')
check('finding 5: skip branch honoured when T1 enabled NAWS', verdict_of(make_run(
    'r-t2-skip-ok', 'telnet', telnet_phases(t1=[('rx', NAWS_OK[:3]), ('tx', bytes([255, 253, 31])), ('rx', NAWS_OK[3:])], t2=[]))) == 'evidence-ok')
check('finding 5: T1 mandatory refusal missing', verdict_of(make_run(
    'r-t1-noreply', 'telnet', telnet_phases(t1=[('rx', bytes([255, 251, 32]))]))) == 'server-action-mismatch')
check('finding 5: T3b SEND written while TTYPE was refused', verdict_of(make_run(
    'r-t3b-send', 'telnet', telnet_phases(t3a=[('tx', bytes([255, 253, 24])), ('rx', bytes([255, 252, 24]))]))) == 'server-action-mismatch')

for label, edit in (('owner pids swapped', lambda r: r['tcp_identity']['accepted'].update(owner_pid=CLIENT)),
                    ('holders swapped', lambda r: r['tcp_identity']['connected'].update(holders=[SERVER])),
                    ('connected absent', lambda r: r['tcp_identity'].pop('connected')),
                    ('inventory lacks iC', lambda r: r['inventory'][0].update(tcp=[{'inode': 100}, {'inode': 200}]))):
    check(f'identity step 0: {label} -> peer-identity-mismatch',
          verdict_of(make_run(f'r-id-{label}', 'telnet', telnet_phases(), record_edit=edit)) == 'peer-identity-mismatch')

constant = {'cursor_report': 'mismatch', 'pairs': [[[3, 4], [3, 4]], [[7, 9], [3, 4]]]}
r1 = make_run('r-c1', 'supdup', supdup_phases(), cursor=constant)
check('cursor: constant non-zero replies give no :cursor-report key',
      ':cursor-report' not in RD.witness_keys(RD.evidence(r1), RD.evidence(r1), 'supdup'))
forged = make_run('r-c2', 'supdup', supdup_phases(), cursor={**constant, 'cursor_report': 'reported'})
try:
    RD.cursor_keyword(json.loads((forged / 'record.json').read_text()))
    check('cursor: forged reported summary -> witness-disagreement', False)
except RD.Refused as error:
    check('cursor: forged reported summary -> witness-disagreement', error.kind == 'witness-disagreement')
good_cursor = {'cursor_report': 'reported', 'pairs': [[[3, 4], [3, 4]], [[7, 9], [7, 9]]]}
r3 = RD.evidence(make_run('r-c3', 'supdup', supdup_phases(s5=cursor_exchange((3, 4), (7, 9))), cursor=good_cursor))
check('cursor: both correct on the wire -> key present', ':cursor-report' in RD.witness_keys(r3, r3, 'supdup'))
check('cursor: the wire pairs are derived from the S5 request and reply octets',
      RD.cursor_from_wire(r3[1]) == ('reported', good_cursor['pairs']))
zero_cursor = {'cursor_report': 'constant-zero', 'pairs': [[[3, 4], [0, 0]], [[7, 9], [0, 0]]]}
r_zero = RD.evidence(make_run('r-c-zero', 'supdup', supdup_phases(s5=cursor_exchange((3, 4), (7, 9), ((0, 0), (0, 0)))),
                              cursor=zero_cursor))
check('cursor: constant zero on the wire -> :cursor-report :constant-zero',
      RD.witness_keys(r_zero, r_zero, 'supdup')[-2:] == [':cursor-report', ':constant-zero'])
for label, s5 in (
        ('no S5 traffic in either direction (the reviewer case)', ()),
        ('requests written but no reply', cursor_exchange((3, 4), (7, 9), (None, None))[:2]),
        ('replies read before the requests were written',
         [('rx', bytes([0o34, 0o20, 3, 4, 0o34, 0o20, 7, 9])), ('tx', bytes([RD.MV0, 3, 4, RD.ORS, RD.MV0, 7, 9, RD.ORS]))]),
        ('replies on the wire differ from the noted pairs', cursor_exchange((3, 4), (7, 9), ((3, 4), (3, 4)))),
        ('only the first request on the wire', cursor_exchange((3, 4), (7, 9))[:3])):
    unsupported = RD.evidence(make_run(f'r-c-{label[:24].replace(" ", "-")}', 'supdup', supdup_phases(s5=s5), cursor=good_cursor))
    check(f'cursor: {label} -> no :cursor-report key', ':cursor-report' not in RD.witness_keys(unsupported, unsupported, 'supdup'))
    check(f'cursor: {label} -> no key even beside a supported run',
          ':cursor-report' not in RD.witness_keys(r3, unsupported, 'supdup'))


quoted = [('tx', bytes([0o215, RD.MV0, 3, 4])), ('tx', bytes([RD.ORS])), ('rx', bytes([0o34, 0o20, 3, 4])),
          ('tx', bytes([0o215, RD.MV0, 7, 9])), ('tx', bytes([RD.ORS])), ('rx', bytes([0o34, 0o20, 7, 9]))]
quoted_run = RD.evidence(make_run('r-c-quoted', 'supdup', supdup_phases(s5=quoted), cursor=good_cursor))
check('cursor: both motions quoted by TDQOT (the reviewer case) -> no request decoded, no :cursor-report key',
      RD.cursor_from_wire(quoted_run[1])[0] != 'reported'
      and ':cursor-report' not in RD.witness_keys(quoted_run, quoted_run, 'supdup'))
split_motion = [('tx', bytes([RD.MV0, 3])), ('tx', bytes([4])), ('tx', bytes([RD.ORS])), ('rx', bytes([0o34, 0o20, 3, 4])),
                ('tx', bytes([RD.MV0, 7, 9])), ('tx', bytes([RD.ORS])), ('rx', bytes([0o34, 0o20, 7, 9]))]
split_run = RD.evidence(make_run('r-c-split-motion', 'supdup', supdup_phases(s5=split_motion), cursor=good_cursor))
check('cursor: a motion split over two writes still decodes as a request -> :cursor-report :reported',
      RD.cursor_from_wire(split_run[1]) == ('reported', good_cursor['pairs'])
      and RD.witness_keys(split_run, split_run, 'supdup')[-2:] == [':cursor-report', ':reported'])


def s4_tail_run(label, s4_tx, s5=None):
    phases = [(n, c + [('tx', s4_tx)]) if n == 'S4' else (n, c)
              for n, c in supdup_phases(s5=s5 if s5 is not None else cursor_exchange((3, 4), (7, 9)))]
    return RD.evidence(make_run(f'r-c-{label}', 'supdup', phases, cursor=good_cursor))


check('cursor: complete display instructions before S5 keep the requests -> :cursor-report :reported',
      RD.cursor_from_wire(s4_tail_run('s4-complete', bytes([0o215, RD.MV0, 0o220, 0o200, 1, 2, 3, 4]))[1])[0] == 'reported')
for label, run in (
        ('TDQOT at the end of S4 quotes the first S5 motion', s4_tail_run('s4-qot', bytes([0o215]))),
        ('a TDMOV opened in S4 takes the first S5 motion as operands', s4_tail_run('s4-mov', bytes([0o200, 1]))),
        ('an undecodable instruction earlier in the display stream', s4_tail_run('s4-graphics', bytes([0o231]))),
        ('MV0 and its operands inside a TDMOV', s4_tail_run('s5-in-mov', b'', s5=[
            ('tx', bytes([0o200, 1, RD.MV0, 3, 4])), ('tx', bytes([RD.ORS])), ('rx', bytes([0o34, 0o20, 3, 4])),
            ('tx', bytes([0o200, 1, RD.MV0, 7, 9])), ('tx', bytes([RD.ORS])), ('rx', bytes([0o34, 0o20, 7, 9]))])),
        ('text between the motion and the output reset', s4_tail_run('s5-text', b'', s5=[
            ('tx', bytes([RD.MV0, 3, 4, 0x41])), ('tx', bytes([RD.ORS])), ('rx', bytes([0o34, 0o20, 3, 4])),
            ('tx', bytes([RD.MV0, 7, 9, 0x41])), ('tx', bytes([RD.ORS])), ('rx', bytes([0o34, 0o20, 7, 9]))]))):
    check(f'cursor: {label} -> no :cursor-report key',
          RD.cursor_from_wire(run[1])[0] != 'reported' and ':cursor-report' not in RD.witness_keys(run, run, 'supdup'))


def t4_run(label, chunks, timing):
    return RD.evidence(make_run(f't4-{label}', 'telnet', [(n, c) if n != 'T4' else ('T4', chunks) for n, c in telnet_phases()],
                                timing=timing))


t4_will = RD.evidence(ok_run)
check('timing: request then WILL on the wire -> :timing-mark :will', RD.witness_keys(t4_will, t4_will, 'telnet')[-2:] == [':timing-mark', ':will'])
t4_wont = t4_run('wont', [('tx', RD.TIMING_REQUEST), ('rx', bytes([255, 252, 6]))], 'wont')
check('timing: request then WONT on the wire -> :timing-mark :wont', RD.witness_keys(t4_wont, t4_wont, 'telnet')[-2:] == [':timing-mark', ':wont'])
t4_silent = t4_run('silent', [('tx', RD.TIMING_REQUEST)], 'silent')
check('timing: request with no answer -> :timing-mark :silent', RD.witness_keys(t4_silent, t4_silent, 'telnet')[-2:] == [':timing-mark', ':silent'])
for label, chunks in (('no T4 client octets in either run (the reviewer case)', [('tx', RD.TIMING_REQUEST)]),
                      ('no request written', [('rx', bytes([255, 251, 6]))]),
                      ('WILL read before the request was written', [('rx', bytes([255, 251, 6])), ('tx', RD.TIMING_REQUEST)]),
                      ('answer for another option', [('tx', RD.TIMING_REQUEST), ('rx', bytes([255, 251, 7]))])):
    unsupported = t4_run(label[:20].replace(' ', '-'), chunks, 'will')
    check(f'timing: note will with {label} -> no :timing-mark key', ':timing-mark' not in RD.witness_keys(unsupported, unsupported, 'telnet'))
    check(f'timing: {label} -> no key even beside a supported run', ':timing-mark' not in RD.witness_keys(t4_will, unsupported, 'telnet'))

ESCAPED_NAWS = bytes([255, 250, 31, 255, 255, 253, 6, 1, 255, 240])
naws_only = t4_run('naws-escaped', [('tx', ESCAPED_NAWS), ('rx', bytes([255, 251, 6]))], 'will')
check('timing: ff fd 06 inside an escaped NAWS subnegotiation is not a request', RD.timing_from_wire(naws_only[1]) == 'not-asked')
check('timing: escaped NAWS pair (the reviewer case) -> no :timing-mark key',
      ':timing-mark' not in RD.witness_keys(naws_only, naws_only, 'telnet'))
naws_then_do = t4_run('naws-then-do', [('tx', ESCAPED_NAWS + RD.TIMING_REQUEST), ('rx', bytes([255, 251, 6]))], 'will')
check('timing: escaped NAWS followed by a framed DO 6 -> :timing-mark :will',
      RD.witness_keys(naws_then_do, naws_then_do, 'telnet')[-2:] == [':timing-mark', ':will'])
split_after = t4_run('split-after', [('tx', bytes([255, 253])), ('tx', bytes([6])), ('rx', bytes([255, 251, 6]))], 'will')
check('timing: DO 6 split over two writes, WILL after the completing write -> :timing-mark :will',
      RD.witness_keys(split_after, split_after, 'telnet')[-2:] == [':timing-mark', ':will'])
split_between = t4_run('split-between', [('tx', bytes([255, 253])), ('rx', bytes([255, 251, 6])), ('tx', bytes([6]))], 'will')
check('timing: WILL read before the write that completed DO 6 -> silent, no :timing-mark key',
      RD.timing_from_wire(split_between[1]) == 'silent'
      and ':timing-mark' not in RD.witness_keys(split_between, split_between, 'telnet'))

check('witness: derived from the raw captures, not the labels',
      RD.evidence(ok_run)[2]['witness'] == {'display': 'stdout', 'returned_input': 'cr-lf', 'local_echo': True})
check('witness: SUPDUP returned input derived from the S4 slice', RD.evidence(s_ok)[2]['witness']['returned_input'] == 'lf')
neither_run = make_run('w-neither', 'telnet', telnet_phases(), captures={'pty.out.bin': b''},
                       record_edit=lambda r: r.update(display_cut=0), witness={'display': 'neither', 'returned_input': 'cr-lf', 'local_echo': False})
check('witness: a truthful neither label over an empty pty capture is evidence-ok', verdict_of(neither_run) == 'evidence-ok')
keys_neither = RD.witness_keys(RD.evidence(ok_run), RD.evidence(neither_run), 'telnet')
check('witness: runs whose derived display differs give no :display key but keep stable fields',
      ':display' not in keys_neither and ':returned-input' in keys_neither)
other_token = 'c' * 32
for label, kw in (
        ('empty pty output under a stdout label', dict(captures={'pty.out.bin': b''})),
        ('token only after the display cut', dict(record_edit=lambda r: r.update(display_cut=0))),
        ('returned-input label forged', dict(witness={'display': 'stdout', 'returned_input': 'cr', 'local_echo': True})),
        ('local-echo label forged', dict(witness={'display': 'stdout', 'returned_input': 'cr-lf', 'local_echo': False})),
        ('tokens absent', dict(record_edit=lambda r: r.pop('tokens'))),
        ('display cut beyond the capture', dict(record_edit=lambda r: r.update(display_cut=10 ** 6))),
        ('display cut not an integer', dict(record_edit=lambda r: r.update(display_cut=str(CUT)))),
        ('pty input carries more than the typed keys', dict(captures={'pty.in.bin': KEYS.encode() + b'\rx'})),
        ('pty output capture missing', dict(captures={'pty.out.bin': None})),
        ('display token never sent by the server', dict(
            captures={'pty.out.bin': other_token.encode() + b'\r\n' + KEYS.encode() + b'\r\n'},
            record_edit=lambda r: r['tokens'].update(display=other_token)))):
    check(f'witness: {label} -> witness-disagreement',
          verdict_of(make_run(f'w-{label.replace(" ", "-")}', 'telnet', telnet_phases(), **kw)) == 'witness-disagreement')

UNDELIVERED = {'display': 'stdout', 'returned_input': None, 'local_echo': None}
NO_RETURN = [(n, c) if n != 'T7' else ('T7', []) for n, c in telnet_phases()]
legacy_silent = RD.evidence(make_run('w-legacy-silent', 'telnet', NO_RETURN, captures={'pty.out.bin': TOKEN.encode() + b'\r\n'},
                                     witness={'display': 'stdout', 'returned_input': 'absent', 'local_echo': False}))
legacy_keys = RD.witness_keys(legacy_silent, legacy_silent, 'telnet')
check('keys: pty.in.bin without a write count and nothing returned (the reviewer pair) -> no :returned-input or :local-echo',
      ':returned-input' not in legacy_keys and ':local-echo' not in legacy_keys and legacy_keys[:2] == [':display', ':stdout'])
zero_written = make_run('w-zero-written', 'telnet', NO_RETURN, captures={'pty.in.bin': b'', 'pty.out.bin': TOKEN.encode() + b'\r\n'},
                        record_edit=lambda r: r.update(pty={'keys_written': 0}), witness=UNDELIVERED)
check('keys: zero bytes written is evidence-ok with both input fields withheld',
      RD.evidence(zero_written)[2]['witness'] == UNDELIVERED)
zero_keys = RD.witness_keys(RD.evidence(zero_written), RD.evidence(zero_written), 'telnet')
check('keys: zero bytes written in both runs -> no :returned-input or :local-echo',
      ':returned-input' not in zero_keys and ':local-echo' not in zero_keys and ':display' in zero_keys)
partial = make_run('w-partial', 'telnet', NO_RETURN, captures={'pty.in.bin': KEYS.encode()[:5]},
                   record_edit=lambda r: r.update(pty={'keys_written': 5}), witness=UNDELIVERED)
partial_keys = RD.witness_keys(RD.evidence(partial), RD.evidence(partial), 'telnet')
check('keys: a short write in both runs -> no :returned-input or :local-echo',
      ':returned-input' not in partial_keys and ':local-echo' not in partial_keys)
mixed_keys = RD.witness_keys(RD.evidence(ok_run), RD.evidence(zero_written), 'telnet')
check('keys: one delivered run beside an undelivered one -> no :returned-input or :local-echo',
      ':returned-input' not in mixed_keys and ':local-echo' not in mixed_keys)
counted = make_run('w-counted', 'telnet', telnet_phases(), record_edit=lambda r: r.update(pty={'keys_written': len(KEYS) + 1}))
counted_keys = RD.witness_keys(RD.evidence(counted), RD.evidence(counted), 'telnet')
check('keys: the whole challenge written (count and capture agree) -> :returned-input :cr-lf :local-echo t',
      counted_keys[4:8] == [':returned-input', ':cr-lf', ':local-echo', 't'])
counted_silent = make_run('w-counted-silent', 'telnet', NO_RETURN, captures={'pty.out.bin': TOKEN.encode() + b'\r\n'},
                          record_edit=lambda r: r.update(pty={'keys_written': len(KEYS) + 1}),
                          witness={'display': 'stdout', 'returned_input': 'absent', 'local_echo': False})
silent_keys = RD.witness_keys(RD.evidence(counted_silent), RD.evidence(counted_silent), 'telnet')
check('keys: the whole challenge written and nothing returned -> :returned-input :absent :local-echo nil',
      silent_keys[4:8] == [':returned-input', ':absent', ':local-echo', 'nil'])
legacy_returned = RD.witness_keys(RD.evidence(ok_run), RD.evidence(ok_run), 'telnet')
check('keys: without a write count, keys and CR returned on the wire prove delivery',
      legacy_returned[4:8] == [':returned-input', ':cr-lf', ':local-echo', 't'])
for label, kw in (
        ('write count above the pty capture', dict(captures={'pty.in.bin': b''}, record_edit=lambda r: r.update(pty={'keys_written': len(KEYS) + 1}))),
        ('write count below the pty capture', dict(record_edit=lambda r: r.update(pty={'keys_written': 5}))),
        ('pty capture not a prefix of the challenge', dict(captures={'pty.in.bin': b'x'}, record_edit=lambda r: r.update(pty={'keys_written': 1})))):
    check(f'keys: {label} -> witness-disagreement',
          verdict_of(make_run(f'w-k-{label.replace(" ", "-")}', 'telnet', telnet_phases(), **kw)) == 'witness-disagreement')

check('pair order: late against conforming is phase-attribution-differs, not the late run\'s own refusal',
      pair_of(late, ok_run) == 'phase-attribution-differs')
check('pair order negative: late against itself still refuses with no-client-evidence',
      pair_of(late, late) == 'no-client-evidence')
verdict_booking = WORK / 'verdict-booking.json'
verdict_booking.write_text(json.dumps({'generations': {'late': {'out': str(late)}, 'ok': {'out': str(ok_run)}}}))
try:
    RD.verdict(str(verdict_booking), L.sha256_file(verdict_booking), 'late', 'ok')
    late_verdict = 'evidence-ok'
except RD.Refused as error:
    late_verdict = error.kind
check('pair order: the driver verdict path for ctl-late reports phase-attribution-differs',
      late_verdict == 'phase-attribution-differs')


def verdict_pair(name, mode_a, mode_b, a=late, b=ok_run):
    runs = {}
    for g, source, mode in (('late', a, mode_a), ('ok', b, mode_b)):
        target = fresh(f'{name}-{g}')
        shutil.copytree(source, target, dirs_exist_ok=True)
        record = json.loads((target / 'record.json').read_text())
        record['mode'] = mode
        (target / 'record.json').write_text(json.dumps(record))
        runs[g] = {'out': str(target)}
    path = WORK / f'{name}-booking.json'
    path.write_text(json.dumps({'generations': runs}))
    try:
        RD.verdict(str(path), L.sha256_file(path), 'late', 'ok')
        return 'evidence-ok'
    except RD.Refused as error:
        return error.kind


check('pair order: the driver verdict path with the live modes (late against conform, as ctl-late ran) -> phase-attribution-differs',
      verdict_pair('vp-live', 'fixture-telnet:late', 'fixture-telnet:conform') == 'phase-attribution-differs')
check('pair order: the same differing modes through pair() as reduce uses it -> mode-differs',
      pair_of(WORK / 'vp-live-late', WORK / 'vp-live-ok') == 'mode-differs')
check('pair order: the driver verdict path still refuses a TELNET run against a SUPDUP run -> mode-differs',
      verdict_pair('vp-proto', 'fixture-telnet:late', 'fixture-supdup:conform', b=s_ok) == 'mode-differs')


def bound_pair(name, outer_edit=None, record_edit=None, booking_edit=None, files_edit=None, protocol='telnet',
               phases=None, run_kw=None):
    bundle = fresh(f'bound-{name}')
    pins_path = bundle / 'pins.json'
    entries = {'plink': store_pin(program='plink'), 'sbcl': store_pin(program='sbcl')}
    pins_path.write_text(json.dumps({'entries': entries}))
    pins_sha = L.sha256_file(pins_path)
    programs = [{'name': n, 'entry_sha256': L.canonical_sha256(entries[n]), 'sha256': entries[n]['sha256']} for n in ('plink', 'sbcl')]
    booking = {'pins_path': str(pins_path), 'pins_sha256': pins_sha, 'generations': {}, 'tree': TREE, 'stimulus': dict(STIMULUS)}
    mode = 'plink-supdup' if protocol == 'supdup' else 'plink-telnet'
    gens = []
    for role in ('measure-r1', 'measure-r2'):
        g = f'{name}-{role}'
        gens.append(g)
        run_dir = bundle / 'runs' / g
        booking['generations'][g] = {'mode': mode, 'role': role, 'out': str(run_dir / 'output'),
                                     'cache': str(run_dir / 'cache'), 'programs': programs}
    if booking_edit:
        booking_edit(booking)
    booking_path = bundle / 'booking.json'
    booking_path.write_text(json.dumps(booking))
    booking_sha = L.sha256_file(booking_path)
    for g in gens:
        entry = booking['generations'][g]
        out = Path(entry['out'])
        out.parent.mkdir(parents=True)

        def edit(r, g=g):
            client_argv = [entries['plink']['file'], *L.MODES[mode]['args']]
            r.update(generation=g, pins_sha256=pins_sha, booking_sha256=booking_sha,
                     programs={p['name']: {'entry_sha256': p['entry_sha256'], 'file_sha256': p['sha256']} for p in programs})
            r['processes']['client'].update(exe=entries['plink']['exe'], cmdline=list(client_argv), argv=list(client_argv))
            (record_edit or (lambda r, g: None))(r, g)
        default = telnet_phases() if protocol == 'telnet' else supdup_phases()
        kw = (run_kw or (lambda g: {}))(g)
        source = make_run(f'bound-src-{name}-{g}', protocol, phases or default, record_edit=edit, **kw)
        (source / 'server.stderr').write_bytes(b'')
        if files_edit:
            files_edit(source, g)
        shutil.copytree(source, out)
        checks = {k: True for k in ('no_process', 'no_lease_dir', 'no_listener', 'cache_fresh', 'output_exclusive',
                                    'host_no_listener', 'pins_match_booking', 'pins_stable', 'files_match_role')}
        outer = {'ok': True, 'checks': checks, 'booking_sha256': booking_sha, 'generation': g, 'mode': entry['mode'],
                 'role': entry['role'], 'out': entry['out'], 'dispatcher_exit': 0, 'listing': D.listing(out),
                 'pins_sha256_before': pins_sha, 'pins_sha256_after': pins_sha}
        if outer_edit:
            outer_edit(outer, g)
        if outer is not None and outer.get('drop') is None:
            (out.parent / 'outer.json').write_text(json.dumps(outer))
    return str(booking_path), booking_sha, gens


def reduce_of(name, **kw):
    booking_path, booking_sha, gens = bound_pair(name, **kw)
    try:
        return RD.reduce(booking_path, booking_sha, *gens)
    except RD.Refused as error:
        return error.kind


proposal = reduce_of('ok')
check('reduce: agreeing bound pair -> proposal', isinstance(proposal, str) and ':handshake' in proposal and ':t3b' in proposal)
check('reduce: proposal copies the booked client pin', isinstance(proposal, str) and store_pin()['sha256'] in proposal)
for label, edit, kind in (
        ('one outer receipt missing', lambda o, g: o.update(drop=g.endswith('r2') or None), 'outer-missing'),
        ('ok false', lambda o, g: o.update(ok=False), 'outer-not-ok'),
        ('ok true but one named check false', lambda o, g: o['checks'].update(no_listener=False), 'outer-not-ok'),
        ('one named check absent', lambda o, g: o['checks'].pop('no_process'), 'outer-not-ok'),
        ('receipt for another generation', lambda o, g: o.update(generation='other'), 'outer-mismatch'),
        ('output path not the booked one', lambda o, g: o.update(out='/elsewhere'), 'outer-mismatch'),
        ('dispatcher exit non-zero', lambda o, g: o.update(dispatcher_exit=3), 'outer-not-ok'),
        ('host verdict failed', lambda o, g: o['checks'].update(host_no_listener=False), 'outer-not-ok'),
        ('record digest differs from the receipt', lambda o, g: o['listing']['record.json'].update(sha256='0' * 64), 'outer-mismatch'),
        ('pins digest X in receipts while booking says Y', lambda o, g: o.update(pins_sha256_before='x', pins_sha256_after='x'),
         'pins-differ-from-booking')):
    check(f'reduce: {label} -> {kind}', reduce_of(label.replace(' ', '-'), outer_edit=edit) == kind)
check('reduce: the proposal display witness is derived from the raw captures', isinstance(proposal, str) and ':display :stdout' in proposal)
check('reduce: both pty captures empty under stdout labels -> witness-disagreement', reduce_of(
    'empty-pty', files_edit=lambda source, g: (source / 'pty.out.bin').write_bytes(b'')) == 'witness-disagreement')
check('reduce: one pty capture empty under a stdout label -> witness-disagreement', reduce_of(
    'one-empty-pty', files_edit=lambda source, g: g.endswith('r2') and (source / 'pty.out.bin').write_bytes(b'')) == 'witness-disagreement')
changed_path, changed_sha, changed_gens = bound_pair('client-digest-changed')
changed_pins = Path(json.loads(Path(changed_path).read_text())['pins_path'])
changed_entries = json.loads(changed_pins.read_text())
changed_entries['entries']['plink']['sha256'] = '9' * 64
changed_pins.write_text(json.dumps(changed_entries))
try:
    changed_result = RD.reduce(changed_path, changed_sha, *changed_gens)
except RD.Refused as error:
    changed_result = error.kind
check('reduce: client digest changed after both receipts -> pins-differ-from-booking',
      changed_result == 'pins-differ-from-booking')
check('reduce: booked client entry digest not the pins entry, records agreeing -> pins-differ-from-booking', reduce_of(
    'client-entry', booking_edit=lambda b: next(iter(b['generations'].values()))['programs'][0].update(entry_sha256='1' * 64))
      == 'pins-differ-from-booking')
verified_path, verified_sha, verified_gens = bound_pair('client-verified')
verified_booking = json.loads(Path(verified_path).read_text())
verified_entry = json.loads(Path(verified_booking['pins_path']).read_text())['entries']['plink']
check('reduce: the emitted client is the booked entry from the verified bytes',
      RD.verified_client(verified_booking, verified_gens) == verified_entry
      and f':sha256 "{verified_entry["sha256"]}"' in RD.reduce(verified_path, verified_sha, *verified_gens)
      and f':file "{verified_entry["file"]}"' in RD.reduce(verified_path, verified_sha, *verified_gens))
check('reduce: role geom refused', reduce_of('geom', booking_edit=lambda b: [e.update(role='geom') for e in b['generations'].values()]) == 'roles')
check('reduce: record mode differing from the receipt', reduce_of('mode', record_edit=lambda r, g: r.update(mode='inetutils-telnet')) == 'outer-mismatch')
check('reduce: records carrying pins digest X', reduce_of('rec-pins', record_edit=lambda r, g: r.update(pins_sha256='x')) == 'pins-differ-from-booking')
check('reduce: one program entry digest differing in both records', reduce_of(
    'rec-prog', record_edit=lambda r, g: r['programs']['plink'].update(entry_sha256='x')) == 'pins-differ-from-booking')
check('reduce: agreeing pair with S2 greeting removed emits nothing', 'server-action-mismatch' == pair_of(s_nogreet, s_nogreet))
silent_proposal = reduce_of('keys-silent', phases=NO_RETURN, files_edit=lambda source, g: (source / 'pty.out.bin').write_bytes(
    TOKEN.encode() + b'\r\n'), run_kw=lambda g: {'witness': {'display': 'stdout', 'returned_input': 'absent', 'local_echo': False}})
check('reduce: the reviewer pair (no write count, nothing returned) proposes no :returned-input or :local-echo',
      isinstance(silent_proposal, str) and ':display :stdout' in silent_proposal
      and ':returned-input' not in silent_proposal and ':local-echo' not in silent_proposal)

REAL_T = {'T1': [], 'T2': ['(:OPTION :REMOTE 31 :ENABLED)', '(:SUBNEGOTIATION 31 #(0 80 0 24))'],
          'T3a': ['(:OPTION :REMOTE 24 :ENABLED)'], 'T3b': ['(:SUBNEGOTIATION 24 #(0 68 85 77 66))']}
REAL_S1 = '(:PARAMETERS :COUNT 5 :TCTYP 7 :TTYOPT 40 :TCMXV 24 :TCMXH 79 :TTYROL 0 :SMARTS\n NIL :ISPEED NIL :OSPEED NIL :EXTRA NIL)'
check('events: the conforming TELNET exchange derives the codec\'s event text',
      {n: [RD.lisp_text(e) for e in evs] for n, evs in RD.h_events(RD.evidence(ok_run)[1], 'telnet')} == REAL_T)
check('events: a pretty-printed line break in the record text reads as the derived form',
      RD.lisp_form(REAL_S1) == RD.supdup_h_events({'S1': {'rx': SUPDUP_BLOCK}, 'S2': {'rx': b''}})['S1'][0])
check('events: the conforming SUPDUP run with the codec\'s literal text is evidence-ok',
      verdict_of(make_run('ev-s-literal', 'supdup', supdup_phases(), events={'S1': [REAL_S1], 'S2': []})) == 'evidence-ok')
ANCHORS = (
    ('option zoo', 'telnet',
     {'T1': bytes([255, 251, 3, 255, 251, 0, 255, 253, 1, 255, 253, 31, 255, 252, 5, 255, 241, 255, 253, 6]),
      'T2': bytes([255, 251, 31, 255, 250, 31, 0, 132, 0, 50, 255, 240]), 'T3a': bytes([255, 252, 24]), 'T3b': b''},
     {'T1': ['(:SEND #(255 253 3))', '(:OPTION :REMOTE 3 :ENABLED)', '(:SEND #(255 253 0))', '(:OPTION :REMOTE 0 :ENABLED)',
             '(:SEND #(255 251 1))', '(:OPTION :LOCAL 1 :ENABLED)', '(:SEND #(255 252 31))', '(:OPTION :LOCAL 31 :REFUSED)',
             '(:OPTION :REMOTE 5 :DUPLICATE)', '(:COMMAND 241)', '(:TIMING-REQUEST 1)'],
      'T2': ['(:OPTION :REMOTE 31 :ENABLED)', '(:SUBNEGOTIATION 31 #(0 132 0 50))'],
      'T3a': ['(:OPTION :REMOTE 24 :REFUSED)'], 'T3b': []}),
    ('NVT data after IS', 'telnet',
     {'T1': b'', 'T2': bytes([255, 252, 31]), 'T3a': bytes([255, 251, 24]),
      'T3b': IS_DUMB + b'x\r\n\r\0'},
     {'T1': [], 'T2': ['(:OPTION :REMOTE 31 :REFUSED)'], 'T3a': ['(:OPTION :REMOTE 24 :ENABLED)'],
      'T3b': ['(:SUBNEGOTIATION 24 #(0 68 85 77 66))', '(:DATA 120)', '(:NEWLINE)', '(:DATA 13)']}),
    ('BINARY CR before NAWS', 'telnet',
     {'T1': bytes([255, 251, 0]), 'T2': bytes([255, 251, 31, 13, 255, 250, 31, 0, 132, 0, 50, 255, 240]),
      'T3a': bytes([255, 252, 24]), 'T3b': b''},
     {'T1': ['(:SEND #(255 253 0))', '(:OPTION :REMOTE 0 :ENABLED)'],
      'T2': ['(:OPTION :REMOTE 31 :ENABLED)', '(:DATA 13)', '(:SUBNEGOTIATION 31 #(0 132 0 50))'],
      'T3a': ['(:OPTION :REMOTE 24 :REFUSED)'], 'T3b': []}),
    ('SUPDUP block, location, keys', 'supdup',
     {'S1': SUPDUP_BLOCK + bytes([0o300, 0o302]) + b'ab\0x', 'S2': bytes([0o34, 0o34, 0o34, 0o1, 5])},
     {'S1': ['(:PARAMETERS :COUNT 5 :TCTYP 7 :TTYOPT 40 :TCMXV 24 :TCMXH 79 :TTYROL 0 :SMARTS NIL :ISPEED NIL :OSPEED NIL :EXTRA NIL)',
             '(:LOCATION #(97 98))', '(:KEY 120)'],
      'S2': ['(:KEY 28)', '(:ALLOCATION :INCREMENT 5)']}),
    ('SUPDUP long block', 'supdup',
     {'S1': supdup_words((2**18 - 9) << 18, 7, 0o50, 24, 79, 0, 1, 2, 3, 4), 'S2': b''},
     {'S1': ['(:PARAMETERS :COUNT 9 :TCTYP 7 :TTYOPT 40 :TCMXV 24 :TCMXH 79 :TTYROL 0 :SMARTS 1 :ISPEED 2 :OSPEED 3 :EXTRA (4))'],
      'S2': []}))
for label, protocol, rx, expected in ANCHORS:
    view = {name: {'rx': data} for name, data in rx.items()}
    derived = RD.telnet_h_events(view) if protocol == 'telnet' else RD.supdup_h_events(view)
    check(f'events: anchor shared with serve-pilot.lisp (real codec): {label}',
          {n: [RD.lisp_text(e) for e in evs] for n, evs in derived.items()} == expected)
for label, protocol, rx in (
        ('unsolicited TIMING-MARK answer', 'telnet', {'T1': bytes([255, 251, 6]), 'T2': b'', 'T3a': b'', 'T3b': b''}),
        ('NAWS value before WILL NAWS', 'telnet', {'T1': NAWS_OK[3:], 'T2': b'', 'T3a': b'', 'T3b': b''}),
        ('IS without SEND', 'telnet', {'T1': b'', 'T2': b'', 'T3a': bytes([255, 251, 24]) + IS_DUMB, 'T3b': b''}),
        ('non-ASCII NVT octet', 'telnet', {'T1': b'\x80', 'T2': b'', 'T3a': b'', 'T3b': b''}),
        ('SUPDUP cursor report without a request', 'supdup', {'S1': SUPDUP_BLOCK + bytes([0o34, 0o20, 3, 4]), 'S2': b''}),
        ('SUPDUP type not 7', 'supdup', {'S1': supdup_words((2**18 - 5) << 18, 5, 0o50, 24, 79, 0), 'S2': b''})):
    view = {name: {'rx': data} for name, data in rx.items()}
    refused(f'events: {label} does not decode', 'events-contradict-capture',
            RD.telnet_h_events if protocol == 'telnet' else RD.supdup_h_events, view, module=RD, exception=RD.Refused)

BIG_NAWS = ['(:OPTION :REMOTE 31 :ENABLED)', '(:SUBNEGOTIATION 31 #(0 132 0 50))']


def set_t2_events(r, g=None, texts=BIG_NAWS):
    next(p for p in r['server']['result']['phases'] if p['name'] == 'T2').update(events=list(texts))


def seal_t2(h, texts=BIG_NAWS):
    next(p for p in h if p['name'] == 'T2').update(events=list(texts))


check('reduce: both records carry a 132x50 NAWS event the raw 80x24 exchange and both seals lack (the reviewer case)',
      reduce_of('naws-forged', record_edit=set_t2_events) == 'events-contradict-capture')
check('reduce: records and seals both carry the 132x50 event, raw octets say 80x24 -> events-contradict-capture',
      reduce_of('naws-forged-sealed', record_edit=set_t2_events, run_kw=lambda g: {'seal_edit': seal_t2}) == 'events-contradict-capture')
for label, kw, kind in (
        ('seal events differ from the record and the raw exchange', dict(seal_edit=seal_t2), 'events-contradict-capture'),
        ('record events unreadable', dict(record_edit=lambda r: set_t2_events(r, texts=['(:OPTION :REMOTE'])), 'events-contradict-capture'),
        ('record events dropped', dict(record_edit=lambda r: set_t2_events(r, texts=[])), 'events-contradict-capture'),
        ('sealed octets differ from the raw slice', dict(seal_edit=lambda h: h[1].update(rx_hex='00')), 'seal-disagreement'),
        ('seal lacks a handshake phase', dict(seal_edit=lambda h: h.pop()), 'handshake-mid-frame'),
        ('seal carries a phase past the handshake', dict(seal_edit=lambda h: h.append(dict(h[-1], name='T6'))), 'seal-disagreement'),
        ('h_seal is not the digest of handshake.json', dict(record_edit=lambda r: r.update(h_seal='0' * 64)), 'seal-disagreement')):
    check(f'events: {label} -> {kind}', verdict_of(make_run(f'ev-{label[:28].replace(" ", "-")}', 'telnet', telnet_phases(), **kw)) == kind)
check('events: a SUPDUP seal whose parameters event names 132 columns -> events-contradict-capture', verdict_of(make_run(
    'ev-s-forged', 'supdup', supdup_phases(),
    events={'S1': ['(:PARAMETERS :COUNT 5 :TCTYP 7 :TTYOPT 40 :TCMXV 50 :TCMXH 131 :TTYROL 0 :SMARTS NIL :ISPEED NIL :OSPEED NIL :EXTRA NIL)']}))
      == 'events-contradict-capture')
def unquoted_numbers(text):
    return re.findall(r'(?<![0-9A-Za-z])[0-9]+(?![0-9A-Za-z])', re.sub(r'"(?:[^"\\]|\\.)*"', '""', text))


check('unquoted numbers: a digest string holding 132 contributes no number',
      unquoted_numbers('(:measured ("g-r1" "ab132cd" "132"))') == [])
check('unquoted numbers: an event octet 132 is a number', '132' in unquoted_numbers('(:t2 (:SUBNEGOTIATION 31 #(0 132 0 50)))'))
check('unquoted numbers: a geometry 132 is a number', '132' in unquoted_numbers(':geometry (50 132)'))
check('reduce: proposal events are the derived forms of the verified exchange',
      isinstance(proposal, str) and '(:t2 (:OPTION :REMOTE 31 :ENABLED) (:SUBNEGOTIATION 31 #(0 80 0 24)))' in proposal
      and ':geometry (24 80)' in proposal and '132' not in unquoted_numbers(proposal))

check('reduce: the proposal stimulus is the booked server digest', isinstance(proposal, str) and f':stimulus "{STIMULUS["server"]}"' in proposal)
for label, kw in (
        ('runs name different server digests (the reviewer case)',
         dict(record_edit=lambda r, g: g.endswith('r2') and r.update(digests={**STIMULUS, 'server': 'a' * 64}))),
        ('both runs agree on a server digest that is not booked',
         dict(record_edit=lambda r, g: r.update(digests={**STIMULUS, 'server': 'a' * 64}))),
        ('one run names another launcher', dict(record_edit=lambda r, g: g.endswith('r1') and r.update(digests={**STIMULUS, 'launcher': 'a' * 64}))),
        ('one run records another tree', dict(record_edit=lambda r, g: g.endswith('r2') and r.update(tree='0' * 40))),
        ('the booking names no stimulus', dict(booking_edit=lambda b: b.pop('stimulus')))):
    check(f'reduce: {label} -> stimulus-differs', reduce_of(f'stim-{label[:20].replace(" ", "-")}', **kw) == 'stimulus-differs')

BIG_NAWS_WIRE = bytes([255, 250, 31, 0, 132, 0, 50, 255, 240])
check('frames: a CR before IAC SB leaves the subnegotiation framed',
      [f[:3] for f in RD.telnet_frames(b'\r' + BIG_NAWS_WIRE)[0]] == [('data', 13, 0), ('sb', 31, bytes([0, 132, 0, 50]))])
check('frames: control without the CR frames the same subnegotiation',
      [f[:2] for f in RD.telnet_frames(BIG_NAWS_WIRE)[0]] == [('sb', 31)])


def binary_phases(cr):
    return telnet_phases(t1=[('rx', bytes([255, 251, 0])), ('tx', bytes([255, 253, 0]))],
                         t2=[('tx', bytes([255, 253, 31])), ('rx', bytes([255, 251, 31]) + (b'\r' if cr else b'') + BIG_NAWS_WIRE)])


binary_cr = reduce_of('binary-cr-naws', phases=binary_phases(True))
check('reduce: remote BINARY, a literal CR before the only NAWS report (the reviewer case) -> :geometry (50 132) as the events say',
      isinstance(binary_cr, str) and ':geometry (50 132)' in binary_cr
      and '(:t2 (:OPTION :REMOTE 31 :ENABLED) (:DATA 13) (:SUBNEGOTIATION 31 #(0 132 0 50)))' in binary_cr
      and ':evidence (:negotiated-naws :terminal-type-send-is)' in binary_cr)
binary_plain = reduce_of('binary-naws', phases=binary_phases(False))
check('reduce: control without the CR -> the same :geometry (50 132)', isinstance(binary_plain, str) and ':geometry (50 132)' in binary_plain)
check('reduce: no BINARY, a CR left pending at the end of T2 -> handshake-mid-frame',
      reduce_of('nvt-cr-naws', phases=telnet_phases(t2=[('tx', bytes([255, 253, 31])), ('rx', NAWS_OK[:3] + b'\r' + NAWS_OK[3:])]))
      == 'handshake-mid-frame')
check('reduce: no BINARY, CR NUL before the NAWS report is evidence', isinstance(reduce_of(
    'nvt-crnul-naws', phases=telnet_phases(t2=[('tx', bytes([255, 253, 31])), ('rx', NAWS_OK[:3] + b'\r\0' + NAWS_OK[3:])])), str))

keys_from_server = [(n, c) if n != 'T6' else ('T6', [('tx', TOKEN.encode() + b'\r\n' + KEYS.encode())]) for n, c in telnet_phases()]
check('witness: the keys token in the server T6 octets -> witness-disagreement',
      verdict_of(make_run('w-keys-tx', 'telnet', keys_from_server)) == 'witness-disagreement')
check('witness: control with the keys token only in client octets is evidence-ok', verdict_of(make_run('w-keys-rx', 'telnet', telnet_phases())) == 'evidence-ok')
check('reduce: both runs carry the keys token in server TX, returned input agreeing (the reviewer case) -> witness-disagreement',
      reduce_of('keys-tx', phases=keys_from_server) == 'witness-disagreement')
check('witness: the keys token in SUPDUP S5 server octets -> witness-disagreement', verdict_of(make_run(
    'w-keys-s5', 'supdup', supdup_phases(s5=[('tx', KEYS.encode())]))) == 'witness-disagreement')

check('reduce: control: observed client exe and arguments equal the pin and the mode', isinstance(proposal, str))
for label, edit in (
        ('one run executed another file (the reviewer case)',
         lambda r, g: g.endswith('r2') and r['processes']['client'].update(exe='/nix/store/' + 'a' * 32 + '-other/bin/plink')),
        ('both runs executed another file', lambda r, g: r['processes']['client'].update(exe='/bin/sh')),
        ('one run ran the SUPDUP arguments', lambda r, g: g.endswith('r1') and r['processes']['client'].update(
            cmdline=[PY, *L.MODES['plink-supdup']['args']], argv=[PY, *L.MODES['plink-supdup']['args']])),
        ('the observed command line differs from the recorded argv',
         lambda r, g: r['processes']['client'].update(cmdline=[PY, '-batch', '-telnet', '-P', '10024', '127.0.0.1'])),
        ('the recorded argv differs from the mode', lambda r, g: r['processes']['client'].update(argv=[PY])),
        ('the client record carries no observed exe or command line',
         lambda r, g: [r['processes']['client'].pop(k) for k in ('exe', 'cmdline', 'argv')])):
    check(f'reduce: {label} -> client-differs', reduce_of(f'proc-{label[:24].replace(" ", "-")}', record_edit=edit) == 'client-differs')
check('reduce: the booked client is not the mode\'s client -> pins-differ-from-booking', reduce_of(
    'proc-mode-client', booking_edit=lambda b: [e.update(mode='inetutils-telnet') for e in b['generations'].values()],
    record_edit=lambda r, g: r.update(mode='inetutils-telnet')) == 'pins-differ-from-booking')

GOOD_FREE = {'/': 30e9, '/home': 30e9, '/tmp': D.GIB + 1}
check('space: /tmp one byte over 1 GiB passes', D.space_ok(GOOD_FREE.get)[1] is True)
check('space: /tmp exactly 1 GiB is refused', D.space_ok({**GOOD_FREE, '/tmp': D.GIB}.get)[1] is False)
check('space: /tmp at 1.69 GiB (the earlier refusal) now passes', D.space_ok({**GOOD_FREE, '/tmp': 1.81e9}.get)[1] is True)
check('space: / below 25 GB is refused', D.space_ok({**GOOD_FREE, '/': 24e9}.get)[1] is False)


def pre_launch_case(frees, gate_passes=True):
    calls, queue = [], list(frees)

    def space():
        calls.append('space')
        return D.space_ok({**GOOD_FREE, '/tmp': queue.pop(0)}.get)

    def gate(log):
        calls.append('gate')
        return [], gate_passes
    try:
        return D.pre_launch(lambda _: None, space=space, gate=gate), calls
    except SystemExit as error:
        return str(error), calls


result, calls = pre_launch_case([2 * D.GIB, 2 * D.GIB])
check('pre-launch: control: space, gate, space again, then launch', isinstance(result, tuple) and calls == ['space', 'gate', 'space'])
result, calls = pre_launch_case([2 * D.GIB, D.GIB // 2])
check('pre-launch: /tmp falls to 0.5 GiB during the load wait -> refused after the gate, not consumed',
      isinstance(result, str) and 'after the load gate' in result and 'not consumed' in result and calls == ['space', 'gate', 'space'])
result, calls = pre_launch_case([D.GIB // 2])
check('pre-launch: /tmp short before the wait -> refused without waiting', isinstance(result, str) and calls == ['space'])
result, calls = pre_launch_case([2 * D.GIB], gate_passes=False)
check('pre-launch: gate never passes -> refused, no recheck', isinstance(result, str) and 'load gate' in result and calls == ['space', 'gate'])

timing_reduced = reduce_of('t4-silent-wire', run_kw=lambda g: {'timing': 'will'},
                           phases=[(n, c) if n != 'T4' else ('T4', [('tx', RD.TIMING_REQUEST)]) for n, c in telnet_phases()])
check('reduce: note will but no T4 client octets in either run -> proposal without :timing-mark',
      isinstance(timing_reduced, str) and ':timing-mark' not in timing_reduced)
check('reduce: the conforming pair carries :timing-mark :will', isinstance(proposal, str) and ':timing-mark :will' in proposal)
naws_reduced = reduce_of('t4-naws-escaped', run_kw=lambda g: {'timing': 'will'},
                         phases=[(n, c) if n != 'T4' else ('T4', [('tx', ESCAPED_NAWS), ('rx', bytes([255, 251, 6]))])
                                 for n, c in telnet_phases()])
check('reduce: both T4 slices an escaped NAWS subnegotiation, client WILL 6 -> proposal without :timing-mark',
      isinstance(naws_reduced, str) and ':timing-mark' not in naws_reduced)
cursor_reduced = reduce_of('s5-empty', protocol='supdup', run_kw=lambda g: {'cursor': good_cursor})
check('reduce: cursor reported note with no S5 traffic in either run -> proposal without :cursor-report',
      isinstance(cursor_reduced, str) and ':cursor-report' not in cursor_reduced)
cursor_wire = reduce_of('s5-wire', protocol='supdup', phases=supdup_phases(s5=cursor_exchange((3, 4), (7, 9))),
                        run_kw=lambda g: {'cursor': good_cursor})
check('reduce: cursor requests and replies on the wire in both runs -> :cursor-report :reported',
      isinstance(cursor_wire, str) and ':cursor-report :reported' in cursor_wire)

check('classify: gate line only -> unconsumed', D.classify('dispatch: load gate: load1=9\n', 75, False, False, False, False) == 'unconsumed')
check('classify: pass line then child exit 75 -> consumed',
      D.classify('dispatch: load1=1.00 cpu.some.avg10=0.00\n', 75, False, False, False, False) == 'consumed')
check('classify: gate line plus existing output -> consumed', D.classify('dispatch: load gate: x\n', 75, False, True, False, False) == 'consumed')
check('classify: empty stderr with 75 -> consumed', D.classify('', 75, False, False, False, False) == 'consumed')
check('classify: lock busy then pass line -> consumed',
      D.classify('dispatch: acquisition lock busy\ndispatch: load1=1.00\n', 75, False, False, False, False) == 'consumed')
for role, (_, _, required) in D.ROLES.items():
    files = {name: {} for name in required}
    check(f'matrix {role}: exact set ok', all(D.files_match(role, files).values()))
    if required:
        partial = dict(files)
        partial.pop(required[0])
        check(f'matrix {role}: missing required file not ok', not all(D.files_match(role, partial).values()))
    check(f'matrix {role}: unlisted file not ok', not all(D.files_match(role, {**files, 'stray.bin': {}}).values()))
    check(f'matrix {role}: client-created home files are recorded, not part of the role set',
          all(D.files_match(role, {**files, 'home/.putty/randomseed': {}}).values()))
for role, extra in (('control:nodial', 'handshake.json'), ('control:serve-tcp', 'record.json'), ('control:foreign', 'wire.rx.bin')):
    files = {name: {} for name in D.ROLES[role][2]}
    check(f'matrix {role}: forbidden {extra} not ok', not all(D.files_match(role, {**files, extra: {}}).values()))
for name in D.FULL:
    files = {n: {} for n in D.FULL if n != name}
    check(f'matrix measure: missing {name} not ok', not all(D.files_match('measure-r1', files).values()))
def cli_case(name, status, stderr, samples=None):
    out = fresh(f'cli-{name}')
    (out / 'cli.json').write_text(json.dumps({'status': status, 'samples': samples if samples is not None else [
        {'tcp': [], 'anomalies': []}]}))
    (out / 'cli.stderr').write_text(stderr)
    return D.evidence_checks('control:serve-tcp', out, None, None, 'g', {})


check('note 7: serve-tcp with exit 2 and the Unix-endpoint refusal passes',
      all(cli_case('ok', 2, 'ttest: ' + D.SERVE_REFUSAL + '\n').values()))
check('note 7: exit 2 from an unrelated serious condition is not the refusal',
      not all(cli_case('other', 2, 'ttest: The value NIL is not of type STRING\n').values()))
check('note 7: the refusal text with another exit status fails', not all(cli_case('status', 1, D.SERVE_REFUSAL).values()))
check('note 7: a listener seen during the CLI run fails', not all(cli_case(
    'listener', 2, D.SERVE_REFUSAL, [{'tcp': [{'local': L.LISTEN_HEX, 'state': '0A', 'inode': 5}], 'anomalies': []}]).values()))
SIGNED = ['cache.nixos.org-1:abc']
check('supply: substituted with signature ok', D.supply_check({'signatures': SIGNED, 'ultimate': False}, '/p', '/d', 'substituted') == [])
check('supply: substituted without signature refused', D.supply_check({'signatures': [], 'ultimate': False}, '/p', '/d', 'substituted') != [])
check('supply: substituted but ultimate refused', D.supply_check({'signatures': SIGNED, 'ultimate': True}, '/p', '/d', 'substituted') != [])
check('supply: local build ultimate with deriver and log ok',
      D.supply_check({'signatures': [], 'ultimate': True, 'deriver': '/d'}, '/p', '/d', 'built-locally', 'log') == [])
check('supply: local build with another deriver refused',
      D.supply_check({'signatures': [], 'ultimate': True, 'deriver': '/x'}, '/p', '/d', 'built-locally', 'log') != [])
check('supply: local build not ultimate refused',
      D.supply_check({'signatures': [], 'ultimate': False, 'deriver': '/d'}, '/p', '/d', 'built-locally', 'log') != [])
check('supply: local build without log refused',
      D.supply_check({'signatures': [], 'ultimate': True, 'deriver': '/d'}, '/p', '/d', 'built-locally') != [])
check('supply: another hash prefix refused', D.supply_check({'path': '/q', 'signatures': SIGNED}, '/p', '/d', 'substituted') != [])
check('supply: the home-manager build refused', D.supply_check(
    {'path': '/nix/store/sgjg6zav-inetutils-2.7', 'signatures': SIGNED}, '/nix/store/sgjg6zav-inetutils-2.7', '/d', 'substituted') != [])
check('supply: unsigned non-ultimate closure path refused', D.supply_check(
    {'signatures': SIGNED}, '/p', '/d', 'substituted', closure=[{'path': '/c', 'signatures': [], 'ultimate': False}]) != [])
fake_store = fresh('client-store')
client_outputs = {}
for label, binary in (('cxvgsr4q2pyj8jvnn13rqbk56qqc2rnp-putty-0.85', 'plink'),
                      ('5jayl13zm9pwq11vg1qhp141yipwa0sx-inetutils-2.7', 'telnet'),
                      ('sgjg6zavzzmy7n438w4xd5j8kiqniphp-inetutils-2.7', 'telnet')):
    (fake_store / label / 'bin').mkdir(parents=True)
    (fake_store / label / 'bin' / binary).write_bytes(label.encode())
    client_outputs[label[:8]] = os.path.realpath(fake_store / label)
client_roots = fresh('client-roots')
for key, target in client_outputs.items():
    os.symlink(target, client_roots / key)


def supply_entry(key, **changes):
    entry = {'deriver': '/nix/store/d.drv', 'locked_drv': '/nix/store/d.drv', 'locked_out': client_outputs[key],
             'narHash': 'sha256-x', 'realization': 'substituted', 'signatures': SIGNED, 'ultimate': False}
    entry.update(changes)
    return entry


LOCKED_SUPPLY = {'plink': supply_entry('cxvgsr4q'), 'inetutils-telnet': supply_entry('5jayl13z')}


def client_pins_case(inetutils_root='5jayl13z', supply=LOCKED_SUPPLY):
    try:
        return D.client_pins(str(client_roots / 'cxvgsr4q'), str(client_roots / inetutils_root), supply)
    except SystemExit as error:
        return str(error)


pins_ok = client_pins_case()
check('pin creation: roots resolving to the locked outputs give store pins on those outputs',
      isinstance(pins_ok, dict) and pins_ok['plink']['store'] == client_outputs['cxvgsr4q']
      and pins_ok['inetutils-telnet']['store'] == client_outputs['5jayl13z']
      and pins_ok['inetutils-telnet']['sha256'] == sha(b'5jayl13zm9pwq11vg1qhp141yipwa0sx-inetutils-2.7'))
refusal = client_pins_case('sgjg6zav')
check('pin creation: inetutils root resolving to the differently hashed sgjg6zav output is refused',
      isinstance(refusal, str) and 'not the locked output' in refusal and 'inetutils-telnet' in refusal)
refusal = client_pins_case(supply={**LOCKED_SUPPLY, 'inetutils-telnet': supply_entry('5jayl13z', locked_out=None)})
check('pin creation: a supply entry without locked_out is refused', isinstance(refusal, str) and 'not the locked output' in refusal)
refusal = client_pins_case('sgjg6zav', {**LOCKED_SUPPLY, 'inetutils-telnet': supply_entry('sgjg6zav')})
check('pin creation: the sgjg6zav output named as locked is still refused by the supply rules',
      isinstance(refusal, str) and 'home-manager build is never used' in refusal)
refusal = client_pins_case(supply={**LOCKED_SUPPLY, 'inetutils-telnet': supply_entry('5jayl13z', signatures=[])})
check('pin creation: a locked output failing the supply rules is refused', isinstance(refusal, str) and 'supply refused' in refusal)
pins_out = fresh('client-pins-out') / 'pins.json'
try:
    D.make_pins(str(pins_out), '.', 'f' * 40, '/nonexistent', '/nonexistent', str(client_roots / 'cxvgsr4q'),
                str(client_roots / 'sgjg6zav'), LOCKED_SUPPLY)
    check('pin creation: make_pins refuses the alternate output', False)
except SystemExit as error:
    check('pin creation: make_pins refuses the alternate output before writing any pins',
          'not the locked output' in str(error) and not pins_out.exists())
samples = iter([{'pass': False}, {'pass': True}, {'pass': True}])
gate, passed = D.load_gate(lambda s: None, limit=100, sample=lambda: next(samples), sleep=lambda s: None)
check('gate: two consecutive passing samples required', passed and len(gate) == 3)
samples = iter([{'pass': True}, {'pass': False}, {'pass': True}] + [{'pass': False}] * 3)
gate, passed = D.load_gate(lambda s: None, limit=0, sample=lambda: next(samples), sleep=lambda s: None)
check('gate: a deadline without two consecutive passes refuses', not passed)
try:
    D.git('.', 'show', '/nix/store/x')
    check('pathcheck: git never receives an absolute path', False)
except AssertionError:
    check('pathcheck: git never receives an absolute path', True)

if shutil.which('git'):
    repo = fresh('pathcheck-repo')
    def g(*args):
        return subprocess.run(['git', '-C', str(repo), *args], capture_output=True, text=True, check=True).stdout.strip()
    g('init', '-q')
    g('config', 'user.email', 't@example.invalid')
    g('config', 'user.name', 't')
    stores = [os.path.realpath(sys.executable)]
    stores += sorted(str(p) for p in Path(stores[0]).parent.parent.rglob('*') if p.is_file() and not p.is_symlink()
                     and str(p).startswith('/nix/store/') and str(p) != stores[0])[:4]
    if len(stores) == 5 and all(s.startswith('/nix/store/') for s in stores):
        names = [f'f{i}.txt' for i in range(36)]
        for name in names:
            (repo / name).write_text(name)
        for path in ('flake.nix', 'ttest.asd', 'nix/x.nix', 'tests/fixtures/serve/catalog/subjects/s.lisp'):
            (repo / path).parent.mkdir(parents=True, exist_ok=True)
            (repo / path).write_text(path)
        rows = [(n, L.sha256_file(repo / n)) for n in names] + [(s, L.sha256_file(s)) for s in stores]
        manifest = '(:inputs (\n' + '\n'.join(f'("{n}" "{d}")' for n, d in rows) + '))\n'
        (repo / 'tests/fixtures/serve/telnet.lisp').write_text(manifest)
        (repo / 'tests/fixtures/serve/supdup.lisp').write_text(manifest)
        g('add', '-A')
        g('commit', '-qm', 'base')
        base = g('rev-parse', 'HEAD^{tree}')
        (repo / 'f1.txt').write_text('worktree only')
        check('booking: stimulus digests come from the booked tree blob, not the worktree',
              D.blob_sha256(repo, base, 'f1.txt') == sha(b'f1.txt'))
        (repo / 'f1.txt').write_text('f1.txt')
        report = D.pathcheck(repo, base, base)
        check('pathcheck: real manifest shape passes 36 repository / 5 store', report['verdict'] == 'pass' and report['split'] == [36, 5])
        (repo / 'scripts').mkdir()
        (repo / 'scripts/new-pilot.py').write_text('x')
        g('add', '-A')
        check('pathcheck: candidate adding only new pilot files passes', D.pathcheck(repo, base, g('write-tree'))['verdict'] == 'pass')

        def staged_case(label, mutate):
            copy = WORK / f'pathcheck-copy-{label.replace(" ", "-")}'
            shutil.copytree(repo, copy)
            mutate(copy)
            subprocess.run(['git', '-C', str(copy), 'add', '-A'], check=True)
            cand = subprocess.run(['git', '-C', str(copy), 'write-tree'], capture_output=True, text=True, check=True).stdout.strip()
            check(f'pathcheck: {label} fails', D.pathcheck(copy, base, cand)['verdict'] == 'fail')
        (repo / 'scripts/new-pilot.py').unlink()
        g('add', '-A')
        staged_case('staged change to the fixture manifest',
                    lambda r: (r / 'tests/fixtures/serve/telnet.lisp').write_text(manifest + ' '))
        staged_case('staged change to a fixture-pin subject',
                    lambda r: (r / 'tests/fixtures/serve/catalog/subjects/s.lisp').write_text('changed'))
        staged_case('staged change to ttest.asd', lambda r: (r / 'ttest.asd').write_text('changed'))
        staged_case('protected file renamed', lambda r: os.rename(r / 'flake.nix', r / 'flake2.nix'))
        staged_case('repository input changed', lambda r: (r / 'f3.txt').write_text('changed'))
        (repo / 'ttest.asd').write_text('worktree only')
        check('pathcheck: worktree-only change fails at step 1', D.pathcheck(repo, base, base)['verdict'] == 'fail')
        (repo / 'ttest.asd').write_text('ttest.asd')
        (repo / 'nix/untracked.nix').write_text('x')
        check('pathcheck: untracked file under nix/ fails', D.pathcheck(repo, base, base)['verdict'] == 'fail')
        (repo / 'nix/untracked.nix').unlink()
        three_dot = subprocess.run(['git', '-C', str(repo), 'diff', '--name-only', 'HEAD...HEAD'], capture_output=True, text=True).stdout
        check('pathcheck: the replaced three-dot form prints nothing at one commit', three_dot == '')
        bad_rows = rows[:-1] + [(stores[-1], '0' * 64)]
        bad_manifest = '(:inputs (\n' + '\n'.join(f'("{n}" "{d}")' for n, d in bad_rows) + '))\n'
        (repo / 'tests/fixtures/serve/telnet.lisp').write_text(bad_manifest)
        (repo / 'tests/fixtures/serve/supdup.lisp').write_text(bad_manifest)
        g('add', '-A')
        g('commit', '-qm', 'bad store row')
        bad_base = g('rev-parse', 'HEAD^{tree}')
        check('pathcheck: an altered store digest fails naming that file',
              any(stores[-1] in f for f in D.pathcheck(repo, bad_base, bad_base)['failures']))
        for label, row in (('missing store file', ('/nix/store/' + 'a' * 32 + '-gone/bin/x', '0' * 64)),
                           ('absolute outside the store', ('/etc/passwd', '0' * 64)),
                           ('dot-dot name', ('a/../b', '0' * 64))):
            m = '(:inputs (\n' + '\n'.join(f'("{n}" "{d}")' for n, d in rows[:-1] + [row]) + '))\n'
            (repo / 'tests/fixtures/serve/telnet.lisp').write_text(m)
            (repo / 'tests/fixtures/serve/supdup.lisp').write_text(m)
            g('add', '-A')
            g('commit', '-qm', label)
            tree = g('rev-parse', 'HEAD^{tree}')
            try:
                verdict = D.pathcheck(repo, tree, tree)['verdict']
            except ValueError:
                verdict = 'fail'
            check(f'pathcheck: {label} fails', verdict == 'fail')
        (repo / 'tests/fixtures/serve/supdup.lisp').write_text(manifest)
        g('add', '-A')
        g('commit', '-qm', 'disagree')
        tree = g('rev-parse', 'HEAD^{tree}')
        try:
            D.pathcheck(repo, tree, tree)
            check('pathcheck: the two manifests disagreeing fails', False)
        except ValueError:
            check('pathcheck: the two manifests disagreeing fails', True)

sbcl = shutil.which('sbcl')
if sbcl and os.environ.get('SERVE_PILOT_SKIP_LISP') != '1':
    out = fresh('lisp-guard')
    process = subprocess.Popen([sbcl, '--script', str(L.SERVER), 'telnet', str(out), PY, str(L.DISPATCH)],
                               stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True,
                               env={k: v for k, v in os.environ.items() if k != 'NAMESPACE'})
    first = process.stdout.readline()
    process.stdin.write('listen\n')
    process.stdin.flush()
    second = process.stdout.readline()
    process.stdin.write('quit\n')
    process.stdin.flush()
    status = process.wait(120)
    check('lisp serve side: loads and reports', json.loads(first or '{}').get('event') == 'loaded')
    check('lisp serve side: outside the lease the guard refuses before binding',
          json.loads(second or '{}').get('class') == 'not-in-lease-netns' and status == 3)
    check('lisp serve side: nothing written', list(out.iterdir()) == [])

shutil.rmtree(WORK)
print(f'serve-pilot.py: {CHECKS[0]} checks, {len(FAILURES)} failures')
sys.exit(1 if FAILURES else 0)
