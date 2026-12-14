import json
import os
from pathlib import Path
import select
import socket
import struct
import sys
import time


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


DATE_PROMPT = 'Please type the date and time:'
CONFIRM = 'OK? (Y or N)'
CONFIRMED = CONFIRM + ' Yes.'
BANNER = ('system loaded', 'lisp listener')
FONT = dict(zip('Pleas typdhim:OK?(YorN)n.',
                '65644 44446 03653 03175 07367 00000 27223 05531 06564 11557 44655 20222 00777 02020 75557 55655 65102 24442 55222 02552 06544 57775 42224 00655 00002'.split(), strict=True))
FONT.update(dict(zip('LVTCck0123456789',
                     '44447 55552 72222 74447 03443 45565 75557 26227 71247 71217 55711 74617 74757 71122 75757 75717'.split(), strict=True)))
LINE = 14


def lettering(text):
    return [(8 * i + 1 + 2 * x, 1 + 2 * y, 2, 2) for i, c in enumerate(text)
            for y, bits in enumerate(FONT[c]) for x in range(3) if int(bits) & (4 >> x)]


def band_text(text, y, height=9):
    return [(x+2, y+top-1, w, min(h, height-top+1)) for x, top, w, h in lettering(text)]


def bottom_band(label, second, height=200, width=512):
    title = [(0, height-40, 1, 16), (width-1, height-40, 1, 16), (2, height-25, width-4, 1)]
    arrow = [(width-26, height-44+i, i+1, 1) for i in range(9)] + [(width-23, height-35, 2, 4)]
    stripe = [(0, height-24, width, 1)]
    holes = band_text('Click', height-23, 10) + [(4, height-13, 4, 1)]
    for y in range(height-23, height-12):
        left = 0
        for x, w in sorted((x, w) for x, top, w, h in holes if top <= y < top+h):
            if left < x:
                stripe.append((left, y, x-left, 1))
            left = x+w
        stripe.append((left, y, width-left, 1))
    bars = [(0, height-2, 20+second%10, 2), (width//2, height-2, 32, 2)]
    return title + arrow + band_text(label, height-37) + stripe + band_text(f'Clock {second % 10}', height-11) + bars


NETWORK = 0xffbf


class Dialogue:
    def __init__(self, confirm=True, banner=0, unknown=None):
        self.unknown = unknown
        self.phase, self.text, self.confirm, self.banner = 'date', '', confirm, banner
        self.pending, self.due, self.forms, self.escape = [], None, 0, False
        self.nvt_returns = 0

    def settle(self, now):
        if self.phase != 'confirmed' or now < self.due:
            return False
        self.phase, pending, self.pending = 'listener', self.pending, []
        for sym in pending:
            self.key(sym, now)
        return True

    def key(self, sym, now=0):
        self.settle(now)
        if self.phase == 'date':
            if 32 <= sym < 127:
                self.text += chr(sym)
            elif sym == 0xff0d and self.text == '6 Dec 1985 14:20:00' and self.confirm:
                self.phase, self.text = 'confirm', ''
        elif self.phase == 'confirm' and sym == ord('y'):
            self.phase, self.due = 'confirmed', now + self.banner
        elif self.phase == 'confirmed':
            self.pending.append(sym)
        elif self.phase == 'listener' and sym == ord('x'):
            self.phase = 'glyph'
        elif self.phase == 'glyph' and sym == 0xff08:
            self.phase = 'listener'
        elif self.phase in ('listener', 'form') and 32 <= sym < 127:
            self.phase, self.text = 'form', self.text + chr(sym)
            if sym != ord(')') or self.text.count('(') != self.text.count(')'):
                return
            self.phase = 'listener'
            if self.text.startswith(('(supdup ', '(telnet ')):
                self.phase = 'debugger' if self.unknown and f'"{self.unknown}"' in self.text else 'nvt'
            self.text, self.forms = '', self.forms + 1
        elif self.phase == 'nvt' and self.escape:
            self.escape = False
            if sym in (ord('q'), ord('Q')):
                self.phase, self.text = 'listener', ''
        elif self.phase == 'nvt' and sym == NETWORK:
            self.escape = True
        elif self.phase == 'nvt' and 32 <= sym < 127:
            self.text += chr(sym)
        elif self.phase == 'nvt' and sym == 0xff0d:
            self.nvt_returns += 1
            self.text = ''

    def lines(self):
        if self.phase in ('date', 'confirm'):
            return [DATE_PROMPT if self.phase == 'date' else CONFIRM]
        return [CONFIRMED, *(() if self.phase == 'confirmed' else BANNER), '']

    def rectangles(self, cursor=True):
        if self.phase in ('nvt', 'debugger'):
            typed = min(40, len(self.text))
            rects = [(2 + 6 * i, 2, 4, 4) for i in range(20)] + [(2 + 6 * i, 16, 4, 4) for i in range(typed)]
            return rects + ([(6 + 6 * typed, 28, 8, 12)] if cursor else [])
        lines = self.lines()
        last = (len(lines) - 1) * LINE
        rects = [(x+2, y+2+r*LINE, w, h) for r, text in enumerate(lines) for x, y, w, h in lettering(text)]
        count = len(lines[-1]) + bool(lines[-1]) + (min(40, len(self.text)) if self.phase in ('date', 'form') else 0)
        if self.phase == 'glyph':
            rects.extend((2+i, 4+last+j, 1, 1) for j in range(7) for i in (j, 6-j))
            count += 1
        rects.extend((2 + 6 * i, 6 + last + k * LINE, 3, 3) for k in range(self.forms) for i in range(8))
        last += self.forms * LINE
        if cursor:
            rects.append((2 + count*8, 2 + last, 8, 12))
        return rects


def blink():
    try:
        return int(time.monotonic() / float(Path('blink').read_text())) % 2
    except (FileNotFoundError, ValueError):
        return 0


def serve(width=512, height=200):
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
    dialogue, mode = None, None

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
        if dialogue is not None:
            if time.monotonic() >= mode[0]:
                label = 'NVT' if dialogue.phase in ('nvt', 'debugger') else 'Lisp Listener 1'
                fill(x.black, dialogue.rectangles(cursor=not blink()) + bottom_band(label, int(time.monotonic()), height, width))
        else:
            fill(x.black, [(width - 8 - 8 * bit, height - 50, 6, 6) for bit in range(16) if count >> bit & 1])
        if not dialogue and Path('clock').exists() and tick[0] % 2:
            fill(x.black, [(0, height - 20, width, 12)])
        x.reply(43, 0, b'')
        Path('drawn').write_text(str(os.stat('screen').st_mtime_ns if os.path.exists('screen') else 0))

    tick = (0, 0)
    with open('keys', 'a', buffering=1) as log:
        while True:
            setting = Path('listener-at')
            new = (float(setting.read_text()), not Path('no-confirm').exists(),
                   float(Path('banner').read_text()) if Path('banner').exists() else 0) if setting.exists() else None
            if new != mode:
                mode = new
                dialogue = Dialogue(new[1], new[2]) if new else None
                draw()
            for event in x.events:
                if event[0] & 0x7f == KEY_PRESS:
                    state, = struct.unpack_from('<H', event, 28)
                    syms = keymap.get(event[1], (0,))
                    sym = syms[1] if state & 1 and len(syms) > 1 and syms[1] else syms[0]
                    if sym not in MODIFIERS:
                        log.write(f'{sym:x}\n')
                        if dialogue and time.monotonic() >= mode[0]:
                            dialogue.key(sym, time.monotonic())
                        count += 1
                        draw()
                elif event[0] & 0x7f == EXPOSE:
                    draw()
            x.events.clear()
            stamp = os.stat('screen').st_mtime_ns if os.path.exists('screen') else 0
            current = (int(time.monotonic() / .37) if Path('clock').exists() or (mode and time.monotonic() < mode[0]+1) else 0,
                       blink())
            current += (int(time.monotonic()) if dialogue else 0,)
            if stamp != seen or current != tick or (dialogue is not None and dialogue.settle(time.monotonic())):
                seen, tick = stamp, current
                draw()
            if select.select([x.sock], [], [], .05)[0]:
                x.message()


if __name__ == '__main__':
    if sys.argv[1:] != ['serve']:
        sys.exit(64)
    serve()
