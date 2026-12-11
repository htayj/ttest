from concurrent.futures import ThreadPoolExecutor
import contextlib
import hashlib
import os
from pathlib import Path
import pty
import runpy
import socket
import subprocess
import sys
import tempfile
import threading
import time


HERE = Path(__file__).resolve()
SCRIPTS = HERE.parents[1] / 'scripts'
mg = runpy.run_path(str(SCRIPTS / 'e2e-genera-gateway.py'))
dial = runpy.run_path(str(SCRIPTS / 'e2e-genera-dial.py'))
reader = mg['reader']
Guest = runpy.run_path(str(HERE.with_name('genera-tap-tcp.py')))['Guest']
launch = runpy.run_path(str(SCRIPTS / 'e2e-genera-launch.py'))
CLIENTS = {
    'plink': ('/nix/store/cxvgsr4q2pyj8jvnn13rqbk56qqc2rnp-putty-0.85/bin/plink',
              'ab7563791db09ade8da6c7d02eea26b91950a21d6c41d1370ac974c196ddb006'),
    'inetutils': ('/nix/store/5jayl13zm9pwq11vg1qhp141yipwa0sx-inetutils-2.7/bin/telnet',
                 'd419baabf75a0143697f0adc8fb09ffd93580ffdbfe0831e409036999702dbc3')}


@contextlib.contextmanager
def case(name):
    folder = Path.cwd() / name
    folder.mkdir()
    with contextlib.chdir(folder):
        yield


def allowed(protocol):
    return {'COMPLETE', 'PARAMETERS'} if protocol == 'supdup' else {'COMPLETE', 'TERMINAL-TYPE'}


def tcp_test(protocol):
    port = mg['PORTS'][protocol]
    with ThreadPoolExecutor(1) as pool:
        with case('refuse'):
            ready = threading.Event()
            future = pool.submit(mg['gateway'], protocol, ready.set)
            assert ready.wait(10)
            with socket.create_connection((mg['HOST'], port), timeout=5) as local:
                assert local.recv(1) == b''
            assert future.result() is False and not Path('accepted').exists()
        with case('accept'), Guest(41234, port) as guest:
            ready = threading.Event()
            future = pool.submit(mg['gateway'], protocol, ready.set)
            assert ready.wait(10)
            guest.connect()
            if protocol == 'telnet':
                assert guest.take(3) == DO_TERMINAL_TYPE
                guest.send(24, WILL_TERMINAL_TYPE)
                assert guest.take(6) == SEND_TERMINAL_TYPE
                guest.send(24, X364_TERMINAL_TYPE)
            else:
                words = ((2**18-5)<<18, 7, 0o40, 24, 79, 0)
                guest.send(24, bytes(word >> i & 63 for word in words for i in range(30, -1, -6)))
                assert guest.take(1) == bytes([0o210])
            guest.close_peer()
            assert future.result() and Path('accepted').read_text() == protocol+'\n'
            assert set(Path('negotiated').read_text().splitlines()) == allowed(protocol)
            end = b'\r\n' if protocol == 'telnet' else bytes([0o207])
            assert guest.buf == b''.join(row.encode()+end for row in Path('frames').read_text().splitlines())


def forward_outcomes():
    for name, answer, complete in [('wont', bytes.fromhex('ff fc 18'), True),
                                   ('partial', bytes.fromhex('ff fb 18 ff f0'), False)]:
        peer, guest = socket.socketpair()
        with case(name), peer, guest, ThreadPoolExecutor(1) as pool:
            guest.settimeout(5)
            rows = b'#\n' * 6
            Path('frames').write_bytes(rows)
            future = pool.submit(mg['run_peer'], peer, 'telnet', Path.cwd())
            assert guest.recv(3, socket.MSG_WAITALL) == DO_TERMINAL_TYPE
            guest.sendall(answer)
            guest.shutdown(socket.SHUT_WR)
            wire = rows.replace(b'\n', b'\r\n') if complete else SEND_TERMINAL_TYPE
            with guest.makefile('rb') as received:
                assert received.read(len(wire)) == wire
            assert (future.result().returncode == 0) == complete
            assert Path('negotiated').read_text().splitlines() == ['TERMINAL-TYPE', 'COMPLETE' if complete else 'INCOMPLETE']


def client_test(name, protocol):
    with case(name), socket.socket() as server:
        binary, digest = CLIENTS[name]
        with open(binary, 'rb') as stream:
            assert hashlib.file_digest(stream, 'sha256').hexdigest() == digest
        server.bind(('127.0.0.1', 0))
        server.listen(1)
        server.settimeout(5)
        port = str(server.getsockname()[1])
        args = ['-batch', '-'+protocol, '-P', port, '127.0.0.1'] if name == 'plink' else ['127.0.0.1', port]
        master, slave = pty.openpty()
        try:
            with subprocess.Popen([binary, *args], stdin=slave, stdout=slave, stderr=subprocess.PIPE,
                                  env=dict(os.environ, TERM='dumb', LC_ALL='C')) as client:
                try:
                    try:
                        conn, _ = server.accept()
                    except TimeoutError:
                        if (protocol == 'supdup' and client.poll() not in (None, 0) and
                                b"Plink doesn't support SUPDUP" in client.stderr.read(512)):
                            return False
                        raise
                    with conn:
                        mg['serve_peer'](conn, protocol)
                    assert allowed(protocol) <= set(Path('negotiated').read_text().splitlines())
                    return True
                finally:
                    client.terminate()
                    client.wait(timeout=5)
        finally:
            os.close(master)
            os.close(slave)


DO_TERMINAL_TYPE = bytes.fromhex('ff fd 18')
WILL_TERMINAL_TYPE = bytes.fromhex('ff fb 18')
SEND_TERMINAL_TYPE = bytes.fromhex('ff fa 18 01 ff f0')
X364_TERMINAL_TYPE = bytes.fromhex('ff fa 18 00 58 33 2e 36 34 ff f0')
ECHO_PAYLOAD = b'MG-ECHO-37'


class WrongTerminalTypeReply(ValueError):
    pass


def server_transcript(guest, mode):
    guest.send(24, DO_TERMINAL_TYPE)
    if guest.take(3) != WILL_TERMINAL_TYPE:
        raise WrongTerminalTypeReply
    guest.send(24, bytes.fromhex('ff fb 03 ff fd c8 ff fb c9 ff fc 01'))
    assert guest.take(9) == bytes.fromhex('ff fd 03 ff fc c8 ff fe c9')
    if mode == 'incomplete':
        guest.send(24, bytes.fromhex('ff f0'))
        return
    guest.send(24, SEND_TERMINAL_TYPE)
    assert guest.take(len(X364_TERMINAL_TYPE)) == X364_TERMINAL_TYPE
    guest.send(24, b'ECHO>  ' if mode == 'echo' else b'Login: ')
    if mode == 'echo':
        assert guest.take(len(ECHO_PAYLOAD)) == ECHO_PAYLOAD
        guest.send(24, ECHO_PAYLOAD)


def dial_case(client, mode):
    with Guest(23, None) as guest, ThreadPoolExecutor(1) as pool:
        future = pool.submit(client)
        guest.accept()
        try:
            server_transcript(guest, mode)
        except WrongTerminalTypeReply:
            guest.close_peer()
            future.result()
            raise
        guest.close_peer()
        complete = mode != 'incomplete'
        assert not guest.buf and future.result() == dict(connected=True, options=['TERMINAL-TYPE', 'SGA', 'OTHER', 'ECHO'],
                                                         terminal_type=complete, complete=complete, echo=mode=='echo')


def dial_test():
    for mode in ('echo', 'login', 'incomplete'):
        dial_case(dial['dial'], mode)

    def refuses_type():
        with socket.create_connection((mg['GUEST'], 23), source_address=(mg['HOST'], 0)) as conn:
            assert conn.recv(3, socket.MSG_WAITALL) == DO_TERMINAL_TYPE
            conn.sendall(bytes.fromhex('ff fc 18'))
    try:
        dial_case(refuses_type, 'echo')
    except WrongTerminalTypeReply:
        return
    raise AssertionError('terminal-type refusal passed MG3')


def key_test(protocol):
    keys = runpy.run_path(str(SCRIPTS / 'e2e-genera-typing.py'))
    receiver = """import os,tty
tty.setraw(0)
with open('received', 'ab', buffering=0) as log:
    open('input-ready', 'x').close()
    while True:
        log.write(os.read(0, 1))
        os.write(1, b'#')
"""
    xterm_bytes = {'F1': b'\x1bOP', 'Return': b'\r', 'KP_Subtract': b'-', 'l': b'l', 't': b't'}

    def refused(wid, pid):
        try:
            keys['deliver'](wid, pid, protocol, 'second')
        except ValueError as error:
            return str(error)
        return None

    with subprocess.Popen(['/nix/store/rcy63xy511sbymajzxkgsp0xdriq10nf-xterm-412/bin/xterm', '-fa', 'DejaVu Sans Mono', '-e',
                           sys.executable, '-IB', '-c', receiver]) as term:
        try:
            until = time.monotonic()+6
            while not Path('input-ready').exists():
                assert term.poll() is None and time.monotonic() < until
                time.sleep(.03)
            wid, = subprocess.check_output([reader['XDO'], 'search', '--onlyvisible', '--pid', str(term.pid)]).split()
            assert refused(int(wid), term.pid) == 'wrong modifier map'
            subprocess.run([keys['XMODMAP'], '-e', 'clear mod2', '-e', 'add mod2 = Left'], check=True)
            assert refused(int(wid), os.getpid()) == 'wrong input window'
            assert Path('received').read_bytes() == b''
            for name in keys['PROGRAMS']:
                steps = keys['program'](name, protocol)
                start = Path('received').stat().st_size
                assert all(keys['deliver'](int(wid), term.pid, protocol, name)), name
                wanted = b''.join(xterm_bytes[args[1]] if args[0] == 'key' else args[-1].encode() for args in steps)
                until = time.monotonic()+3
                while Path('received').stat().st_size < start+len(wanted) and time.monotonic() < until:
                    time.sleep(.05)
                assert Path('received').read_bytes()[start:] == wanted, name
        finally:
            term.terminate()
            term.wait(timeout=4)


def display_test(protocol):
    key_test(protocol)
    geometries = set()
    old = reader['challenge']()
    grid = Path('accept/frames').read_text().splitlines()[2:]
    for size in ('9', '14', '18'):
        with case('font'+size):
            for mode, lines in [('fresh', grid), ('stale', old), ('shifted', [' '+r for r in grid]),
                                ('uniform', ['#'*16]*4), ('registration-only', [])]:
                with case(mode):
                    rows = [reader['REGISTER']]*2 + lines
                    Path('screen').write_bytes(('\r\n'.join(rows)+'\r\n').encode())
                    argv = ['/nix/store/rcy63xy511sbymajzxkgsp0xdriq10nf-xterm-412/bin/xterm', '-geometry', '35x12',
                            '-bg', 'white', '-fg', 'black', '-fa', 'DejaVu Sans Mono', '-fs', size, '-e',
                            sys.executable, '-IB', '-c', 'import os,time;from pathlib import Path;'
                            'os.write(1,Path("screen").read_bytes());Path("drawn").touch();time.sleep(15)']
                    with subprocess.Popen(argv, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL) as term:
                        try:
                            until = time.monotonic()+8
                            while not Path('drawn').exists():
                                assert term.poll() is None and time.monotonic() < until
                                time.sleep(.04)
                            wid, = subprocess.check_output([reader['XDO'], 'search', '--onlyvisible', '--pid', str(term.pid)]).split()
                            pixels = reader['capture'](int(wid), term.pid)
                            geometries.add((len(pixels), len(pixels[0])))
                            assert reader['capture'](int(wid), os.getpid()) is None
                            result = reader['measure'](pixels, grid)
                            assert result == dict(window=True, registered=True, match=mode=='fresh', cells=64), (size, mode, result)
                        finally:
                            term.terminate()
                            term.wait(timeout=4)
    assert len(geometries) == 3


def inside(ladder):
    verify = runpy.run_path(str(SCRIPTS / 'e2e-genera-gate.py'))['verify']
    verify()
    blocked = False
    with tempfile.TemporaryDirectory(dir='/dev/shm') as tmp, contextlib.chdir(tmp):
        os.environ.update(HOME=tmp, TMPDIR=tmp, XDG_CACHE_HOME=tmp)
        if ladder == 'mg3':
            forward_outcomes()
            dial_test()
        else:
            tcp_test(ladder)
            subprocess.run(launch['display_argv'](Path.cwd(), [sys.executable, '-IB', HERE, 'display', ladder]), check=True, timeout=120)
            blocked = not client_test('plink', ladder)
            if ladder == 'telnet':
                assert not blocked and client_test('inetutils', ladder)
        deadline = time.monotonic()+70
        while len(Path('/proc/net/tcp').read_text().splitlines()) > 1:
            assert time.monotonic() < deadline
            time.sleep(.5)
    verify()
    if blocked:
        sys.exit(69)


def candidate(ladder):
    manifest = launch['verified_manifest']()
    helper = launch['pinned'](Path(manifest['helper']), manifest['helper_sha256'])
    subprocess.run([sys.executable, '-IB', SCRIPTS / 'e2e-dispatch.py', '--check'], check=True)
    keeps = [arg for path in [SCRIPTS, HERE.parent, SCRIPTS.parent/'src'] for arg in ['--keep-ro', path]]
    result = subprocess.run([helper, '--net-mode', 'genera-tap', '--tap', 'tun0', *keeps, '--', sys.executable, '-IB', HERE,
                    'inside', ladder], timeout=240)
    if result.returncode == 69 and ladder == 'supdup':
        print('G4 SUPDUP Blocked: route (pinned plink refuses SUPDUP)')
        sys.exit(69)
    result.check_returncode()
    print('G4', ladder, 'passed')


def pure():
    launch['verified_manifest']()
    keys = runpy.run_path(str(SCRIPTS / 'e2e-genera-typing.py'))
    for protocol, service in keys['SERVICE'].items():
        typed = {name: [args[-1] for args in keys['program'](name, protocol) if args[0] == 'type'] for name in keys['PROGRAMS']}
        assert typed['inspect'][0].count('"DIS-EMB-HOST"') == 1 and typed['service'][-1].count('"TTEST-MG"') == 1
        assert typed['create'][0].startswith('Create Namespace Object Host TTEST-MG ') and typed['create'][0].endswith(' :Locally Yes')
        assert typed['service'][0] == f'Add Services to Hosts LOGIN TCP {service} TTEST-MG :Locally Yes'
        assert typed['second'] == [f'TTEST-MG :Login Protocol {service}'] and typed['address'] == [f'10.0.0.1 :Login Protocol {service}']
    grid = ['# ' * 8, ' #' * 8, '####    '*2, '    ####'*2]
    paper = bytes([255])*200
    def draw(rows):
        image = [paper]*3
        for row in rows:
            line = bytes([255])*3 + b''.join((bytes(4) if cell == '#' else bytes([255])*4)+bytes([255])*3 for cell in row)
            image.extend([line.ljust(200, b'\xff')]*6 + [paper]*3)
        return image+[paper]*60
    for which, wanted in [(grid, True), (list(reversed(grid)), False), ([' '+s for s in grid], False),
                          (['#'*16]*4, False), ([], False)]:
        result = reader['measure'](draw([reader['REGISTER']]*2+which), grid)
        assert result['registered'] and result['match'] == wanted
    assert not reader['measure']([paper]*80, grid)['registered'] and not reader['measure'](None, grid)['window']


if __name__ == '__main__':
    if sys.argv[1:] == ['pure']:
        pure()
    elif sys.argv[1:2] == ['display'] and sys.argv[2:] in (['telnet'], ['supdup']):
        mg['lease']()
        display_test(sys.argv[2])
    elif len(sys.argv) == 3 and sys.argv[2] in ('telnet', 'supdup', 'mg3'):
        {'candidate': candidate, 'inside': inside}[sys.argv[1]](sys.argv[2])
    else:
        sys.exit(64)
