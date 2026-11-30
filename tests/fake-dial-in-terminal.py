import importlib.util
import json
import os
import pty
import select
import socket
import subprocess
import sys
import time
from pathlib import Path

spec = importlib.util.spec_from_file_location("fake_route_screen", Path(__file__).with_name("fake_route_screen.py"))
screen_module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(screen_module)


def dial(path):
    deadline = time.monotonic() + 15
    connection = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
    while True:
        try:
            connection.connect(path)
            return connection
        except OSError:
            if time.monotonic() > deadline:
                sys.exit(75)
            time.sleep(0.02)


def client(display, path):
    connection = dial(path)
    rows = 25 if screen_module.fault() == "geometry" else 24
    connection.sendall(b"SIZE %d 80\n" % rows)
    screen = screen_module.Screen(display, "dial-in", (644, 388), (2, 2))
    return screen_module.serve(screen, connection.fileno(), connection.fileno())


def pty_client(display, path):
    connection = dial(path)
    rows, cols = (24, 80) if screen_module.fault() == "geometry" else screen_module.get_winsize(1)
    connection.sendall(b"SIZE %d %d\n" % (rows, cols))
    screen = screen_module.Screen(display, "dial-pty", (0, 0), (0, 0), echo=1)
    return screen_module.serve(screen, connection.fileno(), connection.fileno())


def relay_client_pty(display, master, peer, child):
    seen = bytearray()
    published = None
    while True:
        size = screen_module.get_winsize(master)
        if size != published:
            record = {"pid": peer.pid, "rows": size[0], "cols": size[1]}
            screen_module.publish_file(display, "client.pty", json.dumps(record).encode())
            published = size
        ready, _, _ = select.select([master], [], [], 0.05)
        if ready:
            try:
                data = os.read(master, 4096)
            except OSError:
                data = b""
            if data:
                seen += data
                screen_module.publish_file(display, "client.stdout", bytes(seen))
            else:
                time.sleep(0.05)
        status = child.poll()
        if status is not None:
            return status


def launcher(display, path, runner, mode):
    environment = screen_module.runner_environment()
    environment["TTEST_FIXTURE_LISTEN"] = path
    child = subprocess.Popen(runner, env=environment, stdin=subprocess.DEVNULL)
    if mode == "pty":
        master, slave = pty.openpty()
        screen_module.set_winsize(slave, 25 if screen_module.fault() == "geometry" else 24, 80)
        peer = subprocess.Popen([sys.executable, "-I", "-B", __file__, "pty-client", display, path, "--"],
                                stdin=subprocess.DEVNULL, stdout=slave)
        os.close(slave)
        status = relay_client_pty(display, master, peer, child)
    else:
        peer = subprocess.Popen([sys.executable, "-I", "-B", __file__, "client", display, path, "--"])
        status = child.wait()
    peer.terminate()
    peer.wait()
    return status


def main():
    own, runner = screen_module.split_runner(sys.argv[1:])
    if own[0] == "client":
        return client(own[1], own[2])
    if own[0] == "pty-client":
        return pty_client(own[1], own[2])
    return launcher(own[1], own[2], runner, own[0])


if __name__ == "__main__":
    sys.exit(main())
