import json
import os
import select
import signal
import sys

FS, GS, RS, US, ESC = 0x1C, 0x1D, 0x1E, 0x1F, 0x1B
ROWS, COLS, CELL_W, CELL_H = 24, 80, 8, 16
INK, FRAME = 255, 128


def fault():
    return os.environ.get("TTEST_FIXTURE_FAULT", "")


class Abort(Exception):
    pass


def publish_file(display, name, data):
    path = os.path.join(display, name)
    temporary = path + ".partial"
    with open(temporary, "wb") as stream:
        stream.write(data)
    os.replace(temporary, path)


class Screen:
    def __init__(self, display, name, size, origin, rows=ROWS, pid=None, echo=None):
        self.display, self.name = display, name
        self.width, self.height = size
        self.origin = origin
        self.rows = rows
        self.pid = pid or os.getpid()
        self.echo = echo
        self.cells = [[" "] * COLS for _ in range(rows)]
        self.row = self.col = 0
        self.buffer = bytearray()
        self.foreign = []
        self.received = 0
        if self.echo is None:
            self.render()
            self.publish(name, self.pid)
            if fault() == "two-windows":
                self.publish(name + "-second", self.pid)
            self.atomic("windows.done", b"")

    def publish(self, name, pid):
        record = {"pid": pid, "raster": self.name + ".pgm", "width": self.width, "height": self.height}
        self.atomic(name + ".window", json.dumps(record).encode())

    def atomic(self, name, data):
        publish_file(self.display, name, data)

    def abort(self, reason, sequence):
        self.atomic("ABORT-" + self.name, json.dumps({"reason": reason, "bytes": list(sequence)}).encode())
        raise Abort(reason)

    def render(self):
        if self.echo is not None:
            return
        pixels = bytearray(self.width * self.height)
        ox, oy = self.origin
        right, bottom = ox + COLS * CELL_W, oy + self.rows * CELL_H
        for x in range(ox - 1, right + 1):
            pixels[(oy - 1) * self.width + x] = FRAME
            pixels[bottom * self.width + x] = FRAME
        for y in range(oy - 1, bottom + 1):
            pixels[y * self.width + ox - 1] = FRAME
            pixels[y * self.width + right] = FRAME
        for r, line in enumerate(self.cells):
            for c, char in enumerate(line):
                code = ord(char)
                if char == " ":
                    continue
                x0, y0 = ox + c * CELL_W, oy + r * CELL_H
                for bit in range(8):
                    if code >> bit & 1:
                        for y in range(y0 + 2, y0 + 14):
                            pixels[y * self.width + x0 + bit] = INK
        header = b"P5\n%d %d\n255\n" % (self.width, self.height)
        self.atomic(self.name + ".pgm", header + bytes(pixels))

    def put(self, char):
        self.cells[self.row][self.col] = char
        self.col = min(self.col + 1, COLS - 1)
        if self.echo is not None:
            os.write(self.echo, char.encode())

    def foreign_sequence(self, sequence):
        self.foreign.append(list(sequence))
        self.atomic("FOREIGN-" + self.name, json.dumps(self.foreign).encode())

    def escape(self, data):
        if len(data) < 2:
            return None
        if data[1] == ord("Z"):
            self.abort("VT52 Identify or DECID", data[:2])
        if data[1] != ord("["):
            self.foreign_sequence(data[:2])
            return 2
        for end in range(2, len(data)):
            if 0x40 <= data[end] <= 0x7E:
                sequence = bytes(data[: end + 1])
                body = sequence[2:-1]
                final = chr(sequence[-1])
                if final == "c":
                    self.abort("device attributes request", sequence)
                if final == "n":
                    self.abort("device status or cursor position request", sequence)
                if final == "t" and body.split(b";")[0] == b"18":
                    self.abort("window size request", sequence)
                if final == "p" and body.endswith(b"$"):
                    self.abort("mode request", sequence)
                self.foreign_sequence(sequence)
                return end + 1
        return None

    def feed(self, data):
        self.buffer += data
        self.received += len(data)
        replies = bytearray()
        data = self.buffer
        index = 0
        while index < len(data):
            byte = data[index]
            if byte == ESC:
                used = self.escape(data[index:])
                if used is None:
                    break
                index += used
            elif byte == FS:
                if index + 2 >= len(data):
                    break
                self.row = min(max(data[index + 1] - 0x20, 0), self.rows - 1)
                self.col = min(max(data[index + 2] - 0x20, 0), COLS - 1)
                index += 3
            elif byte == US:
                if index + 2 >= len(data):
                    break
                r = min(max(data[index + 1] - 0x20, 0), self.rows - 1)
                c = min(max(data[index + 2] - 0x20, 0), COLS - 1)
                replies += bytes([US, ord(self.cells[r][c])])
                index += 3
            elif byte == RS:
                if index + 1 >= len(data):
                    break
                replies += bytes([RS, data[index + 1]])
                index += 2
            elif byte == GS:
                self.cells = [[" "] * COLS for _ in range(self.rows)]
                self.row = self.col = 0
                index += 1
            elif byte == 0x0D:
                self.col = 0
                index += 1
            elif byte == 0x0A:
                self.row = min(self.row + 1, self.rows - 1)
                index += 1
            elif 0x20 <= byte <= 0x7E:
                self.put(chr(byte))
                index += 1
            else:
                index += 1
        del self.buffer[:index]
        self.render()
        return bytes(replies)


def serve(screen, read_fd, write_fd, until_closed=True):
    signal.signal(signal.SIGTERM, lambda *_: sys.exit(0))
    try:
        while True:
            ready, _, _ = select.select([read_fd], [], [], 1.0)
            if not ready:
                continue
            try:
                data = os.read(read_fd, 4096)
            except OSError:
                data = b""
            if not data:
                return 0
            replies = screen.feed(data)
            if replies:
                os.write(write_fd, replies)
    except Abort:
        return 97


def start_child(argv, slave, environment):
    pid = os.fork()
    if pid == 0:
        try:
            os.setsid()
            import fcntl
            import termios
            fcntl.ioctl(slave, termios.TIOCSCTTY, 0)
            for target in (0, 1, 2):
                os.dup2(slave, target)
            os.execvpe(argv[0], argv, environment)
        finally:
            os._exit(127)
    return pid


def set_winsize(fd, rows, cols):
    import fcntl
    import struct
    import termios
    fcntl.ioctl(fd, termios.TIOCSWINSZ, struct.pack("HHHH", rows, cols, cols * CELL_W, rows * CELL_H))


def get_winsize(fd):
    import fcntl
    import struct
    import termios
    return struct.unpack("HHHH", fcntl.ioctl(fd, termios.TIOCGWINSZ, b"\0" * 8))[:2]


def runner_environment():
    environment = dict(os.environ)
    if fault() == "wrong-nonce":
        environment["TTEST_CONTROL_NONCE"] = "0" * 64
    if fault() == "wrong-plan":
        environment["TTEST_E2E_PLAN_SHA256"] = "0" * 64
    return environment


def split_runner(argv):
    if "--" not in argv:
        sys.exit(64)
    index = argv.index("--")
    return argv[:index], argv[index + 1:]
