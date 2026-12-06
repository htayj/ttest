import contextlib
import errno
import fcntl
import hashlib
import json
import os
from pathlib import Path
import pty
import re
import select
import signal
import struct
import subprocess
import sys
import termios
import time
import tty

ROOT = Path(__file__).resolve().parents[1]
PEER = ROOT / 'tests/serve-peer.py'


def digest(path):
    with open(path, 'rb') as stream:
        return hashlib.file_digest(stream, 'sha256').hexdigest()


def stop(process):
    if process.poll() is None:
        process.terminate()
        try:
            process.wait(1)
        except subprocess.TimeoutExpired:
            process.kill()
    process.wait()


def check_scope(path):
    subprocess.run([sys.executable, '-I', ROOT / 'scripts/e2e-dispatch.py', '--check-netns', '--unix', path],
                   check=True, stdin=subprocess.DEVNULL, timeout=35)


def read_display(master, output):
    try:
        piece = os.read(master, 33 - len(output))
    except OSError as error:
        if error.errno != errno.EIO:
            raise
        piece = b''  # Linux PTY master after the last slave closes.
    output.extend(piece)
    if len(output) > 32 or (not piece and len(output) != 32):
        raise ValueError('incorrect display transcript length')
    return not piece


def run(protocol, work, pin, python_hash, peer_hash, separator, *runner):
    if (protocol not in ('telnet', 'supdup') or separator != '--' or not Path(work).is_absolute() or
            runner[:2] != ('bash', str(ROOT / 'scripts/e2e-child.sh')) or
            runner[2:7] != (str(Path(work) / 'exit'), str(Path(work) / 'child.stderr'), '--', str(ROOT / 'bin/ttest'), 'run')):
        raise ValueError('expected the selected child suffix')
    control = runner[runner.index('--control') + 1].removeprefix('unix:')
    lease = Path(os.environ['NAMESPACE'])
    if not re.fullmatch(r'c-[0-9a-f]{16}/control', str(Path(control).relative_to(lease))):
        raise ValueError('expected lease-local control socket')
    check_scope(control)
    config = ROOT / 'tests' / 'fixtures' / 'serve' / (protocol + '.lisp')
    if digest(sys.executable) != python_hash or digest(PEER) != peer_hash or digest(config) != pin:
        raise ValueError('changed fixture input')
    directory = lease / ('s-' + os.urandom(8).hex())
    path = directory / 'display'
    check_scope(path)
    os.umask(0o077)
    with contextlib.ExitStack() as stack:
        directory.mkdir(mode=0o700)
        identity = directory.stat()

        removed = False

        def cleanup():
            nonlocal removed
            if removed:
                return
            if not os.path.samestat(identity, directory.lstat()):
                raise ValueError('display directory replaced')
            directory.rmdir()
            removed = True

        stack.callback(cleanup)
        master, slave = pty.openpty()
        stack.callback(os.close, master)
        with os.fdopen(slave, 'rb', buffering=0):
            tty.setraw(slave)
            fcntl.ioctl(slave, termios.TIOCSWINSZ, struct.pack('HHHH', 24, 80, 0, 0))
            device = os.fstat(slave)
            peer = subprocess.Popen([sys.executable, '-I', '-B', PEER, protocol, path], stdin=slave, stdout=slave,
                                    stderr=subprocess.DEVNULL, env={'LC_ALL': 'C', **{key: os.environ[key] for key in
                                        ('NAMESPACE', 'TTEST_DISPATCH_PID', 'TTEST_DISPATCH_DIR_FD', 'TTEST_QMP_SOCKET')}}, close_fds=True)
            stack.callback(stop, peer)
        with open(Path(work) / 'serve-peer.json', 'x') as record:
            json.dump({'pid': peer.pid, 'dev': device.st_dev, 'ino': device.st_ino, 'rdev': device.st_rdev}, record)
        env = dict(os.environ, TTEST_SERVE_LISTEN='unix:' + str(path), TTEST_SERVE_PID=str(peer.pid), TTEST_SERVE_PIN=pin)
        child = subprocess.Popen(runner, stdin=subprocess.DEVNULL, env=env, close_fds=True)
        stack.callback(stop, child)
        output = bytearray()
        typed = eof = False
        deadline = time.monotonic() + 60
        while child.poll() is None:
            if time.monotonic() >= deadline:
                raise TimeoutError('selected fixture deadline')
            if select.select([] if eof else [master], [], [], 0.02)[0]:
                eof = read_display(master, output)
                if not eof and len(output) == 32:
                    with open(Path(work) / 'serve.stdout', 'xb') as out:
                        out.write(output)
            if eof and peer.poll() is not None and not removed:
                if peer.returncode or not typed:
                    raise ValueError('peer did not complete the challenge')
                cleanup()
                with open(Path(work) / 'serve.closed', 'x') as receipt:
                    receipt.write(str(peer.pid))
            keys = Path(work) / 'serve.keys'
            if not typed and keys.exists():
                with keys.open('rb') as stream:
                    data = stream.read(33)
                if re.fullmatch(b'[a-f0-9]{32}', data) is None or os.write(master, data) != 32:
                    raise ValueError('invalid controlled input')
                typed = True
        if child.returncode or not removed:
            raise ValueError('fixture did not complete cleanly')


def terminated(signum, frame):
    raise SystemExit(128 + signum)


if __name__ == '__main__':
    signal.signal(signal.SIGTERM, terminated)
    run(*sys.argv[1:])
