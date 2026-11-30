import importlib.util
import os
import pty
import shlex
import sys
from pathlib import Path

spec = importlib.util.spec_from_file_location("fake_route_screen", Path(__file__).with_name("fake_route_screen.py"))
screen_module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(screen_module)


def listed_shell():
    try:
        lines = Path("/etc/shells").read_text().splitlines()
    except OSError:
        lines = []
    for line in lines:
        line = line.strip()
        if line.startswith("/") and os.access(line, os.X_OK):
            return line
    return "/bin/sh"


def main():
    own, runner = screen_module.split_runner(sys.argv[1:])
    display = own[0]
    master, slave = pty.openpty()
    rows = 25 if screen_module.fault() == "geometry" else 24
    screen_module.set_winsize(slave, rows, 80)
    screen = screen_module.Screen(display, "chat", (700, 430), (24, 18))
    shell = listed_shell()
    argv = [shell] + (["--noediting", "--norc", "--noprofile"] if os.path.basename(shell) == "bash" else [])
    environment = screen_module.runner_environment()
    environment["PS1"] = ""
    environment["SHELL"] = shell
    screen_module.start_child(argv, slave, environment)
    os.close(slave)
    os.write(master, ("exec " + shlex.join(runner) + "\n").encode())
    return screen_module.serve(screen, master, master)


if __name__ == "__main__":
    sys.exit(main())
