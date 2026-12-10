import json
import os
from pathlib import Path
import select
import socket
import struct
import sys


KEY_PRESS, EXPOSE = 2, 12
MODIFIERS = range(0xffe1, 0xffef)


def pad(data):
    return data + bytes(-len(data) % 4)


def cookie(path, number):
    data = Path(path).read_bytes()
    at = 0
    while at < len(data):
        family, = struct.unpack_from('>H', data, at)
        at += 2
        fields = []
        for _ in range(4):
            size, = struct.unpack_from('>H', data, at)
            fields.append(data[at + 2:at + 2 + size])
            at += 2 + size
        if fields[1] == number.encode() and fields[2] == b'MIT-MAGIC-COOKIE-1':
            return fields[2], fields[3]
    raise ValueError('no cookie')


class Client:
    def __init__(self):
        number = os.environ['DISPLAY'].lstrip(':').split('.')[0]
        name, data = cookie(os.environ['XAUTHORITY'], number)
        self.sock = socket.socket(socket.AF_UNIX)
        self.sock.connect(f'/tmp/.X11-unix/X{number}')
        self.sock.sendall(struct.pack('<BxHHHHxx', ord('l'), 11, 0, len(name), len(data)) + pad(name) + pad(data))
        head = self.exact(8)
        if head[0] != 1:
            raise ValueError('X connection refused')
        body = self.exact(struct.unpack_from('<H', head, 6)[0] * 4)
        base, mask = struct.unpack_from('<II', body, 4)
        vendor, formats = struct.unpack_from('<H', body, 16)[0], body[21]
        self.low, self.high = body[26], body[27]
        screen = 32 + (vendor + 3) // 4 * 4 + 8 * formats
        self.root, _, self.white, self.black = struct.unpack_from('<IIII', body, screen)
        self.ids = (base | (mask & -mask) * n for n in range(1, 64))
        self.events = []

    def exact(self, size):
        data = b''
        while len(data) < size:
            chunk = self.sock.recv(size - len(data))
            if not chunk:
                raise EOFError('X server closed')
            data += chunk
        return data

    def request(self, opcode, detail, body):
        body = pad(body)
        self.sock.sendall(struct.pack('<BBH', opcode, detail, 1 + len(body) // 4) + body)

    def message(self):
        data = self.exact(32)
        if data[0] == 0:
            raise ValueError(f'X error {data[1]} on request {data[10]}')
        if data[0] == 1:
            return data + self.exact(struct.unpack_from('<I', data, 4)[0] * 4)
        self.events.append(data)
        return None

    def reply(self, opcode, detail, body):
        self.request(opcode, detail, body)
        while (answer := self.message()) is None:
            pass
        return answer

    def atom(self, name):
        return struct.unpack_from('<I', self.reply(16, 0, struct.pack('<Hxx', len(name)) + name), 8)[0]

    def keymap(self):
        count = self.high - self.low + 1
        answer = self.reply(101, 0, struct.pack('<BBxx', self.low, count))
        width = answer[1]
        syms = struct.unpack_from(f'<{count * width}I', answer, 32)
        return {self.low + i: syms[i * width:(i + 1) * width] for i in range(count)}


def serve(width=320, height=200):
    x = Client()
    window, gc = next(x.ids), next(x.ids)
    x.request(1, 0, struct.pack('<IIhhHHHHIIII', window, x.root, 0, 0, width, height, 0, 1, 0, 0x802, x.white,
                                1 | 0x8000))
    x.request(55, 0, struct.pack('<IIII', gc, window, 4, x.black))
    pid = x.atom(b'_NET_WM_PID')
    x.request(18, 0, struct.pack('<IIIBxxxII', window, pid, 6, 32, 1, os.getpid()))
    title = b'ttest surrogate'
    x.request(18, 0, struct.pack('<IIIBxxxI', window, 39, 31, 8, len(title)) + title)
    keymap = x.keymap()
    x.request(8, 0, struct.pack('<I', window))
    count, seen = 0, None

    def fill(color, rects):
        x.request(56, 0, struct.pack('<III', gc, 4, color))
        if rects:
            x.request(70, 0, struct.pack('<II', window, gc) + b''.join(struct.pack('<hhHH', *r) for r in rects))

    def draw():
        nonlocal count
        fill(x.white, [(0, 0, width, height)])
        try:
            screen = json.loads(Path('screen').read_text())
        except (FileNotFoundError, ValueError):
            screen = {'rows': [], 'ink': [4, 3, 6, 3]}
        ink_w, gap_w, ink_h, gap_h = screen['ink']
        fill(x.black, [(12 + c * (ink_w + gap_w), 12 + r * (ink_h + gap_h), ink_w, ink_h)
                       for r, row in enumerate(screen['rows']) for c, cell in enumerate(row) if cell == '#'])
        fill(x.black, [(width - 8 - 8 * bit, height - 8, 6, 6) for bit in range(16) if count >> bit & 1])
        x.reply(43, 0, b'')
        Path('drawn').write_text(str(os.stat('screen').st_mtime_ns if os.path.exists('screen') else 0))

    with open('keys', 'a', buffering=1) as log:
        while True:
            for event in x.events:
                if event[0] & 0x7f == KEY_PRESS:
                    state, = struct.unpack_from('<H', event, 28)
                    syms = keymap.get(event[1], (0,))
                    sym = syms[1] if state & 1 and len(syms) > 1 and syms[1] else syms[0]
                    if sym not in MODIFIERS:
                        log.write(f'{sym:x}\n')
                        count += 1
                        draw()
                elif event[0] & 0x7f == EXPOSE:
                    draw()
            x.events.clear()
            stamp = os.stat('screen').st_mtime_ns if os.path.exists('screen') else 0
            if stamp != seen:
                seen = stamp
                draw()
            if select.select([x.sock], [], [], .05)[0]:
                x.message()


if __name__ == '__main__':
    if sys.argv[1:] != ['serve']:
        sys.exit(64)
    serve()
