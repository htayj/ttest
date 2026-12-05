import argparse
import importlib.util
import shutil
import signal
import socket
import sys
from pathlib import Path

DRIVER = "fixture-firmware"
SET_NAME = "fixture-firmware-full"
SET = {"screen.fixture": b"F4 synthetic screen input\n", "wire.fixture": b"F4 synthetic wire input\n"}


def audit(rompath):
    rejected = []
    for filename, expected in SET.items():
        try:
            with (rompath / filename).open("rb") as stream:
                valid = stream.read(len(expected) + 1) == expected
        except OSError:
            valid = False
        if not valid:
            rejected.append(filename)
    if rejected:
        print("fixture audit failed: " + ", ".join(rejected), file=sys.stderr)
        return 1
    return 0


def port_number(endpoint):
    host, _, port = endpoint.rpartition(":")
    if host == "socket.127.0.0.1" and port.isascii() and port.isdecimal() and len(port) <= 5:
        if 0 < int(port) <= 65535:
            return int(port)
    raise argparse.ArgumentTypeError("expected socket.127.0.0.1:PORT")


def launch(args):
    spec = importlib.util.spec_from_file_location("fake_route_screen", Path(__file__).with_name("fake_route_screen.py"))
    screen_module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(screen_module)
    display = args.fixture_display
    signal.signal(signal.SIGTERM, lambda *_: sys.exit(0))
    with socket.create_connection(("127.0.0.1", args.bitb), timeout=5) as line:
        line.settimeout(None)
        (args.cfg_directory / "machine.cfg").write_bytes(b"F4 synthetic configuration\n")
        (args.nvram_directory / "machine.nv").write_bytes(b"F4 synthetic NVRAM\n")
        if args.bios == "wire":
            while data := line.recv(4096):
                line.sendall(data)
            return 0
        display.mkdir()
        try:
            screen = screen_module.Screen(display, "firmware", (648, 392), (4, 4))
            while data := line.recv(4096):
                reply = screen.feed(data)
                if reply:
                    line.sendall(reply)
            return 0
        except screen_module.Abort:
            return 97
        finally:
            shutil.rmtree(display)


def main():
    parser = argparse.ArgumentParser(allow_abbrev=False)
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("-listroms", action="store_true")
    mode.add_argument("-verifyroms", action="store_true")
    parser.add_argument("driver", choices=(DRIVER,))
    parser.add_argument("-rompath", type=Path)
    parser.add_argument("-bios", choices=("screen", "wire"))
    parser.add_argument("--fixture-set", choices=(SET_NAME,))
    parser.add_argument("-fixture-serial", choices=("null_modem",))
    parser.add_argument("-bitb", type=port_number)
    parser.add_argument("-cfg_directory", type=Path)
    parser.add_argument("-nvram_directory", type=Path)
    parser.add_argument("--fixture-display", type=Path)
    args = parser.parse_args()
    if args.listroms:
        for filename in SET:
            print(f"{DRIVER} bios={Path(filename).stem} file={filename}")
        return 0
    if args.rompath is None:
        parser.error("-rompath is required for audit or launch")
    if args.verifyroms:
        if args.bios is None or args.fixture_set is None:
            parser.error("synthetic audit requires BIOS and fixture set")
        result = audit(args.rompath)
        if result == 0:
            print(f"F4 verified driver={args.driver} bios={args.bios} set={args.fixture_set}")
        return result
    if args.fixture_set is not None:
        parser.error("--fixture-set requires -verifyroms")
    if not all((args.bios, args.fixture_serial, args.bitb, args.cfg_directory, args.nvram_directory, args.fixture_display)):
        parser.error("launch requires BIOS, slot, bitb endpoint, state directories and fixture display")
    return audit(args.rompath) or launch(args)


if __name__ == "__main__":
    sys.exit(main())
