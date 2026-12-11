import errno
import os
import sys
import stat

if __name__ == '__main__' and sys.argv[1:2] == ['inside']:
    held = {}
    for name in os.listdir('/proc/self/fd'):
        try:
            held[int(name)] = os.fstat(int(name)).st_mode
        except OSError as error:
            if error.errno != errno.EBADF:
                raise
    assert set(held) == {0, 1, 2} and not any(stat.S_ISSOCK(mode) for mode in held.values())

import ctypes
import fcntl
import json
from pathlib import Path
import runpy
import select
import socket
import struct
import subprocess
import tempfile
import time


HERE = Path(__file__).resolve()
SCRIPTS = HERE.parents[1] / 'scripts'
SHIM = 'e2e-arp-verify.so'
HOST_MAC = bytes.fromhex('020000000025')
GUEST_MAC = bytes.fromhex('400000000000')
GUEST = '10.0.0.2'
HOST = '10.0.0.1'
BCAST = '255.255.255.255'


def capabilities_test():
    from unittest.mock import patch
    verify = runpy.run_path(str(SCRIPTS / 'e2e-genera-gate.py'))['verify']
    zero = dict.fromkeys(('CapInh', 'CapPrm', 'CapEff', 'CapBnd', 'CapAmb'), 0) | {'NoNewPrivs': 1}
    with tempfile.TemporaryDirectory() as tmp:
        status = Path(tmp) / 'status'
        def read(path):
            if path.parent == Path('/proc/net'):
                return 'header\n'
            assert path == Path('/proc/self/status')
            return status.read_bytes().decode()
        with (patch.object(Path, 'read_text', read), patch.dict(os.environ, LD_PRELOAD='fixture'),
              patch.dict(verify.__globals__['acceptance'], process_name=lambda _: 'ttest-e2e-netns',
                         under=lambda _: {os.getpid()})):
            for clause in (None, *zero):
                fields = zero.copy()
                if clause:
                    fields[clause] ^= 1
                status.write_text(''.join(f'{key}:\t{value}\n' for key, value in fields.items()))
                try:
                    verify()
                except ValueError as error:
                    assert str(error) == (clause or 'ambient preload'), 'capability verifier did not refuse the planted clause'
                else:
                    raise AssertionError('unexpected gate acceptance')


def driver_pin_test():
    import shutil
    private = SCRIPTS / 'e2e-genera-private.py'
    with tempfile.TemporaryDirectory() as tmp:
        root = Path(tmp)
        scripts = root / 'scripts'
        scripts.mkdir()
        manifest = SCRIPTS / 'e2e-genera-launch.json'
        for name in (*json.loads(manifest.read_text())['sources'], manifest.name):
            shutil.copyfile(SCRIPTS / name, scripts / name)
        (root / 'tests').mkdir()
        driver = root / 'tests' / HERE.name
        shutil.copyfile(HERE, driver)
        command = runpy.run_path(str(scripts / private.name))['tap_command']
        assert driver in command('fixture')
        with driver.open('ab') as stream:
            stream.write(b'\n')
        try:
            command('fixture')
        except ValueError as error:
            assert str(error) == 'MG launch pin mismatch'
        else:
            raise AssertionError('modified synthetic driver accepted')


def pure():
    capabilities_test()
    driver_pin_test()
    stamp = runpy.run_path(str(SCRIPTS / 'e2e-rfc868.py'))['timestamp']
    assert stamp(0) == bytes.fromhex('83aa7e80') and stamp(2085978495) == bytes.fromhex('ffffffff')
    assert stamp(2085978496) == bytes(4)
    module = runpy.run_path(str(SCRIPTS / 'e2e-genera-export.py'))
    with (tempfile.TemporaryDirectory() as tmp, tempfile.TemporaryFile() as stderr,
          tempfile.TemporaryFile() as arp, tempfile.TemporaryFile() as clock):
        folder = Path(tmp)
        def report():
            return module['decode'](module['collect'](folder, stderr, arp, clock))
        assert report() == {'shapes': [], 'time': [], 'permission_denials': [0] * 4}
        def rejected():
            try:
                report()
            except ValueError:
                return
            raise AssertionError('invalid export released')
        marker = os.urandom(32)
        for stream, data in [(stderr, marker), (arp, marker), (arp, bytes(13)+bytes([1, 0, 0])),
                             (arp, bytes(10)+bytes([1])+bytes(5)),
                             (clock, module['TIME'].pack(1, 0, 37, 65535, 0, 0))]:
            stream.write(data)
            stream.flush()
            rejected()
            stream.seek(0)
            stream.truncate()
        for name, data in [('sibling', marker), ('arp.records', bytes([1])+bytes(15)),
                           ('time.records', module['TIME'].pack(1, 0, 37, 0, 1, 0))]:
            path = folder / name
            path.write_bytes(data)
            rejected()
            path.unlink()
    print('T11 fixed clocks and T13 export controls passed')


def clean():
    assert SHIM not in Path('/proc/self/maps').read_text() and not os.environ.get('LD_PRELOAD')


def surrogate(closed):
    assert SHIM in Path('/proc/self/maps').read_text() and not os.environ.get('LD_PRELOAD')
    if not closed:
        assert os.environ['DISPLAY'].startswith(':')
        info = subprocess.check_output(['/nix/store/bdybhrvih3v9lr1plkqlf3lgnqz8w603-xdpyinfo-1.4.0/bin/xdpyinfo'])
        assert b'MIT-SHM' not in info and b'1440x1100 pixels' in info
        assert all(len(Path('/proc/net', table).read_text().splitlines()) == 1 for table in ('tcp', 'tcp6'))
    lib = ctypes.CDLL(None, use_errno=True)
    with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as sock:
        def check(ip=GUEST, mac=GUEST_MAC, flags=6, device=b'tun0', family=1, allow=False):
            request = struct.pack('=H2x4s8xH6s8xi16x16s', socket.AF_INET, socket.inet_aton(ip), family, mac, flags, device)
            rc = lib.ioctl(sock.fileno(), 0x8955, ctypes.create_string_buffer(request))
            assert rc == (0 if allow else -1) and (allow or ctypes.get_errno() == errno.EPERM)
        check(allow=not closed)
        if not closed:
            check(device=b'', allow=True)
            check(mac=HOST_MAC)
            check(family=772)
            check(flags=14)
            check(flags=38)
            check(ip='10.0.0.3')
            check(device=b'lo')
        assert lib.ioctl(sock.fileno(), 0x8953, ctypes.create_string_buffer(68)) == -1 and ctypes.get_errno() == errno.EPERM
        read, write = os.pipe()
        try:
            os.write(write, b'xx')
            count = ctypes.c_int()
            assert lib.ioctl(read, 0x541b, ctypes.byref(count)) == 0 and count.value == 2
        finally:
            os.close(read)
            os.close(write)


def checksum(data):
    total = sum(struct.unpack('!10H', data))
    while total >> 16:
        total = (total & 65535) + (total >> 16)
    return total ^ 65535


def request(src, port):
    payload = b'synthetic-clock-request'
    udp = struct.pack('!4H', 12345, port, 8 + len(payload), 0) + payload
    hdr = struct.pack('!BBHHHBBH4s4s', 0x45, 0, 20 + len(udp), 1, 0, 64, 17, 0, socket.inet_aton(src), socket.inet_aton(BCAST))
    return bytes([255]) * 6 + GUEST_MAC + b'\x08\x00' + hdr[:10] + struct.pack('!H', checksum(hdr)) + hdr[12:] + udp


def frames(queue, src=GUEST, port=37, expect=False):
    if src is not None:
        os.write(queue, request(src, port))
    if not expect:
        assert not select.select([queue], [], [], .20)[0], 'unexpected Ethernet frame'
        return
    assert select.select([queue], [], [], 2)[0], 'missing time reply'
    frame = os.read(queue, 65536)
    assert frame[:14] == GUEST_MAC + HOST_MAC + b'\x08\x00' and frame[14] == 0x45 and frame[23] == 17
    assert frame[26:34] == socket.inet_aton(HOST) + socket.inet_aton(GUEST) and checksum(frame[14:34]) == 0
    assert struct.unpack_from('!H', frame, 16)[0] == 32 and struct.unpack_from('!4H', frame, 34) == (37, 12345, 12, 0)
    assert abs(struct.unpack_from('!I', frame, 42)[0] - (int(time.time()) + 2208988800) % (1 << 32)) <= 2


def ingress_test():
    import io
    from unittest.mock import Mock, patch
    handle = runpy.run_path(str(SCRIPTS / 'e2e-rfc868.py'))['datagram']
    with (socket.socket(type=socket.SOCK_DGRAM) as server, socket.socket(type=socket.SOCK_DGRAM) as guest,
          patch.dict(handle.__globals__, HOST='127.0.0.1', GUEST='127.0.0.2',
                     DESTINATIONS=(BCAST, '127.0.0.1', '127.255.255.255'))):
        server.setsockopt(socket.IPPROTO_IP, 8, 1)
        server.bind(('127.0.0.1', 37))
        server.settimeout(2)
        guest.bind(('127.0.0.2', 0))
        guest.settimeout(2)
        for iface, replies in [('lo', 1), ('tun0', 0)]:
            record = io.BytesIO()
            payload = b'synthetic-time-record-canary'
            guest.sendto(payload, server.getsockname())
            endpoint = Mock(wraps=server)
            if not replies:
                endpoint.sendmsg.side_effect = AssertionError('reply on wrong arrival interface')
            with patch.object(time, 'monotonic', return_value=5.25):
                observed = handle(endpoint, socket.if_nametoindex(iface), 0, 1, 5, record)
            assert observed == replies, 'reply on wrong arrival interface'
            assert record.getvalue() == struct.pack('!IBHHBI', 1, 1, guest.getsockname()[1], len(payload), replies, 250), 'responder record disclosed non-metadata'
            if replies:
                assert len(guest.recv(16)) == 4
            else:
                assert not select.select([guest], [], [], .2)[0]


def time_test(folder, clock, stderr):
    ingress_test()
    queue = os.open('/dev/net/tun', os.O_RDWR | os.O_CLOEXEC)
    try:
        fcntl.ioctl(queue, 0x400454ca, struct.pack('16sH22x', b'tun0', 0x1002))
        read, ready = os.pipe()
        with os.fdopen(read, 'rb') as pipe, subprocess.Popen([sys.executable, '-IB', SCRIPTS / 'e2e-rfc868.py', str(ready), str(clock.fileno())],
                pass_fds=(ready, clock.fileno()), cwd=folder, stdout=subprocess.DEVNULL, stderr=stderr) as responder:
            os.close(ready)
            try:
                assert select.select([pipe], [], [], 10)[0] and pipe.readline() == b'ready\n'
                assert SHIM not in Path(f'/proc/{responder.pid}/maps').read_text()
                frames(queue, expect=True)
                frames(queue, src='10.0.0.3')
                frames(queue, port=38)
                with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as loop:
                    loop.sendto(b'', ('127.0.0.1', 37))
                    assert not select.select([loop], [], [], .2)[0]
                frames(queue, src=None)
                for _ in range(7):
                    frames(queue, expect=True)
                frames(queue)
            finally:
                responder.terminate()
                responder.wait(timeout=5)
    finally:
        os.close(queue)


def inside(binary, closed):
    clean()
    launch = runpy.run_path(str(SCRIPTS / 'e2e-genera-launch.py'))
    folder = Path('export').absolute()
    folder.mkdir()
    argv = launch['synthetic_argv'](binary, [sys.executable, '-IB', HERE, 'surrogate', str(int(closed))])
    with (tempfile.TemporaryFile(dir=folder) as arp, tempfile.TemporaryFile(dir=folder) as clock,
          tempfile.TemporaryFile(dir=folder) as stderr):
        subprocess.run(argv, cwd=folder, env=dict(os.environ, TTEST_ARP_RECORD_FD=str(arp.fileno())),
                       pass_fds=(arp.fileno(),), stdout=subprocess.DEVNULL, stderr=stderr, check=True)
        if not closed:
            time_test(folder, clock, stderr)
        codec = runpy.run_path(str(SCRIPTS / 'e2e-genera-export.py'))
        bundle = codec['collect'](folder, stderr, arp, clock)
        report = codec['decode'](bundle)
    base = [0, 0, 1, 1, 0, 0, 0, 1, 1, 1, 1, 1, 1]
    expected = [base]
    if closed:
        expected = [base[:8] + [0]*5]
    else:
        for changes in [{7: 0}, {1: 1, 11: 0, 12: 0}, {11: 0, 12: 0}, {4: 1, 12: 0},
                        {5: 1, 12: 0}, {0: 2, 8: 0, 9: 0, 10: 0, 11: 0, 12: 0}, {7: 2, 12: 0}]:
            expected.append([changes.get(i, value) for i, value in enumerate(base)])
    if report['shapes'] != expected or report['permission_denials'] != [1, 0, 0, 0]:
        raise ValueError('unexpected synthetic ioctl observations')
    clean()
    sys.stdout.buffer.write(bundle)


def candidate(binary, mode):
    clean()
    subprocess.run([sys.executable, '-I', SCRIPTS / 'e2e-dispatch.py', '--check'], check=True)
    command = [sys.executable, '-IB', HERE, 'inside', binary, mode]
    if mode == 'genera-tap':
        launch = runpy.run_path(str(SCRIPTS / 'e2e-genera-launch.py'))
        argv = launch['tap_argv']((HERE.parent, binary.parent), binary)
        refusal = subprocess.run([*argv[:-2], '--', sys.executable, '-c', 'print(1)'], capture_output=True)
        assert refusal.returncode == 64 and not refusal.stdout and not refusal.stderr
    else:
        argv = ['ttest-e2e-netns', '--net-mode', 'closed', '--', sys.executable, '-IB',
                SCRIPTS / 'e2e-genera-private.py', '--', *command]
    result = subprocess.run(argv, capture_output=True)
    if result.returncode or result.stderr:
        raise RuntimeError(f'{mode} refused: exit {result.returncode}, stderr {len(result.stderr)} bytes')
    if mode == 'genera-tap':
        report = json.loads(result.stdout)
        assert len(report['shapes']) == 8 and report['permission_denials'] == [1, 0, 0, 0]
        assert report['time'][-1][4] == 8 and report['time'][-1][0] >= 10
    else:
        assert result.stdout == b'(:status :completed)\n'
    print(f'{mode}: synthetic controls passed')


if __name__ == '__main__':
    if sys.argv[1:] == ['pure']:
        pure()
    elif sys.argv[1:2] == ['surrogate']:
        surrogate(bool(int(sys.argv[2])))
    elif sys.argv[1:2] == ['inside'] and sys.argv[3] == 'genera-tap':
        launch = runpy.run_path(str(SCRIPTS / 'e2e-genera-launch.py'))
        subprocess.run(launch['display_argv'](Path.cwd(), [sys.executable, '-IB', HERE, 'collect', *sys.argv[2:]]), check=True)
    elif sys.argv[1:2] in (['inside'], ['collect']):
        inside(Path(sys.argv[2]), sys.argv[3] == 'closed')
    elif len(sys.argv) == 4 and sys.argv[1] == 'candidate' and sys.argv[3] in ('closed', 'genera-tap'):
        candidate(Path(sys.argv[2]).resolve(), sys.argv[3])
    else:
        sys.exit(64)
