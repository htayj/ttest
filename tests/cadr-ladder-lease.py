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
    client = []

    def keys(symbols):
        if not client:
            client.append(subprocess.Popen([peer, '--noinform', '--disable-debugger', '--script',
                                            str(keep / 'cadr-ladder-usim.lisp'), protocol.upper(), str(received)]))
        return True

    def read(rows):
        wanted = [register] * 2 + rows
        deadline = time.monotonic() + 5
        while time.monotonic() < deadline:
            lines = received.read_text().splitlines() if received.exists() else []
            if lines[-6:] == wanted:
                return {'window': True, 'registered': True, 'match': True, 'cells': 64}
            time.sleep(.05)
        return {'window': True, 'registered': False, 'match': False, 'cells': 0}

    ctx = {'work': work, 'chaos': keep / 'chaos.json', 'gate': gate, 'keys': keys, 'read': read, 'alive': lambda: True,
           'allowed': lambda: launcher['allowed_sockets'](launcher['udp_rows']())}
    result = launcher['ladder_protocol'](protocol, plan, ctx, [[['a']], [['b']], [['c']]], time.monotonic() + 45)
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
    result = launcher['acceptance'](plan, Path(tempfile.mkdtemp(dir='/dev/shm')))
    assert codec['inner'](codec['encode'](result)) == result, result
    return result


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
    gate = runpy.run_path(str(keep / 'cadr-chaos-gate.py'))['Gate'](own=0xa629, peer=0xa62a, bridge=0xa620)
    control, owned = socket.socketpair()
    with control, owned:
        ready = threading.Event()
        thread = threading.Thread(target=gate.serve, args=(owned, ready.set), daemon=True)
        thread.start()
        assert ready.wait(3)
        control.sendall(b'R')
        assert control.recv(1) == b'R'
        label = sys.argv[2].split('-')[1]
        if label in ACCEPTANCE:
            result = acceptance(keep, booking)
            control.shutdown(socket.SHUT_WR)
            thread.join(timeout=2)
            print('passed', json.dumps(result, sort_keys=True), flush=True)
            return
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


def leases(scratch, helpers, wire):
    gate = helpers['Gate'](scratch)
    for protocol in ['supdup', 'telnet', 'dead', 'expired', 'runsupdup', 'runtelnet', *ACCEPTANCE]:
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
        if protocol.startswith('run'):
            print(protocol + ': runner and launcher loop reached rung 5 with', line.split(' ', 1)[1].strip(), flush=True)
            continue
        if protocol in ACCEPTANCE:
            assert json.loads(line.split(' ', 1)[1]) == ACCEPTANCE[protocol], line
            assert evidence == {('flow', True, 1, True), b'STATUS', b'TIME', b'UPTIME'}, evidence
            print(protocol + ': acceptance role exported', line.split(' ', 1)[1].strip(),
                  'after RFCs to the bridge only for STATUS, TIME and UPTIME', flush=True)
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


def prepare(scratch, peer, helpers):
    scratch.mkdir(mode=0o700)
    home, keep = scratch / 'home', scratch / 'keep'
    home.mkdir(mode=0o700)
    keep.mkdir(mode=0o700)
    root = HERE.parents[1]
    for path in [HERE, HERE.with_name('cadr-ladder-client.lisp'), HERE.with_name('cadr-ladder-usim.lisp'),
                 *(root / 'scripts' / name for name in ('cadr-chaos-gate.py', 'cadr-ladder.lisp', 'cadr-ladder-main.lisp',
                                                       'e2e-cadr.py', 'cadr-export.py', 'e2e-ladder-reader.py',
                                                       'e2e-dispatch.py'))]:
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
                              str(HERE), 'leases', str(scratch)])


if __name__ == '__main__':
    if sys.argv[1:2] == ['canary']:
        inside()
    else:
        helpers = runpy.run_path(str(HERE.parents[1] / 'scripts/cadr-host-acceptance.py'))
        if len(sys.argv) == 4 and sys.argv[1] == 'prepare':
            prepare(Path(sys.argv[2]).resolve(), sys.argv[3], helpers)
        elif len(sys.argv) == 3 and sys.argv[1] == 'leases':
            leases(Path(sys.argv[2]), helpers, runpy.run_path(str(HERE.with_name('cadr-gate.py'))))
        else:
            sys.exit(64)
