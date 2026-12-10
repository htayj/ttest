import ctypes
import errno
import os
from pathlib import Path
import runpy
import shutil
import socket
import subprocess
import sys
import tempfile


HERE = Path(__file__).resolve()


def denied(errnos, action):
    try:
        action()
    except OSError as e:
        if e.errno in errnos:
            return
        raise
    raise AssertionError('forbidden action succeeded')


def guest(parent):
    assert Path.cwd().is_relative_to('/dev/shm')
    denied({errno.EACCES}, lambda: Path(f'/proc/{parent}/root/tmp/controller-only').read_bytes())
    with socket.socket(socket.AF_UNIX) as sock:
        denied({errno.EACCES}, lambda: sock.connect('/tmp/controller.socket'))
    with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as udp:
        denied({errno.EACCES}, lambda: udp.bind(('127.0.0.1', 21103)))
        udp.bind(('127.0.0.1', 21105))
        denied({errno.EACCES}, lambda: udp.sendto(b'negative', ('127.0.0.1', 21103)))
        udp.sendto(b'allowed', ('127.0.0.1', 21104))
    denied({errno.EPERM}, lambda: socket.socket(socket.AF_INET6, socket.SOCK_DGRAM))
    if os.uname().machine != 'x86_64':
        raise ValueError('unknown syscall table')
    libc = ctypes.CDLL(None, use_errno=True)
    for nr in (101, 310, 311, 434, 438, 308, 272, 165, 166, 430, 431, 432, 433, 429, 428, 442, 425, 426, 427, 321, 304, 323):
        assert libc.syscall(nr, -1, 0, 0, 0, 0, 0) == -1 and ctypes.get_errno() == errno.EPERM, nr
    assert libc.syscall(435, 0, 0) == -1 and ctypes.get_errno() == errno.ENOSYS
    for flags in (0x20000, 0x2000000, 0x4000000, 0x8000000, 0x10000000, 0x20000000, 0x40000000, 128):
        assert libc.syscall(56, flags, 0, 0, 0, 0) == -1 and ctypes.get_errno() == errno.EPERM


def inside(cell):
    scripts = HERE.parents[1] / 'scripts'
    subprocess.run([sys.executable, '-IB', scripts/'e2e-dispatch.py', '--check-netns'], check=True)
    runpy.run_path(str(scripts/'e2e-cadr.py'))['check_vault']()
    assert any(' /tmp ' in row and ' - tmpfs genera-mask ' in row for row in Path('/proc/self/mountinfo').read_text().splitlines())
    os.umask(0o077)
    Path('/tmp/.X11-unix').mkdir()
    Path('/tmp/controller-only').touch(exist_ok=False)
    with tempfile.TemporaryDirectory(dir='/dev/shm') as d, socket.socket(socket.AF_UNIX) as sock, socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as gate:
        sock.bind('/tmp/controller.socket')
        sock.listen(1)
        gate.bind(('127.0.0.1', 21104))
        gate.settimeout(2)
        work = Path(d)
        shutil.copyfile(HERE, work/'surrogate.py')
        entry = work / 'surrogate'
        shutil.copyfile(cell.with_name('surrogate'), entry)
        entry.chmod(0o700)
        subprocess.run([cell, entry, sys.executable, '-IB', work/'surrogate.py', 'guest', str(os.getpid())], cwd=d,
                       stdin=subprocess.DEVNULL, pass_fds=(sock.fileno(), gate.fileno()), timeout=10, check=True)
        assert gate.recvfrom(16) == (b'allowed', ('127.0.0.1', 21105))


if __name__ == '__main__':
    if sys.argv[1] == 'inside':
        inside(Path(sys.argv[2]))
    elif sys.argv[1] == 'guest':
        guest(int(sys.argv[2]))
    else:
        sys.exit(64)
