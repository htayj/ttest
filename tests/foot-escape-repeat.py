#!/usr/bin/env python3
"""Opt-in private Foot experiment. This never writes a conformance run."""
import argparse
from contextlib import ExitStack, contextmanager
import json
import os
from pathlib import Path
import re
import select
import socket
import subprocess
import sys
import tempfile
import termios
import time
import tty


APP = "ttest-foot-repeat"
CHANNEL = "TTEST_FOOT_ESCAPE_REPEAT_FD"
# (repeat rate, kitty flags). The last two taps check silent and invalid requests.
TRIALS = ((0, 3), (20, 3), (20, 1), (20, 0), (0, 3), (0, 3))


def require(ok, message):
    if not ok:
        raise RuntimeError(message)


def wait_for(test, name, timeout=8):
    end = time.monotonic() + timeout
    while time.monotonic() < end:
        result = test()
        if result:
            return result
        time.sleep(.01)
    raise TimeoutError(name)


def read_until(fence):
    end = time.monotonic() + 4
    data = bytearray()
    while not data.endswith(fence):
        if not select.select([0], [], [], max(0, end - time.monotonic()))[0]:
            raise TimeoutError("PTY flag reply")
        packet = os.read(0, 4096)
        require(packet and len(data) + len(packet) <= 4096, "invalid PTY reply length")
        data.extend(packet)
    return bytes(data[:-len(fence)])


def child():
    """Read the private raw PTY. The child never sees a count or a counter FD."""
    root = Path(os.environ["XDG_RUNTIME_DIR"])
    require(os.getenv("TTEST_E2E_WAYLAND_HARNESS") == "1" and
            os.getenv("WLR_BACKENDS") == "headless" and not os.getenv("DISPLAY") and
            (root / "start").is_file(), "private fixture required")
    require(CHANNEL not in os.environ, "observation environment leaked")
    with os.scandir("/proc/self/fd") as entries:
        numbers = [int(x.name) for x in entries]
    # scandir's own descriptor has just closed.
    require([n for n in sorted(numbers) if Path(f"/proc/self/fd/{n}").is_symlink()] == [0, 1, 2]
            and all(os.isatty(n) for n in range(3)), "unexpected PTY child descriptors")
    saved = termios.tcgetattr(0)
    try:
        tty.setraw(0)
        for index, (_, flags) in enumerate(TRIALS):
            wait_for((root / f"go-{index}").exists, "start of trial")
            fence = f"\x1b[?{flags}u".encode()
            os.write(1, f"\x1b[={flags}u\x1b[?u".encode())
            require(not read_until(fence), "input before hold")
            (root / f"ready-{index}").touch()
            wait_for((root / f"released-{index}").exists, "Escape release")
            os.write(1, b"\x1b[?u")
            data = read_until(fence)
            require(not select.select([0], [], [], .05)[0], "input after hold")
            temp = root / "read.partial"
            temp.write_bytes(data)
            temp.rename(root / f"pty-{index}")
        wait_for((root / "finished").exists, "end of trial")
    finally:
        termios.tcsetattr(0, termios.TCSANOW, saved)


@contextmanager
def process(argv, env, **kwargs):
    with subprocess.Popen(argv, env=env, **kwargs) as proc:
        try:
            yield proc
        finally:
            if proc.poll() is None:
                proc.terminate()
                try:
                    proc.wait(timeout=3)
                except subprocess.TimeoutExpired:
                    proc.kill()


def seat_command(seat, command, expected="ok"):
    if command:
        seat.stdin.write(command.encode() + b"\n")
        seat.stdin.flush()
    require(select.select([seat.stdout], [], [], 4)[0], "seat timeout")
    reply = seat.stdout.readline().decode().strip()
    require(reply == expected, f"seat {command}: {reply!r}")


def nodes(tree):
    yield tree
    for child_node in tree["nodes"] + tree["floating_nodes"]:
        yield from nodes(child_node)


def run(root, fixture, log):
    # No ambient displays, sockets or desktop configuration in the fixture.
    env = dict(PATH=os.environ["PATH"], HOME=str(root), XDG_RUNTIME_DIR=str(root),
               LC_ALL="C.UTF-8", FONTCONFIG_FILE=os.environ["TTEST_E2E_FONTCONFIG"],
               WLR_BACKENDS="headless", WLR_LIBINPUT_NO_DEVICES="1", WLR_RENDERER="pixman",
               TTEST_E2E_WAYLAND_HARNESS="1")

    def ipc(*args):
        result = subprocess.run(["swaymsg", "-r", *args], check=True, env=env,
                                stdout=subprocess.PIPE, timeout=4)
        return json.loads(result.stdout)

    def sockets():
        display = [p for p in root.glob("wayland-*") if p.is_socket()]
        ipc_paths = [p for p in root.glob("sway-ipc.*.sock") if p.is_socket()]
        if len(display) == len(ipc_paths) == 1:
            return display[0].name, str(ipc_paths[0])

    config = root / "sway.conf"
    config.write_text("""output HEADLESS-1 mode 1920x1200@60Hz
output HEADLESS-1 scale 1
default_floating_border none
focus_follows_mouse no
input * xkb_layout us
input * repeat_delay 250
input * repeat_rate 0
xwayland disable
for_window [app_id="^ttest-foot-repeat$"] floating enable
""")
    ini = root / "foot.ini"
    ini.write_text("""[main]
font=DejaVu Sans Mono:size=12
dpi-aware=no
initial-window-size-chars=80x24
pad=0x0
[csd]
preferred=none
[cursor]
blink=no
""")
    with ExitStack() as stack:
        launch = stack.enter_context
        supervise = ["ttest-e2e-supervisor", "--"]
        sway = launch(process([*supervise, "sway", "--unsupported-gpu", "-c", str(config)],
                              env, stdin=subprocess.DEVNULL, stdout=log, stderr=log))
        env["WAYLAND_DISPLAY"], env["SWAYSOCK"] = wait_for(sockets, "private Sway sockets")
        seat = launch(process([*supervise, fixture / "ttest-foot-escape-seat",
                               "--isolated-headless-sway", "1920", "1200"], env,
                              stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=log))
        seat_command(seat, None, "ready")
        observer, sender = socket.socketpair(socket.AF_UNIX, socket.SOCK_SEQPACKET)
        launch(observer)
        observer.settimeout(3)
        (root / "start").touch()
        with sender:
            fd = sender.fileno()
            foot_env = dict(env, **{CHANNEL: str(fd)})
            del foot_env["SWAYSOCK"]
            target = launch(process([fixture / "foot-test-escape-repeat",
                                     f"--config={ini}", f"--app-id={APP}",
                                     sys.executable, "-IB", str(Path(__file__).resolve()), "--pty-child"],
                                    foot_env, pass_fds=(fd,), stdin=subprocess.DEVNULL, stdout=log, stderr=log))

        def focused():
            require(target.poll() is None and sway.poll() is None, "private compositor or Foot exited")
            windows = [n for n in nodes(ipc("-t", "get_tree")) if n.get("app_id")]
            return (len(windows) == 1 and windows[0]["app_id"] == APP and
                    windows[0]["pid"] == target.pid and windows[0]["focused"])

        wait_for(focused, "Foot window")
        samples = []
        for index, (rate, flags) in enumerate(TRIALS):
            reply = ipc(f"input * repeat_rate {rate}")
            require(reply and all(r["success"] for r in reply), "Sway rejected repeat setting")
            seat_command(seat, "state", "state -1 -1 0")
            (root / f"go-{index}").touch()
            wait_for((root / f"ready-{index}").exists, "PTY negotiation")
            require(focused(), "lost focus before hold")
            if index < 4:
                # The test build also checks the Wayland repeat rate and delay.
                observer.sendall(f"ARM-ESCAPE {rate:02d}\n".encode())
                seat_command(seat, "hold-escape 725")
                message = observer.recv(32)
                require(re.fullmatch(rb"[0-9]{1,4}\n", message), "invalid counter reply")
                count = int(message)
                require((1 <= count <= 40) if rate else (count == 0), "unexpected tick count")
            else:
                if index == 5:
                    observer.sendall(b"BAD-REQUEST\n")
                seat_command(seat, "keys 0 +Escape -Escape")
                count = 0
            (root / f"released-{index}").touch()
            path = root / f"pty-{index}"
            wait_for(path.exists, "fenced child response")
            require(focused(), "lost focus during trial")
            data = path.read_bytes()
            samples.extend([str(flags), str(count), data.hex()])
            if index == 5:
                require(observer.recv(32) == b"", "invalid request did not close counter")
            else:
                require(not select.select([observer], [], [], .05)[0], "unexpected counter data")
            print(f"trial {index}: rate={rate}, flags={flags}, repeats={count}, bytes={len(data)}", flush=True)
        (root / "finished").touch()
        require(target.wait(timeout=5) == 0, "Foot failed")
        seat_command(seat, "release-all", "ok 0")
        seat_command(seat, "quit")
        require(seat.wait(timeout=5) == 0, "seat teardown failed")
        return samples


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--fixture", type=Path, required=True)
    parser.add_argument("--out", type=Path, required=True)
    args = parser.parse_args()
    subprocess.run([sys.executable, "-IB", "scripts/e2e-dispatch.py", "--check"], check=True)
    binaries = args.fixture.resolve(strict=True) / "bin"
    for name in ("ttest-foot-escape-seat", "foot-test-escape-repeat"):
        path = (binaries / name).resolve(strict=True)
        require(path.parent.parent.parent == Path("/nix/store") and path.name == name and
                path.parent.parent.name[33:].startswith(name + "-"), "wrong fixture package")
    args.out.mkdir(mode=0o700)
    with tempfile.TemporaryDirectory(dir=os.environ["NAMESPACE"], prefix="foot-") as tmp, \
            (args.out / "fixture.log").open("xb") as log:
        samples = run(Path(tmp), binaries, log)
    # Use the runner's actual input oracle. The PTY child cannot see counts.
    subprocess.run(["sbcl", "--dynamic-space-size", "2048", "--script",
                    Path(__file__).with_suffix(".lisp"), *samples], check=True, timeout=120)
    print("Foot diagnostic passed. No stock conformance result was recorded.")


if __name__ == "__main__":
    if sys.argv[1:] == ["--pty-child"]:
        child()
    else:
        main()
