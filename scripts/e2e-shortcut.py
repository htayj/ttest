"""Witness a new tab, split, window or editor on the private display.

The first child becomes the normal runner. Some terminals repeat its argv
for their shortcut. Others use their configured default program. A second
child must prove it has a separate foreground PTY and wait for the controller
to inspect it. Neither path reads input or changes a binding.
"""

import os
import stat
import sys
import time
from pathlib import Path


def publish(runtime, name, payload):
    tmp = runtime / (name + ".tmp")
    with tmp.open("xb") as out:
        out.write(payload)
    try:
        os.link(tmp, runtime / name)
    finally:
        tmp.unlink()


def main():
    runtime = Path(os.environ["XDG_RUNTIME_DIR"])
    info = runtime.lstat()
    if (not runtime.is_absolute() or runtime.name != "runtime" or runtime.resolve() != runtime
            or not stat.S_ISDIR(info.st_mode) or info.st_uid != os.geteuid()
            or stat.S_IMODE(info.st_mode) != 0o700):
        raise SystemExit("Expected the private instance runtime directory")
    initial = runtime / "original-child"
    pid, parent, tty = os.getpid(), os.getppid(), os.fstat(0).st_rdev
    if not os.isatty(0) or not os.ttyname(0).startswith("/dev/pts/"):
        raise SystemExit("Expected a pseudo-terminal")
    editor = None
    if sys.argv[1:2] == ["--initial"]:
        runner = Path(__file__).with_name("e2e-child.sh")
        if (len(sys.argv) < 8 or sys.argv[2] != "bash" or sys.argv[6] != "--"
                or not runner.samefile(sys.argv[3])):
            raise SystemExit("Expected the E2E child command")
        if not initial.exists():
            publish(runtime, "original-child", b"%d %d %d\n" % (pid, parent, tty))
            os.execvp("bash", sys.argv[2:])
    elif sys.argv[1:2] == ["--editor"] and len(sys.argv) == 4:
        target = Path(sys.argv[3])
        editor = {"kitty": "kitty/kitty.conf", "rio": "rio/config.toml"}.get(sys.argv[2])
        if (not editor or target != runtime.parent / "config" / editor
                or target.resolve() != target or not stat.S_ISREG(target.lstat().st_mode)):
            raise SystemExit("Expected this instance's private configuration file")
    elif len(sys.argv) != 1:
        raise SystemExit("Unexpected shortcut arguments")
    original, owner, device = map(int, initial.read_bytes().split())
    if (pid == original or parent != owner or device == tty
            or os.stat(f"/proc/{original}/fd/0").st_rdev != device):
        raise SystemExit("Expected a second terminal child and a distinct PTY")
    challenge = (runtime / "shortcut-request").read_bytes()
    if (len(challenge) != 64 or any(c not in b"0123456789abcdef" for c in challenge)
            or os.tcgetpgrp(0) != os.getpgrp()):
        raise SystemExit("Expected the foreground process and a fresh request")
    if editor:
        publish(runtime, "shortcut-editor", editor.encode("ascii"))
    publish(runtime, "shortcut-started",
            challenge + b" %d %d %d %d %d\n" % (pid, parent, tty, original, device))
    release = runtime / "shortcut-release"
    deadline = time.monotonic() + 3
    while time.monotonic() < deadline:
        if release.exists() and release.read_bytes() == challenge:
            if os.tcgetpgrp(0) != os.getpgrp() or os.getppid() != owner:
                raise SystemExit("Lost foreground ownership")
            publish(runtime, "shortcut-finished", challenge)
            return
        time.sleep(0.01)
    raise SystemExit("Controller did not acknowledge the shortcut child")


if __name__ == "__main__":
    main()
