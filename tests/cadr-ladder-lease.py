import hashlib
import json
import os
from pathlib import Path
import pwd
import runpy
import select
import shutil
import socket
import struct
import subprocess
import sys
import tempfile
import threading
import time
from unittest.mock import patch
from concurrent.futures import ThreadPoolExecutor

HERE = Path(sys.argv[0]).resolve()
ACCEPTANCE = {'acceptok': {'status': 'acceptance', 'answers': True, 'name_matched': True, 'skew_ok': True},
              'acceptbad': {'status': 'acceptance', 'answers': True, 'name_matched': False, 'skew_ok': False},
              'acceptsilent': {'status': 'acceptance', 'answers': False, 'name_matched': False, 'skew_ok': False}}


def runner(keep, booking, gate, protocol):
    launcher = runpy.run_path(str(keep / 'e2e-cadr.py'))
    codec = runpy.run_path(str(keep / 'cadr-export.py'))
    register = runpy.run_path(str(keep / 'e2e-ladder-reader.py'))['REGISTER']
    peer = booking['peer']
    plan = {'programs': {'core': [peer, hashlib.sha256(Path(peer).read_bytes()).hexdigest()]}, 'timing': {'form': 4}}
    work = Path(tempfile.mkdtemp(dir='/dev/shm'))
    received = work / 'received'
    client, samples = [], []

    def keys(symbols, check, dispatch):
        if not client:
            client.append(subprocess.Popen([peer, '--noinform', '--disable-debugger', '--script',
                                            str(keep / 'cadr-ladder-usim.lisp'), protocol.upper(), str(received)]))
        dispatch(lambda: None)
        typing = len(samples)
        check()
        assert samples[typing:] == ['typing'], samples
        return True

    def sample(pid):
        assert pid is None or pid > 0
        samples.append('quiescent' if threading.current_thread() is threading.main_thread() else 'typing')

    def read(rows):
        wanted = [register] * 2 + rows
        deadline = time.monotonic() + 5
        while time.monotonic() < deadline:
            lines = received.read_text().splitlines() if received.exists() else []
            if lines[-6:] == wanted:
                return {'window': True, 'registered': True, 'match': True, 'cells': 64}
            time.sleep(.05)
        return {'window': True, 'registered': False, 'match': False, 'cells': 0}

    leaves = []

    def leave(check):
        check()
        leaves.append(len(samples))
        return True
    keyboard = {'confirmed': True, 'returns': 0}
    ctx = {'work': work, 'chaos': keep / 'chaos.json', 'gate': gate, 'keys': keys, 'read': read, 'alive': lambda: True,
           'sample': sample, 'allowed': lambda: launcher['allowed_sockets'](launcher['udp_rows']()), 'keyboard': keyboard,
           'leave': leave}
    unconfirmed = launcher['ladder_protocol'](protocol, plan, dict(ctx, keyboard={'confirmed': False}), [[['a']]],
                                              time.monotonic() + 45)
    assert (unconfirmed['stopped'], unconfirmed['form'], unconfirmed['returned'], client) == ('not witnessed (keyboard)', 0, 0, []), unconfirmed
    result = launcher['ladder_protocol'](protocol, plan, ctx, [[['a']], [['b']], [['c']]], time.monotonic() + 45)
    assert samples.count('typing') == 1 and samples.count('quiescent') >= 2, samples
    assert leaves == [len(samples)] and result['returned'] == 1, (leaves, samples, result)
    assert client and client[0].wait(timeout=10) == 0, ('synthetic usim client failed', result)
    shape = codec['SUPDUP'] if protocol == 'supdup' else codec['TELNET']
    assert codec['ladder'](shape)(result), result
    assert result['stopped'] == 'complete' and result['form'] == 1 and result['steps'] == [True], result
    assert result['accept']['source_matched'] and result['accept']['argument_length'] == 0 and result['accept']['rfcs'] >= 1
    expected = {'variables': 5, 'width': 80, 'height': 24} if protocol == 'supdup' else {'local_echo': True, 'remote_sga': True}
    assert result['negotiated'] == expected, result['negotiated']
    return result


def acceptance(keep, booking):
    launcher = runpy.run_path(str(keep / 'e2e-cadr.py'))
    codec = runpy.run_path(str(keep / 'cadr-export.py'))
    peer = booking['peer']
    plan = {'programs': {'core': [peer, hashlib.sha256(Path(peer).read_bytes()).hexdigest()]}, 'lease': str(keep)}
    if sys.argv[2].split('-')[1] == 'acceptsilent':
        line = launcher['Peer'].line
        held = []

        def first_poll(peer, timeout):
            if timeout != .25:
                return line(peer, timeout)
            assert not held, 'acceptance polled again without rejecting the extra socket'
            assert line(peer, timeout) is None
            held.append(socket.socket(socket.AF_UNIX))
            return None

        try:
            with patch.object(launcher['Peer'], 'line', first_poll):
                launcher['acceptance'](plan, Path(tempfile.mkdtemp(dir='/dev/shm')))
        except launcher['Refusal'] as exc:
            assert held and (exc.reason, exc.predicate) == ('containment', 'unix-owner')
        else:
            raise AssertionError('acceptance admitted an extra socket')
        finally:
            for stream in held:
                stream.close()
    try:
        result = launcher['acceptance'](plan, Path(tempfile.mkdtemp(dir='/dev/shm')))
    except launcher['Refusal'] as exc:
        print('acceptance refused:', exc.reason, exc.predicate, file=sys.stderr, flush=True)
        raise
    assert codec['inner'](codec['encode'](result)) == result, result
    return result


XSERVER = """
import os, socket
os.makedirs('/tmp/.X11-unix', mode=0o700)
listener = socket.socket(socket.AF_UNIX)
listener.bind('/tmp/.X11-unix/X91')
listener.listen(8)
held = []
print('ready', flush=True)
while True:
    held.append(listener.accept()[0])
    print('accepted', flush=True)
"""
GUEST = """
import socket, subprocess, sys
def x():
    stream = socket.socket(socket.AF_UNIX)
    stream.connect('/tmp/.X11-unix/X91')
    return stream
held = {'x': [x()]}
print('ok', flush=True)
for line in sys.stdin:
    word = line.split()
    if word[0] == 'connect':
        held['x'].append(x())
    elif word[0] == 'pair':
        held['pair'] = socket.socketpair()
    elif word[0] == 'unconnected':
        held['unconnected'] = socket.socket(socket.AF_UNIX)
    elif word[0] == 'spawn':
        held['spawn'] = subprocess.Popen([sys.executable, '-I', '-c', 'import time;time.sleep(60)'])
    elif word[0] == 'drop':
        gone = held.pop(word[1])
        if word[1] == 'spawn':
            gone.kill()
            gone.wait()
        else:
            for stream in gone if word[1] == 'pair' else [gone]:
                stream.close()
        del gone
    print('ok', flush=True)
"""


def guest_controls(launcher):
    sample, refusal = launcher['sample_lease'], launcher['Refusal']
    module = sample.__globals__
    with subprocess.Popen([sys.executable, '-I', '-c', XSERVER], stdout=subprocess.PIPE, text=True) as xserver:
        try:
            assert xserver.stdout.readline() == 'ready\n'
            with subprocess.Popen([sys.executable, '-I', '-c', GUEST], stdin=subprocess.PIPE, stdout=subprocess.PIPE,
                                  text=True) as guest:
                try:
                    def tell(word):
                        guest.stdin.write(word + '\n')
                        guest.stdin.flush()
                        assert guest.stdout.readline() == 'ok\n'
                        if word == 'connect':
                            assert xserver.stdout.readline() == 'accepted\n'

                    assert guest.stdout.readline() == 'ok\n' and xserver.stdout.readline() == 'accepted\n'
                    check = lambda: sample(xserver=xserver.pid, subject=guest.pid)
                    check()
                    rows = module['udp_rows']

                    def racing():
                        tell('connect')
                        return rows()
                    with patch.dict(module, udp_rows=racing):
                        check()
                    snapshots = []
                    holdings = module['holdings']

                    def first_only(expected, peer):
                        snapshots.append(holdings(expected, peer))
                        return snapshots[0]
                    with patch.dict(module, udp_rows=racing, holdings=first_only):
                        try:
                            check()
                        except refusal:
                            pass
                        else:
                            raise AssertionError('snapshot plant admitted')
                    check()
                    for plant in ('pair', 'unconnected', 'spawn'):
                        tell(plant)
                        try:
                            check()
                        except refusal:
                            pass
                        else:
                            raise AssertionError(plant + ' admitted')
                        tell('drop ' + plant)
                        check()
                finally:
                    guest.kill()
        finally:
            xserver.kill()
            Path('/tmp/.X11-unix/X91').unlink()
            Path('/tmp/.X11-unix').rmdir()


def teardown_controls(launcher, plan, generation):
    main = launcher['main']
    module = main.__globals__
    kept = []

    def bound():
        planted = socket.socket(socket.AF_UNIX)
        planted.bind(b'\0ttest-planted')
        kept.append(planted.close)

    def file():
        directory = tempfile.mkdtemp(dir='/tmp')
        planted = socket.socket(socket.AF_UNIX)
        planted.bind(str(Path(directory, 'planted')))
        kept.append(lambda: (planted.close(), Path(directory, 'planted').unlink(), Path(directory).rmdir()))

    def child():
        extra = subprocess.Popen([sys.executable, '-I', '-c', 'import time;time.sleep(60)'])
        kept.append(lambda: (extra.kill(), extra.wait()))

    def udp():
        extra = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
        extra.bind(('127.0.0.1', 21106))
        kept.append(extra.close)

    def negative():
        module['errname'] = lambda action: 0

    def sentinel():
        patcher = patch.object(socket, 'getaddrinfo', return_value=[])
        patcher.start()
        kept.append(patcher.stop)

    def outcome(plant):
        def planted_run(role, name, current):
            result = module['probe'](current, wait=0)
            if plant:
                plant()
            return result
        read, write = os.pipe()
        saved = os.dup(1)
        os.dup2(write, 1)
        try:
            with patch.dict(module, booking=lambda *_: plan, run=planted_run):
                code = main(['probe', generation, '/nonexistent', '0' * 64])
        finally:
            os.dup2(saved, 1)
            os.close(saved)
            os.close(write)
            while kept:
                kept.pop()()
        with os.fdopen(read, 'rb') as stream:
            return code, json.loads(stream.read())

    code, record = outcome(None)
    assert code == 0 and record == {'status': 'probe', 'negatives': dict.fromkeys(('route', 'tcp', 'raw', 'ipv6', 'rebind'), True)}
    predicates = {'bound': 'unix-owner', 'file': 'teardown', 'child': 'children', 'udp': 'teardown', 'negative': 'view-negatives',
                  'sentinel': 'teardown'}
    for plant in (bound, file, child, udp, negative, sentinel):
        assert outcome(plant) == (70, {'status': 'failed', 'reason': 'containment', 'predicate': predicates[plant.__name__]}), plant.__name__


def answer(request, payload, bridge):
    source, index = (int.from_bytes(request[i:i + 2], 'big') for i in (12, 14))
    padded = payload + bytes(len(payload) % 2)
    data = bytearray(struct.pack('!BB9H', 1, 1, 0, 5 << 8, len(payload), source, index, bridge, 0, 0, 0))
    data += bytes(padded[i ^ 1] for i in range(len(padded))) + struct.pack('!HH', source, bridge)
    total = sum(w for w, in struct.iter_unpack('!H', data[4:]))
    while total > 65535:
        total = (total & 65535) + (total >> 16)
    return bytes(data + struct.pack('!H', total ^ 65535))


def acceptance_bridge(data, port, protocol, helpers, wire, evidence, send):
    op, dest = data[4], int.from_bytes(data[8:10], 'big')
    evidence.add(('flow', port == helpers['PORTS'][1], op, dest == wire['BRIDGE']))
    if op != 1 or dest != wire['BRIDGE']:
        return
    contact = bytes(data[20 + (i ^ 1)] for i in range(int.from_bytes(data[6:8], 'big') & 0xfff))
    evidence.add(contact)
    good = protocol == b'ACCEPTOK'
    now = int(time.time()) + 2208988800 + (0 if good else 3600)
    payloads = {b'STATUS': (b'EXAMPLE' if good else b'OTHER').ljust(32, b'\0') + bytes(12),
                b'TIME': now.to_bytes(4, 'little'), b'UPTIME': (60 * 4321).to_bytes(4, 'little')}
    if protocol != b'ACCEPTSILENT' and contact in payloads:
        send(answer(data, payloads[contact], wire['BRIDGE']), port)


def inside():
    keep = HERE.parent
    booking = json.loads((keep / 'booking').read_text())
    subprocess.run([sys.executable, '-I', booking['dispatch'], '--check-netns'], check=True)
    if sys.argv[2].split('-')[1] == 'probe':
        launcher = runpy.run_path(str(keep / 'e2e-cadr.py'))
        launcher['preflight'](keep)
        plan = {'files': {'scripts/e2e-device-view.py': '', 'scripts/cadr-acceptance-launcher.py': ''},
                'keeps': [str(keep)], 'generations': {sys.argv[2]: {'deadline': 60}}}
        launcher['view'](plan)
        result = launcher['run']('probe', sys.argv[2], plan)
        for index, negative in enumerate(result['negatives']):
            actual = launcher['errname']
            calls = iter(range(5))
            def plant(action):
                code = actual(action)
                return 0 if next(calls) == index else code
            probe = launcher['probe']
            with patch.dict(probe.__globals__, errname=plant):
                assert probe({}, wait=0)['negatives'] == dict(result['negatives'], **{negative: False})
        def rejected(check, exc):
            try:
                check()
            except exc:
                return
            raise AssertionError('plant admitted')

        config = {'keeps': [str(keep)], 'sentinel': 'ttest-cadr-unlisted.invalid',
                  'private': Path(pwd.getpwuid(os.getuid()).pw_dir) / '.local/state/ttest-mc'}
        shared = runpy.run_path(str(keep / 'cadr-acceptance-launcher.py'))['shared_view']
        rejected(lambda: shared(dict(config, keeps=['/dev/shm'])), ValueError)
        with patch.object(socket, 'getaddrinfo', return_value=[]):
            rejected(lambda: shared(config), ValueError)
        with tempfile.TemporaryDirectory(dir='/tmp') as tmp, socket.socket(socket.AF_UNIX) as planted:
            planted.bind(str(Path(tmp, 'unexpected')))
            rejected(lambda: shared(config), ValueError)
        with socket.socket(socket.AF_UNIX) as planted:
            rejected(launcher['sample_lease'], launcher['Refusal'])
        with subprocess.Popen([sys.executable, '-I', '-c', 'import time;time.sleep(30)']) as extra:
            try:
                rejected(launcher['sample_lease'], launcher['Refusal'])
            finally:
                extra.kill()
        for index in range(5):
            calls = iter(range(5))
            actual = launcher['errname']
            def plant(action):
                code = actual(action)
                return 0 if next(calls) == index else code
            with patch.dict(launcher['view'].__globals__, errname=plant):
                rejected(lambda: launcher['view'](plan), launcher['Refusal'])
        guest_controls(launcher)
        teardown_controls(launcher, plan, sys.argv[2])
        launcher['preflight'](keep)
        launcher['view'](plan)
        print('passed', json.dumps(result), flush=True)
        return
    label = sys.argv[2].split('-')[1]
    if label in ACCEPTANCE:
        result = acceptance(keep, booking)
        print('passed', json.dumps(result, sort_keys=True), flush=True)
        return
    gate = runpy.run_path(str(keep / 'cadr-chaos-gate.py'))['Gate'](own=0xa629, peer=0xa62a, bridge=0xa620)
    control, owned = socket.socketpair()
    with control, owned:
        ready = threading.Event()
        thread = threading.Thread(target=gate.serve, args=(owned, ready.set), daemon=True)
        thread.start()
        assert ready.wait(3)
        control.sendall(b'R')
        assert control.recv(1) == b'R'
        if label.startswith('run'):
            result = runner(keep, booking, gate, label[3:])
            control.shutdown(socket.SHUT_WR)
            thread.join(timeout=2)
            print('passed', json.dumps(result['negotiated']), flush=True)
            return
        args = [booking['peer'], '--noinform', '--disable-debugger', '--script', str(keep / 'cadr-ladder-client.lisp'),
                str(keep / 'chaos.json'), sys.argv[2].split('-')[1].upper(), sys.executable, booking['dispatch']]
        with subprocess.Popen(args, stdin=subprocess.PIPE, stdout=subprocess.PIPE, text=True) as peer:
            for line in peer.stdout:
                if line.strip() == 'sample':
                    peer.stdin.write(str(gate.counts['out-rfc-ttest'] if gate.previous is not None else -1) + '\n')
                    peer.stdin.flush()
                else:
                    raise ValueError('unexpected synthetic peer output')
            assert peer.wait(timeout=2) == 0
        control.shutdown(socket.SHUT_WR)
        thread.join(timeout=2)
        assert not thread.is_alive()
        if sys.argv[2].split('-')[1] in ('supdup', 'telnet'):
            assert gate.counts['out-rfc-ttest'] >= 2
    print('passed', flush=True)


def bridge_loop(sock, stop, protocol, helpers, wire, evidence):
    own, peer, third = (wire[k] for k in ('OWN', 'PEER', 'THIRD'))
    ports, local = helpers['PORTS'], helpers['LOCAL']
    first = True
    index = None
    held = None
    while not stop.is_set():
        if not select.select([sock], [], [], .05)[0]:
            continue
        data, (ip, port) = sock.recvfrom(65535)
        assert ip == local and port in ports
        assert protocol != b'PROBE', 'probe transmitted a datagram'
        op = data[4]
        dest, di, src, si = [int.from_bytes(data[i:i+2], 'big') for i in (8, 10, 12, 14)]
        dest_port = ports[1] if port == ports[0] else ports[0]

        def send(packet, to=dest_port):
            sock.sendto(packet, (local, to))

        if protocol.startswith(b'ACCEPT'):
            acceptance_bridge(data, port, protocol, helpers, wire, evidence, send)
            continue
        if dest == wire['BRIDGE']:
            continue
        if protocol.startswith(b'RUN'):
            send(data)
            continue
        if protocol in (b'DEAD', b'EXPIRED'):
            if op == 1 and dest == peer:
                index = si
            if port == ports[1] and op in (2, 128):
                assert protocol == b'DEAD' and op == 2 and dest == own and di == index
                evidence.add('opened')
            send(data)
            continue
        if port == ports[0] and op == 1 and dest == peer and index is None:
            if first:
                first = False
                evidence.add('lost-rfc')
                continue
            index = si
            for address, mask, text in [(third, 1, protocol), (own, 2, b'UNLISTED'), (own, 3, protocol + b' BAD')]:
                send(wire['packet'](address, peer, 1, text, si ^ mask))
            corrupt = bytearray(wire['packet'](own, peer, 1, protocol, si ^ 6))
            corrupt[-1] ^= 1
            send(corrupt)
            send(data)
            send(data)
            send(wire['packet'](own, peer, 1, protocol, si ^ 4))
            continue
        if port == ports[1] and op in (2, 128):
            assert dest == own and di == index, 'OPN or data to a non-admitted request'
            if op == 2 and 'opened' not in evidence:
                evidence.add('opened')
                send(wire['packet'](own, peer, 1, protocol, index ^ 5), ports[1])
        if port == ports[1] and op == 3 and index is not None:
            evidence.add(('closed', dest, di ^ index))
        if port == ports[0] and op == 128 and protocol == b'SUPDUP' and 'reordered' not in evidence:
            if held is None:
                held = data
                continue
            send(data)
            send(held)
            evidence.add('reordered')
            continue
        send(data)


def leases(scratch, helpers, wire, series):
    gate = helpers['Gate'](scratch)
    protocols = ['probe', 'supdup', 'telnet', 'dead', 'expired', 'runsupdup', 'runtelnet', *ACCEPTANCE]
    for protocol in (['acceptok'] * 20 if series else protocols):
        stop, evidence = threading.Event(), set()
        with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as bridge, ThreadPoolExecutor(max_workers=1) as pool:
            bridge.bind(helpers['BRIDGE'])
            worker = pool.submit(bridge_loop, bridge, stop, protocol.upper().encode(), helpers, wire, evidence)
            try:
                name = helpers['generation'](protocol)
                helpers['arm'](gate.private, name, gate.booking_sha)
                lease = helpers['Lease'](name, None)
                try:
                    line = lease.read_line(60) or ''
                    assert line.split(' ', 1)[0].strip() == 'passed', 'surrogate did not complete'
                finally:
                    code = lease.close()
                assert code == 0
                helpers['consumed'](gate.private, name)
            finally:
                stop.set()
                worker.result(timeout=2)
        if protocol == 'probe':
            assert json.loads(line.split(' ', 1)[1]) == {'status': 'probe', 'negatives': dict.fromkeys(
                ('route', 'tcp', 'raw', 'ipv6', 'rebind'), True)}
            parse = runpy.run_path(str(HERE.parents[1] / 'scripts/e2e-cadr-driver.py'))['parse_status']
            ready, counts, down = parse(lease.records)
            assert ready and not down and counts == {flow: dict(forwarded=0, drained=0, empty=0, error=0)
                                                      for flow in helpers['FLOWS']}
            print('probe: five production negatives, each also refused by view; all relay counters zero', flush=True)
            print('probe: X stream admitted, socket created between snapshots admitted, single-snapshot plant refused, '
                  'connected non-X guest stream, unconnected stream and guest child refused', flush=True)
            print('probe: teardown-only plants refused by the production main (bound Unix socket, extra child, extra UDP '
                  'socket, failing connect negative, resolving sentinel); unplanted main exported the probe record', flush=True)
            continue
        if protocol.startswith('run'):
            print(protocol + ': runner and launcher loop reached rung 5 with', line.split(' ', 1)[1].strip(), flush=True)
            continue
        if protocol in ACCEPTANCE:
            assert json.loads(line.split(' ', 1)[1]) == ACCEPTANCE[protocol], line
            assert evidence == {('flow', True, 1, True), b'STATUS', b'TIME', b'UPTIME'}, evidence
            print(protocol + ': acceptance role exported', line.split(' ', 1)[1].strip(),
                  'predicate none; after RFCs to the bridge only for STATUS, TIME and UPTIME', flush=True)
            continue
        if protocol in ('dead', 'expired'):
            assert evidence == ({'opened'} if protocol == 'dead' else set())
            print(protocol + ': deadline held', flush=True)
            continue
        expected = {'opened', 'lost-rfc', ('closed', wire['THIRD'], 1)} | {('closed', wire['OWN'], k) for k in [2, 3, 4, 5]}
        if protocol == 'supdup':
            expected.add('reordered')
        assert evidence == expected, evidence.symmetric_difference(expected)
        print(protocol + ': accepted, frames delivered, wrong requests refused, bridge log checked', flush=True)


def prepare(scratch, peer, helpers, series):
    scratch.mkdir(mode=0o700)
    home, keep = scratch / 'home', scratch / 'keep'
    home.mkdir(mode=0o700)
    keep.mkdir(mode=0o700)
    root = HERE.parents[1]
    for path in [HERE, HERE.with_name('cadr-ladder-client.lisp'), HERE.with_name('cadr-ladder-usim.lisp'),
                 *(root / 'scripts' / name for name in ('cadr-chaos-gate.py', 'cadr-ladder.lisp', 'cadr-ladder-main.lisp',
                                                       'e2e-cadr.py', 'cadr-export.py', 'e2e-ladder-reader.py',
                                                       'e2e-dispatch.py', 'e2e-device-view.py', 'cadr-acceptance-launcher.py'))]:
        shutil.copyfile(path, keep / ('launcher.py' if path == HERE else path.name))
    dispatch = helpers['embedded_dispatcher'](shutil.which(helpers['HELPER']))
    assert Path(peer).resolve().is_relative_to('/nix/store') and os.access(peer, os.X_OK)
    (keep / 'booking').write_text(json.dumps({'peer': peer, 'dispatch': dispatch}))
    (keep / 'chaos.json').write_text(json.dumps({'subnet': oct(0xa6), 'bridge_address': oct(0xa620), 'usim_address': oct(0xa629),
                                                'ttest_address': oct(0xa62a), 'names': ['EXAMPLE'], 'reserved_addresses': []}))
    entry = pwd.getpwuid(os.getuid())
    (scratch / 'passwd').write_text(f'{entry.pw_name}:x:{entry.pw_uid}:{entry.pw_gid}::{home}:{entry.pw_shell}\n')
    helpers['enter_wrapper'](scratch)
    os.execv(sys.executable, [sys.executable, '-I', str(helpers['DISPATCH']), '--runners', '1', '--', sys.executable, '-IB',
                              str(HERE), 'series' if series else 'leases', str(scratch)])


if __name__ == '__main__':
    if sys.argv[1:2] == ['canary']:
        inside()
    else:
        helpers = runpy.run_path(str(HERE.parents[1] / 'scripts/cadr-host-acceptance.py'))
        if len(sys.argv) == 4 and sys.argv[1] in ('prepare', 'acceptance'):
            prepare(Path(sys.argv[2]).resolve(), sys.argv[3], helpers, sys.argv[1] == 'acceptance')
        elif len(sys.argv) == 3 and sys.argv[1] in ('leases', 'series'):
            leases(Path(sys.argv[2]), helpers, runpy.run_path(str(HERE.with_name('cadr-gate.py'))), sys.argv[1] == 'series')
        else:
            sys.exit(64)
