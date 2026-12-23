"""Exercise the second-child witness using private foreground PTYs."""

import fcntl
import os
from pathlib import Path
import pty
import shutil
import subprocess
import sys
import tempfile
import termios
import time
from contextlib import contextmanager


def foreground():
    os.setsid()
    fcntl.ioctl(0, termios.TIOCSCTTY, 0)


@contextmanager
def terminal(argv, runtime):
    master, slave = pty.openpty()
    try:
        with subprocess.Popen(argv, stdin=slave, stdout=subprocess.DEVNULL,
                              stderr=subprocess.PIPE, preexec_fn=foreground,
                              env=dict(os.environ, XDG_RUNTIME_DIR=str(runtime))) as proc:
            try:
                yield master, proc
            finally:
                if proc.poll() is None:
                    proc.kill()
    finally:
        os.close(slave)
        os.close(master)


def receipt(path):
    deadline = time.monotonic() + 3
    while not path.is_file():
        if time.monotonic() > deadline:
            raise AssertionError(path)
        time.sleep(0.01)
    return path.read_text()


def check(root, mode, fault):
    runtime = root / "runtime"
    runtime.mkdir(mode=0o700)
    stub = root / "e2e-child.sh"
    stub.write_text("read -r reply\n")
    helper = Path(__file__).resolve().parents[1] / "scripts/e2e-shortcut.py"
    command = [sys.executable, "-IB", shutil.copyfile(helper, root / helper.name)]
    initial = command + ["--initial", "bash", stub, root / "exit", root / "stderr", "--", "test"]
    with terminal(initial, runtime) as (master, original):
        identity = list(map(int, receipt(runtime / "original-child").split()))
        assert identity[:2] == [original.pid, os.getpid()]
        nonce = "a" * 64
        if fault == "permissions":
            runtime.chmod(0o755)
        if fault == "parent":
            (runtime / "original-child").write_text(f"{original.pid} 1 {identity[2]}")
        if fault != "absent":
            (runtime / "shortcut-request").write_text("b" * 63 if fault == "nonce" else nonce)
        child = initial if mode == "repeat" else command
        editor = {"kitty": "kitty/kitty.conf", "rio": "rio/config.toml"}.get(mode)
        if editor:
            target = root / "config" / editor
            target.parent.mkdir(parents=True)
            if fault == "symlink":
                target.symlink_to(stub)
            else:
                target.write_text("unchanged")
            child = command + ["--editor", mode, stub if fault == "wrong" else target]
        started = runtime / "shortcut-started"
        finished = runtime / "shortcut-finished"
        with terminal(child, runtime) as (_, witness):
            if fault:
                assert witness.wait(3) != 0 and not started.exists()
                assert not (runtime / "shortcut-editor").exists()
            else:
                token, pid, parent, device, old, tty = receipt(started).split()
                assert token == nonce and int(pid) == witness.pid
                assert list(map(int, (old, parent, tty))) == identity and device != tty
                if editor:
                    assert receipt(runtime / "shortcut-editor") == editor
                    assert target.read_text() == "unchanged"
                else:
                    assert not (runtime / "shortcut-editor").exists()
                (runtime / "shortcut-release").write_text("b" * 64)
                time.sleep(0.05)
                assert witness.poll() is None and not finished.exists()
                (runtime / "shortcut-release").write_text(nonce)
                assert witness.wait(3) == 0 and receipt(finished) == nonce
                with terminal(child, runtime) as (_, duplicate):
                    assert duplicate.wait(3) != 0 and receipt(started).split()[1] == pid
        assert original.poll() is None
        os.write(master, b"done\n")
        assert original.wait(3) == 0


if __name__ == "__main__":
    for mode in ("repeat", "default", "kitty", "rio"):
        faults = [None, "nonce", "absent", "permissions", "parent"]
        if mode in ("kitty", "rio"):
            faults.extend(("symlink", "wrong"))
        for fault in faults:
            with tempfile.TemporaryDirectory() as area:
                check(Path(area).resolve(), mode, fault)
