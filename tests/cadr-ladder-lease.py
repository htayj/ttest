import json
import os
from pathlib import Path
import pwd
import runpy
import select
import shutil
import socket
import subprocess
import sys
import threading
from concurrent.futures import ThreadPoolExecutor

HERE = Path(sys.argv[0]).resolve()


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

        if dest == wire['BRIDGE']:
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
    for protocol in ['supdup', 'telnet', 'dead', 'expired']:
        stop, evidence = threading.Event(), set()
        with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as bridge, ThreadPoolExecutor(max_workers=1) as pool:
            bridge.bind(helpers['BRIDGE'])
            worker = pool.submit(bridge_loop, bridge, stop, protocol.upper().encode(), helpers, wire, evidence)
            try:
                name = helpers['generation'](protocol)
                helpers['arm'](gate.private, name, gate.booking_sha)
                lease = helpers['Lease'](name, None)
                try:
                    assert lease.read_line(45) == 'passed\n', 'surrogate did not complete'
                finally:
                    code = lease.close()
                assert code == 0
                helpers['consumed'](gate.private, name)
            finally:
                stop.set()
                worker.result(timeout=2)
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
    for path in [HERE, HERE.with_name('cadr-ladder-client.lisp'), root / 'scripts/cadr-chaos-gate.py', root / 'scripts/cadr-ladder.lisp']:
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
