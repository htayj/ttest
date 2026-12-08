import importlib.util
import os
import signal
import socket
import sys
from pathlib import Path

HEADER = b"TTEST-F4-SYNTHETIC-FIRMWARE\n"
DRIVERS = {"vt52": ("vt52",), "vt240": ("vt240", "lk201", "upd7220")}
SLOTS = {"vt52": "-eia", "vt240": "-host"}
FILES = ("synthetic-0.bin", "synthetic-1.bin")
VALUED = {"-bios", "-rompath", "-homepath", "-cfg_directory", "-nvram_directory", "-input_directory",
          "-state_directory", "-snapshot_directory", "-diff_directory", "-comment_directory",
          "-eia", "-host", "-bitb", "-video", "-sound", "-listroms", "-verifyroms"}
FLAGS = {"-noreadconfig", "-skip_gameinfo"}
IDENTIFY = b"\x1b/K"


class Usage(Exception):
    pass


def warn_home():
    if "HOME" not in os.environ:
        print("Warning: osd_subst_env variable HOME not found.", file=sys.stderr)


def parse(argv):
    options, positionals, index = {}, [], 0
    while index < len(argv):
        word = argv[index]
        if word in FLAGS:
            options[word] = True
        elif word in VALUED:
            if index + 1 >= len(argv) or word in options:
                raise Usage(f"option {word} needs one value")
            options[word] = argv[index + 1]
            index += 1
        elif word.startswith("-"):
            raise Usage(f"unknown option: {word}")
        else:
            positionals.append(word)
        index += 1
    return options, positionals


def set_files(set_name):
    return [f"{set_name}-{name}" for name in FILES]


def audit(rompath, set_name):
    directory = Path(rompath) / set_name
    present = [name for name in set_files(set_name) if (directory / name).is_file()]
    if not present:
        return "absent", []
    bad = []
    for name in set_files(set_name):
        path = directory / name
        if not path.is_file():
            bad.append(f"{set_name:12}: {name} (0 bytes) - NOT FOUND")
        elif not path.read_bytes().startswith(HEADER):
            bad.append(f"{set_name:12}: {name} ({path.stat().st_size} bytes) - INCORRECT CHECKSUM:")
    return ("bad" if bad else "good"), bad


def verifyroms(options):
    set_name, rompath = options["-verifyroms"], options.get("-rompath")
    if set_name not in {name for sets in DRIVERS.values() for name in sets}:
        print(f'No romsets found matching: {set_name}', file=sys.stderr)
        return 5
    state, detail = audit(rompath, set_name)
    if state == "absent":
        print(f'romset "{set_name}" not found!', file=sys.stderr)
        return 2
    for line in detail:
        print(line)
    if state == "bad":
        print(f"romset {set_name} is bad")
        print("1 romsets found, 0 were OK.", file=sys.stderr)
        return 2
    print(f"romset {set_name} is good")
    print("1 romsets found, 1 were OK.")
    return 0


def listroms(options):
    driver = options["-listroms"]
    if driver not in DRIVERS:
        print(f"No matching machines found for '{driver}'", file=sys.stderr)
        return 5
    print(f'ROMs required for driver "{driver}".')
    print("Name                                   Size Checksum")
    for set_name in DRIVERS[driver]:
        for name in set_files(set_name):
            print(f"{name:<38} {len(HEADER) + 32:>5} NO GOOD DUMP KNOWN")
    return 0


def screen_class():
    spec = importlib.util.spec_from_file_location("fake_route_screen", Path(__file__).with_name("fake_route_screen.py"))
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)

    class Vt52Screen(module.Screen):
        def publish(self, name, pid):
            record = {"pid": pid, "raster": self.name + ".pgm", "width": self.width, "height": self.height,
                      "text": [self.origin[0], self.origin[1], module.CELL_W, module.CELL_H]}
            self.atomic(name + ".window", module.json.dumps(record).encode())

        def capture_requested(self):
            display = Path(self.display)
            try:
                nonce = (display / 'capture.request').read_text()
            except FileNotFoundError:
                return
            if (len(nonce) != 32 or any(c not in '0123456789abcdef' for c in nonce)
                    or nonce == getattr(self, 'served', None)):
                return
            self.render()
            pixels = (display / (self.name + '.pgm')).read_bytes().split(b'\n', 3)[3]
            rgb = bytearray(3 * len(pixels))
            for channel in range(3):
                rgb[channel::3] = pixels
            self.atomic(f'capture-{self.pid}-{nonce}.ppm', b'P6\n%d %d\n255\n' % (self.width, self.height) + rgb)
            self.served = nonce

        def escape(self, data):
            if len(data) < 2:
                return None
            code = chr(data[1])
            if code == "[":
                self.abort("ANSI control sequence on a VT52 route", data[:2])
            if code == "Y":
                if len(data) < 4:
                    return None
                self.row = min(max(data[2] - 32, 0), self.rows - 1)
                self.col = min(max(data[3] - 32, 0), module.COLS - 1)
                return 4
            if code == "H":
                self.row = self.col = 0
            elif code == "J":
                self.cells[self.row][self.col:] = [" "] * (module.COLS - self.col)
                for row in range(self.row + 1, self.rows):
                    self.cells[row] = [" "] * module.COLS
            elif code == "K":
                self.cells[self.row][self.col:] = [" "] * (module.COLS - self.col)
            elif code == "Z":
                self.pending += IDENTIFY
            else:
                self.foreign_sequence(data[:2])
            return 2

        def feed(self, data):
            self.pending = bytearray()
            replies = super().feed(data)
            return bytes(self.pending) + replies

    return module, Vt52Screen


def port_number(endpoint):
    host, _, port = endpoint.rpartition(":")
    if host != "socket.127.0.0.1" or not (port.isascii() and port.isdecimal() and 0 < int(port) <= 65535):
        raise Usage("expected -bitb socket.127.0.0.1:PORT")
    return int(port)


def launch(options, positionals):
    if len(positionals) != 1 or positionals[0] not in DRIVERS:
        raise Usage("expected exactly one known driver")
    driver = positionals[0]
    expected = {"-rompath", "-homepath", "-cfg_directory", "-nvram_directory", "-input_directory", "-state_directory",
                "-snapshot_directory", "-diff_directory", "-comment_directory", SLOTS[driver], "-bitb", "-video",
                "-sound", "-noreadconfig", "-skip_gameinfo"} | ({"-bios"} if driver == "vt240" else set())
    if set(options) != expected or options[SLOTS[driver]] != "null_modem" or options["-video"] != "none" \
            or options["-sound"] != "none" or options.get("-bios", "vt240") != "vt240":
        raise Usage("launch options differ from the reviewed route")
    canary = b""
    for set_name in DRIVERS[driver]:
        state, _ = audit(options["-rompath"], set_name)
        if state != "good":
            print("Required files are missing, the machine cannot be run.", file=sys.stderr)
            return 2
        for name in set_files(set_name):
            canary += (Path(options["-rompath"]) / set_name / name).read_bytes()[len(HEADER):]
    print(f"fake-mame: loaded synthetic firmware {canary.decode('latin-1').strip()}", file=sys.stderr, flush=True)
    nvram = Path(options["-nvram_directory"]) / driver
    nvram.mkdir(exist_ok=True)
    (nvram / "nvram").write_bytes(b"synthetic NVRAM " + canary)
    signal.signal(signal.SIGTERM, lambda *_: sys.exit(0))
    module, Vt52Screen = screen_class()
    try:
        with socket.create_connection(("127.0.0.1", port_number(options["-bitb"])), timeout=10) as line:
            line.settimeout(0.05)
            screen = Vt52Screen(os.environ["TTEST_FIRMWARE_SCREEN"], "firmware", (648, 392), (4, 4))
            while True:
                screen.capture_requested()
                try:
                    data = line.recv(4096)
                except socket.timeout:
                    continue
                if not data:
                    break
                reply = screen.feed(data)
                if reply:
                    line.sendall(reply)
        return 0
    except module.Abort:
        return 97
    finally:
        (Path(options["-cfg_directory"]) / f"{driver}.cfg").write_bytes(b"<mameconfig synthetic=\"" + canary + b"\"/>")


def main(argv):
    warn_home()
    try:
        options, positionals = parse(argv)
        if "-verifyroms" in options:
            return verifyroms(options)
        if "-listroms" in options:
            return listroms(options)
        return launch(options, positionals)
    except Usage as usage:
        print(f"Error: {usage}", file=sys.stderr)
        return 1


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
