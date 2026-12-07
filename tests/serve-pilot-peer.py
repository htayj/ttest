import fcntl
import json
import os
from pathlib import Path
import select
import signal
import socket
import struct
import subprocess
import sys
import termios
import time

HOST, PORT = '127.0.0.1', 10023
BEHAVIOURS = {
    'telnet': ('conform', 'foreign-dial', 'second-dial', 'squatter', 'no-dial', 'ignore-close', 'flood', 'silent',
               'late', 'stderr-token', 'echo-late', 'no-timing', 'binary'),
    'supdup': ('conform', 'no-cursor'),
}
LATE_SECONDS = 0.75
FLOOD_OCTETS = 70 * 1024


def winsize(fd=0):
    try:
        rows, cols, _, _ = struct.unpack('HHHH', fcntl.ioctl(fd, termios.TIOCGWINSZ, b'\0' * 8))
        return rows, cols
    except OSError:
        return 24, 80


def connect(deadline=10):
    end = time.monotonic() + deadline
    while True:
        try:
            return socket.create_connection((HOST, PORT), timeout=5)
        except OSError:
            if time.monotonic() > end:
                raise
            time.sleep(0.05)


class Telnet:
    def __init__(self, sock, behaviour, display, size=winsize, dial=connect, term='DUMB'):
        self.sock, self.behaviour, self.display, self.size, self.dial, self.term = sock, behaviour, display, size, dial, term
        self.pending = b''
        self.held = bytearray()
        self.naws_enabled = False
        self.extra = None

    def send(self, data):
        if self.behaviour != 'silent':
            self.sock.sendall(data)

    def naws(self):
        rows, cols = self.size()
        return bytes([255, 250, 31, cols >> 8, cols & 255, rows >> 8, rows & 255, 255, 240])

    def start(self):
        if self.behaviour == 'binary':
            self.send(bytes([255, 253, 0]))
        if self.behaviour == 'flood':
            self.sock.sendall(b'A' * FLOOD_OCTETS)

    def show(self, data):
        if self.behaviour == 'silent':
            return
        if self.behaviour == 'echo-late':
            self.held += data
        else:
            self.display(data, 2 if self.behaviour == 'stderr-token' else 1)

    def server(self, data):
        self.pending += data
        while self.pending:
            if self.pending[0] != 255:
                end = self.pending.find(b'\xff')
                end = len(self.pending) if end < 0 else end
                self.show(self.pending[:end])
                self.pending = self.pending[end:]
                continue
            if len(self.pending) < 2:
                return
            verb = self.pending[1]
            if verb == 255:
                self.show(b'\xff')
                self.pending = self.pending[2:]
            elif verb in (251, 252, 253, 254):
                if len(self.pending) < 3:
                    return
                self.option(verb, self.pending[2])
                self.pending = self.pending[3:]
            elif verb == 250:
                end = self.pending.find(b'\xff\xf0')
                if end < 0:
                    return
                self.subnegotiation(self.pending[2:end])
                self.pending = self.pending[end + 2:]
            else:
                self.pending = self.pending[2:]

    def option(self, verb, code):
        if verb != 253:
            return
        if code == 31:
            if self.behaviour == 'second-dial':
                self.extra = self.dial()
            if self.behaviour == 'late':
                time.sleep(LATE_SECONDS)
            self.send(bytes([255, 251, 31]) + self.naws())
            self.naws_enabled = True
        elif code == 24:
            self.send(bytes([255, 251, 24]))
        elif code == 6:
            if self.behaviour != 'no-timing':
                self.send(bytes([255, 251, 6]))
        else:
            self.send(bytes([255, 252, code]))

    def subnegotiation(self, payload):
        if payload == bytes([24, 1]):
            self.send(bytes([255, 250, 24, 0]) + self.term.encode() + bytes([255, 240]))

    def keyboard(self, data):
        if self.behaviour == 'echo-late' and self.held:
            self.display(bytes(self.held), 1)
            self.held.clear()
        self.send(data.replace(b'\n', b'\r\n'))

    def resized(self):
        if self.naws_enabled:
            self.send(self.naws())


def parameter(value):
    return bytes((value >> shift) & 63 for shift in (30, 24, 18, 12, 6, 0))


class Supdup:
    OPERANDS = {0o200: 4, 0o201: 2, 0o215: 1, 0o217: 2, 0o223: 1, 0o224: 1, 0o225: 1, 0o226: 1}

    def __init__(self, sock, behaviour, display, size=winsize):
        self.sock, self.behaviour, self.display, self.size = sock, behaviour, display, size
        self.pending = b''
        self.motion = None

    def start(self):
        rows, cols = self.size()
        self.sock.sendall(b''.join(map(parameter, ((2**18 - 5) << 18, 7, 0o50, rows, cols - 1, 0))))

    def server(self, data):
        self.pending += data
        while self.pending:
            code = self.pending[0]
            if code < 0o200:
                end = next((i for i, b in enumerate(self.pending) if b >= 0o200), len(self.pending))
                self.display(self.pending[:end], 1)
                self.pending = self.pending[end:]
                continue
            size = self.OPERANDS.get(code, 0)
            if len(self.pending) < 1 + size:
                return
            operands = self.pending[1:1 + size]
            self.pending = self.pending[1 + size:]
            if code == 0o217:
                self.motion = bytes(operands)
            elif code == 0o214 and self.behaviour != 'no-cursor' and self.motion:
                self.sock.sendall(bytes([0o34, 0o20]) + self.motion)

    def keyboard(self, data):
        self.sock.sendall(bytes(b & 0x7f for b in data))

    def resized(self):
        pass


def write_fd(data, fd):
    os.write(fd, data)


def guard():
    result = subprocess.run([sys.executable, '-I', str(Path(__file__).resolve().parents[1] / 'scripts/e2e-dispatch.py'),
                             '--check-netns'], stdin=subprocess.DEVNULL, capture_output=True, text=True, timeout=40)
    return result.returncode, result.stderr.strip()


def announce(value):
    sys.stdout.write(json.dumps(value) + '\n')
    sys.stdout.flush()


def squatter():
    status, detail = guard()
    announce({'guard': status, 'detail': detail})
    if status:
        return 4
    listener = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
    listener.bind((HOST, PORT))
    listener.listen(1)
    announce({'listening': True, 'fd': listener.fileno(), 'sockname': list(listener.getsockname())})
    while True:
        time.sleep(1)


def foreign_dial():
    sock = connect()
    announce({'connected': True, 'sockname': list(sock.getsockname())})
    while sock.recv(4096):
        pass
    while True:
        time.sleep(1)


def converse(protocol, behaviour):
    if behaviour == 'no-dial':
        time.sleep(60)
        return 0
    sock = connect()
    session = (Telnet if protocol == 'telnet' else Supdup)(sock, behaviour, write_fd)
    resized = []
    signal.signal(signal.SIGWINCH, lambda *_: resized.append(True))
    if behaviour == 'ignore-close':
        signal.signal(signal.SIGTERM, signal.SIG_IGN)
    session.start()
    readers = [sock, 0]
    while True:
        try:
            ready, _, _ = select.select(readers, [], [], 0.2)
        except InterruptedError:
            ready = []
        if resized:
            resized.clear()
            session.resized()
        if sock in ready:
            try:
                data = sock.recv(65536)
            except ConnectionResetError:
                data = b''
            if not data:
                if behaviour == 'ignore-close':
                    readers = []
                    continue
                return 0
            session.server(data)
        if 0 in ready:
            data = os.read(0, 4096)
            if data:
                session.keyboard(data)
            else:
                readers.remove(0)


def main(argv):
    if argv[:1] == ['check'] and len(argv) == 3 and argv[2] in BEHAVIOURS.get(argv[1], ()):
        return 0
    if len(argv) != 2 or argv[1] not in BEHAVIOURS.get(argv[0], ()):
        print('usage: serve-pilot-peer.py [check] telnet|supdup BEHAVIOUR', file=sys.stderr)
        return 2
    protocol, behaviour = argv
    if behaviour == 'squatter':
        return squatter()
    if behaviour == 'foreign-dial':
        return foreign_dial()
    try:
        return converse(protocol, behaviour)
    except (BrokenPipeError, ConnectionResetError):
        return 0


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
