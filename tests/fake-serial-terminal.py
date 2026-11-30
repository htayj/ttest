import importlib.util
import os
import pty
import subprocess
import sys
from pathlib import Path

spec = importlib.util.spec_from_file_location("fake_route_screen", Path(__file__).with_name("fake_route_screen.py"))
screen_module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(screen_module)


def machine(display, line):
    rows = 25 if screen_module.fault() == "geometry" else 24
    pid = os.getppid() if screen_module.fault() == "foreign-window" else None
    screen = screen_module.Screen(display, "serial", (648, 8 + rows * 16), (4, 4), rows=rows, pid=pid)
    return screen_module.serve(screen, line, line)


def launcher(display, runner):
    master, slave = pty.openpty()
    screen_module.set_winsize(slave, 24, 80)
    peer = subprocess.Popen([sys.executable, "-I", "-B", __file__, "machine", display, str(master), "--"], pass_fds=(master,))
    os.close(master)
    child = screen_module.start_child(runner, slave, screen_module.runner_environment())
    os.close(slave)
    status = os.waitpid(child, 0)[1]
    peer.terminate()
    peer.wait()
    return os.waitstatus_to_exitcode(status)


def main():
    own, runner = screen_module.split_runner(sys.argv[1:])
    if own[0] == "machine":
        return machine(own[1], int(own[2]))
    return launcher(own[0], runner)


if __name__ == "__main__":
    sys.exit(main())
