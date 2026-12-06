from pathlib import Path
import os
import re
import socket
import subprocess
import sys
import time


def exact(read, size):
    data = bytearray()
    while len(data) < size:
        piece = read(size - len(data))
        if not piece:
            raise EOFError('short fixture exchange')
        data.extend(piece)
    return bytes(data)


def parameter(value):
    return bytes((value >> shift) & 63 for shift in (30, 24, 18, 12, 6, 0))


def hello(peer, protocol):
    if protocol == 'telnet':
        if exact(peer.recv, 3) != bytes((255, 253, 31)):
            raise ValueError('expected DO NAWS')
        peer.sendall(bytes((255, 251, 31, 255, 250, 31, 0, 80, 0, 24, 255, 240)))
    elif protocol == 'supdup':
        peer.sendall(b''.join(map(parameter, ((2**18 - 5) << 18, 7, 0o40, 24, 79, 0))))
        if exact(peer.recv, 1) != bytes((0o210,)):
            raise ValueError('expected end of empty greeting')
    else:
        raise ValueError('unknown protocol')


def display_exchange(peer, keyboard, display):
    text = exact(peer.recv, 32)
    if any(byte not in b'0123456789abcdef' for byte in text):
        raise ValueError('not a printable challenge')
    display.write(text)
    display.flush()
    peer.sendall(exact(keyboard.read, 32))
    if peer.recv(1) != b'':
        raise ValueError('trailing display payload')


def run(protocol, path):
    lease = Path(os.environ['NAMESPACE'])
    if not re.fullmatch(r's-[0-9a-f]{16}/display', str(Path(path).relative_to(lease))):
        raise ValueError('expected private display address')
    subprocess.run([sys.executable, '-I', Path(__file__).resolve().parents[1] / 'scripts/e2e-dispatch.py',
                    '--check-netns', '--unix', path], check=True, stdin=subprocess.DEVNULL, timeout=35)
    with socket.socket(socket.AF_UNIX) as peer:
        deadline = time.monotonic() + 12
        peer.settimeout(10)
        while True:
            try:
                peer.connect(path)
                break
            except (FileNotFoundError, ConnectionRefusedError):
                if time.monotonic() >= deadline:
                    raise
                time.sleep(0.02)
        hello(peer, protocol)
        display_exchange(peer, sys.stdin.buffer, sys.stdout.buffer)


if __name__ == '__main__':
    run(*sys.argv[1:])
